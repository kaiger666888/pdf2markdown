Incorporated usage of

outgoing messages Added Client-Server

Final to published

RS\_E2E

2 and 22

interfaces.

CHECK:TRUE.

Various minor fixes

Editorial changes

P22

Communication support

list optional parameters.

E2E\_PxxForward methods to replicate detected E2E-Errors on

Updated Tracing from SRS\_E2E to

Changed Document Status from

Fix routine prototypes to correctly

correction applicable configuration

Corrected reentrancy of E2EXf

 Clarification of behavior and return value for DISABLE-END-TO-END-

Added support for Profiles P7, P11,

Various minor improvements

parameter for datalength for profiles

**Document Title** Specification of Module E2E

Transformer

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 650

1 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**Document Change History**

Initial release

**Date Release Changed by Change Description**

Release Management

2014-10-31 4.2.1 AUTOSAR

2 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

3 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module E2E Transformer.

elements, one data element is not made of several I-signals):

I-signal (i.e. receiver fan-out).

5. On receiver side, one I-signal checked:

results of E2E check).

the configuration of specific data element (I-signal).

Transformer does not need to know the E2E internals.

following scenarios are supported:

result,

with one E2E-protection

General.

communication.

signal.

This specification specifies the functionality, API and the configuration of the

E2E Transformer belongs to the class "Safety", according to SRS Transformer

The E2E transformer ensures a correct communication of I-signals through QM communication stack. The communication stack is considered as "black channel"

