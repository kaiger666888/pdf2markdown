• API Table generation completed

• Rewording of "Orthogonal" to "Outside"

• Specifications added regarding the descriptions of Allocator Usages

• Specifications added regarding the supported Encodings for Strings

• Initial release (previously part of [\[1\]](#page-9-0))

• Editorial changes

for better clarity

Specification of Language

types

**Document Change History**

1 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Binding for modeled AP data

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 994

data types

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

data types

[1 Introduction](#page-4-0) 5

[2 Abbreviations and Terms](#page-7-0) 8

[3 Related documentation](#page-9-1) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional Specification](#page-13-0) 14

[7.1 C++](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 CppImplementationDataType](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [7.1.1.1 StdCppImplementationDataType](#page-15-0) . . . . . . . . . . . . 16

> [7.1.1.1.1 Header File Generation](#page-16-0) . . . . . . . . . . . . . . 17 [7.1.1.1.2 Primitive Data Type](#page-17-0) . . . . . . . . . . . . . . . . 18 [7.1.1.1.3 String Data Type](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.1.1.1.3.1 String Encoding](#page-19-0) . . . . . . . . . . . . . . 20 [7.1.1.1.4 Array Data Type](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [7.1.1.1.5 Vector Data Type](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.1.1.1.6 Structure Data Type](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.1.1.1.7 Enumeration Data Type](#page-26-0) . . . . . . . . . . . . . . 27 [7.1.1.1.8 Associative Map Data Type](#page-28-0) . . . . . . . . . . . . 29 [7.1.1.1.9 Variant Data Type](#page-29-0) . . . . . . . . . . . . . . . . . 30 [7.1.1.1.10 Type Alias](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31

[7.1.1.2 CustomCppImplementationDataType](#page-30-1) . . . . . . . . . . 31

[8 API specification](#page-32-0) 33

[A Mentioned Manifest Elements](#page-33-0) 34

[B Specification Item evolution compared to AUTOSAR R20-11](#page-47-0) 48

[C Change History](#page-49-0) 50

3 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[R21-11](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [C.1.1 Added Specification Items in R21-11](#page-49-2) . . . . . . . . . . . . . . . 50

[C.1 Change History of this document according to AUTOSAR Release](#page-49-1)

[7.1.1.2.1 Custom Allocator](#page-31-0) . . . . . . . . . . . . . . . . . 32

[3.1 Input documents & related standards and norms](#page-9-2) . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Adaptive Platform Data Types](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Language Bindings](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Methodology](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

data types

[C.1.2 Changed Specification Items in R21-11](#page-50-0) . . . . . . . . . . . . . 51 [C.1.3 Deleted Specification Items in R21-11](#page-50-1) . . . . . . . . . . . . . . 51

[R22-11](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [C.2.1 Added Specification Items in R22-11](#page-51-1) . . . . . . . . . . . . . . . 52 [C.2.2 Changed Specification Items in R22-11](#page-51-2) . . . . . . . . . . . . . 52 [C.2.3 Deleted Specification Items in R22-11](#page-52-0) . . . . . . . . . . . . . . 53

[R23-11](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [C.3.1 Added Specification Items in R23-11](#page-53-1) . . . . . . . . . . . . . . . 54 [C.3.2 Changed Specification Items in R23-11](#page-53-2) . . . . . . . . . . . . . 54 [C.3.3 Deleted Specification Items in R23-11](#page-54-0) . . . . . . . . . . . . . . 55 [C.3.4 Added Constraints in R23-11](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [C.3.5 Changed Constraints in R23-11](#page-54-2) . . . . . . . . . . . . . . . . . 55 [C.3.6 Deleted Constraints in R23-11](#page-55-0) . . . . . . . . . . . . . . . . . . 56

[C.2 Change History of this document according to AUTOSAR Release](#page-51-0)

[C.3 Change History of this document according to AUTOSAR Release](#page-53-0)

4 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

<span id="page-4-0"></span>**1 Introduction**

ter *"Data Type"*.

<span id="page-4-1"></span>**1.1 Adaptive Platform Data Types**

[Adaptive Platform Interface](#page-7-1)s.

The AUTOSAR data type model defined in [\[2\]](#page-9-3) allows varying levels of granularity for specifying data types. The fundamentals of AUTOSAR data types are described in [\[3\]](#page-9-4) chapter *"Data Types"* and further specialized for the Adaptive Platform (AP) in [\[4\]](#page-9-5) chap-

This specification is **not** concerned with [ApplicationDataType](#page-33-1)s, it is **only** concerned with concrete sub-classes of [AbstractImplementationDataType](#page-33-2) - it is at

In general, the data types are used by typed sub-classes of [PortInterface](#page-44-0) which model a particular function, e.g. [ServiceInterface](#page-45-0). Interface elements of these sub-classes of [PortInterface](#page-44-0) may reference [AutosarDataPrototype](#page-34-0)s, further typed by concrete sub-classes of [AutosarDataType](#page-34-1)s; specifically, as stated in [\[3\]](#page-9-4)

Figure [1.1](#page-5-2) shows on meta-model level the usage of [AutosarDataPrototype](#page-34-0)s in

5 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

this point in the data type model that the [Language Binding](#page-8-0) is selected.

these are "Application" level and "Implementation" level data types.

data types

Communication Persistency

PortInterface

 -

 -

 

+ hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

+event 0..\* +dataElement 0..\*

«atpVariation,atpSplitable» 0..\* +field

ServiceInterface

«atpVariation,atpSplitable»

+ majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

> AtpStructureElement Identifiable

> > ArgumentDataPrototype

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

+ direction: ArgumentDirectionEnum [0..1]

<span id="page-5-0"></span>**1.2 Language Bindings**

<span id="page-5-1"></span>**1.3 Methodology**

1

insert "other" [Language Binding](#page-8-0)s.

This specification documents the generation/serialization[1](#page-5-3)

can be processed by a compiler/interpreter of the bound language.

+argument 0..\* {ordered}

«atpVariation,atpSplitable»

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation,atpSplitable» +method 0..\*

DataPrototype

«isOfType» +type 0..1

{redefines atpType}

AutosarDataPrototype

<span id="page-5-2"></span>**Figure 1.1: AUTOSAR data type usage in Adaptive Interfaces**

While the primary focus of the AP is targeted towards a [C++ Language Binding](#page-7-2) [\(](#page-13-1) [7.1\)](#page-13-1), the chapter structure of the document allows for future versions to seamlessly

"modeled" Implementation Data Types to actual "language level" Data Types which

<span id="page-5-3"></span>the term "serialization" should not be mixed with (de-)serialization in the context of Communication

6 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

VariableDataPrototype Field

--- 

-

 -

-

data types

AtpBlueprint AtpBlueprintable

0..\*

+dataTypeForSerialization

AbstractImplementationDataType

rules for transforming AP

ARElement AtpType AutosarDataType

PersistencyInterfaceElement PersistencyDataElement

AUTOSAR AP R23-11

PersistencyKeyValueStorageInterface

PersistencyInterface

The general workflow step is described in *"Adaptive Software Generated Item"* in [\[5\]](#page-9-6); Figure [1.2](#page-6-0) shows a very general workflow step for generation of data types from an [Adaptive Platform Interface](#page-7-1). Each "language specific" binding will have a

<span id="page-6-0"></span>**Figure 1.2: Methodology: Generic Language Binding generation**

This specification is not concerned with the implementation details of an [ARA Lan](#page-7-3)[guage Binding Generator](#page-7-3), rather, the rules which an [ARA Language Binding](#page-7-3)

<span id="page-6-1"></span>**[SWS\_LBAP\_00037]**{DRAFT} **Principle of an [ARA Language Binding Genera](#page-7-3)[tor](#page-7-3)** dThe [ARA Language Binding Generator](#page-7-3) is responsible for generating the Lanaguage Binding artifacts. These include data type declarations derived from the referenced [AbstractImplementationDataType](#page-33-2)s of the [Adaptive Plat-](#page-7-1)

7 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[Generator](#page-7-3) must observe during generation/serialization.

[form Interface](#page-7-1)s.c*()*

"language specific" approach, and thus a respective chapter in this specification.

data types

The main list of terms and abbreviations are defined in [\[6\]](#page-9-7). The following tables contain the list of terms and abbreviations used in the scope of this document which are not already defined in [\[6\]](#page-9-7) along with the spelled-out meaning of each of the abbreviations.

**Table 2.1: Abbreviations used in the scope of this Document**

Allocator A language specific object responsible for (de-

"other" platform).

<span id="page-7-5"></span>ing).

(version according to [\[RS\\_AP\\_00114\]](#page-12-1)).

Hereafter referred to as the **Generator**.

<span id="page-7-6"></span>(version according to [\[RS\\_AP\\_00114\]](#page-12-1)).

<span id="page-7-2"></span>(version according to [\[RS\\_AP\\_00114\]](#page-12-1)).

the implementation language is C++.

<span id="page-7-7"></span><span id="page-7-4"></span>[guage Binding Generator](#page-7-3).

C++ Bound Interface An [Adaptive Platform Interface](#page-7-1) which transi-

C++ Compound Type See chapter *"Compound types"* in ISO/IEC 14882

C++ Fundamental Type See chapter *"Fundamental types"* in ISO/IEC 14882

C++ Language Binding A [Language Binding](#page-8-0) in which the modeled repre-

Comparator A language specific [Functor](#page-8-1) responsible for binary

5

8 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

comparison.

)allocation, (de-)initialization and ultimately limit impositions in memory/storage. C++ allocators must satisfy the requirements for an *Allocator* in ISO/IEC 14882

A workflow tool (e.g. a script) with the purpose to read- /parse an ARXML model of data types in an [Adap](#page-7-1)[tive Platform Interface](#page-7-1) and generate a corresponding language specific representation thereof.

A typed (concrete) sub-class of [PortInterface](#page-44-0) bound to the Adaptive Platform (in contrast to an

A generated C++ header file created by an [ARA Lan-](#page-7-3)

tively references a [CppImplementationDataType](#page-38-0) in it's usage (in contrast to an "other" language bind-

sentation is a [CppImplementationDataType](#page-38-0) and

<span id="page-7-0"></span>**2 Abbreviations and Terms**

Abbreviation Meaning

Term Meaning

- -

ARA Language Binding

Adaptive Platform Inter-

CppImplementation-Types Header File

<span id="page-7-3"></span>Generator

<span id="page-7-1"></span>face

data types

or executable. In C++ this is wrapped in std::function - ISO/IEC 14882 (version according to [\[RS\\_AP\\_00114\]](#page-12-1))

<span id="page-8-0"></span>tation on one side is selected (or bound) to a specific programming language on another side. In the context of this document a modeled representation is bound to

4

<span id="page-8-1"></span>Functor A language specific object which is treated as callable

Language Binding A language binding is the point in which a represen-

a implementation language **Table 2.2: Terms used in the scope of this Document**

9 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Term Meaning

data types

<span id="page-9-1"></span>**3 Related documentation**

<span id="page-9-3"></span>[2] Meta Model

<span id="page-9-7"></span>[6] Glossary

<span id="page-9-0"></span>[1] Specification of Communication Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-9-8"></span>[7] Requirements on Communication Management

AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-9-9"></span>[8] General Requirements specific to Adaptive Platform

<span id="page-9-12"></span>[11] Specification of Platform Types for Adaptive Platform

<span id="page-9-13"></span>[12] ISO/IEC 14882:2014, Information technology – Programming languages – C++

10 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-9-4"></span>[3] Software Component Template

<span id="page-9-6"></span>[5] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_RS\_General

<span id="page-9-11"></span>[10] Specification of Adaptive Platform Core

AUTOSAR\_AP\_SWS\_PlatformTypes

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_AP\_SWS\_Core

<span id="page-9-10"></span>[9] Main Requirements

<https://www.iso.org>

<span id="page-9-5"></span>[4] Specification of Manifest

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-9-2"></span>**3.1 Input documents & related standards and norms**

data types

• Although future versions of this specification may add further [Language Bind](#page-8-0)[ing](#page-8-0)s, the primary focus of the AP (and therefore this specification) is a binding to

11 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-1"></span>**4.1 Limitations**

the C++ language.

data types

<span id="page-11-0"></span>**5 Dependencies to other modules**

to other FCs.

LBAP is not an AUTOSAR Functional Cluster (FC) and therefore has no dependencies

12 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

[\[SWS\\_LBAP\\_00005\]](#page-17-1) [\[SWS\\_LBAP\\_00006\]](#page-18-1) [\[SWS\\_LBAP\\_00008\]](#page-20-1) [\[SWS\\_LBAP\\_00010\]](#page-23-1) [\[SWS\\_LBAP\\_00011\]](#page-24-0) [\[SWS\\_LBAP\\_00012\]](#page-25-0) [\[SWS\\_LBAP\\_00013\]](#page-29-1) [\[SWS\\_LBAP\\_00015\]](#page-18-2) [\[SWS\\_LBAP\\_00017\]](#page-21-1) [\[SWS\\_LBAP\\_00018\]](#page-22-0) [\[SWS\\_LBAP\\_00023\]](#page-28-1) [\[SWS\\_LBAP\\_00024\]](#page-28-2) [\[SWS\\_LBAP\\_00026\]](#page-30-2) [\[SWS\\_LBAP\\_00027\]](#page-26-1) [\[SWS\\_LBAP\\_00028\]](#page-26-2) [\[SWS\\_LBAP\\_00035\]](#page-16-1) [\[SWS\\_LBAP\\_00047\]](#page-31-1) [\[SWS\\_LBAP\\_00048\]](#page-23-2)

[\[SWS\\_LBAP\\_00049\]](#page-30-3)

[\[SWS\\_LBAP\\_00033\]](#page-16-2)

The following tables reference requirements specified in [\[7\]](#page-9-8), [\[8\]](#page-9-9), [\[9\]](#page-9-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement, this means that this requirement is not fulfilled by this document.

<span id="page-12-5"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_LBAP\\_00039\]](#page-19-2) [\[SWS\\_LBAP\\_00040\]](#page-19-3)

**Table 6.1: RequirementsTracing**

13 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

**Requirement Description Satisfied by**

<span id="page-12-4"></span><span id="page-12-3"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_LBAP\\_00005\]](#page-17-1) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_LBAP\\_00016\]](#page-19-1)

> shall provide a standardized header file structure for each service.

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-1"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14.

<span id="page-12-2"></span>**[RS\_CM\_00001]** The Communication Management

data types

LBAP is not an ARA Functional Cluster (FC) and therefore has no functional specification. Rather, in the following sub-chapters the serialization/binding rules are laid out how the data types in the AUTOSAR meta-model are transformed to the respective

As explained in [1.1,](#page-4-1) [AutosarDataType](#page-34-1)s referenced by elements of any [Adaptive](#page-7-1)

may be serialized/bound by a (generator/serializer) tool to an actual language bound

processed). The following sub-chapters specify the serialization rules for those [Lan-](#page-8-0)

This section describes the overall methodology and principles of the [ARA Language](#page-7-3) [Binding Generator](#page-7-3) for a binding to the C++ language; specifically, the version

In the context of this specification, any reference to C++ language level aspects, pertain

Figure [7.1](#page-14-1) shows the workflow steps for code generation for a [C++ Language Bind-](#page-7-2)

This is a more detailed pictorial view of the high-level AP workflow step *"Adaptive Software Generated Item"* in [\[5\]](#page-9-6) and thus the [Language Binding](#page-8-0) generation would typically be done together with the *other* generations in the context of this workflow step.

<span id="page-13-2"></span>the term "compilable" is used generically here (use the term "interpretable" if the [Language Bind-](#page-8-0)

14 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

(or as near to as compilable as possible if they shall be further post-

language specific representation for use in ARA applications and FCs.

• [PersistencyKeyValueStorageInterface](#page-44-1).[dataElement](#page-44-2)

stated in [\[RS\\_AP\\_00114\]](#page-12-1) specifies the C++ standards version for the AP.

to the ISO C++ standards version given by [\[RS\\_AP\\_00114\]](#page-12-1).

[ing](#page-7-2), other languages may have other workflows.

[ing](#page-8-0) implies an interpreter instead of a compiler)

<span id="page-13-0"></span>**7 Functional Specification**

[Platform Interface](#page-7-1), e.g.:

compilable[1](#page-13-2)

<span id="page-13-1"></span>**7.1 C++**

1

• [ServiceInterface](#page-45-0).[event](#page-45-1)

• [ServiceInterface](#page-45-0).[method](#page-45-2)

• [ServiceInterface](#page-45-0).[field](#page-45-3)

[guage Binding](#page-8-0)s supported by AUTOSAR.

data types

<span id="page-14-1"></span>**Figure 7.1: Methodology: C++ Language Binding generation**

The attribute [typeEmitter](#page-43-0) has an immediate direct influence on the behavior of the [ARA Language Binding Generator](#page-7-3) i.e. whether generation shall take place or

<span id="page-14-2"></span>**[SWS\_LBAP\_00002]**{DRAFT} **[ARA Language Binding Generator](#page-7-3) usage of [typeEmitter](#page-39-0)** dThe [ARA Language Binding Generator](#page-7-3) shall generate a corresponding [C++ Language Binding](#page-7-2) according to the rules defined in [TPS\_MANI\_-

<span id="page-14-3"></span>**[SWS\_LBAP\_00003]**{DRAFT} **ARA generator rejection of symbol clashes** dThe [ARA Language Binding Generator](#page-7-3) shall treat a potential symbol clash in a gen-

A symbol clash results from a generated [Language Binding](#page-8-0) containing > 1 C++

The basis for the C++ [Language Binding](#page-8-0) is the C++ data type representation in [\[4\]](#page-9-5) chapter *"CppImplementationDataType"*. The [CppImplementationDataType](#page-38-0) is the point in the AUTOSAR data type tree where the implementation of the data type be-

For the following sub-chapters, it is **essential** to have an understanding of the AUTOSAR data type model from the perspective of [CppImplementationDataType](#page-38-0)

15 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

01176], [TPS\_MANI\_01177] and [TPS\_MANI\_01212].c*()*

symbols in the same C++ namespace with same symbol name.

erated [Language Binding](#page-8-0) as an error.c*()*

<span id="page-14-0"></span>**7.1.1 CppImplementationDataType**

comes bound to the C++ language.

shown here in Figure [7.2.](#page-15-1)

not.

data types

DataPrototype AutosarDataPrototype

CppImplementationDataType

AbstractImplementationDataType

ARElement AtpType AutosarDataType

> AtpBlueprint AtpBlueprintable

«isOfType» +type 0..1 {redefines atpType}

CustomCppImplementationDataType StdCppImplementationDataType

Allocator + headerFile: String [0..1]

**Figure 7.2: CppImplementationDataType**

Further, [constr\_1578] in [\[4\]](#page-9-5) **must** be applied to all [CppImplementationDataType](#page-38-0)s in the following sub-chapters - this sets the necessary restriction of applicable [cate](#page-42-0)[gory](#page-42-0) to [CppImplementationDataType](#page-38-0) sub-element in the data type tree. The [Cp](#page-38-0)[pImplementationDataType](#page-38-0) is refined into two different sub-classes: [StdCppIm](#page-46-0)[plementationDataType](#page-46-0) and [CustomCppImplementationDataType](#page-40-0) and treated

The [StdCppImplementationDataType](#page-46-0) is the basis for [CppImplementation-](#page-38-0)[DataType](#page-38-0)s, where the exact C++ serialization shall be provided by an AUTOSAR

16 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

+allocator 0..1

+templateArgument

<span id="page-15-1"></span>+typeReference 0..1

differently by the [ARA Language Binding Generator](#page-7-3).

<span id="page-15-0"></span>**7.1.1.1 StdCppImplementationDataType**

defined code implementation in [\[10\]](#page-9-11).

ARElement

+namespace 0..\* {ordered}

+ headerFile: String [0..1] + typeEmitter: NameToken [0..1]

0..1

+ arraySize: PositiveInteger [0..1]

+templateType

CppTemplateArgument + category: CategoryString [0..1] + inplace: Boolean [0..1]

0..\* {ordered}

0..1

CppImplementationDataTypeElementQualifier

+ inplace: Boolean [0..1]

«atpVariation»

+typeReference

data types

AUTOSAR AP R23-11

CppImplementationDataTypeContextTarget

ImplementationProps + symbol: CIdentifier [0..1]

AbstractImplementationDataTypeElement CppImplementationDataTypeContextTarget CppImplementationDataTypeElement + isOptional: Boolean [0..1]

Referrable

+subElement 0..\* {ordered}

SymbolProps

+namespace 0..\* {ordered}

relative path of the [CppImplementationTypes Header File](#page-7-4) according to [{<namespace-derived-directory-path-lower>}](#page-16-3) up to but omitting the file extension, with all path components separated by

<span id="page-16-2"></span>**[SWS\_LBAP\_00033]**{DRAFT} **[CppImplementationDataType](#page-38-0)s Header Files: file**

<span id="page-16-4"></span>lower-case.

Note: [\[SWS\\_LBAP\\_00033\]](#page-16-2) obviously makes sense for [C++ Compound Type](#page-7-5)s, but it is accepted that this rule may be relaxed for simple types which resolve to [C++ Fun](#page-7-6)[damental Type](#page-7-6)s, i.e. it makes less sense to create an own C++ header (.h) for a

<span id="page-16-1"></span>**[SWS\_LBAP\_00035]**{DRAFT} **[CppImplementationDataType](#page-38-0)s Header Files**

5

17 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

• The path/file name of each [CppImplementationTypes Header File](#page-7-4) accordingly. • A multiple inclusion guard around the whole header file in each [CppImplementationTypes](#page-7-4)

as per [\[SWS\\_LBAP\\_00035\]](#page-16-1)

[{<shortname-lower>}](#page-16-4) [CppImplementationDataType](#page-38-0). [shortName](#page-45-4) converted to

an underscore, converted to upper-case.

<span id="page-16-8"></span><span id="page-16-7"></span>[CppImplementationDataType](#page-38-0). [namespace](#page-39-1) to construct the encapsulating C++ namespace hierarchy for the C++ data type inside the [CppImplementationTypes Header File](#page-7-4). For each [namespace](#page-39-1) in the **ordered** list: [namespace](#page-39-1)[N+1] shall be an inner namespace of

*Syntax:* [{<namespace-derived-directory-path-lower>}/](#page-16-3)impl\_type[\\_](#page-16-4)

#ifndef DIR\_FILENAME\_PATH\_TO\_TYPE\_H\_ #define DIR\_FILENAME\_PATH\_TO\_TYPE\_H\_

#endif // DIR\_FILENAME\_PATH\_TO\_TYPE\_H\_

*See also:* [TPS\_MANI\_01309], [TPS\_MANI\_01168], [SWS\_CORE\_90002]

*Syntax:* namespace {<hierarchical-namespace-list-lower>} *Description:* The generator shall use the [SymbolProps](#page-46-1) aggregated in the role

[namespace](#page-39-1)[N] converted to lower-case.

<span id="page-16-6"></span>[{<shortname-lower>}.](#page-16-4)h

[Header File](#page-7-4). [{<namespace-derived](#page-16-3)[directory-path-lower>](#page-16-3)

[{<namespace-derived-](#page-16-5)

<span id="page-16-0"></span>**7.1.1.1.1 Header File Generation**

**name and multiple inclusion guard** d

*Description:* The generator shall construct:

<span id="page-16-3"></span>[}](#page-16-3)

<span id="page-16-5"></span>[include>](#page-16-5) [}](#page-16-5)

...

*Kind:* Header File

*Descriptors:*

*Example:*

c*[\(RS\\_CM\\_00001\)](#page-12-2)*

simple using declaration.

**namespace hierarchy** d

*Scope:* –

*Kind:* namespace

data types

4

A Primitive CppImplementationDataType is classified by the [category](#page-42-0) at-

Models of [Primitive CppImplementationDataType](#page-17-2) should conform to [TPS\_-

<span id="page-17-1"></span>**[SWS\_LBAP\_00005]**{DRAFT} **Standardized [Primitive CppImplementation-](#page-17-2)[DataTypes](#page-17-2)s** dThe [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VALUE is al-

Since only a defined set of [StdCppImplementationDataType](#page-46-0)s with [cate](#page-42-0)[gory](#page-42-0)=VALUE are supported, the primitive C++ data types float, bool and double are supported in addition to chosen fixed width integer types defined in the C++

18 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

MANI\_03192] in [\[4\]](#page-9-5).

...

*See also:* [TPS\_MANI\_01168]

<span id="page-17-0"></span>**7.1.1.1.2 Primitive Data Type**

} } ...

lowed to have one of the following [shortName](#page-45-4)s:

<span id="page-17-3"></span>• int8\_t : see [SWS\_APT\_00001] in [\[11\]](#page-9-12),

<span id="page-17-4"></span>• int16\_t : see [SWS\_APT\_00004] in [\[11\]](#page-9-12),

<span id="page-17-5"></span>• int32\_t : see [SWS\_APT\_00007] in [\[11\]](#page-9-12),

<span id="page-17-6"></span>• int64\_t : see [SWS\_APT\_00010] in [\[11\]](#page-9-12),

<span id="page-17-7"></span>• uint8\_t : see [SWS\_APT\_00022] in [\[11\]](#page-9-12),

<span id="page-17-8"></span>• uint16\_t: see [SWS\_APT\_00025] in [\[11\]](#page-9-12),

<span id="page-17-9"></span>• uint32\_t: see [SWS\_APT\_00028] in [\[11\]](#page-9-12),

<span id="page-17-10"></span>• uint64\_t: see [SWS\_APT\_00031] in [\[11\]](#page-9-12),

• bool : see [SWS\_APT\_00049] in [\[11\]](#page-9-12),

• float : see [SWS\_APT\_00043] in [\[11\]](#page-9-12),

• double : see [SWS\_APT\_00046] in [\[11\]](#page-9-12),

c*[\(RS\\_AP\\_00114,](#page-12-1) [RS\\_AP\\_00122\)](#page-12-3)*

standard library header <cstdint>.

namespace n {

namespace n\_plus\_1 {

tribute of the [CppImplementationDataType](#page-38-0) set to VALUE.

<span id="page-17-2"></span>namespace n\_plus\_2 { ... }

data types

<span id="page-18-1"></span>**[SWS\_LBAP\_00006]**{DRAFT} **[Primitive CppImplementationDataType](#page-17-2) fixed width integers** dIf a [StdCppImplementationDataType](#page-46-0) with the [category](#page-42-0)=VALUE is referenced in a [C++ Bound Interface](#page-7-7), the C++ standard library header <cstdint> shall be included if the [StdCppImplementationDataType](#page-46-0) has one of the

<span id="page-18-2"></span>**[SWS\_LBAP\_00015]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==STRING without an [Allocator](#page-33-3),

19 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-18-3"></span>there shall exist a C++ type alias. The storage is managed by the default allocator

[CppImplementationDataType](#page-38-0). [shortName](#page-45-4)

following [shortName](#page-45-4)s:

• [int8\\_t](#page-17-3)

• [int16\\_t](#page-17-4)

• [int32\\_t](#page-17-5)

• [int64\\_t](#page-17-6)

• [uint8\\_t](#page-17-7)

• [uint16\\_t](#page-17-8)

• [uint32\\_t](#page-17-9)

• [uint64\\_t](#page-17-10)

<span id="page-18-0"></span>**7.1.1.1.3 String Data Type**

*Kind:* type alias

*Symbol:* [{<symbol-string>}](#page-18-3)

**==STRING without an [Allocator](#page-33-3)** d

*Scope:* namespace {<hierarchical-namespace-list-lower>}

std::allocator [\[12\]](#page-9-13).

*See also:* [TPS\_MANI\_03179], [SWS\_CORE\_03001]

*Syntax:* using [{<symbol-string>}](#page-18-3) = ara::core::String;

*Descriptors:* [{<symbol-string>}](#page-18-3) The symbol name of the type alias as given by

Example: string allocator=FALSE using T\_S = ara::core::String;

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

data types

<span id="page-19-1"></span>**[SWS\_LBAP\_00016]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==STRING with an [Allocator](#page-33-3),

**error**.

Since the usage of [ApplicationDataType](#page-33-1)s is not mandatory in AUTOSAR, it is

It should be noted: the encoding scheme used for the language binding is independent

<span id="page-19-2"></span>**[SWS\_LBAP\_00039]**{DRAFT} **Encoding of strings with a [baseTypeEncoding](#page-34-2)** dFor a [StdCppImplementationDataType](#page-46-0).[category](#page-42-0)==STRING with a corresponding [ApplicationDataType](#page-33-1).[category](#page-42-0)==STRING mapped via a [DataTypeMap](#page-41-0) and where that [ApplicationDataType](#page-33-1) has a [baseTypeEncoding](#page-34-2)=UTF-8, the gener-

<span id="page-19-3"></span>**[SWS\_LBAP\_00040]**{DRAFT} **Encoding of strings without a [baseTypeEncod](#page-34-2)[ing](#page-34-2)** dFor a [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)==STRING with no

20 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

necessary to stipulate the language binding behavior in both cases, where:

• [ApplicationDataType](#page-33-1)s are NOT used: [\[SWS\\_LBAP\\_00040\]](#page-19-3)

ated string shall explicitly contain a UTF-8 encoding.c*[\(RS\\_AP\\_00136\)](#page-12-5)*

• [ApplicationDataType](#page-33-1)s are used: [\[SWS\\_LBAP\\_00039\]](#page-19-2)

of the configured encoding scheme for the network binding.

// Example: string, allocator=TRUE using T\_BS = ara::core::BasicString< ns1::OuterAllocator<char, 100>

*See also:* [TPS\_MANI\_03188], [SWS\_CORE\_03000], [\[SWS\\_LBAP\\_00047\]](#page-31-1)

<span id="page-19-5"></span>[{<fq-allocator>}](#page-19-5) Fully namespace-qualified signature of the [Allocator](#page-33-3) where:

[Allocator](#page-33-3). [headerFile](#page-33-4)

[Allocator](#page-33-3). [namespace](#page-33-5)

• the C++ header file containing the allocator is given by

• the C++ namespace containng the allocator is given by

• the symbol name of the struct/class which provides the allocator implementation is given by [Allocator](#page-33-3). [shortName](#page-45-4) A type alias shall be generated for the allocator as per

[\[SWS\\_LBAP\\_00047\]](#page-31-1). If the [headerFile](#page-33-4) is not specified or does not exist, the generator shall terminate with an **error**. If the [namespace](#page-33-5) is not specified, the generator shall terminate with an

*Syntax:* using [{<symbol-string-alloc>}](#page-19-4) = ara::core::BasicString[<](#page-19-5)

*Descriptors:* [{<symbol-string-alloc>}](#page-19-4) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

<span id="page-19-4"></span>[{<fq-allocator>}<](#page-19-5)char> >;

there shall exist a C++ type alias.

**==STRING with an [Allocator](#page-33-3)** d

*Symbol:* [{<symbol-string-alloc>}](#page-19-4)

>;

*Scope:* namespace {<hierarchical-namespace-list-lower>}

*Kind:* type alias

*Example:*

c*[\(RS\\_AP\\_00127\)](#page-12-4)*

<span id="page-19-0"></span>**7.1.1.1.3.1 String Encoding**

data types

corresponding [ApplicationDataType](#page-33-1) with [category](#page-42-0)=STRING mapped via a [DataTypeMap](#page-41-0), the generated string shall assume to contain the platform specific char-

<span id="page-20-1"></span>**[SWS\_LBAP\_00008]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-array>}](#page-20-2) = ara::core::Array[<{<containerized-type>},](#page-20-3)

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==ARRAY, there shall exist a C++

[{<symbol-array>}](#page-20-2) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

[{<containerized-type>}](#page-20-3) The containerized type given by [CppImplementationDataType](#page-38-0). [templateArgument](#page-39-2). [templateType](#page-40-1). If the

over-complexity of generated code.

[}](#page-20-3) shall be the *type-id* as per [\[12\]](#page-9-13).

[{<max-num-elements>}](#page-20-4) Number of elements - defined by [arraySize](#page-38-1) 5

21 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

type representing the [category](#page-42-0) of the

<span id="page-20-3"></span>[CppImplementationDataType](#page-38-0). [templateArgument](#page-39-2). [templateType](#page-40-1) refers to a type which is the same as this owning [CppImplementationDataType](#page-38-0), it has the semantics of a nested (multi-dimensional) type, e.g. ARRAY of ARRAY, VECTOR of ARRAY or VECTOR of ARRAY of ASSOCIATIVE\_MAP. There is no limit to the depth of such nested [{<containerized-type>}s](#page-20-3), but an overly deep use of [inplace](#page-40-2) usually indicates a need for re-design due to

• If [CppTemplateArgument](#page-40-3). [inplace](#page-40-2) ==FALSE or is undefined, the [CppImplementationDataType](#page-38-0). [templateType](#page-40-1). [shortName](#page-45-4) shall be used as the [{<containerized-type>}](#page-20-3) and a **further** C++ type alias shall be generated in the same namespace scope as this C++ type alias where the [CppImplementationDataType](#page-38-0). [templateType](#page-40-1).

[shortName](#page-45-4) shall be the *identifier* and the [{<containerized-type>](#page-20-3)

• If [CppTemplateArgument](#page-40-3). [inplace](#page-40-2) ==TRUE, the C++ data

<span id="page-20-4"></span>[CppImplementationDataType](#page-38-0). [templateType](#page-40-1) shall be generated as the [{<containerized-type>}](#page-20-3) directly in-place.

acter encoding of UTF-8.c*[\(RS\\_AP\\_00136\)](#page-12-5)*

*Scope:* namespace {<hierarchical-namespace-list-lower>}

type alias.

<span id="page-20-2"></span>[{<max-num-elements>}>](#page-20-4);

<span id="page-20-0"></span>**7.1.1.1.4 Array Data Type**

*Kind:* type alias

*Symbol:* [{<symbol-array>}](#page-20-2)

**==ARRAY** d

*Descriptors:*

data types

4

using T\_1DA\_S\_IPF\_T = ara::core::String;

// Example: 3-dimensional array<string>

ara::core::String, 3

using T\_3DA\_S\_IPF\_T3 = ara::core::String;

*See also:* [TPS\_MANI\_03201], [SWS\_CORE\_01201], [TPS\_MANI\_03170], [TPS\_MANI\_03171],

<span id="page-21-1"></span>**[SWS\_LBAP\_00017]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-vector>}](#page-21-2) = ara::core::Vector[<{<containerized-type>}>](#page-21-3); *Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VECTOR without an [Allocator](#page-33-3),

<span id="page-21-3"></span>5

22 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Descriptors:* [{<symbol-vector>}](#page-21-2) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

there shall exist a C++ type alias. The storage is managed by the default allocator

[{<containerized-type>}](#page-21-3) as per [{<containerized-type>}](#page-20-3) in [\[SWS\\_LBAP\\_00008\]](#page-20-1)

using T\_3DA\_S\_IPT =

>, 4 >, 5 >;

using T\_3DA\_S\_IPF\_T2 =

using T\_3DA\_S\_IPF\_T1 =

using T\_3DA\_S\_IPF =

*Scope:* namespace {<hierarchical-namespace-list-lower>}

std::allocator [\[12\]](#page-9-13).

// Example: 1-dimensional array<string>, inplace==FALSE

// Example: 3-dimensional array<string>, inplace==FALSE

using T\_1DA\_S\_IPF = ara::core::Array< T\_1DA\_S\_IPF\_T, 5 >;

// Example: 1-dim. array<string>, inplace==TRUE, max-num-elements=5 using T\_1DA\_S\_IPT = ara::core::Array< ara::core::String, 5 >;

ara::core::Array< // inplace==TRUE, max-num-elements=5 ara::core::Array< // inplace==TRUE, max-num-elements=4 ara::core::Array< // inplace==TRUE, max-num-elements=3

ara::core::Array<T\_3DA\_S\_IPF\_T3, 25>; // max-num-elements=25

ara::core::Array<T\_3DA\_S\_IPF\_T2, 50>; // max-num-elements=50

ara::core::Array<T\_3DA\_S\_IPF\_T1, 100>; // max-num-elements=100

<span id="page-21-2"></span>[TPS\_MANI\_03172], [TPS\_MANI\_03173], [constr\_3433], [constr\_1660], [SWS\_CORE\_01201]

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

<span id="page-21-0"></span>**7.1.1.1.5 Vector Data Type**

*Kind:* type alias

**==VECTOR without an [Allocator](#page-33-3)** d

*Symbol:* [{<symbol-vector>}](#page-21-2)

data types

4

ara::core::Vector<ara::core::String>;

ara::core::Vector<T\_3DV\_S\_IPF\_T2>;

ara::core::Vector<T\_3DV\_S\_IPF\_T1>;

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186], [TPS\_MANI\_03177], [TPS\_MANI\_03186], [SWS\_CORE\_01301]

<span id="page-22-0"></span>**[SWS\_LBAP\_00018]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VECTOR with an [Allocator](#page-33-3),

ara::core::Vector< // allocator=FALSE

<span id="page-22-2"></span>[{<symbol-vector-alloc>}](#page-22-1) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2) [{<containerized-type>}](#page-22-2) as per [{<containerized-type>}](#page-20-3) in [\[SWS\\_LBAP\\_00008\]](#page-20-1)

<span id="page-22-3"></span>[{<fq-allocator>}](#page-22-3) as per [{<fq-allocator>}](#page-19-5) in [\[SWS\\_LBAP\\_00016\]](#page-19-1)

// Example: 3-dimensional vector<string>, inplace==TRUE

using T\_3DV\_S\_IPF\_T2 =

using T\_3DV\_S\_IPF\_T1 =

using T\_3DV\_S\_IPT\_AN = ara::core::Vector< ara::core::Vector< ara::core::Vector< ara::core::String

<span id="page-22-1"></span>> > >;

*Scope:* namespace {<hierarchical-namespace-list-lower>}

*Syntax:* using [{<symbol-vector-alloc>}](#page-22-1) = ara::core::Vector[<](#page-22-2)

there shall exist a C++ type alias.

using T\_3DV\_S\_IPT\_AX =

>,

> >;

ara::core::String,

[SWS\_CORE\_01301], [TPS\_MANI\_03177]

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186],

23 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

using T\_3DV\_S\_IPF =

// Example: 3-dim. vector<string>, inplace==FALSE, allocator=FALSE

// Example: 3-dim. vector<string>, inplace==TRUE, allocator=FALSE

[{<containerized-type>},](#page-22-2) [{<fq-allocator>}](#page-22-3)[<{<containerized-type>}>](#page-22-2) >;

ara::core::Vector< // allocator=TRUE, max-num-elements=100 ara::core::Vector< // allocator=TRUE, max-num-elements=50

ns1::ns2::ns3::InnerAllocator< ara::core::String, 50 >

ns1::OuterAllocator< ara::core::Vector<ara::core::String>, 100 >

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

**==VECTOR with an [Allocator](#page-33-3)** d

*Symbol:* [{<symbol-vector-alloc>}](#page-22-1)

*Kind:* type alias

data types

<span id="page-23-2"></span>**[SWS\_LBAP\_00048]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VECTOR with an [Allocator](#page-33-3) and

<span id="page-23-3"></span>[{<containerized-type>},](#page-23-4) [{<fq-allocator>}](#page-23-5)[<{<containerized-type>},](#page-23-4)

<span id="page-23-5"></span>[{<containerized-type>}](#page-23-4) as per [{<containerized-type>}](#page-20-3) in [\[SWS\\_LBAP\\_00008\]](#page-20-1) [{<fq-allocator>}](#page-23-5) as per [{<fq-allocator>}](#page-19-5) in [\[SWS\\_LBAP\\_00016\]](#page-19-1)

[{<max-num-elements>}](#page-23-6) as per [{<max-num-elements>}](#page-20-4) in [\[SWS\\_LBAP\\_00008\]](#page-20-1)

ns1::ns2::ns3::InnerAllocator< T\_3DV\_S\_IPF\_AX\_T1, 50 >; using T\_3DV\_S\_IPF\_AX\_T2 = // inplace==FALSE, allocator=TRUE

using T\_3DV\_S\_IPF\_AX\_T3 = // inplace==FALSE, allocator=TRUE ara::core::Vector< // max-num-elements=100

using T\_3DV\_S\_IPF\_AX = // inplace==FALSE, allocator=FALSE

ara::core::Vector< // max-num-elements=50

ara::core::Vector<ara::core::String>,

<span id="page-23-7"></span>ara::core::Vector< T\_3DV\_S\_IPF\_AX\_T3 >;

<span id="page-23-1"></span>**[SWS\_LBAP\_00010]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

24 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h" *Forwarding header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}\_fwd.h" 5

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186]

<span id="page-23-6"></span><span id="page-23-4"></span>as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-vector-alloc-maxsize>}](#page-23-3) = ara::core::Vector[<](#page-23-4)

[arraySize](#page-38-1), there shall exist a C++ type alias.

// Example: 3-dimensional vector using T\_3DV\_S\_IPF\_AX\_T1 = ara::core::String;

using ALLOC\_T\_3DV\_S\_IPF\_AX\_T1 =

using ALLOC\_T\_3DV\_S\_IPF\_AX\_T2 = ns1::OuterAllocator<

T\_3DV\_S\_IPF\_AX\_T1, ALLOC\_T\_3DV\_S\_IPF\_AX\_T1

T\_3DV\_S\_IPF\_AX\_T2, ALLOC\_T\_3DV\_S\_IPF\_AX\_T2

**==VECTOR with an [Allocator](#page-33-3) and [arraySize](#page-38-1)** d

*Scope:* namespace {<hierarchical-namespace-list-lower>}

[{<symbol-vector-alloc-](#page-23-3)

[maxsize>](#page-23-3) [}](#page-23-3)

>;

>;

100 >;

[{<max-num-elements>}>](#page-23-6) >;

*Symbol:* [{<symbol-vector-alloc-maxsize>}](#page-23-3)

*Kind:* type alias

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

**==STRUCTURE** d

*Kind:* struct

<span id="page-23-0"></span>**7.1.1.1.6 Structure Data Type**

data types

4

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==STRUCTURE, there shall exist a

[{<struct-element-list>}](#page-24-1) *Shown as ... in Syntax*. The list of ordered struct elements/

==FALSE or undefined

==TRUE

<span id="page-24-0"></span>**[SWS\_LBAP\_00011]**{DRAFT} **[CppImplementationDataTypeElement](#page-39-4). [isOp-](#page-39-5)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

<span id="page-24-1"></span>members given by [CppImplementationDataType](#page-38-0).

• [\[SWS\\_LBAP\\_00011\]](#page-24-0) shall be applied, if

• [\[SWS\\_LBAP\\_00012\]](#page-25-0) shall be applied, if

[CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5) ==FALSE or undefined, there shall

type which shall be generated to code.

[subElement](#page-39-3). For each [subElement](#page-39-3) in the **ordered** list, either:

[CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5)

[CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5)

<span id="page-24-3"></span>[CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). The reference [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4) gives the 'actual' C++ data

[CppImplementationDataType](#page-38-0). [category](#page-42-0) ==STRUCTURE, it

[CppImplementationDataType](#page-38-0). [category](#page-42-0) !=STRUCTURE, the rules of [{<containerized-type>}](#page-20-3) as per [\[SWS\\_LBAP\\_00008\]](#page-20-1)

[typeReference](#page-39-6). [inplace](#page-40-5) ==FALSE or is undefined, the C++

[CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4). [shortName](#page-45-4) shall be used as the [{](#page-24-3) [<struct-element-type>}](#page-24-3) and a further C++ type alias shall be 5

• If the [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4) refers to a

has the semantics of a nested C++ struct and [\[SWS\\_LBAP\\_00010\]](#page-23-1) shall be applied.

• If the [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4) refers to a

• If [CppImplementationDataTypeElement](#page-39-4).

*Descriptors:* [{<symbol-struct>}](#page-23-7) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

*Scope:* namespace {<hierarchical-namespace-list-lower>}

C++ POD struct declaration.

<span id="page-24-2"></span>See SWS\_LBAP\_00012

*Scope:* namespace {<hierarchical-namespace-list-lower>}

*Syntax:* [{<struct-element-type>}](#page-24-3) [{<symbol-struct-element>};](#page-24-2)

exist a C++ struct element declaration.

*Description:* For each struct member/ [subElement](#page-39-3) specified in [\[SWS\\_LBAP\\_00010\]](#page-23-1) with

*Descriptors:* [{<struct-element-type>}](#page-24-3) The data type of the struct element/member as given by

shall apply.

5

25 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data type representing the

*See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [constr\_10417]

*Syntax:* struct [{<symbol-struct>}](#page-23-7) {...};

*Symbol:* [{<symbol-struct>}](#page-23-7)

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

**[tional](#page-39-5) ==FALSE or undefined** d

*Symbol:* [{<symbol-struct-element>}](#page-24-2) *Type:* {<struct-element-type>}

*Kind:* variable

data types

4 generated in the same namespace scope, but outside of this struct, where the [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4). [shortName](#page-45-4) shall be the *identifier* and the [{<struct-element-type>}](#page-24-3) shall be the *type-id*.

[typeReference](#page-39-6). [inplace](#page-40-5) ==TRUE, the C++ data type representing the [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6). [typeReference](#page-40-4) shall be generated as the [{](#page-24-3)

[CppImplementationDataTypeElement](#page-39-4). [shortName](#page-45-4)

• If [CppImplementationDataTypeElement](#page-39-4).

[<struct-element-type>}](#page-24-3) directly in-place.

Symbol name of the struct element as given by

4

*See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [TPS\_MANI\_03196], [constr\_10417], [constr\_1659]

<span id="page-25-0"></span>**[SWS\_LBAP\_00012]**{DRAFT} **[CppImplementationDataTypeElement](#page-39-4). [isOp-](#page-39-5)**

[CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5) ==TRUE there shall exist a C++ struct element declaration. The combined usage of [CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5) ==TRUE and [CppImplementationDataTypeElement](#page-39-4). [typeReference](#page-39-6).

<span id="page-25-2"></span>as per [\[SWS\\_LBAP\\_00011\]](#page-24-0)

using T\_S\_IPX\_T2 = ara::core::String; // generated

ara::core::Vector<ara::core::String>; // modelled TYPE\_REF using T\_S\_TR2 = ara::core::String; // modelled TYPE\_REF

T\_S\_IPX\_T2 a; // inplace==FALSE T\_S\_TR2 b; // inplace==undef ara::core::Map< // inplace==TRUE std::uint8\_t, // inplace==TRUE T\_S\_TR2 // inplace==undef

struct { // inplace==TRUE std::uint8\_t s1; // inplace==TRUE T\_S\_TR3 s2; // inplace==undef

ara::core::Optional<T\_S\_TR2> e; // isOptional==TRUE

26 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each struct member/ ([subElement](#page-39-3)) specified in [\[SWS\\_LBAP\\_00010\]](#page-23-1), with

[inplace](#page-40-5) ==TRUE is forbidden as per [constr\_1708].

[{](#page-24-2)

[}](#page-24-2)

*Symbol:* [{<symbol-struct-opt-element>}](#page-25-1)

*Example:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

**[tional](#page-39-5) ==TRUE** d

*Kind:* variable

[<symbol-struct-element>](#page-24-2)

<span id="page-25-1"></span>See SWS\_LBAP\_00012

*Scope:* namespace {<hierarchical-namespace-list-lower>}

*Syntax:* ara::core::Optional[<{<struct-element-type>}>](#page-25-2) [{<symbol-struct-opt-element>};](#page-25-1)

*Descriptors:* [{<struct-element-type>}](#page-25-2) as per [\[SWS\\_LBAP\\_00011\]](#page-24-0) [{<symbol-struct-opt-](#page-25-1)

> // Example: struct using T\_S\_TR3 =

struct T\_S2 {

> c;

} d;

};

*Type:* ara::core::Optional< {<struct-element-type>} >

[element>](#page-25-1) [}](#page-25-1)

data types

4 *See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [TPS\_MANI\_03196], [constr\_10417], [constr\_1659],

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h" *Forwarding header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}\_fwd.h"

*Syntax:* enum class [{<symbol-enum>}](#page-26-3) : [{<enum-underlying-type>}](#page-26-4) {...};

• [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==TYPE\_REFERENCE which type-resolves

The underlying integral base for the enum, given by the

type-resolution has been applied to the referring

[{<enumerator-list>}](#page-26-5) *Shown as ... in Syntax*. The **ordered** list of enumerators as given

[\[SWS\\_LBAP\\_00028\]](#page-26-2) shall be applied.

[StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VALUE after

[StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==TYPE\_

by [StdCppImplementationDataType](#page-46-0). [swDataDefProps](#page-34-3). compuMethod. compuPhysToInternal. compuContent. compuScale. For each enumerator/ compuScale in the list,

• [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VALUE, and that aggregates a • [StdCppImplementationDataType](#page-46-0). [swDataDefProps](#page-34-3). compuMethod. [category](#page-42-0)

[{<symbol-enum>}](#page-26-3) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

<span id="page-26-5"></span>REFERENCE

*See also:* [TPS\_MANI\_03187], [TPS\_SWCT\_01276], [TPS\_SWCT\_01548], [TPS\_SWCT\_01278]

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

5

27 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-26-2"></span>**[SWS\_LBAP\_00028]**{DRAFT} **Enumeration Data Type - enumerators** d

<span id="page-26-3"></span>[constr\_1708], [SWS\_CORE\_01033]

<span id="page-26-1"></span>**[SWS\_LBAP\_00027]**{DRAFT} **Enumeration Data Type** d

*Scope:* namespace {<hierarchical-namespace-list-lower>}

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

<span id="page-26-0"></span>**7.1.1.1.7 Enumeration Data Type**

*Kind:* enumeration

*Symbol:* [{<symbol-enum>}](#page-26-3)

*Description:* For each:

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Kind:* variable

*Type:* –

*Symbol:* [{<symbol-enum-literal>}](#page-26-6)

*Underlying type:* [{<enum-underlying-type>}](#page-26-4)

*Values:* [{<enumerator-list>}](#page-26-5) –

[{](#page-26-4)

[}](#page-26-4)

to a

==TEXTTABLE

<span id="page-26-4"></span>[<enum-underlying-type>](#page-26-4)

<span id="page-26-6"></span>See SWS\_LBAP\_00028

*Scope:* namespace {<hierarchical-namespace-list-lower>}

there shall exist a C++ enum declaration.

data types

[swDataDefProps](#page-34-3). compuMethod. compuPhysToInternal

• [lowerLimit](#page-38-2). [intervalType](#page-43-1) == [upperLimit](#page-38-3). [intervalType](#page-43-1) == **CLOSED** or undefined then

[StdCppImplementationDataType](#page-46-0). [swDataDefProps](#page-34-3). compuMethod. compuPhysToInternal in the following sequence and select the first case which provides a valid C++

2. compuDefaultValue. compuConstContentType. [vt](#page-36-0)

If **none** of the above are satisfied, the generator shall terminate

[swDataDefProps](#page-34-3). compuMethod. compuPhysToInternal compuContent. compuScale [lowerLimit](#page-38-2)/ [upperLimit](#page-38-3). If neither is present, there shall be no [{<enum-initializer>}](#page-27-0) value for

• [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==TYPE\_ REFERENCE in [\[SWS\\_LBAP\\_00027\]](#page-26-1) transitively type-resolves to a [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VALUE

• [StdCppImplementationDataType](#page-46-0). [shortName](#page-45-4) of that, is

• Otherwise the [{<enum-literal-sign>}](#page-27-1) shall not be present.

4 *Syntax:* [{<symbol-enum-literal>}](#page-26-6) = [{<enum-initializer>}](#page-27-0)[{<enum-literal-sign>};](#page-27-1)

• [lowerLimit](#page-38-2). [intervalType](#page-43-1) == **CLOSED** or undefined

identifer:

<span id="page-27-0"></span>with an **error**.

<span id="page-27-1"></span>the enumerator.

and the

either: **–** uint8\_t **–** uint16\_t **–** uint32\_t **–** uint64\_t

kA, // without point range <enum-initializer> kB = 1U, // with point range <enum-initializer>

kD = 4 // without <enum-literal-sign>

*See also:* [TPS\_MANI\_03187], [TPS\_SWCT\_01276], [TPS\_SWCT\_01548], [TPS\_SWCT\_01278],

28 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[TPS\_SWCT\_01569], [TPS\_SWCT\_01431]

[{<enum-literal-sign>}](#page-27-1) If the:

// Enumeration Data Type enum class T\_E : std::uint8\_t {

kC = 2U,

};

[{<symbol-enum-literal>}](#page-26-6) If, for the [StdCppImplementationDataType](#page-46-0).

compuContent. compuScale, the: • [lowerLimit](#page-38-2) == [upperLimit](#page-38-3) and

the generator shall examine the

1. compuContent. compuScale. [symbol](#page-38-4)

[{<enum-initializer>}](#page-27-0) The point range as given by [StdCppImplementationDataType](#page-46-0).

the [{<enum-literal-sign>}](#page-27-1) shall be **"U"**.

3. compuContent. compuScale. [shortLabel](#page-38-5)

*Description:* For each enumerator/ compuScale specified in [\[SWS\\_LBAP\\_00027\]](#page-26-1), if • [lowerLimit](#page-38-2) == [upperLimit](#page-38-3) and

there shall exist a C++ enumerator declaration.

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

data types

<span id="page-28-1"></span>**[SWS\_LBAP\_00023]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-assocmap>}](#page-28-3) = ara::core::Map[<{<assocmap-key-type>},](#page-28-4)

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==ASSOCIATIVE\_MAP without an

[{<symbol-assocmap>}](#page-28-3) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

using T\_M\_IPX\_T1 = ara::core::String; // generated

[Allocator](#page-33-3) there shall exist a C++ type alias. The storage is managed by the default allocator

[{<assocmap-key-type>}](#page-28-4) as per [{<containerized-type>}](#page-20-3) in [\[SWS\\_LBAP\\_00008\]](#page-20-1). Refer to [\[12\]](#page-9-13) for requirements on [{<assocmap-key-type>}](#page-28-4)

using T\_M\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_M\_IPX\_TR, // inplace==undef T\_M\_IPX\_T1 // inplace==FALSE

<span id="page-28-4"></span>as per [{<containerized-type>}](#page-20-3) in [\[SWS\\_LBAP\\_00008\]](#page-20-1)

<span id="page-28-0"></span>**7.1.1.1.8 Associative Map Data Type**

*Kind:* type alias

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Descriptors:*

*Kind:* type alias

*Symbol:* [{<symbol-assocmap>}](#page-28-3)

<span id="page-28-5"></span>[}](#page-28-5)

**==ASSOCIATIVE\_MAP without an [Allocator](#page-33-3)** d

*Scope:* namespace {<hierarchical-namespace-list-lower>}

std::allocator [\[12\]](#page-9-13).

[{<assocmap-value-type>](#page-28-5)

using T\_M\_IPX = ara::core::Map<

<span id="page-28-6"></span>>;

**==ASSOCIATIVE\_MAP with an [Allocator](#page-33-3)** d

*Symbol:* [{<symbol-assocmap-alloc>}](#page-28-6)

*Scope:* namespace {<hierarchical-namespace-list-lower>}

[{<symbol-assocmap-](#page-28-6)

<span id="page-28-8"></span>[{<assocmap-value-type>](#page-28-8)

[alloc>](#page-28-6) [}](#page-28-6)

[}](#page-28-8)

*Syntax:* using [{<symbol-assocmap-alloc>}](#page-28-6) = ara::core::Map[<](#page-28-7)

[{<assocmap-value-type>}>](#page-28-8) >;

[Allocator](#page-33-3) there shall exist a C++ type alias.

// Example: map<typeref,string>

*See also:* [TPS\_MANI\_03183], [TPS\_MANI\_03184], [TPS\_MANI\_03185], [SWS\_CORE\_01400]

<span id="page-28-2"></span>**[SWS\_LBAP\_00024]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

[{<assocmap-key-type>},](#page-28-7) [{<assocmap-value-type>},](#page-28-8) std::less[<](#page-28-7)

[{<assocmap-key-type>}>](#page-28-7), [{<fq-allocator>}<](#page-28-9)const [{<assocmap-key-type>},](#page-28-7)

[{<assocmap-key-type>}](#page-28-7) as per [\[SWS\\_LBAP\\_00023\]](#page-28-1). Refer to [\[12\]](#page-9-13) for requirements on [{](#page-28-4)

<span id="page-28-7"></span>[<assocmap-key-type>}](#page-28-4)

[{<fq-allocator>}](#page-28-9) as per [{<fq-allocator>}](#page-19-5) in [\[SWS\\_LBAP\\_00016\]](#page-19-1) 5

29 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-28-9"></span>as per [\[SWS\\_LBAP\\_00023\]](#page-28-1)

as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==ASSOCIATIVE\_MAP with a

<span id="page-28-3"></span>[{<assocmap-value-type>}>](#page-28-5);

data types

4

using T\_MA\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_MA\_IPX\_TR, // inplace==undef T\_MA\_IPX\_T1, // inplace==FALSE

using T\_MA\_IPX\_T1 = ara::core::String; // generated

// Example: map<typeref,string> allocator=TRUE

ns1::OuterAllocator< T\_MA\_IPX\_TR, 100 >

<span id="page-29-1"></span>**[SWS\_LBAP\_00013]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-variant>}](#page-29-2) = ara::core::Variant[<{<alt-type-list>}>](#page-29-3); *Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VARIANT, there shall exist a C++

[\[12\]](#page-9-13).

[{<alt-type-list>}](#page-29-3) An **ordered** list of *"alternative types"*. Each *"alternative type"* shall

using T\_V3\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_V3\_IPX\_T1, // inplace==FALSE ara::core::Variant< // inplace==TRUE

using T\_V3\_IPX\_T1 = ara::core::Array< // generated

<span id="page-29-3"></span>follow the rules of [{<containerized-type>}](#page-20-3) as per

[\[SWS\\_LBAP\\_00008\]](#page-20-1). While an [{<alt-type-list>}](#page-29-3) containing only a single [{<containerized-type>}](#page-20-3) is an edge case, it is permitted by

*Descriptors:* [{<symbol-variant>}](#page-29-2) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

Example: 3-alternate variant

ara::core::String,

ara::core::Vector<T\_V3\_IPX\_TR>

30 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*See also:* [TPS\_MANI\_03189], [TPS\_MANI\_03190], [TPS\_MANI\_03191], [constr\_3429],

std::uint8\_t, 3

using T\_V3\_IPX = ara::core::Variant<

[SWS\_CORE\_01601]

> >;

*See also:* [TPS\_MANI\_03183], [TPS\_MANI\_03184], [TPS\_MANI\_03185], [SWS\_CORE\_01400]

using T\_MA\_IPX = ara::core::Map<

*Scope:* namespace {<hierarchical-namespace-list-lower>}

type alias.

>;

<span id="page-29-2"></span>>;

std::less<T\_MA\_IPX\_TR>,

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

**==VARIANT** d

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

<span id="page-29-0"></span>**7.1.1.1.9 Variant Data Type**

*Kind:* type alias

*Symbol:* [{<symbol-variant>}](#page-29-2)

data types

<span id="page-30-2"></span>**[SWS\_LBAP\_00026]**{DRAFT} **[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)**

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==TYPE\_REFERENCE there shall

The [CustomCppImplementationDataType](#page-40-0) facilitates the usage of existing data type definitions that are taken as the basis for a C++ [Language Binding](#page-8-0). When processing a [CustomCppImplementationDataType](#page-40-0), instead of actually generating the "standard" language binding as with [StdCppImplementationDataType](#page-46-0), the generator shall defer to use a pre-existing implementation, identified by: a C++ header

[{<other-symbol>}](#page-30-5) a reference to any other [CppImplementationDataType](#page-38-0) given by

<span id="page-30-5"></span>[CppImplementationDataType](#page-38-0). [typeReference](#page-39-7).

*Descriptors:* [{<symbol-typeref>}](#page-30-4) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

using T\_V3\_IPX\_TR = ara::core::String;

<span id="page-30-3"></span>**[SWS\_LBAP\_00049]**{DRAFT} **[CustomCppImplementationDataType](#page-40-0)** d

*Syntax:* using [{<symbol-custom>}](#page-30-6) = [{<fq-other-symbol-custom>};](#page-30-7)

*Descriptors:* [{<symbol-custom>}](#page-30-6) as per [{<symbol-string>}](#page-18-3) in [\[SWS\\_LBAP\\_00015\]](#page-18-2)

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [CustomCppImplementationDataType](#page-40-0) there shall exist a C++ type alias.

5

31 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-30-6"></span>Fully namespace-qualified signature of the

[CustomCppImplementationDataType](#page-40-0) where the C++ namespace is given by [CustomCppImplementationDataType](#page-40-0). [namespace](#page-39-1) and the symbol which provides the implementation is given by [CustomCppImplementationDataType](#page-40-0). [shortName](#page-45-4)

*Scope:* namespace {<hierarchical-namespace-list-lower>}

<span id="page-30-4"></span>exist a C++ type alias.

*See also:* [TPS\_MANI\_03193], [constr\_10417]

<span id="page-30-1"></span>**7.1.1.2 CustomCppImplementationDataType**

file, C++ namespace and C++ symbol identifier.

*Scope:* namespace {<hierarchical-namespace-list-lower>}

<span id="page-30-7"></span>[{<fq-other-symbol](#page-30-7)[custom>](#page-30-7) [}](#page-30-7)

*Kind:* type alias

*Symbol:* [{<symbol-custom>}](#page-30-6)

*Syntax:* using [{<symbol-typeref>}](#page-30-4) = [{<other-symbol>};](#page-30-5)

// Example: type alias

<span id="page-30-0"></span>**7.1.1.1.10 Type Alias**

**==TYPE\_REFERENCE** d

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Kind:* type alias

*Symbol:* [{<symbol-typeref>}](#page-30-4)

data types

4

template <typename T, std::size\_t Min, std::size\_t Max, std::

using FixedSizeCustVector = CustVector<T, 10, 50, 42>;

using FSCV = cust::FixedSizeCustVector<ara::core::String>;

*Header file:* #include "{<namespace-derived-directory-path-lower>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For a [CppImplementationDataType](#page-38-0) which aggregates a [templateArgument](#page-39-2). [allocator](#page-40-6)

<span id="page-31-3"></span>[shortName](#page-45-4) [{<fq-allocator>}](#page-31-3) as per [{<fq-allocator>}](#page-19-5) in [\[SWS\\_LBAP\\_00016\]](#page-19-1)

[{<symbol-alloc>}](#page-31-2) The symbol name of the allocator as given by [Allocator](#page-33-3).

<span id="page-31-4"></span>[{<alloc-type>}](#page-31-4) as per [{<containerized-type>}](#page-20-3) [\[SWS\\_LBAP\\_00008\]](#page-20-1)

template <typename T, typename... Args> struct Allocator1

template <typename T, std::size\_t N> struct Allocator2

using T\_OuterAlloc = ns4::Allocator1<ara::core::String>;

*Syntax:* using [{<symbol-alloc>}](#page-31-2) = [{<fq-allocator>}<](#page-31-3)[{<alloc-type>}>](#page-31-4);

using T\_InnerAlloc = ns4::Allocator1<

using T\_AnotherAlloc = ns4::Allocator2<

std::integral\_constant<std::uint8\_t, 50>

32 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

ara::core::String,

ara::core::String,

// Example: in cust\_types.h

size\_t WarnAt> class CustVector{}; template <typename T>

*See also:* [TPS\_MANI\_01309], [TPS\_MANI\_01212], [constr\_1578]

namespace cust {

// generated

<span id="page-31-1"></span>**[SWS\_LBAP\_00047]**{DRAFT} **Custom [Allocator](#page-33-3)** d

*Scope:* namespace {<hierarchical-namespace-list-lower>}

// Example: namespace ns4 {

{ };

{ }; };

>;

50 >;

<span id="page-31-2"></span>there shall exist a C++ type alias.

}

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

*Descriptors:*

*Example:*

c*[\(RS\\_AP\\_00114\)](#page-12-1)*

<span id="page-31-0"></span>**7.1.1.2.1 Custom Allocator**

*Kind:* type alias

*Symbol:* [{<symbol-alloc>}](#page-31-2)

data types

33 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-32-0"></span>**8 API specification**

LBAP has no dedicated API specification.

data types

<span id="page-33-0"></span>**A Mentioned Manifest Elements**

*Class AbstractImplementationDataType* (abstract)

*Subclasses [CppImplementationDataType](#page-38-0)*, [ImplementationDataType](#page-43-2)

**Tags:** atp.recommendedPackage=Allocators

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Attribute Type Mult. Kind Note* – – – – –

Chapter is generated.

*Aggregated by* ARPackage.element

traits interface.

*Class ApplicationDataType* (abstract)

Types only.

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

namespace (ordered)

*Element*, *[Referrable](#page-44-3)*

*Attribute Type Mult. Kind Note*

*Class* **Allocator**

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents an abstract base class for different flavors of ImplementationDataType. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-34-1)*,

<span id="page-33-2"></span>*CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

<span id="page-33-3"></span>**Table A.1: AbstractImplementationDataType**

*Note* This meta-class represents the ability to specify an optional custom C++ allocator for a C++ type which

may dynamically grow beyond it's initial allocated size during it's lifetime. Any storage principles are defined in the implementation of the allocator itself, which should implement the ISO C++ std::allocator\_

declaration

<span id="page-33-5"></span>[SymbolProps](#page-46-1) \* aggr This aggregation allows for the definition of a namespace of an Allocator.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Packageable*

<span id="page-33-4"></span>headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-33-1"></span>**Table A.2: Allocator**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-34-1)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

5

34 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

4

<span id="page-34-0"></span>**Table A.3: ApplicationDataType**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *DataPrototype*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *[Referrable](#page-44-3) Subclasses* ArgumentDataPrototype, Field, ParameterDataPrototype, PersistencyDataElement, VariableData

<span id="page-34-1"></span>**Table A.4: AutosarDataPrototype**

SwDataDefProps 0..1 aggr The properties of this AutosarDataType.

**Table A.5: AutosarDataType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

5

35 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

**Stereotypes:** isOfType

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

container in bits.

encoded, e.g. in an ECU within a message sequence.

type [AutosarDataType](#page-34-1) 0..1 tref This represents the corresponding data type.

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *[Referrable](#page-44-3)*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Subclasses [AbstractImplementationDataType](#page-33-2)*, *[ApplicationDataType](#page-33-1)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class ApplicationDataType* (abstract)

*Class AutosarDataPrototype* (abstract)

Prototype *Aggregated by AtpClassifier*.atpFeature

*Class AutosarDataType* (abstract)

*Aggregated by* ARPackage.element

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

String

BaseTypeEncoding

<span id="page-34-3"></span>swDataDef Props

<span id="page-34-2"></span>baseType Encoding

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

data types

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpSplitable

atp.Splitkey=compuContent xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

with tabular conversion formulae. **Tags:** xml.sequenceOffset=70

conversion formula, if the value to be converted lies outside the plausibility limit. Although this is possible for all conversion formulae, it is especially valid for variables

**Tags:**

[CompuConst](#page-36-2) 0..1 aggr This property can be used to specify an output value for a

**Table A.7: Compu**

36 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

typedef unsigned short MyUnsignedInt;

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

4

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

<span id="page-35-0"></span>**Table A.6: BaseTypeDirectDefinition**

MCM systems.

*Class* **BaseTypeDirectDefinition**

native Declaration

*Class* **Compu**

*Base ARObject*

<span id="page-35-1"></span>compuDefault Value

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one particular computation.

*Aggregated by* [CompuMethod](#page-37-0)[.compuInternalToPhys,](#page-37-1) [CompuMethod.](#page-37-0)[compuPhysToInternal](#page-37-2)

<span id="page-35-2"></span>compuContent [CompuContent](#page-36-1) 0..1 aggr This specifies the details of the computation.

data types

*Class* **CompuConst**

*Base ARObject*

compuConst ContentType <span id="page-36-2"></span>Const

*Class CompuConstContent* (abstract)

or textual.

*Class* **CompuConstTextContent**

*Class CompuContent* (abstract)

*Aggregated by* [Compu.](#page-35-0)[compuContent](#page-35-2)

*Base ARObject Subclasses* CompuScales

*Base ARObject*, *[CompuConstContent](#page-36-3) Aggregated by* [CompuConst](#page-36-2)[.compuConstContentType](#page-36-5)

*Base ARObject*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Aggregated by* [CompuConst](#page-36-2)[.compuConstContentType](#page-36-5)

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the textual content of a scale.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the fact that the value of a computation method scale is constant.

*Aggregated by* [Compu.](#page-35-0)[compuDefaultValue,](#page-35-1) [CompuScale.](#page-37-3)[compuInverseValue,](#page-37-4) CompuScaleConstantContents.compu

<span id="page-36-3"></span>**Table A.8: CompuConst**

*Note* This meta-class represents the fact that the constant value of the computation method can be numerical

<span id="page-36-4"></span>**Table A.9: CompuConstContent**

<span id="page-36-0"></span>vt VerbatimString 0..1 attr This represents a textual constant in the computation

*Note* This abstract meta-class represents the various definition means of a computation method.

<span id="page-36-1"></span>**Table A.10: CompuConstTextContent**

**Table A.11: CompuContent**

37 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

method.

*Subclasses* CompuConstFormulaContent, CompuConstNumericContent, [CompuConstTextContent](#page-36-4)

<span id="page-36-5"></span>[CompuConstContent](#page-36-3) 0..1 aggr This is the actual content of the constant compu method scale. **Tags:**

> xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=10 xml.typeElement=false xml.typeWrapperElement=false

data types

*Class* **CompuMethod**

*Aggregated by* ARPackage.element

*Class* **CompuScale**

*Base ARObject*

<span id="page-37-4"></span>compuInverse Value

compuScale Contents

*Aggregated by* CompuScales.compuScale

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

<span id="page-37-1"></span>compuInternal ToPhys

<span id="page-37-2"></span>compuPhysTo Internal

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-37-0"></span>mathematical representation.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-41-1)*, *Multilanguage*

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-44-3)*

Note that this is still independent of the technical implementation in data types. It only specifies the

[Compu](#page-35-0) 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

[Compu](#page-35-0) 0..1 aggr This represents the computation from physical values to

**Tags:**

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-37-3"></span>**Table A.12: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

a2lDisplayText String 0..1 attr The value of this attribute shall be taken for generating

5

38 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[CompuConst](#page-36-2) 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

one display text (specifically the OutVal) within the equivalent of the enclosing [CompuMethod](#page-37-0) in A2L.

the case that the scale is not reversible per se.

**Tags:** xml.sequenceOffset=60

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false data types

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:** xml.sequenceOffset=30

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

enclosing CppImplementationDataType has array

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

**Stereotypes:** atpVariation

xml.sequenceOffset=40

object in question.

**Tags:**

4

mask PositiveUnlimitedInteger 0..1 attr In difference to all the other computational methods every

<span id="page-38-5"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-38-4"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-38-0"></span>**Table A.13: CompuScale**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-33-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-34-1)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

<span id="page-38-1"></span>arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

5

39 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

semantics.

declaration.

**Stereotypes:** atpVariation

<span id="page-38-3"></span>upperLimit [Limit](#page-43-3) 0..1 attr This specifies the upper limit of a of the scale.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

*Subclasses* [CustomCppImplementationDataType,](#page-40-0) [StdCppImplementationDataType](#page-46-0)

*Class CppImplementationDataType* (abstract)

C++ language binding

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-38-2"></span>lowerLimit [Limit](#page-43-3) 0..1 attr This specifies the lower limit of the scale.

*Class* **CompuScale**

desc MultiLanguageOverview Paragraph

data types

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

enclosing CppImplementationDataTypeElement as optional. This means the that, at runtime, the Cpp ImplementationDataTypeElement may or may not have a

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

ImplementationDataTypeElement and determines whether in C++ the CppImplementationDataTypeElement is defined inside or outside of the enclosing Cpp

valid value and shall therefore be ignored.

validity at the receiving end.

0..1 aggr This aggregation defines the type of the Cpp

<span id="page-39-8"></span>ImplementationDataType.

0..1 ref This reference shall be defined to define a type reference

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

4

<span id="page-39-0"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.14: CppImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

**Table A.15: CppImplementationDataTypeElement**

5

40 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType *Note* This element qualifies the typeReference of the CppImplementationDataTypeElement to the Cpp

<span id="page-39-5"></span>isOptional Boolean 0..1 attr This attribute represents the ability to declare the

where it is aggregated. A CppImplementationDataTypeElement is used to represent an element of a

*CppImplementationDataTypeContextTarget*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *[Referrable](#page-44-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

<span id="page-39-1"></span>[SymbolProps](#page-46-1) \* aggr This aggregation allows for the definition an own

Type.

[CppTemplateArgument](#page-40-3) \* aggr This aggregation allows for the specification of properties

of template arguments

language binding.

<span id="page-39-4"></span>(a.k.a. typedef).

*Class CppImplementationDataType* (abstract)

<span id="page-39-3"></span>[CppImplementation](#page-39-4) [DataTypeElement](#page-39-4)

*Class* **CppImplementationDataTypeElement**

structure, defining its type.

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, *[CppImplementationDataType](#page-38-0)*[.subElement](#page-39-3)

<span id="page-39-7"></span>typeReference [CppImplementation](#page-38-0) [DataType](#page-38-0)

typeReference [CppImplementation](#page-39-8)

*Base ARObject*

<span id="page-39-6"></span>[DataTypeElement](#page-39-8) [Qualifier](#page-39-8)

*Class* **CppImplementationDataTypeElementQualifier**

ImplementationDataType.

*Aggregated by* [CppImplementationDataTypeElement.](#page-39-4)[typeReference](#page-39-6) *Attribute Type Mult. Kind Note*

namespace (ordered)

subElement (ordered)

<span id="page-39-2"></span>template Argument (ordered)

data types

CppImplementationDataTypeElement in C++ is an embedded type element inside of the enclosing struct (true) or whether the type declaration is defined outside of

clarification regarding the semantics of the enclosing Cpp

referenced templateType is used in the code generation and the type declaration is defined outside of the enclosing CppImplementationDataType (true) or whether the type definition is embedded inside of the enclosing CppImplementationDataType and the shortName is

<span id="page-40-0"></span>template argument required for the language binding.

4

<span id="page-40-4"></span>**Table A.16: CppImplementationDataTypeElementQualifier**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

<span id="page-40-6"></span>allocator [Allocator](#page-33-3) 0..1 ref This reference identifies the applicable allocator. category CategoryString 0..1 attr This attribute shall be used to contribute further

<span id="page-40-2"></span>inplace Boolean 0..1 attr This attribute specifies whether the shortName of the

**Table A.17: CppTemplateArgument**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-33-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.18: CustomCppImplementationDataType**

41 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Name of this CustomCppImplementationDataType defines the Class-Name of the custom

*TypeContextTarget*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

language binding to a custom implementation that is declared in the configured header file. The Short

*AtpType*, *[AutosarDataType](#page-34-1)*, *CollectableElement*, *[CppImplementationDataType](#page-38-0)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

**Tags:** atp.recommendedPackage=CppImplementationDataTypes

*Note* This meta-class has the ability to define properties for template arguments.

the struct.

<span id="page-40-3"></span>0..1 ref This reference defines a type reference.

TemplateArgument.

ignored (false).

0..1 ref This reference identifies the data type of the specific

<span id="page-40-5"></span>inplace Boolean 0..1 attr This attribute defines whether the member type of the

*Class* **CppImplementationDataTypeElementQualifier**

*Aggregated by [CppImplementationDataType](#page-38-0)*[.templateArgument](#page-39-2) *Attribute Type Mult. Kind Note*

typeReference [CppImplementation](#page-38-0) [DataType](#page-38-0)

*Class* **CppTemplateArgument**

*Base ARObject*

<span id="page-40-1"></span>templateType [CppImplementation](#page-38-0) [DataType](#page-38-0)

*Aggregated by* ARPackage.element

*Class* **CustomCppImplementationDataType**

implementation.

*Attribute Type Mult. Kind Note* – – – – –

data types

0..1 ref This is the corresponding AbstractImplementationData

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

Type

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-41-0"></span>ImplementationDataType.

[AbstractImplementation](#page-33-2)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-44-3)*

*Attribute Type Mult. Kind Note*

*Aggregated by* DataTypeMappingSet.dataTypeMap

[DataType](#page-33-2)

*Class Identifiable* (abstract)

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-33-1) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-41-1"></span>**Table A.19: DataTypeMap**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Type.

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariable Instance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, Crypto Certificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtection Props, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722Tp AcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, Mac MulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State

5

5

42 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-42-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.20: Identifiable**

43 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

4 ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Attribute Type Mult. Kind Note*

data types

*Class* **ImplementationDataType**

<span id="page-43-2"></span>C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Primitive* **Limit**

**Tags:**

<span id="page-43-1"></span>xml.xsd.type=string

*Element*, *[Referrable](#page-44-3)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-33-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *[AutosarDataType](#page-34-1)*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:** xml.attribute=true

<span id="page-43-4"></span>symbolProps [SymbolProps](#page-46-1) 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.21: ImplementationDataType**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

**Table A.22: Limit**

44 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-43-0"></span>typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-43-3"></span>Point but has the additional attribute intervalType.

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

missing the interval shall be considered as "CLOSED".

data types

<span id="page-44-1"></span>\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

0..1 aggr This aggregation provides a collection of replacement

PersistencyKeyValueStorageInterface.

tha aggregation of PersistencyDataElement.

KeyValueStorageInterface.

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value storage in addition to the types already determined from

rules for data types used in the context of the enclosing

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

*Class* **PersistencyKeyValueStorageInterface**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[AbstractImplementation](#page-33-2)

PersistencyKeyValue DataTypeMapping

cases for data.

*[Referrable](#page-44-3)*

<span id="page-44-2"></span>Element

[DataType](#page-33-2)

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class Referrable* (abstract)

*Base ARObject*

*Aggregated by* ARPackage.element

dataElement PersistencyData

dataTypeFor Serialization

dataType Mapping

namespace (ordered)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:** atp.recommendedPackage=PersistencyKeyValueStorageInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Note* This meta-class provides the ability to implement a [PortInterface](#page-44-0) for supporting persistency use

<span id="page-44-0"></span>**Table A.23: PersistencyKeyValueStorageInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-44-3"></span>**Table A.24: PortInterface**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

45 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, [ServiceInterface,](#page-45-0) *StateManagementPortInterface*,

<span id="page-44-4"></span>[SymbolProps](#page-46-1) \* aggr This represents the SymbolProps used for the definition

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *PersistencyInterface*, *[PortInterface](#page-44-0)*,

data types

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

4

<span id="page-45-4"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-45-0"></span>**Table A.25: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-44-0)*, *[Referrable](#page-44-3)*

<span id="page-45-1"></span>event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-45-3"></span>field Field \* aggr This represents the collection of fields defined in the

<span id="page-45-2"></span>method ClientServerOperation \* aggr This represents the collection of methods defined in the

5

46 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

*Class Referrable* (abstract)

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

shortName Fragment

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

data types

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

4

<span id="page-46-0"></span>**Table A.26: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-33-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-46-1"></span>**Table A.27: StdCppImplementationDataType**

*Aggregated by* [Allocator.](#page-33-3)[namespace,](#page-33-5) ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table A.28: SymbolProps**

47 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*[CppImplementationDataType](#page-38-0)*[.namespace,](#page-39-1) [ImplementationDataType](#page-43-2)[.symbolProps,](#page-43-4) *[PortInterface](#page-44-0)*[.](#page-44-4)

*TypeContextTarget*, *[Identifiable](#page-41-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-44-3)*

*AtpType*, *[AutosarDataType](#page-34-1)*, *CollectableElement*, *[CppImplementationDataType](#page-38-0)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

**Tags:** atp.recommendedPackage=CppImplementationDataTypes

language binding to a C++ Standard Library feature.

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-44-3)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This meta-class represents the ability to contribute a part of a namespace.

[namespace,](#page-44-4) SecurityEventDefinition.eventSymbolName

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

trigger Trigger \* aggr This represents the collection of triggers defined in the

*Class* **ServiceInterface**

*Class* **StdCppImplementationDataType**

*Aggregated by* ARPackage.element

*Class* **SymbolProps**

data types

<span id="page-47-0"></span>**B Specification Item evolution compared to AUTOSAR**

In previous AUTOSAR releases, the content of this specification was incorporated in [\[1\]](#page-9-0) chapter *"Communication Payload Data Types"*. In AUTOSAR release R21-11, AUTOSAR has decided that the serialization rules of transforming AP modeled data types to implementation language bound data types are not cardinal to Communication scenarios, i.e. usage within a [ServiceInterface](#page-45-0), rather, they should be available to

This section therefore defines the mapping of those Specification Item identifiers previously present in [\[1\]](#page-9-0) in AUTOSAR release R20-11, to the corresponding newly introduced Specification Item identifiers in this document in AUTOSAR release R21-11 and

It is paramount that i) specifications referring to, and ii) code bases implementing those Specification Item identifiers in [\[1\]](#page-9-0) chapter *"Communication Payload Data Types"* in AUTOSAR release R20-11 can trace these to the *new* Specification Item identifiers in

5

48 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

**Specification Item identifier (current) Specification Item identifier (R20-11)**

[SWS\_LBAP\_00001] [SWS\_CM\_00423] [\[SWS\\_LBAP\\_00002\]](#page-14-2) [SWS\_CM\_00421] [\[SWS\\_LBAP\\_00003\]](#page-14-3) [SWS\_CM\_00411] [SWS\_LBAP\_00004] [SWS\_CM\_00400] [\[SWS\\_LBAP\\_00005\]](#page-17-1) [SWS\_CM\_00504] [\[SWS\\_LBAP\\_00006\]](#page-18-1) [SWS\_CM\_00402] [SWS\_LBAP\_00007] [SWS\_CM\_00403] [\[SWS\\_LBAP\\_00008\]](#page-20-1) [SWS\_CM\_00404] [SWS\_LBAP\_00009] [SWS\_CM\_00502] [\[SWS\\_LBAP\\_00010\]](#page-23-1) [SWS\_CM\_00405] [\[SWS\\_LBAP\\_00011\]](#page-24-0) [SWS\_CM\_00414] [\[SWS\\_LBAP\\_00012\]](#page-25-0) [SWS\_CM\_01032] [\[SWS\\_LBAP\\_00013\]](#page-29-1) [SWS\_CM\_00449] [SWS\_LBAP\_00014] [SWS\_CM\_00508] [\[SWS\\_LBAP\\_00015\]](#page-18-2) [SWS\_CM\_00406] [\[SWS\\_LBAP\\_00016\]](#page-19-1) [SWS\_CM\_00509] [\[SWS\\_LBAP\\_00017\]](#page-21-1) [SWS\_CM\_00407] [\[SWS\\_LBAP\\_00018\]](#page-22-0) [SWS\_CM\_00503] [SWS\_LBAP\_00019] [SWS\_CM\_00408] [SWS\_LBAP\_00020] [SWS\_CM\_00452] [SWS\_LBAP\_00021] [SWS\_CM\_00450] [SWS\_LBAP\_00022] [SWS\_CM\_00507]

**R20-11**

thereafter.

this document.

**any** sub-class of [PortInterface](#page-44-0) used in the AP.

data types

4

**Specification Item identifier (current) Specification Item identifier (R20-11)**

[SWS\_LBAP\_00034] [SWS\_CM\_01020], ([SWS\_CM\_12000][1](#page-48-0)

**Table B.1: Specification Item evolution table**

49 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00023\]](#page-28-1) [SWS\_CM\_00409] [\[SWS\\_LBAP\\_00024\]](#page-28-2) [SWS\_CM\_00505] [SWS\_LBAP\_00025] [SWS\_CM\_00506] [\[SWS\\_LBAP\\_00026\]](#page-30-2) [SWS\_CM\_00410] [\[SWS\\_LBAP\\_00027\]](#page-26-1) [SWS\_CM\_00424] [\[SWS\\_LBAP\\_00028\]](#page-26-2) [SWS\_CM\_00425] [SWS\_LBAP\_00029] [SWS\_CM\_10376] [SWS\_LBAP\_00030] [SWS\_CM\_00426] [SWS\_LBAP\_00031] [SWS\_CM\_10409] [\[SWS\\_LBAP\\_00033\]](#page-16-2) [SWS\_CM\_10373]

[\[SWS\\_LBAP\\_00035\]](#page-16-1) [SWS\_CM\_10375] [SWS\_LBAP\_00038] [SWS\_CM\_00506]

<span id="page-48-0"></span><sup>1</sup>Newly added in R21-11

data types

AUTOSAR AP R23-11

)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-49-1"></span>**C.1 Change History of this document according to AUTOSAR Re-**

<span id="page-49-0"></span>**C Change History**

**lease R21-11**

**Number Heading**

[\[SWS\\_LBAP\\_00008\]](#page-20-1)

[\[SWS\\_LBAP\\_00012\]](#page-25-0)

[\[SWS\\_LBAP\\_00015\]](#page-18-2)

[\[SWS\\_LBAP\\_00016\]](#page-19-1)

[\[SWS\\_LBAP\\_00017\]](#page-21-1)

[\[SWS\\_LBAP\\_00018\]](#page-22-0)

appear as hyperlinks in the document.

<span id="page-49-2"></span>**C.1.1 Added Specification Items in R21-11**

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[\[SWS\\_LBAP\\_00003\]](#page-14-3) ARA generator rejection of symbol clashes

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-45-4)

dimension

dimensions

[Allocator](#page-33-3)

[Allocator](#page-33-3)

dimensions

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-33-3)

[\[SWS\\_LBAP\\_00002\]](#page-14-2) ARA Language Binding Generator usage of [typeEmitter](#page-39-0)

[\[SWS\\_LBAP\\_00005\]](#page-17-1) Standardized Primitive CppImplementationDataTypes [\[SWS\\_LBAP\\_00006\]](#page-18-1) Primitive CppImplementationDataType fixed width integers [SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=ARRAY with one

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=ARRAY [\[SWS\\_LBAP\\_00010\]](#page-23-1) [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=STRUCTURE

[\[SWS\\_LBAP\\_00013\]](#page-29-1) [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VARIANT [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VARIANT

Tag-Length-Value principle.

dimension, without [Allocator](#page-33-3)

dimension, with [Allocator](#page-33-3)

[\[SWS\\_LBAP\\_00011\]](#page-24-0) Structure element specification typed by [CppImplementationDataType](#page-38-0)

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-38-0) with [category](#page-42-0)=VECTOR size semantics

5

50 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Accessing optional record elements inside a Structure CppImplementationDataType that are serialized with the

[StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=ARRAY with multiple

[StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=STRING without

[StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VECTOR with one

[StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VECTOR with one

[StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=STRING with

data types

[StdCppImplementationDataType](#page-46-0) with [category](#page-42-0)=ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-46-0) with [category](#page-42-0)=ASSOCIATIVE\_MAP

4

[category](#page-42-0)=ASSOCIATIVE\_MAP without [Allocator](#page-33-3)

[\[SWS\\_LBAP\\_00026\]](#page-30-2) [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=TYPE\_REFERENCE

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-37-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types

[SWS\_LBAP\_00032] CppImplementationTypes Header Files artifact generation

[SWS\_LBAP\_00034] CppImplementationTypes Header Files directory names [\[SWS\\_LBAP\\_00035\]](#page-16-1) CppImplementationTypes Header Files namespace hierarchy [SWS\_LBAP\_00036] CppImplementationTypes Header Files multiple inclusion guard

> [category](#page-42-0)=ASSOCIATIVE\_MAP with [Allocator](#page-33-3) **Table C.1: Added Specification Items in R21-11**

51 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00033\]](#page-16-2) CppImplementationTypes Header Files file names

[\[SWS\\_LBAP\\_00037\]](#page-6-1) Principle of an ARA Language Binding Generator

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-40-0) of

<span id="page-50-0"></span>**C.1.2 Changed Specification Items in R21-11**

<span id="page-50-1"></span>**C.1.3 Deleted Specification Items in R21-11**

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VECTOR

without an [Allocator](#page-33-3)

with an [Allocator](#page-33-3) [SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-40-0) of

[\[SWS\\_LBAP\\_00028\]](#page-26-2) Enumeration Data Type - enumerators

[SWS\_LBAP\_00031] Scale Linear And Texttable Data Type

**Number Heading**

[\[SWS\\_LBAP\\_00027\]](#page-26-1) Enumeration Data Type

[\[SWS\\_LBAP\\_00023\]](#page-28-1)

[\[SWS\\_LBAP\\_00024\]](#page-28-2)

none

none

data types

<span id="page-51-0"></span>**C.2 Change History of this document according to AUTOSAR Re-**

[hierarchical\\_namespace\\_list\\_lower::symbol\\_alloc::](#page-31-2)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_custom::](#page-30-6)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_array::](#page-20-2) [symbol\\_array](#page-20-2)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_struct::](#page-23-7) [symbol\\_struct](#page-23-7)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5) ==FALSE or

[symbol\\_struct\\_opt\\_element::symbol\\_struct\\_opt\\_element](#page-25-1) [CppImplementationDataTypeElement](#page-39-4). [isOptional](#page-39-5) ==TRUE

[hierarchical\\_namespace\\_list\\_lower::symbol\\_variant::](#page-29-2) [symbol\\_variant](#page-29-2)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_string::](#page-18-3) [symbol\\_string](#page-18-3)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[symbol\\_struct\\_element::symbol\\_struct\\_element](#page-24-2)

[symbol\\_custom](#page-30-6)[CustomCppImplementationDataType](#page-40-0)

**Table C.2: Added Specification Items in R22-11**

[symbol\\_vector\\_alloc\\_maxsize::symbol\\_vector\\_alloc\\_maxsize](#page-23-3) [StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VECTOR with an

**lease R22-11**

**Number Heading**

**Number Heading**

[\[SWS\\_LBAP\\_00047\]](#page-31-1)

[\[SWS\\_LBAP\\_00048\]](#page-23-2)

[\[SWS\\_LBAP\\_00049\]](#page-30-3)

[\[SWS\\_LBAP\\_00008\]](#page-20-1)

[\[SWS\\_LBAP\\_00010\]](#page-23-1)

[\[SWS\\_LBAP\\_00011\]](#page-24-0)

[\[SWS\\_LBAP\\_00012\]](#page-25-0)

[\[SWS\\_LBAP\\_00013\]](#page-29-1)

[\[SWS\\_LBAP\\_00015\]](#page-18-2)

<span id="page-51-1"></span>**C.2.1 Added Specification Items in R22-11**

<span id="page-51-2"></span>**C.2.2 Changed Specification Items in R22-11**

==ARRAY

undefined

==VARIANT

==STRUCTURE

[\[SWS\\_LBAP\\_00039\]](#page-19-2) Encoding of strings with a [baseTypeEncoding](#page-34-2) [\[SWS\\_LBAP\\_00040\]](#page-19-3) Encoding of strings without a [baseTypeEncoding](#page-34-2)

[symbol\\_alloc](#page-31-2)Custom [Allocator](#page-33-3)

[\[SWS\\_LBAP\\_00005\]](#page-17-1) Standardized [Primitive CppImplementationDataTypes](#page-17-2)s

[hierarchical\\_namespace\\_list\\_lower::](#page-24-2)

[hierarchical\\_namespace\\_list\\_lower::](#page-25-1)

5

52 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

==STRING without an [Allocator](#page-33-3)

[Allocator](#page-33-3) and [arraySize](#page-38-1)

[hierarchical\\_namespace\\_list\\_lower::](#page-23-3)

data types

[hierarchical\\_namespace\\_list\\_lower::symbol\\_string\\_alloc::](#page-19-4) [symbol\\_string\\_alloc](#page-19-4)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_vector\\_alloc::](#page-22-1) [symbol\\_vector\\_alloc](#page-22-1)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_assocmap::](#page-28-3) [symbol\\_assocmap](#page-28-3)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==ASSOCIATIVE\_MAP

[hierarchical\\_namespace\\_list\\_lower::symbol\\_enum\\_literal::](#page-26-6)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_typeref::](#page-30-4) [symbol\\_typeref](#page-30-4)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

[hierarchical\\_namespace\\_list\\_lower::symbol\\_enum::](#page-26-3)

[symbol\\_enum\\_literal](#page-26-6)Enumeration Data Type - enumerators

[namespace\\_derived\\_directory\\_path\\_lower\\_impl\\_type\\_](#page-16-6) [shortname\\_lower.h::impl\\_type\\_shortname\\_lower.h](#page-16-6)

[CppImplementationDataType](#page-38-0)s Header Files: file name and multiple

[CppImplementationDataType](#page-38-0)s Header Files namespace hierarchy

[hierarchical\\_namespace\\_list\\_lower::symbol\\_vector::](#page-21-2) [symbol\\_vector](#page-21-2)[StdCppImplementationDataType](#page-46-0). [category](#page-42-0)

4

==STRING with an [Allocator](#page-33-3)

==VECTOR without an [Allocator](#page-33-3)

==VECTOR with an [Allocator](#page-33-3)

with an [Allocator](#page-33-3)

==TYPE\_REFERENCE

inclusion guard

<span id="page-52-0"></span>**C.2.3 Deleted Specification Items in R22-11**

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-45-4)

dimension

**Number Heading**

==ASSOCIATIVE\_MAP without an [Allocator](#page-33-3)

[hierarchical\\_namespace\\_list\\_lower::](#page-28-6)

[symbol\\_enum](#page-26-3)Enumeration Data Type

[hierarchical\\_namespace\\_list\\_lower::](#page-16-7) [hierarchical\\_namespace\\_list\\_lower](#page-16-7)

[hierarchical-namespace-list-lower](#page-16-8)

[SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=ARRAY with one

5

53 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=ARRAY [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VARIANT

**Table C.3: Changed Specification Items in R22-11**

[symbol\\_assocmap\\_alloc::symbol\\_assocmap\\_alloc](#page-28-6)

**Number Heading**

[\[SWS\\_LBAP\\_00016\]](#page-19-1)

[\[SWS\\_LBAP\\_00017\]](#page-21-1)

[\[SWS\\_LBAP\\_00018\]](#page-22-0)

[\[SWS\\_LBAP\\_00023\]](#page-28-1)

[\[SWS\\_LBAP\\_00024\]](#page-28-2)

[\[SWS\\_LBAP\\_00026\]](#page-30-2)

[\[SWS\\_LBAP\\_00027\]](#page-26-1)

[\[SWS\\_LBAP\\_00028\]](#page-26-2)

[\[SWS\\_LBAP\\_00033\]](#page-16-2)

[\[SWS\\_LBAP\\_00035\]](#page-16-1)

data types

4

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-38-0) with [category](#page-42-0)=VECTOR size semantics

[category](#page-42-0)=ASSOCIATIVE\_MAP without [Allocator](#page-33-3)

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-37-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types [SWS\_LBAP\_00032] [CppImplementationTypes Header File](#page-7-4)s artifact generation [SWS\_LBAP\_00034] [CppImplementationTypes Header File](#page-7-4)s directory names

[SWS\_LBAP\_00036] [CppImplementationTypes Header File](#page-7-4)s multiple inclusion guard

[category](#page-42-0)=ASSOCIATIVE\_MAP with [Allocator](#page-33-3) **Table C.4: Deleted Specification Items in R22-11**

<span id="page-53-0"></span>**C.3 Change History of this document according to AUTOSAR Re-**

**Table C.5: Added Specification Items in R23-11**

54 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[StdCppImplementationDataType](#page-46-0). [category](#page-42-0) ==VECTOR with an

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VECTOR

**Number Heading**

**lease R23-11**

**Number Heading**

[\[SWS\\_LBAP\\_00048\]](#page-23-2)

none

<span id="page-53-1"></span>**C.3.1 Added Specification Items in R23-11**

<span id="page-53-2"></span>**C.3.2 Changed Specification Items in R23-11**

dimensions

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-33-3)

[SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-40-0) of

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-40-0) of

[Allocator](#page-33-3) and [arraySize](#page-38-1)

[\[SWS\\_LBAP\\_00049\]](#page-30-3) [CustomCppImplementationDataType](#page-40-0)

data types

<span id="page-54-0"></span>**C.3.3 Deleted Specification Items in R23-11**

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=ARRAY with one

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-46-0) of [category](#page-42-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-38-0) with [category](#page-42-0)=VECTOR size semantics

[category](#page-42-0)=ASSOCIATIVE\_MAP without [Allocator](#page-33-3)

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-37-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types

[SWS\_LBAP\_00036] [CppImplementationTypes Header File](#page-7-4)s multiple inclusion guard

[category](#page-42-0)=ASSOCIATIVE\_MAP with [Allocator](#page-33-3)

**Table C.6: Deleted Specification Items in R23-11**

55 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=ARRAY [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VARIANT

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-40-0) of [category](#page-42-0)=VECTOR

[SWS\_LBAP\_00032] [CppImplementationTypes Header File](#page-7-4)s artifact generation [SWS\_LBAP\_00034] [CppImplementationTypes Header File](#page-7-4)s directory names

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-45-4)

dimension

dimensions

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-33-3)

[SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-40-0) of

[SWS\_LBAP\_00031] Scale Linear And Texttable Data Type

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-40-0) of

[SWS\_LBAP\_00044] Header file location of a Custom Allocator

[SWS\_LBAP\_00046] Include declaration for a Custom Allocator

[SWS\_LBAP\_00045] Namespace of a Custom Allocator

[SWS\_LBAP\_00041] Usage of an Allocator

<span id="page-54-1"></span>**C.3.4 Added Constraints in R23-11**

<span id="page-54-2"></span>**C.3.5 Changed Constraints in R23-11**

none

none

[SWS\_LBAP\_00042] Usage of a Default Allocator [SWS\_LBAP\_00043] Usage of a Custom Allocator

**Number Heading**

data types

<span id="page-55-0"></span>**C.3.6 Deleted Constraints in R23-11**

Invalid header file location of a Custom Allocator

Unspecified namespace of a Custom Allocator

**Table C.7: Deleted Constraints in R23-11**

56 of 56 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

**Number Heading**

[SWS\_LBAP\_- CONSTR\_- 00001]

[SWS\_LBAP\_- CONSTR\_- 00002]

data types