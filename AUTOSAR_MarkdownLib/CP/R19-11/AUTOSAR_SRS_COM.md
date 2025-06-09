1 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**Document Title** Requirements on

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 2

Communication

**Document Change History**

No content changes

Final to published

editorial changes

editorial changes

Serialization

editorial changes

Formal updates

changed Document Status from

 restricted I-PDU groups to contain only PDUs with the same direction

minor corrections / clarifications /

 added support for Large Data COM added support for Sender/ Receiver

updated to support CAN FD

Updates with respect to the

requirement tracing

editorial changes; For details please refer to the ChangeDocumentation

several minor changes and bug-

clarification and extension of

added retry mechanism for failed

 Added support for large data types Added support for communication

transfer properties

transmission requests

Revised mode management

Legal disclaimer revised

Legal disclaimer revised

Document meta information

Small layout adaptations made

updated signal group definition

Requirements for Transmission

nearly all requirements slightly

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Modes changed,

changed

Initial release

 clarification and minor extensions of transmission mode usage and

2 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**Document Change History**

fixes

activation

protection

interface

extended

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

4 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

1 [Scope of Document.............................................................................................](#page-4-0) 5 2 [Acronyms and Abbreviations...............................................................................](#page-5-0) 6 3 [Conventions to be used.......................................................................................](#page-6-0) 7

3.1 [Requirement structure..................................................................................](#page-6-1) 7

LargeDataCOM [..........................................................................................](#page-10-1) 11 6.1.1 Configuration [.......................................................................................](#page-10-2) 11

6.1.3 [Support of Large Data Types...............................................................](#page-12-0) 13 6.2 [AUTOSAR COM specific functional requirements......................................](#page-14-0) 15 6.2.1 General requirements [..........................................................................](#page-14-1) 15 6.2.2 Initialization [..........................................................................................](#page-15-0) 16 6.2.3 [Signal and I-PDU Transmission...........................................................](#page-15-1) 16 6.2.4 [Signal invalidation................................................................................](#page-18-0) 19 6.2.5 [I-PDU Groups and Mode Changes](#page-19-0) ...................................................... 20 6.2.6 [Packing signals into I-PDUs.................................................................](#page-21-0) 22 6.2.7 [Interface between the AUTOSAR COM module and the lower layer](#page-21-1) 

[lower layer \(PDU-Router\).....................................................................](#page-11-0) 12

[\(PDU-Router\).......................................................................................](#page-21-1) 22

6.2.8 [Support of Large Data Types...............................................................](#page-22-0) 23 6.2.9 [Signal status information......................................................................](#page-23-0) 24 6.2.10 I-PDU Counter [.....................................................................................](#page-24-0) 25 6.2.11 [I-PDU replication..................................................................................](#page-26-0) 27 6.3 [AUTOSAR LargeDataCOM specific functional requirements](#page-27-0) ..................... 28 6.4 [Non-Functional Requirements \(Qualities\)...................................................](#page-28-0) 29

7 References [........................................................................................................](#page-29-0) 30

7.1 Deliverables of AUTOSAR [.........................................................................](#page-29-1) 30 7.2 ISO [.............................................................................................................](#page-30-0) 31

4 [Functional Overview............................................................................................](#page-7-0) 8 5 Requirements Tracing [.........................................................................................](#page-8-0) 9 6 [Requirement Specification.................................................................................](#page-10-0) 11

6.1.2 [Interface between AUTOSAR COM and LargeDataCOM and the](#page-11-0) 

6.1 [Functional requirements applicable for AUTOSAR COM and](#page-10-1) 

**Table of Contents**

5 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

The following specification is to define the functional and non-functional requirements

This Software Requirement Specification (SRS) of AUTOSAR COM is based on the [DOC\_ISO\_COM] and only defines add-ons to this ISO specification or different

The location of the AUTOSAR COM and LargeDataCOM modules within the whole

 The editor and the rule checker for the input of the AUTOSAR COM and LargeDataCOM modules implementation. However the rule checker must use the rules for the configuration in/out defined by [DOC\_SWS\_COM] and

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

<span id="page-4-0"></span>**1 Scope of Document**

The focus of this document is to specify:

The focus is NOT to specify:

[DOC\_SWS\_LDCOM].

behavior.

**Constraints**

medium priority.

on the modules AUTOSAR COM and LargeDataCOM.

AUTOSAR ECU SW Architecture is defined in [DOC\_LAYER].

the input of the generator and its configuration input

 the behavior of the AUTOSAR COM and LargeDataCOM the interfaces of the AUTOSAR COM and LargeDataCOM

the rules to check the consistency of the configuration input

6 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

See [7.1,](#page-29-1) section 6.4

or receive) in COM

[DOC\_ISO\_COM].

common I-PDU.

composite data types.

the COM generation process.

LOM Listen Only Mode

signal.

I-PDU Interaction Layer Protocol Data Unit (assembled and disassembled in AUTOSAR

L-PDU Data Link Layer Protocol Data Unit (assembled and disassembled in AUTOSAR

signal group A signal group refers to a set of signals that must always be kept together in a

A signal group has the following properties:

A signal can belong to at most one signal group

A Signal group is used to guarantee the consistent transfer of AUTOSAR

 Signal groups are a contiguous set of signals which belong to this group, however it is possible to have unused bits ("holes") within a group.

The grouping of signals to signal groups is assumed to be provided as an input for

 A signal group can not belong to more than exactly one I-PDU Signal groups do not overlap each other within an I-PDU

Signal groups may contain no signals ("may be empty").

Hardware Abstraction layer, see [DOC\_LAYER]). signal A signal in the AUTOSAR COM context is equal to a message in

COM), consists of one or more signals (see below and [DOC\_LAYER]). I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send

> An AUTOSAR signal is carried by one or more signals in COM. The transformation from an AUTOSAR signal to a signal in COM is carried out by the RTE. Typically the transformation preserves the syntax of the data. However, in the case of complex data types the transformation may change the syntax of the signal. Therefore a signal in AUTOSAR COM is not always the same as an AUTOSAR

AUTOSAR data

type

7 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

<span id="page-6-1"></span>**3.1 Requirement structure**

The requirement structure is defined in TPS\_StdT\_00077

prohibition of the specification.

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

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

8 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Functional Overview**

specification

Main-Features of AUTOSAR COM are:

Router.

The AUTOSAR COM and LargeDataCom are located between RTE and the PDU

sending of signals according to transmission type as specified in the VFB

packing and unpacking of AUTOSAR signals to I-PDUs to be transmitted

provision of signal oriented data interface for the RTE

provision of initialization-values and update-Indications

 supporting large and dynamical length data types supporting I-PDU counter and replication mechanisms

monitoring of receive signals (signals timeout)

 monitoring of transmit confirmations filter mechanisms for incoming signals

endianness conversion + sign extension

Main-Features of AUTOSAR LargeDataCOM are:

 support of large and dynamic signals supports just one signal per I-PDU supports just opaque byte arrays support of IF- and TP-communication

different notification mechanisms

communication transmission control (start/stop of I-PDU groups)

guarantee of minimum distances between transmission requests

provision of dedicated signal oriented data interface for the RTE

9 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

RS\_BRF\_01616 AUTOSAR communication SRS\_Com\_02040, SRS\_Com\_02042

<span id="page-8-0"></span>**5 Requirements Tracing**

RS\_BRF\_00113 AUTOSAR shall detect

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

RS\_BRF\_01072 AUTOSAR BSW shall

code

RS\_BRF\_01120 AUTOSAR shall support

BSW data

RS\_BRF\_01544 AUTOSAR communication

RS\_BRF\_01560 AUTOSAR communication

RS\_BRF\_01568 AUTOSAR communication

signals

RS\_BRF\_01592 AUTOSAR communication

RS\_BRF\_01600 AUTOSAR communication

handling

underlying bus

shall support time-out

shall support mapping of signals into transferrable protocol data units

stack shall support fixed size and dynamic size

shall offer data transfer on user request, time based, and requested via the

and reception of communication data

signal time-outs

shall provide standardized

provide callout functions in order to implement certain functionality in integrator

re-flashing of configured

shall define transmission

**Requirement Description Satisfied by**

SRS\_Com\_02058

SRS\_Com\_02043

SRS\_Com\_02044

SRS\_Com\_00177

SRS\_Com\_02113

SRS\_Com\_02091

SRS\_Com\_02112, SRS\_Com\_02113

SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084, SRS\_Com\_02113

SRS\_Com\_02088, SRS\_Com\_02089

SRS\_Com\_00177, SRS\_Com\_00192, SRS\_Com\_00218, SRS\_Com\_02030, SRS\_Com\_02037, SRS\_Com\_02040, SRS\_Com\_02041, SRS\_Com\_02042, SRS\_Com\_02043, SRS\_Com\_02044, SRS\_Com\_02045, SRS\_Com\_02046, SRS\_Com\_02058, SRS\_Com\_02067, SRS\_Com\_02077, SRS\_Com\_02079, SRS\_Com\_02080, SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084, SRS\_Com\_02087, SRS\_Com\_02090, SRS\_Com\_02091, SRS\_Com\_02092, SRS\_Com\_02093, SRS\_Com\_02094, SRS\_Com\_02095, SRS\_Com\_02096, SRS\_Com\_02097, SRS\_Com\_02098, SRS\_Com\_02099, SRS\_Com\_02100, SRS\_Com\_02101, SRS\_Com\_02102, SRS\_Com\_02103, SRS\_Com\_02104, SRS\_Com\_02105, SRS\_Com\_02106, SRS\_Com\_02107, SRS\_Com\_02112,

SRS\_Com\_02078, SRS\_Com\_02086

SRS\_Com\_02041, SRS\_Com\_02112,

SRS\_Com\_02091, SRS\_Com\_02092, SRS\_Com\_02093, SRS\_Com\_02094, SRS\_Com\_02095, SRS\_Com\_02096, SRS\_Com\_02097, SRS\_Com\_02098

SRS\_Com\_02108, SRS\_Com\_02109, SRS\_Com\_02110, SRS\_Com\_02111

SRS\_Com\_02113

10 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

shall support initial values

for signals RS\_BRF\_01624 AUTOSAR communication

RS\_BRF\_01632 AUTOSAR communication

signals

RS\_BRF\_01648 AUTOSAR communication

RS\_BRF\_01649 AUTOSAR communication shall support

module

shall support data conversion between big endian and little endian data representation

shall support data consistency of groups of

shall support transfer of data sizes larger than the maximum transmission unit of the underlying bus

communication of large and dynamic data in a dedicated optimized

11 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirement Specification** 

the AUTOSAR COM and LargeDataCOM.

**LargeDataCOM**

*Type:* Valid

*Dependencies:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01544,RS\_BRF\_01120)

*Supporting Material:* [\[DOC\\_ECUC\]](#page-29-3) ⌋ (RS\_BRF\_01616,RS\_BRF\_01544)

**multiple configuration stages**

<span id="page-10-2"></span>**6.1.1 [Configuration](http://dict.leo.org/se?lp=ende&p=/Mn4k.&search=initialization)**

itself.

⌈

⌈

<span id="page-10-1"></span>**6.1 Functional requirements applicable for AUTOSAR COM and** 

The chapter Configuration deals with the configurable parameters/ functionalities of

This chapter deals only with general configuration requirements, the requirements for configuration of a single feature are defined within the requirement of the feature

*Description:* AUTOSAR COM and LargeDataCOM shall be configured by using XML as

configuration language as defined by ECU Configuration Template. It is up to the [\[DOC\\_SWS\\_COM\]](#page-29-2) and [DOC\_SWS\_LDCOM] to define the

**6.1.1.1 [SRS\_Com\_02040] AUTOSAR COM and LargeDataCOM shall be configured by using XML as configuration language**

configuration parameters themselves. *Rationale:* Having a unique configuration language within AUTOSAR. *Use Case:* Configuration of AUTOSAR COM and LargeDataCOM

**6.1.1.2 [SRS\_Com\_00177] AUTOSAR COM and LargeDataCOM shall support** 

*Description:* AUTOSAR COM and LargeDataCOM shall allow the configuration of communication at the following different stages:

> o Load-able Configuration o Multiple configuration sets

pre-compile time while another will configure post-build time.

The configuration parameters must be organized in a way to be able to be changed in all the different stages, e.g. one OEM might select to configure

The concrete set of parameters which are configurable in which state shall

build-time, for example when reusing an ECU within another vehicle product line with different and incompatible communication layouts.

Pre-Compile-Time

be defined in [\[DOC\\_SWS\\_COM\]](#page-29-2).

*Rationale:* Guarantee flexibility of using the AUTOSAR COM and LargeDataCOM. *Use Case:* It must be possible to configure the handled bus frames after compile- or

 Link Time Post-build-Time

12 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**6.1.1.3 [SRS\_Com\_02067] AUTOSAR COM and LargeDataCOM shall define rules for checking the consistency of configuration data**

*Description:* A set of rules needs to be specified that enable the Configuration Editor to

*Use Case:* The configuration must not contain overlapping signals within one I-PDU. The period of I-PDUs must not be negative.

<span id="page-11-0"></span>**6.1.2 Interface between AUTOSAR COM and LargeDataCOM and the lower** 

[DOC\_ISO\_COM] leaves the interface between COM and the lower layers undefined. In AUTOSAR the only lower layer that COM and LargeDataCOM interfaces to is the PDU Router. The interfaces refer to the definitions in [\[DOC\\_COM\\_TYPES\]](#page-29-4). The

**6.1.2.1 [SRS\_Com\_02043] AUTOSAR COM and LargeDataCOM shall provide a** 

*Description:* AUTOSAR COM and LargeDataCOM shall provide a function that is called

**6.1.2.2 [SRS\_Com\_02044] AUTOSAR COM and LargeDataCOM shall provide a** 

LdCom\_RxIndication for LargeDataCOM.

by the lower layer (PDU-Router) after an I-PDU has been received. The name of the function has to be Com\_RxIndication for COM and

*Rationale:* Needed to make sure that the generator only works with correct

implemented.

requirements are derived from [\[DOC\\_COM\\_TYPES\]](#page-29-4).

*Rationale:* Basic functionality of a communication layer

*Use Case:* Receiving a PDU by the lower layer

**transmit confirmation function**

**receive indication function**

*Supporting Material:* [\[DOC\\_COM\\_TYPES\]](#page-29-4)

⌋ (RS\_BRF\_01056,RS\_BRF\_01544)

Configuration Editor.

configuration files.

reject inconsistent configurations or configurations that cannot be

These rules shall be defined in the SWS and shall be implemented by the

⌈

⌈

⌈

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**layer (PDU-Router)**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_BRF\_01544)

13 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Description:* AUTOSAR COM and LargeDataCOM shall provide a function that is called

LdCom\_TxConfirmation for LargeDataCom.

**6.1.2.3 [SRS\_Com\_02045] AUTOSAR COM and LargeDataCOM shall provide a function to request the transmit buffer data for lower layer triggered** 

*Description:* AUTOSAR COM and LargeDataCOM shall provide a function that is called

LdCom\_TriggerTransmit for LargeDataCOM.

AUTOSAR COM and LargeDataCOM shall support signals larger than the N-PDUs of the underlying busses. For these large signals also a dynamic length shall be supported. The requirements of this chapter define the support of these data types.

**6.1.3.1 [SRS\_Com\_02091] AUTOSAR COM and LargeDataCOM shall not support splitting of large signals into different I-PDUs**

can be split into different N-PDUs

*Use Case:* There is no use-case to have fragmentation on I-PDU level.

*Dependencies:* SRS\_Com\_02092, SRS\_Com\_02093

⌋ (RS\_BRF\_01648, RS\_BRF\_01568,RS\_BRF\_01544)

*Description:* Large signals supported by AUTOSAR COM and LargeDataCOM shall

*Rationale:* The I-PDU shall be transported by the TP. The TP will work on N-PDU

it self or a received LIN header.

*Use Case:* This function is used e.g. by the LIN Master for sending out a LIN frame. In

the network.

*Use Case:* Transmitting a PDU on the network.

calling layer.

*Rationale:* Basic functionality of a communication layer

*Supporting Material:* [\[DOC\\_COM\\_TYPES\]](#page-29-4) ⌋ (RS\_BRF\_01544, RS\_BRF\_01072)

*Rationale:* Basic functionality of a communication layer

by the lower layer (PDU-Router) after an I-PDU has been transmitted on

The name of the function has to be Com\_TxConfirmation for COM and

by the lower layer (PDU-Router) when an I-PDU shall be transmitted. Within this function, AUTOSAR COM and LargeDataCOM shall copy the contents of its I-PDU transmit buffer to the L-PDU buffer given by the

The name of the function has to be Com\_TriggerTransmit for COM and

this case, the trigger transmit can be initiated by the Master schedule table

This function is also used by the FlexRay Interface for requesting PDUs to

never be split into different I-PDUs, but it shall be supported that an I-PDU

level, and therefore can fragment the I-DPU into a number of N-PDUs

be sent in the static part (synchronous to the FlexRay global time).

*Type:* valid

*Dependencies:* --

**transmission**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Supporting Material:* --

⌋ (RS\_BRF\_01544)

*Supporting Material:* [\[DOC\\_COM\\_TYPES\]](#page-29-4)

<span id="page-12-0"></span>**6.1.3 Support of Large Data Types**

⌈

⌈

14 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Use Case:* If LIN is used and if not maximum length is given, it must be assumed that

**6.1.3.4 [SRS\_Com\_02097] AUTOSAR COM and LargeDataCOM shall support** 

*Description:* The maximum length of this type of signal must be set in the configuration *Rationale:* If not given all dynamic length signals can only be considered to be

**6.1.3.2 [SRS\_Com\_02094] Dynamic length signals must be of type UINT8n**

signals of type UINT8[n].

*Dependencies:* SRS\_Com\_02091, SRS\_Com\_02092, SRS\_Com\_02093

**to fragment and reassemble large signals**

the bus specific limits.

already supports this.

or dynamic length signal).

**dynamical signals with a static maximum length**

be handled efficient.

TP.

the TP.

*Dependencies:* SRS\_Com\_02096

⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

*Supporting Material:* --

*Type:* Valid

⌈

*Description:* AUTOSAR COM and LargeDataCOM shall only support dynamic length

*Rationale:* It would be possible to also add support for bit length dynamical length

*Use Case:* This restriction is made because actually there is no strong use-case that requires non byte-array data for large signals.

**6.1.3.3 [SRS\_Com\_02095] AUTOSAR COM and LargeDataCOM shall use the TP** 

*Description:* All large signals must be transported using the TP. Note that large signals does not mean "normal signals" (e.g. UINT8[n] type).

*Rationale:* There is no need to reinvent fragmentation since the existing TP modules

*Use Case:* For CAN TP it is no problem to have multiple users (DCM and COM) of the

On LIN TP there will be a problem sharing the TP since all TP

communication is done through two specific (specified by LIN) frames. A workaround may be to use a specific NAD to differ between diagnostic communication and normal signal communication (containing large signal

For FlexRay TP it is no problem to have multiple users (DCM and COM) of

maximum length supported by the used TP and therefore buffers cannot

Therefore AUTOSAR COM and LargeDataCOM shall route all large signals via the PduR to the underlying TPs using the PduR's TP-APIs.

Note: Signals with static length and equal or less length than 8 bytes are transported in L-PDUs on CAN and LIN. In case of CAN FD this range is extended up to 64 bytes. On FlexRay this is valid for signals with length equal to or less than 254 bytes. Also dynamic length signals may be transported without TP as long as the maximum length does not exceed

signals, but this will introduce unnecessary complexity

⌈

⌈

*Type:* Valid

*Type:* Valid

*Supporting Material:* [\[DOC\\_ISO\\_GLOS\]](#page-30-1) ⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

15 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

to the size of the receiver interface.

*Description:* Sign-Extension means, to map negative values of signed signals correctly,

if the bit-size of the signal in an I-PDU received and the bit-size of the signal used in the interface of the receiving software component differ from each other. In this case, the size of the signal received shall be extended

the dynamical length signal is 4095 bytes.

**6.2.1.1 [SRS\_Com\_02037] AUTOSAR COM module shall be based on the** 

*Description:* The AUTOSAR COM module shall be based on the functionality and APIs

COM module shall be defined in [\[DOC\\_SWS\\_COM\]](#page-29-2).

*Rationale:* This SRS is only an add-on to [DOC\_ISO\_COM] as an existing standard.

*Description:* The AUTOSAR COM module shall support endianness conversion for the

**6.2.1.2 [SRS\_Com\_02078] The AUTOSAR COM module shall support** 

from primitive" AUTOSAR data-types"

*Supporting Material:* [\[DOC\\_TPS\\_SWC\]](#page-29-6) (Chapter [7.1\)](#page-29-1), [\[DOC\\_SWS\\_RTE\]](#page-29-5) (Chapter [7.1\)](#page-29-1)

**6.2.1.3 [SRS\_Com\_02086] The AUTOSAR COM module shall support sign-**

specified in [DOC\_ISO\_COM]. Specifications not done there, respectively specifications of functionality different from that specified in the above mentioned document shall be defined in the AUTOSAR COM SRS and

Features of [DOC\_ISO\_COM] which are not provided by the AUTOSAR

following data types defined in [\[DOC\\_SWS\\_RTE\]](#page-29-5) Table "C/C++ mapping

<span id="page-14-0"></span>**6.2 AUTOSAR COM specific functional requirements**

**functionality and APIs of DOC\_ISO\_COM**

SWS specifications.

*Supporting Material:* [\[DOC\\_ISO\\_GLOS](#page-30-1) ], [\[DOC\\_ISO\\_COM\]](#page-30-2)

uint16 uint32 sint16 sint32 float32 float64 *Rationale:* ensure end to end data consistency

**endianness conversion**

*Dependencies:* SRS\_Com\_02098

⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

<span id="page-14-1"></span>**6.2.1 General requirements**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**extension**

*Type:* Valid

⌋ (RS\_BRF\_01624)

⌋ (RS\_BRF\_01544)

*Supporting Material:* --

⌈

⌈

⌈

The AUTOSAR COM module shall support Sign-Extension for the following data types defined in [\[DOC\\_SWS\\_RTE\]](#page-29-5) Table "C/C++ mapping

from primitive":

*Supporting Material:* [\[DOC\\_TPS\\_SWC\]](#page-29-6) (Chapter [7.1\)](#page-29-1), [\[DOC\\_SWS\\_RTE\]](#page-29-5) (Chapter [7.1\)](#page-29-1)

**bits within an I-PDU with a configurable value**

component.

*Transmission* 

*Modes*

value.

**6.2.2.1 [SRS\_Com\_02042] The AUTOSAR COM module shall fill unused areas/** 

*Description:* The AUTOSAR COM module shall fill unused areas/ bits within an I-PDU

*Use Case:* For error detection purposes, all data values must be filled with a defined

This chapter deals with the add-ons to [DOC\_ISO\_COM] related to signal and I-PDU

**6.2.3.1 [SRS\_Com\_02083] The AUTOSAR COM module shall support multiple** 

*Description:* The AUTOSAR COM module shall provide the transmission modes given

wrongly assigned to a signal this can be detected by the application SW

in the following tabular for each I-PDU. It shows the transmission modes

Periodic Transmissions occur indefinitely with a fixed period

Direct / n-times Event driven transmission with n-1 repetitions Mixed Periodic transmission with direct/n-times transmissions in between

available and a short description of those transmission modes.

*Description*

between them.

with a configurable value (e.g. 0xFF). This value shall be configurable per I-PDU. *Rationale:* Limit impact of a wrong configuration, if a not used area of an I-PDU is

sint8 sint16 sint32 *Rationale:* ensure end to end data consistency

*Use Case:* -- *Dependencies:* --

⌋ (RS\_BRF\_01624)

<span id="page-15-0"></span>**6.2.2 [Initialization](http://dict.leo.org/se?lp=ende&p=/Mn4k.&search=initialization)**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

transmission.

⌈

⌋ (RS\_BRF\_01616,RS\_BRF\_01544)

<span id="page-15-1"></span>**6.2.3 Signal and I-PDU Transmission**

**transmission modes**

*Type:* Valid

*Use Case:* --

⌈

16 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Rationale:* These modes are commonly used by all existing automotive bus systems.

None No transmission

17 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**6.2.3.4 [SRS\_Com\_02113] AUTOSAR COM shall support signal data based** 

*Description:* The functionality of signal data based selection mechanism of the two

*Dependencies:* [SRS\_Com\_02082], [SRS\_Com\_02084], [SRS\_Com\_02080]

**two different transmission modes for each I-PDU**

e.g. different cycle times.

runtime.

systems.

⌋ (RS\_BRF\_01592,RS\_BRF\_01544)

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

⌋ (RS\_BRF\_01592, RS\_BRF\_01544)

⌋ (RS\_BRF\_01544, RS\_BRF\_01592)

**transmission modes**

⌈

⌈

⌈

*Supporting Material:* Transmission modes "periodic", "mixed" are the same as already defined

**6.2.3.2 [SRS\_Com\_02082] The AUTOSAR COM module shall support defining**

*Description:* The AUTOSAR COM module shall provide the possibility to define two

*Rationale:* This is commonly used by many existing automotive bus systems.

**6.2.3.3 [SRS\_Com\_02084] The AUTOSAR COM module shall support a** 

[[DOC\\_ISO\\_COM](#page-30-2)], Section 3.2.3).

*Dependencies:* SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02080

**transmission modes for configured serialized data**

**configurable signal data based selection mechanism of the two** 

*Description:* To select one of the two transmission modes, the AUTOSAR COM module

cases, the other transmission mode shall be used.

sent using the new transmission mode already. *Rationale:* These modes are commonly used by many existing automotive bus

*Dependencies:* SRS\_Com\_02083, SRS\_Com\_02084, SRS\_Com\_02080

in [\[DOC\\_ISO\\_COM\]](#page-30-2). See also Use Cases in [\[DOC\\_ISO\\_GLOS\]](#page-30-1).

different transmission modes for each I-PDU. This shall also include the situation where only the parameters of a transmission mode are changed,

It shall be possible to switch between both Transmission Modes during

shall provide the possibility to attach a condition to each signal within an I-PDU separately. The possibilities to define those conditions shall be the same as defined in [[DOC\\_ISO\\_COM](#page-30-2)] reception filter algorithms (see

If all conditions defined for signals within one specific I-PDU evaluate to TRUE, one transmission mode shall be used for this I-PDU. In all other

The conditions shall be evaluated immediately every time a related signal or signal group is sent by RTE and the new transmission request shall be

transmission modes (see SRS\_Com\_02084) shall also be available when the data is provided via the uint8-array based API (see SRS\_Com\_02112).

18 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

(configurable) options if a signal timeout is detected

*Rationale:* When the serialization of the data is done outside of the Com module and

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to

*Description:* A new send request called while existing repetitions are in progress shall

*Rationale:* These modes are commonly used by many existing automotive bus

need to be selected as well.

*Dependencies:* SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084,

⌋ (RS\_BRF\_01544, RS\_BRF\_01560, RS\_BRF\_01592, RS\_BRF\_01632)

**6.2.3.5 [SRS\_Com\_02080] The AUTOSAR COM module shall cancel outstanding repetitions in case of a new send request**

with the new signal/signal group.

*Dependencies:* SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084

**6.2.3.6 [SRS\_Com\_02046] The AUTOSAR COM module shall support** 

*Rationale:* To allow unpacking of signals in interrupt and polled modes

- Interrupt mode (R1b-R1a-R1a)

**configurable options to handle signal timeouts**

**6.2.3.7 [SRS\_Com\_02089] The AUTOSAR COM module shall provide two** 

*Description:* Receiver-side the AUTOSAR COM module shall provide two

"spare values" No indication to the RTE *Rationale:* The RTE shall have the opportunity to notify its environment about

using outdated values.

**immediate and deferred signal based notification to the RTE**

*Description:* It shall be configurable whether the signal based notification to the RTE is

- Polling Mode only in Com (R3b-R1a-R1a) and

(For decryption of the codes in brackets refer to UML Model)

SRS\_Com\_02112

systems.

*Use Case:* Unpacking of signals out of an I-PDU

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Use Case:* see rationale

*Dependencies:* --

⌋ (RS\_BRF\_01544)

*Supporting Material:* UML diagram:

⌋ (RS\_BRF\_01544)

⌈

⌈

⌈

the uint8-array representation is passed to Com the transmission modes

cancel those outstanding repetitions and the transmission shall be started

done either immediately within the I-PDU RxIndication/ TxConfirmation made by the PduRouter or is deferred to the COM main function context.

Indication to the RTE AUTOSAR Software Component can use

timeouts or the application shall be provided with a default value to avoid

enable the communication with a fixed communication matrix.

19 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Rationale:* It shall be possible to provide the application with a configurable value in

*Supporting Material:* --

<span id="page-18-0"></span>**6.2.4 Signal invalidation**

*Type:* Valid

*Use Case:* See rationale,

*Supporting Material:* --

*Type:* Valid

*Use Case:* See rationale,

*Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

*Dependencies:* SRS\_Com\_02079

**6.2.4.1 [SRS\_Com\_02077] The AUTOSAR COM module shall support** 

*Description:* It shall be possible for the sender side RTE to indicate that it is not able to provide a valid value (e.g. sensor is faulty).

Starting a fail-safe routine if a sensor is broken.

like a valid value in the further processing.

*Rationale:* The AUTOSAR Software Component shall have (via the RTE) the

**6.2.4.2 [SRS\_Com\_02079] The AUTOSAR COM module shall support an optional notification when receiving invalidated data**

*Description:* Receiver-side the AUTOSAR COM module shall provide two

No indication to the RTE

*Rationale:* The RTE shall have the opportunity to notify its environment about reduced functionality (e.g. sensor is faulty)

**6.2.4.3 [SRS\_Com\_02087] The AUTOSAR COM module shall support an** 

*Description:* In case a signal is invalidated on sender-side and the receiver-side is

**optional substitution of received invalidated data**

the upper layer.

Starting a fail-safe routine if a sensor is broken.

This shall be done by writing a per signal configurable invalid value (outside of the range of the valid values) into the I-PDU which is handled

Therefore a special API shall be provided on the sender side AUTOSAR

(configurable) options if a sender indicates that it is not able to provide a

Indication to the RTE AUTOSAR Software Component can use

configured in that way, that no indication is given to the upper layer, the AUTOSAR COM module shall substitute the invalid value by the init value.

case the signal value received is invalid and no indication is given up to

Whether this substitution takes place shall be configurable.

opportunity to notify its environment about reduced functionality (e.g.

**invalidation of signals at sender side**

COM module.

sensor is faulty)

valid value

*Dependencies:* SRS\_Com\_02077, SRS\_Com\_02087

"spare values"

⌋ (RS\_BRF\_01600)

⌈

⌈

⌈

20 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Use Case:* See rationale

*Supporting Material:* --

**timeout**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* AMM/ VMM

*Supporting Material:* --

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01600)

I-PDU groups.

⌈

*Type:* Valid

*Use Case:* see rationale

<span id="page-19-0"></span>**6.2.5 I-PDU Groups and Mode Changes**

efficiently

groups

I-PDU groups

time configurable.

*Dependencies:* SRS\_Com\_00218, SRS\_Com\_00192

⌋ (RS\_BRF\_01544)

⌈

*Dependencies:* SRS\_Com\_02077, SRS\_Com\_02079

**6.2.4.4 [SRS\_Com\_02088] The AUTOSAR COM module shall support** 

shall be configurable.

*Description:* In case a signal timeout is configured in that way, that no indication is

*Rationale:* It shall be possible to provide the application with a configurable value in

This chapter collects the requirements for the definition and starting/ stopping of

**6.2.5.1 [SRS\_Com\_02090] The AUTOSAR COM module shall define a data-**

*Description:* The AUTOSAR COM module shall define a data-structure that allows

same direction (i.e. send or receive).

*Rationale:* To allow efficient mode changes, especially with respect to the AMM/ VMM

one function call to the AUTOSAR COM module.

**structure allowing efficiently starting and stopping of I-PDU groups**

**substituting the last received value by the init value in case of a signal** 

given to the upper layer, the AUTOSAR COM module shall substitute the last received value by the init value. Whether this substitution takes place

case of a signal timeout and no indication is given up to the upper layer.

starting and stopping of transmission and reception of multiple I-PDU

The maximum number of I-PDU groups within one ECU shall be compile

concept, it is required to change the state of multiple I-PDU groups within

The arbitrary nesting of I-PDU groups is no problem, since this can be resolved by the configuration tool, thus that each I-PDU only has to store an I-PDU group vector that declares to which I-PDU group it belongs.

Conceptually and per configuration it shall be allowed that one I-PDU group contains arbitrary other I-PDU groups containing I-PDUs of the

enabling or disabling the reception deadline monitoring of multiple

21 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Use Case:* For the LOM the transmission of all I-PDU groups is switched off, reception

**6.2.5.2 [SRS\_Com\_00218] The AUTOSAR COM module shall support starting**

*Description:* The AUTOSAR COM module shall be able to start and to stop sending

reflecting the new state as input parameter.

timers of the I-PDUs shall be reset or not.

*Rationale:* [DOC\_ISO\_COM] can only start/ stop communication (StartCOM and

*Use Case:* Such configurable groups of I-PDUs provide for example the possibility to

This feature is also needed for Bus Off handling.

**6.2.5.3 [SRS\_Com\_00192] The AUTOSAR COM module shall support enabling and disabling reception deadline monitoring of I-PDU groups**

*Description:* The AUTOSAR COM module shall provide the functionality to enable and

reflecting the new state as input parameter.

*Rationale:* This is needed to suppress wrong error handling in Listen Only Mode

the configured state (enabled/ disabled) shall be active.

the reception timeouts (reception deadline monitoring).

all I-PDUs are stopped per default.

only their reception (Silent Mode).

FlexRay applications).

high.

*Dependencies:* SRS\_Com\_00192, SRS\_Com\_02090

groups.

the first one.

*Dependencies:* SRS\_Com\_00218, SRS\_Com\_02090

and receiving for multiple I-PDU groups during runtime.

The corresponding API to this service shall take an I-PDU group vector

The minimum delay time and deadline monitoring shall be respected for started groups of I-PDUs. It shall be parameter driver if the corresponding

After a reset of the AUTOSAR COM module (normally reset of the ECU)

StopCOM services) as a whole. Such a limitation is too restrictive.

multi-function screen), while powertrain is not still powered on.

disable the transmission of all I-PDUs on a single channel, and enable

Such configurable groups of I-PDUs provide for example the possibility to start/ stop communication per logical channel of a single channel (e.g.

Start sending and receiving on the body domain (e.g. use of the radio and

Stop the transmission of I-PDUs but not the reception when bus load is too

disable reception deadline monitoring for multiple configurable I-PDU

The corresponding API to this service shall take an I-PDU group vector

After a reset of the AUTOSAR COM module (normally reset of the ECU),

(LOM, see use case). It is assumed that at least a second ECU on the same channel is also in LOM and does not provide the expected signals to

(maybe of only one I-PDU group) is still active but without supervision of

For example all ECUs on one channel (e.g. on CAN network) are in LOM, so there are no more periodic send signals on this channel, but the ECU has to be able to receive changes of the ECU state management.

**and stopping multiple I-PDU groups during runtime**

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01544)

⌈

22 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Description:* The AUTOSAR COM module shall cancel the transmission request of an I-

PDU in case a violation of the transmission deadline monitoring of an I-

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* valid

*Supporting Material:* --

**Router)**

*Type:* Valid

<span id="page-21-0"></span>**6.2.6 Packing signals into I-PDUs**

⌋ (RS\_BRF\_01632,RS\_BRF\_01544)

**API for signal groups**

**types as a consistent set of data**

[\[DOC\\_TR\\_GLOS\]](#page-29-7).

**6.2.6.1 [SRS\_Com\_02041] The AUTOSAR module shall handle complex data** 

*Description:* It is required by AUTOSAR to handle complex data types as a consistent

*Supporting Material:* For guarantee data consistency of complex AUTOSAR data types, signal

**6.2.6.2 [SRS\_Com\_02112] AUTOSAR COM shall provide a uint8-array based** 

*Description:* AUTOSAR COM shall provide an API to pass the serialized uint8-array representation of a signal group to COM. *Rationale:* The AUTOSAR transformer chain provides means to serialize composite

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to

<span id="page-21-1"></span>**6.2.7 Interface between the AUTOSAR COM module and the lower layer (PDU-**

[DOC\_ISO\_COM] leaves the interface between COM and the lower layers undefined. In AUTOSAR the only lower layer that AUTOSAR COM module interfaces is the PDU Router. The interfaces refer to the definitions in [\[DOC\\_COM\\_TYPES\]](#page-29-4). The

passed as one entity to COM.

*Dependencies:* SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084,

**6.2.7.1 [SRS\_Com\_02107] The AUTOSAR COM module shall cancel transmission requests in case of expired transmissions**

SRS\_Com\_02113

⌋ (RS\_BRF\_01632, RS\_BRF\_01544, RS\_BRF\_01560)

requirements are derived from [\[DOC\\_COM\\_TYPES\]](#page-29-4).

PDU is detected. *Rationale:* Needed to free buffers in the FlexRay interface.

groups are introduced. For definition of signal group see

*Rationale:* AUTOSAR provides complex data types; those have to be sent and received atomically via RTE, COM, etc. *Use Case:* Complex AUTOSAR data types, data consistency of signal groups.

RTE to the AUTOSAR COM module consistently.

set of data. Therefore, it is necessary to pass the data elements from the

data into a uint8-array representation. This serialized uint8-array shall be

enable the communication with a fixed communication matrix.

⌋ (RS\_BRF\_01544)

⌈

⌈

⌈

23 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Use Case:* Cancellation of outdated I-PDU

<span id="page-22-0"></span>**6.2.8 Support of Large Data Types**

*Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Use Case:* see Rationale

*Type:* Valid

*Supporting Material:* [\[DOC\\_ISO\\_GLOS\]](#page-30-1) ⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

⌈

⌈

⌈

*Dependencies:* RS\_BRF\_00303 see [\[DOC\\_RS\\_Features\]](#page-29-8)

**one dynamic length signal per I-PDU**

*Use Case:* Sending textual messages e.g. SMS. *Dependencies:* SRS\_Com\_02091, SRS\_Com\_02093

length signal.

other signals.

*Dependencies:* SRS\_Com\_02091, SRS\_Com\_02092

**fragmentation towards the RTE**

*Supporting Material:* [\[DOC\\_ISO\\_GLOS\]](#page-30-1) ⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

[\[DOC\\_ISO\\_GLOS\]](#page-30-1).

The AUTOSAR COM module shall support signals larger than the N-PDUs of the underlying busses. For these large signals also a dynamic length shall be supported.

**6.2.8.1 [SRS\_Com\_02092] The AUTOSAR COM module shall support at most** 

*Rationale:* If only one signal per I-PDU is allowed then the dynamical length does not

**6.2.8.2 [SRS\_Com\_02093] Dynamic length signal must be placed last in I-PDU**

I-PDU. This is the same approach as in [\[DOC\\_ISO\\_GLOS\]](#page-30-1).

length of the dynamic length signal from the length of the IPDU

All other signals and update-bits must be packed in front of the dynamical

dynamical length into the IPDU. The receiving COM can directly derive the

Signal groups may still be used to contain (one) dynamic length signal and

The COM/RTE/application will always receive/transmit complete large signals and dynamic length signals. Modules above TP are not involved in

*Description:* The dynamic length signal must be placed last in the dynamic length

*Rationale:* Placing the signal last in the frame removes the need of coding the

**6.2.8.3 [SRS\_Com\_02096] The AUTOSAR COM module shall not support** 

*Description:* The AUTOSAR COM module will always send and receive a complete signal (no fragmentation supported above TP).

have to be coded into the I-PDU. The receiver will calculate the length of the signal from the length of the IPDU. This is the same approach as in

*Description:* At most one dynamic length signal shall be supported per I-PDU.

The requirements of this chapter define the support of these data types.

24 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

the fragmentation process.

be put to the application

**and large signals via its configuration**

length signal in run-time

signal)

*Dependencies:* SRS\_Com\_02095

⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

*Use Case:* see Rationale *Dependencies:* SRS\_Com\_02097

⌋ (RS\_BRF\_01648,RS\_BRF\_01544)

<span id="page-23-0"></span>**6.2.9 Signal status information**

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Dependencies:* SRS\_Com\_02058

*Supporting Material:* Implementation proposal:

call.

update bit is set.

⌈

⌈

*Rationale:* Fragmentation should be hidden in the BSW architecture and should not

*Use Case:* It was discussed to have fragmentation for transmit/receive on application

**6.2.8.4 [SRS\_Com\_02098] The AUTOSAR COM module shall distinct normal** 

*Description:* There must be a configuration parameter that states if the signal has

*Rationale:* There is no use-case where a fixed length signal becomes a dynamic

**6.2.9.1 [SRS\_Com\_02030] The AUTOSAR COM module shall support to detect if a received signal or signal group was updated by the sender**

*Description:* It shall be possible for the receiver to identify and indicate to the upper

*Rationale:* When multiple signals /signal groups are placed in the same I-PDU, and

groups that have changed values.

be attached at configuration time.

this feature is provided shall be configurable per signal.

aware (it is not required for intra-ECU communication)

level to be able to find a more efficient implementation. This was however not approved since it would make the port-concept complex and bus-

dynamic length or predefined length (i.e. a "normal" signal or a large

layer if a signal/ signal group has been up dated by the sender. Whether

that I-PDU is sent more frequently than a signal/ signal group is update, the update bit provides a mechanism to detect only those signals/ signal

An update bit is optionally attached to a signal/ signal group and can only

In the sending ECU, when a signal/ signal group is sent by the application, the update bit is set automatically by COM as part of the SendMessage()

In the sending ECU, once the call to the lower layers to transmit the ECU has completed, all update bits in the recently sent I-PDU are cleared. In the receiving ECU, when an I-PDU is received, a signal/signal group with an associated update bit is only processed by COM if its update bit is set. Therefore filtering and informing the RTE etc. will only take place if the

When COM is started all up date bits in all I-PDUs are cleared.

In the receiving ECU, for a signal/signal group with an update bit, the reception deadline monitor for that signal/signal group (if configured) is

value for a specific signal/signal group has been received within a configurable, signal/signal group specific deadline, i.e. the AUTOSAR COM module shall check, whether the sender-side upper layers have

If a deadline violation of a specific signal/signal group is detected, the AUTOSAR COM module shall notify the upper receiving layers (the SWC via the RTE) about that fact. This information given to the upper receiving

The AUTOSAR COM module shall not do any substitution of signal/signal group values. If upper layers read signals/signal groups that have violated their deadline, the AUTOSAR COM module shall return the last value

not received in a pre-defined time (e.g. jitter of period to big, older than

deadline monitoring defined in [\[DOC\\_ISO\\_COM\]](#page-30-2) (Section 3.5.1). Here, deadline monitoring is done on the reception of I-PDUs but deadline

sequence received I-PDUs. This mechanism shall be a configurable option

The order I-PDUs are sent is important e.g. ordered information that logically is one unit but does not have to, or cannot, be transferred

Update bits do not have to reside in the I-PDU in a fixed relationship to the signal/signal group with which they are associated. The update bits could reside anywhere in the I-PDU subject to the same restrictions as any other

only reset if the update bit is set.

**6.2.9.2 [SRS\_Com\_02058] The AUTOSAR COM module shall support deadline monitoring for updated signals/signal groups on receiver side**

*Description:* The AUTOSAR COM module shall monitor on receiver-side, if an updated

explicitly sent the signal/signal group.

layers shall be signal/signal group specific.

*Rationale:* Due to latency times of communication systems or interrupts data might be

*Use Case:* Detect delays in communication system to make sure the application

*Supporting Material:* If no update bits are used, the AUTOSAR COM module provides the

**6.2.10.1 [SRS\_Com\_02099] The AUTOSAR COM module shall provide a** 

*Description:* The AUTOSAR COM module shall provide a mechanism to detect out of

*Rationale:* Out of sequence I-PDUs is a communication failure mode which is not already covered by existing mechanisms. *Use Case:* Detection of communication failure modes is needed for safety-related

**mechanism to detect out of sequence received I-PDUs**

of the AUTOSAR COM module.

applications.

atomically.

violations are notified per signal to the upper layer.

works on up-to-date data.

signal/signal group.

received.

max age).

*Dependencies:* SRS\_Com\_02030

⌋ (RS\_BRF\_01544, RS\_BRF\_00113)

<span id="page-24-0"></span>**6.2.10 I-PDU Counter**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌋ (RS\_BRF\_01544)

*Type:* valid

⌈

25 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

26 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**6.2.10.2 [SRS\_Com\_02100] The AUTOSAR COM module shall support** 

If I-PDU Counter mechanism is enabled or not

PDU content and characteristics of the physical link.

The properties of the included I-PDU Counter (number of bits and

incremented at each I-PDU transmission. The I-PDU Counter mechanism shall perform a check for correct I-PDU Counter of received I-PDUs. The I-PDU Counter shall be set up by the I-PDU transmitter and checked by

received I-PDUS i.e. that they arrive in the expected order and are not

related to communication (where one I-PDU is related to one frame):

The I-PDUs to include I-PDU Counter,

*Rationale:* Configuration is needed so that the mechanism can be adapted to the I-

**6.2.10.3 [SRS\_Com\_02101] The AUTOSAR COM module shall support the** 

*Description:* The I-PDU Counter shall be a counter that is stored in the I-PDU and

*Rationale:* Including an I-PDU Counter in an I-PDU makes it possible to keep track of

*Use Case:* Normal operation for communication of safety related information when

**6.2.10.4 [SRS\_Com\_02102] The AUTOSAR COM module shall support the** 

*Rationale:* The I-PDU Counter shall be able to detect the following failure modes

*Use Case:* Error handling for communication of safety related information when

repeated. This will improve error detection capability.

*Use Case:* Configuration of communication of safety related information when

**configuring the properties of the I-PDU Counter**

position in I-PDU)

including I-PDU Counter.

**incrementing and checking of the I-PDU Counter**

the I-PDU receiver.

**detection of out of sequence I-PDUs**

including I-PDU Counter.

*Description:* Detected out of sequence I-PDUs shall be discarded.

 one repeated I-PDU one spurious I-PDU

including I-PDU Counter.

*Description:* It shall be possible to configure:

⌋ (RS\_BRF\_01544)

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

⌈

⌈

⌈

27 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

*Description:* The I-PDU Replication mechanism shall, on the transmitting side, replicate

**6.2.11.1 [SRS\_Com\_02103] The AUTOSAR COM module shall provide a** 

*Description:* The AUTOSAR COM module shall provide a mechanism to detect

*Rationale:* Corrupted and repeated I-PDUs are communication failure modes which are not already covered by existing mechanisms. *Use Case:* Detection of communication failure modes is needed for safety-related

**6.2.11.2 [SRS\_Com\_02104] The AUTOSAR COM module shall support the** 

If I-PDU Replication mechanism is enabled or not

K and N shall be defined in [\[DOC\\_SWS\\_COM\]](#page-29-2). *Rationale:* Configuration is needed per I-PDU so that the mechanism can be adapted

communication does not provide adequate integrity.

The properties of the included I-PDU counter (number of bits and

Details about the supported replication mechanisms, that is the supported

to the I-PDU content, I-PDU period and characteristics of the physical link.

a set of I-PDUs, which are statically defined to be replicated, into several (N) I-PDU instances with different I-PDU IDs and communicate them on

The I-PDU Replication mechanism shall, on the receiving side, receive

**mechanism to detect corrupted received I-PDUs and to recover from** 

corrupted received I-PDUs and to recover from this failure mode. This mechanism shall be a configurable option of the AUTOSAR COM

It is important not to repeat an I-PDU e.g. an event in I-PDU causing a

<span id="page-26-0"></span>**6.2.11 I-PDU replication**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

⌈

⌈

⌈

**this failure mode**

module.

*Description:* It shall be possible to configure:

applications.

state transition.

**configuration of I-PDU replication mechanism**

The I-PDUs to replicate,

position in I-PDU)

*Use Case:* Communication of safety related information where existing

**transmission and reception of replicated I-PDUs**

the bus.

**6.2.11.3 [SRS\_Com\_02105] The AUTOSAR COM module shall support** 

 The number of replicas per I-PDU The voting properties (K out of N)

replicated I-PDU instances, evaluate and reconstruct the original I-PDU

communicated with increased protection against communication errors.

related to communication (where one I-PDU is related to one frame):

Detected errors shall be corrected if possible e.g. using voting.

mechanisms in order to detect and if possible recover from a set of failure

called Large Data COM (LargeDataCOM). LargeDataCOM shall provide support of a reduced set of features targeting communication of large and

It shall be possible to omit either one of the COM and LargeDataCOM

The I-PDU Replication mechanism shall include an I-PDU counter mechanism and use it to synchronize the voting and to detect repeated,

periodic safety related signals can be packed into an I-PDU and

using voting.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01649)

⌋ (RS\_BRF\_01544)

⌋ (RS\_BRF\_01544)

⌈

⌈

spurious and missing replicas.

*Use Case:* Communication of safety related information where existing

**detection of failures when receiving replicated I-PDUs**

*Rationale:* The I-PDU Replication mechanism is needed in order to support that

communication does not provide adequate integrity.

**6.2.11.4 [SRS\_Com\_02106] The AUTOSAR COM module shall support the** 

*Description:* The I-PDU Replication shall be able to detect the following failure modes

communication do not provide adequate integrity.

loss of all I-PDUs with a specific ID

*Rationale:* The I-PDU Replication is required as a complement to existing

*Use Case:* Communication of safety related information where existing

<span id="page-27-0"></span>**6.3 AUTOSAR LargeDataCOM specific functional requirements**

*Description:* In addition to AUTOSAR COM Module AUTOSAR shall offer a Module

dynamic data in a mainly event oriented way.

*Use Case:* Communication of data produced by serializers/ transformers like for

 one repeated I-PDU one spurious I-PDU one corrupted I-PDU

modes.

**6.3.1 [SRS\_Com\_02108] Support of Large Data COM**

modules if not needed.

*Rationale:* Efficiently support large and dynamic data.

example Some/IP.

28 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

29 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

**6.3.2 [SRS\_Com\_02109] Large Data COM shall support Transport Protocol-like** 

*Description:* Large Data COM shall support reception/ transmission via TP-APIs

**6.3.3 [SRS\_Com\_02110] Large Data COM shall support Interface-like** 

*Description:* Large Data COM shall support reception/ transmission via If-APIs

**6.3.4 [SRS\_Com\_02111] Large Data COM shall support Transmission** 

*Description:* Large Data COM shall support Transmission being Triggered by lower

transmission request of the application

*Use Case:* Provide current signal data to a new subscriber without waiting for the next

*Use Case:* Efficient communication of long signals, still fitting into one frame of the

according target bus. For example a 500 byte signal via SoAd.

*Rationale:* Support of communication without transport protocols.

*Use Case:* Efficient communication via e.g. FrTp. Efficient communication of very

large data not fitting in an Ethernet frame using TCP.

*Rationale:* Support of communication via transport protocols.

**communication**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**communication**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01649)

**Triggered by lower layer**

layer *Rationale:* Support of TriggerTransmit API.

<span id="page-28-0"></span>**6.4 Non-Functional Requirements (Qualities)**

⌋ (RS\_BRF\_01649)

⌋ (RS\_BRF\_01649)

⌈

⌈

⌈

None

30 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-29-0"></span>**7 References** 

<span id="page-29-4"></span>[DOC\_COM\_TYPES]

[DOC\_LAYER]

[DOC\_VFB]

<span id="page-29-3"></span>[DOC\_ECUC]

<span id="page-29-5"></span>[DOC\_SWS\_RTE]

<span id="page-29-2"></span>[DOC\_SWS\_COM]

[DOC\_SWS\_LDCOM]

<span id="page-29-7"></span>[DOC\_TR\_GLOS] Glossary

<span id="page-29-6"></span>[DOC\_TPS\_SWC]

<span id="page-29-8"></span>[DOC\_RS\_Features]

[TPS\_STDT]

<span id="page-29-1"></span>**7.1 Deliverables of AUTOSAR** 

Layered Sofware Architecture

AUTOSAR\_EXP\_VFB.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

Specification of the Virtual Functional Bus

Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

Specification of Communication AUTOSAR\_SWS\_COM.pdf

Specification of Large Data COM AUTOSAR\_SWS\_LargeDataCOM.pdf

AUTOSAR\_TR\_Glossary.pdf

Software Component Template

AUTOSAR\_RS\_Features.pdf

Standardization Template

Requirements on AUTOSAR Features

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

31 of 31 Document ID 2: AUTOSAR\_SRS\_COM - AUTOSAR confidential -

<span id="page-30-1"></span>[DOC\_ISO\_GLOS] ISO 17356-1:2005 Road vehicles -- Open interface for embedded automotive applications -- Part 1: General structure and terms, definitions and

<span id="page-30-2"></span>[DOC\_ISO\_COM] ISO 17356-4:2005 Road vehicles -- Open interface for embedded automotive applications -- Part 4: OSEK/VDX Communication (COM)

<span id="page-30-0"></span>**7.2 ISO**

abbreviated terms