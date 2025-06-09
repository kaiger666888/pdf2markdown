**Document Title** Requirements on I-PDU

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

1 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**Document Identification No** 181

Multiplexer

**Document Change History**

• No content changes

• No content changes

• No content changes

Final to published

• Editorial changes

Mapping • extension of

• Formal updates

• Changed Document Status from

• minor corrections / clarifications /

• added Multiple PDU to Container

IpduMSelectorFieldLength

• Updated with respect to the

requirement tracing

editorial changes; For details please refer to the ChangeDocumentation

• position of I-PDUs inside a Container are dynamic when priority is used

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

Administration • Initial release

2 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

extended

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-5-1) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1.1 \[SRS\\_IpduM\\_02800\] For a multiplexed I-PDU there](#page-8-2)

[4.2.1.2 \[SRS\\_IpduM\\_02801\] The size in bits of the selector](#page-8-3)

[4.2.1.3 \[SRS\\_IpduM\\_02802\] The position of the selector](#page-8-4)

[4.2.1.4 \[SRS\\_IpduM\\_02815\] The position and the size shall](#page-9-0)

[4.2.1.5 \[SRS\\_IpduM\\_02803\] It shall be possible not to as-](#page-9-1)

[4.2.1.6 \[SRS\\_IpduM\\_02804\] For each used selector field](#page-10-0)

[4.2.1.7 \[SRS\\_IpduM\\_02808\] It shall be possible that the](#page-10-1)

[4.2.2 Initialization](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2.1 \[SRS\\_IpduM\\_02809\] The initial values of the static](#page-11-1)

[4.2.3 I-PDU Multiplexing](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.3.1 \[SRS\\_IpduM\\_02806\] The three parts of each multi-](#page-11-3)

[4.2.3.2 \[SRS\\_IpduM\\_02816\] On sender side the IPduM](#page-12-0)

[4.2.3.3 \[SRS\\_IpduM\\_02819\] There shall be no queuing of](#page-13-0)

[4.2.3.4 \[SRS\\_IpduM\\_02811\] There shall be three different](#page-13-1)

[4.2.3.5 \[SRS\\_IpduM\\_02817\] On receiver side the IPduM ex-](#page-14-0)

4 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

[shall be exactly one selector field](#page-8-2) . . . . . . . . . . . 9

[field shall be configurable](#page-8-3) . . . . . . . . . . . . . . . 9

[field within the PDU shall be configurable](#page-8-4) . . . . . . 9

[be configurable at compile time](#page-9-0) . . . . . . . . . . . . 10

[sign a SDU layout to the unused selector field values](#page-9-1) 10

[value a dynamic and static layout shall be configurable](#page-10-0) 11

[static part of a I-PDU is zero bits long](#page-10-1) . . . . . . . . 11

[part shall be derived from the COM configuration](#page-11-1) . . 12

[plexed I-PDU must not necessarily be contiguous](#page-11-3) . . 12

[part within IPduM](#page-12-0) . . . . . . . . . . . . . . . . . . . . 13

[transmission requests on sender side](#page-13-0) . . . . . . . . 14

[lower layer](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14

[I-PDU](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[shall combine the static and the appropriate dynamic](#page-12-0)

[triggering conditions configurable that define when](#page-13-1) [the combined multiplexed I-PDUs are sent to the](#page-13-1)

[tracts the static and dynamic parts of the multiplexed](#page-14-0)

**Table of Contents**

[4.2.3.6 \[SRS\\_IpduM\\_02818\] The IPduM confirms to COM](#page-15-0)

[4.2.3.7 \[SRS\\_IpduM\\_02814\] The confirmation shall depend](#page-15-1)

[4.2.4 Dynamic I-PDU to Container Mapping](#page-15-2) . . . . . . . . . . . . . 16 [4.2.4.1 \[SRS\\_IpduM\\_02820\] Dynamic I-PDU Mapping](#page-15-3) . . . 16

[4.2.4.2 \[SRS\\_IpduM\\_02821\] The temporal order of I-PDUs](#page-16-0)

[4.2.4.3 \[SRS\\_IpduM\\_02822\] Two different Header Sizes](#page-16-1)

[4.2.4.4 \[SRS\\_IpduM\\_02823\] The position of I-PDUs inside a](#page-17-0)

[4.2.4.5 \[SRS\\_IpduM\\_02824\] The ID used in the header shall](#page-17-1)

[4.2.4.6 \[SRS\\_IpduM\\_02826\] The position of I-PDUs inside a](#page-17-2)

[4.2.5 Static I-PDU to Container Mapping](#page-18-0) . . . . . . . . . . . . . . . 19 [4.2.5.1 \[SRS\\_IpduM\\_02825\] Static I-PDU Mapping](#page-18-1) . . . . . 19 [4.2.6 Shutdown Operation](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2.7 Fault Operation](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Non-Functional Requirements \(Qualities\)](#page-19-0) . . . . . . . . . . . . . . . . . 20 [4.3.1 Timing Requirements / Resource Usage](#page-19-1) . . . . . . . . . . . 20 [4.3.1.1 \[SRS\\_IpduM\\_02807\] The I-PDU Multiplexer module](#page-19-2)

[4.4 Requirements to other modules](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.1 Configuration of PduR](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.1.1 \[SRS\\_IpduM\\_02810\] The PduR shall be configured](#page-19-5)

[4.4.1.2 \[SRS\\_IpduM\\_02813\] The PduR shall be configured](#page-20-0)

[4.4.1.3 \[SRS\\_IpduM\\_02812\] The PduR shall be configured](#page-20-1)

[5 Requirements Tracing](#page-20-2) 21

[6 References](#page-21-0) 22

5 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

[the static part of the multiplexed I-PDU and the dy-](#page-15-0)

[namic part](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16

[upon selector field](#page-15-1) . . . . . . . . . . . . . . . . . . . 16

[shall be preserved](#page-16-0) . . . . . . . . . . . . . . . . . . . 17

[shall be supported](#page-16-1) . . . . . . . . . . . . . . . . . . . 17

[Container shall be dynamic](#page-17-0) . . . . . . . . . . . . . . 18

[be independent of the Container](#page-17-1) . . . . . . . . . . . 18

[Container shall be dynamic](#page-17-2) . . . . . . . . . . . . . . 18

[shall be designed in a way that it does not produce](#page-19-2)

[to send parts of multiplexed I-PDUs to the IPduM on](#page-19-5)

[to send confirmations related to multiplexed I-PDUs](#page-20-0)

[to send multiplexed I-PDUs for de-multiplexing to the](#page-20-1)

[any additional runtime](#page-19-2) . . . . . . . . . . . . . . . . . 20

[sender side](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . 20

[to IPduM after receiving them from the lower layer](#page-20-0) . 21

[IPduM after they were received from the lower layer](#page-20-1) 21

<span id="page-5-0"></span>**1 Scope of Document**

<span id="page-5-1"></span>**2 Conventions to be used**

document are to be interpreted as follows.

Traceability.

for Traceability.

force of these words.

the specification.

different course.

this label.

on the AUTOSAR I-PDU-Multiplexer module (IPduM).

The goal of this document is to define the functional and non-functional requirements

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-21-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-21-1), chapter Support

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

6 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The glossary below includes acronyms and abbreviations relevant to I-PDU Multiplexer

Container I-PDU I-PDU serving as the Container collecting several I-PDUs to

dynamic part According to the value of the selector field some parts of the

Multi-PDU-to-Container Mapping Multi-PDU-to-Container Mapping means using the same

multiplexed I-PDU I-PDU multiplexing means using the same PCI of an I-PDU

PduR Module that transfers I-PDUs from one module to another

selector field The selector field is part of a multiplexed I-PDU. It consists of

7 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

static part Some parts/signals of the I-PDU may be the same

PCI "Protocol Control Information"

PDU "Protocol Data Unit"

SDU "Service Data Unit"

contained I-PDU.

from each other

A description can be found in

A description can be found in

A description can be found in

be transported together (e.g. in one frame)

I-PDU have a different layout. These parts of the I-PDU that can contain different signals are called dynamic part. The dynamic part must not necessarily be contiguous.

Container I-PDU with more than one contained I-PDU. To be able to recognize each I-PDU at reception a header containing an ID and the length is placed in front of each

with more than one unique layout of its SDU. A selector field is a part of the SDU of the multiplexed I-PDU. It is used to distinguish the different layouts of the multiplexed I-PDUs

AUTOSAR\_EXP\_LayeredSoftwareArchitecture [\[3\]](#page-21-3).

AUTOSAR\_EXP\_LayeredSoftwareArchitecture [\[3\]](#page-21-3).

AUTOSAR\_EXP\_LayeredSoftwareArchitecture [\[3\]](#page-21-3).

layout of the multiplexed part of the I-PDU.

contiguous bits. The value of the selector field selects the

regardless of the selector field. Such a part is called static part. The static part must not necessarily be contiguous.

module. The I-PDU Router can be utilized for gateway operations and for internal routing purposes.

contained I-PDU I-PDU being transported inside a Container I-PDU

provides.)

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-21-2).

Acronym: Description:

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

ification>.

architecture.

munication system.

taking into account the value of the selector field.

This chapter describes all requirements driving the work to define the <Name of Spec-

The AUTOSAR IPduM is placed next to the PduR-Module within the AUTOSAR layered

**Figure 4.1: Placement of the IPduM in the AUTOSAR layered architecture.**

I-PDU multiplexing means using the same PCI of an I-PDU with more than one unique layout of its SDU. A selector field is a part of the SDU of the multiplexed I-PDU. It is used to distinguish the different layouts of the multiplexed I-PDUs from each other.

Multiplexing of I-PDUs is currently known from CAN, but is not restricted to this com-

The I-PDU Multiplexer Module is responsible to combine appropriate I-PDUs received from COM via IPDU-router to new, multiplexed I-PDUs sent back to the I-PDU Router on sender-side. On receiver-side it is responsible to interpret the content of multiplexed I-PDUs and provide COM via IPDU-router with its appropriate separated I-PDUs by

8 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

<span id="page-8-0"></span>**4.2 Functional Requirements**

**selector field**

*Rationale:* reduce complexity

–

and 16 bits.

*Dependencies:* SRS\_IpduM\_02803

–

**shall be configurable**

*Use Case:* A four-way multiplexing requires two bits

<span id="page-8-2"></span>**4.2.1.1 [SRS\_IpduM\_02800] For a multiplexed I-PDU there shall be exactly one**

<span id="page-8-5"></span>**[SRS\_IpduM\_02800] For a multiplexed I-PDU there shall be exactly one selector**

<span id="page-8-3"></span>**4.2.1.2 [SRS\_IpduM\_02801] The size in bits of the selector field shall be config-**

<span id="page-8-6"></span>**[SRS\_IpduM\_02801] The size in bits of the selector field shall be configurable** d

*Description:* The size in bits of the selector field shall be configurable in a range of one bit

*Rationale:* The size of the selector field should be according to the number of different

<span id="page-8-4"></span>**4.2.1.3 [SRS\_IpduM\_02802] The position of the selector field within the PDU**

<span id="page-8-7"></span>**[SRS\_IpduM\_02802] The position of the selector field within the PDU shall be**

9 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

states of the multiplexer required. Typically a four-bit selector field is sufficient.

*Description:* For a multiplexed I-PDU there shall be exactly one selector field.

<span id="page-8-1"></span>**4.2.1 Configuration**

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

**urable**

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

**configurable** d

**field** d

The position of the selector field within the PDU shall be configurable. The

Some CAN messages became multiplexed messages because the space was

not sufficient for a new signal anymore. The selector field was placed

configuration shall follow the following rules:

*Rationale:* Downwards compatibility. Do not change layout of static signals when turning

somewhere in the PDU without moving the 'old' signals.

<span id="page-9-0"></span>**4.2.1.4 [SRS\_IpduM\_02815] The position and the size shall be configurable at**

<span id="page-9-3"></span>**[SRS\_IpduM\_02815] The position and the size shall be configurable at compile**

*Rationale:* Minimize configuration overhead by requiring only compile time configuration

<span id="page-9-1"></span>**4.2.1.5 [SRS\_IpduM\_02803] It shall be possible not to assign a SDU layout to**

<span id="page-9-2"></span>**[SRS\_IpduM\_02803] It shall be possible not to assign a SDU layout to the unused**

5

10 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

The number of possible multiplexed SDUs within a I-PDU is 2n, where n is the size in bits of the selector field. In some cases not all possible selector field values are needed and it shall be possible not to assign a SDU layout to these

*Description:* The position and the size shall be configurable at compile time.

*Dependencies:* SRS\_IpduM\_02801, SRS\_IpduM\_02802

**the unused selector field values**

unused selector field values.

• contiguous bits

an I-PDU into a multiplexed I-PDU.

• static size

*Description:*

*Use Case:*

*Supporting Material:*

**time** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

**selector field values** d

*Description:*

*Supporting Material:*

–

**compile time**

–

4

*Use Case:* If three different I-PDU layouts are needed at least a two bit selector field has to

<span id="page-10-0"></span>**4.2.1.6 [SRS\_IpduM\_02804] For each used selector field value a dynamic and**

<span id="page-10-2"></span>**[SRS\_IpduM\_02804] For each used selector field value a dynamic and static lay-**

The static part shall be configurable per I-PDU.

signals unchanged (downward compatibility).

*Rationale:* If a selector field is introduced to a PDU this allows to leave not-multiplexed

*Use Case:* A selector field is attached to a PDU which is currently not multiplexed. The layout of some of the 'old' signals should not be changed

<span id="page-10-1"></span>**4.2.1.7 [SRS\_IpduM\_02808] It shall be possible that the static part of a I-PDU is**

<span id="page-10-3"></span>**[SRS\_IpduM\_02808] It shall be possible that the static part of a I-PDU is zero bits**

5

11 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

*Description:* It shall be possible that the static part of a I-PDU is zero bits long.

*Rationale:* It should be possible to multiplex the whole I-PDU. *Use Case:* BMW service messages do not use a static part

For each used selector field value a dynamic layout shall be configurable.

necessarily a power of 2.

compatibility.

**static layout shall be configurable**

be spent (four-way multiplexer)

1. Usage of an arbitrary number of multiplexed layouts that is not

2. To specify the selector field with some reserved values to allow an

extension of the multiplexed layouts in the future maintaining backwards

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**long** d

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

**out shall be configurable** d

*Dependencies:* SRS\_IpduM\_02808

**zero bits long**

–

–

4

<span id="page-11-1"></span>**4.2.2.1 [SRS\_IpduM\_02809] The initial values of the static part shall be derived**

<span id="page-11-5"></span>**[SRS\_IpduM\_02809] The initial values of the static part shall be derived from the**

configuration regarding the initial value of the selector field.

The selector field is initialized like a normal COM signal within the dynamic part.

<span id="page-11-3"></span>**4.2.3.1 [SRS\_IpduM\_02806] The three parts of each multiplexed I-PDU must not**

<span id="page-11-4"></span>**[SRS\_IpduM\_02806] The three parts of each multiplexed I-PDU must not neces-**

12 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

The initial value of the dynamic part shall be derived from the COM

The initial values of the static part shall be derived from the COM configuration.

*Dependencies:* SRS\_IpduM\_02804

–

**from the COM configuration**

*Rationale:* Reuse of existing COM functionality

**necessarily be contiguous**

–

*Supporting Material:*

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

<span id="page-11-0"></span>**4.2.2 Initialization**

**COM configuration** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

<span id="page-11-2"></span>**4.2.3 I-PDU Multiplexing**

**sarily be contiguous** d

*Description:*

*Supporting Material:*

Note:

Each multiplexed I-PDU consists of three different parts. These parts must not

For signals within these parts the normal signal placing rules apply, as defined

D1 and D2 contain different signals according to the selector field value

3. static part (optional, see SRS\_IpduM\_02808)

This behaviour is currently used in Volkswagen ECUs.

• The dynamic part consists of two subparts D1 and D2

• The static part consists of three subparts S1, S2 and S3. S1, S2 and S3 contain signals which are not multiplexed

For each dynamic subpart a different signal layout may be configured. Then different signals shall be sent out according to the selector field value. Example (m1, m2, ... is a signal within the dynamic part of a I-PDU):

All individual signals of the multiplexed I-PDUs shall be sent and received like

<span id="page-12-0"></span>**4.2.3.2 [SRS\_IpduM\_02816] On sender side the IPduM shall combine the static**

<span id="page-12-1"></span>**[SRS\_IpduM\_02816] On sender side the IPduM shall combine the static and the**

13 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**and the appropriate dynamic part within IPduM**

necessarily be contiguous. 1. selector field 2. dynamic part

in AUTOSAR\_SWS\_COM [\[4\]](#page-21-5).

• SF is the selector field

(see next table)

non multiplexed COM signals.

selector field value

*Rationale:* Backwards compatibility to current solutions.

Example:

S1

0 1 2

*Dependencies:* SRS\_IpduM\_02804

–

**appropriate dynamic part within IPduM** d

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

On sender side the IPduM combines the static and the appropriate dynamic part within IPduM after receiving the I-PDUs from the PduR. When the configured triggering condition (see SRS\_IpduM\_02811) is fulfilled the

multiplexed I-PDU is sent to the lower layer via the PduR.

<span id="page-13-0"></span>**4.2.3.3 [SRS\_IpduM\_02819] There shall be no queuing of transmission requests**

<span id="page-13-3"></span>**[SRS\_IpduM\_02819] There shall be no queuing of transmission requests on**

• confirmed by the underlying layer

The internal timeout shall be configurable per I-PDU.

<span id="page-13-1"></span>**4.2.3.4 [SRS\_IpduM\_02811] There shall be three different triggering conditions**

<span id="page-13-2"></span>**[SRS\_IpduM\_02811] There shall be three different triggering conditions configurable that define when the combined multiplexed I-PDUs are sent to the lower**

14 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**configurable that define when the combined multiplexed I-PDUs are sent**

• has got an internal timeout

*Rationale:* Avoid IPduM internal queuing of transmission requests

Unless a transmission request for an I-PDU of the IPduM is either

every other transmission request to the same I-PDU shall result in an error.

Implementation of I-PDU multiplexing next to PduR.

Having a static and a dynamic part.

*Dependencies:* SRS\_IpduM\_02811, SRS\_IpduM\_02814, SRS\_IpduM\_02810

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

**sender side** d

*Description:*

*Supporting Material:*

**layer** d

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

–

**on sender side**

*Dependencies:* SRS\_IpduM\_02816

–

**to the lower layer**

On sender side the IPduM combines the dynamic and static part after receiving

configurable that define when the combined multiplexed I-PDUs are sent to the

• SEND\_ON\_DYNAMIC - the I-PDU will be sent after receiving a new

• SEND\_ALWAYS - the I-PDU will be sent always after receiving a new

• SEND\_ON\_STATIC - the I-PDU will be sent after receiving a new static

them from COM. There shall be three different triggering conditions

lower layer (via the PduR).

dynamic part

sent, having SEND\_ON\_DYNAMIC mode configured.

**dynamic parts of the multiplexed I-PDU**

standard IPDUs via the PduR.

Having a static and a dynamic part.

Implementation of I-PDU multiplexing next to PduR.

15 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

static or new dynamic part

*Rationale:* Implementation of I-PDU multiplexing in an own module next to PduR.

COM knows only about the dynamic and static part as (source) I-PDUs and not about the combined multiplexed I-PDU. COM can only guarantee the minimum temporal distance of the source I-PDUs. Therefore the minimum temporal distance for the multiplexed IPDU might be violated, for example if two different dynamic source I-PDUs are

<span id="page-14-0"></span>**4.2.3.5 [SRS\_IpduM\_02817] On receiver side the IPduM extracts the static and**

<span id="page-14-1"></span>**[SRS\_IpduM\_02817] On receiver side the IPduM extracts the static and dynamic**

On receiver side the IPduM extracts the static and dynamic parts of the multiplexed I-PDU received from the PduR and sends them to COM as

In an optimization implementation it shall be allowed to send the I-PDU directly

part

*Description:*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

Note:

*Dependencies:* SRS\_IpduM\_02810

**parts of the multiplexed I-PDU** d

to COM.

–

–

<span id="page-15-0"></span>**4.2.3.6 [SRS\_IpduM\_02818] The IPduM confirms to COM the static part of the**

<span id="page-15-5"></span>**[SRS\_IpduM\_02818] The IPduM confirms to COM the static part of the multi-**

Implementation of I-PDU multiplexing next to PduR.

<span id="page-15-1"></span>**4.2.3.7 [SRS\_IpduM\_02814] The confirmation shall depend upon selector field**

correct transmission request of the multiplexed I-PDU instance.

16 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

On I-PDU Multiplexing the same I-PDU-ID is sent out with different signal layouts. This must be considered while implementing the confirmation handling. That is the confirmation given by the IpduM to the upper layer shall match the

Ensure that confirmations are valid according to the selector field value. Since the confirmations of the underlying layer are given per multiplexed I-PDU the correct assignment of these confirmations to the multiplexed I-PDUs must be

<span id="page-15-4"></span>**[SRS\_IpduM\_02814] The confirmation shall depend upon selector field** d

After receiving send confirmations from the PduR the IPduM confirms to COM the static part of the multiplexed I-PDU and the dynamic part according to value

**multiplexed I-PDU and the dynamic part**

Having a static and a dynamic part.

of the selector field.

*Dependencies:* SRS\_IpduM\_02813, SRS\_IpduM\_02814

ensured by the IpduM.

*Dependencies:* SRS\_IpduM\_02810, SRS\_IpduM\_02813

<span id="page-15-2"></span>**4.2.4 Dynamic I-PDU to Container Mapping**

<span id="page-15-6"></span>**[SRS\_IpduM\_02820] Dynamic I-PDU Mapping** d

<span id="page-15-3"></span>**4.2.4.1 [SRS\_IpduM\_02820] Dynamic I-PDU Mapping**

–

**plexed I-PDU and the dynamic part** d

–

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

One or more I-PDUs shall be mappable to a Container-PDU. If an I-PDU is mapped to a Container, it shall be subject to the Multi-PDU-to-Container

*Rationale:* Mapping multiple PDUs to one frame reduces bus load by improving usage of

*Dependencies:* A Container-PDU shall either support static or dynamic mapping (see SRS\_

<span id="page-16-0"></span>**4.2.4.2 [SRS\_IpduM\_02821] The temporal order of I-PDUs shall be preserved**

The temporal order in which the I-PDUs are extracted from a Container PDU and passed to upper layer shall be the same as they have been passed to Ipdu

<span id="page-16-2"></span>**[SRS\_IpduM\_02821] The temporal order of I-PDUs shall be preserved** d

*Rationale:* Multi-PDU-to-Container Mapping shall have no effect on the order, thus avoiding problems e.g. with sequence counters *Use Case:* Temporal order of instances of the same I-PDU must not be changed

<span id="page-16-1"></span>**4.2.4.3 [SRS\_IpduM\_02822] Two different Header Sizes shall be supported**

*Description:* The Multi-PDU-to-Container Mapping shall support headers of 64 bits and 32

17 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

*Rationale:* On Ethernet 64 bits are used which is not suitable for busses with smaller

<span id="page-16-3"></span>**[SRS\_IpduM\_02822] Two different Header Sizes shall be supported** d

*Use Case:* 64 bits header size on Ethernet, 32 bits on all other busses.

*Use Case:* Efficient transmission of small PDUs of high bandwidth busses

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

*Supporting Material:*

–

bits.

–

frame sizes.

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

Mapping.

–

enhanced bandwidth.

IpduM\_02825) but no mixture.

M on Transmission side.

<span id="page-17-0"></span>**4.2.4.4 [SRS\_IpduM\_02823] The position of I-PDUs inside a Container shall be**

<span id="page-17-3"></span>**[SRS\_IpduM\_02823] The position of I-PDUs inside a Container shall be dynamic**

*Description:* The position of I-PDUs inside a Container PDU only depends on the size of the payload and headers of I-PDUs that have been added earlier.

*Rationale:* To avoid overhead on the bus a Container PDU only contains I-PDUs actually

<span id="page-17-1"></span>**4.2.4.5 [SRS\_IpduM\_02824] The ID used in the header shall be independent of**

<span id="page-17-4"></span>**[SRS\_IpduM\_02824] The ID used in the header shall be independent of the Con-**

*Rationale:* Receiving ECUs shall be able to extract contained I-PDUs independently of the

priority, grant availability in the network of high priority I-PDUs.

<span id="page-17-2"></span>**4.2.4.6 [SRS\_IpduM\_02826] The position of I-PDUs inside a Container shall be**

18 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

*Use Case:* Efficient transmission of small I-PDUs on high bandwidth buses. If using

to their occurrence (earliest first, a.s.o)

actual Container they are received in.

Generally, the position of I-PDUs inside a Container PDU depends on the size

of the payload and headers of I-PDUs that have been added earlier. Additionally, the position could be influenced, if using priorities for I-PDUs. I-PDUs with decreasing priority are put one after another in the Container PDU and I-PDUs with the same priority are put to the Container I-PDU with respect

*Use Case:* Efficient transmission of small I-PDUs on high bandwidth busses

beeing transmitted.

**dynamic**

*Dependencies:* –

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

–

**the Container**

*Supporting Material:*

**tainer** d

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

**dynamic**

<span id="page-17-5"></span>**[SRS\_IpduM\_02826]** d

–

*Supporting Material:*

d

*Description:* The position of I-PDUs inside a Container shall be dynamic

occurrence (earliest first, a.s.o).

*Use Case:* Efficient transmission of small I-PDUs on high bandwidth buses. If using

priority, grant availability in the network of high priority I-PDUs.

Additionally,

–

<span id="page-18-0"></span>**4.2.5 Static I-PDU to Container Mapping**

–

<span id="page-18-1"></span>**4.2.5.1 [SRS\_IpduM\_02825] Static I-PDU Mapping**

<span id="page-18-4"></span>**[SRS\_IpduM\_02825]**{DRAFT} **Static I-PDU Mapping** d

same position of the Container-PDU.

IpduM\_02820) but no mixture.

Actual no special shutdown operations are required.

Actual no special fault operations are required.

*Use Case:* Efficient transmission of small PDUs of high bandwidth busses

*Rationale:* Support scenarios of Container Mapping where no header shall be used to

*Dependencies:* A Container-PDU shall either support static or dynamic mapping (see SRS\_

19 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

reduce bandwidth in case always all contained PDU shall be sent.

Generally, the position of I-PDUs inside a Container PDU depends on the size

Multiple I-PDUs shall be mappable to a static position into a Container-PDU. If an I-PDU is mapped statically to a Container it is always transported in the

the position could be influenced, if using priorities for I-PDUs. I-PDUs with decreasing priority are put one after another in the Container PDU and I-PDUs with the same priority are put to the Container I-PDU with respect to their

of the payload and headers of I-PDUs that have been added earlier.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

<span id="page-18-2"></span>**4.2.6 Shutdown Operation**

<span id="page-18-3"></span>**4.2.7 Fault Operation**

*Dependencies:* –

c*[\(RS\\_BRF\\_01716\)](#page-21-6)*

<span id="page-19-0"></span>**4.3 Non-Functional Requirements (Qualities)**

<span id="page-19-2"></span>**4.3.1.1 [SRS\_IpduM\_02807] The I-PDU Multiplexer module shall be designed in**

<span id="page-19-6"></span>**[SRS\_IpduM\_02807] The I-PDU Multiplexer module shall be designed in a way**

time option. This assumption can be made if necessary. *Rationale:* Do not put additional load on systems that do not require I-PDU-multiplexing.

<span id="page-19-5"></span>**4.4.1.1 [SRS\_IpduM\_02810] The PduR shall be configured to send parts of mul-**

<span id="page-19-7"></span>**[SRS\_IpduM\_02810] The PduR shall be configured to send parts of multiplexed**

*Description:* The PduR shall be configured to send parts of multiplexed I-PDUs to the IPduM after they were received from COM on sender side.

20 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

The I-PDU Multiplexer module shall be designed in a way that it does not produce any additional runtime compared to normal COM signal processing. To reach this goal it may be required to make I-PDU multiplexing a pre-compile

**a way that it does not produce any additional runtime**

<span id="page-19-1"></span>**4.3.1 Timing Requirements / Resource Usage**

**that it does not produce any additional runtime** d

*Use Case:* DC and Volvo do not plan to use I-PDU-multiplexing

**tiplexed I-PDUs to the IPduM on sender side**

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Dependencies:* SRS\_IpduM\_02811, SRS\_IpduM\_02814, SRS\_IpduM\_02816

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Supporting Material:*

–

<span id="page-19-4"></span>**4.4.1 Configuration of PduR**

**I-PDUs to the IPduM on sender side** d

–

<span id="page-19-3"></span>**4.4 Requirements to other modules**

<span id="page-20-0"></span>**4.4.1.2 [SRS\_IpduM\_02813] The PduR shall be configured to send confirma-**

<span id="page-20-4"></span>**[SRS\_IpduM\_02813] The PduR shall be configured to send confirmations related**

<span id="page-20-1"></span>**4.4.1.3 [SRS\_IpduM\_02812] The PduR shall be configured to send multiplexed**

<span id="page-20-3"></span>**[SRS\_IpduM\_02812] The PduR shall be configured to send multiplexed I-PDUs for de-multiplexing to the IPduM after they were received from the lower layer** d

*Description:* The PduR shall be configured to send multiplexed I-PDUs for de-multiplexing to the IPduM after they were received from the lower layer.

The following table references the features specified in [\[5\]](#page-21-7) and links to the fulfillments

21 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**Feature Description Satisfied by**

**I-PDUs for de-multiplexing to the IPduM after they were received from**

**to multiplexed I-PDUs to IPduM after receiving them from the lower layer** d

*Description:* The PduR shall be configured to send confirmations related to multiplexed I-PDUs to IPduM after receiving them from the lower layer.

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Dependencies:* SRS\_IpduM\_02814, SRS\_IpduM\_02816, SRS\_IpduM\_02818

**the lower layer**

–

**the lower layer**

*Dependencies:* SRS\_IpduM\_02810

–

<span id="page-20-2"></span>**5 Requirements Tracing**

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Use Case:* –

c*[\(RS\\_BRF\\_01560\)](#page-21-4)*

*Supporting Material:*

of these.

*Supporting Material:*

**tions related to multiplexed I-PDUs to IPduM after receiving them from**

<span id="page-21-4"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

<span id="page-21-6"></span>**[RS\_BRF\_01716]** AUTOSAR communication shall support to

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-21-0"></span>**6 References**

<span id="page-21-2"></span>[2] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-21-3"></span>[3] Layered Software Architecture

<span id="page-21-5"></span>[4] Specification of Communication AUTOSAR\_SWS\_COM

AUTOSAR\_RS\_Features

<span id="page-21-7"></span>[5] Requirements on AUTOSAR Features

of signals into transferrable protocol data units

aggregate multiple PDUs to one PDU dynamically

22 of 22 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

AUTOSAR CP R21-11

[\[SRS\\_IpduM\\_02800\]](#page-8-5) [\[SRS\\_IpduM\\_02801\]](#page-8-6) [\[SRS\\_IpduM\\_02802\]](#page-8-7) [\[SRS\\_IpduM\\_02803\]](#page-9-2) [\[SRS\\_IpduM\\_02804\]](#page-10-2) [\[SRS\\_IpduM\\_02806\]](#page-11-4) [\[SRS\\_IpduM\\_02807\]](#page-19-6) [\[SRS\\_IpduM\\_02808\]](#page-10-3) [\[SRS\\_IpduM\\_02809\]](#page-11-5) [\[SRS\\_IpduM\\_02810\]](#page-19-7) [\[SRS\\_IpduM\\_02811\]](#page-13-2) [\[SRS\\_IpduM\\_02812\]](#page-20-3) [\[SRS\\_IpduM\\_02813\]](#page-20-4) [\[SRS\\_IpduM\\_02814\]](#page-15-4) [\[SRS\\_IpduM\\_02815\]](#page-9-3) [\[SRS\\_IpduM\\_02816\]](#page-12-1) [\[SRS\\_IpduM\\_02817\]](#page-14-1) [\[SRS\\_IpduM\\_02818\]](#page-15-5) [\[SRS\\_IpduM\\_02819\]](#page-13-3)

[\[SRS\\_IpduM\\_02820\]](#page-15-6) [\[SRS\\_IpduM\\_02821\]](#page-16-2) [\[SRS\\_IpduM\\_02822\]](#page-16-3) [\[SRS\\_IpduM\\_02823\]](#page-17-3) [\[SRS\\_IpduM\\_02824\]](#page-17-4) [\[SRS\\_IpduM\\_02825\]](#page-18-4) [\[SRS\\_IpduM\\_02826\]](#page-17-5)