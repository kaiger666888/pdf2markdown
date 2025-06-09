1 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**Document Change History**

**Document Title** Requirements on I-PDU

Multiplexer

No content changes

Final to published

is used

Mapping extension of

Formal updates

extended

Editorial changes

position of I-PDUs inside a

Changed Document Status from

minor corrections / clarifications /

added Multiple PDU to Container

IpduMSelectorFieldLength

Updated with respect to the

requirement tracing

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

Container are dynamic when priority

editorial changes; For details please refer to the ChangeDocumentation

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 181

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

- AUTOSAR confidential -

Legal disclaimer revised

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

- AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

3 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

- AUTOSAR confidential -

5 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

The goal of this document is to define the functional and non-functional requirements

Each requirement has its unique identifier. For any review annotations, remarks and/or questions please refer to this unique ID rather than chapter or page numbers!

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

SHOULD: This word, or the adjective "RECOMMENDED", mean that there

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the

be understood and the case carefully weighed before implementing any

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the

MUST NOT: This phrase means that the definition is an absolute prohibition of

may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

particular behavior is acceptable or even useful, but the full implications should

In requirements, the following specific semantics are used

Conventions specification due to legal issues.

the specification due to legal constraints.

<span id="page-4-0"></span>**1 Scope of document**

<span id="page-4-2"></span>**2.1 Conventions used**

specified in [DOC\_TPS\_STD].

document are to be interpreted as:

of the specification.

choosing a different course.

behavior described with this label.

specification.

<span id="page-4-1"></span>on the AUTOSAR I-PDU-Multiplexer module (IPduM).

**2 How to read this document**

- AUTOSAR confidential -

product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

The requirement structure is defined in TPS\_StdT\_00077, see **[DOC\_TPS\_STD]**.

feature the option provides).

<span id="page-5-0"></span>**2.2 Requirement structure**

6 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

- AUTOSAR confidential -

7 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

<span id="page-6-0"></span>**3 Acronyms and abbrevations**

*Acronym: Description:*

Multi-PDU-to-Container Mapping

These are definitions made by AUTOSAR IPduM.

PCI "Protocol Control Information"

PDU "Protocol Data Unit"

SDU "Service Data Unit"

(DOC\_LAYERD\_ARCH)

(DOC\_LAYERD\_ARCH).

(DOC\_LAYERD\_ARCH).

contained I-PDU I-PDU being transported inside a Container I-PDU

Container I-PDU I-PDU serving as the Container collecting several I-PDUs to be transported together (e.g. in one frame) dynamic part According to the value of the selector field some parts of the

part must not necessarily be contiguous.

multiplexed I-PDU I-PDU multiplexing means using the same PCI of an I-PDU with

A description can be found on page 04-51 ff of

A description can be found on page 04-51 ff of

operations and for internal routing purposes.

A description can be found in chapter 4 of

selector field The selector field is part of a multiplexed I-PDU. It consists of

static part Some parts/signals of the I-PDU may be the same regardless of

of the multiplexed part of the I-PDU.

must not necessarily be contiguous.

module. The I-PDU Router can be utilized for gateway

contiguous bits. The value of the selector field selects the layout

the selector field. Such a part is called *static part*. The static part

PduR Module that transfers I-PDUs from one module to another

I-PDU have a different layout. These parts of the I-PDU that can contain different signals are called *dynamic part*. The dynamic

more than one unique layout of its SDU. A selector field is a part of the SDU of the multiplexed I-PDU. It is used to distinguish the

different layouts of the multiplexed I-PDUs from each other

Multi-PDU-to-Container Mapping means using the same Container I-PDU with more than one contained I-PDU. To be able to recognize each I-PDU at reception a header containing an ID and the length is placed in front of each contained I-PDU.

- AUTOSAR confidential -

8 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

<span id="page-7-0"></span>**4 Functional Overview**

layered architecture.

each other.

communication system.

The AUTOSAR IPduM is placed next to the PduR-Module within the AUTOSAR

