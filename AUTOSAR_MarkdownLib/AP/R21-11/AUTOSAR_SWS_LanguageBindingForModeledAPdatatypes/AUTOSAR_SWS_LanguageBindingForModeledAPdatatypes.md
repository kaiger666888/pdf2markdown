• Initial release (previously part of [\[1\]](#page-8-0))

Specification of Language

types

**Document Change History**

1 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

Binding for modeled AP data

**Document Title**

2021-11-25 R21-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 994

data types

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

data types

[1 Introduction](#page-4-0) 5

[2 Abbreviations and Terms](#page-6-0) 7

[3 Related documentation](#page-8-1) 9

[4 Constraints and assumptions](#page-8-3) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[7.1 C++](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 ARA Language Binding Generator](#page-11-2) . . . . . . . . . . . . . . . 12 [7.1.1.1 CppImplementationDataTypes Header Files](#page-12-0) . . . . . 13 [7.1.1.2 Caveats](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 CppImplementationDataType](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [7.1.2.1 Sub-classes of CppImplementationDataType](#page-16-0) . . . . 17

[7.1.3 Primitive Data Type](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3.1 Fixed Width Integer](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [7.1.4 String Data Type](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.4.1 No Allocator](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.4.2 Allocator](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.5 Array Data Type](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.5.1 StdCppImplementationDataType](#page-22-0) . . . . . . . . . . . 23

[7.1.2.1.1 StdCppImplementationDataType](#page-17-0) . . . . . . . . 18 [7.1.2.1.2 CustomCppImplementationDataType](#page-17-1) . . . . . 18

[7.1.5.1.1 One-dimensional](#page-22-1) . . . . . . . . . . . . . . . . . 23 [7.1.5.1.2 Multi-dimensional](#page-23-0) . . . . . . . . . . . . . . . . 24

[7.1.5.2.1 One-dimensional](#page-24-1) . . . . . . . . . . . . . . . . . 25 [7.1.5.2.2 Multi-dimensional](#page-25-0) . . . . . . . . . . . . . . . . 26

[7.1.6.1.1 One-dimensional](#page-27-1) . . . . . . . . . . . . . . . . . 28 [7.1.6.1.2 Multi-dimensional](#page-28-0) . . . . . . . . . . . . . . . . 29

[7.1.6.2.1 One-dimensional](#page-29-1) . . . . . . . . . . . . . . . . . 30 [7.1.6.2.2 Multi-dimensional](#page-30-0) . . . . . . . . . . . . . . . . 31

[7.1.5.2 CustomCppImplementationDataType](#page-24-0) . . . . . . . . . 25

[7.1.6.2 CustomCppImplementationDataType](#page-29-0) . . . . . . . . . 30

[7.1.6 Vector Data Type](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.6.1 StdCppImplementationDataType](#page-27-0) . . . . . . . . . . . 28

3 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[3.1 Input documents & related standards and norms](#page-8-2) . . . . . . . . . . . . 9

[4.1 Limitations](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Adaptive Platform Data Types](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Language Bindings](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Methodology](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

data types

[7.1.7 Structure Data Type](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.7.1 StdCppImplementationDataType](#page-30-2) . . . . . . . . . . . 31 [7.1.7.2 Optional Elements](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.1.8 Enumeration Data Type](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.1.9 Associative Map Data Type](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.1.9.1 StdCppImplementationDataType](#page-36-0) . . . . . . . . . . . 37

> [7.1.9.1.1 No Allocator](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.1.9.1.2 Allocator](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38

> [7.1.9.2.1 No Allocator](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [7.1.9.2.2 Allocator](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40

[7.1.9.2 CustomCppImplementationDataType](#page-38-0) . . . . . . . . . 39

[7.1.10 Variant Data Type](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.1.10.1 StdCppImplementationDataType](#page-40-0) . . . . . . . . . . . 41 [7.1.10.2 CustomCppImplementationDataType](#page-41-0) . . . . . . . . . 42 [7.1.11 Redefinition of Implementation Data Type](#page-41-1) . . . . . . . . . . . 42 [7.1.12 Scale Linear And Texttable Data Type](#page-42-0) . . . . . . . . . . . . . 43

[8 API specification](#page-43-0) 44

[A Mentioned Manifest Elements](#page-44-0) 45

[B History of Specification Items](#page-63-0) 64

[B.2 Specification Item history of this document according to AUTOSAR](#page-64-0)

4 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[B.1 Specification Item evolution compared to AUTOSAR R20-11](#page-63-1) . . . . . . 64

[R21-11](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.2.1 Added Traceables in R21-11](#page-64-1) . . . . . . . . . . . . . . . . . . 65 [B.2.2 Changed Traceables in R21-11](#page-66-0) . . . . . . . . . . . . . . . . . 67 [B.2.3 Deleted Traceables in R21-11](#page-66-1) . . . . . . . . . . . . . . . . . 67

data types

<span id="page-4-0"></span>**1 Introduction**

ter *"Data Type"*.

<span id="page-4-1"></span>**1.1 Adaptive Platform Data Types**

[Adaptive Platform Interface](#page-7-1)s.

The AUTOSAR data type model defined in [\[2\]](#page-8-5) allows varying levels of granularity for specifying data types. The fundamentals of AUTOSAR data types are described in [\[3\]](#page-8-6) chapter *"Data Types"* and further specialized for the Adaptive Platform (AP) in [\[4\]](#page-8-7) chap-

This specification is **not** concerned with [ApplicationDataType](#page-44-1)s, it is **only** concerned with concrete sub-classes of [AbstractImplementationDataType](#page-44-2) - it is at

In general, the data types are used by typed sub-classes of [PortInterface](#page-56-0) which model a particular function, e.g. [ServiceInterface](#page-57-0). Interface elements of these sub-classes of [PortInterface](#page-56-0) may reference [AutosarDataPrototype](#page-45-0)s, further typed by concrete sub-classes of [AutosarDataType](#page-45-1)s; specifically, as stated in [\[3\]](#page-8-6)

Figure [1.1](#page-5-2) shows on meta-model level the usage of [AutosarDataPrototype](#page-45-0)s in

5 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

this point in the data type model that the [Language Binding](#page-7-0) is selected.

these are "Application" level and "Implementation" level data types.

data types

DataPrototype

«isOfType» +type 0..1

{redefines atpType}

PortInterface

+ hasGetter: Boolean + hasNotifier: Boolean + hasSetter: Boolean

«atpVariation» 0..\* +field

ServiceInterface

«atpVariation» +event 0..\*

+ majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

> AtpStructureElement Identifiable

> > ArgumentDataPrototype

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

+ direction: ArgumentDirectionEnum [0..1]

<span id="page-5-0"></span>**1.2 Language Bindings**

<span id="page-5-1"></span>**1.3 Methodology**

1

insert "other" [Language Binding](#page-7-0)s.

This specification documents the generation/serialization[1](#page-5-3)

can be processed by a compiler/interpreter of the bound language.

+argument 0..\* {ordered}

«atpVariation»

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation» +method 0..\*

AutosarDataPrototype

<span id="page-5-2"></span>**Figure 1.1: AUTOSAR data type usage in Adaptive Interfaces**

While the primary focus of the AP is targeted towards a [C++ Language Binding](#page-7-2) [\(](#page-11-1) [7.1\)](#page-11-1), the chapter structure of the document allows for future versions to seamlessly

"modeled" Implementation Data Types to actual "language level" Data Types which

<span id="page-5-3"></span>the term "serialization" should not be mixed with (de-)serialization in the context of Communication

6 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

 -

 -

 

 -

VariableDataPrototype Field

--- 

-

 -

-

!

-- data types

AtpBlueprint AtpBlueprintable

0..\*

+dataTypeForSerialization

AbstractImplementationDataType

rules for transforming AP

ARElement AtpType AutosarDataType

PersistencyInterfaceElement PersistencyDataElement

+dataElement 0..\*

AUTOSAR AP R21-11

PersistencyKeyValueStorageInterface

PersistencyInterface

The general workflow step is described in *"Adaptive Software Generated Item"* in [\[5\]](#page-8-8); Figure [1.2](#page-6-1) shows a very general workflow step for generation of data types from an [Adaptive Platform Interface](#page-7-1). Each "language specific" binding will have a

<span id="page-6-1"></span>**Figure 1.2: Methodology: Generic Language Binding generation**

This specification is not concerned with the implementation details of an [ARA Lan](#page-7-3)[guage Binding Generator](#page-7-3), rather, the rules which an [ARA Language Binding](#page-7-3)

<span id="page-6-4"></span>**[SWS\_LBAP\_00037]**{DRAFT} **Principle of an [ARA Language Binding Gener](#page-7-3)[ator](#page-7-3)** dThe [ARA Language Binding Generator](#page-7-3) is responsible for generating the Lanaguage Binding artifacts. These include data type declarations derived from the referenced [AbstractImplementationDataType](#page-44-2)s of the [Adaptive Plat-](#page-7-1)

The main list of terms and abbreviations are defined in [\[6\]](#page-8-9). The following tables contain the list of terms and abbreviations used in the scope of this document which are not already defined in [\[6\]](#page-8-9) along with the spelled-out meaning of each of the abbreviations.

**Table 2.1: Abbreviations used in the scope of this Document**

<span id="page-6-3"></span>Allocator A language specific object responsible for (de-

5

7 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

(version according to [\[RS\\_AP\\_00114\]](#page-10-1)).

)allocation, (de-)initialization and ultimately limit impositions in memory/storage. C++ allocators must satisfy the requirements for an *Allocator* in ISO/IEC 14882

<span id="page-6-2"></span>LBAP Language Binding for the Adaptive Platform

[Generator](#page-7-3) must observe during generation/serialization.

<span id="page-6-0"></span>**2 Abbreviations and Terms**

Abbreviation Meaning

Term Meaning

[form Interface](#page-7-1)s.c*()*

"language specific" approach, and thus a respective chapter in this specification.

data types

A workflow tool (e.g. a script) with the purpose to read- /parse an ARXML model of data types in an [Adap](#page-7-1)[tive Platform Interface](#page-7-1) and generate a corresponding language specific representation thereof.

A typed (concrete) sub-class of [PortInterface](#page-56-0) bound to the Adaptive Platform (in contrast to an

A generated C++ header file created by an [ARA Lan-](#page-7-3)

tively references a [CppImplementationDataType](#page-48-0) in it's usage (in contrast to an "other" language bind-

sentation is a [CppImplementationDataType](#page-48-0) and

or executable. In C++ this is wrapped in std::function - ISO/IEC 14882 (version according to [\[RS\\_AP\\_00114\]](#page-10-1))

<span id="page-7-0"></span>tation on one side is selected (or bound) to a specific programming language on another side. In the context of this document a modeled representation is bound to

4

<span id="page-7-8"></span><span id="page-7-5"></span>[guage Binding Generator](#page-7-3).

C++ Bound Interface An [Adaptive Platform Interface](#page-7-1) which transi-

C++ Compound Type See chapter *"Compound types"* in ISO/IEC 14882

C++ Fundamental Type See chapter *"Fundamental types"* in ISO/IEC 14882

C++ Language Binding A [Language Binding](#page-7-0) in which the modeled repre-

Comparator A language specific [Functor](#page-7-4) responsible for binary

<span id="page-7-4"></span>Functor A language specific object which is treated as callable

Language Binding A language binding is the point in which a represen-

a implementation language **Table 2.2: Terms used in the scope of this Document**

8 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

comparison.

<span id="page-7-7"></span>(version according to [\[RS\\_AP\\_00114\]](#page-10-1)).

<span id="page-7-2"></span>(version according to [\[RS\\_AP\\_00114\]](#page-10-1)).

the implementation language is C++.

"other" platform).

<span id="page-7-6"></span>ing).

Term Meaning

ARA Language Binding

Adaptive Platform Inter-

CppImplementation-Types Header File

<span id="page-7-3"></span>Generator

<span id="page-7-1"></span>face

data types

<span id="page-8-1"></span>**3 Related documentation**

AUTOSAR\_MMOD\_MetaModel

<span id="page-8-8"></span>[5] Methodology for Adaptive Platform

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

AUTOSAR\_RS\_Main

<span id="page-8-14"></span>[11] Main Requirements

<span id="page-8-4"></span>**4.1 Limitations**

<span id="page-8-6"></span>[3] Software Component Template

<span id="page-8-7"></span>[4] Specification of Manifest

<span id="page-8-5"></span>[2] Meta Model

<span id="page-8-9"></span>[6] Glossary

<span id="page-8-0"></span>[1] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-11"></span>[8] Specification of Platform Types for Adaptive Platform

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-8-3"></span>**4 Constraints and assumptions**

tion) is a binding to the C++ language.

• Although future versions of this specification may add further [Language Bind](#page-7-0)[ing](#page-7-0)s [RS\_AP\_00513], the primary focus of the AP (and therefore this specifica-

9 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-8-12"></span>[9] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<span id="page-8-13"></span>[10] General Requirements specific to Adaptive Platform

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-8-10"></span>[7] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-8-2"></span>**3.1 Input documents & related standards and norms**

data types

<span id="page-9-0"></span>**5 Dependencies to other modules**

dencies to other FCs.

types

types

fication:

The [LBAP](#page-6-2) is not an AUTOSAR Functional Cluster (FC) and therefore has no depen-

This following software/template specifications serve as input documents to this speci-

• [\[4\]](#page-8-7): Specifies the Modeled Adaptive Platform data types - for any given modeled Adaptive Platform data type, there shall be a corresponding language binding

• [\[7\]](#page-8-10): Language binding for Adaptive Platform Core data types - depending on model configurations, generated [Language Binding](#page-7-0)s may utilize ARA core

• [\[8\]](#page-8-11): Language binding for Adaptive Platform Primitive data types - depending on model configurations, generated [Language Binding](#page-7-0)s may utilize platform

10 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

data types

[\[SWS\\_LBAP\\_00005\]](#page-19-1) [\[SWS\\_LBAP\\_00006\]](#page-20-3) [\[SWS\\_LBAP\\_00007\]](#page-22-2) [\[SWS\\_LBAP\\_00008\]](#page-24-2) [\[SWS\\_LBAP\\_00009\]](#page-24-3) [\[SWS\\_LBAP\\_00010\]](#page-30-3) [\[SWS\\_LBAP\\_00011\]](#page-30-4) [\[SWS\\_LBAP\\_00012\]](#page-32-1) [\[SWS\\_LBAP\\_00013\]](#page-40-1) [\[SWS\\_LBAP\\_00014\]](#page-41-2) [\[SWS\\_LBAP\\_00015\]](#page-21-2) [\[SWS\\_LBAP\\_00016\]](#page-21-3) [\[SWS\\_LBAP\\_00017\]](#page-26-0) [\[SWS\\_LBAP\\_00018\]](#page-27-2) [\[SWS\\_LBAP\\_00022\]](#page-29-2) [\[SWS\\_LBAP\\_00023\]](#page-36-2) [\[SWS\\_LBAP\\_00024\]](#page-37-1) [\[SWS\\_LBAP\\_00025\]](#page-38-2) [\[SWS\\_LBAP\\_00026\]](#page-41-3) [\[SWS\\_LBAP\\_00027\]](#page-34-0) [\[SWS\\_LBAP\\_00028\]](#page-34-1) [\[SWS\\_LBAP\\_00031\]](#page-42-1) [\[SWS\\_LBAP\\_00038\]](#page-39-2)

[\[SWS\\_LBAP\\_00012\]](#page-32-1) [\[SWS\\_LBAP\\_00013\]](#page-40-1) [\[SWS\\_LBAP\\_00015\]](#page-21-2) [\[SWS\\_LBAP\\_00016\]](#page-21-3) [\[SWS\\_LBAP\\_00017\]](#page-26-0) [\[SWS\\_LBAP\\_00018\]](#page-27-2) [\[SWS\\_LBAP\\_00023\]](#page-36-2) [\[SWS\\_LBAP\\_00024\]](#page-37-1)

The following tables reference requirements specified in [\[9\]](#page-8-12), [\[10\]](#page-8-13), [\[11\]](#page-8-14) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement, this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

compatible with C++14.

<span id="page-10-3"></span><span id="page-10-2"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_LBAP\\_00005\]](#page-19-1) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_LBAP\\_00007\]](#page-22-2)

11 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-1"></span>**[RS\_AP\_00114]** C++ interface shall be

data types

The [LBAP](#page-6-2) is not an ARA Functional Cluster (FC) and therefore has no functional specification. Rather, in the following sub-chapters the serialization/binding rules are laid out how the data types in the AUTOSAR meta-model are transformed to the respective

As explained in [1.1,](#page-4-1) [AutosarDataType](#page-45-1)s referenced by elements of any [Adaptive](#page-7-1)

may be serialized/bound by a (generator/serializer) tool to an actual language bound

processed). The following sub-chapters specify the serialization rules for those [Lan-](#page-7-0)

This section describes the overall methodology and principles of the [ARA Language](#page-7-3) [Binding Generator](#page-7-3) for a binding to the C++ language; specifically, the version

In the context of this specification, any reference to C++ language level aspects, pertain

Figure [7.1](#page-12-1) shows the workflow steps for code generation for a [C++ Language Bind-](#page-7-2)

This is a more detailed pictorial view of the high-level AP workflow step *"Adaptive Software Generated Item"* in [\[5\]](#page-8-8) and thus the [Language Binding](#page-7-0) generation would typically be done together with the *other* generations in the context of this workflow step.

<span id="page-11-3"></span>the term "compilable" is used generically here (use the term "interpretable" if the [Language Bind-](#page-7-0)

12 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

(or as near to as compilable as possible if they shall be further post-

language specific representation for use in ARA applications and FCs.

• [PersistencyKeyValueStorageInterface](#page-55-0).[dataElement](#page-55-1)

stated in [\[RS\\_AP\\_00114\]](#page-10-1) specifies the C++ standards version for the AP.

to the ISO C++ standards version given by [\[RS\\_AP\\_00114\]](#page-10-1).

<span id="page-11-0"></span>**7 Functional specification**

[Platform Interface](#page-7-1), e.g.:

compilable[1](#page-11-3)

<span id="page-11-1"></span>**7.1 C++**

1

• [ServiceInterface](#page-57-0).[event](#page-57-1)

• [ServiceInterface](#page-57-0).[method](#page-58-0)

• [ServiceInterface](#page-57-0).[field](#page-57-2)

[guage Binding](#page-7-0)s supported by AUTOSAR.

<span id="page-11-2"></span>**7.1.1 ARA Language Binding Generator**

[ing](#page-7-0) implies an interpreter instead of a compiler)

[ing](#page-7-2), other languages may have other workflows.

data types

<span id="page-12-1"></span>**Figure 7.1: Methodology: C++ Language Binding generation**

The attribute [typeEmitter](#page-54-0) has an immediate direct influence on the behavior of the [ARA Language Binding Generator](#page-7-3) i.e. whether generation shall take place or

<span id="page-12-5"></span>**[SWS\_LBAP\_00002]**{DRAFT} **[ARA Language Binding Generator](#page-7-3) usage of [typeEmitter](#page-48-1)** dThe [ARA Language Binding Generator](#page-7-3) shall generate a corresponding [C++ Language Binding](#page-7-2) according to the rules defined in [TPS\_MANI\_-

<span id="page-12-6"></span><span id="page-12-4"></span>**[SWS\_LBAP\_00004]**{DRAFT} **Naming of data types by [shortName](#page-57-3)** dThe Cpp Implementation Data Type symbol shall be the [shortName](#page-57-3) of the [CppImple-](#page-48-0)

<span id="page-12-2"></span>**[SWS\_LBAP\_00032]**{DRAFT} **[CppImplementationTypes Header File](#page-7-5)s artifact generation** dThe [ARA Language Binding Generator](#page-7-3) shall generate a discrete C++ header (.h) file with C++ type declaration for each [CppImplementation-](#page-48-0)

Note: [\[SWS\\_LBAP\\_00032\]](#page-12-2) obviously makes sense for [C++ Compound Type](#page-7-6)s, but it is accepted that this rule may be relaxed for simple types which resolve to [C++ Fun](#page-7-7)[damental Type](#page-7-7)s, i.e. it makes less sense to create an own C++ header (.h) for a

<span id="page-12-3"></span>**[SWS\_LBAP\_00033]**{DRAFT} **[CppImplementationTypes Header File](#page-7-5)s file names** dThe [ARA Language Binding Generator](#page-7-3) shall construct the file name

13 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-12-0"></span>**7.1.1.1 CppImplementationDataTypes Header Files**

01176], [TPS\_MANI\_01177] and [TPS\_MANI\_01212].c*()*

[DataType](#page-48-0) defined in an [Adaptive Platform Interface](#page-7-1).c*()*

not.

[mentationDataType](#page-48-0).c*()*

simple using declaration.

data types

of each [CppImplementationTypes Header File](#page-7-5) according to the format:

**symbol** : is the [CppImplementationDataType](#page-48-0).[shortName](#page-57-3) converted to lower-

<span id="page-13-1"></span>**[SWS\_LBAP\_00034]**{DRAFT} **[CppImplementationTypes Header File](#page-7-5)s directory names** dThe [ARA Language Binding Generator](#page-7-3) shall construct the directory hierarchy of those [CppImplementationTypes Header File](#page-7-5)s in

impl\_type\_<symbol>.h where:

[\[SWS\\_LBAP\\_00033\]](#page-12-3) according to the format:

<sup>1</sup> <namespace[0]><sep> ... <namespace[n]><sep><filename>

**sep** : is the platform specific directory path separator, e.g. "/"

**filename** : is the file name according to [\[SWS\\_LBAP\\_00033\]](#page-12-3)

<sup>1</sup> namespace <CppImplementationDataType.namespace\_0.symbol>

<sup>3</sup> namespace <CppImplementationDataType.namespace\_i.symbol>

<sup>5</sup> namespace <CppImplementationDataType.namespace\_N.symbol>

<sup>8</sup> } // namespace <CppImplementationDataType.namespace\_N.symbol> <sup>9</sup> } // namespace <CppImplementationDataType.namespace\_i.symbol> <sup>10</sup> } // namespace <CppImplementationDataType.namespace\_0.symbol>

**namespace** : are the namespace names as defined in [\[SWS\\_LBAP\\_00035\]](#page-13-0)

<span id="page-13-0"></span>**[SWS\_LBAP\_00035]**{DRAFT} **[CppImplementationTypes Header File](#page-7-5)s namespace hierarchy** dThe [ARA Language Binding Generator](#page-7-3) shall use the [SymbolProps](#page-62-0) aggregated in the role [CppImplementationDataType](#page-48-0).[namespace](#page-48-2) [TPS\_MANI\_01168], to construct the encapsulating C++ namespace hierarchy for the C++ data type inside the [CppImplementationTypes Header File](#page-7-5) according to

**CppImplementationDataType.namespace\_0.symbol** : is the first [CppImplemen](#page-48-0)[tationDataType](#page-48-0).[namespace](#page-48-2) in the ordered list, converted to lower-case.

14 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

case.

c*()*

2

2

c*()*

where:

example:

the format:

<sup>7</sup> ...

<sup>2</sup> {

<sup>4</sup> {

<sup>6</sup> {

where:

11

<sup>1</sup> path/to/myfc/...

data types

**CppImplementationDataType.namespace\_i.symbol** : are the intermediate [CppIm-](#page-48-0)

**CppImplementationDataType.namespace\_N.symbol** : is the last [CppImplemen](#page-48-0)[tationDataType](#page-48-0).[namespace](#page-48-2) in the ordered list, converted to lower-case.

<span id="page-14-1"></span>**[SWS\_LBAP\_00036]**{DRAFT} **[CppImplementationTypes Header File](#page-7-5)s multiple inclusion guard** dThe [ARA Language Binding Generator](#page-7-3) shall generate a multiple inclusion guard around the whole header file in each [CppImplementation-](#page-7-5)

**path** : is the relative path of the header file according to [\[SWS\\_LBAP\\_00034\]](#page-13-1) up to but

An AP model may define [AutosarDataPrototype](#page-45-0)s which can be typed by [Appli-](#page-44-1)

15 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[cationDataType](#page-44-1)s and/or by [CppImplementationDataType](#page-48-0)s.

omitting the file extension, with all path components separated by an underscore

case.

<sup>1</sup> namespace mydomain

<sup>6</sup> } // namespace myfc <sup>7</sup> } // namespace mydomain

<sup>1</sup> #ifndef <path>\_H\_ <sup>2</sup> #define <path>\_H\_

<sup>4</sup> #endif // <path>\_H\_

<sup>1</sup> #ifndef PATH\_TO\_MYFC\_H\_ <sup>2</sup> #define PATH\_TO\_MYFC\_H\_

<sup>4</sup> #endif // PATH\_TO\_MYFC\_H\_

See also [SWS\_CORE\_90002].c*()*

[Types Header File](#page-7-5) according to the format:

("\_"), converted to upper-case.

<sup>3</sup> namespace myfc

example:

<sup>5</sup> ...

<sup>3</sup> ...

where:

example:

<sup>3</sup> ...

<span id="page-14-0"></span>**7.1.1.2 Caveats**

<sup>2</sup> {

<sup>4</sup> {

8

5

5

c*()*

[plementationDataType](#page-48-0).[namespace](#page-48-2)s in the ordered list, converted to lower-

data types

Therefore it is required in the input configuration that every [ApplicationDataType](#page-44-1) used for the typing of a [DataPrototype](#page-50-0) is mapped by a [DataTypeMap](#page-51-0) to an [Cp-](#page-48-0)

The [PortInterfaceToDataTypeMapping](#page-56-1) associates a particular [PortInter](#page-56-0)[face](#page-56-0) with a [DataTypeMappingSet](#page-51-1) and defines thus the applicable [DataTypeMap](#page-51-0)s.

<span id="page-15-1"></span>**[SWS\_LBAP\_00001]**{DRAFT} **ARA generator rejection of unmapped data types** dThe [ARA Language Binding Generator](#page-7-3) shall treat model configurations containing a [AutosarDataPrototype](#page-45-0) which is typed by an [ApplicationDataType](#page-44-1)

<span id="page-15-2"></span>**[SWS\_LBAP\_00003]**{DRAFT} **ARA generator rejection of symbol clashes** dThe [ARA Language Binding Generator](#page-7-3) shall treat a potential symbol clash in a gen-

A symbol clash results from a generated [Language Binding](#page-7-0) containing 1+ symbols

The basis for the C++ [Language Binding](#page-7-0) is the C++ data type representation in [\[4\]](#page-8-7) chapter *"CppImplementationDataType"*. The [CppImplementationDataType](#page-48-0) is the point in the AUTOSAR data type tree where the implementation of the data type be-

For the following sub-chapters, it is **essential** to have an understanding of the AUTOSAR data type model from the perspective of [CppImplementationDataType](#page-48-0)

16 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

but not mapped to an [CppImplementationDataType](#page-48-0) as an error.c*()*

[pImplementationDataType](#page-48-0).

erated [Language Binding](#page-7-0) as an error.c*()*

<span id="page-15-0"></span>**7.1.2 CppImplementationDataType**

comes bound to the C++ language.

shown here in Figure [7.2.](#page-16-1)

in the same namespace with same symbol name.

data types

AbstractImplementationDataType CppImplementationDataTypeContextTarget

CppImplementationDataTypeElementQualifier

+ inplace: Boolean [0..1]

+typeReference 1

CppImplementationDataType

<span id="page-16-1"></span>**Figure 7.2: CppImplementationDataType**

Further, [constr\_1578] in [\[4\]](#page-8-7) **must** be applied to all [CppImplementationDataType](#page-48-0)s in the following sub-chapters - this sets the necessary restriction of applicable [cate-](#page-52-0)

Orthogonal to the [category](#page-52-0) attribute, [CppImplementationDataType](#page-48-0) is refined into two different sub-classes: [StdCppImplementationDataType](#page-58-1) and [CustomCp-](#page-50-1)

17 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[gory](#page-52-0) to [CppImplementationDataType](#page-48-0) sub-element in the data type tree.

+namespace 0..\* {ordered}

+templateArgument 0..\* {ordered} +namespace 0..\* {ordered}

SymbolProps

+typeReference 0..1

ImplementationProps + symbol: CIdentifier [0..1]

Referrable

ARElement

+ headerFile: String [0..1] + typeEmitter: NameToken [0..1]

0..1 +templateType

+ headerFile: String [0..1]

+allocator 0..1

+ arraySize: PositiveInteger [0..1]

0..\* {ordered}

CppTemplateArgument + category: CategoryString [0..1] + inplace: Boolean [0..1]

+ isOptional: Boolean [0..1]

[pImplementationDataType](#page-50-1) (Figure [7.3\)](#page-17-2)

AbstractImplementationDataTypeElement CppImplementationDataTypeContextTarget

+typeReference 0..1

Allocator

CppImplementationDataTypeElement

<span id="page-16-0"></span>**7.1.2.1 Sub-classes of CppImplementationDataType**

«atpVariation»

+subElement

data types

DataPrototype AutosarDataPrototype

CppImplementationDataTypeContextTarget

CppImplementationDataType

«isOfType»

<span id="page-17-2"></span>CustomCppImplementationDataType StdCppImplementationDataType

**Figure 7.3: Sub-classes of CppImplementationDataType**

The [StdCppImplementationDataType](#page-58-1) is the basis for [CppImplementation-](#page-48-0)

• indirectly: by AUTOSAR which provides an implementation (wrapper) in ara::core [\[7\]](#page-8-10), which is further based directly on the C++ standard, e.g. [7.1.6](#page-25-1)

For data types modeled by [CustomCppImplementationDataType](#page-50-1), this sub-class facilitates the specification of data type definitions that are taken as the basis for a C++ [Language Binding](#page-7-0) to custom implementations. In that case the declaration of the corresponding class shall be provided in the [headerFile](#page-48-3) of the [CustomCppImple-](#page-50-1)

In case of a [CustomCppImplementationDataType](#page-50-1) the model defines the following:

18 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

• [CustomCppImplementationDataType](#page-50-1).[shortName](#page-57-3): defines the C++ "class

[DataType](#page-48-0)s where the exact C++ serialization shall be provided either:

+ headerFile: String [0..1] + typeEmitter: NameToken [0..1]

+ arraySize: PositiveInteger [0..1]

AbstractImplementationDataType

ARElement AtpType AutosarDataType

> AtpBlueprint AtpBlueprintable

+type 0..1 {redefines atpType}

«atpVariation»

<span id="page-17-0"></span>**7.1.2.1.1 StdCppImplementationDataType**

• directly: by the C++ standard, e.g. [7.1.3,](#page-19-0)

<span id="page-17-1"></span>**7.1.2.1.2 CustomCppImplementationDataType**

name" of the custom implementation

[mentationDataType](#page-50-1).

data types

• [CustomCppImplementationDataType](#page-50-1).[namespace](#page-48-2): defines the C++ "name-

• [CustomCppImplementationDataType](#page-50-1).[headerFile](#page-48-3): defines the C++

Since the [CustomCppImplementationDataType](#page-50-1) shall be capable of serving as a drop-in replacement for the [StdCppImplementationDataType](#page-58-1) of the same [cat](#page-52-0)[egory](#page-52-0), it's public/protected access specifier needs to be compatible with the

This means that any existing AP application using the [StdCppImplementation-](#page-58-1)[DataType](#page-58-1) shall be able to use the corresponding [CustomCppImplementation-](#page-50-1)[DataType](#page-50-1) without requiring any modification of the code of the AP application. Only a

Thus the [CustomCppImplementationDataType](#page-50-1) should conform to the following:

• The [CustomCppImplementationDataType](#page-50-1) should provide the same properties (e.g. storage layout) as the corresponding [StdCppImplementa](#page-58-1)[tionDataType](#page-58-1). e.g., a [CustomCppImplementationDataType](#page-50-1) with [cate](#page-52-0)[gory](#page-52-0)=VECTOR shall store its elements contiguously in memory (in the same way

• The [CustomCppImplementationDataType](#page-50-1) should provide the same public (and protected member declarations if the class has no final specifier), member functions, and operators as the corresponding [StdCppImplementa](#page-58-1)[tionDataType](#page-58-1). The [CustomCppImplementationDataType](#page-50-1) may, however,

• The [CustomCppImplementationDataType](#page-50-1) should provide the same template<> arguments as the corresponding [StdCppImplementation-](#page-58-1)[DataType](#page-58-1). The [CustomCppImplementationDataType](#page-50-1) may, however, provide additional template<> arguments in case these may be omitted due to

• The method signatures of the member functions and operators of the [CustomCp](#page-50-1)[pImplementationDataType](#page-50-1) should be compatible to the corresponding member functions and operators of the [StdCppImplementationDataType](#page-58-1), i.e., they shall exhibit the same return type and the same arguments (i.e. position and type). The member functions and operators of the [CustomCppImplemen](#page-50-1)[tationDataType](#page-50-1) may, however, provide additional arguments in case these

• The member functions and operators of the [CustomCppImplementation-](#page-50-1)[DataType](#page-50-1) should provide the same template<> arguments (i.e. semantics and position) as the corresponding member functions and operators of the [Std-](#page-58-1)[CppImplementationDataType](#page-58-1). The member functions and operators of the [CustomCppImplementationDataType](#page-50-1) may, however, provide additional tem-

plate arguments in case these may be omitted due to default arguments,

19 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

space" of the custom implementation

corresponding [StdCppImplementationDataType](#page-58-1).

re-compile of the AP application shall be required.

default arguments,

may be omitted due to default arguments,

"header file" that contains the custom class declaration

as ara::core::Vector emulates std::vector),

provide additional members, member functions, and operators,

data types

• The member functions and operators of the [CustomCppImplementation-](#page-50-1)[DataType](#page-50-1) should exhibit the same or a lower computational complexity as the corresponding member functions and operators of the corresponding [Std-](#page-58-1)[CppImplementationDataType](#page-58-1). e.g., the operator[]() of a [CustomCp](#page-50-1)[pImplementationDataType](#page-50-1) with [category](#page-52-0)=VECTOR shall exhibit a constant computational complexity (in the same way as the operator[]() of ara::-

core::Vector emulates the same operator[]() from std::vector),

A Primitive CppImplementationDataType is classified by the [category](#page-52-0) at-

Models of [Primitive CppImplementationDataType](#page-19-2) should conform to [TPS\_-

<span id="page-19-1"></span>**[SWS\_LBAP\_00005]**{DRAFT} **Standardized [Primitive CppImplementation-](#page-19-2)[DataTypes](#page-19-2)s** dThe [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VALUE is al-

20 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-19-2"></span>[DataType](#page-58-1) of the same [category](#page-52-0),

lowed to have one of the following [shortName](#page-57-3)s:

<span id="page-19-3"></span>• int8\_t : see [SWS\_APT\_00001] in [\[8\]](#page-8-11),

<span id="page-19-4"></span>• int16\_t : see [SWS\_APT\_00004] in [\[8\]](#page-8-11),

<span id="page-19-5"></span>• int32\_t : see [SWS\_APT\_00007] in [\[8\]](#page-8-11),

<span id="page-19-6"></span>• int64\_t : see [SWS\_APT\_00010] in [\[8\]](#page-8-11),

<span id="page-19-7"></span>• uint8\_t : see [SWS\_APT\_00022] in [\[8\]](#page-8-11),

<span id="page-19-8"></span>• uint16\_t: see [SWS\_APT\_00025] in [\[8\]](#page-8-11),

<span id="page-19-9"></span>• uint32\_t: see [SWS\_APT\_00028] in [\[8\]](#page-8-11),

<span id="page-19-10"></span>• uint64\_t: see [SWS\_APT\_00031] in [\[8\]](#page-8-11),

• bool : see [SWS\_APT\_00049] in [\[8\]](#page-8-11),

• float : see [SWS\_APT\_00043] in [\[8\]](#page-8-11),

• double : see [SWS\_APT\_00046] in [\[8\]](#page-8-11),

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00122\)](#page-10-2)*

tribute of the [CppImplementationDataType](#page-48-0) set to VALUE.

<span id="page-19-0"></span>**7.1.3 Primitive Data Type**

MANI\_03192] in [\[4\]](#page-8-7).

• The serialization of [CustomCppImplementationDataType](#page-50-1)s of a specific [category](#page-52-0) shall be identical to the serialization of a [StdCppImplementation-](#page-58-1)

data types

Since only a defined set of [StdCppImplementationDataType](#page-58-1)s with [cate](#page-52-0)[gory](#page-52-0)=VALUE are supported, the primitive C++ data types float, bool and double are supported in addition to chosen fixed width integer types defined in the C++

<span id="page-20-3"></span>**[SWS\_LBAP\_00006]**{DRAFT} **[Primitive CppImplementationDataType](#page-19-2) fixed width integers** dIf a [StdCppImplementationDataType](#page-58-1) with the [category](#page-52-0)=VALUE is referenced in a [C++ Bound Interface](#page-7-8), the C++ standard library header <cstdint> shall be included if the [StdCppImplementationDataType](#page-58-1) has one of the

A String CppImplementationDataType is classified by the [category](#page-52-0) attribute

There are two possible serializations depending on whether an [Allocator](#page-44-3) is config-

<span id="page-20-4"></span>(de-)allocating storage when the object shall grow/shrink in length,

• with no [Allocator](#page-44-3) [\(7.1.4.1\)](#page-20-2): defer to the default C++ std::allocator for

• with [Allocator](#page-44-3) [\(7.1.4.2\)](#page-21-0): use a user provided [Allocator](#page-6-3) for (de-)allocating

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=STRING with no [Alloca-](#page-44-3)

21 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-20-0"></span>**7.1.3.1 Fixed Width Integer**

• [int8\\_t](#page-19-3)

• [int16\\_t](#page-19-4)

• [int32\\_t](#page-19-5)

• [int64\\_t](#page-19-6)

• [uint8\\_t](#page-19-7)

• [uint16\\_t](#page-19-8)

• [uint32\\_t](#page-19-9)

• [uint64\\_t](#page-19-10)

<span id="page-20-1"></span>**7.1.4 String Data Type**

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

ured in a model:

<span id="page-20-2"></span>**7.1.4.1 No Allocator**

standard library header <cstdint>.

following [Cpp Implementation Data Type symbols](#page-12-4):

of the [CppImplementationDataType](#page-48-0) set to STRING.

storage when the object shall grow/shrink in length,

[tor](#page-44-3) should conform to [TPS\_MANI\_03179] in [\[4\]](#page-8-7).

data types

If no [Allocator](#page-44-3) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_03001] and related items in chapter *"String data types"* in [\[7\]](#page-8-10).

<span id="page-21-2"></span>**[SWS\_LBAP\_00015]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=STRING without [Allocator](#page-44-3)** dFor each [StdCppImplementationDataType](#page-58-1)

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [String Cp-](#page-20-4)

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=STRING with [Allocator](#page-44-3)

If an [Allocator](#page-44-3) is used in a model, the generated [C++ Language Binding](#page-7-2) shall

<span id="page-21-3"></span>**[SWS\_LBAP\_00016]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=STRING with [Allocator](#page-44-3)** dIf a [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=STRING contains a [templateArgument](#page-48-4) that points with the [allocator](#page-50-2)

**<allocator>** is the <allocator namespace>::<allocator [shortName](#page-57-3)> of the defined

An Array CppImplementationDataType is classified by the [category](#page-52-0) attribute

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=ARRAY should conform to: [TPS\_MANI\_03170], [TPS\_MANI\_03171], [constr\_3433], [TPS\_MANI\_03172], [TPS\_-

22 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-21-4"></span>[pImplementationDataType](#page-20-4) with the [allocator](#page-50-2) reference,

[Allocator](#page-44-3) that is referenced by a [CppTemplateArgument](#page-50-3) of [String Cp-](#page-20-4)

reference to a custom [Allocator](#page-44-3) the following type is declared: <sup>1</sup> using <name> = ara::core::BasicString< <allocator> >;

**<name>** is as per <name> in [\[SWS\\_LBAP\\_00015\]](#page-21-2),

of the [CppImplementationDataType](#page-48-0) set to ARRAY.

of [category](#page-52-0)=STRING there shall exist the corresponding type declaration as:

<sup>1</sup> using <name> = ara::core::String;

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

<span id="page-21-0"></span>**7.1.4.2 Allocator**

[pImplementationDataType](#page-20-4).

should conform to [TPS\_MANI\_03188] in [\[4\]](#page-8-7).

conform to [SWS\_CORE\_03000] in [\[7\]](#page-8-10).

c*[\(RS\\_AP\\_00127,](#page-10-3) [RS\\_AP\\_00114\)](#page-10-1)*

<span id="page-21-1"></span>**7.1.5 Array Data Type**

MANI\_03173] in [\[4\]](#page-8-7).

where:

2

where:

data types

[Array CppImplementationDataType](#page-21-4) serializations depend on the following infor-

derlying) data type of the array elements,

<span id="page-22-0"></span>**7.1.5.1 StdCppImplementationDataType**

items in chapter *"Array data type"* in [\[7\]](#page-8-10).

[plementationDataType](#page-21-4),

the declaration of the data type

The array size is defined with the [arraySize](#page-48-5) attribute.

<sup>1</sup> using <name> = ara::core::Array< <element>, <size> >;

<span id="page-22-1"></span>**7.1.5.1.1 One-dimensional**

declaration as:

where:

2

the array contains a further nested array/vector.[2](#page-22-3)

• [arraySize](#page-48-5): the number of elements for each dimension,

• the [CppTemplateArgument](#page-50-3).[templateType](#page-50-4): determines the referenced (un-

• the number of dimensions (one- or multi-dimensional): determined by whether

• [inplace](#page-50-5): determines whether the "raw" underlying data type shall be directly generated, or whether the "symbolic" name of the referenced type shall be used

Note: even if an [Array CppImplementationDataType](#page-21-4) holds nested elements of types different from [Array CppImplementationDataType](#page-21-4) which itself has array or vector elements, the term *one-dimensional* applies for the definition of the data type.

If the sub-class [StdCppImplementationDataType](#page-58-1) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_01201] and related

A *one-dimensional* [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=ARRAY aggregates exactly one [templateArgument](#page-48-4) that defines the type of elements that are contained in the array with the [templateType](#page-50-4) reference, e.g. in case of a onedimensional array of uint16 elements the [templateType](#page-50-4) reference will point to a [Primitive CppImplementationDataType](#page-19-2) that represents the uint16 element.

<span id="page-22-2"></span>**[SWS\_LBAP\_00007]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=ARRAY with one dimension** dFor each [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=ARRAY with one dimension, there shall exist the corresponding type

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Array CppIm-](#page-21-4)

<span id="page-22-3"></span>the term *dimension* is not related to the physical "size" in memory, but to the "length" semantics in

23 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

,

mation:

data types

**<element>** is the array element specification. It is defined by the [templateArgu-](#page-48-4)

reference.

[DataType](#page-48-0) is ignored,

**<size>** is the defined [arraySize](#page-48-5).

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

this will result in the following code:

<sup>2</sup> using MyArray = ara::core::Array< std::uint16\_t, 5> >;

<sup>2</sup> using MyInsideArray = ara::core::Array<std::uint16\_t, 10>;

<sup>3</sup> using MyArray = ara::core::Array<MyInsideArray, 5>;

<sup>1</sup> // example: inplace=true

<sup>1</sup> // example: inplace=false

<span id="page-23-0"></span>**7.1.5.1.2 Multi-dimensional**

elements that are contained in the array.

following code:

[ment](#page-48-4) that refers to a [CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4)

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used, and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

generated **orthogonal** to the declaration of the ara::core::Array,

In the case of a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ARRAY and the [shortName](#page-57-3) *MyArray* has a [CppTemplateArgument](#page-50-3) that points with the [template-](#page-50-4)[Type](#page-50-4) reference to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VALUE and *that* [StdCppImplementationDataType](#page-58-1).[category](#page-52-0)=VALUE has a [short-](#page-57-3)[Name](#page-57-3)=[uint16\\_t](#page-19-8) and the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true

If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, this will result in the

A *multi-dimensional* [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=ARRAY contains nested [CppImplementationDataType](#page-48-0)s of [category](#page-52-0)=ARRAY. This means, that the [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=ARRAY will refer to a [CppImplemen](#page-48-0)[tationDataType](#page-48-0) of [category](#page-52-0)=ARRAY via the aggregated [templateArgument](#page-48-4).

Such a definition describes a *two-dimensional* [Array CppImplementation-](#page-21-4)[DataType](#page-21-4); consequently a type with more dimensions is described by just nesting more [CppImplementationDataType](#page-48-0)s of [category](#page-52-0)=ARRAY. The innermost [Cp](#page-48-0)[pImplementationDataType](#page-48-0) of [category](#page-52-0)=ARRAY has the reference to the type of

24 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an anonymous [CppImplementationDataType](#page-48-0) is generated as the value type of the array and the [shortName](#page-57-3) of the referenced [CppImplementation-](#page-48-0)

data types

<span id="page-24-2"></span>**[SWS\_LBAP\_00008]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=ARRAY with multiple dimensions** dFor each [Array CppImplementation-](#page-21-4)[DataType](#page-21-4) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_LBAP\\_00007\]](#page-22-2) as base where <element> has a nested array for each additional dimension. The total number of dimensions is equal to the number of nested [CppImplementationDataType](#page-48-0)s with [category](#page-52-0)=ARRAY plus one for the top level [Array CppImplementationDataType](#page-21-4). The array element itself is specified by the innermost [CppImplementationDataType](#page-48-0) with [category](#page-52-0)

<sup>1</sup> using My2DimArray = ara::core::Array<ara::core::Array<std::uint16, 3>, 2>;

Please note that [\[SWS\\_LBAP\\_00008\]](#page-24-2) and a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ARRAY leads to an ara::core::Array type definition where the <size> definitions for each dimension are ordered from the leaf to the root [Imple](#page-54-1)[mentationDataTypeElement](#page-54-1), which is the same layout as the corresponding Cstyle array type definition where the <size> definitions for each dimension are ordered

If the sub-class [CustomCppImplementationDataType](#page-50-1) is used, the array will be implemented as a custom array that is declared in the [headerFile](#page-48-3) of the [Custom-](#page-50-1)

<span id="page-24-3"></span>**[SWS\_LBAP\_00009]**{DRAFT} **[CustomCppImplementationDataType](#page-50-1) of [cate](#page-52-0)[gory](#page-52-0)=ARRAY** dIf a [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=ARRAY is used, that contains a single [templateArgument](#page-48-4) that refers to a [CppImplementa](#page-48-0)[tionDataType](#page-48-0) with the [templateType](#page-50-4) reference and has the [arraySize](#page-48-5) attribute set to a value the following type declaration shall be available in the included [header-](#page-48-3)

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Custom-](#page-50-1)[CppImplementationDataType](#page-50-1) of [category](#page-52-0)=ARRAY. Please note that the [namespace](#page-48-2) that is defined with an ordered list of defined [symbol](#page-55-2) is already

**<element>** is the array element specification. It is defined by the [templateArgu](#page-48-4)[ment](#page-48-4) that refers to the array element with the [templateType](#page-50-4) reference.

25 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

different from ARRAY.

from the root to the leaf, like:

<span id="page-24-1"></span>**7.1.5.2.1 One-dimensional**

[CppImplementationDataType](#page-50-1).

<sup>1</sup> <ClassName>< <element>, <size> >;

handled by [\[SWS\\_LBAP\\_00035\]](#page-13-0),

where:

<sup>1</sup> using My2DimArray = std::uint16\_t[2][3];

<span id="page-24-0"></span>**7.1.5.2 CustomCppImplementationDataType**

[File](#page-48-3) of the [CustomCppImplementationDataType](#page-50-1):

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

data types

Please note that multi-dimensional [CustomCppImplementationDataType](#page-50-1)s of [category](#page-52-0)=ARRAY are handled in the same way as [StdCppImplementation-](#page-58-1)[DataType](#page-58-1)s of [category](#page-52-0)=ARRAY. [\[SWS\\_LBAP\\_00008\]](#page-24-2) is also valid for [CustomCp-](#page-50-1)

<span id="page-25-2"></span>A Vector CppImplementationDataType is classified by the [category](#page-52-0) attribute

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR should conform to: [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186], [TPS\_MANI\_-

[Vector CppImplementationDataType](#page-25-2) serializations depend on the following in-

• the [CppTemplateArgument](#page-50-3).[templateType](#page-50-4): determines the referenced (un-

• the number of dimensions (one- or multi-dimensional) determined by whether the

• an optional [CppTemplateArgument](#page-50-3).[allocator](#page-50-2) that is used to acquire/release

• [inplace](#page-50-5): determines whether the "raw" underlying data type shall be directly generated, or whether the "symbolic" name of the referenced type shall be used,

The [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VECTOR is allowed to have one [templateArgument](#page-48-4) that points with the [templateType](#page-50-4) reference to the data

A [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR aggregates one [tem](#page-48-4)[plateArgument](#page-48-4) that defines the type of elements that are contained in the vector with the [templateType](#page-50-4) reference, e.g. in case of an one-dimensional vector of uint16 elements the [templateType](#page-50-4) reference will point to a [Primitive CppImplemen-](#page-19-2)

26 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

vector contains a further nested array/vector (see footnote in [7.1.5\)](#page-21-1),

memory and to construct/destroy the elements in that memory,

**<size>** is the defined [arraySize](#page-48-5).

[pImplementationDataType](#page-50-1)s of [category](#page-52-0)=ARRAY.

of the [CppImplementationDataType](#page-48-0) set to VECTOR.

derlying) data type of the vector elements,

type of elements that are contained in the vector.

[tationDataType](#page-19-2) that represents the [uint16\\_t](#page-19-8) element.

<span id="page-25-0"></span>**7.1.5.2.2 Multi-dimensional**

<span id="page-25-1"></span>**7.1.6 Vector Data Type**

03177] in [\[4\]](#page-8-7).

formation:

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

data types

Optionally the [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR may aggregate a second [templateArgument](#page-48-4) that defines the used [Allocator](#page-44-3) with the [al](#page-50-2)[locator](#page-50-2) reference. The type of the [Allocator](#page-44-3) is the same as the data type the

If an [Allocator](#page-44-3) is referenced then the attribute [arraySize](#page-48-5) in the [CppImplemen](#page-48-0)[tationDataType](#page-48-0) of [category](#page-52-0)=VECTOR can be used to define the maximal size of

<span id="page-26-0"></span>**[SWS\_LBAP\_00017]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=VECTOR with one dimension, without [Allocator](#page-44-3)** dFor each [StdCppImple](#page-58-1)[mentationDataType](#page-58-1) of [category](#page-52-0)=VECTOR having only one dimension, there shall

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Vector Cp-](#page-25-2)

**<element>** is the vector element specification. It is defined by the [templateArgu-](#page-48-4)

[ment](#page-48-4) that refers to a [CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4) reference. The referenced [CppImplementationDataType](#page-48-0) itself can be one of

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is is generated **orthogonal** to the declaration of the ara::core::Vector,

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an anonymous [CppImplementationDataType](#page-48-0) is defined as the value type of the vector and the [shortName](#page-57-3) of the referenced [CppImplementation-](#page-48-0)

In case that a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VECTOR and the [shortName](#page-57-3) *MyVector* has a [CppTemplateArgument](#page-50-3) that points with the [templateType](#page-50-4) reference to a [StdCppImplementationDataType](#page-58-1) with [cate](#page-52-0)[gory](#page-52-0)=VECTOR and the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true this

If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false this will result in the

27 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<sup>1</sup> using MyVector = ara::core::Vector< ara::core::Vector<std::uint16\_t> >;

vector consists of.

exist the corresponding type declaration as:

[pImplementationDataType](#page-25-2).

the data types allowed for the AP.

[DataType](#page-48-0) is ignored,

<sup>1</sup> using MyVector = ara::core::Vector<MyInsideVector>; <sup>2</sup> using MyInsideVector = ara::core::Vector<std::uint16\_t>;

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

will result in the following code:

following code:

<sup>1</sup> using <name> = ara::core::Vector< <element> >;

the vector.

where:

data types

If the sub-class [StdCppImplementationDataType](#page-58-1) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_01301] and related

<span id="page-27-2"></span>**[SWS\_LBAP\_00018]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=VECTOR with one dimension, with [Allocator](#page-44-3)** dFor each [Vector CppIm](#page-25-2)[plementationDataType](#page-25-2) having only one dimension and a defined [Allocator](#page-44-3) without a defined [arraySize](#page-48-5), there shall exist the corresponding type declaration as:

<sup>1</sup> using <name> = ara::core::Vector< <element>, <allocator<element>> >.

If an [arraySize](#page-48-5) is defined, the corresponding type declaration shall exist as:

<sup>1</sup> using <name> = ara::core::Vector< <element>, <allocator<<element>,<maxSize

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Vector Cp-](#page-25-2)

**<element>** is the vector element specification. It is defined by the [templateArgu-](#page-48-4)

[ment](#page-48-4) that refers to a [CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4) reference. The referenced [CppImplementationDataType](#page-48-0) itself can be one of

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an unnamed [CppImplementationDataType](#page-48-0) is defined as value type of the vector and the [shortName](#page-57-3) of the referenced [CppImplementation-](#page-48-0)

**<allocator>** is the <allocator namespace>::<allocator [shortName](#page-57-3)> of the defined

28 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[Allocator](#page-44-3) that is referenced by a [CppTemplateArgument](#page-50-3) of [Vector Cp](#page-25-2)[pImplementationDataType](#page-25-2) with the [allocator](#page-50-2) reference. The allocator receives as template arguments the element and the maxSize as number of elements of the vector. Attempts to resize the vector to a size greater than maxSize will lead to the allocator throwing an exception of type std::-

<span id="page-27-0"></span>**7.1.6.1 StdCppImplementationDataType**

items in chapter *"Vector data type"* in [\[7\]](#page-8-10).

[pImplementationDataType](#page-25-2),

the data types allowed for the AP.

[DataType](#page-48-0) is ignored,

bad\_array\_new\_length,

defined **outside** of the vector,

<span id="page-27-1"></span>**7.1.6.1.1 One-dimensional**

>>> >;

where:

data types

**<maxSize>** is the defined [arraySize](#page-48-5) as number of elements of the [StdCppIm-](#page-58-1)

A *multi-dimensional* [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR contains nested [CppImplementationDataType](#page-48-0)s of [category](#page-52-0)=VECTOR. This means, that the [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR will refer to a [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR via the aggregated [tem-](#page-48-4)

Such a definition describes a *two-dimensional* [Vector CppImplementation-](#page-25-2)[DataType](#page-25-2); consequently a type with more dimensions is described by just nesting more [CppImplementationDataType](#page-48-0)s of [category](#page-52-0)=VECTOR. The innermost [Cp](#page-48-0)[pImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR has the reference to the type

<span id="page-28-1"></span>**[SWS\_LBAP\_00019]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=VECTOR with multiple dimensions** dFor each [Vector CppImplementa](#page-25-2)[tionDataType](#page-25-2) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_LBAP\\_00017\]](#page-26-0) or [\[SWS\\_LBAP\\_00018\]](#page-27-2) as base where <element> has a nested vector for each additional dimension. The total number of dimensions is equal to the number of nested [CppImplemen](#page-48-0)[tationDataType](#page-48-0)s with [category](#page-52-0)=VECTOR plus one for the top level [Vector](#page-25-2) [CppImplementationDataType](#page-25-2). The vector element itself is specified by the innermost [CppImplementationDataType](#page-48-0) with [category](#page-52-0) different from VECTOR.c

For a *two-dimensional* [Vector CppImplementationDataType](#page-25-2), as it is given as example for the definition of a *Rectangular Vector Data Type* in [\[4\]](#page-8-7), the corresponding

<span id="page-28-2"></span>**[SWS\_LBAP\_00020]**{DRAFT} **[CppImplementationDataType](#page-48-0) with [cate](#page-52-0)[gory](#page-52-0)=VECTOR size semantics** dThe size of an [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VECTOR that is specified in [CppImplementationDataType](#page-48-0).[arraySize](#page-48-5) will only be taken into account when the respective [CppImplementationDataType](#page-48-0)

<span id="page-28-3"></span>**[SWS\_LBAP\_00021]**{DRAFT} **Imposing memory limits with [Allocator](#page-44-3)** d[CppIm](#page-48-0)[plementationDataType](#page-48-0)s which support the [CppTemplateArgument](#page-50-3).[Allocator](#page-44-3) according to [\[SWS\\_LBAP\\_00018\]](#page-27-2), may in their respective implementations, restrict the

29 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<sup>1</sup> using DynamicDataArrayImplRectangular = ara::core::Vector< ara::core::

defines an [Allocator](#page-44-3) as defined in [\[SWS\\_LBAP\\_00018\]](#page-27-2).c*()*

parameter of the <allocator>,

of elements that are contained in the vector.

type declaration would look like this:

Vector<std::uint16\_t> >;

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

<span id="page-28-0"></span>**7.1.6.1.2 Multi-dimensional**

[plateArgument](#page-48-4).

*()*

[plementationDataType](#page-58-1) of [category](#page-52-0)=VECTOR. The maxSize is a template

data types

maximum size of usable memory at the time of memory allocation in a [C++ Language](#page-7-2)

If the sub-class [CustomCppImplementationDataType](#page-50-1) is used, the vector will be implemented as a custom vector that is declared in the [headerFile](#page-48-3) of the [Custom-](#page-50-1)

<span id="page-29-2"></span>**[SWS\_LBAP\_00022]**{DRAFT} **[CustomCppImplementationDataType](#page-50-1) of [cate](#page-52-0)[gory](#page-52-0)=VECTOR** dIf a [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VECTOR is used that contains a single [templateArgument](#page-48-4) that refers to a [CppImplemen](#page-48-0)[tationDataType](#page-48-0) with the [templateType](#page-50-4) reference, the following type declaration shall be available in the included [headerFile](#page-48-3) of the [CustomCppImplementation-](#page-50-1)

For each [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VECTOR and a defined [Allocator](#page-44-3) without a defined [arraySize](#page-48-5), there shall exist the corresponding

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Custom-](#page-50-1)[CppImplementationDataType](#page-50-1) of [category](#page-52-0)=VECTOR. Please note that the [namespace](#page-48-2) that is defined with an ordered list of defined [symbol](#page-55-2) is already

**<element>** is the vector element specification. It is defined by the [templateArgu](#page-48-4)[ment](#page-48-4) that refers to the vector element with the [templateType](#page-50-4) reference,

**<allocator>** is the <allocator namespace>::<allocator [shortName](#page-57-3)> of the defined

30 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[pImplementationDataType](#page-25-2) with the [allocator](#page-50-2) reference,

[Allocator](#page-44-3) that is referenced by a [CppTemplateArgument](#page-50-3) of [Vector Cp-](#page-25-2)

If an [arraySize](#page-48-5) is defined, the corresponding type declaration shall exist as:

[Binding](#page-7-2).c*()*

[DataType](#page-50-1):

where:

<span id="page-29-0"></span>**7.1.6.2 CustomCppImplementationDataType**

<sup>1</sup> <ClassName>< <element>, <allocator<element>> >

handled by [\[SWS\\_LBAP\\_00035\]](#page-13-0),

**<maxSize>** is the defined [arraySize](#page-48-5).

<sup>1</sup> <ClassName>< <element>, <allocator<element>,<maxSize>> >

[CppImplementationDataType](#page-50-1).

<span id="page-29-1"></span>**7.1.6.2.1 One-dimensional**

<sup>1</sup> <ClassName>< <element> >;

type declaration as:

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

data types

Please note that multi-dimensional [CustomCppImplementationDataType](#page-50-1)s of [category](#page-52-0)=VECTOR are handled in the same way as [StdCppImplementation-](#page-58-1)[DataType](#page-58-1)s of [category](#page-52-0)=VECTOR. [\[SWS\\_LBAP\\_00019\]](#page-28-1) is also valid for [Custom-](#page-50-1)

A Structure CppImplementationDataType is classified by the [category](#page-52-0) attribute of the [StdCppImplementationDataType](#page-58-1) set to STRUCTURE that has aggre-

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=STRUCTURE should con-

<span id="page-30-3"></span>**[SWS\_LBAP\_00010]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=STRUCTURE** dFor each [Structure CppImplementationDataType](#page-30-5), there

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Structure](#page-30-5)

**<elements>** are record element specifications defined in [Structure CppImple-](#page-30-5)

<span id="page-30-4"></span>**[SWS\_LBAP\_00011]**{DRAFT} **Structure element specification typed by [Cp](#page-48-0)[pImplementationDataType](#page-48-0)** dRecord element specifications <elements> of

31 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[mentationDataType](#page-30-5) by ordered [CppImplementationDataTypeElement](#page-49-0)s. For each record element defined by one [CppImplementationDataTypeEle](#page-49-0)[ment](#page-49-0) one record element specification <elements> is defined. The record element specifications shall be ordered according to the order of the related [Cp](#page-49-0)[pImplementationDataTypeElement](#page-49-0)s in the input configuration. Sequential

gated [CppImplementationDataTypeElement](#page-49-0)s in the role [subElement](#page-48-6).

[CppImplementationDataType](#page-50-1)s of [category](#page-52-0)=VECTOR.

<span id="page-30-0"></span>**7.1.6.2.2 Multi-dimensional**

<span id="page-30-1"></span>**7.1.7 Structure Data Type**

form to [TPS\_MANI\_03181] in [\[4\]](#page-8-7).

<sup>1</sup> struct <name> {<elements>};

where:

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

<sup>1</sup> <type> <name>;

where:

**<type>**

[\[SWS\\_LBAP\\_00010\]](#page-30-3) shall exist as

<span id="page-30-2"></span>**7.1.7.1 StdCppImplementationDataType**

shall exist the corresponding type declaration as:

[CppImplementationDataType](#page-30-5),

record elements are separated with a semi-colon.

<span id="page-30-5"></span>data types

• is the [Cpp Implementation Data Type symbol](#page-12-4) of the referred [Cp](#page-48-0)[pImplementationDataType](#page-48-0) if the [typeReference](#page-49-1) is marked with [in](#page-49-2)[place=](#page-49-2)false. In this case the type declaration of the referenced [Cp](#page-48-0)[pImplementationDataType](#page-48-0) is generated **outside** of the scope of the

• is the type declaration of the referenced [CppImplementationDataType](#page-48-0) if the [typeReference](#page-49-1) is marked with [inplace=](#page-49-2)true. In this case the type

declaration is generated **inside** the scope of the struct,

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ARRAY and [inplace=](#page-49-2)false for the [typeReference](#page-49-1) a using declaration shall exist **outside** the scope of the

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ARRAY and [inplace=](#page-49-2)true for the [typeReference](#page-49-1) an anonymous array shall be defined as a member type of the struct and the [shortName](#page-57-3) of the referenced [StdCppImplementationDataType](#page-58-1) is

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VECTOR and [inplace=](#page-49-2)false for the [typeReference](#page-49-1) a using-declaration shall exist **outside** of the structure ac-

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VECTOR and [inplace=](#page-49-2)true for the [typeReference](#page-49-1) an anonymous vector shall be defined as a member type of the struct and the [shortName](#page-57-3) of the referenced [StdCppImplementationDataType](#page-58-1)

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VARIANT and [in](#page-49-2)[place=](#page-49-2)false for the [typeReference](#page-49-1) a using-declaration shall exist **outside** of the

32 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

**<name>** is the [shortName](#page-57-3) of the [ImplementationDataTypeElement](#page-54-1).

struct,

struct according to the rules defined in [7.1.5.](#page-21-1)

<sup>5</sup> using MyArray = ara::core::Array<std::uint8\_t, 5>;

<sup>2</sup> ara::core::Array<std::uint8\_t, 5> elementX;

structure according to the rules defined in [7.1.10.](#page-39-1)

cording to the rules defined in [7.1.6.](#page-25-1)

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

<sup>1</sup> struct Foo {

ignored.

<sup>3</sup> };

<sup>1</sup> struct Foo {

is ignored.

<sup>3</sup> }; 4

<sup>2</sup> MyArray elementX;

data types

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=VARIANT and [inplace=](#page-49-2)true for the [typeReference](#page-49-1) an anonymous variant shall be defined as a member type of the struct and the [shortName](#page-57-3) of the referenced [StdCppImplementationDataType](#page-58-1)

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP and [in](#page-49-2)[place=](#page-49-2)false for the [typeReference](#page-49-1) a using-declaration shall exist **outside** of the

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP and [in](#page-49-2)[place=](#page-49-2)true for the [typeReference](#page-49-1) an anonymous map shall be defined as a member type of the struct and the [shortName](#page-57-3) of the referenced [StdCppImplementa-](#page-58-1)

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=STRUCTURE and [in](#page-49-2)[place=](#page-49-2)false for the [typeReference](#page-49-1) a struct-declaration shall exist **outside** of the

If the [CppImplementationDataTypeElement](#page-49-0) points with the [typeReference](#page-49-1) to a [StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=STRUCTURE and [in](#page-49-2)[place=](#page-49-2)true for the [typeReference](#page-49-1) an anonymous struct shall be defined as a member type of the struct and the [shortName](#page-57-3) of the referenced [StdCppImplemen-](#page-58-1)

<span id="page-32-1"></span>**[SWS\_LBAP\_00012]**{DRAFT} **Accessing optional record elements inside a [Structure CppImplementationDataType](#page-30-5) that are serialized with the Tag-**

33 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

structure according to the rules defined in [7.1.9.](#page-35-0)

structure according to the rule defined in [\[SWS\\_LBAP\\_00010\]](#page-30-3).

[tionDataType](#page-58-1) is ignored.

[tationDataType](#page-58-1) is ignored.

<span id="page-32-0"></span>**7.1.7.2 Optional Elements**

**Length-Value principle.** d

is ignored.

<sup>1</sup> struct Foo { <sup>2</sup> Bar elementX;

<sup>5</sup> struct Bar { <sup>6</sup> ... <sup>7</sup> };

<sup>1</sup> struct Foo { <sup>2</sup> struct { <sup>3</sup> ... <sup>4</sup> } elementX;

<sup>5</sup> };

<sup>3</sup> }; 4

data types

Optional record elements are modeled according to [TPS\_MANI\_01185]. For each [CppImplementationDataTypeElement](#page-49-0) inside a [Structure CppImple](#page-30-5)[mentationDataType](#page-30-5) which has [CppImplementationDataTypeElement](#page-49-0).[isOp-](#page-49-3)

**<struct\_name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the

**<element\_name>** is the [shortName](#page-57-3) of the optional [CppImplementation-](#page-49-0)

• is the [shortName](#page-57-3) of the referred [CppImplementationDataType](#page-48-0) if the [typeReference](#page-49-1) is marked with [inplace=](#page-49-2)false. In this case the type declaration of the referenced [CppImplementationDataType](#page-48-0) is defined

• is the type declaration of the referenced [CppImplementationDataType](#page-48-0) if the [typeReference](#page-49-1) is marked with [inplace=](#page-49-2)true. In this case the type

If a [CppImplementationDataTypeElement](#page-49-0).[isOptional](#page-49-3) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_01033] and re-

An Enumeration Data Type is classified by a [Redefinition CppImplementa](#page-41-4)[tionDataType](#page-41-4) that boils down to a [Primitive CppImplementationDataType](#page-19-2) having a [SwDataDefProps](#page-58-2) referencing a [CompuMethod](#page-46-0), where the [CompuMethod](#page-46-0)

• and has a [CompuScales](#page-48-7) container located in the [compuInternalToPhys](#page-46-1) con-

34 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[tional](#page-49-3)=TRUE, there shall exist the corresponding type declaration as:

<sup>2</sup> ara::core::Optional<element\_datatype> <element\_name>;

[Structure CppImplementationDataType](#page-30-5)

declaration is defined **inside** of the struct,

<sup>1</sup> struct <struct\_name> {

<sup>6</sup> struct MyStruct {

<sup>5</sup> // example with <element\_datatype>=bool

<sup>7</sup> ara::core::Optional<bool> myBool;

[DataTypeElement](#page-49-0),

**outside** of the struct,

lated items in chapter *"Optional data type"* in [\[7\]](#page-8-10).

<span id="page-33-1"></span>• the [category](#page-52-0) attribute set to TEXTTABLE,

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

<span id="page-33-0"></span>**7.1.8 Enumeration Data Type**

**<element\_datatype>**

<sup>3</sup> } 4

<sup>8</sup> }

where:

has:

tainer,

data types

• and the [CompuScales](#page-48-7) container has [CompuScale](#page-47-0)s in role [compuScale](#page-48-8) with point ranges only (i.e. lower and upper limit of a [CompuScale](#page-47-0) are identical),

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an Enumeration is a first-class object and can take any of these enumerators

It is recommended that the underlying type of the enumeration should be explicitly defined to achieve both type safety and a fixed, well-defined size. Additionally, declaring enumerations as scoped enumeration classes avoids the need of unique enumerator

Therefore, enumerations being both typed and scoped are used instead of unscoped C++ enumerations; the underlying type is to be provided by the input configuration by

Models of [Enumeration Data Type](#page-33-1) should conform to [TPS\_MANI\_03187] in [\[4\]](#page-8-7).

<span id="page-34-0"></span>**[SWS\_LBAP\_00027]**{DRAFT} **Enumeration Data Type** dFor each [Enumeration](#page-33-1) [Data Type](#page-33-1) (transitively) referenced by a [C++ Bound Interface](#page-7-8), there shall exist

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Redefinition](#page-41-4)

**<type>** is the [Primitive CppImplementationDataType](#page-19-2) that is referenced by

The enumerator names base on the CompuScale code symbolic name as defined

<span id="page-34-1"></span>**[SWS\_LBAP\_00028]**{DRAFT} **[Enumeration Data Type](#page-33-1) - enumerators** dFor each [CompuScale](#page-47-0) with point range (i.e., [lowerLimit](#page-47-1) equals [upperLimit](#page-47-2) and both [lowerLimit](#page-47-1).[intervalType](#page-55-3) and [upperLimit](#page-47-2).[intervalType](#page-55-3) are either missing or set to CLOSED) in the [Enumeration Data Type](#page-33-1), there shall exist the correspond-

35 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

ing enumeration nested in the declaration defined by [\[SWS\\_LBAP\\_00028\]](#page-34-1) as:

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_LBAP\\_00028\]](#page-34-1).

the [Redefinition CppImplementationDataType](#page-41-4).

[CppImplementationDataType](#page-41-4) that boils down to a [Primitive CppImple-](#page-19-2)

as a value.

names.

<sup>3</sup> };

where:

where:

defining an [Enumeration Data Type](#page-33-1).

the corresponding type declaration as:

<sup>1</sup> enum class <name> : <type> {

[mentationDataType](#page-19-2).

in [TPS\_SWCT\_01569] in [\[3\]](#page-8-6).

<sup>1</sup> <enumeratorLiteral> = <initializer><suffix>,

<sup>2</sup> <enumerator-list>

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

data types

**<enumeratorLiteral>** is the name of the enumerator according to the following

1. the C++ compliant identifier specified by the [symbol](#page-47-3) attribute of [CompuS-](#page-47-0)

2. the string specified by the value of [vt](#page-46-2) element of the [CompuConst](#page-45-2) of the

3. the string specified by the value of [shortLabel](#page-47-4) attribute of [CompuScale](#page-47-0) if

**<initializer>** is the [CompuScale](#page-47-0)'s point range used as enumerator initializer,

**<suffix>** shall be "U" if <type> of [\[SWS\\_LBAP\\_00027\]](#page-34-0) is an unsigned data type

**<suffix>** shall be empty if it is a signed data type (i.e. if the [Redefinition](#page-41-4)

<span id="page-35-2"></span>**[SWS\_LBAP\_00029]**{DRAFT} **[Enumeration Data Type](#page-33-1) - skip [CompuScale](#page-47-0)s with non-point range** dAny [CompuScale](#page-47-0) with non-point range shall be simply skipped, i.e., no enumeration according to [\[SWS\\_LBAP\\_00028\]](#page-34-1) shall be generated

<span id="page-35-3"></span>**[SWS\_LBAP\_00030]**{DRAFT} **ARA generator rejection of incomplete [Enumer](#page-33-1)[ation Data Type](#page-33-1)s** dIf the input configuration contains an [Enumeration Data](#page-33-1) [Type](#page-33-1) and the name of an enumerator can not be determined according to [\[SWS\\_LBAP\\_00028\]](#page-34-1), the ARA generator shall reject this input as an invalid configu-

<span id="page-35-1"></span>An Associative Map CppImplementationDataType is classified by the [cate](#page-52-0)[gory](#page-52-0) attribute of the [CppImplementationDataType](#page-48-0) set to ASSOCIATIVE\_MAP.

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=ASSOCIATIVE\_MAP

36 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

(i.e. if the [Redefinition CppImplementationDataType](#page-41-4) boils down to a [Primitive CppImplementationDataType](#page-19-2) where the [Cpp Implemen](#page-12-4)[tation Data Type symbol](#page-12-4) equals: [uint8\\_t](#page-19-7), [uint16\\_t](#page-19-8), [uint32\\_t](#page-19-9) or

[CppImplementationDataType](#page-41-4) boils down to a [Primitive CppImple](#page-19-2)[mentationDataType](#page-19-2) where the [Cpp Implementation Data Type sym-](#page-12-4)

rule (lower values indicate higher priority):

[cale](#page-47-0) if this attribute is available and not empty,

[CompuScale](#page-47-0) if the value is a valid C++ identifier,

[bol](#page-12-4) equals: [int8\\_t](#page-19-3), [int16\\_t](#page-19-4), [int32\\_t](#page-19-5) or [int64\\_t](#page-19-6).

the attribute is available and not empty.

[uint64\\_t](#page-19-10).

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

ration.c*()*

for those [CompuScale](#page-47-0)s.c*()*

<span id="page-35-0"></span>**7.1.9 Associative Map Data Type**

should conform to [TPS\_MANI\_03184] in [\[4\]](#page-8-7).

data types

If the sub-class [StdCppImplementationDataType](#page-58-1) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_01400] and related

There are two possible serializations depending on whether an [Allocator](#page-44-3) is config-

(de-)allocating storage when the object shall grow/shrink in length,

storage when the object shall grow/shrink in length,

<sup>1</sup> using <name> = ara::core::Map< <key>, <value> >;

[Map CppImplementationDataType](#page-35-1),

• with no [Allocator](#page-44-3) [\(7.1.9.1.1\)](#page-36-1): defer to the default C++ std::allocator for

• with [Allocator](#page-44-3) [\(7.1.9.1.2\)](#page-37-0): use a user provided [Allocator](#page-6-3) for (de-)allocating

<span id="page-36-2"></span>**[SWS\_LBAP\_00023]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) with [cate](#page-52-0)[gory](#page-52-0)=ASSOCIATIVE\_MAP without an [Allocator](#page-44-3)** dFor each [StdCppImplemen](#page-58-1)[tationDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP, there shall exist the corre-

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Associative](#page-35-1)

**<key>** is the map key type specification. It is defined by the [CppTemplateArgument](#page-50-3)

plementation (namely the applicability of std::less<key>) are met.

with the [category](#page-52-0)=ASSOC\_MAP\_KEY which is aggregated by the [Associative](#page-35-1) [Map CppImplementationDataType](#page-35-1) and points to a [CppImplementation-](#page-48-0)[DataType](#page-48-0) with the [templateType](#page-50-4) reference. The referenced [CppImplemen](#page-48-0)[tationDataType](#page-48-0) itself can be one of the data types allowed for the AP as long as the requirements on the key data type imposed by the ara::core::Map im-

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an anonymous [CppImplementationDataType](#page-48-0) is defined as key type and the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is ignored,

generated **orthogonal** to the declaration of the ara::core::Map,

**<value>** is the mapped value type specification. It is defined by the [CppTem-](#page-50-3)

37 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[plateArgument](#page-50-3) with the [category](#page-52-0)=ASSOC\_MAP\_VALUE which is aggregated by the [Associative Map CppImplementationDataType](#page-35-1) and points to a

<span id="page-36-0"></span>**7.1.9.1 StdCppImplementationDataType**

items in chapter *"Map data type"* in [\[7\]](#page-8-10).

ured in a model:

<span id="page-36-1"></span>**7.1.9.1.1 No Allocator**

sponding type declaration as:

where:

data types

[CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4) reference. The [Cp](#page-48-0)[pImplementationDataType](#page-48-0) itself can be one of the data types allowed for the

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an anonymous [CppImplementationDataType](#page-48-0) is generated as the value type and the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is ig-

generated **orthogonal** to the declaration of the ara::core::Map,

For an [Associative Map CppImplementationDataType](#page-35-1) as it is given as example in chapter *Associative Map Data Type* of [\[4\]](#page-8-7), the corresponding type declaration

<span id="page-37-1"></span>**[SWS\_LBAP\_00024]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) with [cate](#page-52-0)[gory](#page-52-0)=ASSOCIATIVE\_MAP with an [Allocator](#page-44-3)** dFor each [StdCppImplementa](#page-58-1)[tionDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP with a defined [Allocator](#page-44-3),

<sup>1</sup> using <name> = ara::core::Map< <key>, <value>, std::less<<key>>, <allocator

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Associative](#page-35-1)

**<key>** is the map key type specification. It is defined by the [CppTemplateArgument](#page-50-3)

plementation (namely the applicability of std::less<key>) are met.

with the [category](#page-52-0)=ASSOC\_MAP\_KEY which is aggregated by the [Associative](#page-35-1) [Map CppImplementationDataType](#page-35-1) and points to a [CppImplementation-](#page-48-0)[DataType](#page-48-0) with the [templateType](#page-50-4) reference. The referenced [CppImplemen](#page-48-0)[tationDataType](#page-48-0) itself can be one of the data types allowed for the AP as long as the requirements on the key data type imposed by the ara::core::Map im-

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

38 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<sup>1</sup> using MyMap = ara::core::Map<std::uint16\_t, std::uint8\_t>;

there shall exist the corresponding type declaration as:

[Map CppImplementationDataType](#page-35-1),

defined **outside** of the map,

AP.

nored,

would look like this:

<span id="page-37-0"></span>**7.1.9.1.2 Allocator**

> >;

where:

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

data types

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an unnamed [CppImplementationDataType](#page-48-0) is defined as key type and the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is ignored,

**<value>** is the mapped value type specification. It is defined by the [CppTem-](#page-50-3)

AP.

defined **outside** of the map,

<span id="page-38-0"></span>**7.1.9.2 CustomCppImplementationDataType**

[locator](#page-50-2) reference.

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

[pImplementationDataType](#page-50-1).

<sup>1</sup> <ClassName>< <key>, <value> >;

where:

<span id="page-38-1"></span>**7.1.9.2.1 No Allocator**

[plateArgument](#page-50-3) with the [category](#page-52-0)=ASSOC\_MAP\_VALUE which is aggregated by the [Associative Map CppImplementationDataType](#page-35-1) and points to a [CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4) reference. The [Cp](#page-48-0)[pImplementationDataType](#page-48-0) itself can be one of the data types allowed for the

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an unnamed [CppImplementationDataType](#page-48-0) is defined as value type and the [shortName](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is ignored,

**<allocator>** is the defined [Allocator](#page-44-3) that is referenced by the [CppTemplateAr-](#page-50-3)

If the sub-class [CustomCppImplementationDataType](#page-50-1) is used, the map will be implemented as a custom map that is declared in the [headerFile](#page-48-3) of the [CustomCp-](#page-50-1)

<span id="page-38-2"></span>**[SWS\_LBAP\_00025]**{DRAFT} **[CustomCppImplementationDataType](#page-50-1) of [cate](#page-52-0)[gory](#page-52-0)=ASSOCIATIVE\_MAP without [Allocator](#page-44-3)** dIf a [CustomCppImplementa](#page-50-1)[tionDataType](#page-50-1) of [category](#page-52-0)=ASSOCIATIVE\_MAP is used that contains two [tem](#page-48-4)[plateArgument](#page-48-4)s that both refer to a [CppImplementationDataType](#page-48-0) with the [tem](#page-50-4)[plateType](#page-50-4) reference, the following type declaration shall be available in the included

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Custom-](#page-50-1)

39 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[CppImplementationDataType](#page-50-1) of [category](#page-52-0)=ASSOCIATIVE\_MAP. Please

[headerFile](#page-48-3) of the [CustomCppImplementationDataType](#page-50-1):

[gument](#page-50-3) of [Associative Map CppImplementationDataType](#page-35-1) with the [al-](#page-50-2)

data types

note that the [namespace](#page-48-2) that is defined with an ordered list of defined [symbol](#page-55-2)

with the [category](#page-52-0)=ASSOC\_MAP\_KEY which is aggregated by the [Associative](#page-35-1) [Map CppImplementationDataType](#page-35-1) and points to a [CppImplementation-](#page-48-0)[DataType](#page-48-0) with the [templateType](#page-50-4) reference. The referenced [CppImplemen-](#page-48-0)

[plateArgument](#page-50-3) with the [category](#page-52-0)=ASSOC\_MAP\_VALUE which is aggregated by the [Associative Map CppImplementationDataType](#page-35-1) and points to a [CppImplementationDataType](#page-48-0) with the [templateType](#page-50-4) reference. The [Cp](#page-48-0)[pImplementationDataType](#page-48-0) itself can be one of the data types allowed for the

**<key>** is the map key type specification. It is defined by the [CppTemplateArgument](#page-50-3)

[tationDataType](#page-48-0) itself can be one of the data types allowed for the AP,

**<value>** is the mapped value type specification. It is defined by the [CppTem-](#page-50-3)

<span id="page-39-2"></span>**[SWS\_LBAP\_00038]**{DRAFT} **[CustomCppImplementationDataType](#page-50-1) of [cat](#page-52-0)[egory](#page-52-0)=ASSOCIATIVE\_MAP with [Allocator](#page-44-3)** dA [CustomCppImplementation-](#page-50-1)[DataType](#page-50-1) of [category](#page-52-0)=ASSOCIATIVE\_MAP with a defined [Allocator](#page-44-3) shall have the following type declaration in the included [headerFile](#page-48-3) of the [CustomCppImple-](#page-50-1)

**<allocator>** is the [Allocator](#page-6-3) that is referenced by the [CppTemplateArgument](#page-50-3)

A Variant CppImplementationDataType is classified by the [category](#page-52-0) attribute

40 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

of [Associative Map CppImplementationDataType](#page-35-1) with the [allocator](#page-50-2)

<sup>1</sup> <ClassName>< <key>, <value>, <comparator>, <allocator> >

**<ClassName>** is as per <ClassName> in [\[SWS\\_LBAP\\_00025\]](#page-38-2),

**<comparator>** is the comparison [Functor](#page-7-4) used to sort the keys,

**<key>** is as per <key> in [\[SWS\\_LBAP\\_00025\]](#page-38-2),

**<value>** is as per <value> in [\[SWS\\_LBAP\\_00025\]](#page-38-2),

of the [CppImplementationDataType](#page-48-0) set to VARIANT.

is already handled by [\[SWS\\_LBAP\\_00035\]](#page-13-0),

AP,

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

<span id="page-39-0"></span>**7.1.9.2.2 Allocator**

[mentationDataType](#page-50-1):

<span id="page-39-3"></span>reference.

<span id="page-39-1"></span>**7.1.10 Variant Data Type**

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

where:

data types

A type alternative that is stored in a [CppImplementationDataType](#page-48-0) of [cate](#page-52-0)[gory](#page-52-0)=VARIANT is defined by an aggregated [templateArgument](#page-48-4) that points with

Models of [CppImplementationDataType](#page-48-0) of [category](#page-52-0)=VARIANT should conform

If the sub-class [StdCppImplementationDataType](#page-58-1) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_01601] and related

<span id="page-40-1"></span>**[SWS\_LBAP\_00013]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=VARIANT** dFor each Variant CppImplementationDataType, there shall

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Variant Cp-](#page-39-3)

Each type alternative in a [StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=VARIANT is defined with a [CppTemplateArgument](#page-50-3) that points with the [templateType](#page-50-4) reference to the [StdCppImplementationDataType](#page-58-1) that represents the alternative. For each [CppTemplateArgument](#page-50-3) one element specification <elements> is defined. The Variant element specifications are ordered according the order of the related [CppTemplateArgument](#page-50-3)s in the input configuration. Sequential

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)false, the [short-](#page-57-3)[Name](#page-57-3) of the referenced [CppImplementationDataType](#page-48-0) is used and the declaration of the referenced [CppImplementationDataType](#page-48-0) is generated **orthog-**

• If the [CppTemplateArgument](#page-50-3) is marked with [inplace=](#page-50-5)true, an anonymous [CppImplementationDataType](#page-48-0) is generated as the type that may be stored in this variant and the [shortName](#page-57-3) of the referenced [CppImplementation-](#page-48-0)

A Variant data type describes a kind of structural overlay. Defining only one element in

41 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

the [templateType](#page-50-4) reference to the data type of the type alternative.

to [TPS\_MANI\_03190], [TPS\_MANI\_03191] in [\[4\]](#page-8-7).

<span id="page-40-0"></span>**7.1.10.1 StdCppImplementationDataType**

items in chapter *"Variant data type"* in [\[7\]](#page-8-10).

exist the corresponding type declaration as:

[pImplementationDataType](#page-39-3),

**<elements>** is the Variant element specification.

variant elements are separated with a semi-colon.

[DataType](#page-48-0) is ignored,

c*[\(RS\\_AP\\_00114,](#page-10-1) [RS\\_AP\\_00127\)](#page-10-3)*

a VARIANT is therefore not reasonable.

**onal** to the declaration of the ara::core::Variant,

where:

<sup>1</sup> using <name> = ara::core::Variant< <elements> >;

data types

<span id="page-41-0"></span>**7.1.10.2 CustomCppImplementationDataType**

[CppImplementationDataType](#page-50-1).

handled by [\[SWS\\_LBAP\\_00035\]](#page-13-0),

<span id="page-41-4"></span>elements are separated with a semi-colon.

<span id="page-41-1"></span>**7.1.11 Redefinition of Implementation Data Type**

included [headerFile](#page-48-3):

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

TYPE\_REFERENCE.

type alias in this way.

[TPS\_MANI\_03193] in [\[4\]](#page-8-7).

<sup>1</sup> using <name> = <type>;

exist the corresponding type declaration as:

where:

<sup>1</sup> <ClassName>< <elements> >;

If the sub-class [CustomCppImplementationDataType](#page-50-1) is used, the variant will be implemented as a custom variant that is declared in the [headerFile](#page-48-3) of the [Custom-](#page-50-1)

<span id="page-41-2"></span>**[SWS\_LBAP\_00014]**{DRAFT} **[CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VARIANT** dIf a [CustomCppImplementationDataType](#page-50-1) of [cate](#page-52-0)[gory](#page-52-0)=VARIANT is used, the following type declaration shall be available in the

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Custom-](#page-50-1)

**<elements>** is the variant element specification. Each type alternative in a [Cus](#page-50-1)[tomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VARIANT is defined with a [CppTemplateArgument](#page-50-3) that points with the [templateType](#page-50-4) reference to the [CustomCppImplementationDataType](#page-50-1) that represents the alternative. For each [CppTemplateArgument](#page-50-3) one element specification <elements> is defined. The Variant element specifications are ordered according the order of the related [CppTemplateArgument](#page-50-3)s in the input configuration. Sequential variant

A Redefinition CppImplementationDataType is classified by the [cat](#page-52-0)[egory](#page-52-0) attribute of the referring [StdCppImplementationDataType](#page-58-1) set to

The [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=TYPE\_REFERENCE points to an another [CppImplementationDataType](#page-48-0) with the [typeReference](#page-49-4) and defines a

Models of [Redefinition CppImplementationDataType](#page-41-4) should conform to

<span id="page-41-3"></span>**[SWS\_LBAP\_00026]**{DRAFT} **[StdCppImplementationDataType](#page-58-1) of [cate](#page-52-0)[gory](#page-52-0)=TYPE\_REFERENCE** dFor each [Redefinition CppImplementation-](#page-41-4)[DataType](#page-41-4) which is typed by an [StdCppImplementationDataType](#page-58-1), there shall

42 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[CppImplementationDataType](#page-50-1) of [category](#page-52-0)=VARIANT. Please note that the [namespace](#page-48-2) that is defined with an ordered list of defined [symbol](#page-55-2) is already

data types

2

<sup>3</sup> // example:

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

the [CompuMethod](#page-46-0) has:

tainer,

with.

where:

where:

<sup>4</sup> using MyTypeAlias = SomeOtherTypeDefinedElsewhere;

[CppImplementationDataType](#page-41-4),

<span id="page-42-2"></span>[pImplementationDataType](#page-58-1).

<span id="page-42-0"></span>**7.1.12 Scale Linear And Texttable Data Type**

chapter *"ScaleLinearAndTexttable data type"* in [\[7\]](#page-8-10).

[And Texttable Data Type](#page-42-2),

<sup>1</sup> using <name> = ara::core::ScaleLinearAndTexttable<enum\_type>;

sponding type declaration as:

• the [category](#page-52-0)=SCALE\_LINEAR\_AND\_TEXTTABLE,

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Redefinition](#page-41-4)

**<type>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the referred [StdCp-](#page-58-1)

A Scale Linear And Texttable Data Type is classified by a [Redefinition](#page-41-4) [CppImplementationDataType](#page-41-4) that boils down to a [Primitive CppImplemen](#page-19-2)[tationDataType](#page-19-2) having a [SwDataDefProps](#page-58-2) referencing a [CompuMethod](#page-46-0), where

• and has a [CompuScales](#page-48-7) container located in the [compuInternalToPhys](#page-46-1) con-

• and the [CompuScales](#page-48-7) container has [CompuScale](#page-47-0)s in role [compuScale](#page-48-8) with point ranges (i.e. lower and upper limit of a [CompuScale](#page-47-0) are identical) and non-

point ranges where the [CompuRationalCoeffs](#page-46-3) define a linear function,

A [Scale Linear And Texttable Data Type](#page-42-2) is not a plain primitive data type, but a structural description defined with an [Enumeration Data Type](#page-33-1). The [Scale](#page-42-2) [Linear And Texttable Data Type](#page-42-2) can hold the values of the enumerators and also the values of the underlying type of the [Enumeration Data Type](#page-33-1) it was defined

If a [Scale Linear And Texttable Data Type](#page-42-2) is used in a model, the generated [C++ Language Binding](#page-7-2) shall conform to [SWS\_CORE\_08101] and related items in

<span id="page-42-1"></span>**[SWS\_LBAP\_00031]**{DRAFT} **[Scale Linear And Texttable Data Type](#page-42-2)** dFor each [Scale Linear And Texttable Data Type](#page-42-2) there shall exist the corre-

**<name>** is the [Cpp Implementation Data Type symbol](#page-12-4) of the [Scale Linear](#page-42-2)

43 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

data types

**<enum\_type>** is the generated [Enumeration Data Type](#page-33-1) used to specify the

44 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[Scale Linear And Texttable Data Type](#page-42-2).

c*[\(RS\\_AP\\_00114\)](#page-10-1)*

<span id="page-43-0"></span>**8 API specification**

The [LBAP](#page-6-2) has no dedicated API specification.

data types

<span id="page-44-0"></span>**A Mentioned Manifest Elements**

*Class AbstractImplementationDataType* (abstract)

*Subclasses [CppImplementationDataType](#page-48-0)*, [ImplementationDataType](#page-53-0) *Attribute Type Mult. Kind Note* – – – – –

atp.recommendedPackage=Allocators

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Attribute Type Mult. Kind Note*

Chapter is generated.

*Class* **Allocator**

namespace (ordered)

**Tags:**

atp.Status=draft

*Class ApplicationDataType* (abstract)

Types only.

*Element*, *[Referrable](#page-57-4)*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents an abstract base class for different flavors of ImplementationDataType. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-45-1)*,

<span id="page-44-2"></span>*CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4)*

<span id="page-44-3"></span>**Table A.1: AbstractImplementationDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *Packageable*

headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-44-1"></span>**Table A.2: Allocator**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-45-1)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4)*

5

45 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

declaration

[SymbolProps](#page-62-0) \* aggr This aggregation allows for the definition of a namespace of an Allocator. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Note* This meta-class represents the ability to take influence on the way objects are allocated in memory, for example it can be controlled whether an objects is allocated on the heap or on the stack.

data types

4

<span id="page-45-0"></span>**Table A.3: ApplicationDataType**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-50-0)*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *[Referrable](#page-57-4) Subclasses* ArgumentDataPrototype, Field, ParameterDataPrototype, PersistencyDataElement, VariableData

<span id="page-45-1"></span>**Table A.4: AutosarDataPrototype**

[SwDataDefProps](#page-58-2) 0..1 aggr The properties of this AutosarDataType.

<span id="page-45-2"></span>**Table A.5: AutosarDataType**

**Table A.6: CompuConst**

46 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

CompuConstContent 0..1 aggr This is the actual content of the constant compu method scale. **Tags:**

> xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=10 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** isOfType

type [AutosarDataType](#page-45-1) 0..1 tref This represents the corresponding data type.

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-51-2)*, *Multilanguage*

*Note* This meta-class represents the fact that the value of a computation method scale is constant.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *[Referrable](#page-57-4)*

*Subclasses [AbstractImplementationDataType](#page-44-2)*, *[ApplicationDataType](#page-44-1) Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Class ApplicationDataType* (abstract)

*Class AutosarDataPrototype* (abstract)

Prototype

*Class AutosarDataType* (abstract)

swDataDef Props

compuConst ContentType

*Class* **CompuConst**

*Base ARObject*

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

data types

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

*Class* **CompuRationalCoeffs**

*Base ARObject*

compu Denominator

compu Numerator

*Package* M2::MSR::AsamHdo::ComputationMethod

CompuNominator Denominator

CompuNominator Denominator

nominator and denominator.

*Attribute Type Mult. Kind Note*

<span id="page-46-1"></span>compuInternal ToPhys

compuPhysTo Internal

*Base ARObject*, *CompuConstContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the textual content of a scale.

<span id="page-46-2"></span>vt VerbatimString 0..1 attr This represents a textual constant in the computation

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-51-2)*, *Multilanguage*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-46-3"></span>**Table A.8: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the coefficients of

**Table A.9: CompuRationalCoeffs**

47 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

formula how the internal value corresponds to its physical pendant.

**Tags:**atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-57-4)*

<span id="page-46-0"></span>**Table A.7: CompuConstTextContent**

method.

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=20

the CompuMethod applies. **Tags:**xml.sequenceOffset=30

0..1 aggr This is the denominator of the expression. **Tags:**xml.sequenceOffset=30

0..1 aggr This is the numerator of the rational expression. **Tags:**xml.sequenceOffset=20

displayed e.g. in documents or measurement and

*Attribute Type Mult. Kind Note*

data types

the case that the scale is not reversible per se.

**Tags:**xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=40

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:**xml.sequenceOffset=35

programming language identifier. **Tags:**xml.sequenceOffset=20

unique within the generation context. **Tags:**xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **CompuScale**

*Base ARObject*

desc MultiLanguageOverview Paragraph

compuInverse Value

compuScale Contents

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

<span id="page-47-1"></span>lowerLimit [Limit](#page-55-4) 0..1 attr This specifies the lower limit of the scale.

<span id="page-47-0"></span>[CompuConst](#page-45-2) 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

<span id="page-47-4"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-47-3"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

**Table A.10: CompuScale**

48 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-47-2"></span>upperLimit [Limit](#page-55-4) 0..1 attr This specifies the upper limit of a of the scale.

data types

that it contains a Variationpoint in order to support

vh.latestBindingTime=blueprintDerivationTime

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

*Class* **CompuScales**

compuScale (ordered)

namespace (ordered)

subElement (ordered)

<span id="page-48-4"></span>template Argument (ordered)

*Base ARObject*, *CompuContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Class CppImplementationDataType* (abstract)

C++ language binding **Tags:**atp.Status=draft

<span id="page-48-6"></span>[CppImplementation](#page-49-0) [DataTypeElement](#page-49-0)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to stepwise express a computation method.

<span id="page-48-8"></span><span id="page-48-7"></span>[CompuScale](#page-47-0) \* aggr This represents one scale within the compu method. Note

**Tags:**

<span id="page-48-0"></span>**Table A.11: CompuScales**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-44-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-45-1)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

<span id="page-48-5"></span>arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

<span id="page-48-3"></span>headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-48-1"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

5

49 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

semantics.

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding. **Tags:**atp.Status=draft

declaration.

**Tags:**

<span id="page-48-2"></span>[SymbolProps](#page-62-0) \* aggr This aggregation allows for the definition an own

Type.

[CppTemplateArgument](#page-50-3) \* aggr This aggreation allows for the specification of properties

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4)*

*Subclasses* [CustomCppImplementationDataType,](#page-50-1) [StdCppImplementationDataType](#page-58-1)

blueprints of enumerations. **Stereotypes:** atpVariation

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false data types

0..1 ref This reference shall be defined to define a type reference

enclosing CppImplementationDataTypeElement as optional. This means the that, at runtime, the Cpp ImplementationDataTypeElement may or may not have a

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

ImplementationDataTypeElement and determines whether in C++ the CppImplementationDataTypeElement is defined inside or outside of the enclosing Cpp

CppImplementationDataTypeElement in C++ is an embedded type element inside of the enclosing struct (true) or whether the type declaration is defined outside of

valid value and shall therefore be ignored.

validity at the receiving end. **Tags:**atp.Status=draft

0..1 aggr This aggregation defines the type of the Cpp

<span id="page-49-5"></span>ImplementationDataType. **Tags:**atp.Status=draft

<span id="page-49-0"></span>(a.k.a. typedef). **Tags:**atp.Status=draft

4

**Table A.12: CppImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

**Table A.13: CppImplementationDataTypeElement**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType *Note* This element qualifies the typeReference of the CppImplementationDataTypeElement to the Cpp

<span id="page-49-2"></span>inplace Boolean 0..1 attr This attribute defines whether the member type of the

**Table A.14: CppImplementationDataTypeElementQualifier**

50 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

the struct.

**Tags:**atp.Status=draft

1 ref This reference defines a type reference. **Tags:**atp.Status=draft

<span id="page-49-3"></span>isOptional Boolean 0..1 attr This attribute represents the ability to declare the

*CppImplementationDataTypeContextTarget*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *[Referrable](#page-57-4)*

where it is aggregated. A CppImplementationDataTypeElement is used to represent an element of a

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Class CppImplementationDataType* (abstract)

*Class* **CppImplementationDataTypeElement**

structure, defining its type. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

<span id="page-49-4"></span>typeReference [CppImplementation](#page-48-0) [DataType](#page-48-0)

typeReference [CppImplementation](#page-49-5)

*Base ARObject*

typeReference [CppImplementation](#page-48-0) [DataType](#page-48-0)

<span id="page-49-1"></span>[DataTypeElement](#page-49-5) [Qualifier](#page-49-5)

*Class* **CppImplementationDataTypeElementQualifier**

ImplementationDataType. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

data types

clarification regarding the semantics of the enclosing Cpp

referenced templateType is used in the code generation and the type declaration is defined outside of the enclosing CppImplementationDataType (true) or whether the type definition is embedded inside of the enclosing CppImplementationDataType and the shortName is

template argument required for the language binding.

**Tags:**atp.Status=draft

TemplateArgument. **Tags:**atp.Status=draft

ignored (false). **Tags:**atp.Status=draft

<span id="page-50-1"></span>**Tags:**atp.Status=draft

0..1 ref This reference identifies the data type of the specific

*Class* **CppTemplateArgument**

*Base ARObject*

<span id="page-50-4"></span>templateType [CppImplementation](#page-48-0) [DataType](#page-48-0)

*Class* **CustomCppImplementationDataType**

implementation.

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mult. Kind Note*

**Tags:**

*Class DataPrototype* (abstract)

<span id="page-50-3"></span>**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

<span id="page-50-2"></span>allocator [Allocator](#page-44-3) 0..1 ref This reference identifies the applicable allocator.

category CategoryString 0..1 attr This attribute shall be used to contribute further

<span id="page-50-5"></span>inplace Boolean 0..1 attr This attribute specifies whether the shortName of the

**Table A.15: CppTemplateArgument**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-44-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-50-0"></span>**Table A.16: CustomCppImplementationDataType**

5

51 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

*TypeContextTarget*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4)*

Name of this CustomCppImplementationDataType defines the Class-Name of the custom

language binding to a custom implementation that is declared in the configured header file. The Short

*AtpType*, *[AutosarDataType](#page-45-1)*, *CollectableElement*, *[CppImplementationDataType](#page-48-0)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

atp.recommendedPackage=CppImplementationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *[AutosarDataPrototype](#page-45-0)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *[Referrable](#page-57-4)*

*Note* This meta-class has the ability to define properties for template arguments.

data types

which apply on data prototype level.

0..1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

4

<span id="page-51-0"></span>**Table A.17: DataPrototype**

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-44-1) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-51-1"></span>**Table A.18: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-51-2)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-51-0) \* aggr This is one particular association between an Application

<span id="page-51-2"></span>**Table A.19: DataTypeMappingSet**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

52 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, 5

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=DataTypeMappingSets

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Referrable*, *PackageableElement*, *[Referrable](#page-57-4)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-57-4)*

ImplementationDataType.

[AbstractImplementation](#page-44-2)

[DataType](#page-44-2)

*Class* **DataTypeMappingSet**

*Class Identifiable* (abstract)

*Attribute Type Mult. Kind Note*

[SwDataDefProps](#page-58-2) 0..1 aggr This property allows to specify data definition properties

*Class DataPrototype* (abstract)

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

modeRequest TypeMap

Type

swDataDef Props

data types

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-52-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

53 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

0..1 aggr This represents a general but brief (one paragraph)

4 DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, EventMapping, Exclusive Area, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMap Condition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, General Parameter, GlobalSupervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *Health Channel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, McDataInstance, MemorySection, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, RecoveryNotification, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSw ComponentPrototype, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntity Group, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunication AuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterface ElementSecureComConfig, *ServiceMethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEvent Props, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocket Connection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionModeCondition, Sw GenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, SystemMemory Usage, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, Transformation Technology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy, VehicleRollout

*Class Identifiable* (abstract)

Step, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

desc MultiLanguageOverview Paragraph

data types

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

DocumentationBlock.

**Tags:**xml.sequenceOffset=-30

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-53-0"></span>**Table A.20: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-44-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *[AutosarDataType](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

5

54 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *[Referrable](#page-57-4)*

[ImplementationData](#page-54-1) [TypeElement](#page-54-1)

*Attribute Type Mult. Kind Note*

data types

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

of an array. It shall only be used if the enclosing ImplementationDataType constitutes an array.

**Tags:**vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

symbolProps [SymbolProps](#page-62-0) 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.21: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

arrayImplPolicy ArrayImplPolicyEnum 0..1 attr This attribute controls the implementation of the payload

arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

5

55 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

array element.

variable size array.

therefore be ignored.

validity at the receiving end.

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

array size.

**Stereotypes:** atpVariation

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

• It can represent the elements of an array, defining the element type and array size

<span id="page-54-0"></span>typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *[Referrable](#page-57-4)*

*Attribute Type Mult. Kind Note*

ArraySizeHandling

ArraySizeSemantics

[ImplementationData](#page-54-1) [TypeElement](#page-54-1)

Enum

Enum

arraySize Handling

arraySize Semantics

subElement (ordered)

DataType.

<span id="page-54-1"></span>definitions.

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

*Class* **ImplementationDataTypeElement**

where it is aggregated.

data types

case) either a complete replacement or a prefix.

missing the interval shall be considered as "CLOSED".

\* aggr This aggregation represents the collection of Persistency

KeyValueStorageInterface. **Tags:**atp.Status=draft

DataElements in the context of the enclosing Persistency

**Tags:**xml.attribute=true

4

<span id="page-55-5"></span>**Table A.22: ImplementationDataTypeElement**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-62-0)

<span id="page-55-2"></span>symbol CIdentifier 0..1 attr The symbol to be used as (depending on the concrete

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-55-4"></span>Point but has the additional attribute intervalType.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueStorageInterfaces

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

**Table A.23: ImplementationProps**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

<span id="page-55-0"></span>**Table A.24: Limit**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

56 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

*[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *PersistencyInterface*, *[PortInterface](#page-56-0)*,

[SwDataDefProps](#page-58-2) 0..1 aggr The properties of this ImplementationDataTypeElement.

*Class* **ImplementationDataTypeElement**

*Class ImplementationProps* (abstract)

SymbolicNameProps

*Base ARObject*, *[Referrable](#page-57-4)*

**Tags:**

<span id="page-55-3"></span>xml.xsd.type=string

*Class* **PersistencyKeyValueStorageInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note*

*[Referrable](#page-57-4)*

<span id="page-55-1"></span>Element

dataElement PersistencyData

data. **Tags:**

*Primitive* **Limit**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mult. Kind Note*

swDataDef Props

data types

\* ref This reference identifies the AbstractImplementationData

**Tags:**atp.Status=draft

tha aggregation of PersistencyDataElement.

Types that shall be supported for storing in a key-value storage in addition to the types already determined from

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

4

<span id="page-56-0"></span>**Table A.25: PersistencyKeyValueStorageInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

> *CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, LogAndTraceInterface, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealthManagementInterface*, SecurityEventReportInterface, [Service](#page-57-0)

[SymbolProps](#page-62-0) \* aggr This represents the SymbolProps used for the definition

**Tags:**

<span id="page-56-1"></span>**Table A.26: PortInterface**

*Note* This meta-class represents the ability to associate a PortInterface with a DataTypeMappingSet. This

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *Packageable*

portInterface [PortInterface](#page-56-0) 1 ref This represents the reference to the applicable Port

**Table A.27: PortInterfaceToDataTypeMapping**

57 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

association is needed for the generation of header files in the scope of a single PortInterface.

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about the level of ImplementationDataType.

[DataTypeMappingSet](#page-51-1) 1..\* ref This represents the reference to the applicable data

**Tags:**

Interface **Tags:**

TypemappingSet

atp.Status=draft

atp.Status=draft

atp.StatusComment=Reserved for adaptive platform

atp.StatusComment=Reserved for adaptive platform

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PortInterfaceToDataTypeMappings

atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=namespace.shortName

*Class* **PersistencyKeyValueStorageInterface**

[DataType](#page-44-2)

*Class PortInterface* (abstract)

[AbstractImplementation](#page-44-2)

[Interface,](#page-57-0) TriggerInterface *Attribute Type Mult. Kind Note*

*Class* **PortInterfaceToDataTypeMapping**

atp.Status=draft

*Element*, *[Referrable](#page-57-4)*

*Attribute Type Mult. Kind Note*

**Tags:**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

dataTypeFor Serialization

namespace (ordered)

dataType MappingSet data types

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **ServiceInterface**

**Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-57-3"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-57-4"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *[ImplementationProps](#page-55-5)*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-57-0"></span>**Table A.28: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-56-0)*, *[Referrable](#page-57-4)*

<span id="page-57-1"></span>event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-57-2"></span>field Field \* aggr This represents the collection of fields defined in the

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

**Tags:**

**Tags:**

**Tags:**

5

58 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

xml.sequenceOffset=30

xml.sequenceOffset=40

context of a ServiceInterface. **Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

data types

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface. **Stereotypes:** atpVariation

4

<span id="page-58-0"></span>method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-58-1"></span>**Table A.29: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-44-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-58-2"></span>**Table A.30: StdCppImplementationDataType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

*TypeContextTarget*, *[Identifiable](#page-51-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-57-4)*

*AtpType*, *[AutosarDataType](#page-45-1)*, *CollectableElement*, *[CppImplementationDataType](#page-48-0)*, *CppImplementationData*

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

5

5

59 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

atp.Status=draft

xml.sequenceOffset=60

xml.sequenceOffset=50

context of a ServiceInterface. **Stereotypes:** atpVariation

*Class* **ServiceInterface**

*Class* **StdCppImplementationDataType**

atp.Status=draft

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

SwDataDefProps covers various aspects:

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

data types

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-46-0) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

60 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

dataConstr DataConstr 0..1 ref Data constraint for this data object.

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

4

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

refer to a base type directly

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

...) related to the current data object.

*Class* <<atpVariation>> **SwDataDefProps**

*Base ARObject*

additionalNative TypeQualifier

display Presentation

implementation DataType

invalidValue

*Attribute Type Mult. Kind Note*

DisplayPresentation

[AbstractImplementation](#page-44-2)

Enum

[DataType](#page-44-2)

data types

4

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

5

61 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

implicitly in the conversion formula).

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

5

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

data types

swIntendedResolution.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

4 In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

5

62 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

Numerical \* attr This attribute is used to specify the dimensions of a value

*Class* <<atpVariation>> **SwDataDefProps**

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

data types

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

**Tags:**xml.sequenceOffset=350

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-62-0"></span>**Table A.31: SwDataDefProps**

**Table A.32: SymbolProps**

63 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Base ARObject*, *[ImplementationProps](#page-55-5)*, *[Referrable](#page-57-4) Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This meta-class represents the ability to contribute a part of a namespace.

DataType

*Class* **SymbolProps**

valueAxisData Type

data types

<span id="page-63-0"></span>**B History of Specification Items**

**any** sub-class of [PortInterface](#page-56-0) used in the AP.

thereafter.

this document.

<span id="page-63-1"></span>**B.1 Specification Item evolution compared to AUTOSAR R20-11**

In previous AUTOSAR releases, the content of this specification was incorporated in [\[1\]](#page-8-0) chapter *"Communication Payload Data Types"*. In AUTOSAR release R21-11, AUTOSAR has decided that the serialization rules of transforming AP modeled data types to implementation language bound data types are not cardinal to Communication scenarios, i.e. usage within a [ServiceInterface](#page-57-0), rather, they should be available to

This section therefore defines the mapping of those Specification Item identifiers previously present in [\[1\]](#page-8-0) in AUTOSAR release R20-11, to the corresponding newly introduced Specification Item identifiers in this document in AUTOSAR release R21-11 and

It is paramount that i) specifications referring to, and ii) code bases implementing those Specification Item identifiers in [\[1\]](#page-8-0) chapter *"Communication Payload Data Types"* in AUTOSAR release R20-11 can trace these to the *new* Specification Item identifiers in

5

64 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

**Specification Item identifier (current) Specification Item identifier (R20-11)**

[\[SWS\\_LBAP\\_00001\]](#page-15-1) [SWS\_CM\_00423] [\[SWS\\_LBAP\\_00002\]](#page-12-5) [SWS\_CM\_00421] [\[SWS\\_LBAP\\_00003\]](#page-15-2) [SWS\_CM\_00411] [\[SWS\\_LBAP\\_00004\]](#page-12-6) [SWS\_CM\_00400] [\[SWS\\_LBAP\\_00005\]](#page-19-1) [SWS\_CM\_00504] [\[SWS\\_LBAP\\_00006\]](#page-20-3) [SWS\_CM\_00402] [\[SWS\\_LBAP\\_00007\]](#page-22-2) [SWS\_CM\_00403] [\[SWS\\_LBAP\\_00008\]](#page-24-2) [SWS\_CM\_00404] [\[SWS\\_LBAP\\_00009\]](#page-24-3) [SWS\_CM\_00502] [\[SWS\\_LBAP\\_00010\]](#page-30-3) [SWS\_CM\_00405] [\[SWS\\_LBAP\\_00011\]](#page-30-4) [SWS\_CM\_00414] [\[SWS\\_LBAP\\_00012\]](#page-32-1) [SWS\_CM\_01032] [\[SWS\\_LBAP\\_00013\]](#page-40-1) [SWS\_CM\_00449] [\[SWS\\_LBAP\\_00014\]](#page-41-2) [SWS\_CM\_00508] [\[SWS\\_LBAP\\_00015\]](#page-21-2) [SWS\_CM\_00406] [\[SWS\\_LBAP\\_00016\]](#page-21-3) [SWS\_CM\_00509] [\[SWS\\_LBAP\\_00017\]](#page-26-0) [SWS\_CM\_00407] [\[SWS\\_LBAP\\_00018\]](#page-27-2) [SWS\_CM\_00503] [\[SWS\\_LBAP\\_00019\]](#page-28-1) [SWS\_CM\_00408] [\[SWS\\_LBAP\\_00020\]](#page-28-2) [SWS\_CM\_00452] [\[SWS\\_LBAP\\_00021\]](#page-28-3) [SWS\_CM\_00450] data types

4

**Specification Item identifier (current) Specification Item identifier (R20-11)**

[\[SWS\\_LBAP\\_00034\]](#page-13-1) [SWS\_CM\_01020], ([SWS\_CM\_12000][1](#page-64-2)

**Table B.1: Specification Item evolution table**

<span id="page-64-0"></span>**B.2 Specification Item history of this document according to**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

[\[SWS\\_LBAP\\_00022\]](#page-29-2) [SWS\_CM\_00507] [\[SWS\\_LBAP\\_00023\]](#page-36-2) [SWS\_CM\_00409] [\[SWS\\_LBAP\\_00024\]](#page-37-1) [SWS\_CM\_00505] [\[SWS\\_LBAP\\_00025\]](#page-38-2) [SWS\_CM\_00506] [\[SWS\\_LBAP\\_00026\]](#page-41-3) [SWS\_CM\_00410] [\[SWS\\_LBAP\\_00027\]](#page-34-0) [SWS\_CM\_00424] [\[SWS\\_LBAP\\_00028\]](#page-34-1) [SWS\_CM\_00425] [\[SWS\\_LBAP\\_00029\]](#page-35-2) [SWS\_CM\_10376] [\[SWS\\_LBAP\\_00030\]](#page-35-3) [SWS\_CM\_00426] [\[SWS\\_LBAP\\_00031\]](#page-42-1) [SWS\_CM\_10409] [\[SWS\\_LBAP\\_00033\]](#page-12-3) [SWS\_CM\_10373]

[\[SWS\\_LBAP\\_00035\]](#page-13-0) [SWS\_CM\_10375] [\[SWS\\_LBAP\\_00038\]](#page-39-2) [SWS\_CM\_00506]

[\[SWS\\_LBAP\\_00001\]](#page-15-1) ARA generator rejection of unmapped data types

[\[SWS\\_LBAP\\_00003\]](#page-15-2) ARA generator rejection of symbol clashes

[\[SWS\\_LBAP\\_00004\]](#page-12-6) Naming of data types by [shortName](#page-57-3)

[\[SWS\\_LBAP\\_00002\]](#page-12-5) [ARA Language Binding Generator](#page-7-3) usage of [typeEmitter](#page-48-1)

[\[SWS\\_LBAP\\_00005\]](#page-19-1) Standardized [Primitive CppImplementationDataTypes](#page-19-2)s [\[SWS\\_LBAP\\_00006\]](#page-20-3) [Primitive CppImplementationDataType](#page-19-2) fixed width integers

5

65 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

**AUTOSAR R21-11**

appear as hyperlinks in the document.

<span id="page-64-1"></span>**B.2.1 Added Traceables in R21-11**

**Number Heading**

<span id="page-64-2"></span><sup>1</sup>Newly added in R21-11

data types

AUTOSAR AP R21-11

)

4

[\[SWS\\_LBAP\\_00011\]](#page-30-4) Structure element specification typed by [CppImplementationDataType](#page-48-0)

[\[SWS\\_LBAP\\_00020\]](#page-28-2) [CppImplementationDataType](#page-48-0) with [category](#page-52-0)=VECTOR size semantics

[\[SWS\\_LBAP\\_00022\]](#page-29-2) [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VECTOR

[CustomCppImplementationDataType](#page-50-1) of

[\[SWS\\_LBAP\\_00026\]](#page-41-3) [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=TYPE\_REFERENCE

[\[SWS\\_LBAP\\_00029\]](#page-35-2) [Enumeration Data Type](#page-33-1) - skip [CompuScale](#page-47-0)s with non-point range [\[SWS\\_LBAP\\_00030\]](#page-35-3) ARA generator rejection of incomplete [Enumeration Data Type](#page-33-1)s

[\[SWS\\_LBAP\\_00032\]](#page-12-2) [CppImplementationTypes Header File](#page-7-5)s artifact generation

[\[SWS\\_LBAP\\_00034\]](#page-13-1) [CppImplementationTypes Header File](#page-7-5)s directory names [\[SWS\\_LBAP\\_00035\]](#page-13-0) [CppImplementationTypes Header File](#page-7-5)s namespace hierarchy

5

66 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00033\]](#page-12-3) [CppImplementationTypes Header File](#page-7-5)s file names

[category](#page-52-0)=ASSOCIATIVE\_MAP without [Allocator](#page-44-3)

Accessing optional record elements inside a [Structure](#page-30-5) [CppImplementationDataType](#page-30-5) that are serialized with the

[\[SWS\\_LBAP\\_00009\]](#page-24-3) [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=ARRAY [\[SWS\\_LBAP\\_00010\]](#page-30-3) [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=STRUCTURE

[\[SWS\\_LBAP\\_00013\]](#page-40-1) [StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VARIANT [\[SWS\\_LBAP\\_00014\]](#page-41-2) [CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=VARIANT

Tag-Length-Value principle.

dimension, without [Allocator](#page-44-3)

dimension, with [Allocator](#page-44-3)

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=ARRAY with one

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=STRING without

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VECTOR with one

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VECTOR with one

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=VECTOR with multiple

[StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-58-1) with [category](#page-52-0)=ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=STRING with

[StdCppImplementationDataType](#page-58-1) of [category](#page-52-0)=ARRAY with multiple

**Number Heading**

dimension

dimensions

[Allocator](#page-44-3)

[Allocator](#page-44-3)

dimensions

[\[SWS\\_LBAP\\_00021\]](#page-28-3) Imposing memory limits with [Allocator](#page-44-3)

without an [Allocator](#page-44-3)

with an [Allocator](#page-44-3)

[\[SWS\\_LBAP\\_00028\]](#page-34-1) [Enumeration Data Type](#page-33-1) - enumerators

[\[SWS\\_LBAP\\_00031\]](#page-42-1) [Scale Linear And Texttable Data Type](#page-42-2)

[\[SWS\\_LBAP\\_00027\]](#page-34-0) Enumeration Data Type

[\[SWS\\_LBAP\\_00007\]](#page-22-2)

[\[SWS\\_LBAP\\_00008\]](#page-24-2)

[\[SWS\\_LBAP\\_00012\]](#page-32-1)

[\[SWS\\_LBAP\\_00015\]](#page-21-2)

[\[SWS\\_LBAP\\_00016\]](#page-21-3)

[\[SWS\\_LBAP\\_00017\]](#page-26-0)

[\[SWS\\_LBAP\\_00018\]](#page-27-2)

[\[SWS\\_LBAP\\_00019\]](#page-28-1)

[\[SWS\\_LBAP\\_00023\]](#page-36-2)

[\[SWS\\_LBAP\\_00024\]](#page-37-1)

[\[SWS\\_LBAP\\_00025\]](#page-38-2)

data types

4

[\[SWS\\_LBAP\\_00036\]](#page-14-1) [CppImplementationTypes Header File](#page-7-5)s multiple inclusion guard

[CustomCppImplementationDataType](#page-50-1) of [category](#page-52-0)=ASSOCIATIVE\_MAP with [Allocator](#page-44-3) **Table B.2: Added Traceables in R21-11**

67 of 67 Document ID 994: AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00037\]](#page-6-4) Principle of an [ARA Language Binding Generator](#page-7-3)

**Number Heading**

<span id="page-66-0"></span>**B.2.2 Changed Traceables in R21-11**

<span id="page-66-1"></span>**B.2.3 Deleted Traceables in R21-11**

[\[SWS\\_LBAP\\_00038\]](#page-39-2)

none

none

data types