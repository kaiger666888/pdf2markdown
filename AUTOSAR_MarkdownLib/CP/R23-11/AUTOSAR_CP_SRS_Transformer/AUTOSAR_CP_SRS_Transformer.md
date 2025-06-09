• Editorial Changes - No content changes

• No content changes

• No content changes

• Editorial changes

published

5

1 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

• Extended Serialization for Data Structures in SOME/IP with

• Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

tag/length/value encoding set to valid.

• Changed Document Status from Final to

• Editorial changes; For details please refer to the ChangeDocumentation

**Document Title** Requirements on Transformer

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 657

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Initial Release

4

2 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Disclaimer**

[1 Scope of this document](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Requirements Tracing](#page-8-0) 9

[4 Requirements](#page-9-0) 10

[4.1 General Requirements on Transformers](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [\[SRS\\_Xfrm\\_00001\] A transformer shall work on data given by the Rte](#page-9-2) . . 10 [\[SRS\\_Xfrm\\_00002\] A transformer shall provide fixed interfaces](#page-10-0) . . . . . . 11 [\[SRS\\_Xfrm\\_00003\] A Transformer shall support in-place and copy buffering1](#page-10-1)1 [\[SRS\\_Xfrm\\_00004\] A transformer shall support error handling](#page-10-2) . . . . . . 11

[\[SRS\\_Xfrm\\_00005\] A transformer shall be able to deal with more data](#page-11-0)

[\[SRS\\_Xfrm\\_00007\] A deserializer transformer shall support extraction](#page-11-2)

[\[SRS\\_Xfrm\\_00010\] Each transformer class shall provide a fixed set of](#page-12-2)

[\[SRS\\_Xfrm\\_00011\] A transformer shall belong to a specific transformer](#page-13-0)

[4.2 SOME/IP Transformer Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [\[SRS\\_Xfrm\\_00101\] The SOME/IP Transformer shall define the serial-](#page-14-1)

[\[SRS\\_Xfrm\\_00102\] The SOME/IP Transformer shall define a protocol](#page-14-2)

[\[SRS\\_Xfrm\\_00103\] The SOME/IP Transformer shall support exception](#page-15-0)

[\[SRS\\_Xfrm\\_00105\] The SOME/IP Transformer shall support au-](#page-15-1)

[\[SRS\\_Xfrm\\_00106\] The SOME/IP Transformer shall support serializa-](#page-15-2)

[4.3 COM Based Transformer Requirements](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [\[SRS\\_Xfrm\\_00201\] The COM Based Transformer shall define the seri-](#page-16-1)

[\[SRS\\_Xfrm\\_00202\] The COM Based Transformer shall take its configu-](#page-16-2)

[A Change history of AUTOSAR traceable items](#page-18-0) 19

4 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

[\[SRS\\_Xfrm\\_00006\] A Transformer shall support concurrent execution](#page-11-1) . . 12

[\[SRS\\_Xfrm\\_00008\] A transformer shall specify its output format](#page-12-0) . . . . . 13 [\[SRS\\_Xfrm\\_00009\] A fixed set of transformer classes shall exist](#page-12-1) . . . . . 13

[than expected](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[of data](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[abstract errors](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[class](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[ization of atomic and structured data elements into linear arrays1](#page-14-1)5

[for inter-ECU Client/Server communication](#page-14-2) . . . . . . . . . . . 15

[notification of applications](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16

[communication](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[tion of extensible data structs and methods](#page-15-2) . . . . . . . . . . . 16

[arrays based on a fixed data mapping](#page-16-1) . . . . . . . . . . . . . . 17

[ration from the COM module](#page-16-2) . . . . . . . . . . . . . . . . . . . 17

[tonomous error reactions on the server side for client/server](#page-15-1)

[alization of atomic and structured data elements into linear](#page-16-1)

[1.1 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-18-1)

5 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

[lease R23-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Requirements in R23-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Requirements in R23-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Requirements in R23-11](#page-18-4) . . . . . . . . . . . . . . . . . 19

<span id="page-5-0"></span>**1 Scope of this document**

all Transformers in AUTOSAR.

document.

The goal this document is to define a common set of basic requirements that apply to

For the sake of simplicity all requirements on Transformers are maintained in this one

The functional requirements defined in this document shall be referenced in each Soft-

6 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

ware Specification (SWS) document of the specific Transformers.

<span id="page-6-0"></span>**1.1 Document Conventions**

([\[1\]](#page-17-0)).

Traceability ([\[1\]](#page-17-0)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

included in the [\[2,](#page-17-1) AUTOSAR glossary].

There are no acronyms and abbreviations relevant within this document that are not

8 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

<span id="page-8-0"></span>**3 Requirements Tracing**

<span id="page-8-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-8-1"></span>**[RS\_BRF\_01316]** AUTOSAR RTE shall support data

<span id="page-8-2"></span>**[RS\_BRF\_01424]** AUTOSAR services shall support

<span id="page-8-5"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

<span id="page-8-6"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall

<span id="page-8-4"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-8-7"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

underlying bus

**Requirement Description Satisfied by**

Software Components

communication services

communication data

define transmission and reception of

support mapping of signals into transferrable protocol data units

data transfer on user request, time based, and requested via the

Communication Protocols

provide standardized interfaces

transformation transparent to the

of these.

The following table references the features specified in [\[3\]](#page-17-2) and links to the fulfillments

**Table 3.1: RequirementsTracing**

9 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

[\[SRS\\_Xfrm\\_00002\]](#page-10-0)

[\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00001\]](#page-9-2)

[\[SRS\\_Xfrm\\_00106\]](#page-15-2)

[\[SRS\\_Xfrm\\_00001\]](#page-9-2) [\[SRS\\_Xfrm\\_00002\]](#page-10-0) [\[SRS\\_Xfrm\\_00003\]](#page-10-1) [\[SRS\\_Xfrm\\_00004\]](#page-10-2) [\[SRS\\_Xfrm\\_00005\]](#page-11-0) [\[SRS\\_Xfrm\\_00006\]](#page-11-1) [\[SRS\\_Xfrm\\_00007\]](#page-11-2) [\[SRS\\_Xfrm\\_00008\]](#page-12-0) [\[SRS\\_Xfrm\\_00009\]](#page-12-1) [\[SRS\\_Xfrm\\_00010\]](#page-12-2) [\[SRS\\_Xfrm\\_00011\]](#page-13-0) [\[SRS\\_Xfrm\\_00101\]](#page-14-1) [\[SRS\\_Xfrm\\_00102\]](#page-14-2) [\[SRS\\_Xfrm\\_00103\]](#page-15-0) [\[SRS\\_Xfrm\\_00105\]](#page-15-1) [\[SRS\\_Xfrm\\_00201\]](#page-16-1)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

<span id="page-9-0"></span>**4 Requirements**

which a transformer provides.

to the Rte.

footer.

–

c*[\(RS\\_BRF\\_01316,](#page-8-1) [RS\\_BRF\\_01424\)](#page-8-2)*

inter-ECU communication.

can work as well stateless.

formers.

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-9-1"></span>**4.1 General Requirements on Transformers**

A transformer takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the System Service Cluster which provide services to the RTE. The transformers are executed by the RTE when the RTE needs the service

A transformer is no library because transformers can hold an internal state but they

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, inter-ECU communication is transformed if configured accordingly. This configuration is done in the [\[4,](#page-17-3) System Template]. The maximum length of a transformer chain is limited to 255 trans-

The order of transformers configured in the [\[4,](#page-17-3) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

*Description:* A transformer shall work on data given by the Rte and outputs the result back

10 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

A transformer takes a complex data element, serializes it and gives a linear byte array back to the Rte. The Rte hands those data over to the Com stack for

A transformer calculates a checksum over the data and appends it as header or

*Rationale:* A transformer is called by the Rte with input data, it works in the data and produces a result. This result is given back to the Rte.

<span id="page-9-2"></span>**[SRS\_Xfrm\_00001] A transformer shall work on data given by the Rte** d

<span id="page-10-0"></span>**[SRS\_Xfrm\_00002] A transformer shall provide fixed interfaces** d

interfaces to call the transformer.

same on the systems.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-9-2)

–

c*[\(RS\\_BRF\\_01316,](#page-8-1) [RS\\_BRF\\_01056\)](#page-8-3)*

others.

–

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-9-2)

–

*Description:* A transformer shall provide fixed interfaces to the Rte which uses those

to call the transformer without further special information.

transformer chain and the data element to transform.

<span id="page-10-1"></span>**[SRS\_Xfrm\_00003] A Transformer shall support in-place and copy buffering** d

*Use Case:* Serialization of complex data needs an input and an output buffer.

<span id="page-10-2"></span>**[SRS\_Xfrm\_00004] A transformer shall support error handling** d

*Description:* A transformer shall return its errors to the RTE.

transformer chain.

*Description:* A transformer shall support in-place and copy buffer mechanisms which allow a configuration of where to store the result of the transformer.

Appending a checksum works efficient inside the same buffer.

*Rationale:* The RTE as coordinator of the execution of transformers has to be informed

about error which occurred during the execution of the transformers.

The RTE aborts the execution of a transformer chain after an error.

11 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

The RTE notifies SWCs about transformer errors which lead to no abortion of a

A transformer needs to provide certain interfaces to the Rte to enable the Rte

The signature of the interfaces depend on the position of the transformer in the

A transformer which provides a certain transformation functionality can be used in multiple systems if the input, output data and functional requirements are the

Depending on the transformer's functionality (e.g. serialization of complex data or adding checksums) different buffer mechanisms are more efficient than

<span id="page-11-0"></span>**[SRS\_Xfrm\_00005] A transformer shall be able to deal with more data than ex-**

with that and ignore new added part at the end.

<span id="page-11-1"></span>**[SRS\_Xfrm\_00006] A Transformer shall support concurrent execution** d

*Description:* A transformer shall support concurrent execution.

*Use Case:* Usage of a transformer in more than one transformer chain.

which are subject to retransformation.

structure sent by the sender.

*Use Case:* PortInterfaceMapping where the receiver only reads a subset of the data

12 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

it concurrently.

*Use Case:* Extension of data on the bus by appending additional elements.

A transformer shall be able to deal with longer input data than it expects. A transformer shall discard the unexpected data but shall tolerate the expected

When an existing ECU is used in newer systems, the newer systems might need to transport additional data. These can be appended to the end of the already existing data on the network. The existing ECU has to be able to cope

The RTE coordinates the execution of the transformers. If the same data elements is access concurrently (e.g. by two runnables) or the same

Access to the same data element (of the same port) from two runnables.

<span id="page-11-2"></span>**[SRS\_Xfrm\_00007] A deserializer transformer shall support extraction of data** d

A transformer which resides on the receiver side and outputs an

A transformer which resides on the receiver side and implements the

ImplementationDataType to the RTE shall support the output of a data element which contains only a subset of the data which are contained in the input.

deserialization functionality of a serializer transformer shall be able to output a complex data structure which consists only of a subset of the data structure which was used as input to the serializer transformer that produced the data

transformer is used in more than one transformer chain, the RTE might execute

**pected** d

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

fraction.

–

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-9-2)

–

–

<span id="page-12-0"></span>**[SRS\_Xfrm\_00008] A transformer shall specify its output format** d

<span id="page-12-1"></span>**[SRS\_Xfrm\_00009] A fixed set of transformer classes shall exist** d

*Rationale:* This gives the possibility to group transformers with the same functionality and define common properties and functionality for them.

<span id="page-12-2"></span>**[SRS\_Xfrm\_00010] Each transformer class shall provide a fixed set of abstract**

13 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

Each transformer of a class can return the errors defined for that class. This enables the SWCs to check for the existence for abstracted transformer errors without the knowledge whether a transformer is used at all and if yes what

*Description:* Each transformer class shall provide a fixed set of abstract errors.

*Description:* A fixed set of transformer classes shall exist in AUTOSAR.

Common abstract error set

Further Supporting Material

transformer is used.

*Use Case:* Abstraction of used transformers for the SWCs

Further Supporting Material

to work with the data.

endian and big endian).

parties/vendors.

–

*Use Case:* Common functionality

*Dependencies:* [\[SRS\\_Xfrm\\_00009\]](#page-12-1)

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Supporting Material:*

**errors** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* –

*Description:* A transformer shall clearly specify how the format of its output data looks like.

The output of a transformer shall be clearly specified to enable the

Transformer on sender and receiver ECU are implemented by different

Processor architecture of sender and receiver ECU are different (e.g. little

implementation of the corresponding transformer on the remote ECU to be able

<span id="page-13-0"></span>**[SRS\_Xfrm\_00011] A transformer shall belong to a specific transformer class** d

*Rationale:* This specifies which functionality and which errors a transformer has to provide.

14 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

*Description:* A transformer shall belong to a specific transformer class.

*Use Case:* Abstraction of used transformers for the SWCs

Further Supporting Material

*Dependencies:* [\[SRS\\_Xfrm\\_00009\]](#page-12-1)

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

<span id="page-14-0"></span>**4.2 SOME/IP Transformer Requirements**

world

ble

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Supporting Material:*

The **Scalable service-Oriented MiddlewarE over IP (SOME/IP) Transformer** linearizes data with the SOME/IP on-the-wire format and specifies an automotive/em-

The basic motivation to specify "yet another RPC-Mechanism" instead of using an

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

An algorithm to linearize the data is necessary to enable communication if SOME/IP transformers of different vendors/implementors are used in the

<span id="page-14-1"></span>**[SRS\_Xfrm\_00101] The SOME/IP Transformer shall define the serialization of**

<span id="page-14-2"></span>**[SRS\_Xfrm\_00102] The SOME/IP Transformer shall define a protocol for inter-**

*Description:* The SOME/IP Transformer shall define a protocol for inter-ECU Client/Server

*Rationale:* A protocol is necessary to meet the functionality and requirements of the RTE and the SWCs regarding Client/Server communication.

15 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

bedded RPC mechanism for inter-ECU Client/Server communication.

existing infrastructure/technology is the goal to have a technology that:

• Provides the features required by automotive use-cases

**atomic and structured data elements into linear arrays** d

*Use Case:* Inter-ECU Sender/Receiver communication

–

**ECU Client/Server communication** d

–

communication.

*Use Case:* Inter-ECU Client/Server communication

OSEK) and even embedded devices without operating system

*Description:* The SOME/IP Transformer shall define the serialization of atomic and structured data elements into linear arrays.

different ECU which communicate with each other.

Inter-ECU Client/Server communication

• Is scalable from tiny to large platforms

<span id="page-15-0"></span>**[SRS\_Xfrm\_00103] The SOME/IP Transformer shall support exception notifica-**

*Description:* The SOME/IP Transformer shall support exception notification of applications

<span id="page-15-1"></span>**[SRS\_Xfrm\_00105] The SOME/IP Transformer shall support autonomous error**

<span id="page-15-2"></span>**[SRS\_Xfrm\_00106] The SOME/IP Transformer shall support serialization of ex-**

*Description:* The SOME/IP Transformer shall support autonomous error reactions on the

supported in AUTOSAR's SWCs.

**reactions on the server side for client/server communication** d

available do not need to be serialized.

server side for client/server communication

*Use Case:* Communication with non-AUTOSAR ECUs

–

BSW.

*Use Case:* Transparent Error Handling

–

**tensible data structs and methods** d

–

compatibility.

Non-AUTOSR ECUs can throw application exceptions which can be

transported by SOME/IP. Access whether such an exception occurred shall be

A lot of error reactions on requests for client/server communication don't need active contribution of applications. For those the error handling shall be

transparent which means that the error messages are generated directly by the

The SOME/IP Transformer shall support serialization of structs and methods with tagged members/arguments. These tags serve as identifier for the individual member/argument. This allows that during deserialization unknown members/arguments can be skipped and that optional members which are not

This mechanism is required to realize optional members. Moreover, it allows easy extensibility of an interface definition while maintaining backward/forward

A struct/method in an interface can be extended by members/arguments at arbitrary positions at sender side. A receiver does not need to be adapted if it doesn't need the new members/arguments. A sender does not need to send

struct members which are optional and currently not available.

16 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

**tion of applications** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-4)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-8-1)*

<span id="page-16-0"></span>**4.3 COM Based Transformer Requirements**

tations.

**mapping** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**the COM module** d

*Dependencies:* –

matrix

module[\[5\]](#page-17-4).

matrix

[\[5\]](#page-17-4)

–

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. This functionality shall also be available when the target bus system uses a fixed communication matrix with packed data represen-

<span id="page-16-1"></span>**[SRS\_Xfrm\_00201] The COM Based Transformer shall define the serialization of atomic and structured data elements into linear arrays based on a fixed data**

data from the fixed data mapping of the System Description.

<span id="page-16-2"></span>**[SRS\_Xfrm\_00202] The COM Based Transformer shall take its configuration from**

*Description:* The COM Based Transformer shall take its configuration from the COM

*Use Case:* Inter-ECU Sender/Receiver communication based on fixed communication

c*[\(RS\\_BRF\\_01316,](#page-8-1) [RS\\_BRF\\_01544,](#page-8-5) [RS\\_BRF\\_01560,](#page-8-6) [RS\\_BRF\\_01592\)](#page-8-7)*

Inter-ECU Client/Server communication

c*[\(RS\\_BRF\\_01316,](#page-8-1) [RS\\_BRF\\_01544,](#page-8-5) [RS\\_BRF\\_01560,](#page-8-6) [RS\\_BRF\\_01592\)](#page-8-7)*

17 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

structured data elements into linear arrays based on a fixed data mapping.

In order to support the interaction with a statically defined communication matrix the COM Based Transformer takes the information how to serialize the

The COM module already copes with the handling of the communication matrix. The information is taken from the System Description and placed in the COM module's Ecu configuration. The COM Based Transformer can be configured according to the information from the COM module Ecu configuration.

Inter-ECU Sender/Receiver communication based on fixed communication

*Description:* The COM Based Transformer shall define the serialization of atomic and

**References**

<span id="page-17-1"></span>[2] Glossary

<span id="page-17-3"></span>[4] System Template

<span id="page-17-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-17-4"></span>[5] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-17-2"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_TPS\_SystemTemplate

18 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-18-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-18-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-18-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-18-4"></span>**A.1.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-18-1"></span>**A.1 Traceable item history of this document according to**

19 of 19 Document ID 657: AUTOSAR\_CP\_SRS\_Transformer