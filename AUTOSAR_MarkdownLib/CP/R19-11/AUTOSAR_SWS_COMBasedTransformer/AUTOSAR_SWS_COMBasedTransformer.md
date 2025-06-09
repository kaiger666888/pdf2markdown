**Document Title** Specification of COM Based

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 61

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 662

Transformer

**Document Change History**

• editorial

group.

communica-

• Initial Release

— AUTOSAR CONFIDENTIAL —

• Changed Document Status from

• Removed include file structure

• Updated handling of gaps in the array representation of a signal

• Clarification on parameter passing.

• Updated include file structure figure.

• Exclude support for external trigger

tion [\[SWS\\_ComXf\\_00032\]](#page-8-0)

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

Final to published

• Updated buffer handling

• Clarification on postBuild configuration in chapter [10.](#page-25-0) • Added support for unqueued communication when no data is available in [\[SWS\\_ComXf\\_00035\]](#page-21-0).

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 61

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-1) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-19-0) 20

[9 Sequence diagrams](#page-24-0) 25

[10 Configuration specification](#page-25-0) 26

[A Referenced Meta Classes](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 ComXf\\_<transformerId>](#page-19-4) . . . . . . . . . . . . . . . . . . . . . 20 [8.3.2 ComXf\\_Inv\\_<transformerId>](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [8.3.3 ComXf\\_Init](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.4 ComXf\\_DeInit](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.5 ComXf\\_GetVersionInfo](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Callback notifications](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5 Scheduled functions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6 Expected interfaces](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 Specification of the COM Based Transformer](#page-14-0) . . . . . . . . . . . . . . 15 [7.2 Error classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Transient Faults](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Production Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5 Extended Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . 19

[4.1 Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code file structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 61

[B Used ECU Configuration](#page-33-0) 34

[C History of Constraints and Specification Items](#page-58-0) 59

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

4 of 61

[C.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-58-1) . . 59 [C.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-58-2) . . 59 [C.2.1 Added Traceables in 4.2.2](#page-58-3) . . . . . . . . . . . . . . . . . . . . 59 [C.2.2 Changed Traceables in 4.2.2](#page-58-4) . . . . . . . . . . . . . . . . . . 59 [C.2.3 Deleted Traceables in 4.2.2](#page-58-5) . . . . . . . . . . . . . . . . . . . 59 [C.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-58-6) . . 59 [C.3.1 Added Traceables in 4.3.0](#page-58-7) . . . . . . . . . . . . . . . . . . . . 59 [C.3.2 Changed Traceables in 4.3.0](#page-58-8) . . . . . . . . . . . . . . . . . . 59 [C.3.3 Deleted Traceables in 4.3.0](#page-58-9) . . . . . . . . . . . . . . . . . . . 59 [C.4 Constraint History of this Document according to AUTOSAR R4.3.1](#page-59-0) . . 60 [C.4.1 Added Traceables in 4.3.1](#page-59-1) . . . . . . . . . . . . . . . . . . . . 60 [C.4.2 Changed Traceables in 4.3.1](#page-59-2) . . . . . . . . . . . . . . . . . . 60 [C.4.3 Deleted Traceables in 4.3.1](#page-59-3) . . . . . . . . . . . . . . . . . . . 60 [C.5 Constraint History of this Document according to AUTOSAR R4.4.0](#page-59-4) . . 60 [C.5.1 Added Traceables in 4.4.0](#page-59-5) . . . . . . . . . . . . . . . . . . . . 60 [C.5.2 Changed Traceables in 4.4.0](#page-59-6) . . . . . . . . . . . . . . . . . . 60 [C.5.3 Deleted Traceables in 4.4.0](#page-59-7) . . . . . . . . . . . . . . . . . . . 60 [C.6 Constraint History of this Document according to AUTOSAR R19-11](#page-59-8) . 60 [C.6.1 Added Traceables in 19-11](#page-59-9) . . . . . . . . . . . . . . . . . . . 60 [C.6.2 Changed Traceables in 19-11](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [C.6.3 Deleted Traceables in 19-11](#page-60-1) . . . . . . . . . . . . . . . . . . 61

<span id="page-4-0"></span>**1 Introduction and functional overview**

packed data representations.

5 of 61

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. The COM Based Transformer provides this functionality when the target bus system uses a fixed communication matrix with

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

6 of 61

No specific terms have been introduced additionally to those already defined in [\[1\]](#page-6-2).

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-6-4"></span>[3] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-6-5"></span>[4] Specification of Communication AUTOSAR\_SWS\_COM

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_SWS\_BSWGeneral

<span id="page-6-7"></span>[6] Requirements on Transformer AUTOSAR\_SRS\_Transformer

<span id="page-6-8"></span>[7] System Template

7 of 61

<span id="page-6-3"></span>[2] General Specification on Transformers AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-6-6"></span>[5] General Requirements on Basic Software Modules

<span id="page-6-9"></span>[8] General Specification of Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**References**

<span id="page-6-2"></span>[1] Glossary

<span id="page-7-0"></span>**3.2 Related standards and norms**

and required specification for COM Based Transformer.

AUTOSAR provides a General Specification on Transformers [\[2\]](#page-6-3), which is also valid for

Thus, the specification ASWS Transformer General shall be considered as additional

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-7-1"></span>**3.3 Related specification**

COM Based Transformer.

Not applicable.

8 of 61

<span id="page-8-1"></span>**4 Constraints and assumptions**

For the COM Based Transformer all general transformer limitations (see [\[2\]](#page-6-3)) apply.

**[SWS\_ComXf\_00017]** dThe COM Based Transformer does not support Client-Server

**[SWS\_ComXf\_00032]** dThe COM Based Transformer does not support external trig-

<span id="page-8-5"></span>**[SWS\_ComXf\_00018]** dThe COM Based Transformer only supports composite data

If the use-case occurs that a single primitive data element shall be handled by the COM Based Transformer (because there shall be a E2E protection performed after the serialization) the data element shall be wrapped in a structure. The structure would then just contain one entry, the signal group on COM level would also have the E2E

**[SWS\_ComXf\_00019]** dThe COM Based Transformer only supports fix sized data

<span id="page-8-7"></span>**[SWS\_ComXf\_00022]** dThe COM Based Transformer only supports signal groups

<span id="page-8-8"></span>**[SWS\_ComXf\_00023]** dThe COM Based Transformer shall support signal group where all group signals are mapped successively (possibly with gaps where positions in the signal group layout have no corresponding signal defined) to the IPdu.c*[\(SRS\\_-](#page-10-1)*

The COM Based Transformer can be used for all domain applications when a fixed

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-8-4"></span>Additionally the following restrictions apply for the COM Based Transformer:

<span id="page-8-2"></span>**4.1 Limitations**

<span id="page-8-6"></span>parts included.

*[Xfrm\\_00201\)](#page-10-1)*

9 of 61

types.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

<span id="page-8-0"></span>communication.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

ger communication.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

which are byte aligned.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

<span id="page-8-3"></span>**4.2 Applicability to car domains**

communication matrix is used.

types (i.e. Signal Groups from COM).c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

<span id="page-9-0"></span>**5 Dependencies to other modules**

The source code file structure is defined in the [\[2\]](#page-6-3).

<span id="page-9-1"></span>**5.1 File structure**

10 of 61

<span id="page-9-2"></span>**5.1.1 Code file structure**

The AUTOSAR RTE [\[3\]](#page-6-4) has to exist to execute the COM Based Transformer.

The AUTOSAR COM configuration [\[4\]](#page-6-5) of the data handled by the COM Based Transformer has to exists in order to allow the configuration of the COM Based Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[\[SWS\\_ComXf\\_00024\]](#page-23-4) [\[SWS\\_ComXf\\_00026\]](#page-22-2)

[\[SWS\\_ComXf\\_00024\]](#page-23-4) [\[SWS\\_ComXf\\_00026\]](#page-22-2)

[\[SWS\\_ComXf\\_00003\]](#page-14-1) [\[SWS\\_ComXf\\_00006\]](#page-19-6)

[\[SWS\\_ComXf\\_00004\]](#page-14-2) [\[SWS\\_ComXf\\_00005\]](#page-14-3) [\[SWS\\_ComXf\\_00007\]](#page-19-7) [\[SWS\\_ComXf\\_00008\]](#page-20-0) [\[SWS\\_ComXf\\_00009\]](#page-20-1) [\[SWS\\_ComXf\\_00010\]](#page-21-2) [\[SWS\\_ComXf\\_00011\]](#page-21-3) [\[SWS\\_ComXf\\_00012\]](#page-21-4) [\[SWS\\_ComXf\\_00013\]](#page-15-0) [\[SWS\\_ComXf\\_00015\]](#page-14-4) [\[SWS\\_ComXf\\_00016\]](#page-14-5) [\[SWS\\_ComXf\\_00017\]](#page-8-4) [\[SWS\\_ComXf\\_00018\]](#page-8-5) [\[SWS\\_ComXf\\_00019\]](#page-8-6) [\[SWS\\_ComXf\\_00020\]](#page-15-1) [\[SWS\\_ComXf\\_00021\]](#page-14-6) [\[SWS\\_ComXf\\_00022\]](#page-8-7) [\[SWS\\_ComXf\\_00023\]](#page-8-8) [\[SWS\\_ComXf\\_00032\]](#page-8-0) [\[SWS\\_ComXf\\_00035\]](#page-21-0)

[\[SWS\\_ComXf\\_00005\]](#page-14-3) [\[SWS\\_ComXf\\_00020\]](#page-15-1) [\[SWS\\_ComXf\\_00025\]](#page-25-1) [\[SWS\\_ComXf\\_00031\]](#page-25-2) [\[SWS\\_ComXf\\_00033\]](#page-25-3) [\[SWS\\_ComXf\\_00034\]](#page-25-4)

[\[SWS\\_ComXf\\_00025\]](#page-25-1)

[\[SWS\\_ComXf\\_00028\]](#page-17-3)

[\[SWS\\_ComXf\\_00030\]](#page-19-5)

[\[SWS\\_ComXf\\_00027\]](#page-22-3)

[\[SWS\\_ComXf\\_00027\]](#page-22-3)

[\[SWS\\_ComXf\\_00030\]](#page-19-5)

[\[SWS\\_ComXf\\_00003\]](#page-14-1)

[\[SWS\\_ComXf\\_00036\]](#page-15-2)

[\[SWS\\_ComXf\\_00036\]](#page-15-2)

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-10"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-10-5"></span>**[SRS\_BSW\_00337]** Classification of

**Feature Description Satisfied by**

development errors

post-build configuration

provide a function to read out the version information of a dedicated module implementation

Software Modules shall apply a naming rule for enabling/disabling the existence of the API

macro and function

classes shall exist

to a specific transformer

Transformer shall define the serialization of atomic and structured data elements into linear arrays based on a fixed data mapping

Transformer shall take its configuration from the COM

— AUTOSAR CONFIDENTIAL —

configuration

<span id="page-10-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-10-7"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-10-3"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer

<span id="page-10-4"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong

<span id="page-10-1"></span>**[SRS\_Xfrm\_00201]** The COM Based

<span id="page-10-2"></span>**[SRS\_Xfrm\_00202]** The COM Based

11 of 61

module

class

<span id="page-10-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall

<span id="page-10-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

AUTOSAR Basic Software shall support a tool based

fulfillments of these.

The following table references the features specified in [\[5\]](#page-6-6) and [\[6\]](#page-6-7) and links to the

<span id="page-11-0"></span>**7 Functional specification**

Transformer.

Header & Footer

the bus to the receiver(s).

1

not.

12 of 61

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains - if the configuration demands this - the COM Based

1. Rte\_Write\_a {x,y,z}

4. one large byte array

Application SWC

RTE

**- AUTOSAR Confidential -**

**Figure 7.1: Overview of COM Based Transformer**

The COM Based Transformer on the sender side serializes the data of the SWC and brings them into a uint8-array representation based on the communication matrix description. The uint8-array representation is forwarded to the COM module to be placed inside the respective IPdu. The COM module may analyze (depending on the configuration of the Transmission Mode Selection – TMS) the provided uint8-array and trigger the respective transmission mode. The IPdu is sent via the communication stack over

The RTE of the receiver side executes the transformer chain in the reverse order. The COM Based transformer of the receiver deserializes the linear data back into the origi-

From the SWC's point of view it is totally transparent whether data are transformed or

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Com**

Set date in Insert -> Set footer in Insert -> Header & Footer

nal data structure. These are handed over to the receiving SWC.

5. One call to Com\_SendSignalGroupArray()

2. Data are serialized based on System Desc.

3. Further Transformers add information

crc hash

x y z

AUTOSAR CP R19-11

Pdu

Transmission Mode Selection

y != 0 , z > 200

crc x y z hash

6. Com analyzes uint8-array based on Transmission Mode Selection (TMS)

Signal IPdu showing group signals

Array representation

Array representation

Array representation enhanced by E2E Transformer

adds header data

BufferProperties.headerLength > 0

COM Based Transformer

COM Based Transformer

filled by

result of

<span id="page-12-0"></span>**- AUTOSAR Confidential -**

**Figure 7.2: IPdu and signal layout**

The handling of the data inside COM's IPdu buffer and the transformer buffer is shown

The [ISignalIPdu](#page-28-0) is handled by the COM module as [ComIPdu](#page-48-0) and may contain several parts (signals and signal groups). A signal group in COM is represented by the

In the System Template [\[7\]](#page-6-8) it is possible to define that a signal group shall be handled by the COM Based Transformer. The usage of the COM Based Transformer for a specific transformer chain is defined by the reference [comBasedSignalGroup-](#page-27-0)[Transformation](#page-27-0) from the [ISignalGroup](#page-27-1) to [DataTransformation](#page-26-1) (see figure

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

Signal IPdu Signal

2 D 3

2 D 3

2 D 3

2 D 3

D 2 D 3

Start of data with DataMapping

D 4

D 4 M Further Transformer with

> D 4

> D 4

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

> > D 1

Signal

in figure [7.2.](#page-12-0)

[7.3\)](#page-13-0).

13 of 61

[ComSignalGroup](#page-33-1) container.

M

DataTransformation

0..1 +comBasedSignalGroupTransformation

ISignalGroup

0..1

  «atpVariation,atpSplitable»

 -

«atpVariation,atpSplitable»

+dataTransformation

ARElement

[SignalGroupArrayAccess=](#page-38-0)true parameter defined.

FibexElement

+iSignal 0..\*

> ---

+systemSignal

+transformingSystemSignal

**Figure 7.3: System Template Transformed communication**

In the Ecu configuration of the COM module such [ComSignalGroup](#page-33-1)s have a [Com-](#page-38-0)

If the [ComSignalGroupArrayAccess=](#page-38-0)true then it implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-6-5)) and the start position inside the [ComIPdu](#page-48-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-6-5)). Thus there can be several signals and signal groups defined inside an [ISignalIPdu](#page-28-0) (e.g. 'Signal A' and 'Signal B' are part of the IPdu but are not considered by the COM Based Transformer for the

The Com APIs Com\_SendSignalGroupArray and Com\_ReceiveSignalGroupArray handle the signal group as array representation based on length of the signal group and the start position inside the [ComIPdu](#page-48-0). This array representation contains all signals that belong to the signal group,

As an example in figure [7.2](#page-12-0) the 'Signal Group X' consists of the signals 'M', 'CRC', 'SC', 'D1', 'D2', 'D3', and 'D4'. Thus the RTE will interact with COM based on the whole array

When the RTE interacts with the COM Based Transformer also all the other potential transformers need to be considered in order to determine which part of the array representation of the signal group actually is provided to each transformer since each

E.g. the part of the array representation which holds the 'CRC' and 'SC' signals are handled by the E2E transformer but will not be considered by the COM Based Transformer. The 'M' signal will neither be handled by the E2E transformer nor the COM

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

regardless whether the application software has a data mapping defined or not.

transformer may add data during sending (or remove data during reception).

representation of this signal group with length of the signal group.

Based Transformer. For 'M' a further transformer is responsible.

\*

0..1

-

 -

<span id="page-13-0"></span>SystemSignal

ISignal

+ dataTypePolicy: DataTypePolicyEnum + iSignalType: ISignalTypeEnum [0..1]

+ length: Integer

«atpVariation» SwDataDefProps

+networkRepresentationProps 0..1

+systemSignal

'Signal Group X').

14 of 61

1

+physicalProps 0..1

+ dynamicLength: Boolean

AUTOSAR CP R19-11

Identifiable

ARElement

FibexElement

SystemSignalGroup

+systemSignalGroup 1

The RTE will provide the data buffer from the 'Start of data with DataMapping defined'

Serialization describes the way data is represented in protocol data units (PDUs) transported over a network. For the COM Based Transformer the serialization is defined by the communication matrix using the System Template [\[7\]](#page-6-8). The communication matrix

**[SWS\_ComXf\_00005]** dThe serialization is based on the Ecu configuration of the COM

• the [dataElement](#page-31-1) list defined by the respective [SenderReceiverInterface](#page-31-2),

<span id="page-14-1"></span>**[SWS\_ComXf\_00003]** dThe COM Based transformer shall only be used as the topmost transformer (first) in a transformer chain.c*[\(SRS\\_Xfrm\\_00009,](#page-10-3) [SRS\\_Xfrm\\_00011\)](#page-10-4)*

The COM Based transformer serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer

<span id="page-14-2"></span>**[SWS\_ComXf\_00004]** dThe COM Based transformer defined in this document shall

• the attribute [protocol](#page-16-0) of the [TransformationTechnology](#page-16-1) is set to COM-

• and the attribute [version](#page-16-2) of the [TransformationTechnology](#page-16-1) is set to

• and the attribute [transformerClass](#page-16-3) of the [TransformationTechnology](#page-16-1) is

<span id="page-14-4"></span>**[SWS\_ComXf\_00015]** dThe COM Based Transformer shall support all basic data types that are supported by the COM module in [SWS\_Com\_00675] except for

<span id="page-14-5"></span>**[SWS\_ComXf\_00016]** dThe COM Based Transformer shall handle each [dataEle-](#page-31-1)

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-14-6"></span>[ment](#page-31-1) of the [SenderReceiverInterface](#page-31-2) individually.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

<span id="page-14-0"></span>**7.1 Specification of the COM Based Transformer**

• the Software Components [PortPrototype](#page-31-0),

c*[\(SRS\\_Xfrm\\_00201,](#page-10-1) [SRS\\_Xfrm\\_00202\)](#page-10-2)*

• the [SenderReceiverToSignalGroupMapping](#page-32-0),

<span id="page-14-3"></span>information is taken over to the Ecu configuration of the COM module.

• and the [ISignalToIPduMapping](#page-28-1) for the [SystemSignalGroup](#page-32-1).

location to the COM Based Transformer.

module and

on the receiving side.

Based

1.0.0

c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

15 of 61

be used as a transformer if

set to [serializer](#page-16-4)

UINT8\_DYN.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

**[SWS\_ComXf\_00021]** dThe COM Based Transformer shall handle each [dataEle](#page-31-1)[ment](#page-31-1) of the [SenderReceiverInterface](#page-31-2) like defined for the COM module [\[4\]](#page-6-5) when the COM API Com\_SendSignal (rep. Com\_ReceiveSignal) is called for a shadow

This defines that the COM Based Transformer performs all actions equally to the COM module. This does include functionality like endianess conversion and sign extension.

The COM Configuration implicitly defines the length of the signal group ([SWS\_Com\_- 00845] [\[4\]](#page-6-5)) and the start position inside the [ComIPdu](#page-48-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-6-5)). In order to place the transformed data element into the data buffer provided by the RTE the COM Based Transformer needs to respect the offset introduced by the position of the [ComGroupSignal](#page-41-0) inside the [ComIPdu](#page-48-0) (defined by the start position inside the [ComIPdu](#page-48-0)) and the additional offset introduced by header data which is handled by other transformers called after the COM Based Transformer.

<span id="page-15-2"></span>**[SWS\_ComXf\_00036]** dIf the signal layout of the signal group array representation contains gaps, those gaps shall be set during transmission to the value defined by the [ComTxIPduUnusedAreasDefault](#page-56-0) of the respective [ComTxIPdu](#page-54-0) that this signal

Gaps in the signal group array representation may occur because the layout is not fully packed and there are bits (or even bytes) that have no signal defined for (see [7.4\)](#page-15-3).

> D 4

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

D 4

IPdu unused area default **0 1 0 1 0 1 0 1**

group is mapped to.c*[\(SRS\\_Xfrm\\_00201,](#page-10-1) [SRS\\_Xfrm\\_00202\)](#page-10-2)*

2

<span id="page-15-3"></span>2

<span id="page-15-0"></span>[ISignalGroup](#page-27-1) in Com.c*[\(SRS\\_Xfrm\\_00201,](#page-10-1) [SRS\\_Xfrm\\_00202\)](#page-10-2)*

ously known parameter list.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

D 3

D 3

**0 1 0 1 0 1 0 1**

**Figure 7.4: Example of an array representation with gaps**

<span id="page-15-1"></span>**[SWS\_ComXf\_00020]** dThe COM Based Transformer shall place the serialized data element into the data buffer at the bit position according to the configuration of the

**[SWS\_ComXf\_00013]** dTo allow migration, the deserialization shall be able to accept larger array representations and ignore dataElements appended at the end of a previ-

This means: data elements that were not defined in the interface specification used to generate or parameterize the deserialization code at the end of the serialized data will

— AUTOSAR CONFIDENTIAL —

IPdu unused area default **0 1 0 1 0 1 0 1**

**- AUTOSAR Confidential -**

signal.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

CRC D1 value SC <sup>D</sup>

be ignored by the deserialization.

16 of 61

CRC D

IPdu unused area default **0 1 0 1 0 1 0 1**

1 SC D AUTOSAR CP R19-11

Signal IPdu with default and group signal values

Signal Group with gaps

in signal layout

IPdu Unused Areas Default

*Class* **TransformationTechnology**

[Transformation](#page-17-4) [Description](#page-17-4)

*Enumeration* **TransformerClassEnum**

*Literal Description*

*Class* **BufferProperties**

*Base ARObject*

17 of 61

hasInternal

needsOriginal

transformation Description

<span id="page-16-3"></span>transformer Class

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mult. Kind Note*

*Note* Configuration of the buffer properties the transformer needs to work.

*Note* Specifies the transformer class of a transformer.

custom The transformer is a custom transformer.

safety The transformer is a safety transformer.

security The transformer is a security transformer.

<span id="page-16-4"></span>serializer The transformer is a serializing transformer.

*Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

<span id="page-16-1"></span>**Tags:**xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties [BufferProperties](#page-16-5) 1 aggr Aggregation of the mandatory BufferProperties.

State Boolean 0..1 attr This attribute defines whether the Transformer has an

Data Boolean 0..1 attr Specifies whether this transformer gets access to the

<span id="page-16-0"></span>protocol String <sup>1</sup> attr Specifies the protocol that is implemented by this

<span id="page-16-2"></span>version String <sup>1</sup> attr Version of the implemented protocol.

internal state or not.

SWC's original data.

**Stereotypes:** atpVariation

0..1 aggr A transformer can be configured with transformer specific

**Tags:**vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

transformer.

Description.

[TransformerClassEnum](#page-16-6) 1 attr Specifies to which transformer class this transformer belongs.

<span id="page-16-6"></span>**Table 7.1: TransformationTechnology**

<span id="page-16-5"></span>**Table 7.2: TransformerClassEnum**

5

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

CompuScale can be used to specify a rule to derive the size of the output data based on the size of the input data.

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

will add in front of the data.

4

headerLength Integer <sup>1</sup> attr Defines the length of the header (in bits) this transformer

<span id="page-17-4"></span>**Table 7.3: BufferProperties**

buffer.

inPlace Boolean <sup>1</sup> attr If set, the transformer uses the input buffer as output

*Note* The TransformationDescription is the abstract class that can be used by specific transformers to add

*Subclasses* EndToEndTransformationDescription, SOMEIPTransformationDescription, UserDefinedTransformation

**Table 7.4: TransformationDescription**

<span id="page-17-3"></span>**[SWS\_ComXf\_00028] Development Errors** dThe errors shown in table [7.5](#page-17-5) are defined as development errors for the COM Based Transformer.c*[\(SRS\\_BSW\\_00337\)](#page-10-5)*

<span id="page-17-5"></span>**Type of error Related error code Value**

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

No runtime errors are specified for the COM Based Transformer.

**Table 7.5: Development Errors**

— AUTOSAR CONFIDENTIAL —

Computation CompuScale 0..1 aggr If the transformer changes the size of the data, the

*Class* **BufferProperties**

*Class TransformationDescription* (abstract)

*Base ARObject*, *Describable*

<span id="page-17-0"></span>**7.2 Error classification**

<span id="page-17-1"></span>**7.2.1 Development Errors**

or after a call to DeInit

<span id="page-17-2"></span>**7.2.2 Runtime Errors**

selected

18 of 61

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init

Error code if an invalid configuration set was

Description

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

transformer specific properties.

*Attribute Type Mult. Kind Note* – – – – –

buffer

<span id="page-18-0"></span>**7.2.3 Transient Faults**

<span id="page-18-1"></span>**7.2.4 Production Errors**

19 of 61

<span id="page-18-2"></span>**7.2.5 Extended Production Errors**

No transient faults are specified for the COM Based Transformer.

No production errors are specified for the COM Based Transformer.

No extended production errors are specified for the COM Based Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-19-0"></span>**8 API specification**

There are no imported types from other modules beyond those specified in [\[2\]](#page-6-3).

*Description* This is the type of the data structure containing the initialization data for the transformer.

The COM Based transformer provides the specific interfaces generally required by [\[2\]](#page-6-3).

<span id="page-19-6"></span>**[SWS\_ComXf\_00006]** dThe COM Based Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-16-1) is referenced as the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransfor-](#page-26-1)

That means, only the first transformer in a transformer chain can be a COM Based Transformer because serializer transformer are in general only allowed to be the first

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[mation](#page-26-1) to a [TransformationTechnology](#page-16-1).c*[\(SRS\\_Xfrm\\_00011\)](#page-10-4)*

In the Module Interlink Headers file which is imported by the COM Based Transformer, all [ImplementationDataType](#page-30-0)s known to the RTE are included. Using this mechanism, the COM Based Transformer knows all data types of data which shall be trans-

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

*Name* ComXf\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-10-6) [SRS\\_BSW\\_00441\)](#page-10-7)*

<span id="page-19-3"></span>**8.3 Function definitions**

transformer in a chain.

<span id="page-19-7"></span>**[SWS\_ComXf\_00007]** d

20 of 61

<span id="page-19-4"></span>**8.3.1 ComXf\_<transformerId>**

implementation specific *Type* –

*Comment* –

<span id="page-19-5"></span>**[SWS\_ComXf\_00030]** d

*Kind* Structure

*Available via* ComXf.h

formed.

*Elements*

*Service Name* ComXf\_<transformerId>

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* ComXf.h

c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

RTE

where

<span id="page-20-1"></span>*[00201\)](#page-10-1)*

21 of 61

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 ComXf\_<transformerId> **(**

**)**

uint8**\*** buffer, uint32**\*** bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Serialization successful

serialized data.

00186] and [SWS\_BSW\_00187])

bufferLength Used length of the buffer

*Description* This function transforms a Sender/Receiver communication using the serialization of COM

• type is data type of the data element after all data conversion activities of the

• paramtype is derived from type according to the parameter passing rules rules defined by the *SRS BSW General* [\[5\]](#page-6-6) (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and *SWS BSW General* [\[8\]](#page-6-9) (see [SWS\_BSW\_-

• transformerId is the name pattern for the transformer specified be the *Gen-*

The function specified in [\[SWS\\_ComXf\\_00007\]](#page-19-7) exists for each transformed

**[SWS\_ComXf\_00008]** dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-19-7) shall exist for the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransformation](#page-26-1) to a [TransformationTechnology](#page-16-1) if the [DataTransfor](#page-26-1)[mation](#page-26-1) is referenced by an [ISignalGroup](#page-27-1) in the role [comBasedSignalGroup-](#page-27-0)[Transformation](#page-27-0) where the [ISignalGroup](#page-27-1) references a [SystemSignalGroup](#page-32-1) which is referenced by [SenderReceiverToSignalGroupMapping](#page-32-0).c*[\(SRS\\_Xfrm\\_-](#page-10-1)*

**[SWS\_ComXf\_00009]** dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-19-7) shall serialize complex data elements of Sender/Receiver communication into a linear byte array

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

*eral Specification on Transformers* [\[2\]](#page-6-3) [SWS\_Xfrm\_00062].

<span id="page-20-0"></span>Sender/Receiver communication which uses the COM Based Transformer.

representation using the COM Based Transformation.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

Based Transformer. It takes the data element as input and outputs a uint8 array containing the

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

buffer Buffer allocated by the RTE, where the still serialized data are

contains the deserialized data element

Based Transformer. It takes the uint8 array containing the serialized data as input and outputs

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

stored by the Rte

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Serialization successful

*Parameters (out)* dataElement Data element which is the result of the transformation and

the original data element which will be passed to the Rte.

*Description* This function deserializes a Sender/Receiver communication using the deserialization of COM

• type is data type of the data element before all data conversion activities of the

• transformerId is the name pattern for the transformer specified in [SWS\_-

The function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) exists for each transformed

**[SWS\_ComXf\_00011]** dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) shall exist for the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransformation](#page-26-1) to a [TransformationTechnology](#page-16-1) if the [DataTransfor](#page-26-1)[mation](#page-26-1) is referenced by an [ISignalGroup](#page-27-1) in the role [comBasedSignalGroup-](#page-27-0)[Transformation](#page-27-0) where the [ISignalGroup](#page-27-1) references a [SystemSignalGroup](#page-32-1) which is referenced by [SenderReceiverToSignalGroupMapping](#page-32-0).c*[\(SRS\\_Xfrm\\_-](#page-10-1)*

**[SWS\_ComXf\_00035]** dIf ComXf\_Inv\_<transformerId> specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, then the output buffer buffer shall not be changed and ComXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-21-3"></span>Sender/Receiver communication which uses the COM Based Transformation.

<span id="page-21-1"></span>**8.3.2 ComXf\_Inv\_<transformerId>**

*Service Name* ComXf\_Inv\_<transformerId>

**)**

*Syntax* uint8 ComXf\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength, <type>**\*** dataElement

<span id="page-21-2"></span>**[SWS\_ComXf\_00010]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComXf.h

Xfrm\_00062] ([\[2\]](#page-6-3)).

c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

RTE

where

<span id="page-21-0"></span>*[00201\)](#page-10-1)*

<span id="page-21-4"></span>22 of 61

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_ComXf\_00012]** dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver com-

munication using the COM Based Transformation.c*[\(SRS\\_Xfrm\\_00201\)](#page-10-1)*

const ComXf\_ConfigType**\*** config

*Parameters (in)* config Pointer to the transformer's configuration data.

*Description* This service initializes the transformer for the further processing.

<span id="page-22-0"></span>**8.3.3 ComXf\_Init**

<span id="page-22-2"></span>**[SWS\_ComXf\_00026]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

<span id="page-22-1"></span>**8.3.4 ComXf\_DeInit**

<span id="page-22-3"></span>**[SWS\_ComXf\_00027]** d

*Service ID [hex]* 0x02

*Service Name* ComXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

23 of 61

*Syntax* void ComXf\_DeInit **(**

void **)**

*Description* This service deinitializes the transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

c*[\(SRS\\_BSW\\_00407,](#page-10-8) [SRS\\_BSW\\_00411\)](#page-10-9)*

*Service Name* ComXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void ComXf\_Init **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-10-8) [SRS\\_BSW\\_00411\)](#page-10-9)*

<span id="page-23-0"></span>**8.3.5 ComXf\_GetVersionInfo**

*Service Name* ComXf\_GetVersionInfo

*Syntax* void ComXf\_GetVersionInfo **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-10-8) [SRS\\_BSW\\_00411\)](#page-10-9)*

COM Based Transformer has no callback notifications.

COM Based Transformer has no scheduled functions.

COM Based Transformer has no expected interfaces.

<span id="page-23-1"></span>**8.4 Callback notifications**

<span id="page-23-2"></span>**8.5 Scheduled functions**

<span id="page-23-3"></span>**8.6 Expected interfaces**

24 of 61

Std\_VersionInfoType**\*** VersionInfo

*Description* This service returns the version information of the called transformer module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-23-4"></span>**[SWS\_ComXf\_00024]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* ComXf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-24-0"></span>**9 Sequence diagrams**

25 of 61

There are no sequence diagrams applicable to COM Based Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-25-0"></span>**10 Configuration specification**

module configuration [\[4\]](#page-6-5).c*[\(SRS\\_Xfrm\\_00202\)](#page-10-2)*

[ComSignalGroup](#page-33-1)s.c*[\(SRS\\_Xfrm\\_00202\)](#page-10-2)*

<span id="page-25-3"></span>EcuC defined in [\[2\]](#page-6-3) shall be used.

26 of 61

<span id="page-25-2"></span>**[SWS\_ComXf\_00031]** dThe COM Based Transformer is configured based on the COM

Still, there is an EcuC necessary to map the implementation of the transformer. The

**[SWS\_ComXf\_00033]** dThe vendor specific module definition of the COM Based Transformer - based on the Xfrm configuration [\[2\]](#page-6-3) - may be extended by the vendor

<span id="page-25-4"></span>**[SWS\_ComXf\_00034]** dThe COM Based Transformer shall be configured to be post-Build when the configuration of the Com module [\[4\]](#page-6-5) is postBuild for the respective

<span id="page-25-1"></span>**[SWS\_ComXf\_00025]** dThe [apiServicePrefix](#page-26-3) of the COM Based Transformer's

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

to support the close interaction with the Com module [\[4\]](#page-6-5).c*[\(SRS\\_Xfrm\\_00202\)](#page-10-2)*

EcuC shall be set to ComXf.c*[\(SRS\\_BSW\\_00159,](#page-10-10) [SRS\\_Xfrm\\_00202\)](#page-10-2)*

<span id="page-26-1"></span>0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

1..\* ref This attribute represents the definition of a chain of

transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

(previously known as post-build selectable configuration

sets). TRUE means yes, FALSE means no.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

be applied.

Boolean <sup>1</sup> attr Specifies whether the transformer chain is executed even

<span id="page-26-0"></span>**A Referenced Meta Classes**

*Class* **DataTransformation**

Enum

*Class* **EcucModuleDef**

[Transformation](#page-16-1) [Technology](#page-16-1)

data

Kind

Data Unavailability

Transformation

executeDespite

postBuildVariant

27 of 61

<span id="page-26-2"></span>transformer Chain (ordered)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-26-4"></span>**Table A.1: DataTransformation**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

<span id="page-26-3"></span>*DefinitionElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

Prefix.

**Tags:**

specific module definition. **Stereotypes:** atpSplitable

atp.Splitkey=shortName xml.sequenceOffset=11

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

apiServicePrefix CIdentifier 0..1 attr For CDD modules this attribute holds the apiService

container EcucContainerDef 1..\* aggr Aggregates the top-level container definitions of this

Support Boolean 0..1 attr Indicates if a module supports different post-build variants

5

— AUTOSAR CONFIDENTIAL —

directly in the scope of describing specific meta-model semantics.

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

DataTransformationKind

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

represents the transformer chain that is used to transform the data that shall be placed inside this ISignalGroup based on the COMBasedTransformer approach.

atp.Splitkey=comBasedSignalGroupTransformation,

VFB level and that is supposed to be transmitted in the

transformers. The ISignalGroup specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignal Groups are described in the TransformationTechnology

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

variationPoint.shortLabel

\* aggr A transformer chain consists of an ordered list of

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

**Stereotypes:** atpUriDef

4

<span id="page-27-1"></span>**Table A.2: EcucModuleDef**

*Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the same System

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

iSignal ISignal \* ref Reference to a set of ISignals that shall always be kept

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

<span id="page-27-0"></span>[DataTransformation](#page-26-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

[SystemSignalGroup](#page-32-1) 1 ref Reference to the SystemSignalGroup that is defined on

class.

**Table A.3: ISignalGroup**

— AUTOSAR CONFIDENTIAL —

ISignalGroup.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

Signal Group is sent in different SignalIPdus to multiple receivers.

[EcucModuleDef](#page-26-4) 0..1 ref Optional reference from the Vendor Specific Module

*Class* **EcucModuleDef**

ConfigVariant EcucConfiguration

*Class* **ISignalGroup**

VariantEnum

a COM Signal Group.

*Element*, *Referrable*

atp.recommendedPackage)

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=ISignalGroup

refinedModule

supported

comBased SignalGroup Transformation

systemSignal Group

transformation

28 of 61

ISignalProps TransformationISignal Props

Def

Modes). This information is mandatory for the sender in a System Extract. This information may be omitted on

receivers in a System Extract.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

[ISignalToIPduMapping](#page-28-1) \* aggr Definition of SignalToIPduMappings included in the Signal IPdu.

atpVariation: The timing of a Pdu can vary.

atpVariation: The content of a PDU can be variable.

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

is mandatory to avoid undefined behavior. This byte-pattern will be repeated throughout the IPdu.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

content of one ISignalIPdu (source) is transmitted inside a set of replica ISignalIPdus. These ISignalIPdus (copies) have different Pdu IDs, identical PduCounters, identical data content and are transmitted with the same frequency.

used areas of an IPDU with this bit-pattern. This attribute

sequence of Pdus is maintained. **Stereotypes:** atpVariation

*Class* **ISignalIPdu**

iPduTiming

iSignalToPdu Mapping

unusedBit

29 of 61

*Class* **ISignalToIPduMapping**

the ISignal within an ISignalIPdu.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Interface Layer.

*Element*, *Pdu*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

A maximum of one dynamic length signal per IPdu is allowed.

**Tags:**atp.recommendedPackage=Pdus

*Note* Represents the IPdus handled by Com. The ISignalIPdu assembled and disassembled in AUTOSAR

*Base ARObject*, *CollectableElement*, *FibexElement*, *IPdu*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

Specification IPduTiming 0..1 aggr Timing specification for Com IPdus (Transmission

pduCounter SignalIPduCounter 0..1 aggr An included Pdu counter is used to ensure that a

pduReplication SignalIPduReplication 0..1 aggr Pdu Replication is a form of redundancy where the data

Pattern Integer <sup>1</sup> attr AUTOSAR COM and AUTOSAR IPDUM are filling not

<span id="page-28-1"></span>**Table A.4: ISignalIPdu**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-28-0"></span>COM consists of one or more signals. In case no multiplexing is performed this IPdu is routed to/from the

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

SignalIPdu. If an ISignalToIPduMapping for an ISignal Group is defined, only the UpdateIndicationBitPosition and the transferProperty is relevant. The startPosition

Each ISignal contained in the ISignalGroup shall be mapped into an IPdu by an own ISignalToIPduMapping. The references to the ISignal and to the ISignalGroup in an ISignalToIPduMapping are mutually exclusive.

and the packing into the SignalIPdu. The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian" (MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu

For an ISignalGroup the packingByteOrder is irrelevant

Please note that the way the bytes will be actually sent on the bus does not impact this representation: they will always be seen by the software as a byte array.

If a mapping for the ISignalGroup is defined, this attribute

signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

Note that the exact bit position of the updateIndicationBit Position is linked to the value of the attribute packingByte Order because the method of finding the bit position is different for the values mostSignificantByteFirst and most SignificantByteLast. This means that if the value of packingByteOrder is changed while the value of update IndicationBitPosition remains unchanged the exact bit 5

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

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

IPdu.

iSignal ISignal 0..1 ref Reference to a ISignal that is mapped into the ISignal

iSignalGroup [ISignalGroup](#page-27-1) 0..1 ref Reference to an ISignalGroup that is mapped into the

Order ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of the signal

startPosition Integer 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

5

— AUTOSAR CONFIDENTIAL —

*Class* **ISignalToIPduMapping**

packingByte

update IndicationBit Position

30 of 61

4 position of updateIndicationBitPosition within the enclosing ISignalIPdu still undergoes a change. This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte

4

<span id="page-30-0"></span>**Table A.5: ISignalToIPduMapping**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

SizeProfile String 0..1 attr Specifies the profile which the array will follow in case this

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.6: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

type.

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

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

dynamicArray

isStructWith Optional Element

subElement

31 of 61

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Class PortPrototype* (abstract)

clientServer

delegatedPort

ioHwAbstraction Server Annotation

modePort

nvDataPort

parameterPort

senderReceiver

triggerPort

invalidation

32 of 61

metaDataItem

Annotation DelegatedPort

Annotation ParameterPort

Annotation SenderReceiver

Annotation

Annotation

Annotation

Annotation

*Class* **SenderReceiverInterface**

IoHwAbstractionServer

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

Annotation ModePortAnnotation \* aggr Annotations on this mode port.

Annotation TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

Annotation NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement VariableDataPrototype 1..\* aggr The data elements of this SenderReceiverInterface.

Set MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

**Table A.8: SenderReceiverInterface**

— AUTOSAR CONFIDENTIAL —

Policy InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-31-1"></span>*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

ReceiverInterface

*Attribute Type Mult. Kind Note*

<span id="page-31-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

associated with dataElements of the enclosing Sender

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Annotation ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

<span id="page-31-2"></span>**Table A.7: PortPrototype**

<span id="page-32-0"></span>which is mapped to a signal group.

1 aggr The CompositeTypeMapping maps the ApplicationArray

Elements and ApplicationRecordElements to Signals of

datatypes of the composite type

the SignalGroup.

The SystemSignalGroup defines a signal grouping on VFB level. On cluster level the Signal grouping is

kept together.

contain the transformed (linear) data.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

*Class* **SenderReceiverToSignalGroupMapping**

*Base ARObject*, *DataMapping*

typeMapping SenderRecComposite

*Class* **SystemSignalGroup**

transforming

33 of 61

TypeMapping

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Mapping of a sender receiver communication data element with a composite datatype to a signal group.

dataElement VariableDataPrototype <sup>1</sup> iref Reference to a data element with a composite datatype

signalGroup [SystemSignalGroup](#page-32-1) 1 ref Reference to the signal group, which contain all primitive

<span id="page-32-1"></span>**Table A.9: SenderReceiverToSignalGroupMapping**

*Note* A signal group refers to a set of signals that shall always be kept together. A signal group is used to

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

systemSignal SystemSignal \* ref Reference to a set of SystemSignals that shall always be

**Table A.10: SystemSignalGroup**

— AUTOSAR CONFIDENTIAL —

SystemSignal SystemSignal 0..1 ref Optional reference to the SystemSignal which shall

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

guarantee the atomic transfer of AUTOSAR composite data types.

**Tags:**atp.recommendedPackage=SystemSignalGroups

described by the ISignalGroup element.

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-33-0"></span>**B Used ECU Configuration**

+parameter

+parameter

duplicated here (for information only).

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

To ease the readability the relevant parts of the Com module configuration [\[4\]](#page-6-5) are

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> ComHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+subContainer

**SWS Item** [ECUC\_Com\_00345] **Container Name** ComSignalGroup **Parent Container** ComConfig

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucEnumerationParamDef

true

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** NOTIFY

**Multiplicity**

**Multiplicity**

34 of 61

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R19-11

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0

upperMultiplicity = 1 ComBitSize:

+parameter

EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

<span id="page-33-1"></span>+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

invalid signal. Relating to signal groups the action in case if one of the

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

**Figure B.1: AR\_EcucDef\_ComSignalGroupArrayAccess**

**Description** Contains the configuration parameters of the AUTOSAR COM

**Description** This parameter defines the action performed upon reception of an

— AUTOSAR CONFIDENTIAL —

module's signal groups.

**Name** ComDataInvalidAction [ECUC\_Com\_00314]

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

REPLACE Literal for DataInvalidAction

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

to be called. If this parameter is omitted no error notification shall take

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** Only valid on sender side: Name of Com\_CbkTxErr callback function

**Name** ComErrorNotification [ECUC\_Com\_00499]

place.

false

false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

35 of 61

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFunctionNameDef

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ComFirstTimeout [ECUC\_Com\_00183]

**Description** Defines the length of the first deadline monitoring timeout period in

periods is configured by ECUC\_Com\_00263.

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

This ID identifies signals and signal groups in the COM APIs using

Com\_SignalIdType or Com\_SignalGroupIdType parameter

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFloatParamDef

true

true

**Name** ComHandleId [ECUC\_Com\_00165]

**Description** The numerical value used as the ID.

false

false

respectively.

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

36 of 61

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComSignalGroup](#page-33-1)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Name** ComInitialValueOnly [ECUC\_Com\_00811]

**Description** This parameter defines that the respective signal's initial value shall be

to expect any API calls for this signal (group).

put into the respective PDU but there will not be any update of the value through the RTE. Thus the Com implementation does not need

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

be called. Name of the function which notifies the RTE about the reception of an invalidated signal/ signal group. Only applicable if

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** Only valid on receiver side: Name of Com\_CbkInv callback function to

ComDataInvalidAction is configured to NOTIFY.

**Name** ComInvalidNotification [ECUC\_Com\_00315]

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

37 of 61

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFunctionNameDef

false

false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

called. On receiver side: Name of Com\_CbkRxAck callback function to

If this parameter is omitted no notification shall take place.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

REPLACE signals shall be replaced by their

SUBSTITUTE signals shall be replaced by their

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

ComSignalInitValue

ComTimeoutSubstitutionValue

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Name** ComNotification [ECUC\_Com\_00498]

be called.

false

false

**Description** On sender side: Name of Com\_CbkTxAck callback function to be

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the action performed upon expiration of the reception deadline monitoring timer.

**Range** NONE no replacement shall take place

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** ComRxDataTimeoutAction [ECUC\_Com\_00412]

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

38 of 61

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucEnumerationParamDef

false

false

<span id="page-38-0"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** Defines whether the uint8-array based access shall be used for this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

seconds. The period for the first timeout period can be configured

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines the length of the deadline monitoring timeout period in

separately by ECUC\_Com\_00183.

**Name** ComSignalGroupArrayAccess [ECUC\_Com\_10003]

ComSignalGroup.

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

39 of 61

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucBooleanParamDef

false

false

**Name** ComTimeout [ECUC\_Com\_00263]

true

true

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. 3600]

**Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

triggers the transmission of the

a write access to this signal can trigger the transmission of the corresponding

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or initial value) in length or

corresponding I-PDU.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

40 of 61

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucEnumerationParamDef

GE

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucFunctionNameDef

**Name** ComTimeoutNotification [ECUC\_Com\_00552]

to be called.

false

false

**Description** On sender side: Name of Com\_CbkTxTOut callback function to be

**Post-build time** –

**Post-build time** –

**Description** Defines if a write access to this signal can trigger the transmission of

**Range** PENDING A write access to this signal never

— AUTOSAR CONFIDENTIAL —

TRIGGERED\_ON\_CHAN

the transmission mode of the corresponding I-PDU.

**Name** ComTransferProperty [ECUC\_Com\_00232]

called. On receiver side: Name of Com\_CbkRxTOut callback function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

the corresponding I-PDU. If the I-PDU is triggered, depends also on

TRIGGERED Depending on the transmission mode,

I-PDU.

value.

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial value) in length or value.

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition.

TRIGGERED\_ON\_CHAN GE\_WITHOUT\_REPETITI

TRIGGERED\_WITHOUT\_

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

there is no update-bit. This setting must be consistently on sender and

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay,

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then

REPETITION

**Name** ComUpdateBitPosition [ECUC\_Com\_00257]

on receiver side.

0..4294967295 for TP.

ON

true

true

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

41 of 61

**Parent Container** [ComSignalGroup](#page-33-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ComSystemTemplateSignalGroupRef [ECUC\_Com\_00001]

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

represents.

true

true

**Container Name Multiplicity Scope / Dependency**

true

**Name** ComBitPosition [ECUC\_Com\_00259]

**Parent Container** [ComGroupSignal](#page-41-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Reference to the ISignalToIPduMapping that contains a reference to

the ISignalGroup (SystemTemplate) which this ComSignalGroup

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

group signals. I.e. signals that are included within a

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[ComGroupSignal](#page-41-0) 0..\* This container contains the configuration parameters of

<span id="page-41-0"></span>signal group.

**Description** This container contains the configuration parameters of group signals.

**Description** Starting position within the I-PDU. This parameter refers to the position

— AUTOSAR CONFIDENTIAL —

I.e. signals that are included within a signal group.

**Pre-compile time** X VARIANT-PRE-COMPILE

in the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte order

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComSignalGroup](#page-33-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

42 of 61

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Com\_00520] **Container Name** ComGroupSignal **Parent Container** [ComSignalGroup](#page-33-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

UINT8\_DYN the size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

This ID identifies signals and signal groups in the COM APIs using

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

Com\_SignalIdType or Com\_SignalGroupIdType parameter

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and

by the signal type and therefore may be omitted.

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 64

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

43 of 61

**Range** 0 .. 65535

**Parent Container** [ComGroupSignal](#page-41-0)

**Parent Container** [ComGroupSignal](#page-41-0)

**Type** EcucIntegerParamDef

true

**Name** ComBitSize [ECUC\_Com\_00158]

true

true

**Name** ComHandleId [ECUC\_Com\_00165]

**Description** The numerical value used as the ID.

false

false

respectively.

**Value**

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as

specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

defined in the chapter Integer Type in the AUTOSAR EcuC

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

ComSignalDataInvalidValue has to be the same as ComSignalLength.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: In case of UINT8\_N the length of

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

interpreted as 0-sized dynamic signal.

**Post-build time** –

**Post-build time** –

**Name** ComSignalDataInvalidValue [ECUC\_Com\_00391]

**Description** Defines the data invalid value of the signal.

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

44 of 61

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Type** EcucStringParamDef

false

false

**Parent Container** [ComGroupSignal](#page-41-0)

**Name** ComSignalEndianness [ECUC\_Com\_00157]

LITTLE\_ENDIAN

OPAQUE

**Name** ComSignalInitValue [ECUC\_Com\_00170]

true

**Description** Defines the endianness of the signal's network representation.

**Pre-compile time** X VARIANT-PRE-COMPILE

string of length ComSignalLength with all bytes set to 0x00. In case of

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as

specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

defined in the chapter Integer Type in the AUTOSAR EcuC

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Initial value for this signal. In case of UINT8\_N the default value is a

UINT8\_DYN the initial size shall be 0.

interpreted as 0-sized dynamic signal.

**Parent Container** [ComGroupSignal](#page-41-0)

**Range** BIG\_ENDIAN

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value** 0

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

45 of 61

**Type** EcucStringParamDef

true

true

**Parent Container** [ComGroupSignal](#page-41-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: In case of UINT8\_N the length of ComSignalInitValue

length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For all other types this parameter shall be

also of any included signal, is limited by the concrete bus

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

or unsigned can be found by examining the value of this attribute. This type could also be used to reserved appropriate storage in AUTOSAR

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore

characteristic. For example, the limit is 8 bytes for CAN and LIN, 64

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

has to be the same as ComSignalLength.

**Description** Description: For ComSignalType UINT8\_N this parameter specifies the

bytes for CAN FD and 254 for FlexRay.

**Post-build time** –

**Post-build time** –

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed

— AUTOSAR CONFIDENTIAL —

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComGroupSignal](#page-41-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

false

false

**Name** ComSignalType [ECUC\_Com\_00127]

COM.

FLOAT32

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** BOOLEAN

**Parent Container** [ComGroupSignal](#page-41-0)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

46 of 61

**Name** ComSignalLength [ECUC\_Com\_00437]

ignored.

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

ComRxDataTimeoutAction is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length ComSignalLength with all bytes

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

In case the ComSignalType is BOOLEAN the string shall be interpreted

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string ""

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

as defined in the chapter Boolean Type in the AUTOSAR EcuC

defined in the chapter Integer Type in the AUTOSAR EcuC

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** The signal substitution value will be used in case of a timeout and

In case ofUINT8\_DYN the initial size shall be 0.

shall be interpreted as 0-sized dynamic signal.

— AUTOSAR CONFIDENTIAL —

**Name** ComTimeoutSubstitutionValue [ECUC\_Com\_10006]

set to 0x00.

specification.

specification.

specification.

FLOAT64 SINT16 SINT32 SINT64 SINT8 UINT16 UINT32 UINT64 UINT8 UINT8\_DYN UINT8\_N

false

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

47 of 61

**Type** EcucStringParamDef

**Parent Container** [ComGroupSignal](#page-41-0)

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

TRIGGERED\_ON\_CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal group shall have the

> signal shall not be considered in the evaluation of the signal groups

A change of the value of this group signal shall be considered in the evaluation of the signal groups

ComTransferProperty.

ComTransferProperty.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Regular Expression Post-Build Variant**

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

**Multiplicity**

**Multiplicity**

**Value**

**Class**

48 of 61

**Parent Container** [ComGroupSignal](#page-41-0)

**Type** EcucEnumerationParamDef

GE

true

true

true

true

**Name** ComTransferProperty [ECUC\_Com\_00560]

**Description** Optionally defines whether this group signal shall contribute to the

**Range** PENDING A change of the value of this group

attribute configured as well.

TRIGGERED\_ON\_CHAN

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ComSystemTemplateSystemSignalRef [ECUC\_Com\_00002]

ComGroupSignal) represents.

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

true

true

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the ISignalToIPduMapping that contains a reference to

the ISignal (System Template) which this ComSignal (or

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

the AUTOSAR COM module's Filters.

<span id="page-48-0"></span>the transmission mode conditions.

**Pre-compile time** X VARIANT-PRE-COMPILE

function for the corresponding I-PDU. If this parameter is omitted no

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

I-PDU callout shall take place for the corresponding I-PDU.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

Note: On sender side the container is used to specify

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

ComFilter 0..1 This container contains the configuration parameters of

**Description** Contains the configuration parameters of the AUTOSAR COM

**Description** This parameter defines the existence and the name of a callout

— AUTOSAR CONFIDENTIAL —

module's I-PDUs.

true

**Name** ComIPduCallout [ECUC\_Com\_00387]

**Parent Container** [ComGroupSignal](#page-41-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Parent Container** [ComIPdu](#page-48-0)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Default Value**

49 of 61

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Com\_00340]

**Container Name** ComIPdu **Parent Container** ComConfig

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-48-0)

**Range** RECEIVE

**Multiplicity** 1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

50 of 61

**Type** EcucBooleanParamDef

true

true

**Name** ComIPduDirection [ECUC\_Com\_00493]

**Type** EcucEnumerationParamDef

SEND

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines for I-PDUs with ComIPduType NORMAL: If the underlying

**Link time** –

**Link time** –

ComCancellationSupport is set to false

**Description** The direction defines if this I-PDU, and therefore the contributing

— AUTOSAR CONFIDENTIAL —

IF-modul supports cancellation of transmit requests.

supports RX and TX cancellation of ongoing requests.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter shall not be set to true if

signals and signal groups, shall be sent or received.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Pre-compile time** X VARIANT-PRE-COMPILE

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module

**Name** ComIPduCancellationSupport [ECUC\_Com\_00709]

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

deferred for example to a cyclic task

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If configured to Sent also a ComTxIpdu container shall

ComIPduHandleId is required by the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_TriggerTransmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_CopyTxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions

of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** The numerical value used as the ID of this I-PDU. The

be included, see ECUC\_Com\_00496

configured with ComIPduCallout and/or ComIPduTriggerTransmitCallout.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** For the definition of the two modes Immediate and Deferred.

**Range** DEFERRED signal indication / confirmations are

— AUTOSAR CONFIDENTIAL —

**Name** ComIPduSignalProcessing [ECUC\_Com\_00119]

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

51 of 61

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-48-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

false

false

false

**Name** ComIPduHandleId [ECUC\_Com\_00175]

**Value**

**Class**

are performed in Com\_RxIndication/

Com\_TxConfirmation

IMMEDIATE the signal indications / confirmations

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

parameter contains the name of the callout function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines if this I-PDU is a normal I-PDU that can be sent unfragmented

**Range** NORMAL sent or received via normal L-PDU

TP sent or received via TP

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

or if this is a large I-PDU that shall be sent via the Transport Protocol of

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Type** EcucFunctionNameDef

false

false

**Name** ComIPduType [ECUC\_Com\_00761]

**Type** EcucEnumerationParamDef

true

the underlying bus.

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

52 of 61

true

**Name** ComIPduTriggerTransmitCallout [ECUC\_Com\_00765]

**Description** If there is a trigger transmit callout defined for this I-PDU this

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

**Name** ComIPduGroupRef [ECUC\_Com\_00206]

**Type** Reference to ComIPduGroup

true

true

**Description** Reference to the I-PDU groups this I-PDU belongs to.

**Name** ComIPduMainFunctionRef [ECUC\_Com\_10012]

I-PDU belongs to.

atp.Status=draft

**Tags:**

false

false

**Description** Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this

**Type** Choice reference to [ComMainFunctionRx,ComMainFunctionTx]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Mandatory, if multiple main functions of the relevant type are defined.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComIPdu](#page-48-0)

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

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

53 of 61

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ComIPduSignalGroupRef [ECUC\_Com\_00519]

**Type** Reference to ComSignalGroup

true

true

**Name** ComIPduSignalRef [ECUC\_Com\_00518]

**Description** References to all signals contained in this I-PDU.

**Description** References to all signal groups contained in this I-Pdu

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComIPdu](#page-48-0)

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-48-0)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value**

54 of 61

**Type** Reference to ComSignal

true

true

**Name** ComPduIdRef [ECUC\_Com\_00711]

false

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

parameters of PDU Counter.

configuration parameters of the AUTOSAR COM

for each I-PDU replicated.

parameters of the AUTOSAR COM module's I-PDUs.

explicit meta data is given for a send request (e.g. by using

Com\_TriggerIPDUSendWithMetaData ), the AUTOSAR COM module uses this configured default meta data for sending. The configured string shall be interpreted as a decimal representation of the

characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d"

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Post-build time** –

ComIPduCounter 0..1 This optional container contains the configuration

ComIPduReplication 0..1 This optional container contains the information needed

[ComTxIPdu](#page-54-0) 0..1 This container contains additional transmission related

**Description** This container contains additional transmission related configuration

**Description** In case an I-PDU refers to a globally configured MetaDataType and no

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

is in byte 2 and (highest address).

**Link time** – **Post-build time** –

<span id="page-54-0"></span>module's I-PDUs.

**Container Name Multiplicity Scope / Dependency**

**Name** ComMetaDataDefault [ECUC\_Com\_10005]

**SWS Item** [ECUC\_Com\_00496]

**Container Name** ComTxIPdu **Parent Container** [ComIPdu](#page-48-0)

**Parent Container** [ComTxIPdu](#page-54-0)

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

55 of 61

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Type** EcucStringParamDef

false

false

**Configuration Parameters**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

dependency: This parameter shall only be used in case

ComMetaDataSupport is enabled. The length of the default meta data shall match the globally configured MetaDataLength of this I-PDU.

transmissions of this I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are

**Post-build time** –

**Description** Defines the Minimum Delay Time (MDT) between successive

requested using the Com\_TriggerTransmit API.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Name** ComMinimumDelayTime [ECUC\_Com\_00181]

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [ComTxIPdu](#page-54-0)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

56 of 61

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

true

true

**Class**

transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will

be cleared with respect to the confirmation behaviour of SWS\_Com\_00305.

after the invocation of PduR\_ComTransmit.

I-PDU was fetched via Com\_TriggerTransmit.

Transmit The update-bits are cleared directly

TriggerTransmit The update-bits are cleared after the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-56-0"></span>byte pattern. This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** ComTxIPduUnusedAreasDefault [ECUC\_Com\_00017]

**Description** The AUTOSAR COM module fills not used areas of an I-PDU with this

init-values or update-bits were set.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** ComTxIPduClearUpdateBit [ECUC\_Com\_00576]

this I-PDU, will be cleared.

**Description** Defines when the update-bits of signals or signal groups, contained in

**Range** Confirmation The update-bits are cleared when the

**Parent Container** [ComTxIPdu](#page-54-0)

**Type** EcucEnumerationParamDef

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-54-0)

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

57 of 61

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

the AUTOSAR COM module's transmission modes in

the AUTOSAR COM module's transmission modes in

the case the ComFilter evaluates to false.

the case the ComFilter evaluates to true.

**Included Containers**

58 of 61

**Container Name Multiplicity Scope / Dependency**

ComTxModeFalse 0..1 This container contains the configuration parameters of

ComTxModeTrue 0..1 This container contains the configuration parameters of

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-58-0"></span>**C History of Constraints and Specification Items**

**R4.2.1**

**R4.2.2**

[\[SWS\\_ComXf\\_00032\]](#page-8-0)

[\[SWS\\_ComXf\\_00028\]](#page-17-3)

**R4.3.0**

none

none

59 of 61

<span id="page-58-3"></span>**C.2.1 Added Traceables in 4.2.2**

<span id="page-58-4"></span>**C.2.2 Changed Traceables in 4.2.2**

<span id="page-58-5"></span>**C.2.3 Deleted Traceables in 4.2.2**

<span id="page-58-7"></span>**C.3.1 Added Traceables in 4.3.0**

<span id="page-58-8"></span>**C.3.2 Changed Traceables in 4.3.0**

<span id="page-58-9"></span>**C.3.3 Deleted Traceables in 4.3.0**

Initial document release.

<span id="page-58-1"></span>**C.1 Constraint History of this Document according to AUTOSAR**

<span id="page-58-2"></span>**C.2 Constraint History of this Document according to AUTOSAR**

<span id="page-58-6"></span>**C.3 Constraint History of this Document according to AUTOSAR**

[SWS\_ComXf\_00001] [\[SWS\\_ComXf\\_00004\]](#page-14-2) [\[SWS\\_ComXf\\_00006\]](#page-19-6) [\[SWS\\_ComXf\\_-](#page-19-7)

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[00007\]](#page-19-7) [\[SWS\\_ComXf\\_00008\]](#page-20-0) [\[SWS\\_ComXf\\_00010\]](#page-21-2) [\[SWS\\_ComXf\\_00011\]](#page-21-3)

[\[SWS\\_ComXf\\_00033\]](#page-25-3) [\[SWS\\_ComXf\\_00034\]](#page-25-4) [\[SWS\\_ComXf\\_00035\]](#page-21-0)

<span id="page-59-0"></span>**C.4 Constraint History of this Document according to AUTOSAR**

<span id="page-59-4"></span>**C.5 Constraint History of this Document according to AUTOSAR**

<span id="page-59-8"></span>**C.6 Constraint History of this Document according to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**R4.3.1**

[\[SWS\\_ComXf\\_00036\]](#page-15-2)

**R4.4.0**

none

none

none

60 of 61

<span id="page-59-1"></span>**C.4.1 Added Traceables in 4.3.1**

<span id="page-59-2"></span>**C.4.2 Changed Traceables in 4.3.1**

<span id="page-59-3"></span>**C.4.3 Deleted Traceables in 4.3.1**

<span id="page-59-5"></span>**C.5.1 Added Traceables in 4.4.0**

<span id="page-59-6"></span>**C.5.2 Changed Traceables in 4.4.0**

<span id="page-59-7"></span>**C.5.3 Deleted Traceables in 4.4.0**

<span id="page-59-9"></span>**C.6.1 Added Traceables in 19-11**

**R19-11**

[\[SWS\\_ComXf\\_00007\]](#page-19-7) [\[SWS\\_ComXf\\_00020\]](#page-15-1)

[SWS\_ComXf\_00001] [SWS\_ComXf\_00014]

[\[SWS\\_ComXf\\_00007\]](#page-19-7) [\[SWS\\_ComXf\\_00023\]](#page-8-8)

<span id="page-60-0"></span>**C.6.2 Changed Traceables in 19-11**

<span id="page-60-1"></span>**C.6.3 Deleted Traceables in 19-11**

none

none

61 of 61

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer