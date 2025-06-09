**Document Title** Requirements on Transformer

**Document Change History**

• Editorial changes

Final to published

valid.

• Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding set to

• Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding • Minor corrections / clarifications /

Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Editorial changes; For details please refer to the ChangeDocumentation • Changed Document Status from

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

**Document Identification No** 657

2014-10-31 4.2.1

AUTOSAR Release Management

Initial Release

2 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Disclaimer**

**Table of Contents**

[1 Scope of this document](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Requirements Tracing](#page-7-0) 8

[4 Requirements](#page-8-0) 9

[4.1 General Requirements on Transformers](#page-8-1) . . . . . . . . . . . . . . . . . 9 [\[SRS\\_Xfrm\\_00001\] A transformer shall work on data given by the Rte](#page-8-2) . 9 [\[SRS\\_Xfrm\\_00002\] A transformer shall provide fixed interfaces](#page-8-3) . . . . . 9

[\[SRS\\_Xfrm\\_00003\] A Transformer shall support in-place and copy](#page-9-0)

[\[SRS\\_Xfrm\\_00005\] A transformer shall be able to deal with more data](#page-10-0)

[\[SRS\\_Xfrm\\_00007\] A deserializer transformer shall support extraction](#page-10-2)

[\[SRS\\_Xfrm\\_00010\] Each transformer class shall provide a fixed set of](#page-11-2)

[\[SRS\\_Xfrm\\_00011\] A transformer shall belong to a specific transformer](#page-12-0)

[4.2 SOME/IP Transformer Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . 14 [\[SRS\\_Xfrm\\_00101\] The SOME/IP Transformer shall define the serializa-](#page-13-1)

[\[SRS\\_Xfrm\\_00102\] The SOME/IP Transformer shall define a protocol](#page-13-2)

[\[SRS\\_Xfrm\\_00103\] The SOME/IP Transformer shall support exception](#page-14-0)

[\[SRS\\_Xfrm\\_00105\] The SOME/IP Transformer shall support au-](#page-14-1)

[\[SRS\\_Xfrm\\_00106\] The SOME/IP Transformer shall support serializa-](#page-14-2)

[4.3 COM Based Transformer Requirements](#page-16-0) . . . . . . . . . . . . . . . . . 17 [\[SRS\\_Xfrm\\_00201\] The COM Based Transformer shall define the seri-](#page-16-1)

[\[SRS\\_Xfrm\\_00202\] The COM Based Transformer shall take its configu-](#page-16-2)

[5 References](#page-17-0) 18

4 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

[\[SRS\\_Xfrm\\_00004\] A transformer shall support error handling](#page-9-1) . . . . . 10

[\[SRS\\_Xfrm\\_00006\] A Transformer shall support concurrent execution](#page-10-1) . 11

[\[SRS\\_Xfrm\\_00008\] A transformer shall specify its output format](#page-11-0) . . . . 12 [\[SRS\\_Xfrm\\_00009\] A fixed set of transformer classes shall exist](#page-11-1) . . . . 12

[buffering](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[than expected](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[of data](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[abstract errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[class](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[tion of atomic and structured data elements into linear arrays](#page-13-1) 14

[for inter-ECU Client/Server communication](#page-13-2) . . . . . . . . . . 14

[notification of applications](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15

[communication](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[tion of extensible data structs and methods](#page-14-2) . . . . . . . . . . 15

[arrays based on a fixed data mapping](#page-16-1) . . . . . . . . . . . . . 17

[ration from the COM module](#page-16-2) . . . . . . . . . . . . . . . . . . 17

[tonomous error reactions on the server side for client/server](#page-14-1)

[alization of atomic and structured data elements into linear](#page-16-1)

[1.1 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

<span id="page-4-0"></span>**1 Scope of this document**

all Transformers in AUTOSAR.

document.

The goal this document is to define a common set of basic requirements that apply to

For the sake of simplicity all requirements on Transformers are maintained in this one

The functional requirements defined in this document shall be referenced in each Soft-

5 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

ware Specification (SWS) document of the specific Transformers.

<span id="page-5-0"></span>**1.1 Document Conventions**

([\[1\]](#page-17-1)).

Traceability ([\[1\]](#page-17-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

included in the [\[2,](#page-17-2) AUTOSAR glossary].

There are no acronyms and abbreviations relevant within this document that are not

7 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

<span id="page-7-0"></span>**3 Requirements Tracing**

<span id="page-7-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall provide standardized interfaces

<span id="page-7-1"></span>**[RS\_BRF\_01316]** AUTOSAR RTE shall support data transformation

<span id="page-7-2"></span>**[RS\_BRF\_01424]** AUTOSAR services shall support communication

<span id="page-7-6"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

<span id="page-7-7"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer data transfer

<span id="page-7-4"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

transmission and reception of communication data

of signals into transferrable protocol data units

on user request, time based, and requested via

8 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

services

<span id="page-7-5"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall define

the underlying bus

of these.

The following table references the features specified in [\[3\]](#page-17-3) and links to the fulfillments

{**Feature**} {**Description**} {**Satisfied by**}

transparent to the Software Components

AUTOSAR CP R20-11

[\[SRS\\_Xfrm\\_00002\]](#page-8-3)

[\[SRS\\_Xfrm\\_00001\]](#page-8-2) [\[SRS\\_Xfrm\\_00002\]](#page-8-3) [\[SRS\\_Xfrm\\_00003\]](#page-9-0) [\[SRS\\_Xfrm\\_00004\]](#page-9-1) [\[SRS\\_Xfrm\\_00005\]](#page-10-0) [\[SRS\\_Xfrm\\_00006\]](#page-10-1) [\[SRS\\_Xfrm\\_00007\]](#page-10-2) [\[SRS\\_Xfrm\\_00008\]](#page-11-0) [\[SRS\\_Xfrm\\_00009\]](#page-11-1) [\[SRS\\_Xfrm\\_00010\]](#page-11-2) [\[SRS\\_Xfrm\\_00011\]](#page-12-0) [\[SRS\\_Xfrm\\_00101\]](#page-13-1) [\[SRS\\_Xfrm\\_00102\]](#page-13-2) [\[SRS\\_Xfrm\\_00103\]](#page-14-0) [\[SRS\\_Xfrm\\_00105\]](#page-14-1) [\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00001\]](#page-8-2)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00201\]](#page-16-1) [\[SRS\\_Xfrm\\_00202\]](#page-16-2)

[\[SRS\\_Xfrm\\_00106\]](#page-14-2)

<span id="page-8-0"></span>**4 Requirements**

which a transformer provides.

can work as well stateless.

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

to the Rte.

footer.

–

c*[\(RS\\_BRF\\_01316,](#page-7-1) [RS\\_BRF\\_01424\)](#page-7-2)*

inter-ECU communication.

<span id="page-8-3"></span>**[SRS\_Xfrm\_00002] A transformer shall provide fixed interfaces** d

9 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

formers.

<span id="page-8-1"></span>**4.1 General Requirements on Transformers**

A transformer takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the System Service Cluster which provide services to the RTE. The transformers are executed by the RTE when the RTE needs the service

A transformer is no library because transformers can hold an internal state but they

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, inter-ECU communication is transformed if configured accordingly. This configuration is done in the [\[4,](#page-17-4) System Template]. The maximum length of a transformer chain is limited to 255 trans-

The order of transformers configured in the [\[4,](#page-17-4) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

*Description:* A transformer shall work on data given by the Rte and outputs the result back

A transformer takes a complex data element, serializes it and gives a linear byte array back to the Rte. The Rte hands those data over to the Com stack for

A transformer calculates a checksum over the data and appends it as header or

*Rationale:* A transformer is called by the Rte with input data, it works in the data and produces a result. This result is given back to the Rte.

<span id="page-8-2"></span>**[SRS\_Xfrm\_00001] A transformer shall work on data given by the Rte** d

*Type:* valid

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-8-2)

–

c*[\(RS\\_BRF\\_01316,](#page-7-1) [RS\\_BRF\\_01056\)](#page-7-3)*

others.

–

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-8-2)

–

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Description:* A transformer shall provide fixed interfaces to the Rte which uses those

to call the transformer without further special information.

transformer chain and the data element to transform.

<span id="page-9-0"></span>**[SRS\_Xfrm\_00003] A Transformer shall support in-place and copy buffering** d

*Description:* A transformer shall support in-place and copy buffer mechanisms which allow a configuration of where to store the result of the transformer.

Appending a checksum works efficient inside the same buffer.

*Rationale:* The RTE as coordinator of the execution of transformers has to be informed

about error which occurred during the execution of the transformers.

The RTE aborts the execution of a transformer chain after an error.

10 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

The RTE notifies SWCs about transformer errors which lead to no abortion of a

*Use Case:* Serialization of complex data needs an input and an output buffer.

<span id="page-9-1"></span>**[SRS\_Xfrm\_00004] A transformer shall support error handling** d

*Description:* A transformer shall return its errors to the RTE.

transformer chain.

A transformer needs to provide certain interfaces to the Rte to enable the Rte

The signature of the interfaces depend on the position of the transformer in the

A transformer which provides a certain transformation functionality can be used in multiple systems if the input, output data and functional requirements are the

Depending on the transformer's functionality (e.g. serialization of complex data or adding checksums) different buffer mechanisms are more efficient than

interfaces to call the transformer.

same on the systems.

<span id="page-10-0"></span>**[SRS\_Xfrm\_00005] A transformer shall be able to deal with more data than ex-**

with that and ignore new added part at the end.

<span id="page-10-1"></span>**[SRS\_Xfrm\_00006] A Transformer shall support concurrent execution** d

*Description:* A transformer shall support concurrent execution.

*Use Case:* Usage of a transformer in more than one transformer chain.

which are subject to retransformation.

it concurrently.

*Dependencies:* [\[SRS\\_Xfrm\\_00001\]](#page-8-2)

–

*Use Case:* Extension of data on the bus by appending additional elements.

A transformer shall be able to deal with longer input data than it expects. A transformer shall discard the unexpected data but shall tolerate the expected

When an existing ECU is used in newer systems, the newer systems might need to transport additional data. These can be appended to the end of the already existing data on the network. The existing ECU has to be able to cope

The RTE coordinates the execution of the transformers. If the same data elements is access concurrently (e.g. by two runnables) or the same

Access to the same data element (of the same port) from two runnables.

<span id="page-10-2"></span>**[SRS\_Xfrm\_00007] A deserializer transformer shall support extraction of data** d

5

11 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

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

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

fraction.

–

4

*Use Case:* PortInterfaceMapping where the receiver only reads a subset of the data

*Description:* A transformer shall clearly specify how the format of its output data looks like.

The output of a transformer shall be clearly specified to enable the

Transformer on sender and receiver ECU are implemented by different

Processor architecture of sender and receiver ECU are different (e.g. little

implementation of the corresponding transformer on the remote ECU to be able

structure sent by the sender.

to work with the data.

endian and big endian).

parties/vendors.

–

*Use Case:* Common functionality

<span id="page-11-0"></span>**[SRS\_Xfrm\_00008] A transformer shall specify its output format** d

<span id="page-11-1"></span>**[SRS\_Xfrm\_00009] A fixed set of transformer classes shall exist** d

*Description:* A fixed set of transformer classes shall exist in AUTOSAR.

Common abstract error set

Further Supporting Material

*Rationale:* This gives the possibility to group transformers with the same functionality and define common properties and functionality for them.

<span id="page-11-2"></span>**[SRS\_Xfrm\_00010] Each transformer class shall provide a fixed set of abstract**

12 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

–

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Supporting Material:*

**errors** d

*Type:* valid

*Rationale:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Description:* Each transformer class shall provide a fixed set of abstract errors.

<span id="page-12-0"></span>**[SRS\_Xfrm\_00011] A transformer shall belong to a specific transformer class** d

*Rationale:* This specifies which functionality and which errors a transformer has to provide.

13 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

transformer is used.

*Use Case:* Abstraction of used transformers for the SWCs

Further Supporting Material

*Description:* A transformer shall belong to a specific transformer class.

*Use Case:* Abstraction of used transformers for the SWCs

Further Supporting Material

*Dependencies:* [\[SRS\\_Xfrm\\_00009\]](#page-11-1)

*Dependencies:* [\[SRS\\_Xfrm\\_00009\]](#page-11-1)

Each transformer of a class can return the errors defined for that class. This enables the SWCs to check for the existence for abstracted transformer errors without the knowledge whether a transformer is used at all and if yes what

<span id="page-13-0"></span>**4.2 SOME/IP Transformer Requirements**

world

ble

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Rationale:*

*Supporting Material:*

The **Scalable service-Oriented MiddlewarE over IP (SOME/IP) Transformer** linearizes data with the SOME/IP on-the-wire format and specifies an automotive/em-

The basic motivation to specify "yet another RPC-Mechanism" instead of using an

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

An algorithm to linearize the data is necessary to enable communication if SOME/IP transformers of different vendors/implementors are used in the

<span id="page-13-1"></span>**[SRS\_Xfrm\_00101] The SOME/IP Transformer shall define the serialization of**

bedded RPC mechanism for inter-ECU Client/Server communication.

existing infrastructure/technology is the goal to have a technology that:

• Provides the features required by automotive use-cases

**atomic and structured data elements into linear arrays** d

*Use Case:* Inter-ECU Sender/Receiver communication

–

**ECU Client/Server communication** d

communication.

OSEK) and even embedded devices without operating system

*Description:* The SOME/IP Transformer shall define the serialization of atomic and structured data elements into linear arrays.

different ECU which communicate with each other.

<span id="page-13-2"></span>**[SRS\_Xfrm\_00102] The SOME/IP Transformer shall define a protocol for inter-**

*Description:* The SOME/IP Transformer shall define a protocol for inter-ECU Client/Server

*Rationale:* A protocol is necessary to meet the functionality and requirements of the RTE and the SWCs regarding Client/Server communication. 5

14 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

Inter-ECU Client/Server communication

• Is scalable from tiny to large platforms

4

<span id="page-14-0"></span>**[SRS\_Xfrm\_00103] The SOME/IP Transformer shall support exception notifica-**

*Description:* The SOME/IP Transformer shall support exception notification of applications

<span id="page-14-1"></span>**[SRS\_Xfrm\_00105] The SOME/IP Transformer shall support autonomous error**

*Description:* The SOME/IP Transformer shall support autonomous error reactions on the

<span id="page-14-2"></span>**[SRS\_Xfrm\_00106] The SOME/IP Transformer shall support serialization of ex-**

15 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

supported in AUTOSAR's SWCs.

**reactions on the server side for client/server communication** d

server side for client/server communication

*Use Case:* Communication with non-AUTOSAR ECUs

Non-AUTOSR ECUs can throw application exceptions which can be

transported by SOME/IP. Access whether such an exception occurred shall be

A lot of error reactions on requests for client/server communication don't need active contribution of applications. For those the error handling shall be

transparent which means that the error messages are generated directly by the

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

**tion of applications** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01316\)](#page-7-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* Inter-ECU Client/Server communication

–

–

BSW.

*Use Case:* Transparent Error Handling

–

**tensible data structs and methods** d

The SOME/IP Transformer shall support serialization of structs and methods with tagged members/arguments. These tags serve as identifier for the individual member/argument. This allows that during deserialization unknown members/arguments can be skipped and that optional members which are not

This mechanism is required to realize optional members. Moreover, it allows easy extensibility of an interface definition while maintaining backward/forward

A struct/method in an interface can be extended by members/arguments at arbitrary positions at sender side. A receiver does not need to be adapted if it doesn't need the new members/arguments. A sender does not need to send

struct members which are optional and currently not available.

16 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

available do not need to be serialized.

compatibility.

–

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-4)*

<span id="page-16-0"></span>**4.3 COM Based Transformer Requirements**

tations.

**mapping** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* –

**the COM module** d

*Dependencies:* –

*Type:* valid

matrix

module[\[5\]](#page-17-5).

matrix

[\[5\]](#page-17-5)

–

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. This functionality shall also be available when the target bus system uses a fixed communication matrix with packed data represen-

<span id="page-16-1"></span>**[SRS\_Xfrm\_00201] The COM Based Transformer shall define the serialization of atomic and structured data elements into linear arrays based on a fixed data**

data from the fixed data mapping of the System Description.

<span id="page-16-2"></span>**[SRS\_Xfrm\_00202] The COM Based Transformer shall take its configuration from**

The COM module already copes with the handling of the communication matrix. The information is taken from the System Description and placed in the COM module's Ecu configuration. The COM Based Transformer can be configured according to the information from the COM module Ecu configuration.

Inter-ECU Sender/Receiver communication based on fixed communication

*Description:* The COM Based Transformer shall take its configuration from the COM

*Use Case:* Inter-ECU Sender/Receiver communication based on fixed communication

c*[\(RS\\_BRF\\_01316,](#page-7-1) [RS\\_BRF\\_01544,](#page-7-5) [RS\\_BRF\\_01560,](#page-7-6) [RS\\_BRF\\_01592\)](#page-7-7)*

Inter-ECU Client/Server communication

c*[\(RS\\_BRF\\_01316,](#page-7-1) [RS\\_BRF\\_01544,](#page-7-5) [RS\\_BRF\\_01560,](#page-7-6) [RS\\_BRF\\_01592\)](#page-7-7)*

17 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

structured data elements into linear arrays based on a fixed data mapping.

In order to support the interaction with a statically defined communication matrix the COM Based Transformer takes the information how to serialize the

*Description:* The COM Based Transformer shall define the serialization of atomic and

<span id="page-17-0"></span>**5 References**

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-17-5"></span>[5] Specification of Communication AUTOSAR\_SWS\_COM

<span id="page-17-4"></span>[4] System Template

<span id="page-17-3"></span>[3] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_SystemTemplate

18 of 18 Document ID 657: AUTOSAR\_SRS\_Transformer

AUTOSAR\_TPS\_StandardizationTemplate

**References**

<span id="page-17-2"></span>[2] Glossary