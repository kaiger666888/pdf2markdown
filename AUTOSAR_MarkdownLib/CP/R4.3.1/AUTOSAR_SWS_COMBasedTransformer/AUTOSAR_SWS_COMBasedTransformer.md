• Updated handling of gaps in the array representation of a signal

• Clarification on parameter passing.

• Exclude support for external trigger

tion [\[SWS\\_ComXf\\_00032\]](#page-8-0)

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

• Updated include file structure

• Clarification on postBuild configuration in chapter [10.](#page-26-0) • Added support for unqueued communication when no data is available in [\[SWS\\_ComXf\\_00035\]](#page-22-0).

**Document Title** Specification of COM Based

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 662

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 65

Transformer

**Document Change History**

group.

figure [5.1.](#page-9-0)

communica-

• Initial Release

— AUTOSAR CONFIDENTIAL —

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

2 of 65

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-1) 9

[5 Dependencies to other modules](#page-9-1) 10

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-20-0) 21

[9 Sequence diagrams](#page-25-0) 26

[10 Configuration specification](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3 Function definitions](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.1 ComXf\\_<transformerId>](#page-20-4) . . . . . . . . . . . . . . . . . . . . . 21 [8.3.2 ComXf\\_Inv\\_<transformerId>](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [8.3.3 ComXf\\_Init](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.4 ComXf\\_DeInit](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.5 ComXf\\_GetVersionInfo](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [8.4 Callback notifications](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.5 Scheduled functions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.6 Expected interfaces](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Specification of the COM Based Transformer](#page-15-0) . . . . . . . . . . . . . . 16 [7.2 Error classififcation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Development Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Runtime Errors](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Transient Faults](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.4 Production Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.5 Extended Production Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . 20

[4.1 Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code file structure](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Header file structure](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 65

[A Referenced Meta Classes](#page-27-0) 28

[B Used ECU Configurtion](#page-39-0) 40

[C History of Constraints and Specification Items](#page-63-0) 64

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

4 of 65

[C.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-63-1) . . 64 [C.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-63-2) . . 64 [C.2.1 Added Traceables in 4.2.2](#page-63-3) . . . . . . . . . . . . . . . . . . . . 64 [C.2.2 Changed Traceables in 4.2.2](#page-63-4) . . . . . . . . . . . . . . . . . . 64 [C.2.3 Deleted Traceables in 4.2.2](#page-63-5) . . . . . . . . . . . . . . . . . . . 64 [C.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-63-6) . . 64 [C.3.1 Added Traceables in 4.3.0](#page-63-7) . . . . . . . . . . . . . . . . . . . . 64 [C.3.2 Changed Traceables in 4.3.0](#page-63-8) . . . . . . . . . . . . . . . . . . 64 [C.3.3 Deleted Traceables in 4.3.0](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [C.4 Constraint History of this Document according to AUTOSAR R4.3.1](#page-64-1) . . 65 [C.4.1 Added Traceables in 4.3.1](#page-64-2) . . . . . . . . . . . . . . . . . . . . 65 [C.4.2 Changed Traceables in 4.3.1](#page-64-3) . . . . . . . . . . . . . . . . . . 65 [C.4.3 Deleted Traceables in 4.3.1](#page-64-4) . . . . . . . . . . . . . . . . . . . 65

<span id="page-4-0"></span>**1 Introduction and functional overview**

packed data representations.

5 of 65

The transformer feature provides functionality to chain arbitrary transformers when sending and receiving data in the RTE. The COM Based Transformer provides this functionality when the target bus system uses a fixed communication matrix with

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

6 of 65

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

7 of 65

<span id="page-6-3"></span>[2] General Specification on Transformers AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-6-6"></span>[5] General Requirements on Basic Software Modules

<span id="page-6-9"></span>[8] General Specification of Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Bibliography**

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

8 of 65

<span id="page-8-1"></span>**4 Constraints and assumptions**

<span id="page-8-0"></span>communication. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

types. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

9 of 65

ger communication. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

which are byte aligned. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-8-3"></span>**4.2 Applicability to car domains**

communication matrix is used.

types (i.e. Signal Groups from COM). c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

For the COM Based Transformer all general transformer limitations (see [\[2\]](#page-6-3)) apply.

**[SWS\_ComXf\_00017]** d The COM Based Transformer does not support Client-Server

**[SWS\_ComXf\_00032]** d The COM Based Transformer does not support external trig-

<span id="page-8-5"></span>**[SWS\_ComXf\_00018]** d The COM Based Transformer only supports composite data

<span id="page-8-6"></span>**[SWS\_ComXf\_00019]** d The COM Based Transformer only supports fix sized data

<span id="page-8-7"></span>**[SWS\_ComXf\_00022]** d The COM Based Transformer only supports signal groups

<span id="page-8-8"></span>**[SWS\_ComXf\_00023]** d The COM Based Transformer shall support signal group where all group signals are mapped successively (possibly with gaps where positions in the signal group layout have no corresponding signal defined) to the IPdu.

The COM Based Transformer can be used for all domain applications when a fixed

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-8-4"></span>Additionally the following restrictions apply for the COM Based Transformer:

<span id="page-8-2"></span>**4.1 Limitations**

«header» TransformerTypes.h

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

«header» Std\_Types.h

<span id="page-9-1"></span>**5 Dependencies to other modules**

The source code file structure is defined in the [\[2\]](#page-6-3).

«header» SchM\_<bsnp>\_[<vi>\_<ai>]Type.h

«includes»

«header» SchM\_<bsnp>\_[<vi>\_<ai>].h

<span id="page-9-5"></span>10 of 65

«header» Rte\_Type.h

<span id="page-9-2"></span>**5.1 File structure**

<span id="page-9-3"></span>**5.1.1 Code file structure**

<span id="page-9-4"></span>**5.1.2 Header file structure**

The AUTOSAR RTE [\[3\]](#page-6-4) has to exist to execute the COM Based Transformer.

The header file structure of the COM Based Transformer is shown in Figure [5.1.](#page-9-0)

«header» ComXf[\_<Ie>].h

<span id="page-9-0"></span>**Figure 5.1: Header File Structure of COM Based Transformer**

— AUTOSAR CONFIDENTIAL —

«includes» «includes»

«includes» «includes»

The AUTOSAR COM configuration [\[4\]](#page-6-5) of the data handled by the COM Based Transformer has to exists in order to allow the configuration of the COM Based Transformer.

**[SWS\_ComXf\_00001]** d The header file ComXf[\_<Ie>].h shall be the main include file for the COM Based transformer and include TransformerTypes.h and its Mod-

<Ie> is the optional implementation specific file name extension according

<bsnp> is the BSW Scheduler Name Prefix according [SWS\_Rte\_07593] and

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<ai> is the [vendorApiInfix](#page-28-0) of the BSW module. c*[\(SRS\\_BSW\\_00346\)](#page-11-2)*

The file TransformerTypes.h contains the general transformer data types.

ule Interlink Header file SchM\_<bsnp>\_[<vi>\_<ai>].h where

<vi> is the [vendorId](#page-36-0) of the BSW module and

[SWS\_BSW\_00103],

[SWS\_Rte\_07594],

11 of 65

[\[SWS\\_ComXf\\_00025\]](#page-26-1)

[\[SWS\\_ComXf\\_00028\]](#page-18-2)

[\[SWS\\_ComXf\\_00001\]](#page-9-5)

[\[SWS\\_ComXf\\_00030\]](#page-20-5)

[\[SWS\\_ComXf\\_00027\]](#page-23-3)

[\[SWS\\_ComXf\\_00027\]](#page-23-3)

[\[SWS\\_ComXf\\_00030\]](#page-20-5)

[\[SWS\\_ComXf\\_00003\]](#page-15-1)

[\[SWS\\_ComXf\\_00024\]](#page-24-4) [\[SWS\\_ComXf\\_00026\]](#page-23-2)

[\[SWS\\_ComXf\\_00024\]](#page-24-4) [\[SWS\\_ComXf\\_00026\]](#page-23-2)

[\[SWS\\_ComXf\\_00003\]](#page-15-1) [\[SWS\\_ComXf\\_00006\]](#page-20-6)

[\[SWS\\_ComXf\\_00004\]](#page-15-2) [\[SWS\\_ComXf\\_00005\]](#page-15-3) [\[SWS\\_ComXf\\_00007\]](#page-20-7) [\[SWS\\_ComXf\\_00008\]](#page-21-0) [\[SWS\\_ComXf\\_00009\]](#page-21-1) [\[SWS\\_ComXf\\_00010\]](#page-22-2) [\[SWS\\_ComXf\\_00011\]](#page-22-3) [\[SWS\\_ComXf\\_00012\]](#page-23-4) [\[SWS\\_ComXf\\_00013\]](#page-16-0) [\[SWS\\_ComXf\\_00014\]](#page-16-1) [\[SWS\\_ComXf\\_00015\]](#page-15-4) [\[SWS\\_ComXf\\_00016\]](#page-15-5) [\[SWS\\_ComXf\\_00017\]](#page-8-4) [\[SWS\\_ComXf\\_00018\]](#page-8-5) [\[SWS\\_ComXf\\_00019\]](#page-8-6) [\[SWS\\_ComXf\\_00020\]](#page-16-2) [\[SWS\\_ComXf\\_00021\]](#page-15-6) [\[SWS\\_ComXf\\_00022\]](#page-8-7) [\[SWS\\_ComXf\\_00023\]](#page-8-8) [\[SWS\\_ComXf\\_00032\]](#page-8-0) [\[SWS\\_ComXf\\_00035\]](#page-22-0) [\[SWS\\_ComXf\\_00036\]](#page-16-3)

[\[SWS\\_ComXf\\_00005\]](#page-15-3) [\[SWS\\_ComXf\\_00014\]](#page-16-1) [\[SWS\\_ComXf\\_00020\]](#page-16-2) [\[SWS\\_ComXf\\_00025\]](#page-26-1) [\[SWS\\_ComXf\\_00031\]](#page-26-2) [\[SWS\\_ComXf\\_00033\]](#page-26-3) [\[SWS\\_ComXf\\_00034\]](#page-26-4) [\[SWS\\_ComXf\\_00036\]](#page-16-3)

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-11"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-11-6"></span>**[SRS\_BSW\_00337]** Classification of

<span id="page-11-2"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic

**Feature Description Satisfied by**

development errors

Software Modules shall provide at least a basic set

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

of module files

<span id="page-11-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-11-8"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-11-4"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer

<span id="page-11-5"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong

<span id="page-11-1"></span>**[SRS\_Xfrm\_00201]** The COM Based

<span id="page-11-3"></span>**[SRS\_Xfrm\_00202]** The COM Based

12 of 65

module

class

<span id="page-11-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall

<span id="page-11-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

AUTOSAR Basic Software shall support a tool based

fulfillments of these.

The following table references the features specified in [\[5\]](#page-6-6) and [\[6\]](#page-6-7) and links to the

<span id="page-12-0"></span>**7 Functional specification**

Transformer.

Header & Footer

the bus to the receiver(s).

1

not.

13 of 65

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

AUTOSAR CP Release 4.3.1

Pdu

Transmission Mode Selection

y != 0 , z > 200

crc x y z hash

6. Com analyzes uint8-array based on Transmission Mode Selection (TMS)

**- AUTOSAR Confidential -**

**Figure 7.2: IPdu and signal layout**

The handling of the data inside COM's IPdu buffer and the transformer buffer is shown

The [ISignalIPdu](#page-31-0) is handled by the COM module as [ComIPdu](#page-54-0) and may contain several parts (signals and signal groups). A signal group in COM is represented by the

In the System Template [\[7\]](#page-6-8) it is possible to define that a signal group shall be handled by the COM Based Transformer. The usage of the COM Based Transformer for a specific transformer chain is defined by the reference [comBasedSignalGroupTransforma-](#page-30-0)

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[tion](#page-30-0) from the [ISignalGroup](#page-30-1) to [DataTransformation](#page-28-1) (see figure [7.3\)](#page-14-0).

Signal A Signal Group X Signal B Signal IPdu

length of the uint8-array representation

2 D 3

2 D 3

<span id="page-13-0"></span>D 2 D 3

D 4

D 4

D 4

Signal A Signal B CRC <sup>D</sup> 1 SC D

> 1 SC D

> > D 1

start position of the uint8-array representation

CRC D

Header length

COM Data Offset

[ComSignalGroup](#page-39-1) container.

in figure [7.2.](#page-13-0)

14 of 65

Start of data with DataMapping defined

AUTOSAR CP Release 4.3.1

Signal IPdu showing group signals

Signal group array representation

Array representation

COM Based Transformer

handled by

DataTransformation

«atpVariation,atpSplitable»

ISignalGroup

0..1

«atpVariation» Tags: vh.latestBindingTime = codeGenerationTime

«atpVariation,atpSplitable»

+dataTransformation

ARElement

[SignalGroupArrayAccess=](#page-44-0)true parameter defined.

+systemSignal

+transformingSystemSignal

**Figure 7.3: System Template Transformed communication**

In the Ecu configuration of the COM module such [ComSignalGroup](#page-39-1)s have a [Com-](#page-44-0)

If the [ComSignalGroupArrayAccess=](#page-44-0)true then it implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-6-5)) and the start position inside the [ComIPdu](#page-54-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-6-5)). Thus there can be several signals and signal groups defined inside an [ISignalIPdu](#page-31-0) (e.g. 'Signal A' and 'Signal B' are part of the IPdu but are not considered by the COM Based Transformer for the

The Com APIs Com\_SendSignalGroupArray and Com\_ReceiveSignalGroupArray handle the signal group as array representation based on length of the signal group and the start position inside the [ComIPdu](#page-54-0). This array representation contains all signals that belong to the signal group,

As an example in figure [7.2](#page-13-0) the 'Signal Group X' consists of the signals 'CRC', 'SC', 'D1', 'D2', 'D3', and 'D4'. Thus the RTE will interact with COM based on the whole

When the RTE interacts with the COM Based Transformer also all the other potential transformers need to be considered in order to determine which part of the array representation of the signal group actually is provided to each transformer since each

E.g. the part of the array representation which holds the 'CRC' and 'SC' signals are handled by the E2E transformer but will not be considered by the COM Based Transformer. The RTE will provide the data buffer from the 'Start of data with DataMapping

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

regardless whether the application software has a data mapping defined or not.

array representation of this signal group with length of the signal group.

defined' location to the COM Based Transformer.

transformer may add data during sending (or remove data during reception).

\*

0..1

FibexElement

+iSignal 0..\*

<span id="page-14-0"></span>SystemSignal

ISignal

+ dataTypePolicy :DataTypePolicyEnum + iSignalType :ISignalTypeEnum [0..1]

+ length :Integer

«atpVariation» SwDataDefProps

+physicalProps 0..1

+networkRepresentationProps 0..1

+systemSignal

'Signal Group X').

15 of 65

1

+ dynamicLength :Boolean

AUTOSAR CP Release 4.3.1

0..1 +comBasedSignalGroupTransformation

ARElement

FibexElement

Identifiable

SystemSignalGroup

+systemSignalGroup 1

<span id="page-15-0"></span>**7.1 Specification of the COM Based Transformer**

• the Software Components [PortPrototype](#page-37-0),

c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-3)*

• the [SenderReceiverToSignalGroupMapping](#page-38-0),

COM module and

*[SRS\\_Xfrm\\_00011\)](#page-11-5)*

<span id="page-15-2"></span>on the receiving side.

COMBased

1.0.0

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

be used as a transformer if

set to [serializer](#page-17-4)

UINT8\_DYN. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

signal. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

16 of 65

information is taken over to the Ecu configuration of the COM module.

• and the [ISignalToIPduMapping](#page-32-0) for the [SystemSignalGroup](#page-38-1).

Serialization describes the way data is represented in protocol data units (PDUs) transported over a network. For the COM Based Transformer the serialization is defined by the communication matrix using the System Template [\[7\]](#page-6-8). The communication matrix

<span id="page-15-3"></span>**[SWS\_ComXf\_00005]** d The serialization is based on the Ecu configuration of the

• the [dataElement](#page-37-1) list defined by the respective [SenderReceiverInterface](#page-37-2),

<span id="page-15-1"></span>**[SWS\_ComXf\_00003]** d The COM Based transformer shall only be used as the top-most transformer (first) in a transformer chain. c*[\(SRS\\_Xfrm\\_00009,](#page-11-4)*

The COM Based transformer serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer

**[SWS\_ComXf\_00004]** d The COM Based transformer defined in this document shall

• the attribute [protocol](#page-17-0) of the [TransformationTechnology](#page-17-1) is set to

• and the attribute [version](#page-17-2) of the [TransformationTechnology](#page-17-1) is set to

• and the attribute [transformerClass](#page-17-3) of the [TransformationTechnology](#page-17-1) is

<span id="page-15-4"></span>**[SWS\_ComXf\_00015]** d The COM Based Transformer shall support all basic data types that are supported by the COM module in [SWS\_Com\_00675] except for

<span id="page-15-5"></span>**[SWS\_ComXf\_00016]** d The COM Based Transformer shall handle each [dataEle-](#page-37-1)

<span id="page-15-6"></span>**[SWS\_ComXf\_00021]** d The COM Based Transformer shall handle each [dataEle](#page-37-1)[ment](#page-37-1) of the [SenderReceiverInterface](#page-37-2) like defined for the COM module [\[4\]](#page-6-5) when the COM API Com\_SendSignal (rep. Com\_ReceiveSignal) is called for a shadow

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[ment](#page-37-1) of the [SenderReceiverInterface](#page-37-2) individually. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

This defines that the COM Based Transformer performs all actions equally to the COM module. This does include functionality like endianess conversion and sign extension.

The COM Configuration implicitly defines the length of the signal group ([SWS\_Com\_00845] [\[4\]](#page-6-5)) and the start position inside the [ComIPdu](#page-54-0) where the signal group starts ([SWS\_Com\_00844] [\[4\]](#page-6-5)). In order to place the transformed data element into the data buffer provided by the RTE the COM Based Transformer needs to respect the offset introduced by the position of the [ComGroupSignal](#page-47-0) inside the [ComIPdu](#page-54-0) (defined by the start position inside the [ComIPdu](#page-54-0)) and the additional offset introduced by header data which is handled by other transformers called after the COM Based

**[SWS\_ComXf\_00036]** d If the signal layout of the signal group array representation contains gaps, those gaps shall be set during transmission to the value defined by the [ComTxIPduUnusedAreasDefault](#page-62-0) of the respective [ComTxIPdu](#page-59-0) that this signal

Gaps in the signal group array representation may occur because the layout is not fully packed and there are bits (or even bytes) that have no signal defined for (see [7.4\)](#page-16-4).

> D 4

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

D 4

IPdu unused area default **0 1 0 1 0 1 0 1**

group is mapped to. c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-3)*

2

<span id="page-16-4"></span>2

D 3

start position inside the [ComIPdu](#page-54-0). c*[\(SRS\\_Xfrm\\_00201,](#page-11-1) [SRS\\_Xfrm\\_00202\)](#page-11-3)*

D 3

**0 1 0 1 0 1 0 1**

**Figure 7.4: Example of an array representation with gaps**

<span id="page-16-1"></span>**[SWS\_ComXf\_00014]** d The COM Based Transformer shall calculate the 'COM Data Offset' by collecting all other transformer's [headerLength](#page-18-3) information and add the

<span id="page-16-2"></span>**[SWS\_ComXf\_00020]** d The COM Based Transformer shall place the serialized data

where [ComBitPosition](#page-47-1) is taken from the [ComGroupSignal](#page-47-0) definition in COM and 'COM Data Offset' is defined by [\[SWS\\_ComXf\\_00014\]](#page-16-1). c*[\(SRS\\_Xfrm\\_00201,](#page-11-1)*

**[SWS\_ComXf\_00013]** d To allow migration, the deserialization shall be able to accept larger array representations and ignore dataElements appended at the end of a previ-

— AUTOSAR CONFIDENTIAL —

IPdu unused area default **0 1 0 1 0 1 0 1**

**- AUTOSAR Confidential -**

<span id="page-16-3"></span>Transformer.

CRC D1 value SC <sup>D</sup>

CRC D

<span id="page-16-0"></span>*[SRS\\_Xfrm\\_00202\)](#page-11-3)*

17 of 65

IPdu unused area default **0 1 0 1 0 1 0 1**

element into the data buffer at the position: [ComBitPosition](#page-47-1) - (8 \* 'COM Data Offset')

ously known parameter list. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

1 SC D AUTOSAR CP Release 4.3.1

Signal IPdu with default and group signal values

Signal Group with gaps

in signal layout

IPdu Unused Areas Default

This means: data elements that were not defined in the interface specification used to generate or parameterize the deserialization code at the end of the serialized data will

be ignored by the deserialization.

bufferProp erties

hasInternal State

needsOrigi nalData

transforma tionDescrip

<span id="page-17-3"></span>transforme rClass

18 of 65

tion

*Class* **TransformationTechnology**

[Transformation](#page-18-5) [Description](#page-18-5)

[TransformerCla](#page-17-5)

*Enumeration* **TransformerClassEnum**

*Literal Description*

[ssEnum](#page-17-5)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Note* A TransformationTechnology is a transformer inside a transformer chain.

<span id="page-17-1"></span>**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

[BufferProperties](#page-18-4) 1 aggr Aggregation of the mandatory BufferProperties.

Boolean 0..1 attr This attribute defines whether the Transformer has

Boolean 0..1 attr Specifies whether this transformer gets access to

transformer.

<span id="page-17-0"></span>protocol String 1 attr Specifies the protocol that is implemented by this

<span id="page-17-5"></span>**Table 7.1: TransformationTechnology**

**Table 7.2: TransformerClassEnum**

— AUTOSAR CONFIDENTIAL —

<span id="page-17-2"></span>version String 1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Note* Specifies the transformer class of a transformer.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-17-4"></span>**Tags:** atp.EnumerationValue=2 serializer The transformer is a serializing transformer.

**Tags:** atp.EnumerationValue=3

custom The transformer is a custom transformer.

safety The transformer is a safety transformer.

security The transformer is a security transformer.

an internal state or not.

the SWC's original data.

TransformerDescription.

**Stereotypes:** atpVariation

1 attr Specifies to which transformer class this transformer belongs.

0..1 aggr A transformer can be configured with transformer

**Tags:** vh.latestBindingTime=postBuild

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

specific parameters which are represented by the

CompuScale can be used to specify a rule to derive the size of the output data based on the

<MIP>\_E\_UNINIT 0x01

<MIP>\_E\_INIT\_FAILED 0x02

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

transformer will add in front of the data.

*Class* **BufferProperties**

*Base* ARObject

bufferCom putation

<span id="page-18-3"></span>headerLen

gth

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mul. Kind Note*

*Class* **TransformationDescription (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Base* ARObject, Describable

<span id="page-18-0"></span>**7.2 Error classififcation**

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init

Error code if an invalid configuration set was

<span id="page-18-1"></span>**7.2.1 Development Errors**

or after a call to DeInit

selected

19 of 65

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

transformers to add transformer specific properties.

*Note* Configuration of the buffer properties the transformer needs to work.

<span id="page-18-4"></span>CompuScale 0..1 aggr If the transformer changes the size of the data, the

Integer 1 attr Defines the length of the header (in bits) this

output buffer.

inPlace Boolean 1 attr If set, the transformer uses the input buffer as

*Note* The TransformationDescription is the abstract class that can be used by specific

**Table 7.4: TransformationDescription**

<span id="page-18-2"></span>**[SWS\_ComXf\_00028] Development Errors** d The errors shown in table [7.5](#page-18-6) are defined as development errors for the COM Based Transformer. c*[\(SRS\\_BSW\\_00337\)](#page-11-6)*

<span id="page-18-6"></span>**Type of error Related error code Value**

API service called with wrong parameter <MIP>\_E\_PARAM 0x03 API service called with invalid pointer <MIP>\_E\_PARAM\_POINTER 0x04

**Table 7.5: Development Errors**

— AUTOSAR CONFIDENTIAL —

<span id="page-18-5"></span>**Table 7.3: BufferProperties**

size of the input data.

<span id="page-19-0"></span>**7.2.2 Runtime Errors**

<span id="page-19-1"></span>**7.2.3 Transient Faults**

<span id="page-19-2"></span>**7.2.4 Production Errors**

20 of 65

<span id="page-19-3"></span>**7.2.5 Extended Production Errors**

No runtime errors are specified for the COM Based Transformer.

No transient faults are specified for the COM Based Transformer.

No production errors are specified for the COM Based Transformer.

No extended production errors are specified for the COM Based Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

–

<span id="page-20-0"></span>**8 API specification**

There are no imported types from other modules beyond those specified in [\[2\]](#page-6-3).

In the Module Interlink Headers file which is imported by the COM Based Transformer, all [ImplementationDataType](#page-36-1)s known to the RTE are included. Using this mechanism, the COM Based Transformer knows all data types of data which shall be trans-

specific

**Table 8.1: ComXf\_ConfigType**

<span id="page-20-6"></span>The COM Based transformer provides the specific interfaces generally required by [\[2\]](#page-6-3).

**[SWS\_ComXf\_00006]** d The COM Based Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-17-1) is referenced as the first reference in the list of ordered references [transformerChain](#page-29-0) from a [DataTransfor-](#page-28-1)

That means, only the first transformer in a transformer chain can be a COM Based Transformer because serializer transformer are in general only allowed to be the first

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[mation](#page-28-1) to a [TransformationTechnology](#page-17-1). c*[\(SRS\\_Xfrm\\_00011\)](#page-11-5)*

*Description:* This is the type of the data structure containing the initialization data for the

<span id="page-20-1"></span>**8.1 Imported types**

<span id="page-20-2"></span>**8.2 Type definitions**

*Name:* ComXf\_ConfigType

transformer.

c*[\(SRS\\_BSW\\_00404,](#page-11-7) [SRS\\_BSW\\_00441\)](#page-11-8)*

<span id="page-20-3"></span>**8.3 Function definitions**

transformer in a chain.

<span id="page-20-7"></span>**[SWS\_ComXf\_00007]** d

21 of 65

<span id="page-20-4"></span>**8.3.1 ComXf\_<transformerId>**

*Service name:* ComXf\_<transformerId>

*Element:* implementation

<span id="page-20-5"></span>**[SWS\_ComXf\_00030]** d

*Type:* Structure

formed.

data has to be stored by the transformer

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

*Syntax:* uint8 ComXf\_<transformerId>( uint8\* buffer,

[SWS\_BSW\_00186] and [SWS\_BSW\_00187])

*eral Specification on Transformers* [\[2\]](#page-6-3) [SWS\_Xfrm\_00062].

<span id="page-21-0"></span>Sender/Receiver communication which uses the COM Based Transformer.

representation using the COM Based Transformation. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

)

*Service ID[hex]:* 0x03

**Parameters (inout):** None

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

RTE

<span id="page-21-1"></span>*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

22 of 65

where

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

uint32\* bufferLength, <paramtype> dataElement

**Parameters (in):** dataElement Data element which shall be transformed

**Return value:** uint8 0x00 (E\_OK): Serialization successful

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

occurred *Description:* This function transforms a Sender/Receiver communication using the se-

and outputs a uint8 array containing the serialized data.

• type is data type of the data element after all data conversion activities of the

• paramtype is derived from type according to the parameter passing rules rules defined by the *SRS BSW General* [\[5\]](#page-6-6) (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and *SWS BSW General* [\[8\]](#page-6-9) (see

• transformerId is the name pattern for the transformer specified be the *Gen-*

The function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-7) exists for each transformed

**[SWS\_ComXf\_00008]** d The function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-7) shall exist for the first reference in the list of ordered references [transformerChain](#page-29-0) from a [DataTransformation](#page-28-1) to a [TransformationTechnology](#page-17-1) if the [Data-](#page-28-1)[Transformation](#page-28-1) is referenced by an [ISignalGroup](#page-30-1) in the role [comBasedSig](#page-30-0)[nalGroupTransformation](#page-30-0) where the [ISignalGroup](#page-30-1) references a [SystemSig](#page-38-1)[nalGroup](#page-38-1) which is referenced by [SenderReceiverToSignalGroupMapping](#page-38-0). c

**[SWS\_ComXf\_00009]** d The function specified in [\[SWS\\_ComXf\\_00007\]](#page-20-7) shall serialize complex data elements of Sender/Receiver communication into a linear byte array

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Table 8.2: ComXf\_<transformerId>**

rialization of COM Based Transformer. It takes the data element as input

bufferLength Used length of the buffer

<span id="page-22-1"></span>**8.3.2 ComXf\_Inv\_<transformerId>**

*Service name:* ComXf\_Inv\_<transformerId>

)

*Syntax:* uint8 ComXf\_Inv\_<transformerId>(

const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

**Parameters (out):** dataElement Data element which is the result of the transforma-

deserialized

deserialization of COM Based Transformer. It takes the uint8 array containing the serialized data as input and outputs the original data element

occurred *Description:* This function deserializes a Sender/Receiver communication using the

**Table 8.3: ComXf\_Inv\_<transformerId>**

• type is data type of the data element before all data conversion activities of the

• transformerId is the name pattern for the transformer specified in

The function specified in [\[SWS\\_ComXf\\_00010\]](#page-22-2) exists for each transformed

**[SWS\_ComXf\_00011]** d The function specified in [\[SWS\\_ComXf\\_00010\]](#page-22-2) shall exist for the first reference in the list of ordered references [transformerChain](#page-29-0) from a [DataTransformation](#page-28-1) to a [TransformationTechnology](#page-17-1) if the [Data-](#page-28-1)[Transformation](#page-28-1) is referenced by an [ISignalGroup](#page-30-1) in the role [comBasedSig](#page-30-0)[nalGroupTransformation](#page-30-0) where the [ISignalGroup](#page-30-1) references a [SystemSig](#page-38-1)[nalGroup](#page-38-1) which is referenced by [SenderReceiverToSignalGroupMapping](#page-38-0). c

**[SWS\_ComXf\_00035]** d If ComXf\_Inv\_<transformerId> specified in [\[SWS\\_ComXf\\_00010\]](#page-22-2) is called with buffer equal to NULL\_PTR and bufferLength

— AUTOSAR CONFIDENTIAL —

<span id="page-22-3"></span>Sender/Receiver communication which uses the COM Based Transformation.

bufferLength Used length of the buffer

**Return value:** uint8 0x00 (E\_OK): Serialization successful

which will be passed to the Rte.

ized data are stored by the Rte

tion and contains the deserialized data element

0x01 (E\_NO\_DATA): No data available which can be

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-22-2"></span>**[SWS\_ComXf\_00010]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

[SWS\_Xfrm\_00062] ([\[2\]](#page-6-3)).

RTE

<span id="page-22-0"></span>*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

23 of 65

where

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

equal to 0, then the output buffer buffer shall not be changed and ComXf\_Inv\_<transformerId> shall return with E\_NO\_DATA. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

<span id="page-23-4"></span>**[SWS\_ComXf\_00012]** d The function specified in [\[SWS\\_ComXf\\_00010\]](#page-22-2) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver

communication using the COM Based Transformation. c*[\(SRS\\_Xfrm\\_00201\)](#page-11-1)*

const ComXf\_ConfigType\* config

**Parameters (in):** config Pointer to the transformer's configuration data.

**Table 8.4: ComXf\_Init**

**Table 8.5: ComXf\_DeInit**

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

*Description:* This service initializes the transformer for the further processing.

<span id="page-23-0"></span>**8.3.3 ComXf\_Init**

<span id="page-23-2"></span>**[SWS\_ComXf\_00026]** d

*Service ID[hex]:* 0x01

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-23-1"></span>**8.3.4 ComXf\_DeInit**

24 of 65

<span id="page-23-3"></span>**[SWS\_ComXf\_00027]** d

*Service ID[hex]:* 0x02

*Service name:* ComXf\_Init

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void ComXf\_Init(

c*[\(SRS\\_BSW\\_00407,](#page-11-9) [SRS\\_BSW\\_00411\)](#page-11-10)*

*Service name:* ComXf\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_BSW\\_00407,](#page-11-9) [SRS\\_BSW\\_00411\)](#page-11-10)*

*Syntax:* void ComXf\_DeInit( void )

*Description:* This service deinitializes the transformer.

)

<span id="page-24-0"></span>**8.3.5 ComXf\_GetVersionInfo**

*Service name:* ComXf\_GetVersionInfo

)

*Syntax:* void ComXf\_GetVersionInfo(

module.

COM Based Transformer has no callback notifications.

COM Based Transformer has no scheduled functions.

COM Based Transformer has no expected interfaces.

c*[\(SRS\\_BSW\\_00407,](#page-11-9) [SRS\\_BSW\\_00411\)](#page-11-10)*

<span id="page-24-1"></span>**8.4 Callback notifications**

<span id="page-24-2"></span>**8.5 Scheduled functions**

<span id="page-24-3"></span>**8.6 Expected interfaces**

25 of 65

Std\_VersionInfoType\* VersionInfo

**Parameters (out):** VersionInfo Pointer to where to store the version information of

*Description:* This service returns the version information of the called transformer

**Table 8.6: ComXf\_GetVersionInfo**

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

this module.

<span id="page-24-4"></span>**[SWS\_ComXf\_00024]** d

*Service ID[hex]:* 0x00

**Return value:** None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

<span id="page-25-0"></span>**9 Sequence diagrams**

26 of 65

There are no sequence diagrams applicable to COM Based Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-26-0"></span>**10 Configuration specification**

COM module configuration [\[4\]](#page-6-5). c*[\(SRS\\_Xfrm\\_00202\)](#page-11-3)*

spective [ComSignalGroup](#page-39-1)s. c*[\(SRS\\_Xfrm\\_00202\)](#page-11-3)*

<span id="page-26-3"></span>EcuC defined in [\[2\]](#page-6-3) shall be used.

27 of 65

<span id="page-26-2"></span>**[SWS\_ComXf\_00031]** d The COM Based Transformer is configured based on the

Still, there is an EcuC necessary to map the implementation of the transformer. The

**[SWS\_ComXf\_00033]** d The vendor specific module definition of the COM Based Transformer - based on the Xfrm configuration [\[2\]](#page-6-3) - may be extended by the vendor

<span id="page-26-4"></span>**[SWS\_ComXf\_00034]** d The COM Based Transformer shall be configured to be postBuild when the configuration of the Com module [\[4\]](#page-6-5) is postBuild for the re-

<span id="page-26-1"></span>**[SWS\_ComXf\_00025]** d The [apiServicePrefix](#page-29-1) of the COM Based Transformer's

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

to support the close interaction with the Com module [\[4\]](#page-6-5). c*[\(SRS\\_Xfrm\\_00202\)](#page-11-3)*

EcuC shall be set to ComXf. c*[\(SRS\\_BSW\\_00159,](#page-11-11) [SRS\\_Xfrm\\_00202\)](#page-11-3)*

<span id="page-27-0"></span>**A Referenced Meta Classes**

*Attribute Type Mul. Kind Note*

RevisionLabelSt

EcucModuleCo nfigurationValue

EcucModuleCo nfigurationValue

ring

behavior BswInternalBeh avior

s

s

*Class* **BswImplementation**

arRelease Version

preconfigur edConfigur ation

recommen dedConfig uration

28 of 65

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

specification (BswModuleDescription and BswBehavior). It is possible to have several

1 attr Version of the AUTOSAR Release on which this

defined by AUTOSAR.

1 ref The behavior of this implementation.

BswBehavior

\* ref Reference to the set of preconfigured (i.e. fixed)

several modules, more than one

implementation is based. The numbering contains three levels (major, minor, revision) which are

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation.

If the BswImplementation represents a cluster of

EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at

configuration values for this module or module

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

most one such element can be referred.

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

cluster.

— AUTOSAR CONFIDENTIAL —

• since ARElement cannot be splitted, but we want supply the implementation later, the BswImplementation is not aggregated in

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation *Note* Contains the implementation specific information in addition to the generic

**Tags:** atp.recommendedPackage=BswImplementations *Base* ARElement, ARObject, CollectableElement, Identifiable, [Implementation,](#page-34-0) MultilanguageReferrable, PackageableElement, Referrable

different BswImplementations referring to the same BswBehavior.

several times on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation

specific API name is generated as follows:

<vendorApiInfix>\_<API name from SWS>.

implementer is 123 and the implementer chose a

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for

• the vendor specific EcucModuleDef used in this BswImplementation if it represents a

BswImplementation if it represents a cluster

• several EcucModuleDefs used in this

• one or no EcucModuleDefs used in this BswImplementation if it represents a library

**Tags:** xml.roleWrapperElement=true

DataTransformation to be applied.

executed even if no input data are available.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

E.g. assuming that the vendorId of the

modules with upper multiplicity =1.

See also SWS\_BSW\_00102.

single module

of modules

0..1 attr This attribute controls the kind of

Boolean 1 attr Specifies whether the transformer chain is

— AUTOSAR CONFIDENTIAL —

<span id="page-28-1"></span>**Table A.1: BswImplementation**

*Note* A DataTransformation represents a transformer chain. It is an ordered list of

vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS will translate to

<ModuleName>\_<vendorId>\_

Can\_123\_v11r456\_Write.

Identifier 0..1 attr In driver modules which can be instantiated

*Attribute Type Mul. Kind Note*

[EcucModuleDef](#page-29-2) \* ref Reference to

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

<span id="page-28-0"></span>vendorApiI

vendorSpe cificModule

dataTransf ormationKi

executeDe spiteDataU navailabilit

nd

y

29 of 65

*Class* **DataTransformation**

transformers.

DataTransforma tionKindEnum

*Attribute Type Mul. Kind Note*

Def

nfix

of transformers that are supposed to be executed according to the order of being referenced from

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is

1..\* ref This attribute represents the definition of a chain

DataTransformation.

<span id="page-29-2"></span>**Table A.2: DataTransformation**

*Note* Used as the top-level element for configuration definition for Software Modules,

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpDefinition, Collectable

Element, EcucDefinitionElement, Identifiable, MultilanguageReferrable, Packageable

apiServicePrefix.

described with this attribute.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

Boolean 0..1 attr Indicates if a module supports different post-build

[EcucModuleDef](#page-29-2) 0..1 ref Optional reference from the Vendor Specific

— AUTOSAR CONFIDENTIAL —

FALSE means no.

has the category

1..\* aggr Aggregates the top-level container definitions of this specific module definition.

variants (previously known as post-build

selectable configuration sets). TRUE means yes,

Module Definition to the Standardized Module Definition it refines. In case this EcucModuleDef

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION

supported by this software module. This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

EcucModuleDef has the category

this reference is mandatory.

\* attr Specifies which ConfigurationVariants are

then this attribute is mandatory.

**Stereotypes:** atpUriDef

CIdentifier 0..1 attr For CDD modules this attribute holds the

including BSW and RTE as well as ECU Infrastructure.

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[Transformation](#page-17-1) [Technology](#page-17-1)

Element, Referrable *Attribute Type Mul. Kind Note*

*Class* **EcucModuleDef**

container EcucContainerD ef

<span id="page-29-0"></span>transform erChain (ordered)

<span id="page-29-1"></span>apiService Prefix

postBuildV ariantSupp

refinedMod uleDef

supported ConfigVari EcucConfigurati onVariantEnum

ant

30 of 65

ort

*Attribute Type Mul. Kind Note*

*Class* **ISignalGroup**

<span id="page-30-0"></span>comBased SignalGrou pTransfor mation

systemSig nalGroup

transforma tionISignal Props

31 of 65

<span id="page-30-1"></span>**Table A.3: EcucModuleDef**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* SignalGroup of the Interaction Layer. The RTE supports a "signal fan-out" where the

ISignalGroup represents a COM Signal Group.

**Tags:** atp.recommendedPackage=ISignalGroup

ISignals (see atp.recommendedPackage)

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[DataTransforma](#page-28-1)

[SystemSignalGr](#page-38-1)

TransformationI SignalProps

[tion](#page-28-1)

[oup](#page-38-1)

same System Signal Group is sent in different SignalIPdus to multiple receivers.

An ISignalGroup refers to a set of ISignals that shall always be kept together. A

Therefore it is recommended to put the ISignalGroup in the same Package as

0..1 ref Optional reference to a DataTransformation which

COMBasedTransformer approach.

1 ref Reference to the SystemSignalGroup that is

transmitted in the ISignalGroup.

\* aggr A transformer chain consists of an ordered list of transformers. The ISignalGroup specific

TransformationTechnology class.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=comBasedSignalGroup Transformation, variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

ISignalGroup based on the

represents the transformer chain that is used to transform the data that shall be placed inside this

defined on VFB level and that is supposed to be

configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignalGroups are described in the

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

*Base* ARObject, CollectableElement, FibexElement, Identifiable, MultilanguageReferrable,

iSignal ISignal \* ref Reference to a set of ISignals that shall always be

**Table A.4: ISignalGroup**

— AUTOSAR CONFIDENTIAL —

kept together.

Modes). This information is mandatory for the sender in a System Extract. This information may be omitted on receivers in a System Extract.

atpVariation: The timing of a Pdu can vary.

atpVariation: The content of a PDU can be

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=preCompileTime

the data content of one ISignalIPdu (source) is transmitted inside a set of replica ISignalIPdus. These ISignalIPdus (copies) have different Pdu IDs, identical PduCounters, identical data content and are transmitted with the same frequency.

**Tags:** vh.latestBindingTime=preCompileTime

not used areas of an IPDU with this bit-pattern. This attribute is mandatory to avoid undefined behavior. This byte-pattern will be repeated

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

0..1 aggr An included Pdu counter is used to ensure that a sequence of Pdus is maintained.

0..1 aggr Pdu Replication is a form of redundancy where

**Tags:** vh.latestBindingTime=postBuild

\* aggr Definition of SignalToIPduMappings included in

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

Integer 1 attr AUTOSAR COM and AUTOSAR IPDUM are filling

**Table A.5: ISignalIPdu**

— AUTOSAR CONFIDENTIAL —

throughout the IPdu.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-31-0"></span>disassembled in AUTOSAR COM consists of one or more signals. In case no multiplexing is performed this IPdu is routed to/from the Interface Layer.

IPduTiming 0..1 aggr Timing specification for Com IPdus (Transmission

the SignalIPdu.

variable.

*Note* Represents the IPdus handled by Com. The ISignalIPdu assembled and

A maximum of one dynamic length signal per IPdu is allowed.

*Base* ARObject, CollectableElement, FibexElement, IPdu, Identifiable, Multilanguage

**Tags:** atp.recommendedPackage=Pdus

*Attribute Type Mul. Kind Note*

[ISignalToIPduM](#page-32-0)

SignalIPduCoun

SignalIPduRepli

[apping](#page-32-0)

ter

cation

Referrable, PackageableElement, Pdu, Referrable

*Class* **ISignalIPdu**

iPduTiming Specificati

iSignalToP duMapping

pduCounte

pduReplica

unusedBit Pattern

32 of 65

r

tion

on

Each ISignal contained in the ISignalGroup shall

ISignalToIPduMapping. The references to the

ISignalToIPduMapping are mutually exclusive.

the SignalIPdu. If an ISignalToIPduMapping for an

transferProperty is relevant. The startPosition and

Each ISignal contained in the ISignalGroup shall

ISignalToIPduMapping. The references to the

ISignalToIPduMapping are mutually exclusive.

the signal and the packing into the SignalIPdu.

(MostSignificantByteFirst) and "Opaque" can be selected. For opaque data endianness conversion shall be configured to Opaque. The value of this attribute impacts the absolute position of the signal into the SignalIPdu (see the startPosition

For an ISignalGroup the packingByteOrder is

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

be mapped into an IPdu by an own

ISignal and to the ISignalGroup in an

ISignalGroup is defined, only the UpdateIndicationBitPosition and the

the packingByteOrder shall be ignored.

be mapped into an IPdu by an own

ISignal and to the ISignalGroup in an

The byte ordering "Little Endian" (MostSignificantByteLast), "Big Endian"

irrelevant and shall be ignored.

*Class* **ISignalToIPduMapping**

iSignalGro

packingByt eOrder

33 of 65

up

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* An ISignalToIPduMapping describes the mapping of ISignals to ISignalIPdus and

iSignal ISignal 0..1 ref Reference to a ISignal that is mapped into the

<span id="page-32-0"></span>ISignalIPdu.

[ISignalGroup](#page-30-1) 0..1 ref Reference to an ISignalGroup that is mapped into

ByteOrderEnum 0..1 attr This parameter defines the order of the bytes of

attribute description).

— AUTOSAR CONFIDENTIAL —

defines the position of the ISignal within an ISignalIPdu.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

bitposition of a signal within an SignalIPdu. It denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to "sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The

Please note that the way the bytes will be actually

representation: they will always be seen by the

If a mapping for the ISignalGroup is defined, this attribute is irrelevant and shall be ignored.

transferProperty causes immediate transmission of the IPdu, except if transmission mode Periodic or transmission mode NONE is defined for the IPdu. The Pending transfer property does not

The immediate transmission of the IPdu is caused

triggeredWithoutRepetition or triggeredOnChange or triggeredOnChangeWithoutRepetition and all other Signals have the transferProperty pending.

(GroupSignals) this attribute is relevant and shall

• If none of the ISignals belonging to the ISignalGroup have a transferProperty defined the transferProperty of the ISignalToPduMapping referring to the

• If at least one of the ISignals belonging to the ISignalGroup has a transferProperty defined all other ISignals belonging to the

transferProperty defined as well. All of the transferProperties of the GroupSignals are

ISignalGroup is considered.

same ISignalGroup shall have a

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

considered.

— AUTOSAR CONFIDENTIAL —

even if only one Signal of an IPdu has the

Also for ISignals of an ISignalGroup

most significant bit in byte 0 is bit 7.

sent on the bus does not impact this

software as a byte array.

0..1 attr The triggered or triggeredOnChange,

triggeredWithoutRepetition and triggeredOnChangeWithoutRepetition

cause transmission of an I-PDU.

transferProperty triggered or

be evaluated:

Integer 0..1 attr This parameter is necessary to describe the

*Attribute Type Mul. Kind Note*

TransferPropert

yEnum

startPositio

transferPro perty

34 of 65

n

that the signal (or the signal group) was updated by the sender. Length is always one bit. The UpdateIndicationBitPosition attribute describes the position of the update bit within the SignalIPdu. For Signals of a ISignalGroup this attribute is

updateIndicationBitPosition is linked to the value of the attribute packingByteOrder because the method of finding the bit position is different for the

mostSignificantByteLast. This means that if the value of packingByteOrder is changed while the value of updateIndicationBitPosition remains

updateIndicationBitPosition within the enclosing

This attribute denotes the least significant bit for "Little Endian" and the most significant bit for "Big Endian" packed signals within the IPdu (see the description of the packingByteOrder attribute). In AUTOSAR the bit counting is always set to

"sawtooth" and the bit order is set to "Decreasing". The bit counting in byte 0 starts with bit 0 (least significant bit). The most significant bit in byte 0 is

for the software delivered with this implementation.

**Tags:** vh.latestBindingTime=codeGenerationTime

Integer 0..1 attr The UpdateIndicationBit indicates to the receivers

bit 7.

<span id="page-34-0"></span>**Table A.6: ISignalToIPduMapping**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Note* Description of an implementation a single software component or module.

compiler Compiler \* aggr Specifies the compiler for which this

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

irrelevant and shall be ignored.

Note that the exact bit position of the

values mostSignificantByteFirst and

unchanged the exact bit position of

0..1 ref A manifest specifying the intended build actions

implementation has been released

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Stereotypes:** atpVariation

Code 1..\* aggr Specifies the provided implementation code.

— AUTOSAR CONFIDENTIAL —

ISignalIPdu still undergoes a change.

*Attribute Type Mul. Kind Note*

*Class* **Implementation (abstract)**

BuildActionMani

fest

buildAction Manifest

codeDescri

ptor

35 of 65

updateIndi cationBitP osition

\* aggr Relates to an artifact that will be generated during the integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to

**Tags:** vh.latestBindingTime=preCompileTime

belonging to this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW Implementation model, this description will be added later in the process,

provide this information.

has been released.

hwElement HwElement \* ref The hardware elements (e.g. the processor)

mcSupport McSupportData 0..1 aggr The measurement & calibration support data

linker Linker \* aggr Specifies the linker for which this implementation

**Stereotypes:** atpVariation

required for this implementation.

namely at code generation time.

1 attr Programming language the implementation was

\* aggr Specifies that this Implementation depends on the

implementation might cause different

\* aggr Relates this Implementation to a generator tool in

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

1 aggr All static and dynamic resources for each

ResourceConsumption class.

1 attr Software version of this implementation. The

patch), its values are vendor specific.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the implementations. Different algorithms in the

dependencies, e.g. the number of used libraries.

**Tags:** vh.latestBindingTime=preCompileTime

order to generate additional artifacts during

**Tags:** vh.latestBindingTime=preCompileTime

numbering contains three levels (like major, minor,

implementation are described within the

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

created in.

integration.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

DependencyOn

Programmingla nguageEnum

DependencyOn

DependencyOn

ResourceConsu

Artifact

mption

swVersion RevisionLabelSt ring

Artifact

Artifact

generated Artifact

programmi ngLanguag

requiredArt ifact

requiredGe neratorToo

resourceC onsumptio

l

n

36 of 65

e

0..1 ref This allows a mapping between an SWC and a BSW behavior to be attached to an

AUTOSAR vendor list

String 0..1 attr Optional: code generator used.

<span id="page-36-0"></span>vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

<span id="page-36-1"></span>**Table A.7: Implementation**

AutosarDataType, CollectableElement, Identifiable, MultilanguageReferrable,

String 0..1 attr Specifies the profile which the array will follow in

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table A.8: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

NameToken 0..1 attr This attribute is used to control which part of the

type definitions.

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the

Swc- or BswImplementtion or for both.

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

\* aggr Specifies an element of an array, struct, or union

*Attribute Type Mul. Kind Note*

SwcBswMappin

*Class* **ImplementationDataType**

correspond to a typedef in C-code.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

Implementation DataTypeEleme

nt

g

swcBswMa pping

usedCode Generator

dynamicAr raySizePro

subElemen t (ordered)

symbolPro

typeEmitte

ps

r

37 of 65

file

*Class* **PortPrototype (abstract)**

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

<span id="page-37-1"></span>dataEleme

invalidation Policy

nt

38 of 65

tion

n

tion

on

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, Referrable *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

*Class* **SenderReceiverInterface**

received.

otation

n

ation

otation

otation

<span id="page-37-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

<span id="page-37-2"></span>**Table A.9: PortPrototype**

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, Identifiable, MultilanguageReferrable,

**Table A.10: SenderReceiverInterface**

— AUTOSAR CONFIDENTIAL —

1..\* aggr The data elements of this

SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, PortInterface, Referrable

*Attribute Type Mul. Kind Note*

VariableDataPr

InvalidationPolic

ototype

y

sender/receiver communication.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, Identifiable, Multilanguage

1 iref Reference to a data element with a composite

1 ref Reference to the signal group, which contain all

1 aggr The CompositeTypeMapping maps the the ApplicationArrayElements and

SignalGroup.

group is used to guarantee the atomic transfer of AUTOSAR composite data types.

The SystemSignalGroup defines a signal grouping on VFB level. On cluster level the

SystemSignal \* ref Reference to a set of SystemSignals that must

SystemSignal 0..1 ref Optional reference to the SystemSignal which

**Table A.12: SystemSignalGroup**

— AUTOSAR CONFIDENTIAL —

always be kept together.

shall contain the transformed (linear) data.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-38-1"></span>**Table A.11: SenderReceiverToSignalGroupMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* A signal group refers to a set of signals that must always be kept together. A signal

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

Signal grouping is described by the ISignalGroup element.

**Tags:** atp.recommendedPackage=SystemSignalGroups

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

<span id="page-38-0"></span>datatype which is mapped to a signal group.

ApplicationRecordElements to Signals of the

primitive datatypes of the composite type

*Class* **SenderReceiverToSignalGroupMapping**

*Attribute Type Mul. Kind Note*

to a signal group.

VariableDataPr

[SystemSignalGr](#page-38-1)

SenderRecCom positeTypeMap

*Base* ARObject, DataMapping

ototype

[oup](#page-38-1)

ping

*Class* **SystemSignalGroup**

dataEleme

signalGrou

typeMappi

systemSig

transformin gSystemSi gnal

nal

39 of 65

nt

p

ng

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Note* Mapping of a sender receiver communication data element with a composite datatype

<span id="page-39-0"></span>**B Used ECU Configurtion**

+parameter

+parameter

+subContainer

**SWS Item** [ECUC\_Com\_00345] **Container Name** ComSignalGroup

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucEnumerationParamDef

true

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** NOTIFY

**Multiplicity**

**Multiplicity**

40 of 65

duplicated here (for information only).

ComSignalGroup : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

To ease the readability the relevant parts of the Com module configuration [\[4\]](#page-6-5) are

ComSignalGroupArrayAccess : EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> ComHandleId : EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

ComGroupSignal : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP Release 4.3.1

ComSignalLength : EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

ComBitSize : EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComBitPosition : EcucIntegerParamDef min = 0 max = 4294967295

+parameter

<span id="page-39-1"></span>+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

invalid signal. Relating to signal groups the action in case if one of the

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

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

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

to be called. If this parameter is omitted no error notification shall take

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Defines the length of the first deadline monitoring timeout period in

periods is configured by ECUC\_Com\_00263.

— AUTOSAR CONFIDENTIAL —

**Description** Only valid on sender side: Name of Com\_CbkTxErr callback function

**Name** ComErrorNotification [ECUC\_Com\_00499]

place.

false

false

**Name** ComFirstTimeout [ECUC\_Com\_00183]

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

41 of 65

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. 3600]

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucFloatParamDef

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucFunctionNameDef

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

This ID identifies signals and signal groups in the COM APIs using

Com\_SignalIdType or Com\_SignalGroupIdType parameter

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter defines that the respective signal's initial value shall be

to expect any API calls for this signal (group).

— AUTOSAR CONFIDENTIAL —

put into the respective PDU but there will not be any update of the value through the RTE. Thus the Com implementation does not need

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ComInitialValueOnly [ECUC\_Com\_00811]

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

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

42 of 65

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default Value** false

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucBooleanParamDef

**Parent Container** [ComSignalGroup](#page-39-1)

true

true

**Name** ComHandleId [ECUC\_Com\_00165]

**Description** The numerical value used as the ID.

false

false

respectively.

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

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

43 of 65

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucFunctionNameDef

false

false

false

false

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

**Parent Container** [ComSignalGroup](#page-39-1)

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

44 of 65

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucEnumerationParamDef

false

false

<span id="page-44-0"></span>VARIANT-POST-BUILD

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

45 of 65

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucBooleanParamDef

false

false

**Name** ComTimeout [ECUC\_Com\_00263]

true

true

**Parent Container** [ComSignalGroup](#page-39-1)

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

46 of 65

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parent Container** [ComSignalGroup](#page-39-1)

**Type** EcucEnumerationParamDef

GE

**Parent Container** [ComSignalGroup](#page-39-1)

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

47 of 65

**Parent Container** [ComSignalGroup](#page-39-1)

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

**Description** Reference to the ISignalToIPduMapping that contains a reference to

the ISignalGroup (SystemTemplate) which this ComSignalGroup

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

group signals. I.e. signals that are included within a

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[ComGroupSignal](#page-47-0) 0..\* This container contains the configuration parameters of

<span id="page-47-0"></span>signal group.

**Description** This container contains the configuration parameters of group signals.

**Description** Starting position within the I-PDU. This parameter refers to the position

— AUTOSAR CONFIDENTIAL —

I.e. signals that are included within a signal group.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-47-1"></span>in the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte order

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComSignalGroup](#page-39-1)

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

48 of 65

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Com\_00520] **Container Name** ComGroupSignal

**Parent Container** [ComGroupSignal](#page-47-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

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

49 of 65

**Range** 0 .. 65535

**Parent Container** [ComGroupSignal](#page-47-0)

**Parent Container** [ComGroupSignal](#page-47-0)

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

50 of 65

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Type** EcucStringParamDef

false

false

**Parent Container** [ComGroupSignal](#page-47-0)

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

**Parent Container** [ComGroupSignal](#page-47-0)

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

51 of 65

**Type** EcucStringParamDef

true

true

**Parent Container** [ComGroupSignal](#page-47-0)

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

**Parent Container** [ComGroupSignal](#page-47-0)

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

**Parent Container** [ComGroupSignal](#page-47-0)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

52 of 65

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

53 of 65

**Type** EcucStringParamDef

**Parent Container** [ComGroupSignal](#page-47-0)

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

54 of 65

**Parent Container** [ComGroupSignal](#page-47-0)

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

<span id="page-54-0"></span>the transmission mode conditions.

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

**Parent Container** [ComGroupSignal](#page-47-0)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Parent Container** [ComIPdu](#page-54-0)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Default Value**

55 of 65

**Regular Expression**

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Com\_00340]

**Container Name** ComIPdu

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-54-0)

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-54-0)

**Range** RECEIVE

**Multiplicity** 1

**Post-Build Variant**

**Value**

56 of 65

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Type** EcucBooleanParamDef

true

true

**Name** ComIPduDirection [ECUC\_Com\_00493]

**Type** EcucEnumerationParamDef

SEND

false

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

are performed in Com\_RxIndication/

Com\_TxConfirmation

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

IMMEDIATE the signal indications / confirmations

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If configured to Sent also a ComTxIpdu container shall

ComIPduHandleId is required by the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_TriggerTransmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_CopyTxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions

of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** The numerical value used as the ID of this I-PDU. The

**Name** ComIPduHandleId [ECUC\_Com\_00175]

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

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-54-0)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

57 of 65

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-54-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

false

false

**Class**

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

**Parent Container** [ComIPdu](#page-54-0)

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

**Parent Container** [ComIPdu](#page-54-0)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

58 of 65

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

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComIPdu](#page-54-0)

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-54-0)

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-54-0)

**Type** Reference to ComSignal

true

true

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

59 of 65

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

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

parameters of PDU Counter.

configuration parameters of the AUTOSAR COM

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

for each I-PDU replicated.

parameters of the AUTOSAR COM module's I-PDUs.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Post-build time** –

ComIPduCounter 0..1 This optional container contains the configuration

ComIPduReplication 0..1 This optional container contains the information needed

[ComTxIPdu](#page-59-0) 0..1 This container contains additional transmission related

**Description** This container contains additional transmission related configuration

— AUTOSAR CONFIDENTIAL —

<span id="page-59-0"></span>module's I-PDUs.

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-54-0)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

**Value**

**Class**

**Name** ComPduIdRef [ECUC\_Com\_00711]

false

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Com\_00496]

**Container Name** ComTxIPdu

**Configuration Parameters**

60 of 65

**Name** ComMetaDataDefault [ECUC\_Com\_10005]

**Description** In case an I-PDU refers to a globally configured MetaDataType and no

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

dependency: This parameter shall only be used in case

ComMetaDataSupport is enabled. The length of the default meta data shall match the globally configured MetaDataLength of this I-PDU.

transmissions of this I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

is in byte 2 and (highest address).

**Link time** – **Post-build time** –

**Post-build time** –

**Description** Defines the Minimum Delay Time (MDT) between successive

requested using the Com\_TriggerTransmit API.

— AUTOSAR CONFIDENTIAL —

**Name** ComMinimumDelayTime [ECUC\_Com\_00181]

explicit meta data is given for a send request (e.g. by using

Com\_TriggerIPDUSendWithMetaData ), the AUTOSAR COM module uses this configured default meta data for sending. The configured string shall be interpreted as a decimal representation of the

characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d"

**Parent Container** [ComTxIPdu](#page-59-0)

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

**Scope / Dependency** scope: ECU

**Parent Container** [ComTxIPdu](#page-59-0)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

61 of 65

**Range** [0 .. 3600]

**Type** EcucFloatParamDef

true

true

**Type** EcucStringParamDef

false

false

transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will

be cleared with respect to the confirmation behaviour of SWS\_Com\_00305.

after the invocation of PduR\_ComTransmit.

I-PDU was fetched via Com\_TriggerTransmit.

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

Transmit The update-bits are cleared directly

TriggerTransmit The update-bits are cleared after the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-59-0)

**Type** EcucEnumerationParamDef

true

true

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

62 of 65

**Name** ComTxIPduClearUpdateBit [ECUC\_Com\_00576]

this I-PDU, will be cleared.

**Description** Defines when the update-bits of signals or signal groups, contained in

**Range** Confirmation The update-bits are cleared when the

VARIANT-POST-BUILD

the AUTOSAR COM module's transmission modes in

the AUTOSAR COM module's transmission modes in

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

the case the ComFilter evaluates to false.

the case the ComFilter evaluates to true.

**Name** ComTxIPduUnusedAreasDefault [ECUC\_Com\_00017]

**Description** The AUTOSAR COM module fills not used areas of an I-PDU with this

init-values or update-bits were set.

**Post-build time** –

ComTxModeFalse 0..1 This container contains the configuration parameters of

ComTxModeTrue 0..1 This container contains the configuration parameters of

— AUTOSAR CONFIDENTIAL —

<span id="page-62-0"></span>byte pattern. This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [ComTxIPdu](#page-59-0)

**Type** EcucIntegerParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

63 of 65

**Range** 0 .. 255

**Scope / Dependency** scope: local

<span id="page-63-0"></span>**C History of Constraints and Specification Items**

**R4.2.1**

**R4.2.2**

[\[SWS\\_ComXf\\_00032\]](#page-8-0)

[\[SWS\\_ComXf\\_00028\]](#page-18-2)

**R4.3.0**

[\[SWS\\_ComXf\\_00011\]](#page-22-3)

64 of 65

none

<span id="page-63-3"></span>**C.2.1 Added Traceables in 4.2.2**

<span id="page-63-4"></span>**C.2.2 Changed Traceables in 4.2.2**

<span id="page-63-5"></span>**C.2.3 Deleted Traceables in 4.2.2**

<span id="page-63-7"></span>**C.3.1 Added Traceables in 4.3.0**

<span id="page-63-8"></span>**C.3.2 Changed Traceables in 4.3.0**

Initial document release.

<span id="page-63-1"></span>**C.1 Constraint History of this Document according to AUTOSAR**

<span id="page-63-2"></span>**C.2 Constraint History of this Document according to AUTOSAR**

<span id="page-63-6"></span>**C.3 Constraint History of this Document according to AUTOSAR**

[\[SWS\\_ComXf\\_00001\]](#page-9-5) [\[SWS\\_ComXf\\_00004\]](#page-15-2) [\[SWS\\_ComXf\\_00006\]](#page-20-6) [\[SWS\\_ComXf\\_00007\]](#page-20-7) [\[SWS\\_ComXf\\_00008\]](#page-21-0) [\[SWS\\_ComXf\\_00010\]](#page-22-2)

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

[\[SWS\\_ComXf\\_00033\]](#page-26-3) [\[SWS\\_ComXf\\_00034\]](#page-26-4) [\[SWS\\_ComXf\\_00035\]](#page-22-0)

<span id="page-64-1"></span>**C.4 Constraint History of this Document according to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 662: AUTOSAR\_SWS\_COMBasedTransformer

<span id="page-64-0"></span>**C.3.3 Deleted Traceables in 4.3.0**

<span id="page-64-2"></span>**C.4.1 Added Traceables in 4.3.1**

<span id="page-64-3"></span>**C.4.2 Changed Traceables in 4.3.1**

<span id="page-64-4"></span>**C.4.3 Deleted Traceables in 4.3.1**

[\[SWS\\_ComXf\\_00007\]](#page-20-7) [\[SWS\\_ComXf\\_00023\]](#page-8-8)

**R4.3.1**

[\[SWS\\_ComXf\\_00036\]](#page-16-3)

none

none

65 of 65