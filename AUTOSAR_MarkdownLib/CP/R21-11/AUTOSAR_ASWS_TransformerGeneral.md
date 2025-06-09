• Clarification of APIs defined as "Synchronous /Asynchronous"

• Fixed design issues with E2E communication protection for

• Added Error Codes for E2E • Moved TransformerError and TransformerForward to SWS\_StandardTypes

Std\_TransformerForward

• Changed Document Status from

• Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Contradiction solved in SWS\_Xfrm\_00108

methods

• Editorial changes

• Editorial changes

• Editorial changes

• Signatures improved

Final to published

• Added chapter 8.2.1

**Document Title** General Specification of

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Document Identification No** 658

Transformers

**Document Change History**

• Minor corrections / clarifications /

• Transformation of external-trigger

• Autonomous error responses of

• Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Transformation of intra-ECU

communication

transformers

Initial Release

2 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

events

editorial changes; For details please refer to the ChangeDocumentation

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional Specification](#page-14-0) 15

[7.1 Buffer Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Transformer Classes](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Serializer](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Safety](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Security](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4 Custom](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 Error Handling](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 Errors of Serializer Transformers](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.3.2 Errors of Safety Transformers](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [7.3.3 Errors of Security Transformers](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.3.4 Errors of Custom Transformers](#page-25-1) . . . . . . . . . . . . . . . . . 26 [7.4 Error Classification](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.1 Development Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.2 Runtime Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.3 Transient Faults](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.4 Production Errors](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.5 Extended Production Errors](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [7.4.5.1 XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-27-1) . . . . . . . . . 28

[7.5 Error Notification](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[8.1 Imported types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Type definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.1 Std\\_TransformerForward](#page-28-3) . . . . . . . . . . . . . . . . . . . . 29

[8 API specification](#page-28-0) 29

4 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

[8.3 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 <Mip>\\_ExtractProtocolHeaderFields](#page-30-0) . . . . . . . . . . . . . . 31 [8.3.2 <Mip>\\_<transformerId>](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [8.3.3 <Mip>\\_Inv\\_<transformerId>](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [8.3.4 <Mip>\\_Init](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.5 <Mip>\\_DeInit](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.6 <Mip>\\_GetVersionInfo](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [8.4 Callback notifications](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5 Scheduled functions](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6 Expected interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-45-0) 46

[A Referenced Meta Classes](#page-57-0) 58

5 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[10.1 How to read this chapter](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2 Containers and configuration parameters](#page-45-2) . . . . . . . . . . . . . . . . . 46 [10.2.1 XfrmGeneral](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.2 XfrmImplementationMapping](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [10.2.3 XfrmSignal](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.4 XfrmDemEventParameterRefs](#page-55-0) . . . . . . . . . . . . . . . . . 56

<span id="page-5-0"></span>**1 Introduction and functional overview**

like safety or security protection to a serialized stream.

linearize and transform data.

a linear byte array.

Transformer enable AUTOSAR systems to use a data transformation mechanism to

Transformers can be concatenated to transformer chains which are executed by the RTE for intra-ECU and inter-ECU communcation that is configured to be transformed.

A transformer provides well defined function signatures per each communication relation (port based and signal based), which is marked for transformation. The function signature depends on the transmitted data elements (Client/Server operation signature or Sender/Receiver interface signature) only. The output of a transformer will be always

A more powerful system can chain multiple transformers where the input of the first transformer in the chain gets the data from the RTE. Each following transformer uses the output of the preceding transformer as input. All transformers following the first one then have generic signature with just a byte array as IN and OUT parameter. Such an architecture could be used to design systems, where you can flexibly add functionality

6 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

cluded in the [\[1,](#page-7-2) AUTOSAR glossary].

There are no acronyms and abbreviations relevant to this document that are not in-

7 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

<span id="page-7-5"></span>[4] Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer

AUTOSAR\_SWS\_StandardTypes

AUTOSAR\_SRS\_BSWGeneral

<span id="page-7-8"></span>[7] Software Component Template

<span id="page-7-6"></span>[5] Specification of Standard Types

<span id="page-7-3"></span>[2] General Specification of Basic Software Modules

<span id="page-7-7"></span>[6] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

8 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**References**

<span id="page-7-2"></span>[1] Glossary

<span id="page-7-4"></span>[3] System Template

<span id="page-8-0"></span>**3.2 Related standards and norms**

9 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-8-1"></span>**3.3 Related specification**

Not applicable.

Not applicable.

<span id="page-9-0"></span>**4 Constraints and assumptions**

Both data transformation and communication itself are very extensive fields and can get quite complex because a lot of use cases and scenarios are theoretically possible. Because these have a big impact on the functionality of transformer (especially in the RTE), this diversity makes it necessary to impose a few restrictions and assumptions

If the transformation targets primarily the serialization of large complex data elements,it is most efficient when the transformation is used for communication over busses with large PDU sizes (e.g. Ethernet). If busses with small PDU size are used (e.g CAN), the byte array produced by the serializer would have to be spanned over multiple PDUs

Subject to transformation are the data elements ([VariableDataPrototype](#page-72-0)s) of ports typed with [SenderReceiverInterface](#page-69-0)s, the operations ([ClientServerOp](#page-59-0)[eration](#page-59-0)s) of ports typed with [ClientServerInterface](#page-58-0)s and non-queued external trigger events of ports typed with [TriggerInterface](#page-71-0)s with [swImplPolicy](#page-71-1) not set

This imposes the majority of restrictions and is therefore the most important contraint! As a consequence of this decision, it is not possible to transform whole PDUs. The reason for this is the fact that inside the RTE (where the transformation happens) there

Nonetheless, it is still possible to aggregate multiple transformed data elements of Sender/Receiver-Communication into one large PDU inside Com (each transformed data element is visible within Com as an [ISignal](#page-61-0)). But in this case, all data elements/ISignals contained in this PDU are transformed independently from each other, each including its own header (if the transformation adds headers). As a consequence of this, it is not possible to transform data structures where the data structure's sub-elements are produced by different data elements of different [PPortPro-](#page-67-0)

The length of the transformer chains is not limited by the solutions chosen within this concept. But to enable a memory efficient configuration and implementation, the maximum length is artificially limited to 255 because current use cases see a maximum

10 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

exist no PDUs because these are built inside the Com module.

<span id="page-9-1"></span>**4.1 Limitations**

to the transformers.

to queued.

[totype](#page-67-0)s/SWCs.

chain length of 3.

No restrictions.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

which is possible but inefficient.

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

the specific transformers.

the specific transformers.

<span id="page-10-3"></span>**5.1.2 Header file structure**

There are not dependencies to AUTOSAR SWS modules.

The code file structure of transformers is defined by the [\[2,](#page-7-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

The header file structure of transformers is defined by the [\[2,](#page-7-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

11 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[\[SWS\\_Xfrm\\_00060\]](#page-28-4)

[\[SWS\\_Xfrm\\_00057\]](#page-42-2) [\[SWS\\_Xfrm\\_00058\]](#page-41-1) [\[SWS\\_Xfrm\\_00059\]](#page-42-3)

[\[SWS\\_Xfrm\\_00057\]](#page-42-2) [\[SWS\\_Xfrm\\_00058\]](#page-41-1) [\[SWS\\_Xfrm\\_00059\]](#page-42-3)

[\[SWS\\_Xfrm\\_00060\]](#page-28-4)

[\[SWS\\_Xfrm\\_00070\]](#page-27-3) [\[SWS\\_Xfrm\\_00071\]](#page-27-4)

[\[SWS\\_Xfrm\\_00070\]](#page-27-3) [\[SWS\\_Xfrm\\_00071\]](#page-27-4)

[\[SWS\\_Xfrm\\_00017\]](#page-20-2) [\[SWS\\_Xfrm\\_00018\]](#page-20-3) [\[SWS\\_Xfrm\\_00019\]](#page-21-2) [\[SWS\\_Xfrm\\_00020\]](#page-21-3) [\[SWS\\_Xfrm\\_00021\]](#page-21-4) [\[SWS\\_Xfrm\\_00022\]](#page-21-5) [\[SWS\\_Xfrm\\_00023\]](#page-21-6) [\[SWS\\_Xfrm\\_00024\]](#page-21-7) [\[SWS\\_Xfrm\\_00025\]](#page-21-8) [\[SWS\\_Xfrm\\_00048\]](#page-21-9)

[\[SWS\\_Xfrm\\_CONSTR\\_09094\]](#page-52-0) [\[SWS\\_Xfrm\\_CONSTR\\_09095\]](#page-53-1) [\[SWS\\_Xfrm\\_CONSTR\\_09096\]](#page-53-2)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-11-8"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-11-4"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-11-1"></span>**[SRS\_Xfrm\_00001]** A transformer shall work on data

the API

<span id="page-11-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-11-3"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

given by the Rte

<span id="page-11-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

ment.

The following table references the SRS requirements which are fulfilled by this docu-

**Feature Description Satisfied by**

post-build configuration

<span id="page-11-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Xfrm\\_00061\]](#page-26-5)

function to read out the version information of a dedicated module

production errors and extended

12 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Modules shall apply a naming rule for enabling/disabling the existence of

[\[SWS\\_Xfrm\\_00034\]](#page-28-5) [\[SWS\\_Xfrm\\_00036\]](#page-31-1) [\[SWS\\_Xfrm\\_00037\]](#page-32-0) [\[SWS\\_Xfrm\\_00038\]](#page-32-1) [\[SWS\\_Xfrm\\_00039\]](#page-34-0) [\[SWS\\_Xfrm\\_00040\]](#page-35-0) [\[SWS\\_Xfrm\\_00041\]](#page-36-1) [\[SWS\\_Xfrm\\_00042\]](#page-36-2) [\[SWS\\_Xfrm\\_00043\]](#page-37-0) [\[SWS\\_Xfrm\\_00044\]](#page-37-1) [\[SWS\\_Xfrm\\_00045\]](#page-39-0) [\[SWS\\_Xfrm\\_00046\]](#page-40-0) [\[SWS\\_Xfrm\\_00047\]](#page-41-2) [\[SWS\\_Xfrm\\_00052\]](#page-36-3) [\[SWS\\_Xfrm\\_00053\]](#page-41-3) [\[SWS\\_Xfrm\\_00062\]](#page-29-1) [\[SWS\\_Xfrm\\_00100\]](#page-33-0) [\[SWS\\_Xfrm\\_00102\]](#page-34-1) [\[SWS\\_Xfrm\\_00103\]](#page-34-2) [\[SWS\\_Xfrm\\_00104\]](#page-39-1) [\[SWS\\_Xfrm\\_00105\]](#page-40-1) [\[SWS\\_Xfrm\\_00106\]](#page-32-2) [\[SWS\\_Xfrm\\_00107\]](#page-37-2) [\[SWS\\_Xfrm\\_00112\]](#page-31-2) [\[SWS\\_Xfrm\\_00113\]](#page-31-3) [\[SWS\\_Xfrm\\_00114\]](#page-31-4) [\[SWS\\_Xfrm\\_91001\]](#page-28-6) [\[SWS\\_Xfrm\\_91002\]](#page-30-1)

[\[SWS\\_Xfrm\\_00010\]](#page-19-1) [\[SWS\\_Xfrm\\_00011\]](#page-19-2) [\[SWS\\_Xfrm\\_00012\]](#page-19-3) [\[SWS\\_Xfrm\\_00013\]](#page-20-4) [\[SWS\\_Xfrm\\_00014\]](#page-20-5)

[\[SWS\\_Xfrm\\_00026\]](#page-22-2) [\[SWS\\_Xfrm\\_00027\]](#page-22-3) [\[SWS\\_Xfrm\\_00028\]](#page-22-4) [\[SWS\\_Xfrm\\_00029\]](#page-22-5) [\[SWS\\_Xfrm\\_00030\]](#page-22-6) [\[SWS\\_Xfrm\\_00051\]](#page-22-7)

[\[SWS\\_Xfrm\\_00008\]](#page-17-0) [\[SWS\\_Xfrm\\_00049\]](#page-17-1) [\[SWS\\_Xfrm\\_00108\]](#page-17-2)

[\[SWS\\_Xfrm\\_00001\]](#page-14-1) [\[SWS\\_Xfrm\\_00009\]](#page-17-3) [\[SWS\\_Xfrm\\_00054\]](#page-18-0) [\[SWS\\_Xfrm\\_00055\]](#page-18-1) [\[SWS\\_Xfrm\\_00056\]](#page-36-4) [\[SWS\\_Xfrm\\_00101\]](#page-18-2)

[\[SWS\\_Xfrm\\_00048\]](#page-21-9)

<span id="page-12-5"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-12-2"></span>**[SRS\_Xfrm\_00003]** A Transformer shall support in-place

<span id="page-12-4"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-12-1"></span>**[SRS\_Xfrm\_00005]** A transformer shall be able to deal

<span id="page-12-0"></span>**[SRS\_Xfrm\_00006]** A Transformer shall support

<span id="page-12-3"></span>**[SRS\_Xfrm\_00007]** A deserializer transformer shall

with more data than expected

concurrent execution

support extraction of data

13 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

and copy buffering

[\[SWS\\_Xfrm\\_00002\]](#page-17-4) [\[SWS\\_Xfrm\\_00003\]](#page-17-5) [\[SWS\\_Xfrm\\_00004\]](#page-17-6) [\[SWS\\_Xfrm\\_00005\]](#page-17-7) [\[SWS\\_Xfrm\\_00006\]](#page-17-8) [\[SWS\\_Xfrm\\_00007\]](#page-17-9)

[\[SWS\\_Xfrm\\_00029\]](#page-22-5) [\[SWS\\_Xfrm\\_00030\]](#page-22-6) [\[SWS\\_Xfrm\\_00031\]](#page-23-2) [\[SWS\\_Xfrm\\_00032\]](#page-23-3) [\[SWS\\_Xfrm\\_00033\]](#page-25-2) [\[SWS\\_Xfrm\\_00050\]](#page-25-3)

[\[SWS\\_Xfrm\\_00030\]](#page-22-6)

<span id="page-13-0"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

<span id="page-13-1"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall provide

<span id="page-13-2"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

a fixed set of abstract errors

specific transformer class

14 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-14-0"></span>**7 Functional Specification**

can work as well stateless.

255 transformers.

the RTE needs the service which a transformer provides.

A transformers takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the Communication Service Cluster which provides communication services to the RTE. The transformers are executed by the RTE when

A transformer is no library because transformers can hold an internal state but they

<span id="page-14-1"></span>**[SWS\_Xfrm\_00001]** dTransformers shall be stateful only, if the dedicated transformer

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, intra-ECU and inter-ECU communcation is transformed if configured accordingly. This configuration is done in the [\[3,](#page-7-4) System Template]. The maximum length of a transformer chain is limited to

The order of transformers configured in the [\[3,](#page-7-4) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

15 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

functionality requires maintaining a transformer state.c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

Please note that stateful transformers cannot be used like a library.

An example of inter-ECU data transformation is shown in Figure [7.1.](#page-15-0)

<span id="page-15-0"></span>**Figure 7.1: Transformer Example for Inter-ECU Communication**

In this example, a SWC sends complex data which are transformed using a transformer chains with two transformers. Transformer 1 serializes the data and Transformer 2 simply transforms them. On the receiver side, the same transformer chain is executed in reverse order with the respective retransformers. From the SWC's point of view it is totally transparent for them which transformer are used or whether transformers are

16 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Retransformer 1

ECU 1 Sending Application ECU 2 SWC

Transformer 1

used at all.

RTE

Transformer 2 Retransformer 2

**Com**

AUTOSAR CP R21-11

Receiving Application SWC

RTE

**Com**

A further example of data transformation is shown in Figure [7.2.](#page-16-0) Here the use-case of intra-ECU data transformation is addressed.

> **Appl-SW-C::<Fid>** (Appl.-Comp-Type)

**NVRAM-SW-C::NV** (Appl-Comp-Type)

Block

- data VariableDataPrototype

S/R-Interface

PR-Port

**Note:**

data.

PR-Port

Parameter/NVRAM

*DCM and NVdata*

*Sketch of SWC modelling*

**- AUTOSAR Confidential -**

data structures between the [NvBlockSwComponentType](#page-66-0) and the DCM.

that, the serialized (on-wire) format has to be fixed.

<span id="page-16-0"></span>DataPrototypeMapping

**Figure 7.2: Transformer Example for Intra-ECU Communication**

The shown intra-ECU transformer is used for converting different representations of

In general transformers have to specify their output format to enable remote ECUs or hardware-dependent BSW modules to correctly work with the transformed data. For

Please be aware that AUTOSAR currently doesn't specify any transformer which only serializes the payload and adds no header in front. The SOME/IP Transformer can serialize all kinds of data but it always adds a partial SOME/IP header in front of the

17 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Transformer**

**Transformer** PR-Port PR-Port

Descriptor Job finished feedback Trigger

AUTOSAR CP R21-11

**DCM-SW-C::DCM** (ServiceCompType)

S/R-Interface

-uint8-array

<span id="page-17-4"></span>**[SWS\_Xfrm\_00002]** dA transformer shall consider that the target ECU might have a different architecture than the sender ECU (e.g. 8/16/32bit, little/big endian, etc.) so

<span id="page-17-5"></span>**[SWS\_Xfrm\_00003]** dA transformer shall clearly define endianness of multi-byte

<span id="page-17-6"></span>**[SWS\_Xfrm\_00004]** dA transformer shall clearly define the ordering of the contained

<span id="page-17-7"></span>**[SWS\_Xfrm\_00005]** dA transformer shall clearly define the data semantics.c*[\(SRS\\_-](#page-13-0) [Xfrm\\_00008\)](#page-13-0)* (i.e. representation of data values, e.g. two's complement for signed

<span id="page-17-8"></span>**[SWS\_Xfrm\_00006]** dA transformer shall clearly define the source (=target) data type

<span id="page-17-9"></span>**[SWS\_Xfrm\_00007]** dA transformer shall clearly define the padding of data.c*[\(SRS\\_-](#page-13-0)*

All of this information is available statically during RTE generation and can therefore

A transformer gets its input data via a pointer which destination can vary in length. Therefore, an implementation of a transformer has to cope with input data which are

<span id="page-17-0"></span>**[SWS\_Xfrm\_00008]** dThe way to deal with unexpected data shall be specified by the transformer specific SWS. In general the transformer shall discard the unexpected data

This also includes the configurability of the [PortInterfaceMapping](#page-67-2) where it can be

<span id="page-17-1"></span>**[SWS\_Xfrm\_00049]** dAn implementation of a transformer shall be able to cope with NULL\_PTR as input data. The detailed behavior shall be specified in the specific trans-

<span id="page-17-2"></span>**[SWS\_Xfrm\_00108]** dA transformer which is called with NULL\_PTR as input data shall not change the output buffer unless the transformer invocation shall trigger an au-

<span id="page-17-3"></span>**[SWS\_Xfrm\_00009]** dA transformer shall be implemented re-entrant because there exist valid configurations which can lead to a concurrent execution of a transformer.c

This is independent whether the transformer keeps internal state or not. An explicit

It is possible to configure for a transformer (which is not the first in the the transformer chain of the sending side) to have access to the original data sent by the SWC. This

18 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

tonomous error reaction (see also [SWS\_Rte\_07420]).c*[\(SRS\\_Xfrm\\_00005\)](#page-12-1)*

synchronization mechanisms inside the transformer might be necessary.

of the data represented by the byte array if it is a serializer.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

This is determined by the connected [PortPrototype](#page-67-1)/[SystemSignal](#page-70-0).

data elements in the complex data if it is a serializer.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

the on-wire format shall be fixed.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

integers, character encoding for textual data, etc.)

be "hardcoded" in the transformer implementation.

but shall tolerate the expected fraction.c*[\(SRS\\_Xfrm\\_00005\)](#page-12-1)*

configured that a sender sends more data than the client receives.

words.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

*[Xfrm\\_00008\)](#page-13-0)*

longer than expected.

*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

former SWS.c*[\(SRS\\_Xfrm\\_00005\)](#page-12-1)*

is only supported for the non-first transformers on the sending/calling side (down from SWC to Rte), not for those on the receiving/called side (up from Rte to SWC). This configuration can be set in the [\[3,](#page-7-4) System Template]. The RTE ensures that the original data (which still are placed in the context of the SWC) are not modified by the SWC

<span id="page-18-0"></span>**[SWS\_Xfrm\_00054]** dIf a [VariableDataPrototype](#page-72-0) is mapped to multiple [ISig](#page-61-0)[nal](#page-61-0)s which referr to [DataTransformation](#page-60-0)s and if those [DataTransformation](#page-60-0)s referr to the same [TransformationTechnology](#page-70-1)s at the beginning of their list of ordered references transformer and no [XfrmVariableDataPrototypeIn](#page-51-0)[stanceRef](#page-51-0) is specified for that [TransformationTechnology](#page-70-1) and no ComBased-Transformer is included in the transformer chains, the execution should be optimzed.

As optimization those first transformers should be executed only once and the result should be taken as input for the further transformers for those [ISignal](#page-61-0)s.c*[\(SRS\\_-](#page-12-0)*

<span id="page-18-2"></span>**[SWS\_Xfrm\_00101]** dIf a [Trigger](#page-71-2) is mapped to multiple [ISignal](#page-61-0)s which refer to [DataTransformation](#page-60-0)s and if those [DataTransformation](#page-60-0)s refer to the same [TransformationTechnology](#page-70-1)s at the beginning of the ordered [transformer-](#page-61-1)[Chain](#page-61-1) and no [XfrmVariableDataPrototypeInstanceRef](#page-51-0) is specified for that [TransformationTechnology](#page-70-1) and no ComBasedTransformer is included in the

If multiple transformer chains in case of a signal fanout in RTE have the same set of transformers at the beginning of the transformer chain, it is possible to optimize and execute those transformers only once for all transformer chains together. The result can be shared between all transformer chains. This is only possible if no ComBased-

<span id="page-18-1"></span>**[SWS\_Xfrm\_00055]** dIf the transformer execution is optimized, the [XfrmImplemen](#page-48-1)[tationMapping](#page-48-1) shall map all transformers which execution can be optimized to the

If the transformer execution is optimized, the name pattern of the transformer function cannot fulfill the requirements on the name pattern anymore because the same function

19 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

transformer chains, the execution should be optimized.c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

until the end of the transformer chain.

*[Xfrm\\_00006\)](#page-12-0)*

Transformer is involved.

same [BswModuleEntry](#page-57-1).c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

transforms data for multiple [ISignal](#page-61-0)s.

Sending Application SWC

ISignal1

Receiving Application SWC

Transformer 6

Transformer 5

ISignal2

Transformer 4

Configuration Generated Code

Can be combined

**Figure 7.3: Example of a transformer optimization**

A transformer will usually work on the data and/or generate some protocol information which are stored in a header and/or footer of the output. Therefore it needs a place to write the result to. Transformers can work with two buffer handling modes: In-place buffer and out-of-place buffer. Which one is used is determined by the configuration in

<span id="page-19-1"></span>**[SWS\_Xfrm\_00010]** dA transformer which uses in-place buffering shall use the input buffer also as output buffer. (See [\[SWS\\_Xfrm\\_00040\]](#page-35-0) and [\[SWS\\_Xfrm\\_00045\]](#page-39-0))c

<span id="page-19-2"></span>**[SWS\_Xfrm\_00011]** dA transformer which uses out-of-place buffering shall work with two buffers: One for the input to the transformer and one for its output.c*[\(SRS\\_Xfrm\\_-](#page-12-2)*

<span id="page-19-3"></span>**[SWS\_Xfrm\_00012]** dA transformer which uses out-of-place buffering shall not alter

20 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

In this case, the transformation function takes just one buffer pointer argument

the [\[3,](#page-7-4) System Template] and influences the transformer's interface.

the data of the input buffer.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-2)*

Sending Application SWC

Transformer 1

Transformer 2 Transformer 3

ISignal1

<span id="page-19-0"></span>**7.1 Buffer Handling**

*[\(SRS\\_Xfrm\\_00003\)](#page-12-2)*

*[00003\)](#page-12-2)*

Receiving Application SWC

Transformer 6

Transformer 5

ISignal2

Transformer 4

Transformer 1

AUTOSAR CP R21-11

Transformer 1

Transformer 2 Transformer 3

The Rte allocates the buffers that are used by the transformers. It calculates the needed buffer size which is needed in worst case for the output. Details for buffer

Depending on the specific place of a transformer inside the transformer chain, not all transformers are able to use in-place buffering because a transformer is not allowed modify the original data in the context of the SWC. Also the last transformer on the receiving side cannot use in-place as it has to write its result directly into the buffer of

<span id="page-20-4"></span>**[SWS\_Xfrm\_00013]** dThe first transformer in the chain on the sending side shall use

<span id="page-20-5"></span>**[SWS\_Xfrm\_00014]** dThe last transformer in the chain on the receiving side shall use

Different kinds of transformers exist which fulfill totally different functionality. Hence the

A transformer class shall contain all transformers which provide similar functionality. At most one transformer of each transformer class shall be allowed per transformer chain.

Further transformer classes might be specified in future AUTOSAR releases.

A serializer transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) or no data (Trigger communication) from the RTE and provides the resulting byte array as an [ISignal](#page-61-0) or part of [IPdu](#page-61-2),

<span id="page-20-2"></span>**[SWS\_Xfrm\_00017]** dA serializer shall take data elements (complex or atomic) and

<span id="page-20-3"></span>**[SWS\_Xfrm\_00018]** dThe serialization algorithm shall be defined for all possible com-

21 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

serialize them into a linear representation (byte array).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

computation are given in [SWS\_Rte\_03867].

out-of-place buffering.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-2)*

out-of-place buffering.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-2)*

transformers are categorized into classes.

Currently, the following transformer classes are defined:

which is finally transmitted to the receiver by the COM stack.

<span id="page-20-0"></span>**7.2 Transformer Classes**

• Serializer

• Safety

• Security

• Custom

<span id="page-20-1"></span>**7.2.1 Serializer**

plex data input.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

the SWC.

So called "old-world" variable-size array data types are not supported by serializer transformers, only "new-world" variable-size array data types can be transformed. For details, refer to [constr\_1387] ([\[3,](#page-7-4) System Template]), [TPS\_SWCT\_01644], [TPS\_-

<span id="page-21-9"></span>**[SWS\_Xfrm\_00048]** dA deserializer transformer (serializer transformer on receiver side) shall be able to return all or a subset of the deserialized data to the RTE.c*[\(SRS\\_-](#page-11-1)*

The [\[4,](#page-7-5) SOME/IP Transformer] is a serializer transformer standardized by AUTOSAR.

A safety transformer protects the communication against unintentional modifications to

<span id="page-21-2"></span>**[SWS\_Xfrm\_00019]** dA safety transformer shall protect the inter-ECU communication

<span id="page-21-3"></span>**[SWS\_Xfrm\_00020]** dA safety transformer shall ensure the correct order of data trans-

<span id="page-21-4"></span>**[SWS\_Xfrm\_00021]** dA safety transformer shall ensure the correct content of data

This could be done for example by adding sequence counters and checksums which

A security transformer protects the communication against intentional modifications to

<span id="page-21-5"></span>**[SWS\_Xfrm\_00022]** dA security transformer shall protect the inter-ECU communica-

<span id="page-21-6"></span>**[SWS\_Xfrm\_00023]** dA security transformer shall ensure the authenticity of data trans-

<span id="page-21-7"></span>**[SWS\_Xfrm\_00024]** dA security transformer shall ensure the integrity of data trans-

<span id="page-21-8"></span>**[SWS\_Xfrm\_00025]** dA security transformer shall ensure the freshness of data trans-

This could be done for example by adding sequence counters and checksums which

22 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

SWCT\_01645], [TPS\_SWCT\_01642] and [TPS\_SWCT\_01643].

*[Xfrm\\_00001,](#page-11-1) [SRS\\_Xfrm\\_00007\)](#page-12-3)*

ensure a safe data transmission.

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

fulfill the safety requirements.

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

fulfill the security requirements.

<span id="page-21-1"></span>**7.2.3 Security**

transmissions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

ensure security of the bus communication.

tion of security related SWCs.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

of safety related SWCs.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

<span id="page-21-0"></span>**7.2.2 Safety**

Custom transformers are not specified by AUTOSAR but can be specified by any party in the development workflow to implement a transformer which is not standardized.

The transformers return errors to the RTE which coordinates the further execution and

<span id="page-22-2"></span>**[SWS\_Xfrm\_00026]** dTransformers shall return errors to the RTE as return codes.c

The RTE decides on the return codes whether to continue the execution of the trans-

There exist two different kinds of transformer errors: Soft Errors and Hard Errors. If a transformer returns a soft error, the Rte continues with the execution of the transformer chain. If a transformer returns a hard error,the Rte aborts the execution of the transformer chain because the error was so severe that there are no meaningful data for the

<span id="page-22-3"></span>**[SWS\_Xfrm\_00027]** dIf a transformer cannot generate a valid output, it shall return a

<span id="page-22-7"></span>**[SWS\_Xfrm\_00051]** dIf a transformer returns a hard error, it shall leave the output

<span id="page-22-4"></span>**[SWS\_Xfrm\_00028]** dIf a transformer produces an output but wants to signal warning

<span id="page-22-5"></span>**[SWS\_Xfrm\_00029]** dEach transformer class shall have its own set of abstract errors.c

<span id="page-22-6"></span>**[SWS\_Xfrm\_00030]** dEach transformer shall return only errors which are a subset of the errors defined for the transformer's transformer class.c*[\(SRS\\_Xfrm\\_00004,](#page-12-4) [SRS\\_-](#page-13-1)*

The consequences of the error handling specified here are that soft errors in early

23 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Custom transformers can be implemented as CDDs.

<span id="page-22-0"></span>**7.2.4 Custom**

<span id="page-22-1"></span>**7.3 Error Handling**

*[\(SRS\\_Xfrm\\_00004\)](#page-12-4)*

former chain or abort.

next transformer in the chain.

• 0x00: Success

The value range of errors is divided:

• 0x01 - 0x7F: Soft Errors

• 0x80 - 0xFF: Hard Errors

hard error.c*[\(SRS\\_Xfrm\\_00004\)](#page-12-4)*

buffer unchangedc*[\(SRS\\_Xfrm\\_00004\)](#page-12-4)*

*[\(SRS\\_Xfrm\\_00004,](#page-12-4) [SRS\\_Xfrm\\_00010\)](#page-13-1)*

*[Xfrm\\_00010,](#page-13-1) [SRS\\_Xfrm\\_00011\)](#page-13-2)*

Note:

to the SWC, it shall return a soft error.c*[\(SRS\\_Xfrm\\_00004\)](#page-12-4)*

For each transformer class, a fixed error set is defined.

the notifications of errors up to the SWC.

stages of a transformer chain (in execution order) might be masked by consecutive

In case the E2E transformer detects a corrupted (Wrong CRC) or masqueraded (wrong ID/CRC) message, it throws a soft error, while it is highly likely that the SomeIpXf will override this with a hard error if the message cannot be deserialized. So, a state transition of the E2E state machine might be masked by hard error of deserialization transformer. However, state machine state will stay INVALID as long as messages are invalid, so the INVALID state will be seen by the application once the deserializer is

In such cases, applications that want to rely on the state of E2E transformer state machine only, need to evaluate the hard errors of the deserializer properly in the appli-

<span id="page-23-2"></span>**[SWS\_Xfrm\_00031]** dA serializer transformer shall return one of the errors shown in

**Description**

tonomous error reactions.

the sending transformer.

Hard These are reserved to be compliant with SOME/IP

0x87 Hard The version of the receiving transformer didn't match

0x88 Hard Interface version of serialized data is not supported.

0x89 Hard The received message is malformed. The transformer is not able to produce an output.

0x8a Hard The received message type was not expected.

which defines errors with these values that don't relate to serialization and thus can't be created by a trans-

**Error Type**

E\_NO\_DATA 0x01 Soft No data available which can be deserialized.

E\_SER\_GENERIC\_ERROR 0x81 Hard A generic not precisely detailed error occured.

*Reserved* 0x80 Hard This is reserved to avoid number clashes for au-

former.

**Table 7.1: Errors of serializer transformers**

<span id="page-23-3"></span>**[SWS\_Xfrm\_00032]** dA safety transformer shall return one of the errors shown in Ta-

24 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Code**

0x86

E\_OK 0x00 - Serialization was successful.

hard errors in a later transformer of the chain.

able to deserialize a message.

Table [7.1.](#page-23-4)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-1)*

<span id="page-23-4"></span>**Error Name Error**

*Reserved* 0x82 -

<span id="page-23-1"></span>**7.3.2 Errors of Safety Transformers**

ble [7.2.](#page-24-0)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-1)*

E\_SER\_WRONG\_ PROTOCOL\_VERSION

E\_SER\_WRONG\_ INTERFACE\_VERSION

E\_SER\_WRONG\_ MESSAGE\_TYPE

MESSAGE

E\_SER\_MALFORMED\_

<span id="page-23-0"></span>**7.3.1 Errors of Serializer Transformers**

Example:

cation.

**Description**

were received.

of transformer.

curred.

failed.

them.

curred.

ceived.

used.

ceived.

is not active.

due to a counter jump.

because a check failed.

safety and no new data received

ceived. E2EStateMachine disabled.

of transformer.

were received.

counter was received.

<span id="page-24-0"></span>**Error Name Error**

**Code**

E\_SAFETY\_VALID\_REP 0x01 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_SEQ 0x02 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_ERR 0x03 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_NND 0x05 Soft Communication is valid according to

E\_SAFETY\_NODATA\_OK 0x20 Soft No data are available since initialization

E\_SAFETY\_NODATA\_REP 0x21 Soft No data are available since initializa-

E\_SAFETY\_NODATA\_SEQ 0x22 Soft No data are available since initialization

E\_SAFETY\_NODATA\_ERR 0x23 Soft No data are available since initializa-

E\_SAFETY\_NODATA\_NND 0x25 Soft No data are available since initialization

E\_SAFETY\_INIT\_OK 0x30 Soft Not enough data were received to use

E\_SAFETY\_INIT\_REP 0x31 Soft Not enough data were received to use

E\_SAFETY\_INIT\_SEQ 0x32 Soft Not enough data were received to use

E\_SAFETY\_INIT\_ERR 0x33 Soft Not enough data were received to use

E\_SAFETY\_INIT\_NND 0x35 Soft Not enough data were received to use

E\_SAFETY\_INVALID\_OK 0x40 Soft The data are invalid and cannot be

E\_SAFETY\_INVALID\_REP 0x41 Soft The data are invalid and cannot be used

E\_SAFETY\_INVALID\_SEQ 0x42 Soft The data are invalid and cannot be used

E\_SAFETY\_INVALID\_ERR 0x43 Soft The data are invalid and cannot be used

E\_SAFETY\_INVALID\_NND 0x45 Soft Communication is invalid according to

E\_SAFETY\_NOSM\_OK 0x60 Soft Communication is safe, Statemachine

E\_SAFETY\_NOSM\_REP 0x61 Soft Data with a repeated counter were re-

25 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

E\_OK 0x00 - The communication is safe.

**Error Type**

AUTOSAR CP R21-11

although data with a repeated counter

although a counter jump occurred.

although the check itself failed.

safety, but no new data received.

tion of transformer because a repeated

of transformer and a counter jump oc-

tion of transformer. Therefore the check

them but some with a repeated counter

them, additionally a counter jump oc-

them, additionally no new data re-

because a repeated counter was re-

them, additionally a check failed.

E2EStateMachine disabled.

E2EStateMachine disabled.

E2EStateMachine disabled.

abled E2E check.

duced nonetheless.

data could be produced.

**Description**

**Error Name Error**

<span id="page-25-0"></span>**7.3.3 Errors of Security Transformers**

<span id="page-25-4"></span>**Error Name Error**

<span id="page-25-1"></span>**7.3.4 Errors of Custom Transformers**

<span id="page-25-5"></span>**Error Name Error**

Table [7.3.](#page-25-4)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-1)*

Note:

Library.

**Code**

E\_SAFETY\_NOSM\_SEQ 0x62 Soft A counter jump occurred.

E\_SAFETY\_NOSM\_ERR 0x63 Soft The data are invalid and cannot

E\_SAFETY\_NOSM\_NND 0x65 Soft No new data available.

E\_SAFETY\_NOSM\_DEC 0x66 Soft Disabled E2E State machine and dis-

E\_SAFETY\_SOFT\_RUNTIMEERROR 0x77 Soft A runtime error occured, safety prop-

E\_SAFETY\_HARD\_RUNTIMEERROR 0xFF Hard A runtime error occured, safety proper-

**Table 7.2: Errors of safety transformers**

The values 0x04, 0x24, 0x34 and 0x44 are already reserved due to internal use of E2E

<span id="page-25-2"></span>**[SWS\_Xfrm\_00033]** dA security transformer shall return one of the errors shown in

E\_SEC\_NOT\_AUTH 0x01 Soft The data was not authenticated correctly.

<span id="page-25-3"></span>**[SWS\_Xfrm\_00050]** dA custom transformer shall return one of the custom errors spec-

26 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Error Type**

**Error Type**

**Table 7.3: Errors of security transformers**

**Description**

**Description**

**Code**

E\_SEC\_NOT\_FRESH 0x02 Soft The data was not fresh.

ified for the custom transformer. See Table [7.4.](#page-25-5)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-1)*

E\_OK 0x00 - No error occured.

**Code**

E\_OK 0x00 - The communication is secure.

E\_E2E\_HARD\_SAFETY\_ERR 0x8d Hard Not further specified E2E error

**Error Type**

AUTOSAR CP R21-11

be used because a check failed.

erties could not be checked (state or status cannot be determined) but nonprotected output data could be pro-

ties could not be checked and **no** output

Soft A transformer specific soft error occured.

Hard A transformer specific hard error occured.

**Error Name Error**

<span id="page-26-0"></span>**7.4 Error Classification**

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

[SWS\_BSW\_00102] totally written in uppercase.

<span id="page-26-1"></span>**7.4.1 Development Errors**

<span id="page-26-5"></span>**[SWS\_Xfrm\_00061]** d

c*[\(SRS\\_BSW\\_00337\)](#page-11-2)*

<span id="page-26-2"></span>**7.4.2 Runtime Errors**

<span id="page-26-3"></span>**7.4.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-26-4"></span>**7.4.4 Production Errors**

There are no production errors.

Init

selected

**Code**

0x01 - 0x7F

0x80 - 0xFF

**Error Type**

**Table 7.4: Errors of custom transformers**

*Type of error Related error code Error value*

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

where MIP is the Module Implementation Prefix of the transformer as defined in

27 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Description**

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

<span id="page-27-0"></span>**7.4.5 Extended Production Errors**

*Short Description:*

*Secondary Parameters:*

*Monitor Frequency:*

*Time Required:* N/A

<span id="page-27-2"></span>**7.5 Error Notification**

Defined in [\[2,](#page-7-3) SWS BSW General].

<span id="page-27-1"></span>**7.4.5.1 XFRM\_E\_MALFORMED\_MESSAGE**

shown in Table [7.5.](#page-27-5)c*[\(SRS\\_BSW\\_00466,](#page-11-3) [SRS\\_BSW\\_00469\)](#page-11-4)*

<span id="page-27-5"></span>*Error Name:* XFRM\_E\_MALFORMED\_MESSAGE

malformed.

N/A

This chapter list and specifies the Extended Production Errors for transformers.

<span id="page-27-3"></span>**[SWS\_Xfrm\_00070]** dA transformer shall support the Extended Production Errors

*Long Description:* The data handed over to the transformer was malformed. The transformer

*Detection Criteria:* Fail The format of the transformer's input doesn't

**Table 7.5: Extended Production Errors of transformers**

<span id="page-27-4"></span>**[SWS\_Xfrm\_00071]** dThe Extended Production Error XFRM\_E\_MALFORMED\_MESSAGE shall exist for every transformer which has [XFRM\\_-](#page-56-0)

28 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

On every execution of transformer.

[E\\_MALFORMED\\_MESSAGE](#page-56-0) set.c*[\(SRS\\_BSW\\_00466,](#page-11-3) [SRS\\_BSW\\_00469\)](#page-11-4)*

Transformer not able to produce output due to malformed message content.

PASS The format of the transformer's input conforms to

conform to the specification of the specific

the specification of the specific transformer.

was not able to produce an output based on the input because it was

transformer.

<span id="page-28-5"></span>**[SWS\_Xfrm\_00034]** dA transformer shall use the [ImplementationDataType](#page-65-0)s defined by RTE in the transformer's Module Interlink Types Header file.c*[\(SRS\\_Xfrm\\_-](#page-12-5)*

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

*Description* This is the type of the data structure containing the initialization data for the transformer.

The data type Std\_TransformerForward is a struct which contains the forwarded

The Std\_TransformerForward represents a forwarded transformer status in the context of a certain transformer chain. The specific meaning of the values of

29 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

status and the transformer class to which the forwarded status applies. (see [\[5\]](#page-7-6)).

Module Interlink Types Header file, see [SWS\_Rte\_07503].

Rte Rte.h Rte\_Cs\_TransactionHandleType

*Module Header File Imported Type*

implementation specific *Type* –

*Comment* –

A transformer shall further use the types defined in the following table.

<span id="page-28-0"></span>**8 API specification**

<span id="page-28-1"></span>**8.1 Imported types**

<span id="page-28-6"></span>**[SWS\_Xfrm\_91001]** d

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

<span id="page-28-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* <Mip>.h

*Name* {Mip}\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-11-5) [SRS\\_BSW\\_00441\)](#page-11-6)*

<span id="page-28-3"></span>**8.2.1 Std\_TransformerForward**

<span id="page-28-4"></span>**[SWS\_Xfrm\_00060]** d

*Elements*

*[00002\)](#page-12-5)*

Std

Std\_TransformerForward is always to be seen for the specific transformer chain

This section defines the generic interfaces of all transformers. These are detailed by

<span id="page-29-1"></span>**[SWS\_Xfrm\_00062]** dThe name pattern transformerId should be used for the APIs which belong to the [BswModuleEntry](#page-57-1) referenced from a [XfrmImplementation-](#page-48-1)

• Com\_<ComSignalName> if no [XfrmVariableDataPrototypeInstanceRef](#page-51-0) exists in the [XfrmImplementationMapping](#page-48-1) and [XfrmISignalRef](#page-55-1) is used in

• Com\_<ComSignalGroupName> if no [XfrmVariableDataPrototypeIn](#page-51-0)[stanceRef](#page-51-0) exists in the [XfrmImplementationMapping](#page-48-1) and [XfrmISignal-](#page-54-0)[GroupRef](#page-54-0) is used in [XfrmSignal](#page-53-3) and the data are sent/received using Com

• LdCom\_<LdComIpduName> if no [XfrmVariableDataPrototypeIn](#page-51-0)[stanceRef](#page-51-0) exists in the [XfrmImplementationMapping](#page-48-1) and the data

• <ComponentName>\_<p>\_<o> if [XfrmVariableDataPrototypeIn-](#page-51-0)

• <ComponentName> is the [shortName](#page-68-0) of the [SwComponentPrototype](#page-70-2) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-51-0).

• <p> is the [shortName](#page-68-0) of the [PortPrototype](#page-67-1) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-51-0). (This is comparable to p used

• <o> is the [shortName](#page-68-0) of the [VariableDataPrototype](#page-72-0) referenced by [Xfrm-](#page-51-0)[VariableDataPrototypeInstanceRef](#page-51-0). (This is comparable to o used in the

• <ComSignalName> is the [shortName](#page-68-0) of ComSignal which references the [ISignal](#page-61-0) (using ComSystemTemplateSystemSignalRef that references [ISignalToIPduMapping](#page-64-0) which references the [ISignal](#page-61-0)) that references the

• <ComSignalGroupName> is the [shortName](#page-68-0) of ComSignalGroup which references the [ISignalGroup](#page-63-0) (using ComSystemTemplateSystemSignal-GroupRef that references [ISignalToIPduMapping](#page-64-0) which references the

30 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[ISignalGroup](#page-63-0)) that references the [DataTransformation](#page-60-0).

[XfrmSignal](#page-53-3) and the data are sent/received using Com module.

for which the data type represents the transformer status.

the specifications of the specific transformer modules.

are sent/received using LdCom module.

<span id="page-29-0"></span>**8.3 Function definitions**

[Mapping](#page-48-1):

where

module.

[stanceRef](#page-51-0) exists.

in the RTE APIs.)

[DataTransformation](#page-60-0).

RTE APIs.)

• <LdComIpduName> is the [shortName](#page-68-0) of LdComIPdu which references the [ISignal](#page-61-0) (using LdComSystemTemplateSignalRef that references [ISignalToIPduMapping](#page-64-0) which references the [ISignal](#page-61-0)) that references the

The name pattern for transformerId is not necessary from the technical point of view to get the transformer working but defines a reliable pattern which simplifies the

The signature of the transformer function also depends on the configuration parameter [XfrmVariableDataPrototypeInstanceRef](#page-51-0). If this parameter is used, the SWC,

This also leads to the generation of multiple transformer functions for one [XfrmSignal](#page-53-3) if the same [ISignal](#page-61-0) or [ISignalGroup](#page-63-0) is referenced by several [XfrmImplementa-](#page-48-1)

port and data element influence the name of the transformer signature.

*Syntax* Std\_ReturnType <Mip>\_ExtractProtocolHeaderFields **(** const uint8**\*** buffer, uint32 bufferLength,

> Std\_MessageTypeType**\*** messageType, Std\_MessageResultType**\*** messageResult

bufferLength Length of the buffer

*Return value* Std\_ReturnType E\_OK: Relevant protocol header fields have been extracted

successfully.

communication (i.e., REQUEST and RESPONSE and OK and ERROR).

header. *Description* Function to extract the relevant protocol header fields of the message and the type of the

31 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

messageType Canonical representation of the message type (extracted from the transformers protocol header).

messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

message result of a transformer. - At the time being, this is limited to the types used for C/S

E\_NOT\_OK: An error occurred during parsing of the protocol

[DataTransformation](#page-60-0).

<span id="page-30-0"></span>**8.3.1 <Mip>\_ExtractProtocolHeaderFields**

*Service Name* <Mip>\_ExtractProtocolHeaderFields

**)**

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

understandability.

[tionMapping](#page-48-1)s.

<span id="page-30-1"></span>**[SWS\_Xfrm\_91002]** d

*Service ID [hex]* 0x5

*Parameters (inout)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-31-2"></span>**[SWS\_Xfrm\_00112]** dThe function <Mip>\_ExtractProtocolHeaderFields specified in [\[SWS\\_Xfrm\\_91002\]](#page-30-1) shall exist in case the respective transformer processes relevant protocol header fields related to the type of a message and the type of the message result. – This function shall extract this information and provide it in a canon-

<span id="page-31-3"></span>**[SWS\_Xfrm\_00113]** dThe function <Mip>\_ExtractProtocolHeaderFields specified in [\[SWS\\_Xfrm\\_91002\]](#page-30-1) shall return E\_NOT\_OK in case of an error (e.g., parsing error) during extraction. Neither messageType nor messageResult shall be modified

<span id="page-31-4"></span>**[SWS\_Xfrm\_00114]** dThe function <Mip>\_ExtractProtocolHeaderFields spec-

ified in [\[SWS\\_Xfrm\\_91002\]](#page-30-1) shall return E\_OK otherwise.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

ical representation via its output arguments.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

in this case.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

<span id="page-31-0"></span>**8.3.2 <Mip>\_<transformerId>**

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

uint8**\*** buffer, uint32**\*** bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

communication.

00186] and [SWS\_BSW\_00187]).

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of Sender/Receiver

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[6,](#page-7-7) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

32 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

<span id="page-31-1"></span>**[SWS\_Xfrm\_00036]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

where

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00036\]](#page-31-1) exists on the sender side for each trans-

<span id="page-32-0"></span>**[SWS\_Xfrm\_00037]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-31-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTrans](#page-62-0)[formation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by [SenderReceiverToSignalMapping](#page-69-1), a [SenderRecRecordElementMapping](#page-69-2) or

<span id="page-32-2"></span>**[SWS\_Xfrm\_00106]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-31-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [DataPrototypeMapping](#page-60-1) in the

**[**const <datatype>**\*** csTransactionHandle**]**,

const Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType.

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

requests. 5

33 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTansactionHandleImplementationDataTypeRef which

sequenceCounter) needed to differentiate between multiple

formed Sender/Receiver communication which uses transformation.

a [SenderRecArrayElementMapping](#page-68-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

role firstToSecondDataTransformation.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

**[**Std\_ReturnType returnValue**]**, **[**<paramtype> data\_1, **...** <paramtype> data\_n**]**

RTE

BSW\_00102]

<span id="page-32-1"></span>**[SWS\_Xfrm\_00038]** d

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

uint8**\*** buffer, uint32**\*** bufferLength,

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

transformed on server side for transmission to the calling client. This argument is only available for serializers of the response of a Client/Server communication and if the ClientServerOperation

4

bufferLength Used length of the buffer

outputs a uint8 array containing the transformed data.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• datatype is data type corresponding to the [ImplementationDataType](#page-65-0) referenced by [XfrmCSTansactionHandleImplementationDataTypeRef](#page-49-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[6,](#page-7-7) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Please note that both the IN and IN/OUT arguments of the [ClientServerOpera](#page-59-0)[tion](#page-59-0) which are transformed are IN arguments from the transformer's point of view

<span id="page-33-0"></span>**[SWS\_Xfrm\_00100]** dIf the value of the returnValue parameter is inside the range of hard errors (0x80-0xFF), the implementation of [\[SWS\\_Xfrm\\_00038\]](#page-32-1) shall ignore the values of the [ClientServerOperation](#page-59-0)'s arguments data\_1, ..., data\_n as they

34 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

because both are only read by the transformer and not written.

are not filled with meaningful values.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

... ...

*Parameters (inout)* None

*Available via* <Mip>.h

00186] and [SWS\_BSW\_00187]).

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

RTE

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

*Parameters (out)*

returnValue Return value of the server runnable which needs to be

has at least one PossibleError defined. data\_1 Client/Server operation argument which shall be transformed (in

data\_n Client/Server operation argument which shall be transformed (in

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

communication. It takes the operation arguments and optionally the return value as input and

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

the same order as in the corresponding interface)

the same order as in the corresponding interface)

<span id="page-34-0"></span>**[SWS\_Xfrm\_00039]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00038\]](#page-32-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTrans](#page-62-0)[formation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by [ClientServerToSignalMapping](#page-59-1) in the [callSignal](#page-59-2) or [returnSignal](#page-59-3).c

> buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

> The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of external trigger

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00102\]](#page-34-1) exists on the trigger source side for each

<span id="page-34-2"></span>**[SWS\_Xfrm\_00103]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00102\]](#page-34-1) shall exist for the first referenced [TransformationTech](#page-70-1)[nology](#page-70-1) in the ordered [transformerChain](#page-61-1) of a [DataTransformation](#page-60-0) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTransfor](#page-62-0)[mation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by a

35 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

transformed external trigger event which uses transformation.

[TriggerToSignalMapping](#page-72-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

<span id="page-34-1"></span>**[SWS\_Xfrm\_00102]** d

*Service ID [hex]* 0x03

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

events.

uint8**\*** buffer, uint32**\*** bufferLength

**[**Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields**]**,

ProtocolHeaderFields.

inputBuffer This argument only exists for transformers configured for

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

transformer.

*Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of Sender/Receiver

5

36 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

communication.

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType.

inputBufferLength This argument holds the length of the transformer's input data (in the inputBuffer argument).

originalData These arguments only exists for transformers on the sending side

Optional pointer to the function that shall be used to extract relevant protocol header fields of a previous transformer in the transformer chain. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmTransformerClassExtract

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTansactionHandleImplementationDataTypeRef which

out-of-place transformation. It holds the input data for the

• This denotes the data element represented by the VariableDataPrototype if a Sender/Receiver

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. This parameter points to the buffer with the output of the previous transformer. If the current transformer has a headerLength different from 0, the output data of the previous transformer begin at position headerLength.

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

• This denotes all arguments of the ClientServerOperation if a Client/Server communication is transformed.

that are configured for access to the original data.

communication is transformed.

**[**const <datatype>**\*** csTransactionHandle**]**,

<span id="page-35-0"></span>**[SWS\_Xfrm\_00040]** d

*Service ID [hex]* 0x03

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

Fields

uint8**\*** buffer, uint32**\*** bufferLength, **[**const uint8**\*** inputBuffer**]**, uint32 inputBufferLength, **[**<paramtype> originalData**]**

*Reentrancy* Non Reentrant Depends on specific transformer extractProtocolHeader

4

• datatype is data type corresponding to the [ImplementationDataType](#page-65-0) referenced by [XfrmCSTansactionHandleImplementationDataTypeRef](#page-49-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[6,](#page-7-7) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

<span id="page-36-1"></span>**[SWS\_Xfrm\_00041]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00040\]](#page-35-0) shall exist for the non-first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [Transformation-](#page-70-1)[Technology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role

<span id="page-36-3"></span>**[SWS\_Xfrm\_00052]** dEach function that satisfies the name pattern <Mip>\_<transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-57-1) which has the same [shortName](#page-68-0) and is referenced by [Xfrm-](#page-51-1)

That means that [XfrmTransformerBswModuleEntryRef](#page-51-1) has to exist in any case if this transformer is used on sender side. It can only be omitted if the transformer is only

<span id="page-36-4"></span>**[SWS\_Xfrm\_00056]** dIf the transformer execution is optimized and one function transforms data (independent from the position in the transformer chain) for multiple [ISig](#page-61-0)[nal](#page-61-0)s, the <sigName> of the functions name pattern (<Mip>\_<transformerId>) may be any [shortName](#page-68-0) of any [ISignal](#page-61-0) which is transformed by that [BswModuleEn-](#page-57-1)

37 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Available via* <Mip>.h

00186] and [SWS\_BSW\_00187]).

[dataTransformation](#page-62-0).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

[TransformerBswModuleEntryRef](#page-51-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

RTE

BSW\_00102]

used on receiver side.

[try](#page-57-1).c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

<span id="page-36-2"></span>**[SWS\_Xfrm\_00042]** d

<span id="page-36-0"></span>**8.3.3 <Mip>\_Inv\_<transformerId>**

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

buffer Buffer allocated by the RTE, where the still serialized data are

bufferLength Used length of the buffer. If executeDespiteDataUnavailability is

*Parameters (out)* dataElement Data element which is the result of the transformation and

*Description* This function is the interface of a first transformer in a transformer chain of Sender/Receiver

*Return value* uint8 0x00 (E\_OK): Transformation successful

transformer, the length will be equal to 0.

contains the deserialized data element

0x01 - 0xff: Specific errors

communication (this is the last executed transformer on the receiving side!).

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

<span id="page-37-0"></span>**[SWS\_Xfrm\_00043]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-36-2) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTrans](#page-62-0)[formation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by [SenderReceiverToSignalMapping](#page-69-1), a [SenderRecRecordElementMapping](#page-69-2)

<span id="page-37-2"></span>**[SWS\_Xfrm\_00107]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-36-2) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [DataPrototypeMapping](#page-60-1) in the role

38 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

or a [SenderRecArrayElementMapping](#page-68-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

firstToSecondDataTransformation.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

stored by the Rte. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer,

set to true and the RTE cannot provide data as input to the

it will hand over a NULL pointer to the transformer.

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

BSW\_00102]

<span id="page-37-1"></span>**[SWS\_Xfrm\_00044]** d

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

RTE

where

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength, <type>**\*** dataElement

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

RTE

where

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength,

**[**<paramtype> data**]**

**[**<datatype>**\*** csTransactionHandle**]**,

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Transformation successful

data\_n, and returnValue).

00186] and [SWS\_BSW\_00187]).

**[**Std\_ReturnType**\*** returnValue**]**,

Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

buffer Buffer allocated by the RTE, where the still transformed data are

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType. TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTansactionHandleImplementationDataTypeRef which

sequenceCounter) needed to differentiate between multiple

transformed on server side for transmission to the calling client. This argument is only available for deserializers of the response of a Client/Server communication and if the ClientServer Operation has at least one PossibleError defined.

stored by the Rte

requests.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• datatype is data type corresponding to the [ImplementationDataType](#page-65-0) referenced by [XfrmCSTansactionHandleImplementationDataTypeRef](#page-49-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[6,](#page-7-7) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element before all data conversion activities of the

39 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

returnValue Return value of the server runnable which needs to be

0x01 - 0xff: Specific errors

communication (this is the last executed transformer on the receiving side!). It takes the constant buffer (IN parameter buffer) of length (IN parameter bufferLength which may be smaller than the maximum buffer size used by the RTE for buffer allocation) as input and outputs the operation arguments and optionally the return value (OUT parameters data\_1, ...,

data Client/Server operation argument which shall be transformed (in

the same order as in the corresponding interface)

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Please note that both the IN/OUT and OUT arguments of the [ClientServerOpera](#page-59-0)[tion](#page-59-0) which are transformed are OUT arguments from the transformer's point of view

<span id="page-39-0"></span>**[SWS\_Xfrm\_00045]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00044\]](#page-37-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTechnology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTrans](#page-62-0)[formation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by [ClientServerToSignalMapping](#page-59-1) in the [callSignal](#page-59-2) or [returnSignal](#page-59-3).c*[\(SRS\\_-](#page-12-5)*

buffer Buffer allocated by the RTE, where the still serialized data are

0x01 - 0xff: Specific errors

event communication (this is the last executed transformer on the trigger sink side!).

stored by the Rte

bufferLength Used length of the buffer

*Description* This function is the interface of a first transformer in a transformer chain of external trigger

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00104\]](#page-39-1) exists on the trigger sink side for each

40 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

transformed external trigger event which uses transformation.

because both are only written by the transformer and not read.

BSW\_00102]

*[Xfrm\\_00002\)](#page-12-5)*

*Parameters (in)*

<span id="page-39-1"></span>**[SWS\_Xfrm\_00104]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

<span id="page-40-1"></span>**[SWS\_Xfrm\_00105]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00104\]](#page-39-1) shall exist for the first referenced [TransformationTechnology](#page-70-1) in the ordered [transformerChain](#page-61-1) of a [DataTransformation](#page-60-0) if the [DataTrans](#page-60-0)[formation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [dataTransformation](#page-62-0) where the [ISignal](#page-61-0) references a [SystemSignal](#page-70-0) which is referenced by a [TriggerToSig-](#page-72-1)

**[**<datatype>**\*** csTransactionHandle**]**,

**[**Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields**]**,

ProtocolHeaderFields. inputBuffer This argument only exists for transformers configured for

*Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

transformer.

*Return value* uint8 0x00 (E\_OK): Transformation successful

Optional pointer to the function that shall be used to extract relevant protocol header fields of a previous transformer in the transformer chain. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmTransformerClassExtract

out-of-place transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will

the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTansactionHandleImplementationDataTypeRef which

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

really were. It is possible that the length of the output is shorter

the transformer with its output. If executeDespiteData Unavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

hand over a NULL pointer to the transformer.

transformer, the length will be equal to 0.

inputBufferLength This argument holds the length of the transformer's input data (in

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType.

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

5

41 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

bufferLength Here, the transformer informs the Rte how large the output data

than the maximum buffer size allocated.

[nalMapping](#page-72-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

Fields

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

uint8**\*** buffer, uint32**\*** bufferLength, **[**const uint8**\*** inputBuffer**]**, uint32 inputBufferLength

*Reentrancy* Non Reentrant Depends on specific transformer extractProtocolHeader

<span id="page-40-0"></span>**[SWS\_Xfrm\_00046]** d

*Service ID [hex]* 0x04

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous

4 *Description* This function is the interface of a transformer which is not the first transformer in a transformer

• datatype is data type corresponding to the [ImplementationDataType](#page-65-0) referenced by [XfrmCSTansactionHandleImplementationDataTypeRef](#page-49-0).

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

<span id="page-41-2"></span>**[SWS\_Xfrm\_00047]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00046\]](#page-40-0) shall exist for the non-first reference in the list of ordered references transformer from a [DataTransformation](#page-60-0) to a [TransformationTech](#page-70-1)[nology](#page-70-1) if the [DataTransformation](#page-60-0) is referenced by an [ISignal](#page-61-0) in the role [data-](#page-62-0)

<span id="page-41-3"></span>**[SWS\_Xfrm\_00053]** dEach function that satisfies the name pattern <Mip>\_Inv\_- <transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-57-1) which has the same [shortName](#page-68-0) and is referenced by

That means that [XfrmInvTransformerBswModuleEntryRef](#page-50-0) has to exist in any case if this transformer is used on receiver side. It can only be omitted if the transformer

5

42 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[XfrmInvTransformerBswModuleEntryRef](#page-50-0).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

const {Mip}\_ConfigType**\*** config

used by the RTE for buffer allocation.

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

RTE

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

is only used on sender side.

*Service Name* <Mip>\_Init

*Service ID [hex]* 0x01

*Syntax* void <Mip>\_Init **(**

**)**

<span id="page-41-0"></span>**8.3.4 <Mip>\_Init**

<span id="page-41-1"></span>**[SWS\_Xfrm\_00058]** d

[Transformation](#page-62-0).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-5)*

where

chain. It takes the output of an earlier transformer in the chain and transforms the data. The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

4

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

43 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Parameters (in)* config Pointer to the transformer's configuration data.

*Description* This service initializes the transformer for the further processing.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <Mip>.h

BSW\_00102]

<span id="page-42-0"></span>**8.3.5 <Mip>\_DeInit**

<span id="page-42-3"></span>**[SWS\_Xfrm\_00059]** d

*Service ID [hex]* 0x02

*Available via* <Mip>.h

BSW\_00102]

<span id="page-42-2"></span>**[SWS\_Xfrm\_00057]** d

<span id="page-42-1"></span>**8.3.6 <Mip>\_GetVersionInfo**

where

*Service Name* <Mip>\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Mip>\_DeInit **(**

void **)**

*Description* This service deinitializes the transformer.

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

where

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

*Service Name* <Mip>\_GetVersionInfo

*Service ID [hex]* 0x00

*Return value* None

*Available via* <Mip>.h

BSW\_00102]

<span id="page-43-0"></span>**8.4 Callback notifications**

There are no callback notifications.

<span id="page-43-1"></span>**8.5 Scheduled functions**

<span id="page-43-2"></span>**8.6 Expected interfaces**

There are no expected interfaces.

where

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void <Mip>\_GetVersionInfo **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

Std\_VersionInfoType**\*** VersionInfo

*Description* This service returns the version information of the called transformer module.

Transformers have no scheduled functions applicable for all transformers.

44 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

<span id="page-44-0"></span>**9 Sequence diagrams**

There are no sequence diagrams

45 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-45-0"></span>**10 Configuration specification**

EcuC of the transformer can be generated.

<span id="page-45-1"></span>**10.1 How to read this chapter**

<span id="page-45-2"></span>**10.2 Containers and configuration parameters**

cause the generator of a transformer has all necessary information.

[Functional Specification](#page-14-0) and [chapter](#page-28-0) [8](#page-28-0) [API specification.](#page-28-0)

SWS\_BSWGeneral]

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-45-1) [10.1](#page-45-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Sectin [10.2](#page-45-2) specifies the structure (containers) and the parameters of transformers.

Transformer are configured on system level in [\[3,](#page-7-4) System Template] and on software component level in [\[7,](#page-7-8) Software Component Template]. Out of this information, a basic

For details refer to the [\[2,](#page-7-3) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters for a general transformer configuration. The detailed meanings of the parameters describe [chapter](#page-14-0) [7](#page-14-0)

Specific transformers use this EcuC and fill it with their contents. The EcuC should be created automatically based on the information of [DataTransformationSet](#page-61-3) be-

46 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

intend to leave [section](#page-45-1) [10.1](#page-45-1) in the specification to guarantee comprehension.

XfrmDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

XfrmVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

Xfrm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

AUTOSAR CP R21-11

XfrmInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

Identifiable

Identifiable

AtpBlueprintable AtpPrototype

AtpPrototype

PortPrototype AutosarDataPrototype VariableDataPrototype

Software Component Template

SwComponentPrototype

DataTransformation

System Template

+parameter

TransformationTechnology

1..\* {ordered}

+transformerChain

AbstractImplementationDataType

ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

XfrmInvTransformerBswModuleEntryRef: EcucForeignReferenceDef destinationType = BSW-MODULE-ENTRY

XfrmCSTansactionHandleImplementationDataTypeRef: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

**Figure 10.1: AR\_EcucDef\_Xfrm**

47 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

XfrmTransformerBswModuleEntryRef: EcucForeignReferenceDef destinationType = BSW-MODULE-ENTRY

XfrmVariableDataPrototypeInstanceRef: EcucInstanceReferenceDef

destinationContext = SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

SECURITY: EcucEnumerationLiteralDef

+literal

destinationType = VARIABLE-DATA-PROTOTYPE

XfrmTransformationTechnologyRef: EcucForeignReferenceDef destinationType = TRANSFORMATION-TECHNOLOGY

XfrmTransformerClassExtractProtocolHeaderFields: EcucEnumerationParamDef

> SAFETY: EcucEnumerationLiteralDef

+literal

XfrmSignal: EcucParamConfContainerDef

XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

SERIALIZER: EcucEnumerationLiteralDef

+literal

XfrmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+subContainer

+reference

+subContainer

+parameter

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

1..\* For each transformer (TransformationTechnology) in a transformer chain (DataTransformation) which is applied to an ISignal it is necessary to specify the BswModuleEntry which implements it. This is the

<span id="page-47-1"></span>container to hold these mappings.

**Module SWS Item** ECUC\_Xfrm\_00014

**SWS Item** [ECUC\_Xfrm\_00012]

**Container Name** XfrmGeneral

**Parent Container** [XfrmGeneral](#page-47-1)

**Type** EcucBooleanParamDef

false

**Parent Container** [Xfrm](#page-47-2)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

<span id="page-47-2"></span>false

COMPILE

[XfrmGeneral](#page-47-1) 1 Contains the general configuration parameters of the module.

**Description** Contains the general configuration parameters of the module.

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

48 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Link time** – **Post-build time** –

**Name** XfrmDevErrorDetect [ECUC\_Xfrm\_00013]

**Container Name Multiplicity Scope / Dependency**

**Module Name** Xfrm

**Module Description Post-Build Variant**

**Supported Config**

**Included Containers**

[XfrmImplementation](#page-48-1)

<span id="page-47-0"></span>**10.2.1 XfrmGeneral**

**Support**

**Variants**

[Mapping](#page-48-1)

**Name** XfrmInstanceId [ECUC\_Xfrm\_00020]

false

**Name** XfrmVersionInfoApi [ECUC\_Xfrm\_00019]

**Description** Activate/Deactivate the version information API.

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Pre-compile time** X All Variants

• true: version information API activated • false: version information API deactivated

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** For each transformer (TransformationTechnology) in a transformer

the container to hold these mappings.

49 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-48-1"></span>chain (DataTransformation) which is applied to an ISignal it is

necessary to specify the BswModuleEntry which implements it. This is

present it shall have the Id 0.

**Link time** – **Post-build time** –

**Parent Container** [XfrmGeneral](#page-47-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** [XfrmGeneral](#page-47-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

<span id="page-48-0"></span>**10.2.2 XfrmImplementationMapping**

**Parent Container** [Xfrm](#page-47-2)

**Configuration Parameters**

**SWS Item** [ECUC\_Xfrm\_00001]

**Container Name** XfrmImplementationMapping

function of the safety transformer in the

function of the security transformer in

function of the serializing transformer

**Name** XfrmTransformerClassExtractProtocolHeaderFields [ECUC\_Xfrm\_00022]

**Description** Defines the transformerClass of the TransformationTechnology

**Range** SAFETY The Mip\_ExtractProtocolHeaderFields

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the ImplementationDataType with category STRUCTURE

50 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

which defines the type of the C/S transaction handle. Setting this parameter basically instructs the RTE to pass a reference to a variable of exactly this ImplementationDataType as an additional argument to

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** XfrmCSTansactionHandleImplementationDataTypeRef [ECUC\_Xfrm\_00021]

the called transformer function.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

containing information in its protocol header that is required to distinguish between requests vs. responses and normal vs. error responses in C/S communication. Usually this shall be the

SomeIpXf and this parameter is set to SERIALIZER, then

TransformationTechnology with transformerClass equal to "serializer". Setting this parameter basically instructs the RTE to pass a pointer to the Mip\_ExtractProtocolHeaderFields() function of the respective transformer as an additional argument to the called transformer function. E.g., if the serializing transformer in the transformer chain is

SomeIpXf\_ExtractProtocolHeaderFields() will be passed as additional

SECURITY The Mip\_ExtractProtocolHeaderFields

SERIALIZER The Mip\_ExtractProtocolHeaderFields

chain shall be called.

the chain shall be called.

<span id="page-49-0"></span>in the chain shall be called

**Parent Container** [XfrmImplementationMapping](#page-48-1)

argument.

**Type** EcucEnumerationParamDef

false

false

**Parent Container** [XfrmImplementationMapping](#page-48-1)

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

false

**Parent Container** [XfrmImplementationMapping](#page-48-1)

false

false

**Parent Container** [XfrmImplementationMapping](#page-48-1)

false

**Type** Foreign reference to BSW-MODULE-ENTRY

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** XfrmInvTransformerBswModuleEntryRef [ECUC\_Xfrm\_00005]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** XfrmTransformationTechnologyRef [ECUC\_Xfrm\_00003]

**Description** Reference to the BswModuleEntry which implements the referenced

<span id="page-50-0"></span>inverse transformer on the receiving/called side.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the TransformationTechnology in the DataTransformation

**Pre-compile time** X All Variants

51 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

(BswModuleEntry) shall be mapped.

**Type** Foreign reference to TRANSFORMATION-TECHNOLOGY

**Link time** – **Post-build time** –

of the system description for which the implementation

**Value**

**Class**

**Multiplicity**

**Name** XfrmTransformerBswModuleEntryRef [ECUC\_Xfrm\_00018]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** XfrmVariableDataPrototypeInstanceRef [ECUC\_Xfrm\_00011]

**Description** Instance Reference to a VariableDataPrototype in case a dedicated

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context: SW-C

OMPONENT-PROTOTYPE PORT-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

52 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-51-0"></span>transformer BswModuleEntry is required per VariableDataPrototype

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

**Type** Foreign reference to BSW-MODULE-ENTRY

**Description** Reference to the BswModuleEntry which implements the referenced transformer on the sending/calling side.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [XfrmImplementationMapping](#page-48-1)

<span id="page-51-1"></span>false

false

**Parent Container** [XfrmImplementationMapping](#page-48-1)

access.

false

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[XfrmDemEvent](#page-55-2) [ParameterRefs](#page-55-2)

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[XfrmSignal](#page-53-3) 0..1 Reference to the signal in the system description that

There are two use cases for the usage of the [XfrmVariableDataPrototypeIn-](#page-51-0)

1. Transformation of Intra-ECU communication (where no [ISignal](#page-61-0) is available)

For the transformation of inter-ECU communication, it is necessary to reference the [ISignal](#page-61-0) which transports the data using the [XfrmSignal](#page-53-3). If intra-ECU communication shall be transformed, no [ISignal](#page-61-0) can be referenced. Therefore it is mandatory

<span id="page-52-0"></span>**[SWS\_Xfrm\_CONSTR\_09094]** dIf there exists a [XfrmImplementationMapping](#page-48-1) which references an [ISignal](#page-61-0) or [ISignalGroup](#page-63-0) *sig1* and contains the optional parameter [XfrmVariableDataPrototypeInstanceRef](#page-51-0), all [XfrmImplementa](#page-48-1)[tionMapping](#page-48-1)s which reference the same [ISignal](#page-61-0) or [ISignalGroup](#page-63-0) *sig1* shall

This means, if [XfrmVariableDataPrototypeInstanceRef](#page-51-0) is used for one trans-

For E2E protected communication the E2E protection and its verification take place within the E2E transformers. If multiple receivers of the same E2E protected [ISignal](#page-61-0) are located within the same ECU, it is not sufficient to provide one transformer function for verification of the E2E protection on the receiver side. If only one transformer function for the E2E verification would be used for multiple receivers, the same data element would be checked multiple times and the E2E transformer would treat the unchanged sequence number as data duplicates. In this case it is necessary that every local receiver has an own E2E state machine provided to make sure that the accesses to the received data by one receiver don't influence the E2E verification of the data during access by other local receivers of the same data. This can only be realized by providing multiple (port specific) transformer functions for the same [ISignal](#page-61-0). So

Currently, E2E is the only supported use case for multiple transformer functions of the same [ISignal](#page-61-0). Due to that multiple transformer functions for port specific transformers are currently only supported for Sender/Receiver communication. The same mechanism can be used in any use case where port specific internal transformer states are needed for Sender/Receiver communication, not only for E2E protected data.

In this case for every [VariableDataPrototype](#page-72-0) referenced by [XfrmVariableDat-](#page-51-0)

53 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[aPrototypeInstanceRef](#page-51-0) a specific transformer function will be generated.

contain a [XfrmVariableDataPrototypeInstanceRef](#page-51-0).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

former in a chain, it also has to be used for all other transformers in that chain.

to reference the [VariableDataPrototype](#page-72-0) of the affected SWC.

every transformer function can maintain its own internal E2E state.

2. SWC and port specific transformer functions when one transformer per [ISignal](#page-61-0) is not sufficient. This is the case for E2E protected communication with multiple

[stanceRef](#page-51-0):

receivers on the same ECU.

transports the transformed data.

Identifiable

0..1

FibexElement

ISignalGroup

+comBasedSignalGroupTransformation

«atpVariation,atpSplitable»

XfrmISignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-GROUP

+reference

XfrmISignalGroupRefChoice: EcucParamConfContainerDef

+choice

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-53-3"></span>DataTransformation

FibexElement

+iSignal 0..\*

ISignal

XfrmISignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL

«atpVariation,atpSplitable»

0..1

**SWS Item** [ECUC\_Xfrm\_00002]

**Container Name** XfrmSignal

+dataTransformation

**Figure 10.2: AR\_EcucDef\_XfrmSignal**

54 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

XfrmISignalRefChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+choice

+reference

<span id="page-53-2"></span>**[SWS\_Xfrm\_CONSTR\_09096]** dIf no [XfrmSignal](#page-53-3) exists and hence no [ISignal](#page-61-0) or [ISignalGroup](#page-63-0) is referenced, [XfrmVariableDataPrototypeInstanceRef](#page-51-0) shall be used to reference the instance of the [VariableDataPrototype](#page-72-0) which data shall

<span id="page-53-1"></span>**[SWS\_Xfrm\_CONSTR\_09095]** dThe [XfrmVariableDataPrototypeIn](#page-51-0)[stanceRef](#page-51-0) shall refer to the instance of a [VariableDataPrototype](#page-72-0) which

This means that [XfrmVariableDataPrototypeInstanceRef](#page-51-0) shall referr to a port

XfrmSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XfrmSignalChoice: EcucChoiceContainerDef

+subContainer

belongs to a subclass of an [AtomicSwComponentType](#page-57-2).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

be transformed.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

of a composition.

<span id="page-53-0"></span>**10.2.3 XfrmSignal**

**Parent Container** [XfrmImplementationMapping](#page-48-1)

**SWS Item** [ECUC\_Xfrm\_00006] **Container Name** XfrmSignalChoice

**SWS Item** [ECUC\_Xfrm\_00009]

**Parent Container** [XfrmSignalChoice](#page-54-1)

**Container Name** XfrmISignalGroupRefChoice

**Parent Container** [XfrmISignalGroupRefChoice](#page-54-2)

**Parent Container** [XfrmSignal](#page-53-3)

**Configuration Parameters**

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Container Choices**

[XfrmISignalGroupRef](#page-54-2)

[Choice](#page-54-2)

**Included Containers**

transformed data.

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the signal in the system description that transports the

[XfrmSignalChoice](#page-54-1) 1 Choice whether an ISignal or an ISignalGroup shall be referenced.

**Description** Choice whether an ISignal or an ISignalGroup shall be referenced.

[XfrmISignalRefChoice](#page-55-3) 0..1 Reference to the ISignal in the system description that

**Description** Reference to the ISignalGroup in the system description that transports

**Description** Reference to the ISignalGroup in the system description that transports

**Pre-compile time** X All Variants

55 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Link time** – **Post-build time** –

<span id="page-54-0"></span>the transformed data.

the transformed data.

**Name** XfrmISignalGroupRef [ECUC\_Xfrm\_00010]

**Type** Foreign reference to I-SIGNAL-GROUP

false

0..1 Reference to the ISignalGroup in the system description

<span id="page-54-1"></span>that transports the transformed data.

<span id="page-54-2"></span>transports the transformed data.

XFRM\_E\_MALFORMED\_MESSAGE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

**SWS Item** [ECUC\_Xfrm\_00007] **Container Name** XfrmISignalRefChoice **Parent Container** [XfrmSignalChoice](#page-54-1)

**Parent Container** [XfrmISignalRefChoice](#page-55-3)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-55-0"></span>**10.2.4 XfrmDemEventParameterRefs**

**SWS Item** [ECUC\_Xfrm\_00016]

**Container Name** XfrmDemEventParameterRefs **Parent Container** [XfrmImplementationMapping](#page-48-1)

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Configuration Parameters**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Description** Reference to the ISignal in the system description that transports the

**Description** Reference to the ISignal in the system description that transports the

**Pre-compile time** X All Variants

XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

**Figure 10.3: AR\_EcucDef\_XfrmDemEventParameterRefs**

**Description** Container for the references to DemEventParameter elements which

56 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

vendor-specific error references.

<span id="page-55-2"></span>shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

errors are provided in this container and can be extended by

**Link time** – **Post-build time** –

<span id="page-55-3"></span><span id="page-55-1"></span>transformed data.

transformed data.

**Name** XfrmISignalRef [ECUC\_Xfrm\_00008]

**Type** Foreign reference to I-SIGNAL

false

**Name** XFRM\_E\_MALFORMED\_MESSAGE [ECUC\_Xfrm\_00015]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

dependency: Dem

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to configured DEM event to report if malformed messages were received by the transformer.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

57 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Parent Container** [XfrmDemEventParameterRefs](#page-55-2)

<span id="page-56-0"></span>false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

<span id="page-57-0"></span>**A Referenced Meta Classes**

*Class AtomicSwComponentType* (abstract)

*Class* **BswModuleEntry**

argument (ordered)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

5

58 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

callType BswCallType 1 attr The type of call associated with this service.

<span id="page-57-1"></span>**Table A.1: AtomicSwComponentType**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-68-2)*, *SwComponentType Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, [NvBlockSwComponentType,](#page-66-0) SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

ComponentType.

**Stereotypes:** atpSplitable

**Stereotypes:** atpVariation

xml.sequenceOffset=45

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=25

vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-57-2"></span>distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-68-2)*

*Attribute Type Mult. Kind Note*

BswImplementation.

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

**Tags:**xml.sequenceOffset=15

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=35

proprietary identification. **Tags:**xml.sequenceOffset=5

call.

<span id="page-58-0"></span>**Table A.2: BswModuleEntry**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-68-2)*

5

59 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Interfaces of AUTOSAR basic software. For

1 attr Denotes the implementation policy as a standard function

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

4

isReentrant Boolean 1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

BswExecutionContext 1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Tags:**xml.sequenceOffset=30

*Class* **BswModuleEntry**

execution Context

function Prototype Emitter

swServiceImpl Policy

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

Enum

*Class* **ClientServerInterface**

**Tags:**vh.latestBindingTime=blueprintDerivationTime

**Tags:**vh.latestBindingTime=blueprintDerivationTime

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

4

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.3: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

<span id="page-59-1"></span>**Table A.4: ClientServerOperation**

<span id="page-59-2"></span>callSignal [SystemSignal](#page-70-0) 1 ref Reference to the callSignal to which the IN and INOUT

<span id="page-59-3"></span>returnSignal [SystemSignal](#page-70-0) 0..1 ref Reference to the returnSignal to which the OUT and

**Table A.5: ClientServerToSignalMapping**

60 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

shared buffer.

ArgumentDataPrototypes are mapped.

to a call SystemSignal and a return SystemSignal. **InstanceRef implemented by:**OperationInSystem

INOUT ArgumentDataPrototypes are mapped.

operation.

[ClientServerOperation](#page-59-0) 1 iref Reference to a ClientServerOperation, which is mapped

InstanceRef

operation [ClientServerOperation](#page-59-0) \* aggr ClientServerOperation(s) of this ClientServerInterface.

*Class* **ClientServerInterface**

*Class* **ClientServerOperation**

argument (ordered)

<span id="page-59-0"></span>*[Referrable](#page-68-2)*

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping*

clientServer Operation

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

ReceiverInterface, NvDataInterface, ParameterInterface

Transformation <Mip>\_<transformerId> functions of the transformation chain when communicating from the Data PrototypeMapping.firstDataPrototype to the Data PrototypeMapping.secondDataPrototype. This reference also specifies the reverse Data Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain (i.e. from the DataPrototype Mapping.secondDataPrototype to the DataPrototype Mapping.firstDataPrototype) if the referenced Data Transformation is symmetric, i.e. attribute Data Transformation.dataTransformationKind is set to

SenderReceiverInterface, NvDataInterface, Parameter

Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain when communicating from the DataPrototypeMapping.secondDataPrototype to the Data

*Class* **DataPrototypeMapping**

*Base ARObject*

firstData Prototype

firstToSecond Data

Transformation

secondData Prototype

secondToFirst Data

Transformation

subElement Mapping

*Class* **DataTransformation**

Enum

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2) Attribute Type Mult. Kind Note*

DataTransformationKind

textTable Mapping

data

Kind

Transformation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Note* Defines the mapping of two particular VariableDataPrototypes, ParameterDataPrototypes or Argument

ReceiverInterface, NvDataInterface or ParameterInterface or Operations.

TEXTTABLE, SCALE\_LINEAR\_AND\_TEXTTABLE or BITFIELD\_TEXTTABLE.

<span id="page-60-1"></span>DataPrototypes with non-equal shortNames, non-equal structure (specific condition is described by [constr\_1187]), and/or non-equal semantic (resolution or range) in context of two different Sender

If the semantic is unequal, the following rules apply: The textTableMapping is only applicable if the referred DataPrototypes are typed by AutosarDataType referring to CompuMethods of category

In the case that the DataPrototypes are typed by AutosarDataType either referring to CompuMethods of category LINEAR, IDENTICAL or referring to no CompuMethod (which is similar as IDENTICAL) the linear conversion factor is calculated out of the factorSiToUnit and offsetSiToUnit attributes of the referred Units and the CompuRationalCoeffs of a compuInternalToPhys of the referred CompuMethods.

AutosarDataPrototype 0..1 ref First to be mapped DataPrototype in context of a Sender

[DataTransformation](#page-60-0) 0..1 ref This reference defines the need to execute the Data

or Operation.

symmetric.

Interface or Operation.

PrototypeMapping.firstDataPrototype.

0..1 attr This attribute controls the kind of DataTransformation to

be applied.

AutosarDataPrototype 0..1 ref Second to be mapped DataPrototype in context of a

[DataTransformation](#page-60-0) 0..1 ref This defines the need to execute the reverse Data

SubElementMapping \* aggr This represents the owned SubelementMapping.

TextTableMapping 0..2 aggr Applied TextTableMapping(s)

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

<span id="page-60-0"></span>**Table A.6: DataPrototypeMapping**

5

61 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

can be used for transformation of data communication.

atp.Splitkey=dataTransformation.shortName, data Transformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

atp.Splitkey=transformationTechnology.shortName, transformationTechnology.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Transformer that is used in a transformer chain for transformation of data communication. **Stereotypes:** atpSplitable; atpVariation

4

<span id="page-61-3"></span>**Table A.7: DataTransformation**

*Note* This element is the system wide container of DataTransformations which represent transformer chains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

Boolean 1 attr Specifies whether the transformer chain is executed even

[DataTransformation](#page-60-0) \* aggr This container consists of all transformer chains which

**Tags:**

**Tags:**

**Table A.8: DataTransformationSet**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, MultiplexedIPdu, NPdu,

**Table A.9: IPdu**

5

62 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-61-0"></span>ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

ContainerIPdu.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

if no input data are available.

1..\* ref This attribute represents the definition of a chain of

*Class* **DataTransformation**

*Class* **DataTransformationSet**

[Transformation](#page-70-1) [Technology](#page-70-1)

*Element*, *[Referrable](#page-68-2)*

[Transformation](#page-70-1) [Technology](#page-70-1)

*Class IPdu* (abstract)

<span id="page-61-2"></span>PduR.

*Element*, *Pdu*, *[Referrable](#page-68-2)*

SecuredIPdu, UserDefinedIPdu *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=DataTransformationSets

executeDespite

<span id="page-61-1"></span>transformer Chain (ordered)

Data Unavailability

data

Transformation

transformation Technology

containedIPdu Props

*Class* **ISignal**

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

as subsequent integrity checks.

inclusion of legacy system signals.

4

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

<span id="page-62-0"></span>[DataTransformation](#page-60-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

Value".

in different files.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=iSignalProps

COM configuration or a primitive type.

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dataTypePolicy DataTypePolicyEnum 1 attr With the aggregation of SwDataDefProps an ISignal

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

5

63 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

sent in different SignalIPdus to multiple receivers.

**Tags:**atp.recommendedPackage=ISignals

SystemSignalGroup.

*Element*, *[Referrable](#page-68-2)*

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

*Class* **ISignal**

data

Transformation

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Value" and the Data Semantics.

\* aggr A transformer chain consists of an ordered list of

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

The ISignal length of zero bits is allowed.

4

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

length UnlimitedInteger 1 attr Size of the signal in bits. The size needs to be derived

systemSignal [SystemSignal](#page-70-0) 1 ref Reference to the System Signal that is supposed to be

<span id="page-63-0"></span>**Table A.10: ISignal**

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

64 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

Signal Group is sent in different SignalIPdus to multiple receivers.

*Class* **ISignal**

network Representation Props

timeout Substitution Value

transformation ISignalProps

TransformationISignal

a COM Signal Group.

*Element*, *[Referrable](#page-68-2)*

atp.recommendedPackage)

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=ISignalGroup

Props

*Class* **ISignalGroup**

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

atp.Splitkey=comBasedSignalGroupTransformation.data

VFB level and that is supposed to be transmitted in the

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

SignalIPdu. If an ISignalToIPduMapping for an ISignal Group is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu

For an ISignalGroup the packingByteOrder is irrelevant

and the packingByteOrder shall be ignored.

(see the startPosition attribute description).

**Stereotypes:** atpSplitable; atpVariation

Transformation, comBasedSignalGroup Transformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

\* aggr A transformer chain consists of an ordered list of

4

iSignal [ISignal](#page-61-0) \* ref Reference to a set of ISignals that shall always be kept

[DataTransformation](#page-60-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

SystemSignalGroup 1 ref Reference to the SystemSignalGroup that is defined on

class.

IPdu.

ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

and shall be ignored.

<span id="page-64-0"></span>**Table A.11: ISignalGroup**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-61-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

iSignalGroup [ISignalGroup](#page-63-0) 0..1 ref Reference to an ISignalGroup that is mapped into the

5

65 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

ISignalGroup.

*Class* **ISignalGroup**

comBased SignalGroup Transformation

systemSignal Group

transformation ISignalProps

packingByte Order

TransformationISignal

the ISignal within an ISignalIPdu. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2) Attribute Type Mult. Kind Note*

Props

*Class* **ISignalToIPduMapping**

a signal within an SignalIPdu. It denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most

Please note that the way the bytes will be actually sent on the bus does not impact this representation: they will always be seen by the software as a byte array.

If a mapping for the ISignalGroup is defined, this attribute

signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

Note that the exact bit position of the updateIndicationBit Position is linked to the value of the attribute packingByte Order because the method of finding the bit position is different for the values mostSignificantByteFirst and most SignificantByteLast. This means that if the value of packingByteOrder is changed while the value of update IndicationBitPosition remains unchanged the exact bit position of updateIndicationBitPosition within the enclosing ISignalIPdu still undergoes a change. This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte

significant bit in byte 0 is bit 7.

is irrelevant and shall be ignored.

send triggering of the ISignalIPdu.

irrelevant and shall be ignored.

UnlimitedInteger 0..1 attr The UpdateIndicationBit indicates to the receivers that the

0 is bit 7.

<span id="page-65-0"></span>**Table A.12: ISignalToIPduMapping**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

66 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

4

startPosition UnlimitedInteger 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

*Class* **ISignalToIPduMapping**

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

*Element*, *[Referrable](#page-68-2)*

*Attribute Type Mult. Kind Note*

update IndicationBit Position

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

are provided to the application software by the enclosing

atp.Splitkey=bulkNvDataDescriptor.shortName, bulkNv

atp.Splitkey=nvBlockDescriptor.shortName, nvBlock

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-66-0"></span>**Table A.13: ImplementationDataType**

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between Sw

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-57-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

ComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-68-2)*, *Sw*

BulkNvDataDescriptor \* aggr This aggregation formally defines the bulk Nv Blocks that

**Tags:**

NvBlockDescriptor \* aggr Specification of the properties of exactly one NVRAM Block.

**Tags:**

**Table A.14: NvBlockSwComponentType**

67 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

NvBlockSwComponentType.

**Stereotypes:** atpSplitable; atpVariation

DataDescriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Descriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

type.

*Class* **ImplementationDataType**

ImplementationData TypeElement

*Class* **NvBlockSwComponentType**

*ComponentType*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

provided and required ports.

*Attribute Type Mult. Kind Note*

isStructWith Optional Element

subElement (ordered)

bulkNvData Descriptor

nvBlock Descriptor

*Class* **PPortPrototype**

provided Interface

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

<span id="page-67-0"></span>*MultilanguageReferrable*, *[PortPrototype](#page-67-1)*, *[Referrable](#page-68-2)*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-67-2"></span>**Table A.15: PPortPrototype**

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

<span id="page-67-1"></span>**Table A.16: PortInterfaceMapping**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

5

68 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2)*

**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

LogAndTraceMessage CollectionSet

*Attribute Type Mult. Kind Note* – – – – –

range).

*Class PortPrototype* (abstract)

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

0..1 aggr This aggregation will be used if the element is composite.

ApplicationArrayElement.

the dataElement or in the context of a composite element.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

<span id="page-68-2"></span>**Table A.17: PortPrototype**

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-68-1"></span>**Table A.18: Referrable**

*Note* The SenderRecArrayElement may be a primitive one or a composite one. If the element is primitive, it will

be mapped to the SystemSignal (multiplicity 1). If the VariableDataPrototype that is referenced by Sender ReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference to the Application ArrayElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the ArrayElementMapping element will aggregate the TypeMapping element. In that way also the composite

Regardless whether composite or primitive array element is mapped the indexed element always needs

IndexedArrayElement 1 aggr Reference to an indexed array element in the context of

systemSignal [SystemSignal](#page-70-0) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.19: SenderRecArrayElementMapping**

69 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-68-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Class* **SenderRecArrayElementMapping**

to be specified.

*Base ARObject*

complexType Mapping

indexedArray Element

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

datatypes can be mapped to SystemSignals.

*Attribute Type Mult. Kind Note*

SenderRecComposite TypeMapping

reference to the ImplementationArrayElement shall be used.

*Class PortPrototype* (abstract)

*Class Referrable* (abstract)

*Base ARObject*

triggerPort Annotation

shortName Fragment

*Class* **SenderRecRecordElementMapping**

*Base ARObject*

application RecordElement

complexType Mapping

implementation RecordElement

senderToSignal TextTable Mapping

signalTo ReceiverText TableMapping

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

ApplicationRecord

SenderRecComposite TypeMapping

ImplementationData TypeElement

Element

*Class* **SenderReceiverInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Note* Mapping of a sender receiver communication data element to a signal.

*Class* **SenderReceiverToSignalMapping**

applicationRecordElement reference shall be used.

composite datatypes can be mapped to SystemSignals.

*Note* Mapping of a primitive record element to a SystemSignal. If the VariableDataPrototype that is referenced

<span id="page-69-2"></span>by SenderReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference application RecordElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the reference implementationRecordElement shall be used. Either the implementationRecordElement or

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the RecordElementMapping element will aggregate the complexTypeMapping element. In that way also the

element.

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Prototype.

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-68-2)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.21: SenderReceiverInterface**

<span id="page-69-1"></span>5

70 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

ApplicationRecordElement.

systemSignal [SystemSignal](#page-70-0) 0..1 ref Reference to the system signal used to carry the primitive

<span id="page-69-0"></span>**Table A.20: SenderRecRecordElementMapping**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-72-0) \* aggr The data elements of this SenderReceiverInterface.

Signal.

composite element.

0..1 ref Reference to an ApplicationRecordElement in the context

0..1 aggr This aggregation will be used if the element is composite.

0..1 ref Reference to an ImplementationRecordElement in the

of the dataElement or in the context of a composite

context of the dataElement or in the context of a

the sending DataPrototype that is defined in the Port Prototype and the physicalProps defined for the System

the physicalProps defined for the SystemSignal and a receiving DataPrototype that is defined in the Port

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:**VariableDataPrototypeIn

the sending DataPrototype that is defined in the Port Prototype and the physicalProps defined for the System

the physicalProps defined for the SystemSignal and a receiving DataPrototype that is defined in the Port

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in ISignal

SystemInstanceRef

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Prototype.

element.

**Stereotypes:** isOfType

components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and

element).

Signal.

4

systemSignal [SystemSignal](#page-70-0) 1 ref Reference to the system signal used to carry the data

<span id="page-70-2"></span>**Table A.22: SenderReceiverToSignalMapping**

<span id="page-70-0"></span>**Table A.23: SwComponentPrototype**

*Class* **SenderReceiverToSignalMapping**

*Attribute Type Mult. Kind Note*

dataElement [VariableDataPrototype](#page-72-0) 1 iref Reference to the data element.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type SwComponentType 0..1 tref Type of the instance.

received by connected SW component instances. **Tags:**atp.recommendedPackage=SystemSignals

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dynamicLength Boolean 1 attr The length of dynamic length signals is variable in

<span id="page-70-1"></span>**Table A.24: SystemSignal**

5

71 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

physicalProps SwDataDefProps 0..1 aggr Specification of the physical representation.

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-68-2)*

*Class* **TransformationTechnology**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *DataMapping*

*Class* **SwComponentPrototype**

*Class* **SystemSignal**

senderToSignal TextTable Mapping

signalTo ReceiverText TableMapping

4

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

TransformerClassEnum 1 attr Specifies to which transformer class this transformer belongs.

<span id="page-71-2"></span>**Table A.25: TransformationTechnology**

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-68-2)*

**Table A.27: TriggerInterface**

72 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-71-0"></span>**Table A.26: Trigger**

internal state or not.

SWC's original data.

**Stereotypes:** atpVariation

queued processing of Triggers.

(time or angle) driven external trigger.

0..1 aggr A transformer can be configured with transformer specific

**Tags:**vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

*Note* A TransformationTechnology is a transformer inside a transformer chain.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-68-2) Attribute Type Mult. Kind Note*

**Tags:**xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties BufferProperties 1 aggr Aggregation of the mandatory BufferProperties.

protocol String 1 attr Specifies the protocol that is implemented by this

version String 1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Note* A trigger interface declares a number of triggers that can be sent by an trigger source.

trigger [Trigger](#page-71-2) \* aggr The Trigger of this trigger interface.

*Attribute Type Mult. Kind Note*

*Class* **TransformationTechnology**

Transformation Description

hasInternal State

needsOriginal Data

transformation Description

transformer Class

*Class* **Trigger**

context.

*Class* **TriggerInterface**

<span id="page-71-1"></span>*[Referrable](#page-68-2)*

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **VariableDataPrototype**

executes.

*Referrable*, *[Referrable](#page-68-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0. The Trigger does not

systemSignal [SystemSignal](#page-70-0) 1 ref This is the SystemSignal taken to transport the Trigger

trigger [Trigger](#page-71-2) 1 iref This represents the Trigger that shall be used to trigger

<span id="page-72-0"></span>**Table A.28: TriggerToSignalMapping**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.29: VariableDataPrototype**

73 of 73 Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

might lead to a situation where the memory allocation can be avoided.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

<span id="page-72-1"></span>transport any other information than its existence, therefore the limitation in terms of signal length.

Ref

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

over the network.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

**InstanceRef implemented by:**TriggerInSystemInstance