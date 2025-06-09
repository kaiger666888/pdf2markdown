**Document Title** General Specification of

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 658

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 71

Transformers

**Document Change History**

• Editorial changes

• Signatures improved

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

Initial Release

— AUTOSAR CONFIDENTIAL —

events

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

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

2 of 71

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional Specification](#page-13-0) 14

[8 API specification](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[8.1 Imported types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Type definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Function definitions](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 <Mip>\\_<transformerId>](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.2 <Mip>\\_Inv\\_<transformerId>](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [8.3.3 <Mip>\\_Init](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[7.1 Buffer Handling](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Transformer Classes](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Serializer](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Safety](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Security](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.4 Custom](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Error Handling](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 Errors of Serializer Transformers](#page-22-0) . . . . . . . . . . . . . . . . 23 [7.3.2 Errors of Safety Transformers](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [7.3.3 Errors of Security Transformers](#page-24-0) . . . . . . . . . . . . . . . . . 25 [7.3.4 Errors of Custom Transformers](#page-24-1) . . . . . . . . . . . . . . . . . 25 [7.4 Development Errors](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5 Production Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6 Extended Production Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.1 XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-25-3) . . . . . . . . . . . . . 26 [7.7 Error Notification](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code file structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Header file structure](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 71

[8.3.4 <Mip>\\_DeInit](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.5 <Mip>\\_GetVersionInfo](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5 Scheduled functions](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6 Expected interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

[A Referenced Meta Classes](#page-55-0) 56

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

4 of 71

[10.1 How to read this chapter](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2 Containers and configuration parameters](#page-44-2) . . . . . . . . . . . . . . . . . 45 [10.2.1 XfrmGeneral](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 XfrmImplementationMapping](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [10.2.3 XfrmSignal](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.4 XfrmDemEventParameterRefs](#page-53-0) . . . . . . . . . . . . . . . . . 54

<span id="page-4-0"></span>**1 Introduction and functional overview**

like safety or security protection to a serialized stream.

linearize and transform data.

a linear byte array.

5 of 71

Transformer enable AUTOSAR systems to use a data transformation mechanism to

Transformers can be concatenated to transformer chains which are executed by the RTE for intra-ECU and inter-ECU communcation that is configured to be transformed.

A transformer provides well defined function signatures per each communication relation (port based and signal based), which is marked for transformation. The function signature depends on the transmitted data elements (Client/Server operation signature or Sender/Receiver interface signature) only. The output of a transformer will be always

A more powerful system can chain multiple transformers where the input of the first transformer in the chain gets the data from the RTE. Each following transformer uses the output of the preceding transformer as input. All transformers following the first one then have generic signature with just a byte array as IN and OUT parameter. Such an architecture could be used to design systems, where you can flexibly add functionality

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

cluded in the [\[1,](#page-6-2) AUTOSAR glossary].

6 of 71

There are no acronyms and abbreviations relevant to this document that are not in-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

<span id="page-6-5"></span>[4] Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer

AUTOSAR\_SRS\_BSWGeneral

<span id="page-6-7"></span>[6] Software Component Template

<span id="page-6-3"></span>[2] General Specification of Basic Software Modules

<span id="page-6-6"></span>[5] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**References**

<span id="page-6-2"></span>[1] Glossary

7 of 71

<span id="page-6-4"></span>[3] System Template

<span id="page-7-0"></span>**3.2 Related standards and norms**

<span id="page-7-1"></span>**3.3 Related specification**

Not applicable.

Not applicable.

8 of 71

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-8-0"></span>**4 Constraints and assumptions**

Both data transformation and communication itself are very extensive fields and can get quite complex because a lot of use cases and scenarios are theoretically possible. Because these have a big impact on the functionality of transformer (especially in the RTE), this diversity makes it necessary to impose a few restrictions and assumptions

If the transformation targets primarily the serialization of large complex data elements,it is most efficient when the transformation is used for communication over busses with large PDU sizes (e.g. Ethernet). If busses with small PDU size are used (e.g CAN), the byte array produced by the serializer would have to be spanned over multiple PDUs

Subject to transformation are the data elements ([VariableDataPrototype](#page-70-0)s) of ports typed with [SenderReceiverInterface](#page-68-0)s, the operations ([ClientServerOp](#page-57-0)[eration](#page-57-0)s) of ports typed with [ClientServerInterface](#page-56-0)s and non-queued external trigger events of ports typed with [TriggerInterface](#page-70-1)s with [swImplPolicy](#page-69-0) not set

This imposes the majority of restrictions and is therefore the most important contraint! As a consequence of this decision, it is not possible to transform whole PDUs. The reason for this is the fact that inside the RTE (where the transformation happens) there

Nonetheless, it is still possible to aggregate multiple transformed data elements of Sender/Receiver-Communication into one large PDU inside Com (each transformed data element is visible within Com as an [ISignal](#page-60-0)). But in this case, all data elements/ISignals contained in this PDU are transformed independently from each other, each including its own header (if the transformation adds headers). As a consequence of this, it is not possible to transform data structures where the data structure's sub-elements are produced by different data elements of different [PPortPro-](#page-65-0)

The length of the transformer chains is not limited by the solutions chosen within this concept. But to enable a memory efficient configuration and implementation, the maximum length is artificially limited to 255 because current use cases see a maximum

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

exist no PDUs because these are built inside the Com module.

<span id="page-8-1"></span>**4.1 Limitations**

to the transformers.

to queued.

[totype](#page-65-0)s/SWCs.

chain length of 3.

No restrictions.

9 of 71

<span id="page-8-2"></span>**4.2 Applicability to car domains**

which is possible but inefficient.

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>**5.1 File structure**

<span id="page-9-2"></span>**5.1.1 Code file structure**

the specific transformers.

the specific transformers.

10 of 71

<span id="page-9-3"></span>**5.1.2 Header file structure**

There are not dependencies to AUTOSAR SWS modules.

The code file structure of transformers is defined by the [\[2,](#page-6-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

The header file structure of transformers is defined by the [\[2,](#page-6-3) SWS BSW General] as all transformers are BSW modules. Deviations are specified in the SWS documents of

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[\[SWS\\_Xfrm\\_00060\]](#page-27-4)

[\[SWS\\_Xfrm\\_00057\]](#page-41-3) [\[SWS\\_Xfrm\\_00058\]](#page-40-2) [\[SWS\\_Xfrm\\_00059\]](#page-40-3)

[\[SWS\\_Xfrm\\_00057\]](#page-41-3) [\[SWS\\_Xfrm\\_00058\]](#page-40-2) [\[SWS\\_Xfrm\\_00059\]](#page-40-3)

[\[SWS\\_Xfrm\\_00060\]](#page-27-4)

[\[SWS\\_Xfrm\\_00070\]](#page-25-5) [\[SWS\\_Xfrm\\_00071\]](#page-26-1)

[\[SWS\\_Xfrm\\_00070\]](#page-25-5) [\[SWS\\_Xfrm\\_00071\]](#page-26-1)

[\[SWS\\_Xfrm\\_00017\]](#page-19-2) [\[SWS\\_Xfrm\\_00018\]](#page-19-3) [\[SWS\\_Xfrm\\_00019\]](#page-20-2) [\[SWS\\_Xfrm\\_00020\]](#page-20-3) [\[SWS\\_Xfrm\\_00021\]](#page-20-4) [\[SWS\\_Xfrm\\_00022\]](#page-20-5) [\[SWS\\_Xfrm\\_00023\]](#page-20-6) [\[SWS\\_Xfrm\\_00024\]](#page-20-7) [\[SWS\\_Xfrm\\_00025\]](#page-20-8) [\[SWS\\_Xfrm\\_00048\]](#page-20-9)

[\[SWS\\_Xfrm\\_CONSTR\\_09094\]](#page-49-0) [\[SWS\\_Xfrm\\_CONSTR\\_09095\]](#page-50-0) [\[SWS\\_Xfrm\\_CONSTR\\_09096\]](#page-50-1)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-10-8"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-10-4"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-10-1"></span>**[SRS\_Xfrm\_00001]** A transformer shall work on data

the API

<span id="page-10-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-10-3"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

given by the Rte

<span id="page-10-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

ment.

11 of 71

The following table references the SRS requirements which are fulfilled by this docu-

**Feature Description Satisfied by**

post-build configuration

<span id="page-10-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Xfrm\\_00061\]](#page-25-4)

function to read out the version information of a dedicated module

production errors and extended

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Modules shall apply a naming rule for enabling/disabling the existence of

[\[SWS\\_Xfrm\\_00034\]](#page-27-5) [\[SWS\\_Xfrm\\_00036\]](#page-29-1) [\[SWS\\_Xfrm\\_00037\]](#page-29-2) [\[SWS\\_Xfrm\\_00038\]](#page-30-0) [\[SWS\\_Xfrm\\_00039\]](#page-31-0) [\[SWS\\_Xfrm\\_00040\]](#page-32-0) [\[SWS\\_Xfrm\\_00041\]](#page-34-0) [\[SWS\\_Xfrm\\_00042\]](#page-35-1) [\[SWS\\_Xfrm\\_00043\]](#page-35-2) [\[SWS\\_Xfrm\\_00044\]](#page-36-0) [\[SWS\\_Xfrm\\_00045\]](#page-37-0) [\[SWS\\_Xfrm\\_00046\]](#page-38-0) [\[SWS\\_Xfrm\\_00047\]](#page-39-0) [\[SWS\\_Xfrm\\_00052\]](#page-34-1) [\[SWS\\_Xfrm\\_00053\]](#page-39-1) [\[SWS\\_Xfrm\\_00062\]](#page-27-6) [\[SWS\\_Xfrm\\_00100\]](#page-31-1) [\[SWS\\_Xfrm\\_00102\]](#page-31-2) [\[SWS\\_Xfrm\\_00103\]](#page-32-1) [\[SWS\\_Xfrm\\_00104\]](#page-37-1) [\[SWS\\_Xfrm\\_00105\]](#page-38-1) [\[SWS\\_Xfrm\\_00106\]](#page-30-1) [\[SWS\\_Xfrm\\_00107\]](#page-36-1)

[\[SWS\\_Xfrm\\_00010\]](#page-18-1) [\[SWS\\_Xfrm\\_00011\]](#page-18-2) [\[SWS\\_Xfrm\\_00012\]](#page-18-3) [\[SWS\\_Xfrm\\_00013\]](#page-19-4) [\[SWS\\_Xfrm\\_00014\]](#page-19-5)

[\[SWS\\_Xfrm\\_00026\]](#page-21-2) [\[SWS\\_Xfrm\\_00027\]](#page-21-3) [\[SWS\\_Xfrm\\_00028\]](#page-21-4) [\[SWS\\_Xfrm\\_00029\]](#page-21-5) [\[SWS\\_Xfrm\\_00030\]](#page-21-6) [\[SWS\\_Xfrm\\_00051\]](#page-21-7)

[\[SWS\\_Xfrm\\_00008\]](#page-16-0) [\[SWS\\_Xfrm\\_00049\]](#page-16-1) [\[SWS\\_Xfrm\\_00108\]](#page-16-2)

[\[SWS\\_Xfrm\\_00001\]](#page-13-1) [\[SWS\\_Xfrm\\_00009\]](#page-16-3) [\[SWS\\_Xfrm\\_00054\]](#page-17-0) [\[SWS\\_Xfrm\\_00055\]](#page-17-1) [\[SWS\\_Xfrm\\_00056\]](#page-34-2) [\[SWS\\_Xfrm\\_00101\]](#page-17-2)

[\[SWS\\_Xfrm\\_00048\]](#page-20-9)

[\[SWS\\_Xfrm\\_00002\]](#page-15-0) [\[SWS\\_Xfrm\\_00003\]](#page-16-4) [\[SWS\\_Xfrm\\_00004\]](#page-16-5) [\[SWS\\_Xfrm\\_00005\]](#page-16-6) [\[SWS\\_Xfrm\\_00006\]](#page-16-7) [\[SWS\\_Xfrm\\_00007\]](#page-16-8)

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-11-6"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-11-3"></span>**[SRS\_Xfrm\_00003]** A Transformer shall support in-place

<span id="page-11-5"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-11-2"></span>**[SRS\_Xfrm\_00005]** A transformer shall be able to deal

<span id="page-11-0"></span>**[SRS\_Xfrm\_00006]** A Transformer shall support

<span id="page-11-4"></span>**[SRS\_Xfrm\_00007]** A deserializer transformer shall

12 of 71

<span id="page-11-1"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

with more data than expected

concurrent execution

support extraction of data

— AUTOSAR CONFIDENTIAL —

and copy buffering

[\[SWS\\_Xfrm\\_00029\]](#page-21-5) [\[SWS\\_Xfrm\\_00030\]](#page-21-6) [\[SWS\\_Xfrm\\_00031\]](#page-22-2) [\[SWS\\_Xfrm\\_00032\]](#page-22-3) [\[SWS\\_Xfrm\\_00033\]](#page-24-2) [\[SWS\\_Xfrm\\_00050\]](#page-24-3)

[\[SWS\\_Xfrm\\_00030\]](#page-21-6)

<span id="page-12-0"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall provide

<span id="page-12-1"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

13 of 71

a fixed set of abstract errors

specific transformer class

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-13-0"></span>**7 Functional Specification**

<span id="page-13-1"></span>can work as well stateless.

255 transformers.

14 of 71

the RTE needs the service which a transformer provides.

A transformers takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the Communication Service Cluster which provides communication services to the RTE. The transformers are executed by the RTE when

A transformer is no library because transformers can hold an internal state but they

**[SWS\_Xfrm\_00001]** d Transformers shall be stateful only, if the dedicated transformer

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, intra-ECU and inter-ECU communcation is transformed if configured accordingly. This configuration is done in the [\[3,](#page-6-4) System Template]. The maximum length of a transformer chain is limited to

The order of transformers configured in the [\[3,](#page-6-4) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

functionality requires maintaining a transformer state. c*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

Please note that stateful transformers cannot be used like a library.

An example of inter-ECU data transformation is shown in Figure [7.1.](#page-14-0)

<span id="page-14-0"></span>**Figure 7.1: Transformer Example for Inter-ECU Communication**

In this example, a SWC sends complex data which are transformed using a transformer chains with two transformers. Transformer 1 serializes the data and Transformer 2 simply transforms them. On the receiver side, the same transformer chain is executed in reverse order with the respective retransformers. From the SWC's point of view it is totally transparent for them which transformer are used or whether transformers are

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Retransformer 1

ECU 1 Sending Application ECU 2 SWC

Transformer 1

used at all.

15 of 71

RTE

Transformer 2 Retransformer 2

**Com**

AUTOSAR CP Release 4.4.0

Receiving Application SWC

RTE

**Com**

A further example of data transformation is shown in Figure [7.2.](#page-15-1) Here the use-case of intra-ECU data transformation is addressed.

> **Appl-SW-C::<Fid>** (Appl.-Comp-Type)

**NVRAM-SW-C::NV** (Appl-Comp-Type)

Block

- data VariableDataPrototype

S/R-Interface

PR-Port

**Note:**

<span id="page-15-0"></span>data.

16 of 71

PR-Port

Parameter/NVRAM

*DCM and NVdata*

*Sketch of SWC modelling*

**- AUTOSAR Confidential -**

data structures between the [NvBlockSwComponentType](#page-65-1) and the DCM.

that, the serialized (on-wire) format has to be fixed.

<span id="page-15-1"></span>DataPrototypeMapping

**Figure 7.2: Transformer Example for Intra-ECU Communication**

The shown intra-ECU transformer is used for converting different representations of

In general transformers have to specify their output format to enable remote ECUs or hardware-dependent BSW modules to correctly work with the transformed data. For

Please be aware that AUTOSAR currently doesn't specify any transformer which only serializes the payload and adds no header in front. The SOME/IP Transformer can serialize all kinds of data but it always adds a partial SOME/IP header in front of the

— AUTOSAR CONFIDENTIAL —

**Transformer**

**Transformer** PR-Port PR-Port

Descriptor Job finished feedback Trigger

AUTOSAR CP Release 4.4.0

**DCM-SW-C::DCM** (ServiceCompType)

S/R-Interface

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

-uint8-array

**[SWS\_Xfrm\_00002]** d A transformer shall consider that the target ECU might have a different architecture than the sender ECU (e.g. 8/16/32bit, little/big endian, etc.) so

<span id="page-16-4"></span>**[SWS\_Xfrm\_00003]** d A transformer shall clearly define endianness of multi-byte

<span id="page-16-5"></span>**[SWS\_Xfrm\_00004]** d A transformer shall clearly define the ordering of the contained

**[SWS\_Xfrm\_00005]** d A transformer shall clearly define the data semantics. c *[\(SRS\\_Xfrm\\_00008\)](#page-11-1)* (i.e. representation of data values, e.g. two's complement for

**[SWS\_Xfrm\_00006]** d A transformer shall clearly define the source (=target) data type

<span id="page-16-8"></span>**[SWS\_Xfrm\_00007]** d A transformer shall clearly define the padding of data. c

All of this information is available statically during RTE generation and can therefore

A transformer gets its input data via a pointer which destination can vary in length. Therefore, an implementation of a transformer has to cope with input data which are

<span id="page-16-0"></span>**[SWS\_Xfrm\_00008]** d The way to deal with unexpected data shall be specified by the transformer specific SWS. In general the transformer shall discard the unexpected data

This also includes the configurability of the [PortInterfaceMapping](#page-65-3) where it can be

**[SWS\_Xfrm\_00049]** d An implementation of a transformer shall be able to cope with NULL\_PTR as input data. The detailed behavior shall be specified in the specific trans-

**[SWS\_Xfrm\_00108]** d A transformer which is called with NULL\_PTR as input data shall

**[SWS\_Xfrm\_00009]** d A transformer shall be implemented re-entrant because there exist valid configurations which can lead to a concurrent execution of a transformer. c

This is independent whether the transformer keeps internal state or not. An explicit

It is possible to configure for a transformer (which is not the first in the the transformer chain of the sending side) to have access to the original data sent by the SWC. This is only supported for the non-first transformers on the sending/calling side (down from

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

synchronization mechanisms inside the transformer might be necessary.

of the data represented by the byte array if it is a serializer. c*[\(SRS\\_Xfrm\\_00008\)](#page-11-1)*

This is determined by the connected [PortPrototype](#page-65-2)/[SystemSignal](#page-68-1).

<span id="page-16-6"></span>data elements in the complex data if it is a serializer. c*[\(SRS\\_Xfrm\\_00008\)](#page-11-1)*

the on-wire format shall be fixed. c*[\(SRS\\_Xfrm\\_00008\)](#page-11-1)*

<span id="page-16-7"></span>signed integers, character encoding for textual data, etc.)

be "hardcoded" in the transformer implementation.

<span id="page-16-3"></span>not change the output buffer. c*[\(SRS\\_Xfrm\\_00005\)](#page-11-2)*

but shall tolerate the expected fraction. c*[\(SRS\\_Xfrm\\_00005\)](#page-11-2)*

<span id="page-16-1"></span>configured that a sender sends more data than the client receives.

words. c*[\(SRS\\_Xfrm\\_00008\)](#page-11-1)*

*[\(SRS\\_Xfrm\\_00008\)](#page-11-1)*

longer than expected.

*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

17 of 71

<span id="page-16-2"></span>former SWS. c*[\(SRS\\_Xfrm\\_00005\)](#page-11-2)*

SWC to Rte), not for those on the receiving/called side (up from Rte to SWC). This configuration can be set in the [\[3,](#page-6-4) System Template]. The RTE ensures that the original data (which still are placed in the context of the SWC) are not modified by the SWC

**[SWS\_Xfrm\_00054]** d If a [VariableDataPrototype](#page-70-0) is mapped to multiple [ISig](#page-60-0)[nal](#page-60-0)s which referr to [DataTransformation](#page-58-0)s and if those [DataTransformation](#page-58-0)s referr to the same [TransformationTechnology](#page-69-1)s at the beginning of their list of ordered references transformer and no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) is specified for that [TransformationTechnology](#page-69-1) and no ComBased-Transformer is included in the transformer chains, the execution should be optimzed.

As optimization those first transformers should be executed only once and the result should be taken as input for the further transformers for those [ISignal](#page-60-0)s. c

<span id="page-17-2"></span>**[SWS\_Xfrm\_00101]** d If a [Trigger](#page-69-2) is mapped to multiple [ISignal](#page-60-0)s which refer to [DataTransformation](#page-58-0)s and if those [DataTransformation](#page-58-0)s refer to the same [TransformationTechnology](#page-69-1)s at the beginning of the ordered [transformer-](#page-58-1)[Chain](#page-58-1) and no [XfrmVariableDataPrototypeInstanceRef](#page-49-1) is specified for that [TransformationTechnology](#page-69-1) and no ComBasedTransformer is included in the

If multiple transformer chains in case of a signal fanout in RTE have the same set of transformers at the beginning of the transformer chain, it is possible to optimize and execute those transformers only once for all transformer chains together. The result can be shared between all transformer chains. This is only possible if no ComBased-

**[SWS\_Xfrm\_00055]** d If the transformer execution is optimized, the [XfrmImplemen](#page-47-1)[tationMapping](#page-47-1) shall map all transformers which execution can be optimized to the

If the transformer execution is optimized, the name pattern of the transformer function cannot fulfill the requirements on the name pattern anymore because the same function

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

transformer chains, the execution should be optimized. c*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

<span id="page-17-0"></span>until the end of the transformer chain.

*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

<span id="page-17-1"></span>Transformer is involved.

18 of 71

same [BswModuleEntry](#page-55-1). c*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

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

<span id="page-18-1"></span>**[SWS\_Xfrm\_00010]** d A transformer which uses in-place buffering shall use the input buffer also as output buffer. (See [\[SWS\\_Xfrm\\_00040\]](#page-32-0) and [\[SWS\\_Xfrm\\_00045\]](#page-37-0)) c

**[SWS\_Xfrm\_00011]** d A transformer which uses out-of-place buffering shall work with two buffers: One for the input to the transformer and one for its output. c

<span id="page-18-3"></span>**[SWS\_Xfrm\_00012]** d A transformer which uses out-of-place buffering shall not alter

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-18-2"></span>In this case, the transformation function takes just one buffer pointer argument

the [\[3,](#page-6-4) System Template] and influences the transformer's interface.

the data of the input buffer. c*[\(SRS\\_Xfrm\\_00003\)](#page-11-3)*

Sending Application SWC

Transformer 1

Transformer 2 Transformer 3

ISignal1

<span id="page-18-0"></span>**7.1 Buffer Handling**

*[\(SRS\\_Xfrm\\_00003\)](#page-11-3)*

*[\(SRS\\_Xfrm\\_00003\)](#page-11-3)*

19 of 71

Receiving Application SWC

Transformer 6

Transformer 5

ISignal2

Transformer 4

Transformer 1

AUTOSAR CP Release 4.4.0

Transformer 1

Transformer 2 Transformer 3

The Rte allocates the buffers that are used by the transformers. It calculates the needed buffer size which is needed in worst case for the output. Details for buffer

Depending on the specific place of a transformer inside the transformer chain, not all transformers are able to use in-place buffering because a transformer is not allowed modify the original data in the context of the SWC. Also the last transformer on the receiving side cannot use in-place as it has to write its result directly into the buffer of

**[SWS\_Xfrm\_00013]** d The first transformer in the chain on the sending side shall use

<span id="page-19-5"></span>**[SWS\_Xfrm\_00014]** d The last transformer in the chain on the receiving side shall use

Different kinds of transformers exist which fulfill totally different functionality. Hence the

A transformer class shall contain all transformers which provide similar functionality. At most one transformer of each transformer class shall be allowed per transformer chain.

Further transformer classes might be specified in future AUTOSAR releases.

A serializer transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) or no data (Trigger communication) from the RTE and provides the resulting byte array as an [ISignal](#page-60-0) or part of [IPdu](#page-59-0),

**[SWS\_Xfrm\_00017]** d A serializer shall take data elements (complex or atomic) and

<span id="page-19-3"></span>**[SWS\_Xfrm\_00018]** d The serialization algorithm shall be defined for all possible com-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

serialize them into a linear representation (byte array). c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

computation are given in [SWS\_Rte\_03867].

out-of-place buffering. c*[\(SRS\\_Xfrm\\_00003\)](#page-11-3)*

out-of-place buffering. c*[\(SRS\\_Xfrm\\_00003\)](#page-11-3)*

transformers are categorized into classes.

Currently, the following transformer classes are defined:

<span id="page-19-2"></span>which is finally transmitted to the receiver by the COM stack.

plex data input. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

<span id="page-19-0"></span>**7.2 Transformer Classes**

• Serializer

• Safety

• Security

• Custom

<span id="page-19-1"></span>**7.2.1 Serializer**

20 of 71

<span id="page-19-4"></span>the SWC.

So called "old-world" variable-size array data types are not supported by serializer transformers, only "new-world" variable-size array data types can be transformed. For details, refer to [constr\_1387] ([\[3,](#page-6-4) System Template]), [TPS\_SWCT\_01644],

**[SWS\_Xfrm\_00048]** d A deserializer transformer (serializer transformer on receiver side) shall be able to return all or a subset of the deserialized data to the RTE. c

The [\[4,](#page-6-5) SOME/IP Transformer] is a serializer transformer standardized by AUTOSAR.

A safety transformer protects the communication against unintentional modifications to

**[SWS\_Xfrm\_00019]** d A safety transformer shall protect the inter-ECU communication

<span id="page-20-3"></span>**[SWS\_Xfrm\_00020]** d A safety transformer shall ensure the correct order of data trans-

<span id="page-20-4"></span>**[SWS\_Xfrm\_00021]** d A safety transformer shall ensure the correct content of data

This could be done for example by adding sequence counters and checksums which

A security transformer protects the communication against intentional modifications to

**[SWS\_Xfrm\_00022]** d A security transformer shall protect the inter-ECU communica-

**[SWS\_Xfrm\_00023]** d A security transformer shall ensure the authenticity of data

**[SWS\_Xfrm\_00024]** d A security transformer shall ensure the integrity of data trans-

<span id="page-20-8"></span>**[SWS\_Xfrm\_00025]** d A security transformer shall ensure the freshness of data trans-

This could be done for example by adding sequence counters and checksums which

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-20-9"></span>[TPS\_SWCT\_01645], [TPS\_SWCT\_01642] and [TPS\_SWCT\_01643].

*[\(SRS\\_Xfrm\\_00001,](#page-10-1) [SRS\\_Xfrm\\_00007\)](#page-11-4)*

<span id="page-20-2"></span>ensure a safe data transmission.

missions. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

fulfill the safety requirements.

<span id="page-20-1"></span>**7.2.3 Security**

transmissions. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

<span id="page-20-5"></span>ensure security of the bus communication.

<span id="page-20-7"></span>transmissions. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

missions. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

missions. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

fulfill the security requirements.

21 of 71

<span id="page-20-6"></span>tion of security related SWCs. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

of safety related SWCs. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

<span id="page-20-0"></span>**7.2.2 Safety**

Custom transformers are not specified by AUTOSAR but can be specified by any party in the development workflow to implement a transformer which is not standardized.

The transformers return errors to the RTE which coordinates the further execution and

**[SWS\_Xfrm\_00026]** d Transformers shall return errors to the RTE as return codes. c

The RTE decides on the return codes whether to continue the execution of the trans-

There exist two different kinds of transformer errors: Soft Errors and Hard Errors. If a transformer returns a soft error, the Rte continues with the execution of the transformer chain. If a transformer returns a hard error,the Rte aborts the execution of the transformer chain because the error was so severe that there are no meaningful data for the

<span id="page-21-3"></span>**[SWS\_Xfrm\_00027]** d If a transformer cannot generate a valid output, it shall return a

<span id="page-21-7"></span>**[SWS\_Xfrm\_00051]** d If a transformer returns a hard error, it shall leave the output

<span id="page-21-4"></span>**[SWS\_Xfrm\_00028]** d If a transformer produces an output but wants to signal warning

**[SWS\_Xfrm\_00029]** d Each transformer class shall have its own set of abstract errors.

<span id="page-21-6"></span>**[SWS\_Xfrm\_00030]** d Each transformer shall return only errors which are a subset of the errors defined for the transformer's transformer class. c*[\(SRS\\_Xfrm\\_00004,](#page-11-5)*

The consequences of the error handling specified here are that soft errors in early

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Custom transformers can be implemented as CDDs.

<span id="page-21-0"></span>**7.2.4 Custom**

<span id="page-21-1"></span>**7.3 Error Handling**

*[\(SRS\\_Xfrm\\_00004\)](#page-11-5)*

former chain or abort.

next transformer in the chain.

• 0x00: Success

The value range of errors is divided:

• 0x01 - 0x7F: Soft Errors

• 0x80 - 0xFF: Hard Errors

hard error. c*[\(SRS\\_Xfrm\\_00004\)](#page-11-5)*

buffer unchanged c*[\(SRS\\_Xfrm\\_00004\)](#page-11-5)*

c*[\(SRS\\_Xfrm\\_00004,](#page-11-5) [SRS\\_Xfrm\\_00010\)](#page-12-0)*

*[SRS\\_Xfrm\\_00010,](#page-12-0) [SRS\\_Xfrm\\_00011\)](#page-12-1)*

Note:

22 of 71

to the SWC, it shall return a soft error. c*[\(SRS\\_Xfrm\\_00004\)](#page-11-5)*

<span id="page-21-5"></span>For each transformer class, a fixed error set is defined.

<span id="page-21-2"></span>the notifications of errors up to the SWC.

stages of a transformer chain (in execution order) might be masked by consecutive

In case the E2E transformer detects a corrupted (Wrong CRC) or masqueraded (wrong ID/CRC) message, it throws a soft error, while it is highly likely that the SomeIpXf will override this with a hard error if the message cannot be deserialized. So, a state transition of the E2E state machine might be masked by hard error of deserialization transformer. However, state machine state will stay INVALID as long as messages are invalid, so the INVALID state will be seen by the application once the deserializer is

In such cases, applications that want to rely on the state of E2E transformer state machine only, need to evaluate the hard errors of the deserializer properly in the appli-

<span id="page-22-2"></span>**[SWS\_Xfrm\_00031]** d A serializer transformer shall return one of the errors shown in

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

<span id="page-22-3"></span>**[SWS\_Xfrm\_00032]** d A safety transformer shall return one of the errors shown in

— AUTOSAR CONFIDENTIAL —

**Code**

0x86

E\_OK 0x00 - Serialization was successful.

hard errors in a later transformer of the chain.

able to deserialize a message.

Table [7.1.](#page-22-4) c*[\(SRS\\_Xfrm\\_00010\)](#page-12-0)*

<span id="page-22-4"></span>**Error Name Error**

*Reserved* 0x82 -

<span id="page-22-1"></span>**7.3.2 Errors of Safety Transformers**

Table [7.2.](#page-23-0) c*[\(SRS\\_Xfrm\\_00010\)](#page-12-0)*

E\_SER\_WRONG\_ PROTOCOL\_VERSION

E\_SER\_WRONG\_ INTERFACE\_VERSION

E\_SER\_WRONG\_ MESSAGE\_TYPE

MESSAGE

23 of 71

E\_SER\_MALFORMED\_

<span id="page-22-0"></span>**7.3.1 Errors of Serializer Transformers**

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

<span id="page-23-0"></span>**Error Name Error**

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

24 of 71

E\_OK 0x00 - The communication is safe.

**Error Type**

AUTOSAR CP Release 4.4.0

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

<span id="page-24-0"></span>**7.3.3 Errors of Security Transformers**

<span id="page-24-4"></span>**Error Name Error**

<span id="page-24-1"></span>**7.3.4 Errors of Custom Transformers**

<span id="page-24-5"></span>**Error Name Error**

Table [7.3.](#page-24-4) c*[\(SRS\\_Xfrm\\_00010\)](#page-12-0)*

Note:

Library.

25 of 71

**Code**

E\_SAFETY\_SOFT\_RUNTIMEERROR 0x77 Soft A runtime error occured, safety prop-

E\_SAFETY\_HARD\_RUNTIMEERROR 0xFF Hard A runtime error occured, safety proper-

**Table 7.2: Errors of safety transformers**

The values 0x04, 0x24, 0x34 and 0x44 are already reserved due to internal use of E2E

<span id="page-24-2"></span>**[SWS\_Xfrm\_00033]** d A security transformer shall return one of the errors shown in

E\_SEC\_NOT\_AUTH 0x01 Soft The data was not authenticated correctly.

<span id="page-24-3"></span>**[SWS\_Xfrm\_00050]** d A custom transformer shall return one of the custom errors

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

specified for the custom transformer. See Table [7.4.](#page-24-5) c*[\(SRS\\_Xfrm\\_00010\)](#page-12-0)*

**Code**

0x01 - 0x7F

0x80 - 0xFF

E\_OK 0x00 - No error occured.

E\_OK 0x00 - The communication is secure.

**Error Type**

AUTOSAR CP Release 4.4.0

erties could not be checked (state or status cannot be determined) but nonprotected output data could be pro-

ties could not be checked and **no** output

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

<span id="page-25-4"></span>**[SWS\_Xfrm\_00061]** d A transformer shall support the Development Errors shown in

<span id="page-25-6"></span>**Type of error Related error code Value**

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

**Table 7.5: Development Errors of transformers**

where MIP is the Module Implementation Prefix of the transformer as defined in

This chapter list and specifies the Extended Production Errors for transformers.

<span id="page-25-5"></span>**[SWS\_Xfrm\_00070]** d A transformer shall support the Extended Production Errors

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

<span id="page-25-0"></span>**7.4 Development Errors**

Table [7.5.](#page-25-6) c*[\(SRS\\_BSW\\_00337\)](#page-10-2)*

or after a call to DeInit

<span id="page-25-1"></span>**7.5 Production Errors**

selected

*Short Description:*

26 of 71

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init

Error code if an invalid configuration set was

[SWS\_BSW\_00102] totally written in uppercase.

No production errors are specified for transformers.

<span id="page-25-2"></span>**7.6 Extended Production Errors**

<span id="page-25-3"></span>**7.6.1 XFRM\_E\_MALFORMED\_MESSAGE**

shown in Table [7.6.](#page-25-7) c*[\(SRS\\_BSW\\_00466,](#page-10-3) [SRS\\_BSW\\_00469\)](#page-10-4)*

<span id="page-25-7"></span>*Error Name:* XFRM\_E\_MALFORMED\_MESSAGE

malformed.

*Secondary Parameters:*

*Monitor Frequency:*

27 of 71

*Time Required:* N/A

<span id="page-26-0"></span>**7.7 Error Notification**

Defined in [\[2,](#page-6-3) SWS BSW General].

N/A

On every execution of transformer.

**Table 7.6: Extended Production Errors of transformers**

<span id="page-26-1"></span>**[SWS\_Xfrm\_00071]** d The Extended Production Error XFRM\_E\_MALFORMED\_MESSAGE shall exist for every transformer which has

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-53-1) set. c*[\(SRS\\_BSW\\_00466,](#page-10-3) [SRS\\_BSW\\_00469\)](#page-10-4)*

–

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-27-5"></span>**[SWS\_Xfrm\_00034]** d A transformer shall use the [ImplementationDataType](#page-64-0)s defined by RTE in the transformer's Module Interlink Types Header file. c

specific

**Table 8.1: <Mip>\_ConfigType**

This section defines the generic interfaces of all transformers. These are detailed by

**[SWS\_Xfrm\_00062]** d The name pattern transformerId should be used for the APIs which belong to the [BswModuleEntry](#page-55-1) referenced from a [XfrmImplementa-](#page-47-1)

• Com\_<ComSignalName> if no [XfrmVariableDataPrototypeInstanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and [XfrmISignalRef](#page-52-0) is used in

• Com\_<ComSignalGroupName> if no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and [XfrmISignal-](#page-52-1)[GroupRef](#page-52-1) is used in [XfrmSignal](#page-51-1) and the data are sent/received using Com

— AUTOSAR CONFIDENTIAL —

[XfrmSignal](#page-51-1) and the data are sent/received using Com module.

*Description:* This is the type of the data structure containing the initialization data for the

Module Interlink Types Header file, see [SWS\_Rte\_07503].

*Element:* implementation

<span id="page-27-6"></span>the specifications of the specific transformer modules.

<span id="page-27-0"></span>**8 API specification**

<span id="page-27-1"></span>**8.1 Imported types**

<span id="page-27-2"></span>**8.2 Type definitions**

*Type:* Structure

*Name:* <Mip>\_ConfigType

transformer.

c*[\(SRS\\_BSW\\_00404,](#page-10-5) [SRS\\_BSW\\_00441\)](#page-10-6)*

<span id="page-27-3"></span>**8.3 Function definitions**

<Mip>.h

<span id="page-27-4"></span>**[SWS\_Xfrm\_00060]** d

*Available via:*

[tionMapping](#page-47-1):

module.

28 of 71

*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

• LdCom\_<LdComIpduName> if no [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) exists in the [XfrmImplementationMapping](#page-47-1) and the data

• <ComponentName>\_<p>\_<o> if [XfrmVariableDataPrototypeIn-](#page-49-1)

• <ComponentName> is the [shortName](#page-66-0) of the [SwComponentPrototype](#page-68-2) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-49-1).

• <p> is the [shortName](#page-66-0) of the [PortPrototype](#page-65-2) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-49-1). (This is comparable to p used

• <o> is the [shortName](#page-66-0) of the [VariableDataPrototype](#page-70-0) referenced by [Xfrm-](#page-49-1)[VariableDataPrototypeInstanceRef](#page-49-1). (This is comparable to o used in the

• <ComSignalName> is the [shortName](#page-66-0) of ComSignal which references the [ISignal](#page-60-0) (using ComSystemTemplateSystemSignalRef that references [ISignalToIPduMapping](#page-63-0) which references the [ISignal](#page-60-0)) that references the

• <ComSignalGroupName> is the [shortName](#page-66-0) of ComSignalGroup which references the [ISignalGroup](#page-62-0) (using ComSystemTemplateSystemSignal-GroupRef that references [ISignalToIPduMapping](#page-63-0) which references the

• <LdComIpduName> is the [shortName](#page-66-0) of LdComIPdu which references the [ISignal](#page-60-0) (using LdComSystemTemplateSignalRef that references [ISignalToIPduMapping](#page-63-0) which references the [ISignal](#page-60-0)) that references the

The name pattern for transformerId is not necessary from the technical point of view to get the transformer working but defines a reliable pattern which simplifies the

The signature of the transformer function also depends on the configuration parameter [XfrmVariableDataPrototypeInstanceRef](#page-49-1). If this parameter is used, the SWC,

This also leads to the generation of multiple transformer functions for one [XfrmSignal](#page-51-1) if the same [ISignal](#page-60-0) or [ISignalGroup](#page-62-0) is referenced by several [XfrmImplementa-](#page-47-1)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[ISignalGroup](#page-62-0)) that references the [DataTransformation](#page-58-0).

port and data element influence the name of the transformer signature.

are sent/received using LdCom module.

[stanceRef](#page-49-1) exists.

in the RTE APIs.)

[DataTransformation](#page-58-0).

[DataTransformation](#page-58-0).

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

understandability.

[tionMapping](#page-47-1)s.

29 of 71

RTE APIs.)

where

<span id="page-29-0"></span>**8.3.1 <Mip>\_<transformerId>**

*Service name:* <Mip>\_<transformerId>

)

*Syntax:* uint8 <Mip>\_<transformerId>( uint8\* buffer,

allocation.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

uint32\* bufferLength, <paramtype> dataElement

**Parameters (in):** dataElement Data element which shall be transformed

**Return value:** uint8 0x00 (E\_OK): Transformation successful

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

bufferLength Used length of the buffer

*Description:* This function is the interface of the first transformer in a transformer chain of Sender/Receiver communication.

**Table 8.2: Xfrm\_transformerId1**

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-6-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[2,](#page-6-3) SWS BSW General] (see

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00036\]](#page-29-1) exists on the sender side for each trans-

**[SWS\_Xfrm\_00037]** d The function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-29-1) shall exist for the first reference in the list of ordered references

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-29-2"></span>formed Sender/Receiver communication which uses transformation.

data has to be stored by the transformer

0x01 - 0xff: Specific errors

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

<span id="page-29-1"></span>**[SWS\_Xfrm\_00036]** d

*Service ID[hex]:* 0x03

**Parameters (inout):** None

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

where

30 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [SenderReceiverToSignalMapping](#page-68-3), a [SenderRecRecordElementMapping](#page-67-0)

<span id="page-30-1"></span>**[SWS\_Xfrm\_00106]** d The function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00036\]](#page-29-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [DataPrototypeMapping](#page-57-1) in the role

const Rte\_Cs\_TransactionHandleType\* TransactionHan-

or a [SenderRecArrayElementMapping](#page-66-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

firstToSecondDataTransformation. c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

<span id="page-30-0"></span>**[SWS\_Xfrm\_00038]** d

*Service ID[hex]:* 0x03

**Parameters (inout):** None

31 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* <Mip>\_<transformerId>

dle,

)

*Syntax:* uint8 <Mip>\_<transformerId>(

uint8\* buffer,

uint32\* bufferLength,

... ...

[Std\_ReturnType returnValue,] [<paramtype> data\_1,] ... [<paramtype> data\_n]

**Parameters (in):** TransactionHandle Transaction handle according to [SWS\_Rte\_08732]

(clientId and

multiple requests.

sponding interface)

sponding interface)

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

— AUTOSAR CONFIDENTIAL —

bufferLength Used length of the buffer

**Return value:** uint8 0x00 (E\_OK): Transformation successful

returnValue Return value of the server runnable which needs to

least one PossibleError defined. data\_1 Client/Server operation argument which shall be

data\_n Client/Server operation argument which shall be

0x01 - 0xff: Specific errors

sequenceCounter) needed to differentiate between

be transformed on server side for transmission to the calling client. This argument is only available for serializers of the response of a Client/Server communication and if the ClientServerOperation has at

transformed (in the same order as in the corre-

transformed (in the same order as in the corre-

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

data has to be stored by the transformer

*Description:* This function is the interface of the first transformer in a transformer

**Table 8.3: Xfrm\_transformerId2**

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-6-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[2,](#page-6-3) SWS BSW General] (see

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

Please note that both the IN and IN/OUT arguments of the [ClientServerOpera](#page-57-0)[tion](#page-57-0) which are transformed are IN arguments from the transformer's point of view

**[SWS\_Xfrm\_00100]** d If the value of the returnValue parameter is inside the range of hard errors (0x80-0xFF), the implementation of [\[SWS\\_Xfrm\\_00038\]](#page-30-0) shall ignore the values of the [ClientServerOperation](#page-57-0)'s arguments data\_1, ..., data\_n as they

<span id="page-31-0"></span>**[SWS\_Xfrm\_00039]** d The function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00038\]](#page-30-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [ClientServerToSignalMapping](#page-57-2) in the [callSignal](#page-57-3) or [returnSignal](#page-57-4). c

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

containing the transformed data.

allocation.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

<span id="page-31-1"></span>because both are only read by the transformer and not written.

are not filled with meaningful values. c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

32 of 71

<span id="page-31-2"></span>**[SWS\_Xfrm\_00102]** d

*Service name:* <Mip>\_<transformerId>

where

chain of Client/Server communication. It takes the operation arguments and optionally the return value as input and outputs a uint8 array

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

*Syntax:* uint8 <Mip>\_<transformerId>( uint8\* buffer,

)

*Service ID[hex]:* 0x03

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

[nalMapping](#page-70-2). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

*Service name:* <Mip>\_<transformerId>

<span id="page-32-0"></span>**[SWS\_Xfrm\_00040]** d

33 of 71

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

where

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

uint32\* bufferLength

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

bufferLength Used length of the buffer

*Description:* This function is the interface of the first transformer in a transformer

**Table 8.4: Xfrm\_transformerId4**

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00102\]](#page-31-2) exists on the trigger source side for each

<span id="page-32-1"></span>**[SWS\_Xfrm\_00103]** d The function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00102\]](#page-31-2) shall exist for the first referenced [TransformationTechnology](#page-69-1) in the ordered [transformerChain](#page-58-1) of a [DataTransformation](#page-58-0) if the [DataTrans](#page-58-0)[formation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTransformation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by a [TriggerToSig-](#page-70-2)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

transformed external trigger event which uses transformation.

**Return value:** uint8 0x00 (E\_OK): Transformation successful

chain of external trigger events.

allocation.

data has to be stored by the transformer

0x01 - 0xff: Specific errors

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

ured for out-of-place transformation. It holds the in-

sending side that are configured for access to the

- This denotes the data element represented by the VariableDataPrototype if a Sender/Receiver com-

- This denotes all arguments of the ClientServer-Operation if a Client/Server communication is trans-

sending side that are configured for access to the

- This denotes the data element represented by the VariableDataPrototype if a Sender/Receiver com-

- This denotes all arguments of the ClientServer-Operation if a Client/Server communication is trans-

formers which are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. This parameter points to the buffer with the output of the previous transformer. If the current transformer has a header-Length different from 0, the output data of the previous transformer begin at position headerLength.

formers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be stored by the transformer.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

put data for the transformer. inputBufferLength This argument holds the length of the transformer's

originalData\_1 These arguments only exists for transformers on the

munication is transformed.

originalData\_n These arguments only exists for transformers on the

munication is transformed.

0x01 - 0xff: Specific errors

input data (in the inputBuffer argument).

*Syntax:* uint8 <Mip>\_<transformerId>( uint8\* buffer,

)

*Reentrancy:* Depends on specific transformer

*Service ID[hex]:* 0x03

34 of 71

*Sync/Async:* Synchronous

uint32\* bufferLength,

... ...

[const uint8\* inputBuffer,] uint32 inputBufferLength,

[<paramtype> originalData\_1,] ... [<paramtype> originalData\_n]

**Parameters (in):** inputBuffer This argument only exists for transformers config-

original data.

formed.

formed. **Parameters (inout):** buffer This argument is only an INOUT argument for trans-

**Parameters (out):** buffer This argument is only an OUT argument for trans-

bufferLength Used length of the buffer

— AUTOSAR CONFIDENTIAL —

**Return value:** uint8 0x00 (E\_OK): Transformation successful

original data.

*Description:* This function is the interface of the first transformer in a transformer chain of Sender/Receiver communication.

**Table 8.5: Xfrm\_transformerId3**

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-6-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[2,](#page-6-3) SWS BSW General] (see

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

<span id="page-34-0"></span>**[SWS\_Xfrm\_00041]** d The function <Mip>\_<transformerId> specified in [\[SWS\\_Xfrm\\_00040\]](#page-32-0) shall exist for the non-first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTech](#page-69-1)[nology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [data-](#page-60-1)

<span id="page-34-1"></span>**[SWS\_Xfrm\_00052]** d Each function that satisfies the name pattern <Mip>\_<transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-55-1) which has the same [shortName](#page-66-0) and is

That means that [XfrmTransformerBswModuleEntryRef](#page-48-0) has to exist in any case if this transformer is used on sender side. It can only be omitted if the transformer is only

**[SWS\_Xfrm\_00056]** d If the transformer execution is optimized and one function transforms data (independent from the position in the transformer chain) for multiple [ISig](#page-60-0)[nal](#page-60-0)s, the <sigName> of the functions name pattern (<Mip>\_<transformerId>) may be any [shortName](#page-66-0) of any [ISignal](#page-60-0) which is transformed by that [BswModuleEn-](#page-55-1)

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

referenced by [XfrmTransformerBswModuleEntryRef](#page-48-0). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

allocation.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

<span id="page-34-2"></span>used on receiver side.

[try](#page-55-1). c*[\(SRS\\_Xfrm\\_00006\)](#page-11-0)*

35 of 71

[Transformation](#page-60-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

where

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

ized data are stored by the Rte. If executeDespite-DataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand

navailability is set to true and the RTE cannot provide data as input to the transformer, the length will

tion and contains the deserialized data element

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

over a NULL pointer to the transformer.

bufferLength Used length of the buffer. If executeDespiteDataU-

0x01 - 0xff: Specific errors

of Sender/Receiver communication (this is the last executed transformer

be equal to 0.

<span id="page-35-0"></span>**8.3.2 <Mip>\_Inv\_<transformerId>**

*Service name:* <Mip>\_Inv\_<transformerId>

)

*Syntax:* uint8 <Mip>\_Inv\_<transformerId>(

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

**Parameters (out):** dataElement Data element which is the result of the transforma-

*Description:* This function is the interface of a first transformer in a transformer chain

**Table 8.6: Xfrm\_Inv\_transformerId1**

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

<span id="page-35-2"></span>**[SWS\_Xfrm\_00043]** d The function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-35-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced

— AUTOSAR CONFIDENTIAL —

**Return value:** uint8 0x00 (E\_OK): Transformation successful

on the receiving side!).

<span id="page-35-1"></span>**[SWS\_Xfrm\_00042]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

where

36 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

by [SenderReceiverToSignalMapping](#page-68-3), a [SenderRecRecordElementMapping](#page-67-0)

<span id="page-36-1"></span>**[SWS\_Xfrm\_00107]** d The function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00042\]](#page-35-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [DataPrototypeMapping](#page-57-1) in the role

Rte\_Cs\_TransactionHandleType\* TransactionHandle,

formed data are stored by the Rte

sequenceCounter) needed to differentiate between

to be transformed on server side for transmission to the calling client. This argument is only available for deserializers of the response of a Client/Server communication and if the ClientServerOperation has at least one PossibleError defined.

transformed (in the same order as in the corre-

transformed (in the same order as in the corre-

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

or a [SenderRecArrayElementMapping](#page-66-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

firstToSecondDataTransformation. c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

const uint8\* buffer, uint32 bufferLength,

... ...

**Return value:** uint8 0x00 (E\_OK): Transformation successful

*Description:* This function is the interface of the first transformer in a transformer chain

parameters data\_1, ..., data\_n, and returnValue).

— AUTOSAR CONFIDENTIAL —

[Std\_ReturnType\* returnValue,] [<paramtype> data\_1,] ... [<paramtype> data\_n]

**Parameters (in):** buffer Buffer allocated by the RTE, where the still trans-

**Parameters (out):** TransactionHandle Transaction handle according to [SWS\_Rte\_08732]

(clientId and

multiple requests.

returnValue Return value of the server runnable which needs

data\_1 Client/Server operation argument which shall be

data\_n Client/Server operation argument which shall be

0x01 - 0xff: Specific errors

of Client/Server communication (this is the last executed transformer on the receiving side!). It takes the constant buffer (IN parameter buffer) of length (IN parameter bufferLength which may be smaller than the maximum buffer size used by the RTE for buffer allocation) as input and outputs the operation arguments and optionally the return value (OUT

sponding interface)

sponding interface)

bufferLength Used length of the buffer

*Syntax:* uint8 <Mip>\_Inv\_<transformerId>(

*Service name:* <Mip>\_Inv\_<transformerId>

)

<span id="page-36-0"></span>**[SWS\_Xfrm\_00044]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

37 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**Table 8.7: Xfrm\_Inv\_transformerId2**

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-6-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[2,](#page-6-3) SWS BSW General] (see

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

Please note that both the IN/OUT and OUT arguments of the [ClientServerOpera](#page-57-0)[tion](#page-57-0) which are transformed are OUT arguments from the transformer's point of view

**[SWS\_Xfrm\_00045]** d The function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00044\]](#page-36-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTechnology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTrans](#page-60-1)[formation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by [ClientServerToSignalMapping](#page-57-2) in the [callSignal](#page-57-3) or [returnSignal](#page-57-4). c

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

— AUTOSAR CONFIDENTIAL —

bufferLength Used length of the buffer

**Return value:** uint8 0x00 (E\_OK): Transformation successful

ized data are stored by the Rte

0x01 - 0xff: Specific errors

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

<span id="page-37-0"></span>because both are only written by the transformer and not read.

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

<span id="page-37-1"></span>**[SWS\_Xfrm\_00104]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None **Parameters (out):** None

38 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* <Mip>\_Inv\_<transformerId>

)

*Syntax:* uint8 <Mip>\_Inv\_<transformerId>(

const uint8\* buffer, uint32 bufferLength

where

*Description:* This function is the interface of a first transformer in a transformer chain

**Table 8.8: Xfrm\_Inv\_transformerId4**

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00104\]](#page-37-1) exists on the trigger sink side for each

**[SWS\_Xfrm\_00105]** d The function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00104\]](#page-37-1) shall exist for the first referenced [TransformationTechnology](#page-69-1) in the ordered [transformerChain](#page-58-1) of a [DataTransformation](#page-58-0) if the [DataTrans](#page-58-0)[formation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [dataTransformation](#page-60-1) where the [ISignal](#page-60-0) references a [SystemSignal](#page-68-1) which is referenced by a [TriggerToSig-](#page-70-2)

former on the trigger sink side!).

<span id="page-38-1"></span>transformed external trigger event which uses transformation.

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

[nalMapping](#page-70-2). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

*Service name:* <Mip>\_Inv\_<transformerId>

)

*Reentrancy:* Depends on specific transformer

*Syntax:* uint8 <Mip>\_Inv\_<transformerId>( uint8\* buffer,

uint32\* bufferLength,

[const uint8\* inputBuffer,] uint32 inputBufferLength

**Parameters (in):** inputBuffer This argument only exists for transformers config-

— AUTOSAR CONFIDENTIAL —

ured for out-of-place transformation. It holds the input data for the transformer. If executeDespite-DataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand

input data (in the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer,

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

over a NULL pointer to the transformer.

inputBufferLength This argument holds the length of the transformer's

the length will be equal to 0.

<span id="page-38-0"></span>**[SWS\_Xfrm\_00046]** d

*Service ID[hex]:* 0x04

39 of 71

*Sync/Async:* Synchronous

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

where

of external trigger event communication (this is the last executed trans-

formers which are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over

formers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be stored by the transformer.

output data really were. It is possible that the length of the output is shorter than the maximum buffer size

a NULL pointer to the transformer.

bufferLength Here, the transformer informs the Rte how large the

0x01 - 0xff: Specific errors

transformer in a transformer chain. It takes the output of an earlier

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

**Parameters (inout):** buffer This argument is only an INOUT argument for trans-

**Parameters (out):** buffer This argument is only an OUT argument for trans-

allocated.

**Return value:** uint8 0x00 (E\_OK): Transformation successful

allocation.

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-27-6).

[Transformation](#page-60-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

RTE

where

40 of 71

*Description:* This function is the interface of a transformer which is not the first

transformer in the chain and transforms the data.

**Table 8.9: Xfrm\_Inv\_transformerId3**

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in

• transformerId is the name pattern for the transformer specified in

<span id="page-39-0"></span>**[SWS\_Xfrm\_00047]** d The function <Mip>\_Inv\_<transformerId> specified in [\[SWS\\_Xfrm\\_00046\]](#page-38-0) shall exist for the non-first reference in the list of ordered references transformer from a [DataTransformation](#page-58-0) to a [TransformationTech](#page-69-1)[nology](#page-69-1) if the [DataTransformation](#page-58-0) is referenced by an [ISignal](#page-60-0) in the role [data-](#page-60-1)

<span id="page-39-1"></span>**[SWS\_Xfrm\_00053]** d Each function that satisfies the name pattern <Mip>\_Inv\_<transformerId> (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-55-1) which has the same [shortName](#page-66-0) and is referenced by [XfrmInvTransformerBswModuleEntryRef](#page-47-2). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

That means that [XfrmInvTransformerBswModuleEntryRef](#page-47-2) has to exist in any case if this transformer is used on receiver side. It can only be omitted if the transformer

const <Mip>\_ConfigType\* config

**Parameters (in):** config Pointer to the transformer's configuration data.

**Table 8.10: Xfrm\_Init**

• Mip is the Module Implementation Prefix of the transformer as defined in

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Description:* This service initializes the transformer for the further processing.

is only used on sender side.

*Service name:* <Mip>\_Init

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x01

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

*Service name:* <Mip>\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Syntax:* void <Mip>\_DeInit( void )

*Description:* This service deinitializes the transformer.

<span id="page-40-1"></span>**8.3.4 <Mip>\_DeInit**

<span id="page-40-3"></span>**[SWS\_Xfrm\_00059]** d

*Service ID[hex]:* 0x02

*Available via:* <Mip>.h

41 of 71

where

*Syntax:* void <Mip>\_Init(

)

c*[\(SRS\\_BSW\\_00407,](#page-10-7) [SRS\\_BSW\\_00411\)](#page-10-8)*

<span id="page-40-0"></span>**8.3.3 <Mip>\_Init**

<span id="page-40-2"></span>**[SWS\_Xfrm\_00058]** d

**Table 8.11: Xfrm\_DeInit**

• Mip is the Module Implementation Prefix of the transformer as defined in

Std\_VersionInfoType\* VersionInfo

**Parameters (out):** VersionInfo Pointer to where to store the version information of

*Description:* This service returns the version information of the called transformer

**Table 8.12: Xfrm\_GetVersionInfo**

• Mip is the Module Implementation Prefix of the transformer as defined in

Transformers have no scheduled functions applicable for all transformers.

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

this module.

c*[\(SRS\\_BSW\\_00407,](#page-10-7) [SRS\\_BSW\\_00411\)](#page-10-8)*

*Service name:* <Mip>\_GetVersionInfo

)

*Syntax:* void <Mip>\_GetVersionInfo(

module.

c*[\(SRS\\_BSW\\_00407,](#page-10-7) [SRS\\_BSW\\_00411\)](#page-10-8)*

[SWS\_BSW\_00102]

<span id="page-41-0"></span>**8.3.5 <Mip>\_GetVersionInfo**

<span id="page-41-3"></span>**[SWS\_Xfrm\_00057]** d

*Service ID[hex]:* 0x00

**Return value:** None

*Available via:* <Mip>.h

[SWS\_BSW\_00102]

<span id="page-41-1"></span>**8.4 Callback notifications**

There are no callback notifications.

<span id="page-41-2"></span>**8.5 Scheduled functions**

where

42 of 71

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

where

<span id="page-42-0"></span>**8.6 Expected interfaces**

There are no expected interfaces.

43 of 71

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

[ter](#page-13-0) [7](#page-13-0) [Functional Specification](#page-13-0) and [chapter](#page-27-0) [8](#page-27-0) [API specification.](#page-27-0)

cause the generator of a transformer has all necessary information.

SWS\_BSWGeneral]

45 of 71

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-44-1) [10.1](#page-44-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Sectin [10.2](#page-44-2) specifies the structure (containers) and the parameters of transformers.

Transformer are configured on system level in [\[3,](#page-6-4) System Template] and on software component level in [\[6,](#page-6-7) Software Component Template]. Out of this information, a basic

For details refer to the [\[2,](#page-6-3) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters for a general transformer configuration. The detailed meanings of the parameters describe [chap-](#page-13-0)

Specific transformers use this EcuC and fill it with their contents. The EcuC should be created automatically based on the information of [DataTransformationSet](#page-59-1) be-

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

intend to leave [section](#page-44-1) [10.1](#page-44-1) in the specification to guarantee comprehension.

XfrmDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

XfrmVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

Xfrm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

AUTOSAR CP Release 4.4.0

Identifiable

XfrmInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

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

true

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

**Container Name Multiplicity Scope / Dependency**

[XfrmImplementation](#page-47-1)

<span id="page-46-0"></span>**10.2.1 XfrmGeneral**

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

**SWS Item** [ECUC\_Xfrm\_00012]

**Type** EcucBooleanParamDef

false

**Name** XfrmInstanceId [ECUC\_Xfrm\_00020]

false

**Container Name** XfrmGeneral

**Parent Container** [XfrmGeneral](#page-46-1)

[Mapping](#page-47-1)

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

**Scope / Dependency** scope: local

**Parent Container** [XfrmGeneral](#page-46-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

48 of 71

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.2.2 XfrmImplementationMapping**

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

**Link time** – **Post-build time** –

**Description** Reference to the BswModuleEntry which implements the referenced

inverse transformer on the receiving/called side.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

<span id="page-47-1"></span>chain (DataTransformation) which is applied to an ISignal it is

necessary to specify the BswModuleEntry which implements it. This is

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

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

**Name** XfrmTransformationTechnologyRef [ECUC\_Xfrm\_00003]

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

**Class**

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

**[SWS\_Xfrm\_CONSTR\_09094]** d If there exists a [XfrmImplementationMapping](#page-47-1) which references an [ISignal](#page-60-0) or [ISignalGroup](#page-62-0) *sig1* and contains the optional [p](#page-47-1)arameter [XfrmVariableDataPrototypeInstanceRef](#page-49-1), all [XfrmImplementa-](#page-47-1)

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

[tionMapping](#page-47-1)s which reference the same [ISignal](#page-60-0) or [ISignalGroup](#page-62-0) *sig1* shall contain a [XfrmVariableDataPrototypeInstanceRef](#page-49-1). c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

This means, if [XfrmVariableDataPrototypeInstanceRef](#page-49-1) is used for one trans-

For E2E protected communication the E2E protection and its verification take place within the E2E transformers. If multiple receivers of the same E2E protected [ISignal](#page-60-0) are located within the same ECU, it is not sufficient to provide one transformer function for verification of the E2E protection on the receiver side. If only one transformer function for the E2E verification would be used for multiple receivers, the same data element would be checked multiple times and the E2E transformer would treat the unchanged sequence number as data duplicates. In this case it is necessary that every local receiver has an own E2E state machine provided to make sure that the accesses to the received data by one receiver don't influence the E2E verification of the data during access by other local receivers of the same data. This can only be realized by providing multiple (port specific) transformer functions for the same [ISignal](#page-60-0). So

Currently, E2E is the only supported use case for multiple transformer functions of the same [ISignal](#page-60-0). Due to that multiple transformer functions for port specific transformers are currently only supported for Sender/Receiver communication. The same mechanism can be used in any use case where port specific internal transformer states are needed for Sender/Receiver communication, not only for E2E protected data.

In this case for every [VariableDataPrototype](#page-70-0) referenced by [XfrmVariableDat-](#page-49-1)

<span id="page-50-1"></span>**[SWS\_Xfrm\_CONSTR\_09096]** d If no [XfrmSignal](#page-51-1) exists and hence no [ISignal](#page-60-0) or [ISignalGroup](#page-62-0) is referenced, [XfrmVariableDataPrototypeInstanceRef](#page-49-1) shall be used to reference the instance of the [VariableDataPrototype](#page-70-0) which data shall

<span id="page-50-0"></span>**[SWS\_Xfrm\_CONSTR\_09095]** d The [XfrmVariableDataPrototypeIn](#page-49-1)[stanceRef](#page-49-1) shall refer to the instance of a [VariableDataPrototype](#page-70-0) which

This means that [XfrmVariableDataPrototypeInstanceRef](#page-49-1) shall referr to a port

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

belongs to a subclass of an [AtomicSwComponentType](#page-55-2). c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

[aPrototypeInstanceRef](#page-49-1) a specific transformer function will be generated.

former in a chain, it also has to be used for all other transformers in that chain.

every transformer function can maintain its own internal E2E state.

be transformed. c*[\(SRS\\_Xfrm\\_00001\)](#page-10-1)*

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

**Container Name** XfrmSignal

**Configuration Parameters**

**Included Containers**

52 of 71

+dataTransformation

**Figure 10.2: AR\_EcucDef\_XfrmSignal**

**Description** Reference to the signal in the system description that transports the

[XfrmSignalChoice](#page-51-2) 1 Choice whether an ISignal or an ISignalGroup shall be referenced.

**Description** Choice whether an ISignal or an ISignalGroup shall be referenced.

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

<span id="page-52-2"></span>transports the transformed data.

[XfrmISignalRefChoice](#page-52-3) 0..1 Reference to the ISignal in the system description that

**Description** Reference to the ISignalGroup in the system description that transports

**Description** Reference to the ISignalGroup in the system description that transports

**Pre-compile time** X All Variants

**Description** Reference to the ISignal in the system description that transports the

**Description** Reference to the ISignal in the system description that transports the

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-52-3"></span><span id="page-52-0"></span>transformed data.

transformed data.

**Name** XfrmISignalRef [ECUC\_Xfrm\_00008]

**Type** Foreign reference to I-SIGNAL

false

**Link time** – **Post-build time** –

<span id="page-52-1"></span>the transformed data.

the transformed data.

**Name** XfrmISignalGroupRef [ECUC\_Xfrm\_00010]

**Type** Foreign reference to I-SIGNAL-GROUP

false

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xfrm\_00007] **Container Name** XfrmISignalRefChoice

**Parent Container** [XfrmISignalRefChoice](#page-52-3)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

53 of 71

**Value**

**Class**

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Xfrm\_00009]

**Container Name** XfrmISignalGroupRefChoice

**Parent Container** [XfrmISignalGroupRefChoice](#page-52-2)

**Container Choices**

[XfrmISignalGroupRef](#page-52-2)

[Choice](#page-52-2)

**Pre-compile time** X All Variants

XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

**Figure 10.3: AR\_EcucDef\_XfrmDemEventParameterRefs**

**Description** Container for the references to DemEventParameter elements which

<span id="page-53-1"></span>vendor-specific error references.

**Name** XFRM\_E\_MALFORMED\_MESSAGE [ECUC\_Xfrm\_00015]

**Link time** – **Post-build time** –

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to configured DEM event to report if malformed messages were received by the transformer.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-53-2"></span>shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

errors are provided in this container and can be extended by

**Link time** – **Post-build time** –

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-53-0"></span>**10.2.4 XfrmDemEventParameterRefs**

**SWS Item** [ECUC\_Xfrm\_00016]

**Container Name** XfrmDemEventParameterRefs

**Parent Container** [XfrmDemEventParameterRefs](#page-53-2)

false

false

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

54 of 71

**Class**

AUTOSAR CP Release 4.4.0

XFRM\_E\_MALFORMED\_MESSAGE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Link time** – **Post-build time** –

dependency: Dem

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Class**

55 of 71

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-55-0"></span>**A Referenced Meta Classes**

*Class AtomicSwComponentType* (abstract)

*Class* **BswModuleEntry**

argument (ordered)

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

callType BswCallType 1 attr The type of call associated with this service.

<span id="page-55-1"></span>**Table A.1: AtomicSwComponentType**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-2)*, *SwComponentType Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, [NvBlockSwComponentType,](#page-65-1) SensorActuatorSwComponentType, ServiceProxySwComponent

Label

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

concrete.

ComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

xml.sequenceOffset=45

**Tags:** vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-55-2"></span>distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-66-2)*

*Attribute Type Mul. Kind Note*

BswImplementation.

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

**Tags:** xml.sequenceOffset=15

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

<span id="page-56-0"></span>**Table A.2: BswModuleEntry**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-66-2)*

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

4

isReentrant Boolean 1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

BswExecutionContext 1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Tags:** xml.sequenceOffset=30

*Class* **BswModuleEntry**

execution Context

function Prototype Emitter

swServiceImpl Policy

57 of 71

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

Enum

*Class* **ClientServerInterface**

**Tags:** vh.latestBindingTime=blueprintDerivationTime

**Tags:** vh.latestBindingTime=blueprintDerivationTime

4

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.3: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

<span id="page-57-2"></span>**Table A.4: ClientServerOperation**

<span id="page-57-3"></span>callSignal [SystemSignal](#page-68-1) 1 ref Reference to the callSignal to which the IN and INOUT

returnSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the returnSignal to which the OUT and

<span id="page-57-1"></span>**Table A.5: ClientServerToSignalMapping**

*Note* Defines the mapping of two particular VariableDataPrototypes, ParameterDataPrototypes or Argument

different SenderReceiverInterface, NvDataInterface or ParameterInterface or Operations.

5

— AUTOSAR CONFIDENTIAL —

DataPrototypes with unequal names and/or unequal semantic (resolution or range) in context of two

The textTableMapping is only applicable if the referred DataPrototypes are typed by AutosarDataType referring to CompuMethods of category TEXTTABLE, SCALE\_LINEAR\_AND\_TEXTTABLE or

5

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

operation.

<span id="page-57-4"></span>[ClientServerOperation](#page-57-0) 1 iref Reference to a ClientServerOperation, which is mapped

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

ArgumentDataPrototypes are mapped.

to a call SystemSignal and a return SystemSignal.

INOUT ArgumentDataPrototypes are mapped. **Tags:** atp.Status=shallBecomeMandatory

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

operation [ClientServerOperation](#page-57-0) 1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

*Class* **ClientServerInterface**

*Class* **ClientServerOperation**

argument (ordered)

clientServer Operation

58 of 71

<span id="page-57-0"></span>*[Referrable](#page-66-2)*

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **DataPrototypeMapping**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

If the semantic is unequal following rules apply:

BITFIELD\_TEXTTABLE.

*Attribute Type Mul. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

ReceiverInterface, NvDataInterface, ParameterInterface

Transformation <Mip>\_<transformerId> functions of the transformation chain when communicating from the Data PrototypeMapping.firstDataPrototype to the Data PrototypeMapping.secondDataPrototype. This reference also specifies the reverse Data Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain (i.e. from the DataPrototype Mapping.secondDataPrototype to the DataPrototype Mapping.firstDataPrototype) if the referenced Data Transformation is symmetric, i.e. attribute Data Transformation.dataTransformationKind is set to

SenderReceiverInterface, NvDataInterface, Parameter

Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain when communicating from the DataPrototypeMapping.secondDataPrototype to the Data

4

4 In the case that the DataPrototypes are typed by AutosarDataType either referring to CompuMethods of category LINEAR, IDENTICAL or referring to no CompuMethod (which is similar as IDENTICAL) the linear conversion factor is calculated out of the factorSiToUnit and offsetSiToUnit attributes of the referred Units and the CompuRationalCoeffs of a compuInternalToPhys of the referred CompuMethods.

AutosarDataPrototype 1 ref First to be mapped DataPrototype in context of a Sender

[DataTransformation](#page-58-0) 0..1 ref This reference defines the need to execute the Data

or Operation.

symmetric.

Interface or Operation.

PrototypeMapping.firstDataPrototype.

0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

1..\* ref This attribute represents the definition of a chain of

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

be applied.

Boolean 1 attr Specifies whether the transformer chain is executed even

AutosarDataPrototype 1 ref Second to be mapped DataPrototype in context of a

[DataTransformation](#page-58-0) 0..1 ref This defines the need to execute the reverse Data

SubElementMapping \* aggr This represents the owned SubelementMapping.

TextTableMapping 0..2 aggr Applied TextTableMapping(s)

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

<span id="page-58-0"></span>**Table A.6: DataPrototypeMapping**

**Table A.7: DataTransformation**

— AUTOSAR CONFIDENTIAL —

*Class* **DataPrototypeMapping**

*Attribute Type Mul. Kind Note*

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

[Transformation](#page-69-1) [Technology](#page-69-1)

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2) Attribute Type Mul. Kind Note*

DataTransformationKind

textTable Mapping

data

Kind

Data Unavailability

59 of 71

Transformation

executeDespite

<span id="page-58-1"></span>transformer Chain (ordered)

can be used for transformation of data communication.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

\* aggr Transformer that is used in a transformer chain for transformation of data communication. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

vh.latestBindingTime=codeGenerationTime

*Class* **DataTransformationSet**

data

Transformation

transformation Technology

containedIPdu Props

60 of 71

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-66-2)*

[Transformation](#page-69-1) [Technology](#page-69-1)

*Class IPdu* (abstract)

<span id="page-59-0"></span>PduR.

*Element*, *Pdu*, *[Referrable](#page-66-2)*

SecuredIPdu, UserDefinedIPdu *Attribute Type Mul. Kind Note*

*Note* This element is the system wide container of DataTransformations which represent transformer chains.

**Table A.8: DataTransformationSet**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, MultiplexedIPdu, NPdu,

**Table A.9: IPdu**

5

— AUTOSAR CONFIDENTIAL —

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

ContainerIPdu.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

[DataTransformation](#page-58-0) \* aggr This container consists of all transformer chains which

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-59-1"></span>**Tags:** atp.recommendedPackage=DataTransformationSets

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=dataTransformation, variation

vh.latestBindingTime=codeGenerationTime

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Class* **ISignal**

data

61 of 71

Transformation

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-60-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

SystemSignalGroup.

*Element*, *[Referrable](#page-66-2)*

*Attribute Type Mul. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

— AUTOSAR CONFIDENTIAL —

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal must be created for each SystemSignal contained in the

<span id="page-60-1"></span>[DataTransformation](#page-58-0) 0..1 ref Optional reference to a DataTransformation which

Point.shortLabel

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not

In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy"

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender

In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

5

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

Indicates maximum size for dynamic length signals.

The ISignal length of zero bits is allowed.

fulfilled by the networkRepresentationProps.

as subsequent integrity checks.

policy can be chosen.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

inclusion of legacy system signals.

ComSpec and ReceiverComSpec.

in different files.

Value".

specification.

the RTE.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

4

dataTypePolicy DataTypePolicyEnum 1 attr With the aggregation of SwDataDefProps an ISignal

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

length Integer 1 attr Size of the signal in bits. The size needs to be derived

5

— AUTOSAR CONFIDENTIAL —

*Class* **ISignal**

network Representation Props

62 of 71

4 In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

Value" and the Data Semantics.

\* aggr A transformer chain consists of an ordered list of

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

VFB level and that is supposed to be transmitted in the

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=comBasedSignalGroup Transformation, variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

\* aggr A transformer chain consists of an ordered list of

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

[DataTransformation](#page-58-0) 0..1 ref Optional reference to a DataTransformation which

together.

SystemSignalGroup 1 ref Reference to the SystemSignalGroup that is defined on

class.

**Table A.11: ISignalGroup**

— AUTOSAR CONFIDENTIAL —

ISignalGroup.

4

systemSignal [SystemSignal](#page-68-1) 1 ref Reference to the System Signal that is supposed to be

<span id="page-62-0"></span>**Table A.10: ISignal**

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

iSignal [ISignal](#page-60-0) \* ref Reference to a set of ISignals that shall always be kept

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

Signal Group is sent in different SignalIPdus to multiple receivers.

*Class* **ISignal**

timeout Substitution Value

transformation ISignalProps

comBased SignalGroup Transformation

systemSignal Group

transformation ISignalProps

63 of 71

TransformationISignal

a COM Signal Group.

*Element*, *[Referrable](#page-66-2)*

TransformationISignal

Props

atp.recommendedPackage)

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=ISignalGroup

Props

*Class* **ISignalGroup**

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

If an ISignalToIPduMapping for an ISignalGroup is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition and the

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be

The value of this attribute impacts the absolute position of the signal into the SignalIPdu (see the startPosition

For an ISignalGroup the packingByteOrder is irrelevant

It denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByte Order attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant

Please note that the way the bytes will be actually sent on the bus does not impact this representation: they will always be seen by the software as a byte array.

If a mapping for the ISignalGroup is defined, this attribute

signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

5

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

bit). The most significant bit in byte 0 is bit 7.

packingByteOrder shall be ignored.

*Class* **ISignalToIPduMapping**

packingByte Order

update IndicationBit Position

64 of 71

the ISignal within an ISignalIPdu. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-60-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

iSignalGroup [ISignalGroup](#page-62-0) 0..1 ref Reference to an ISignalGroup that is mapped into the

startPosition Integer 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

5

— AUTOSAR CONFIDENTIAL —

<span id="page-63-0"></span>IPdu.

SignalIPdu.

ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

configured to Opaque.

attribute description).

and shall be ignored.

a signal within an SignalIPdu.

is irrelevant and shall be ignored.

send triggering of the ISignalIPdu.

irrelevant and shall be ignored.

Integer 0..1 attr The UpdateIndicationBit indicates to the receivers that the

4 Note that the exact bit position of the updateIndicationBit Position is linked to the value of the attribute packingByte Order because the method of finding the bit position is different for the values mostSignificantByteFirst and most SignificantByteLast. This means that if the value of packingByteOrder is changed while the value of update IndicationBitPosition remains unchanged the exact bit position of updateIndicationBitPosition within the enclosing ISignalIPdu still undergoes a change. This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte

4

0 is bit 7.

<span id="page-64-0"></span>**Table A.12: ISignalToIPduMapping**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

DataType.

definitions.

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.13: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

**Tags:** atp.Status=draft

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Class* **ISignalToIPduMapping**

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

65 of 71

*Element*, *[Referrable](#page-66-2)*

ImplementationData TypeElement

*Attribute Type Mul. Kind Note*

*Class* **NvBlockSwComponentType**

*ComponentType*

*Class* **PPortPrototype**

nvBlock Descriptor

provided Interface

66 of 71

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*MultilanguageReferrable*, *[PortPrototype](#page-65-2)*, *[Referrable](#page-66-2)*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

existence of ports.

*Attribute Type Mul. Kind Note* – – – – –

range).

*Class PortPrototype* (abstract)

**Tags:** atp.recommendedPackage=SwComponentTypes

provided and required ports.

*Attribute Type Mul. Kind Note*

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between Sw

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-55-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-65-0"></span>**Table A.14: NvBlockSwComponentType**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 1 tref The interface that this port provides.

<span id="page-65-3"></span>**Table A.15: PPortPrototype**

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

<span id="page-65-2"></span>**Table A.16: PortInterfaceMapping**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)* 5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

<span id="page-65-1"></span>ComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-2)*, *Sw*

NvBlockDescriptor \* aggr Specification of the properties of exactly one NVRAM Block.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** isOfType

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-66-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Table A.18: Referrable**

<span id="page-66-1"></span>5

— AUTOSAR CONFIDENTIAL —

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-66-2"></span>**Table A.17: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

TpConnectionIdent

*Class* **SenderRecArrayElementMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mul. Kind Note*

*Class Referrable* (abstract)

*Base ARObject*

Annotation

IoHwAbstractionServer

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

shortName Fragment

67 of 71

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mul. Kind Note*

4

*Note* The SenderRecArrayElement may be a primitive one or a composite one. If the element is primitive, it will

reference to the ImplementationArrayElement shall be used.

datatypes can be mapped to SystemSignals.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mul. Kind Note*

ApplicationRecord

SenderRecComposite TypeMapping

ImplementationData TypeElement

Element

applicationRecordElement reference shall be used.

composite datatypes can be mapped to SystemSignals.

SenderRecComposite TypeMapping

*Class* **SenderRecRecordElementMapping**

be mapped to the SystemSignal (multiplicity 1). If the VariableDataPrototype that is referenced by Sender ReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference to the Application ArrayElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the ArrayElementMapping element will aggregate the TypeMapping element. In that way also the composite

Regardless whether composite or primitive array element is mapped the indexed element always needs

IndexedArrayElement 1 aggr Reference to an indexed array element in the context of

by SenderReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference application RecordElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the reference implementationRecordElement shall be used. Either the implementationRecordElement or

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the RecordElementMapping element will aggregate the complexTypeMapping element. In that way also the

element.

composite element.

ApplicationRecordElement.

systemSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.19: SenderRecArrayElementMapping**

*Note* Mapping of a primitive record element to a SystemSignal. If the VariableDataPrototype that is referenced

systemSignal [SystemSignal](#page-68-1) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.20: SenderRecRecordElementMapping**

— AUTOSAR CONFIDENTIAL —

0..1 aggr This aggregation will be used if the element is composite.

0..1 ref Reference to an ApplicationRecordElement in the context

0..1 aggr This aggregation will be used if the element is composite.

0..1 ref Reference to an ImplementationRecordElement in the

of the dataElement or in the context of a composite

context of the dataElement or in the context of a

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-67-0"></span>ApplicationArrayElement.

the dataElement or in the context of a composite element.

*Class* **SenderRecArrayElementMapping**

to be specified.

*Base ARObject*

*Base ARObject*

application RecordElement

complexType Mapping

implementation RecordElement

68 of 71

complexType Mapping

indexedArray Element

*Class* **SenderReceiverInterface**

invalidation Policy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mul. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-66-2)*

*Attribute Type Mul. Kind Note*

*Note* Mapping of a sender receiver communication data element to a signal.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type SwComponentType 1 tref Type of the instance.

received by connected SW component instances. **Tags:** atp.recommendedPackage=SystemSignals

dataElement [VariableDataPrototype](#page-70-0) 1 iref Reference to the data element.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dynamicLength Boolean 1 attr The length of dynamic length signals is variable in

5

— AUTOSAR CONFIDENTIAL —

*Class* **SenderReceiverToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **SwComponentPrototype**

*Class* **SystemSignal**

69 of 71

<span id="page-68-0"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-70-0) 1..\* aggr The data elements of this SenderReceiverInterface.

<span id="page-68-3"></span>**Table A.21: SenderReceiverInterface**

systemSignal [SystemSignal](#page-68-1) 1 ref Reference to the system signal used to carry the data

<span id="page-68-2"></span>**Table A.22: SenderReceiverToSignalMapping**

<span id="page-68-1"></span>**Table A.23: SwComponentPrototype**

element.

**Stereotypes:** isOfType

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in ISignal

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and

element).

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-66-2)*

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

4

<span id="page-69-1"></span>**Table A.24: SystemSignal**

physicalProps SwDataDefProps 0..1 aggr Specification of the physical representation.

*Class* **SystemSignal**

hasInternal State

needsOriginal Data

transformation Description

transformer Class

70 of 71

*Class* **Trigger**

context.

<span id="page-69-0"></span>*[Referrable](#page-66-2)*

*Class* **TransformationTechnology**

Transformation Description

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-2) Attribute Type Mul. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

version String 1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mul. Kind Note*

bufferProperties BufferProperties 1 aggr Aggregation of the mandatory BufferProperties.

protocol String 1 attr Specifies the protocol that is implemented by this

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

TransformerClassEnum 1 attr Specifies to which transformer class this transformer belongs.

<span id="page-69-2"></span>**Table A.25: TransformationTechnology**

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

**Table A.26: Trigger**

— AUTOSAR CONFIDENTIAL —

internal state or not.

SWC's original data.

**Stereotypes:** atpVariation

queued processing of Triggers.

(time or angle) driven external trigger.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral

0..1 aggr A transformer can be configured with transformer specific

**Tags:** vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

*Class* **TriggerInterface**

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping*

*Class* **VariableDataPrototype**

executes.

71 of 71

*Referrable*, *[Referrable](#page-66-2)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mul. Kind Note*

<span id="page-70-1"></span>**Tags:** atp.recommendedPackage=PortInterfaces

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

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.29: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

transport any other information than its existence, therefore the limitation in terms of signal length.

over the network.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

Document ID 658: AUTOSAR\_ASWS\_TransformerGeneral