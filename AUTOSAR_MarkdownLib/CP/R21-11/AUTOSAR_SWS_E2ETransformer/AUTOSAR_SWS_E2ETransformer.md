Added Concept 700 text and figures

Added Description of Profile 8m and

Added Description of Profile 4m and

(E2E for fields)

functions

RS\_E2E

44m (E2E for methods)

7m (E2E for methods) Updated/added drawings of

Updated API Specification

E2E\_PxxForward methods to replicate detected E2E-Errors on

Updated Tracing from SRS\_E2E to

Changed Document Status from

Incorporated usage of

outgoing messages Added Client-Server

Final to published

Communication support

**Document Title** Specification of Module E2E

Transformer

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 650

1 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Fix routine prototypes to correctly

correction applicable configuration

Corrected reentrancy of E2EXf

 Clarification of behavior and return value for DISABLE-END-TO-END-

Added support for Profiles P7, P11,

Various minor improvements

parameter for data length for profiles

list optional parameters.

2 and 22

interfaces.

CHECK:TRUE.

Editorial changes

Various minor fixes

Initial release

P22

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

3 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module E2E Transformer.

elements, one data element is not made of several I-signals):

I-signal (i.e. receiver fan-out).

5. On receiver side, one I-signal checked:

of E2E check).

configuration of specific data element (I-signal).

Transformer does not need to know the E2E internals.

General.

communication.

scenarios are supported:

one E2E-protection

This specification specifies the functionality, API and the configuration of the

E2E Transformer belongs to the class "Safety", according to SRS Transformer

The E2E transformer ensures a correct communication of I-signals through QM communication stack. The communication stack is considered as "black channel"

There is a one-to-one relationship between a data element and I-signal, in the sense that there is no data splitting/merging (i.e. one I-signal is NOT made of several data

There is a fan-out I-signal to one-or-more data elements on receiver side. The following

3. On sender side, one data element serialized to one I-signal, and protected with

4. One or more I-signals placed in one I-PDU, where each I-signal has a different

b. Several times, with the same settings, but by independent functions (e.g.

c. Several times: with partially different settings (e.g. same DataID, but different counter tolerances), by different functions, resulting with separate data elements each having possibly different E2E-check result, d. Several times: with and without E2E-check enabled (e.g. if one receiver is safety-related, and another one is QM and it does not need the results

E2E protection. Some I-signals may have no E2E protection at all.

a. Once: resulting with one data element (i.e. no fan-out)

by ASIL-independent receiver SW-Cs),

1. On the sender side, one data element maps to exactly one-to-one to an I-signal. 2. On the receiver side, one-or-more data elements represent the entire received

5 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The E2E Transformer is responsible for the invocation of the E2E Library based on the

The E2E Transformer instantiates the E2E configuration and E2E state data structures,

The E2E Transformer encapsulates the complexity of configuring and handling of the E2E and it offers a standard Transformer interface. Thanks to this, the caller of E2E

The E2E Transformer is invoked by RTE, and the RTE invocation is a result of

invocation of RTE API (read, write, send, receive) by software components.

based on its configuration. All E2E profiles may be used to protect data.

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

See AUTOSAR glossary.

6 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_E2ELibrary.pdf

[5] AUTOSAR Specification of RTE AUTOSAR\_SWS\_RTE.pdf

[6] AUTOSAR Requirements on E2E

[9] Specification of ECU Configuration

AUTOSAR\_TR\_Glossary.pdf

<span id="page-6-6"></span>[12] Software Component Template

[13] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol.pdf

<span id="page-6-2"></span>**3.2 Related standards and norms**

AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-6-3"></span>[10] General Specification of Transformers

AUTOSAR\_ASWS\_TransformerGeneral.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_RS\_E2E.pdf

<span id="page-6-5"></span>[8] System Template

[11] AUTOSAR Glossary

[14] ISO 26262-6:2018

[www.iso.org](http://www.iso.org/)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-6-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

[4] AUTOSAR Specification of SW-C End-to-End Communication Protection Library

[7] AUTOSAR E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol.pdf

<span id="page-6-1"></span>**3.1 Input documents**

7 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

AUTOSAR provides a General Specification on Transformers (ASWS Transformer

Thus, the specification ASWS Transformer General [\[10\]](#page-6-3) shall be considered as

<span id="page-7-0"></span>**3.3 Related specification**

General[\)\[10\],](#page-6-3) which is also valid for E2E Transformer.

additional and required specification for E2E Transformer.

8 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-8-0"></span>**4 Constraints and assumptions**

Further, the following limitations are known:

**4.2 Applicability to car domains**

<span id="page-8-2"></span>1. Error reporting to DEM not yet specified.

The E2E Transformer is applicable for safety-related communication.

General limitations regarding E2E protection and the detectable failure modes are

<span id="page-8-1"></span>**4.1 Limitations**

described in [7].

9 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>configuration and state as function parameters.

**5.1 Supported configuration variants**

The E2E Transformer depends on E2E Library. E2E Library provides data types and stateless functions. E2E Transformer executes the E2E Library routines passing the

There are currently no explicit Pre-compile time configuration settings apart from the

settings specified in BSW General [\[3\]](#page-6-4) and ASWS TransformerGenera[l\[10\].](#page-6-3)

10 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

SWS\_E2EXf\_00009, SWS\_E2EXf\_00011, SWS\_E2EXf\_00018, SWS\_E2EXf\_00020, SWS\_E2EXf\_00021, SWS\_E2EXf\_00023, SWS\_E2EXf\_00024, SWS\_E2EXf\_00025, SWS\_E2EXf\_00026, SWS\_E2EXf\_00027, SWS\_E2EXf\_00028, SWS\_E2EXf\_00029, SWS\_E2EXf\_00030, SWS\_E2EXf\_00032, SWS\_E2EXf\_00034, SWS\_E2EXf\_00035, SWS\_E2EXf\_00036, SWS\_E2EXf\_00037, SWS\_E2EXf\_00048, SWS\_E2EXf\_00087, SWS\_E2EXf\_00088, SWS\_E2EXf\_00089, SWS\_E2EXf\_00090, SWS\_E2EXf\_00096, SWS\_E2EXf\_00102, SWS\_E2EXf\_00103, SWS\_E2EXf\_00104, SWS\_E2EXf\_00105, SWS\_E2EXf\_00106, SWS\_E2EXf\_00107, SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00111, SWS\_E2EXf\_00112, SWS\_E2EXf\_00113, SWS\_E2EXf\_00114, SWS\_E2EXf\_00115, SWS\_E2EXf\_00116, SWS\_E2EXf\_00118, SWS\_E2EXf\_00119, SWS\_E2EXf\_00120, SWS\_E2EXf\_00122, SWS\_E2EXf\_00123, SWS\_E2EXf\_00124, SWS\_E2EXf\_00125, SWS\_E2EXf\_00126, SWS\_E2EXf\_00130, SWS\_E2EXf\_00132, SWS\_E2EXf\_00133, SWS\_E2EXf\_00134, SWS\_E2EXf\_00137, SWS\_E2EXf\_00138, SWS\_E2EXf\_00139, SWS\_E2EXf\_00140, SWS\_E2EXf\_00141, SWS\_E2EXf\_00142, SWS\_E2EXf\_00144, SWS\_E2EXf\_00145, SWS\_E2EXf\_00146, SWS\_E2EXf\_00148, SWS\_E2EXf\_00149, SWS\_E2EXf\_00150, SWS\_E2EXf\_00151, SWS\_E2EXf\_00152, SWS\_E2EXf\_00153, SWS\_E2EXf\_00154, SWS\_E2EXf\_00155, SWS\_E2EXf\_00158, SWS\_E2EXf\_00159, SWS\_E2EXf\_00161, SWS\_E2EXf\_00162, SWS\_E2EXf\_00163, SWS\_E2EXf\_00164, SWS\_E2EXf\_00165, SWS\_E2EXf\_00166, SWS\_E2EXf\_00167, SWS\_E2EXf\_00168, SWS\_E2EXf\_00169, SWS\_E2EXf\_00170, SWS\_E2EXf\_00171, SWS\_E2EXf\_00173, SWS\_E2EXf\_00176, SWS\_E2EXf\_00177, SWS\_E2EXf\_00178, SWS\_E2EXf\_00179, SWS\_E2EXf\_00180, SWS\_E2EXf\_00181, SWS\_E2EXf\_00182, SWS\_E2EXf\_00183, SWS\_E2EXf\_00184, SWS\_E2EXf\_00185, SWS\_E2EXf\_00186, SWS\_E2EXf\_00187, SWS\_E2EXf\_00188, SWS\_E2EXf\_00189, SWS\_E2EXf\_00190, SWS\_E2EXf\_00191, SWS\_E2EXf\_00192, SWS\_E2EXf\_00193, SWS\_E2EXf\_00194, SWS\_E2EXf\_00195, SWS\_E2EXf\_00196, SWS\_E2EXf\_00197, SWS\_E2EXf\_00198, SWS\_E2EXf\_00199, SWS\_E2EXf\_00200, SWS\_E2EXf\_00201, SWS\_E2EXf\_00202,

<span id="page-10-0"></span>**6 Requirements traceability**

RS\_E2E\_08538 An E2E Transformer

shall be provided

**Requirement Description Satisfied by**

11 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

SWS\_E2EXf\_00203, SWS\_E2EXf\_00204,

SWS\_E2EXf\_00205

SWS\_E2EXf\_00156

SRS\_BSW\_00159 All modules of the

AUTOSAR Basic Software shall support a tool based

SWS\_Xfrm\_00071 - SWS\_E2EXf\_NA\_00001

configuration

12 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E transformer is responsible for protecting safety-related data elements. It is invoked by RTE. On the sender side, E2E transformer E2E-protects the data. On the receiver side, E2E transformer E2E-checks the data, providing the result of the E2E-checks

If a receiving SWC doesn't read the transformer return codes, it is fully transparent to the communicating SWCs whether the data are E2E protected on the bus or not.

All algorithms are provided by E2E Library (protect, check, forward, state machine).

E2E transformer is generated to a high extent, where both configuration data structures

The E2E Transformer has no specific ECU configuration because its whole configuration is based on the E2ETransformationDescription, the E2ETransformationISignalProps and the E2ETransformationComSpecProps. Thus the generic ECU configuration of the ASWS Transformer Genera[l\[10\]](#page-6-3) is sufficient.

The configuration input can be found in TPS SystemTemplate [\(\[8\]\)](#page-6-5) and TPS

**[SWS\_E2EXf\_00161]**⌈The E2E transformer defined in this document shall be used

1- the attribute protocol of the TransformationTechnology is set to E2E 2- and the attribute version of the TransformationTechnology is set to 1.0.0 3- and the attribute transformerClass of the TransformationTechnology is set to

Currently, the following inter-ECU communication functions are supported:

<span id="page-12-2"></span>**7.2 Naming for functions and data to be protected by E2E**

E2E transformer invokes E2E Library providing the configuration and state.

<span id="page-12-0"></span>**7 Functional specification**

through RTE to SW-C.

and functions are generated.

SoftwareComponentTemplate [\(\[12\]\)](#page-6-6).

<span id="page-12-1"></span>**7.1 Supported RTE functions**

1. Rte\_Write/Rte\_Read 2. Rte\_IWrite/Rte\_IRead 3. Rte\_Send/Rte\_Receive 4. Rte\_Call/Rte\_Result

as a transformer if

safety

follows.

⌋(RS\_E2E\_08538)

13 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E Transformer functions and structures get the suffix <transformerId>, defined as

The pattern *<transformerId>* is defined in [SWS\_Xfrm\_00062] of ASWS Transformer

This name pattern is also used in the names of the E2E transformer's C-APIs and

General [\[10\]](#page-6-3) and defines an unique ID for each transformer function.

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

it shall only perform buffer processing (e.g. copying from inputBuffer to buffer).

**EndToEndTransformationDescription**

**EndToEndTransformationISignalProps**

E2E check can be skipped. For this,

**[SWS\_E2EXf\_00134]**⌈The configuration options in

EndToEndTransformationISignalProps.⌋(RS\_E2E\_08538)

configuration options in EndToEndTransformationDescription and

EndToEndTransformationDescription and

EndToEndTransformationISignalProps.

**[SWS\_E2EXf\_00154]**⌈If configuration option

Return value shall be E\_OK.⌋(RS\_E2E\_08538)

ReceiverComSpec belongs

cases are possible:

That means:

identifier.

**EndToEndTransformationComSpecProps**

14 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

To support multiple post-build-selectable variants, each configuration has a variant

**[SWS\_E2EXf\_00090]**⌈In case of post-build-selectable configuration, the variants shall be named according to the configuration attribute PredefinedVariant.shortName. This

**[SWS\_E2EXf\_00089]**⌈In case of link-time configuration, there is just one variant, this

Note that all variants that are based on the same TransformationTechnology use the

This also means that all transformers with the same <transformerId> use the same

The functions and state-structures are independent on variants <v> - they depend only on the specific instance of the E2E transformer and therefore on the<transformerId>, whereas config-structures depends on instance (<transformerId>) and configuration

Based on the E2E Transformer configuration (described in SystemTemplate [\[8\],](#page-6-5) SoftwareComponentTemplate [\[12\]\)](#page-6-6) and the generated ECU configuration ( described in ASWS Transformer General [\[10\]\)](#page-6-3), the corresponding C structures are generated as

**[SWS\_E2EXf\_00011]**⌈The E2E Transformer shall generate the following data

**[SWS\_E2EXf\_00125]**⌈The E2E Transformer shall derive the required number of independent state data resources of types E2E\_PXXProtectStateType, E2E\_PXXCheckStateType, and E2E\_SMCheckStateType to perform E2E Protection within the E2E Transformer module from the number of E2E-protected data uniquely

<v> = PredefinedVariant.shortName.⌋(RS\_E2E\_08538)

All variants have the same E2E-protected data elements.

**7.3.1 Overall config and state of E2E Transformer**

structure, to store the configuration of E2E Transformer module:

E2EXf\_ConfigStruct\_<v>(of type E2EXf\_ConfigType)⌋(RS\_E2E\_08538)

identified with <transformerId>, protected by profile PXX.⌋(RS\_E2E\_08538)

<v>= emtpy (NULL string).⌋(RS\_E2E\_08538)

same E2E profile (e.g. P04).

**7.3 Generated structure types**

means:

means:

E2E profile.

<span id="page-14-0"></span>variant(<v>).

described below.

15 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**7.3.2 Config and state of each E2E-protected data**

the E2E Transformer, from:

<span id="page-15-0"></span>**7.4 Static initialization**

protected by profile PXX, and

only).⌋(RS\_E2E\_08538)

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

**[SWS\_E2EXf\_00048]**⌈The generated configuration object of type E2E\_P01ConfigType shall be initialized according to the following:

DataID = EndToEndTransformationISignalProps.dataID

 DataLength = EndToEndTransformationISignalProps.dataLength CounterOffset = EndToEndTransformationDescription.counterOffset

CRCOffset = EndToEndTransformationDescription.crcOffset

**[SWS\_E2EXf\_00126]**⌈The E2E Transformer shall derive the required number of independent statically initialized configuration objects of types E2E\_PXXConfigType, E2E\_SMConfigType and (if required) additional information (e.g. the Source ID on client side for profiles P04m, P07m, P08m, P44m) to perform E2E Protection within

1. the number of E2E-protected data uniquely identified with <transformerId>,

2. the number of configuration variants (post-build selectable

2. EndToEndTransformationISignalProps: definition of a specific protection for a

3. EndToEndTransformationComSpecProps: override of some settings defining

DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

EndToEndTransformationDescription.dataIDMode == all16Bit

EndToEndTransformationDescription.dataIDMode == lower8Bit

EndToEndTransformationDescription.dataIDMode == nibble

EndToEndTransformationComSpecProps.maxNoNewOrRepeatedData or

EndToEndTransformationComSpecProps.maxDeltaCounter-1 or

EndToEndTransformationDescription.maxNoNewOrRepeatedData

EndToEndTransformationDescription.maxDeltaCounter-1

EndToEndTransformationDescription.dataIDMode == alternating8Bit

Configuration is statically initialized based on the following metamodel classes: 1. EndToEndTransformationDescription: definition of E2E variants

16 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

 SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or EndToEndTransformationDescription**.**syncCounterInit.⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00118]**⌈The generated configuration object of type E2E\_P02ConfigType shall be initialized according to the following:

Offset = EndToEndTransformationDescription.offset

MaxDeltaCounterInit =

MaxDeltaCounter =

MaxDeltaCounter =

mapping):

mapping):

mapping):

MaxNoNewOrRepeatedData =

 DataIDList= EndToEndTransformationISignalProps.dataID (array) DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationComSpecProps.maxDeltaCounter-1 or

EndToEndTransformationDescription.maxNoNewOrRepeatedData

E2E\_P04ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P05ConfigType shall be initialized according to the following (one-to-one

DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P06ConfigType shall be initialized according to the following (one-to-one

EndToEndTransformationComSpecProps.maxNoNewOrRepeatedData or

 SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or EndToEndTransformationDescription**.** syncCounterInit.⌋(RS\_E2E\_08538)

EndToEndTransformationDescription.maxDeltaCounter-1

**[SWS\_E2EXf\_00087]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00119]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00120]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

17 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

MaxDeltaCounter =

MaxDeltaCounter =

MaxDeltaCounter =

DataIDMode shall be set to

MaxDeltaCounter =

o E2E\_P11\_DATAID\_BOTH if

o E2E\_P11\_DATAID\_NIBBLE if

mapping):

mapping):

mapping):

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P07ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P08ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

EndToEndTransformationDescription.dataIDMode == all16Bit

EndToEndTransformationDescription.dataIDMode == nibble

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P11ConfigType shall be initialized according to the following (one-to-one

 DataLength = EndToEndTransformationISignalProps.dataLength CounterOffset = EndToEndTransformationDescription.counterOffset

EndToEndTransformationComSpecProps.maxDeltaCounter or

**[SWS\_E2EXf\_00164]**⌈The generated configuration object of type E2E\_P22ConfigType shall be initialized according to the following:

CRCOffset = EndToEndTransformationDescription.crcOffset

**[SWS\_E2EXf\_00163]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00177]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00162]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

18 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

 DataIDList = EndToEndTransformationISignalProps.dataID (array) DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P04mConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P07mConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P08mConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationComSpecProps.maxDeltaCounter or

EndToEndTransformationDescription.maxDeltaCounter

**[SWS\_E2EXf\_00178]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00179]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00204]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00205]**⌈The generated configuration object of type

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

Offset = EndToEndTransformationDescription.offset

MaxDeltaCounter =

MaxDeltaCounter =

MaxDeltaCounter =

MaxDeltaCounter =

⌋ (RS\_E2E\_08538)

mapping):