There is a one-to-one relationship between a data element and I-signal, in the sense that there is no data splitting/merging (i.e. one I-signal is NOT made of several data

1. On the sender side, one data element maps to exactly one-to-one to an I-

2. On the receiver side, one-or-more data elements represent the entire received

3. On sender side, one data element serialized to one I-signal, and protected

4. One or more I-signals placed in one I-PDU, where each I-signal has a different

b. Several times, with the same settings, but by independent functions

c. Several times: with partially different settings (e.g. same DataID, but different counter tolerances), by different functions, resulting with separate data elements each having possibly different E2E-check

d. Several times: with and without E2E-check enabled (e.g. if one receiver is safety-related, and another one is QM and it does not need the

E2E protection. Some I-signals may have no E2E protection at all.

a. Once: resulting with one data element (i.e. no fan-out)

(e.g. by ASIL-independent receiver SW-Cs),

There is a fan-out I-signal to one-or-more data elements on receiver side. The

5 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

The E2E Transformer is responsible for the invocation of the E2E Library based on

The E2E Transformer instantiates the E2E configuration and E2E state data structures, based on its configuration. All E2E profiles may be used to protect data.

The E2E Transformerencapsulates the complexity of configuring and handling of the E2E and it offers a standard Transformer interface. Thanks to this, the caller of E2E

The E2E Transformer is invoked by RTE, and the RTE invocation is a result of

invocation of RTE API (read, write, send, receive) by software components.

6 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

See AUTOSAR glossary.

7 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_E2ELibrary.pdf

[5] AUTOSAR Specification of RTE AUTOSAR\_SWS\_RTE.pdf

[6] AUTOSAR Requirements on E2E

[8] Specification of ECU Configuration

AUTOSAR\_TR\_Glossary.pdf

<span id="page-7-6"></span>[11] SoftwareComponent Template

<span id="page-7-2"></span>**3.2 Related standards and norms**

<span id="page-7-3"></span>[9] General Specification of Transformers

AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_ASWS\_TransformerGeneral.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_RS\_E2E.pdf

<span id="page-7-5"></span>[7] System Template

[10] AUTOSAR Glossary

[12] ISO 26262:2011 [www.iso.org](http://www.iso.org/)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

[4] AUTOSAR Specification of SW-C End-to-End Communication Protection Library

<span id="page-7-1"></span>**3.1 Input documents**

8 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

AUTOSAR provides a General Specification on Transformers (ASWS Transformer

Thus, the specification ASWS Transformer Gener[al\[9\]](#page-7-3) shall be considered as

<span id="page-8-0"></span>**3.3 Related specification**

General[\)\[9\],](#page-7-3) which is also valid for E2E Transformer.

additional and required specification for E2E Transformer.

9 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

exchanged over COM stack),

The current solution for E2E communication protection is based on some use case constraints. Possibly, they will be reduced or they will be removed in future document

1. For sender/receiver communication only cyclic communication of/between

2. Only inter-ECU communication is considered (communication that is

3. Only non-blocking characteristics of queued sender-receiver communication is considered (blocking characteristic for queued communication is not

4. NoNewData checks are only supported for polling-based Client-Server

5. E2E Profiles 1 and 2 do not support Client-Server Communication at all.

Please note that these constraints do not necessarily limit the use of the E2E

Cyclic invocation is needed because the E2E\_Check is responsible (among others) to detect losses and delays, so in case of loss or delay, the E2E\_Check is not invoked, resulting with potentially lost error detection. The cyclic invocation of E2E Transformer is ensured by cyclic invocation of corresponding RTE functions by

Software Components is considered (no event-based),

Communication and Sender-Receiver Communication.

The E2E Transformer is applicable for safety-related communication.

Transformer to use cases meeting these constraints.

1. Error reporting to DEM not yet specified.

Further, the following limitations are known:

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

supported)

Software Components.

versions:

10 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

**5.1 Supported configuration variants**

variants:

1. Link-time

2. Post-build-selectable.

<span id="page-10-1"></span>passing the configuration and state as function parameters.

in different files (with suffix LCfg vs. PBCfg, see below).

The E2E Transformer depends on E2E Library. E2E Library provides data types and virtual (i.e. stateless) functions. E2E Transformer executes the E2E Library routines

This document – SWS E2E Transformer – specifies the details of two configuration

Both are quite similar and use same kind of data structures. In link-time, structures are instantiated only once, while in post-build-selectable they can be instantiated more than once (with different values). Moreover, the configuration structures reside

There are currently no explicit Pre-compile time configuration settings apart from the

settings specified in BSW General [\[3\]](#page-7-4) and ASWS TransformerGenera[l\[9\].](#page-7-3)

11 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

SWS\_E2EXf\_00158, SWS\_E2EXf\_00159

SWS\_E2EXf\_00166, SWS\_E2EXf\_00167

SWS\_E2EXf\_00009, SWS\_E2EXf\_00011, SWS\_E2EXf\_00018, SWS\_E2EXf\_00020, SWS\_E2EXf\_00021, SWS\_E2EXf\_00023, SWS\_E2EXf\_00024, SWS\_E2EXf\_00025, SWS\_E2EXf\_00027, SWS\_E2EXf\_00028, SWS\_E2EXf\_00029, SWS\_E2EXf\_00030, SWS\_E2EXf\_00032, SWS\_E2EXf\_00034, SWS\_E2EXf\_00035, SWS\_E2EXf\_00036, SWS\_E2EXf\_00037, SWS\_E2EXf\_00048, SWS\_E2EXf\_00087, SWS\_E2EXf\_00088, SWS\_E2EXf\_00089, SWS\_E2EXf\_00090, SWS\_E2EXf\_00096, SWS\_E2EXf\_00097, SWS\_E2EXf\_00102, SWS\_E2EXf\_00103, SWS\_E2EXf\_00104, SWS\_E2EXf\_00105, SWS\_E2EXf\_00106, SWS\_E2EXf\_00107, SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00111, SWS\_E2EXf\_00112, SWS\_E2EXf\_00113, SWS\_E2EXf\_00114, SWS\_E2EXf\_00115, SWS\_E2EXf\_00116, SWS\_E2EXf\_00118, SWS\_E2EXf\_00119, SWS\_E2EXf\_00120, SWS\_E2EXf\_00122, SWS\_E2EXf\_00123, SWS\_E2EXf\_00124, SWS\_E2EXf\_00125, SWS\_E2EXf\_00126, SWS\_E2EXf\_00130, SWS\_E2EXf\_00132, SWS\_E2EXf\_00133, SWS\_E2EXf\_00134, SWS\_E2EXf\_00137, SWS\_E2EXf\_00138, SWS\_E2EXf\_00139, SWS\_E2EXf\_00140, SWS\_E2EXf\_00141, SWS\_E2EXf\_00142, SWS\_E2EXf\_00144, SWS\_E2EXf\_00145, SWS\_E2EXf\_00146, SWS\_E2EXf\_00148, SWS\_E2EXf\_00149, SWS\_E2EXf\_00150, SWS\_E2EXf\_00151, SWS\_E2EXf\_00152, SWS\_E2EXf\_00153, SWS\_E2EXf\_00154, SWS\_E2EXf\_00155, SWS\_E2EXf\_00161, SWS\_E2EXf\_00162, SWS\_E2EXf\_00163, SWS\_E2EXf\_00164, SWS\_E2EXf\_00165,

<span id="page-11-0"></span>**6 Requirements traceability**

RS\_E2E\_08528 E2E protocol shall

RS\_E2E\_08538 An E2E transformer

SRS\_BSW\_00159 All modules of the

AUTOSAR Basic Software shall support a tool based

configuration

profiles

provide different E2E

shall be provided

**Requirement Description Satisfied by**

12 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

SWS\_E2EXf\_00156

E2E transformer is responsible for protecting safety-related data elements. It is invoked by RTE. On the sender side, E2E transformer E2E-protects the data. On the receiver side, E2E transformer E2E-checks the data, providing the result of the E2E-

If a receiving SWC doesn't read the transformer return codes, it is fully transparent to

All algorithms are provided by E2E Library (protect, check, state machine). E2E

E2E transformer is generated to a high extent, where both configuration data

The E2E Transformer has no module specific ECU configuration because its whole configuration is based on the E2ETransformationDescription, the E2ETransformationISignalProps and the E2ETransformationComSpecProps. Thus

The configuration input can be found in TPS SystemTemplate [\(\[7\]\)](#page-7-5) and TPS

**[SWS\_E2EXf\_00161]**⌈ The E2E transformer defined in this document shall be used

3. and the attribute transformerClass of the TransformationTechnology is set to

the generic ECU configuration of the ASWS Transformer Genera[l\[9\]i](#page-7-3)s sufficient.

1. the attribute protocol of the TransformationTechnology is set to E2E 2. and the attribute version of the TransformationTechnology is set to 1.0.0

Currently, the following inter-ECU communication functions are supported:

<span id="page-12-2"></span>**7.2 Naming for functions and data to be protected by E2E**

General [\[9\]](#page-7-3) and defines an unique ID for each transformer function.

the communicating SWCs whether the data are E2E protected on the bus or not.

transformer invokes E2 Library providing the configuration and state.

<span id="page-12-0"></span>**7 Functional specification**

structures and functions are generated.

SoftwareComponentTemplate [\(\[11\]\)](#page-7-6).

safety⌋ (RS\_E2E\_08538)

<span id="page-12-1"></span>**7.1 Supported RTE functions**

1. Rte\_Write/Rte\_Read 2. Rte\_IWrite/Rte\_IRead 3. Rte\_Send/Rte\_Receive 4. Rte\_Call/Rte\_Result

as a transformer if

follows.

checks through RTE to SW-C.

13 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

The pattern *<transformerId>* is defined in [SWS\_Xfrm\_00062] of ASWS Transformer

E2E Transformer functions and structures get the suffix <transformerId>, defined as

This name pattern is also used in the names of the E2E transformer's C-APIs and

therefore used in the BswModuleEntrys which represent the C-APIs.

This configuration builds the three stages of transformer configuration:

defines the E2E configuration profiles, valid for several ISignals

defines the configuration options valid for a specific referenced ISignal

defines the override configuration options valid for the port to which the

It is possible that there are several software components receiving independently data elements that are created (deserialized) from the same I-PDU. The following

1. Some software components have adjusted/special configuration values,

this, attributes of EndToEndTransformationComSpecProps is used.

related to the tolerances of the E2E state machine, e.g. bigger tolerances. For

2. Some QM software components may not need to E2E-check the data, so the

EndToEndTransformationComSpecProps.disableEndToEndCheck is used.

EndToEndTransformationComSpecProps shall have precedence over the options in

Configuration options in EndToEndTransformationComSpecProps override the

EndToEndTransformationComSpecProps.disableEndToEndCheck is set for a given *<transformerId>*, then E2E Transformer shall skip the invocation of the E2E Library –

To support multiple post-build-selectable variants, each configuration has a variant

**[SWS\_E2EXf\_00090]**⌈ In case of post-build-selectable configuration, the variants shall be named according to the configuration attribute

it shall only perform buffer processing (e.g. copying from inputBuffer to buffer).

**EndToEndTransformationDescription**

**EndToEndTransformationISignalProps**

E2E check can be skipped. For this,

**[SWS\_E2EXf\_00134]**⌈ The configuration options in

EndToEndTransformationISignalProps.⌋ (RS\_E2E\_08538)

configuration options in EndToEndTransformationDescription and

EndToEndTransformationDescription and

EndToEndTransformationISignalProps.

**[SWS\_E2EXf\_00154]**⌈ If configuration option

Return value shall be E\_OK.⌋ (RS\_E2E\_08538)

PredefinedVariant.shortName. This means:

<v> = PredefinedVariant.shortName.⌋ (RS\_E2E\_08538)

ReceiverComSpec belongs

cases are possible:

That means:

identifier.

**EndToEndTransformationComSpecProps**

14 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00089]**⌈ In case of link-time configuration, there is just one variant,

Note that all variants that are based on the same TransformationTechnology use the

This also means that all transformers with the same <transformerId> use the same

The functions and state-structures are independent on variants <v> - they depend only on the specific instance of the E2E transformer and therefore on the<transformerId>, whereas config-structures depends on instance

Based on the E2E Transformer configuration (described in SystemTemplate [\[7\],](#page-7-5) SoftwareComponentTemplate [\[11\]\)](#page-7-6) and the generated ECU configuration ( described in ASWS Transformer General [\[9\]\)](#page-7-3), the corresponding C structures are generated as

**[SWS\_E2EXf\_00011]**⌈ The E2E Transformer shall generate the following data

**[SWS\_E2EXf\_00125]**⌈ The E2E Transformer shall derive the required number of independent state data resources of types E2E\_PXXProtectStateType, E2E\_PXXCheckStateType, and E2E\_SMCheckStateType to perform E2E Protection within the E2E Transformer module from the number of E2E-protected data uniquely

this means:

E2E profile.

described below.

from:

<v>= emtpy (NULL string).⌋ (RS\_E2E\_08538)

All variants have the same E2E-protected data elements.

<span id="page-14-0"></span>(<transformerId>) and configuration variant(<v>).

**7.3.1 Overall config and state of E2E Transformer**

**7.3.2 Config and state of each E2E-protected data**

structure, to store the configuration of E2E Transformer module:

E2EXf\_ConfigStruct\_<v>(of type E2EXf\_ConfigType)⌋ (RS\_E2E\_08538)

identified with <transformerId>, protected by profile XX.⌋ (RS\_E2E\_08538)

**7.3 Generated structure types**

same E2E profile (e.g. P04).

15 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00126]**⌈ The E2E Transformer shall derive the required number of independent statically initialized configuration objects of types E2E\_PXXConfigType and E2E\_SMConfigType to perform E2E Protection within the E2E Transformer,

1. the number of E2E-protected data uniquely identified with <transformerId>,

2. the number of configuration variants (post-build selectable

2. EndToEndTransformationISignalProps: definition of a specific protection for a

3. EndToEndTransformationComSpecProps: override of some settings defining

DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

EndToEndTransformationDescription.dataIDMode == all16Bit

EndToEndTransformationDescription.dataIDMode == lower8Bit

EndToEndTransformationDescription.dataIDMode == nibble

EndToEndTransformationComSpecProps.maxNoNewOrRepeatedData or

 SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or EndToEndTransformationDescription**.**syncCounterInit.⌋ (RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter-1 or

EndToEndTransformationDescription.maxNoNewOrRepeatedData

 DataIDList= EndToEndTransformationISignalProps.dataID (array) DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationDescription.maxDeltaCounter-1

**[SWS\_E2EXf\_00118]**⌈ The generated configuration object of type E2E\_P02ConfigType shall be initialized according to the following:

Offset = EndToEndTransformationDescription.offset

EndToEndTransformationDescription.dataIDMode == alternating8Bit

Configuration is statically initialized based on the following metamodel classes: 1. EndToEndTransformationDescription: definition of E2E variants

protected by profile XX, and

only).⌋ (RS\_E2E\_08538)

**7.4.1 Static initialization of config**

DataIDMode shall be set to

MaxDeltaCounterInit =

MaxNoNewOrRepeatedData =

o E2E\_P01\_DATAID\_BOTH if

o E2E\_P01\_DATAID\_ALT if

o E2E\_P01\_DATAID\_LOW if

o E2E\_P01\_DATAID\_NIBBLE if

given ISignal (e.g. length, DataID)

the check tolerances, with respect to E2E variants.

**[SWS\_E2EXf\_00048]**⌈ The generated configuration object of type E2E\_P01ConfigType shall be initialized according to the following:

DataID = EndToEndTransformationISignalProps.dataID

 DataLength = EndToEndTransformationISignalProps.dataLength CounterOffset = EndToEndTransformationDescription.counterOffset

CRCOffset = EndToEndTransformationDescription.crcOffset

<span id="page-15-0"></span>**7.4 Static initialization**

16 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

MaxDeltaCounterInit =

MaxDeltaCounter =

MaxDeltaCounter =

MaxDeltaCounter =

mapping):

mapping):

mapping):

mapping):

MaxNoNewOrRepeatedData =

EndToEndTransformationComSpecProps.maxDeltaCounter-1 or

EndToEndTransformationDescription.maxNoNewOrRepeatedData

E2E\_P04ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋ (RS\_E2E\_08538)

EndToEndTransformationDescription.maxDeltaCounter⌋ (RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P05ConfigType shall be initialized according to the following (one-to-one

DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P06ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P07ConfigType shall be initialized according to the following (one-to-one

EndToEndTransformationComSpecProps.maxNoNewOrRepeatedData or

 SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or EndToEndTransformationDescription**.** syncCounterInit.⌋ (RS\_E2E\_08538)

EndToEndTransformationDescription.maxDeltaCounter-1

**[SWS\_E2EXf\_00087]**⌈ The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00119]**⌈ The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00120]**⌈ The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00163]**⌈ The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

17 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

EndToEndTransformationDescription.maxDeltaCounter⌋ (RS\_E2E\_08538)

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋ (RS\_E2E\_08538)

DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

EndToEndTransformationDescription.dataIDMode == all16Bit

EndToEndTransformationDescription.dataIDMode == nibble

EndToEndTransformationDescription.maxDeltaCounter⌋ (RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P11ConfigType shall be initialized according to the following (one-to-one

 DataLength = EndToEndTransformationISignalProps.dataLength CounterOffset = EndToEndTransformationDescription.counterOffset

EndToEndTransformationComSpecProps.maxDeltaCounter or

 DataIDList = EndToEndTransformationISignalProps.dataID (array) DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_SMConfigType,shall be initialized according to the following (one-to-one

EndToEndTransformationComSpecProps.maxErrorStateInit or

WindowSize = EndToEndTransformationComSpecProps.windowSize or

MinOkStateInit = EndToEndTransformationComSpecProps.minOkStateInit or

EndToEndTransformationDescription.maxDeltaCounter

**[SWS\_E2EXf\_00164]**⌈ The generated configuration object of type E2E\_P22ConfigType shall be initialized according to the following:

Offset = EndToEndTransformationDescription.offset

**[SWS\_E2EXf\_00088]**⌈ The generated config structure of type

EndToEndTransformationDescription.windowSize

EndToEndTransformationDescription.minOkStateInit

EndToEndTransformationDescription.maxErrorStateInit

CRCOffset = EndToEndTransformationDescription.crcOffset

Offset = EndToEndTransformationDescription.offset

**[SWS\_E2EXf\_00162]**⌈ The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

MaxDeltaCounter =

DataIDMode shall be set to

MaxDeltaCounter =

MaxDeltaCounter =

MaxErrorStateInit =

⌋ (RS\_E2E\_08538)

mapping):

o E2E\_P11\_DATAID\_BOTH if

o E2E\_P11\_DATAID\_NIBBLE if

mapping):

18 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

MinOkStateValid = EndToEndTransformationComSpecProps.minOkStateValid

or EndToEndTransformationDescription.minOkStateValid

EndToEndTransformationDescription.maxErrorStateValid

EndToEndTransformationDescription.minOkStateInvalid

initialized to reference E2EXf\_ConfigStruct\_0.⌋ (RS\_E2E\_08538)

**7.5 Runtime initialization by E2EXf\_Init() function**

**7.5.1 Runtime selection of configuration (post-build variant only)**

EndToEndTransformationComSpecProps.maxErrorStateValid or

EndToEndTransformationComSpecProps.minOkStateInvalid or

EndToEndTransformationComSpecProps.maxErrorStateInvalid or

EndToEndTransformationDescription.maxErrorStateInvalid⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00096]**⌈ The configuration object E2EXf\_ConfigStruct\_<v> (see SWS\_E2EXf\_00011) shall be initialized to contain or to reference the config structures that were instantiated in above requirements of this

**[SWS\_E2EXf\_00097]**⌈ In link-time variant, the E2EXf\_Config pointer shall be

For post-build-selectable variant, the above code snippets are similar, but the

initialization is done for every variant. Moreover, E2EXf\_Config is set to NULL.

Contrary to config structures, state structures do not depend on variants (<v>).

**[SWS\_E2EXf\_00023]**⌈ In all E2E Transformer variants, the generated state objects may be left uninitialized (i.e. without providing explicit initialization

MaxErrorStateValid =

MinOkStateInvalid =

MaxErrorStateInvalid =

section.⌋ (RS\_E2E\_08538)

**7.4.2 Static Initialization of state**

<span id="page-18-0"></span>values).⌋ (RS\_E2E\_08538)

19 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00024]**⌈ In post-build-selectable variant, E2EXf\_Init() shall check that Config pointer (received as function parameter) points to one of the configuration variants E2EXf\_ConfigStruct\_<v>.If it is equal, then E2EXf\_Init() shall select the

passed configuration variant, and it shall set the module initialization state to TRUE

**[SWS\_E2EXf\_00021]**⌈ The E2EXf\_Init() function shall initialize all external state data resources managed by E2E transformer (see SWS\_E2EXf\_00125) as follows:

calling corresponding E2E\_PXXProtectInit() methods,

calling corresponding E2E\_PXXCheckInit() methods,

data resources of E2E transformer.⌋ (RS\_E2E\_08528)

- Initialization of state data resources of type E2E\_PXXProtectStateType by

- Initialization of state data resources of type E2E\_PXXCheckStateType by

- Initialization of state data resources of type E2E\_SMCheckStateType by calling corresponding E2E\_SMCheckInit() methods.⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00158]**⌈ The E2EXf\_Init() function shall initialize all internal state

**[SWS\_E2EXf\_00159]**⌈ In case of post-build configuration, E2EXf\_Init() function shall

**[SWS\_E2EXf\_00130]**⌈ The E2E Transformer shall maintain a boolean information (Initialization state) that is only set to TRUE, if the module has been successfully initialized via a call to E2EXf\_Init(). Otherwise, it is set to FALSE. ⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00132]**⌈ In case of deinitialization (invocation of E2EXf\_DeInit()), the

**[SWS\_E2EXf\_00133]**⌈ If the E2E Transformer has not been correctly initialized (which means that E2EXf\_Init() was not successfully called before), then all generated E2E Transformer APIs shall immediately return

store the information about the selected configuration.⌋ (RS\_E2E\_08528)

<span id="page-19-0"></span>module initialization state shall be set to FALSE.⌋ (RS\_E2E\_08538)

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

**7.6.1 In-place processing and out-of-place processing**

according to SWS\_E2EXf\_00130.⌋ (RS\_E2E\_08538)

**7.5.2 Runtime initialization of State**

**7.6 Normal operation**

20 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

E2E Transformer functions work using in-place processing or out-of-place

In-place means that one buffer is used by a transformer both as input and as output. In-place processing has a performance advantage (less copying, less buffers).Out-of-

processing. This is configured by binary setting BufferProperties.inPlace.

place means that there is one input buffer and a separate output buffer.

(inputBuffer == NULL) || (inputBuffer != NULL && inputBufferLength < EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[SWS\_E2EXf\_00106] 1.

**7.6.2 E2EXf\_<transformerId>(protect-function)**

[ForwardStatus])

bufferLength == NULL

[SWS\_E2EXf\_00102] 1.

(buffer == NULL) || (buffer != NULL && inputBufferLength < EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[SWS\_E2EXf\_00102] 2.

[TRUE]

[TRUE]

prot\_ret = E2E\_PXXForward () (::)

[SWS\_E2EXf\_00167]

E2EXf\_<transformerId> (buffer, bufferLength, [inputBuffer], inputBufferLength,

InPlace == TRUE

[FALSE]

[FALSE]

bufferLength == NULL

buffer == NULL

[FALSE]

[FALSE]

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

> Copy buffer / Header according to upperHeaderBitsToShift and headerLength

\*bufferLength = inputBufferLength + BufferProperties.headerLength/8u

Do special handling if Client-Server response

WriteVariable

[FALSE]

[FALSE]

DataTransformationStatusForwarding == transformerStatusForwarding

[TRUE]

[FALSE]

WriteVariable

[TRUE]

21 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

return ret

ret = E2E\_E\_OK WriteVariable

[TRUE]

prot\_ret == E2E\_E\_OK

[FALSE]

prot\_ret = E2E\_PXXProtect () (::)

[SWS\_E2EXf\_00106] 3.

[TRUE]

[TRUE]

[TRUE]

[SWS\_E2EXf\_00106] 2.

[SWS\_E2EXf\_00108], [SWS\_E2EXf\_00109], [SWS\_E2EXf\_00115]

[SWS\_E2EXf\_00111]

[SWS\_E2EXf\_00165] [SWS\_E2EXf\_00166]

[SWS\_E2EXf\_00107]

[SWS\_E2EXf\_00018]

**Figure 7-1: E2EXf\_<transformerId>function overview**

Figure above provides an activity diagram of the functionality provided by the API

**[SWS\_E2EXf\_00020]**⌈ The function E2EXf\_<transformerId> shall be generated for

**[SWS\_E2EXf\_00102]**⌈ In-place E2EXf\_<transformerId> shall perform the following

If any of above conditions is TRUE, then the function shall return

**[SWS\_E2EXf\_00106]**⌈ Out-of-place E2EXf\_<transformerId> shall perform the

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

following three precondition checks, without continuing further processing:

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

If any of above conditions is TRUE, then the function shall return

Note that the function E2EXf\_<transformerId>can be realized by a plain function or a macro (implementation-specific). The functions E2EXf\_<transformerId> may call

(EndToEndTransformationDescription.upperHeaderBitsToShift > 0), in-place E2EXf\_<transformerId> shall copy the amount upper HeaderBitsToShiftbits, in parameter buffer, with starting offset of BufferProperties.headerLength, in direction

left by "distance" of BufferProperties.headerLength.⌋ (RS\_E2E\_08538)

function E2EXf\_<transformerId>.

1. (buffer == NULL)

2. bufferLength == NULL.

1. (inputBuffer == NULL)

2. bufferLength == NULL

some internal common functions.

3. buffer == NULL

**[SWS\_E2EXf\_00108]**⌈ If

||

||

each E2E-protected data element. ⌋ (RS\_E2E\_08538)

(buffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

(inputBuffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

two precondition checks, without continuing further processing:

22 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

23 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

[Figure 7-2](#page-22-0) illustrates the buffer handling done by API function

*BufferLength = inputBufferLength <sup>+</sup>*<BufferProperties.headerLength>/8 **[SWS\_E2EXf\_00111]**

Header Payload

*inputBufferLength*

E2E-Transformer gets a pointer to a buffer with <BufferProperties.headerLength> leading bits:

<EndToEndTransformationDescription.upperHeaderBitsToShift> bits

unused Header Payload

Header Payload

E2E-Transformer copies header to front **[SWS\_E2EXf\_00108]**:

Header E2E Header Payload

(EndToEndTransformationDescription.upperHeaderBitsToShift > 0), out-of-place E2EXf\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer (i.e. starting with offset upperHeaderBitsToShift) to parameter buffer starting with the destination offset of (upperHeaderBitsToShift+ BufferProperties.headerLength).⌋ (RS\_E2E\_08538)

(EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_<transformerId> shall copy inputBuffer to buffer starting with the destination

offset of BufferProperties.headerLength.⌋ (RS\_E2E\_08538)

<span id="page-22-0"></span>**Figure 7-2: Buffer handling of E2EXf\_<transformerId>**

E2EXf\_<transformerId>for In-Place.

Previous transformer´s output:

<BufferProperties.headerLength> bits

**[SWS\_E2EXf\_00109]**⌈ If

**[SWS\_E2EXf\_00115]**⌈ If

24 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00155]**⌈ If (((PXX = 01 &&dataIDMode != nibble) || (PXX == 02) || (PXX = 11 &&dataIDMode != nibble) || (PXX == 22)) && BufferProperties.headerLength == 16 [bits]), the function E2EXf\_<transformerId>() shall, before calling E2E\_PXXProtect() or E2E\_PXXForward(), set 0xF in buffer at

[Figure 7-3i](#page-23-0)llustrates the buffer handling done by API function

Header Payload

E2E-Transformer gets a pointer to an empty buffer of size <BufferProperties.headerLength>/8 +

<BufferProperties.headerLength>/8 + *inputBufferLength* bytes

*BufferLength = inputBufferLength <sup>+</sup>*<BufferProperties.headerLength>/8 **[SWS\_E2EXf\_00111]**

*inputBufferLength*

**[SWS\_E2EXf\_00111]**⌈ E2EXf\_<transformerId> shall set \*bufferLength =

**[SWS\_E2EXf\_00139]**⌈ For PXX = 01 or 02, the function E2EXf\_<transformerId>() shall perform a check of the \*bufferLength (after the computation of \*bufferLength): If (\*bufferLength != config->DataLength/8), then the function shall return immediately E\_SAFETY\_HARD\_RUNTIMEERROR, i.e. without calling an E2E Library

In case Some/IP based transformer is used, the E2E header of profile 1, 2, 11 and 22 are extended to 2 bytes. The extension is done by filling up unused nibble (4 bits) with 0xF. E2E header, when used with Some/IP, is always a consecutive block of bits, so the empty position is always the same: it is the high nibble of the byte after

inputBufferLength + BufferProperties.headerLength/8.⌋ (RS\_E2E\_08538)

<span id="page-23-0"></span>**Figure 7-3: E2EXf\_<transformerId> header shift Out-of-place**

<BufferProterties.headerLength> bits

<EndToEndTransformationDescription.upperHeaderBitsToShift> bits

Header Payload

E2E-Transformer copies header to front, payload to back **[SWS\_E2EXf\_00109]** :

Header E2E Header Payload

E2EXf\_<transformerId>for Out-of-place.

function.⌋ (RS\_E2E\_08538)

*inputBufferLength* bytes:

Previous transformer´s output:

the CRC byte:

the bit offset (EndToEndTransformationDescription.crcOffset+12 for profiles P01 and P11 and EndToEndTransformationDescription.offset+12 for profiles P02 and P22).⌋

**[SWS\_E2EXf\_00165]**⌈ If E2E-Transformer is used in a Client-Server Communication and Profile is P02 or P22 the sequence counter used for protecting the response

**[SWS\_E2EXf\_00166]**⌈ If E2E-Transformer is used in a Client-Server Communication and Profile is P01, P04, P05, P06, P07 or P11 the sequence counter for protecting

**Implementation Hint:** Access E2E\_PXXCheckStateType\* State, of the corresponding E2EXf\_Inv inside the E2EXf call to get the last received counter for this Client-Server-Communication, this only works under the assumption connected

**[SWS\_E2EXf\_00107]**⌈ If DataTransformationStatusForwarding is set to noTransformerStatusForwarding, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P11 and P22) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00167] {DRAFT}** ⌈ If DataTransformationStatusForwarding is set to transformerStatusForwarding, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(), passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P11 and P22) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_E2EXf\_00111. In addition the parameter ForwardStatus shall be passed to the E2E\_PXXForward() function, which is provided by the RTE. This parameter is associated with the optional IN parameter forwardStatus from Rte\_Write (SWS\_Rte\_01071), Rte\_Send (SWS\_Rte\_01072), Rte\_IWrite (SWS\_Rte\_03744) and Rte\_IWriteRef (SWS\_Rte\_05509)

shall be set to receivedCounter-1. ⌋ (RS\_E2E\_08538)

the response shall be set to receivedCounter. ⌋ (RS\_E2E\_08538)

Request-Response of a Client-Server-Call are handled synchronously.

(RS\_E2E\_08538)

⌋ (RS\_E2E\_08538)

Software Component Template [11].

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

25 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

The parameter DataTransformationStatusForwarding is set as defined in the

**[SWS\_E2EXf\_00018]**⌈ In case E2E\_PXXProtect() or E2E\_PXXForward() returns E2E\_E\_OK, then E2EXf\_<transformerId> shall return E\_OK, otherwise E2EXf\_<transformerId> shall return

[SWS\_E2EXf\_00103] 3.

[SWS\_E2EXf\_00103] 2.

[SWS\_E2EXf\_00103] 1.

(inputBuffer == NULL && inputBufferLength != 0) || (inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

> [SWS\_E2EXf\_00124] 2., [SWS\_E2EXf\_00104]

[SWS\_E2EXf\_00142] 1

[SWS\_E2EXf\_00029]

[SWS\_E2EXf\_00165] [SWS\_E2EXf\_00166]

[SWS\_E2EXf\_00027]

[SWS\_E2EXf\_00112], [SWS\_E2EXf\_00113], [SWS\_E2EXf\_00116]

[SWS\_E2EXf\_00114]

[SWS\_E2EXf\_00124] 1.

[SWS\_E2EXf\_00154]

**7.6.3 E2EXf\_Inv\_<transformerId>(check-function)**

bufferLength == NULL

disableEndToEndCheck

(buffer == NULL && inputBufferLength != 0) || (buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[SWS\_E2EXf\_00105] 1.

[SWS\_E2EXf\_00105] 2.

E2EXf\_Inv\_<transformerId> (buffer, bufferLength, [inputBuffer], inputBufferLength)

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

InPlace == TRUE

[FALSE]

bufferLength == NULL

buffer == NULL

WriteVariable

[FALSE]

[TRUE]

26 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

Figure above provides an activity diagram of the functionality provided by the API

return ret

Copy buffer / Header according to upperHeaderBitsToShift and headerLength

checkStatus = E2E\_PXXMapStatusToSM (checkret, Status) (::)

Do special handling, if Client-Server request

ret = E2E\_SMCheck (SMCheckConfig, SMCheckState, checkStatus) (::)

checkret = E2E\_PXXCheck () (::)

Do some special treatment for P01 and P02 if forceConstantMaxDeltaCounter is TRUE

Do some special treatment for P01 and P02 in case of no new data available

[FALSE]

[FALSE]

[TRUE] [TRUE]

[FALSE]

[FALSE] [FALSE]

\*bufferLength = inputBufferLength - BufferProperties.headerLength/8u

WriteVariable

**Figure 7-4: E2EXf\_Inv\_<transformerId>function overview**

function E2EXf\_Inv\_<transformerId>.

Do special handling, if Client-Server request

[SWS\_E2EXf\_00167]

ret = E\_OK

[TRUE]

[TRUE]

AUTOSAR CP R19-11

[TRUE]

[TRUE]

**[SWS\_E2EXf\_00025]**⌈ The function E2EXf\_Inv\_<transformerId> shall be generated

**[SWS\_E2EXf\_00105]**⌈ In-place E2EXf\_Inv\_<transformerId> shall perform the

(buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

If any of above conditions is TRUE, then the function shall return

**[SWS\_E2EXf\_00103]**⌈ Out-of-place E2EXf\_Inv\_<transformerId> shall perform the

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

following three precondition checks, without continuing further processing:

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

**Condition Return Value Description**

If any of above conditions is TRUE, then the function shall return

Depending on the configuration of the E2EXf regarding buffer operations (in-place and out-of-place), a valid pointer to the output buffer, but the length is too small may result in a soft or hard error, depending on E2EXf configuration and actual given

E\_SAFETY\_HARD\_RUNTIMEERROR cannot perform

E\_SAFETY\_HARD\_RUNTIMEERROR E2E profile 1 and 2

for each E2E-protected data element (<transformerId>).⌋ (RS\_E2E\_08538)

following two precondition checks, without continuing further processing:

1. (buffer == NULL && inputBufferLength != 0)

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

1. (inputBuffer == NULL && inputBufferLength != 0)

(inputBuffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

BufferProperties.headerLength/8u +

||

||

length:

operation.

data length.

Valid pointer to the output buffer, but too small length to perform buffer

Valid pointer to the output buffer and sufficient length for buffer operation, E2E profile 1 or 2, and buffer length not matching configured

2. bufferLength == NULL.

2. If (bufferLength == NULL)

3. If (buffer == NULL).

27 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

AUTOSAR CP R19-11

header copy operation, leaving buffer with invalid data according to configuration. Hard runtime error must

are not performing data length checks on their own, and are expected to be used with ComXf with fixed length messages (so this

be returned.

28 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

Concerning pointer to Data: if(inputBuffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

Valid pointer to the output buffer and sufficient length for buffer operation on data, but length too small for E2E profile configuration (all E2E profiles except

E\_SAFETY\_VALID\_ERR, E\_SAFETY\_NODATA\_ERR, E\_SAFETY\_INIT\_ERR, E\_SAFETY\_INVALID\_ERR

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

function E2EXf\_Inv\_<transformerId> shall

be set to TRUE.

- Config, - State, - Data

inputBuffer.⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00167]**⌈ In case of Client/Server-Communication on the server side, if the ret equals to E\_SAFETY\_\*\_ERR, the value shall be overwritten to

The handling of E\_SAFETY\_\*\_ERR errors as hard errors creates a TransformerHardErrorEvent. The intended use of this event, is to inform the SWC, that there was a failed Server-Client Call and possible some Error Handling has to be

Note that the function E2EXf\_Inv\_<transformerId> may be realized by a plain function, inline function or a macro (implementation-specific). The functions

**[SWS\_E2EXf\_00140]**⌈ For PXX = 01 or 02 (i.e. for profile 1 and 2), the out-of-place

**[SWS\_E2EXf\_00123]**⌈ For PXX = 01 or 02 (i.e. for profiles 1 and 2), the out-of-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

- variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with

- variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall

E2EXf\_Inv\_<transformerId> may call some internal common functions.

1. if(inputBuffer == NULL and inputBufferLength == 0), then

<transformerId> shall be set to FALSE 2. else if (inputBufferLength == config->DataLength/8), then

else return E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

1 or 2)

done.

function:

AUTOSAR CP R19-11

scenario is not expected to happen during normal

Depending on the internal state of the E2E state machine, one of the checks returns an E2E-error.

operation).

**[SWS\_E2EXf\_00141]**⌈ For PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place

**[SWS\_E2EXf\_00124]**⌈ For PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

Concerning pointer to Data: if(buffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

**[SWS\_E2EXf\_00142]**⌈ If configuration parameter profileBehavior is PRE\_R4\_2, then for PXX = 01 or 02, E2EXf\_Inv\_<transformerId> () shall set the variable MaxDeltaCounter of the state object to the value of variable MaxDeltaCounterInit of

SWS\_E2EXf\_00123 and SWS\_E2EXf\_00124 either pass the pointer to valid buffer containing the E2E-protected data (in case data is available / is received) or otherwise provide a pointer to a dummy local variable, which is anyway not used by the E2E checks (NewDataAvailable is set to FALSE at the same time). Additionally, the length of the Buffer is checked, which is not done by profiles 1 and 2. It is necessary because the profiles P1 and P2 behave different from the newer profiles 4, 5 and 6. Profile 1 and 2 do not accept a NULL pointer, and they provide a sophisticated dynamic MaxDeltaCounter and re-synchronization mechanism different

However, changes in the legacy profiles are not done to keep full backwardcompatibility with existing implementations. Therefore, the new configuration parameter profileBehavior configures the E2EXf to reset the MaxDeltaCounter after each call of E2E\_PXXCheck(), and the provided recommended configuration values for MaxNoNewOrRepeatedData and SyncCounterInit together with the different behavior of the mapping function E2E\_PXXMapStatusToSM enforce a common

- variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with

- variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall

function E2EXf\_Inv\_<transformerId> shall

be set to TRUE.

⌋ (RS\_E2E\_08538)

- Config, - State, - Data

buffer.⌋ (RS\_E2E\_08538)

- config, - state,

- data length: inputBufferLength

function:

1. If(buffer == NULL and inputBufferLength == 0), then

3. Else return E\_SAFETY\_HARD\_RUNTIMEERROR.

the corresponding configuration object.⌋ (RS\_E2E\_08538)

to the less complex checks provided in the newer profiles.

behavior of all profiles when combined with the E2E state machine.

<transformerId> shall be set to FALSE. 2. Else if (inputBufferLength == config->DataLength/8), then

29 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00104]**⌈ For PXX = 04, 05, 06, 07, 11, 22: the function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

pointer to data:inputBuffer (out-of-place version) or buffer (in-place

**[SWS\_E2EXf\_00029]**⌈ The function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXMapStatusToSM(), passing to that function the return value of E2E\_PXXCheck and the profile's check Status (variable Status of state object of type E2E\_PXXCheckStateType, see [SWS\_E2EXf\_00125]), to obtain the profileindependent check status. For P1/P2 mapping functions, there is an additional call

- if configuration parameter profileBehavior is R4\_2, then E2E\_PXXMapStatusToSM() shall be invoked with the call parameter

- if configuration parameter profileBehavior is PRE\_R4\_2, then E2E\_PXXMapStatusToSM() shall be invoked with call parameter

**[SWS\_E2EXf\_00028]**⌈ The function E2EXf\_Inv\_<transformerId> shall invoke the E2E\_SMCheck() function, passing to that function the configuration object of type E2E\_SMConfigType (see [SWS\_E2EXf\_00126] and [SWS\_E2EXf\_00088])and state object of type E2E\_SMCheckStateType (see [SWS\_E2EXf\_00125]) that are associated with <transformerId>, plus the profile-independent check status that was computed by E2E\_PXXMapStatusToSM() in SWS\_E2EXf\_00029.

 the high nibble of the return of the function E2EXf\_Inv\_<transformerId>shall be set to the low nibble of the state of the state machine (member SMState of object of type E2E\_SMStateType that is associated with <transformerId>, see

 The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type

If E2E\_SMCheck() does not return E2E\_E\_OK, the return value shall be

**[SWS\_E2EXf\_00112]**⌈ If (buffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), in-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits, in parameter buffer, in direction right by "distance" of

**[SWS\_E2EXf\_00113]**⌈ If (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer skipping E2E header (i.e. starting with offset upperHeaderBitsToShift+BufferProperties.headerLength) to parameter buffer starting

**[SWS\_E2EXf\_00027]**⌈ If E2E\_SMCheck() returns E2E\_E\_OK, then:

E\_SAFETY\_SOFT\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

version).⌋ (RS\_E2E\_08538)

parameter profileBehavior:

⌋ (RS\_E2E\_08538)

profileBehavior = 1

[SWS\_E2EXf\_00125]).

E2E\_PCheckStatusType.

BufferProperties.headerLength.⌋ (RS\_E2E\_08538)

profileBehavior = 0⌋ (RS\_E2E\_08538)

30 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

with the destination offset of (upperHeaderBitsToShift).⌋ (RS\_E2E\_08538)

**[SWS\_E2EXf\_00116]**⌈ If (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy inputBuffer starting with the offset of

**[SWS\_E2EXf\_00114]**⌈ If inputBufferLength == 0, then E2EXf\_Inv\_<transformerId> shall set \*bufferLength = 0, otherwise it shall set \*bufferLength = inputBufferLength -

The case where inputBufferLength is > 0 but shorter than header is covered by

**[SWS\_E2EXf\_00148]** ⌈ E2EXf\_DeInit() shall check shall set the module initialization

**[SWS\_E2EXf\_00137]**⌈ The E2E Transformer shall be able to detect the following

*Type of error Related error code Value [hex]*

API service called with invalid pointer E2EXF\_E\_PARAM\_POINTER 0x04

E2EXF\_E\_UNINIT 0x01

E2EXF\_E\_INIT\_FAILED 0x02

E2EXF\_E\_PARAM 0x03

BufferProperties.headerLength, to buffer.⌋ (RS\_E2E\_08538)

BufferProperties.headerLength/8.⌋ (RS\_E2E\_08538)

[SWS\_E2EXf\_00105].

**7.6.4 De-Initialization**

state to FALSE.⌋ (RS\_E2E\_08538)

<span id="page-30-0"></span>**7.7 Error classification**

**7.7.1 Development Errors**

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init or after a call to

Error code if an invalid configuration

service of the Default Error Tracer.⌋ (RS\_E2E\_08538)

API service called with wrong

development errors:

DeInit

set was selected

⌋ (RS\_E2E\_08538)

parameter

31 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00144]**⌈ If the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check if a NULL pointer is passed for the ConfigPtr parameter. In case of an error the remaining function shall not be executed and the function E2EXf\_Init shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError

**[SWS\_E2EXf\_00145]**⌈ If the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function E2EXf\_Init detects an error, then it shall skip the initialization of the E2E Transformer, keep the module internal state as uninitialized and it shall report development error code E2EXF\_E\_INIT\_FAILED to the

**[SWS\_E2EXf\_00146]**⌈ If the configuration parameter XfrmDevErrorDetect is enabled, the function E2EXf\_DeInit shall check if the E2E transformer is initialized. In case of an error, the function E2EXf\_DeInit shall return without any effect and shall report the error to the Default Error Tracer with the error code

**[SWS\_E2EXf\_00149]**⌈ If the XfrmDevErrorDetect switch is enabled, the function E2EXf\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In case of an error the remaining function E2EXf\_GetVersionInfo shall not be executed and the function E2EXf\_GetVersionInfo shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default Error

**[SWS\_E2EXf\_00150]**⌈ If the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_E\_PARAM resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument and the routine shall return the value

**[SWS\_E2EXf\_00151]**⌈ If the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall check if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine shall return the value

**[SWS\_E2EXf\_00152]**⌈ If the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_E\_PARAM resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument and the routine shall

Det\_ReportError service of the Default Error Tracer. ⌋ (RS\_E2E\_08538)

E2EXF\_E\_UNINIT. ⌋ (RS\_E2E\_08538)

E\_SAFETY\_HARD\_RUNTIMEERROR.

E\_SAFETY\_HARD\_RUNTIMEERROR.

Tracer.

⌋ (RS\_E2E\_08538)

⌋ (RS\_E2E\_08538)

⌋ (RS\_E2E\_08538)

32 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

**[SWS\_E2EXf\_00153]**⌈ If the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall check

return the value E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine shall return the value

**[SWS\_E2EXf\_00122]**⌈ The runtime errors detected by the E2EXf\_<transformerId> function shall be reported as return value to the caller (i.e. to

**[SWS\_E2EXf\_00009]**⌈ The runtime errors detected by E2EXf\_Inv\_<transformerId> function and errors in the protected E2E communication shall be reported as return

There are no production errors reported to DEM by E2E Transformer, because the error information is returned synchronously to the caller (RTE), which is then

All Extended Production Errors valid for E2E Transformer are specified in ASWS

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

value to the caller (i.e. to RTE).⌋ (RS\_E2E\_08538)

There are no Transient Faults reported by E2E Transformer.

**7.7.2 Runtime Errors**

RTE).⌋ (RS\_E2E\_08538)

**7.7.3 Transient Faults**

**7.7.4 Production Errors**

Transformer General [\[9\].](#page-7-3)

forwarded to calling software component.

**7.7.5 Extended Production Errors**

33 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-33-0"></span>**8 API specification**

<span id="page-33-1"></span>**8.1 Imported types**

**[SWS\_E2EXf\_00047]**⌈

E2E

In this chapter, all types included from the following modules are listed:

E2E.h E2E\_P01CheckStateType

E2E.h E2E\_P01CheckStatusType

E2E.h E2E\_P01ProtectStateType

E2E.h E2E\_P02CheckStateType

E2E.h E2E\_P02CheckStatusType

E2E.h E2E\_P02ProtectStateType

E2E.h E2E\_P04CheckStateType

E2E.h E2E\_P04CheckStatusType

E2E.h E2E\_P04ProtectStateType

E2E.h E2E\_P05CheckStateType

E2E.h E2E\_P05CheckStatusType

E2E.h E2E\_P05ProtectStateType

E2E.h E2E\_P06CheckStateType

E2E.h E2E\_P06CheckStatusType

E2E.h E2E\_P06ProtectStateType

E2E.h E2E\_P07CheckStateType

E2E.h E2E\_P07CheckStatusType

E2E.h E2E\_P02ConfigType

E2E.h E2E\_P04ConfigType

E2E.h E2E\_P05ConfigType

E2E.h E2E\_P06ConfigType

E2E.h E2E\_P07ConfigType

E2E.h E2E\_P01ConfigType

E2E.h E2E\_P01DataIDMode

*Module Header File Imported Type*

34 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

E2E.h E2E\_P07ProtectStateType

E2E.h E2E\_P11CheckStateType

E2E.h E2E\_P11CheckStatusType

E2E.h E2E\_P11ProtectStateType

E2E.h E2E\_P22CheckStateType

E2E.h E2E\_P22CheckStatusType

E2E.h E2E\_P22ProtectStateType

E2E.h E2E\_PCheckStatusType

E2E.h E2E\_SMCheckStateType

E2E.h E2E\_SMConfigType

E2E.h E2E\_SMStateType

Std\_Types.h Std\_VersionInfoType

<span id="page-34-0"></span>Furthermore, ASWS Transformer General [\[9\]](#page-7-3) defines types which shall be imported.

Std\_Types.h Std\_ReturnType

Std

⌋()

**8.2 Type definitions**

**8.2.1 E2EXf\_ConfigType**

*Name* E2EXf\_ConfigType

implementation specific

implementation-specific.

**[SWS\_E2EXf\_00030]**⌈

*Kind* Structure

*via* E2EXf.h

*Elements*

*Available* 

E2E.h E2E\_P22ConfigType

E2E.h E2E\_P11ConfigType

E2E.h E2E\_P11DataIDMode

35 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

*Type* --

*Comment* --

*Description* Parent container for the configuration of E2E Transformer. The content is

<span id="page-35-0"></span>⌋(RS\_E2E\_08538)

**8.3 Function definitions**

**8.3.1 E2EXf\_<transformerId>**

*Name* E2EXf\_<transformerId>

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

input Buffer

input Buffer Length

buffer

uint8 E2EXf\_<transformerId> (

[const uint8\* inputBuffer], uint32 inputBufferLength

inputBuffer argument).

at position headerLength.

Function performed successfully.

output data could be produced.

*Description* Protects the array/buffer to be transmitted, using the in-place transformation.

Length Used length of the buffer

0x00 (E\_OK):

uint32\* bufferLength,

uint8\* buffer,

**[SWS\_E2EXf\_00032]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* buffer

*Return value* uint8

*(in)*

*[hex]* 0x03

36 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR):

This argument only exists for E2E transformers configured for out-ofplace transformation. It holds the input data for the transformer.

This argument holds the length of the E2E transformer's input data (in the

This argument is only an INOUT argument for E2E transformers which are configured for in-place transformation. This is the buffer where the E2E transformer places its output data. If the E2E transformer is configured for in-place transformation, it also contains its input data. If the E2E transformer uses in-place transformation and has a header Length different from 0, the output data of the previous transformer begin

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be stored by the transformer.

A runtime error occured, safety properties could not be checked and no

*Available via* E2EXf.h

ASWS Transformer General.

**[SWS\_E2EXf\_00034]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

input Buffer

input Buffer Length

buffer

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return* 

*(inout)* buffer

*value* uint8

*(in)*

*[hex]* 0x04

**8.3.2 E2EXf\_Inv\_<transformerId>**

*Name* E2EXf\_Inv\_<transformerId>

uint8\* buffer,

uint32\* bufferLength,

transformer.

equal to 0.

pointer to the transformer.

Length Used length of the output buffer.

uint8 E2EXf\_Inv\_<transformerId> (

[const uint8\* inputBuffer], uint32 inputBufferLength

⌋(RS\_E2E\_08538)

37 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

nibble represents the status of the last E2E check.

The return codes of E2EXf\_<transformerId> are specified in TransformerTypes, see

This argument only exists for E2E transformers configured for out-of-place

This argument holds the length of the transformer's input data (in the input Buffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, the length will be

This argument is only an INOUT argument for E2E transformers, which are configured for in-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where

The high nibble represents the state of the E2E state machine, the low

For the following return codes, please see SWS Transformer General:

the transformed data has to be stored by the transformer.

transformation. It holds the input data for the transformer.If execute DespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

0x00 (E\_OK) This means VALID\_OK 0x01 (E\_SAFETY\_VALID\_REP) 0x02 (E\_SAFETY\_VALID\_SEQ) 0x03 (E\_SAFETY\_VALID\_ERR) 0x05 (E\_SAFETY\_VALID\_NND) 0x20 (E\_SAFETY\_NODATA\_OK) 0x21 (E\_SAFETY\_NODATA\_REP) 0x22 (E\_SAFETY\_NODATA\_SEQ) 0x23 (E\_SAFETY\_NODATA\_ERR) 0x25 (E\_SAFETY\_NODATA\_NND) 0x30 (E\_SAFETY\_INIT\_OK) 0x31 (E\_SAFETY\_INIT\_REP) 0x32 (E\_SAFETY\_INIT\_SEQ) 0x33 (E\_SAFETY\_INIT\_ERR) 0x35 (E\_SAFETY\_INIT\_NND) 0x40 (E\_SAFETY\_INVALID\_OK) 0x41 (E\_SAFETY\_INVALID\_REP) 0x42 (E\_SAFETY\_INVALID\_SEQ) 0x43 (E\_SAFETY\_INVALID\_ERR) 0x45 (E\_SAFETY\_INVALID\_NND)

0x77 (E\_SAFETY\_SOFT\_RUNTIMEERROR)

*Description* Checks the received data. If the data can be used by the caller, then the function

The return codes of E2EXf\_Inv\_<transformerId> are specified in TransformerTypes,

produced nonetheless.

produced.

void E2EXf\_Init (

const E2EXf\_ConfigType\* config

returns E\_OK.

see ASWS Transformer General.

*Available* 

*via* E2EXf.h

⌋(RS\_E2E\_08538)

**8.3.3 E2EXf\_Init**

*Syntax*

*Service ID* 

Add the following function:

)

**[SWS\_E2EXf\_00035]**⌈ *Service Name* E2EXf\_Init

*[hex]* 0x01

*Sync/Async* Synchronous

A runtime error occured, safety properties could not be checked (state or status cannot be determined) but non-protected output data could be

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked and no output data could be

38 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* E2EXf.h

⌋(RS\_E2E\_08538)

**8.3.4 E2EXf\_DeInit**

**[SWS\_E2EXf\_00138]**⌈

*Syntax*

library.

*Service Name* E2EXf\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* E2EXf.h

⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00036]**⌈

**8.3.5 E2EXf\_GetVersionInfo**

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

39 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

*(in)* config Pointer to a selected configuration structure, in the post-build-selectable

Initializes the state of the E2E Transformer. The main part of it is the initialization of the E2E library state structures, which is done by calling all init-functions from E2E

void E2EXf\_DeInit (

void

)

*Description* Deinitializes the E2E transformer.

variant. NULL in link-time variant.

*Service Name* E2EXf\_GetVersionInfo

)

*Service ID [hex]* 0x00

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* E2EXf.h

**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

*Header* 

*File Description*

**[SWS\_E2EXf\_00037]**⌈

<span id="page-39-0"></span>⌋(RS\_E2E\_08538)

<span id="page-39-1"></span>None

<span id="page-39-2"></span>None

*API Function*

E2E\_P01-

*Sync/Async* Synchronous

*Reentrancy* Reentrant

void E2EXf\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Syntax*

40 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

Check E2E.h Checks the Data received using the E2E profile 1. This includes CRC calculation, handling of Counter and Data ID.

This chapter defines all external interfaces, which are required to fulfill the core

In this chapter all external interfaces required from other modules are listed.

Protects data which is forwarded by using the E2E profile 01. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID.

Protects data which is forwarded by using the E2E profile 02. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 2 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 2 delivers a more fine-granular status, but this is not relevant for the E2E

Protects the array/buffer to be transmitted using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data

Checks the Data received using the E2E profile 4. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

Protects data which is forwarded by using the E2E profile 04. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 4 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 4 delivers a more fine-granular status, but this is not relevant for the E2E

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 1. This

Check E2E.h Check the array/buffer using the E2E profile 2. This includes checksum

calculation, handling of sequence counter and Data ID.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 1 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 1 delivers a more fine-granular status, but this is not relevant for the E2E

E2E\_P01-

E2E\_P01-

E2E\_P01- MapStatus-ToSM

E2E\_P01-

E2E\_P01-

E2E\_P02-

E2E\_P02-

E2E\_P02-

E2E\_P02- MapStatus-ToSM

E2E\_P02-

E2E\_P02-

E2E\_P04-

E2E\_P04-

E2E\_P04-

E2E\_P04- MapStatus-ToSM

Forward E2E.h

Protect E2E.h

Check E2E.h

Forward E2E.h

E2E.h

E2E.h

Forward E2E.h

E2E.h

CheckInit E2E.h Initializes the check state

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

state machine.

state machine.

ID.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

41 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

calculation, handling of Counter and Data ID.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 4. This

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 5. This includes checksum calculation, handling of counter.

calculation, handling of Counter.

**Tags:**atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

E2E\_P07- E2E.h Initializes the check state

calculation, handling of Counter.

**Tags:**atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

includes checksum calculation, handling of counter and Data ID.

Checks the Data received using the E2E profile 5. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

Protects data which is forwarded by using the E2E profile 05. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 5 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 5 delivers a more fine-granular status, but this is not relevant for the E2E

Checks the Data received using the E2E profile 6. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

Protects data which is forwarded by using the E2E profile 06. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 6 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 6 delivers a more fine-granular status, but this is not relevant for the E2E

Checks the Data received using the E2E profile 7. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

E2E\_P04-

E2E\_P04-

E2E\_P05-

E2E\_P05-

E2E\_P05-

E2E\_P05- MapStatus-ToSM

E2E\_P05-

E2E\_P05-

E2E\_P06-

E2E\_P06-

E2E\_P06-

E2E\_P06- MapStatus-ToSM

E2E\_P06-

E2E\_P06-

E2E\_P07-

Check E2E.h

Check E2E.h

Forward E2E.h

E2E.h

Check E2E.h

Forward E2E.h

E2E.h

42 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 6. This includes checksum calculation, handling of counter.

calculation, handling of Counter and Data ID.

Protects data which is forwarded by using the E2E profile 07. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID.

Checks the Data received using the E2E profile 11. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

Protects data which is forwarded by using the E2E profile 11. This

Errors of received message will be reconstruct on output data.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 11. This includes checksum calculation, handling of counter.

calculation, handling of Counter.

**Tags:**atp.Status=draft

state machine.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 11 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status, but this is not relevant for the E2E

Checks the Data received using the E2E profile 22. This includes CRC

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

Protects data which is forwarded by using the E2E profile 22. This

Errors of received message will be reconstruct on output data.

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 22 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 22 delivers a more fine-granular status, but this is not relevant for the E2E

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 7. This

calculation, handling of Counter.

**Tags:**atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

**Tags:**atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 7 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 7 delivers a more fine-granular status, but this is not relevant for the E2E

CheckInit

E2E\_P07-

E2E\_P07- MapStatus-ToSM

E2E\_P07-

E2E\_P07-

E2E\_P11-

E2E\_P11-

E2E\_P11-

E2E\_P11- MapStatus-ToSM

E2E\_P11-

E2E\_P11-

E2E\_P22-

E2E\_P22-

E2E\_P22-

E2E\_P22- MapStatus-ToSM

Check E2E.h

Forward E2E.h

E2E.h

Check E2E.h

Forward E2E.h

E2E.h

Forward E2E.h

E2E.h

43 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 22. This includes checksum calculation, handling of counter.

corresponding E2E\_P0XCheck() function.

Checks the communication channel. It determines if the data can be used for safety-related application, based on history of checks performed by a

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the state machine.

E2E\_P22-

E2E\_P22-

E2E\_SM-

E2E\_SM-

None

None

Check E2E.h

⌋(RS\_E2E\_08538)

**8.6.2 Optional Interfaces**

**8.6.3 Configurable interfaces**

44 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-44-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>( [<instance>], <data> ,

[<transformerError>])

**Figure 9-1: E2EXf**

<span id="page-44-1"></span>**9.1 Protect – E2EXf\_<transformerId>**

«module» Rte

SWC SomeIpXf E2EXf «module»

SomeIpXf\_<transformerId>( )

E2EXf\_<transformreId>( )

45 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

AUTOSAR CP R19-11

E2E

E2E\_Protect( )

«module» Com

E2E\_PXXMapStatusToSM( )

E2E\_CheckSM( )

E2E\_PXXCheck( )

<span id="page-45-0"></span>**9.2 Check – E2EXf\_Inv\_<transformerId>**

«module» Rte

Rte\_Read\_<p>\_<o>([<instance>], <data>, [<transformerError>]): Std\_ReturnType

[ret == E\_OK]:consume data

**Figure 9-2: E2EXf\_Inv**

SWC SomeIpXf E2EXf

SomeIpXf\_Inv\_<transformerId>( ): ser\_ret

E2EXf\_Inv\_<transformerId>( ): e2e\_ret

46 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» E2E

«module» Com

<span id="page-46-0"></span>**10 Configuration specification**

used for the generation of E2E transformer:

be set to E2EXf.⌋ (SRS\_BSW\_00159)

here.

to protection, e.g. IDs, counters)

theimplementing BswModuleEntry entities).

There is no module specific ECU configuration for E2E Transformer. The following is

1. Options defined in TPS System Template (defining functional options related

2. Options defined in TPS Software Component template (defining options for

3. Options defined in ASWS Transformer General (Mapping of TransformationTechnology entities of a DataTransformation to

In order to avoid redundancy and inconsistency, the configuration is not repeated

**[SWS\_E2EXf\_00156]**⌈ The apiServicePrefix of the E2E Transformer's EcuC shall

specific ports that override options definedin TPS System Template)

47 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -

<span id="page-47-0"></span>**11 Not applicable requirements**

-

48 of 48 Document ID 650:AUTOSAR\_SWS\_E2ETransformer - AUTOSAR confidential -