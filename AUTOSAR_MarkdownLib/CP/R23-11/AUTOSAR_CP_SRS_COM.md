**Document Title** Requirements on Communication

**Document Change History**

• Editorial changes

• Editorial changes

• No content changes

• No content changes

replication

published

• editorial changes

• editorial changes

• Removed I-PDU counter and I-PDU

development of CP Software Clusters

• changed Document Status from Final to

• restricted I-PDU groups to contain only

PDUs with the same direction

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added support for independent

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**Document Identification No** 2

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• added support for Large Data COM

• added support for Sender/ Receiver

• Updates with respect to the requirement

• several minor changes and bug-fixes

• clarification and minor extensions of

• clarification and extension of transfer

• added retry mechanism for failed

• Added support for large data types

• Added support for communication

• Revised mode management interface

• Document meta information extended

• Requirements for Transmission Modes

• nearly all requirements slightly changed

• Small layout adaptations made

• updated signal group definition

• "Advice for users" revised

• Legal disclaimer revised

changed,

Administration • Initial release

2 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

• "Revision Information" added

transmission requests

• Legal disclaimer revised

• Legal disclaimer revised

transmission mode usage and activation

• updated to support CAN FD

Serialization

• editorial changes

• Formal updates

tracing

properties

protection

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.2 Functional Requirements applicable for AUTOSAR COM and Large-](#page-9-0)

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.2.2 Interface between AUTOSAR COM and LargeDataCOM and](#page-10-0)

[4.3.7 Interface between the AUTOSAR COM module and the lower](#page-23-1)

[5 Requirements Tracing](#page-29-0) 30

[6 References](#page-31-0) 32

4 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

[4.3.8 Support of Large Data Types](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [4.3.9 Signal status information](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [4.4 AUTOSAR LargeDataCOM specific functional requirements](#page-27-0) . . . . . . . 28 [4.5 Non-Functional Requirements \(Qualities\)](#page-28-0) . . . . . . . . . . . . . . . . . . 29

[DataCOM](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Configuration](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.2.3 Support of Large Data Types](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [4.2.4 CP Software Clusters](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 AUTOSAR COM specific functional requirements](#page-14-0) . . . . . . . . . . . . . 15 [4.3.1 General requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3.2 Initialization](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3.3 Signal and I-PDU Transmission](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [4.3.4 Signal invalidation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.3.5 I-PDU Groups and Mode Changes](#page-20-0) . . . . . . . . . . . . . . . . 21 [4.3.6 Packing signals into I-PDUs](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24

[the lower layer \(PDU-Router\)](#page-10-0) . . . . . . . . . . . . . . . . . . . 11

[layer \(PDU-Router\)](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirement structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

on the modules AUTOSAR COM and LargeDataCOM.

AUTOSAR ECU SW Architecture is defined in [\[2\]](#page-31-2).

The focus of this document is to specify:

The focus is NOT to specify:

**Constraints**

medium priority.

The following specification is to define the functional and non-functional requirements

This Software Requirement Specification (SRS) of AUTOSAR COM is based on the [\[1\]](#page-31-1)

The location of the AUTOSAR COM and LargeDataCOM modules within the whole

• The editor and the rule checker for the input of the AUTOSAR COM and Large-DataCOM modules implementation. However the rule checker must use the rules

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

and only defines add-ons to this ISO specification or different behavior.

• the behavior of the AUTOSAR COM and LargeDataCOM

• the interfaces of the AUTOSAR COM and LargeDataCOM

• the rules to check the consistency of the configuration input

• the input of the generator and its configuration input

for the configuration in/out defined by [\[3\]](#page-31-3) and [\[4\]](#page-31-4).

<span id="page-5-0"></span>**2 Conventions to be used**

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

6 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[5\]](#page-31-5)).

Traceability ([\[5\]](#page-31-5)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

7 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

provides.)

<span id="page-6-0"></span>**2.2 Requirement structure**

The requirement structure is defined in TPS\_STDT\_00077.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[6\]](#page-31-6).

**Abbreviation / Acronym: Description:**

LOM Listen Only Mode

The glossary below includes acronyms and abbreviations relevant to SRS COM that

I-PDU Interaction Layer Protocol Data Unit (assembled and disassembled in AUTOSAR

I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send or receive) in COM

L-PDU Data Link Layer Protocol Data Unit (assembled and disassembled in AUTOSAR Hardware Abstraction layer, see [\[2\]](#page-31-2)).

signal group A signal group refers to a set of signals that must always be kept together in a

for the COM generation process. **Table 3.1: Acronyms and abbreviations used in the scope of this Document**

8 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

• A signal can belong to at most one signal group

signal A signal in the AUTOSAR COM context is equal to a message in [\[1\]](#page-31-1).

AUTOSAR signal.

COM), consists of one or more signals (see below and [\[2\]](#page-31-2)).

An AUTOSAR signal is carried by one or more signals in COM. The

• A signal group can not belong to more than exactly one I-PDU • Signal groups do not overlap each other within an I-PDU

• Signal groups may contain no signals ("may be empty").

transformation from an AUTOSAR signal to a signal in COM is carried out by the RTE. Typically the transformation preserves the syntax of the data. However, in the case of complex data types the transformation may change the syntax of the signal. Therefore a signal in AUTOSAR COM is not always the same as an

common I-PDU. A Signal group is used to guarantee the consistent transfer of AUTOSAR composite data types. A signal group has the following properties:

• Signal groups are a contiguous set of signals which belong to this group, however it is possible to have unused bits ("holes") within a group.

The grouping of signals to signal groups is assumed to be provided as an input

<span id="page-8-0"></span>**4 Requirements Specification**

and LargeDataCOM.

Router.

<span id="page-8-1"></span>**4.1 Functional Overview**

ComProxy [\[8\]](#page-31-8))

fication

Main-Features of AUTOSAR COM are:

This chapter describes all requirements driving the work to define the AUTOSAR COM

The AUTOSAR COM and LargeDataCOM are located between RTE and the PDU

• provision of signal oriented data interface for its users (e.g. RTE [\[7\]](#page-31-7), SwCluC-

• sending of signals according to transmission type as specified in the VFB speci-

• communication transmission control (start/stop of I-PDU groups)

• guarantee of minimum distances between transmission requests

• packing and unpacking of AUTOSAR signals to I-PDUs to be transmitted

• provision of dedicated signal oriented data interface for its users (e.g. RTE,

9 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

• monitoring of receive signals (signals timeout)

• provision of initialization-values and update-Indications

• supporting large and dynamical length data types

• monitoring of transmit confirmations

• different notification mechanisms

• filter mechanisms for incoming signals

• endianness conversion + sign extension

Main-Features of AUTOSAR LargeDataCOM are:

• support of large and dynamic signals

• support of IF- and TP-communication

• supports just one signal per I-PDU

• supports just opaque byte arrays

SwCluCLdComProxy)

<span id="page-9-0"></span>**4.2 Functional Requirements applicable for AUTOSAR COM and**

The chapter Configuration deals with the configurable parameters / functionalities of

This chapter deals only with general configuration requirements, the requirements for configuration of a single feature are defined within the requirement of the feature itself.

<span id="page-9-3"></span>**[SRS\_Com\_02040] AUTOSAR COM and LargeDataCOM shall be configured by**

<span id="page-9-2"></span>**[SRS\_Com\_00177] AUTOSAR COM and LargeDataCOM shall support multiple**

communication at the following different stages:

• Pre-Compile-Time

• Post-build-Time

**–** Load-able Configuration **–** Multiple configuration sets

• Link Time

defined in [\[3\]](#page-31-3).

AUTOSAR COM and LargeDataCOM shall allow the configuration of

The configuration parameters must be organized in a way to be able to be changed in all the different stages, e.g. one OEM might select to configure

The concrete set of parameters which are configurable in which state shall be

It must be possible to configure the handled bus frames after compile- or build-time, for example when reusing an ECU within another vehicle product

pre-compile time while another will configure post-build time.

line with different and incompatible communication layouts. 5

10 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

*Rationale:* Guarantee flexibility of using the AUTOSAR COM and LargeDataCOM.

*Rationale:* Having a unique configuration language within AUTOSAR. *Use Case:* Configuration of AUTOSAR COM and LargeDataCOM

AUTOSAR COM and LargeDataCOM shall be configured by using XML as

It is up to the [\[3\]](#page-31-3) and [\[4\]](#page-31-4) to define the configuration parameters themselves.

configuration language as defined by ECU Configuration Template.

**LargeDataCOM**

the AUTOSAR COM and LargeDataCOM.

**using XML as configuration language** d

[\[9\]](#page-31-9)

c*[\(RS\\_BRF\\_01616,](#page-29-1) [RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-9-1"></span>**4.2.1 Configuration**

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

**configuration stages** d

4

<span id="page-10-2"></span>**[SRS\_Com\_02067] AUTOSAR COM and LargeDataCOM shall define rules for**

*Rationale:* Needed to make sure that the generator only works with correct configuration

<span id="page-10-0"></span>**4.2.2 Interface between AUTOSAR COM and LargeDataCOM and the lower layer**

[\[1\]](#page-31-1) leaves the interface between COM and the lower layers undefined. In AUTOSAR the only lower layer that COM and LargeDataCOM interfaces to is the PDU Router. The interfaces refer to the definitions in [\[10\]](#page-31-10). The requirements are derived from [\[10\]](#page-31-10).

<span id="page-10-1"></span>**[SRS\_Com\_02043] AUTOSAR COM and LargeDataCOM shall provide a receive**

the lower layer (PDU-Router) after an I-PDU has been received. The name of the function has to be Com\_RxIndication for COM and

11 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

LdCom\_RxIndication for LargeDataCOM.

*Rationale:* Basic functionality of a communication layer

*Use Case:* Receiving a PDU by the lower layer

[\[10\]](#page-31-10)

c*[\(RS\\_BRF\\_01056,](#page-29-4) [RS\\_BRF\\_01544\)](#page-29-2)*

AUTOSAR COM and LargeDataCOM shall provide a function that is called by

The period of I-PDUs must not be negative.

A set of rules needs to be specified that enable the Configuration Editor to reject inconsistent configurations or configurations that cannot be implemented.

These rules shall be defined in the SWS and shall be implemented by the

The configuration must not contain overlapping signals within one I-PDU.

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_01120\)](#page-29-3)*

files.

–

**checking the consistency of configuration data** d

Configuration Editor.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

**(PDU-Router)**

**indication function** d

*Dependencies:* –

*Description:*

*Supporting Material:*

<span id="page-11-1"></span>**[SRS\_Com\_02044] AUTOSAR COM and LargeDataCOM shall provide a transmit**

<span id="page-11-2"></span>**[SRS\_Com\_02045] AUTOSAR COM and LargeDataCOM shall provide a function**

**to request the transmit buffer data for lower layer triggered transmission** d

LdCom\_TriggerTransmit for LargeDataCOM.

LdCom\_TxConfirmation for LargeDataCOM.

AUTOSAR COM and LargeDataCOM shall provide a function that is called by the lower layer (PDU-Router) after an I-PDU has been transmitted on the

AUTOSAR COM and LargeDataCOM shall provide a function that is called by the lower layer (PDU-Router) when an I-PDU shall be transmitted. Within this function, AUTOSAR COM and LargeDataCOM shall copy the contents of its

This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table it self or

This function is also used by the FlexRay Interface for requesting PDUs to be

I-PDU transmit buffer to the L-PDU buffer given by the calling layer. The name of the function has to be Com\_TriggerTransmit for COM and

sent in the static part (synchronous to the FlexRay global time).

AUTOSAR COM and LargeDataCOM shall support signals larger than the N-PDUs of the underlying busses. For these large signals also a dynamic length shall be sup-

12 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

ported. The requirements of this chapter define the support of these data types.

The name of the function has to be Com\_TxConfirmation for COM and

**confirmation function** d

network.

[\[10\]](#page-31-10)

c*[\(RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_01072\)](#page-29-5)*

*Rationale:* Basic functionality of a communication layer

*Rationale:* Basic functionality of a communication layer

a received LIN header.

*Use Case:* Transmitting a PDU on the network.

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

[\[10\]](#page-31-10)

<span id="page-11-0"></span>**4.2.3 Support of Large Data Types**

*Dependencies:* –

<span id="page-12-0"></span>**[SRS\_Com\_02091] AUTOSAR COM and LargeDataCOM shall not support split-**

*Rationale:* The I-PDU shall be transported by the TP. The TP will work on N-PDU level,

*Description:* AUTOSAR COM and LargeDataCOM shall only support dynamic length signals

*Rationale:* It would be possible to also add support for bit length dynamical length signals,

<span id="page-12-1"></span>**[SRS\_Com\_02095] AUTOSAR COM and LargeDataCOM shall use the TP to frag-**

the PduR to the underlying TPs using the PduR's TP-APIs.

*Rationale:* There is no need to reinvent fragmentation since the existing TP modules

5

13 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

already supports this.

not mean "normal signals" (e.g. UINT8[n] type).

All large signals must be transported using the TP. Note that large signals does

Therefore AUTOSAR COM and LargeDataCOM shall route all large signals via

Note: Signals with static length and equal or less length than 8 bytes are transported in L-PDUs on CAN and LIN. In case of CAN FD this range is extended up to 64 bytes. On FlexRay this is valid for signals with length equal to or less than 254 bytes. Also dynamic length signals may be transported without TP as long as the maximum length does not exceed the bus specific limits.

*Use Case:* This restriction is made because actually there is no strong use-case that requires non byte-array data for large signals. *Dependencies:* [\[SRS\\_Com\\_02091\]](#page-12-0), [\[SRS\\_Com\\_02092\]](#page-24-1), [\[SRS\\_Com\\_02093\]](#page-24-2)

and therefore can fragment the I-DPU into a number of N-PDUs

Large signals supported by AUTOSAR COM and LargeDataCOM shall never be split into different I-PDUs, but it shall be supported that an I-PDU can be

**ting of large signals into different I-PDUs** d

split into different N-PDUs

*Dependencies:* [\[SRS\\_Com\\_02092\]](#page-24-1), [\[SRS\\_Com\\_02093\]](#page-24-2)

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01568,](#page-29-7) [RS\\_BRF\\_01544\)](#page-29-2)*

of type UINT8[n].

–

[\[11\]](#page-31-11)

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

**ment and reassemble large signals** d

*Use Case:* There is no use-case to have fragmentation on I-PDU level.

<span id="page-12-2"></span>**[SRS\_Com\_02094] Dynamic length signals must be of type UINT8n** d

but this will introduce unnecessary complexity

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:*

4

<span id="page-13-1"></span>**[SRS\_Com\_02097] AUTOSAR COM and LargeDataCOM shall support dynamical**

*Description:* The maximum length of this type of signal must be set in the configuration

*Use Case:* If LIN is used and if not maximum length is given, it must be assumed that the

**[SRS\_Com\_02114] AUTOSAR COM and LargeDataCOM shall support indepen-**

*Use Case:* Change of Ids w.r.t LdComIPdus/Com(Signal)Groups in Host Software Clusters

14 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

without rebuild of the Application Software Cluster.

The AUTOSAR COM and LargeDataCOM modules support independent and flexible implementation of CP Software Clusters. So it shall be possible to add/remove/change Signals without the need to rebuild the Software Cluster(s)

dynamical length signal is 4095 bytes.

For CAN TP it is no problem to have multiple users (DCM and COM) of the TP. On LIN TP there will be a problem sharing the TP since all TP communication is done through two specific (specified by LIN) frames. A workaround may be to use a specific NAD to differ between diagnostic communication and normal signal communication (containing large signal or dynamic length signal).

For FlexRay TP it is no problem to have multiple users (DCM and COM) of the

If not given all dynamic length signals can only be considered to be maximum length supported by the used TP and therefore buffers cannot be handled

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

*Rationale:* –

*Dependencies:* –

TP. *Dependencies:* [\[SRS\\_Com\\_02096\]](#page-25-0)

–

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

**signals with a static maximum length** d

efficient.

*Dependencies:* [\[SRS\\_Com\\_02098\]](#page-25-1)

–

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

–

**dent development of CP Software Clusters** d

in which they are used.

<span id="page-13-0"></span>**4.2.4 CP Software Clusters**

<span id="page-14-0"></span>**4.3 AUTOSAR COM specific functional requirements**

*Rationale:* This SRS is only an add-on to [\[1\]](#page-31-1) as an existing standard.

<span id="page-14-2"></span>**[SRS\_Com\_02037] AUTOSAR COM module shall be based on the functionality**

<span id="page-14-3"></span>**[SRS\_Com\_02078] The AUTOSAR COM module shall support endianness con-**

15 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

The AUTOSAR COM module shall support endianness conversion for the following data types defined in [\[7\]](#page-31-7) Table "C/C++ mapping from primitive

The AUTOSAR COM module shall be based on the functionality and APIs specified in [\[1\]](#page-31-1). Specifications not done there, respectively specifications of functionality different from that specified in the above mentioned document shall be defined in the AUTOSAR COM SRS and SWS specifications.

Features of [\[1\]](#page-31-1) which are not provided by the AUTOSAR COM module shall be

<span id="page-14-1"></span>**4.3.1 General requirements**

**and APIs of ISO-17356-4** d

defined in [\[3\]](#page-31-3).

AUTOSAR data-types"

[\[11\]](#page-31-11), [\[1\]](#page-31-1)

• uint16 • uint32 • sint16 • sint32 • float32 • float64 *Rationale:* ensure end to end data consistency

[\[12\]](#page-31-12), [\[7\]](#page-31-7)

*Description:*

*Supporting Material:*

**version** d

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01624\)](#page-29-8)*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-15-3"></span>**[SRS\_Com\_02086] The AUTOSAR COM module shall support sign-extension** d

receiver interface.

• sint8 • sint16 • sint32 *Rationale:* ensure end to end data consistency

[\[12\]](#page-31-12), [\[7\]](#page-31-7)

**within an I-PDU with a configurable value** d

configurable value (e.g. 0xFF).

This value shall be configurable per I-PDU.

Sign-Extension means, to map negative values of signed signals correctly, if the bit-size of the signal in an I-PDU received and the bit-size of the signal used in the interface of the receiving software component differ from each other. In this case, the size of the signal received shall be extended to the size of the

The AUTOSAR COM module shall support Sign-Extension for the following

data types defined in [\[7\]](#page-31-7) Table "C/C++ mapping from primitive":

<span id="page-15-2"></span>**[SRS\_Com\_02042] The AUTOSAR COM module shall fill unused areas/ bits**

*Rationale:* Limit impact of a wrong configuration, if a not used area of an I-PDU is wrongly

*Use Case:* For error detection purposes, all data values must be filled with a defined value.

This chapter deals with the add-ons to [\[1\]](#page-31-1) related to signal and I-PDU transmission.

16 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

The AUTOSAR COM module shall fill unused areas/ bits within an I-PDU with a

assigned to a signal this can be detected by the application SW component.

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01624\)](#page-29-8)*

<span id="page-15-0"></span>**4.3.2 Initialization**

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01616,](#page-29-1) [RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-15-1"></span>**4.3.3 Signal and I-PDU Transmission**

*Description:*

*Supporting Material:*

*Supporting Material:*

<span id="page-16-1"></span>**[SRS\_Com\_02083] The AUTOSAR COM module shall support multiple transmis-**

and a short description of those transmission modes.

*Rationale:* These modes are commonly used by all existing automotive bus systems.

<span id="page-16-0"></span>**[SRS\_Com\_02082] The AUTOSAR COM module shall support defining two differ-**

17 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

*Dependencies:* [\[SRS\\_Com\\_02082\]](#page-16-0), [\[SRS\\_Com\\_02084\]](#page-17-0), [\[SRS\\_Com\\_02080\]](#page-17-1)

*Rationale:* This is commonly used by many existing automotive bus systems.

*Dependencies:* [\[SRS\\_Com\\_02083\]](#page-16-1), [\[SRS\\_Com\\_02084\]](#page-17-0), [\[SRS\\_Com\\_02080\]](#page-17-1)

• **None:** No transmission

See also Use Cases in [\[11\]](#page-31-11).

The AUTOSAR COM module shall provide the transmission modes given in the following tabular for each I-PDU. It shows the transmission modes available

• **Periodic:** Transmissions occur indefinitely with a fixed period between them.

• **Mixed:** Periodic transmission with direct/n-times transmissions in between

Transmission modes "periodic", "mixed" are the same as already defined in [\[1\]](#page-31-1).

The AUTOSAR COM module shall provide the possibility to define two different transmission modes for each I-PDU. This shall also include the situation where only the parameters of a transmission mode are changed, e.g. different cycle

It shall be possible to switch between both Transmission Modes during runtime.

• **Direct / n-times:** Event driven transmission with n-1 repetitions

**sion modes** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

c*[\(RS\\_BRF\\_01592,](#page-29-9) [RS\\_BRF\\_01544\)](#page-29-2)*

**ent transmission modes for each I-PDU** d

times.

–

c*[\(RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_01592\)](#page-29-9)*

<span id="page-17-0"></span>**[SRS\_Com\_02084] The AUTOSAR COM module shall support a configurable sig-**

defined in [\[1\]](#page-31-1) reception filter algorithms (see [\[1\]](#page-31-1), Section 3.2.3).

*Rationale:* These modes are commonly used by many existing automotive bus systems.

<span id="page-17-2"></span>**[SRS\_Com\_02113] AUTOSAR COM shall support signal data based transmission**

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to enable the communication with a fixed communication matrix.

<span id="page-17-1"></span>**[SRS\_Com\_02080] The AUTOSAR COM module shall cancel outstanding repeti-**

*Rationale:* These modes are commonly used by many existing automotive bus systems.

5

18 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

A new send request called while existing repetitions are in progress shall cancel those outstanding repetitions and the transmission shall be started with

*Dependencies:* [\[SRS\\_Com\\_02082\]](#page-16-0), [\[SRS\\_Com\\_02083\]](#page-16-1), [\[SRS\\_Com\\_02084\]](#page-17-0),

c*[\(RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_01560,](#page-29-10) [RS\\_BRF\\_01592,](#page-29-9) [RS\\_BRF\\_01632\)](#page-29-11)*

*Dependencies:* [\[SRS\\_Com\\_02082\]](#page-16-0), [\[SRS\\_Com\\_02083\]](#page-16-1), [\[SRS\\_Com\\_02084\]](#page-17-0)

The functionality of signal data based selection mechanism of the two

transmission modes (see SRS\_Com\_02084) shall also be available when the data is provided via the uint8-array based API (see [\[SRS\\_Com\\_02112\]](#page-23-2)).

When the serialization of the data is done outside of the Com module and the uint8-array representation is passed to Com the transmission modes need to

To select one of the two transmission modes, the AUTOSAR COM module shall provide the possibility to attach a condition to each signal within an I-PDU separately. The possibilities to define those conditions shall be the same as

If all conditions defined for signals within one specific I-PDU evaluate to TRUE, one transmission mode shall be used for this I-PDU. In all other cases, the

The conditions shall be evaluated immediately every time a related signal or signal group is sent by RTE and the new transmission request shall be sent

**nal data based selection mechanism of the two transmission modes** d

other transmission mode shall be used.

using the new transmission mode already.

*Dependencies:* [\[SRS\\_Com\\_02082\]](#page-16-0), [\[SRS\\_Com\\_02083\]](#page-16-1), [\[SRS\\_Com\\_02080\]](#page-17-1)

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:* –

*Use Case:* –

–

c*[\(RS\\_BRF\\_01592,](#page-29-9) [RS\\_BRF\\_01544\)](#page-29-2)*

–

**tions in case of a new send request** d

**modes for configured serialized data** d

be selected as well.

[\[SRS\\_Com\\_02112\]](#page-23-2)

the new signal/signal group.

4

<span id="page-18-0"></span>**[SRS\_Com\_02046] The AUTOSAR COM module shall support immediate and de-**

PduRouter or is deferred to the COM main function context.

(For decryption of the codes in brackets refer to UML Model)

<span id="page-18-1"></span>**[SRS\_Com\_02089] The AUTOSAR COM module shall provide two configurable**

• No indication to its users (RTE, SwCluCComProxy)

19 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

Receiver-side the AUTOSAR COM module shall provide two (configurable)

• Indication to its users (RTE, SwCluCComProxy) -> AUTOSAR Software

The Com Users (RTE, SwCluCComProxy) shall have the opportunity to notify their environments about timeouts or the application shall be provided with a

It shall be configurable whether the signal based notification to its users is done either immediately within the I-PDU RxIndication/ TxConfirmation made by the

**ferred signal based notification to its users (e.g. RTE, SwCluCComProxy)** d

• Polling Mode only in Com (R3b-R1a-R1a) and

*Rationale:* To allow unpacking of signals in interrupt and polled modes

• Interrupt mode (R1b-R1a-R1a)

options if a signal timeout is detected

Component can use "spare values"

default value to avoid using outdated values.

*Use Case:* Unpacking of signals out of an I-PDU

UML diagram:

**options to handle signal timeouts** d

*Use Case:* see rationale

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01600\)](#page-29-12)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

–

<span id="page-19-2"></span>**[SRS\_Com\_02077] The AUTOSAR COM module shall support invalidation of sig-**

in the further processing.

functionality (e.g. sensor is faulty).

Starting a fail-safe routine if a sensor is broken.

Component can use "spare values"

functionality (e.g. sensor is faulty)

<span id="page-19-1"></span>**[SRS\_Com\_02079] The AUTOSAR COM module shall support an optional notifi-**

• No indication to its users (RTE, SwCluCComProxy) *Rationale:* The RTE shall have the opportunity to notify its environment about reduced

20 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

Starting a fail-safe routine if a sensor is broken.

Receiver-side the AUTOSAR COM module shall provide two (configurable) options if a sender indicates that it is not able to provide a valid value • Indication to its users (RTE, SwCluCComProxy) -> AUTOSAR Software

module.

*Dependencies:* [\[SRS\\_Com\\_02079\]](#page-19-1)

–

**cation when receiving invalidated data** d

See rationale,

–

*Dependencies:* [\[SRS\\_Com\\_02077\]](#page-19-2), [\[SRS\\_Com\\_02087\]](#page-20-1)

See rationale,

It shall be possible for the Com Users (RTE, SwCluCComProxy) on sender side to indicate that they are not able to provide a valid value (e.g. sensor is faulty). This shall be done by writing a per signal configurable invalid value (outside of the range of the valid values) into the I-PDU which is handled like a valid value

Therefore a special API shall be provided on the sender side AUTOSAR COM

The AUTOSAR Software Component shall have (via the RTE and / or SwCluCComProxy) the opportunity to notify its environment about reduced

<span id="page-19-0"></span>**4.3.4 Signal invalidation**

**nals at sender side** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-20-1"></span>**[SRS\_Com\_02087] The AUTOSAR COM module shall support an optional substi-**

Whether this substitution takes place shall be configurable.

<span id="page-20-2"></span>**[SRS\_Com\_02088] The AUTOSAR COM module shall support substituting the**

*Rationale:* It shall be possible to provide the application with a configurable value in case

This chapter collects the requirements for the definition and starting / stopping of I-PDU

21 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**last received value by the init value in case of a signal timeout** d

In case a signal is invalidated on sender-side and the receiver-side is configured in that way, that no indication is given to the upper layer, the AUTOSAR COM module shall substitute the invalid value by the init value.

It shall be possible to provide the application with a configurable value in case the signal value received is invalid and no indication is given up to the upper

In case a signal timeout is configured in that way, that no indication is given to the upper layer, the AUTOSAR COM module shall substitute the last received

value by the init value. Whether this substitution takes place shall be

of a signal timeout and no indication is given up to the upper layer.

**tution of received invalidated data** d

layer.

–

*Dependencies:* [\[SRS\\_Com\\_02077\]](#page-19-2), [\[SRS\\_Com\\_02079\]](#page-19-1)

configurable.

*Use Case:* See rationale

*Use Case:* see rationale

–

<span id="page-20-0"></span>**4.3.5 I-PDU Groups and Mode Changes**

*Dependencies:* –

c*[\(RS\\_BRF\\_01600\)](#page-29-12)*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

groups.

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-21-1"></span>**[SRS\_Com\_02090] The AUTOSAR COM module shall define a data-structure al-**

The AUTOSAR COM module shall define a data-structure that allows efficiently • starting and stopping of transmission and reception of multiple I-PDU groups • enabling or disabling the reception deadline monitoring of multiple I-PDU

The maximum number of I-PDU groups within one ECU shall be compile time

Conceptually and per configuration it shall be allowed that one I-PDU group contains arbitrary other I-PDU groups containing I-PDUs of the same direction

To allow efficient mode changes, especially with respect to the AMM/ VMM concept, it is required to change the state of multiple I-PDU groups within one

The arbitrary nesting of I-PDU groups is no problem, since this can be resolved by the configuration tool, thus that each I-PDU only has to store an I-PDU

**lowing efficiently starting and stopping of I-PDU groups** d

groups

configurable.

(i.e. send or receive).

*Dependencies:* [\[SRS\\_Com\\_00218\]](#page-21-0), [\[SRS\\_Com\\_00192\]](#page-22-0)

**ping multiple I-PDU groups during runtime** d

function call to the AUTOSAR COM module.

group vector that declares to which I-PDU group it belongs.

<span id="page-21-0"></span>**[SRS\_Com\_00218] The AUTOSAR COM module shall support starting and stop-**

*Rationale:* [\[1\]](#page-31-1) can only start/ stop communication (StartCOM and StopCOM services) as a

5

22 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

receiving for multiple I-PDU groups during runtime.

reflecting the new state as input parameter.

whole. Such a limitation is too restrictive.

I-PDUs shall be reset or not.

I-PDUs are stopped per default.

The AUTOSAR COM module shall be able to start and to stop sending and

The minimum delay time and deadline monitoring shall be respected for started groups of I-PDUs. It shall be parameter driver if the corresponding timers of the

After a reset of the AUTOSAR COM module (normally reset of the ECU) all

The corresponding API to this service shall take an I-PDU group vector

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

*Use Case:* AMM/VMM

–

4

their reception (Silent Mode).

applications).

*Dependencies:* [\[SRS\\_Com\\_00192\]](#page-22-0), [\[SRS\\_Com\\_02090\]](#page-21-1)

**abling reception deadline monitoring of I-PDU groups** d

*Dependencies:* [\[SRS\\_Com\\_00218\]](#page-21-0), [\[SRS\\_Com\\_02090\]](#page-21-1)

–

high.

–

Such configurable groups of I-PDUs provide for example the possibility to disable the transmission of all I-PDUs on a single channel, and enable only

Start sending and receiving on the body domain (e.g. use of the radio and

Stop the transmission of I-PDUs but not the reception when bus load is too

The AUTOSAR COM module shall provide the functionality to enable and disable reception deadline monitoring for multiple configurable I-PDU groups.

The corresponding API to this service shall take an I-PDU group vector

After a reset of the AUTOSAR COM module (normally reset of the ECU), the

This is needed to suppress wrong error handling in Listen Only Mode (LOM, see use case). It is assumed that at least a second ECU on the same channel is also in LOM and does not provide the expected signals to the first one.

For the LOM the transmission of all I-PDU groups is switched off, reception (maybe of only one I-PDU group) is still active but without supervision of the

For example all ECUs on one channel (e.g. on CAN network) are in LOM, so there are no more periodic send signals on this channel, but the ECU has to be

multi-function screen), while powertrain is not still powered on.

<span id="page-22-0"></span>**[SRS\_Com\_00192] The AUTOSAR COM module shall support enabling and dis-**

This feature is also needed for Bus Off handling.

reflecting the new state as input parameter.

configured state (enabled/ disabled) shall be active.

reception timeouts (reception deadline monitoring).

able to receive changes of the ECU state management.

23 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

Such configurable groups of I-PDUs provide for example the possibility to start/ stop communication per logical channel of a single channel (e.g. FlexRay

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

<span id="page-23-0"></span>**4.3.6 Packing signals into I-PDUs**

c*[\(RS\\_BRF\\_01632,](#page-29-11) [RS\\_BRF\\_01544\)](#page-29-2)*

–

**consistent set of data** d

*Description:*

*Supporting Material:*

**nal groups** d

*Rationale:*

*Supporting Material:*

**Router)**

*Dependencies:* –

<span id="page-23-3"></span>**[SRS\_Com\_02041] The AUTOSAR module shall handle complex data types as a**

*Rationale:* AUTOSAR provides complex data types; those have to be sent and received

groups are introduced. For definition of signal group see [\[6\]](#page-31-6).

<span id="page-23-2"></span>**[SRS\_Com\_02112] AUTOSAR COM shall provide a uint8-array based API for sig-**

*Description:* AUTOSAR COM shall provide an API to pass the serialized uint8-array

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to enable the communication with a fixed communication matrix.

<span id="page-23-1"></span>**4.3.7 Interface between the AUTOSAR COM module and the lower layer (PDU-**

[\[1\]](#page-31-1) leaves the interface between COM and the lower layers undefined. In AUTOSAR the only lower layer that AUTOSAR COM module interfaces is the PDU Router. The

24 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

interfaces refer to the definitions in [\[10\]](#page-31-10). The requirements are derived from [\[10\]](#page-31-10).

representation of a signal group to COM.

*Dependencies:* [\[SRS\\_Com\\_02082\]](#page-16-0), [\[SRS\\_Com\\_02083\]](#page-16-1), [\[SRS\\_Com\\_02084\]](#page-17-0),

one entity to COM.

[\[SRS\\_Com\\_02113\]](#page-17-2)

c*[\(RS\\_BRF\\_01632,](#page-29-11) [RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_01560\)](#page-29-10)*

*Use Case:* Complex AUTOSAR data types, data consistency of signal groups.

AUTOSAR COM module consistently.

atomically via RTE, COM, etc.

It is required by AUTOSAR to handle complex data types as a consistent set of data. Therefore, it is necessary to pass the data elements from the RTE to the

For guarantee data consistency of complex AUTOSAR data types, signal

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

<span id="page-24-3"></span>**[SRS\_Com\_02107] The AUTOSAR COM module shall cancel transmission re-**

The AUTOSAR COM module shall support signals larger than the N-PDUs of the underlying busses. For these large signals also a dynamic length shall be supported. The

<span id="page-24-1"></span>**[SRS\_Com\_02092] The AUTOSAR COM module shall support at most one dy-**

from the length of the IPDU. This is the same approach as in [\[11\]](#page-31-11).

If only one signal per I-PDU is allowed then the dynamical length does not have to be coded into the I-PDU. The receiver will calculate the length of the signal

The dynamic length signal must be placed last in the dynamic length I-PDU.

All other signals and update-bits must be packed in front of the dynamical

Placing the signal last in the frame removes the need of coding the dynamical length into the IPDU. The receiving COM can directly derive the length of the

Signal groups may still be used to contain (one) dynamic length signal and

requirements of this chapter define the support of these data types.

*Description:* At most one dynamic length signal shall be supported per I-PDU.

<span id="page-24-2"></span>**[SRS\_Com\_02093] Dynamic length signal must be placed last in I-PDU** d

dynamic length signal from the length of the IPDU

5

25 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

This is the same approach as in [\[11\]](#page-31-11).

The AUTOSAR COM module shall cancel the transmission request of an I-PDU in case a violation of the transmission deadline monitoring of an I-PDU is

**quests in case of expired transmissions** d

detected.

*Use Case:* Cancellation of outdated I-PDU

–

<span id="page-24-0"></span>**4.3.8 Support of Large Data Types**

**namic length signal per I-PDU** d

*Use Case:* Sending textual messages e.g. SMS. *Dependencies:* [\[SRS\\_Com\\_02091\]](#page-12-0), [\[SRS\\_Com\\_02093\]](#page-24-2)

length signal.

other signals.

[\[11\]](#page-31-11)

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

*Rationale:* Needed to free buffers in the FlexRay interface.

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

4

<span id="page-25-0"></span>**[SRS\_Com\_02096] The AUTOSAR COM module shall not support fragmentation**

Modules above TP are not involved in the fragmentation process.

*Rationale:* Fragmentation should be hidden in the BSW architecture and should not be put

<span id="page-25-1"></span>**[SRS\_Com\_02098] The AUTOSAR COM module shall distinct normal and large**

*Description:* There must be a configuration parameter that states if the signal has dynamic

*Rationale:* There is no use-case where a fixed length signal becomes a dynamic length

26 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

length or predefined length (i.e. a "normal" signal or a large signal)

(no fragmentation supported above TP).

not required for intra-ECU communication).

The AUTOSAR COM module will always send and receive a complete signal

The COM/RTE/application or/and COM/ComProxy/Application Software Cluster will always receive/transmit complete large signals and dynamic length signals.

It was discussed to have fragmentation for transmit/receive on application level to be able to find a more efficient implementation. This was however not approved since it would make the port-concept complex and bus-aware (it is

*Use Case:* see Rationale

[\[11\]](#page-31-11)

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

*Dependencies:* [\[SRS\\_Com\\_02095\]](#page-12-1)

–

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

**signals via its configuration** d

*Use Case:* see Rationale *Dependencies:* [\[SRS\\_Com\\_02097\]](#page-13-1)

–

c*[\(RS\\_BRF\\_01648,](#page-29-6) [RS\\_BRF\\_01544\)](#page-29-2)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [\[SRS\\_Com\\_02091\]](#page-12-0), [\[SRS\\_Com\\_02092\]](#page-24-1)

**towards its users(RTE, SwCluCComProxy)** d

to the application

signal in run-time

<span id="page-26-0"></span>**4.3.9 Signal status information**

*Dependencies:* [\[SRS\\_Com\\_02058\]](#page-27-1)

bit is set.

update bit is set.

signal/signal group.

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01544\)](#page-29-2)*

*Use Case:* –

<span id="page-26-1"></span>**[SRS\_Com\_02030] The AUTOSAR COM module shall support to detect if a re-**

group and can only be attached at configuration time.

When COM is started all update bits in all I-PDUs are cleared.

completed, all update bits in the recently sent I-PDU are cleared.

associated update bit is only processed by COM if its update bit is set.

It shall be possible for the receiver to identify and indicate to the upper layer if a signal/ signal group has been updated by the sender. Whether this feature is

When multiple signals /signal groups are placed in the same I-PDU, and that I-PDU is sent more frequently than a signal/ signal group is update, the update bit provides a mechanism to detect only those signals/ signal groups that have

Implementation proposal: An update bit is optionally attached to a signal/ signal

In the sending ECU, when a signal/signal group is sent by the application, the update bit is set automatically by COM as part of the SendMessage() call. In the sending ECU, once the call to the lower layers to transmit the ECU has

In the receiving ECU, when an I-PDU is received, a signal/signal group with an

Therefore filtering and informing the RTE etc. will only take place if the update

In the receiving ECU, for a signal/signal group with an update bit, the reception deadline monitor for that signal/signal group (if configured) is only reset if the

Update bits do not have to reside in the I-PDU in a fixed relationship to the signal/signal group with which they are associated. The update bits could reside anywhere in the I-PDU subject to the same restrictions as any other

27 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**ceived signal or signal group was updated by the sender** d

changed values.

provided shall be configurable per signal.

<span id="page-27-1"></span>**[SRS\_Com\_02058] The AUTOSAR COM module shall support deadline monitor-**

The AUTOSAR COM module shall monitor on receiver-side, if an updated value for a specific signal/signal group has been received within a configurable, signal/signal group specific deadline, i.e. the AUTOSAR COM module shall

check, whether the sender-side upper layers have explicitly sent the

If a deadline violation of a specific signal/signal group is detected, the AUTOSAR COM module shall notify the upper receiving layers (the SWC via the RTE and/or SwCluCComProxy) about that fact. This information given to

The AUTOSAR COM module shall not do any substitution of signal/signal group values. If upper layers read signals/signal groups that have violated their deadline, the AUTOSAR COM module shall return the last value received.

received in a pre-defined time (e.g. jitter of period to big, older than max age).

If no update bits are used, the AUTOSAR COM module provides the deadline monitoring defined in [\[1\]](#page-31-1) (Section 3.5.1). Here, deadline monitoring is done on the reception of I-PDUs but deadline violations are notified per signal to the

In addition to AUTOSAR COM Module AUTOSAR shall offer a Module called Large Data COM (LargeDataCOM). LargeDataCOM shall provide support of a reduced set of features targeting communication of large and dynamic data in a

It shall be possible to omit either one of the COM and LargeDataCOM modules

the upper receiving layers shall be signal/signal group specific.

*Rationale:* Due to latency times of communication systems or interrupts data might be not

*Use Case:* Detect delays in communication system to make sure the application works on

<span id="page-27-0"></span>**4.4 AUTOSAR LargeDataCOM specific functional requirements**

*Use Case:* Communication of data produced by serializers/transformers like for example

28 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**ing for updated signals/signal groups on receiver side** d

signal/signal group.

up-to-date data.

upper layer.

<span id="page-27-2"></span>**[SRS\_Com\_02108] Support of Large Data COM** d

if not needed.

Some/IP.

–

mainly event oriented way.

*Rationale:* Efficiently support large and dynamic data.

*Dependencies:* [\[SRS\\_Com\\_02030\]](#page-26-1)

c*[\(RS\\_BRF\\_01544,](#page-29-2) [RS\\_BRF\\_00113\)](#page-29-13)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01649\)](#page-30-0)*

<span id="page-28-1"></span>**[SRS\_Com\_02109] Large Data COM shall support Transport Protocol-like com-**

*Use Case:* Efficient communication via e.g. FrTp. Efficient communication of very large

<span id="page-28-2"></span>**[SRS\_Com\_02110] Large Data COM shall support Interface-like communication**

according target bus. For example a 500 byte signal via SoAd.

<span id="page-28-3"></span>**[SRS\_Com\_02111] Large Data COM shall support Transmission Triggered by**

*Description:* Large Data COM shall support Transmission being Triggered by lower layer

*Use Case:* Provide current signal data to a new subscriber without waiting for the next

29 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

transmission request of the application

<span id="page-28-0"></span>**4.5 Non-Functional Requirements (Qualities)**

*Description:* Large Data COM shall support reception/ transmission via TP-APIs

data not fitting in an Ethernet frame using TCP.

*Description:* Large Data COM shall support reception/ transmission via If-APIs

*Use Case:* Efficient communication of long signals, still fitting into one frame of the

*Rationale:* Support of communication without transport protocols.

*Rationale:* Support of communication via transport protocols.

**munication** d

*Supporting Material:*

d

*Dependencies:* –

c*[\(RS\\_BRF\\_01649\)](#page-30-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01649\)](#page-30-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01649\)](#page-30-0)*

*Supporting Material:*

**lower layer** d

*Supporting Material:*

None.

–

–

*Rationale:* Support of TriggerTransmit API.

–

<span id="page-29-0"></span>**5 Requirements Tracing**

<span id="page-29-13"></span>**[RS\_BRF\_00113]** AUTOSAR shall detect signal time-outs

<span id="page-29-4"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-29-5"></span>**[RS\_BRF\_01072]** AUTOSAR BSW shall provide callout

<span id="page-29-3"></span>**[RS\_BRF\_01120]** AUTOSAR shall support re-flashing

<span id="page-29-2"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

<span id="page-29-10"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall

<span id="page-29-7"></span>**[RS\_BRF\_01568]** AUTOSAR communication stack shall

signals

<span id="page-29-9"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

<span id="page-29-12"></span>**[RS\_BRF\_01600]** AUTOSAR communication shall

<span id="page-29-1"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall

<span id="page-29-8"></span>**[RS\_BRF\_01624]** AUTOSAR communication shall

<span id="page-29-11"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

<span id="page-29-6"></span>**[RS\_BRF\_01648]** AUTOSAR communication shall

signals

underlying bus

representation

of the underlying bus

support time-out handling

support initial values for signals

support data conversion between big endian and little endian data

support data consistency of groups of

support transfer of data sizes larger than the maximum transmission unit

5

30 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**Requirement Description Satisfied by**

provide standardized interfaces

functions in order to implement certain functionality in integrator code

define transmission and reception of

support mapping of signals into transferrable protocol data units

support fixed size and dynamic size

data transfer on user request, time based, and requested via the

of configured BSW data

communication data

of these.

The following table references the features specified in [\[13\]](#page-31-13) and links to the fulfillments

[\[SRS\\_Com\\_02058\]](#page-27-1)

[\[SRS\\_Com\\_02043\]](#page-10-1)

[\[SRS\\_Com\\_02044\]](#page-11-1)

[\[SRS\\_Com\\_00177\]](#page-9-2)

[\[SRS\\_Com\\_02113\]](#page-17-2)

[\[SRS\\_Com\\_02091\]](#page-12-0)

[\[SRS\\_Com\\_02113\]](#page-17-2)

[\[SRS\\_Com\\_00177\]](#page-9-2) [\[SRS\\_Com\\_00192\]](#page-22-0) [\[SRS\\_Com\\_00218\]](#page-21-0) [\[SRS\\_Com\\_02030\]](#page-26-1) [\[SRS\\_Com\\_02037\]](#page-14-2) [\[SRS\\_Com\\_02040\]](#page-9-3) [\[SRS\\_Com\\_02041\]](#page-23-3) [\[SRS\\_Com\\_02042\]](#page-15-2) [\[SRS\\_Com\\_02043\]](#page-10-1) [\[SRS\\_Com\\_02044\]](#page-11-1) [\[SRS\\_Com\\_02045\]](#page-11-2) [\[SRS\\_Com\\_02046\]](#page-18-0) [\[SRS\\_Com\\_02058\]](#page-27-1) [\[SRS\\_Com\\_02067\]](#page-10-2) [\[SRS\\_Com\\_02077\]](#page-19-2) [\[SRS\\_Com\\_02079\]](#page-19-1) [\[SRS\\_Com\\_02080\]](#page-17-1) [\[SRS\\_Com\\_02082\]](#page-16-0) [\[SRS\\_Com\\_02083\]](#page-16-1) [\[SRS\\_Com\\_02084\]](#page-17-0) [\[SRS\\_Com\\_02087\]](#page-20-1) [\[SRS\\_Com\\_02090\]](#page-21-1) [\[SRS\\_Com\\_02091\]](#page-12-0) [\[SRS\\_Com\\_02092\]](#page-24-1) [\[SRS\\_Com\\_02093\]](#page-24-2) [\[SRS\\_Com\\_02094\]](#page-12-2) [\[SRS\\_Com\\_02095\]](#page-12-1) [\[SRS\\_Com\\_02096\]](#page-25-0) [\[SRS\\_Com\\_02097\]](#page-13-1) [\[SRS\\_Com\\_02098\]](#page-25-1) [\[SRS\\_Com\\_02107\]](#page-24-3) [\[SRS\\_Com\\_02112\]](#page-23-2)

[\[SRS\\_Com\\_02112\]](#page-23-2) [\[SRS\\_Com\\_02113\]](#page-17-2)

[\[SRS\\_Com\\_02082\]](#page-16-0) [\[SRS\\_Com\\_02083\]](#page-16-1) [\[SRS\\_Com\\_02084\]](#page-17-0) [\[SRS\\_Com\\_02113\]](#page-17-2)

[\[SRS\\_Com\\_02088\]](#page-20-2) [\[SRS\\_Com\\_02089\]](#page-18-1)

[\[SRS\\_Com\\_02040\]](#page-9-3) [\[SRS\\_Com\\_02042\]](#page-15-2)

[\[SRS\\_Com\\_02078\]](#page-14-3) [\[SRS\\_Com\\_02086\]](#page-15-3)

[\[SRS\\_Com\\_02041\]](#page-23-3) [\[SRS\\_Com\\_02112\]](#page-23-2)

[\[SRS\\_Com\\_02091\]](#page-12-0) [\[SRS\\_Com\\_02092\]](#page-24-1) [\[SRS\\_Com\\_02093\]](#page-24-2) [\[SRS\\_Com\\_02094\]](#page-12-2) [\[SRS\\_Com\\_02095\]](#page-12-1) [\[SRS\\_Com\\_02096\]](#page-25-0) [\[SRS\\_Com\\_02097\]](#page-13-1) [\[SRS\\_Com\\_02098\]](#page-25-1)

[\[SRS\\_Com\\_02108\]](#page-27-2) [\[SRS\\_Com\\_02109\]](#page-28-1) [\[SRS\\_Com\\_02110\]](#page-28-2) [\[SRS\\_Com\\_02111\]](#page-28-3)

4

**Table 5.1: RequirementsTracing**

31 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM

**Requirement Description Satisfied by**

optimized module

support communication of large and dynamic data in a dedicated

<span id="page-30-0"></span>**[RS\_BRF\_01649]** AUTOSAR communication shall

<span id="page-31-1"></span>[1] ISO 17356-4:Road vehicles – Open interface for embedded automotive applica-

tions – Part 4:OSEK/VDX Communication (COM)

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-31-0"></span>**6 References**

<span id="page-31-2"></span>[2] Layered Software Architecture

<span id="page-31-3"></span>[3] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-31-4"></span>[4] Specification of Large Data COM

AUTOSAR\_FO\_TR\_Glossary

<span id="page-31-9"></span>[9] Specification of ECU Configuration

<span id="page-31-12"></span>[12] Software Component Template

<span id="page-31-13"></span>[13] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-31-10"></span>[10] Specification of Communication Stack Types

<span id="page-31-7"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-31-5"></span>[5] Standardization Template

<span id="page-31-6"></span>[6] Glossary

AUTOSAR\_CP\_SWS\_LargeDataCOM

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-31-8"></span>[8] Specification of Software Cluster Connection module AUTOSAR\_CP\_SWS\_SoftwareClusterConnection

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-31-11"></span>[11] ISO 17356-1:Road vehicles – Open interface for embedded automotive applications – Part 1:General structure and terms, definitions and abbreviated terms

32 of 32 Document ID 2: AUTOSAR\_CP\_SRS\_COM