mapping):

mapping):

mapping):

19 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E\_P44mConfigType shall be initialized according to the following (one-to-one

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

DataID = EndToEndTransformationISignalProps.dataID

**[SWS\_E2EXf\_00176]**⌈The generated configuration object of type

DataID = EndToEndTransformationISignalProps.dataID

Offset = EndToEndTransformationDescription.offset

**[SWS\_E2EXf\_00088]**⌈The generated config structure of type

EndToEndTransformationDescription.windowSize

EndToEndTransformationDescription.minOkStateInit

EndToEndTransformationDescription.maxErrorStateInit

or EndToEndTransformationDescription.minOkStateValid

EndToEndTransformationDescription.maxErrorStateValid

EndToEndTransformationDescription.minOkStateInvalid

Offset = EndToEndTransformationDescription.offset

MaxDeltaCounter =

MaxDeltaCounter =

MaxErrorStateInit =

MaxErrorStateValid =

MinOkStateInvalid =

MaxErrorStateInvalid =

mapping):

mapping):

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_P44ConfigType shall be initialized according to the following (one-to-one

 MinDataLength = EndToEndTransformationISignalProps.minDataLength MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

EndToEndTransformationDescription.maxDeltaCounter⌋(RS\_E2E\_08538)

EndToEndTransformationComSpecProps.maxDeltaCounter or

E2E\_SMConfigType,shall be initialized according to the following (one-to-one

EndToEndTransformationComSpecProps.maxErrorStateInit or

EndToEndTransformationComSpecProps.maxErrorStateValid or

EndToEndTransformationComSpecProps.minOkStateInvalid or

EndToEndTransformationComSpecProps.maxErrorStateInvalid or

WindowSize = EndToEndTransformationComSpecProps.windowSize or

MinOkStateInit = EndToEndTransformationComSpecProps.minOkStateInit or

MinOkStateValid = EndToEndTransformationComSpecProps.minOkStateValid

20 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

EndToEndTransformationDescription.maxErrorStateInvalid⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00096]**⌈The configuration object E2EXf\_ConfigStruct\_<v> (see SWS\_E2EXf\_00011) shall be initialized to contain or to reference the config structures

that were instantiated in above requirements of this section.⌋(RS\_E2E\_08538)

Contrary to config structures, state structures do not depend on variants (<v>).

**7.5 Runtime initialization by E2EXf\_Init() function**

according to SWS\_E2EXf\_00130.⌋(RS\_E2E\_08538)

**7.5.2 Runtime initialization of State**

transformer.⌋(RS\_E2E\_08538)

follows:

**7.5.1 Runtime selection of configuration (post-build variant only)**

calling corresponding E2E\_PXXProtectInit() methods,

calling corresponding E2E\_PXXCheckInit() methods,

initialize the E2E transformer for a driving cycle.⌋(RS\_E2E\_08538)

corresponding E2E\_SMCheckInit() methods.⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00023]**⌈In all E2E Transformer variants, the generated state objects may be left uninitialized (i.e. without providing explicit initialization

**[SWS\_E2EXf\_00024]**⌈In post-build-selectable variant, E2EXf\_Init() shall check that Config pointer (received as function parameter) points to one of the configuration variants E2EXf\_ConfigStruct\_<v>.If this is the case, then E2EXf\_Init() shall select the passed configuration variant, and it shall set the module initialization state to TRUE

**[SWS\_E2EXf\_00021]**⌈The E2EXf\_Init() function shall initialize the following external state data resources managed by E2E transformer (see SWS\_E2EXf\_00125) as

- Initialization of state data resources of type E2E\_PXXProtectStateType by

- Initialization of state data resources of type E2E\_PXXCheckStateType by

- Initialization of state data resources of type E2E\_SMCheckStateType by calling

**[SWS\_E2EXf\_00158]**⌈The E2EXf\_Init() function shall initialize the internal state data resources of E2E functions forward, protect check and state machine of E2E

**[SWS\_E2EXf\_00159]**⌈In case of post-build configuration, E2EXf\_Init() function shall

**7.4.2 Static Initialization of state**

<span id="page-20-0"></span>values).⌋(RS\_E2E\_08538)

