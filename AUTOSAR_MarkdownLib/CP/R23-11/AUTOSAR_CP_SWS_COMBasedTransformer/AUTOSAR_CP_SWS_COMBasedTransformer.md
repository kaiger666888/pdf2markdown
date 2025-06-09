**Document Title** Specification of COM Based

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 662

Transformer

**Document Change History**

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

1 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

published

• Updated buffer reservation in

• Changed Document Status from Final to

• Updated include file structure figure.

• Exclude support for external trigger communication [\[SWS\\_ComXf\\_00032\]](#page-9-0)

• Added support for unqueued communication when no data is available in [\[SWS\\_ComXf\\_00035\]](#page-21-0).

• Clarification on postBuild configuration in

4

2 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

chapter [10.](#page-25-0)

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

3 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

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

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-19-0) 20

[9 Sequence diagrams](#page-24-0) 25

[10 Configuration specification](#page-25-0) 26

[A Referenced Meta Classes](#page-26-0) 27

4 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 ComXf\\_<transformerId>](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.2 ComXf\\_Inv\\_<transformerId>](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [8.3.3 ComXf\\_Init](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.4 ComXf\\_DeInit](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.5 ComXf\\_GetVersionInfo](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [8.4 Callback notifications](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5 Scheduled functions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6 Expected interfaces](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 Specification of the COM Based Transformer](#page-14-0) . . . . . . . . . . . . . . . 15 [7.2 Error classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 Transient Faults](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5 Extended Production Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . 19

[4.1 Limitations](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related standards and norms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Related specification](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[B Used ECU Configuration](#page-35-0) 36

[C History of Constraints and Specification Items](#page-54-0) 55

5 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

[C.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-54-1) . . . 55 [C.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-54-2) . . . 55 [C.2.1 Added Specification Items in 4.2.2](#page-54-3) . . . . . . . . . . . . . . . . 55 [C.2.2 Changed Specification Items in 4.2.2](#page-54-4) . . . . . . . . . . . . . . 55 [C.2.3 Deleted Specification Items in 4.2.2](#page-54-5) . . . . . . . . . . . . . . . 55 [C.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-54-6) . . . 55 [C.3.1 Added Specification Items in 4.3.0](#page-54-7) . . . . . . . . . . . . . . . . 55 [C.3.2 Changed Specification Items in 4.3.0](#page-54-8) . . . . . . . . . . . . . . 55 [C.3.3 Deleted Specification Items in 4.3.0](#page-54-9) . . . . . . . . . . . . . . . 55 [C.4 Constraint History of this Document according to AUTOSAR R4.3.1](#page-55-0) . . . 56 [C.4.1 Added Specification Items in 4.3.1](#page-55-1) . . . . . . . . . . . . . . . . 56 [C.4.2 Changed Specification Items in 4.3.1](#page-55-2) . . . . . . . . . . . . . . 56 [C.4.3 Deleted Specification Items in 4.3.1](#page-55-3) . . . . . . . . . . . . . . . 56 [C.5 Constraint History of this Document according to AUTOSAR R4.4.0](#page-55-4) . . . 56 [C.5.1 Added Specification Items in 4.4.0](#page-55-5) . . . . . . . . . . . . . . . . 56 [C.5.2 Changed Specification Items in 4.4.0](#page-55-6) . . . . . . . . . . . . . . 56 [C.5.3 Deleted Specification Items in 4.4.0](#page-55-7) . . . . . . . . . . . . . . . 56 [C.6 Constraint History of this Document according to AUTOSAR R19-11](#page-55-8) . . 56 [C.6.1 Added Specification Items in 19-11](#page-55-9) . . . . . . . . . . . . . . . 56 [C.6.2 Changed Specification Items in 19-11](#page-56-0) . . . . . . . . . . . . . . 57 [C.6.3 Deleted Specification Items in 19-11](#page-56-1) . . . . . . . . . . . . . . . 57 [C.7 Constraint History of this Document according to AUTOSAR R20-11](#page-56-2) . . 57 [C.7.1 Added Specification Items in R20-11](#page-56-3) . . . . . . . . . . . . . . . 57 [C.7.2 Changed Specification Items in R20-11](#page-56-4) . . . . . . . . . . . . . 57 [C.7.3 Deleted Specification Items in R20-11](#page-56-5) . . . . . . . . . . . . . . 57 [C.8 Constraint History of this Document according to AUTOSAR R21-11](#page-56-6) . . 57 [C.8.1 Added Specification Items in R21-11](#page-56-7) . . . . . . . . . . . . . . . 57 [C.8.2 Changed Specification Items in R21-11](#page-56-8) . . . . . . . . . . . . . 57 [C.8.3 Deleted Specification Items in R21-11](#page-56-9) . . . . . . . . . . . . . . 57 [C.9 Constraint History of this Document according to AUTOSAR R22-11](#page-57-0) . . 58 [C.9.1 Added Specification Items in R22-11](#page-57-1) . . . . . . . . . . . . . . . 58 [C.9.2 Changed Specification Items in R22-11](#page-57-2) . . . . . . . . . . . . . 58 [C.9.3 Deleted Specification Items in R22-11](#page-57-3) . . . . . . . . . . . . . . 58 [C.10 Constraint History of this Document according to AUTOSAR R23-11](#page-57-4) . . 58 [C.10.1 Added Specification Items in R23-11](#page-57-5) . . . . . . . . . . . . . . . 58 [C.10.2 Changed Specification Items in R23-11](#page-57-6) . . . . . . . . . . . . . 58 [C.10.3 Deleted Specification Items in R23-11](#page-57-7) . . . . . . . . . . . . . . 58

<span id="page-5-0"></span>**1 Introduction and functional overview**

packed data representations.

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. The COM Based Transformer provides this functionality when the target bus system uses a fixed communication matrix with

6 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

No specific terms have been introduced additionally to those already defined in [\[1\]](#page-7-2).

7 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-4"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-7-5"></span>[4] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-7-7"></span>[6] Requirements on Transformer

<span id="page-7-8"></span>[7] System Template

<span id="page-7-3"></span>[2] General Specification of Transformers

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_Transformer

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-7-9"></span>[8] General Specification of Basic Software Modules

8 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-7-6"></span>[5] General Requirements on Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents**

<span id="page-7-2"></span>[1] Glossary

<span id="page-8-0"></span>**3.2 Related standards and norms**

and required specification for COM Based Transformer.

AUTOSAR provides a General Specification on Transformers [\[2\]](#page-7-3), which is also valid for

Thus, the specification ASWS Transformer General shall be considered as additional

9 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-8-1"></span>**3.3 Related specification**

COM Based Transformer.

Not applicable.

<span id="page-9-1"></span>**4 Constraints and assumptions**

For the COM Based Transformer all general transformer limitations (see [\[2\]](#page-7-3)) apply.

<span id="page-9-4"></span>**[SWS\_ComXf\_00017]** dThe COM Based Transformer does not support Client-Server

<span id="page-9-0"></span>**[SWS\_ComXf\_00032]** dThe COM Based Transformer does not support external trig-

<span id="page-9-5"></span>**[SWS\_ComXf\_00018]** dThe COM Based Transformer only supports composite data

If the use-case occurs that a single primitive data element shall be handled by the COM Based Transformer (because there shall be a E2E protection performed after the serialization) the data element shall be wrapped in a structure. The structure would then just contain one entry, the signal group on COM level would also have the E2E

<span id="page-9-6"></span>**[SWS\_ComXf\_00019]** dThe COM Based Transformer only supports fix sized data

<span id="page-9-7"></span>**[SWS\_ComXf\_00022]** dThe COM Based Transformer only supports signal groups

<span id="page-9-8"></span>**[SWS\_ComXf\_00023]** dThe COM Based Transformer shall support signal group where all group signals are mapped successively (possibly with gaps where positions in the signal group layout have no corresponding signal defined) to the IPdu.c*[\(SRS\\_-](#page-11-1)*

The COM Based Transformer can be used for all domain applications when a fixed

10 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

Additionally the following restrictions apply for the COM Based Transformer:

<span id="page-9-2"></span>**4.1 Limitations**

parts included.

*[Xfrm\\_00201\)](#page-11-1)*

types.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

communication.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

ger communication.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

which are byte aligned.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-9-3"></span>**4.2 Applicability to car domains**

communication matrix is used.

types (i.e. Signal Groups from COM).c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-10-0"></span>**5 Dependencies to other modules**

The source code file structure is defined in the [\[2\]](#page-7-3).

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

The AUTOSAR RTE [\[3\]](#page-7-4) has to exist to execute the COM Based Transformer.

The AUTOSAR COM configuration [\[4\]](#page-7-5) of the data handled by the COM Based Transformer has to exists in order to allow the configuration of the COM Based Transformer.

11 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-10"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-11-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-11-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-11-7"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-11-3"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer classes shall exist

<span id="page-11-1"></span>**[SRS\_Xfrm\_00201]** The COM Based Transformer shall

<span id="page-11-2"></span>**[SRS\_Xfrm\_00202]** The COM Based Transformer shall

module

<span id="page-11-4"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

<span id="page-11-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

configuration

implementation

**Requirement Description Satisfied by**

post-build configuration

specific transformer class

Software shall support a tool based

<span id="page-11-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_ComXf\\_00028\]](#page-17-2)

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

define the serialization of atomic and structured data elements into linear arrays based on a fixed data mapping

take its configuration from the COM

**Table 6.1: RequirementsTracing**

12 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

fulfillments of these.

The following table references the features specified in [\[5\]](#page-7-6) and [\[6\]](#page-7-7) and links to the

[\[SWS\\_ComXf\\_00025\]](#page-25-1)

[\[SWS\\_ComXf\\_00030\]](#page-19-4)

[\[SWS\\_ComXf\\_00027\]](#page-22-3)

[\[SWS\\_ComXf\\_00027\]](#page-22-3)

[\[SWS\\_ComXf\\_00030\]](#page-19-4)

[\[SWS\\_ComXf\\_00003\]](#page-14-1)

[\[SWS\\_ComXf\\_00024\]](#page-23-4) [\[SWS\\_ComXf\\_00026\]](#page-22-2)

[\[SWS\\_ComXf\\_00024\]](#page-23-4) [\[SWS\\_ComXf\\_00026\]](#page-22-2)

[\[SWS\\_ComXf\\_00003\]](#page-14-1) [\[SWS\\_ComXf\\_00006\]](#page-19-5)

[\[SWS\\_ComXf\\_00004\]](#page-14-2) [\[SWS\\_ComXf\\_00005\]](#page-14-3) [\[SWS\\_ComXf\\_00007\]](#page-20-1) [\[SWS\\_ComXf\\_00008\]](#page-20-2) [\[SWS\\_ComXf\\_00009\]](#page-20-3) [\[SWS\\_ComXf\\_00010\]](#page-21-2) [\[SWS\\_ComXf\\_00011\]](#page-21-3) [\[SWS\\_ComXf\\_00012\]](#page-21-4) [\[SWS\\_ComXf\\_00013\]](#page-16-0) [\[SWS\\_ComXf\\_00015\]](#page-15-0) [\[SWS\\_ComXf\\_00016\]](#page-15-1) [\[SWS\\_ComXf\\_00017\]](#page-9-4) [\[SWS\\_ComXf\\_00018\]](#page-9-5) [\[SWS\\_ComXf\\_00019\]](#page-9-6) [\[SWS\\_ComXf\\_00020\]](#page-15-2) [\[SWS\\_ComXf\\_00021\]](#page-15-3) [\[SWS\\_ComXf\\_00022\]](#page-9-7) [\[SWS\\_ComXf\\_00023\]](#page-9-8) [\[SWS\\_ComXf\\_00032\]](#page-9-0) [\[SWS\\_ComXf\\_00035\]](#page-21-0) [\[SWS\\_ComXf\\_00036\]](#page-15-4) [\[SWS\\_ComXf\\_00037\]](#page-15-5)

[\[SWS\\_ComXf\\_00005\]](#page-14-3) [\[SWS\\_ComXf\\_00020\]](#page-15-2) [\[SWS\\_ComXf\\_00025\]](#page-25-1) [\[SWS\\_ComXf\\_00031\]](#page-25-2) [\[SWS\\_ComXf\\_00033\]](#page-25-3) [\[SWS\\_ComXf\\_00034\]](#page-25-4) [\[SWS\\_ComXf\\_00036\]](#page-15-4) [\[SWS\\_ComXf\\_00037\]](#page-15-5)

<span id="page-12-0"></span>**7 Functional specification**

the configuration demands this - the COM Based Transformer.

2. Data are serialized based on System Desc.

3. Further Transformers add information

crc hash

x y z

the bus to the receiver(s).

handed over to the receiving SWC.

5. One call to Com\_SendSignalGroupArray()

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains - if

1. Rte\_Write\_a {x,y,z}

4. one large byte array

Application SWC

RTE

**Com**

**Figure 7.1: Overview of COM Based Transformer**

The COM Based Transformer on the sender side serializes the data of the SWC and brings them into a uint8-array representation based on the communication matrix description. The uint8-array representation is forwarded to the COM module to be placed inside the respective IPdu. The COM module may analyze (depending on the configuration of the Transmission Mode Selection – TMS) the provided uint8 array and trigger the respective transmission mode. The IPdu is sent via the communication stack over

The RTE of the receiver side executes the transformer chain in the reverse order. The COM Based Transformer of the receiver deserializes the linear data back into the original data structure. These are

13 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

From the SWC's point of view it is totally transparent whether data are transformed or not.

AUTOSAR CP R23-11

Pdu

Transmission Mode Selection

y != 0 , z > 200

crc x y z hash

6. Com analyzes uint8-array based on Transmission Mode Selection (TMS)

Signal IPdu Signal

2

2

<span id="page-13-0"></span>2

2

D 3

**Figure 7.2: IPdu and signal layout**

The [ISignalIPdu](#page-30-0) is handled by the COM module as [ComIPdu](#page-46-0) and may contain several parts (signals

In the System Template [\[7\]](#page-7-8) it is possible to define that a signal group shall be handled by the COM Based Transformer. The usage of the COM Based Transformer for a specific transformer chain is defined by the reference [comBasedSignalGroupTransformation](#page-29-0) from the [ISignalGroup](#page-29-1) to [DataTrans-](#page-26-1)

«atpVariation,atpSplitable»

The handling of the data inside COM's IPdu buffer and the transformer buffer is shown in figure [7.2.](#page-13-0)

and signal groups). A signal group in COM is represented by the [ComSignalGroup](#page-35-1) container.

--- 

+systemSignal

+transformingSystemSignal

**Figure 7.3: System Template Transformed communication**

14 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

\*

0..1

-

 -

D 3

D 3

D 3

D 4

D 4

M Further Transformer

D 4

ISignalGroup

0..1

 -

+dataTransformation

 

D 4

<sup>A</sup> Signal Group X Signal B

length of the uint8-array representation

start position of the uint8-array representation

CRC D

CRC D

CRC D

<sup>A</sup> Signal B CRC <sup>D</sup> 1 SC D

> 1 SC D

> > <span id="page-13-1"></span>ARElement

FibexElement UploadableDesignElement

> +iSignal 0..\*

SystemSignal + dynamicLength: Boolean [0..1]

ISignal + dataTypePolicy: DataTypePolicyEnum [0..1] + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger [0..1]

«atpSplitable»

«atpSplitable»

+physicalProps 0..1

1 SC D

1 SC D

Start of RTE buffer for all transformers of this Signal Group

Signal

M

M

M

[formation](#page-26-1) (see figure [7.3\)](#page-13-1).

«atpVariation» SwDataDefProps

+networkRepresentationProps 0..1

+systemSignal 0..1 AUTOSAR CP R23-11

Signal IPdu showing group signals

Array representation

ARElement

FibexElement UploadableDesignElement

Identifiable

DataTransformation

0..1 +comBasedSignalGroupTransformation

«atpVariation,atpSplitable»

SystemSignalGroup

+systemSignalGroup 0..1

Array representation enhanced by E2E Transformer

fills header data

COM Based Transformer

result of

In the Ecu configuration of the COM module such [ComSignalGroup](#page-35-1)s have a [ComSignalGroupAr-](#page-38-0)

If the [ComSignalGroupArrayAccess=](#page-38-0)true then it implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-7-5)) and the start position inside the [ComIPdu](#page-46-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-7-5)). Thus there can be several signals and signal groups defined inside an [ISig](#page-30-0)[nalIPdu](#page-30-0) (e.g. 'Signal A' and 'Signal B' are part of the IPdu but are not considered by the COM Based

The Com APIs Com\_SendSignalGroupArray and Com\_ReceiveSignalGroupArray handle the signal group as array representation based on length of the signal group and the start position inside the [ComIPdu](#page-46-0). This array representation contains all signals that belong to the signal group, regardless

As an example in figure [7.2](#page-13-0) the 'Signal Group X' consists of the signals 'M', 'CRC', 'SC', 'D1', 'D2', 'D3', and 'D4'. Thus the RTE will interact with COM based on the whole array representation of this signal

When the RTE interacts with the COM Based Transformer also all the other potential transformers need to be considered in order to determine which part of the array representation of the signal group actually is provided to each transformer since each transformer may add data during sending (or remove data

E.g. the part of the array representation which holds the 'CRC' and 'SC' signals are handled by the E2E transformer but will not be considered by the COM Based Transformer. The 'M' signal will neither be handled by the E2E transformer nor the COM Based Transformer. For 'M' a further transformer is

The RTE will provide the data buffer beginning at the 'Start of RTE buffer for all transformers of this Signal Group' location to the COM Based Transformer, the E2E Transformer, and any further transformer

Serialization describes the way data is represented in protocol data units (PDUs) transported over a network. For the COM Based Transformer the serialization is defined by the communication matrix using the System Template [\[7\]](#page-7-8). The communication matrix information is taken over to the Ecu configuration

<span id="page-14-3"></span>**[SWS\_ComXf\_00005]** dThe serialization is based on the Ecu configuration of the COM module and

<span id="page-14-1"></span>**[SWS\_ComXf\_00003]** dThe COM Based transformer shall only be used as the top-most transformer

The COM Based Transformer serializes structured data into a linear form. Therefore it can only be used

<span id="page-14-2"></span>**[SWS\_ComXf\_00004]** dThe COM Based transformer defined in this document shall be used as a trans-

15 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

• the [dataElement](#page-33-0) list defined by the respective [SenderReceiverInterface](#page-33-1),

as the first transformer on the sending side and the last transformer on the receiving side.

[rayAccess=](#page-38-0)true parameter defined.

Transformer for the 'Signal Group X').

group with length of the signal group.

during reception).

of the COM module.

responsible.

defined.

former if

whether the application software has a data mapping defined or not.

<span id="page-14-0"></span>**7.1 Specification of the COM Based Transformer**

• and the [ISignalToIPduMapping](#page-30-1) for the [SystemSignalGroup](#page-34-0).

• the Software Components [PortPrototype](#page-32-0),

c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-2)*

• the [SenderReceiverToSignalGroupMapping](#page-33-2),

(first) in a transformer chain.c*[\(SRS\\_Xfrm\\_00009,](#page-11-3) [SRS\\_Xfrm\\_00011\)](#page-11-4)*

• the attribute [protocol](#page-16-1) of the [TransformationTechnology](#page-16-2) is set to COMBased • and the attribute [version](#page-16-3) of the [TransformationTechnology](#page-16-2) is set to 1.0.0

[izer](#page-16-5)

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

[ReceiverInterface](#page-33-1) individually.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

Com\_ReceiveSignal) is called for a shadow signal.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

does include functionality like endianess conversion and sign extension.

are bits (or even bytes) that have no signal defined for (see [7.4\)](#page-15-6).

<span id="page-15-6"></span>2

by further transformers.c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-2)*

2

CRC D1 value SC <sup>D</sup>

*[Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-2)*

CRC D

IPdu unused area default **0 1 0 1 0 1 0 1**

1 SC D

• and the attribute [transformerClass](#page-16-4) of the [TransformationTechnology](#page-16-2) is set to [serial-](#page-16-5)

<span id="page-15-0"></span>**[SWS\_ComXf\_00015]** dThe COM Based Transformer shall support all basic data types that are sup-

<span id="page-15-1"></span>**[SWS\_ComXf\_00016]** dThe COM Based Transformer shall handle each [dataElement](#page-33-0) of the [Sender-](#page-33-1)

<span id="page-15-3"></span>**[SWS\_ComXf\_00021]** dThe COM Based Transformer shall handle each [dataElement](#page-33-0) of the [Sender-](#page-33-1)[ReceiverInterface](#page-33-1) like defined for the COM module [\[4\]](#page-7-5) when the COM API Com\_SendSignal (rep.

This defines that the COM Based Transformer performs all actions equally to the COM module. This

The COM Configuration implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-7-5)) and the start position inside the [ComIPdu](#page-46-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-7-5)). In order to place the transformed data element into the data buffer provided by the RTE the COM Based Transformer needs to respect the offset introduced by the position of the [ComGroupSignal](#page-40-0) inside the [ComIPdu](#page-46-0) (defined by the start position inside the [ComIPdu](#page-46-0)) and the additional offset introduced by

<span id="page-15-4"></span>**[SWS\_ComXf\_00036]** dIf the signal layout of the signal group array representation contains gaps, those gaps shall be set during transmission to the value defined by the [ComTxIPduUnusedAreasDefault](#page-52-0) of the respective [ComTxIPdu](#page-51-0) that this signal group is mapped to.c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-2)*

Gaps in the signal group array representation may occur because the layout is not fully packed and there

D 4

D 4

IPdu unused area default **0 1 0 1 0 1 0 1**

> Signal IPdu with default and group signal values

Signal Group with gaps

in signal layout

IPdu Unused Areas Default

header data which is handled by other transformers called after the COM Based Transformer.

D 3

> D 3

**0 1 0 1 0 1 0 1**

**Figure 7.4: Example of an array representation with gaps**

<span id="page-15-5"></span>**[SWS\_ComXf\_00037] Buffer reservation for further transformers** dThe COM Based Transformer shall consider the header and/or trailer [ISignal](#page-27-0)s defined in the [ISignalGroup](#page-29-1) which are processed

<span id="page-15-2"></span>**[SWS\_ComXf\_00020]** dThe COM Based Transformer shall place the serialized data element into the data buffer at the bit position according to the configuration of the [ISignalGroup](#page-29-1) in Com.c*[\(SRS\\_-](#page-11-1)*

16 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

IPdu unused area default **0 1 0 1 0 1 0 1**

ported by the COM module in [SWS\_Com\_00675] except for UINT8\_DYN.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-16-0"></span>**[SWS\_ComXf\_00013]** dTo allow migration, the deserialization shall be able to accept larger array representations and ignore dataElements appended at the end of a previously known parameter list.c*[\(SRS\\_-](#page-11-1)*

This means: data elements that were not defined in the interface specification used to generate or parameterize the deserialization code at the end of the serialized data will be ignored by the deserialization.

*[Xfrm\\_00201\)](#page-11-1)*

hasInternal State

needsOriginal Data

transformation Description

<span id="page-16-4"></span>transformer Class

*Class* **TransformationTechnology**

<span id="page-16-8"></span>[Transformation](#page-17-4) [Description](#page-17-4)

*Enumeration* **TransformerClassEnum**

*Literal Description*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* DataTransformationSet.transformationTechnology *Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

<span id="page-16-2"></span>**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties [BufferProperties](#page-17-3) 0..1 aggr Aggregation of the mandatory BufferProperties.

<span id="page-16-1"></span>protocol String 0..1 attr Specifies the protocol that is implemented by this

<span id="page-16-3"></span>version String 0..1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

*Note* Specifies the transformer class of a transformer. *Aggregated by* [TransformationTechnology](#page-16-2)[.transformerClass](#page-16-4)

custom The transformer is a custom transformer.

safety The transformer is a safety transformer.

security The transformer is a security transformer.

<span id="page-16-5"></span>serializer The transformer is a serializing transformer.

<span id="page-16-7"></span>Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

**Tags:**

[TransformerClassEnum](#page-16-6) 0..1 attr Specifies to which transformer class this transformer belongs.

<span id="page-16-6"></span>**Table 7.1: TransformationTechnology**

**Table 7.2: TransformerClassEnum**

17 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

internal state or not.

SWC's original data.

0..1 aggr A transformer can be configured with transformer specific

**Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

atp.Splitkey=transformationDescription, transformation

<span id="page-17-3"></span>*Class* **BufferProperties**

*Base ARObject*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Aggregated by* [TransformationTechnology.](#page-16-2)[bufferProperties](#page-16-7)

*Class TransformationDescription* (abstract)

*Base ARObject*, *Describable*

<span id="page-17-0"></span>**7.2 Error classification**

subsections below.

Init.

selected

c*[\(SRS\\_BSW\\_00337\)](#page-11-5)*

<span id="page-17-1"></span>**7.2.1 Development Errors**

Error code if any other API service, except Get VersionInfo, is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

Description

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

transformer specific properties.

*Aggregated by* [TransformationTechnology.](#page-16-2)[transformationDescription](#page-16-8) *Attribute Type Mult. Kind Note* – – – – –

scheme consisting of five error types which may occur in BSW modules.

<span id="page-17-2"></span>**[SWS\_ComXf\_00028] Definiton of development errors in module ComXf** d

*Note* Configuration of the buffer properties the transformer needs to work.

headerLength Integer 0..1 attr Defines the length of the header (in bits) this transformer

<span id="page-17-4"></span>**Table 7.3: BufferProperties**

buffer.

inPlace Boolean 0..1 attr If set, the transformer uses the input buffer as output

*Note* The TransformationDescription is the abstract class that can be used by specific transformers to add

*Subclasses* EndToEndTransformationDescription, SOMEIPTransformationDescription, UserDefinedTransformation

**Table 7.4: TransformationDescription**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[8\]](#page-7-9) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification

Based on this foundation, the following section specifies particular errors arranged in the respective

*Type of error Related error code Error value*

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

18 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

will add in front of the data.

<span id="page-18-0"></span>**7.2.2 Runtime Errors**

<span id="page-18-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-18-2"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-18-3"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

19 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

There are no runtime errors.

<span id="page-19-0"></span>**8 API specification**

There are no imported types from other modules beyond those specified in [\[2\]](#page-7-3).

<span id="page-19-4"></span>**[SWS\_ComXf\_00030] Definition of datatype ComXf\_ConfigType** d

<span id="page-19-6"></span>implementation specific *Type* –

*Comment* –

knows all data types of data which shall be transformed.

In the Module Interlink Headers file which is imported by the COM Based Transformer, all [Implementa](#page-32-1)[tionDataType](#page-32-1)s known to the RTE are included. Using this mechanism, the COM Based Transformer

*Description* This is the type of the data structure containing the initialization data for the transformer.

The COM Based Transformer provides the specific interfaces generally required by [\[2\]](#page-7-3).

serializer transformer are in general only allowed to be the first transformer in a chain.

<span id="page-19-5"></span>**[SWS\_ComXf\_00006]** dThe COM Based Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-16-2) is referenced as the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransformation](#page-26-1) to a [TransformationTechnology](#page-16-2).c

That means, only the first transformer in a transformer chain can be a COM Based Transformer because

20 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* ComXf.h

*[\(SRS\\_Xfrm\\_00011\)](#page-11-4)*

*Elements*

*Name* ComXf\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-11-6) [SRS\\_BSW\\_00441\)](#page-11-7)*

<span id="page-19-3"></span>**8.3 Function definitions**

<span id="page-20-0"></span>**8.3.1 ComXf\_<transformerId>**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* ComXf.h

*Parameters (out)*

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

where

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ComXf\_<transformerId>

*Syntax* uint8 ComXf\_<transformerId> (

)

uint8\* buffer, uint32\* bufferLength, <paramtype> dataElement

<span id="page-20-1"></span>**[SWS\_ComXf\_00007] Definition of API function ComXf\_<transformerId>** d

*Parameters (in)* dataElement Data element which shall be transformed

*Return value* uint8 0x00 (E\_OK): Serialization successful

serialized data.

and *SWS BSW General* [\[8\]](#page-7-9) (see [SWS\_BSW\_00186])

*on Transformers* [\[2\]](#page-7-3) [SWS\_Xfrm\_00062].

cation which uses the COM Based Transformer.

Based Transformation.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

bufferLength Used length of the buffer

• type is data type of the data element after all data conversion activities of the RTE

• paramtype is derived from type according to the parameter passing rules rules defined by the *SRS BSW General* [\[5\]](#page-7-6) (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486])

• transformerId is the name pattern for the transformer specified be the *General Specification*

The function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-1) exists for each transformed Sender/Receiver communi-

<span id="page-20-2"></span>**[SWS\_ComXf\_00008]** dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-1) shall exist for the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransformation](#page-26-1) to a [Trans](#page-16-2)[formationTechnology](#page-16-2) if the [DataTransformation](#page-26-1) is referenced by an [ISignalGroup](#page-29-1) in the role [comBasedSignalGroupTransformation](#page-29-0) where the [ISignalGroup](#page-29-1) references a [SystemSignal-](#page-34-0)[Group](#page-34-0) which is referenced by [SenderReceiverToSignalGroupMapping](#page-33-2).c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-20-3"></span>**[SWS\_ComXf\_00009]** dThe function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-1) shall serialize complex data elements of Sender/Receiver communication into a linear byte array representation using the COM

21 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Description* This function transforms a Sender/Receiver communication using the serialization of COM

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

Based Transformer. It takes the data element as input and outputs a uint8 array containing the

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

buffer Buffer allocated by the RTE, where the still serialized data are

contains the deserialized data element

Based Transformer. It takes the uint8 array containing the serialized data as input and outputs

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

stored by the Rte

bufferLength Used length of the buffer

*Parameters (out)* dataElement Data element which is the result of the transformation and

the original data element which will be passed to the Rte.

• type is data type of the data element before all data conversion activities of the RTE

• transformerId is the name pattern for the transformer specified in [SWS\_Xfrm\_00062] ([\[2\]](#page-7-3)).

The function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) exists for each transformed Sender/Receiver communi-

<span id="page-21-3"></span>**[SWS\_ComXf\_00011]** dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) shall exist for the first reference in the list of ordered references [transformerChain](#page-26-2) from a [DataTransformation](#page-26-1) to a [Trans](#page-16-2)[formationTechnology](#page-16-2) if the [DataTransformation](#page-26-1) is referenced by an [ISignalGroup](#page-29-1) in the role [comBasedSignalGroupTransformation](#page-29-0) where the [ISignalGroup](#page-29-1) references a [SystemSignal-](#page-34-0)[Group](#page-34-0) which is referenced by [SenderReceiverToSignalGroupMapping](#page-33-2).c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-21-0"></span>**[SWS\_ComXf\_00035]** dIf ComXf\_Inv\_<transformerId> specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) is called with buffer equal to NULL\_PTR and bufferLength equal to 0, then the output buffer buffer shall not be changed and ComXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-21-4"></span>**[SWS\_ComXf\_00012]** dThe function specified in [\[SWS\\_ComXf\\_00010\]](#page-21-2) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver communication using the COM Based

22 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Description* This function deserializes a Sender/Receiver communication using the deserialization of COM

<span id="page-21-1"></span>**8.3.2 ComXf\_Inv\_<transformerId>**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComXf.h

Transformation.c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

cation which uses the COM Based Transformation.

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

where

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ComXf\_Inv\_<transformerId>

)

*Syntax* uint8 ComXf\_Inv\_<transformerId> (

<span id="page-21-2"></span>**[SWS\_ComXf\_00010] Definition of API function ComXf\_Inv\_<transformerId>** d

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

*Return value* uint8 0x00 (E\_OK): Serialization successful

<span id="page-22-0"></span>**8.3.3 ComXf\_Init**

*Service Name* ComXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

<span id="page-22-1"></span>**8.3.4 ComXf\_DeInit**

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

*Service Name* ComXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComXf.h

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

*Service ID [hex]* 0x02

*Syntax* void ComXf\_DeInit (

*Syntax* void ComXf\_Init (

)

<span id="page-22-2"></span>**[SWS\_ComXf\_00026] Definition of API function ComXf\_Init** d

[const ComXf\\_ConfigType\\*](#page-19-6) config

*Parameters (in)* config Pointer to the transformer's configuration data.

*Description* This service initializes the transformer for the further processing.

<span id="page-22-3"></span>**[SWS\_ComXf\_00027] Definition of API function ComXf\_DeInit** d

void )

*Description* This service deinitializes the transformer.

23 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-23-0"></span>**8.3.5 ComXf\_GetVersionInfo**

*Service ID [hex]* 0x00

*Return value* None

*Available via* ComXf.h

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

<span id="page-23-1"></span>**8.4 Callback notifications**

<span id="page-23-2"></span>**8.5 Scheduled functions**

<span id="page-23-3"></span>**8.6 Expected interfaces**

COM Based Transformer has no callback notifications.

COM Based Transformer has no scheduled functions.

COM Based Transformer has no expected interfaces.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* ComXf\_GetVersionInfo

*Syntax* void ComXf\_GetVersionInfo (

)

<span id="page-23-4"></span>**[SWS\_ComXf\_00024] Definition of API function ComXf\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of the called transformer module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

24 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-24-0"></span>**9 Sequence diagrams**

There are no sequence diagrams applicable to COM Based Transformer.

25 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-25-0"></span>**10 Configuration specification**

uration [\[4\]](#page-7-5).c*[\(SRS\\_Xfrm\\_00202\)](#page-11-2)*

Com module [\[4\]](#page-7-5).c*[\(SRS\\_Xfrm\\_00202\)](#page-11-2)*

to ComXf.c*[\(SRS\\_BSW\\_00159,](#page-11-10) [SRS\\_Xfrm\\_00202\)](#page-11-2)*

shall be used.

*[Xfrm\\_00202\)](#page-11-2)*

<span id="page-25-2"></span>**[SWS\_ComXf\_00031]** dThe COM Based Transformer is configured based on the COM module config-

Still, there is an EcuC necessary to map the implementation of the transformer. The EcuC defined in [\[2\]](#page-7-3)

<span id="page-25-3"></span>**[SWS\_ComXf\_00033]** dThe vendor specific module definition of the COM Based Transformer - based on the Xfrm configuration [\[2\]](#page-7-3) - may be extended by the vendor to support the close interaction with the

<span id="page-25-4"></span>**[SWS\_ComXf\_00034]** dThe COM Based Transformer shall be configured to be postBuild when the configuration of the Com module [\[4\]](#page-7-5) is postBuild for the respective [ComSignalGroup](#page-35-1)s.c*[\(SRS\\_-](#page-11-2)*

<span id="page-25-1"></span>**[SWS\_ComXf\_00025]** dThe [apiServicePrefix](#page-26-3) of the COM Based Transformer's EcuC shall be set

26 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-26-1"></span>0..1 attr This attribute controls the kind of DataTransformation to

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

<span id="page-26-0"></span>**A Referenced Meta Classes**

*Aggregated by* DataTransformationSet.dataTransformation

DataTransformationKind

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

specific meta-model semantics.

data

Kind

Data Unavailability

Transformation

executeDespite

postBuildVariant Support

<span id="page-26-2"></span>transformer Chain (ordered)

*Class* **DataTransformation**

Enum

*Class* **EcucModuleDef**

*Aggregated by* ARPackage.element

[Transformation](#page-16-2) [Technology](#page-16-2)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing

<span id="page-26-4"></span>**Table A.1: DataTransformation**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix CIdentifier 0..1 attr For modules where several instances of the VSMD can

container EcucContainerDef \* aggr Aggregates the top-level container definitions of this

5

27 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-26-3"></span>*DefinitionElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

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

[DataTransformation](#page-26-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

5

28 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-27-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

[EcucModuleDef](#page-26-4) 0..1 ref Optional reference from the Vendor Specific Module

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

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

**Tags:** atp.Splitkey=networkRepresentationProps

inclusion of legacy system signals.

4

Value".

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 0..1 attr Size of the signal in bits. The size needs to be derived

systemSignal SystemSignal 0..1 ref Reference to the System Signal that is supposed to be

5

29 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Class* **ISignal**

network Representation Props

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

iSignal [ISignal](#page-27-0) \* ref Reference to a set of ISignals that shall always be kept

An ISignalGroup refers to a set of ISignals that shall always be kept together. A ISignalGroup represents

Therefore it is recommended to put the ISignalGroup in the same Package as ISignals (see

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-29-0"></span>[DataTransformation](#page-26-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

together.

[SystemSignalGroup](#page-34-0) 0..1 ref Reference to the SystemSignalGroup that is defined on

class.

**Table A.4: ISignalGroup**

30 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

ISignalGroup.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-29-1"></span>Signal Group is sent in different SignalIPdus to multiple receivers.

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

the ISignal within an ISignalIPdu. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by* [ISignalIPdu](#page-30-0)[.iSignalToPduMapping,](#page-30-2) NmPdu.iSignalToIPduMapping

*Attribute Type Mult. Kind Note*

iPduTiming Specification

<span id="page-30-2"></span>iSignalToPdu Mapping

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

<span id="page-30-1"></span>**Table A.5: ISignalIPdu**

*Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and defines the position of

iSignal [ISignal](#page-27-0) 0..1 ref Reference to a ISignal that is mapped into the ISignal

5

31 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

IPdu.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

[ISignalToIPduMapping](#page-30-1) \* aggr Definition of SignalToIPduMappings included in the Signal IPdu.

<span id="page-30-0"></span>COM consists of one or more signals. In case no multiplexing is performed this IPdu is routed to/from the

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

32 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

iSignalGroup [ISignalGroup](#page-29-1) 0..1 ref Reference to an ISignalGroup that is mapped into the

startPosition UnlimitedInteger 0..1 attr This parameter is necessary to describe the bitposition of

transferProperty TransferPropertyEnum 0..1 attr Defines how the referenced ISignal contributes to the

*Class* **ISignalToIPduMapping**

packingByte Order

update IndicationBit Position

*Class* **ImplementationDataType**

<span id="page-32-1"></span>C-code.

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

<span id="page-32-0"></span>**Table A.7: ImplementationDataType**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

5

33 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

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

<span id="page-33-2"></span>ReceiverInterface

which is mapped to a signal group.

datatypes of the composite type

0..1 aggr The CompositeTypeMapping maps the ApplicationArray

SystemInstanceRef

the SignalGroup.

<span id="page-33-0"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.9: SenderReceiverInterface**

*Note* Mapping of a sender receiver communication data element with a composite datatype to a signal group.

dataElement VariableDataPrototype 0..1 iref Reference to a data element with a composite datatype

signalGroup [SystemSignalGroup](#page-34-0) 0..1 ref Reference to the signal group, which contain all primitive

**Table A.10: SenderReceiverToSignalGroupMapping**

34 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

<span id="page-33-1"></span>**Table A.8: PortPrototype**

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

<span id="page-34-0"></span>guarantee the atomic transfer of AUTOSAR composite data types.

**Tags:** atp.recommendedPackage=SystemSignalGroups

described by the ISignalGroup element.

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

*Note* A signal group refers to a set of signals that shall always be kept together. A signal group is used to

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

systemSignal SystemSignal \* ref Reference to a set of SystemSignals that shall always be

**Table A.11: SystemSignalGroup**

35 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

The SystemSignalGroup defines a signal grouping on VFB level. On cluster level the Signal grouping is

kept together.

contain the transformed (linear) data.

SystemSignal 0..1 ref Optional reference to the SystemSignal which shall

<span id="page-35-0"></span>**B Used ECU Configuration**

information only).

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

To ease the readability the relevant parts of the Com module configuration [\[4\]](#page-7-5) are duplicated here (for

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> ComHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+subContainer

**SWS Item [ECUC\_Com\_00345] Container Name** ComSignalGroup **Parent Container** ComConfig

**SWS Item [ECUC\_Com\_00314] Parameter Name** ComDataInvalidAction **Parent Container** [ComSignalGroup](#page-35-1)

**Type** EcucEnumerationParamDef

**Range** NOTIFY –

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R23-11

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0

upperMultiplicity = 1 ComBitSize:

+parameter

EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-35-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

REPLACE Literal for DataInvalidAction

Relating to signal groups the action in case if one of the included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

**Figure B.1: AR\_EcucDef\_ComSignalGroupArrayAccess**

**Description** Contains the configuration parameters of the AUTOSAR COM module's signal groups.

**Description** This parameter defines the action performed upon reception of an invalid signal.

5

36 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

+parameter

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** Defines the length of the first deadline monitoring timeout period in seconds. This

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**SWS Item [ECUC\_Com\_00165] Parameter Name** ComHandleId **Parent Container** [ComSignalGroup](#page-35-1)

**Description** The numerical value used as the ID.

**SWS Item [ECUC\_Com\_00183] Parameter Name** ComFirstTimeout **Parent Container** [ComSignalGroup](#page-35-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods is configured by ECUC\_Com\_00263.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

or Com\_SignalGroupIdType parameter respectively.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

37 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This parameter defines that the respective signal's initial value shall be put into the

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

38 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

monitoring timer.

**Description** This parameter defines the action performed upon expiration of the reception deadline

respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does not need to expect any API calls

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

NONE no replacement shall take place

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REPLACE signals shall be replaced by their ComSignalInit Value

SUBSTITUTE signals shall be replaced by their ComTimeout SubstitutionValue

withAuto = true

for this signal (group).

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00412] Parameter Name** ComRxDataTimeoutAction

**Type** EcucEnumerationParamDef

**Parent Container** [ComSignalGroup](#page-35-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00811] Parameter Name** ComInitialValueOnly **Parent Container** [ComSignalGroup](#page-35-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_10003] Parameter Name** ComSignalGroupArrayAccess

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_00263]**

**Type** EcucFloatParamDef

**Parameter Name** ComTimeout **Parent Container** [ComSignalGroup](#page-35-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_00232] Parameter Name** ComTransferProperty **Parent Container** [ComSignalGroup](#page-35-1)

**Type** EcucEnumerationParamDef

**Description** Defines whether the uint8-array based access shall be used for this ComSignalGroup.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the length of the deadline monitoring timeout period in seconds. The period for

**Description** Defines if a write access to this signal can trigger the transmission of the corresponding

**Range** PENDING A write access to this signal never triggers the

5

39 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

corresponding I-PDU.

the first timeout period can be configured separately by ECUC\_Com\_00183.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

I-PDU. If the I-PDU is triggered, depends also on the transmission mode of the

transmission of the corresponding I-PDU.

<span id="page-38-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [ComSignalGroup](#page-35-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

access to this signal can trigger the transmission

access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

sent or initial value) in length or value.

of the corresponding I-PDU.

value) in length or value.

4

TRIGGERED\_ON\_CHANGE\_ WITHOUT\_REPETITION

TRIGGERED\_WITHOUT\_

REPETITION

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00257] Parameter Name** ComUpdateBitPosition **Parent Container** [ComSignalGroup](#page-35-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

for TP.

**Multiplicity Configuration Class**

**Value Configuration Class**

TRIGGERED Depending on the transmission mode, a write

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a write

repetition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

update-bit. This setting must be consistently on sender and on receiver side.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

40 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

**SWS Item [ECUC\_Com\_00001]**

**Parent Container** [ComSignalGroup](#page-35-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_00520] Container Name** ComGroupSignal **Parent Container** [ComSignalGroup](#page-35-1)

**SWS Item [ECUC\_Com\_00259] Parameter Name** ComBitPosition **Parent Container** [ComGroupSignal](#page-40-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

order

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** ComSystemTemplateSignalGroupRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignalGroup

[ComGroupSignal](#page-40-0) 0..\* This container contains the configuration parameters of group

**Description** This container contains the configuration parameters of group signals. I.e. signals that

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

5

41 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

are included within a signal group.

(SystemTemplate) which this ComSignalGroup represents.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

<span id="page-40-0"></span>signals. I.e. signals that are included within a signal group.

4

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and UINT8\_DYN the

size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined by the signal type and therefore may be omitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

or Com\_SignalGroupIdType parameter respectively.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

42 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

withAuto = true

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

**Scope / Dependency** scope: local

**Parameter Name** ComBitSize **Parent Container** [ComGroupSignal](#page-40-0)

**Multiplicity** 0..1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_00391] Parameter Name** ComSignalDataInvalidValue

**Parent Container** [ComGroupSignal](#page-40-0)

**SWS Item [ECUC\_Com\_00165] Parameter Name** ComHandleId **Parent Container** [ComGroupSignal](#page-40-0)

**Description** The numerical value used as the ID.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00158]**

**Type** EcucIntegerParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

string "" shall be interpreted as 0-sized dynamic signal.

**Post-build time** –

**Post-build time** –

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

5

43 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

the same as ComSignalLength.

**Description** Defines the endianness of the signal's network representation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: In case of UINT8\_N the length of ComSignalDataInvalidValue has to be

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

**Description** Defines the data invalid value of the signal.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00170] Parameter Name** ComSignalInitValue **Parent Container** [ComGroupSignal](#page-40-0)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00157] Parameter Name** ComSignalEndianness **Parent Container** [ComGroupSignal](#page-40-0)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Type** EcucStringParamDef

ComSignalLength with all bytes set to 0x00. In case of UINT8\_DYN the initial size shall

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

4 **Description** Initial value for this signal. In case of UINT8\_N the default value is a string of length

string "" shall be interpreted as 0-sized dynamic signal.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: In case of UINT8\_N the length of ComSignalInitValue has to be the same

bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

be 0.

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Com\_00437] Parameter Name** ComSignalLength **Parent Container** [ComGroupSignal](#page-40-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

as ComSignalLength.

**Description** Description: For ComSignalType UINT8\_N this parameter specifies the length n in

all other types this parameter shall be ignored.

LIN, 64 bytes for CAN FD and 254 for FlexRay.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

44 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Value Configuration Class**

**Type** EcucStringParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned can

reserved appropriate storage in AUTOSAR COM.

BOOLEAN – FLOAT32 – FLOAT64 – SINT16 – SINT32 – SINT64 – SINT8 – UINT16 – UINT32 – UINT64 – UINT8 – UINT8\_DYN –

UINT8\_N –

**Post-build time** –

**Description** The signal substitution value will be used in case of a timeout and ComRxDataTimeout

5

45 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

ComSignalLength with all bytes set to 0x00. In case ofUINT8\_DYN the initial size shall be 0.

the AUTOSAR EcuC specification.

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_10006]**

**Parent Container** [ComGroupSignal](#page-40-0)

**Parameter Name** ComTimeoutSubstitutionValue

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00127] Parameter Name** ComSignalType **Parent Container** [ComGroupSignal](#page-40-0)

**Type** EcucEnumerationParamDef

**Link time** X VARIANT-LINK-TIME,

be found by examining the value of this attribute. This type could also be used to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Action is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means 5

defined in the chapter Float Type in the AUTOSAR EcuC specification.

the chapter Boolean Type in the AUTOSAR EcuC specification.

4 a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal

PENDING A change of the value of this group signal shall

TRIGGERED\_ON\_CHANGE A change of the value of this group signal shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(System Template) which this ComSignal (or ComGroupSignal) represents.

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

5

46 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

not be considered in the evaluation of the signal

be considered in the evaluation of the signal

groups ComTransferProperty.

groups ComTransferProperty.

**Description** Optionally defines whether this group signal shall contribute to the TRIGGERED\_ON\_

group shall have the attribute configured as well.

4

interpreted as 0-sized dynamic signal.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00002]**

**Parent Container** [ComGroupSignal](#page-40-0)

**Multiplicity** 0..1

**Parameter Name** ComSystemTemplateSystemSignalRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00560] Parameter Name** ComTransferProperty **Parent Container** [ComGroupSignal](#page-40-0)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Type** EcucStringParamDef

4

ComFilter 0..1 This container contains the configuration parameters of the

**Description** Contains the configuration parameters of the AUTOSAR COM module's I-PDUs.

**Description** This parameter defines the existence and the name of a callout function for the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

47 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the corresponding I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-46-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

corresponding I-PDU. If this parameter is omitted no I-PDU callout shall take place for

AUTOSAR COM module's filters. Note: On sender side the container is used to specify the transmission mode conditions.

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_00340]**

**SWS Item [ECUC\_Com\_00387] Parameter Name** ComIPduCallout **Parent Container** [ComIPdu](#page-46-0)

**Type** EcucFunctionNameDef

**Container Name** ComIPdu **Parent Container** ComConfig

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Com\_00709] Parameter Name** ComIPduCancellationSupport

**Type** EcucBooleanParamDef

**Description** Defines for I-PDUs with ComIPduType NORMAL: If the underlying IF-modul supports

and TX cancellation of ongoing requests.

**Link time** –

**Link time** –

**Description** The direction defines if this I-PDU, and therefore the contributing signals and signal

groups, shall be sent or received.

SEND –

**Post-build time** –

5

48 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

ECUC\_Com\_00496

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module supports RX

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If configured to Sent also a ComTxIpdu container shall be included, see

VARIANT-POST-BUILD

dependency: This parameter shall not be set to true if ComCancellationSupport is set

cancellation of transmit requests.

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**SWS Item [ECUC\_Com\_00175] Parameter Name** ComIPduHandleId

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00493] Parameter Name** ComIPduDirection

**Type** EcucEnumerationParamDef

**Range** RECEIVE –

to false

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** The numerical value used as the ID of this I-PDU. The ComIPduHandleId is required by

Callout and/or ComIPduTriggerTransmitCallout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

withAuto = true

**Description** For the definition of the two modes Immediate and Deferred.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**SWS Item [ECUC\_Com\_00765]**

**Type** EcucFunctionNameDef

**Parameter Name** ComIPduTriggerTransmitCallout

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00119] Parameter Name** ComIPduSignalProcessing

**Type** EcucEnumerationParamDef

the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_Trigger Transmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_Copy TxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout configured with ComIPdu

DEFERRED signal indication / confirmations are deferred for

Confirmation

IMMEDIATE the signal indications / confirmations are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** If there is a trigger transmit callout defined for this I-PDU this parameter contains the

5

49 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

name of the callout function.

example to a cyclic task

performed in Com\_RxIndication/ Com\_Tx

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines if this I-PDU is a normal I-PDU that can be sent unfragmented or if this is a

**Range** NORMAL sent or received via normal L-PDU

**Description** Reference to the I-PDU groups this I-PDU belongs to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TP sent or received via TP

large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Mandatory, if multiple main functions of the relevant type are defined.

**Description** Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this I-PDU belongs to.

5

50 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_10012] Parameter Name** ComIPduMainFunctionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00206] Parameter Name** ComIPduGroupRef

**Type** Reference to ComIPduGroup

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00761] Parameter Name** ComIPduType **Parent Container** [ComIPdu](#page-46-0)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

51 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Type** Choice reference to [ ComMainFunctionRx, ComMainFunctionTx ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References to all signal groups contained in this I-Pdu

**Description** References to all signals contained in this I-PDU.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-46-0)

**SWS Item [ECUC\_Com\_10021]**

**Parameter Name** ComMainFunctionRouteSignalsRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00518] Parameter Name** ComIPduSignalRef

**Type** Reference to ComSignal

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00519] Parameter Name** ComIPduSignalGroupRef

**Type** Reference to [ComSignalGroup](#page-35-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

4 **Description** Reference to ComMainFunctionRouteSignals which performs signal gateway related

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Post-build time** –

[ComTxIPdu](#page-51-0) 0..1 This container must be included if COM\_IPDU\_DIRECTION is

**Description** This container contains additional transmission related configuration parameters of the

**Description** Defines the Minimum Delay Time (MDT) between successive transmissions of this

5

52 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

AUTOSAR COM module's I-PDUs.

<span id="page-51-0"></span>configured to SEND.

I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are requested using the Com\_Trigger

activities.

**Type** Reference to ComMainFunctionRouteSignals

COM-Stack.

**Container Name Multiplicity Scope / Dependency**

Transmit API.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

**SWS Item [ECUC\_Com\_00711] Parameter Name** ComPduIdRef **Parent Container** [ComIPdu](#page-46-0)

**Type** Reference to Pdu

**SWS Item [ECUC\_Com\_00496]**

**SWS Item [ECUC\_Com\_00181] Parameter Name** ComMinimumDelayTime

**Container Name** ComTxIPdu **Parent Container** [ComIPdu](#page-46-0)

**Parent Container** [ComTxIPdu](#page-51-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will be cleared with respect to the confirmation behaviour of SWS\_Com\_00305.

invocation of PduR\_ComTransmit.

fetched via Com\_TriggerTransmit.

4

**Description** Defines when the update-bits of signals or signal groups, contained in this I-PDU, will

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Confirmation The update-bits are cleared when the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any init-values or update-bits were set.

**Description** The AUTOSAR COM module fills not used areas of an I-PDU with this byte pattern.

<span id="page-52-0"></span>5

53 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

Transmit The update-bits are cleared directly after the

TriggerTransmit The update-bits are cleared after the I-PDU was

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-51-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-51-0)

**Multiplicity** 1

**Range** 0 .. 255

**SWS Item [ECUC\_Com\_00017]**

**Type** EcucIntegerParamDef

**Parameter Name** ComTxIPduUnusedAreasDefault

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00576] Parameter Name** ComTxIPduClearUpdateBit

**Type** EcucEnumerationParamDef

be cleared.

**Type** EcucFloatParamDef

VARIANT-POST-BUILD

an I-PDU with meta data when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of

filtering state for this I-PDU evaluates to false. The default is

filtering state for this I-PDU evaluates to true.

4

**Post-build time** –

ComMetaDataDefaultItem 0..\* Defines a default value for a meta data item. Used for sending

ComTxModeFalse 0..1 The referenced transmission mode object that is used when the

ComTxModeTrue 0..1 The referenced transmission mode object that is used when the

54 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the referenced global PDU.

transmission mode None.

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

<span id="page-54-0"></span>**C History of Constraints and Specification Items**

**R4.2.1**

Initial document release.

**R4.2.2**

[\[SWS\\_ComXf\\_00032\]](#page-9-0)

[\[SWS\\_ComXf\\_00028\]](#page-17-2)

**R4.3.0**

none

none

<span id="page-54-3"></span>**C.2.1 Added Specification Items in 4.2.2**

<span id="page-54-4"></span>**C.2.2 Changed Specification Items in 4.2.2**

<span id="page-54-5"></span>**C.2.3 Deleted Specification Items in 4.2.2**

<span id="page-54-7"></span>**C.3.1 Added Specification Items in 4.3.0**

<span id="page-54-8"></span>**C.3.2 Changed Specification Items in 4.3.0**

<span id="page-54-9"></span>**C.3.3 Deleted Specification Items in 4.3.0**

[\[SWS\\_ComXf\\_00033\]](#page-25-3) [\[SWS\\_ComXf\\_00034\]](#page-25-4) [\[SWS\\_ComXf\\_00035\]](#page-21-0)

[ComXf\\_00008\]](#page-20-2) [\[SWS\\_ComXf\\_00010\]](#page-21-2) [\[SWS\\_ComXf\\_00011\]](#page-21-3)

<span id="page-54-1"></span>**C.1 Constraint History of this Document according to AUTOSAR**

<span id="page-54-2"></span>**C.2 Constraint History of this Document according to AUTOSAR**

<span id="page-54-6"></span>**C.3 Constraint History of this Document according to AUTOSAR**

[SWS\_ComXf\_00001] [\[SWS\\_ComXf\\_00004\]](#page-14-2) [\[SWS\\_ComXf\\_00006\]](#page-19-5) [\[SWS\\_ComXf\\_00007\]](#page-20-1) [\[SWS\\_-](#page-20-2)

55 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

<span id="page-55-0"></span>**C.4 Constraint History of this Document according to AUTOSAR**

<span id="page-55-4"></span>**C.5 Constraint History of this Document according to AUTOSAR**

<span id="page-55-8"></span>**C.6 Constraint History of this Document according to AUTOSAR**

56 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**R4.3.1**

[\[SWS\\_ComXf\\_00036\]](#page-15-4)

**R4.4.0**

none

none

none

<span id="page-55-1"></span>**C.4.1 Added Specification Items in 4.3.1**

<span id="page-55-2"></span>**C.4.2 Changed Specification Items in 4.3.1**

[\[SWS\\_ComXf\\_00007\]](#page-20-1) [\[SWS\\_ComXf\\_00023\]](#page-9-8)

<span id="page-55-3"></span>**C.4.3 Deleted Specification Items in 4.3.1**

<span id="page-55-5"></span>**C.5.1 Added Specification Items in 4.4.0**

<span id="page-55-6"></span>**C.5.2 Changed Specification Items in 4.4.0**

[\[SWS\\_ComXf\\_00007\]](#page-20-1) [\[SWS\\_ComXf\\_00020\]](#page-15-2)

<span id="page-55-7"></span>**C.5.3 Deleted Specification Items in 4.4.0**

[SWS\_ComXf\_00001] [SWS\_ComXf\_00014]

<span id="page-55-9"></span>**C.6.1 Added Specification Items in 19-11**

**R19-11**

<span id="page-56-0"></span>**C.6.2 Changed Specification Items in 19-11**

<span id="page-56-1"></span>**C.6.3 Deleted Specification Items in 19-11**

<span id="page-56-3"></span>**C.7.1 Added Specification Items in R20-11**

<span id="page-56-4"></span>**C.7.2 Changed Specification Items in R20-11**

<span id="page-56-5"></span>**C.7.3 Deleted Specification Items in R20-11**

<span id="page-56-7"></span>**C.8.1 Added Specification Items in R21-11**

<span id="page-56-8"></span>**C.8.2 Changed Specification Items in R21-11**

<span id="page-56-9"></span>**C.8.3 Deleted Specification Items in R21-11**

**R20-11**

**R21-11**

[\[SWS\\_ComXf\\_00037\]](#page-15-5)

<span id="page-56-2"></span>**C.7 Constraint History of this Document according to AUTOSAR**

<span id="page-56-6"></span>**C.8 Constraint History of this Document according to AUTOSAR**

57 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

none

none

none

none

none

none

none

<span id="page-57-0"></span>**C.9 Constraint History of this Document according to AUTOSAR**

<span id="page-57-4"></span>**C.10 Constraint History of this Document according to AUTOSAR**

58 of 58 Document ID 662: AUTOSAR\_CP\_SWS\_COMBasedTransformer

**R22-11**

none

none

none

none

none

none

<span id="page-57-1"></span>**C.9.1 Added Specification Items in R22-11**

<span id="page-57-2"></span>**C.9.2 Changed Specification Items in R22-11**

<span id="page-57-3"></span>**C.9.3 Deleted Specification Items in R22-11**

<span id="page-57-5"></span>**C.10.1 Added Specification Items in R23-11**

<span id="page-57-6"></span>**C.10.2 Changed Specification Items in R23-11**

<span id="page-57-7"></span>**C.10.3 Deleted Specification Items in R23-11**

**R23-11**