**Figure 1: Placement of the IPduM in the AUTOSAR layered architecture.**

I-PDU multiplexing means using the same PCI of an I-PDU with more than one unique layout of its SDU. A selector field is a part of the SDU of the multiplexed I-PDU. It is used to distinguish the different layouts of the multiplexed I-PDUs from

Multiplexing of I-PDUs is currently known from CAN, but is not restricted to this

The I-PDU Multiplexer Module is responsible to combine appropriate I-PDUs received from COM via IPDU-router to new, multiplexed I-PDUs sent back to the I-PDU Router on sender-side. On receiver-side it is responsible to interpret the

separated I-PDUs by taking into account the value of the selector field.

content of multiplexed I-PDUs and provide COM via IPDU-router with its appropriate

- AUTOSAR confidential -

SRS\_IpduM\_02800, SRS\_IpduM\_02801, SRS\_IpduM\_02802, SRS\_IpduM\_02803, SRS\_IpduM\_02804, SRS\_IpduM\_02806, SRS\_IpduM\_02807, SRS\_IpduM\_02808, SRS\_IpduM\_02809, SRS\_IpduM\_02810, SRS\_IpduM\_02811, SRS\_IpduM\_02812, SRS\_IpduM\_02813, SRS\_IpduM\_02814, SRS\_IpduM\_02815, SRS\_IpduM\_02816, SRS\_IpduM\_02817, SRS\_IpduM\_02818,

SRS\_IpduM\_02820, SRS\_IpduM\_02821, SRS\_IpduM\_02822, SRS\_IpduM\_02823, SRS\_IpduM\_02824, SRS\_IpduM\_02825,

SRS\_IpduM\_02819

SRS\_IpduM\_02826

9 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

*Description:* The size in bits of the selector field shall be configurable in a range of one bit

**6.1.1.1 [SRS\_IpduM\_02800] For a multiplexed I-PDU there shall be exactly one** 

*Description:* For a multiplexed I-PDU there shall be exactly one selector field.

**6.1.1.2 [SRS\_IpduM\_02801] The size in bits of the selector field shall be** 

<span id="page-8-0"></span>**5 Requirements Tracing**

communication shall support mapping of

transferrable protocol

communication shall support to aggregate multiple PDUs to one PDU dynamically

<span id="page-8-1"></span>**6 Requirements Specification** 

<span id="page-8-2"></span>**6.1 Functional Requirements**

<span id="page-8-3"></span>**6.1.1 Configuration**

⌈

⌈

**selector field**

*Type:* Valid

**configurable** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01560)

*Rationale:* reduce complexity

signals into

data units

RS\_BRF\_01560 AUTOSAR

RS\_BRF\_01716 AUTOSAR

**Requirement Description Satisfied by**

- AUTOSAR confidential -

and 16 bits.

sufficient. *Use Case:* A four-way multiplexing requires two bits

*Dependencies:* SRS\_IpduM\_02803

**shall be configurable**

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**compile time**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌈

⌈

⌈

*Rationale:* The size of the selector field should be according to the number of different

**6.1.1.3 [SRS\_IpduM\_02802] The position of the selector field within the PDU** 

*Description:* The position of the selector field within the PDU shall be configurable. The configuration shall follow the following rules:

*Rationale:* Downwards compatibility. Do not change layout of static signals when turning an I-PDU into a multiplexed I-PDU. *Use Case:* Some CAN messages became multiplexed messages because the space

**6.1.1.4 [SRS\_IpduM\_02815] The position and the size shall be configurable at** 

*Rationale:* Minimize configuration overhead by requiring only compile time configuration

**6.1.1.5 [SRS\_IpduM\_02803] It shall be possible not to assign a SDU layout to** 

*Description:* The number of possible multiplexed SDUs within a I-PDU is 2<sup>n</sup>

these unused selector field values. *Rationale:* 1) Usage of an arbitrary number of multiplexed layouts that is not necessarily a power of 2.

*Description:* The position and the size shall be configurable at compile time.

*Dependencies:* SRS\_IpduM\_02801, SRS\_IpduM\_02802

**the unused selector field values**

somewhere in the PDU without moving the 'old' signals.

 contiguous bits static size

states of the multiplexer required. Typically a four-bit selector field is

was not sufficient for a new signal anymore. The selector field was placed

the size in bits of the selector field. In some cases not all possible selector field values are needed and it shall be possible not to assign a SDU layout to

2) To specify the selector field with some reserved values to allow an

10 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

- AUTOSAR confidential -

AUTOSAR CP R19-11

, where n is

extension of the multiplexed layouts in the future maintaining backwards

compatibility.

**static layout shall be configurable**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**zero bits long**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01560)

<span id="page-10-0"></span>⌋ (RS\_BRF\_01560)

**6.1.2 Initialization**

⌋ (RS\_BRF\_01560)

*Dependencies:* SRS\_IpduM\_02808

*Dependencies:* SRS\_IpduM\_02804

**from the COM configuration**

*Rationale:* Reuse of existing COM functionality

⌋ (RS\_BRF\_01560)

⌈

⌈

⌈

*Use Case:* If three different I-PDU layouts are needed at least a two bit selector field

**6.1.1.6 [SRS\_IpduM\_02804] For each used selector field value a dynamic and** 

*Description:* For each used selector field value a dynamic layout shall be configurable. The static part shall be configurable per I-PDU. *Rationale:* If a selector field is introduced to a PDU this allows to leave not-multiplexed signals unchanged (downward compatibility). *Use Case:* A selector field is attached to a PDU which is currently not multiplexed. The

**6.1.1.7 [SRS\_IpduM\_02808] It shall be possible that the static part of a I-PDU is** 

*Description:* It shall be possible that the static part of a I-PDU is zero bits long.

*Rationale:* It should be possible to multiplex the whole I-PDU. *Use Case:* BMW service messages do not use a static part

layout of some of the 'old' signals should not be changed

has to be spent (four-way multiplexer)

11 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**6.1.2.1 [SRS\_IpduM\_02809] The initial values of the static part shall be derived** 

configuration. The initial value of the dynamic part shall be derived from the

COM configuration regarding the initial value of the selector field.

*Description:* The initial values of the static part shall be derived from the COM

- AUTOSAR confidential -

12 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**6.1.3.2 [SRS\_IpduM\_02816] On sender side the IPduM shall combine the static** 

<span id="page-11-0"></span>The selector field is initialized like a normal COM signal within the dynamic part.

**6.1.3.1 [SRS\_IpduM\_02806] The three parts of each multiplexed I-PDU must not** 

*Description:* Each multiplexed I-PDU consists of three different parts. These parts must

3. static part (optional, see SRS\_IpduM\_02808)

For signals within these parts the normal signal placing rules apply, as

The dynamic part consists of two subparts D1 and D2

 The static part consists of three subparts S1, S2 and S3. S1, S2 and S3 contain signals which are not multiplexed

Example (m1, m2, … is a signal within the dynamic part of a I-PDU):

For each dynamic subpart a different signal layout may be configured. Then different signals shall be sent out according to the selector field value.

All individual signals of the multiplexed I-PDUs shall be sent and received

D1 and D2 contain different signals according to the selector field

not necessarily be contiguous.

defined in (DOC\_SWS\_COM).

SF is the selector field

like non multiplexed COM signals.

**and the appropriate dynamic part within IPduM**

value (see next table)

*Use Case:* This behaviour is currently used in Volkswagen ECUs.

1. selector field 2. dynamic part

*Rationale:* Backwards compatibility to current solutions.

Example:

*Dependencies:* SRS\_IpduM\_02804

*Supporting Material:* --

⌋ (RS\_BRF\_01560)

⌈

Note:

⌈

**6.1.3 I-PDU Multiplexing**

*Type:* Valid

**necessarily be contiguous**

- AUTOSAR confidential -

AUTOSAR CP R19-11

S1 SF D1 S2 D2 S3

0 m1 M2 m3 m4 m5 m6 m7 1 m8 m9 m10 m11 m12 m13 m14