21 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00130]**⌈The E2E Transformer shall maintain a boolean information (Initialization state) that is only set to TRUE, if the module has been successfully initialized via a call to E2EXf\_Init(). Otherwise, it is set to FALSE. ⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00132]**⌈In case of deinitialization (invocation of E2EXf\_DeInit()), the

**[SWS\_E2EXf\_00133]**⌈If the E2E Transformer has not been correctly initialized (which means that E2EXf\_Init() was not successfully called before), then all generated E2E Transformer APIs shall return

E2E Transformer functions work using in-place processing or out-of-place processing.

In-place means that one buffer is used by a transformer both as input and as output. In-place processing has a performance advantage (less copying, less buffers).Out-of-

<span id="page-21-0"></span>module initialization state shall be set to FALSE.⌋(RS\_E2E\_08538)

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

**7.6.1 In-place processing and out-of-place processing**

This is configured by binary setting BufferProperties.inPlace.

place means that there is one input buffer and a separate output buffer.

**7.6 Normal operation**

22 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**7.6.2 E2EXf\_<transformerId>(protect-function)**

23 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-1: E2EXf\_<transformerId>function overview**

The figure above provides an activity diagram of the functionality provided by the API

**[SWS\_E2EXf\_00020]**⌈ The function E2EXf\_<transformerId> shall be generated for each sent E2E-protected data element and each protected C/S operation

function E2EXf\_<transformerId>.

(<transformerId>).⌋(RS\_E2E\_08538)

**7.6.2.1 E2EXf\_input\_checks**

**Figure 7-2: E2EXf\_input\_checks**

1. (buffer == NULL)

2. bufferLength == NULL.

||

24 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

If any of above conditions is TRUE, then the function shall return

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

**[SWS\_E2EXf\_00102]**⌈In-place E2EXf\_<transformerId> shall perform the following two

precondition checks, without continuing further processing:

(buffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00106]**⌈Out-of-place E2EXf\_<transformerId> shall perform the

following three precondition checks, without continuing further processing:

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

If any of above conditions is TRUE, then the function shall return

**[SWS\_E2EXf\_00180]**⌈For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> shall perform the following additional

(inputBuffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

precondition checks, without continuing further processing:

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

If any of above conditions is TRUE, then the function shall return

1. extractProtocolHeaderFields == NULL

2. csTransactionHandle == NULL.

1. (inputBuffer == NULL)

2. bufferLength == NULL

3. buffer == NULL

||

25 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-3: E2EXf\_input\_checks\_PXXm**

Note that the function E2EXf\_<transformerId>can be realized by a plain function or a macro (implementation-specific). The functions E2EXf\_<transformerId> may call some

(EndToEndTransformationDescription.upperHeaderBitsToShift > 0), in-place E2EXf\_<transformerId> shall copy the amount upper HeaderBitsToShiftbits, in parameter buffer, with starting offset of BufferProperties.headerLength, in direction left

Header Payload

*inputBufferLength*

E2E-Transformer gets a pointer to a buffer with <BufferProperties.headerLength> leading bits:

<EndToEndTransformationDescription.upperHeaderBitsToShift> bits

by "distance" of BufferProperties.headerLength.⌋(RS\_E2E\_08538)

unused Header Payload

Header Payload

E2E-Transformer copies header to front **[SWS\_E2EXf\_00108]**:

Header E2E Header Payload

<span id="page-25-0"></span>**Figure 7-4: Buffer handling of E2EXf\_<transformerId>**

E2EXf\_<transformerId>for In-Place.

**[SWS\_E2EXf\_00109]**⌈If

**[SWS\_E2EXf\_00115]**⌈If

internal common functions.

**[SWS\_E2EXf\_00108]**⌈If

**7.6.2.2 Copy Buffer/Header**

Previous transformer´s output:

<BufferProperties.headerLength> bits

26 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

(EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place

[Figure 7-4](#page-25-0) illustrates the buffer handling done by API function

*BufferLength = inputBufferLength <sup>+</sup>*<BufferProperties.headerLength>/8 **[SWS\_E2EXf\_00111]**

(EndToEndTransformationDescription.upperHeaderBitsToShift > 0), out-of-place E2EXf\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer (i.e. starting with offset upperHeaderBitsToShift) to parameter buffer starting with the destination offset

of (upperHeaderBitsToShift+ BufferProperties.headerLength).⌋(RS\_E2E\_08538)

E2EXf\_<transformerId> shall copy inputBuffer to buffer starting with the destination

Header Payload

E2E-Transformer gets a pointer to an empty buffer of size <BufferProperties.headerLength>/8 +

<BufferProperties.headerLength>/8 + *inputBufferLength* bytes

*BufferLength = inputBufferLength <sup>+</sup>*<BufferProperties.headerLength>/8 **[SWS\_E2EXf\_00111]**

*inputBufferLength*

offset of BufferProperties.headerLength.⌋(RS\_E2E\_08538)

<span id="page-26-0"></span>**Figure 7-5: E2EXf\_<transformerId> header shift Out-of-place**

<BufferProterties.headerLength> bits

<EndToEndTransformationDescription.upperHeaderBitsToShift> bits

Header Payload

E2E-Transformer copies header to front, payload to back **[SWS\_E2EXf\_00109]** :

Header E2E Header Payload

E2EXf\_<transformerId>for Out-of-place.

*inputBufferLength* bytes:

Previous transformer´s output:

27 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[Figure 7-5](#page-26-0) illustrates the buffer handling done by API function

**[SWS\_E2EXf\_00111]**⌈E2EXf\_<transformerId> shall set \*bufferLength =

inputBufferLength + BufferProperties.headerLength/8.⌋(RS\_E2E\_08538)

Profile == P01 || Profiel == P02

**7.6.2.3 E2EXf\_handling\_P01\_P02**

**Figure 7-6: E2EXf\_handling\_P01\_P02**

return E\_SAFETY\_HARD\_RUNTIMEERROR

[TRUE]

[TRUE]

\*bufferLength != config->DataLength/8

[SWS\_E2EXf\_00139]

function.⌋(RS\_E2E\_08538)

P22).⌋(RS\_E2E\_08538)

byte:

the calculation of bufferLength did overflow.

28 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00139]**⌈For PXX = 01 or 02, the function E2EXf\_<transformerId>() shall

continue transformation

[FALSE]

[FALSE]

If (\*bufferLength != config->DataLength/8), then the function shall return E\_SAFETY\_HARD\_RUNTIMEERROR, i.e. without calling an E2E Library

Explicit length checks are only required for profiles 01 and 02, since the remaining profiles contain a input validation function. Because of this there is no need to check if

In case SOME/IP based transformer is used, the E2E header of profile 1, 2, 11 and 22 are extended by 2 bytes. The extension is done by filling up unused nibble (4 bits) with 0xF. E2E header, when used with SOME/IP, is always a consecutive block of bits, so the empty position is always the same: it is the high nibble of the byte after the CRC

**[SWS\_E2EXf\_00155] {DRAFT}** ⌈ If (((PXX = 01 &&dataIDMode != nibble) || (PXX == 02) || (PXX = 11 &&dataIDMode != nibble) || (PXX == 22)) && BufferProperties.headerLength == 16 [bits]), the function E2EXf\_<transformerId>() shall, before calling E2E\_PXXProtect() or E2E\_PXXForward(), set 0xF in buffer at the bit offset (EndToEndTransformationDescription.crcOffset+12 for profiles P01 and P11 and EndToEndTransformationDescription.offset+12 for profiles P02 and

perform a check of the \*bufferLength (after the computation of \*bufferLength):

**7.6.2.4 E2EXf\_store\_request\_counter**

input to the check function.

checking the response. ⌋(RS\_E2E\_08538)

match, an error occurred at the server.

**7.6.2.5 E2EXf\_handling\_PXXm**

parameters.⌋(RS\_E2E\_08538)

29 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00182]**⌈For profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of a local variable

**Figure 7-7: E2EXf\_store\_request\_counter**

When the Client receives the response of the server, the counter of the message shall be the same as the counter of the request. Therefore, requestCounter is used as an

**[SWS\_E2EXf\_00170]**⌈ If E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P02 or P22, state->Counter shall be stored to as requestCounter to be accessed by the E2EXf\_Inv\_<transformerId> for

**[SWS\_E2EXf\_00171]**⌈ If E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P01, P04, P05, P06, P07, P08, P11 or P44, state->Counter -1 shall be stored as requestCounter to be accessed by the

The Check function needs to access the counter value of the request in order to compare it to the counter value of the response from the server. If the counters do not

**[SWS\_E2EXf\_00181]**⌈For profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as

E2EXf\_Inv\_<transformerId> for checking the response. ⌋ (RS\_E2E\_08538)

named messageType, and the address of a local variable named messageResult as

**[SWS\_E2EXf\_00183]**⌈If extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return

**[SWS\_E2EXf\_00184]**⌈For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

parameters.⌋(RS\_E2E\_08538)

parameters.⌋(RS\_E2E\_08538)

SWS\_E2EXf\_00126).⌋(RS\_E2E\_08538)

30 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-3: E2EXf\_handling\_PXXm - client**

**[SWS\_E2EXf\_00185]**⌈For profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as

**[SWS\_E2EXf\_00186]**⌈For profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of local messageType variable, and the address of a local messageResult variable as

**[SWS\_E2EXf\_00187]**⌈If extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return

**[SWS\_E2EXf\_00188]**⌈For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable sourceID to the value of the e2eSourceId element of the csTransactionHandle.

**[SWS\_E2EXf\_00189]**⌈For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable named requestCounter to the value of the e2eCounter element of the

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

parameters.⌋(RS\_E2E\_08538)

csTransactionHandle. ⌋(RS\_E2E\_08538)

⌋(RS\_E2E\_08538)

31 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

32 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-4: E2EXf\_handling\_PXXm - server**

**7.6.2.6 E2EXf\_set\_response\_counter**

33 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-10: E2EXf\_set\_response\_counter**

**[SWS\_E2EXf\_00165]**⌈ If E2E-Transformer is used for a response in a Client-Server Communication and Profile is P02 or P22 the sequence counter used for protecting

Note: Using receivedRequestCounter-1 for Profiles P02 and P22 is motivated by the fact that the Protect() and Forward() functions of this profile increment the

**[SWS\_E2EXf\_00166]**⌈ If E2E-Transformer is used in a Client-Server Communication and Profile is P01, P04, P04m, P05, P06, P07, P07m, P08, P08m, P11, P44 or P44m the sequence counter for protecting the response shall be set to requestCounter. ⌋

**Implementation Hint for profiles different from P04m, P07m, P08m and P44m Server-side:** Access E2E\_PXXCheckStateType\* State, of the corresponding E2EXf\_Inv inside the E2EXf call to get the last requestCounter for this Client-Server-Communication, this only works under the assumption connected Request-Response

**Implementation Hint Client-side**: The protect functions counter can be read out by the E2EXf\_Inv by accessing the E2E\_PXXProtectStateType\* State of the E2EXf. This only works if the Client sends a Client/Server request and waits for the response of the server. If not, some counter buffer would be required. In case of Profile P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m or P44m : the counter of the protect

the response shall be set to requestCounter -1. ⌋ (RS\_E2E\_08538)

of a Client-Server-Call are handled synchronously.

state-1 contains the sent counter of the message.

(RS\_E2E\_08538)

counter prior to adding it to the message/including it in the CRC calculation.

**[SWS\_E2EXf\_00107] {DRAFT}** ⌈ If DataTransformationStatusForwarding is set to noTransformerStatusForwarding and PXX is P01 ,P02 ,P04 ,P05 ,P06 ,P07 ,P08 ,P11 ,P22 or P44, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P08 ,P11 ,P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00190]**⌈ If DataTransformationStatusForwarding is set to

- the appropriate Config structure (see [SWS\_E2EXf\_00125]), - the appropriate State structure (see [SWS\_E2EXf\_00126]), - the local variables sourceID, messageType, and messageResult

SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115,

noTransformerStatusForwarding and PXX = P04m, P07m, P08m or P44m the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that

- buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

- bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift Hereby buffer and bufferLength were updated according to the above requirements

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from

**[SWS\_E2EXf\_00168] {DRAFT}** ⌈ If DataTransformationStatusForwarding is set to transformerStatusForwarding and PXX is P01, P02, P04, P05, P06, P07, P08, P11, P22 or P44 the function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(),

<transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07,

E2E\_PXXForward() function, which is provided by the RTE. This parameter is associated with the optional IN parameter ForwardStatus from Rte\_Write

**[SWS\_E2EXf\_00191]**⌈ If DataTransformationStatusForwarding is set to

(SWS\_Rte\_01071), Rte\_Send (SWS\_Rte\_01072), Rte\_IWrite (SWS\_Rte\_03744)

SWS\_E2EXf\_00111. In addition the parameter ForwardStatus shall be passed to the

The parameter DataTransformationStatusForwarding is set as defined in the Software

passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with

P08, P11, P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115,

and Rte\_IWriteRef (SWS\_Rte\_05509) ⌋(RS\_E2E\_08538)

**7.6.2.7 E2EXf Data Transformation**

SWS\_E2EXf\_00111.⌋(RS\_E2E\_08538)

function:

E2E\_PXXProtect().

Component Template [11].

34 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

transformerStatusForwarding and PXX = P04m, P07m, P08m or P44m: The function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(), passing to that function:

- the appropriate Config structure (see [SWS\_E2EXf\_00125]), - the appropriate State structure (see [SWS\_E2EXf\_00126]), - the local variables sourceID, messageType, and messageResult

SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115,

SWS\_E2EXf\_00111.⌋(RS\_E2E\_08538)

E2E\_PXXForward().

⌋(RS\_E2E\_08538)

- buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

- bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift Hereby buffer and bufferLength were updated according to the above requirements

Note: Modifying the start and the length of the buffer here causes the upper header

**[SWS\_E2EXf\_00018] {DRAFT}** ⌈ In case E2E\_PXXProtect() or E2E\_PXXForward() returns E2E\_E\_OK, then E2EXf\_<transformerId> shall return E\_OK, otherwise E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.

(e.g., the header added by the SOME/IP transformer) to be omitted from

35 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**7.6.3 E2EXf\_Inv\_<transformerId>(check-function)**

36 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-11: E2EXf\_Inv\_<transformerId>function overview**

The figure above provides an activity diagram of the functionality provided by the API

**[SWS\_E2EXf\_00025]**⌈The function E2EXf\_Inv\_<transformerId> shall be generated for each received E2E-protected data element and each protected C/S operation

function E2EXf\_Inv\_<transformerId>.

(<transformerId>).⌋(RS\_E2E\_08538)

**7.6.3.1 E2EXf\_Inv\_input\_checks**

37 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

**Figure 7-12: E2EXf\_Inv\_input\_checks**

**[SWS\_E2EXf\_00105]**⌈In-place E2EXf\_Inv\_<transformerId> shall perform the

(buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

following two precondition checks, without continuing further processing:

1. (buffer == NULL && inputBufferLength != 0)

||

2. bufferLength == NULL.

If any of above conditions is TRUE, then the function shall return

**[SWS\_E2EXf\_00103]**⌈Out-of-place E2EXf\_Inv\_<transformerId> shall perform the

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

**[SWS\_E2EXf\_00192]**⌈For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> shall perform the following additional

following three precondition checks, without continuing further processing:

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

1. (inputBuffer == NULL && inputBufferLength != 0)

(inputBuffer != NULL && inputBufferLength <

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

precondition checks, without continuing further processing:

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

1. extractProtocolHeaderFields == NULL

2. csTransactionHandle == NULL.

If any of above conditions is TRUE, then the function shall return

If any of above conditions is TRUE, then the function shall return

BufferProperties.headerLength/8u +

2. If (bufferLength == NULL)

3. If (buffer == NULL).

||

38 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-13: E2EXf\_Inv\_input\_checks\_PXXm**

Depending on the configuration of the E2EXf regarding buffer operations (in-place and out-of-place), a valid pointer to the output buffer with length parameter too small, may result in a soft or hard error, depending on E2EXf configuration and actual given length.

E\_SAFETY\_HARD\_RUNTIMEERROR cannot perform

E\_SAFETY\_HARD\_RUNTIMEERROR E2E profile 1 and 2

**Condition Return Value Description**

E\_SAFETY\_VALID\_ERR, E\_SAFETY\_NODATA\_ERR, E\_SAFETY\_INIT\_ERR, E\_SAFETY\_INVALID\_ERR

an inline function or a macro (implementation-specific).

1. if(inputBuffer == NULL and inputBufferLength == 0), then

<transformerId> shall be set to FALSE. 2. else if (inputBufferLength == config->DataLength/8), then

function E2EXf\_Inv\_<transformerId> shall

be set to TRUE.

In this case the following values shall be returned:

Valid pointer to the output buffer, but the length of the buffer is too small to perform the buffer

**E2E profiles 1 or 2:** Valid pointer to the output buffer and sufficient length for buffer operation, but the size of the buffer doesn't match the configured data

**All E2E profiles except 1 or 2:** Valid pointer to the output buffer and sufficient size for buffer operation, but the length is smaller then E2E profile

configuration.

operations.

length.

39 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Note that the function E2EXf\_Inv\_<transformerId> may be realized by a plain function,

**[SWS\_E2EXf\_00140]**⌈For PXX = 01 or 02 (i.e. for profile 1 and 2), the out-of-place

- variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with

- variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall

AUTOSAR CP R21-11

header copy operation, leaving buffer with invalid data according to configuration. Hard runtime error must

are not performing data length checks on their own, and are expected to be used with ComXf with fixed length messages (so this scenario is not expected to happen during normal

be returned.

operation).

error.

Depending on the internal state of the E2E state machine, one of the checks returns an E2E-

3. else return E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

function:

- Config, - State, - Data

inputBuffer.⌋(RS\_E2E\_08538)

⌋(RS\_E2E\_08538)

function E2EXf\_Inv\_<transformerId> shall

be set to TRUE.

1. If(buffer == NULL and inputBufferLength == 0), then

3. Else return E\_SAFETY\_HARD\_RUNTIMEERROR.

<transformerId> shall be set to FALSE. 2. Else if (inputBufferLength == config->DataLength/8), then

**[SWS\_E2EXf\_00123]**⌈For PXX = 01 or 02 (i.e. for profiles 1 and 2), the out-of-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

Concerning pointer to Data: if(inputBuffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

**[SWS\_E2EXf\_00141]**⌈For PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place

- variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with

- variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall

40 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**7.6.3.2 E2EXf\_Inv\_handling\_P01\_P02**

[SWS\_E2EXf\_00124] 1.

(Profile == 01 || Profile == 02) &&

create 1 Byte variable and use pointer to overwrite buffer

buffer == NULL && inputBufferLength == 0

[TRUE]

function:

- Config, - State, - Data

buffer.⌋(RS\_E2E\_08538)

41 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-14: E2EXf\_Inv\_handling\_P01\_P02**

[FALSE]

**[SWS\_E2EXf\_00124]**⌈For PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

Concerning pointer to Data: if(buffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

**7.6.3.3 E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter**

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

WriteVariable

(Profile == 01 || Profile == 02) && profileBehavior== PRE\_R4\_2

[SWS\_E2EXf\_00142] 1

42 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

behavior of all profiles when combined with the E2E state machine.

However, changes in the legacy profiles 1 and 2 are not done to keep full backwardcompatibility with existing implementations. Therefore, the new configuration parameter profileBehavior configures the E2EXf to reset the MaxDeltaCounter after each call of E2E\_PXXCheck(), and the provided recommended configuration values for MaxNoNewOrRepeatedData and SyncCounterInit together with the different behavior of the mapping function E2E\_PXXMapStatusToSM enforce a common

**Figure 7-15: E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter**

**[SWS\_E2EXf\_00142]**⌈If configuration parameter profileBehavior is PRE\_R4\_2, then for PXX = 01 or 02, E2EXf\_Inv\_<transformerId> () shall set the variable MaxDeltaCounter of the state object to the value of variable MaxDeltaCounterInit of

SWS\_E2EXf\_00123 and SWS\_E2EXf\_00124 either pass the pointer to valid buffer containing the E2E-protected data (in case data is available / is received) or otherwise provide a pointer to a dummy local variable, which is anyway not used by the E2E checks (NewDataAvailable is set to FALSE at the same time). Additionally, the length of the Buffer is checked, which is not done by profiles 1 and 2. It is necessary because the profiles P1 and P2 behave different from the newer profiles 4, 5, 6, 7, 11 and 22. Profile 1 and 2 do not accept a NULL pointer, and they provide a sophisticated dynamic MaxDeltaCounter and re-synchronization mechanism different to the less complex

the corresponding configuration object.⌋(RS\_E2E\_08538)

checks provided in the newer profiles.

**[SWS\_E2EXf\_00104]**⌈For PXX = 04, 05, 06, 07, 11, 22: the function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

pointer to data:inputBuffer (out-of-place version) or buffer (in-place

**[SWS\_E2EXf\_00193]**⌈ For profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult

**[SWS\_E2EXf\_00194]**⌈ For profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named messageType, and the address of a local

**[SWS\_E2EXf\_00195]**⌈ If extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return

**[SWS\_E2EXf\_00196]**⌈ For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see SWS\_E2EXf\_00126).⌋

variable named messageResult as parameters.⌋ (RS\_E2E\_08538)

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

- config, - state,

(RS\_E2E\_08538)

version).⌋(RS\_E2E\_08538)

- data length: inputBufferLength

**7.6.3.4 E2EXf\_Inv\_handling\_PXXm**

variable as parameters.⌋ (RS\_E2E\_08538)

43 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

44 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00199]**⌈ If extractProtocolHeaderFields() returns something different

**Figure 7-16: E2EXf\_Inv\_handling\_PXXm - client**

**[SWS\_E2EXf\_00197]**⌈ For profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult

**[SWS\_E2EXf\_00198]**⌈ For profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of local messageType variable, and the address of a local messageResult

variable as parameters.⌋ (RS\_E2E\_08538)

variable as parameters.⌋ (RS\_E2E\_08538)

from E\_OK, E2EXf\_Inv\_<transformerId> shall return

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋ (RS\_E2E\_08538)

45 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-17: E2EXf\_Inv\_handling\_PXXm – server (pre check)**

E2EXf\_Inv\_<transformerId> on the client-side shall invoke E2E\_PXXSourceCheck(),

- the local variables messageType, messageResult, and the local variable

EndToEndTransformationDescription.upperHeaderBitsToShift (out-of-

o buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

EndToEndTransformationDescription.upperHeaderBitsToShift

(in-place version).⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00200]**⌈For PXX = P04m, P07m, P08m and P44m: the function

passing to that function:

sourceID

- pointer to data:

- data length: inputBufferLength –

place version) or

o inputBuffer +

- config, - state,

46 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Note: Modifying the start and the length of the inputBuffer/buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from

**Figure 7-18: E2EXf\_Inv\_handling\_PXXm – client (check)**

- the local variables messageType, messageResult, and the address of the

EndToEndTransformationDescription.upperHeaderBitsToShift (out-of-

o buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

EndToEndTransformationDescription.upperHeaderBitsToShift

(in-place version).⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00201]**⌈ For PXX = P04m, P07m, P08m and P44m: the function E2EXf\_Inv\_<transformerId> on the server-side shall invoke E2E\_PXXSinkCheck(),

passing to that function:

- pointer to data:

local variable sourceID

o inputBuffer +

E2E\_PXXSource/SinkCheck().

- data length: inputBufferLength -

place version) or

- config, - state,

47 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-19: E2EXf\_Inv\_handling\_PXXm – server (check)**

**[SWS\_E2EXf\_00202]**⌈ For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2eSourceId element of the csTransactionHandle to the value of the local variable

**[SWS\_E2EXf\_00203]**⌈ For profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set the e2eCounter element of the csTransactionHandle to the value of the local variable

sourceID. ⌋ (RS\_E2E\_08538)

receivedRequestCounter. ⌋ (RS\_E2E\_08538)

48 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00173]** ⌈In case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22 or P44, state->Counter of E2EXf\_Inv\_<transformerId> shall be set to the requestCounter-1. ⌋ (RS\_E2E\_08538)

**Figure 7-21: E2EXf\_Inv\_set\_check\_counter [SWS\_E2EXf\_00172]** In case of Client/Server Communication on the client side and Profile is P01 or P02, state->LastValidCounter of E2EXf\_Inv\_<transformerId> shall be

**Figure 7-20: E2EXf\_Inv\_handling\_PXXm – server (post check)**

**7.6.3.5 E2EXf\_Inv\_set\_check\_counter**

set to the requestCounter-1. (RS\_E2E\_08538)

**[SWS\_E2EXf\_00174]** In case of Client/Server Communication on the client side,

MaxDeltaCounter shall be set to 1. ⌋ (RS\_E2E\_08538)

**7.6.3.6 E2EXf\_Inv\_store\_request\_counter**

SWS\_E2EXf\_00166.

49 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Figure 7-22: E2EXf\_Inv\_store\_request\_counter** This is the counter part for requirements SWS\_E2EXf\_00165 and

checkStatus = E2E\_P\_ERR [SWS\_E2EXf\_00174]

WriteVariable

**7.6.3.7 E2EXf\_Inv\_handle\_Statemachine**

checkStatus = E2E\_PXXMapStatusToSM (checkret, Status) (::)

[FALSE]

[TRUE]

return ret

**Figure 7-23: E2EXf\_Inv\_handle\_Statemachine**

parameter profileBehavior:

PortInterface == ClientServerInterface && PortPrototype == RPortPrototype && checkStatus != E2E\_P\_OK

be set to 0x6.

profileBehavior = 1

profileBehavior = 0⌋(RS\_E2E\_08538)

50 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The high nibble of the return of the function E2EXf\_Inv\_<transformerId> shall

**[SWS\_E2EXf\_00169]**⌈ If disableEndToEndStateMachine is to TRUE,

**[SWS\_E2EXf\_00029]**⌈The function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXMapStatusToSM(), passing to that function the return value of E2E\_PXXCheck and the profile's check Status (variable Status of state object of type E2E\_PXXCheckStateType, see [SWS\_E2EXf\_00125]), to obtain the profileindependent check status. For P1/P2 mapping functions, there is an additional call

- if configuration parameter profileBehavior is R4\_2, then E2E\_PXXMapStatusToSM() shall be invoked with the call parameter

- if configuration parameter profileBehavior is PRE\_R4\_2, then E2E\_PXXMapStatusToSM() shall be invoked with call parameter

**[SWS\_E2EXf\_00028]**⌈The function E2EXf\_Inv\_<transformerId> shall invoke the E2E\_SMCheck() function, passing to that function the configuration object of type E2E\_SMConfigType (see [SWS\_E2EXf\_00126] and [SWS\_E2EXf\_00088])and state object of type E2E\_SMCheckStateType (see [SWS\_E2EXf\_00125]) that are associated with <transformerId>, plus the profile-independent check status that was computed by E2E\_PXXMapStatusToSM() in SWS\_E2EXf\_00029. ⌋(RS\_E2E\_08538)

AUTOSAR CP R21-11

[SWS\_E2EXf\_00029]

 The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type

**[SWS\_E2EXf\_00027]**⌈If E2E\_SMCheck() returns E2E\_E\_OK and

 the high nibble of the return of the function E2EXf\_Inv\_<transformerId>shall be set to the low nibble of the state of the state machine (member SMState of object of type E2E\_SMStateType that is associated with <transformerId>, see

 The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type

If E2E\_SMCheck() does not return E2E\_E\_OK, the return value shall be

**[SWS\_E2EXf\_00112]**⌈If (buffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), in-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits, in parameter buffer, in direction right by "distance" of

**[SWS\_E2EXf\_00113]**⌈If (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer skipping E2E header (i.e. starting with offset upperHeaderBitsToShift+BufferProperties.headerLength) to parameter buffer starting

**[SWS\_E2EXf\_00116]**⌈If (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy inputBuffer starting with the offset of

**[SWS\_E2EXf\_00114]**⌈If inputBufferLength == 0, then E2EXf\_Inv\_<transformerId> shall set \*bufferLength = 0, otherwise it shall set \*bufferLength = inputBufferLength -

The case where inputBufferLength is > 0 but shorter than header is covered by

**[SWS\_E2EXf\_00167]** ⌈ In case of Client/Server-Communication on the server side, if the return value ret equals to E\_SAFETY\_\*\_ERR, the value shall be overwritten to

with the destination offset of (upperHeaderBitsToShift).⌋(RS\_E2E\_08538)

BufferProperties.headerLength, to buffer. ⌋ (RS\_E2E\_08538)

BufferProperties.headerLength/8.⌋(RS\_E2E\_08538)

E\_E2E\_HARD\_SAFETY\_ERR .⌋(RS\_E2E\_08538)

[SWS\_E2EXf\_00105].

E2E\_PCheckStatusType.⌋(RS\_E2E\_08538)

E\_SAFETY\_SOFT\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

disableEndToEndStateMachine is FALSE, then:

BufferProperties.headerLength.⌋(RS\_E2E\_08538)

[SWS\_E2EXf\_00125]).

E2E\_PCheckStatusType.

51 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The handling of E\_SAFETY\_\*\_ERR errors as hard errors creates a TransformerHardErrorEvent. The intended use of this event is to inform the called SWC, that there was a failed Server-Client Call and possible some Error Handling has

*code*

E2EXF\_E\_UNINIT 0x01

FAILED 0x02

PARAM 0x03

E2EXF\_E\_ PARAM\_ POINTER

*Error value*

0x04

to be done. An error response can be created by adding a autonomous error reaction to this TransformerHardErrorEvent. The error response is then created by the RTE and the configured transformer chain without invoking the server application. The return value of the transformer is then used as error code of the response. The client can determine if a E2E error occurred at the transmission of the request, by checking the return value. The chosen return value E\_E2E\_HARD\_SAFETY\_ERR aligns with the SOME/IP error code for a general E2E error, for more information see SOME/IP

**[SWS\_E2EXf\_00175]** In case of Client/Server Communication on the client side, if the E2E\_PXXCheck function returns a value different from E2E\_P\_OK, the status shall be

**[SWS\_E2EXf\_00148]** ⌈E2EXf\_DeInit() shall set the module initialization state to

The E2E Transformer shall be able to detect the following development errors

*Type of error Related error* 

Error code if an invalid configuration set was selected E2EXF\_E\_INIT\_

API service called with wrong parameter E2EXF\_E\_

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init or after a call to

Protocol [\[3\].](#page-6-4)

**7.6.4 De-Initialization**

<span id="page-51-0"></span>FALSE. ⌋ (RS\_E2E\_08538)

**7.7 Error classification**

**7.7.1 Development Errors**

API service called with invalid pointer

⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00137]**⌈

DeInit

set to E2E\_P\_ERR. ⌋ (RS\_E2E\_08538)

52 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00144]**⌈If the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check if a NULL pointer is passed for the ConfigPtr parameter. In this case the remaining

function shall not be executed and the function E2EXf\_Init shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default

**[SWS\_E2EXf\_00145]**⌈ If the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function E2EXf\_Init detects an error, then it shall skip the initialization of the E2E Transformer, keep the module internal state as uninitialized and it shall report development error code E2EXF\_E\_INIT\_FAILED to the Det\_ReportError service of

**[SWS\_E2EXf\_00146]**⌈If the configuration parameter XfrmDevErrorDetect is enabled, the function E2EXf\_DeInit shall check if the E2E transformer is initialized. If not initialized, the function E2EXf\_DeInit shall return without any effect and shall report the error to the Default Error Tracer with the error code E2EXF\_E\_UNINIT.

**[SWS\_E2EXf\_00149]**⌈If the XfrmDevErrorDetect switch is enabled, the function E2EXf\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In this case of an error the remaining function E2EXf\_GetVersionInfo shall not be executed and the function E2EXf\_GetVersionInfo shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default

**[SWS\_E2EXf\_00150]**⌈If the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, an the error shall be reported to the Default Error Tracer with either value E2EXF\_E\_PARAM (parameter out of range) resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the

**[SWS\_E2EXf\_00151]**⌈If the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall check if the E2E Transformer is initialized. In case of an error, the error code E2EXF\_E\_UNINIT shall be reported to the Default Error Tracer and the routine shall return the value

**[SWS\_E2EXf\_00152]**⌈If the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_E\_PARAM resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value

routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.

Error Tracer.⌋(RS\_E2E\_08538)

⌋(RS\_E2E\_08538)

Error Tracer and return. ⌋(RS\_E2E\_08538)

⌋(RS\_E2E\_08538)

⌋(RS\_E2E\_08538)

E\_SAFETY\_HARD\_RUNTIMEERROR.

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

the Default Error Tracer. ⌋(RS\_E2E\_08538)

53 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**[SWS\_E2EXf\_00153]**⌈If the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall check if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine shall return the value

**[SWS\_E2EXf\_00122]**⌈The runtime errors detected by the E2EXf\_<transformerId> function shall be reported as return value to the caller (i.e. to RTE).⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00009]**⌈The runtime errors detected by E2EXf\_Inv\_<transformerId> function and errors in the protected E2E communication shall be reported as return

There are no production errors reported to DEM by E2E Transformer, because the error information is returned synchronously to the caller (RTE), which is then forwarded

All Extended Production Errors valid for E2E Transformer are specified in ASWS

Requirement SWS\_Xfrm\_00071 (XFRM\_E\_MALFORMED\_MESSAGE) is not

E\_SAFETY\_HARD\_RUNTIMEERROR.⌋(RS\_E2E\_08538)

value to the caller (i.e. to RTE).⌋(RS\_E2E\_08538)

There are no Transient Faults reported by E2E Transformer.

**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

**7.7.4 Production Errors**

to calling software component.

Transformer General [\[10\].](#page-6-3)

**7.7.5 Extended Production Errors**

applicable for the E2E-Transformer.

54 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-54-0"></span>**8 API specification**

<span id="page-54-1"></span>**8.1 Imported types**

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

E2E.h E2E\_P04mCheckStateType

E2E.h E2E\_P04mCheckStatusType

E2E.h E2E\_P04mProtectStateType

E2E.h E2E\_P05CheckStateType

E2E.h E2E\_P05CheckStatusType

E2E.h E2E\_P05ProtectStateType

E2E.h E2E\_P06CheckStateType

E2E.h E2E\_P06CheckStatusType

E2E.h E2E\_P06ProtectStateType

E2E.h E2E\_P05ConfigType

E2E.h E2E\_P06ConfigType

E2E.h E2E\_P04mConfigType

E2E.h E2E\_P02ConfigType

E2E.h E2E\_P04ConfigType

E2E.h E2E\_P01ConfigType

E2E.h E2E\_P01DataIDMode

*Module Header File Imported Type*

55 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E.h E2E\_P07CheckStateType

E2E.h E2E\_P07CheckStatusType

E2E.h E2E\_P07ProtectStateType

E2E.h E2E\_P07mCheckStateType

E2E.h E2E\_P07mCheckStatusType

E2E.h E2E\_P07mProtectStateType

E2E.h E2E\_P08CheckStateType

E2E.h E2E\_P08CheckStatusType

E2E.h E2E\_P08ProtectStateType

E2E.h E2E\_P08mCheckStateType

E2E.h E2E\_P08mCheckStatusType

E2E.h E2E\_P08mProtectStateType

E2E.h E2E\_P11CheckStateType

E2E.h E2E\_P11CheckStatusType

E2E.h E2E\_P11ProtectStateType

E2E.h E2E\_P22CheckStateType

E2E.h E2E\_P22CheckStatusType

E2E.h E2E\_P22ProtectStateType

E2E.h E2E\_P44CheckStateType

E2E.h E2E\_P44CheckStatusType

E2E.h E2E\_P44ProtectStateType

E2E.h E2E\_P44mCheckStateType

E2E.h E2E\_P44mCheckStatusType

E2E.h E2E\_P22ConfigType

E2E.h E2E\_P44ConfigType

E2E.h E2E\_P11ConfigType

E2E.h E2E\_P11DataIDMode

E2E.h E2E\_P08mConfigType

E2E.h E2E\_P08ConfigType

E2E.h E2E\_P07mConfigType

E2E.h E2E\_P07ConfigType

56 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E.h E2E\_P44mConfigType

E2E.h E2E\_PCheckStatusType

E2E.h E2E\_SMCheckStateType

Std\_Types.h Std\_MessageResultType

Std\_Types.h Std\_MessageTypeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

<span id="page-56-0"></span>Furthermore, ASWS Transformer General [\[10\]](#page-6-3) defines types which shall be imported.

*Type* --

*Comment* --

*Description* Parent container for the configuration of E2E Transformer. The content is

E2E.h E2E\_SMConfigType

E2E.h E2E\_SMStateType

Std

⌋()

**8.2 Type definitions**

**8.2.1 E2EXf\_ConfigType**

*Name* E2EXf\_ConfigType

implementation specific

implementation-specific.

**8.2.2 E2EXf\_CSTransactionHandleType**

*Name* E2EXf\_CSTransactionHandleType

**[SWS\_E2EXf\_00030]**⌈

*Kind* Structure

*via* E2EXf.h

**[SWS\_E2EXf\_00026]**⌈

⌋(RS\_E2E\_08538)

*Elements*

*Available* 

E2E.h E2E\_P44mProtectStateType

57 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*Kind* Structure

e2eCounter

e2eSourceId

*Type* uint32

*Type* uint32

uint8 E2EXf\_<transformerId> (

[const uint8\* inputBuffer], uint32 inputBufferLength

*Comment* E2E Counter

*Comment* E2E Source ID

*Description* Transaction handle for the C/S method call. - Used to tunnel the E2E Source ID and

the E2E Counter from the request to the response at the server side via the RTE.

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeader

[const E2EXf\_CSTransactionHandleType\* csTransactionHandle],

Optional pointer to the function that shall be used to extract relevant

Optional pointer to the E2E transaction handle for the C/S method call. - Used to tunnel the relevant information (E2E Source ID and

protocol header fields of the serializing transformer in the

*Elements*

*Available* 

*via* E2EXf.h

<span id="page-57-0"></span>**8.3 Function definitions**

**8.3.1 E2EXf\_<transformerId>**

*Name* E2EXf\_<transformerId>

Fields],

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

extract Protocol HeaderFields

csTransaction Handle

uint8\* buffer,

uint32\* bufferLength,

**[SWS\_E2EXf\_00032]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x03

⌋(RS\_E2E\_08538)

58 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

transformer chain. Used for profiles PXXm.

E2E Counter) from the request to the response at the server side

of-place transformation. It holds the input data for the transformer.

This argument holds the length of the E2E transformer's input data

This argument is only an INOUT argument for E2E transformers which are configured for in-place transformation. This is the buffer where the E2E transformer places its output data. If the E2E

If the E2E transformer uses in-place transformation and has a headerLength different from 0, the output data of the previous

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be stored by the

transformer is configured for in-place transformation, it also contains

A runtime error occured, safety properties could not be checked and

inputBuffer This argument only exists for E2E transformers configured for out-

transformer begin at position headerLength.

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR):

via the RTE.

its input data.

transformer.

0x00 (E\_OK):

Function performed successfully.

no output data could be produced.

The return codes of E2EXf\_<transformerId> are specified in TransformerTypes, see

*Description* Protects the array/buffer to be transmitted, using the in-place transformation.

*(out)* bufferLength Used length of the buffer

inputBuffer Length

*Parameters* 

*Parameters* 

*Return value* uint8

*Available via* E2EXf.h

ASWS Transformer General.

**[SWS\_E2EXf\_00034]**⌈

*Service* 

*Syntax*

**8.3.2 E2EXf\_Inv\_<transformerId>**

*Name* E2EXf\_Inv\_<transformerId>

Fields],

uint8\* buffer,

uint32\* bufferLength,

⌋(RS\_E2E\_08538)

*(inout)* buffer

Used for profiles PXXm.

(in the inputBuffer argument).

59 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeader

[E2EXf\_CSTransactionHandleType\* csTransactionHandle],

uint8 E2EXf\_Inv\_<transformerId> (

Optional pointer to the function that shall be used to extract relevant protocol header fields of the serializing transformer in the transformer

This argument only exists for E2E transformers configured for out-ofplace transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL

This argument holds the length of the transformer's input data (in the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, the

This argument is only an INOUT argument for E2E transformers, which are configured for in-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by the transformer with its output. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer,

This argument is only an OUT argument for E2E transformers

the RTE, where the transformed data has to be stored by the

configured for out-of-place transformation. It is the buffer allocated by

Optional pointer to the E2E transaction handle for the C/S method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at the server side via

The high nibble represents the state of the E2E state machine, the

low nibble represents the status of the last E2E check. For the following return codes, please see SWS Transformer

it will hand over a NULL pointer to the transformer.

[const uint8\* inputBuffer], uint32 inputBufferLength

chain.

Used for profiles PXXm

pointer to the transformer.

length will be equal to 0.

transformer.

the RTE.

General:

Used for profiles PXXm

bufferLength Used length of the output buffer.

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

extract Protocol HeaderFields

inputBuffer

inputBuffer Length

csTransaction Handle

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return* 

*value* uint8

*(inout)* buffer

*(in)*

*[hex]* 0x04

60 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

0x00 (E\_OK) This means VALID\_OK 0x01 (E\_SAFETY\_VALID\_REP) 0x02 (E\_SAFETY\_VALID\_SEQ) 0x03 (E\_SAFETY\_VALID\_ERR) 0x05 (E\_SAFETY\_VALID\_NND) 0x20 (E\_SAFETY\_NODATA\_OK) 0x21 (E\_SAFETY\_NODATA\_REP) 0x22 (E\_SAFETY\_NODATA\_SEQ) 0x23 (E\_SAFETY\_NODATA\_ERR) 0x25 (E\_SAFETY\_NODATA\_NND)

0x30 (E\_SAFETY\_INIT\_OK) 0x31 (E\_SAFETY\_INIT\_REP) 0x32 (E\_SAFETY\_INIT\_SEQ) 0x33 (E\_SAFETY\_INIT\_ERR) 0x35 (E\_SAFETY\_INIT\_NND) 0x40 (E\_SAFETY\_INVALID\_OK) 0x41 (E\_SAFETY\_INVALID\_REP) 0x42 (E\_SAFETY\_INVALID\_SEQ) 0x43 (E\_SAFETY\_INVALID\_ERR) 0x45 (E\_SAFETY\_INVALID\_NND)

0x77 (E\_SAFETY\_SOFT\_RUNTIMEERROR)

could be produced nonetheless.

E\_E2E\_HARD\_SAFETY\_ERR

*Description* Checks the received data. If the data can be used by the caller, then the function

The return codes of E2EXf\_Inv\_<transformerId> are specified in TransformerTypes,

could be produced.

returns E\_OK.

*Available* 

*via* E2EXf.h

see ASWS Transformer General.

⌋(RS\_E2E\_08538)

**8.3.3 E2EXf\_Init**

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

Add the following function:

*Service Name* E2EXf\_Init

)

void E2EXf\_Init (

const E2EXf\_ConfigType\* config

**[SWS\_E2EXf\_00035]**⌈

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

A runtime error occured, safety properties could not be checked (state or status cannot be determined) but non-protected output data

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked and no output data

61 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*(in)* config Pointer to a selected configuration structure, in the post-build-selectable

variant. NULL in link-time variant.

Initializes the state of the E2E Transformer. The main part of it is the initialization of the E2E library state structures, which is done by calling all init-functions from E2E

void E2EXf\_DeInit (

void

)

*Description* Deinitializes the E2E transformer.

*Parameters* 

*Description*

*(out)* None

*Return value* None

*Available via* E2EXf.h

⌋(RS\_E2E\_08538)

**8.3.4 E2EXf\_DeInit**

**[SWS\_E2EXf\_00138]**⌈

⌋(RS\_E2E\_08538)

**[SWS\_E2EXf\_00036]**⌈

*Service ID [hex]* 0x00

*Syntax*

**8.3.5 E2EXf\_GetVersionInfo**

*Syntax*

library.

*Service Name* E2EXf\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* E2EXf.h

*Service Name* E2EXf\_GetVersionInfo

)

*Service ID [hex]* 0x02

62 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Std\_VersionInfoType\* versioninfo

void E2EXf\_GetVersionInfo (

*Sync/Async* Synchronous

*Reentrancy* Reentrant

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

E2E.h

*File Description*

CheckInit E2E.h Initializes the check state

**[SWS\_E2EXf\_00037]**⌈

<span id="page-62-0"></span>⌋(RS\_E2E\_08538)

<span id="page-62-1"></span>None

<span id="page-62-2"></span>None

*API Function*

E2E\_P01-

E2E\_P01-

E2E\_P01- Forward (draft)

63 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Tags:** atp.Status=draft

received message will be reconstruct on output data.

Protects data which is forwarded by using the E2E profile 01. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core

Check E2E.h Checks the Data received using the E2E profile 1. This includes CRC calculation, handling of Counter and Data ID.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Returns the version information of this module.

The function maps the check status of Profile 1 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 1 delivers a more fine-granular status, but this is not relevant for the E2E

Protects data which is forwarded by using the E2E profile 02. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 2 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 2 delivers a more fine-granular status, but this is not relevant for the E2E

includes checksum calculation, handling of sequence counter and Data ID.

Checks the Data received using the E2E profile 4. This includes CRC

Protects data which is forwarded by using the E2E profile 04. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 4 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 4 delivers a more fine-granular status, but this is not relevant for the E2E

Protects data which is forwarded by using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

E2E.h Protects the array/buffer to be transmitted using the E2E profile 1. This includes checksum calculation, handling of counter and Data ID.

Check E2E.h Check the array/buffer using the E2E profile 2. This includes checksum

calculation, handling of sequence counter and Data ID.

received message will be reconstruct on output data.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 2. This

calculation, handling of Counter and Data ID.

received message will be reconstruct on output data.

E2E\_P01- MapStatus-ToSM

E2E\_P01- Protect

E2E\_P01-

E2E\_P02-

E2E\_P02-

E2E\_P02- Forward (draft)

E2E\_P02- MapStatus-ToSM

E2E\_P02-

E2E\_P02-

E2E\_P04-

E2E\_P04-

E2E\_P04- Forward (draft)

E2E\_P04- MapStatus-ToSM

E2E\_P04m-

E2E\_P04m-Forward (draft)

Check E2E.h

E2E.h

E2E.h

E2E.h

state machine.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

reconstruct on output data. **Tags:** atp.Status=draft

state machine.

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

CheckInit E2E.h Initializes the check state

E2E.h

E2E.h

E2E.h

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

64 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The function maps the check status of Profile 4m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 4m delivers a more fine-granular status, but this is not relevant for the E2E

Protects the array/buffer to be transmitted using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type,

Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S

includes checksum calculation, handling of counter and Data ID.

Checks the Data received using the E2E profile 5. This includes CRC

Protects data which is forwarded by using the E2E profile 05. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 5 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 5 delivers a more fine-granular status, but this is not relevant for the E2E

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

received message will be reconstruct on output data.

E2E.h Protects the array/buffer to be transmitted using the E2E profile 5. This

includes checksum calculation, handling of counter.

E2E\_P04m-MapStatus-ToSM

E2E\_P04m-

E2E\_P04m-ProtectInit

E2E\_P04m-

E2E\_P04m-Source-Check

E2E\_P04-

E2E\_P04-

E2E\_P05-

E2E\_P05-

E2E\_P05- Forward (draft)

E2E\_P05- MapStatus-ToSM

E2E\_P05- Protect

E2E\_P05-

E2E\_P06-

Check E2E.h

Protect E2E.h

SinkCheck E2E.h

E2E.h

E2E.h

state machine.

E2E.h Initializes the protection state.

and Source ID.

and Source ID.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

E2E.h

E2E.h

Message Result, and Source ID.

communication at the server).

communication at the client).

calculation, handling of Counter.

**Tags:** atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 4. This

65 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Check E2E.h Checks the Data received using the E2E profile 6. This includes CRC

calculation, handling of Counter.

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

received message will be reconstruct on output data.

E2E.h Protects the array/buffer to be transmitted using the E2E profile 6. This

Checks the Data received using the E2E profile 7. This includes CRC

Protects data which is forwarded by using the E2E profile 07. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 7 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 7 delivers a more fine-granular status, but this is not relevant for the E2E

Protects data which is forwarded by using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be

The function maps the check status of Profile 7m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 7m delivers a more fine-granular status, but this is not relevant for the E2E

Protects the array/buffer to be transmitted using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

includes checksum calculation, handling of counter.

received message will be reconstruct on output data.

calculation, handling of Counter and Data ID.

Protects data which is forwarded by using the E2E profile 06. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 6 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 6 delivers a more fine-granular status, but this is not relevant for the E2E

E2E\_P06-

E2E\_P06- Forward (draft)

E2E\_P06- MapStatus-ToSM

E2E\_P06- Protect

E2E\_P06-

E2E\_P07-

E2E\_P07-

E2E\_P07- Forward (draft)

E2E\_P07- MapStatus-ToSM

E2E\_P07m-

E2E\_P07m-Forward (draft)

E2E\_P07m-MapStatus-ToSM

E2E\_P07m-

E2E\_P07m-

Protect E2E.h

Check E2E.h

CheckInit E2E.h Initializes the check state

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

reconstruct on output data. **Tags:** atp.Status=draft

Message Result, and Source ID.

state machine.

state machine.

ProtectInit E2E.h Initializes the protection state.

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

CheckInit E2E.h Initializes the check state

E2E.h

E2E.h

E2E.h

E2E.h

E2E.h

E2E.h

66 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S

includes checksum calculation, handling of counter and Data ID.

Checks the Data received using the E2E profile 08. This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated

Protects data which is forwarded by using the E2E profile 08. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 08 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 08 delivers a more fine-granular status, but this is not relevant for the E2E

Protects data which is forwarded by using the E2E profile 08m. This includes checksum calculation, handling of counter and Data ID. Detected

The function maps the check status of Profile 08m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 08m delivers a more fine-granular status, but this is not relevant for

Protects the array/buffer to be transmitted using the E2E profile 08m. This includes CRC calculation, handling of counter, Data ID, Message Type,

Errors of received message will be reconstruct on output data.

67 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E\_P07m-

E2E\_P07m-Source-Check

E2E\_P07-

E2E\_P07-

E2E\_P08-

E2E\_P08-

E2E\_P08- Forward (draft)

E2E\_P08- MapStatus-ToSM

E2E\_P08m-

E2E\_P08m-Forward (draft)

E2E\_P08m-MapStatus-ToSM

E2E\_P08m-

E2E\_P08m-

Protect E2E.h

Check E2E.h

SinkCheck E2E.h

E2E.h

and Source ID.

and Source ID.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

CheckInit E2E.h Initializes the check state

ProtectInit E2E.h Initializes the protection state.

E2E.h

E2E.h

E2E.h

E2E.h

communication at the server).

communication at the client).

state of the communication link.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the E2E state machine.

Message Result and Source ID.

state machine.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 7. This

received message will be reconstruct on output data.

Checks the Data received using the E2E profile 8m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

Checks the Data received using the E2E profile 8m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of

includes checksum calculation, handling of counter and Data ID.

Checks the Data received using the E2E profile 11. This includes CRC

Protects data which is forwarded by using the E2E profile 11. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 11 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status, but this is not relevant for the E2E

Checks the Data received using the E2E profile 22. This includes CRC

Protects data which is forwarded by using the E2E profile 22. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

which can be used by E2E state machine check function. The E2E Profile

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

E2E.h The function maps the check status of Profile 22 to a generic check status,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

received message will be reconstruct on output data.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 11. This includes checksum calculation, handling of counter.

calculation, handling of Counter.

**Tags:** atp.Status=draft

communication at the server).

C/S communication at the client).

calculation, handling of Counter.

**Tags:** atp.Status=draft

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

E2E.h

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 08. This

E2E\_P08m-

E2E\_P08m-Source-Check

E2E\_P08-

E2E\_P08-

E2E\_P11-

E2E\_P11-

E2E\_P11- Forward (draft)

E2E\_P11- MapStatus-ToSM

E2E\_P11-

E2E\_P11-

E2E\_P22-

E2E\_P22-

E2E\_P22- Forward (draft)

E2E\_P22- MapStatus-ToSM

Check E2E.h

Check E2E.h

SinkCheck E2E.h

E2E.h

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state

E2E.h

E2E.h

68 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

received message will be reconstruct on output data.

22 delivers a more fine-granular status, but this is not relevant for the E2E

Checks the Data received using the E2E profile 44. This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated

Protects data which is forwarded by using the E2E profile 44. This includes checksum calculation, handling of counter and Data ID. Detected Errors of

The function maps the check status of Profile 44 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 44 delivers a more fine-granular status, but this is not relevant for the E2E

Protects data which is forwarded by using the E2E profile 44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will

The function maps the check status of Profile 44m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 44m delivers a more fine-granular status, but this is not relevant for

Checks the Data received using the E2E profile 44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

Checks the Data received using the E2E profile 44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of

includes checksum calculation, handling of counter and Data ID.

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 22. This includes checksum calculation, handling of counter.

received message will be reconstruct on output data.

state of the communication link.

**Tags:** atp.Status=draft

be reconstruct on output data. **Tags:** atp.Status=draft

the E2E state machine.

communication at the server).

C/S communication at the client).

state machine.

state machine.

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the check state.

CheckInit E2E.h Initializes the check state

ProtectInit E2E.h Initializes the protection state.

E2E.h

E2E.h

E2E.h

E2E.h

E2E.h

E2E\_P22-

E2E\_P22-

E2E\_P44-

E2E\_P44-

E2E\_P44- Forward (draft)

E2E\_P44- MapStatus-ToSM

E2E\_P44m-

E2E\_P44m-Forward (draft)

E2E\_P44m-MapStatus-ToSM

E2E\_P44m-

E2E\_P44m-

E2E\_P44m-Source-Check

E2E\_P44-

SinkCheck E2E.h

Check E2E.h

69 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Protect E2E.h Protects the array/buffer to be transmitted using the E2E profile 44. This

Checks the communication channel. It determines if the data can be used for safety-related application, based on history of checks performed by a

corresponding E2E\_P0XCheck() function.

E2E\_P44-

E2E\_SM-

E2E\_SM-

None

None

Check E2E.h

⌋(RS\_E2E\_08538)

**8.6.2 Optional Interfaces**

**8.6.3 Configurable interfaces**

ProtectInit E2E.h Initializes the protection state.

CheckInit E2E.h Initializes the state machine.

70 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-70-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>( [<instance>], <data> ,

[<transformerError>])

**Figure 9-1: E2EXf**

<span id="page-70-1"></span>**9.1 Protect – E2EXf\_<transformerId>**

«module» Rte

SWC SomeIpXf E2EXf «module»

SomeIpXf\_<transformerId>( )

E2EXf\_<transformreId>( )

71 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

AUTOSAR CP R21-11

E2E

E2E\_Protect( )

«module» Com

E2E\_PXXMapStatusToSM( )

E2E\_CheckSM( )

E2E\_PXXCheck( )

<span id="page-71-0"></span>**9.2 Check – E2EXf\_Inv\_<transformerId>**

«module» Rte

SWC SomeIpXf E2EXf

SomeIpXf\_Inv\_<transformerId>( ): ser\_ret

E2EXf\_Inv\_<transformerId>( ): e2e\_ret

**Figure 9-2: E2EXf\_Inv**

Rte\_Read\_<p>\_<o>([<instance>], <data>, [<transformerError>]): Std\_ReturnType

[ret == E\_OK]:consume data

72 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

AUTOSAR CP R21-11

«module» E2E

«module» Com

«module» E2E *(from E2E)*

<span id="page-72-0"></span>**9.3 E2E For Methods**

Client Application «module»

remote method call()

Remote method call is asynchronous. Client application is not blocked during remote method execution. Synchronous call is not

possible.

**9.3.1 E2E Protected Method Call**

Rte *(from Rte)*

SomeIpXf\_<transformerId>()

E\_OK()

result()

E2EXf\_<transformerId>()

«module» SomeIpXf *(from SomeIpXf)* «module» E2EXf

*(from E2EXf)*

Send E2E protected method message over network

E\_OK()

E2E\_Protect()

Send()

**Figure 9-3: Send E2E Protected Method Call**

RTE\_E\_OK()

73 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The SWC calls a remote method which is executed somewhere else. This is an asynchronous call. The client application is not blocked when the remote method is executed at the remote side. The call by client application is first handled by RTE. This call is E2E protected before it is sent remote where it is executed. So RTE calls the SomeIp transformer for serializing and then the E2E transformer for adding E2E

protection. The E2E protected message is sent over a network to its destination.

AUTOSAR CP R21-11

«module» Com *(from Com)*

«module» SomeIpXf *(from SomeIpXf)*

«module» E2E *(from E2E)*

«module» E2EXf *(from E2EXf)*

**9.3.2 Receive E2E Protected Call**

Remote method call(RTE\_ComCBK)

«module» Com *(from Com)* «module» Rte *(from Rte)*

alt

[E2E OK]

[E2E error (f.e. CRC fault)]

No retrieval (negative result)

result()

E2EXf\_<transformerId>()

E2EXf\_Inv\_<transformerId>()

**Figure 9-4: Receive E2E Protected Method Call**

Send response message to caller()

is called or not. In case of an E2E error there is no call.

serialized and E2E protected before it is sent back.

74 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

In both cases (E2E error/no E2E error) a response message is set up and also

The E2E protected message comes in at COM and is forwarded to RTE. RTE calls E2E transformer to check for E2E errors and then – if there is not E2E error - SomeIp transformer for deserializing. The result of the E2E check decides if the remote function

E2E\_Protect()

E\_OK()

SomeIpXf\_<transformerId>()

invoke publisher server(Get()/Set())

E\_OK()

E\_OK()

SomeIpXf\_Inv\_<transformerId>()

E2E\_Check()

Result of E2E check()

AUTOSAR CP R21-11

Publisher application

«module» E2E

«module» E2EXf

«module» Com

*(from Com)*

E2EXf\_Inv<transformerId>()

E2E result()

Response to remote method call()

*(from E2EXf)*

E2E\_Check()

E2E result()

E\_OK()

SomeIpXf\_Inv<transformerId>()

*(from E2E)*

75 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

error the client application can use the result values (positive result).

The E2E protected response message comes in at COM and is forwarded to RTE. RTE calls E2E transformer and then SomeIp transformer to check for E2E errors. In case of an E2E error a negative result is provided to client application. So the client application is informed that no valid value is returned from remote. In case of no E2E

**9.3.3 Response to an E2E Protected Call** 

Rte

*(from Rte)*

Asynch Server Call Event NOT\_OK

Asynch Server Call Event OK

No result received

Timeout()

provide positive result()

provide negative result()

Client Application «module»

Some time passes until a response from publisher application arrives.

remote method call()

Deserialization by transformers.

alt [E2E error]

[E2E ok]

[timeout]

**Figure 9-5: Response to an E2E Protected Method Call**

AUTOSAR CP R21-11

«module» SomeIpXf *(from SomeIpXf)*

«module» E2E *(from E2E)*

E\_OK()

E2E\_Protect()

«module» E2EXf *(from E2EXf)*

E\_OK()

Send()

«module» SomeIpXf *(from SomeIpXf)*

E2EXf\_<transformerId>()

result()

<span id="page-75-0"></span>**9.4 E2E For Events**

Publisher application

In case one transformer reports an error no

E\_OK()

message is sent.

**9.4.1 Send an E2E Protected Event**

RTE\_send (send event)

«module» Rte *(from Rte)*

E\_OK()

SomeIpXf\_<transformerId>()

**Figure 9-6: Send an E2E Protected Event**

76 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Here we have the publisher subscriber pattern. When there was an update of a field then all subscribers shall receive an update message. RTE calls SomeIp transformer (serialization) and E2E transformer for protection. The E2E protected event message

is sent over network. This procedure is repeated for all subscribers to the field.

An event is be sent to all subscribers. This is done in a loop over all subscribers.

AUTOSAR CP R21-11

«module» Com *(from Com)*

Send event over network

«module» E2E

«module» E2EXf

«module» SomeIpXf

*(from SomeIpXf)*

*(from E2EXf)*

*(from E2E)*

E2E\_result()

E2E\_Check()

**9.4.2 Receive an E2E Protected Event**

«module» Com

*(from Com)*

«module» Rte

*(from Rte)*

Com\_ReceiveSignal()

Rte\_Read(ReceivedSignal)

E\_OK()

RTE\_ComCbk()

**Figure 9-7: Receive an E2E Protected Event**

alt [E2E error]

[E2E OK]

No notification of subscriber

E\_OK()

E2E\_result()

E2EXf\_<transformerId>()

SomeIpXf\_<transformerId>()

subscriber gets the updated value of the field.

77 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The E2E protected event comes in at COM. RTE retrieves the message, calls E2E transformer to check if there was an E2E error and SomeIp Tranformer if there is no E2E error. In case of error the subscriber is not updated, in case of no E2E error the

Notification of subscriber()

AUTOSAR CP R21-11

Subscriber application

<span id="page-77-0"></span>**10 Configuration specification**

used for the generation of E2E transformer:

protection, e.g. IDs, counters)

set to E2EXf.⌋(SRS\_BSW\_00159)

implementing BswModuleEntry entities).

There is no module specific ECU configuration for E2E Transformer. The following is

1. Options defined in TPS System Template (defining functional options related to

2. Options defined in TPS Software Component template (defining options for

3. Options defined in ASWS Transformer General (Mapping of TransformationTechnology entities of a DataTransformation to the

**[SWS\_E2EXf\_00156]**⌈The apiServicePrefix of the E2E Transformer's EcuC shall be

specific ports that override options defined in TPS System Template)

78 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-78-0"></span>**11 Not applicable requirements**

specification.⌋( SWS\_Xfrm\_00071)

**[SWS\_E2EXf\_NA\_00001]**⌈ These requirements are not applicable to this

79 of 79 Document ID 650: AUTOSAR\_SWS\_E2ETransformer