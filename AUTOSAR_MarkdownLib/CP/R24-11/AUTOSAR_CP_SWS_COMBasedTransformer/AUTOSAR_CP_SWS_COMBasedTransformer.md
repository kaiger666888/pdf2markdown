• Changed Reentrancy of Init and DeInit.

• No content changes

• No content changes

transformer chain

• No content changes

• Updated buffer handling

• Removed include file structure

• Updated handling of gaps in the array representation of a signal group.

• Clarification on parameter passing.

• editorial

5

1 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

published

• Updated buffer reservation in

• Changed Document Status from Final to

**Document Title** Specification of COM Based

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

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

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 662

Transformer

**Document Change History**

• Updated include file structure figure.

• Exclude support for external trigger communication [\[SWS\\_ComXf\\_00032\]](#page-9-0)

• Added support for unqueued communication when no data is available in [\[SWS\\_ComXf\\_00035\]](#page-25-0).

• Clarification on postBuild configuration in

4

2 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

chapter [10.](#page-29-0)

• Initial Release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-1) 10

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-22-0) 23

[9 Sequence diagrams](#page-28-0) 29

[10 Configuration specification](#page-29-0) 30

[A Referenced Meta Classes](#page-30-0) 31

4 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Function definitions](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 ComXf\\_<transformerId>](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 ComXf\\_Inv\\_<transformerId>](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [8.3.3 ComXf\\_Init](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 ComXf\\_DeInit](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.5 ComXf\\_GetVersionInfo](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [8.4 Callback notifications](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5 Scheduled functions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6 Expected interfaces](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[7.1 Specification of the COM Based Transformer](#page-16-0) . . . . . . . . . . . . . . . 17 [7.2 Error classification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Development Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Runtime Errors](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Production Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4 Extended Production Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22

[4.1 Limitations](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[B History of Constraints and Specification Items](#page-39-0) 40

5 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[B.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-39-1) . . . 40 [B.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-39-2) . . . 40 [B.2.1 Added Specification Items in 4.2.2](#page-39-3) . . . . . . . . . . . . . . . . 40 [B.2.2 Changed Specification Items in 4.2.2](#page-39-4) . . . . . . . . . . . . . . 40 [B.2.3 Deleted Specification Items in 4.2.2](#page-39-5) . . . . . . . . . . . . . . . 40 [B.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-39-6) . . . 40 [B.3.1 Added Specification Items in 4.3.0](#page-39-7) . . . . . . . . . . . . . . . . 40 [B.3.2 Changed Specification Items in 4.3.0](#page-39-8) . . . . . . . . . . . . . . 40 [B.3.3 Deleted Specification Items in 4.3.0](#page-39-9) . . . . . . . . . . . . . . . 40 [B.4 Constraint History of this Document according to AUTOSAR R4.3.1](#page-40-0) . . . 41 [B.4.1 Added Specification Items in 4.3.1](#page-40-1) . . . . . . . . . . . . . . . . 41 [B.4.2 Changed Specification Items in 4.3.1](#page-40-2) . . . . . . . . . . . . . . 41 [B.4.3 Deleted Specification Items in 4.3.1](#page-40-3) . . . . . . . . . . . . . . . 41 [B.5 Constraint History of this Document according to AUTOSAR R4.4.0](#page-40-4) . . . 41 [B.5.1 Added Specification Items in 4.4.0](#page-40-5) . . . . . . . . . . . . . . . . 41 [B.5.2 Changed Specification Items in 4.4.0](#page-40-6) . . . . . . . . . . . . . . 41 [B.5.3 Deleted Specification Items in 4.4.0](#page-40-7) . . . . . . . . . . . . . . . 41 [B.6 Constraint History of this Document according to AUTOSAR R19-11](#page-40-8) . . 41 [B.6.1 Added Specification Items in 19-11](#page-40-9) . . . . . . . . . . . . . . . 41 [B.6.2 Changed Specification Items in 19-11](#page-41-0) . . . . . . . . . . . . . . 42 [B.6.3 Deleted Specification Items in 19-11](#page-41-1) . . . . . . . . . . . . . . . 42 [B.7 Constraint History of this Document according to AUTOSAR R20-11](#page-41-2) . . 42 [B.7.1 Added Specification Items in R20-11](#page-41-3) . . . . . . . . . . . . . . . 42 [B.7.2 Changed Specification Items in R20-11](#page-41-4) . . . . . . . . . . . . . 42 [B.7.3 Deleted Specification Items in R20-11](#page-41-5) . . . . . . . . . . . . . . 42 [B.8 Constraint History of this Document according to AUTOSAR R21-11](#page-41-6) . . 42 [B.8.1 Added Specification Items in R21-11](#page-41-7) . . . . . . . . . . . . . . . 42 [B.8.2 Changed Specification Items in R21-11](#page-41-8) . . . . . . . . . . . . . 42 [B.8.3 Deleted Specification Items in R21-11](#page-41-9) . . . . . . . . . . . . . . 42 [B.9 Constraint History of this Document according to AUTOSAR R22-11](#page-42-0) . . 43 [B.9.1 Added Specification Items in R22-11](#page-42-1) . . . . . . . . . . . . . . . 43 [B.9.2 Changed Specification Items in R22-11](#page-42-2) . . . . . . . . . . . . . 43 [B.9.3 Deleted Specification Items in R22-11](#page-42-3) . . . . . . . . . . . . . . 43 [B.10 Constraint History of this Document according to AUTOSAR R23-11](#page-42-4) . . 43 [B.10.1 Added Specification Items in R23-11](#page-42-5) . . . . . . . . . . . . . . . 43 [B.10.2 Changed Specification Items in R23-11](#page-42-6) . . . . . . . . . . . . . 43 [B.10.3 Deleted Specification Items in R23-11](#page-42-7) . . . . . . . . . . . . . . 43 [B.11 Constraint History of this Document according to AUTOSAR R24-11](#page-43-0) . . 44 [B.11.1 Added Specification Items in R24-11](#page-43-1) . . . . . . . . . . . . . . . 44 [B.11.2 Changed Specification Items in R24-11](#page-43-2) . . . . . . . . . . . . . 44 [B.11.3 Deleted Specification Items in R24-11](#page-43-3) . . . . . . . . . . . . . . 44

<span id="page-5-0"></span>**1 Introduction and functional overview**

packed data representations.

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. The COM Based Transformer provides this functionality when the target bus system uses a fixed communication matrix with

6 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

No specific terms have been introduced additionally to those already defined in [\[1\]](#page-7-2).

7 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-4"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-7-5"></span>[4] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-7-7"></span>[6] Requirements on Transformer

<span id="page-7-8"></span>[7] System Template

<span id="page-7-3"></span>[2] General Specification of Transformers

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_Transformer

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-7-9"></span>[8] General Specification of Basic Software Modules

8 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-7-6"></span>[5] General Requirements on Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents**

<span id="page-7-2"></span>[1] Glossary

<span id="page-8-0"></span>**3.2 Related standards and norms**

and required specification for COM Based Transformer.

AUTOSAR provides a General Specification on Transformers [\[2\]](#page-7-3), which is also valid for

Thus, the specification ASWS Transformer General shall be considered as additional

9 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-8-1"></span>**3.3 Related specification**

COM Based Transformer.

Not applicable.

<span id="page-9-1"></span>**4 Constraints and assumptions**

For the COM Based Transformer all general transformer limitations (see [\[2\]](#page-7-3)) apply.

Additionally the following restrictions apply for the COM Based Transformer:

dThe COM Based Transformer does not support Client-Server communication.c

dThe COM Based Transformer does not support external trigger communication.c

dThe COM Based Transformer only supports composite data types (i.e. Signal Groups

If the use-case occurs that a single primitive data element shall be handled by the COM Based Transformer (because there shall be a E2E protection performed after the serialization) the data element shall be wrapped in a structure. The structure would then just contain one entry, the signal group on COM level would also have the E2E

dThe COM Based Transformer only supports signal groups which are byte aligned.c

dThe COM Based Transformer shall support signal group where all group signals are mapped successively (possibly with gaps where positions in the signal group layout

10 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-9-2"></span>**4.1 Limitations**

<span id="page-9-3"></span>**[SWS\_ComXf\_00017]**

<span id="page-9-0"></span>**[SWS\_ComXf\_00032]**

<span id="page-9-4"></span>**[SWS\_ComXf\_00018]**

from COM).c

parts included.

<span id="page-9-5"></span>**[SWS\_ComXf\_00019]**

<span id="page-9-6"></span>**[SWS\_ComXf\_00022]**

<span id="page-9-7"></span>**[SWS\_ComXf\_00023]**

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

have no corresponding signal defined) to the IPdu.c

dThe COM Based Transformer only supports fix sized data types.c

<span id="page-10-0"></span>**4.2 Applicability to car domains**

communication matrix is used.

The COM Based Transformer can be used for all domain applications when a fixed

11 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-11-0"></span>**5 Dependencies to other modules**

The source code file structure is defined in the [\[2\]](#page-7-3).

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

The AUTOSAR RTE [\[3\]](#page-7-4) has to exist to execute the COM Based Transformer.

The AUTOSAR COM configuration [\[4\]](#page-7-5) of the data handled by the COM Based Transformer has to exists in order to allow the configuration of the COM Based Transformer.

12 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-11"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-12-6"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-12-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-12-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-12-8"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-12-3"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer classes shall exist

<span id="page-12-1"></span>**[SRS\_Xfrm\_00201]** The COM Based Transformer shall

<span id="page-12-2"></span>**[SRS\_Xfrm\_00202]** The COM Based Transformer shall

module

<span id="page-12-4"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

configuration

**Requirement Description Satisfied by**

post-build configuration

specific transformer class

implementation

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

define the serialization of atomic and structured data elements into linear arrays based on a fixed data mapping

take its configuration from the COM

**Table 6.1: Requirements Tracing**

13 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

Software shall support a tool based

<span id="page-12-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_ComXf\\_00028\]](#page-20-3)

fulfillments of these.

The following table references the features specified in [\[5\]](#page-7-6) and [\[6\]](#page-7-7) and links to the

[\[SWS\\_ComXf\\_00025\]](#page-29-1)

[\[SWS\\_ComXf\\_91000\]](#page-22-4)

[\[SWS\\_ComXf\\_00030\]](#page-22-5)

[\[SWS\\_ComXf\\_00027\]](#page-26-3)

[\[SWS\\_ComXf\\_00027\]](#page-26-3)

[\[SWS\\_ComXf\\_00030\]](#page-22-5)

[\[SWS\\_ComXf\\_00003\]](#page-16-1)

[\[SWS\\_ComXf\\_00024\]](#page-27-4) [\[SWS\\_ComXf\\_00026\]](#page-26-2)

[\[SWS\\_ComXf\\_00024\]](#page-27-4) [\[SWS\\_ComXf\\_00026\]](#page-26-2)

[\[SWS\\_ComXf\\_00003\]](#page-16-1) [\[SWS\\_ComXf\\_00006\]](#page-23-1)

[\[SWS\\_ComXf\\_00004\]](#page-16-2) [\[SWS\\_ComXf\\_00005\]](#page-16-3) [\[SWS\\_ComXf\\_00007\]](#page-23-2) [\[SWS\\_ComXf\\_00008\]](#page-24-1) [\[SWS\\_ComXf\\_00009\]](#page-24-2) [\[SWS\\_ComXf\\_00010\]](#page-24-3) [\[SWS\\_ComXf\\_00011\]](#page-25-1) [\[SWS\\_ComXf\\_00012\]](#page-25-2) [\[SWS\\_ComXf\\_00013\]](#page-18-0) [\[SWS\\_ComXf\\_00015\]](#page-17-0) [\[SWS\\_ComXf\\_00016\]](#page-17-1) [\[SWS\\_ComXf\\_00017\]](#page-9-3) [\[SWS\\_ComXf\\_00018\]](#page-9-4) [\[SWS\\_ComXf\\_00019\]](#page-9-5) [\[SWS\\_ComXf\\_00020\]](#page-18-1) [\[SWS\\_ComXf\\_00021\]](#page-17-2) [\[SWS\\_ComXf\\_00022\]](#page-9-6) [\[SWS\\_ComXf\\_00023\]](#page-9-7) [\[SWS\\_ComXf\\_00032\]](#page-9-0) [\[SWS\\_ComXf\\_00035\]](#page-25-0) [\[SWS\\_ComXf\\_00036\]](#page-17-3) [\[SWS\\_ComXf\\_00037\]](#page-18-2)

[\[SWS\\_ComXf\\_00005\]](#page-16-3) [\[SWS\\_ComXf\\_00020\]](#page-18-1) [\[SWS\\_ComXf\\_00025\]](#page-29-1) [\[SWS\\_ComXf\\_00031\]](#page-29-2) [\[SWS\\_ComXf\\_00033\]](#page-29-3) [\[SWS\\_ComXf\\_00034\]](#page-29-4) [\[SWS\\_ComXf\\_00036\]](#page-17-3) [\[SWS\\_ComXf\\_00037\]](#page-18-2)

<span id="page-13-0"></span>**7 Functional specification**

5. One call to Com\_SendSignalGroupArray()

2. Data are serialized based on System Desc.

3. Further Transformers add information

crc hash

x y z

the bus to the receiver(s).

not.

Transformer.

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains - if the configuration demands this - the COM Based

1. Rte\_Write\_a {x,y,z}

4. one large byte array

Application SWC

RTE

**Com**

**Figure 7.1: Overview of COM Based Transformer**

The COM Based Transformer on the sender side serializes the data of the SWC and brings them into a uint8-array representation based on the communication matrix description. The uint8-array representation is forwarded to the COM module to be placed inside the respective IPdu. The COM module may analyze (depending on the configuration of the Transmission Mode Selection – TMS) the provided uint8-array and trigger the respective transmission mode. The IPdu is sent via the communication stack over

The RTE of the receiver side executes the transformer chain in the reverse order. The COM Based Transformer of the receiver deserializes the linear data back into the orig-

From the SWC's point of view it is totally transparent whether data are transformed or

14 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

inal data structure. These are handed over to the receiving SWC.

AUTOSAR CP R24-11

Pdu

Transmission Mode Selection

y != 0 , z > 200

crc x y z hash

6. Com analyzes uint8-array based on Transmission Mode Selection (TMS)

Signal IPdu Signal

2

2

<span id="page-14-0"></span>2

2

D 3

**Figure 7.2: IPdu and signal layout**

The handling of the data inside COM's IPdu buffer and the transformer buffer is shown

The [ISignalIPdu](#page-34-0) is handled by the COM module as ComIPdu and may contain several parts (signals and signal groups). A signal group in COM is represented by the

In the System Template [\[7\]](#page-7-8) it is possible to define that a signal group shall be handled by the COM Based Transformer. The usage of the COM Based Transformer for a specific transformer chain is defined by the reference [comBasedSignalGroup-](#page-33-0)[Transformation](#page-33-0) from the [ISignalGroup](#page-33-1) to [DataTransformation](#page-30-1) (see figure

15 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

D 3

D 3

D 3

D 4

D 4

M Further Transformer

D 4

D 4

<sup>A</sup> Signal Group X Signal B

length of the uint8-array representation

start position of the uint8-array representation

CRC D

CRC D

CRC D

<sup>A</sup> Signal B CRC <sup>D</sup> 1 SC D

> 1 SC D

> 1 SC D

> 1 SC D

Start of RTE buffer for all transformers of this Signal Group

Signal

M

M

M

ComSignalGroup container.

in figure [7.2.](#page-14-0)

[7.3\)](#page-15-0).

AUTOSAR CP R24-11

Signal IPdu showing group signals

Array representation

Array representation enhanced by E2E Transformer

fills header data

COM Based Transformer

result of

DataTransformation

0..1 +comBasedSignalGroupTransformation

ISignalGroup

0..1

  «atpVariation,atpSplitable»

 -

«atpVariation,atpSplitable»

+dataTransformation

<span id="page-15-0"></span>ARElement

0..1

\*

+systemSignal

FibexElement UploadableDesignElement

> +iSignal 0..\*

--- 

-

 -

+transformingSystemSignal

**Figure 7.3: System Template Transformed communication**

In the Ecu configuration of the COM module such ComSignalGroups have a Com-

If the ComSignalGroupArrayAccess=true then it implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-7-5)) and the start position inside the ComIPdu where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-7-5)). Thus there can be several signals and signal groups defined inside an [ISignalIPdu](#page-34-0) (e.g. 'Signal A' and 'Signal B' are part of the IPdu but are not considered by the COM Based Transformer for the

The Com APIs Com\_SendSignalGroupArray and Com\_ReceiveSignalGroupArray handle the signal group as array representation based on length of the signal group and the start position inside the ComIPdu. This array representation contains all signals that belong to the signal group,

As an example in figure [7.2](#page-14-0) the 'Signal Group X' consists of the signals 'M', 'CRC', 'SC', 'D1', 'D2', 'D3', and 'D4'. Thus the RTE will interact with COM based on the whole array

When the RTE interacts with the COM Based Transformer also all the other potential transformers need to be considered in order to determine which part of the array representation of the signal group actually is provided to each transformer since each

E.g. the part of the array representation which holds the 'CRC' and 'SC' signals are handled by the E2E transformer but will not be considered by the COM Based Transformer. The 'M' signal will neither be handled by the E2E transformer nor the COM

16 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

regardless whether the application software has a data mapping defined or not.

transformer may add data during sending (or remove data during reception).

representation of this signal group with length of the signal group.

Based Transformer. For 'M' a further transformer is responsible.

SystemSignal + dynamicLength: Boolean [0..1]

SignalGroupArrayAccess=true parameter defined.

«atpSplitable»

«atpSplitable»

+physicalProps 0..1

ISignal + dataTypePolicy: DataTypePolicyEnum [0..1] + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger [0..1]

> «atpVariation» SwDataDefProps

+networkRepresentationProps 0..1

+systemSignal 0..1

'Signal Group X').

AUTOSAR CP R24-11

Identifiable

ARElement

FibexElement UploadableDesignElement

SystemSignalGroup

+systemSignalGroup 0..1

The RTE will provide the data buffer beginning at the 'Start of RTE buffer for all transformers of this Signal Group' location to the COM Based Transformer, the E2E Trans-

Serialization describes the way data is represented in protocol data units (PDUs) transported over a network. For the COM Based Transformer the serialization is defined by the communication matrix using the System Template [\[7\]](#page-7-8). The communication matrix

• the [dataElement](#page-37-0) list defined by the respective [SenderReceiverInterface](#page-37-1),

dThe COM Based transformer shall only be used as the top-most transformer (first) in

The COM Based Transformer serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer

dThe COM Based transformer defined in this document shall be used as a transformer

• the attribute [protocol](#page-19-0) of the [TransformationTechnology](#page-18-3) is set to COM-

• and the attribute [version](#page-19-1) of the [TransformationTechnology](#page-18-3) is set to

17 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

former, and any further transformer defined.

<span id="page-16-3"></span>**[SWS\_ComXf\_00005]**

<span id="page-16-1"></span>**[SWS\_ComXf\_00003]**

a transformer chain.c

on the receiving side.

<span id="page-16-2"></span>**[SWS\_ComXf\_00004]**

Based

1.0.0

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

c

if

<span id="page-16-0"></span>**7.1 Specification of the COM Based Transformer**

*Upstream requirements:* [SRS\\_Xfrm\\_00201,](#page-12-1) [SRS\\_Xfrm\\_00202](#page-12-2)

• the Software Components [PortPrototype](#page-36-0),

• the [SenderReceiverToSignalGroupMapping](#page-37-2),

*Upstream requirements:* [SRS\\_Xfrm\\_00009,](#page-12-3) [SRS\\_Xfrm\\_00011](#page-12-4)

information is taken over to the Ecu configuration of the COM module.

dThe serialization is based on the Ecu configuration of the COM module and

• and the [ISignalToIPduMapping](#page-34-1) for the [SystemSignalGroup](#page-38-0).

• and the attribute [transformerClass](#page-19-2) of the [TransformationTechnology](#page-18-3) is

dThe COM Based Transformer shall support all basic data types that are supported by

dThe COM Based Transformer shall handle each [dataElement](#page-37-0) of the [Sender-](#page-37-1)

dThe COM Based Transformer shall handle each [dataElement](#page-37-0) of the [Sender-](#page-37-1)[ReceiverInterface](#page-37-1) like defined for the COM module [\[4\]](#page-7-5) when the COM API

This defines that the COM Based Transformer performs all actions equally to the COM module. This does include functionality like endianess conversion and sign extension.

The COM Configuration implicitly defines the length of the signal group ([SWS\_Com\_- 00845] [\[4\]](#page-7-5)) and the start position inside the ComIPdu where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-7-5)). In order to place the transformed data element into the data buffer provided by the RTE the COM Based Transformer needs to respect the offset introduced by the position of the ComGroupSignal inside the ComIPdu (defined by the start position inside the ComIPdu) and the additional offset introduced by header data which is handled by other transformers called after the COM Based Transformer.

dIf the signal layout of the signal group array representation contains gaps, those gaps shall be set during transmission to the value defined by the ComTxIPduUnusedAr-

Gaps in the signal group array representation may occur because the layout is not fully packed and there are bits (or even bytes) that have no signal defined for (see [7.4\)](#page-18-4).

18 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

easDefault of the respective ComTxIPdu that this signal group is mapped to.c

Com\_SendSignal (rep. Com\_ReceiveSignal) is called for a shadow signal.c

the COM module in [SWS\_Com\_00675] except for UINT8\_DYN.c

set to [serializer](#page-19-3)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

[ReceiverInterface](#page-37-1) individually.c

<span id="page-17-0"></span>**[SWS\_ComXf\_00015]**

<span id="page-17-1"></span>**[SWS\_ComXf\_00016]**

<span id="page-17-2"></span>**[SWS\_ComXf\_00021]**

<span id="page-17-3"></span>**[SWS\_ComXf\_00036]**

*Upstream requirements:* [SRS\\_Xfrm\\_00201,](#page-12-1) [SRS\\_Xfrm\\_00202](#page-12-2)

c

D 4

D 4

IPdu unused area default **0 1 0 1 0 1 0 1**

CRC D1 value SC <sup>D</sup>

CRC D

<span id="page-18-1"></span>**[SWS\_ComXf\_00020]**

<span id="page-18-0"></span>**[SWS\_ComXf\_00013]**

list.c

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

be ignored by the deserialization.

*Class* **TransformationTechnology**

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* DataTransformationSet.transformationTechnology *Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

<span id="page-18-5"></span><span id="page-18-3"></span>**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties [BufferProperties](#page-19-4) 0..1 aggr Aggregation of the mandatory BufferProperties.

5

19 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

IPdu unused area default **0 1 0 1 0 1 0 1**

1 SC D

<span id="page-18-4"></span>2

*Upstream requirements:* [SRS\\_Xfrm\\_00201,](#page-12-1) [SRS\\_Xfrm\\_00202](#page-12-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00201,](#page-12-1) [SRS\\_Xfrm\\_00202](#page-12-2)

2

D 3

D 3

**0 1 0 1 0 1 0 1**

**Figure 7.4: Example of an array representation with gaps**

dThe COM Based Transformer shall consider the header and/or trailer [ISignal](#page-31-0)s de-

dThe COM Based Transformer shall place the serialized data element into the data buffer at the bit position according to the configuration of the [ISignalGroup](#page-33-1) in Com.c

dTo allow migration, the deserialization shall be able to accept larger array representations and ignore dataElements appended at the end of a previously known parameter

This means: data elements that were not defined in the interface specification used to generate or parameterize the deserialization code at the end of the serialized data will

IPdu unused area default **0 1 0 1 0 1 0 1**

<span id="page-18-2"></span>**[SWS\_ComXf\_00037] Buffer reservation for further transformers**

fined in the [ISignalGroup](#page-33-1) which are processed by further transformers.c

AUTOSAR CP R24-11

Signal Group with gaps

in signal layout

IPdu Unused Areas Default

Signal IPdu with default and group signal values

4

<span id="page-19-0"></span>protocol String 0..1 attr Specifies the protocol that is implemented by this

<span id="page-19-1"></span>version String 0..1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

*Note* Configuration of the buffer properties the transformer needs to work.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Aggregated by* [TransformationTechnology.](#page-18-3)[bufferProperties](#page-18-5)

*Attribute Type Mult. Kind Note*

*Note* Specifies the transformer class of a transformer. *Aggregated by* [TransformationTechnology](#page-18-3)[.transformerClass](#page-19-2)

custom The transformer is a custom transformer.

safety The transformer is a safety transformer.

security The transformer is a security transformer.

<span id="page-19-3"></span>serializer The transformer is a serializing transformer.

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

**Tags:**

[TransformerClassEnum](#page-19-5) 0..1 attr Specifies to which transformer class this transformer belongs.

<span id="page-19-5"></span>**Table 7.1: TransformationTechnology**

<span id="page-19-4"></span>**Table 7.2: TransformerClassEnum**

headerLength Integer 0..1 attr Defines the length of the header (in bits) this transformer

**Table 7.3: BufferProperties**

20 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

buffer.

inPlace Boolean 0..1 attr If set, the transformer uses the input buffer as output

will add in front of the data.

internal state or not.

SWC's original data.

0..1 aggr A transformer can be configured with transformer specific

**Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

atp.Splitkey=transformationDescription, transformation

*Class* **TransformationTechnology**

<span id="page-19-6"></span>[Transformation](#page-20-4) [Description](#page-20-4)

*Enumeration* **TransformerClassEnum**

*Literal Description*

*Class* **BufferProperties**

*Base ARObject*

hasInternal State

needsOriginal Data

transformation Description

<span id="page-19-2"></span>transformer Class

*Class TransformationDescription* (abstract)

*Base ARObject*, *Describable*

<span id="page-20-0"></span>**7.2 Error classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-5)

Error code if any other API service, except Get VersionInfo, is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

<span id="page-20-2"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-20-1"></span>**7.2.1 Development Errors**

BSW modules.

d

Init.

c

selected

Description

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

<span id="page-20-4"></span>transformer specific properties.

*Aggregated by* [TransformationTechnology.](#page-18-3)[transformationDescription](#page-19-6) *Attribute Type Mult. Kind Note* – – – – –

*Note* The TransformationDescription is the abstract class that can be used by specific transformers to add

*Subclasses* EndToEndTransformationDescription, SOMEIPTransformationDescription, UserDefinedTransformation

**Table 7.4: TransformationDescription**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[8\]](#page-7-9) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-20-3"></span>**[SWS\_ComXf\_00028] Definiton of development errors in module ComXf**

*Type of error Related error code Error value*

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

21 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

<span id="page-21-0"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-21-1"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

22 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

In the Module Interlink Headers file which is imported by the COM Based Transformer, all [ImplementationDataType](#page-36-1)s known to the RTE are included. Using this mechanism, the COM Based Transformer knows all data types of data which shall be trans-

<span id="page-22-4"></span>**[SWS\_ComXf\_91000] Definition of imported datatypes of module ComXf**

<span id="page-22-5"></span>**[SWS\_ComXf\_00030] Definition of datatype ComXf\_ConfigType**

*Description* This is the type of the data structure containing the initialization data for the transformer.

The COM Based Transformer provides the specific interfaces generally required by [\[2\]](#page-7-3).

23 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-12-7) [SRS\\_BSW\\_00441](#page-12-8)

<span id="page-22-6"></span>implementation specific *Type* –

*Comment* –

<span id="page-22-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00402](#page-12-6)

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

<span id="page-22-1"></span>**8.1 Imported types**

<span id="page-22-2"></span>**8.2 Type definitions**

*Name* ComXf\_ConfigType

*Kind* Structure

*Available via* ComXf.h

<span id="page-22-3"></span>**8.3 Function definitions**

formed.

d

c

d

c

*Elements*

<span id="page-23-1"></span>**[SWS\_ComXf\_00006]**

[formationTechnology](#page-18-3).c

<span id="page-23-0"></span>**8.3.1 ComXf\_<transformerId>**

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Service Name* ComXf\_<transformerId>

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* ComXf.h

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 ComXf\_<transformerId> (

)

uint8\* buffer, uint32\* bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Serialization successful

serialized data.

bufferLength Used length of the buffer

*Description* This function transforms a Sender/Receiver communication using the serialization of COM

• type is data type of the data element after all data conversion activities of the

• paramtype is derived from type according to the parameter passing rules rules defined by the *SRS BSW General* [\[5\]](#page-7-6) (see [SRS\_BSW\_00484], [SRS\_BSW\_-

24 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

Based Transformer. It takes the data element as input and outputs a uint8 array containing the

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

transformer in a chain.

d

c

where

RTE

*Upstream requirements:* [SRS\\_Xfrm\\_00011](#page-12-4)

dThe COM Based Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-18-3) is referenced as the first reference in the list of ordered references [transformerChain](#page-30-2) from a [DataTransformation](#page-30-1) to a [Trans-](#page-18-3)

That means, only the first transformer in a transformer chain can be a COM Based Transformer because serializer transformer are in general only allowed to be the first

<span id="page-23-2"></span>**[SWS\_ComXf\_00007] Definition of API function ComXf\_<transformerId>**

00485], and [SRS\_BSW\_00486]) and *SWS BSW General* [\[8\]](#page-7-9) (see [SWS\_BSW\_-

• transformerId is the name pattern for the transformer specified be the *Gen-*

The function specified in [\[SWS\\_ComXf\\_00007\]](#page-23-2) exists for each transformed

dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-23-2) shall exist for the first reference in the list of ordered references [transformerChain](#page-30-2) from a [DataTransformation](#page-30-1) to a [TransformationTechnology](#page-18-3) if the [DataTransformation](#page-30-1) is referenced by an [ISignalGroup](#page-33-1) in the role [comBasedSignalGroupTransformation](#page-33-0) where the [ISignalGroup](#page-33-1) references a [SystemSignalGroup](#page-38-0) which is referenced by [Sender-](#page-37-2)

dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-23-2) shall serialize complex data elements of Sender/Receiver communication into a linear byte array representation using the

<span id="page-24-3"></span>**[SWS\_ComXf\_00010] Definition of API function ComXf\_Inv\_<transformerId>**

buffer Buffer allocated by the RTE, where the still serialized data are

stored by the Rte

bufferLength Used length of the buffer

5

25 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*eral Specification on Transformers* [\[2\]](#page-7-3) [SWS\_Xfrm\_00062].

Sender/Receiver communication which uses the COM Based Transformer.

00186])

<span id="page-24-1"></span>**[SWS\_ComXf\_00008]**

<span id="page-24-2"></span>**[SWS\_ComXf\_00009]**

d

COM Based Transformation.c

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

[ReceiverToSignalGroupMapping](#page-37-2).c

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

<span id="page-24-0"></span>**8.3.2 ComXf\_Inv\_<transformerId>**

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Service Name* ComXf\_Inv\_<transformerId>

)

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 ComXf\_Inv\_<transformerId> (

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

4

*Description* This function deserializes a Sender/Receiver communication using the deserialization of COM

• type is data type of the data element before all data conversion activities of the

• transformerId is the name pattern for the transformer specified in [SWS\_-

The function specified in [\[SWS\\_ComXf\\_00010\]](#page-24-3) exists for each transformed

dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-24-3) shall exist for the first reference in the list of ordered references [transformerChain](#page-30-2) from a [DataTransformation](#page-30-1) to a [TransformationTechnology](#page-18-3) if the [DataTransformation](#page-30-1) is referenced by an [ISignalGroup](#page-33-1) in the role [comBasedSignalGroupTransformation](#page-33-0) where the [ISignalGroup](#page-33-1) references a [SystemSignalGroup](#page-38-0) which is referenced by [Sender-](#page-37-2)

dIf ComXf\_Inv\_<transformerId> specified in [\[SWS\\_ComXf\\_00010\]](#page-24-3) is called with buffer equal to NULL\_PTR and bufferLength equal to 0, then the output buffer buffer shall not be changed and ComXf\_Inv\_<transformerId> shall return with

dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-24-3) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver communication using the COM

26 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

Sender/Receiver communication which uses the COM Based Transformation.

contains the deserialized data element

Based Transformer. It takes the uint8 array containing the serialized data as input and outputs

*Parameters (out)* dataElement Data element which is the result of the transformation and

the original data element which will be passed to the Rte.

*Return value* uint8 0x00 (E\_OK): Serialization successful

*Parameters (inout)* None

*Available via* ComXf.h

Xfrm\_00062] ([\[2\]](#page-7-3)).

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

[ReceiverToSignalGroupMapping](#page-37-2).c

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

*Upstream requirements:* [SRS\\_Xfrm\\_00201](#page-12-1)

<span id="page-25-1"></span>**[SWS\_ComXf\_00011]**

<span id="page-25-0"></span>**[SWS\_ComXf\_00035]**

<span id="page-25-2"></span>**[SWS\_ComXf\_00012]**

Based Transformation.c

E\_NO\_DATA.c

c

where

RTE

<span id="page-26-0"></span>**8.3.3 ComXf\_Init**

*Service Name* ComXf\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

<span id="page-26-1"></span>**8.3.4 ComXf\_DeInit**

*Service Name* ComXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

*Syntax* void ComXf\_DeInit (

void )

*Description* This service deinitializes the transformer.

*Syntax* void ComXf\_Init (

)

d

c

d

c

<span id="page-26-2"></span>**[SWS\_ComXf\_00026] Definition of API function ComXf\_Init**

[const ComXf\\_ConfigType\\*](#page-22-6) config

*Parameters (in)* config Pointer to the transformer's configuration data.

*Description* This service initializes the transformer for the further processing.

<span id="page-26-3"></span>**[SWS\_ComXf\_00027] Definition of API function ComXf\_DeInit**

27 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-9) [SRS\\_BSW\\_00411](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-9) [SRS\\_BSW\\_00411](#page-12-10)

<span id="page-27-0"></span>**8.3.5 ComXf\_GetVersionInfo**

*Service Name* ComXf\_GetVersionInfo

*Service ID [hex]* 0x00

*Return value* None

*Available via* ComXf.h

<span id="page-27-1"></span>**8.4 Callback notifications**

<span id="page-27-2"></span>**8.5 Scheduled functions**

<span id="page-27-3"></span>**8.6 Expected interfaces**

COM Based Transformer has no callback notifications.

COM Based Transformer has no scheduled functions.

COM Based Transformer has no expected interfaces.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void ComXf\_GetVersionInfo (

)

d

c

<span id="page-27-4"></span>**[SWS\_ComXf\_00024] Definition of API function ComXf\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of the called transformer module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

28 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-12-9) [SRS\\_BSW\\_00411](#page-12-10)

<span id="page-28-0"></span>**9 Sequence diagrams**

There are no sequence diagrams applicable to COM Based Transformer.

29 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-29-0"></span>**10 Configuration specification**

dThe COM Based Transformer is configured based on the COM module configura-

Still, there is an EcuC necessary to map the implementation of the transformer. The

dThe vendor specific module definition of the COM Based Transformer - based on the Xfrm configuration [\[2\]](#page-7-3) - may be extended by the vendor to support the close interaction

dThe COM Based Transformer shall be configured to be postBuild when the configuration of the Com module [\[4\]](#page-7-5) is postBuild for the respective ComSignalGroups.c

dThe [apiServicePrefix](#page-30-3) of the COM Based Transformer's EcuC shall be set to

30 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Upstream requirements:* [SRS\\_Xfrm\\_00202](#page-12-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00202](#page-12-2)

*Upstream requirements:* [SRS\\_Xfrm\\_00202](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00159,](#page-12-11) [SRS\\_Xfrm\\_00202](#page-12-2)

EcuC defined in [\[2\]](#page-7-3) shall be used.

<span id="page-29-2"></span>**[SWS\_ComXf\_00031]**

<span id="page-29-3"></span>**[SWS\_ComXf\_00033]**

with the Com module [\[4\]](#page-7-5).c

<span id="page-29-4"></span>**[SWS\_ComXf\_00034]**

<span id="page-29-1"></span>**[SWS\_ComXf\_00025]**

ComXf.c

tion [\[4\]](#page-7-5).c

<span id="page-30-1"></span>0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

\* ref This attribute represents the definition of a chain of

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

be defined the apiServicePrefix defines the API namespace of the derived instances, e.g. Cdd, Xfrm

(previously known as post-build selectable configuration

sets). TRUE means yes, FALSE means no.

(ComXf, SomeIpXf, E2EXf).

specific module definition. **Stereotypes:** atpSplitable

atp.Splitkey=container.shortName xml.sequenceOffset=11

**Tags:**

Boolean 0..1 attr Indicates if a module supports different post-build variants

be applied.

Boolean 0..1 attr Specifies whether the transformer chain is executed even

<span id="page-30-0"></span>**A Referenced Meta Classes**

*Aggregated by* DataTransformationSet.dataTransformation

DataTransformationKind

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

*Class* **DataTransformation**

Enum

*Class* **EcucModuleDef**

*Aggregated by* ARPackage.element

[Transformation](#page-18-3) [Technology](#page-18-3)

data

Kind

Data Unavailability

Transformation

executeDespite

postBuildVariant Support

<span id="page-30-2"></span>transformer Chain (ordered)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-30-4"></span>**Table A.1: DataTransformation**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix CIdentifier 0..1 attr For modules where several instances of the VSMD can

container EcucContainerDef \* aggr Aggregates the top-level container definitions of this

5

31 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-30-3"></span>*DefinitionElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

directly in the scope of describing specific meta-model semantics.

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

as subsequent integrity checks.

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

**Stereotypes:** atpUriDef

4

**Table A.2: EcucModuleDef**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

dataTypePolicy DataTypePolicyEnum 0..1 attr With the aggregation of SwDataDefProps an ISignal

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

[DataTransformation](#page-30-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

5

32 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-31-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

[EcucModuleDef](#page-30-4) 0..1 ref Optional reference from the Vendor Specific Module

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

SystemSignalGroup.

*Aggregated by* ARPackage.element

refinedModule

supported ConfigVariant

data

Transformation

*Class* **ISignal**

Def

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Value" and the Data Semantics. **Stereotypes:** atpSplitable

expected data is received.

transmitted in the ISignal.

network payload.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

**Tags:** atp.Splitkey=networkRepresentationProps

The value is expected to cover the entire expected ISignal

inclusion of legacy system signals.

4

Value".

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

ValueSpecification \* aggr Value used to fill data on the receiver side, if less then

systemSignal SystemSignal 0..1 ref Reference to the System Signal that is supposed to be

5

33 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

shall not be used.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 0..1 attr Size of the signal in bits. The size needs to be derived

*Class* **ISignal**

network Representation Props

reception DefaultValue (ordered)

timeout Substitution Value

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

**Tags:** atp.Splitkey=transformationISignalProps

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

atp.Splitkey=comBasedSignalGroupTransformation.data

VFB level and that is supposed to be transmitted in the

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

**Tags:** atp.Splitkey=transformationISignalProps

**Stereotypes:** atpSplitable; atpVariation

Transformation, comBasedSignalGroup Transformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

4

**Table A.3: ISignal**

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

iSignal [ISignal](#page-31-0) \* ref Reference to a set of ISignals that shall always be kept

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-33-0"></span>[DataTransformation](#page-30-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

[SystemSignalGroup](#page-38-0) 0..1 ref Reference to the SystemSignalGroup that is defined on

class.

**Table A.4: ISignalGroup**

34 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

ISignalGroup.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-33-1"></span>Signal Group is sent in different SignalIPdus to multiple receivers.

*Class* **ISignal**

*Class* **ISignalGroup**

*Aggregated by* ARPackage.element

comBased SignalGroup Transformation

systemSignal Group

transformation ISignalProps

TransformationISignal

a COM Signal Group.

atp.recommendedPackage)

*Attribute Type Mult. Kind Note*

TransformationISignal

Props

**Tags:** atp.recommendedPackage=ISignalGroup

Props

transformation ISignalProps

Modes). This information is mandatory for the sender in a System Extract. This information may be omitted on

receivers in a System Extract.

atpVariation: The timing of a Pdu can vary. **Stereotypes:** atpSplitable; atpVariation

Specification.variationPoint.shortLabel vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

PduMapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=iPduTimingSpecification, iPduTiming

atpVariation: The content of a PDU can be variable.

atp.Splitkey=iSignalToPduMapping.shortName, iSignalTo

used areas of an IPDU with this bit-pattern. This attribute

is mandatory to avoid undefined behavior. This byte-pattern will be repeated throughout the IPdu.

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

*Class* **ISignalIPdu**

*Aggregated by* ARPackage.element

*Class* **ISignalToIPduMapping**

the ISignal within an ISignalIPdu. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by* [ISignalIPdu](#page-34-0)[.iSignalToPduMapping,](#page-34-2) NmPdu.iSignalToIPduMapping

*Attribute Type Mult. Kind Note*

iPduTiming Specification

<span id="page-34-2"></span>iSignalToPdu Mapping

unusedBit Pattern

Interface Layer.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

A maximum of one dynamic length signal per IPdu is allowed.

**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mult. Kind Note*

*Note* Represents the IPdus handled by Com. The ISignalIPdu assembled and disassembled in AUTOSAR

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *Identifiable*, *MultilanguageReferrable*,

*PackageableElement*, *Pdu*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

IPduTiming 0..1 aggr Timing specification for Com IPdus (Transmission

**Tags:**

**Tags:**

Integer 0..1 attr AUTOSAR COM and AUTOSAR IPDUM are filling not

<span id="page-34-1"></span>**Table A.5: ISignalIPdu**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-31-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

5

35 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

IPdu.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

[ISignalToIPduMapping](#page-34-1) \* aggr Definition of SignalToIPduMappings included in the Signal IPdu.

<span id="page-34-0"></span>COM consists of one or more signals. In case no multiplexing is performed this IPdu is routed to/from the

SignalIPdu. If an ISignalToIPduMapping for an ISignal Group is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu

For an ISignalGroup the packingByteOrder is irrelevant

Please note that the way the bytes will be actually sent on the bus does not impact this representation: they will always be seen by the software as a byte array.

If a mapping for the ISignalGroup is defined, this attribute

signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

Note that the exact bit position of the updateIndicationBit Position is linked to the value of the attribute packingByte Order because the method of finding the bit position is different for the values mostSignificantByteFirst and most SignificantByteLast. This means that if the value of packingByteOrder is changed while the value of update IndicationBitPosition remains unchanged the exact bit position of updateIndicationBitPosition within the enclosing ISignalIPdu still undergoes a change. This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte

a signal within an SignalIPdu. It denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most

and the packingByteOrder shall be ignored.

(see the startPosition attribute description).

4

ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

and shall be ignored.

significant bit in byte 0 is bit 7.

is irrelevant and shall be ignored.

send triggering of the ISignalIPdu.

irrelevant and shall be ignored.

UnlimitedInteger 0..1 attr The UpdateIndicationBit indicates to the receivers that the

0 is bit 7.

**Table A.6: ISignalToIPduMapping**

36 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

iSignalGroup [ISignalGroup](#page-33-1) 0..1 ref Reference to an ISignalGroup that is mapped into the

startPosition UnlimitedInteger 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

*Class* **ISignalToIPduMapping**

packingByte Order

update IndicationBit Position

*Class* **ImplementationDataType**

<span id="page-36-1"></span>C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

clientServer Annotation

delegatedPort Annotation

*Element*, *Referrable*

ImplementationData TypeElement

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

0..1 aggr Annotations on this delegated port.

**Stereotypes:** atpSplitable

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-36-0"></span>**Table A.7: ImplementationDataType**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

5

37 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:** VariableDataPrototypeIn

Elements and ApplicationRecordElements to Signals of

\* aggr Annotations on this parameter port.

communication.

4

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement VariableDataPrototype \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

<span id="page-37-2"></span>ReceiverInterface

which is mapped to a signal group.

datatypes of the composite type

0..1 aggr The CompositeTypeMapping maps the ApplicationArray

SystemInstanceRef

the SignalGroup.

<span id="page-37-0"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.9: SenderReceiverInterface**

*Note* Mapping of a sender receiver communication data element with a composite datatype to a signal group.

dataElement VariableDataPrototype 0..1 iref Reference to a data element with a composite datatype

signalGroup [SystemSignalGroup](#page-38-0) 0..1 ref Reference to the signal group, which contain all primitive

**Table A.10: SenderReceiverToSignalGroupMapping**

38 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

<span id="page-37-1"></span>**Table A.8: PortPrototype**

*Class PortPrototype* (abstract)

Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Class* **SenderReceiverToSignalGroupMapping**

*Base ARObject*, *DataMapping Aggregated by* SystemMapping.dataMapping

typeMapping SenderRecComposite

TypeMapping

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

IoHwAbstractionServer

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

invalidation Policy

Set

metaDataItem

*Class* **SystemSignalGroup**

*Aggregated by* ARPackage.element

transforming SystemSignal

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-38-0"></span>guarantee the atomic transfer of AUTOSAR composite data types.

**Tags:** atp.recommendedPackage=SystemSignalGroups

described by the ISignalGroup element.

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

*Note* A signal group refers to a set of signals that shall always be kept together. A signal group is used to

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

systemSignal SystemSignal \* ref Reference to a set of SystemSignals that shall always be

**Table A.11: SystemSignalGroup**

39 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

The SystemSignalGroup defines a signal grouping on VFB level. On cluster level the Signal grouping is

kept together.

contain the transformed (linear) data.

SystemSignal 0..1 ref Optional reference to the SystemSignal which shall

<span id="page-39-0"></span>**B History of Constraints and Specification Items**

**R4.2.1**

**R4.2.2**

[\[SWS\\_ComXf\\_00032\]](#page-9-0)

[\[SWS\\_ComXf\\_00028\]](#page-20-3)

**R4.3.0**

none

none

<span id="page-39-3"></span>**B.2.1 Added Specification Items in 4.2.2**

<span id="page-39-4"></span>**B.2.2 Changed Specification Items in 4.2.2**

<span id="page-39-5"></span>**B.2.3 Deleted Specification Items in 4.2.2**

<span id="page-39-7"></span>**B.3.1 Added Specification Items in 4.3.0**

<span id="page-39-8"></span>**B.3.2 Changed Specification Items in 4.3.0**

<span id="page-39-9"></span>**B.3.3 Deleted Specification Items in 4.3.0**

Initial document release.

<span id="page-39-1"></span>**B.1 Constraint History of this Document according to AUTOSAR**

<span id="page-39-2"></span>**B.2 Constraint History of this Document according to AUTOSAR**

<span id="page-39-6"></span>**B.3 Constraint History of this Document according to AUTOSAR**

[SWS\_ComXf\_00001] [\[SWS\\_ComXf\\_00004\]](#page-16-2) [\[SWS\\_ComXf\\_00006\]](#page-23-1) [\[SWS\\_ComXf\\_-](#page-23-2)

40 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[00007\]](#page-23-2) [\[SWS\\_ComXf\\_00008\]](#page-24-1) [\[SWS\\_ComXf\\_00010\]](#page-24-3) [\[SWS\\_ComXf\\_00011\]](#page-25-1)

[\[SWS\\_ComXf\\_00033\]](#page-29-3) [\[SWS\\_ComXf\\_00034\]](#page-29-4) [\[SWS\\_ComXf\\_00035\]](#page-25-0)

<span id="page-40-0"></span>**B.4 Constraint History of this Document according to AUTOSAR**

<span id="page-40-4"></span>**B.5 Constraint History of this Document according to AUTOSAR**

<span id="page-40-8"></span>**B.6 Constraint History of this Document according to AUTOSAR**

41 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**R4.3.1**

[\[SWS\\_ComXf\\_00036\]](#page-17-3)

**R4.4.0**

**R19-11**

none

none

none

<span id="page-40-1"></span>**B.4.1 Added Specification Items in 4.3.1**

<span id="page-40-2"></span>**B.4.2 Changed Specification Items in 4.3.1**

[\[SWS\\_ComXf\\_00007\]](#page-23-2) [\[SWS\\_ComXf\\_00023\]](#page-9-7)

<span id="page-40-3"></span>**B.4.3 Deleted Specification Items in 4.3.1**

<span id="page-40-5"></span>**B.5.1 Added Specification Items in 4.4.0**

<span id="page-40-6"></span>**B.5.2 Changed Specification Items in 4.4.0**

[\[SWS\\_ComXf\\_00007\]](#page-23-2) [\[SWS\\_ComXf\\_00020\]](#page-18-1)

<span id="page-40-7"></span>**B.5.3 Deleted Specification Items in 4.4.0**

[SWS\_ComXf\_00001] [SWS\_ComXf\_00014]

<span id="page-40-9"></span>**B.6.1 Added Specification Items in 19-11**

<span id="page-41-0"></span>**B.6.2 Changed Specification Items in 19-11**

<span id="page-41-1"></span>**B.6.3 Deleted Specification Items in 19-11**

<span id="page-41-3"></span>**B.7.1 Added Specification Items in R20-11**

<span id="page-41-4"></span>**B.7.2 Changed Specification Items in R20-11**

<span id="page-41-5"></span>**B.7.3 Deleted Specification Items in R20-11**

<span id="page-41-7"></span>**B.8.1 Added Specification Items in R21-11**

<span id="page-41-8"></span>**B.8.2 Changed Specification Items in R21-11**

<span id="page-41-9"></span>**B.8.3 Deleted Specification Items in R21-11**

<span id="page-41-2"></span>**B.7 Constraint History of this Document according to AUTOSAR**

<span id="page-41-6"></span>**B.8 Constraint History of this Document according to AUTOSAR**

42 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

none

none

none

none

none

none

none

**R20-11**

**R21-11**

[\[SWS\\_ComXf\\_00037\]](#page-18-2)

<span id="page-42-0"></span>**B.9 Constraint History of this Document according to AUTOSAR**

<span id="page-42-4"></span>**B.10 Constraint History of this Document according to AUTOSAR**

43 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**R22-11**

**R23-11**

none

none

none

none

none

none

<span id="page-42-1"></span>**B.9.1 Added Specification Items in R22-11**

<span id="page-42-2"></span>**B.9.2 Changed Specification Items in R22-11**

<span id="page-42-3"></span>**B.9.3 Deleted Specification Items in R22-11**

<span id="page-42-5"></span>**B.10.1 Added Specification Items in R23-11**

<span id="page-42-6"></span>**B.10.2 Changed Specification Items in R23-11**

<span id="page-42-7"></span>**B.10.3 Deleted Specification Items in R23-11**

<span id="page-43-0"></span>**B.11 Constraint History of this Document according to AUTOSAR**

**Table B.1: Added Specification Items in R24-11**

**Table B.2: Changed Specification Items in R24-11**

**R24-11**

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-43-1"></span>**B.11.1 Added Specification Items in R24-11**

<span id="page-43-2"></span>**B.11.2 Changed Specification Items in R24-11**

[\[SWS\\_ComXf\\_00026\]](#page-26-2) Definition of API function ComXf\_Init [\[SWS\\_ComXf\\_00027\]](#page-26-3) Definition of API function ComXf\_DeInit

<span id="page-43-3"></span>**B.11.3 Deleted Specification Items in R24-11**

[ECUC\_Com\_00001] Definition of EcucForeignReferenceDef

[ECUC\_Com\_00002] Definition of EcucForeignReferenceDef

ComSystemTemplateSignalGroupRef

ComSystemTemplateSystemSignalRef [ECUC\_Com\_00017] Definition of EcucIntegerParamDef ComTxIPduUnusedAreasDefault [ECUC\_Com\_00119] Definition of EcucEnumerationParamDef ComIPduSignalProcessing

[ECUC\_Com\_00157] Definition of EcucEnumerationParamDef ComSignalEndianness

[ECUC\_Com\_00127] Definition of EcucEnumerationParamDef ComSignalType

[ECUC\_Com\_00158] Definition of EcucIntegerParamDef ComBitSize [ECUC\_Com\_00165] Definition of EcucIntegerParamDef ComHandleId [ECUC\_Com\_00170] Definition of EcucStringParamDef ComSignalInitValue [ECUC\_Com\_00175] Definition of EcucIntegerParamDef ComIPduHandleId [ECUC\_Com\_00181] Definition of EcucFloatParamDef ComMinimumDelayTime

[ECUC\_Com\_00206] Definition of EcucReferenceDef ComIPduGroupRef [ECUC\_Com\_00259] Definition of EcucIntegerParamDef ComBitPosition [ECUC\_Com\_00340] Definition of EcucParamConfContainerDef ComIPdu

[ECUC\_Com\_00345] Definition of EcucParamConfContainerDef ComSignalGroup

5

44 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[\[SWS\\_ComXf\\_91000\]](#page-22-4) Definition of imported datatypes of module ComXf

4

[ECUC\_Com\_00387] Definition of EcucFunctionNameDef ComIPduCallout

[ECUC\_Com\_00437] Definition of EcucIntegerParamDef ComSignalLength

[ECUC\_Com\_00391] Definition of EcucStringParamDef ComSignalDataInvalidValue

[ECUC\_Com\_00493] Definition of EcucEnumerationParamDef ComIPduDirection [ECUC\_Com\_00496] Definition of EcucParamConfContainerDef ComTxIPdu [ECUC\_Com\_00518] Definition of EcucReferenceDef ComIPduSignalRef

[ECUC\_Com\_00519] Definition of EcucReferenceDef ComIPduSignalGroupRef [ECUC\_Com\_00520] Definition of EcucParamConfContainerDef ComGroupSignal [ECUC\_Com\_00560] Definition of EcucEnumerationParamDef ComTransferProperty

[ECUC\_Com\_00711] Definition of EcucReferenceDef ComPduIdRef

[ECUC\_Com\_00761] Definition of EcucEnumerationParamDef ComIPduType

[ECUC\_Com\_00576] Definition of EcucEnumerationParamDef ComTxIPduClearUpdateBit [ECUC\_Com\_00709] Definition of EcucBooleanParamDef ComIPduCancellationSupport

[ECUC\_Com\_00765] Definition of EcucFunctionNameDef ComIPduTriggerTransmitCallout [ECUC\_Com\_10003] Definition of EcucBooleanParamDef ComSignalGroupArrayAccess [ECUC\_Com\_10006] Definition of EcucStringParamDef ComTimeoutSubstitutionValue [ECUC\_Com\_10012] Definition of EcucChoiceReferenceDef ComIPduMainFunctionRef [ECUC\_Com\_10021] Definition of EcucReferenceDef ComMainFunctionRouteSignalsRef

**Table B.3: Deleted Specification Items in R24-11**

45 of 45 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Number Heading**