selector field value D1 -layout D2 layout

2 m15 m16 m17 m18

*Description:* On sender side the IPduM combines the static and the appropriate dynamic

multiplexed I-PDU is sent to the lower layer via the PduR.

Implementation of I-PDU multiplexing next to PduR.

*Dependencies:* SRS\_IpduM\_02811, SRS\_IpduM\_02814, SRS\_IpduM\_02810

**6.1.3.3 [SRS\_IpduM\_02819] There shall be no queuing of transmission** 

*Description:* Unless a transmission request for an I-PDU of the IPduM is either

*Rationale:* Avoid IPduM internal queuing of transmission requests

a) confirmed by the underlying layer b) has got an internal timeout

**6.1.3.4 [SRS\_IpduM\_02811] There shall be three different triggering conditions configurable that define when the combined multiplexed I-PDUs are** 

*Description:* On sender side the IPduM combines the dynamic and static part after

the lower layer (via the PduR).

new dynamic part

static part

The internal timeout shall be configurable per I-PDU.

part within IPduM after receiving the I-PDUs from the PduR. When the configured triggering condition (see SRS\_IpduM\_02811) is fulfilled the

every other transmission request to the same I-PDU shall result in an error.

receiving them from COM. There shall be three different triggering conditions configurable that define when the combined multiplexed I-PDUs are sent to

SEND\_ON\_STATIC – the I-PDU will be sent after receiving a new

SEND\_ON\_DYNAMIC – the I-PDU will be sent after receiving a

SEND\_ALWAYS – the I-PDU will be sent always after receiving a

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌈

⌈

*Rationale:* Having a static and a dynamic part.

**requests on sender side**

*Dependencies:* SRS\_IpduM\_02816

**sent to the lower layer**

*Dependencies:* SRS\_IpduM\_02810

13 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

new static or new dynamic part *Rationale:* Implementation of I-PDU multiplexing in an own module next to PduR.

- AUTOSAR confidential -

Note:

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

14 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

COM knows only about the dynamic and static part as (source) I-PDUs and not about the combined multiplexed I-PDU. COM can only guarantee the minimum temporal distance of the source I-PDUs. Therefore the minimum temporal distance for the multiplexed IPDU might be violated, for example if two different dynamic source

**6.1.3.5 [SRS\_IpduM\_02817] On receiver side the IPduM extracts the static and** 

*Description:* On receiver side the IPduM extracts the static and dynamic parts of the

**6.1.3.6 [SRS\_IpduM\_02818] The IPduM confirms to COM the static part of the** 

*Description:* After receiving send confirmations from the PduR the IPduM confirms to

**6.1.3.7 [SRS\_IpduM\_02814] The confirmation shall depend upon selector field**

*Description:* On I-PDU Multiplexing the same I-PDU-ID is sent out with different signal

*Rationale:* Ensure that confirmations are valid according to the selector field value.

I-PDUs must be ensured by the IpduM.

Implementation of I-PDU multiplexing next to PduR.

to value of the selector field.

Implementation of I-PDU multiplexing next to PduR.

standard IPDUs via the PduR.

multiplexed I-PDU received from the PduR and sends them to COM as

In an optimization implementation it shall be allowed to send the I-PDU

COM the static part of the multiplexed I-PDU and the dynamic part according

layouts. This must be considered while implementing the confirmation handling. That is the confirmation given by the IpduM to the upper layer shall match the correct transmission request of the multiplexed I-PDU instance.

Since the confirmations of the underlying layer are given per multiplexed I-PDU the correct assignment of these confirmations to the multiplexed

I-PDUs are sent, having SEND\_ON\_DYNAMIC mode configured.

**dynamic parts of the multiplexed I-PDU**

directly to COM.

**multiplexed I-PDU and the dynamic part**

*Rationale:* Having a static and a dynamic part.

*Dependencies:* SRS\_IpduM\_02813, SRS\_IpduM\_02814

*Rationale:* Having a static and a dynamic part.

