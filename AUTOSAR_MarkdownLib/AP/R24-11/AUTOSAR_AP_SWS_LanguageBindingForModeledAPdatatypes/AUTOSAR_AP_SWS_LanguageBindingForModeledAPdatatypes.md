• Added C++ language binding of

• API Table generation completed

• Moved all header file specification to

• Rewording of "Orthogonal" to "Outside"

• Specifications added regarding the descriptions of Allocator Usages

• Specifications added regarding the supported Encodings for Strings

• Initial release (previously part of [\[1\]](#page-9-0))

ApApplicationErrors

chapter 8

• Editorial changes

for better clarity

Specification of Language

types

**Document Change History**

1 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Binding for modeled AP data

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 994

data types

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

data types

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-1) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other Functional Clusters](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional Specification](#page-13-0) 14

7.1 C++ binding for [CppImplementationDataType](#page-13-1)s . . . . . . . . . . . . 14

7.2 C++ binding for [ApApplicationError](#page-18-1)s . . . . . . . . . . . . . . . . . 19

[8.1 Header: {<aaed-dir>}/{<aaed-file-prefix>}\\_error\\_domain.h](#page-21-1) . . . . . . . . 22 [8.1.1 Namespaces](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.1.1 {<aaed-ns>}](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.2 Non-Member Types](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.2.1 Enumeration: {<aaed-sn>}Errc](#page-22-1) . . . . . . . . . . . . . 23 [8.1.3 Global Variables](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.1.3.1 {<symbol-aae-sn>}](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [8.1.4 Non-Member Functions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . 24 [8.1.4.1 Other](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[8 API specification](#page-21-0) 22

[7.1.1 CppImplementationDataType](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [7.1.1.1 StdCppImplementationDataType](#page-15-0) . . . . . . . . . . . . 16

[7.1.1.2 CustomCppImplementationDataType](#page-18-0) . . . . . . . . . . 19

[7.1.1.1.1 Header File Generation](#page-16-0) . . . . . . . . . . . . . . 17 [7.1.1.1.2 Primitive Data Type](#page-16-1) . . . . . . . . . . . . . . . . 17 [7.1.1.1.3 String Data Type](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [7.1.1.1.3.1 String Encoding](#page-17-1) . . . . . . . . . . . . . . 18

[8.1.4.1.1 Get{<aaed-sn>}ErrorDomain](#page-23-4) . . . . . . . . . . . 24 [8.1.4.1.2 MakeErrorCode](#page-24-0) . . . . . . . . . . . . . . . . . . 25

[8.1.5.1.1 Type Alias: Errc](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [8.1.5.1.2 Type Alias: Exception](#page-26-0) . . . . . . . . . . . . . . . 27

[8.1.5 Class: {<aaed-sn>}ErrorDomain](#page-24-1) . . . . . . . . . . . . . . . . . 25 [8.1.5.1 Public Member Types](#page-25-0) . . . . . . . . . . . . . . . . . . 26

3 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[3.1 Input documents & related standards and norms](#page-9-2) . . . . . . . . . . . . . 10 [3.2 Further applicable specification](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Adaptive Platform Data Types](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Language Bindings](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Methodology](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

data types

[8.1.5.2 Public Member Functions](#page-26-1) . . . . . . . . . . . . . . . . 27

[8.1.6 Class: {<aaed-sn>}Exception](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [8.1.6.1 Public Member Functions](#page-29-0) . . . . . . . . . . . . . . . . 30

[8.2 Header: {<ns-derived-dir-path>}/impl\\_type\\_{<shortname-lower>}.h](#page-29-3) . . . 30 [8.2.1 Namespaces](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.1.1 {<cppidt-ns-list-lc>}](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 String Data Type](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.2.1 Type Alias: {<symbol-string>}](#page-31-1) . . . . . . . . . . . . . . 32 [8.2.2.2 Type Alias: {<symbol-string-alloc>}](#page-31-2) . . . . . . . . . . . 32 [8.2.3 Array Data Type](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.3.1 Type Alias: {<symbol-array>}](#page-32-1) . . . . . . . . . . . . . . 33 [8.2.4 Vector Data Type](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.4.1 Type Alias: {<symbol-vector>}](#page-34-1) . . . . . . . . . . . . . . 35 [8.2.4.2 Type Alias: {<symbol-vector-alloc>}](#page-35-0) . . . . . . . . . . . 36 [8.2.4.3 Type Alias: {<symbol-vector-alloc-maxsize>}](#page-36-0) . . . . . . 37 [8.2.5 Structure Data Type](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.5.1 Struct: {<symbol-struct>}](#page-37-1) . . . . . . . . . . . . . . . . 38 [8.2.5.2 {<symbol-struct-element>}](#page-37-2) . . . . . . . . . . . . . . . . 38 [8.2.5.3 {<symbol-struct-opt-element>}](#page-39-0) . . . . . . . . . . . . . 40 [8.2.6 Enumeration](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.6.1 Enumeration: {<symbol-enum>}](#page-40-1) . . . . . . . . . . . . . 41 [8.2.6.2 {<symbol-enum-literal>}](#page-41-0) . . . . . . . . . . . . . . . . . 42 [8.2.7 Associative Map Data Type](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [8.2.7.1 Type Alias: {<symbol-assocmap>}](#page-42-1) . . . . . . . . . . . 43 [8.2.7.2 Type Alias: {<symbol-assocmap-alloc>}](#page-43-0) . . . . . . . . 44 [8.2.8 Variant Data Type](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.8.1 Type Alias: {<symbol-variant>}](#page-44-1) . . . . . . . . . . . . . 45 [8.2.9 Type Reference](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.9.1 Type Alias: {<symbol-typeref>}](#page-45-1) . . . . . . . . . . . . . 46 [8.2.10 CustomCppImplementationDataType](#page-46-0) . . . . . . . . . . . . . . 47 [8.2.10.1 Type Alias: {<symbol-custom>}](#page-46-1) . . . . . . . . . . . . . 47 [8.2.11 Custom Allocator](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.11.1 Type Alias: {<symbol-alloc>}](#page-47-1) . . . . . . . . . . . . . . . 48

[A Mentioned Manifest Elements](#page-48-0) 49

[B Change History](#page-64-0) 65

4 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[R21-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[B.1 Change History of this document according to AUTOSAR Release](#page-64-1)

[8.1.5.2.1 Special Member Functions](#page-26-2) . . . . . . . . . . . . 27 [8.1.5.2.1.1 Default Constructor](#page-26-3) . . . . . . . . . . . . 27 [8.1.5.2.2 Member Functions](#page-27-0) . . . . . . . . . . . . . . . . . 28 [8.1.5.2.2.1 Message](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [8.1.5.2.2.2 Name](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28 [8.1.5.2.2.3 ThrowAsException](#page-28-0) . . . . . . . . . . . . . 29

[8.1.6.1.1 Constructors](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [8.1.6.1.1.1 {<aaed-sn>}Exception](#page-29-2) . . . . . . . . . . . 30

data types

[B.1.1 Added Specification Items in R21-11](#page-64-2) . . . . . . . . . . . . . . . 65 [B.1.2 Changed Specification Items in R21-11](#page-65-0) . . . . . . . . . . . . . 66 [B.1.3 Deleted Specification Items in R21-11](#page-65-1) . . . . . . . . . . . . . . 66

[R22-11](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [B.2.1 Added Specification Items in R22-11](#page-66-1) . . . . . . . . . . . . . . . 67 [B.2.2 Changed Specification Items in R22-11](#page-66-2) . . . . . . . . . . . . . 67 [B.2.3 Deleted Specification Items in R22-11](#page-67-0) . . . . . . . . . . . . . . 68

[R23-11](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [B.3.1 Added Specification Items in R23-11](#page-68-1) . . . . . . . . . . . . . . . 69 [B.3.2 Changed Specification Items in R23-11](#page-68-2) . . . . . . . . . . . . . 69 [B.3.3 Deleted Specification Items in R23-11](#page-68-3) . . . . . . . . . . . . . . 69 [B.3.4 Added Constraints in R23-11](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [B.3.5 Changed Constraints in R23-11](#page-69-1) . . . . . . . . . . . . . . . . . 70 [B.3.6 Deleted Constraints in R23-11](#page-69-2) . . . . . . . . . . . . . . . . . . 70

[R24-11](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [B.4.1 Added Specification Items in R24-11](#page-70-1) . . . . . . . . . . . . . . . 71 [B.4.2 Changed Specification Items in R24-11](#page-71-0) . . . . . . . . . . . . . 72 [B.4.3 Deleted Specification Items in R24-11](#page-71-1) . . . . . . . . . . . . . . 72 [B.4.4 Added Constraints in R24-11](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [B.4.5 Changed Constraints in R24-11](#page-72-1) . . . . . . . . . . . . . . . . . 73 [B.4.6 Deleted Constraints in R24-11](#page-72-2) . . . . . . . . . . . . . . . . . . 73

[B.2 Change History of this document according to AUTOSAR Release](#page-66-0)

[B.3 Change History of this document according to AUTOSAR Release](#page-68-0)

[B.4 Change History of this document according to AUTOSAR Release](#page-70-0)

5 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

<span id="page-5-0"></span>**1 Introduction and functional overview**

The AUTOSAR data type model defined in [\[2\]](#page-9-4) allows varying levels of granularity for specifying data types. The fundamentals of AUTOSAR data types are described in [\[3\]](#page-9-5) chapter *"Data Types"* and further specialized for the Adaptive Platform (AP) in [\[4\]](#page-9-6) chap-

This specification is **not** concerned with [ApplicationDataType](#page-49-0)s, it is **only** concerned with concrete sub-classes of [AbstractImplementationDataType](#page-48-1) - it is at

In general, the data types are used by typed sub-classes of [PortInterface](#page-61-0) which model a particular function, e.g. [ServiceInterface](#page-62-0). Interface elements of these sub-classes of [PortInterface](#page-61-0) may reference [AutosarDataPrototype](#page-50-0)s, further typed by concrete sub-classes of [AutosarDataType](#page-50-1)s; specifically, as stated in [\[3\]](#page-9-5)

Figure [1.1](#page-6-2) shows on meta-model level the usage of [AutosarDataPrototype](#page-50-0)s in

6 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

this point in the data type model that the [Language Binding](#page-8-1) is selected.

these are "Application" level and "Implementation" level data types.

<span id="page-5-1"></span>**1.1 Adaptive Platform Data Types**

[Adaptive Platform Interface](#page-8-2)s.

ter *"Data Type"*.

data types

Communication Persistency

PortInterface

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

{ordered}

<span id="page-6-0"></span>**1.2 Language Bindings**

<span id="page-6-1"></span>**1.3 Methodology**

1

insert "other" [Language Binding](#page-8-1)s.

This specification documents the generation/serialization[1](#page-6-3)

can be processed by a compiler/interpreter of the bound language.

+argument 0..\*

«atpVariation,atpSplitable»

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation,atpSplitable» +method 0..\*

DataPrototype

«isOfType» +type

{redefines atpType}

0..1

AutosarDataPrototype

<span id="page-6-2"></span>**Figure 1.1: AUTOSAR data type usage in Adaptive Interfaces**

While the primary focus of the AP is targeted towards a [C++ Language Binding](#page-8-3) [\(](#page-13-1) [7.1\)](#page-13-1), the chapter structure of the document allows for future versions to seamlessly

"modeled" Implementation Data Types to actual "language level" Data Types which

<span id="page-6-3"></span>the term "serialization" should not be mixed with (de-)serialization in the context of Communication

7 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

 -

 -

 

VariableDataPrototype Field

-

 -

 -

---  data types

PersistencyInterface

AtpBlueprint AtpBlueprintable

0..\*

+dataTypeForSerialization

AbstractImplementationDataType

rules for transforming AP

ARElement AtpType AutosarDataType

PersistencyInterfaceElement PersistencyDataElement

AUTOSAR AP R24-11

PersistencyKeyValueStorageInterface

The general workflow step is described in *"Adaptive Software Generated Item"* in [\[5\]](#page-9-7); Figure [1.2](#page-7-0) shows a very general workflow step for generation of data types from an [Adaptive Platform Interface](#page-8-2). Each "language specific" binding will have a

<span id="page-7-0"></span>**Figure 1.2: Methodology: Generic Language Binding generation**

This specification is not concerned with the implementation details of an [ARA Lan](#page-8-4)[guage Binding Generator](#page-8-4), rather, the rules which an [ARA Language Binding](#page-8-4)

dThe [ARA Language Binding Generator](#page-8-4) is responsible for generating the Lanaguage Binding artifacts. These include data type declarations derived from the referenced [AbstractImplementationDataType](#page-48-1)s of the [Adaptive Plat-](#page-8-2)

8 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-7-1"></span>**[SWS\_LBAP\_00037] Principle of an [ARA Language Binding Generator](#page-8-4)**

[Generator](#page-8-4) must observe during generation/serialization.

*Upstream requirements:* [RS\\_AP\\_00111](#page-12-1)

[form Interface](#page-8-2)s.c

"language specific" approach, and thus a respective chapter in this specification.

data types

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

Abbreviation Meaning

Term Meaning

- -

ARA Language Binding Gen-

CppImplementationTypes

<span id="page-8-4"></span>erator

<span id="page-8-9"></span>Header File

The glossary below includes acronyms and abbreviations that are only relevant within

this specification. A general list of acronyms and abbreviations is available in [\[6\]](#page-9-8).

**Table 2.1: Abbreviations used in the scope of this Document**

Allocator A language specific object responsible for (de-)allocation, (de-

Adaptive Platform Interface A typed (concrete) sub-class of [PortInterface](#page-61-0) bound to the

C++ Bound Interface An [Adaptive Platform Interface](#page-8-2) which transitively refer-

<span id="page-8-5"></span>Comparator A language specific [Functor](#page-8-5) responsible for binary comparison. Functor A language specific object which is treated as callable or exe-

Language Binding A language binding is the point in which a representation on one

<span id="page-8-1"></span>**Table 2.2: Terms used in the scope of this Document**

9 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

(version according to [\[RS\\_AP\\_00114\]](#page-12-2))

trast to an "other" language binding). C++ Compound Type See chapter *"Compound types"* in ISO/IEC 14882 (version according to [\[RS\\_AP\\_00114\]](#page-12-2)). C++ Fundamental Type See chapter *"Fundamental types"* in ISO/IEC 14882 (version according to [\[RS\\_AP\\_00114\]](#page-12-2)). C++ Language Binding A [Language Binding](#page-8-1) in which the modeled representation is

<span id="page-8-8"></span>[Binding Generator](#page-8-4).

guage is C++.

)initialization and ultimately limit impositions in memory/storage. C++ allocators must satisfy the requirements for an *Allocator* in

A workflow tool (e.g. a script) with the purpose to read/parse an ARXML model of data types in an [Adaptive Platform In](#page-8-2)[terface](#page-8-2) and generate a corresponding language specific representation thereof. Hereafter referred to as the **Generator**.

A generated C++ header file created by an [ARA Language](#page-8-4)

<span id="page-8-6"></span>ences a [CppImplementationDataType](#page-55-0) in it's usage (in con-

<span id="page-8-7"></span><span id="page-8-3"></span>a [CppImplementationDataType](#page-55-0) and the implementation lan-

cutable. In C++ this is wrapped in std::function - ISO/IEC 14882

side is selected (or bound) to a specific programming language on another side. In the context of this document a modeled rep-

resentation is bound to a implementation language

ISO/IEC 14882 (version according to [\[RS\\_AP\\_00114\]](#page-12-2)).

<span id="page-8-2"></span>Adaptive Platform (in contrast to an "other" platform).

data types

<span id="page-9-1"></span>**3 Related documentation**

<span id="page-9-4"></span>[2] Meta Model

<span id="page-9-8"></span>[6] Glossary

cluster.

<span id="page-9-0"></span>[1] Specification of Communication Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-9-10"></span>[8] General Requirements specific to Adaptive Platform

<span id="page-9-11"></span>[9] Specification of Platform Types for Adaptive Platform

<span id="page-9-12"></span>[10] ISO/IEC 14882:2014, Information technology – Programming languages – C++

AUTOSAR provides a core specification [\[7\]](#page-9-9) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[7\]](#page-9-9) shall be considered an additional and required specification for implementing this functional

10 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-9-5"></span>[3] Software Component Template

<span id="page-9-7"></span>[5] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<https://www.iso.org>

<span id="page-9-9"></span>[7] Specification of Adaptive Platform Core

AUTOSAR\_AP\_SWS\_PlatformTypes

<span id="page-9-3"></span>**3.2 Further applicable specification**

<span id="page-9-6"></span>[4] Specification of Manifest

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-9-2"></span>**3.1 Input documents & related standards and norms**

data types

• Although future versions of this specification may add further [Language Bind](#page-8-1)[ing](#page-8-1)s, the primary focus of the AP (and therefore this specification) is a binding to

11 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-1"></span>**4.1 Known limitations**

the C++ language.

data types

<span id="page-11-0"></span>**5 Dependencies to other Functional Clusters**

to other FCs.

LBAP is not an AUTOSAR Functional Cluster (FC) and therefore has no dependencies

12 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

[\[SWS\\_LBAP\\_00037\]](#page-7-1)

[\[SWS\\_LBAP\\_00062\]](#page-27-4)

[\[SWS\\_LBAP\\_00058\]](#page-24-3)

[\[SWS\\_LBAP\\_00062\]](#page-27-4)

[\[SWS\\_LBAP\\_00005\]](#page-16-2) [\[SWS\\_LBAP\\_00006\]](#page-17-2) [\[SWS\\_LBAP\\_00008\]](#page-32-2) [\[SWS\\_LBAP\\_00010\]](#page-37-3) [\[SWS\\_LBAP\\_00011\]](#page-37-4) [\[SWS\\_LBAP\\_00012\]](#page-39-1) [\[SWS\\_LBAP\\_00013\]](#page-44-2) [\[SWS\\_LBAP\\_00015\]](#page-31-3) [\[SWS\\_LBAP\\_00017\]](#page-34-2) [\[SWS\\_LBAP\\_00018\]](#page-35-1) [\[SWS\\_LBAP\\_00023\]](#page-42-2) [\[SWS\\_LBAP\\_00024\]](#page-43-1) [\[SWS\\_LBAP\\_00026\]](#page-45-2) [\[SWS\\_LBAP\\_00027\]](#page-40-2) [\[SWS\\_LBAP\\_00028\]](#page-41-1) [\[SWS\\_LBAP\\_00035\]](#page-30-2) [\[SWS\\_LBAP\\_00047\]](#page-47-2) [\[SWS\\_LBAP\\_00048\]](#page-36-1) [\[SWS\\_LBAP\\_00049\]](#page-46-2) [\[SWS\\_LBAP\\_00051\]](#page-21-4) [\[SWS\\_LBAP\\_00052\]](#page-22-2) [\[SWS\\_LBAP\\_00053\]](#page-23-5) [\[SWS\\_LBAP\\_00063\]](#page-27-3) [\[SWS\\_LBAP\\_00064\]](#page-28-2)

[\[SWS\\_LBAP\\_00057\]](#page-29-5) [\[SWS\\_LBAP\\_00059\]](#page-25-2) [\[SWS\\_LBAP\\_00060\]](#page-26-4) [\[SWS\\_LBAP\\_00061\]](#page-26-5)

[\[SWS\\_LBAP\\_00013\]](#page-44-2) [\[SWS\\_LBAP\\_00015\]](#page-31-3) [\[SWS\\_LBAP\\_00016\]](#page-31-4) [\[SWS\\_LBAP\\_00017\]](#page-34-2) [\[SWS\\_LBAP\\_00018\]](#page-35-1) [\[SWS\\_LBAP\\_00023\]](#page-42-2) [\[SWS\\_LBAP\\_00024\]](#page-43-1) [\[SWS\\_LBAP\\_00048\]](#page-36-1) [\[SWS\\_LBAP\\_00056\]](#page-28-3) [\[SWS\\_LBAP\\_00058\]](#page-24-3) [\[SWS\\_LBAP\\_00063\]](#page-27-3) [\[SWS\\_LBAP\\_00064\]](#page-28-2)

[\[SWS\\_LBAP\\_00054\]](#page-23-6) [\[SWS\\_LBAP\\_00055\]](#page-24-2) [\[SWS\\_LBAP\\_00056\]](#page-28-3) [\[SWS\\_LBAP\\_00057\]](#page-29-5) [\[SWS\\_LBAP\\_00058\]](#page-24-3) [\[SWS\\_LBAP\\_00059\]](#page-25-2) [\[SWS\\_LBAP\\_00060\]](#page-26-4) [\[SWS\\_LBAP\\_00061\]](#page-26-5)

The following tables reference requirements specified in [\[8\]](#page-9-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement,

<span id="page-12-1"></span>**[RS\_AP\_00111]** Source Code Portability Support [\[SWS\\_LBAP\\_00002\]](#page-14-1) [\[SWS\\_LBAP\\_00003\]](#page-14-2)

<span id="page-12-10"></span><span id="page-12-6"></span><span id="page-12-5"></span>**[RS\_AP\_00116]** Header file name [\[SWS\\_LBAP\\_00033\]](#page-29-4) [\[SWS\\_LBAP\\_00050\]](#page-21-5) **[RS\_AP\_00119]** Return values / application errors [\[SWS\\_LBAP\\_00063\]](#page-27-3) [\[SWS\\_LBAP\\_00064\]](#page-28-2) **[RS\_AP\_00120]** Method and Function names [\[SWS\\_LBAP\\_00054\]](#page-23-6) [\[SWS\\_LBAP\\_00055\]](#page-24-2)

<span id="page-12-8"></span><span id="page-12-3"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_LBAP\\_00055\]](#page-24-2) [\[SWS\\_LBAP\\_00057\]](#page-29-5) **[RS\_AP\_00122]** Type names [\[SWS\\_LBAP\\_00005\]](#page-16-2) [\[SWS\\_LBAP\\_00056\]](#page-28-3)

<span id="page-12-9"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_LBAP\\_00008\]](#page-32-2) [\[SWS\\_LBAP\\_00012\]](#page-39-1)

<span id="page-12-4"></span>**[RS\_AP\_00136]** Usage of string types [\[SWS\\_LBAP\\_00039\]](#page-17-3) [\[SWS\\_LBAP\\_00040\]](#page-18-2)

**Table 6.1: Requirements Tracing**

13 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14

<span id="page-12-7"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

represent a rich and modern programming environment

data types

LBAP is not an ARA Functional Cluster (FC) and therefore has no Functional Cluster behavior specification. Rather, in the following sub-chapters the serialization/binding rules are laid out certain model elements in a [PortInterface](#page-61-0) are transformed to the

As explained in [1.1,](#page-5-1) [AutosarDataType](#page-50-1)s referenced by elements of any [Adaptive](#page-8-2)

may be serialized/bound by a (generator/serializer) tool to an actual language bound

processed). The following sub-chapters specify the serialization rules for those [Lan-](#page-8-1)

This section describes the overall methodology and principles of the [ARA Language](#page-8-4) [Binding Generator](#page-8-4) for a binding to the C++ language; specifically, the version

In the context of this specification, any reference to C++ language level aspects, pertain

Figure [7.1](#page-14-3) shows the workflow steps for code generation for a [C++ Language Bind-](#page-8-3)

This is a more detailed pictorial view of the high-level AP workflow step *"Adaptive Software Generated Item"* in [\[5\]](#page-9-7) and thus the [Language Binding](#page-8-1) generation would typically be done together with the *other* generations in the context of this workflow step.

<span id="page-13-2"></span>the term "compilable" is used generically here (use the term "interpretable" if the [Language Bind-](#page-8-1)

14 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

(or as near to as compilable as possible if they shall be further post-

respective language specific representation for use in ARA applications and FCs.

• [PersistencyKeyValueStorageInterface](#page-61-1).[dataElement](#page-61-2)

<span id="page-13-1"></span>**7.1 C++ binding for [CppImplementationDataType](#page-55-0)s**

stated in [\[RS\\_AP\\_00114\]](#page-12-2) specifies the C++ standards version for the AP.

to the ISO C++ standards version given by [\[RS\\_AP\\_00114\]](#page-12-2).

[ing](#page-8-3), other languages may have other workflows.

[ing](#page-8-1) implies an interpreter instead of a compiler)

<span id="page-13-0"></span>**7 Functional Specification**

[Platform Interface](#page-8-2), e.g.:

compilable[1](#page-13-2)

1

• [ServiceInterface](#page-62-0).[event](#page-62-1)

• [ServiceInterface](#page-62-0).[method](#page-62-2)

• [ServiceInterface](#page-62-0).[field](#page-62-3)

[guage Binding](#page-8-1)s supported by AUTOSAR.

data types

<span id="page-14-3"></span>**Figure 7.1: Methodology: C++ Language Binding generation**

The attribute [typeEmitter](#page-60-0) has an immediate direct influence on the behavior of the [ARA Language Binding Generator](#page-8-4) i.e. whether generation shall take place or

<span id="page-14-1"></span>**[SWS\_LBAP\_00002] [ARA Language Binding Generator](#page-8-4) usage of [typeEmit-](#page-56-0)**

dThe [ARA Language Binding Generator](#page-8-4) shall generate a corresponding [C++](#page-8-3) [Language Binding](#page-8-3) according to the rules defined in [TPS\_MANI\_01176], [TPS\_-

dThe [ARA Language Binding Generator](#page-8-4) shall treat a potential symbol clash in a

A symbol clash results from a generated [Language Binding](#page-8-1) containing > 1 C++

The basis for the C++ [Language Binding](#page-8-1) is the C++ data type representation in [\[4\]](#page-9-6) chapter *"CppImplementationDataType"*. The [CppImplementationDataType](#page-55-0) is the

15 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-14-2"></span>**[SWS\_LBAP\_00003] ARA generator rejection of symbol clashes**

symbols in the same C++ namespace with same symbol name.

not.

**[ter](#page-56-0)**

*Upstream requirements:* [RS\\_AP\\_00111](#page-12-1)

MANI\_01177] and [TPS\_MANI\_01212].c

*Upstream requirements:* [RS\\_AP\\_00111](#page-12-1)

<span id="page-14-0"></span>**7.1.1 CppImplementationDataType**

generated [Language Binding](#page-8-1) as an error.c

data types

DataPrototype AutosarDataPrototype

point in the AUTOSAR data type tree where the implementation of the data type be-

For the following sub-chapters, it is **essential** to have an understanding of the AUTOSAR data type model from the perspective of [CppImplementationDataType](#page-55-0)

CppImplementationDataType

AbstractImplementationDataType

ARElement AtpType AutosarDataType

> AtpBlueprint AtpBlueprintable

«isOfType» +type 0..1 {redefines atpType}

CustomCppImplementationDataType StdCppImplementationDataType

Allocator + headerFile: String [0..1]

**Figure 7.2: CppImplementationDataType**

Further, [constr\_1578] in [\[4\]](#page-9-6) **must** be applied to all [CppImplementationDataType](#page-55-0)s in the following sub-chapters - this sets the necessary restriction of applicable [cate](#page-59-0)[gory](#page-59-0) to [CppImplementationDataType](#page-55-0) sub-element in the data type tree. The [Cp](#page-55-0)[pImplementationDataType](#page-55-0) is refined into two different sub-classes: [StdCppIm](#page-63-0)[plementationDataType](#page-63-0) and [CustomCppImplementationDataType](#page-57-0) and treated

The [StdCppImplementationDataType](#page-63-0) is the basis for [CppImplementation-](#page-55-0)[DataType](#page-55-0)s, where the exact C++ serialization shall be provided by an AUTOSAR

16 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

+allocator 0..1

<span id="page-15-1"></span>+typeReference 0..1

differently by the [ARA Language Binding Generator](#page-8-4).

<span id="page-15-0"></span>**7.1.1.1 StdCppImplementationDataType**

defined code implementation in [\[7\]](#page-9-9).

ARElement

+namespace 0..\* {ordered}

{ordered} +templateArgument

comes bound to the C++ language.

shown here in Figure [7.2.](#page-15-1)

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

AUTOSAR AP R24-11

CppImplementationDataTypeContextTarget

ImplementationProps + symbol: CIdentifier [0..1]

AbstractImplementationDataTypeElement CppImplementationDataTypeContextTarget CppImplementationDataTypeElement + isOptional: Boolean [0..1]

Referrable

+subElement 0..\* {ordered}

SymbolProps

+namespace 0..\*

Note: [\[SWS\\_LBAP\\_00033\]](#page-29-4) obviously makes sense for [C++ Compound Type](#page-8-6)s, but it is accepted that this rule may be relaxed for simple types which resolve to [C++ Fun](#page-8-7)[damental Type](#page-8-7)s, i.e. it makes less sense to create an own C++ header (.h) for a

A Primitive CppImplementationDataType is classified by the [category](#page-59-0) at-

Models of [Primitive CppImplementationDataType](#page-16-3) should conform to [TPS\_-

<span id="page-16-2"></span>**[SWS\_LBAP\_00005] Standardized [Primitive CppImplementation-](#page-16-3)**

dThe [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VALUE is allowed to have

Since only a defined set of [StdCppImplementationDataType](#page-63-0)s with [cate](#page-59-0)[gory](#page-59-0)=VALUE are supported, the primitive C++ data types float, bool and double are supported in addition to chosen fixed width integer types defined in the C++

17 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

tribute of the [CppImplementationDataType](#page-55-0) set to VALUE.

*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00122](#page-12-3)

<span id="page-16-4"></span>• int8\_t : see [SWS\_APT\_00001] in [\[9\]](#page-9-11),

<span id="page-16-5"></span>• int16\_t : see [SWS\_APT\_00004] in [\[9\]](#page-9-11),

<span id="page-16-6"></span>• int32\_t : see [SWS\_APT\_00007] in [\[9\]](#page-9-11),

<span id="page-16-7"></span>• int64\_t : see [SWS\_APT\_00010] in [\[9\]](#page-9-11),

<span id="page-16-8"></span>• uint8\_t : see [SWS\_APT\_00022] in [\[9\]](#page-9-11),

<span id="page-16-9"></span>• uint16\_t: see [SWS\_APT\_00025] in [\[9\]](#page-9-11),

<span id="page-16-10"></span>• uint32\_t: see [SWS\_APT\_00028] in [\[9\]](#page-9-11),

<span id="page-16-11"></span>• uint64\_t: see [SWS\_APT\_00031] in [\[9\]](#page-9-11),

• bool : see [SWS\_APT\_00049] in [\[9\]](#page-9-11),

• float : see [SWS\_APT\_00043] in [\[9\]](#page-9-11),

• double : see [SWS\_APT\_00046] in [\[9\]](#page-9-11),

standard library header <cstdint>.

<span id="page-16-0"></span>**7.1.1.1.1 Header File Generation**

simple using declaration.

MANI\_03192] in [\[4\]](#page-9-6).

**[DataTypes](#page-16-3)s**

c

<span id="page-16-1"></span>**7.1.1.1.2 Primitive Data Type**

one of the following [shortName](#page-62-4)s:

<span id="page-16-3"></span>data types

<span id="page-17-2"></span>**[SWS\_LBAP\_00006] [Primitive CppImplementationDataType](#page-16-3) fixed width in-**

dIf a [StdCppImplementationDataType](#page-63-0) with the [category](#page-59-0)=VALUE is referenced in a [C++ Bound Interface](#page-8-8), the C++ standard library header <cstdint> shall be included if the [StdCppImplementationDataType](#page-63-0) has one of the following [short-](#page-62-4)

Since the usage of [ApplicationDataType](#page-49-0)s is not mandatory in AUTOSAR, it is

It should be noted: the encoding scheme used for the language binding is independent

dFor a [StdCppImplementationDataType](#page-63-0).[category](#page-59-0)==STRING with a corresponding [ApplicationDataType](#page-49-0).[category](#page-59-0)==STRING mapped via a [DataTypeMap](#page-57-1) and

18 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

necessary to stipulate the language binding behavior in both cases, where:

• [ApplicationDataType](#page-49-0)s are NOT used: [\[SWS\\_LBAP\\_00040\]](#page-18-2)

<span id="page-17-3"></span>**[SWS\_LBAP\_00039] Encoding of strings with a [baseTypeEncoding](#page-50-2)**

• [ApplicationDataType](#page-49-0)s are used: [\[SWS\\_LBAP\\_00039\]](#page-17-3)

of the configured encoding scheme for the network binding.

**tegers**

[Name](#page-62-4)s:

• [int8\\_t](#page-16-4)

• [int16\\_t](#page-16-5)

• [int32\\_t](#page-16-6)

• [int64\\_t](#page-16-7)

• [uint8\\_t](#page-16-8)

• [uint16\\_t](#page-16-9)

• [uint32\\_t](#page-16-10)

• [uint64\\_t](#page-16-11)

<span id="page-17-0"></span>**7.1.1.1.3 String Data Type**

<span id="page-17-1"></span>**7.1.1.1.3.1 String Encoding**

*Upstream requirements:* [RS\\_AP\\_00136](#page-12-4)

API specified in [8.2.2.](#page-31-0)

c

*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

data types

where that [ApplicationDataType](#page-49-0) has a [baseTypeEncoding](#page-50-2)=UTF-8, the gener-

dFor a [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)==STRING with no corresponding [ApplicationDataType](#page-49-0) with [category](#page-59-0)=STRING mapped via a [DataTypeMap](#page-57-1), the generated string shall assume to contain the platform specific char-

The [CustomCppImplementationDataType](#page-57-0) facilitates the usage of existing data type definitions that are taken as the basis for a C++ [Language Binding](#page-8-1). When processing a [CustomCppImplementationDataType](#page-57-0), instead of actually generating the "standard" language binding as with [StdCppImplementationDataType](#page-63-0), the generator shall defer to use a pre-existing implementation, identified by: a C++ header

The language binding for [ApApplicationError](#page-48-2)s and their [ApApplication-](#page-49-1)[ErrorDomain](#page-49-1)s utilizes the same AUTOSAR API as the ara::core error domain i.e. [SWS\_CORE\_00110]. Similar to the language binding for [CppImplementa](#page-55-0)[tionDataType](#page-55-0), the language binding for [ApApplicationError](#page-48-2)s and their [ApAp](#page-49-1)[plicationErrorDomain](#page-49-1)s shall be generated based partially on content from a [PortInterface](#page-61-0) model, in particular the [ClientServerOperation](#page-51-0)s ([fireAnd-](#page-51-1)[Forget=](#page-51-1)=FALSE) referenced in the role [method](#page-62-2). In the example model in [7.3,](#page-19-0) all application error model actors and their relationships are shown. The example uses a [ServiceInterface](#page-62-0) with modeled [ApApplicationError](#page-48-2)s, but the principle is the

19 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

file, C++ namespace and C++ symbol identifier. See chapter [8.2.10.](#page-46-0)

<span id="page-18-1"></span>**7.2 C++ binding for [ApApplicationError](#page-48-2)s**

same with any sub-class of [PortInterface](#page-61-0).

<span id="page-18-2"></span>**[SWS\_LBAP\_00040] Encoding of strings without a [baseTypeEncoding](#page-50-2)**

ated string shall explicitly contain a UTF-8 encoding.c

<span id="page-18-0"></span>**7.1.1.2 CustomCppImplementationDataType**

*Upstream requirements:* [RS\\_AP\\_00136](#page-12-4)

acter encoding of UTF-8.c

API specified in [8.2.10.](#page-46-0)

data types

<span id="page-19-0"></span>**Figure 7.3: ApApplicationError - Model View**

The workflow for a generator to process the [ApApplicationError](#page-48-2)s is listed here:

• [ClientServerOperation](#page-51-0).[possibleApError](#page-51-2) **or**

the domain identifier [value](#page-49-4) ([\[SWS\\_LBAP\\_00050\]](#page-21-5))

tively) referenced either by:

3. In the final language binding:

generator).

1+ times via:

[tionError](#page-49-2)

ators with the same value.

[Error](#page-49-2)

1. The generator shall collect and iterate over all [ApApplicationError](#page-48-2)s, (transi-

• [ClientServerOperation](#page-51-0).[possibleApErrorSet](#page-52-0)[].[apApplication-](#page-49-2)

which reference a [ApApplicationErrorDomain](#page-49-1) in the role [errorDomain](#page-49-3).

2. For each referenced [ApApplicationErrorDomain](#page-49-1), an application error do-

(a) A C++ header file shall exist for each [ApApplicationErrorDomain](#page-49-1) with

(b) A C++ enumeration with the list of all [ApApplicationError](#page-48-2)s + [error-](#page-49-5)[Code](#page-49-5)s shall exist ([\[SWS\\_LBAP\\_00052\]](#page-22-2)). It is permitted to have 1+ enumer-

(c) [ApApplicationErrorSet](#page-49-6) semantics are not present (are dropped by the

(d) If the same [ApApplicationError](#page-48-2).[shortName](#page-62-4) is (transitively) referenced

• [ClientServerOperation](#page-51-0).[possibleApErrorSet](#page-52-0)[].[apApplica-](#page-49-2)

• [ClientServerOperation](#page-51-0).[possibleApError](#page-51-2) **and**

20 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

main header file shall be created with the full header file API as per [7.2](#page-18-1)

data types

only the first occurrence shall be present in the C++ enumeration. Remain-

An example output is shown in [7.4.](#page-20-0) The precise processing rules for [ApApplica-](#page-48-2)

<span id="page-20-0"></span>**Figure 7.4: ApApplicationError - Example Language Binding**

21 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

ing occurrences shall be dropped by the generator.

[tionError](#page-48-2)s and the generated API are detailed in this chapter.

data types

<span id="page-21-1"></span>**8.1 Header: {<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h**

*Description:* For each modeled [ApApplicationErrorDomain](#page-49-1) a C++ header file shall be generated

lower-case

<span id="page-21-8"></span>upper-case

#ifndef N\_NPLUS1\_NPLUS2\_{<aaed-sn-uc>}\_ERROR\_DOMAIN\_H\_ #define N\_NPLUS1\_NPLUS2\_{<aaed-sn-uc>}\_ERROR\_DOMAIN\_H\_ #include ".../path/to/{<aaed-file-prefix>}\_error\_domain.h"

#endif // N\_NPLUS1\_NPLUS2\_{<aaed-sn-uc>}\_ERROR\_DOMAIN\_H\_

according to this directory path/file name. A multiple inclusion guard shall be inserted around the

<span id="page-21-6"></span>role [ApApplicationErrorDomain](#page-49-1). [namespace](#page-49-7). For each [namespace](#page-49-7) in the **ordered** list: [namespace](#page-49-7)[N+1] shall be an child

The [ApApplicationErrorDomain](#page-49-1).[shortName](#page-62-4) converted to

directory of [namespace](#page-49-7)[N] converted to lower-case.

[{<aaed-dir>}](#page-21-6) The directory path as given by [SymbolProps](#page-63-1) aggregated in the

[{<aaed-sn-uc>}](#page-21-8) The [ApApplicationErrorDomain](#page-49-1).[shortName](#page-62-4) converted to

// File=n/n\_plus\_1/n\_plus\_2/{<aaed-file-prefix>}\_error\_domain.h

*Syntax:* [{<aaed-dir>}](#page-21-6)[/{<aaed-file-prefix>}\\_](#page-21-7)error\_domain.h

[<aaed-file-prefix>](#page-21-7)

<span id="page-21-4"></span>**[SWS\_LBAP\_00051] Definition of Namespace [{<aaed-ns>}](#page-22-3)**

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

5

22 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

whole header file as per [SWS\_CORE\_90002]

<span id="page-21-5"></span>**[SWS\_LBAP\_00050] Definition of Header File [{<aaed-dir>}](#page-21-6)/[{<aaed-file-](#page-21-7)**

<span id="page-21-0"></span>**8 API specification**

**[prefix>}](#page-21-7)\_error\_domain.h**

*Kind:* Header File

d

*Descriptors:*

*Example:*

<span id="page-21-2"></span>**8.1.1 Namespaces**

<span id="page-21-3"></span>**8.1.1.1 {<aaed-ns>}**

*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Kind:* namespace

*Scope:* --

c

d

*Upstream requirements:* [RS\\_AP\\_00116](#page-12-5)

[{](#page-21-7)

<span id="page-21-7"></span>[}](#page-21-7)

...

data types

<span id="page-22-3"></span>aggregated in the role [ApApplicationErrorDomain](#page-49-1). [namespace](#page-49-7). For each [namespace](#page-49-7) in the **ordered** list:

[namespace](#page-49-7)[N+1] shall be an inner namespace of [namespace](#page-49-7)[N]

4

converted to lower-case.

*Descriptors:* [{<aaed-ns>}](#page-22-3) The C++ namespace hierarchy as given by [SymbolProps](#page-63-1)

<span id="page-22-2"></span>**[SWS\_LBAP\_00052] Definition of API enum [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-29-6)Errc**

*Syntax:* enum class [{<aaed-sn>}E](#page-29-6)rrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-22-4"></span>given by:

23 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-22-6"></span><span id="page-22-5"></span>[{<aaed-ns>}](#page-22-5) As per [{<aaed-ns>}](#page-22-5) in [\[SWS\\_LBAP\\_00051\]](#page-21-4) [{<aaed-sn>}](#page-22-6) The [ApApplicationErrorDomain](#page-49-1). [shortName](#page-62-4)

[{<aae-list>}](#page-22-4) **Shown as "..." in Syntax**. The list of enumerations/error codes as

[apApplicationError](#page-49-2).[errorCode](#page-49-5)s

• [ClientServerOperation](#page-51-0).[possibleApError](#page-51-2).[errorCode](#page-49-5)s

• [ClientServerOperation](#page-51-0).[possibleApErrorSet](#page-52-0)[][.](#page-49-2)

For each enumerator in the list, [\[SWS\\_LBAP\\_00053\]](#page-23-5) applies.

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Description:* Defines the list of application error codes for the domain

*Syntax:* namespace [{<aaed-ns>}](#page-22-3)

...

} } ...

<span id="page-22-1"></span>**8.1.2.1 Enumeration: {<aaed-sn>}Errc**

*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Scope:* namespace {<aaed-ns>}

*Underlying type:* ara::core::ErrorDomain::CodeType

*Values:* [{<aae-list>}](#page-22-4) --

*Symbol:* [{<aaed-sn>}](#page-29-6)Errc

*Kind:* enumeration

<span id="page-22-0"></span>**8.1.2 Non-Member Types**

namespace n { namespace n\_plus\_1 { namespace n\_plus\_2 { ... }

*Example:*

c

d

*Descriptors:*

c

*Description:* Namespace hierarchy of the [ApApplicationErrorDomain](#page-49-1)

data types

<span id="page-23-5"></span>**[SWS\_LBAP\_00053] Definition of API variable [{<aaed-ns>}](#page-22-5)::[{<symbol-aae-](#page-23-7)**

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Description:* For each error code in [{<aae-list>}](#page-22-4) in [\[SWS\\_LBAP\\_00052\]](#page-22-2) there shall exist a C++

*See also:* [TPS\_MANI\_01190], [constr\_10132], [TPS\_MANI\_01191], [constr\_1664], [constr\_1665]

<span id="page-23-9"></span>[{<aaed-ns>}](#page-23-9) As per [{<aaed-ns>}](#page-23-9) in [\[SWS\\_LBAP\\_00051\]](#page-21-4)

[shortName](#page-62-4)

[errorCode](#page-49-5).

<span id="page-23-6"></span>**[SWS\_LBAP\_00054] Definition of API function [{<aaed-ns>}](#page-23-9)::Get[{<aaed-](#page-22-6)**

*Syntax:* constexpr const ara::core::ErrorDomain & Ge[t{<aaed-sn>}E](#page-22-6)rrorDomain ()

5

24 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[{<symbol-aae-sn>}](#page-23-7) The error code literal, given by [ApApplicationError](#page-48-2)[.](#page-62-4)

<span id="page-23-8"></span>[{<aae-ec>}](#page-23-8) The error code value, given by [ApApplicationError](#page-48-2)[.](#page-49-5)

<span id="page-23-0"></span>**8.1.3 Global Variables**

**[sn>}](#page-23-7)**

d

c

d

<span id="page-23-1"></span>**8.1.3.1 {<symbol-aae-sn>}**

*Kind:* variable

<span id="page-23-2"></span>**8.1.4 Non-Member Functions**

<span id="page-23-4"></span>**8.1.4.1.1 Get{<aaed-sn>}ErrorDomain**

*Scope:* namespace {<aaed-ns>}

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00130](#page-12-7)

noexcept;

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Type:* --

*Descriptors:*

<span id="page-23-3"></span>**8.1.4.1 Other**

**[sn>}](#page-22-6)ErrorDomain**

*Kind:* function

<span id="page-23-7"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Scope:* namespace {<aaed-ns>} *Symbol:* [{<symbol-aae-sn>}](#page-23-7)

*Syntax:* [{<symbol-aae-sn>}](#page-23-7) = [{<aae-ec>};](#page-23-8)

enumerator declaration.

data types

Reference to the [aaedns::aaedsnErrorDomain](#page-25-3) object

4

<span id="page-24-2"></span>**[SWS\_LBAP\_00055] Definition of API function [{<aaed-ns>}](#page-23-9)::MakeErrorCode**

[{<aaed-sn>}E](#page-22-6)rrc code, ara::core::ErrorDomain::SupportDataType data)

data Vendor defined data associated with the error

<span id="page-24-3"></span>**[SWS\_LBAP\_00058] Definition of API class [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-4)Error**

5

25 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-24-0"></span>**8.1.4.1.2 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Scope:* namespace {<aaed-ns>}

<span id="page-24-1"></span>**8.1.5 Class: {<aaed-sn>}ErrorDomain**

*Scope:* namespace {<aaed-ns>}

noexcept; *Parameters (in):* code Error code number.

*Description:* Creates an instance of ara::core::ErrorCode

c

d

c

**Domain**

*Kind:* class

d

Domain &

*Description:* Returns a reference to the [aaedns::aaedsnErrorDomain](#page-25-3) object

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00121,](#page-12-8) [RS\\_AP\\_00130](#page-12-7)

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Return value:* ara::core::ErrorCode An ara::core::ErrorCode object

*Upstream requirements:* [RS\\_AP\\_00122,](#page-12-3) [RS\\_AP\\_00127,](#page-12-9) [RS\\_AP\\_00130](#page-12-7)

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\({<aaed-ns>}:](#page-23-9)[:](#page-22-6)

data types

<span id="page-25-3"></span>4

<span id="page-25-2"></span>**[SWS\_LBAP\_00059] Definition of API type [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-4)ErrorDo-**

26 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Syntax:* class [{<aaed-sn>}E](#page-25-4)rrorDomain final : public ara::core::ErrorDomain

*Unique ID:* The domain identifier, given by [ApApplicationErrorDomain](#page-49-1).[value](#page-49-4)

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

<span id="page-25-5"></span>*Descriptors:* [{<aaed-sn>}](#page-25-5) As per [{<aaed-sn>}](#page-25-5) in [\[SWS\\_LBAP\\_00052\]](#page-22-2)

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3)

*Descriptors:* [{<aaed-sn>}](#page-25-4) As per [{<aaed-sn>}](#page-25-4) in [\[SWS\\_LBAP\\_00052\]](#page-22-2)

*Description:* Class representing an [ApApplicationErrorDomain](#page-49-1)

*Symbol:* [{<aaed-sn>}](#page-25-4)ErrorDomain *Base class:* ara::core::ErrorDomain

<span id="page-25-0"></span>**8.1.5.1 Public Member Types**

<span id="page-25-1"></span>**8.1.5.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

c

**main::Errc**

d

c

<span id="page-25-4"></span>{...};

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00130](#page-12-7)

*Syntax:* using Errc = [{<aaed-sn>}E](#page-25-4)rrc; *Description:* Alias for the error code value enumeration data types

<span id="page-26-4"></span>**[SWS\_LBAP\_00060] Definition of API type [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)ErrorDo-**

<span id="page-26-5"></span>**[SWS\_LBAP\_00061] Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-25-5)**

27 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3)

*Syntax:* [{<aaed-sn>}E](#page-25-5)rrorDomain ()=delete; *Description:* Constructs a new [{<aaed-sn>}](#page-25-5)ErrorDomain object

<span id="page-26-0"></span>**8.1.5.1.2 Type Alias: Exception**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00130](#page-12-7)

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3)

*Syntax:* using Exception = [{<aaed-sn>}E](#page-25-5)xception;

*Description:* Alias for the exception base class

<span id="page-26-1"></span>**8.1.5.2 Public Member Functions**

<span id="page-26-3"></span>**8.1.5.2.1.1 Default Constructor**

*Kind:* function

<span id="page-26-2"></span>**8.1.5.2.1 Special Member Functions**

**[sn>}](#page-25-5)ErrorDomain::[{<aaed-sn>}](#page-25-5)ErrorDomain** *Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00130](#page-12-7)

**main::Exception**

*Kind:* type alias

*Symbol:* Exception

d

c

d

c

data types

<span id="page-27-3"></span>**[SWS\_LBAP\_00063] Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-25-5)**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-27-4"></span>**[SWS\_LBAP\_00062] Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-25-5)**

[aaedsnErrorDomain](#page-25-3)

28 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00127](#page-12-9)

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with the error code

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00130](#page-12-7)

*Description:* Retrieve the name of the error domain

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Return value:* const char \* The message associated with the error code

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Return value:* const char \* A string constant associated with the [aaedns::](#page-25-3)

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3) *Syntax:* const char \* Name () const noexcept override;

<span id="page-27-0"></span>**8.1.5.2.2 Member Functions**

**[sn>}](#page-25-5)ErrorDomain::Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*See also:* [RS\_CM\_00211]

<span id="page-27-2"></span>**8.1.5.2.2.2 Name**

**[sn>}](#page-25-5)ErrorDomain::Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-27-1"></span>**8.1.5.2.2.1 Message**

d

c

d

c

data types

<span id="page-28-2"></span>**[SWS\_LBAP\_00064] Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-25-5)**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

<span id="page-28-3"></span>**[SWS\_LBAP\_00056] Definition of API class [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-25-5)**

*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00127](#page-12-9)

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}ErrorDomain](#page-25-3)

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

noexcept(false) override;

*Upstream requirements:* [RS\\_AP\\_00122,](#page-12-3) [RS\\_AP\\_00127,](#page-12-9) [RS\\_AP\\_00130](#page-12-7)

*Description:* Defines a class for exceptions to be thrown by the API

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

<span id="page-28-4"></span>*Descriptors:* [{<aaed-sn>}](#page-28-4) As per [{<aaed-sn>}](#page-28-4) in [\[SWS\\_LBAP\\_00052\]](#page-22-2)

*Syntax:* class [{<aaed-sn>}E](#page-25-5)xception : public ara::core::Exception {...};

29 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

<span id="page-28-0"></span>**8.1.5.2.2.3 ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

*See also:* [RS\_CM\_00211]

<span id="page-28-1"></span>**8.1.6 Class: {<aaed-sn>}Exception**

<span id="page-28-5"></span>*Scope:* namespace {<aaed-ns>} *Symbol:* [{<aaed-sn>}](#page-25-5)Exception *Base class:* ara::core::Exception

d

c

d

c

**[sn>}](#page-25-5)Exception**

*Kind:* class

**[sn>}](#page-25-5)ErrorDomain::ThrowAsException**

data types

<span id="page-29-5"></span>**[SWS\_LBAP\_00057] Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-](#page-28-4)**

<span id="page-29-0"></span>**8.1.6.1 Public Member Functions**

<span id="page-29-2"></span>**8.1.6.1.1.1 {<aaed-sn>}Exception**

**[sn>}](#page-28-4)Exception::[{<aaed-sn>}](#page-28-4)Exception**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-6) [RS\\_AP\\_00121,](#page-12-8) [RS\\_AP\\_00130](#page-12-7)

*Scope:* [class {<aaed-ns>}::{<aaed-sn>}Exception](#page-28-5)

noexcept; *Parameters (in):* errorCode The error code

*Header file:* #include "{<aaed-dir>}/{<aaed-file-prefix>}\_error\_domain.h"

*Syntax:* explicit [{<aaed-sn>}E](#page-28-4)xception (ara::core::ErrorCode errorCode)

*Description:* Constructs a new [{<aaed-sn>}](#page-28-4)Exception containing an ara::core::ErrorCode

<span id="page-29-3"></span>**8.2 Header: {<ns-derived-dir-path>}/impl\_type\_{<shortname-**

<span id="page-29-4"></span>**[SWS\_LBAP\_00033] [CppImplementationDataType](#page-55-0)s Header Files: file name**

header file 5

30 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

• The path/file name of each [CppImplementationTypes Header File](#page-8-9) accordingly. • A multiple inclusion guard around the whole header file in each [CppImplementationTypes](#page-8-9)

> as per [\[SWS\\_LBAP\\_00035\]](#page-30-2) whereby: for each inner namespace in the hierarchy, an inner directory shall be created to contain the

<span id="page-29-6"></span>*Descriptors:* [{<aaed-sn>}](#page-29-6) As per [{<aaed-sn>}](#page-29-6) in [\[SWS\\_LBAP\\_00052\]](#page-22-2)

*Syntax:* [{<ns-derived-dir-path>}/](#page-29-7)impl\_type[\\_{<shortname-lower>}.](#page-30-3)h

<span id="page-29-1"></span>**8.1.6.1.1 Constructors**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**lower>}.h**

**and multiple inclusion guard**

*Kind:* Header File

*Upstream requirements:* [RS\\_AP\\_00116](#page-12-5)

*Description:* The generator shall construct:

<span id="page-29-7"></span>[path>](#page-29-7) [}](#page-29-7)

*Descriptors:* [{<ns-derived-dir-](#page-29-7)

[Header File](#page-8-9).

d

c

d

data types

[CppImplementationDataType](#page-55-0). [shortName](#page-62-4) converted to

underscore, converted to upper-case.

// where: {<ns-derived-dir-path>} = n/n\_plus\_1/n\_plus\_2

// Filename: .../n/n\_plus\_1/n\_plus\_2/impl\_type\_example.h

relative path of the [CppImplementationTypes Header File](#page-8-9) according to [{<ns-derived-dir-path>}](#page-29-7) up to but omitting the file extension, with all path components separated by an

4

lower-case.

// Example where: {<shortname-lower>} = example

#ifndef N\_NPLUS1\_NPLUS2\_IMPL\_TYPE\_EXAMPLE\_H\_ #define N\_NPLUS1\_NPLUS2\_IMPL\_TYPE\_EXAMPLE\_H\_

#endif // N\_NPLUS1\_NPLUS2\_IMPL\_TYPE\_EXAMPLE\_H\_

<span id="page-30-2"></span>**[SWS\_LBAP\_00035] [CppImplementationDataType](#page-55-0)s Header Files namespace**

[CppImplementationDataType](#page-55-0). [namespace](#page-55-1) to construct the encapsulating C++ namespace hierarchy for the C++ data type inside the [CppImplementationTypes Header File](#page-8-9). For each [namespace](#page-55-1) in the **ordered** list: [namespace](#page-55-1)[N+1] shall be an inner namespace of

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* The generator shall use the [SymbolProps](#page-63-1) aggregated in the role

[namespace](#page-55-1)[N] converted to lower-case.

namespace n\_plus\_1 {

namespace n\_plus\_2 { ... }

31 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*See also:* [TPS\_MANI\_01309], [TPS\_MANI\_01168], [SWS\_CORE\_90002]

[{<shortname-lower>](#page-30-3)

<span id="page-30-4"></span>[{<ns-derived](#page-30-4)[include>](#page-30-4) [}](#page-30-4)

<span id="page-30-3"></span>[}](#page-30-3)

//

...

*Example:*

c

<span id="page-30-0"></span>**8.2.1 Namespaces**

**hierarchy**

*Example:*

c

d

<span id="page-30-1"></span>**8.2.1.1 {<cppidt-ns-list-lc>}**

*Kind:* namespace

*Scope:* --

<span id="page-30-6"></span><span id="page-30-5"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Syntax:* namespace {<cppidt-ns-list-lc>}

namespace n {

...

*See also:* [TPS\_MANI\_01168]

} } ...

data types

<span id="page-31-3"></span>**[SWS\_LBAP\_00015] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING**

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING without an [Allocator](#page-48-3),

<span id="page-31-4"></span>**[SWS\_LBAP\_00016] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING with an [Allocator](#page-48-3),

5

32 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Syntax:* using [{<symbol-string-alloc>}](#page-31-6) = ara::core::BasicString[<](#page-32-3)

[{<fq-allocator>}<](#page-32-3)char> >;

there shall exist a C++ type alias.

there shall exist a C++ type alias. The storage is managed by the default allocator

[CppImplementationDataType](#page-55-0). [shortName](#page-62-4)

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Descriptors:* [{<symbol-string>}](#page-31-5) The symbol name of the type alias as given by

// Example: string allocator=FALSE using T\_S = ara::core::String;

<span id="page-31-0"></span>**8.2.2 String Data Type**

**without an [Allocator](#page-48-3)**

*Kind:* type alias

*Symbol:* [{<symbol-string>}](#page-31-5)

d

*Example:*

**with an [Allocator](#page-48-3)**

*Kind:* type alias

c

d

<span id="page-31-1"></span>**8.2.2.1 Type Alias: {<symbol-string>}**

<span id="page-31-5"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

*See also:* [TPS\_MANI\_03179], [SWS\_CORE\_03001]

<span id="page-31-2"></span>**8.2.2.2 Type Alias: {<symbol-string-alloc>}**

*Scope:* namespace {<cppidt-ns-list-lc>}

*Symbol:* [{<symbol-string-alloc>}](#page-31-6)

<span id="page-31-6"></span>*Upstream requirements:* [RS\\_AP\\_00127](#page-12-9)

*Syntax:* using [{<symbol-string>}](#page-31-5) = ara::core::String;

std::allocator [\[10\]](#page-9-12).

data types

<span id="page-32-3"></span>• the C++ header file containing the allocator is given by

• the C++ namespace containng the allocator is given by

• the symbol name of the struct/class which provides the allocator implementation is given by [Allocator](#page-48-3). [shortName](#page-62-4) A type alias shall be generated for the allocator as per

[\[SWS\\_LBAP\\_00047\]](#page-47-2). If the [headerFile](#page-48-4) is not specified or does not exist, the generator shall terminate with an **error**. If the [namespace](#page-48-5) is not specified, the generator shall terminate with an

4

**error**.

<span id="page-32-2"></span>**[SWS\_LBAP\_00008] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ARRAY**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-array>}](#page-32-4) = ara::core::Array[<{<containerized-type>},](#page-33-0)

*Descriptors:* [{<symbol-array>}](#page-32-4) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ARRAY, there shall exist a C++

5

33 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

// Example: string, allocator=TRUE using T\_BS = ara::core::BasicString< ns1::OuterAllocator<char, 100>

*See also:* [TPS\_MANI\_03188], [SWS\_CORE\_03000], [\[SWS\\_LBAP\\_00047\]](#page-47-2)

[{<fq-allocator>}](#page-32-3) Fully namespace-qualified signature of the [Allocator](#page-48-3) where:

[Allocator](#page-48-3). [headerFile](#page-48-4)

[Allocator](#page-48-3). [namespace](#page-48-5)

*Descriptors:* as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

[{<symbol-string-](#page-31-6)

[alloc>](#page-31-6) [}](#page-31-6)

>;

<span id="page-32-1"></span>**8.2.3.1 Type Alias: {<symbol-array>}**

<span id="page-32-4"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

type alias.

[{<max-num-elements>}>](#page-33-1);

*Example:*

<span id="page-32-0"></span>**8.2.3 Array Data Type**

*Kind:* type alias

*Symbol:* [{<symbol-array>}](#page-32-4)

c

d

data types

The containerized type given by [CppImplementationDataType](#page-55-0).

• If [CppTemplateArgument](#page-57-4). [inplace](#page-57-3) ==FALSE or is undefined, the [CppImplementationDataType](#page-55-0). [templateType](#page-57-2). [shortName](#page-62-4) shall be used as the [{<containerized-type>}](#page-33-0) and a **further** C++ type alias shall be generated in the same namespace scope as this C++ type alias where the [CppImplementationDataType](#page-55-0). [templateType](#page-57-2). [shortName](#page-62-4) shall be the *identifier* and the [{](#page-33-0)

[<containerized-type>}](#page-33-0) shall be the *type-id* as per [\[10\]](#page-9-12). • If [CppTemplateArgument](#page-57-4). [inplace](#page-57-3) ==TRUE, the C++ data

[CppImplementationDataType](#page-55-0). [templateType](#page-57-2) shall be generated as the [{<containerized-type>}](#page-33-0) directly in-place.

[CppImplementationDataType](#page-55-0). [templateArgument](#page-55-2). [templateType](#page-57-2) refers to a type which is the same as this owning [CppImplementationDataType](#page-55-0), it has the semantics of a nested (multi-dimensional) type, e.g. ARRAY of ARRAY, VECTOR of ARRAY or VECTOR of ARRAY of ASSOCIATIVE\_MAP. There is no limit to the depth of such nested [{<containerized-type>}](#page-33-0)s, but an overly deep use of [inplace](#page-57-3) usually indicates a need for re-design

[templateArgument](#page-55-2). [templateType](#page-57-2). If the

due to over-complexity of generated code.

type representing the [category](#page-59-0) of the

Number of elements - defined by [arraySize](#page-55-3)

// Example: 1-dim. array<string>, inplace==TRUE, max-num-elements=5 using T\_1DA\_S\_IPT = ara::core::Array< ara::core::String, 5 >;

ara::core::Array< // inplace==TRUE, max-num-elements=5 ara::core::Array< // inplace==TRUE, max-num-elements=4 ara::core::Array< // inplace==TRUE, max-num-elements=3

ara::core::Array<T\_3DA\_S\_IPF\_T3, 25>; // max-num-elements=25

ara::core::Array<T\_3DA\_S\_IPF\_T2, 50>; // max-num-elements=50

ara::core::Array<T\_3DA\_S\_IPF\_T1, 100>; // max-num-elements=100

[TPS\_MANI\_03172], [TPS\_MANI\_03173], [constr\_3433], [constr\_1660], [SWS\_CORE\_01201]

// Example: 1-dimensional array<string>, inplace==FALSE

// Example: 3-dimensional array<string>, inplace==FALSE

using T\_1DA\_S\_IPF = ara::core::Array< T\_1DA\_S\_IPF\_T, 5 >;

using T\_1DA\_S\_IPF\_T = ara::core::String;

// Example: 3-dimensional array<string>

ara::core::String, 3

using T\_3DA\_S\_IPF\_T3 = ara::core::String;

*See also:* [TPS\_MANI\_03201], [SWS\_CORE\_01201], [TPS\_MANI\_03170], [TPS\_MANI\_03171],

34 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

4

[{<containerized-](#page-33-0)

<span id="page-33-0"></span>[type>](#page-33-0) [}](#page-33-0)

[{](#page-33-1)

<span id="page-33-1"></span>[}](#page-33-1)

*Example:*

c

[<max-num-elements>](#page-33-1)

using T\_3DA\_S\_IPT =

>, 4 >, 5 >;

using T\_3DA\_S\_IPF\_T2 =

using T\_3DA\_S\_IPF\_T1 =

using T\_3DA\_S\_IPF =

data types

as per [{<containerized-type>}](#page-33-0) in [\[SWS\\_LBAP\\_00008\]](#page-32-2)

<span id="page-34-2"></span>**[SWS\_LBAP\_00017] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Descriptors:* [{<symbol-vector>}](#page-34-3) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

ara::core::Vector<ara::core::String>;

ara::core::Vector<T\_3DV\_S\_IPF\_T2>;

ara::core::Vector<T\_3DV\_S\_IPF\_T1>;

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186], [TPS\_MANI\_03177], [TPS\_MANI\_03186], [SWS\_CORE\_01301]

35 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Syntax:* using [{<symbol-vector>}](#page-34-3) = ara::core::Vector[<{<containerized-type>}>](#page-33-0); *Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR without an [Allocator](#page-48-3),

there shall exist a C++ type alias. The storage is managed by the default allocator

// Example: 3-dim. vector<string>, inplace==FALSE, allocator=FALSE

// Example: 3-dim. vector<string>, inplace==TRUE, allocator=FALSE

<span id="page-34-0"></span>**8.2.4 Vector Data Type**

**without an [Allocator](#page-48-3)**

*Kind:* type alias

*Symbol:* [{<symbol-vector>}](#page-34-3)

d

*Example:*

c

<span id="page-34-1"></span>**8.2.4.1 Type Alias: {<symbol-vector>}**

<span id="page-34-3"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

std::allocator [\[10\]](#page-9-12).

[{<containerized-](#page-34-4)

using T\_3DV\_S\_IPF\_T2 =

using T\_3DV\_S\_IPF\_T1 =

using T\_3DV\_S\_IPT\_AN = ara::core::Vector< ara::core::Vector< ara::core::Vector< ara::core::String

> > >;

using T\_3DV\_S\_IPF =

<span id="page-34-4"></span>[type>](#page-34-4) [}](#page-34-4)

data types

<span id="page-35-0"></span>**8.2.4.2 Type Alias: {<symbol-vector-alloc>}**

<span id="page-35-2"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

*Symbol:* [{<symbol-vector-alloc>}](#page-35-2)

[alloc>](#page-35-2) [}](#page-35-2)

<span id="page-35-3"></span>[type>](#page-35-3) [}](#page-35-3)

**with an [Allocator](#page-48-3)**

*Kind:* type alias

d

*Descriptors:*

*Example:*

c

<span id="page-35-1"></span>**[SWS\_LBAP\_00018] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR**

[{<containerized-type>},](#page-34-4) [{<fq-allocator>}](#page-32-3)[<{<containerized-type>}>](#page-34-4) >;

[{<fq-allocator>}](#page-35-4) as per [{<fq-allocator>}](#page-32-3) in [\[SWS\\_LBAP\\_00016\]](#page-31-4)

ara::core::Vector< // allocator=TRUE, max-num-elements=100 ara::core::Vector< // allocator=TRUE, max-num-elements=50

ns1::ns2::ns3::InnerAllocator< ara::core::String, 50 >

ns1::OuterAllocator< ara::core::Vector<ara::core::String>, 100 >

// Example: 3-dimensional vector<string>, inplace==TRUE

ara::core::Vector< // allocator=FALSE

as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

<span id="page-35-4"></span>as per [{<containerized-type>}](#page-33-0) in [\[SWS\\_LBAP\\_00008\]](#page-32-2)

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR with an [Allocator](#page-48-3),

*Syntax:* using [{<symbol-vector-alloc>}](#page-35-2) = ara::core::Vector[<](#page-34-4)

there shall exist a C++ type alias.

[{<symbol-vector-](#page-35-2)

[{<containerized-](#page-35-3)

>,

> >;

using T\_3DV\_S\_IPT\_AX =

ara::core::String,

[SWS\_CORE\_01301], [TPS\_MANI\_03177]

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186],

36 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

as per [{<containerized-type>}](#page-33-0) in [\[SWS\\_LBAP\\_00008\]](#page-32-2)

<span id="page-36-4"></span>as per [{<max-num-elements>}](#page-33-1) in [\[SWS\\_LBAP\\_00008\]](#page-32-2)

<span id="page-36-0"></span>**8.2.4.3 Type Alias: {<symbol-vector-alloc-maxsize>}**

<span id="page-36-2"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>} *Symbol:* [{<symbol-vector-alloc-maxsize>}](#page-36-2)

> [{<symbol-vector](#page-36-2)[alloc-maxsize>](#page-36-2)

> [{<containerized-](#page-36-3)

[<max-num-elements>](#page-36-5)

[}](#page-36-2)

[{](#page-36-5)

<span id="page-36-5"></span>[}](#page-36-5)

>;

>;

100 >;

<span id="page-36-3"></span>[type>](#page-36-3) [}](#page-36-3)

**with an [Allocator](#page-48-3) and [arraySize](#page-55-3)**

*Kind:* type alias

d

*Descriptors:*

*Example:*

c

<span id="page-36-1"></span>**[SWS\_LBAP\_00048] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR**

[{<containerized-type>},](#page-35-3) {<fq-allocator-maxsize>}[<](#page-35-3) [{<containerized-type>},](#page-35-3) [{<max-num-elements>}>](#page-33-1) >; *Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR with an [Allocator](#page-48-3) and

[{<fq-allocator>}](#page-36-4) as per [{<fq-allocator>}](#page-32-3) in [\[SWS\\_LBAP\\_00016\]](#page-31-4)

ns1::ns2::ns3::InnerAllocator< T\_3DV\_S\_IPF\_AX\_T1, 50 >; using T\_3DV\_S\_IPF\_AX\_T2 = // inplace==FALSE, allocator=TRUE

using T\_3DV\_S\_IPF\_AX\_T3 = // inplace==FALSE, allocator=TRUE ara::core::Vector< // max-num-elements=100

using T\_3DV\_S\_IPF\_AX = // inplace==FALSE, allocator=FALSE

ara::core::Vector< // max-num-elements=50

ara::core::Vector<ara::core::String>,

ara::core::Vector< T\_3DV\_S\_IPF\_AX\_T3 >;

37 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*See also:* [TPS\_MANI\_03174], [TPS\_MANI\_03175], [TPS\_MANI\_03176], [TPS\_MANI\_03186]

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-vector-alloc-maxsize>}](#page-36-2) = ara::core::Vector[<](#page-35-3)

[arraySize](#page-55-3), there shall exist a C++ type alias.

// Example: 3-dimensional vector using T\_3DV\_S\_IPF\_AX\_T1 = ara::core::String;

using ALLOC\_T\_3DV\_S\_IPF\_AX\_T1 =

using ALLOC\_T\_3DV\_S\_IPF\_AX\_T2 = ns1::OuterAllocator<

T\_3DV\_S\_IPF\_AX\_T1, ALLOC\_T\_3DV\_S\_IPF\_AX\_T1

T\_3DV\_S\_IPF\_AX\_T2, ALLOC\_T\_3DV\_S\_IPF\_AX\_T2 data types

*Shown as ... in Syntax*. The list of ordered struct elements/ members given by [CppImplementationDataType](#page-55-0).

• [\[SWS\\_LBAP\\_00011\]](#page-37-4) shall be applied, if

• [\[SWS\\_LBAP\\_00012\]](#page-39-1) shall be applied, if

==FALSE or undefined

==TRUE

<span id="page-37-4"></span>**[SWS\_LBAP\_00011] [CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2)**

5

38 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

[subElement](#page-55-4). For each [subElement](#page-55-4) in the **ordered** list, either:

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2)

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2)

<span id="page-37-3"></span>**[SWS\_LBAP\_00010] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRUC-**

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRUCTURE, there shall exist a

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Descriptors:* [{<symbol-struct>}](#page-37-5) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

<span id="page-37-0"></span>**8.2.5 Structure Data Type**

*Kind:* struct

**TURE**

*Example:*

c

d

d

<span id="page-37-1"></span>**8.2.5.1 Struct: {<symbol-struct>}**

<span id="page-37-5"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Symbol:* [{<symbol-struct>}](#page-37-5)

<span id="page-37-2"></span>**8.2.5.2 {<symbol-struct-element>}**

<span id="page-37-7"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Scope:* namespace {<cppidt-ns-list-lc>}

*Symbol:* [{<symbol-struct-element>}](#page-37-7)

**==FALSE or undefined**

*Kind:* variable

*Scope:* namespace {<cppidt-ns-list-lc>}

*Syntax:* struct [{<symbol-struct>}](#page-37-5) {...};

<span id="page-37-6"></span>[list>](#page-37-6) [}](#page-37-6)

C++ POD struct declaration.

[{<struct-element-](#page-37-6)

See SWS\_LBAP\_00012

*See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [constr\_10417]

data types

4

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==FALSE or undefined, there shall

type which shall be generated to code.

[\[SWS\\_LBAP\\_00008\]](#page-32-2) shall apply.

data type representing the

*type-id*.

*See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [TPS\_MANI\_03196], [constr\_10417], [constr\_1659]

39 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

The data type of the struct element/member as given by [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). The reference [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4) gives the 'actual' C++ data

• If the [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4) refers to a

has the semantics of a nested C++ struct and [\[SWS\\_LBAP\\_00010\]](#page-37-3) shall be applied.

• If the [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4) refers to a

the rules of [{<containerized-type>}](#page-33-0) as per

• If [CppImplementationDataTypeElement](#page-56-1).

• If [CppImplementationDataTypeElement](#page-56-1).

[<struct-element-type>}](#page-38-0) directly in-place.

[CppImplementationDataTypeElement](#page-56-1). [shortName](#page-62-4)

Symbol name of the struct element as given by

[typeReference](#page-56-3). [inplace](#page-56-5) ==TRUE, the C++ data type representing the [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4) shall be generated as the [{](#page-38-0)

[CppImplementationDataType](#page-55-0). [category](#page-59-0) ==STRUCTURE, it

[CppImplementationDataType](#page-55-0). [category](#page-59-0) !=STRUCTURE,

[typeReference](#page-56-3). [inplace](#page-56-5) ==FALSE or is undefined, the C++

[CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4). [shortName](#page-62-4) shall be used as the [{](#page-38-0) [<struct-element-type>}](#page-38-0) and a further C++ type alias shall be generated in the same namespace scope, but outside of this struct, where the [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3). [typeReference](#page-56-4). [shortName](#page-62-4) shall be the *identifier* and the [{<struct-element-type>}](#page-38-0) shall be the

*Syntax:* [{<struct-element-type>}](#page-38-0) [{<symbol-struct-element>};](#page-37-7)

exist a C++ struct element declaration.

[{<struct-element-](#page-38-0)

[{<symbol-struct-](#page-37-7)

See SWS\_LBAP\_00012

[element>](#page-37-7) [}](#page-37-7)

*Description:* For each struct member/ [subElement](#page-55-4) specified in [\[SWS\\_LBAP\\_00010\]](#page-37-3) with

*Type:* {<struct-element-type>}

<span id="page-38-0"></span>[type>](#page-38-0) [}](#page-38-0)

*Descriptors:*

*Example:*

c

data types

<span id="page-39-1"></span>**[SWS\_LBAP\_00012] [CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2)**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each struct member/ ([subElement](#page-55-4)) specified in [\[SWS\\_LBAP\\_00010\]](#page-37-3), with

[inplace](#page-56-5) ==TRUE is forbidden as per [constr\_1708].

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==TRUE there shall exist a C++ struct element declaration. The combined usage of [CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==TRUE and [CppImplementationDataTypeElement](#page-56-1). [typeReference](#page-56-3).

as per [\[SWS\\_LBAP\\_00011\]](#page-37-4)

using T\_S\_IPX\_T2 = ara::core::String; // generated

ara::core::Vector<ara::core::String>; // modelled TYPE\_REF using T\_S\_TR2 = ara::core::String; // modelled TYPE\_REF

T\_S\_IPX\_T2 a; // inplace==FALSE T\_S\_TR2 b; // inplace==undef ara::core::Map< // inplace==TRUE std::uint8\_t, // inplace==TRUE T\_S\_TR2 // inplace==undef

struct { // inplace==TRUE std::uint8\_t s1; // inplace==TRUE T\_S\_TR3 s2; // inplace==undef

ara::core::Optional<T\_S\_TR2> e; // isOptional==TRUE

*See also:* [TPS\_MANI\_03180], [TPS\_MANI\_03181], [TPS\_MANI\_03196], [constr\_10417], [constr\_1659],

40 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[constr\_1708], [SWS\_CORE\_01033]

*Type:* ara::core::Optional< {<struct-element-type>} > *Syntax:* ara::core::Optional[<{<struct-element-type>}>](#page-38-0) [{<symbol-struct-opt-element>};](#page-39-2)

[{<struct-element-](#page-39-3)

[{<symbol-struct](#page-39-2)[opt-element>](#page-39-2)

// Example: struct using T\_S\_TR3 =

struct T\_S2 {

> c;

} d;

};

*Descriptors:* as per [\[SWS\\_LBAP\\_00011\]](#page-37-4)

<span id="page-39-3"></span>[type>](#page-39-3) [}](#page-39-3)

[}](#page-39-2)

<span id="page-39-0"></span>**8.2.5.3 {<symbol-struct-opt-element>}**

<span id="page-39-2"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>} *Symbol:* [{<symbol-struct-opt-element>}](#page-39-2)

**==TRUE**

*Example:*

c

*Kind:* variable

d

data types

<span id="page-40-0"></span>**8.2.6 Enumeration**

d

<span id="page-40-1"></span>**8.2.6.1 Enumeration: {<symbol-enum>}**

<span id="page-40-3"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Kind:* enumeration

*Description:* For each:

*Descriptors:*

*Example:*

c

*Symbol:* [{<symbol-enum>}](#page-40-3)

*Values:* [{<enumerator-list>](#page-40-5) [}](#page-40-5)

<span id="page-40-2"></span>**[SWS\_LBAP\_00027] Enumeration Data Type**

*Scope:* namespace {<cppidt-ns-list-lc>}

*Underlying type:* [{<enum-underlying-type>}](#page-40-4)

to a

<span id="page-40-4"></span>[type>](#page-40-4) [}](#page-40-4)

<span id="page-40-5"></span>[}](#page-40-5)

==TEXTTABLE

[{<enum-underlying-](#page-40-4)

[{<enumerator-list>](#page-40-5)

See SWS\_LBAP\_00028

there shall exist a C++ enum declaration.

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* enum class [{<symbol-enum>}](#page-40-3) : [{<enum-underlying-type>}](#page-40-4) {...};

--

• [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_REFERENCE which type-resolves

The underlying integral base for the enum, given by the

type-resolution has been applied to the referring

[\[SWS\\_LBAP\\_00028\]](#page-41-1) shall be applied.

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VALUE after

*Shown as "..." in Syntax*. The **ordered** list of enumerators as given by [StdCppImplementationDataType](#page-63-0). [swDataDefProps](#page-50-3). compuMethod. compuPhysToInternal. compuContent. compuScale. For each enumerator/ compuScale in the list,

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_

• [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VALUE, and that aggregates a • [StdCppImplementationDataType](#page-63-0). [swDataDefProps](#page-50-3). compuMethod. [category](#page-59-0)

[{<symbol-enum>}](#page-40-3) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

REFERENCE

*See also:* [TPS\_MANI\_03187], [TPS\_SWCT\_01276], [TPS\_SWCT\_01548], [TPS\_SWCT\_01278]

41 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

<span id="page-41-0"></span>**8.2.6.2 {<symbol-enum-literal>}**

<span id="page-41-2"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Scope:* namespace {<cppidt-ns-list-lc>}

[{<symbol-enum](#page-41-2)[literal>](#page-41-2) [}](#page-41-2)

*Symbol:* [{<symbol-enum-literal>}](#page-41-2)

[{](#page-41-3)

<span id="page-41-3"></span>[}](#page-41-3)

[<enum-initializer>](#page-41-3)

*Kind:* variable

*Type:* --

*Descriptors:*

d

<span id="page-41-1"></span>**[SWS\_LBAP\_00028] Enumeration Data Type - enumerators**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each enumerator/compuScale specified in [\[SWS\\_LBAP\\_00027\]](#page-40-2), if • [lowerLimit](#page-54-0) == [upperLimit](#page-55-5) and

there shall exist a C++ enumerator declaration.

*Syntax:* [{<symbol-enum-literal>}](#page-41-2) = [{<enum-initializer>}](#page-41-3) [{<enum-literal-sign>};](#page-42-3)

• [lowerLimit](#page-54-0). [intervalType](#page-60-1) == **CLOSED** or undefined

identifer:

with an **error**.

5

42 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

value for the enumerator.

If, for the [StdCppImplementationDataType](#page-63-0).

• [lowerLimit](#page-54-0). [intervalType](#page-60-1) == [upperLimit](#page-55-5). [intervalType](#page-60-1) == **CLOSED** or undefined then

[StdCppImplementationDataType](#page-63-0). [swDataDefProps](#page-50-3). compuMethod. compuPhysToInternal in the following sequence and select the first case which provides a valid C++

2. compuDefaultValue. compuConstContentType. [vt](#page-53-0)

If **none** of the above are satisfied, the generator shall terminate

The point range as given by [StdCppImplementationDataType](#page-63-0). [swDataDefProps](#page-50-3). compuMethod. compuPhysToInternal compuContent. compuScale [lowerLimit](#page-54-0)/ [upperLimit](#page-55-5). If neither is present, there shall be no [{<enum-initializer>}](#page-41-3)

compuContent. compuScale, the: • [lowerLimit](#page-54-0) == [upperLimit](#page-55-5) and

the generator shall examine the

1. compuContent. compuScale. [symbol](#page-55-6)

3. compuContent. compuScale. [shortLabel](#page-55-7)

[swDataDefProps](#page-50-3). compuMethod. compuPhysToInternal

data types

• [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_ REFERENCE in [\[SWS\\_LBAP\\_00027\]](#page-40-2) transitively type-resolves to a [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VALUE

• [StdCppImplementationDataType](#page-63-0). [shortName](#page-62-4) of that, is

• Otherwise the [{<enum-literal-sign>}](#page-42-3) shall not be present.

the [{<enum-literal-sign>}](#page-42-3) shall be **"U"**.

4

and the

either: **–** uint8\_t **–** uint16\_t **–** uint32\_t **–** uint64\_t

kA, // without point range <enum-initializer> kB = 1U, // with point range <enum-initializer>

kD = 4 // without <enum-literal-sign>

*See also:* [TPS\_MANI\_03187], [TPS\_SWCT\_01276], [TPS\_SWCT\_01548], [TPS\_SWCT\_01278],

<span id="page-42-2"></span>**[SWS\_LBAP\_00023] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSO-**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

[{<assocmap-value-type>}>](#page-43-3);

std::allocator [\[10\]](#page-9-12).

*Syntax:* using [{<symbol-assocmap>}](#page-42-4) = ara::core::Map[<{<assocmap-key-type>},](#page-43-2)

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSOCIATIVE\_MAP without an

5

43 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[Allocator](#page-48-3) there shall exist a C++ type alias. The storage is managed by the default allocator

as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

[TPS\_SWCT\_01569], [TPS\_SWCT\_01431]

If the:

[{<enum-literal-](#page-42-3)

// Enumeration Data Type enum class T\_E : std::uint8\_t {

kC = 2U,

};

<span id="page-42-0"></span>**8.2.7 Associative Map Data Type**

**CIATIVE\_MAP without an [Allocator](#page-48-3)**

*Symbol:* [{<symbol-assocmap>}](#page-42-4)

*Descriptors:* [{<symbol-assocmap>](#page-42-4) [}](#page-42-4)

*Kind:* type alias

<span id="page-42-1"></span>**8.2.7.1 Type Alias: {<symbol-assocmap>}**

<span id="page-42-4"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

<span id="page-42-3"></span>[sign>](#page-42-3) [}](#page-42-3)

*Example:*

c

d

data types

as per [{<containerized-type>}](#page-33-0) in [\[SWS\\_LBAP\\_00008\]](#page-32-2). Refer to [\[10\]](#page-9-12) for requirements on [{<assocmap-key-type>}](#page-43-2)

as per [{<containerized-type>}](#page-33-0) in [\[SWS\\_LBAP\\_00008\]](#page-32-2)

4

using T\_M\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_M\_IPX\_TR, // inplace==undef T\_M\_IPX\_T1 // inplace==FALSE

using T\_M\_IPX\_T1 = ara::core::String; // generated

[{<assocmap-key-](#page-43-2)

[{<assocmap-value-](#page-43-3)

using T\_M\_IPX = ara::core::Map<

<span id="page-43-0"></span>**8.2.7.2 Type Alias: {<symbol-assocmap-alloc>}**

<span id="page-43-4"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

*Symbol:* [{<symbol-assocmap-alloc>}](#page-43-4)

[alloc>](#page-43-4) [}](#page-43-4)

<span id="page-43-5"></span>[type>](#page-43-5) [}](#page-43-5)

<span id="page-43-6"></span>[type>](#page-43-6) [}](#page-43-6)

**CIATIVE\_MAP with an [Allocator](#page-48-3)**

*Kind:* type alias

// Example: map<typeref,string>

*See also:* [TPS\_MANI\_03183], [TPS\_MANI\_03184], [TPS\_MANI\_03185], [SWS\_CORE\_01400]

<span id="page-43-1"></span>**[SWS\_LBAP\_00024] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSO-**

[{<assocmap-key-type>},](#page-43-2) [{<assocmap-value-type>},](#page-43-3) std::less[<](#page-43-2)

[<assocmap-key-type>}](#page-43-2)

<span id="page-43-7"></span>as per [\[SWS\\_LBAP\\_00023\]](#page-42-2)

[{<fq-allocator>}](#page-43-7) as per [{<fq-allocator>}](#page-32-3) in [\[SWS\\_LBAP\\_00016\]](#page-31-4)

5

44 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[{<assocmap-key-type>}>](#page-43-2), {<fq-allocator-keyval>}[<{<assocmap-key-type>},](#page-43-2)

as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

as per [\[SWS\\_LBAP\\_00023\]](#page-42-2). Refer to [\[10\]](#page-9-12) for requirements on [{](#page-43-2)

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSOCIATIVE\_MAP with a

*Syntax:* using [{<symbol-assocmap-alloc>}](#page-43-4) = ara::core::Map[<](#page-43-2)

[{<assocmap-value-type>}>](#page-43-3) >;

[{<symbol-assocmap-](#page-43-4)

[{<assocmap-key-](#page-43-5)

[{<assocmap-value-](#page-43-6)

[Allocator](#page-48-3) there shall exist a C++ type alias.

<span id="page-43-2"></span>[type>](#page-43-2) [}](#page-43-2)

<span id="page-43-3"></span>[type>](#page-43-3) [}](#page-43-3)

>;

*Example:*

c

d

*Descriptors:*

data types

4

using T\_MA\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_MA\_IPX\_TR, // inplace==undef T\_MA\_IPX\_T1, // inplace==FALSE

using T\_MA\_IPX\_T1 = ara::core::String; // generated

// Example: map<typeref,string> allocator=TRUE

ns1::OuterAllocator< T\_MA\_IPX\_TR, 100 >

<span id="page-44-2"></span>**[SWS\_LBAP\_00013] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VARIANT**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-variant>}](#page-44-3) = ara::core::Variant[<{<alt-type-list>}>](#page-44-4); *Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VARIANT, there shall exist a C++

[{<alt-type-list>}](#page-44-4) An **ordered** list of *"alternative types"*. Each *"alternative type"* shall

permitted by [\[10\]](#page-9-12). 5

45 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-44-4"></span>follow the rules of [{<containerized-type>}](#page-33-0) as per

[\[SWS\\_LBAP\\_00008\]](#page-32-2). While an [{<alt-type-list>}](#page-44-4) containing only a single [{<containerized-type>}](#page-33-0) is an edge case, it is

*Descriptors:* [{<symbol-variant>}](#page-44-3) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

*See also:* [TPS\_MANI\_03183], [TPS\_MANI\_03184], [TPS\_MANI\_03185], [SWS\_CORE\_01400]

using T\_MA\_IPX = ara::core::Map<

>;

<span id="page-44-1"></span>**8.2.8.1 Type Alias: {<symbol-variant>}**

<span id="page-44-3"></span>*Upstream requirements:* [RS\\_AP\\_00114,](#page-12-2) [RS\\_AP\\_00127](#page-12-9)

*Scope:* namespace {<cppidt-ns-list-lc>}

type alias.

*Symbol:* [{<symbol-variant>}](#page-44-3)

<span id="page-44-0"></span>**8.2.8 Variant Data Type**

*Kind:* type alias

std::less<T\_MA\_IPX\_TR>,

*Example:*

c

d

data types

4

using T\_V3\_IPX\_T1 = ara::core::Array< // generated

using T\_V3\_IPX\_TR = ara::core::String; // modelled TYPE\_REF

T\_V3\_IPX\_T1, // inplace==FALSE ara::core::Variant< // inplace==TRUE

Example: 3-alternate variant

ara::core::String,

ara::core::Vector<T\_V3\_IPX\_TR>

<span id="page-45-2"></span>**[SWS\_LBAP\_00026] [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Descriptors:* [{<symbol-typeref>}](#page-45-3) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

using T\_V3\_IPX\_TR = ara::core::String;

*Description:* For each [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_REFERENCE there shall

46 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[{<other-symbol>}](#page-45-4) a reference to any other [CppImplementationDataType](#page-55-0) given by

<span id="page-45-4"></span>[CppImplementationDataType](#page-55-0). [typeReference](#page-56-6).

*See also:* [TPS\_MANI\_03189], [TPS\_MANI\_03190], [TPS\_MANI\_03191], [constr\_3429],

std::uint8\_t, 3

using T\_V3\_IPX = ara::core::Variant<

[SWS\_CORE\_01601]

> >;

>;

<span id="page-45-1"></span>**8.2.9.1 Type Alias: {<symbol-typeref>}**

<span id="page-45-3"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Symbol:* [{<symbol-typeref>}](#page-45-3)

*Scope:* namespace {<cppidt-ns-list-lc>}

*See also:* [TPS\_MANI\_03193], [constr\_10417]

*Syntax:* using [{<symbol-typeref>}](#page-45-3) = [{<other-symbol>};](#page-45-4)

// Example: type alias

exist a C++ type alias.

*Kind:* type alias

*Example:*

c

d

<span id="page-45-0"></span>**8.2.9 Type Reference**

**REFERENCE**

*Example:*

c

data types

<span id="page-46-0"></span>**8.2.10 CustomCppImplementationDataType**

*Scope:* namespace {<cppidt-ns-list-lc>}

<span id="page-46-4"></span>[custom>](#page-46-4) [}](#page-46-4)

}

[{<fq-other-symbol-](#page-46-4)

namespace cust {

// generated

*See also:* [TPS\_MANI\_01309], [TPS\_MANI\_01212], [constr\_1578]

<span id="page-46-2"></span>**[SWS\_LBAP\_00049] [CustomCppImplementationDataType](#page-57-0)**

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Description:* For each [CustomCppImplementationDataType](#page-57-0) there shall exist a C++ type alias. *Descriptors:* [{<symbol-custom>}](#page-46-3) as per [{<symbol-string>}](#page-31-5) in [\[SWS\\_LBAP\\_00015\]](#page-31-3)

Fully namespace-qualified signature of the

template <typename T, std::size\_t Min, std::size\_t Max,

using FixedSizeCustVector = CustVector<T, 10, 50, 42>;

using FSCV = cust::FixedSizeCustVector<ara::core::String>;

47 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[CustomCppImplementationDataType](#page-57-0) where the C++ namespace is given by [CustomCppImplementationDataType](#page-57-0). [namespace](#page-55-1) and the symbol which provides the implementation is given by [CustomCppImplementationDataType](#page-57-0). [shortName](#page-62-4)

*Syntax:* using [{<symbol-custom>}](#page-46-3) = [{<fq-other-symbol-custom>};](#page-46-4)

// Example: in cust\_types.h

class CustVector{}; template <typename T>

std::size\_t WarnAt>

<span id="page-46-1"></span>**8.2.10.1 Type Alias: {<symbol-custom>}**

<span id="page-46-3"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Symbol:* [{<symbol-custom>}](#page-46-3)

*Kind:* type alias

d

*Example:*

c

data types

<span id="page-47-0"></span>**8.2.11 Custom Allocator**

*Kind:* type alias

d

*Descriptors:*

*Example:*

c

<span id="page-47-1"></span>**8.2.11.1 Type Alias: {<symbol-alloc>}**

<span id="page-47-2"></span>**[SWS\_LBAP\_00047] Custom [Allocator](#page-48-3)**

*Scope:* namespace {<cppidt-ns-list-lc>}

// Example: namespace ns4 {

{ };

{ }; };

>;

50 >;

*Header file:* #include "{<ns-derived-dir-path>}/impl\_type\_{<shortname-lower>}.h"

*Syntax:* using [{<symbol-alloc>}](#page-47-3) = [{<fq-allocator>}<](#page-43-7)[{<alloc-type>}>](#page-47-4);

using T\_InnerAlloc = ns4::Allocator1<

using T\_AnotherAlloc = ns4::Allocator2<

std::integral\_constant<std::uint8\_t, 50>

48 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

ara::core::String,

ara::core::String,

there shall exist a C++ type alias.

*Description:* For a [CppImplementationDataType](#page-55-0) which aggregates a [templateArgument](#page-55-2). [allocator](#page-57-5)

<span id="page-47-5"></span><span id="page-47-4"></span>[shortName](#page-62-4)

[{<symbol-alloc>}](#page-47-3) The symbol name of the allocator as given by [Allocator](#page-48-3).

[{<alloc-type>}](#page-47-4) as per [{<containerized-type>}](#page-33-0) [\[SWS\\_LBAP\\_00008\]](#page-32-2)

[{<fq-allocator>}](#page-47-5) as per [{<fq-allocator>}](#page-32-3) in [\[SWS\\_LBAP\\_00016\]](#page-31-4)

template <typename T, typename... Args> struct Allocator1

template <typename T, std::size\_t N> struct Allocator2

using T\_OuterAlloc = ns4::Allocator1<ara::core::String>;

<span id="page-47-3"></span>*Upstream requirements:* [RS\\_AP\\_00114](#page-12-2)

*Symbol:* [{<symbol-alloc>}](#page-47-3)

data types

<span id="page-48-0"></span>**A Mentioned Manifest Elements**

*Class AbstractImplementationDataType* (abstract)

*Subclasses [CppImplementationDataType](#page-55-0)*, [ImplementationDataType](#page-60-2)

**Tags:** atp.recommendedPackage=Allocators

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ApplicationErrors

*Attribute Type Mult. Kind Note* – – – – –

This chapter is generated.

*Aggregated by* ARPackage.element

traits interface.

*Aggregated by* ARPackage.element

*Class* **ApApplicationError**

*Aggregated by* ARPackage.element

namespace (ordered)

*Element*, *[Referrable](#page-61-3)*

*Attribute Type Mult. Kind Note*

AUTOSAR adaptive platform

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-61-3)*

*Class* **Allocator**

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents an abstract base class for different flavors of ImplementationDataType. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-50-1)*,

<span id="page-48-1"></span>*CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3)*

<span id="page-48-3"></span>**Table A.1: AbstractImplementationDataType**

*Note* This meta-class represents the ability to specify an optional custom C++ allocator for a C++ type which

may dynamically grow beyond it's initial allocated size during it's lifetime. Any storage principles are defined in the implementation of the allocator itself, which should implement the ISO C++ std::allocator\_

declaration

<span id="page-48-5"></span>[SymbolProps](#page-63-1) \* aggr This aggregation allows for the definition of a namespace of an Allocator.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-48-4"></span>headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-48-2"></span>**Table A.2: Allocator**

*Note* This meta-class represents the ability to formally specify the semantics of an application error on the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *Packageable*

5

49 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

data types

value within the enclosing AdaptivePlatformApplication

Error represented by the enclosing ApApplicationErrorSet

0..1 ref This reference represents the error domain of the Ap

4

<span id="page-49-1"></span>**Table A.3: ApApplicationError**

*Note* This meta-class represents the ability to define a global error domain for an ApApplicationError.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-49-4"></span>value PositiveUnlimitedInteger 0..1 attr This attribute identifies the error category.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ApplicationErrorSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ApplicationErrorDomains

Error.

<span id="page-49-7"></span>[SymbolProps](#page-63-1) \* aggr This aggregation defines the namespace of the Ap

This takes the burden from ClientServerOperations that reference a larger number of ApApplication

[ApApplicationError](#page-48-2) \* ref This reference represents the collection of ApApplication

<span id="page-49-6"></span>**Table A.4: ApApplicationErrorDomain**

*Note* This meta-class acts as a reference target that represents an entire collection of APApplicationErrors.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-49-0"></span>**Table A.5: ApApplicationErrorSet**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-50-1)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3)*

5

50 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

ApplicationErrorDomain

ApplicationError.

<span id="page-49-5"></span>errorCode Integer 0..1 attr This attribute has the ability to specify the error code

*Class* **ApApplicationError**

<span id="page-49-3"></span>errorDomain [ApApplicationError](#page-49-1) [Domain](#page-49-1)

*Class* **ApApplicationErrorDomain**

*Aggregated by* ARPackage.element

*Class* **ApApplicationErrorSet**

Errors.

*Aggregated by* ARPackage.element

*Element*, *[Referrable](#page-61-3)*

*Class ApplicationDataType* (abstract)

Types only.

*Attribute Type Mult. Kind Note*

namespace (ordered)

<span id="page-49-2"></span>apApplication Error

*Element*, *[Referrable](#page-61-3)*

*Attribute Type Mult. Kind Note*

data types

4

<span id="page-50-0"></span>**Table A.6: ApplicationDataType**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *DataPrototype*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *[Referrable](#page-61-3) Subclasses* ArgumentDataPrototype, Field, ParameterDataPrototype, PersistencyDataElement, VariableData

<span id="page-50-1"></span>**Table A.7: AutosarDataPrototype**

SwDataDefProps 0..1 aggr The properties of this AutosarDataType.

**Table A.8: AutosarDataType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

5

51 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

**Stereotypes:** isOfType

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

container in bits.

encoded, e.g. in an ECU within a message sequence.

type [AutosarDataType](#page-50-1) 0..1 tref This represents the corresponding data type.

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-58-0)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *[Referrable](#page-61-3)*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Subclasses [AbstractImplementationDataType](#page-48-1)*, *[ApplicationDataType](#page-49-0)*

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

<span id="page-50-3"></span>swDataDef Props

<span id="page-50-2"></span>baseType Encoding

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

data types

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

Errors as a possible error raised by the enclosing Client

vh.latestBindingTime=blueprintDerivationTime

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

<span id="page-51-0"></span>**Table A.9: BaseTypeDirectDefinition**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, [ServiceInterface](#page-62-0)[.method](#page-62-2)

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

<span id="page-51-1"></span>fireAndForget Boolean 0..1 attr This attribute defines whether this method is a fire&forget

5

52 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-51-2"></span>possibleApError [ApApplicationError](#page-48-2) \* ref This reference identifies AdaptivePlatformApplication

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

ServerOperation.

method (true) or not (false).

MCM systems.

*Class* **BaseTypeDirectDefinition**

*Class* **ClientServerOperation**

*[Referrable](#page-61-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

native Declaration

argument (ordered)

data types

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

conversion formula, if the value to be converted lies outside the plausibility limit. Although this is possible for all conversion formulae, it is especially valid for variables

4

<span id="page-52-2"></span>**Table A.10: ClientServerOperation**

[ApApplicationErrorSet](#page-49-6) \* ref This reference represents the ability to refer to an entire

ApplicationErrors separately.

**Stereotypes:** atpSplitable

atp.Splitkey=compuContent xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

with tabular conversion formulae. **Tags:** xml.sequenceOffset=70

**Tags:**

[CompuConst](#page-52-1) 0..1 aggr This property can be used to specify an output value for a

<span id="page-52-4"></span>[CompuConstContent](#page-53-3) 0..1 aggr This is the actual content of the constant compu method scale. **Tags:**

> xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=10 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-52-1"></span>**Table A.11: Compu**

*Note* This meta-class represents the fact that the value of a computation method scale is constant.

*Aggregated by* [Compu.](#page-52-2)[compuDefaultValue,](#page-52-3) [CompuScale.](#page-54-3)[compuInverseValue,](#page-54-4) CompuScaleConstantContents.compu

**Table A.12: CompuConst**

53 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Class* **ClientServerOperation**

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one particular computation.

*Aggregated by* [CompuMethod](#page-53-1)[.compuInternalToPhys,](#page-54-1) [CompuMethod.](#page-53-1)[compuPhysToInternal](#page-54-2)

<span id="page-52-5"></span>compuContent [CompuContent](#page-53-2) 0..1 aggr This specifies the details of the computation.

possibleApError

*Class* **Compu**

*Base ARObject*

*Class* **CompuConst**

*Base ARObject*

compuConst ContentType Const

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

<span id="page-52-3"></span>compuDefault Value

<span id="page-52-0"></span>Set

data types

*Class CompuConstContent* (abstract)

<span id="page-53-3"></span>or textual.

*Class* **CompuConstTextContent**

*Class CompuContent* (abstract)

*Aggregated by* [Compu.](#page-52-2)[compuContent](#page-52-5)

*Class* **CompuMethod**

*Aggregated by* ARPackage.element

*Base ARObject Subclasses* CompuScales

*Base ARObject*, *[CompuConstContent](#page-53-3) Aggregated by* [CompuConst](#page-52-1)[.compuConstContentType](#page-52-4)

*Base ARObject*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Aggregated by* [CompuConst](#page-52-1)[.compuConstContentType](#page-52-4)

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the textual content of a scale.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the fact that the constant value of the computation method can be numerical

<span id="page-53-4"></span>**Table A.13: CompuConstContent**

<span id="page-53-0"></span>vt VerbatimString 0..1 attr This represents a textual constant in the computation

*Note* This abstract meta-class represents the various definition means of a computation method.

<span id="page-53-2"></span>**Table A.14: CompuConstTextContent**

<span id="page-53-1"></span>**Table A.15: CompuContent**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-58-0)*, *Multilanguage*

5

54 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-61-3)*

Note that this is still independent of the technical implementation in data types. It only specifies the

method.

*Subclasses* CompuConstFormulaContent, CompuConstNumericContent, [CompuConstTextContent](#page-53-4)

data types

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-54-3"></span>**Table A.16: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

a2lDisplayText String 0..1 attr The value of this attribute shall be taken for generating

<span id="page-54-0"></span>lowerLimit [Limit](#page-60-3) 0..1 attr This specifies the lower limit of the scale.

[CompuConst](#page-52-1) 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

5

55 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[Compu](#page-52-2) 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

[Compu](#page-52-2) 0..1 aggr This represents the computation from physical values to

**Tags:**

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

one display text (specifically the OutVal) within the equivalent of the enclosing [CompuMethod](#page-53-1) in A2L.

the case that the scale is not reversible per se.

**Tags:** xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

**Tags:** xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **CompuMethod**

*Class* **CompuScale**

*Base ARObject*

<span id="page-54-4"></span>compuInverse Value

compuScale Contents

*Aggregated by* CompuScales.compuScale

desc MultiLanguageOverview Paragraph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

<span id="page-54-1"></span>compuInternal ToPhys

<span id="page-54-2"></span>compuPhysTo Internal

data types

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

4

mask PositiveUnlimitedInteger 0..1 attr In difference to all the other computational methods every

<span id="page-55-7"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-55-6"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-55-0"></span>**Table A.17: CompuScale**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-48-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-50-1)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

<span id="page-55-3"></span>arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

5

56 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

semantics.

declaration.

<span id="page-55-1"></span>[SymbolProps](#page-63-1) \* aggr This aggregation allows for the definition an own

Type.

[CppTemplateArgument](#page-57-4) \* aggr This aggregation allows for the specification of properties

of template arguments

**Stereotypes:** atpVariation

<span id="page-55-5"></span>upperLimit [Limit](#page-60-3) 0..1 attr This specifies the upper limit of a of the scale.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3)*

*Subclasses* [CustomCppImplementationDataType,](#page-57-0) [StdCppImplementationDataType](#page-63-0)

*Class CppImplementationDataType* (abstract)

C++ language binding

<span id="page-55-4"></span>[CppImplementation](#page-56-1) [DataTypeElement](#page-56-1)

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

namespace (ordered)

subElement (ordered)

<span id="page-55-2"></span>template Argument (ordered)

*Class* **CompuScale**

data types

CppImplementationDataType is contributed to the

enclosing CppImplementationDataTypeElement as optional. This means the that, at runtime, the Cpp ImplementationDataTypeElement may or may not have a

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

properties of the enclosing CppImplementationDataType

ImplementationDataTypeElement and determines whether in C++ the CppImplementationDataTypeElement is defined inside or outside of the enclosing Cpp

CppImplementationDataTypeElement in C++ is an embedded type element inside of the enclosing struct (true) or whether the type declaration is defined outside of

valid value and shall therefore be ignored.

validity at the receiving end.

**Stereotypes:** atpSplitable

0..1 aggr This aggregation defines the type of the Cpp

<span id="page-56-7"></span>ImplementationDataType.

**Tags:** atp.Splitkey=swDataDefProps

0..1 ref This reference shall be defined to define a type reference

4

<span id="page-56-0"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.18: CppImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

<span id="page-56-2"></span>isOptional Boolean 0..1 attr This attribute represents the ability to declare the

where it is aggregated. A CppImplementationDataTypeElement is used to represent an element of a

SwDataDefProps 0..1 aggr This aggregation allows for the definition of qualifying

**Table A.19: CppImplementationDataTypeElement**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType *Note* This element qualifies the typeReference of the CppImplementationDataTypeElement to the Cpp

<span id="page-56-5"></span>inplace Boolean 0..1 attr This attribute defines whether the member type of the

<span id="page-56-4"></span>**Table A.20: CppImplementationDataTypeElementQualifier**

57 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

the struct.

0..1 ref This reference defines a type reference.

Element.

*CppImplementationDataTypeContextTarget*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *[Referrable](#page-61-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding.

<span id="page-56-1"></span>(a.k.a. typedef).

*Class CppImplementationDataType* (abstract)

*Class* **CppImplementationDataTypeElement**

structure, defining its type.

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, *[CppImplementationDataType](#page-55-0)*[.subElement](#page-55-4)

<span id="page-56-6"></span>typeReference [CppImplementation](#page-55-0) [DataType](#page-55-0)

swDataDef Props

typeReference [CppImplementation](#page-56-7)

*Base ARObject*

typeReference [CppImplementation](#page-55-0) [DataType](#page-55-0)

<span id="page-56-3"></span>[DataTypeElement](#page-56-7) [Qualifier](#page-56-7)

*Class* **CppImplementationDataTypeElementQualifier**

ImplementationDataType.

*Aggregated by* [CppImplementationDataTypeElement.](#page-56-1)[typeReference](#page-56-3) *Attribute Type Mult. Kind Note*

data types

<span id="page-57-4"></span>clarification regarding the semantics of the enclosing Cpp

referenced templateType is used in the code generation and the type declaration is defined outside of the enclosing CppImplementationDataType (true) or whether the type definition is embedded inside of the enclosing CppImplementationDataType and the shortName is

<span id="page-57-0"></span>template argument required for the language binding.

TemplateArgument.

ignored (false).

0..1 ref This reference identifies the data type of the specific

*Class* **CppTemplateArgument**

*Base ARObject*

<span id="page-57-2"></span>templateType [CppImplementation](#page-55-0) [DataType](#page-55-0)

*Aggregated by* ARPackage.element

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

Type

*Class* **CustomCppImplementationDataType**

implementation.

*Attribute Type Mult. Kind Note* – – – – –

ImplementationDataType.

[AbstractImplementation](#page-48-1)

*Attribute Type Mult. Kind Note*

*Aggregated by* DataTypeMappingSet.dataTypeMap

[DataType](#page-48-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

<span id="page-57-5"></span>allocator [Allocator](#page-48-3) 0..1 ref This reference identifies the applicable allocator. category CategoryString 0..1 attr This attribute shall be used to contribute further

<span id="page-57-3"></span>inplace Boolean 0..1 attr This attribute specifies whether the shortName of the

**Table A.21: CppTemplateArgument**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-48-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-57-1"></span>**Table A.22: CustomCppImplementationDataType**

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-49-0) 0..1 ref This is the corresponding ApplicationDataType

**Table A.23: DataTypeMap**

58 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Type.

0..1 ref This is the corresponding AbstractImplementationData

Name of this CustomCppImplementationDataType defines the Class-Name of the custom

*TypeContextTarget*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3)*

language binding to a custom implementation that is declared in the configured header file. The Short

*AtpType*, *[AutosarDataType](#page-50-1)*, *CollectableElement*, *[CppImplementationDataType](#page-55-0)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

**Tags:** atp.recommendedPackage=CppImplementationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Note* This meta-class has the ability to define properties for template arguments.

*Aggregated by [CppImplementationDataType](#page-55-0)*[.templateArgument](#page-55-2) *Attribute Type Mult. Kind Note* data types

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-61-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-58-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-51-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

5

59 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*Attribute Type Mult. Kind Note*

data types

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-59-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.24: Identifiable**

60 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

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

data types

*Class* **ImplementationDataType**

<span id="page-60-2"></span>C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Primitive* **Limit**

**Tags:**

<span id="page-60-1"></span>xml.xsd.type=string

*Element*, *[Referrable](#page-61-3)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-48-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *[AutosarDataType](#page-50-1)*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:** xml.attribute=true

<span id="page-60-4"></span>symbolProps [SymbolProps](#page-63-1) 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.25: ImplementationDataType**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

**Table A.26: Limit**

61 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

<span id="page-60-0"></span>typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-60-3"></span>Point but has the additional attribute intervalType.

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

<span id="page-61-1"></span>\* aggr This aggregation represents the collection of Persistency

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

[AbstractImplementation](#page-48-1)

PersistencyKeyValue DataTypeMapping

cases for data.

*[Referrable](#page-61-3)*

<span id="page-61-2"></span>Element

[DataType](#page-48-1)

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

*Note* This meta-class provides the ability to implement a [PortInterface](#page-61-0) for supporting persistency use

<span id="page-61-0"></span>**Table A.27: PersistencyKeyValueStorageInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-61-3"></span>**Table A.28: PortInterface**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

62 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, [ServiceInterface,](#page-62-0) *StateManagementPortInterface*,

<span id="page-61-4"></span>[SymbolProps](#page-63-1) \* aggr This represents the SymbolProps used for the definition

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *PersistencyInterface*, *[PortInterface](#page-61-0)*,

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

<span id="page-62-4"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-62-0"></span>**Table A.29: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-61-0)*, *[Referrable](#page-61-3)*

<span id="page-62-1"></span>event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-62-3"></span>field Field \* aggr This represents the collection of fields defined in the

<span id="page-62-2"></span>method [ClientServerOperation](#page-51-0) \* aggr This represents the collection of methods defined in the

5

63 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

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

<span id="page-63-0"></span>**Table A.30: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-48-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-63-1"></span>**Table A.31: StdCppImplementationDataType**

*Aggregated by* [Allocator.](#page-48-3)[namespace,](#page-48-5) [ApApplicationErrorDomain](#page-49-1)[.namespace,](#page-49-7) *AtomicSwComponentType*.symbolProps,

**Table A.32: SymbolProps**

64 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

*[CppImplementationDataType](#page-55-0)*[.namespace,](#page-55-1) [ImplementationDataType](#page-60-2)[.symbolProps,](#page-60-4) *[PortInterface](#page-61-0)*[.](#page-61-4)

*TypeContextTarget*, *[Identifiable](#page-58-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-61-3)*

*AtpType*, *[AutosarDataType](#page-50-1)*, *CollectableElement*, *[CppImplementationDataType](#page-55-0)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

**Tags:** atp.recommendedPackage=CppImplementationDataTypes

language binding to a C++ Standard Library feature.

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-61-3)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This meta-class represents the ability to contribute a part of a namespace.

[namespace,](#page-61-4) SecurityEventDefinition.eventSymbolName

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

trigger Trigger \* aggr This represents the collection of triggers defined in the

*Class* **ServiceInterface**

*Class* **StdCppImplementationDataType**

*Aggregated by* ARPackage.element

*Class* **SymbolProps**

data types

This chapter provides an overview of the history of constraints and specification items. Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-64-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

specification items do not appear as hyperlinks in the document.

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[\[SWS\\_LBAP\\_00003\]](#page-14-2) ARA generator rejection of symbol clashes

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-62-4)

dimension

dimensions

[Allocator](#page-48-3)

[Allocator](#page-48-3)

dimensions

[\[SWS\\_LBAP\\_00002\]](#page-14-1) ARA Language Binding Generator usage of [typeEmitter](#page-56-0)

[\[SWS\\_LBAP\\_00005\]](#page-16-2) Standardized Primitive CppImplementationDataTypes [\[SWS\\_LBAP\\_00006\]](#page-17-2) Primitive CppImplementationDataType fixed width integers [SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=ARRAY with one

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=ARRAY [\[SWS\\_LBAP\\_00010\]](#page-37-3) [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=STRUCTURE

[\[SWS\\_LBAP\\_00013\]](#page-44-2) [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VARIANT [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VARIANT

Tag-Length-Value principle.

dimension, without [Allocator](#page-48-3)

dimension, with [Allocator](#page-48-3)

[\[SWS\\_LBAP\\_00011\]](#page-37-4) Structure element specification typed by [CppImplementationDataType](#page-55-0)

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-55-0) with [category](#page-59-0)=VECTOR size semantics 5

65 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Accessing optional record elements inside a Structure CppImplementationDataType that are serialized with the

[StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=ARRAY with multiple

[StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=STRING without

[StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VECTOR with one

[StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VECTOR with one

[StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=STRING with

<span id="page-64-0"></span>**B Change History**

**lease R21-11**

**Number Heading**

[\[SWS\\_LBAP\\_00008\]](#page-32-2)

[\[SWS\\_LBAP\\_00012\]](#page-39-1)

[\[SWS\\_LBAP\\_00015\]](#page-31-3)

[\[SWS\\_LBAP\\_00016\]](#page-31-4)

[\[SWS\\_LBAP\\_00017\]](#page-34-2)

[\[SWS\\_LBAP\\_00018\]](#page-35-1)

<span id="page-64-2"></span>**B.1.1 Added Specification Items in R21-11**

data types

[StdCppImplementationDataType](#page-63-0) with [category](#page-59-0)=ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-63-0) with [category](#page-59-0)=ASSOCIATIVE\_MAP

4

[category](#page-59-0)=ASSOCIATIVE\_MAP without [Allocator](#page-48-3)

[\[SWS\\_LBAP\\_00026\]](#page-45-2) [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=TYPE\_REFERENCE

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-54-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types

[SWS\_LBAP\_00032] CppImplementationTypes Header Files artifact generation

[SWS\_LBAP\_00034] CppImplementationTypes Header Files directory names [\[SWS\\_LBAP\\_00035\]](#page-30-2) CppImplementationTypes Header Files namespace hierarchy [SWS\_LBAP\_00036] CppImplementationTypes Header Files multiple inclusion guard

> [category](#page-59-0)=ASSOCIATIVE\_MAP with [Allocator](#page-48-3) **Table B.1: Added Specification Items in R21-11**

66 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00033\]](#page-29-4) CppImplementationTypes Header Files file names

[\[SWS\\_LBAP\\_00037\]](#page-7-1) Principle of an ARA Language Binding Generator

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-57-0) of

<span id="page-65-0"></span>**B.1.2 Changed Specification Items in R21-11**

<span id="page-65-1"></span>**B.1.3 Deleted Specification Items in R21-11**

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VECTOR

**Number Heading**

[\[SWS\\_LBAP\\_00023\]](#page-42-2)

[\[SWS\\_LBAP\\_00024\]](#page-43-1)

none

none

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-48-3)

without an [Allocator](#page-48-3)

with an [Allocator](#page-48-3) [SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-57-0) of

[\[SWS\\_LBAP\\_00028\]](#page-41-1) Enumeration Data Type - enumerators

[SWS\_LBAP\_00031] Scale Linear And Texttable Data Type

[\[SWS\\_LBAP\\_00027\]](#page-40-2) Enumeration Data Type

data types

<span id="page-66-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[cppidt\\_ns\\_list\\_lc::symbol\\_alloc::symbol\\_alloc](#page-47-3)Custom

[symbol\\_vector\\_alloc\\_maxsize](#page-36-2)[StdCppImplementationDataType](#page-63-0).

[cppidt\\_ns\\_list\\_lc::symbol\\_vector\\_alloc\\_maxsize::](#page-36-2)

[cppidt\\_ns\\_list\\_lc::symbol\\_custom::symbol\\_custom](#page-46-3)

[category](#page-59-0) ==VECTOR with an [Allocator](#page-48-3) and [arraySize](#page-55-3)

[cppidt\\_ns\\_list\\_lc::symbol\\_array::symbol\\_array](#page-32-4) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ARRAY

[cppidt\\_ns\\_list\\_lc::symbol\\_struct\\_element::](#page-37-7)

[cppidt\\_ns\\_list\\_lc::symbol\\_struct::symbol\\_struct](#page-37-5) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRUCTURE

[cppidt\\_ns\\_list\\_lc::symbol\\_struct\\_opt\\_element::](#page-39-2)

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==TRUE

[cppidt\\_ns\\_list\\_lc::symbol\\_variant::symbol\\_variant](#page-44-3) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VARIANT

[cppidt\\_ns\\_list\\_lc::symbol\\_string::symbol\\_string](#page-31-5)

[cppidt\\_ns\\_list\\_lc::symbol\\_vector::symbol\\_vector](#page-34-3)

[cppidt\\_ns\\_list\\_lc::symbol\\_string\\_alloc::](#page-31-6)

5

67 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[symbol\\_struct\\_element](#page-37-7)[CppImplementationDataTypeElement](#page-56-1).

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING without an

[symbol\\_string\\_alloc](#page-31-6)[StdCppImplementationDataType](#page-63-0). [category](#page-59-0)

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR without an

[CustomCppImplementationDataType](#page-57-0)

[\[SWS\\_LBAP\\_00005\]](#page-16-2) Standardized [Primitive CppImplementationDataTypes](#page-16-3)s

[isOptional](#page-56-2) ==FALSE or undefined

[symbol\\_struct\\_opt\\_element](#page-39-2)

==STRING with an [Allocator](#page-48-3)

[Allocator](#page-48-3)

[Allocator](#page-48-3)

**Table B.2: Added Specification Items in R22-11**

**lease R22-11**

**Number Heading**

**Number Heading**

[\[SWS\\_LBAP\\_00047\]](#page-47-2)

[\[SWS\\_LBAP\\_00048\]](#page-36-1)

[\[SWS\\_LBAP\\_00049\]](#page-46-2)

[\[SWS\\_LBAP\\_00008\]](#page-32-2)

[\[SWS\\_LBAP\\_00010\]](#page-37-3)

[\[SWS\\_LBAP\\_00011\]](#page-37-4)

[\[SWS\\_LBAP\\_00012\]](#page-39-1)

[\[SWS\\_LBAP\\_00013\]](#page-44-2)

[\[SWS\\_LBAP\\_00015\]](#page-31-3)

[\[SWS\\_LBAP\\_00016\]](#page-31-4)

[\[SWS\\_LBAP\\_00017\]](#page-34-2)

<span id="page-66-1"></span>**B.2.1 Added Specification Items in R22-11**

[\[SWS\\_LBAP\\_00039\]](#page-17-3) Encoding of strings with a [baseTypeEncoding](#page-50-2) [\[SWS\\_LBAP\\_00040\]](#page-18-2) Encoding of strings without a [baseTypeEncoding](#page-50-2)

[Allocator](#page-48-3)

<span id="page-66-2"></span>**B.2.2 Changed Specification Items in R22-11**

data types

4

==VECTOR with an [Allocator](#page-48-3)

without an [Allocator](#page-48-3)

[cppidt-ns-list-lc](#page-30-6)

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-62-4)

dimension

dimensions

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-48-3)

[SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-57-0) of

Type

<span id="page-67-0"></span>**B.2.3 Deleted Specification Items in R22-11**

**Number Heading**

[cppidt\\_ns\\_list\\_lc::symbol\\_vector\\_alloc::](#page-35-2)

[cppidt\\_ns\\_list\\_lc::symbol\\_assocmap\\_alloc::](#page-43-4)

[category](#page-59-0) ==ASSOCIATIVE\_MAP with an [Allocator](#page-48-3)

[cppidt\\_ns\\_list\\_lc::symbol\\_enum\\_literal::](#page-41-2)

[cppidt\\_ns\\_list\\_lc::cppidt\\_ns\\_list\\_lc](#page-30-5)

**Table B.3: Changed Specification Items in R22-11**

[SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=ARRAY with one

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-55-0) with [category](#page-59-0)=VECTOR size semantics

[category](#page-59-0)=ASSOCIATIVE\_MAP without [Allocator](#page-48-3)

5

68 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-54-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=ARRAY [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VARIANT

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VECTOR

file name and multiple inclusion guard

[symbol\\_vector\\_alloc](#page-35-2)[StdCppImplementationDataType](#page-63-0). [category](#page-59-0)

[cppidt\\_ns\\_list\\_lc::symbol\\_enum::symbol\\_enum](#page-40-3)Enumeration Data

[ns\\_derived\\_dir\\_path](#page-29-7)[CppImplementationDataType](#page-55-0)s Header Files:

[CppImplementationDataType](#page-55-0)s Header Files namespace hierarchy

[cppidt\\_ns\\_list\\_lc::symbol\\_assocmap::symbol\\_assocmap](#page-42-4) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSOCIATIVE\_MAP

[symbol\\_assocmap\\_alloc](#page-43-4)[StdCppImplementationDataType](#page-63-0).

[cppidt\\_ns\\_list\\_lc::symbol\\_typeref::symbol\\_typeref](#page-45-3) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_REFERENCE

[symbol\\_enum\\_literal](#page-41-2)Enumeration Data Type - enumerators

[ns\\_derived\\_dir\\_path\\_impl\\_type\\_shortname\\_lower.h::](#page-29-7)

**Number Heading**

[\[SWS\\_LBAP\\_00018\]](#page-35-1)

[\[SWS\\_LBAP\\_00023\]](#page-42-2)

[\[SWS\\_LBAP\\_00024\]](#page-43-1)

[\[SWS\\_LBAP\\_00026\]](#page-45-2)

[\[SWS\\_LBAP\\_00027\]](#page-40-2)

[\[SWS\\_LBAP\\_00028\]](#page-41-1)

[\[SWS\\_LBAP\\_00033\]](#page-29-4)

[\[SWS\\_LBAP\\_00035\]](#page-30-2)

data types

4

[SWS\_LBAP\_00032] [CppImplementationTypes Header File](#page-8-9)s artifact generation [SWS\_LBAP\_00034] [CppImplementationTypes Header File](#page-8-9)s directory names

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-57-0) of

[Allocator](#page-48-3) and [arraySize](#page-55-3)

[\[SWS\\_LBAP\\_00049\]](#page-46-2) [CustomCppImplementationDataType](#page-57-0)

[SWS\_LBAP\_00036] [CppImplementationTypes Header File](#page-8-9)s multiple inclusion guard

[category](#page-59-0)=ASSOCIATIVE\_MAP with [Allocator](#page-48-3) **Table B.4: Deleted Specification Items in R22-11**

<span id="page-68-0"></span>**B.3 Change History of this document according to AUTOSAR Re-**

**Table B.5: Added Specification Items in R23-11**

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR with an

**Number Heading**

**lease R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_LBAP\\_00048\]](#page-36-1)

none

<span id="page-68-1"></span>**B.3.1 Added Specification Items in R23-11**

<span id="page-68-2"></span>**B.3.2 Changed Specification Items in R23-11**

<span id="page-68-3"></span>**B.3.3 Deleted Specification Items in R23-11**

[SWS\_LBAP\_00001] ARA generator rejection of unmapped data types

[SWS\_LBAP\_00007] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=ARRAY with one

[SWS\_LBAP\_00019] [StdCppImplementationDataType](#page-63-0) of [category](#page-59-0)=VECTOR with multiple

[SWS\_LBAP\_00020] [CppImplementationDataType](#page-55-0) with [category](#page-59-0)=VECTOR size semantics 5

69 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[SWS\_LBAP\_00009] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=ARRAY [SWS\_LBAP\_00014] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VARIANT

[SWS\_LBAP\_00004] Naming of data types by [shortName](#page-62-4)

dimension

dimensions

data types

4

[category](#page-59-0)=ASSOCIATIVE\_MAP without [Allocator](#page-48-3)

[SWS\_LBAP\_00029] Enumeration Data Type - skip [CompuScale](#page-54-3)s with non-point range [SWS\_LBAP\_00030] ARA generator rejection of incomplete Enumeration Data Types

[SWS\_LBAP\_00036] [CppImplementationTypes Header File](#page-8-9)s multiple inclusion guard

[category](#page-59-0)=ASSOCIATIVE\_MAP with [Allocator](#page-48-3)

**Table B.6: Deleted Specification Items in R23-11**

Invalid header file location of a Custom Allocator

5

70 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[SWS\_LBAP\_00022] [CustomCppImplementationDataType](#page-57-0) of [category](#page-59-0)=VECTOR

[SWS\_LBAP\_00032] [CppImplementationTypes Header File](#page-8-9)s artifact generation [SWS\_LBAP\_00034] [CppImplementationTypes Header File](#page-8-9)s directory names

**Number Heading**

[SWS\_LBAP\_00021] Imposing memory limits with [Allocator](#page-48-3)

[SWS\_LBAP\_00025] [CustomCppImplementationDataType](#page-57-0) of

[SWS\_LBAP\_00031] Scale Linear And Texttable Data Type

[SWS\_LBAP\_00038] [CustomCppImplementationDataType](#page-57-0) of

[SWS\_LBAP\_00044] Header file location of a Custom Allocator

[SWS\_LBAP\_00046] Include declaration for a Custom Allocator

[SWS\_LBAP\_00045] Namespace of a Custom Allocator

[SWS\_LBAP\_00041] Usage of an Allocator

<span id="page-69-0"></span>**B.3.4 Added Constraints in R23-11**

<span id="page-69-1"></span>**B.3.5 Changed Constraints in R23-11**

<span id="page-69-2"></span>**B.3.6 Deleted Constraints in R23-11**

**Number Heading**

[SWS\_LBAP\_- CONSTR\_- 00001]

none

none

[SWS\_LBAP\_00042] Usage of a Default Allocator [SWS\_LBAP\_00043] Usage of a Custom Allocator data types

4

**Table B.7: Deleted Constraints in R23-11**

<span id="page-70-0"></span>**B.4 Change History of this document according to AUTOSAR Re-**

Definition of Header File [{<aaed-dir>}](#page-21-6)/[{<aaed-file-prefix>}](#page-21-7)\_error\_

Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-28-4)Exception::[{](#page-28-4)

Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)ErrorDomain::[{](#page-25-5)

Definition of API type [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)Error

Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)Error

Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)Error

[\[SWS\\_LBAP\\_00062\]](#page-27-4) Definition of API function [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)ErrorDomain::Name

**Table B.8: Added Specification Items in R24-11**

71 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

Unspecified namespace of a Custom Allocator

[\[SWS\\_LBAP\\_00052\]](#page-22-2) Definition of API enum [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-29-6)Errc

[\[SWS\\_LBAP\\_00055\]](#page-24-2) Definition of API function [{<aaed-ns>}](#page-23-9)::MakeErrorCode

[<aaed-sn>}](#page-28-4)Exception

Domain::Exception

Domain::Message

[<aaed-sn>}](#page-25-5)ErrorDomain

Domain::ThrowAsException

[\[SWS\\_LBAP\\_00053\]](#page-23-5) Definition of API variable [{<aaed-ns>}](#page-22-5)::[{<symbol-aae-sn>}](#page-23-7)

[\[SWS\\_LBAP\\_00056\]](#page-28-3) Definition of API class [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-5)Exception

[\[SWS\\_LBAP\\_00058\]](#page-24-3) Definition of API class [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-4)ErrorDomain [\[SWS\\_LBAP\\_00059\]](#page-25-2) Definition of API type [{<aaed-ns>}](#page-22-3)::[{<aaed-sn>}](#page-25-4)ErrorDomain::Errc

[\[SWS\\_LBAP\\_00054\]](#page-23-6) Definition of API function [{<aaed-ns>}](#page-23-9)::Get[{<aaed-sn>}](#page-22-6)ErrorDomain

**Number Heading**

**lease R24-11**

**Number Heading**

[\[SWS\\_LBAP\\_00050\]](#page-21-5)

[\[SWS\\_LBAP\\_00057\]](#page-29-5)

[\[SWS\\_LBAP\\_00060\]](#page-26-4)

[\[SWS\\_LBAP\\_00061\]](#page-26-5)

[\[SWS\\_LBAP\\_00063\]](#page-27-3)

[\[SWS\\_LBAP\\_00064\]](#page-28-2)

<span id="page-70-1"></span>**B.4.1 Added Specification Items in R24-11**

domain.h [\[SWS\\_LBAP\\_00051\]](#page-21-4) Definition of Namespace [{<aaed-ns>}](#page-22-3)

[SWS\_LBAP\_- CONSTR\_- 00002]

data types

<span id="page-71-0"></span>**B.4.2 Changed Specification Items in R24-11**

[\[SWS\\_LBAP\\_00003\]](#page-14-2) ARA generator rejection of symbol clashes

undefined

[Allocator](#page-48-3)

[Allocator](#page-48-3)

[Allocator](#page-48-3)

[Allocator](#page-48-3)

[\[SWS\\_LBAP\\_00028\]](#page-41-1) Enumeration Data Type - enumerators

inclusion guard

[\[SWS\\_LBAP\\_00049\]](#page-46-2) [CustomCppImplementationDataType](#page-57-0)

[\[SWS\\_LBAP\\_00027\]](#page-40-2) Enumeration Data Type

[\[SWS\\_LBAP\\_00047\]](#page-47-2) Custom [Allocator](#page-48-3)

<span id="page-71-1"></span>**B.4.3 Deleted Specification Items in R24-11**

without an [Allocator](#page-48-3)

with an [Allocator](#page-48-3)

[\[SWS\\_LBAP\\_00002\]](#page-14-1) [ARA Language Binding Generator](#page-8-4) usage of [typeEmitter](#page-56-0)

[\[SWS\\_LBAP\\_00005\]](#page-16-2) Standardized [Primitive CppImplementationDataTypes](#page-16-3)s [\[SWS\\_LBAP\\_00006\]](#page-17-2) [Primitive CppImplementationDataType](#page-16-3) fixed width integers

[\[SWS\\_LBAP\\_00012\]](#page-39-1) [CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==TRUE [\[SWS\\_LBAP\\_00013\]](#page-44-2) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VARIANT

[\[SWS\\_LBAP\\_00026\]](#page-45-2) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==TYPE\_REFERENCE

[\[SWS\\_LBAP\\_00035\]](#page-30-2) [CppImplementationDataType](#page-55-0)s Header Files namespace hierarchy

**Table B.9: Changed Specification Items in R24-11**

72 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

[\[SWS\\_LBAP\\_00037\]](#page-7-1) Principle of an [ARA Language Binding Generator](#page-8-4)

[Allocator](#page-48-3) and [arraySize](#page-55-3)

[\[SWS\\_LBAP\\_00039\]](#page-17-3) Encoding of strings with a [baseTypeEncoding](#page-50-2) [\[SWS\\_LBAP\\_00040\]](#page-18-2) Encoding of strings without a [baseTypeEncoding](#page-50-2)

[CppImplementationDataTypeElement](#page-56-1). [isOptional](#page-56-2) ==FALSE or

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING without an

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR without an

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ASSOCIATIVE\_MAP

[CppImplementationDataType](#page-55-0)s Header Files: file name and multiple

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR with an

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRING with an

[StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==VECTOR with an

[\[SWS\\_LBAP\\_00008\]](#page-32-2) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==ARRAY [\[SWS\\_LBAP\\_00010\]](#page-37-3) [StdCppImplementationDataType](#page-63-0). [category](#page-59-0) ==STRUCTURE

**Number Heading**

[\[SWS\\_LBAP\\_00011\]](#page-37-4)

[\[SWS\\_LBAP\\_00015\]](#page-31-3)

[\[SWS\\_LBAP\\_00016\]](#page-31-4)

[\[SWS\\_LBAP\\_00017\]](#page-34-2)

[\[SWS\\_LBAP\\_00018\]](#page-35-1)

[\[SWS\\_LBAP\\_00023\]](#page-42-2)

[\[SWS\\_LBAP\\_00024\]](#page-43-1)

[\[SWS\\_LBAP\\_00033\]](#page-29-4)

[\[SWS\\_LBAP\\_00048\]](#page-36-1)

none

data types

<span id="page-72-0"></span>**B.4.4 Added Constraints in R24-11**

<span id="page-72-1"></span>**B.4.5 Changed Constraints in R24-11**

<span id="page-72-2"></span>**B.4.6 Deleted Constraints in R24-11**

73 of 73 Document ID 994: AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

none

none

none

data types