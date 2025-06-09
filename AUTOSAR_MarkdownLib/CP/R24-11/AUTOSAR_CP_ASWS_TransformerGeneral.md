• Changed transformers Init and DeInit from "reentrant" to "non reentrant"

• ECUC\_Xfrm\_00014 Supported Config

Variants: updated from VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRECOMPILE to VARIANT-PRECOMPILE

• Editorial Changes

• Editorial Changes

• Removed section 8.2.1 Std\_TransformerForward

• Contradiction solved in SWS\_Xfrm\_00108

• Clarification of APIs defined as "Synchronous /Asynchronous"

**Document Title** General Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 658

Transformers

**Document Change History**

5

1 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

communication protection for methods

• Changed Document Status from Final to

• Fixed design issues with E2E

• Added Error Codes for E2E

• Moved TransformerError and TransformerForward to SWS\_StandardTypes

• Editorial changes

• Editorial changes

• Editorial changes

• Signatures improved

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Transformation of external-trigger events

• Transformation of intra-ECU

• Autonomous error responses of

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

communication

transformers

• Initial Release

2 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

published

• Added chapter 8.2.1

Std\_TransformerForward

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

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

[7 Functional Specification](#page-13-0) 14

[7.1 Buffer Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Transformer Classes](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Serializer](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.2 Safety](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Security](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.4 Custom](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3 Error Handling](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1 Errors of Serializer Transformers](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.3.2 Errors of Safety Transformers](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [7.3.3 Errors of Security Transformers](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [7.3.4 Errors of Custom Transformers](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [7.4 Error Classification](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 Development Errors](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.2 Runtime Errors](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.3 Production Errors](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.4 Extended Production Errors](#page-28-4) . . . . . . . . . . . . . . . . . . . . 29 [7.4.4.1 XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-29-0) . . . . . . . . . . 30

[7.5 Error Notification](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8.1 Imported types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2 Type definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3 Function definitions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1 <Mip>\\_ExtractProtocolHeaderFields](#page-32-0) . . . . . . . . . . . . . . . 33

[8 API specification](#page-30-0) 31

4 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8.3.2 <Mip>\\_<transformerId>](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.3 <Mip>\\_Inv\\_<transformerId>](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [8.3.4 <Mip>\\_Init](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.5 <Mip>\\_DeInit](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.6 <Mip>\\_GetVersionInfo](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.4 Callback notifications](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.5 Scheduled functions](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6 Expected interfaces](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[9 Sequence diagrams](#page-49-0) 50

[10 Configuration specification](#page-50-0) 51

[A Referenced Meta Classes](#page-64-0) 65

[B Change history of AUTOSAR traceable items](#page-81-0) 82

[lease R23-11](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [B.1.1 Added Specification Items in R23-11](#page-81-2) . . . . . . . . . . . . . . . 82 [B.1.2 Changed Specification Items in R23-11](#page-81-3) . . . . . . . . . . . . . 82 [B.1.3 Deleted Specification Items in R23-11](#page-81-4) . . . . . . . . . . . . . . 82

[lease R24-11](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.2.1 Added Specification Items in R24-11](#page-82-1) . . . . . . . . . . . . . . . 83 [B.2.2 Changed Specification Items in R24-11](#page-82-2) . . . . . . . . . . . . . 83 [B.2.3 Deleted Specification Items in R24-11](#page-82-3) . . . . . . . . . . . . . . 83 [B.2.4 Added Constraints in R24-11](#page-82-4) . . . . . . . . . . . . . . . . . . . 83 [B.2.5 Changed Constraints in R24-11](#page-82-5) . . . . . . . . . . . . . . . . . 83 [B.2.6 Deleted Constraints in R24-11](#page-82-6) . . . . . . . . . . . . . . . . . . 83

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-81-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-82-0)

5 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[10.1 How to read this chapter](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2 Containers and configuration parameters](#page-50-2) . . . . . . . . . . . . . . . . . . 51 [10.2.1 XfrmGeneral](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.2.2 XfrmImplementationMapping](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [10.2.3 XfrmSignal](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.4 XfrmDemEventParameterRefs](#page-62-0) . . . . . . . . . . . . . . . . . . 63

<span id="page-5-0"></span>**1 Introduction and functional overview**

like safety or security protection to a serialized stream.

linearize and transform data.

a linear byte array.

Transformer enable AUTOSAR systems to use a data transformation mechanism to

Transformers can be concatenated to transformer chains which are executed by the RTE for intra-ECU and inter-ECU communcation that is configured to be transformed.

A transformer provides well defined function signatures per each communication relation (port based and signal based), which is marked for transformation. The function signature depends on the transmitted data elements (Client/Server operation signature or Sender/Receiver interface signature) only. The output of a transformer will be always

A more powerful system can chain multiple transformers where the input of the first transformer in the chain gets the data from the RTE. Each following transformer uses the output of the preceding transformer as input. All transformers following the first one then have generic signature with just a byte array as IN and OUT parameter. Such an architecture could be used to design systems, where you can flexibly add functionality

6 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

cluded in the [\[1,](#page-7-2) AUTOSAR glossary].

There are no acronyms and abbreviations relevant to this document that are not in-

7 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_SOMEIPTransformer

<span id="page-7-6"></span>[5] General Requirements on Basic Software Modules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

8 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-7-5"></span>[4] Specification of SOME/IP Transformer

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-7-7"></span>[6] Software Component Template

<span id="page-7-3"></span>[2] General Specification of Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents**

<span id="page-7-4"></span>[3] System Template

<span id="page-7-2"></span>[1] Glossary

<span id="page-8-0"></span>**3.2 Related standards and norms**

9 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-8-1"></span>**3.3 Related specification**

Not applicable.

Not applicable.

<span id="page-9-0"></span>**4 Constraints and assumptions**

Both data transformation and communication itself are very extensive fields and can get quite complex because a lot of use cases and scenarios are theoretically possible. Because these have a big impact on the functionality of transformer (especially in the RTE), this diversity makes it necessary to impose a few restrictions and assumptions

If the transformation targets primarily the serialization of large complex data elements,it is most efficient when the transformation is used for communication over busses with large PDU sizes (e.g. Ethernet). If busses with small PDU size are used (e.g CAN), the byte array produced by the serializer would have to be spanned over multiple PDUs

Subject to transformation are the data elements ([VariableDataPrototype](#page-80-0)s) of ports typed with [SenderReceiverInterface](#page-77-0)s, the operations ([ClientServerOp](#page-66-0)[eration](#page-66-0)s) of ports typed with [ClientServerInterface](#page-66-1)s and non-queued external trigger events of ports typed with [TriggerInterface](#page-80-1)s with [swImplPolicy](#page-79-0) not set

This imposes the majority of restrictions and is therefore the most important contraint! As a consequence of this decision, it is not possible to transform whole PDUs. The reason for this is the fact that inside the RTE (where the transformation happens) there

Nonetheless, it is still possible to aggregate multiple transformed data elements of Sender/Receiver-Communication into one large PDU inside Com (each transformed data element is visible within Com as an [ISignal](#page-69-0)). But in this case, all data elements/ISignals contained in this PDU are transformed independently from each other, each including its own header (if the transformation adds headers). As a consequence of this, it is not possible to transform data structures where the data structure's sub-elements are produced by different data elements of different [PPortPro-](#page-75-0)

The length of the transformer chains is not limited by the solutions chosen within this concept. But to enable a memory efficient configuration and implementation, the maximum length is artificially limited to 255 because current use cases see a maximum

10 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

exist no PDUs because these are built inside the Com module.

<span id="page-9-1"></span>**4.1 Limitations**

to the transformers.

to queued.

[totype](#page-75-0)s/SWCs.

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

11 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-11"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-11-14"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-11-9"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-11-4"></span>**[SRS\_Xfrm\_00001]** A transformer shall work on data

<span id="page-11-10"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-11-3"></span>**[SRS\_Xfrm\_00003]** A Transformer shall support in-place

<span id="page-11-6"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-11-2"></span>**[SRS\_Xfrm\_00005]** A transformer shall be able to deal

<span id="page-11-1"></span>**[SRS\_Xfrm\_00006]** A Transformer shall support

<span id="page-11-5"></span>**[SRS\_Xfrm\_00007]** A deserializer transformer shall

and copy buffering

with more data than expected

concurrent execution

support extraction of data

the API

<span id="page-11-12"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-11-8"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

given by the Rte

<span id="page-11-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-7"></span>**Requirement Description Satisfied by [SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Xfrm\\_00061\]](#page-28-5)

post-build configuration

implementation

function to read out the version information of a dedicated module

production errors and extended

Modules shall apply a naming rule for enabling/disabling the existence of

ment.

The following table references the SRS requirements which are fulfilled by this docu-

[\[SWS\\_Xfrm\\_00060\]](#page-30-3)

[\[SWS\\_Xfrm\\_00059\]](#page-47-3)

[\[SWS\\_Xfrm\\_00059\]](#page-47-3)

[\[SWS\\_Xfrm\\_00060\]](#page-30-3)

[\[SWS\\_Xfrm\\_00057\]](#page-47-2) [\[SWS\\_Xfrm\\_00058\]](#page-46-1)

[\[SWS\\_Xfrm\\_00057\]](#page-47-2) [\[SWS\\_Xfrm\\_00058\]](#page-46-1)

[\[SWS\\_Xfrm\\_00070\]](#page-29-2) [\[SWS\\_Xfrm\\_00071\]](#page-29-3)

[\[SWS\\_Xfrm\\_00070\]](#page-29-2) [\[SWS\\_Xfrm\\_00071\]](#page-29-3)

[\[SWS\\_Xfrm\\_00017\]](#page-21-2) [\[SWS\\_Xfrm\\_00018\]](#page-21-3) [\[SWS\\_Xfrm\\_00019\]](#page-22-1) [\[SWS\\_Xfrm\\_00020\]](#page-22-2) [\[SWS\\_Xfrm\\_00021\]](#page-22-3) [\[SWS\\_Xfrm\\_00022\]](#page-22-4) [\[SWS\\_Xfrm\\_00023\]](#page-22-5) [\[SWS\\_Xfrm\\_00024\]](#page-22-6) [\[SWS\\_Xfrm\\_00025\]](#page-22-7) [\[SWS\\_Xfrm\\_00048\]](#page-21-4) [\[SWS\\_Xfrm\\_CONSTR\\_09094\]](#page-58-0) [\[SWS\\_Xfrm\\_CONSTR\\_09095\]](#page-58-1) [\[SWS\\_Xfrm\\_CONSTR\\_09096\]](#page-58-2)

[\[SWS\\_Xfrm\\_00034\]](#page-30-4) [\[SWS\\_Xfrm\\_00036\]](#page-34-0) [\[SWS\\_Xfrm\\_00037\]](#page-35-0) [\[SWS\\_Xfrm\\_00038\]](#page-35-1) [\[SWS\\_Xfrm\\_00039\]](#page-37-0) [\[SWS\\_Xfrm\\_00040\]](#page-38-0) [\[SWS\\_Xfrm\\_00041\]](#page-39-0) [\[SWS\\_Xfrm\\_00042\]](#page-40-1) [\[SWS\\_Xfrm\\_00043\]](#page-41-0) [\[SWS\\_Xfrm\\_00044\]](#page-42-0) [\[SWS\\_Xfrm\\_00045\]](#page-43-0) [\[SWS\\_Xfrm\\_00046\]](#page-44-0) [\[SWS\\_Xfrm\\_00047\]](#page-45-0) [\[SWS\\_Xfrm\\_00052\]](#page-40-2) [\[SWS\\_Xfrm\\_00053\]](#page-46-2) [\[SWS\\_Xfrm\\_00062\]](#page-31-1) [\[SWS\\_Xfrm\\_00100\]](#page-36-0) [\[SWS\\_Xfrm\\_00102\]](#page-37-1) [\[SWS\\_Xfrm\\_00103\]](#page-38-1) [\[SWS\\_Xfrm\\_00104\]](#page-43-1) [\[SWS\\_Xfrm\\_00105\]](#page-44-1) [\[SWS\\_Xfrm\\_00106\]](#page-35-2) [\[SWS\\_Xfrm\\_00107\]](#page-41-1) [\[SWS\\_Xfrm\\_00112\]](#page-33-1) [\[SWS\\_Xfrm\\_00113\]](#page-33-2) [\[SWS\\_Xfrm\\_00114\]](#page-33-3) [\[SWS\\_Xfrm\\_91001\]](#page-30-5) [\[SWS\\_Xfrm\\_91002\]](#page-32-1)

[\[SWS\\_Xfrm\\_00010\]](#page-19-1) [\[SWS\\_Xfrm\\_00011\]](#page-20-1) [\[SWS\\_Xfrm\\_00012\]](#page-20-2) [\[SWS\\_Xfrm\\_00013\]](#page-20-3)

[\[SWS\\_Xfrm\\_00026\]](#page-23-2) [\[SWS\\_Xfrm\\_00027\]](#page-23-3) [\[SWS\\_Xfrm\\_00028\]](#page-24-0) [\[SWS\\_Xfrm\\_00029\]](#page-24-1) [\[SWS\\_Xfrm\\_00030\]](#page-24-2) [\[SWS\\_Xfrm\\_00051\]](#page-23-4)

[\[SWS\\_Xfrm\\_00008\]](#page-17-0) [\[SWS\\_Xfrm\\_00049\]](#page-17-1)

[\[SWS\\_Xfrm\\_00001\]](#page-13-1) [\[SWS\\_Xfrm\\_00009\]](#page-17-3) [\[SWS\\_Xfrm\\_00054\]](#page-17-4) [\[SWS\\_Xfrm\\_00055\]](#page-18-0) [\[SWS\\_Xfrm\\_00056\]](#page-40-3) [\[SWS\\_Xfrm\\_00101\]](#page-18-1)

[\[SWS\\_Xfrm\\_00014\]](#page-20-4)

[\[SWS\\_Xfrm\\_00108\]](#page-17-2)

[\[SWS\\_Xfrm\\_00048\]](#page-21-4)

5

12 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[\[SWS\\_Xfrm\\_00002\]](#page-16-0) [\[SWS\\_Xfrm\\_00003\]](#page-16-1) [\[SWS\\_Xfrm\\_00004\]](#page-16-2) [\[SWS\\_Xfrm\\_00005\]](#page-16-3) [\[SWS\\_Xfrm\\_00006\]](#page-16-4) [\[SWS\\_Xfrm\\_00007\]](#page-16-5)

[\[SWS\\_Xfrm\\_00029\]](#page-24-1) [\[SWS\\_Xfrm\\_00030\]](#page-24-2) [\[SWS\\_Xfrm\\_00031\]](#page-25-2) [\[SWS\\_Xfrm\\_00032\]](#page-25-3) [\[SWS\\_Xfrm\\_00033\]](#page-27-2) [\[SWS\\_Xfrm\\_00050\]](#page-27-3)

[\[SWS\\_Xfrm\\_00030\]](#page-24-2)

4

**Table 6.1: Requirements Tracing**

13 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Requirement Description Satisfied by**

a fixed set of abstract errors

specific transformer class

<span id="page-12-0"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

<span id="page-12-1"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall provide

<span id="page-12-2"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

<span id="page-13-0"></span>**7 Functional Specification**

can work as well stateless.

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

maintaining a transformer state.c

<span id="page-13-1"></span>**[SWS\_Xfrm\_00001]**

255 transformers.

the RTE needs the service which a transformer provides.

Please note that stateful transformers cannot be used like a library.

A transformers takes data from the RTE, works on them and returns the output back to the RTE. It can both serialize/linearize data (transform them from a structured into a linear form) and transform (modify or extend linear data) them (e.g add a checksum).

Transformers are BSW modules in the Communication Service Cluster which provides communication services to the RTE. The transformers are executed by the RTE when

A transformer is no library because transformers can hold an internal state but they

dTransformers shall be stateful only, if the dedicated transformer functionality requires

It is possible to connect a set of transformers together into a transformer chain. The RTE coordinates the execution of the transformer chain and calls the transformers of the chain exactly in the specified order. Using that mechanism, intra-ECU and inter-ECU communcation is transformed if configured accordingly. This configuration is done in the [\[3,](#page-7-4) System Template]. The maximum length of a transformer chain is limited to

The order of transformers configured in the [\[3,](#page-7-4) System Template] represents the order on the sending side. The order on the receiving side is the inverse of the sending side.

14 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

An example of inter-ECU data transformation is shown in Figure [7.1.](#page-14-0)

<span id="page-14-0"></span>**Figure 7.1: Transformer Example for Inter-ECU Communication**

In this example, a SWC sends complex data which are transformed using a transformer chains with two transformers. Transformer 1 serializes the data and Transformer 2 simply transforms them. On the receiver side, the same transformer chain is executed in reverse order with the respective retransformers. From the SWC's point of view it is totally transparent for them which transformer are used or whether transformers are

15 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

Retransformer 1

ECU 1 Sending Application ECU 2 SWC

Transformer 1

used at all.

RTE

Transformer 2 Retransformer 2

**Com**

AUTOSAR CP R24-11

Receiving Application SWC

RTE

**Com**

A further example of data transformation is shown in Figure [7.2.](#page-15-0) Here the use-case of intra-ECU data transformation is addressed.

Descriptor Job finished feedback Trigger

**Transformer**

**Transformer** PR-Port PR-Port

<span id="page-15-0"></span>DataPrototypeMapping

**Figure 7.2: Transformer Example for Intra-ECU Communication**

The shown intra-ECU transformer is used for converting different representations of

In general transformers have to specify their output format to enable remote ECUs or hardware-dependent BSW modules to correctly work with the transformed data. For

Please be aware that AUTOSAR currently doesn't specify any transformer which only serializes the payload and adds no header in front. The SOME/IP Transformer can serialize all kinds of data but it always adds a partial SOME/IP header in front of the

16 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

data structures between the [NvBlockSwComponentType](#page-74-0) and the DCM.

that, the serialized (on-wire) format has to be fixed.

**Appl-SW-C::<Fid>** (Appl.-Comp-Type)

**NVRAM-SW-C::NV** (Appl-Comp-Type)

Block

- data VariableDataPrototype

S/R-Interface

PR-Port

**Note:**

data.

PR-Port

Parameter/NVRAM

AUTOSAR CP R24-11

**DCM-SW-C::DCM** (ServiceCompType)

S/R-Interface

-uint8-array

<span id="page-16-0"></span>**[SWS\_Xfrm\_00002]**

<span id="page-16-1"></span>**[SWS\_Xfrm\_00003]**

<span id="page-16-2"></span>**[SWS\_Xfrm\_00004]**

<span id="page-16-3"></span>**[SWS\_Xfrm\_00005]**

<span id="page-16-4"></span>**[SWS\_Xfrm\_00006]**

<span id="page-16-5"></span>**[SWS\_Xfrm\_00007]**

longer than expected.

be fixed.c

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

*Upstream requirements:* [SRS\\_Xfrm\\_00008](#page-12-0)

dA transformer shall clearly define the padding of data.c

be "hardcoded" in the transformer implementation.

sented by the byte array if it is a serializer.c

dA transformer shall clearly define the data semantics.c

complex data if it is a serializer.c

ter encoding for textual data, etc.)

dA transformer shall consider that the target ECU might have a different architecture than the sender ECU (e.g. 8/16/32bit, little/big endian, etc.) so the on-wire format shall

dA transformer shall clearly define the ordering of the contained data elements in the

(i.e. representation of data values, e.g. two's complement for signed integers, charac-

dA transformer shall clearly define the source (=target) data type of the data repre-

All of this information is available statically during RTE generation and can therefore

A transformer gets its input data via a pointer which destination can vary in length. Therefore, an implementation of a transformer has to cope with input data which are

17 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

This is determined by the connected [PortPrototype](#page-75-1)/[SystemSignal](#page-78-0).

dA transformer shall clearly define endianness of multi-byte words.c

<span id="page-17-0"></span>**[SWS\_Xfrm\_00008]**

the expected fraction.c

<span id="page-17-1"></span>**[SWS\_Xfrm\_00049]**

<span id="page-17-2"></span>**[SWS\_Xfrm\_00108]**

<span id="page-17-3"></span>**[SWS\_Xfrm\_00009]**

<span id="page-17-4"></span>**[SWS\_Xfrm\_00054]**

also [SWS\_Rte\_07420]).c

*Upstream requirements:* [SRS\\_Xfrm\\_00005](#page-11-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00005](#page-11-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00005](#page-11-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

until the end of the transformer chain.

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

dThe way to deal with unexpected data shall be specified by the transformer specific SWS. In general the transformer shall discard the unexpected data but shall tolerate

This also includes the configurability of the [PortInterfaceMapping](#page-75-2) where it can be

dAn implementation of a transformer shall be able to cope with NULL\_PTR as input

dA transformer which is called with NULL\_PTR as input data shall not change the output buffer unless the transformer invocation shall trigger an autonomous error reaction (see

dA transformer shall be implemented re-entrant because there exist valid configura-

This is independent whether the transformer keeps internal state or not. An explicit

It is possible to configure for a transformer (which is not the first in the the transformer chain of the sending side) to have access to the original data sent by the SWC. This is only supported for the non-first transformers on the sending/calling side (down from SWC to Rte), not for those on the receiving/called side (up from Rte to SWC). This configuration can be set in the [\[3,](#page-7-4) System Template]. The RTE ensures that the original data (which still are placed in the context of the SWC) are not modified by the SWC

dIf a [VariableDataPrototype](#page-80-0) is mapped to multiple [ISignal](#page-69-0)s which referr to [DataTransformation](#page-68-0)s and if those [DataTransformation](#page-68-0)s referr to the same [TransformationTechnology](#page-79-1)s at the beginning of their list of ordered references [transformerChain](#page-68-1) and no [XfrmVariableDataPrototypeInstanceRef](#page-57-0)

18 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

data. The detailed behavior shall be specified in the specific transformer SWS.c

configured that a sender sends more data than the client receives.

tions which can lead to a concurrent execution of a transformer.c

synchronization mechanisms inside the transformer might be necessary.

is specified for that [TransformationTechnology](#page-79-1) and no ComBasedTransformer

As optimization those first transformers should be executed only once and the result

dIf a [Trigger](#page-79-2) is mapped to multiple [ISignal](#page-69-0)s which refer to [DataTransforma](#page-68-0)[tion](#page-68-0)s and if those [DataTransformation](#page-68-0)s refer to the same [Transformation-](#page-79-1)[Technology](#page-79-1)s at the beginning of the ordered [transformerChain](#page-68-1) and no [Xfr](#page-57-0)[mVariableDataPrototypeInstanceRef](#page-57-0) is specified for that [Transformation-](#page-79-1)[Technology](#page-79-1) and no ComBasedTransformer is included in the transformer chains,

If multiple transformer chains in case of a signal fanout in RTE have the same set of transformers at the beginning of the transformer chain, it is possible to optimize and execute those transformers only once for all transformer chains together. The result can be shared between all transformer chains. This is only possible if no ComBased-

dIf the transformer execution is optimized, the [XfrmImplementationMapping](#page-54-1) shall map all transformers which execution can be optimized to the same [BswModuleEn-](#page-64-1)

If the transformer execution is optimized, the name pattern of the transformer function cannot fulfill the requirements on the name pattern anymore because the same function

19 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

is included in the transformer chains, the execution should be optimzed.

<span id="page-18-1"></span>**[SWS\_Xfrm\_00101]**

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

the execution should be optimized.c

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

transforms data for multiple [ISignal](#page-69-0)s.

Transformer is involved.

<span id="page-18-0"></span>**[SWS\_Xfrm\_00055]**

[try](#page-64-1).c

should be taken as input for the further transformers for those [ISignal](#page-69-0)s.c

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

dA transformer which uses in-place buffering shall use the input buffer also as output

20 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

In this case, the transformation function takes just one buffer pointer argument

the [\[3,](#page-7-4) System Template] and influences the transformer's interface.

buffer. (See [\[SWS\\_Xfrm\\_00040\]](#page-38-0) and [\[SWS\\_Xfrm\\_00045\]](#page-43-0))c

Sending Application SWC

Transformer 1

Transformer 2 Transformer 3

ISignal1

<span id="page-19-0"></span>**7.1 Buffer Handling**

<span id="page-19-1"></span>**[SWS\_Xfrm\_00010]**

Receiving Application SWC

*Upstream requirements:* [SRS\\_Xfrm\\_00003](#page-11-3)

Transformer 6

Transformer 5

ISignal2

Transformer 4

Transformer 1

AUTOSAR CP R24-11

Transformer 1

Transformer 2 Transformer 3

<span id="page-20-1"></span>**[SWS\_Xfrm\_00011]**

<span id="page-20-2"></span>**[SWS\_Xfrm\_00012]**

buffer.c

the SWC.

ing.c

<span id="page-20-3"></span>**[SWS\_Xfrm\_00013]**

<span id="page-20-4"></span>**[SWS\_Xfrm\_00014]**

• Serializer

• Safety

*Upstream requirements:* [SRS\\_Xfrm\\_00003](#page-11-3)

*Upstream requirements:* [SRS\\_Xfrm\\_00003](#page-11-3)

computation are given in [SWS\_Rte\_03867].

*Upstream requirements:* [SRS\\_Xfrm\\_00003](#page-11-3)

*Upstream requirements:* [SRS\\_Xfrm\\_00003](#page-11-3)

<span id="page-20-0"></span>**7.2 Transformer Classes**

transformers are categorized into classes.

Currently, the following transformer classes are defined:

the input to the transformer and one for its output.c

dA transformer which uses out-of-place buffering shall work with two buffers: One for

dA transformer which uses out-of-place buffering shall not alter the data of the input

The Rte allocates the buffers that are used by the transformers. It calculates the needed buffer size which is needed in worst case for the output. Details for buffer

Depending on the specific place of a transformer inside the transformer chain, not all transformers are able to use in-place buffering because a transformer is not allowed modify the original data in the context of the SWC. Also the last transformer on the receiving side cannot use in-place as it has to write its result directly into the buffer of

dThe first transformer in the chain on the sending side shall use out-of-place buffering.c

dThe last transformer in the chain on the receiving side shall use out-of-place buffer-

Different kinds of transformers exist which fulfill totally different functionality. Hence the

A transformer class shall contain all transformers which provide similar functionality. At most one transformer of each transformer class shall be allowed per transformer chain.

21 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

• Security

• Custom

<span id="page-21-0"></span>**7.2.1 Serializer**

<span id="page-21-2"></span>**[SWS\_Xfrm\_00017]**

<span id="page-21-3"></span>**[SWS\_Xfrm\_00018]**

<span id="page-21-4"></span>**[SWS\_Xfrm\_00048]**

<span id="page-21-1"></span>**7.2.2 Safety**

ensure a safe data transmission.

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

SWCT\_01645] and [TPS\_SWCT\_01642].

*Upstream requirements:* [SRS\\_Xfrm\\_00001,](#page-11-4) [SRS\\_Xfrm\\_00007](#page-11-5)

return all or a subset of the deserialized data to the RTE.c

linear representation (byte array).c

Further transformer classes might be specified in future AUTOSAR releases.

which is finally transmitted to the receiver by the COM stack.

A serializer transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) or no data (Trigger communication) from the RTE and provides the resulting byte array as an [ISignal](#page-69-0) or part of [IPdu](#page-69-1),

dA serializer shall take data elements (complex or atomic) and serialize them into a

dThe serialization algorithm shall be defined for all possible complex data input.c

So called "old-world" variable-size array data types are not supported by serializer transformers, only "new-world" variable-size array data types can be transformed. For details, refer to [constr\_1387] ([\[3,](#page-7-4) System Template]), [TPS\_SWCT\_01644], [TPS\_-

dA deserializer transformer (serializer transformer on receiver side) shall be able to

The [\[4,](#page-7-5) SOME/IP Transformer] is a serializer transformer standardized by AUTOSAR.

A safety transformer protects the communication against unintentional modifications to

22 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-22-1"></span>**[SWS\_Xfrm\_00019]**

<span id="page-22-2"></span>**[SWS\_Xfrm\_00020]**

<span id="page-22-3"></span>**[SWS\_Xfrm\_00021]**

<span id="page-22-0"></span>**7.2.3 Security**

<span id="page-22-4"></span>**[SWS\_Xfrm\_00022]**

<span id="page-22-5"></span>**[SWS\_Xfrm\_00023]**

<span id="page-22-6"></span>**[SWS\_Xfrm\_00024]**

<span id="page-22-7"></span>**[SWS\_Xfrm\_00025]**

SWCs.c

fulfill the safety requirements.

SWCs.c

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

ensure security of the bus communication.

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

dA safety transformer shall protect the inter-ECU communication of safety related

dA safety transformer shall ensure the correct order of data transmissions.c

dA safety transformer shall ensure the correct content of data transmissions.c

This could be done for example by adding sequence counters and checksums which

A security transformer protects the communication against intentional modifications to

dA security transformer shall protect the inter-ECU communication of security related

dA security transformer shall ensure the authenticity of data transmissions.c

dA security transformer shall ensure the integrity of data transmissions.c

dA security transformer shall ensure the freshness of data transmissions.c

23 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

This could be done for example by adding sequence counters and checksums which

Custom transformers are not specified by AUTOSAR but can be specified by any party in the development workflow to implement a transformer which is not standardized.

The transformers return errors to the RTE which coordinates the further execution and

The RTE decides on the return codes whether to continue the execution of the trans-

There exist two different kinds of transformer errors: Soft Errors and Hard Errors. If a transformer returns a soft error, the Rte continues with the execution of the transformer chain. If a transformer returns a hard error,the Rte aborts the execution of the transformer chain because the error was so severe that there are no meaningful data for the

dIf a transformer cannot generate a valid output, it shall return a hard error.c

dIf a transformer returns a hard error, it shall leave the output buffer unchangedc

24 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

fulfill the security requirements.

<span id="page-23-1"></span>**7.3 Error Handling**

<span id="page-23-2"></span>**[SWS\_Xfrm\_00026]**

former chain or abort.

next transformer in the chain.

• 0x00: Success

<span id="page-23-3"></span>**[SWS\_Xfrm\_00027]**

<span id="page-23-4"></span>**[SWS\_Xfrm\_00051]**

The value range of errors is divided:

• 0x01 - 0x7F: Soft Errors

• 0x80 - 0xFF: Hard Errors

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-6)

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-6)

the notifications of errors up to the SWC.

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-6)

Custom transformers can be implemented as CDDs.

dTransformers shall return errors to the RTE as return codes.c

<span id="page-23-0"></span>**7.2.4 Custom**

<span id="page-24-0"></span>**[SWS\_Xfrm\_00028]**

return a soft error.c

<span id="page-24-1"></span>**[SWS\_Xfrm\_00029]**

<span id="page-24-2"></span>**[SWS\_Xfrm\_00030]**

Note:

Example:

cation.

the transformer's transformer class.c

able to deserialize a message.

hard errors in a later transformer of the chain.

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-6)

For each transformer class, a fixed error set is defined.

*Upstream requirements:* [SRS\\_Xfrm\\_00004,](#page-11-6) [SRS\\_Xfrm\\_00010](#page-12-1)

dEach transformer class shall have its own set of abstract errors.c

*Upstream requirements:* [SRS\\_Xfrm\\_00004,](#page-11-6) [SRS\\_Xfrm\\_00010,](#page-12-1) [SRS\\_Xfrm\\_00011](#page-12-2)

dIf a transformer produces an output but wants to signal warning to the SWC, it shall

dEach transformer shall return only errors which are a subset of the errors defined for

The consequences of the error handling specified here are that soft errors in early stages of a transformer chain (in execution order) might be masked by consecutive

In case the E2E transformer detects a corrupted (Wrong CRC) or masqueraded (wrong ID/CRC) message, it throws a soft error, while it is possible that the SomeIpXf will override this with a hard error if the message cannot be deserialized. So, a state transition of the E2E state machine might be masked by hard error of deserialization transformer. However, state machine state will stay INVALID as long as messages are invalid, so the INVALID state will be seen by the application once the deserializer is

In such cases, applications that want to rely on the state of E2E transformer state machine only, need to evaluate the hard errors of the deserializer properly in the appli-

25 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-25-0"></span>**7.3.1 Errors of Serializer Transformers**

*Upstream requirements:* [SRS\\_Xfrm\\_00010](#page-12-1)

**Error Name Error**

*Reserved* 0x82 -

<span id="page-25-1"></span>**7.3.2 Errors of Safety Transformers**

*Upstream requirements:* [SRS\\_Xfrm\\_00010](#page-12-1)

<span id="page-25-3"></span>**[SWS\_Xfrm\_00032] Errors of safety transformers**

**Error Name Error**

E\_SER\_WRONG\_PROTOCOL\_

E\_SER\_WRONG\_INTERFACE\_

VERSION

VERSION

c

d

d

<span id="page-25-2"></span>**[SWS\_Xfrm\_00031] Errors of serializer transformers**

**Code**

0x86

E\_OK 0x00 – Serialization was successful.

**Error Type**

E\_NO\_DATA 0x01 Soft No data available which can be deserialized.

E\_SER\_GENERIC\_ERROR 0x81 Hard A generic not precisely detailed error occured.

E\_SER\_WRONG\_MESSAGE\_TYPE 0x8a Hard The received message type was not expected.

**Description**

Hard These are reserved to be compliant with SOME/IP which defines errors with these values that don't relate to serialization and thus can't be created by a transformer.

0x87 Hard The version of the receiving transformer didn't match the

0x88 Hard Interface version of serialized data is not supported.

able to produce an output.

sending transformer.

*Reserved* 0x80 Hard This is reserved to avoid number clashes for autonomous error reactions.

E\_SER\_MALFORMED\_MESSAGE 0x89 Hard The received message is malformed. The transformer is not

**Code**

E\_SAFETY\_VALID\_REP 0x01 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_SEQ 0x02 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_ERR 0x03 Soft The data are valid according to safety,

E\_SAFETY\_VALID\_NND 0x05 Soft Communication is valid according to

E\_SAFETY\_NODATA\_OK 0x20 Soft No data are available since initialization

26 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

E\_OK 0x00 - The communication is safe.

**Error Type**

**Description**

were received.

of transformer.

although data with a repeated counter

although a counter jump occurred.

although the check itself failed.

safety, but no new data received.

counter was received.

**Description**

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

be used because a check failed.

erties could not be checked (state or status cannot be determined) but nonprotected output data could be pro-

E2EStateMachine disabled.

E2EStateMachine disabled.

E2EStateMachine disabled.

abled E2E check.

duced nonetheless.

of transformer.

were received.

**Error Name Error**

**Code**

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

E\_SAFETY\_NOSM\_SEQ 0x62 Soft A counter jump occurred.

E\_SAFETY\_NOSM\_ERR 0x63 Soft The data are invalid and cannot

E\_SAFETY\_NOSM\_NND 0x65 Soft No new data available.

E\_SAFETY\_NOSM\_DEC 0x66 Soft Disabled E2E State machine and dis-

E\_SAFETY\_SOFT\_RUNTIMEERROR 0x77 Soft A runtime error occured, safety prop-

27 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Error Type**

AUTOSAR CP R24-11

tion of transformer because a repeated

of transformer and a counter jump oc-

tion of transformer. Therefore the check

them but some with a repeated counter

them, additionally a counter jump oc-

them, additionally no new data re-

because a repeated counter was re-

them, additionally a check failed.

data could be produced.

**Description**

**Error Name Error**

<span id="page-27-0"></span>**7.3.3 Errors of Security Transformers**

*Upstream requirements:* [SRS\\_Xfrm\\_00010](#page-12-1)

**Error Name Error**

<span id="page-27-1"></span>**7.3.4 Errors of Custom Transformers**

*Upstream requirements:* [SRS\\_Xfrm\\_00010](#page-12-1)

**Error Name Error**

<span id="page-27-3"></span>**[SWS\_Xfrm\_00050] Errors of custom transformers**

<span id="page-27-2"></span>**[SWS\_Xfrm\_00033] Errors of security transformers**

**Code**

**Code**

0x01 - 0x7F

0x80 - 0xFF

E\_OK 0x00 - No error occured.

**Error Type**

28 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

E\_SEC\_NOT\_FRESH 0x02 Soft The data was not fresh.

E\_OK 0x00 - The communication is secure.

c

d

c

d

c

Note:

Library.

**Code**

E\_SAFETY\_HARD\_RUNTIMEERROR 0xFF Hard A runtime error occured, safety proper-

E\_E2E\_HARD\_SAFETY\_ERR 0x8d Hard Not further specified E2E error

The values 0x04, 0x24, 0x34 and 0x44 are already reserved due to internal use of E2E

**Error Type**

E\_SEC\_NOT\_AUTH 0x01 Soft The data was not authenticated correctly.

**Description**

**Description**

Soft A transformer specific soft error occured.

Hard A transformer specific hard error occured.

**Error Type**

AUTOSAR CP R24-11

ties could not be checked and **no** output

<span id="page-28-0"></span>**7.4 Error Classification**

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-11-7)

[SWS\_BSW\_00102] totally written in uppercase.

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

<span id="page-28-2"></span>**7.4.2 Runtime Errors**

There are no runtime errors.

<span id="page-28-3"></span>**7.4.3 Production Errors**

There are no production errors.

<span id="page-28-4"></span>**7.4.4 Extended Production Errors**

<span id="page-28-5"></span>**[SWS\_Xfrm\_00061] Definiton of development errors in module Xfrm**

*Type of error Related error code Error value*

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

where MIP is the Module Implementation Prefix of the transformer as defined in

This chapter list and specifies the Extended Production Errors for transformers.

29 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

<span id="page-28-1"></span>**7.4.1 Development Errors**

d

Init

c

selected

<span id="page-29-0"></span>**7.4.4.1 XFRM\_E\_MALFORMED\_MESSAGE**

d

*Detection Criteria:*

<span id="page-29-3"></span>**[SWS\_Xfrm\_00071]**

*Time Required:* N/A

<span id="page-29-1"></span>**7.5 Error Notification**

Defined in [\[2,](#page-7-3) SWS BSW General].

*Secondary Parameters:*

c

<span id="page-29-2"></span>**[SWS\_Xfrm\_00070] Extended Production Errors of transformer**

message content.

*Short Description:* Transformer not able to produce output due to malformed

*Long Description:* The data handed over to the transformer was malformed. The

input because it was malformed.

transformer.

dThe Extended Production Error XFRM\_E\_MALFORMED\_MESSAGE shall exist for every

30 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

transformer was not able to produce an output based on the

Fail The format of the transformer's input doesn't

Pass The format of the transformer's input conforms to

conform to the specification of the specific

the specification of the specific transformer.

*Upstream requirements:* [SRS\\_BSW\\_00466,](#page-11-8) [SRS\\_BSW\\_00469](#page-11-9)

N/A

*Monitor Frequency:* On every execution of transformer.

*Upstream requirements:* [SRS\\_BSW\\_00466,](#page-11-8) [SRS\\_BSW\\_00469](#page-11-9)

transformer which has [XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-62-1) set.c

*Error Name:* XFRM\_E\_MALFORMED\_MESSAGE

<span id="page-30-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

transformer's Module Interlink Types Header file.c

*Module Header File Imported Type*

Rte Rte.h Rte\_Cs\_TransactionHandleType

<span id="page-30-3"></span>**[SWS\_Xfrm\_00060] Definition of datatype {Mip}\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-11-11) [SRS\\_BSW\\_00441](#page-11-12)

<span id="page-30-6"></span>implementation specific *Type* –

*Comment* –

Module Interlink Types Header file, see [SWS\_Rte\_07503].

A transformer shall further use the types defined in the following table.

<span id="page-30-5"></span>**[SWS\_Xfrm\_91001] Definition of imported datatypes of module Xfrm**

dA transformer shall use the [ImplementationDataType](#page-73-0)s defined by RTE in the

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

Std\_Types.h Std\_TransformerForwardCode (draft)

5

31 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

<span id="page-30-1"></span>**8.1 Imported types**

<span id="page-30-4"></span>**[SWS\_Xfrm\_00034]**

d

Std

c

d

*Elements*

<span id="page-30-2"></span>**8.2 Type definitions**

*Name* {Mip}\_ConfigType

*Kind* Structure

4

This section defines the generic interfaces of all transformers. These are detailed by

dThe name pattern transformerId should be used for the APIs which belong to the

• Com\_<ComSignalName> if no [XfrmVariableDataPrototypeInstanceRef](#page-57-0) exists in the [XfrmImplementationMapping](#page-54-1) and [XfrmISignalRef](#page-61-0) is used in

• Com\_<ComSignalGroupName> if no [XfrmVariableDataPrototypeIn](#page-57-0)[stanceRef](#page-57-0) exists in the [XfrmImplementationMapping](#page-54-1) and [XfrmISignal-](#page-61-1)[GroupRef](#page-61-1) is used in [XfrmSignal](#page-59-1) and the data are sent/received using Com

• LdCom\_<LdComIpduName> if no [XfrmVariableDataPrototypeIn](#page-57-0)[stanceRef](#page-57-0) exists in the [XfrmImplementationMapping](#page-54-1) and the data

• <ComponentName>\_<p>\_<o> if [XfrmVariableDataPrototypeIn-](#page-57-0)

• <ComponentName> is the [shortName](#page-76-0) of the [SwComponentPrototype](#page-78-1) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-57-0).

• <p> is the [shortName](#page-76-0) of the [PortPrototype](#page-75-1) which describes the context of [XfrmVariableDataPrototypeInstanceRef](#page-57-0). (This is comparable to p used

• <o> is the [shortName](#page-76-0) of the [VariableDataPrototype](#page-80-0) referenced by [Xfrm-](#page-57-0)[VariableDataPrototypeInstanceRef](#page-57-0). (This is comparable to o used in the

• <ComSignalName> is the [shortName](#page-76-0) of ComSignal which references the [ISignal](#page-69-0) (using ComSystemTemplateSystemSignalRef that references

32 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[BswModuleEntry](#page-64-1) referenced from a [XfrmImplementationMapping](#page-54-1):

[XfrmSignal](#page-59-1) and the data are sent/received using Com module.

*Description* This is the type of the data structure containing the initialization data for the transformer.

*Available via* <Mip>.h

<span id="page-31-0"></span>**8.3 Function definitions**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

<span id="page-31-1"></span>**[SWS\_Xfrm\_00062]**

module.

where

[stanceRef](#page-57-0) exists.

in the RTE APIs.)

RTE APIs.)

the specifications of the specific transformer modules.

are sent/received using LdCom module.

c

[ISignalToIPduMapping](#page-72-0) which references the [ISignal](#page-69-0)) that references the

• <ComSignalGroupName> is the [shortName](#page-76-0) of ComSignalGroup which references the [ISignalGroup](#page-71-0) (using ComSystemTemplateSignalGroupRef that references [ISignalToIPduMapping](#page-72-0) which references the [ISignalGroup](#page-71-0))

• <LdComIpduName> is the [shortName](#page-76-0) of LdComIPdu which references the [ISignal](#page-69-0) (using LdComSystemTemplateSignalRef that references [ISignalToIPduMapping](#page-72-0) which references the [ISignal](#page-69-0)) that references the

The name pattern for transformerId is not necessary from the technical point of view to get the transformer working but defines a reliable pattern which simplifies the

The signature of the transformer function also depends on the configuration parameter [XfrmVariableDataPrototypeInstanceRef](#page-57-0). If this parameter is used, the SWC,

This also leads to the generation of multiple transformer functions for one [XfrmSignal](#page-59-1) if the same [ISignal](#page-69-0) or [ISignalGroup](#page-71-0) is referenced by several [XfrmImplementa-](#page-54-1)

<span id="page-32-1"></span>**[SWS\_Xfrm\_91002] Definition of API function <Mip>\_ExtractProtocolHeader**

5

33 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

port and data element influence the name of the transformer signature.

[DataTransformation](#page-68-0).

[DataTransformation](#page-68-0).

<span id="page-32-4"></span><span id="page-32-3"></span><span id="page-32-2"></span><span id="page-32-0"></span>**8.3.1 <Mip>\_ExtractProtocolHeaderFields**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_ExtractProtocolHeaderFields

)

*Service ID [hex]* 0x5

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType <Mip>\_ExtractProtocolHeaderFields ( const uint8\* buffer, uint32 bufferLength,

> Std\_MessageTypeType\* messageType, Std\_MessageResultType\* messageResult

c

understandability.

[tionMapping](#page-54-1)s.

**Fields**

d

that references the [DataTransformation](#page-68-0).

4

bufferLength Length of the buffer

*Return value* Std\_ReturnType E\_OK: Relevant protocol header fields have been extracted

successfully.

communication (i.e., REQUEST and RESPONSE and OK and ERROR).

header. *Description* Function to extract the relevant protocol header fields of the message and the type of the

dThe function [<Mip>\\_ExtractProtocolHeaderFields](#page-32-2) specified in [\[SWS\\_Xfrm\\_91002\]](#page-32-1) shall exist in case the respective transformer processes relevant protocol header fields related to the type of a message and the type of the message result. – This function shall extract this information and provide it in a

dThe function [<Mip>\\_ExtractProtocolHeaderFields](#page-32-2) specified in [\[SWS\\_Xfrm\\_91002\]](#page-32-1) shall return E\_NOT\_OK in case of an error (e.g., parsing error) during extraction. Neither [messageType](#page-32-3) nor [messageResult](#page-32-4) shall be modified

dThe function [<Mip>\\_ExtractProtocolHeaderFields](#page-32-2) specified in

34 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

messageType Canonical representation of the message type (extracted from the transformers protocol header).

messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

message result of a transformer. - At the time being, this is limited to the types used for C/S

E\_NOT\_OK: An error occurred during parsing of the protocol

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* <Mip>.h

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

<span id="page-33-4"></span><span id="page-33-0"></span>**8.3.2 <Mip>\_<transformerId>**

[\[SWS\\_Xfrm\\_91002\]](#page-32-1) shall return E\_OK otherwise.c

canonical representation via its output arguments.c

<span id="page-33-1"></span>**[SWS\_Xfrm\_00112]**

<span id="page-33-2"></span>**[SWS\_Xfrm\_00113]**

<span id="page-33-3"></span>**[SWS\_Xfrm\_00114]**

in this case.c

*Parameters (in)*

*Parameters (out)*

c

<span id="page-34-0"></span>**[SWS\_Xfrm\_00036] Definition of API function <Mip>\_<transformerId>**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_<transformerId>

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* <Mip>.h

00186]).

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

RTE

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_<transformerId> (

)

uint8\* buffer, uint32\* bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

communication.

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of Sender/Receiver

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00036\]](#page-34-0) exists on the sender side for each trans-

35 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

formed Sender/Receiver communication which uses transformation.

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

d

c

where

<span id="page-35-0"></span>**[SWS\_Xfrm\_00037]**

[rayElementMapping](#page-76-1).c

[DataTransformation](#page-67-1).c

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

<span id="page-35-2"></span>**[SWS\_Xfrm\_00106]**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> (

)

uint8\* buffer, uint32\* bufferLength,

dThe function [<Mip>\\_<transformerId>](#page-33-4) specified in [\[SWS\\_Xfrm\\_00036\]](#page-34-0) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTransfor](#page-68-0)[mation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [SystemSignal](#page-78-0) which is referenced by [SenderReceiver-](#page-78-2)[ToSignalMapping](#page-78-2), a [SenderRecRecordElementMapping](#page-77-1) or a [SenderRecAr-](#page-76-1)

dThe function [<Mip>\\_<transformerId>](#page-33-4) specified in [\[SWS\\_Xfrm\\_00036\]](#page-34-0) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTransfor](#page-68-0)[mation](#page-68-0) is referenced by an [DataPrototypeMapping](#page-67-0) in the role [firstToSecond-](#page-67-1)

<span id="page-35-1"></span>**[SWS\_Xfrm\_00038] Definition of API function <Mip>\_<transformerId>**

[Std\_ReturnType returnValue], [<paramtype> data\_1, ... <paramtype> data\_n]

[const <datatype>\* csTransactionHandle],

const Rte\_Cs\_TransactionHandleType\* TransactionHandle,

requests.

5

36 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

returnValue Return value of the server runnable which needs to be

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType. TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

has at least one PossibleError defined.

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTransactionHandleImplementationDataTypeRef which

sequenceCounter) needed to differentiate between multiple

transformed on server side for transmission to the calling client. This argument is only available for serializers of the response of a Client/Server communication and if the ClientServerOperation

4

bufferLength Used length of the buffer

outputs a uint8 array containing the transformed data.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• datatype is data type corresponding to the [ImplementationDataType](#page-73-0) referenced by [XfrmCSTransactionHandleImplementationDataTypeRef](#page-55-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Please note that both the IN and IN/OUT arguments of the [ClientServerOpera](#page-66-0)[tion](#page-66-0) which are transformed are IN arguments from the transformer's point of view

dIf the value of the returnValue parameter is inside the range of hard errors (0x80- 0xFF), the implementation of [\[SWS\\_Xfrm\\_00038\]](#page-35-1) shall ignore the values of the [ClientServerOperation](#page-66-0)'s arguments data\_1, ..., data\_n as they are not filled

37 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

because both are only read by the transformer and not written.

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

... ...

*Parameters (inout)* None

*Available via* <Mip>.h

00186]).

BSW\_00102]

<span id="page-36-0"></span>**[SWS\_Xfrm\_00100]**

with meaningful values.c

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

RTE

*Parameters (out)*

c

where

data\_1 Client/Server operation argument which shall be transformed (in

data\_n Client/Server operation argument which shall be transformed (in

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

communication. It takes the operation arguments and optionally the return value as input and

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

the same order as in the corresponding interface)

the same order as in the corresponding interface)

<span id="page-37-0"></span>**[SWS\_Xfrm\_00039]**

d

c

where

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_<transformerId>

*Service ID [hex]* 0x03

*Available via* <Mip>.h

BSW\_00102]

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* uint8 <Mip>\_<transformerId> (

events.

)

uint8\* buffer, uint32\* bufferLength

[ToSignalMapping](#page-67-2) in the [callSignal](#page-67-3) or [returnSignal](#page-67-4).c

<span id="page-37-1"></span>**[SWS\_Xfrm\_00102] Definition of API function <Mip>\_<transformerId>**

bufferLength Used length of the buffer

*Description* This function is the interface of the first transformer in a transformer chain of external trigger

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00102\]](#page-37-1) exists on the trigger source side for each

38 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

transformed external trigger event which uses transformation.

dThe function [<Mip>\\_<transformerId>](#page-33-4) specified in [\[SWS\\_Xfrm\\_00038\]](#page-35-1) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTrans](#page-68-0)[formation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [SystemSignal](#page-78-0) which is referenced by [ClientServer-](#page-67-2)

> buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

> The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x01 - 0xff: Specific errors

<span id="page-38-1"></span>**[SWS\_Xfrm\_00103]**

d

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_<transformerId>

*Syntax* uint8 <Mip>\_<transformerId> (

)

Fields

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength, [<paramtype> originalData]

*Reentrancy* Non Reentrant Depends on specific transformer

extractProtocolHeader

dThe function [<Mip>\\_<transformerId>](#page-33-4) specified in [\[SWS\\_Xfrm\\_00102\]](#page-37-1) shall exist for the first referenced [TransformationTechnology](#page-79-1) in the ordered [transformer-](#page-68-1)[Chain](#page-68-1) of a [DataTransformation](#page-68-0) if the [DataTransformation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [Sys-](#page-78-0)

[Std\_TransformerForwardCode forwardedCode],

Forwarding.

transformer.

5

39 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

ProtocolHeaderFields.

inputBuffer This argument only exists for transformers configured for

[const <datatype>\* csTransactionHandle],

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields],

forwardedCode Optional forwarded transformer code. This argument only exists if

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType.

inputBufferLength This argument holds the length of the transformer's input data (in the inputBuffer argument).

originalData These arguments only exists for transformers on the sending side

the corresponding PortPrototype is referenced by PortAPIOption with transformerStatusForwarding set to transformerStatus

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTransactionHandleImplementationDataTypeRef which

out-of-place transformation. It holds the input data for the

• This denotes the data element represented by the VariableData Prototype if a Sender/Receiver communication is transformed. • This denotes all arguments of the ClientServerOperation if a

that are configured for access to the original data.

Client/Server communication is transformed.

Optional pointer to the function that shall be used to extract relevant protocol header fields of a previous transformer in the transformer chain. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmTransformerClassExtract

[temSignal](#page-78-0) which is referenced by a [TriggerToSignalMapping](#page-80-2).c

<span id="page-38-0"></span>**[SWS\_Xfrm\_00040] Definition of API function <Mip>\_<transformerId>**

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. This parameter points to the buffer with the output of the previous transformer. If the current transformer has a headerLength different from 0, the output data of the previous transformer begin at position headerLength.

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

4 *Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

bufferLength Used length of the buffer

*Description* This function is the interface of a transformer which is not the first transformer in a transformer chain of Sender/Receiver or Client/Server communication.

• datatype is data type corresponding to the [ImplementationDataType](#page-73-0) referenced by [XfrmCSTransactionHandleImplementationDataTypeRef](#page-55-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element after all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

dThe function [<Mip>\\_<transformerId>](#page-33-4) specified in [\[SWS\\_Xfrm\\_00040\]](#page-38-0) shall exist for the non-first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTransfor-](#page-68-0)

40 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[mation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2).c

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

*Parameters (out)*

c

where

*Available via* <Mip>.h

00186]).

BSW\_00102]

<span id="page-39-0"></span>**[SWS\_Xfrm\_00041]**

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

RTE

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

<span id="page-40-2"></span>**[SWS\_Xfrm\_00052]**

[uleEntryRef](#page-56-0).c

used on receiver side.

<span id="page-40-3"></span>**[SWS\_Xfrm\_00056]**

d

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00006](#page-11-1)

<span id="page-40-0"></span>**8.3.3 <Mip>\_Inv\_<transformerId>**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_Inv\_<transformerId>

)

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

dEach function that satisfies the name pattern [<Mip>\\_<transformerId>](#page-33-4) (independent from the position in the transformer chain) shall implement its [BswModuleEntry](#page-64-1) which has the same [shortName](#page-76-0) and is referenced by [XfrmTransformerBswMod-](#page-56-0)

That means that [XfrmTransformerBswModuleEntryRef](#page-56-0) has to exist in any case if this transformer is used on sender side. It can only be omitted if the transformer is only

dIf the transformer execution is optimized and one function transforms data (independent from the position in the transformer chain) for multiple [ISignal](#page-69-0)s, the <sigName> of the functions name pattern ([<Mip>\\_<transformerId>](#page-33-4)) may be any [shortName](#page-76-0)

<span id="page-40-1"></span>**[SWS\_Xfrm\_00042] Definition of API function <Mip>\_Inv\_<transformerId>**

*Parameters (out)* dataElement Data element which is the result of the transformation and

5

41 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

buffer Buffer allocated by the RTE, where the still serialized data are

bufferLength Used length of the buffer. If executeDespiteDataUnavailability is

transformer, the length will be equal to 0.

contains the deserialized data element

stored by the Rte. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer,

set to true and the RTE cannot provide data as input to the

it will hand over a NULL pointer to the transformer.

of any [ISignal](#page-69-0) which is transformed by that [BswModuleEntry](#page-64-1).c

4

*Description* This function is the interface of a first transformer in a transformer chain of Sender/Receiver

0x01 - 0xff: Specific errors

communication (this is the last executed transformer on the receiving side!).

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

dThe function [<Mip>\\_Inv\\_<transformerId>](#page-44-2) specified in [\[SWS\\_Xfrm\\_00042\]](#page-40-1) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTransfor](#page-68-0)[mation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [SystemSignal](#page-78-0) which is referenced by [SenderReceiver-](#page-78-2)[ToSignalMapping](#page-78-2), a [SenderRecRecordElementMapping](#page-77-1) or a [SenderRecAr-](#page-76-1)

dThe function [<Mip>\\_Inv\\_<transformerId>](#page-44-2) specified in [\[SWS\\_Xfrm\\_00042\]](#page-40-1) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTransfor](#page-68-0)[mation](#page-68-0) is referenced by an [DataPrototypeMapping](#page-67-0) in the role [firstToSecond-](#page-67-1)

42 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

*Available via* <Mip>.h

c

where

RTE

BSW\_00102]

<span id="page-41-0"></span>**[SWS\_Xfrm\_00043]**

[rayElementMapping](#page-76-1).c

[DataTransformation](#page-67-1).c

<span id="page-41-1"></span>**[SWS\_Xfrm\_00107]**

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

<span id="page-42-0"></span>**[SWS\_Xfrm\_00044] Definition of API function <Mip>\_Inv\_<transformerId>**

[<datatype>\* csTransactionHandle],

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Transformation successful

data\_n, and returnValue).

[Std\_ReturnType\* returnValue],

Rte\_Cs\_TransactionHandleType\* TransactionHandle,

buffer Buffer allocated by the RTE, where the still transformed data are

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType. TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTransactionHandleImplementationDataTypeRef which

sequenceCounter) needed to differentiate between multiple

transformed on server side for transmission to the calling client. This argument is only available for deserializers of the response of a Client/Server communication and if the ClientServer Operation has at least one PossibleError defined.

stored by the Rte

requests.

*Description* This function is the interface of the first transformer in a transformer chain of Client/Server

• datatype is data type corresponding to the [ImplementationDataType](#page-73-0) referenced by [XfrmCSTransactionHandleImplementationDataTypeRef](#page-55-0).

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[5,](#page-7-6) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_-

43 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

returnValue Return value of the server runnable which needs to be

0x01 - 0xff: Specific errors

communication (this is the last executed transformer on the receiving side!). It takes the constant buffer (IN parameter buffer) of length (IN parameter bufferLength which may be smaller than the maximum buffer size used by the RTE for buffer allocation) as input and outputs the operation arguments and optionally the return value (OUT parameters data\_1, ...,

data Client/Server operation argument which shall be transformed (in

the same order as in the corresponding interface)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_Inv\_<transformerId>

)

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* <Mip>.h

c

where

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength,

[<paramtype> data]

d

00485], and [SRS\_BSW\_00486]) and [\[2,](#page-7-3) SWS BSW General] (see [SWS\_BSW\_-

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

Please note that both the IN/OUT and OUT arguments of the [ClientServerOpera](#page-66-0)[tion](#page-66-0) which are transformed are OUT arguments from the transformer's point of view

dThe function [<Mip>\\_Inv\\_<transformerId>](#page-44-2) specified in [\[SWS\\_Xfrm\\_00044\]](#page-42-0) shall exist for the first reference in the list of ordered references [transformerChain](#page-68-1) from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [DataTrans](#page-68-0)[formation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [SystemSignal](#page-78-0) which is referenced by [ClientServer-](#page-67-2)

<span id="page-43-1"></span>**[SWS\_Xfrm\_00104] Definition of API function <Mip>\_Inv\_<transformerId>**

bufferLength Used length of the buffer

*Description* This function is the interface of a first transformer in a transformer chain of external trigger

44 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Return value* uint8 0x00 (E\_OK): Transformation successful

buffer Buffer allocated by the RTE, where the still serialized data are

0x01 - 0xff: Specific errors

event communication (this is the last executed transformer on the trigger sink side!).

stored by the Rte

because both are only written by the transformer and not read.

[ToSignalMapping](#page-67-2) in the [callSignal](#page-67-3) or [returnSignal](#page-67-4).c

const uint8\* buffer, uint32 bufferLength

00186]).

BSW\_00102]

<span id="page-43-0"></span>**[SWS\_Xfrm\_00045]**

d

c

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_Inv\_<transformerId>

)

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* <Mip>.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 <Mip>\_Inv\_<transformerId> (

RTE

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

This function specified in [\[SWS\\_Xfrm\\_00104\]](#page-43-1) exists on the trigger sink side for each

dThe function [<Mip>\\_Inv\\_<transformerId>](#page-44-2) specified in [\[SWS\\_Xfrm\\_00104\]](#page-43-1) shall exist for the first referenced [TransformationTechnology](#page-79-1) in the ordered [trans](#page-68-1)[formerChain](#page-68-1) of a [DataTransformation](#page-68-0) if the [DataTransformation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2) where the [ISignal](#page-69-0) references a [SystemSignal](#page-78-0) which is referenced by a [TriggerToSignalMapping](#page-80-2).c

<span id="page-44-2"></span><span id="page-44-0"></span>**[SWS\_Xfrm\_00046] Definition of API function <Mip>\_Inv\_<transformerId>**

[<datatype>\* csTransactionHandle],

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields],

ProtocolHeaderFields.

5

45 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

inputBuffer This argument only exists for transformers configured for

Optional pointer to the function that shall be used to extract relevant protocol header fields of a previous transformer in the transformer chain. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmTransformerClassExtract

out-of-place transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will

hand over a NULL pointer to the transformer.

transformed external trigger event which uses transformation.

where

d

BSW\_00102]

<span id="page-44-1"></span>**[SWS\_Xfrm\_00105]**

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Service Name* <Mip>\_Inv\_<transformerId>

)

Fields

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* uint8 <Mip>\_Inv\_<transformerId> (

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

*Reentrancy* Non Reentrant Depends on specific transformer extractProtocolHeader

the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the

are not configured for out-of-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by

- Used to tunnel the relevant information from the request to the response at the server side via the RTE. This argument only exists if the corresponding XfrmImplementationMapping has a XfrmCSTransactionHandleImplementationDataTypeRef which

configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

really were. It is possible that the length of the output is shorter

the transformer with its output. If executeDespiteData Unavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

4

*Parameters (inout)* buffer This argument is only an INOUT argument for transformers which

transformer.

*Return value* uint8 0x00 (E\_OK): Transformation successful

used by the RTE for buffer allocation.

*Parameters (out)*

*Available via* <Mip>.h

c

where

RTE

BSW\_00102]

<span id="page-45-0"></span>**[SWS\_Xfrm\_00047]**

[\[SWS\\_Xfrm\\_00062\]](#page-31-1).

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

inputBufferLength This argument holds the length of the transformer's input data (in

csTransactionHandle Optional pointer to the transaction handle for the C/S method call.

references an ImplementationDataType.

buffer This argument is only an OUT argument for transformers

stored by the transformer.

0x01 - 0xff: Specific errors

chain. It takes the output of an earlier transformer in the chain and transforms the data. The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

*Description* This function is the interface of a transformer which is not the first transformer in a transformer

• datatype is data type corresponding to the [ImplementationDataType](#page-73-0) referenced by [XfrmCSTransactionHandleImplementationDataTypeRef](#page-55-0).

• type is data type of the data element before all data conversion activities of the

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

• transformerId is the name pattern for the transformer specified in

dThe function [<Mip>\\_Inv\\_<transformerId>](#page-44-2) specified in [\[SWS\\_Xfrm\\_00046\]](#page-44-0) shall exist for the non-first reference in the list of ordered references [transformerChain](#page-68-1)

46 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

bufferLength Here, the transformer informs the Rte how large the output data

than the maximum buffer size allocated.

transformer, the length will be equal to 0.

from a [DataTransformation](#page-68-0) to a [TransformationTechnology](#page-79-1) if the [Data-](#page-68-0)[Transformation](#page-68-0) is referenced by an [ISignal](#page-69-0) in the role [dataTransformation](#page-69-2).c

dEach function that satisfies the name pattern [<Mip>\\_Inv\\_<transformerId>](#page-44-2) (independent from the position in the transformer chain) shall implement its [BswMod](#page-64-1)[uleEntry](#page-64-1) which has the same [shortName](#page-76-0) and is referenced by [XfrmInvTrans-](#page-56-1)

That means that [XfrmInvTransformerBswModuleEntryRef](#page-56-1) has to exist in any case if this transformer is used on receiver side. It can only be omitted if the transformer

<span id="page-46-1"></span>**[SWS\_Xfrm\_00058] Definition of API function <Mip>\_Init** *Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-13) [SRS\\_BSW\\_00411](#page-11-14)

[const {Mip}\\_ConfigType\\*](#page-30-6) config

*Parameters (in)* config Pointer to the transformer's configuration data.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

47 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Description* This service initializes the transformer for the further processing.

<span id="page-46-2"></span>**[SWS\_Xfrm\_00053]**

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

[formerBswModuleEntryRef](#page-56-1).c

is only used on sender side.

*Service Name* <Mip>\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <Mip>.h

BSW\_00102]

*Syntax* void <Mip>\_Init (

)

<span id="page-46-0"></span>**8.3.4 <Mip>\_Init**

d

c

where

<span id="page-47-0"></span>**8.3.5 <Mip>\_DeInit**

*Service Name* <Mip>\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <Mip>.h

BSW\_00102]

<span id="page-47-1"></span>**8.3.6 <Mip>\_GetVersionInfo**

*Service Name* <Mip>\_GetVersionInfo

*Service ID [hex]* 0x00

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void <Mip>\_GetVersionInfo (

)

*Syntax* void <Mip>\_DeInit (

void )

*Description* This service deinitializes the transformer.

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

<span id="page-47-2"></span>**[SWS\_Xfrm\_00057] Definition of API function <Mip>\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module. 5

48 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-13) [SRS\\_BSW\\_00411](#page-11-14)

d

c

d

where

<span id="page-47-3"></span>**[SWS\_Xfrm\_00059] Definition of API function <Mip>\_DeInit**

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-13) [SRS\\_BSW\\_00411](#page-11-14)

4

• Mip is the Module Implementation Prefix of the transformer as defined in [SWS\_-

*Description* This service returns the version information of the called transformer module.

Transformers have no scheduled functions applicable for all transformers.

49 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Return value* None

*Available via* <Mip>.h

BSW\_00102]

<span id="page-48-0"></span>**8.4 Callback notifications**

There are no callback notifications.

<span id="page-48-1"></span>**8.5 Scheduled functions**

<span id="page-48-2"></span>**8.6 Expected interfaces**

There are no expected interfaces.

c

where

<span id="page-49-0"></span>**9 Sequence diagrams**

There are no sequence diagrams

50 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-50-0"></span>**10 Configuration specification**

EcuC of the transformer can be generated.

<span id="page-50-1"></span>**10.1 How to read this chapter**

<span id="page-50-2"></span>**10.2 Containers and configuration parameters**

[Functional Specification](#page-13-0) and [Chapter](#page-30-0) [8](#page-30-0) [API specification.](#page-30-0)

cause the generator of a transformer has all necessary information.

SWS\_BSWGeneral]

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [Section](#page-50-1) [10.1](#page-50-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Sectin [10.2](#page-50-2) specifies the structure (containers) and the parameters of transformers.

Transformer are configured on system level in [\[3,](#page-7-4) System Template] and on software component level in [\[6,](#page-7-7) Software Component Template]. Out of this information, a basic

For details refer to the [\[2,](#page-7-3) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters for a general transformer configuration. The detailed meanings of the parameters describe [Chapter](#page-13-0) [7](#page-13-0)

Specific transformers use this EcuC and fill it with their contents. The EcuC should be created automatically based on the information of [DataTransformationSet](#page-68-2) be-

51 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

intend to leave [Section](#page-50-1) [10.1](#page-50-1) in the specification to guarantee comprehension.

XfrmDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

XfrmVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

Xfrm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

+reference

+subContainer

+container

+parameter

AUTOSAR CP R24-11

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

0..\* {ordered}

+transformerChain

AbstractImplementationDataType

ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

XfrmInvTransformerBswModuleEntryRef: EcucForeignReferenceDef destinationType = BSW-MODULE-ENTRY

XfrmCSTransactionHandleImplementationDataTypeRef: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

**Figure 10.1: AR\_EcucDef\_Xfrm**

52 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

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

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-51-0"></span>**[ECUC\_Xfrm\_00014] Definition of EcucModuleDef Xfrm** d

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-52-2"></span><span id="page-52-1"></span>transformer chain (DataTransformation) which is applied to an ISignal it is necessary to specify the BswModuleEntry which implements it. This is the container to hold these mappings.

**Module Name** Xfrm

**Post-Build Variant Support** false

**Included Containers**

<span id="page-52-0"></span>**10.2.1 XfrmGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** XfrmGeneral **Parent Container** [Xfrm](#page-52-2)

**Parameter Name** XfrmDevErrorDetect **Parent Container** [XfrmGeneral](#page-52-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

c

**Description** Configuration of the Xfrm module.

**Container Name Multiplicity Scope / Dependency**

[XfrmGeneral](#page-52-1) 1 Contains the general configuration parameters of the module. [XfrmImplementationMapping](#page-54-1) 1..\* For each transformer (TransformationTechnology) in a

**[ECUC\_Xfrm\_00012] Definition of EcucParamConfContainerDef XfrmGeneral** d

<span id="page-52-4"></span>**[ECUC\_Xfrm\_00013] Definition of EcucBooleanParamDef XfrmDevErrorDetect** d

<span id="page-52-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

53 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Description** Contains the general configuration parameters of the module.

**Parameter Name Multiplicity ECUC ID**

[XfrmDevErrorDetect](#page-52-3) 1 [\[ECUC\\_Xfrm\\_00013\]](#page-52-4) [XfrmInstanceId](#page-53-0) 1 [\[ECUC\\_Xfrm\\_00020\]](#page-53-1) [XfrmVersionInfoApi](#page-53-2) 1 [\[ECUC\\_Xfrm\\_00019\]](#page-53-3)

**Description** Switches the development error detection and notification on or off.

**Supported Config Variants** VARIANT-PRE-COMPILE

4

**Link time** –

**Post-build time** –

<span id="page-53-1"></span>**[ECUC\_Xfrm\_00020] Definition of EcucIntegerParamDef XfrmInstanceId** d

**Link time** –

**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_Xfrm\_00019] Definition of EcucBooleanParamDef XfrmVersionInfoApi** d

<span id="page-53-2"></span>• true: version information API activated • false: version information API deactivated

**Link time** –

**Post-build time** –

54 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Pre-compile time** X All Variants

<span id="page-53-0"></span>have the Id 0.

**Description** Activate/Deactivate the version information API.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XfrmInstanceId **Parent Container** [XfrmGeneral](#page-52-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XfrmVersionInfoApi **Parent Container** [XfrmGeneral](#page-52-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

<span id="page-54-0"></span>**10.2.2 XfrmImplementationMapping**

**Parent Container** [Xfrm](#page-52-2)

**Container Name** XfrmImplementationMapping

**tationMapping** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**[ECUC\_Xfrm\_00001] Definition of EcucParamConfContainerDef XfrmImplemen-**

<span id="page-54-1"></span>Transformation) which is applied to an ISignal it is necessary to specify the BswModule

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

in its protocol header that is required to distinguish between requests vs. responses and normal vs. error responses in C/S communication. Usually this shall be the TransformationTechnology with transformerClass equal to "serializer". Setting this parameter basically instructs the RTE to pass a pointer to the Mip\_ExtractProtocol HeaderFields() function of the respective transformer as an additional argument to the called transformer function. E.g., if the serializing transformer in the transformer chain is SomeIpXf and this parameter is set to SERIALIZER, then SomeIpXf\_ExtractProtocol

Entry which implements it. This is the container to hold these mappings.

**Description** For each transformer (TransformationTechnology) in a transformer chain (Data

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** XfrmTransformerClassExtractProtocolHeaderFields

**ClassExtractProtocolHeaderFields** d

**Multiplicity** 0..1

**Parent Container** [XfrmImplementationMapping](#page-54-1)

**Type** EcucEnumerationParamDef

[XfrmTransformerClassExtractProtocolHeaderFields](#page-54-2) 0..1 [\[ECUC\\_Xfrm\\_00022\]](#page-54-3) [XfrmCSTransactionHandleImplementationDataTypeRef](#page-55-0) 0..1 [\[ECUC\\_Xfrm\\_00021\]](#page-55-1) [XfrmInvTransformerBswModuleEntryRef](#page-56-1) 0..1 [\[ECUC\\_Xfrm\\_00005\]](#page-56-2) [XfrmTransformationTechnologyRef](#page-56-3) 1 [\[ECUC\\_Xfrm\\_00003\]](#page-56-4) [XfrmTransformerBswModuleEntryRef](#page-56-0) 0..1 [\[ECUC\\_Xfrm\\_00018\]](#page-56-5) [XfrmVariableDataPrototypeInstanceRef](#page-57-0) 0..1 [\[ECUC\\_Xfrm\\_00011\]](#page-57-1)

[XfrmDemEventParameterRefs](#page-62-2) 0..1 Container for the references to DemEventParameter elements

[XfrmSignal](#page-59-1) 0..1 Reference to the signal in the system description that transports

<span id="page-54-3"></span>**[ECUC\_Xfrm\_00022] Definition of EcucEnumerationParamDef XfrmTransformer**

**Description** Defines the transformerClass of the TransformationTechnology containing information

HeaderFields() will be passed as additional argument.

5

55 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-54-2"></span>the transformed data.

the safety transformer in the chain shall be

the security transformer in the chain shall be

the serializing transformer in the chain shall be

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** XfrmCSTransactionHandleImplementationDataTypeRef

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

<span id="page-55-1"></span>**[ECUC\_Xfrm\_00021] Definition of EcucForeignReferenceDef XfrmCSTransaction**

**Description** Reference to the ImplementationDataType with category STRUCTURE which defines

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

56 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

additional argument to the called transformer function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range**

c

c

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**HandleImplementationDataTypeRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [XfrmImplementationMapping](#page-54-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

SAFETY The Mip\_ExtractProtocolHeaderFields function of

called. SECURITY The Mip\_ExtractProtocolHeaderFields function of

called.

called

<span id="page-55-0"></span>the type of the C/S transaction handle. Setting this parameter basically instructs the RTE to pass a reference to a variable of exactly this ImplementationDataType as an

SERIALIZER The Mip\_ExtractProtocolHeaderFields function of

<span id="page-56-2"></span>**[ECUC\_Xfrm\_00005] Definition of EcucForeignReferenceDef XfrmInvTrans-**

<span id="page-56-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the BswModuleEntry which implements the referenced inverse transformer on the receiving/called side.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>**[ECUC\_Xfrm\_00003] Definition of EcucForeignReferenceDef XfrmTransforma-**

**Description** Reference to the TransformationTechnology in the DataTransformation of the system

**Link time** –

**Post-build time** –

<span id="page-56-5"></span>**[ECUC\_Xfrm\_00018] Definition of EcucForeignReferenceDef XfrmTransformer**

**Description** Reference to the BswModuleEntry which implements the referenced transformer on the

<span id="page-56-0"></span>5

57 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Pre-compile time** X All Variants

**Type** Foreign reference to TRANSFORMATION-TECHNOLOGY

sending/calling side.

<span id="page-56-3"></span>description for which the implementation (BswModuleEntry) shall be mapped.

**formerBswModuleEntryRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XfrmTransformationTechnologyRef **Parent Container** [XfrmImplementationMapping](#page-54-1)

**Parameter Name** XfrmTransformerBswModuleEntryRef

**Type** Foreign reference to BSW-MODULE-ENTRY

**Parent Container** [XfrmImplementationMapping](#page-54-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionTechnologyRef** d

**Value Configuration Class**

**BswModuleEntryRef** d

**Multiplicity** 0..1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Parameter Name** XfrmInvTransformerBswModuleEntryRef

**Type** Foreign reference to BSW-MODULE-ENTRY

**Parent Container** [XfrmImplementationMapping](#page-54-1)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-57-1"></span>**[ECUC\_Xfrm\_00011] Definition of EcucInstanceReferenceDef XfrmVariableData**

**Description** Instance Reference to a VariableDataPrototype in case a dedicated transformer Bsw

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

There are two use cases for the usage of the [XfrmVariableDataPrototypeIn-](#page-57-0)

1. Transformation of Intra-ECU communication (where no [ISignal](#page-69-0) is available)

For the transformation of inter-ECU communication, it is necessary to reference the [ISignal](#page-69-0) which transports the data using the [XfrmSignal](#page-59-1). If intra-ECU communication shall be transformed, no [ISignal](#page-69-0) can be referenced. Therefore it is mandatory

58 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

to reference the [VariableDataPrototype](#page-80-0) of the affected SWC.

2. SWC and port specific transformer functions when one transformer per [ISignal](#page-69-0) is not sufficient. This is the case for E2E protected communication with multiple

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context:

<span id="page-57-0"></span>ModuleEntry is required per VariableDataPrototype access.

SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XfrmVariableDataPrototypeInstanceRef

**Parent Container** [XfrmImplementationMapping](#page-54-1)

**Multiplicity Configuration Class**

**PrototypeInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

receivers on the same ECU.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

[stanceRef](#page-57-0):

<span id="page-58-0"></span>**[SWS\_Xfrm\_CONSTR\_09094]**

[totypeInstanceRef](#page-57-0).c

<span id="page-58-2"></span>**[SWS\_Xfrm\_CONSTR\_09096]**

<span id="page-58-1"></span>**[SWS\_Xfrm\_CONSTR\_09095]**

[nentType](#page-64-2).c

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

*Upstream requirements:* [SRS\\_Xfrm\\_00001](#page-11-4)

dIf there exists a [XfrmImplementationMapping](#page-54-1) which references an [ISignal](#page-69-0) or [ISignalGroup](#page-71-0) *sig1* and contains the optional parameter [XfrmVariableDat](#page-57-0)[aPrototypeInstanceRef](#page-57-0), all [XfrmImplementationMapping](#page-54-1)s which reference the same [ISignal](#page-69-0) or [ISignalGroup](#page-71-0) *sig1* shall contain a [XfrmVariableDataPro-](#page-57-0)

This means, if [XfrmVariableDataPrototypeInstanceRef](#page-57-0) is used for one trans-

For E2E protected communication the E2E protection and its verification take place within the E2E transformers. If multiple receivers of the same E2E protected [ISignal](#page-69-0) are located within the same ECU, it is not sufficient to provide one transformer function for verification of the E2E protection on the receiver side. If only one transformer function for the E2E verification would be used for multiple receivers, the same data element would be checked multiple times and the E2E transformer would treat the unchanged sequence number as data duplicates. In this case it is necessary that every local receiver has an own E2E state machine provided to make sure that the accesses to the received data by one receiver don't influence the E2E verification of the data during access by other local receivers of the same data. This can only be realized by providing multiple (port specific) transformer functions for the same [ISignal](#page-69-0). So

Currently, E2E is the only supported use case for multiple transformer functions of the same [ISignal](#page-69-0). Due to that multiple transformer functions for port specific transformers are currently only supported for Sender/Receiver communication. The same mechanism can be used in any use case where port specific internal transformer states are needed for Sender/Receiver communication, not only for E2E protected data.

In this case for every [VariableDataPrototype](#page-80-0) referenced by [XfrmVariableDat-](#page-57-0)

dIf no [XfrmSignal](#page-59-1) exists and hence no [ISignal](#page-69-0) or [ISignalGroup](#page-71-0) is referenced, [XfrmVariableDataPrototypeInstanceRef](#page-57-0) shall be used to reference the in-

dThe [XfrmVariableDataPrototypeInstanceRef](#page-57-0) shall refer to the instance of a [VariableDataPrototype](#page-80-0) which belongs to a subclass of an [AtomicSwCompo-](#page-64-2)

59 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[aPrototypeInstanceRef](#page-57-0) a specific transformer function will be generated.

stance of the [VariableDataPrototype](#page-80-0) which data shall be transformed.c

former in a chain, it also has to be used for all other transformers in that chain.

every transformer function can maintain its own internal E2E state.

Identifiable

0..1

FibexElement UploadableDesignElement

ISignalGroup

+comBasedSignalGroupTransformation

«atpVariation,atpSplitable»

XfrmISignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-GROUP

+reference

XfrmISignalGroupRefChoice: EcucParamConfContainerDef

+choice

lowerMultiplicity = 0 upperMultiplicity = 1

DataTransformation

FibexElement UploadableDesignElement

> +iSignal 0..\*

ISignal

XfrmISignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL

«atpVariation,atpSplitable»

0..1

**Container Name** XfrmSignal

**Configuration Parameters**

**No Included Parameters**

**Parent Container** [XfrmImplementationMapping](#page-54-1)

+dataTransformation

<span id="page-59-1"></span>**Figure 10.2: AR\_EcucDef\_XfrmSignal**

**[ECUC\_Xfrm\_00002] Definition of EcucParamConfContainerDef XfrmSignal** d

**Description** Reference to the signal in the system description that transports the transformed data.

60 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

+reference

XfrmISignalRefChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+choice

This means that [XfrmVariableDataPrototypeInstanceRef](#page-57-0) shall referr to a port

XfrmSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XfrmSignalChoice: EcucChoiceContainerDef

+subContainer

of a composition.

<span id="page-59-0"></span>**10.2.3 XfrmSignal**

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Included Containers**

**No Included Parameters**

**GroupRefChoice** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Choices**

c

c

c

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Container Name** XfrmISignalGroupRefChoice

**Parent Container** [XfrmSignalChoice](#page-60-0)

**Choice Container Name** XfrmSignalChoice **Parent Container** [XfrmSignal](#page-59-1)

[XfrmSignalChoice](#page-60-0) 1 Choice whether an ISignal or an ISignalGroup shall be

**Description** Choice whether an ISignal or an ISignalGroup shall be referenced.

<span id="page-60-0"></span>referenced.

**[ECUC\_Xfrm\_00006] Definition of EcucChoiceContainerDef XfrmSignalChoice** d

[XfrmISignalGroupRefChoice](#page-60-1) 0..1 Reference to the ISignalGroup in the system description that

[XfrmISignalRefChoice](#page-61-2) 0..1 Reference to the ISignal in the system description that transports

**[ECUC\_Xfrm\_00009] Definition of EcucParamConfContainerDef XfrmISignal**

61 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Description** Reference to the ISignalGroup in the system description that transports the

transformed data.

**Parameter Name Multiplicity ECUC ID**

[XfrmISignalGroupRef](#page-61-1) 1 [\[ECUC\\_Xfrm\\_00010\]](#page-61-3)

transports the transformed data.

<span id="page-60-1"></span>the transformed data.

<span id="page-61-3"></span>**[ECUC\_Xfrm\_00010] Definition of EcucForeignReferenceDef XfrmISignalGroup**

**Pre-compile time** X All Variants

**Description** Reference to the ISignalGroup in the system description that transports the

**Link time** –

<span id="page-61-2"></span>**Post-build time** –

**[ECUC\_Xfrm\_00007] Definition of EcucParamConfContainerDef XfrmISignalRef**

**Description** Reference to the ISignal in the system description that transports the transformed data.

<span id="page-61-4"></span>**[ECUC\_Xfrm\_00008] Definition of EcucForeignReferenceDef XfrmISignalRef** d

**Description** Reference to the ISignal in the system description that transports the transformed data.

62 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Link time** –

**Post-build time** –

<span id="page-61-0"></span>**Pre-compile time** X All Variants

<span id="page-61-1"></span>transformed data.

**Parameter Name Multiplicity ECUC ID**

[XfrmISignalRef](#page-61-0) 1 [\[ECUC\\_Xfrm\\_00008\]](#page-61-4)

**Type** Foreign reference to I-SIGNAL-GROUP

**Ref** d

c

c

c

**Choice** d

**Parameter Name** XfrmISignalGroupRef **Parent Container** [XfrmISignalGroupRefChoice](#page-60-1)

**Multiplicity** 1

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** XfrmISignalRefChoice **Parent Container** [XfrmSignalChoice](#page-60-0)

**Parameter Name** XfrmISignalRef **Parent Container** [XfrmISignalRefChoice](#page-61-2)

**Type** Foreign reference to I-SIGNAL

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

XFRM\_E\_MALFORMED\_MESSAGE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

<span id="page-62-0"></span>**10.2.4 XfrmDemEventParameterRefs**

**Container Name** XfrmDemEventParameterRefs **Parent Container** [XfrmImplementationMapping](#page-54-1)

**Parameter Name** XFRM\_E\_MALFORMED\_MESSAGE **Parent Container** [XfrmDemEventParameterRefs](#page-62-2)

<span id="page-62-1"></span>the transformer.

**Type** Symbolic name reference to DemEventParameter

XfrmDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

**Figure 10.3: AR\_EcucDef\_XfrmDemEventParameterRefs**

**[ECUC\_Xfrm\_00016] Definition of EcucParamConfContainerDef XfrmDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-62-3"></span>**[ECUC\_Xfrm\_00015] Definition of EcucReferenceDef XFRM\_E\_MALFORMED\_**

**Description** Reference to configured DEM event to report if malformed messages were received by

**Link time** –

**Post-build time** –

5

63 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Pre-compile time** X All Variants

vendor-specific error references.

[XFRM\\_E\\_MALFORMED\\_MESSAGE](#page-62-1) 0..1 [\[ECUC\\_Xfrm\\_00015\]](#page-62-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-62-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

XfrmImplementationMapping: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**ParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**MESSAGE** d

c

4

64 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Link time** –

**Post-build time** –

dependency: Dem

**Value Configuration Class**

c

**Scope / Dependency** scope: local

**Pre-compile time** X All Variants

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

<span id="page-64-0"></span>**A Referenced Meta Classes**

*Class AtomicSwComponentType* (abstract)

*Aggregated by* ARPackage.element

*Class* **BswModuleEntry**

*Aggregated by* ARPackage.element

argument (ordered)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

5

65 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-64-1"></span>**Table A.1: AtomicSwComponentType**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-76-2)*, *SwComponentType Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, [NvBlockSwComponentType,](#page-74-0) SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

Point.shortLabel

xml.sequenceOffset=45

ComponentType.

**Stereotypes:** atpSplitable

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-64-2"></span>distributed across multiple ECUs.

Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-76-2)*

*Attribute Type Mult. Kind Note*

BswImplementation.

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

• true: Enables the service to be invoked again, before

• false: It is prohibited to invoke the service again before

• true: This calls a synchronous service, i.e. the service

• false: The service (on semantical level) may not be

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

4

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

callType BswCallType 0..1 attr The type of call associated with this service.

isReentrant Boolean 0..1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 0..1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

concrete.

BswExecutionContext 0..1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

the service has finished.

**Tags:** xml.sequenceOffset=15

is completed when the call returns.

complete when the call returns. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

**Table A.2: BswModuleEntry**

66 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

is has finished.

*Class* **BswModuleEntry**

execution Context

function Prototype Emitter

swServiceImpl Policy

SwServiceImplPolicy

Enum

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=operation.shortName, operation.variation

vh.latestBindingTime=blueprintDerivationTime

*Class* **ClientServerInterface**

*Aggregated by* ARPackage.element

*Class* **ClientServerOperation**

argument (ordered)

<span id="page-66-0"></span>*[Referrable](#page-76-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-66-1"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-76-2)*

<span id="page-66-2"></span>operation [ClientServerOperation](#page-66-0) \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.3: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, [ClientServerInterface.](#page-66-1)[operation,](#page-66-2) Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table A.4: ClientServerOperation**

67 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**Tags:**

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

operation.

Point.shortLabel

<span id="page-67-2"></span>ArgumentDataPrototypes are mapped.

to a call SystemSignal and a return SystemSignal. **InstanceRef implemented by:** OperationInSystem

INOUT ArgumentDataPrototypes are mapped.

ReceiverInterface, NvDataInterface, ParameterInterface

Transformation <Mip>\_<transformerId> functions of the transformation chain when communicating from the Data PrototypeMapping.firstDataPrototype to the Data PrototypeMapping.secondDataPrototype. This reference also specifies the reverse Data Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain (i.e. from the DataPrototype Mapping.secondDataPrototype to the DataPrototype Mapping.firstDataPrototype) if the referenced Data Transformation is symmetric, i.e. attribute Data Transformation.dataTransformationKind is set to

SenderReceiverInterface, NvDataInterface, Parameter

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

*Class* **DataPrototypeMapping**

*Base ARObject*

firstData Prototype

firstToSecond Data

Transformation

secondData Prototype

clientServer Operation

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

<span id="page-67-3"></span>callSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the callSignal to which the IN and INOUT

<span id="page-67-4"></span>returnSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the returnSignal to which the OUT and

<span id="page-67-0"></span>**Table A.5: ClientServerToSignalMapping**

*Note* Defines the mapping of two particular VariableDataPrototypes, ParameterDataPrototypes or Argument

ReceiverInterface, NvDataInterface or ParameterInterface or Operations.

TEXTTABLE, SCALE\_LINEAR\_AND\_TEXTTABLE or BITFIELD\_TEXTTABLE.

*Aggregated by* ClientServerOperationMapping.argumentMapping, VariableAndParameterInterfaceMapping.dataMapping

DataPrototypes with non-equal shortNames, non-equal structure (specific condition is described by [constr\_1187]), and/or non-equal semantic (resolution or range) in context of two different Sender

If the semantic is unequal, the following rules apply: The textTableMapping is only applicable if the referred DataPrototypes are typed by AutosarDataType referring to CompuMethods of category

In the case that the DataPrototypes are typed by AutosarDataType either referring to CompuMethods of category LINEAR, IDENTICAL or referring to no CompuMethod (which is similar as IDENTICAL) the linear conversion factor is calculated out of the factorSiToUnit and offsetSiToUnit attributes of the referred Units and the CompuRationalCoeffs of a compuInternalToPhys of the referred CompuMethods.

AutosarDataPrototype 0..1 ref First to be mapped DataPrototype in context of a Sender

<span id="page-67-1"></span>[DataTransformation](#page-68-0) 0..1 ref This reference defines the need to execute the Data

or Operation.

symmetric.

Interface or Operation.

AutosarDataPrototype 0..1 ref Second to be mapped DataPrototype in context of a

5

68 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[ClientServerOperation](#page-66-0) 0..1 iref Reference to a ClientServerOperation, which is mapped

InstanceRef

Transformation <Mip>\_Inv\_<transformerId> functions of the transformation chain when communicating from the DataPrototypeMapping.secondDataPrototype to the Data

PrototypeMapping.firstDataPrototype.

**Tags:** atp.Splitkey=subElementMapping

0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

\* ref This attribute represents the definition of a chain of

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

can be used for transformation of data communication.

atp.Splitkey=dataTransformation.shortName, data Transformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

**Stereotypes:** atpSplitable; atpVariation

be applied.

Boolean 0..1 attr Specifies whether the transformer chain is executed even

<span id="page-68-3"></span>[DataTransformation](#page-68-0) \* aggr This container consists of all transformer chains which

**Tags:**

**Stereotypes:** atpSplitable

4

TextTableMapping 0..2 aggr Applied TextTableMapping(s)

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

<span id="page-68-0"></span>**Table A.6: DataPrototypeMapping**

<span id="page-68-2"></span>**Table A.7: DataTransformation**

*Note* This element is the system wide container of DataTransformations which represent transformer chains.

5

69 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Tags:** atp.recommendedPackage=DataTransformationSets

[DataTransformation](#page-68-0) 0..1 ref This defines the need to execute the reverse Data

SubElementMapping \* aggr This represents the owned SubelementMapping.

*Class* **DataPrototypeMapping**

*Class* **DataTransformation**

Enum

*Class* **DataTransformationSet**

*Aggregated by* ARPackage.element

[Transformation](#page-79-1) [Technology](#page-79-1)

*Element*, *[Referrable](#page-76-2)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2)*

*Aggregated by* [DataTransformationSet](#page-68-2)[.dataTransformation](#page-68-3)

DataTransformationKind

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mult. Kind Note*

secondToFirst Data

Transformation

subElement Mapping

textTable Mapping

data

Kind

Data Unavailability

data

Transformation

Transformation

executeDespite

<span id="page-68-1"></span>transformer Chain (ordered)

\* aggr Transformer that is used in a transformer chain for transformation of data communication. **Stereotypes:** atpSplitable; atpVariation

> atp.Splitkey=transformationTechnology.shortName, transformationTechnology.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

4

**Table A.8: DataTransformationSet**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

**Table A.9: IPdu**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

*PackageableElement*, *[Referrable](#page-76-2)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-69-2"></span>[DataTransformation](#page-68-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

5

70 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

*PackageableElement*, *Pdu*, *[Referrable](#page-76-2)*, *UploadableDesignElement*, *UploadablePackageElement*

ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

ContainerIPdu.

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, J1939ProtectedIPdu,

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-69-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

MultiplexedIPdu, NPdu, SecuredIPdu, UserDefinedIPdu

*Attribute Type Mult. Kind Note*

SystemSignalGroup.

*Aggregated by* ARPackage.element

**Tags:**

*Class* **DataTransformationSet**

*Class IPdu* (abstract)

<span id="page-69-1"></span>PduR.

*Aggregated by* ARPackage.element

<span id="page-69-3"></span>[Transformation](#page-79-1) [Technology](#page-79-1)

transformation Technology

containedIPdu Props

data

Transformation

*Class* **ISignal**

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

In case that the System Description doesn't use a complete Software Component Description (VFB View) 5

as subsequent integrity checks.

inclusion of legacy system signals.

chosen.

Value".

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

4

dataTypePolicy DataTypePolicyEnum 0..1 attr With the aggregation of SwDataDefProps an ISignal

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 0..1 attr Size of the signal in bits. The size needs to be derived

5

71 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Class* **ISignal**

network Representation Props

4 this element is used to configure "ComSignalDataInvalid

The value is expected to cover the entire expected ISignal

**Tags:** atp.Splitkey=networkRepresentationProps

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

**Tags:** atp.Splitkey=transformationISignalProps

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

atp.Splitkey=comBasedSignalGroupTransformation.data

VFB level and that is supposed to be transmitted in the

**Stereotypes:** atpSplitable; atpVariation

Transformation, comBasedSignalGroup Transformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

Value" and the Data Semantics. **Stereotypes:** atpSplitable

expected data is received.

transmitted in the ISignal.

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

network payload.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

*PackageableElement*, *[Referrable](#page-76-2)*, *UploadableDesignElement*, *UploadablePackageElement*

[DataTransformation](#page-68-0) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

SystemSignalGroup 0..1 ref Reference to the SystemSignalGroup that is defined on

ISignalGroup.

4

systemSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the System Signal that is supposed to be

<span id="page-71-0"></span>**Table A.10: ISignal**

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

iSignal [ISignal](#page-69-0) \* ref Reference to a set of ISignals that shall always be kept

5

72 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

Signal Group is sent in different SignalIPdus to multiple receivers.

ValueSpecification \* aggr Value used to fill data on the receiver side, if less then

*Class* **ISignal**

reception DefaultValue (ordered)

timeout Substitution Value

transformation ISignalProps

TransformationISignal

a COM Signal Group.

atp.recommendedPackage)

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ISignalGroup

Props

*Class* **ISignalGroup**

*Aggregated by* ARPackage.element

comBased SignalGroup Transformation

systemSignal Group

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

**Tags:** atp.Splitkey=transformationISignalProps

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

SignalIPdu. If an ISignalToIPduMapping for an ISignal Group is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu

For an ISignalGroup the packingByteOrder is irrelevant

and the packingByteOrder shall be ignored.

(see the startPosition attribute description).

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

4

<span id="page-72-0"></span>**Table A.11: ISignalGroup**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-69-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

iSignalGroup [ISignalGroup](#page-71-0) 0..1 ref Reference to an ISignalGroup that is mapped into the

5

73 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

IPdu.

ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

and shall be ignored.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

class.

*Class* **ISignalGroup**

Props

*Class* **ISignalToIPduMapping**

TransformationISignal

the ISignal within an ISignalIPdu. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2) Aggregated by* ISignalIPdu.iSignalToPduMapping, NmPdu.iSignalToIPduMapping

*Attribute Type Mult. Kind Note*

transformation ISignalProps

packingByte Order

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

<span id="page-73-0"></span>**Table A.12: ISignalToIPduMapping**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

74 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

4

startPosition UnlimitedInteger 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

*Class* **ISignalToIPduMapping**

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

*Element*, *[Referrable](#page-76-2)*

*Attribute Type Mult. Kind Note*

update IndicationBit Position

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

are provided to the application software by the enclosing

atp.Splitkey=bulkNvDataDescriptor.shortName, bulkNv

atp.Splitkey=nvBlockDescriptor.shortName, nvBlock

4

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

ComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-76-2)*, *Sw*

BulkNvDataDescriptor \* aggr This aggregation formally defines the bulk Nv Blocks that

**Tags:**

NvBlockDescriptor \* aggr Specification of the properties of exactly one NVRAM Block.

**Tags:**

**Table A.14: NvBlockSwComponentType**

75 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

NvBlockSwComponentType.

**Stereotypes:** atpSplitable; atpVariation

DataDescriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Descriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-74-0"></span>**Table A.13: ImplementationDataType**

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between Sw

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-64-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

*Class* **ImplementationDataType**

ImplementationData TypeElement

*Class* **NvBlockSwComponentType**

*ComponentType*

*Aggregated by* ARPackage.element

bulkNvData Descriptor

nvBlock Descriptor

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

provided and required ports.

*Attribute Type Mult. Kind Note*

isStructWith Optional Element

subElement (ordered)

*Class* **PPortPrototype**

provided Interface

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

<span id="page-75-0"></span>*MultilanguageReferrable*, *[PortPrototype](#page-75-1)*, *[Referrable](#page-76-2)*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-75-2"></span>**Table A.15: PPortPrototype**

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

<span id="page-75-1"></span>**Table A.16: PortInterfaceMapping**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table A.17: PortPrototype**

76 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2)*

**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Aggregated by* PortInterfaceMappingSet.portInterfaceMapping *Attribute Type Mult. Kind Note* – – – – –

range).

*Class PortPrototype* (abstract)

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

0..1 aggr This aggregation will be used if the element is composite.

ApplicationArrayElement.

the dataElement or in the context of a composite element.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Class* **SenderRecArrayElementMapping**

to be specified.

SenderRecComposite TypeMapping

*Base ARObject*

complexType Mapping

indexedArray Element

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

datatypes can be mapped to SystemSignals.

*Aggregated by* SenderRecArrayTypeMapping.arrayElementMapping *Attribute Type Mult. Kind Note*

reference to the ImplementationArrayElement shall be used.

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-76-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-76-1"></span>**Table A.18: Referrable**

*Note* The SenderRecArrayElement may be a primitive one or a composite one. If the element is primitive, it will

be mapped to the SystemSignal (multiplicity 1). If the VariableDataPrototype that is referenced by Sender ReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference to the Application ArrayElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the ArrayElementMapping element will aggregate the TypeMapping element. In that way also the composite

Regardless whether composite or primitive array element is mapped the indexed element always needs

IndexedArrayElement 0..1 aggr Reference to an indexed array element in the context of

systemSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the system signal used to carry the primitive

**Table A.19: SenderRecArrayElementMapping**

77 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-76-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Class* **SenderRecRecordElementMapping**

ApplicationRecord

SenderRecComposite TypeMapping

ImplementationData TypeElement

Element

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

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

*Aggregated by* SenderRecRecordTypeMapping.recordElementMapping *Attribute Type Mult. Kind Note*

applicationRecordElement reference shall be used.

composite datatypes can be mapped to SystemSignals.

*Note* Mapping of a primitive record element to a SystemSignal. If the VariableDataPrototype that is referenced

<span id="page-77-1"></span>by SenderReceiverToSignalGroupMapping is typed by an ApplicationDataType the reference application RecordElement shall be used. If the VariableDataPrototype is typed by the ImplementationDataType the reference implementationRecordElement shall be used. Either the implementationRecordElement or

If the element is composite, there will be no mapping to the SystemSignal (multiplicity 0). In this case the RecordElementMapping element will aggregate the complexTypeMapping element. In that way also the

element.

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Prototype.

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-76-2)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

<span id="page-77-2"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.21: SenderReceiverInterface**

78 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

ApplicationRecordElement.

systemSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the system signal used to carry the primitive

<span id="page-77-0"></span>**Table A.20: SenderRecRecordElementMapping**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-80-0) \* aggr The data elements of this SenderReceiverInterface.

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

<span id="page-78-2"></span>**InstanceRef implemented by:** VariableDataPrototypeIn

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

systemSignal [SystemSignal](#page-78-0) 0..1 ref Reference to the system signal used to carry the data

<span id="page-78-1"></span>**Table A.22: SenderReceiverToSignalMapping**

<span id="page-78-0"></span>**Table A.23: SwComponentPrototype**

Signal.

*Class* **SenderReceiverToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

*Class* **SwComponentPrototype**

*Class* **SystemSignal**

*Aggregated by* ARPackage.element

senderToSignal TextTable Mapping

signalTo ReceiverText TableMapping

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Mapping of a sender receiver communication data element to a signal.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type SwComponentType 0..1 tref Type of the instance.

received by connected SW component instances. **Tags:** atp.recommendedPackage=SystemSignals

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dynamicLength Boolean 0..1 attr The length of dynamic length signals is variable in

5

79 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-76-2)*

*Attribute Type Mult. Kind Note*

dataElement [VariableDataPrototype](#page-80-0) 0..1 iref Reference to the data element.

4

<span id="page-79-1"></span>**Table A.24: SystemSignal**

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=physicalProps

physicalProps SwDataDefProps 0..1 aggr Specification of the physical representation.

*Class* **SystemSignal**

hasInternal State

needsOriginal Data

transformation Description

transformer Class

*Class* **Trigger**

*[Referrable](#page-76-2)*

*Class* **TransformationTechnology**

Transformation Description

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-2)*

*Aggregated by* [DataTransformationSet](#page-68-2)[.transformationTechnology](#page-69-3) *Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties BufferProperties 0..1 aggr Aggregation of the mandatory BufferProperties.

protocol String 0..1 attr Specifies the protocol that is implemented by this

version String 0..1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mult. Kind Note*

<span id="page-79-0"></span>Trigger, ServiceInterface.trigger, [TriggerInterface](#page-80-1)[.trigger](#page-80-3)

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

**Tags:**

TransformerClassEnum 0..1 attr Specifies to which transformer class this transformer belongs.

<span id="page-79-2"></span>**Table A.25: TransformationTechnology**

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given context. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.releasedTrigger, BswModuleDescription.required

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

**Table A.26: Trigger**

80 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

internal state or not.

SWC's original data.

0..1 aggr A transformer can be configured with transformer specific

**Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

queued processing of Triggers.

(time or angle) driven external trigger.

parameters which are represented by the Transformer

atp.Splitkey=transformationDescription, transformation

*Class* **TriggerInterface**

*Aggregated by* ARPackage.element

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-76-2)*

RunnableVariable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

<span id="page-80-1"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A trigger interface declares a number of triggers that can be sent by an trigger source.

<span id="page-80-3"></span>trigger [Trigger](#page-79-2) \* aggr The Trigger of this trigger interface.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-76-2)*

<span id="page-80-2"></span>**Table A.27: TriggerInterface**

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0. The Trigger does not

systemSignal [SystemSignal](#page-78-0) 0..1 ref This is the SystemSignal taken to transport the Trigger

trigger [Trigger](#page-79-2) 0..1 iref This represents the Trigger that shall be used to trigger

<span id="page-80-0"></span>**Table A.28: TriggerToSignalMapping**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.29: VariableDataPrototype**

81 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

gives the otherwise generic VariableDataPrototype a dedicated semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

transport any other information than its existence, therefore the limitation in terms of signal length.

Ref

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-77-0)[.dataElement,](#page-77-2) ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

over the network.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

**InstanceRef implemented by:** TriggerInSystemInstance

<span id="page-81-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

**AUTOSAR Release R23-11**

<span id="page-81-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-81-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Xfrm\\_00031\]](#page-25-2) Errors of serializer transformers [\[SWS\\_Xfrm\\_00032\]](#page-25-3) Errors of safety transformers [\[SWS\\_Xfrm\\_00033\]](#page-27-2) Errors of security transformers

[\[SWS\\_Xfrm\\_00050\]](#page-27-3) Errors of custom transformers

<span id="page-81-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Xfrm\\_00060\]](#page-30-3) Definition of datatype {Mip}\_ConfigType [\[SWS\\_Xfrm\\_00070\]](#page-29-2) Extended Production Errors of transformer

[\[SWS\\_Xfrm\\_00102\]](#page-37-1) Definition of API function <Mip>\_<transformerId> [\[SWS\\_Xfrm\\_00104\]](#page-43-1) Definition of API function <Mip>\_Inv\_<transformerId> [\[SWS\\_Xfrm\\_91001\]](#page-30-5) Definition of imported datatypes of module Xfrm

[\[SWS\\_Xfrm\\_91002\]](#page-32-1) Definition of API function <Mip>\_ExtractProtocolHeaderFields

**Table B.1: Changed Specification Items in R23-11**

82 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

[\[SWS\\_Xfrm\\_00036\]](#page-34-0) Definition of API function <Mip>\_<transformerId> [\[SWS\\_Xfrm\\_00038\]](#page-35-1) Definition of API function <Mip>\_<transformerId> [\[SWS\\_Xfrm\\_00040\]](#page-38-0) Definition of API function <Mip>\_<transformerId> [\[SWS\\_Xfrm\\_00042\]](#page-40-1) Definition of API function <Mip>\_Inv\_<transformerId> [\[SWS\\_Xfrm\\_00044\]](#page-42-0) Definition of API function <Mip>\_Inv\_<transformerId> [\[SWS\\_Xfrm\\_00046\]](#page-44-0) Definition of API function <Mip>\_Inv\_<transformerId>

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-81-1"></span>**B.1 Traceable item history of this document according to**

<span id="page-82-0"></span>**B.2 Traceable item history of this document according to**

**Table B.2: Changed Specification Items in R24-11**

83 of 83 Document ID 658: AUTOSAR\_CP\_ASWS\_TransformerGeneral

**AUTOSAR Release R24-11**

<span id="page-82-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-82-2"></span>**B.2.2 Changed Specification Items in R24-11**

[\[ECUC\\_Xfrm\\_00014\]](#page-51-0) Definition of EcucModuleDef Xfrm [\[SWS\\_Xfrm\\_00058\]](#page-46-1) Definition of API function <Mip>\_Init [\[SWS\\_Xfrm\\_00059\]](#page-47-3) Definition of API function <Mip>\_DeInit

<span id="page-82-3"></span>**B.2.3 Deleted Specification Items in R24-11**

<span id="page-82-4"></span>**B.2.4 Added Constraints in R24-11**

<span id="page-82-5"></span>**B.2.5 Changed Constraints in R24-11**

<span id="page-82-6"></span>**B.2.6 Deleted Constraints in R24-11**

**Number Heading**

none

none

none

none

none