- AUTOSAR confidential -

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01716)

bits.

frame sizes.

⌋ (RS\_BRF\_01716)

⌋ (RS\_BRF\_01716)

<span id="page-14-0"></span>⌋ (RS\_BRF\_01560)

⌈

⌈

⌈

*Dependencies:* SRS\_IpduM\_02810, SRS\_IpduM\_02813

<span id="page-14-1"></span>**6.1.4.1 [SRS\_IpduM\_02820] Dynamic I-PDU Mapping**

Mapping.

of enhanced bandwidth.

*Use Case:* Efficient transmission of small PDUs of high bandwidth busses

IpduM on Transmission side.

*Dependencies:* A Container-PDU shall either support static or dynamic mapping (see [SRS\\_IpduM\\_02825\)](#page-16-5) but no mixture.

**6.1.4.2 [SRS\_IpduM\_02821] The temporal order of I-PDUs shall be preserved**

*Description:* The temporal order in which the I-PDUs are extracted from a Container PDU

*Rationale:* Multi-PDU-to-Container Mapping shall have no effect on the order, thus avoiding problems e.g. with sequence counters *Use Case:* Temporal order of instances of the same I-PDU must not be changed

**6.1.4.3 [SRS\_IpduM\_02822] Two different Header Sizes shall be supported**

*Description:* The Multi-PDU-to-Container Mapping shall support headers of 64 bits and 32

*Rationale:* On Ethernet 64 bits are used which is not suitable for busses with smaller

*Use Case:* 64 bits header size on Ethernet, 32 bits on all other busses.

*Description:* One or more I-PDUs shall be mappable to a Container-PDU. If an I-PDU is

*Rationale:* Mapping multiple PDUs to one frame reduces bus load by improving usage

mapped to a Container, it shall be subject to the Multi-PDU-to-Container

and passed to upper layer shall be the same as they have been passed to

**6.1.4 Dynamic I-PDU to Container Mapping**

15 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

- AUTOSAR confidential -

**6.1.4.4 [SRS\_IpduM\_02823] The position of I-PDUs inside a Container shall be** 

*Description:* The position of I-PDUs inside a Container PDU only depends on the size of

*Rationale:* To avoid overhead on the bus a Container PDU only contains I-PDUs

**6.1.4.5 [SRS\_IpduM\_02824] The ID used in the header shall be independent of** 

*Description:* Generally, the position of I-PDUs inside a Container PDU depends on the

respect to their occurrence (earliest first, a.s.o) *Rationale:* Receiving ECUs shall be able to extract contained I-PDUs independently of the actual Container they are received in. *Use Case:* Efficient transmission of small I-PDUs on high bandwidth buses. If using

**6.1.4.6 [SRS\_IpduM\_02826]**⌈ **The position of I-PDUs inside a Container shall** 

*Rationale:* Generally, the position of I-PDUs inside a Container PDU depends on the

*Description:* The position of I-PDUs inside a Container shall be dynamic.

their occurrence (earliest first, a.s.o).

*Use Case:* Efficient transmission of small I-PDUs on high bandwidth buses. If using

Additionally,

*Use Case:* Efficient transmission of small I-PDUs on high bandwidth busses

actually beeing transmitted.

the payload and headers of I-PDUs that have been added earlier.

size of the payload and headers of I-PDUs that have been added earlier. Additionally, the position could be influenced, if using priorities for I-PDUs. I-PDUs with decreasing priority are put one after another in the Container PDU and I-PDUs with the same priority are put to the Container I-PDU with

size of the payload and headers of I-PDUs that have been added earlier.

the position could be influenced, if using priorities for I-PDUs. I-PDUs with decreasing priority are put one after another in the Container PDU and I-PDUs with the same priority are put to the Container I-PDU with respect to

priority, grant availability in the network of high priority I-PDUs.

priority, grant availability in the network of high priority I-PDUs.

**dynamic**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**the Container**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**be dynamic**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01716)

⌋ (RS\_BRF\_01716)

⌋ (RS\_BRF\_01716)

⌈

⌈

16 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

- AUTOSAR confidential -

<span id="page-16-0"></span>**6.1.5 Static I-PDU to Container Mapping**

*Type:* Draft

*Supporting Material:* --

**6.1.7 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01560)

**6.1.6 Shutdown Operation**

<span id="page-16-1"></span>⌋ (RS\_BRF\_01716)

⌈

⌈

<span id="page-16-5"></span>**6.1.5.1 [SRS\_IpduM\_02825] Static I-PDU Mapping**

<span id="page-16-2"></span>Actual no special shutdown operations are required.

<span id="page-16-3"></span>Actual no special fault operations are required.

**6.2 Non-Functional Requirements** 

<span id="page-16-4"></span>**6.2.1 Timing Requirements / Resource Usage**

*Description:* Multiple I-PDUs shall be mappable to a static position into a Container-PDU.

*Rationale:* Support scenarios of Container Mapping where no header shall be used to

same position of the Container-PDU.

*Use Case:* Efficient transmission of small PDUs of high bandwidth busses

*Dependencies:* A Container-PDU shall either support static or dynamic mapping (see [SRS\\_IpduM\\_02820\)](#page-14-1) but no mixture.

If an I-PDU is mapped statically to a Container it is always transported in the

reduce bandwidth in case always all contained PDU shall be sent.

17 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

**6.2.1.1 [SRS\_IpduM\_02807] The I-PDU Multiplexer module shall be designed in** 

*Description:* The I-PDU Multiplexer module shall be designed in a way that it does not

*Rationale:* Do not put additional load on systems that do not require I-PDU-multiplexing.

produce any additional runtime compared to normal COM signal processing. To reach this goal it may be required to make I-PDU multiplexing a precompile time option. This assumption can be made if necessary.

**a way that it does not produce any additional runtime**

*Use Case:* DC and Volvo do not plan to use I-PDU-multiplexing

- AUTOSAR confidential -

18 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

<span id="page-17-0"></span>**6.3 Requirements to other modules**

**them from the lower layer**

**6.3.1.1 [SRS\_IpduM\_02810] The PduR shall be configured to send parts of** 

*Description:* The PduR shall be configured to send parts of multiplexed I-PDUs to the

IPduM after they were received from COM on sender side.

**confirmations related to multiplexed I-PDUs to IPduM after receiving** 

*Description:* The PduR shall be configured to send confirmations related to multiplexed

**6.3.1.3 [SRS\_IpduM\_02812] The PduR shall be configured to send multiplexed** 

**I-PDUs for de-multiplexing to the IPduM after they were received from** 

*Description:* The PduR shall be configured to send multiplexed I-PDUs for de-multiplexing

to the IPduM after they were received from the lower layer.

I-PDUs to IPduM after receiving them from the lower layer.

**multiplexed I-PDUs to the IPduM on sender side**

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Dependencies:* SRS\_IpduM\_02811, SRS\_IpduM\_02814, SRS\_IpduM\_02816

**6.3.1.2 [SRS\_IpduM\_02813] The PduR shall be configured to send** 

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Rationale:* Implementation of I-PDU multiplexing next to PduR.

*Dependencies:* SRS\_IpduM\_02814, SRS\_IpduM\_02816, SRS\_IpduM\_02818

<span id="page-17-1"></span>**6.3.1 Configuration of PduR**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**the lower layer**

*Dependencies:* SRS\_IpduM\_02810

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌋ (RS\_BRF\_01560)

⌈

⌈

⌈

- AUTOSAR confidential -

19 of 19 Document ID 181: AUTOSAR\_SRS\_IPDUMultiplexer

<span id="page-18-0"></span>**7 References**

<span id="page-18-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_SWS\_COM.pdf

**[DOC\_LAYERD\_ARCH]** Layered Software Architecture AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[DOC\_SWS\_COM]** Specification of Communication

**[DOC\_TPS\_STD]** Standardization Template AUTOSAR\_TPS\_ StandardizationTemplate.pdf

- AUTOSAR confidential -