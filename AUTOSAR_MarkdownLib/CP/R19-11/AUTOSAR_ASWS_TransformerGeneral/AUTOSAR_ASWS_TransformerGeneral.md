**Document Title** General Specification of

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 71

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 658

Transformers

**Document Change History**

• Added chapter 8.2.1

• Editorial changes

• Editorial changes

• Signatures improved

Final to published

Std\_TransformerForward

• Changed Document Status from

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Transformation of external-trigger

• Autonomous error responses of

• Minor corrections / clarifications /

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

editorial changes; For details please refer to the ChangeDocumentation

• Transformation of intra-ECU

communication

transformers

events

— AUTOSAR CONFIDENTIAL —

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

2014-10-31 4.2.1

2 of 71

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Disclaimer**

3 of 71

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional Specification](#page-14-0) 15

[8 API specification](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[8.1 Imported types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Type definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.1 Std\\_TransformerForward](#page-28-3) . . . . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 <Mip>\\_<transformerId>](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.3.2 <Mip>\\_Inv\\_<transformerId>](#page-35-0) . . . . . . . . . . . . . . . . . . 36

[7.1 Buffer Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Transformer Classes](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Serializer](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Safety](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Security](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4 Custom](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 Error Handling](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 Errors of Serializer Transformers](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.3.2 Errors of Safety Transformers](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [7.3.3 Errors of Security Transformers](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.3.4 Errors of Custom Transformers](#page-25-1) . . . . . . . . . . . . . . . . . 26 [7.4 Development Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5 Production Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.6 Extended Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.6.1 XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-26-3) . . . . . . . . . . . . . 27 [7.7 Error Notification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

4 of 71

[8.3.3 <Mip>\\_Init](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.4 <Mip>\\_DeInit](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.5 <Mip>\\_GetVersionInfo](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5 Scheduled functions](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6 Expected interfaces](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

[A Referenced Meta Classes](#page-55-0) 56

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

5 of 71

[10.1 How to read this chapter](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2 Containers and configuration parameters](#page-44-2) . . . . . . . . . . . . . . . . . 45 [10.2.1 XfrmGeneral](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 XfrmImplementationMapping](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [10.2.3 XfrmSignal](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.4 XfrmDemEventParameterRefs](#page-53-0) . . . . . . . . . . . . . . . . . 54

<span id="page-5-0"></span>**1 Introduction and functional overview**

like safety or security protection to a serialized stream.

linearize and transform data.

a linear byte array.

6 of 71

Transformer enable AUTOSAR systems to use a data transformation mechanism to

Transformers can be concatenated to transformer chains which are executed by the RTE for intra-ECU and inter-ECU communcation that is configured to be transformed.

A transformer provides well defined function signatures per each communication relation (port based and signal based), which is marked for transformation. The function signature depends on the transmitted data elements (Client/Server operation signature or Sender/Receiver interface signature) only. The output of a transformer will be always

A more powerful system can chain multiple transformers where the input of the first transformer in the chain gets the data from the RTE. Each following transformer uses the output of the preceding transformer as input. All transformers following the first one then have generic signature with just a byte array as IN and OUT parameter. Such an architecture could be used to design systems, where you can flexibly add functionality

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

cluded in the [\[1,](#page-7-2) AUTOSAR glossary].

7 of 71

There are no acronyms and abbreviations relevant to this document that are not in-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

<span id="page-7-5"></span>[4] Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer

AUTOSAR\_SRS\_BSWGeneral

<span id="page-7-7"></span>[6] Software Component Template

<span id="page-7-3"></span>[2] General Specification of Basic Software Modules

<span id="page-7-6"></span>[5] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**References**

<span id="page-7-2"></span>[1] Glossary

8 of 71

<span id="page-7-4"></span>[3] System Template

<span id="page-8-0"></span>**3.2 Related standards and norms**

<span id="page-8-1"></span>**3.3 Related specification**

Not applicable.

Not applicable.

9 of 71

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-9-0"></span>**4 Constraints and assumptions**

Both data transformation and communication itself are very extensive fields and can get quite complex because a lot of use cases and scenarios are theoretically possible. Because these have a big impact on the functionality of transformer (especially in the RTE), this diversity makes it necessary to impose a few restrictions and assumptions

If the transformation targets primarily the serialization of large complex data elements,it is most efficient when the transformation is used for communication over busses with large PDU sizes (e.g. Ethernet). If busses with small PDU size are used (e.g CAN), the byte array produced by the serializer would have to be spanned over multiple PDUs

Subject to transformation are the data elements ([VariableDataPrototype](#page-70-0)s) of ports typed with [SenderReceiverInterface](#page-68-0)s, the operations ([ClientServerOp](#page-57-0)[eration](#page-57-0)s) of ports typed with [ClientServerInterface](#page-56-0)s and non-queued external trigger events of ports typed with [TriggerInterface](#page-70-1)s with [swImplPolicy](#page-69-0) not set

This imposes the majority of restrictions and is therefore the most important contraint! As a consequence of this decision, it is not possible to transform whole PDUs. The reason for this is the fact that inside the RTE (where the transformation happens) there

Nonetheless, it is still possible to aggregate multiple transformed data elements of Sender/Receiver-Communication into one large PDU inside Com (each transformed data element is visible within Com as an [ISignal](#page-60-0)). But in this case, all data elements/ISignals contained in this PDU are transformed independently from each other, each including its own header (if the transformation adds headers). As a consequence of this, it is not possible to transform data structures where the data structure's sub-elements are produced by different data elements of different [PPortPro-](#page-65-0)

The length of the transformer chains is not limited by the solutions chosen within this concept. But to enable a memory efficient configuration and implementation, the maximum length is artificially limited to 255 because current use cases see a maximum

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

exist no PDUs because these are built inside the Com module.

<span id="page-9-1"></span>**4.1 Limitations**

to the transformers.

to queued.

[totype](#page-65-0)s/SWCs.

chain length of 3.

No restrictions.

10 of 71

<span id="page-9-2"></span>**4.2 Applicability to car domains**

which is possible but inefficient.

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

the specific transformers.

the specific transformers.

11 of 71

<span id="page-10-3"></span>**5.1.2 Header file structure**

There are not dependencies to AUTOSAR SWS modules.

The code file structure of transformers is defined by the [\[2,](#page-7-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

The header file structure of transformers is defined by the [\[2,](#page-7-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[\[SWS\\_Xfrm\\_00060\]](#page-28-4)

[\[SWS\\_Xfrm\\_00057\]](#page-41-1) [\[SWS\\_Xfrm\\_00058\]](#page-40-2) [\[SWS\\_Xfrm\\_00059\]](#page-40-3)

[\[SWS\\_Xfrm\\_00057\]](#page-41-1) [\[SWS\\_Xfrm\\_00058\]](#page-40-2) [\[SWS\\_Xfrm\\_00059\]](#page-40-3)

[\[SWS\\_Xfrm\\_00060\]](#page-28-4)

[\[SWS\\_Xfrm\\_00070\]](#page-26-5) [\[SWS\\_Xfrm\\_00071\]](#page-27-1)

[\[SWS\\_Xfrm\\_00070\]](#page-26-5) [\[SWS\\_Xfrm\\_00071\]](#page-27-1)

[\[SWS\\_Xfrm\\_00017\]](#page-20-2) [\[SWS\\_Xfrm\\_00018\]](#page-20-3) [\[SWS\\_Xfrm\\_00019\]](#page-21-2) [\[SWS\\_Xfrm\\_00020\]](#page-21-3) [\[SWS\\_Xfrm\\_00021\]](#page-21-4) [\[SWS\\_Xfrm\\_00022\]](#page-21-5) [\[SWS\\_Xfrm\\_00023\]](#page-21-6) [\[SWS\\_Xfrm\\_00024\]](#page-21-7) [\[SWS\\_Xfrm\\_00025\]](#page-21-8) [\[SWS\\_Xfrm\\_00048\]](#page-21-9)

[\[SWS\\_Xfrm\\_CONSTR\\_09094\]](#page-49-0) [\[SWS\\_Xfrm\\_CONSTR\\_09095\]](#page-50-0) [\[SWS\\_Xfrm\\_CONSTR\\_09096\]](#page-50-1)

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

12 of 71

The following table references the SRS requirements which are fulfilled by this docu-

**Feature Description Satisfied by**

post-build configuration

<span id="page-11-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Xfrm\\_00061\]](#page-26-4)

function to read out the version information of a dedicated module

production errors and extended

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Modules shall apply a naming rule for enabling/disabling the existence of

[\[SWS\\_Xfrm\\_00034\]](#page-28-5) [\[SWS\\_Xfrm\\_00036\]](#page-30-1) [\[SWS\\_Xfrm\\_00037\]](#page-31-0) [\[SWS\\_Xfrm\\_00038\]](#page-31-1) [\[SWS\\_Xfrm\\_00039\]](#page-33-0) [\[SWS\\_Xfrm\\_00040\]](#page-34-0) [\[SWS\\_Xfrm\\_00041\]](#page-35-1) [\[SWS\\_Xfrm\\_00042\]](#page-35-2) [\[SWS\\_Xfrm\\_00043\]](#page-36-0) [\[SWS\\_Xfrm\\_00044\]](#page-36-1) [\[SWS\\_Xfrm\\_00045\]](#page-37-0) [\[SWS\\_Xfrm\\_00046\]](#page-38-0) [\[SWS\\_Xfrm\\_00047\]](#page-39-0) [\[SWS\\_Xfrm\\_00052\]](#page-35-3) [\[SWS\\_Xfrm\\_00053\]](#page-40-4) [\[SWS\\_Xfrm\\_00062\]](#page-29-1) [\[SWS\\_Xfrm\\_00100\]](#page-33-1) [\[SWS\\_Xfrm\\_00102\]](#page-33-2) [\[SWS\\_Xfrm\\_00103\]](#page-34-1) [\[SWS\\_Xfrm\\_00104\]](#page-38-1) [\[SWS\\_Xfrm\\_00105\]](#page-38-2) [\[SWS\\_Xfrm\\_00106\]](#page-31-2) [\[SWS\\_Xfrm\\_00107\]](#page-36-2) [\[SWS\\_Xfrm\\_00109\]](#page-28-6) [\[SWS\\_Xfrm\\_00110\]](#page-28-7) [\[SWS\\_Xfrm\\_00111\]](#page-29-2)

[\[SWS\\_Xfrm\\_00010\]](#page-19-1) [\[SWS\\_Xfrm\\_00011\]](#page-19-2) [\[SWS\\_Xfrm\\_00012\]](#page-19-3) [\[SWS\\_Xfrm\\_00013\]](#page-20-4) [\[SWS\\_Xfrm\\_00014\]](#page-20-5)

[\[SWS\\_Xfrm\\_00026\]](#page-22-2) [\[SWS\\_Xfrm\\_00027\]](#page-22-3) [\[SWS\\_Xfrm\\_00028\]](#page-22-4) [\[SWS\\_Xfrm\\_00029\]](#page-22-5) [\[SWS\\_Xfrm\\_00030\]](#page-22-6) [\[SWS\\_Xfrm\\_00051\]](#page-22-7)

[\[SWS\\_Xfrm\\_00008\]](#page-17-0) [\[SWS\\_Xfrm\\_00049\]](#page-17-1) [\[SWS\\_Xfrm\\_00108\]](#page-17-2)

[\[SWS\\_Xfrm\\_00001\]](#page-14-1) [\[SWS\\_Xfrm\\_00009\]](#page-17-3) [\[SWS\\_Xfrm\\_00054\]](#page-18-0) [\[SWS\\_Xfrm\\_00055\]](#page-18-1) [\[SWS\\_Xfrm\\_00056\]](#page-35-4) [\[SWS\\_Xfrm\\_00101\]](#page-18-2)

[\[SWS\\_Xfrm\\_00048\]](#page-21-9)

[\[SWS\\_Xfrm\\_00002\]](#page-16-0) [\[SWS\\_Xfrm\\_00003\]](#page-17-4) [\[SWS\\_Xfrm\\_00004\]](#page-17-5) [\[SWS\\_Xfrm\\_00005\]](#page-17-6) [\[SWS\\_Xfrm\\_00006\]](#page-17-7) [\[SWS\\_Xfrm\\_00007\]](#page-17-8)

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-12-6"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-12-3"></span>**[SRS\_Xfrm\_00003]** A Transformer shall support in-place

<span id="page-12-5"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-12-2"></span>**[SRS\_Xfrm\_00005]** A transformer shall be able to deal

<span id="page-12-0"></span>**[SRS\_Xfrm\_00006]** A Transformer shall support

<span id="page-12-4"></span>**[SRS\_Xfrm\_00007]** A deserializer transformer shall

13 of 71

<span id="page-12-1"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

with more data than expected

concurrent execution

support extraction of data

— AUTOSAR CONFIDENTIAL —

and copy buffering

[\[SWS\\_Xfrm\\_00029\]](#page-22-5) [\[SWS\\_Xfrm\\_00030\]](#page-22-6) [\[SWS\\_Xfrm\\_00031\]](#page-23-2) [\[SWS\\_Xfrm\\_00032\]](#page-23-3) [\[SWS\\_Xfrm\\_00033\]](#page-25-2) [\[SWS\\_Xfrm\\_00050\]](#page-25-3)

[\[SWS\\_Xfrm\\_00030\]](#page-22-6)

<span id="page-13-0"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall provide

<span id="page-13-1"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

14 of 71

a fixed set of abstract errors

specific transformer class

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-14-0"></span>**7 Functional Specification**

<span id="page-14-1"></span>can work as well stateless.

255 transformers.

15 of 71

the RTE needs the service which a transformer provides.

A transformers takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the Communication Service Cluster which provides communication services to the RTE. The transformers are executed by the RTE when

A transformer is no library because transformers can hold an internal state but they

**[SWS\_Xfrm\_00001]** dTransformers shall be stateful only, if the dedicated transformer

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, intra-ECU and inter-ECU communcation is transformed if configured accordingly. This configuration is done in the [\[3,](#page-7-4) System Template]. The maximum length of a transformer chain is limited to

The order of transformers configured in the [\[3,](#page-7-4) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

functionality requires maintaining a transformer state.c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

Please note that stateful transformers cannot be used like a library.

An example of inter-ECU data transformation is shown in Figure [7.1.](#page-15-0)

<span id="page-15-0"></span>**Figure 7.1: Transformer Example for Inter-ECU Communication**

In this example, a SWC sends complex data which are transformed using a transformer chains with two transformers. Transformer 1 serializes the data and Transformer 2 simply transforms them. On the receiver side, the same transformer chain is executed in reverse order with the respective retransformers. From the SWC's point of view it is totally transparent for them which transformer are used or whether transformers are

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Retransformer 1

ECU 1 Sending Application ECU 2 SWC

Transformer 1

used at all.

16 of 71

RTE

Transformer 2 Retransformer 2

**Com**

AUTOSAR CP R19-11

Receiving Application SWC

RTE

**Com**

A further example of data transformation is shown in Figure [7.2.](#page-16-1) Here the use-case of intra-ECU data transformation is addressed.

> **Appl-SW-C::<Fid>** (Appl.-Comp-Type)

**NVRAM-SW-C::NV** (Appl-Comp-Type)

Block

- data VariableDataPrototype

S/R-Interface

PR-Port

**Note:**

<span id="page-16-0"></span>data.

17 of 71

PR-Port

Parameter/NVRAM

*DCM and NVdata*

*Sketch of SWC modelling*

**- AUTOSAR Confidential -**

data structures between the [NvBlockSwComponentType](#page-64-0) and the DCM.

that, the serialized (on-wire) format has to be fixed.

<span id="page-16-1"></span>DataPrototypeMapping

**Figure 7.2: Transformer Example for Intra-ECU Communication**

The shown intra-ECU transformer is used for converting different representations of

In general transformers have to specify their output format to enable remote ECUs or hardware-dependent BSW modules to correctly work with the transformed data. For

Please be aware that AUTOSAR currently doesn't specify any transformer which only serializes the payload and adds no header in front. The SOME/IP Transformer can serialize all kinds of data but it always adds a partial SOME/IP header in front of the

— AUTOSAR CONFIDENTIAL —

**Transformer**

**Transformer** PR-Port PR-Port

Descriptor Job finished feedback Trigger

AUTOSAR CP R19-11

**DCM-SW-C::DCM** (ServiceCompType)

S/R-Interface

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

-uint8-array

**[SWS\_Xfrm\_00002]** dA transformer shall consider that the target ECU might have a different architecture than the sender ECU (e.g. 8/16/32bit, little/big endian, etc.) so

<span id="page-17-4"></span>**[SWS\_Xfrm\_00003]** dA transformer shall clearly define endianness of multi-byte

<span id="page-17-5"></span>**[SWS\_Xfrm\_00004]** dA transformer shall clearly define the ordering of the contained

**[SWS\_Xfrm\_00005]** dA transformer shall clearly define the data semantics.c*[\(SRS\\_-](#page-12-1) [Xfrm\\_00008\)](#page-12-1)* (i.e. representation of data values, e.g. two's complement for signed

**[SWS\_Xfrm\_00006]** dA transformer shall clearly define the source (=target) data type

<span id="page-17-8"></span>**[SWS\_Xfrm\_00007]** dA transformer shall clearly define the padding of data.c*[\(SRS\\_-](#page-12-1)*

All of this information is available statically during RTE generation and can therefore

A transformer gets its input data via a pointer which destination can vary in length. Therefore, an implementation of a transformer has to cope with input data which are

<span id="page-17-0"></span>**[SWS\_Xfrm\_00008]** dThe way to deal with unexpected data shall be specified by the transformer specific SWS. In general the transformer shall discard the unexpected data

This also includes the configurability of the [PortInterfaceMapping](#page-65-1) where it can be

**[SWS\_Xfrm\_00049]** dAn implementation of a transformer shall be able to cope with NULL\_PTR as input data. The detailed behavior shall be specified in the specific trans-

**[SWS\_Xfrm\_00108]** dA transformer which is called with NULL\_PTR as input data shall

**[SWS\_Xfrm\_00009]** dA transformer shall be implemented re-entrant because there exist valid configurations which can lead to a concurrent execution of a transformer.c

This is independent whether the transformer keeps internal state or not. An explicit

It is possible to configure for a transformer (which is not the first in the the transformer chain of the sending side) to have access to the original data sent by the SWC. This is only supported for the non-first transformers on the sending/calling side (down from

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

synchronization mechanisms inside the transformer might be necessary.

of the data represented by the byte array if it is a serializer.c*[\(SRS\\_Xfrm\\_00008\)](#page-12-1)*

This is determined by the connected [PortPrototype](#page-66-0)/[SystemSignal](#page-68-1).

<span id="page-17-6"></span>data elements in the complex data if it is a serializer.c*[\(SRS\\_Xfrm\\_00008\)](#page-12-1)*

the on-wire format shall be fixed.c*[\(SRS\\_Xfrm\\_00008\)](#page-12-1)*

<span id="page-17-7"></span>integers, character encoding for textual data, etc.)

be "hardcoded" in the transformer implementation.

<span id="page-17-3"></span>not change the output buffer.c*[\(SRS\\_Xfrm\\_00005\)](#page-12-2)*

but shall tolerate the expected fraction.c*[\(SRS\\_Xfrm\\_00005\)](#page-12-2)*

<span id="page-17-1"></span>configured that a sender sends more data than the client receives.

words.c*[\(SRS\\_Xfrm\\_00008\)](#page-12-1)*

*[Xfrm\\_00008\)](#page-12-1)*

longer than expected.

*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

18 of 71

<span id="page-17-2"></span>former SWS.c*[\(SRS\\_Xfrm\\_00005\)](#page-12-2)*

SWC to Rte), not for those on the receiving/called side (up from Rte to SWC). This configuration can be set in the [\[3,](#page-7-4) System Template]. The RTE ensures that the original data (which still are placed in the context of the SWC) are not modified by the SWC

**[SWS\_Xfrm\_00054]** dIf a [VariableDataPrototype](#page-70-0) is mapped to multiple [ISig](#page-60-0)[nal](#page-60-0)s which referr to [DataTransformation](#page-59-0)s and if those [DataTransformation](#page-59-0)s referr to the same [TransformationTechnology](#page-69-1)s at the beginning of their list of ordered references transformer and no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) is specified for that [TransformationTechnology](#page-69-1) and no ComBased-Transformer is included in the transformer chains, the execution should be optimzed.

As optimization those first transformers should be executed only once and the result should be taken as input for the further transformers for those [ISignal](#page-60-0)s.c*[\(SRS\\_-](#page-12-0)*

<span id="page-18-2"></span>**[SWS\_Xfrm\_00101]** dIf a [Trigger](#page-69-2) is mapped to multiple [ISignal](#page-60-0)s which refer to [DataTransformation](#page-59-0)s and if those [DataTransformation](#page-59-0)s refer to the same [TransformationTechnology](#page-69-1)s at the beginning of the ordered [transformer-](#page-59-1)[Chain](#page-59-1) and no [XfrmVariableDataPrototypeInstanceRef](#page-49-1) is specified for that [TransformationTechnology](#page-69-1) and no ComBasedTransformer is included in the

If multiple transformer chains in case of a signal fanout in RTE have the same set of transformers at the beginning of the transformer chain, it is possible to optimize and execute those transformers only once for all transformer chains together. The result can be shared between all transformer chains. This is only possible if no ComBased-

**[SWS\_Xfrm\_00055]** dIf the transformer execution is optimized, the [XfrmImplemen](#page-47-1)[tationMapping](#page-47-1) shall map all transformers which execution can be optimized to the

If the transformer execution is optimized, the name pattern of the transformer function cannot fulfill the requirements on the name pattern anymore because the same function

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

transformer chains, the execution should be optimized.c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

<span id="page-18-0"></span>until the end of the transformer chain.

*[Xfrm\\_00006\)](#page-12-0)*

19 of 71

<span id="page-18-1"></span>Transformer is involved.

same [BswModuleEntry](#page-55-1).c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

transforms data for multiple [ISignal](#page-60-0)s.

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

<span id="page-19-1"></span>**[SWS\_Xfrm\_00010]** dA transformer which uses in-place buffering shall use the input buffer also as output buffer. (See [\[SWS\\_Xfrm\\_00040\]](#page-34-0) and [\[SWS\\_Xfrm\\_00045\]](#page-37-0))c

**[SWS\_Xfrm\_00011]** dA transformer which uses out-of-place buffering shall work with two buffers: One for the input to the transformer and one for its output.c*[\(SRS\\_Xfrm\\_-](#page-12-3)*

<span id="page-19-3"></span>**[SWS\_Xfrm\_00012]** dA transformer which uses out-of-place buffering shall not alter

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-19-2"></span>In this case, the transformation function takes just one buffer pointer argument

the [\[3,](#page-7-4) System Template] and influences the transformer's interface.

the data of the input buffer.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-3)*

Sending Application SWC

Transformer 1

Transformer 2 Transformer 3

ISignal1

<span id="page-19-0"></span>**7.1 Buffer Handling**

*[\(SRS\\_Xfrm\\_00003\)](#page-12-3)*

*[00003\)](#page-12-3)*

20 of 71

Receiving Application SWC

Transformer 6

Transformer 5

ISignal2

Transformer 4

Transformer 1

AUTOSAR CP R19-11

Transformer 1

Transformer 2 Transformer 3

The Rte allocates the buffers that are used by the transformers. It calculates the needed buffer size which is needed in worst case for the output. Details for buffer

Depending on the specific place of a transformer inside the transformer chain, not all transformers are able to use in-place buffering because a transformer is not allowed modify the original data in the context of the SWC. Also the last transformer on the receiving side cannot use in-place as it has to write its result directly into the buffer of

**[SWS\_Xfrm\_00013]** dThe first transformer in the chain on the sending side shall use

<span id="page-20-5"></span>**[SWS\_Xfrm\_00014]** dThe last transformer in the chain on the receiving side shall use

Different kinds of transformers exist which fulfill totally different functionality. Hence the

A transformer class shall contain all transformers which provide similar functionality. At most one transformer of each transformer class shall be allowed per transformer chain.

Further transformer classes might be specified in future AUTOSAR releases.

A serializer transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) or no data (Trigger communication) from the RTE and provides the resulting byte array as an [ISignal](#page-60-0) or part of [IPdu](#page-59-2),

**[SWS\_Xfrm\_00017]** dA serializer shall take data elements (complex or atomic) and

<span id="page-20-3"></span>**[SWS\_Xfrm\_00018]** dThe serialization algorithm shall be defined for all possible com-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

serialize them into a linear representation (byte array).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

computation are given in [SWS\_Rte\_03867].

out-of-place buffering.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-3)*

out-of-place buffering.c*[\(SRS\\_Xfrm\\_00003\)](#page-12-3)*

transformers are categorized into classes.

Currently, the following transformer classes are defined:

<span id="page-20-2"></span>which is finally transmitted to the receiver by the COM stack.

<span id="page-20-0"></span>**7.2 Transformer Classes**

• Serializer

• Safety

• Security

• Custom

<span id="page-20-1"></span>**7.2.1 Serializer**

21 of 71

plex data input.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

<span id="page-20-4"></span>the SWC.

So called "old-world" variable-size array data types are not supported by serializer transformers, only "new-world" variable-size array data types can be transformed. For details, refer to [constr\_1387] ([\[3,](#page-7-4) System Template]), [TPS\_SWCT\_01644], [TPS\_-

**[SWS\_Xfrm\_00048]** dA deserializer transformer (serializer transformer on receiver side) shall be able to return all or a subset of the deserialized data to the RTE.c*[\(SRS\\_-](#page-11-1)*

The [\[4,](#page-7-5) SOME/IP Transformer] is a serializer transformer standardized by AUTOSAR.

A safety transformer protects the communication against unintentional modifications to

**[SWS\_Xfrm\_00019]** dA safety transformer shall protect the inter-ECU communication

<span id="page-21-3"></span>**[SWS\_Xfrm\_00020]** dA safety transformer shall ensure the correct order of data trans-

<span id="page-21-4"></span>**[SWS\_Xfrm\_00021]** dA safety transformer shall ensure the correct content of data

This could be done for example by adding sequence counters and checksums which

A security transformer protects the communication against intentional modifications to

**[SWS\_Xfrm\_00022]** dA security transformer shall protect the inter-ECU communica-

**[SWS\_Xfrm\_00023]** dA security transformer shall ensure the authenticity of data trans-

**[SWS\_Xfrm\_00024]** dA security transformer shall ensure the integrity of data trans-

<span id="page-21-8"></span>**[SWS\_Xfrm\_00025]** dA security transformer shall ensure the freshness of data trans-

This could be done for example by adding sequence counters and checksums which

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-21-9"></span>SWCT\_01645], [TPS\_SWCT\_01642] and [TPS\_SWCT\_01643].

*[Xfrm\\_00001,](#page-11-1) [SRS\\_Xfrm\\_00007\)](#page-12-4)*

<span id="page-21-2"></span>ensure a safe data transmission.

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

fulfill the safety requirements.

<span id="page-21-7"></span>missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

missions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

fulfill the security requirements.

22 of 71

<span id="page-21-1"></span>**7.2.3 Security**

transmissions.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

<span id="page-21-5"></span>ensure security of the bus communication.

<span id="page-21-6"></span>tion of security related SWCs.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

of safety related SWCs.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

<span id="page-21-0"></span>**7.2.2 Safety**

Custom transformers are not specified by AUTOSAR but can be specified by any party in the development workflow to implement a transformer which is not standardized.

The transformers return errors to the RTE which coordinates the further execution and

**[SWS\_Xfrm\_00026]** dTransformers shall return errors to the RTE as return codes.c

The RTE decides on the return codes whether to continue the execution of the trans-

There exist two different kinds of transformer errors: Soft Errors and Hard Errors. If a transformer returns a soft error, the Rte continues with the execution of the transformer chain. If a transformer returns a hard error,the Rte aborts the execution of the transformer chain because the error was so severe that there are no meaningful data for the

<span id="page-22-3"></span>**[SWS\_Xfrm\_00027]** dIf a transformer cannot generate a valid output, it shall return a

<span id="page-22-7"></span>**[SWS\_Xfrm\_00051]** dIf a transformer returns a hard error, it shall leave the output

<span id="page-22-4"></span>**[SWS\_Xfrm\_00028]** dIf a transformer produces an output but wants to signal warning

**[SWS\_Xfrm\_00029]** dEach transformer class shall have its own set of abstract errors.c

**[SWS\_Xfrm\_00030]** dEach transformer shall return only errors which are a subset of the errors defined for the transformer's transformer class.c*[\(SRS\\_Xfrm\\_00004,](#page-12-5) [SRS\\_-](#page-13-0)*

The consequences of the error handling specified here are that soft errors in early

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Custom transformers can be implemented as CDDs.

<span id="page-22-0"></span>**7.2.4 Custom**

<span id="page-22-1"></span>**7.3 Error Handling**

*[\(SRS\\_Xfrm\\_00004\)](#page-12-5)*

former chain or abort.

next transformer in the chain.

• 0x00: Success

The value range of errors is divided:

• 0x01 - 0x7F: Soft Errors

• 0x80 - 0xFF: Hard Errors

hard error.c*[\(SRS\\_Xfrm\\_00004\)](#page-12-5)*

buffer unchangedc*[\(SRS\\_Xfrm\\_00004\)](#page-12-5)*

<span id="page-22-6"></span>*[\(SRS\\_Xfrm\\_00004,](#page-12-5) [SRS\\_Xfrm\\_00010\)](#page-13-0)*

*[Xfrm\\_00010,](#page-13-0) [SRS\\_Xfrm\\_00011\)](#page-13-1)*

Note:

23 of 71

to the SWC, it shall return a soft error.c*[\(SRS\\_Xfrm\\_00004\)](#page-12-5)*

<span id="page-22-5"></span>For each transformer class, a fixed error set is defined.

<span id="page-22-2"></span>the notifications of errors up to the SWC.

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

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

0x8a Hard The received message type was not expected.

which defines errors with these values that don't relate to serialization and thus can't be created by a trans-

**Error Type**

E\_NO\_DATA 0x01 Soft No data available which can be deserialized.

E\_SER\_GENERIC\_ERROR 0x81 Hard A generic not precisely detailed error occured.

*Reserved* 0x80 Hard This is reserved to avoid number clashes for au-

former.

**Table 7.1: Errors of serializer transformers**

<span id="page-23-3"></span>**[SWS\_Xfrm\_00032]** dA safety transformer shall return one of the errors shown in Ta-

— AUTOSAR CONFIDENTIAL —

**Code**

0x86

E\_OK 0x00 - Serialization was successful.

hard errors in a later transformer of the chain.

able to deserialize a message.

Table [7.1.](#page-23-4)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-0)*

<span id="page-23-4"></span>**Error Name Error**

*Reserved* 0x82 -

<span id="page-23-1"></span>**7.3.2 Errors of Safety Transformers**

ble [7.2.](#page-24-0)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-0)*

E\_SER\_WRONG\_ PROTOCOL\_VERSION

E\_SER\_WRONG\_ INTERFACE\_VERSION

E\_SER\_WRONG\_ MESSAGE\_TYPE

MESSAGE

24 of 71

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

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

due to a counter jump.

because a check failed.

safety and no new data received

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

— AUTOSAR CONFIDENTIAL —

25 of 71

E\_OK 0x00 - The communication is safe.

**Error Type**

AUTOSAR CP R19-11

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

**Description**

duced nonetheless.

data could be produced.

**Error Name Error**

<span id="page-25-0"></span>**7.3.3 Errors of Security Transformers**

<span id="page-25-4"></span>**Error Name Error**

<span id="page-25-1"></span>**7.3.4 Errors of Custom Transformers**

<span id="page-25-5"></span>**Error Name Error**

Table [7.3.](#page-25-4)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-0)*

Note:

Library.

26 of 71

**Code**

E\_SAFETY\_SOFT\_RUNTIMEERROR 0x77 Soft A runtime error occured, safety prop-

E\_SAFETY\_HARD\_RUNTIMEERROR 0xFF Hard A runtime error occured, safety proper-

**Table 7.2: Errors of safety transformers**

The values 0x04, 0x24, 0x34 and 0x44 are already reserved due to internal use of E2E

<span id="page-25-2"></span>**[SWS\_Xfrm\_00033]** dA security transformer shall return one of the errors shown in

E\_SEC\_NOT\_AUTH 0x01 Soft The data was not authenticated correctly.

<span id="page-25-3"></span>**[SWS\_Xfrm\_00050]** dA custom transformer shall return one of the custom errors spec-

**Error Type**

**Table 7.4: Errors of custom transformers**

— AUTOSAR CONFIDENTIAL —

**Error Type**

**Table 7.3: Errors of security transformers**

**Description**

**Description**

Soft A transformer specific soft error occured.

Hard A transformer specific hard error occured.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Code**

E\_SEC\_NOT\_FRESH 0x02 Soft The data was not fresh.

ified for the custom transformer. See Table [7.4.](#page-25-5)c*[\(SRS\\_Xfrm\\_00010\)](#page-13-0)*

E\_OK 0x00 - No error occured.

**Code**

0x01 - 0x7F

0x80 - 0xFF

E\_OK 0x00 - The communication is secure.

**Error Type**

AUTOSAR CP R19-11

erties could not be checked (state or status cannot be determined) but nonprotected output data could be pro-

ties could not be checked and **no** output

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

<span id="page-26-4"></span>**[SWS\_Xfrm\_00061]** dA transformer shall support the Development Errors shown in

<span id="page-26-6"></span>**Type of error Related error code Value**

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

**Table 7.5: Development Errors of transformers**

where MIP is the Module Implementation Prefix of the transformer as defined in

This chapter list and specifies the Extended Production Errors for transformers.

<span id="page-26-5"></span>**[SWS\_Xfrm\_00070]** dA transformer shall support the Extended Production Errors

*Long Description:* The data handed over to the transformer was malformed. The transformer

*Detection Criteria:* Fail The format of the transformer's input doesn't

— AUTOSAR CONFIDENTIAL —

Transformer not able to produce output due to malformed message content.

PASS The format of the transformer's input conforms to

conform to the specification of the specific

the specification of the specific transformer.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

was not able to produce an output based on the input because it was

transformer.

<span id="page-26-0"></span>**7.4 Development Errors**

Table [7.5.](#page-26-6)c*[\(SRS\\_BSW\\_00337\)](#page-11-2)*

or after a call to DeInit

<span id="page-26-1"></span>**7.5 Production Errors**

selected

*Short Description:*

27 of 71

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init

Error code if an invalid configuration set was

[SWS\_BSW\_00102] totally written in uppercase.

No production errors are specified for transformers.

<span id="page-26-2"></span>**7.6 Extended Production Errors**

<span id="page-26-3"></span>**7.6.1 XFRM\_E\_MALFORMED\_MESSAGE**

shown in Table [7.6.](#page-26-7)c*[\(SRS\\_BSW\\_00466,](#page-11-3) [SRS\\_BSW\\_00469\)](#page-11-4)*

<span id="page-26-7"></span>*Error Name:* XFRM\_E\_MALFORMED\_MESSAGE

malformed.

*Secondary Parameters:*

*Monitor Frequency:*

28 of 71

*Time Required:* N/A

<span id="page-27-0"></span>**7.7 Error Notification**

Defined in [\[2,](#page-7-3) SWS BSW General].

N/A

On every execution of transformer.

[E\\_MALFORMED\\_MESSAGE](#page-54-0) set.c*[\(SRS\\_BSW\\_00466,](#page-11-3) [SRS\\_BSW\\_00469\)](#page-11-4)*

**Table 7.6: Extended Production Errors of transformers**

<span id="page-27-1"></span>**[SWS\_Xfrm\_00071]** dThe Extended Production Error XFRM\_E\_MALFORMED\_MESSAGE shall exist for every transformer which has [XFRM\\_-](#page-54-0)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-28-5"></span>**[SWS\_Xfrm\_00034]** dA transformer shall use the [ImplementationDataType](#page-64-1)s defined by RTE in the transformer's Module Interlink Types Header file.c*[\(SRS\\_Xfrm\\_-](#page-12-6)*

Module Interlink Types Header file, see [SWS\_Rte\_07503].

implementation specific *Type* –

*Comment* –

*Description* This is the type of the data structure containing the initialization data for the transformer.

The data type Std\_TransformerForward is a struct which contains the forwarded

**[SWS\_Xfrm\_00109]**{DRAFT} dThe data type Std\_TransformerForward shall be

The Std\_TransformerForward represents a forwarded transformer status in the context of a certain transformer chain. The specific meaning of the values of Std\_TransformerForward are always to be seen for the specific transformer chain

<span id="page-28-7"></span>**[SWS\_Xfrm\_00110]**{DRAFT} dA safety transformer shall handle the forwarded status

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-28-6"></span>status and the transformer class to which the forwarded status applies.

<span id="page-28-0"></span>**8 API specification**

<span id="page-28-1"></span>**8.1 Imported types**

<span id="page-28-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* <Mip>.h

defined as follows:

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

<sup>4</sup> };

29 of 71

*Name* <Mip>\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-11-5) [SRS\\_BSW\\_00441\)](#page-11-6)*

<sup>1</sup> struct Std\_TransformerForward {

shown in Table [8.1.](#page-29-3)c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

<sup>2</sup> Std\_TransformerForwardCode errorCode, <sup>3</sup> Std\_TransformerClass transformerClass

for which the data type represents the transformer status.

<span id="page-28-3"></span>**8.2.1 Std\_TransformerForward**

<span id="page-28-4"></span>**[SWS\_Xfrm\_00060]** d

*[00002\)](#page-12-6)*

*Elements*

<span id="page-29-3"></span>**Error Name Error**

<span id="page-29-1"></span>the specifications of the specific transformer modules.

are sent/received using LdCom module.

<span id="page-29-0"></span>**8.3 Function definitions**

[Mapping](#page-47-1):

where

30 of 71

module.

[stanceRef](#page-49-1) exists.

in the RTE APIs.)

RTE APIs.)

**Code**

E\_SAFETY\_INVALID\_REP 0x01 Repeat the last used sequence number. E\_SAFETY\_INVALID\_CRC 0x03 Generate a deliberately wrong CRC. E\_SAFETY\_INVALID\_SEQ 0x02 Use a wrong sequence number.

**Table 8.1: Forwarded status of safety transformers**

<span id="page-29-2"></span>**[SWS\_Xfrm\_00111]**{DRAFT} dThe underlying data type of the type

This section defines the generic interfaces of all transformers. These are detailed by

**[SWS\_Xfrm\_00062]** dThe name pattern transformerId should be used for the APIs which belong to the [BswModuleEntry](#page-55-1) referenced from a [XfrmImplementation-](#page-47-1)

• Com\_<ComSignalName> if no [XfrmVariableDataPrototypeInstanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and [XfrmISignalRef](#page-53-1) is used in

• Com\_<ComSignalGroupName> if no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and [XfrmISignal-](#page-52-0)[GroupRef](#page-52-0) is used in [XfrmSignal](#page-51-1) and the data are sent/received using Com

• LdCom\_<LdComIpduName> if no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and the data

• <ComponentName>\_<p>\_<o> if [XfrmVariableDataPrototypeIn-](#page-49-1)

• <ComponentName> is the [shortName](#page-66-1) of the [SwComponentPrototype](#page-68-2) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-49-1).

• <p> is the [shortName](#page-66-1) of the [PortPrototype](#page-66-0) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-49-1). (This is comparable to p used

• <o> is the [shortName](#page-66-1) of the [VariableDataPrototype](#page-70-0) referenced by [Xfrm-](#page-49-1)[VariableDataPrototypeInstanceRef](#page-49-1). (This is comparable to o used in the

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[XfrmSignal](#page-51-1) and the data are sent/received using Com module.

E\_OK 0x00 No specific error to be injected.

Std\_TransformerForwardCode shall be uint8.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

**Description**

• <ComSignalName> is the [shortName](#page-66-1) of ComSignal which references the [ISignal](#page-60-0) (using ComSystemTemplateSystemSignalRef that references [ISignalToIPduMapping](#page-62-0) which references the [ISignal](#page-60-0)) that references the

• <ComSignalGroupName> is the [shortName](#page-66-1) of ComSignalGroup which references the [ISignalGroup](#page-62-1) (using ComSystemTemplateSystemSignal-GroupRef that references [ISignalToIPduMapping](#page-62-0) which references the

• <LdComIpduName> is the [shortName](#page-66-1) of LdComIPdu which references the [ISignal](#page-60-0) (using LdComSystemTemplateSignalRef that references [ISignalToIPduMapping](#page-62-0) which references the [ISignal](#page-60-0)) that references the

The name pattern for transformerId is not necessary from the technical point of view to get the transformer working but defines a reliable pattern which simplifies the

The signature of the transformer function also depends on the configuration parameter [XfrmVariableDataPrototypeInstanceRef](#page-49-1). If this parameter is used, the SWC,

This also leads to the generation of multiple transformer functions for one [XfrmSignal](#page-51-1) if the same [ISignal](#page-60-0) or [ISignalGroup](#page-62-1) is referenced by several [XfrmImplementa-](#page-47-1)

[ISignalGroup](#page-62-1)) that references the [DataTransformation](#page-59-0).

port and data element influence the name of the transformer signature.

[DataTransformation](#page-59-0).

[DataTransformation](#page-59-0).

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

understandability.

[tionMapping](#page-47-1)s.

<span id="page-30-1"></span>**[SWS\_Xfrm\_00036]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None

31 of 71

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-30-0"></span>**8.3.1 <Mip>\_<transformerId>**

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

uint8**\*** buffer, uint32**\*** bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

*Parameters (out)* buffer Buffer allocated by the RTE, where the transformed data has to

5

— AUTOSAR CONFIDENTIAL —

be stored by the transformer

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

4

*Description* This function is the interface of the first transformer in a transformer chain of Sender/Receiver

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00036\]](#page-30-1) exists on the sender side for each trans-

**[SWS\_Xfrm\_00037]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-30-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [SenderReceiverToSignalMapping](#page-68-3), a [SenderRecRecordElementMapping](#page-67-0) or

<span id="page-31-2"></span>**[SWS\_Xfrm\_00106]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-30-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [DataPrototypeMapping](#page-58-0) in the

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-31-0"></span>formed Sender/Receiver communication which uses transformation.

a [SenderRecArrayElementMapping](#page-67-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

role firstToSecondDataTransformation.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

0x01 - 0xff: Specific errors

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

communication.

00186] and [SWS\_BSW\_00187]).

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

RTE

BSW\_00102]

<span id="page-31-1"></span>**[SWS\_Xfrm\_00038]** d

32 of 71

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

const Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

requests.

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

has at least one PossibleError defined. data\_1 Client/Server operation argument which shall be transformed (in

data\_n Client/Server operation argument which shall be transformed (in

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

communication. It takes the operation arguments and optionally the return value as input and

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

the same order as in the corresponding interface)

the same order as in the corresponding interface)

returnValue Return value of the server runnable which needs to be

sequenceCounter) needed to differentiate between multiple

transformed on server side for transmission to the calling client. This argument is only available for serializers of the response of a Client/Server communication and if the ClientServerOperation

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* <Mip>.h

00186] and [SWS\_BSW\_00187]).

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

RTE

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

33 of 71

*Parameters (out)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

uint8**\*** buffer, uint32**\*** bufferLength,

... ...

bufferLength Used length of the buffer

outputs a uint8 array containing the transformed data.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

— AUTOSAR CONFIDENTIAL —

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

**[**Std\_ReturnType returnValue**]**, **[**<paramtype> data\_1, **...** <paramtype> data\_n**]**

Please note that both the IN and IN/OUT arguments of the [ClientServerOpera](#page-57-0)[tion](#page-57-0) which are transformed are IN arguments from the transformer's point of view

**[SWS\_Xfrm\_00100]** dIf the value of the returnValue parameter is inside the range of hard errors (0x80-0xFF), the implementation of [\[SWS\\_Xfrm\\_00038\]](#page-31-1) shall ignore the values of the [ClientServerOperation](#page-57-0)'s arguments data\_1, ..., data\_n as they

**[SWS\_Xfrm\_00039]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00038\]](#page-31-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [ClientServerToSignalMapping](#page-57-1) in the [callSignal](#page-57-2) or [returnSignal](#page-58-1).c

> buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

> The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

> > Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

0x01 - 0xff: Specific errors

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of external trigger

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

— AUTOSAR CONFIDENTIAL —

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

<span id="page-33-1"></span>because both are only read by the transformer and not written.

<span id="page-33-0"></span>are not filled with meaningful values.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

<span id="page-33-2"></span>*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

**[SWS\_Xfrm\_00102]** d

*Service ID [hex]* 0x03

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

34 of 71

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

events.

uint8**\*** buffer, uint32**\*** bufferLength

This function specified in [\[SWS\\_Xfrm\\_00102\]](#page-33-2) exists on the trigger source side for each

**[SWS\_Xfrm\_00103]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00102\]](#page-33-2) shall exist for the first referenced [TransformationTech](#page-69-1)[nology](#page-69-1) in the ordered [transformerChain](#page-59-1) of a [DataTransformation](#page-59-0) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTransfor](#page-60-1)[mation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by a

inputBuffer This argument only exists for transformers configured for

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

inputBufferLength This argument holds the length of the transformer's input data (in the inputBuffer argument).

originalData These arguments only exists for transformers on the sending side

transformer.

*Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

bufferLength Used length of the buffer

5

— AUTOSAR CONFIDENTIAL —

*Return value* uint8 0x00 (E\_OK): Transformation successful

out-of-place transformation. It holds the input data for the

• This denotes the data element represented by the VariableDataPrototype if a Sender/Receiver

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. This parameter points to the buffer with the output of the previous transformer. If the current transformer has a headerLength different from 0, the output data of the previous transformer begin at position headerLength.

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

• This denotes all arguments of the ClientServerOperation if a Client/Server communication is transformed.

that are configured for access to the original data.

communication is transformed.

<span id="page-34-1"></span>transformed external trigger event which uses transformation.

[TriggerToSignalMapping](#page-70-2).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

*Syntax* uint8 <Mip>\_<transformerId> **(**

**)**

*Reentrancy* Depends on specific transformer

uint8**\*** buffer, uint32**\*** bufferLength, **[**const uint8**\*** inputBuffer**]**, uint32 inputBufferLength, **[**<paramtype> originalData**]**

*Service Name* <Mip>\_<transformerId>

<span id="page-34-0"></span>**[SWS\_Xfrm\_00040]** d

*Service ID [hex]* 0x03

*Parameters (in)*

*Parameters (out)*

35 of 71

*Sync/Async* Synchronous

4 *Description* This function is the interface of the first transformer in a transformer chain of Sender/Receiver

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

<span id="page-35-1"></span>**[SWS\_Xfrm\_00041]** dThe function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00040\]](#page-34-0) shall exist for the non-first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [Transformation-](#page-69-1)[Technology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role

<span id="page-35-3"></span>**[SWS\_Xfrm\_00052]** dEach function that satisfies the name pattern <Mip>\_<transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-55-1) which has the same [shortName](#page-66-1) and is referenced by [Xfrm-](#page-48-0)

That means that [XfrmTransformerBswModuleEntryRef](#page-48-0) has to exist in any case if this transformer is used on sender side. It can only be omitted if the transformer is only

**[SWS\_Xfrm\_00056]** dIf the transformer execution is optimized and one function transforms data (independent from the position in the transformer chain) for multiple [ISig](#page-60-0)[nal](#page-60-0)s, the <sigName> of the functions name pattern (<Mip>\_<transformerId>) may be any [shortName](#page-66-1) of any [ISignal](#page-60-0) which is transformed by that [BswModuleEn-](#page-55-1)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

communication.

00186] and [SWS\_BSW\_00187]).

[dataTransformation](#page-60-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

[TransformerBswModuleEntryRef](#page-48-0).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

RTE

BSW\_00102]

<span id="page-35-4"></span>used on receiver side.

[try](#page-55-1).c*[\(SRS\\_Xfrm\\_00006\)](#page-12-0)*

<span id="page-35-2"></span>**[SWS\_Xfrm\_00042]** d

36 of 71

<span id="page-35-0"></span>**8.3.2 <Mip>\_Inv\_<transformerId>**

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

used by the RTE for buffer allocation.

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

<span id="page-36-0"></span>**[SWS\_Xfrm\_00043]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-35-2) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [SenderReceiverToSignalMapping](#page-68-3), a [SenderRecRecordElementMapping](#page-67-0)

**[SWS\_Xfrm\_00107]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-35-2) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [DataPrototypeMapping](#page-58-0) in the role

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-36-2"></span>or a [SenderRecArrayElementMapping](#page-67-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

firstToSecondDataTransformation.c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

stored by the Rte. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer,

set to true and the RTE cannot provide data as input to the

it will hand over a NULL pointer to the transformer.

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

BSW\_00102]

<span id="page-36-1"></span>**[SWS\_Xfrm\_00044]** d

37 of 71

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

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

RTE

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

where

38 of 71

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength,

**[**<paramtype> data**]**

**[**Std\_ReturnType**\*** returnValue**]**,

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Transformation successful

data\_n, and returnValue).

<span id="page-37-0"></span>because both are only written by the transformer and not read.

00186] and [SWS\_BSW\_00187]).

Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

buffer Buffer allocated by the RTE, where the still transformed data are

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

data Client/Server operation argument which shall be transformed (in

the same order as in the corresponding interface)

returnValue Return value of the server runnable which needs to be

0x01 - 0xff: Specific errors

communication (this is the last executed transformer on the receiving side!). It takes the constant buffer (IN parameter buffer) of length (IN parameter bufferLength which may be smaller than the maximum buffer size used by the RTE for buffer allocation) as input and outputs the operation arguments and optionally the return value (OUT parameters data\_1, ...,

sequenceCounter) needed to differentiate between multiple

transformed on server side for transmission to the calling client. This argument is only available for deserializers of the response of a Client/Server communication and if the ClientServer Operation has at least one PossibleError defined.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

stored by the Rte

requests.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Please note that both the IN/OUT and OUT arguments of the [ClientServerOpera](#page-57-0)[tion](#page-57-0) which are transformed are OUT arguments from the transformer's point of view

— AUTOSAR CONFIDENTIAL —

**[SWS\_Xfrm\_00045]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00044\]](#page-36-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-59-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [ClientServerToSignalMapping](#page-57-1) in the [callSignal](#page-57-2) or [returnSignal](#page-58-1).c*[\(SRS\\_-](#page-12-6)*

buffer Buffer allocated by the RTE, where the still serialized data are

0x01 - 0xff: Specific errors

event communication (this is the last executed transformer on the trigger sink side!).

stored by the Rte

bufferLength Used length of the buffer

*Description* This function is the interface of a first transformer in a transformer chain of external trigger

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00104\]](#page-38-1) exists on the trigger sink side for each

<span id="page-38-2"></span>**[SWS\_Xfrm\_00105]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00104\]](#page-38-1) shall exist for the first referenced [TransformationTechnology](#page-69-1) in the ordered [transformerChain](#page-59-1) of a [DataTransformation](#page-59-0) if the [DataTrans](#page-59-0)[formation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [dataTransformation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by a [TriggerToSig-](#page-70-2)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

transformed external trigger event which uses transformation.

<span id="page-38-1"></span>*[Xfrm\\_00002\)](#page-12-6)*

*Parameters (in)*

**[SWS\_Xfrm\_00104]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

[nalMapping](#page-70-2).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

<span id="page-38-0"></span>**[SWS\_Xfrm\_00046]** d

39 of 71

where

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength

inputBuffer This argument only exists for transformers configured for

*Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

transformer.

*Description* This function is the interface of a transformer which is not the first transformer in a transformer

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

<span id="page-39-0"></span>**[SWS\_Xfrm\_00047]** dThe function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00046\]](#page-38-0) shall exist for the non-first reference in the list of ordered refer[e](#page-69-1)nces transformer from a [DataTransformation](#page-59-0) to a [TransformationTech-](#page-69-1)

— AUTOSAR CONFIDENTIAL —

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

chain. It takes the output of an earlier transformer in the chain and transforms the data. The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

bufferLength Here, the transformer informs the Rte how large the output data

than the maximum buffer size allocated.

out-of-place transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will

the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by

the transformer with its output. If executeDespiteData Unavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

really were. It is possible that the length of the output is shorter

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

hand over a NULL pointer to the transformer.

transformer, the length will be equal to 0.

inputBufferLength This argument holds the length of the transformer's input data (in

*Service Name* <Mip>\_Inv\_<transformerId>

**)**

*Reentrancy* Depends on specific transformer

*Service ID [hex]* 0x04

*Parameters (in)*

*Parameters (out)*

*Available via* <Mip>.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-29-1).

RTE

where

40 of 71

*Sync/Async* Synchronous

*Syntax* uint8 <Mip>\_Inv\_<transformerId> **(**

uint8**\*** buffer, uint32**\*** bufferLength, **[**const uint8**\*** inputBuffer**]**, uint32 inputBufferLength

[nology](#page-69-1) if the [DataTransformation](#page-59-0) is referenced by an [ISignal](#page-60-0) in the role [data-](#page-60-1)

**[SWS\_Xfrm\_00053]** dEach function that satisfies the name pattern <Mip>\_Inv\_- <transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-55-1) which has the same [shortName](#page-66-1) and is referenced by

That means that [XfrmInvTransformerBswModuleEntryRef](#page-47-2) has to exist in any case if this transformer is used on receiver side. It can only be omitted if the transformer

[XfrmInvTransformerBswModuleEntryRef](#page-47-2).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

const <Mip>\_ConfigType**\*** config

*Parameters (in)* config Pointer to the transformer's configuration data.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Description* This service initializes the transformer for the further processing.

<span id="page-40-4"></span>[Transformation](#page-60-1).c*[\(SRS\\_Xfrm\\_00002\)](#page-12-6)*

is only used on sender side.

*Service Name* <Mip>\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <Mip>.h

BSW\_00102]

<span id="page-40-1"></span>**8.3.4 <Mip>\_DeInit**

<span id="page-40-3"></span>**[SWS\_Xfrm\_00059]** d

where

41 of 71

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void <Mip>\_Init **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

<span id="page-40-0"></span>**8.3.3 <Mip>\_Init**

<span id="page-40-2"></span>**[SWS\_Xfrm\_00058]** d

*Service Name* <Mip>\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service ID [hex]* 0x02

*Available via* <Mip>.h

BSW\_00102]

<span id="page-41-1"></span>**[SWS\_Xfrm\_00057]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* <Mip>.h

BSW\_00102]

where

42 of 71

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-41-0"></span>**8.3.5 <Mip>\_GetVersionInfo**

*Service Name* <Mip>\_GetVersionInfo

*Syntax* void <Mip>\_GetVersionInfo **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

where

*Syntax* void <Mip>\_DeInit **(**

void **)**

*Description* This service deinitializes the transformer.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

Std\_VersionInfoType**\*** VersionInfo

*Description* This service returns the version information of the called transformer module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

c*[\(SRS\\_BSW\\_00407,](#page-11-7) [SRS\\_BSW\\_00411\)](#page-11-8)*

<span id="page-42-0"></span>**8.4 Callback notifications**

There are no callback notifications.

<span id="page-42-1"></span>**8.5 Scheduled functions**

<span id="page-42-2"></span>**8.6 Expected interfaces**

There are no expected interfaces.

43 of 71

Transformers have no scheduled functions applicable for all transformers.

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-43-0"></span>**9 Sequence diagrams**

There are no sequence diagrams

44 of 71

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-44-0"></span>**10 Configuration specification**

EcuC of the transformer can be generated.

<span id="page-44-1"></span>**10.1 How to read this chapter**

<span id="page-44-2"></span>**10.2 Containers and configuration parameters**

cause the generator of a transformer has all necessary information.

[Functional Specification](#page-14-0) and [chapter](#page-28-0) [8](#page-28-0) [API specification.](#page-28-0)

SWS\_BSWGeneral]

45 of 71

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-44-1) [10.1](#page-44-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Sectin [10.2](#page-44-2) specifies the structure (containers) and the parameters of transformers.

Transformer are configured on system level in [\[3,](#page-7-4) System Template] and on software component level in [\[6,](#page-7-7) Software Component Template]. Out of this information, a basic

For details refer to the [\[2,](#page-7-3) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters for a general transformer configuration. The detailed meanings of the parameters describe [chapter](#page-14-0) [7](#page-14-0)

Specific transformers use this EcuC and fill it with their contents. The EcuC should be created automatically based on the information of [DataTransformationSet](#page-59-3) be-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

intend to leave [section](#page-44-1) [10.1](#page-44-1) in the specification to guarantee comprehension.

XfrmDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

XfrmVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

Xfrm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

AUTOSAR CP R19-11

XfrmInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

Identifiable

Identifiable

DataTransformation

System Template

+parameter

TransformationTechnology

1..\* {ordered}

+transformerChain

Software Component Template

SwComponentPrototype

AtpBlueprintable AtpPrototype

AtpPrototype

PortPrototype AutosarDataPrototype VariableDataPrototype

> ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

XfrmInvTransformerBswModuleEntryRef: EcucForeignReferenceDef destinationType = BSW-MODULE-ENTRY

**Figure 10.1: AR\_EcucDef\_Xfrm**

— AUTOSAR CONFIDENTIAL —

XfrmTransformerBswModuleEntryRef: EcucForeignReferenceDef destinationType = BSW-MODULE-ENTRY

XfrmTransformationTechnologyRef: EcucForeignReferenceDef destinationType = TRANSFORMATION-TECHNOLOGY

XfrmSignal: EcucParamConfContainerDef

XfrmVariableDataPrototypeInstanceRef: EcucInstanceReferenceDef

+parameter

+parameter

destinationContext = SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

destinationType = VARIABLE-DATA-PROTOTYPE

lowerMultiplicity = 0 upperMultiplicity = 1

XfrmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

<span id="page-45-0"></span>true

COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module SWS Item** ECUC\_Xfrm\_00014

**Module Name** Xfrm

**Module Description Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

46 of 71

+reference

+reference

+subContainer

+reference

+subContainer

+container

lowerMultiplicity = 0 upperMultiplicity = 1

1..\* For each transformer (TransformationTechnology) in a transformer chain (DataTransformation) which is applied to an ISignal it is necessary to specify the BswModuleEntry which implements it. This is the

<span id="page-46-1"></span>container to hold these mappings.

[XfrmGeneral](#page-46-1) 1 Contains the general configuration parameters of the module.

**Description** Contains the general configuration parameters of the module.

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Link time** – **Post-build time** –

present it shall have the Id 0.

**Link time** – **Post-build time** –

**Name** XfrmDevErrorDetect [ECUC\_Xfrm\_00013]

[XfrmImplementation](#page-47-1)

<span id="page-46-0"></span>**10.2.1 XfrmGeneral**

**SWS Item** [ECUC\_Xfrm\_00012]

**Container Name** XfrmGeneral

**Parent Container** [XfrmGeneral](#page-46-1)

**Type** EcucBooleanParamDef

false

**Name** XfrmInstanceId [ECUC\_Xfrm\_00020]

false

**Parent Container** [Xfrm](#page-45-0)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [XfrmGeneral](#page-46-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

47 of 71

**Range** 0 .. 255

[Mapping](#page-47-1)

**Scope / Dependency** scope: local

**Parent Container** [XfrmGeneral](#page-46-1)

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

<span id="page-47-0"></span>**10.2.2 XfrmImplementationMapping**

**Parent Container** [Xfrm](#page-45-0)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

48 of 71

**SWS Item** [ECUC\_Xfrm\_00001]

**Container Name** XfrmImplementationMapping

**Parent Container** [XfrmImplementationMapping](#page-47-1)

false

false

**Type** Foreign reference to BSW-MODULE-ENTRY

**Name** XfrmVersionInfoApi [ECUC\_Xfrm\_00019]

**Description** Activate/Deactivate the version information API.

• true: version information API activated • false: version information API deactivated

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** For each transformer (TransformationTechnology) in a transformer

<span id="page-47-2"></span>the container to hold these mappings.

**Name** XfrmInvTransformerBswModuleEntryRef [ECUC\_Xfrm\_00005]

**Description** Reference to the BswModuleEntry which implements the referenced

— AUTOSAR CONFIDENTIAL —

inverse transformer on the receiving/called side.

<span id="page-47-1"></span>chain (DataTransformation) which is applied to an ISignal it is

necessary to specify the BswModuleEntry which implements it. This is

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the TransformationTechnology in the DataTransformation

**Pre-compile time** X All Variants

(BswModuleEntry) shall be mapped.

**Type** Foreign reference to TRANSFORMATION-TECHNOLOGY

<span id="page-48-0"></span>**Link time** – **Post-build time** –

**Name** XfrmTransformerBswModuleEntryRef [ECUC\_Xfrm\_00018]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Type** Foreign reference to BSW-MODULE-ENTRY

**Description** Reference to the BswModuleEntry which implements the referenced transformer on the sending/calling side.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

of the system description for which the implementation

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** XfrmTransformationTechnologyRef [ECUC\_Xfrm\_00003]

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

49 of 71

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [XfrmImplementationMapping](#page-47-1)

false

**Parent Container** [XfrmImplementationMapping](#page-47-1)

false

false

**Name** XfrmVariableDataPrototypeInstanceRef [ECUC\_Xfrm\_00011]

**Description** Instance Reference to a VariableDataPrototype in case a dedicated

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context: SW-C

OMPONENT-PROTOTYPE PORT-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

[XfrmSignal](#page-51-1) 0..1 Reference to the signal in the system description that

There are two use cases for the usage of the [XfrmVariableDataPrototypeIn-](#page-49-1)

1. Transformation of Intra-ECU communication (where no [ISignal](#page-60-0) is available)

For the transformation of inter-ECU communication, it is necessary to reference the [ISignal](#page-60-0) which transports the data using the [XfrmSignal](#page-51-1). If intra-ECU communication shall be transformed, no [ISignal](#page-60-0) can be referenced. Therefore it is mandatory

**[SWS\_Xfrm\_CONSTR\_09094]** dIf there exists a [XfrmImplementationMapping](#page-47-1) which references an [ISignal](#page-60-0) or [ISignalGroup](#page-62-1) *sig1* and contains the optional [p](#page-47-1)arameter [XfrmVariableDataPrototypeInstanceRef](#page-49-1), all [XfrmImplementa-](#page-47-1)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-49-0"></span>to reference the [VariableDataPrototype](#page-70-0) of the affected SWC.

2. SWC and port specific transformer functions when one transformer per [ISignal](#page-60-0) is not sufficient. This is the case for E2E protected communication with multiple

<span id="page-49-1"></span>transformer BswModuleEntry is required per VariableDataPrototype

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

transports the transformed data.

**Parent Container** [XfrmImplementationMapping](#page-47-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[XfrmDemEvent](#page-53-2) [ParameterRefs](#page-53-2)

[stanceRef](#page-49-1):

50 of 71

**Scope / Dependency** scope: local

receivers on the same ECU.

**Multiplicity**

**Multiplicity**

**Value**

**Class**

access.

false

false

**Container Name Multiplicity Scope / Dependency**

[tionMapping](#page-47-1)s which reference the same [ISignal](#page-60-0) or [ISignalGroup](#page-62-1) *sig1* shall

This means, if [XfrmVariableDataPrototypeInstanceRef](#page-49-1) is used for one trans-

For E2E protected communication the E2E protection and its verification take place within the E2E transformers. If multiple receivers of the same E2E protected [ISignal](#page-60-0) are located within the same ECU, it is not sufficient to provide one transformer function for verification of the E2E protection on the receiver side. If only one transformer function for the E2E verification would be used for multiple receivers, the same data element would be checked multiple times and the E2E transformer would treat the unchanged sequence number as data duplicates. In this case it is necessary that every local receiver has an own E2E state machine provided to make sure that the accesses to the received data by one receiver don't influence the E2E verification of the data during access by other local receivers of the same data. This can only be realized by providing multiple (port specific) transformer functions for the same [ISignal](#page-60-0). So

Currently, E2E is the only supported use case for multiple transformer functions of the same [ISignal](#page-60-0). Due to that multiple transformer functions for port specific transformers are currently only supported for Sender/Receiver communication. The same mechanism can be used in any use case where port specific internal transformer states are needed for Sender/Receiver communication, not only for E2E protected data.

In this case for every [VariableDataPrototype](#page-70-0) referenced by [XfrmVariableDat-](#page-49-1)

<span id="page-50-1"></span>**[SWS\_Xfrm\_CONSTR\_09096]** dIf no [XfrmSignal](#page-51-1) exists and hence no [ISignal](#page-60-0) or [ISignalGroup](#page-62-1) is referenced, [XfrmVariableDataPrototypeInstanceRef](#page-49-1) shall be used to reference the instance of the [VariableDataPrototype](#page-70-0) which data shall

<span id="page-50-0"></span>**[SWS\_Xfrm\_CONSTR\_09095]** dThe [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) shall refer to the instance of a [VariableDataPrototype](#page-70-0) which

This means that [XfrmVariableDataPrototypeInstanceRef](#page-49-1) shall referr to a port

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[aPrototypeInstanceRef](#page-49-1) a specific transformer function will be generated.

belongs to a subclass of an [AtomicSwComponentType](#page-55-2).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

contain a [XfrmVariableDataPrototypeInstanceRef](#page-49-1).c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

former in a chain, it also has to be used for all other transformers in that chain.

every transformer function can maintain its own internal E2E state.

be transformed.c*[\(SRS\\_Xfrm\\_00001\)](#page-11-1)*

of a composition.

51 of 71

Identifiable

0..1

FibexElement

ISignalGroup

+comBasedSignalGroupTransformation

«atpVariation,atpSplitable»

<span id="page-51-2"></span>Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

XfrmISignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-GROUP

+reference

XfrmISignalGroupRefChoice: EcucParamConfContainerDef

+choice

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-51-1"></span>DataTransformation

FibexElement

+iSignal 0..\*

XfrmSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XfrmSignalChoice: EcucChoiceContainerDef

+subContainer

ISignal

XfrmISignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL

«atpVariation,atpSplitable»

0..1

transformed data.

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Xfrm\_00002]

**SWS Item** [ECUC\_Xfrm\_00006] **Container Name** XfrmSignalChoice

**Parent Container** [XfrmImplementationMapping](#page-47-1)

**Container Name** XfrmSignal

**Configuration Parameters**

**Included Containers**

52 of 71

+dataTransformation

**Figure 10.2: AR\_EcucDef\_XfrmSignal**

**Description** Reference to the signal in the system description that transports the

[XfrmSignalChoice](#page-51-2) 1 Choice whether an ISignal or an ISignalGroup shall be referenced.

— AUTOSAR CONFIDENTIAL —

XfrmISignalRefChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+choice

+reference

<span id="page-51-0"></span>**10.2.3 XfrmSignal**

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

0..1 Reference to the ISignalGroup in the system description

that transports the transformed data.

<span id="page-52-1"></span>transports the transformed data.

**Parent Container** [XfrmSignal](#page-51-1)

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Xfrm\_00009]

**Parent Container** [XfrmSignalChoice](#page-51-2)

**Container Name** XfrmISignalGroupRefChoice

**Parent Container** [XfrmISignalGroupRefChoice](#page-52-1)

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xfrm\_00007] **Container Name** XfrmISignalRefChoice **Parent Container** [XfrmSignalChoice](#page-51-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

53 of 71

**Container Choices**

[XfrmISignalGroupRef](#page-52-1)

[Choice](#page-52-1)

**Description** Choice whether an ISignal or an ISignalGroup shall be referenced.

[XfrmISignalRefChoice](#page-52-2) 0..1 Reference to the ISignal in the system description that

**Description** Reference to the ISignalGroup in the system description that transports

**Description** Reference to the ISignalGroup in the system description that transports

**Pre-compile time** X All Variants

**Description** Reference to the ISignal in the system description that transports the

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-52-2"></span>transformed data.

**Link time** – **Post-build time** –

<span id="page-52-0"></span>the transformed data.

the transformed data.

**Name** XfrmISignalGroupRef [ECUC\_Xfrm\_00010]

**Type** Foreign reference to I-SIGNAL-GROUP

false

XFRM\_E\_MALFORMED\_MESSAGE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

**Name** XfrmISignalRef [ECUC\_Xfrm\_00008]

**Type** Foreign reference to I-SIGNAL

false

<span id="page-53-1"></span>transformed data.

**Description** Reference to the ISignal in the system description that transports the

**Pre-compile time** X All Variants

XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

**Figure 10.3: AR\_EcucDef\_XfrmDemEventParameterRefs**

**Description** Container for the references to DemEventParameter elements which

— AUTOSAR CONFIDENTIAL —

vendor-specific error references.

<span id="page-53-2"></span>shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

errors are provided in this container and can be extended by

**Link time** – **Post-build time** –

**Parent Container** [XfrmISignalRefChoice](#page-52-2)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-53-0"></span>**10.2.4 XfrmDemEventParameterRefs**

**SWS Item** [ECUC\_Xfrm\_00016]

**Container Name** XfrmDemEventParameterRefs **Parent Container** [XfrmImplementationMapping](#page-47-1)

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Configuration Parameters**

54 of 71

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Name** XFRM\_E\_MALFORMED\_MESSAGE [ECUC\_Xfrm\_00015]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

dependency: Dem

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to configured DEM event to report if malformed messages were received by the transformer.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Parent Container** [XfrmDemEventParameterRefs](#page-53-2)

<span id="page-54-0"></span>false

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

55 of 71

ComponentType can be located in a different physical file.

atp.Splitkey=internalBehavior, variationPoint.shortLabel

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-55-0"></span>**A Referenced Meta Classes**

*Class AtomicSwComponentType* (abstract)

*Class* **BswModuleEntry**

argument

56 of 71

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

5

— AUTOSAR CONFIDENTIAL —

(ordered) SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

<span id="page-55-1"></span>**Table A.1: AtomicSwComponentType**

*Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-2)*, *SwComponentType*

Type, [NvBlockSwComponentType,](#page-64-0) SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

**Tags:**

concrete.

ComponentType.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

**Stereotypes:** atpVariation

xml.sequenceOffset=45

**Tags:**xml.sequenceOffset=40

vh.latestBindingTime=blueprintDerivationTime

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

If the attribute is missing the entry is considered as

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-55-2"></span>distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-66-2)*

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

<span id="page-56-0"></span>**Table A.2: BswModuleEntry**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

5

— AUTOSAR CONFIDENTIAL —

Interfaces of AUTOSAR basic software. For

1 attr Denotes the implementation policy as a standard function

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

**Tags:**xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=30

NameToken 0..1 attr This attribute is used to control the generation of function

4

Context BswExecutionContext <sup>1</sup> attr Specifies the execution context which is required (in case

isReentrant Boolean <sup>1</sup> attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean <sup>1</sup> attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

callType BswCallType <sup>1</sup> attr The type of call associated with this service.

*Class* **BswModuleEntry**

execution

function Prototype Emitter

swServiceImpl

57 of 71

Policy SwServiceImplPolicy Enum

*Class* **ClientServerInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

4

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-66-2)*

operation [ClientServerOperation](#page-57-0) 1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.3: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

<span id="page-57-1"></span>**Table A.4: ClientServerOperation**

<span id="page-57-2"></span>callSignal [SystemSignal](#page-68-1) 1 ref Reference to the callSignal to which the IN and INOUT

5

— AUTOSAR CONFIDENTIAL —

(ordered) ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

shared buffer.

ArgumentDataPrototypes are mapped.

to a call SystemSignal and a return SystemSignal.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

operation.

[ClientServerOperation](#page-57-0) 1 iref Reference to a ClientServerOperation, which is mapped

**Tags:**vh.latestBindingTime=blueprintDerivationTime

**Tags:**vh.latestBindingTime=blueprintDerivationTime

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

*Class* **ClientServerInterface**

*Class* **ClientServerOperation**

argument

<span id="page-57-0"></span>*[Referrable](#page-66-2)*

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping*

clientServer Operation

58 of 71

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

INOUT ArgumentDataPrototypes are mapped. **Tags:**atp.Status=shallBecomeMandatory

ReceiverInterface, NvDataInterface, ParameterInterface

Transformation <Mip>\_<transformerId> functions of the transformation chain when communicating from the Data PrototypeMapping.firstDataPrototype to the Data PrototypeMapping.secondDataPrototype. This reference also specifies the reverse Data Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain (i.e. from the DataPrototype Mapping.secondDataPrototype to the DataPrototype Mapping.firstDataPrototype) if the referenced Data Transformation is symmetric, i.e. attribute Data Transformation.dataTransformationKind is set to

SenderReceiverInterface, NvDataInterface, Parameter

Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain when communicating from the DataPrototypeMapping.secondDataPrototype to the Data

4

<span id="page-58-0"></span>**Table A.5: ClientServerToSignalMapping**

*Note* Defines the mapping of two particular VariableDataPrototypes, ParameterDataPrototypes or Argument

Prototype AutosarDataPrototype <sup>1</sup> ref First to be mapped DataPrototype in context of a Sender

Prototype AutosarDataPrototype <sup>1</sup> ref Second to be mapped DataPrototype in context of a

Mapping SubElementMapping \* aggr This represents the owned SubelementMapping.

**Table A.6: DataPrototypeMapping**

— AUTOSAR CONFIDENTIAL —

Mapping TextTableMapping 0..2 aggr Applied TextTableMapping(s)

SCALE\_LINEAR\_AND\_TEXTTABLE or BITFIELD\_TEXTTABLE.

different SenderReceiverInterface, NvDataInterface or ParameterInterface or Operations.

DataPrototypes with unequal names and/or unequal semantic (resolution or range) in context of two

If the semantic is unequal following rules apply: The textTableMapping is only applicable if the referred DataPrototypes are typed by AutosarDataType referring to CompuMethods of category TEXTTABLE,

In the case that the DataPrototypes are typed by AutosarDataType either referring to CompuMethods of category LINEAR, IDENTICAL or referring to no CompuMethod (which is similar as IDENTICAL) the linear conversion factor is calculated out of the factorSiToUnit and offsetSiToUnit attributes of the referred Units and the CompuRationalCoeffs of a compuInternalToPhys of the referred CompuMethods.

or Operation.

symmetric.

[DataTransformation](#page-59-0) 0..1 ref This defines the need to execute the reverse Data

Interface or Operation.

PrototypeMapping.firstDataPrototype.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[DataTransformation](#page-59-0) 0..1 ref This reference defines the need to execute the Data

<span id="page-58-1"></span>returnSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the returnSignal to which the OUT and

*Class* **ClientServerToSignalMapping**

*Class* **DataPrototypeMapping**

*Base ARObject*

firstData

firstToSecond Data

Transformation

secondData

secondToFirst Data

Transformation

subElement

textTable

59 of 71

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

<span id="page-59-0"></span>0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

1..\* ref This attribute represents the definition of a chain of

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

can be used for transformation of data communication.

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Stereotypes:** atpSplitable; atpVariation

\* aggr Transformer that is used in a transformer chain for transformation of data communication. **Stereotypes:** atpSplitable; atpVariation

be applied.

Boolean <sup>1</sup> attr Specifies whether the transformer chain is executed even

[DataTransformation](#page-59-0) \* aggr This container consists of all transformer chains which

**Tags:**

**Tags:**

**Table A.8: DataTransformationSet**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, MultiplexedIPdu, NPdu,

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-59-3"></span>**Table A.7: DataTransformation**

*Note* This element is the system wide container of DataTransformations which represent transformer chains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Class* **DataTransformation**

Enum

*Class* **DataTransformationSet**

[Transformation](#page-69-1) [Technology](#page-69-1)

*Element*, *[Referrable](#page-66-2)*

[Transformation](#page-69-1) [Technology](#page-69-1)

*Class IPdu* (abstract)

<span id="page-59-2"></span>PduR.

*Element*, *Pdu*, *[Referrable](#page-66-2)*

SecuredIPdu, UserDefinedIPdu *Attribute Type Mult. Kind Note*

data

Kind

Data Unavailability

data

Transformation

transformation Technology

60 of 71

Transformation

executeDespite

<span id="page-59-1"></span>transformer Chain (ordered)

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=DataTransformationSets

DataTransformationKind

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

as subsequent integrity checks.

inclusion of legacy system signals.

atp.Splitkey=dataTransformation, variationPoint.short

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

5

4

**Table A.9: IPdu**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dataTypePolicy DataTypePolicyEnum <sup>1</sup> attr With the aggregation of SwDataDefProps an ISignal

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

5

— AUTOSAR CONFIDENTIAL —

ContainerIPdu.

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

<span id="page-60-1"></span>[DataTransformation](#page-59-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

Label

chosen.

Value".

Props ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-60-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:**atp.recommendedPackage=ISignals

SystemSignalGroup.

*Element*, *[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

*Class IPdu* (abstract)

*Class* **ISignal**

containedIPdu

data

61 of 71

Transformation

4 If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Value" and the Data Semantics.

\* aggr A transformer chain consists of an ordered list of

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

4

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length Integer <sup>1</sup> attr Size of the signal in bits. The size needs to be derived

systemSignal [SystemSignal](#page-68-1) 1 ref Reference to the System Signal that is supposed to be

**Table A.10: ISignal**

— AUTOSAR CONFIDENTIAL —

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

*Class* **ISignal**

network Representation Props

timeout Substitution Value

62 of 71

transformation

ISignalProps TransformationISignal Props

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

atp.Splitkey=comBasedSignalGroupTransformation,

VFB level and that is supposed to be transmitted in the

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

variationPoint.shortLabel

\* aggr A transformer chain consists of an ordered list of

*Class* **ISignalGroup**

comBased SignalGroup Transformation

systemSignal

transformation

63 of 71

ISignalProps TransformationISignal Props

*Class* **ISignalToIPduMapping**

the ISignal within an ISignalIPdu.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

a COM Signal Group.

*Element*, *[Referrable](#page-66-2)*

atp.recommendedPackage)

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=ISignalGroup

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-62-1"></span>Signal Group is sent in different SignalIPdus to multiple receivers.

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

iSignal [ISignal](#page-60-0) \* ref Reference to a set of ISignals that shall always be kept

Group SystemSignalGroup <sup>1</sup> ref Reference to the SystemSignalGroup that is defined on

<span id="page-62-0"></span>**Table A.11: ISignalGroup**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-60-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

[DataTransformation](#page-59-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

class.

IPdu.

ISignalGroup.

SignalIPdu. If an ISignalToIPduMapping for an ISignal Group is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu

For an ISignalGroup the packingByteOrder is irrelevant

Please note that the way the bytes will be actually sent on the bus does not impact this representation: they will always be seen by the software as a byte array.

If a mapping for the ISignalGroup is defined, this attribute

signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

Note that the exact bit position of the updateIndicationBit Position is linked to the value of the attribute packingByte Order because the method of finding the bit position is different for the values mostSignificantByteFirst and most SignificantByteLast. This means that if the value of packingByteOrder is changed while the value of update IndicationBitPosition remains unchanged the exact bit position of updateIndicationBitPosition within the enclosing ISignalIPdu still undergoes a change. This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the 5

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

a signal within an SignalIPdu. It denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most

and the packingByteOrder shall be ignored.

(see the startPosition attribute description).

and shall be ignored.

significant bit in byte 0 is bit 7.

is irrelevant and shall be ignored.

send triggering of the ISignalIPdu.

irrelevant and shall be ignored.

Integer 0..1 attr The UpdateIndicationBit indicates to the receivers that the

4

Order ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

startPosition Integer 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

5

— AUTOSAR CONFIDENTIAL —

iSignalGroup [ISignalGroup](#page-62-1) 0..1 ref Reference to an ISignalGroup that is mapped into the

*Class* **ISignalToIPduMapping**

packingByte

update IndicationBit Position

64 of 71

4 packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte

4

<span id="page-64-1"></span>**Table A.12: ISignalToIPduMapping**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

SizeProfile String 0..1 attr Specifies the profile which the array will follow in case this

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-64-0"></span>**Table A.13: ImplementationDataType**

5

— AUTOSAR CONFIDENTIAL —

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between Sw

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

ComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via

type.

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

0 is bit 7.

*Class* **ISignalToIPduMapping**

*Class* **ImplementationDataType**

C-code.

(ordered) ImplementationData

TypeElement

*Class* **NvBlockSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

provided and required ports.

dynamicArray

isStructWith Optional Element

subElement

65 of 71

*Element*, *[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

are provided to the application software by the enclosing

atp.Splitkey=shortName, variationPoint.shortLabel

atp.Splitkey=shortName, variationPoint.shortLabel

4

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-2)*, *Sw*

**Tags:**

Block.

**Tags:**

atp.Status=draft

NvBlockSwComponentType.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** isOfType

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-55-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

Descriptor BulkNvDataDescriptor \* aggr This aggregation formally defines the bulk Nv Blocks that

Descriptor NvBlockDescriptor \* aggr Specification of the properties of exactly one NVRAM

<span id="page-65-0"></span>**Table A.14: NvBlockSwComponentType**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

<span id="page-65-1"></span>**Table A.15: PPortPrototype**

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

**Table A.16: PortInterfaceMapping**

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

*Class* **NvBlockSwComponentType**

bulkNvData

nvBlock

provided

66 of 71

*Class* **PPortPrototype**

*ComponentType*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*MultilanguageReferrable*, *[PortPrototype](#page-66-0)*, *[Referrable](#page-66-2)*

Interface PortInterface <sup>1</sup> tref The interface that this port provides.

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

*Attribute Type Mult. Kind Note* – – – – –

range).

*Class PortPrototype* (abstract)

clientServer

delegatedPort

ioHwAbstraction Server Annotation

modePort

nvDataPort

parameterPort

senderReceiver

triggerPort

shortName

67 of 71

Annotation DelegatedPort

Annotation ParameterPort

Annotation SenderReceiver

*Class Referrable* (abstract)

*Base ARObject*

Annotation

Annotation

Annotation

Annotation

IoHwAbstractionServer

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

Annotation ModePortAnnotation \* aggr Annotations on this mode port.

Annotation TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Annotation NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

*Attribute Type Mult. Kind Note*

<span id="page-66-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

needs to be unique within its context and is intended for humans but even more for technical reference.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

composed of several shortNameFragments.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

Annotation ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

<span id="page-66-2"></span>**Table A.17: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-66-1"></span>shortName Identifier <sup>1</sup> attr This specifies an identifying shortName for the object. It

**Table A.18: Referrable**

— AUTOSAR CONFIDENTIAL —

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

Fragment ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Attribute Type Mult. Kind Note*

*Class* **SenderRecArrayElementMapping**

to be specified.

TypeMapping

*Class* **SenderRecRecordElementMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

applicationRecordElement reference shall be used.

composite datatypes can be mapped to SystemSignals.

*Base ARObject*

*Base ARObject*

RecordElement ApplicationRecord Element

Mapping SenderRecComposite

RecordElement ImplementationData

TypeMapping

TypeElement

application

complexType

implementation

68 of 71

Mapping SenderRecComposite

complexType

indexedArray

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

datatypes can be mapped to SystemSignals.

*Attribute Type Mult. Kind Note*

reference to the ImplementationArrayElement shall be used.

*Note* The SenderRecArrayElement may be a primitive one or a composite one. If the element is primitive, it will

Element IndexedArrayElement <sup>1</sup> aggr Reference to an indexed array element in the context of

systemSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.19: SenderRecArrayElementMapping**

*Note* Mapping of a primitive record element to a SystemSignal. If the VariableDataPrototype that is referenced

systemSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.20: SenderRecRecordElementMapping**

— AUTOSAR CONFIDENTIAL —

by SenderReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference application RecordElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the reference implementationRecordElement shall be used. Either the implementationRecordElement or

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the RecordElementMapping element will aggregate the complexTypeMapping element. In that way also the

element.

composite element.

ApplicationRecordElement.

<span id="page-67-1"></span>be mapped to the SystemSignal (multiplicity 1). If the VariableDataPrototype that is referenced by Sender ReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference to the Application ArrayElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the ArrayElementMapping element will aggregate the TypeMapping element. In that way also the composite

Regardless whether composite or primitive array element is mapped the indexed element always needs

0..1 aggr This aggregation will be used if the element is composite.

0..1 ref Reference to an ApplicationRecordElement in the context

0..1 aggr This aggregation will be used if the element is composite.

0..1 ref Reference to an ImplementationRecordElement in the

of the dataElement or in the context of a composite

context of the dataElement or in the context of a

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-67-0"></span>ApplicationArrayElement.

the dataElement or in the context of a composite element.

associated with dataElements of the enclosing Sender

*Class* **SenderReceiverInterface**

invalidation

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-68-0"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-66-2)*

*Note* Mapping of a sender receiver communication data element to a signal.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type SwComponentType <sup>1</sup> tref Type of the instance.

received by connected SW component instances. **Tags:**atp.recommendedPackage=SystemSignals

dataElement [VariableDataPrototype](#page-70-0) 1 iref Reference to the data element.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

— AUTOSAR CONFIDENTIAL —

*Class* **SenderReceiverToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **SwComponentPrototype**

*Class* **SystemSignal**

69 of 71

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-70-0) 1..\* aggr The data elements of this SenderReceiverInterface.

Set MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

systemSignal [SystemSignal](#page-68-1) 1 ref Reference to the system signal used to carry the data

<span id="page-68-2"></span>**Table A.22: SenderReceiverToSignalMapping**

<span id="page-68-1"></span>**Table A.23: SwComponentPrototype**

element.

**Stereotypes:** isOfType

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and

**Table A.21: SenderReceiverInterface**

Policy InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-66-2)*

<span id="page-68-3"></span>ReceiverInterface

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in ISignal

4

<span id="page-69-1"></span>**Table A.24: SystemSignal**

element).

internal state or not.

SWC's original data.

**Stereotypes:** atpVariation

queued processing of Triggers.

(time or angle) driven external trigger.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

0..1 aggr A transformer can be configured with transformer specific

**Tags:**vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

transformer.

Description.

belongs.

dynamicLength Boolean <sup>1</sup> attr The length of dynamic length signals is variable in

physicalProps SwDataDefProps 0..1 aggr Specification of the physical representation.

*Class* **SystemSignal**

*Class* **TransformationTechnology**

hasInternal

needsOriginal

transformation

transformer

70 of 71

Description Transformation

*Class* **Trigger**

Description

context.

<span id="page-69-0"></span>*[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

**Tags:**xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties BufferProperties <sup>1</sup> aggr Aggregation of the mandatory BufferProperties.

State Boolean 0..1 attr This attribute defines whether the Transformer has an

Data Boolean 0..1 attr Specifies whether this transformer gets access to the

Class TransformerClassEnum <sup>1</sup> attr Specifies to which transformer class this transformer

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

**Table A.26: Trigger**

— AUTOSAR CONFIDENTIAL —

<span id="page-69-2"></span>**Table A.25: TransformationTechnology**

version String <sup>1</sup> attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mult. Kind Note*

protocol String <sup>1</sup> attr Specifies the protocol that is implemented by this

*Class* **TriggerInterface**

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **VariableDataPrototype**

executes.

71 of 71

*Referrable*, *[Referrable](#page-66-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-70-1"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* A trigger interface declares a number of triggers that can be sent by an trigger source.

trigger [Trigger](#page-69-2) 1..\* aggr The Trigger of this trigger interface.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-66-2)*

<span id="page-70-2"></span>**Table A.27: TriggerInterface**

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0. The Trigger does not

systemSignal [SystemSignal](#page-68-1) 1 ref This is the SystemSignal taken to transport the Trigger

trigger [Trigger](#page-69-2) 1 iref This represents the Trigger that shall be used to trigger

<span id="page-70-0"></span>**Table A.28: TriggerToSignalMapping**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype

**Table A.29: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

transport any other information than its existence, therefore the limitation in terms of signal length.

over the network.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral