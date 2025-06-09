• described adapted package structure

• added appendix with all supported stereotypes and tagged values • clarified and simplified modeling of

• redesigned modeling of Generic

• redesigned modeling of Virtual

• described modeling of union datatypes and function pointer

• described modeling of Generic Std\_ReturnType Extension

• described modeling of Development Errors, Runtime Errors, and Transient

• Changed Document Status from

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

Final to published

• described modeling of BSW Module

in BSWUMLModel

bitrange in bitfields

Interfaces

Interfaces

Extensions

datatypes

Faults

1 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Software EA UML Model

**Document Title** Modeling Guidelines of Basic

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 117

Model

• minor corrections / clarifications /

• Modeling of header files has been

• Description of parameter modeling

• Change Requirements for function parameter and structure attributes

Technical Office • Removed obsolete elements.

Administration • Editorial changes

Administration • Finalized for Release 4.1

revised

Administration • Legal disclaimer revised

stereotype

extended

has been reworked • Legal disclaimer revised

• Added description for range

• Document meta information

• Usage of packages clarified

• Legal disclaimer revised

• Small layout adaptations made

• Sequence diagram modeling clarified

• Editorial changes

editorial changes; For details please refer to the ChangeDocumentation

2017-12-08 4.3.1

2016-11-30 4.3.0

2018-04-17 4.4.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration • Initial release

2 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Model

[1 Introduction](#page-6-0) 7

[2 Modeling Guide](#page-9-0) 10

[2.1 Terminology](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Model Structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.3 Common modeling mechanisms](#page-9-3) . . . . . . . . . . . . . . . . . . . . . 10 [2.3.1 Modeling of element names](#page-9-4) . . . . . . . . . . . . . . . . . . . 10 [2.3.2 Modeling of Tagged Values](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [2.4 Modeling of BSW Modules](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1 Modules](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1.1 Packages](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1.2 Components](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1.3 Module Extensions](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [2.4.1.4 Component Diagrams](#page-13-0) . . . . . . . . . . . . . . . . . 14 [2.4.1.5 Type Diagrams](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [2.4.2 Function interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.3 API Functions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.4.3.1 Scheduled Functions](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [2.4.4 API Function Parameters](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [2.4.5 Module Dependencies](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [2.4.5.1 Virtual Interfaces](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [2.4.5.2 Mandatory Interfaces](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [2.4.5.3 Optional Interfaces](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [2.4.5.4 Illustrative Dependencies](#page-21-1) . . . . . . . . . . . . . . . 22 [2.4.6 Generic Interfaces](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.4.7 Callback Notifications](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [2.4.7.1 Callback definition and usage \(non Configurable](#page-24-0)

[Callback\)](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.4.7.2 Configurable Callback definition and usage](#page-25-0) . . . . . 26 [2.4.7.3 Callback Generic Interfaces](#page-27-0) . . . . . . . . . . . . . . 28

4 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[1.1 Artifacts](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.1.1 Header Files](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.1.2 Imported Type Definitions](#page-6-3) . . . . . . . . . . . . . . . . . . . . 7 [1.1.3 Type Definitions](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.1.4 Function Definitions](#page-6-5) . . . . . . . . . . . . . . . . . . . . . . . 7 [1.1.5 Callback Notifications](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.6 Scheduled Functions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.7 Mandatory Interfaces](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.8 Optional Interfaces](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.9 Configurable Interfaces](#page-7-4) . . . . . . . . . . . . . . . . . . . . . 8 [1.1.10 Sequence Diagrams](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.11 Various Diagrams](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.12 Modeling of services](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.13 Error classification](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

Model

[2.4.8 Data Type Definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [2.4.8.1 Simple Types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [2.4.8.2 Enumerations](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [2.4.8.3 Std\\_ReturnType Extensions](#page-31-0) . . . . . . . . . . . . . . 32 [2.4.8.4 Structures](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.4.8.5 Unions](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.4.8.6 Function Pointers](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [2.4.8.7 Bitfields](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.4.8.8 Modeling of variability in data types](#page-36-0) . . . . . . . . . . 37 [2.4.9 References to Data Types](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [2.4.10 Modeling of services](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [2.4.10.1 Modeling of Client Server Interfaces](#page-40-1) . . . . . . . . . 41 [2.4.10.2 Modeling of Mode Switch Interfaces](#page-45-0) . . . . . . . . . 46 [2.4.10.3 Modeling of Sender Receiver Interfaces](#page-47-0) . . . . . . . 48 [2.4.10.4 Modeling of special Types in Service Interfaces](#page-49-0) . . . 50 [2.4.10.5 Modeling of variability of service interfaces](#page-50-0) . . . . . . 51

[2.4.10.6 Modeling of PortAPIOptions and PortDefinedArgu-](#page-53-0)

[2.4.11 Modeling of Error classification](#page-55-0) . . . . . . . . . . . . . . . . . 56 [2.5 Diagrams](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.5.1 Header File Modeling](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [2.5.2 Sequence Diagrams](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . 57 [2.5.3 State Machine Diagrams](#page-56-3) . . . . . . . . . . . . . . . . . . . . 57 [2.6 Support for Life Cycle concept in BSW Model](#page-57-0) . . . . . . . . . . . . . . 58

[A Stereotypes and Tagged Values defined for the BSWUMLModel](#page-59-0) 60

[B History of Specification Items](#page-64-0) 65

[R21-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.1.1 Added Traceables in R21-11](#page-64-2) . . . . . . . . . . . . . . . . . . 65 [B.1.2 Changed Traceables in R21-11](#page-64-3) . . . . . . . . . . . . . . . . . 65 [B.1.3 Deleted Traceables in R21-11](#page-65-0) . . . . . . . . . . . . . . . . . 66

[R22-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.2.1 Added Traceables in R22-11](#page-65-2) . . . . . . . . . . . . . . . . . . 66 [B.2.2 Changed Traceables in R22-11](#page-66-0) . . . . . . . . . . . . . . . . . 67 [B.2.3 Deleted Traceables in R22-11](#page-66-1) . . . . . . . . . . . . . . . . . 67

[B.1 Specification Item History of this Document according to AUTOSAR](#page-64-1)

[B.2 Specification Item History of this Document according to AUTOSAR](#page-65-1)

5 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[mentValues](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54

Model

**References**

<span id="page-5-2"></span>[3] Glossary

<span id="page-5-0"></span>[1] Layered Software Architecture

<span id="page-5-1"></span>[2] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_TR\_Glossary

<span id="page-5-4"></span>[5] Generic Structure Template

<span id="page-5-3"></span>[4] Specification of Standard Types

AUTOSAR\_SWS\_StandardTypes

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-5-5"></span>[6] Standardized M1 Models used for the Definition of AUTOSAR

6 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Model

This modeling guide describes the applied modeling techniques and rules, used to

The information contained in the BSW model is processed by the AUTOSAR Meta Model Tool (MMT) and provides a major input of the several Software Specifications (SWS) defined by AUTOSAR. In order to make the BSW model accessible by the MMT,

The main purpose of the AUTOSAR BSW UML model is keeping the 99+ documents synchronous with respect to file structure, provided and required interfaces, sequence diagrams, state machines etc. Therefore, all the relevant information is kept in the BSW model according to the modeling rules specified in chapter [2,](#page-9-0) Modeling Guide.

The following artifacts are contributed to the SWS documents by the BSW UML model:

Chapter 5.1 of each SWS document contains the BSW module's file structure, in particular its file inclusion structure. Most modules' include file relationships have a similar structure, in fact some parts are actually identically modeled. Therefore, the Header File structure is being modeled using a class diagram, with stereotyped classes repre-

SWS chapter 8.1 contains a tabular list of imported types. This table is automatically

SWS chapter 8.2 contains detailed descriptions of all types defined within a given BSW

SWS chapter 8.3 contains a detailed description for each function provided by the BSW module. The description is presented in form of a table with a specific layout.

7 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

module. For details on the modeling of type definitions refer to section [2.4.8.](#page-28-0)

it is essential that the model observes the rules described in this document.

specify the AUTOSAR Basic Software within a UML model.

senting the source code- and header files; see section [2.5.1.](#page-56-1)

generated from the module dependency as explained in section [2.4.5.](#page-19-0)

<span id="page-6-0"></span>**1 Introduction**

<span id="page-6-1"></span>**1.1 Artifacts**

<span id="page-6-2"></span>**1.1.1 Header Files**

<span id="page-6-3"></span>**1.1.2 Imported Type Definitions**

<span id="page-6-4"></span>**1.1.3 Type Definitions**

<span id="page-6-5"></span>**1.1.4 Function Definitions**

Model

The individual fields of the table are filled from the API function definitions according to

Very similar to the Function Definitions, SWS chapter 8.4 contains the callback definitions the BSW module provides. These are callbacks which will be called by other BSW modules, where the lower layer module is typically the caller. A table for each callback notification will be generated for a module's specified callbacks according to

Scheduled Functions are described in SWS chapter 8.5. The definition of scheduled

SWS chapter 8.6.1 contains a list of "mandatory interfaces" expected by the module. The list is generated from the BSW UML model according to the mandatory dependen-

Similarly, the list of "optional interfaces" contained in SWS chapter 8.6.2 is generated from the BSW UML model according to the optional dependencies as described in

SWS Chapter 8.6.3 contains a BSW module's "Configurable Interfaces". These are interfaces whose called function name can be configured using ECU configuration parameters. In AUTOSAR, these are typically used for issuing callback notifications, i.e. the module owning the configurable interface uses it to notify a (configurable) upper layer module's callback. In other words the module defining a "Configurable Interface" calls an other module that implements these interface definition. A table for each callback notification will be generated for a module's specified callbacks according to

8 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

functions in the BSW UML model is described in section [2.4.3.1.](#page-16-0)

section [2.4.3.](#page-15-0)

section [2.4.7.](#page-23-0)

<span id="page-7-0"></span>**1.1.5 Callback Notifications**

<span id="page-7-1"></span>**1.1.6 Scheduled Functions**

<span id="page-7-2"></span>**1.1.7 Mandatory Interfaces**

<span id="page-7-3"></span>**1.1.8 Optional Interfaces**

<span id="page-7-4"></span>**1.1.9 Configurable Interfaces**

section [2.4.5.3.](#page-21-0)

section [2.4.7.2.](#page-25-0)

cies as described in section [2.4.5.2.](#page-20-0)

Model

In order to visualize the interaction of a BSW module with other modules, SWS Chapter 9 contains UML Sequence Diagrams for the module's typical use cases. In order to keep such Sequence Diagrams consistent between different modules within the AUTOSAR BSW stack, they are also modeled within the BSW UML model. The diagrams are being exported to image files by the mmt tool; they are then being included by the SWS document files. For the detailed modeling guidelines see section [2.5.2](#page-56-2)

The SWS documents of various BSW modules use additional UML diagrams e.g. for either specifying core functionality, or for additionally illustrating dependencies between modules. Some concrete examples are the various state machines used throughout the AUTOSAR BSW stack, for example in the CAN State Manager or in COM manager. Whenever possible, such diagrams should also be modeled in the BSW UML model. This ensures that the sources of the document diagrams will not get lost, and also

BSW Modules belonging to the Service Layer of the AUTOSAR Basic Software Architecture may offer their services in the form of AUTOSAR Service Interfaces. AUTOSAR Service Interfaces are described in terms of the Software Component Template rather than C-language interfaces, and they come in different flavors, e.g. ClientServer-Interface, SenderReceiverInterface, ModeSwitchInterface. Consequently, their properties require a different style of modeling than the standard BSW API functions. Mod-

The SWS chapter "Error classification" (usually located within SWS chapter 7) contains

9 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

facilitates their maintenance and keeping a uniform modeling style.

eling of AUTOSAR services is described in section [2.4.10](#page-40-0)

detailed descriptions of all error codes the module uses for

For details on the modeling of these errors refer to section [2.4.11.](#page-55-0)

<span id="page-8-0"></span>**1.1.10 Sequence Diagrams**

<span id="page-8-1"></span>**1.1.11 Various Diagrams**

<span id="page-8-2"></span>**1.1.12 Modeling of services**

<span id="page-8-3"></span>**1.1.13 Error classification**

• Development Errors

• Runtime Errors

• Transient Faults

Model

This Chapter contains the modeling rules that shall be followed when modeling AUTOSAR BSW artifacts within the BSW UML model. It is important that these rules are used consistently throught the model for the following reasons: The model stays readable, additions and modifications are done in a reproducible way preventing the duplication of elements, and most importantly, the automated artifact generation using

The agreed tool for UML modeling in AUTOSAR is *Enterprise Architect* by Sparx Systems. Accordingly the BSW model is being maintained using Enterprise Architect version 7.5 and above. This guide focusses on modeling techniques rather than tools, therefore this document strives to describe the concepts in terms of UML. Nevertheless, in order to be precise, sometimes terms specific to Enterprise Architect are used.

The root structure of the BSW UML model consists of the following packages:

**ReadMe:** Contains diagrams providing version number, known limitations and dis-

**Interaction Views:** Contains sequence charts for modeling interactions of different modules. Only sequence diagrams shall be placed into this packages. The modules

**SoftwarePackages:** Contains the BSW modules definitions including interfaces and type definitions. Moreover state and header diagrams are modelled here. The modules

**Document Drawings:** Used for additional illustrations of the BSW modules and for

Element names in the BSWUMLModel might be arbitrarily long, ambiguous, and contain various special characters e.g. for expressing different variants of an element.

10 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

the MMT tool depends on nonambiguous modeling conventions.

<span id="page-9-0"></span>**2 Modeling Guide**

<span id="page-9-1"></span>**2.1 Terminology**

<span id="page-9-2"></span>**2.2 Model Structure**

are arranged by stack vertically.

are arranged by layer horizontally.

<span id="page-9-4"></span>**2.3.1 Modeling of element names**

This might cause issues when

state diagrams to be included into SWS documents.

<span id="page-9-3"></span>**2.3 Common modeling mechanisms**

claimer.

Model

• exporting elements to files with the file name containing the element name

elements in Blueprints.

• be unique within its scope[1](#page-10-1)

<span id="page-10-0"></span>**2.3.2 Modeling of Tagged Values**

put into the tagged value note.

BSWUMLModel.

restrict the length even more.

.

• not be too long[2](#page-10-2)

c*()*

processing by tools.

• exporting elements to Blueprint files in ARXML format and cross-referencing to

<span id="page-10-3"></span>**[TR\_BSWMG\_00031] Alternative Anchor Name** dThe optional tagged value aName is used to specify an alternative anchor name for BSWUML elements intended for further

This alternative anchor name shall be used in cases where the element name is not

• start with a letter, followed by only letters, numbers, and underscore characters

Whenever a tagged value in the BSWUML has a long value (more than 255 characters)

To mitigate this problem the following specification was introduced using tagged value

<span id="page-10-4"></span>**[TR\_BSWMG\_00176] Modeling of tagged values as tagged value notes** dAlternatively to setting text into the value of a tagged value the desired text may be

To mark that the desired value text is found in the tagged value note the value of the

<span id="page-10-1"></span><sup>1</sup>The scope is dependent of the UML type of the element. E.g. within a function, all parameters shall have a unique name. The function itself, however, shall have a unique name within the entire

<span id="page-10-2"></span><sup>2</sup>E.g. the maximal shortName length in ARXML is 128 characters - there might be other tools that

11 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

or the value contains line breaks it cannot be entered in Enterprise Architect.

notes that can contain arbitrarily long text with line breaks:

tagged value shall be exactly the term **"@note"**.c*()*

suitable because it is either ambiguous or contains special characters.

Hence, if the alternative anchor name is set it shall

Model

**[TR\_BSWMG\_00001] BSW Module Packages** dFor each basic software module a UML package (the "module package") shall be placed within the package structure

<span id="page-11-4"></span>**[TR\_BSWMG\_00002] Naming of BSW Module Packages** dThe name of the *module package* shall be the 'module abbreviation' as specified in the List of Basic Software

**Figure 2.1: Example of a module package**

<span id="page-11-5"></span>**[TR\_BSWMG\_00003] BSW Module Components** dEach basic software module shall be modeled as an UML component with stereotype module (the "module compo-

12 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

according to the module's role in the Layered Software Architecture[\[1\]](#page-5-0).c*()*

<span id="page-11-0"></span>**2.4 Modeling of BSW Modules**

<span id="page-11-1"></span>**2.4.1 Modules**

Modules[\[2\]](#page-5-1).c*()*

<span id="page-11-3"></span>**2.4.1.2 Components**

nent").c*()*

<span id="page-11-2"></span>**2.4.1.1 Packages**

Model

<span id="page-12-1"></span>**[TR\_BSWMG\_00004] Naming of BSW Module components** dThe name of the *mod-*

**[TR\_BSWMG\_00036] BSW Module ID** dThe tagged value bsw.moduleId shall be

**[TR\_BSWMG\_00005] Location of BSW Module components** dEach *module component* shall be modeled as a top-level element of its containing module package.c

<span id="page-12-4"></span>**[TR\_BSWMG\_00094] SWS Item ID of the Mandatory Interfaces table of the module** dThe tagged value bsw.mandatory.swsItemId is used to specify the SWS Item

<span id="page-12-5"></span>**[TR\_BSWMG\_00095] Up-traces of the Mandatory Interfaces table of the module** dThe tagged value bsw.mandatory.traceRefs is used to specify up-traces to re-

<span id="page-12-6"></span>**[TR\_BSWMG\_00096] SWS Item ID of the Optional Interfaces table of the module** dThe tagged value bsw.optional.swsItemId is used to specify the SWS Item ID

<span id="page-12-7"></span>**[TR\_BSWMG\_00097] Up-traces of the Optional Interfaces table of the module** dThe tagged value bsw.optional.traceRefs is used to specify up-traces to re-

<span id="page-12-2"></span>**[TR\_BSWMG\_00098] SWS Item ID of the Imported Types table of the module** dThe tagged value bsw.importedTypes.swsItemId is used to specify the SWS Item ID

<span id="page-12-3"></span>**[TR\_BSWMG\_00099] Up-traces of the Imported Types table of the module** dThe tagged value bsw.importedTypes.traceRefs is used to specify up-traces to re-

Module extensions serve to provide additional interfaces for specific modules (e.g. *TtCan* is a module extension to *Can*). They are particular in the way that on the one hand they are needed to provide the same module ID to the outside world as they are an optional part of the same module. On the other hand, they are decribed in a separate document (e.g. *SWS\_TTCANDriver* and *SWS\_CANDriver*) and therefore are best modeled in a separate module to make clear during the development of the AUTOSAR

It follows from the sections before (in particular [\[TR\\_BSWMG\\_00002\]](#page-11-4) and [\[TR\\_BSWMG\\_00004\]](#page-12-1)) that BSW modules shall be modeled as a component named

13 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

set to the module ID as specified in the List of Basic Software Modules[\[2\]](#page-5-1).c*()*

quirements. Multiple requirement IDs have to be separated by a comma.c*()*

quirements. Multiple requirement IDs have to be separated by a comma.c*()*

quirements. Multiple requirement IDs have to be separated by a comma.c*()*

*ule component* shall be the 'module abbreviation'[\[2\]](#page-5-1).c*()*

*()*

ID of a API function.c*()*

of a API function.c*()*

of a API function.c*()*

<span id="page-12-0"></span>**2.4.1.3 Module Extensions**

equally to its parent package.

Standard: which part belongs to which document.

Model

This rule cannot be applied here if the module and its extension shall be kept distinguishable. Clearly, the component of a module extension needs to be named as the module to ensure that e.g. it is correctly in UML diagrams that are exported and visible to the outside world. Hence, the only place to distinguish the extension from the

<span id="page-13-3"></span>**[TR\_BSWMG\_00183] BSW Module Extensions** dA BSW Module Extension shall be modelled as BSW Module with the same name as the extended module. The module package shall be named as the abbreviation of the BSW Module Extension according to [\[TR\\_BSWMG\\_00002\]](#page-11-4). In particular, [\[TR\\_BSWMG\\_00004\]](#page-12-1) does not apply to this

<span id="page-13-2"></span>**[TR\_BSWMG\_00184] Explicit modeling of BSW Module Extensions** dTo make explicit that a component is a BSW Module Extension it shall be tagged with the tagged value bsw.extendsModule. The value of this tagged value shall be the name of

component module Can with tagged value bsw.extendsModule=Can

**[TR\_BSWMG\_00006] Component Diagrams** dThe module package shall contain a

**[TR\_BSWMG\_00007] Naming of Component Diagrams** dThe name of the component diagram shall be identical to the name of the *module component* (module abbre-

**[TR\_BSWMG\_00008] Content of Component Diagrams** dThe component diagram contains the module component as well as all of the module's interface relationships.c

**[TR\_BSWMG\_00009] Type Diagrams** dIf a BSW module defines data types, its module package shall contain a "types diagram" (Enterprise Architect: UML Class Dia-

**[TR\_BSWMG\_00010] Naming of Types Diagrams** dThe name of the types diagram shall be the name of the *module component* followed by a space character followed by

14 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

"component diagram" (Enterprise Architect: UML Component Diagram).c*()*

module is the package name. The following shall be modelled:

To conclude the example, the modelling of *TtCan* is

component module Can

<span id="page-13-0"></span>**2.4.1.4 Component Diagrams**

<span id="page-13-1"></span>**2.4.1.5 Type Diagrams**

Types, e.g. FrTp Types.c*()*

case.c*()*

extended module.c*()*

package Can

package TtCan

viation).c*()*

gram).c*()*

*()*

Model

**[TR\_BSWMG\_00011] Content of Types Diagrams** dThe *types diagram* shall contain

An AUTOSAR BSW modules provides services to other BSW modules in the form of Csyntax functions. These functions are also the underlying implementation of AUTOSAR

This section explains how each such function is modeled in the form of an UML operation. Each operation is placed in an UML interface owned by the BSW module realizing

<span id="page-14-1"></span>**[TR\_BSWMG\_00012] Function interfaces** dFor each function to be provided by a BSW module, an UML interface (the "function interface") shall be created in its module

**[TR\_BSWMG\_00013] Naming of function interfaces** dThe *function interface* shall have the same name as the actual function (depends on TR\_BSWMG\_00017,

**Figure 2.2: Naming example of a function interface**

**[TR\_BSWMG\_00014] API functions in component diagrams** dAPI functions shall

Note: The easiest way to achieve this is to drag the new Interface directly into the

<span id="page-14-2"></span>**[TR\_BSWMG\_00015] Realization relationships** dThe BSW module providing the service shall have a directed "Realization" association to the interface. The association

Note: To differ associations from explanatory diagrams from generation relevant associations the stereotype realize has to be added to each generation relevant

15 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

all types defined by the BSW module.c*()*

Services accessed by Software Components over the RTE.

the service. This UML interface is hereinafter called Function interface.

package. The stereotype of the interface shall be interface.c*()*

be visible in the providing BSW module's component diagram.c*()*

providing module's component diagram when creating the interface.

<span id="page-14-0"></span>**2.4.2 Function interfaces**

TR\_BSWMG\_00030).c*()*

shall be stereotyped realize.c*()*

realize association.

Model

**Figure 2.3: Realization example of an interface**

<span id="page-15-3"></span>**[TR\_BSWMG\_00016] API Functions** dThe function itself shall be modeled as an UML operation (the "operation") having one of the following stereotypes: function,

<span id="page-15-1"></span>**[TR\_BSWMG\_00017] Naming of API Functions** dThe name of the *operation* shall be

<span id="page-15-2"></span>**[TR\_BSWMG\_00030] Name prefixes of API Functions** dThe name of the *operation* shall be prefixed with the name of the realizing module (module abbreviation) followed by an underscore, i.e.: "<Ma>\_<operation\_name>" (*Ma = Module Abbreviation*)c*()*

**[TR\_BSWMG\_00018] Model Location of API Functions** dThe operation shall be

**[TR\_BSWMG\_00019] API Function documentation** dEach API function shall provide

**[TR\_BSWMG\_00034] "Return Type" field in API Functions** dThe operation's "Return Type" field shall be left empty. See [\[TR\\_BSWMG\\_00023\]](#page-17-0) for modeling return

<span id="page-15-5"></span>**[TR\_BSWMG\_00024] Service ID of an API Function** dThe tagged value ServiceID shall contain a service identifier (the 'Service ID') which shall be unique within the BSW module. The parameter is specified in hexadecimal notation using lowercase

<span id="page-15-4"></span>**[TR\_BSWMG\_00025] Reentrancy value of an API Function** dThe tagged value Reentrant shall determine whether the function needs to be implemented as reentrant or not. Allowed values are "Reentrant", "Non Reentrant", "Conditionally Reentrant". Reentrancy conditions shall not be in the scope of the BSW UML model; instead, they shall be moved into individual SWS items (i.e.: "Non Reentrant for the

16 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Note: EA provides a text-field called "Notes" to take the operation's description.

characters and shall be padded to two hexadecimal digits, e.g. 0x0dc*()*

scheduled\_function, callout, callback.c*()*

placed into its corresponding provider's realized interface.c*()*

<span id="page-15-0"></span>**2.4.3 API Functions**

the API function name.c*()*

a short description.c*()*

parameters.c*()*

same device.")c*()*

Model

<span id="page-16-2"></span>**[TR\_BSWMG\_00026] Synchronicity value of an API Function** dThe tagged value Synchronous shall be set either to "Synchronous" or "Asynchronous". Some modules

<span id="page-16-8"></span>**[TR\_BSWMG\_00906] Comment on synchronicity of an API Function** dThe tagged value Synchronous.comment may be set to give additional information to the syn-

<span id="page-16-6"></span>**[TR\_BSWMG\_00150] SWS Item ID of an API Function** dThe tagged value

<span id="page-16-7"></span>**[TR\_BSWMG\_00151] Up-traces of an API Function** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements. Multiple requirement

<span id="page-16-5"></span>**[TR\_BSWMG\_00140] Header File Reference of an API Function** dThe tagged value bsw.headerFile is used to specify the header file where the API function is pro-

**Figure 2.4: TaggedValues example of a API function**

<span id="page-16-4"></span>**[TR\_BSWMG\_00037] Stereotype for Scheduled Functions** dScheduled Functions shall be modeled by setting the operation's stereotype to

Note: The Schedule attribute of a Scheduled Function is not used in any artifact any

<span id="page-16-3"></span>**[TR\_BSWMG\_00020] API Function Parameters** dThe function parameters shall have

17 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

mandatory entries for "Name", "Type", "Direction" and "Notes".c*()*

bsw.swsItemId is used to specify the SWS Item ID of a API function.c*()*

chronicity (see [\[TR\\_BSWMG\\_00026\]](#page-16-2)) of the API function.c*()*

may specify additional clauses.c*()*

IDs have to be separated by a comma.c*()*

<span id="page-16-0"></span>**2.4.3.1 Scheduled Functions**

scheduled\_function.c*()*

<span id="page-16-1"></span>**2.4.4 API Function Parameters**

vided.c*()*

more.

Model

<span id="page-17-1"></span>**[TR\_BSWMG\_00032] API Function Parameter types** dThe parameter "Type" shall be

<span id="page-17-2"></span>**[TR\_BSWMG\_00033] C-Style Pointers as API Function Parameters** dParameters may be modeled as C-Style pointers by appending \* to the parameter type, e.g.

**[TR\_BSWMG\_00027] Mandatory pointers for API Function Output Parameters** dParameters must be modeled as pointers if their "Direction" attribute is set to out or

**[TR\_BSWMG\_00035] Mandatory constant types for pointers of API Function Input Parameters** dPointer-type parameters of direction type "in", i.e. parameters that represent read-only structures or arrays, may prepend the parameter type with the const keyword. This enforces that the data pointed to by the parameter is read-only and will not be altered by the function. Example: const FrIf\_ConfigType\*c*()*

<span id="page-17-3"></span>**[TR\_BSWMG\_00021] API Function Parameter Direction** dThe parameter's direction

**[TR\_BSWMG\_00022] API Function Parameter Description** dEach parameter shall

<span id="page-17-0"></span>**[TR\_BSWMG\_00023] API Function Return Parameter** dIf the function's return type is not equal to void, the return value shall be modeled like an operation parameter with the following exceptions: It shall be the first parameter in the list. Additionally, it shall be the only parameter to have its "Direction" set to "return". The notes field shall

**Figure 2.5: Parameter example of a API function**

18 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

type attribute shall be set to one of the values in, out, inout, return.c*()*

Note: EA provides a textfield called 'Notes' to take the parameters description.

one of the existing types defined in the BSW model.c*()*

provide a short description about its purpose.c*()*

concisely describe the possible return values.c*()*

PduInfoType\*c*()*

inout.c*()*

Model

<span id="page-18-2"></span>**[TR\_BSWMG\_00129] Optional Parameters of API Functions** dThe existence of a parameter may depend on the module configuration. In this case, the parameter shall

<span id="page-18-0"></span>**[TR\_BSWMG\_00130] Multiplicity of API Function Parameters** dA parameter with a given type may occur several times, where the multiplicity is specified by configuration.

Hint: Don't use the multiplicity button in the parameter edit mask to configure the mul-

<span id="page-18-1"></span>**[TR\_BSWMG\_00131] Mutual Exclusive Variants of API Function Parameters** dA parameter may appear in different variants within the same position of the function signature, where one specific variant will be selected by configuration. In this case, the parameter shall be modeled several times in all its possible variants and each variant

Example: The parameter "buffer" of the Xfrm function "<Mip>\_<transformerId>" can be configured either as "inout" or "out". It therefore shall be modeled two times, one time with Direction "inout" and the second time with Direction "out". Since Enterprise Architect requires parameter names to be unique, the first parameter variant may be

Hint: All variants of a mutual exclusive parameter shall have the same name; the name

**Figure 2.6: Mutual Exclusive Parameter example of a API function**

19 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

In this case, the parameter shall have the stereotype multiple.c*()*

of the parameter shall have the stereotype mutualexcl.c*()*

without the curly brackets (including the text) have to be the same.

named "buffer{inout}" and the second one "buffer{out}".

have the stereotype optional.c*()*

tiplicity.

Model

In general AUTOSAR BSW modules require functions from the APIs of other BSW modules in order to fulfill their own functionality. The general modeling pattern of dependencies between one BSW module and another uses so called *function interfaces*: Due to the fact that dependencies between APIs have to be expressed on a single API level of detail, each API function requires a representation on module level. For this

In order to further enhance the expressiveness of the BSW module in UML diagrams, the concept of *function interfaces* is extended by *virtual interfaces*. *Virtual interfaces* are derived from *function interfaces* to merge a certain set of API functions. Recursive structures of *virtual interfaces* are also allowed, so a *virtual interface* is allowed to be derived from other *virtual interfaces*. This concept basically allows to reduce the number of visible module dependencies in diagrams, by e.g. providing a single *virtual*

**[TR\_BSWMG\_00028] Virtual Interfaces** dA *virtual interface* shall be modeled as an

**[TR\_BSWMG\_00041] Virtual Interface Contents** dA *virtual interface* shall inherit its

<span id="page-19-2"></span>**[TR\_BSWMG\_00182] Illustrating purpose of Virtual Interfaces** d*Virtual interfaces* have illustrating purpose only and shall be ignored during the functional processing of

20 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

*interface* per providing module, collecting all functions required by this module.

interface with the stereotype interface (just like a normal interface).c*()*

purpose, the *function interfaces* have been introduced (see [2.4.2\)](#page-14-0).

functions from the realizer's function interfaces.c*()*

<span id="page-19-0"></span>**2.4.5 Module Dependencies**

<span id="page-19-1"></span>**2.4.5.1 Virtual Interfaces**

the model.c*()*

Model

**Figure 2.7: Virtual interfaces example for displaying optional interfaces**

<span id="page-20-1"></span>**[TR\_BSWMG\_00043] Stereotype for Mandatory Dependencies on Interfaces** dThe user module shall have dependencies with stereotype mandatory to all its

**[TR\_BSWMG\_00044] Mandatory Dependencies** dAll *mandatory* dependencies held by a user module onto a provider module shall be modeled as exactly one virtual inter-

**[TR\_BSWMG\_00045] Naming of Mandatory Usage Collections** dThe virtual inter-

21 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

face shall have the name <user\_module>\_<provider\_module>\_Mandatory.c*()*

<span id="page-20-0"></span>**2.4.5.2 Mandatory Interfaces**

mandatory interfaces.c*()*

face.c*()*

Model

<span id="page-21-6"></span>**[TR\_BSWMG\_00046] Stereotypes for Optional Dependencies on Interfaces** dThe user module shall have dependencies with stereotype optional to all its optional

**[TR\_BSWMG\_00047] Optional Dependencies** dAll *optional* dependencies held by a user module onto a provider module shall be modeled as exactly one virtual interface.c

**[TR\_BSWMG\_00048] Naming of Optional Usage Collections** dThe virtual interface

<span id="page-21-7"></span>**[TR\_BSWMG\_00921] Illustrating a module's usage of an interface** dIf a module has a usage dependency to an interface, which has only illustrative purpose for diagrams, the dependency shall be modeled with the stereotype use. This dependency shall

In some occasions the AUTOSAR BSW stack defines a number of interfaces which have basically the same function signature but slightly differ with regards to a modulespecific naming. In these cases, redundant definitions of interfaces shall be prevented by usage of only one interface definition, called a "Generic Interface". To define a specific realization and/or usage of such a "Generic Interface", a "Derived Generic Interface" shall be used. A "Derived Generic Interface" inherits from the generic interface definition and sets the module specific properties, such as name, specitem-ID,

The following modeling pattern shall be used for defining "Generic Interfaces" and "De-

<span id="page-21-5"></span>**[TR\_BSWMG\_00061] Generic Interface Definition** dThe function definition shall be placed into an UML interface having the stereotype generic\_interface.c*()*

<span id="page-21-8"></span>**[TR\_BSWMG\_00132] Generic Interface is abstract** dThis "generic interface" definition shall be considered abstract and not directly be referenced by any module.c*()*

<span id="page-21-4"></span>**[TR\_BSWMG\_00133] Generic Interface Function Definition** dA generic interface definition shall contain exactly one operation with stereotype

<span id="page-21-3"></span>**[TR\_BSWMG\_00177] Generic Interface model location** dThe generic interface definition shall be located within the package "GenericInterfaces" within the package path

22 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

shall have the name <user\_module>\_<provider\_module>\_Optional.c*()*

be ignored during the functional processing of the model.c*()*

<span id="page-21-0"></span>**2.4.5.3 Optional Interfaces**

<span id="page-21-1"></span>**2.4.5.4 Illustrative Dependencies**

<span id="page-21-2"></span>**2.4.6 Generic Interfaces**

and headerfile.

rived Generic Interfaces":

function\_blueprint.c*()*

"SoftwarePackages/GenericElements".c*()*

interfaces.c*()*

*()*

Model

<span id="page-22-1"></span>**[TR\_BSWMG\_00134] Derived Generic Interface** dIn order to assign a derived generic interface to a generic interface definition, an interface stereotyped derived\_generic\_interface with a generalization association shall be mod-

<span id="page-22-6"></span>**[TR\_BSWMG\_00156] Derived Generic Interface contains no function** dA derived

<span id="page-22-0"></span>**[TR\_BSWMG\_00062] Derived Generic Interface Name** dIn order to assign a concrete name to a function defined within a generic interface, the derived generic interface shall

<span id="page-22-2"></span>**[TR\_BSWMG\_00178] Override the Derived Generic Interface Name** dIf a module uses a derived generic interface that is realized by another module, but requires a name different from the derived generic interface, another interface stereotyped derived\_generic\_interface with a generalization association shall be modeled (targeting the derived generic interface definition). This new interface shall override the name as in [\[TR\\_BSWMG\\_00062\]](#page-22-0) and shall be referenced by the module.c

<span id="page-22-3"></span>**[TR\_BSWMG\_00179] Override Generic Interface Properties** dProperties of the generic interface that are modeled as tagged values may be overridden on a derived generic interface by applying those tagged values to the derived generic interface with

<span id="page-22-4"></span>**[TR\_BSWMG\_00180] Override Derived Generic Interface Properties** dProperties of the derived generic interface that are modeled as tagged values may be overridden on an interface with generalization association to the interface by applying those tagged

<span id="page-22-5"></span>**[TR\_BSWMG\_00181] Re-use existing interfaces as much as possible** dOnly when no derived generic interface with desired name and properties is already present in the

23 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

eled (targeting the generic interface definition).c*()*

values to the second interface with new values.c*()*

model, a new derived generic interface shall be created.c*()*

be named with the desired name.c*()*

*()*

new values.c*()*

generic interface shall not contain a function definition.c*()*

Model

«optional»

«mandatory»

«generic\_interface» **Transmit**

«derived\_generic\_interface»

**CanTp\_Transmit**

«realize»

**Figure 2.8: Generic Interface/Derived Generic Interface example**

In AUTOSAR, a "callback" is defined as functionality in an upper-layer BSW module that is called by a lower-layer module in order to provide notification as required[\[3\]](#page-5-2).

24 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

«derived\_generic\_interface» **<Provider:LoTp>\_Transmit**

+ Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*): void

«optional»

«function\_blueprint»

«module» **PduR**

«module» **CanTp**

«module» **CanIf**

<span id="page-23-0"></span>**2.4.7 Callback Notifications**

«derived\_generic\_interface» **PduR\_<User:Up>Transmit**

«realize»

«realize»

Model

AUTOSAR CP R22-11

«derived\_generic\_interface»

**CanIf\_Transmit**

«derived\_generic\_interface» **<Provider:Lo>\_Transmit**

**Figure 2.9: Difference between a callback and a regular function call**

<span id="page-24-3"></span>**[TR\_BSWMG\_00157] Callback definition** dCallback definitions shall be modeled as

**[TR\_BSWMG\_00158] Callback interface** dFor each callback to be called by a BSW module, an UML interface (the "function interface") shall be created in its module pack-

**[TR\_BSWMG\_00159] Naming of callback interfaces** dThe *callback interface* shall have the same name as the actual function (depends on [\[TR\\_BSWMG\\_00017\]](#page-15-1),

<span id="page-24-1"></span>**[TR\_BSWMG\_00161] Callback function definition** dThe *callback interface* shall con-

The modeling of the function from [\[TR\\_BSWMG\\_00161\]](#page-24-1) is described in chapter [2.4.3.](#page-15-0)

<span id="page-24-2"></span>**[TR\_BSWMG\_00162] Callback function usage/call** dFor all callbacks a lower module can call, a dependency of stereotype mandatory or optional (target

**[TR\_BSWMG\_00163] Callback function realization/implementation** dFor all callbacks a upper module implements, a realization of stereotype realize (target

25 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

For details to [\[TR\\_BSWMG\\_00162\]](#page-24-2) see also chapter [2.4.5.2](#page-20-0) and [2.4.5.3.](#page-21-0)

<span id="page-24-0"></span>**2.4.7.1 Callback definition and usage (non Configurable Callback)**

UML operations and shall use the stereotype callback.c*()*

age. The stereotype of the interface shall be interface.c*()*

tain one function with stereotype callback.c*()*

callback interfaces) shall be modeled.c*()*

callback interfaces) shall be modeled.c*()*

[\[TR\\_BSWMG\\_00030\]](#page-15-2)).c*()*

Model

**[TR\_BSWMG\_00164] Callback function realization/implementation** dEach callback interface shall be referenced by exactly ONE dependency of stereotype mandatory or optional or configurable (There is only one caller,

**Figure 2.10: Example of a Callback definition and usage**

Lower-layer modules are caller of callbacks. Often, these modules can configure which actual instance of a callback definition will be called, i.e. which upper layer will be called in the callback situation. In the SWS the configurability of a callback is described in two parts: An API table for the configurable callback function including details like the callback signature and arguments, and the actual ECU configuration parameters

26 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<span id="page-25-0"></span>**2.4.7.2 Configurable Callback definition and usage**

described in chapter 10.

but multiple implementation can exit and will be assigned by configuration).c*()*

Model

**Figure 2.11: Configurable Callback: The lower module have to be configured which im-**

<span id="page-26-0"></span>**[TR\_BSWMG\_00059] Configurable Dependency for Callback definitions** dA lowerlayer module shall have dependencies with stereotype configurable to each of

**[TR\_BSWMG\_00060] Target of a Configurable Dependency is a Generic Definition** dA lower-layer module shall have a generic callback definition as target of the

The naming of callback functions currently differs between BSW modules, and in particular between BSW stacks. Therefore, no definitive rules for naming patterns of callbacks can be stated here. However, as a guideline for adding new callback functions,

(1) Module abbreviation, followed by an underscore, followed by the callback function

(2) The literal string "User", followed by an underscore, followed by the callback function name. Additionally, the whole function name is put in angular brackets "<>" in order to

<span id="page-26-1"></span>**[TR\_BSWMG\_00904] Overriding the entryKind of a Configurable Callback** dConfigurable Callbacks are by default exported as BswModuleEntry with entryKind = "abstract". This value may be overriden by adding the tagged value bsw.entryKind at the configurable dependency from module to interface with the value "con-

27 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

emphasize that this is just a placeholder for the real, configurable name.

**plementation of an upper module will be called.**

either one of the following patterns should be followed:

its configurable callback definitions.c*()*

configurable dependency.c*()*

name.

crete".c*()*

Model

Similar to the definition of Generic Interfaces, it is possible to define Generic Interfaces for Callbacks. The purpose of a Callback Generic Interface is to serve as a one-time definition of a callback. The callback may then be referenced in different contexts, using different names in the contexts of different modules, and also varying in attributes like

**[TR\_BSWMG\_00049] Callback Generic Interface Definitions** dCallback definitions shall be modeled as UML operations and shall use the stereotype callback and

<span id="page-27-2"></span>**[TR\_BSWMG\_00050] Callback Generic Interface Name** dThe Callback definition

**[TR\_BSWMG\_00051] Callback Blueprint Interface placement** dEach callback blueprint definition shall be placed inside an UML interface having the same name

Note that [\[TR\\_BSWMG\\_00177\]](#page-21-3) also applies for Callback Generic Interfaces when de-

<span id="page-27-1"></span>**[TR\_BSWMG\_00903] Overriding the calltype of a Configurable Generic Interface** dThe calltype of a Generic Interface for a specific user module may be overridden to "callout" by adding the tagged value bsw.calltype at the configurable

28 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

dependency from module to derived generic interface with the value "callout".c*()*

as the contained operation with stereotype generic\_interface.c*()*

<span id="page-27-0"></span>**2.4.7.3 Callback Generic Interfaces**

function\_blueprint.c*()*

name shall be set as in [\[TR\\_BSWMG\\_00062\]](#page-22-0).c*()*

termining the package that shall contain the interfaces.

Service ID.

Model

«derived\_generic\_interface» **CanNm\_RxIndication**

«optional»

«derived\_generic\_interface» **<User\_RxIndication>**

«generic\_interface» **RxIndication**

**CanTp\_RxIndication**

«optional»

«derived\_generic\_interface» **PduR\_CanIfRxIndication**

«configurable»

**Figure 2.12: Generic Interface/Derived Generic Interface callback example**

Datatypes in the BSWUMLModel are modelled as an UML Class with a specific stereo-

<span id="page-28-1"></span>**[TR\_BSWMG\_00152] SWS Item ID of a Datatype** dThe tagged value

29 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

«function\_blueprint, callback»

+ RxIndication(PduIdType, const PduInfoType\*)

«derived\_generic\_interface» **PduR\_<User:Lo>RxIndication**

**CanTp** «derived\_generic\_interface»

«derived\_generic\_interface» **PduR\_CanNmRxIndication**

«optional»

«optional»

«realize»

«realize»

«realize»

«module» **CanIf**

<span id="page-28-0"></span>**2.4.8 Data Type Definitions**

type are described in the sections below.

Common modelling patterns for all datatypes are the following:

bsw.swsItemId is used to specify the SWS Item ID of a datatype.c*()*

«module»

«module» **CanNm**

«module» **PduR**

Model

<span id="page-29-4"></span>**[TR\_BSWMG\_00153] Up-traces of a Datatype** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements of a datatype. Multiple requirement IDs

<span id="page-29-3"></span>**[TR\_BSWMG\_00141] Header File Reference of a Datatype** dThe tagged value bsw.headerFile is used to specify the header file where the type is provided.c*()*

<span id="page-29-1"></span>**[TR\_BSWMG\_00066] Simple Type Definition** dEach simple type definition, i.e. a type definition which is directly derived from another type or which defines a basic type like

**[TR\_BSWMG\_00067] Simple Types: Base Types vs. Derived Types** dA simple type definition shall either define a base type or be derived from another data type

**[TR\_BSWMG\_00068] Simple Types: Base Types are not derived** dA base type shall

**[TR\_BSWMG\_00069] Simple Types: Variability of Derived Types** dNormally, a derived type shall be derived from exactly only one other data type. However, if the type depends on platform or is configuration specific, it may be derived from more than one

<span id="page-29-2"></span>**[TR\_BSWMG\_00071] Range of Simple Types** dIf a simple type has a restricted set of ranges, an attribute with stereotype range has to be created for each such range. The name of the attribute specifies the range label and the notes field describes the

**Figure 2.13: Simple type example**

The following tagged values may be used to tailor the export of a datatype for the Blueprints (in ARXML format). They have no effect on the representation of the

<span id="page-29-5"></span>**[TR\_BSWMG\_00913] Tailoring the export of a Datatype** dIf a datatype shall not be exported to the Blueprints the tagged value xml.ignore shall be added – with an arbitrary value. This holds for all Datypes and is not restricted to Simple Types (see

30 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

'int' shall be modeled as an UML Class with stereotype type.c*()*

Hint: "Name" is the name of the editing field in the EA edit mask.

have to be separated by a comma.c*()*

not derive from another data type.c*()*

range.c*()* Example: Name: "0..2^16-1"

datatypes in AUTOSAR SWS documents.

[\[TR\\_BSWMG\\_00066\]](#page-29-1)).c*()*

<span id="page-29-0"></span>**2.4.8.1 Simple Types**

definition.c*()*

type.c*()*

Model

<span id="page-30-7"></span>**[TR\_BSWMG\_00914] Tailoring the category of a Simple Type** dTo override the calculated category of a simple type in the Blueprints the tagged value xml.category

<span id="page-30-1"></span>**[TR\_BSWMG\_00915] Tailoring the export of a SwBaseType for a Simple Type** dTo control the export of a simple type as SwBaseType in the Blueprints the tagged value

**yes** export the datatype as ImplementationDataType and additionally as SwBaseType

<span id="page-30-3"></span>**[TR\_BSWMG\_00909] Tailoring the baseType category of a Simple Type** dTo set the category of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeCategory shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to

<span id="page-30-4"></span>**[TR\_BSWMG\_00910] Tailoring the baseTypeEncoding of a Simple Type** dTo set the baseTypeEncoding of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeEncoding shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to

<span id="page-30-5"></span>**[TR\_BSWMG\_00911] Tailoring the baseType nativeDeclaration of a Simple Type** dTo set the nativeDeclaration of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeNativeDeclaration shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported

<span id="page-30-6"></span>**[TR\_BSWMG\_00912] Tailoring the baseTypeSize of a Simple Type** dTo set the baseTypeSize of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeSize shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to [\[TR\\_BSWMG\\_00915\]](#page-30-1).c

<span id="page-30-2"></span>**[TR\_BSWMG\_00072] Enumeration Definition** dEach type definition representing an enumeration shall be modeled as UML Class with stereotype enumeration. It

31 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**no** export the datatype as ImplementationDataType only (this is the default case)

with the ImplementationDataType referencing the SwBaseType

shall be added with the desired category as value.c*()*

**exclusively** export the datatype as SwBaseType only.

c*()*

*()*

[\[TR\\_BSWMG\\_00915\]](#page-30-1).c*()*

[\[TR\\_BSWMG\\_00915\]](#page-30-1).c*()*

<span id="page-30-0"></span>**2.4.8.2 Enumerations**

according to [\[TR\\_BSWMG\\_00915\]](#page-30-1).c*()*

shall be placed inside the interface specifying it.c*()*

xml.generateBaseType shall be added with one of these values:

Model

**[TR\_BSWMG\_00073] Enumeration Literal Definition** dAll possible literals of the enumeration shall be modeled as attributes of this class. The order of the attributes from

**[TR\_BSWMG\_00074] Enumeration Literal Details** dThe following shall be respected

**[TR\_BSWMG\_00075] Enumeration Literal Value** dLiterals may have a specified

**Figure 2.14: Enumeration example**

AUTOSAR defines a standard API return type that is being used throughout the BSW stack. It is also the only return type that can be used in ClientServer type Service

"Std\_ReturnType" is being defined in the SWS Standard Types [\[4\]](#page-5-3) ([SRS\_BSW\_- 00377]). Additionally, two standard values E\_OK and E\_NOT\_OK are defined which

If these two return values are not sufficient, a BSW module is allowed to define additional return values to be used with Std\_ReturnType. Such user defined values shall

<span id="page-31-1"></span>**[TR\_BSWMG\_00089] Std\_ReturnType Extension Definition** dThe definition of a BSW module specific Std\_ReturnType extension shall be modeled as an UML Class

32 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

be prefixed with the module prefix and can be in the range 0x02–0x3f.

top to bottom shall represent the order of the enumeration specified.c*()*

• The Name field shall contain the literal name.

• The field "Notes" shall contain the literal description.

value; in this case it shall be placed in the field "Initial Value".c*()*

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall be set.

<span id="page-31-0"></span>**2.4.8.3 Std\_ReturnType Extensions**

should normally be used with Std\_ReturnType.

with stereotype extra\_literals.c*()*

Interface Operations.

for attributes:

c*()*

Model

**[TR\_BSWMG\_00090] Std\_ReturnType Extension Name** dThe UML Class containing the Std\_ReturnType extensions shall be named "<Ma>\_ReturnType" (*Ma = Module*

**[TR\_BSWMG\_00091] Std\_ReturnType Extension Literal Definition** dAll BSW module specific possible return type extension literals shall be modeled as attributes of this class. The order of the attributes from top to bottom shall represent the order of the

**[TR\_BSWMG\_00092] Std\_ReturnType Extension Literal Details** dThe following

• The "Name" field shall contain the Std\_ReturnType extension literal name.

• The field "Notes" shall contain the description of the custom return value.

**[TR\_BSWMG\_00093] Std\_ReturnType Extension Literal Value** dCustom Std\_ReturnType values shall always be defined with a specified unsigned integer value larger than 1 (i.e. E\_NOT\_OK). The integral value shall be placed in the field

**Figure 2.15: Std\_ReturnType Extensions example**

In case multiple modules of a stack need to extend Std\_ReturnType in the same way, there is no need to define the extension separately for each module of the stack. The

33 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

fields shall be used for specifying the return type extension literals:

*Abbreviation*).c*()*

c*()*

"Initial Value".c*()*

enumeration specified.c*()*

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall be set.

following modeling shall be applied:

Model

**[TR\_BSWMG\_00173] Generic Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension specific to multiple modules shall be modeled as an UML

**[TR\_BSWMG\_00174] Generic Std\_ReturnType Extension is no Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension is no extension to be used by BSW modules directly. Therefore it shall not be in an realization relationship

**[TR\_BSWMG\_00175] Users of Generic Std\_ReturnType Extension** dThe definition of a BSW module specific Std\_ReturnType extension that has the literals as defined by Generic Std\_ReturnType Extension shall be modeled as an UML Class with stereotype extra\_literals and derived from that Generic Std\_ReturnType Extension. Apart from that it shall be modeled as a usual Std\_ReturnType Extension.c*()*

Note that Std\_ReturnType Extensions derived from a Generic Std\_ReturnType Extension may define their own literals as well, in addition to the literals they derive from the

<span id="page-33-1"></span>**[TR\_BSWMG\_00076] Structure Type Definition** dEach type definition representing a structure declaration shall be modeled as a UML Class with the stereotype

**[TR\_BSWMG\_00077] Structure Member Definition** dAll members of a structure shall be defined as attributes of this class. The ordering of the attributes shall be the same

**[TR\_BSWMG\_00078] Structure Member Details** dThe following shall be respected

**Figure 2.16: Structure example**

34 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

Class with stereotypes extra\_literals and generic\_type.c*()*

to any BSW module.c*()*

<span id="page-33-0"></span>**2.4.8.4 Structures**

structure.c*()*

for attributes:

c*()*

Generic Std\_ReturnType Extension.

as expected in the generated table.c*()*

Model

<span id="page-34-4"></span>**[TR\_BSWMG\_00185] Union Type Definition** dEach type definition representing a union declaration shall be modeled as a UML Class with the stereotype union.c*()*

<span id="page-34-5"></span>**[TR\_BSWMG\_00186] Union Member Definition** dAll members of a union shall be defined as attributes of this class. The ordering of the attributes shall be the same as

<span id="page-34-6"></span>**[TR\_BSWMG\_00187] Union Member Details** dThe following shall be respected for

<span id="page-34-3"></span>**[TR\_BSWMG\_00188] Function Pointer Type Definition** dEach type definition representing a function pointer declaration shall be modeled as a UML Class with the

<span id="page-34-7"></span>**[TR\_BSWMG\_00189] Function Pointer Function Definition** dThe signature of the anonymous function for the function pointer shall be modeled as operation within the UML Class representing the type definition. It shall be named equally to the UML Class

<span id="page-34-8"></span>**[TR\_BSWMG\_00190] Function Pointer Parameter Definition** dFunction parameters and return value for Function Pointers are optional and shall be modeled as for API Functions i.e. according to [\[TR\\_BSWMG\\_00020\]](#page-16-3), [\[TR\\_BSWMG\\_00032\]](#page-17-1),

Bitfield types represent an efficient way of encoding a number of independent variables within one type. This is done by breaking down the bitfield type into compartments of

One typical application is the implementation of independent boolean variables or "bit flags" (i.e. binary flags); each of these flags takes up one bit in the bitfield, and can be

35 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00033\]](#page-17-2), [\[TR\\_BSWMG\\_00021\]](#page-17-3), [\[TR\\_BSWMG\\_00023\]](#page-17-0).c*()*

set to true or false independently of all other flags contained in the type.

individual bit flags or bit ranges containing a series of bits.

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

<span id="page-34-0"></span>**2.4.8.5 Unions**

attributes:

c*()*

name.c*()*

<span id="page-34-2"></span>**2.4.8.7 Bitfields**

expected in the generated table.c*()*

<span id="page-34-1"></span>**2.4.8.6 Function Pointers**

stereotype functionpointer.c*()*

Model

However, Bitfields are not limited to bit flags: They can also contain one or more groups of bits that can be interpreted as a small-range enumeration type per group

Both use cases can be mixed and implemented in several instances within the same

The bitfield type can additionally define value literals in order to assign concrete mean-

<span id="page-35-0"></span>**[TR\_BSWMG\_00079] Bitfield Type Definition** dEach type definition representing a bitfield declaration shall be modeled as a UML Class with the stereotype

<span id="page-35-1"></span>**[TR\_BSWMG\_00080] Bitfield: Bit Flag Definitions** dBinary "bit flags" shall be mod-

**[TR\_BSWMG\_00081] Bitfield: Bit Flag Value interpretation** dThe two possible values of "bit flags" shall always be interpreted as "TRUE" and "FALSE". In case a binary value shall be interpreted differently, it shall be modeled as a Bit Range (see below).c*()*

**[TR\_BSWMG\_00082] Bitfield: Bit Flag Details** dThe following shall be respected for

• The "Name" field shall contain the name of the bit flag. (ARXML: Short-Label of

• The field "Initial Value" shall contain the bit flag value either in hexadecimal (e.g.

**Figure 2.17: Bitfield bitflag example**

36 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

eled as attributes of the bitfield type using the stereotype bitflag.c*()*

0x10) or in binary (e.g. 0b00010000) representation.

• The field "Notes" shall describe the meaning of the bit flag.

• The field "Stereotype" shall be bitflag.

bitfield type. The definition of the bitfield compartments is done using bitmasks.

("bit range").

ing to the masked values.

bitfield.c*()*

Bit Flag attributes:

c*()*

CompuScale)

• The field "Type" shall be empty.

• The field "Alias" shall be empty.

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall not be set.

Model

<span id="page-36-2"></span>**[TR\_BSWMG\_00083] Bitfield: Bit Range Definitions** dBit Ranges are continuous bit regions containing one or more bits. Bit Ranges shall be modeled as attributes of the

**[TR\_BSWMG\_00084] Bitfield: Bit Range Details** dThe following shall be respected

• The "Name" field shall contain the name of the bit range. (ARXML: Short-Label)

• The field "Initial Value" shall contain a bit mask representing the bit range, see

<span id="page-36-1"></span>**[TR\_BSWMG\_00085] Bitfield: Bit Range Mask Value** dThe size and location of the bits used for the bit range shall be specified as a bitmask using either hexadecimal (e.g. 0x1c) or GCC binary notation, e.g. 0b00011100. This mask value shall be placed

<span id="page-36-3"></span>**[TR\_BSWMG\_00087] Bitfield: Bit Range Value Definition** dA bit range can assume a number of different values. The meaning of these values shall be specified by corresponding bitflag attributes that match the mask from the Bit Range Mask Value

**Figure 2.18: Bitfield Bitflag and Bitrange combined example**

Many data types are configurable since they depend on the configuration of the basis software. Therefore so called "blueprint conditions" have been introduced into BSW

37 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

bitfield type using the stereotype bitrange.c*()*

• The field "Stereotype" shall be bitrange.

• The field "Notes" shall describe the meaning of the bit range.

• The field "Type" shall be empty.

• The field "Alias" shall be empty.

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall not be set.

<span id="page-36-0"></span>**2.4.8.8 Modeling of variability in data types**

model to express e.g. configurable inheritance.

for Bit Range attributes:

in the field "Initial Value".c*()*

([\[TR\\_BSWMG\\_00085\]](#page-36-1)).c*()*

below.

c*()*

Model

**[TR\_BSWMG\_00070] Blueprint Conditions for Derived Datatypes** dIf a type is derived from more than one other data type, the generalization dependency shall have a tagged value Vh.BlueprintCondition which specifies the exact conditions for selecting the associated data type. (e.g., Vh.BlueprintCondition=platform de-

<span id="page-37-0"></span>**[TR\_BSWMG\_00503] Blueprint Policies for Datatype CompuMethods** dTo define blueprint policies for a type's compu method the tagged value Vh.compuMethod.BlueprintPolicy with the legal values "not-modifiable",

The blueprint derivation guide shall be described by the tagged value Vh.compuMethod.BlueprintPolicy.DerivationGuide or for multi-line guides

To explicitly set the maximal and minimal number of elements for a blueprint policy list the tagged values Vh.compuMethod.BlueprintPolicy.maxElements and

<span id="page-37-1"></span>**[TR\_BSWMG\_00504] Blueprint Policies for Datatype DataContraints** dTo define blueprint policies for a type's data constr the tagged value Vh.dataConstr.lower-Limit.BlueprintPolicy.DerivationGuide for the lower limit and the tagged value Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide for

<span id="page-37-3"></span>**[TR\_BSWMG\_00505] Blueprint Policies for Datatype Data-Contraints explicit limits** dTo explicitly set the lower and upper limit the tagged values Vh.dataConstr.lowerLimit.value and

<span id="page-37-2"></span>**[TR\_BSWMG\_00506] Blueprint Policies for Datatype DataContraints explicit blueprintValues** dTo explicitly set the lower and upper blueprintValue

38 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Vh.compuMethod.BlueprintPolicy.minElements shall be used.c*()*

• "Vh.compuMethod.BlueprintPolicy.DerivationGuide.1"

• "Vh.compuMethod.BlueprintPolicy.DerivationGuide.2"

It is not applicable for blueprint policy not-modifiable.

<sup>3</sup> Vh.compuMethod.BlueprintPolicy.maxElements:

<sup>5</sup> Vh.compuMethod.BlueprintPolicy.minElements:

<sup>10</sup> 0x01...0x3F is configuration dependent

<sup>12</sup> 0x40...0xFF is Reserved by Document

<sup>7</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.1:

<sup>9</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.2:

<sup>11</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.3:

Vh.dataConstr.upperLimit.value shall be used.c*()*

<sup>1</sup> Vh.compuMethod.BlueprintPolicy:

pendent)c*()*

by

• ...

<sup>2</sup> list

<sup>4</sup> 3

<sup>6</sup> 1

<sup>8</sup> 0x00 is locked

the upper limit shall be used.c*()*

"list", or "single" shall be used.

Model

the tagged values Vh.dataConstr.lowerLimit.blueprintValue and

<sup>2</sup> For each user, a unique value must be defined at system generation

<sup>9</sup> For each user, a unique value must be defined at system generation

**[TR\_BSWMG\_00411] Configurable literals for Enumeration Types** dFor each BlueprintCondition delivering names of literals an attribute have to be defined. The

**[TR\_BSWMG\_00412] Configurable literals for Enumeration Types** dThe Blueprint-Condition delivering names of literals an attribute have to be defined on the attribute

<span id="page-38-0"></span>**[TR\_BSWMG\_00413] Configurable literals for Enumeration Types** dThe value of configurable literals shall be defined on the attribute using the tagged value Vh.BlueprintValue. The value field shall be set to the variable used in tagged

Example of configurable literals for an enumeration type (EcuM\_ShutdownModeType): The literals of this data type is a union of configured EcuMResetModes and EcuM-SleepModes. Therefor two attribute have to be modeled containing the condition to get

<sup>5</sup> ResetMode = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/

EcuMFlexConfiguration/EcuMResetMode.EcuMResetModeId)}

<sup>5</sup> SleepMode = {ecuc(EcuM/EcuMConfiguration/EcuMCommonConfiguration/

39 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

time. Maximum number of users is 255. Legal user IDs are in the

time. Maximum number of users is 255. Legal user IDs are in the

Vh.dataConstr.upperLimit.blueprintValue shall be used.c*()* <sup>1</sup> Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide:

<sup>8</sup> Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide:

name of the attribute has to be the namepattern e.g. "ResetMode".c*()*

the literals names and the condition to get the IDs for the literals.

<sup>7</sup> ResetModeId = {256 + ecuc(EcuM/EcuMConfiguration/

range 0 .. 254;

range 0 .. 254;

value Vh.BlueprintValue.c*()*

<sup>1</sup> Attribute name: {ResetMode} <sup>2</sup> Attribute value: {ResetModeId}

<sup>1</sup> Attribute name: {SleepMode} <sup>2</sup> Attribute value : {SleepModeId}

<sup>4</sup> Vh.BlueprintCondition:

EcuMResetMode.SHORT-NAME)}

EcuMSleepMode.SHORT-NAME)}

<sup>4</sup> Vh.BlueprintCondition:

<sup>6</sup> Vh.BlueprintValue:

<sup>12</sup> Vh.dataConstr.upperLimit.value:

<sup>5</sup> Vh.dataConstr.lowerLimit.value:

<sup>4</sup> min 0

7

3

3

<sup>6</sup> undefined

<sup>11</sup> max 254

<sup>13</sup> undefined

<sup>3</sup> Vh.dataConstr.lowerLimit.blueprintValue:

<sup>10</sup> Vh.dataConstr.upperLimit.blueprintValue:

using the tagged value Vh.BlueprintCondition.c*()*

Model

<sup>7</sup> SleepModeId = {ecuc(EcuM/EcuMConfiguration/EcuMCommonConfiguration/

<span id="page-39-3"></span>**[TR\_BSWMG\_00907] Variable Bitflags in Bitfields** dBitflags in Bitfields might be subject to variability. In this case the stereotype variablebitflag shall be applied to the attribute representing the bitflag instead of bitflag. The variable name and value of this bitflag may be set via the respective tagged values

Parameters of API functions as well as datatype members (e.g. structure elements) may reference data types. Usually, those references to datatypes are straight forward

However, there is need to support cases where the simple reference by type name is

<span id="page-39-4"></span>**[TR\_BSWMG\_00905] References to equally named Datatypes** dIn case a API function parameter or datatype member has a type that cannot be uniquely determined by name (e.g. a datatype that exists in different equally named variants) the reference to the datatype shall be supported by adding the tagged value bsw.typeRef.aName at the parameter/type member. The value shall be the aName of the referenced datatype,

<span id="page-39-1"></span>**[TR\_BSWMG\_00918] References to Datatypes that are not modelled** dIn case a API function parameter or datatype member has a type that is not part of the BSWUMLModel (e.g. a placeholder for an implementation-defined type) this shall be marked by setting the stereotype bswNoModeledType at the parameter/type

Rationale for [\[TR\\_BSWMG\\_00918\]](#page-39-1): Only by setting the stereotpye bswNoModeledType it can be clearly distinguished between explicitly set-

There is a similar use case to model a datatype derived from a datatype that does not exist in the model. In this case a generalization and a parent datatype as target of that generalization have to be modeled anyway. But the parent datatype shall be marked as being no BSWUML datatype in order to be able to suppress export of that datatype:

<span id="page-39-2"></span>**[TR\_BSWMG\_00919] Parent Datatypes that are not modelled** dIn case a datatype is derived from a parent type that is not part of the BSWUMLModel (e.g. a placeholder for an implementation-defined type) this shall be modelled by creating a class for the parent type with the stereotype generic\_type and a generalization from the

40 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

which will uniquely determine the datatype as of [\[TR\\_BSWMG\\_00031\]](#page-10-3).c*()*

ting a datatype that is not modelled or a typographical error.

derived datatype to the parent datatype.c*()*

EcuMSleepMode.EcuMSleepModeId)}

Vh.AttributeName and Vh.AttributeValue.c*()*

cross-references by setting the type (see [\[TR\\_BSWMG\\_00032\]](#page-17-1)).

<sup>6</sup> Vh.BlueprintValue:

<span id="page-39-0"></span>**2.4.9 References to Data Types**

not sufficient:

member.c*()*

Model

Services are provided through ports. A port implements a port interface. A port interface can be a ClientServerInterface, a SenderReceiverInterface or a

A ClientServerInterface defines the available service operations. A service operation defines return, input and output parameters. Each service operation has a relationship to an existing api function (c function). Blueprints allow to configure things like

A SenderReceiverInterface defines DataElements. Each data element have to be

Note: To get a better understanding of the modeling, listing examples of the informal textual definition of service interfaces in AUTOSAR R4.0.3 SWS documents are used.

The following listing shows the old syntax of modeling / defining ClientServerInterface

41 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

A ModeSwitchInterface defines modes within a ModeDeclarationGroup.

If you are not familiar with this old definition, please ignore these listings.

<span id="page-40-1"></span>**2.4.10.1 Modeling of Client Server Interfaces**

<sup>3</sup> // errors assisioated with the ProtInterface

<sup>13</sup> //parameter kinds can be IN, OUT and INOUT

<sup>16</sup> // -> should be a associated error to an operation

in AUTOSAR R4.0.3 SWS documents.

<sup>5</sup> CSM\_E\_NOT\_OK = 1 <sup>6</sup> CSM\_E\_BUSY = 2 <sup>7</sup> CSM\_E\_SMALL\_BUFFER = 3

<sup>11</sup> //containing operations

<sup>15</sup> //ERR is not a parameter

<sup>18</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

<sup>23</sup> IN uint32 dataLength, <sup>24</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

<sup>22</sup> IN HashDataBuffer dataBuffer,

<sup>4</sup> PossibleErrors {

<sup>1</sup> ClientServerInterface Csm\_Hash {

<span id="page-40-0"></span>**2.4.10 Modeling of services**

ModeSwitchInterface.

parameters, services, ...

linked to a data type.

2

9 10

12

20

26

<sup>8</sup> };

<sup>14</sup> //

<sup>19</sup> );

<sup>25</sup> );

<sup>17</sup> HashStart (

<sup>21</sup> HashUpdate (

<sup>27</sup> HashFinish (

Model

<sup>28</sup> OUT HashResultBuffer resultBuffer, <sup>29</sup> INOUT HashLengthBuffer resultLength, <sup>30</sup> IN boolean TruncationIsAllowed,

be a child package of the module package.c*()*

module component.c*()*

ModeSwitchInterface.c*()*

<sup>32</sup> ); <sup>33</sup> };

<sup>31</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY, CSM\_E\_SMALL\_BUFFER)

**Figure 2.19: Schematic overview of Client Server Interfaces**

**[TR\_BSWMG\_00160] Model location of Service Interfaces** dAll additional elements of service modeling shall be placed in a package "ARInterfaces". This packages shall

<span id="page-41-2"></span>**[TR\_BSWMG\_00100] Modeling of Ports** dA port shall be modeled as an UML port having one of the following stereotype RPortPrototype, PPortPrototype, PRPortPrototype. The port shall be provided by the

<span id="page-41-0"></span>**[TR\_BSWMG\_00101] Dependency from Port to Port Interface** dThe port interface, that the port implements, shall be modeled as a dependency of stereotype abswRequires to a ClientServerInterface, a SenderReceiverInterface or a

<span id="page-41-1"></span>**[TR\_BSWMG\_00102] Port Interfaces** dA port interface shall be modeled as a class of stereotype ClientServerInterface, a SenderReceiverInterface or a ModeSwitchInterface. The stereotype ClientServerInterface shall be used to model a Client Server Interface. The stereotype SenderReceiverInterface shall be used to model a Sender Receiver

42 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

Interface. The stereotype ModeSwitchInterface shall be used to model a

<span id="page-42-6"></span>**[TR\_BSWMG\_00154] Port Interface isService attribute** dThe value of the isService attribute of an interface is true by default. To set the attribute to false the tagged value bsw.isService shall be used. The value of the tagged value shall be "false".c*()*

<span id="page-42-5"></span>**[TR\_BSWMG\_00103] Modeling of ClientServerOperations** dThe operations defined through a Client Server Interface shall be modeled as a class of stereotype ClientServerOperation per operation (for each operation a separate class).c

<span id="page-42-1"></span>**[TR\_BSWMG\_00104] Dependency from ClientServerInterface to ClientServerOperation** dThe relationship between ClientServerInterface and ClientServerOperation shall be modeled as an aggregation of stereotype

**[TR\_BSWMG\_00105] UML operation within ClientServerOperation** dEach class of stereotype ClientServerOperation shall contain one operation with the same

**[TR\_BSWMG\_00106] Modeling of ClientServerOperation Parameters** dThe parameters of an operation shall be modeled as parameters of the UML operation.

**[TR\_BSWMG\_00107] ClientServerOperation Parameter Direction** dThe parame-

<span id="page-42-4"></span>**[TR\_BSWMG\_00108] Modeling of ApplicationErrors** dFor each possible error a class of stereotype ApplicationError shall be created. The name of the class shall be the error abbreviation (e.g. E\_FORCE\_RCRRP). The error code shall be modeled as a public attribute. The name shall be ErrorCode and the error code shall be

<span id="page-42-2"></span>**[TR\_BSWMG\_00109] ApplicationErrors of an ClientServerInterface** dAll possible errors of a Client Server Interface shall be referenced by an aggregation of stereotype

<span id="page-42-3"></span>**[TR\_BSWMG\_00110] ApplicationErrors of an ClientServerOperation** dAll possible errors of a Client Server Interface Operation shall be referenced by a dependency of

<span id="page-42-0"></span>**[TR\_BSWMG\_00111] Mapping ClientServerOperations on API Functions** dEach ClientServerOperation shall have a relationship to the corresponding bsw api function. So the relationship between ClientServerOperation and bsw api function (interface of the function) shall be modeled as a dependency of stereotype abswMapping (tar-

43 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

ClientServerOperation Class -> Operation -> Parameterc*()*

ter's "Kind" attribute shall be set to one of the values 'in', 'out', 'inout'.c*()*

stereotype abswPossibleErrorRef (target ApplicationError).c*()*

abswOperation (target ClientServerOperation).c*()*

abswPossibleError (target ApplicationError).c*()*

Mode Switch Interface.c*()*

name as the class.c*()*

modeled as initial value.c*()*

get bsw api function).c*()*

*()*

Model

**Figure 2.20: Example ClientServerInterface diagamm (CSI diagram)**

**[TR\_BSWMG\_00112] Naming of ClientServerInterface Diagrams** dFor each Client Server Interface a class diagram (CSI diagram) shall be created. The name of the

**[TR\_BSWMG\_00113] Content of ClientServerInterface Diagrams** dA CSI diagram shall contain the module, the ClientServerInterface, the Application Errors of the ClientServerInterface and the ClientServerOperations of the ClientServerInterface.c*()*

44 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

diagramm shall be the name of the Client Server Interface.c*()*

Model

**Figure 2.21: Example ClientServerInterface errors diagram (CSI errors diagram)**

**[TR\_BSWMG\_00114] Naming of ClientServerInterface Error Diagrams** dFor each Client Server Interface a class diagram (CSI errors diagram) shall be created. The name of the diagram shall be the name of the Client Server Interface concatenated

**[TR\_BSWMG\_00115] Content of ClientServerInterface Error Diagrams** dA CSI errors diagram shall contain the Application Errors of the ClientServerInterface and the

**Figure 2.22: Example ClientServerInterface BSW mapping diagamm (CSI bsw mapping**

**[TR\_BSWMG\_00116] Naming of ClientServerInterface Mapping Diagrams** dFor each Client Server Interface a class diagram (CSI mapping diagram) shall be created. The name of the diagram shall be the name of the Client Server Interface concatenated

**[TR\_BSWMG\_00117] Content of ClientServerInterface Mapping Diagrams** dA CSI errors diagram shall contain the ClientServerOperations of the ClientServerInterface

45 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

ClientServerOperations of the ClientServerInterface.c*()*

with "\_Error".c*()*

**diagram)**

with "\_BSWMapping".c*()*

and the corresponding bsw api interfaces.c*()*

Model

<span id="page-45-0"></span>**2.4.10.2 Modeling of Mode Switch Interfaces**

<sup>1</sup> ModeSwitchInterface WdgM\_IndividualMode {

in AUTOSAR R4.0.3 SWS documents.

Corresponding ModeDeclarationGroup:

<sup>1</sup> ModeDeclarationGroup WdgMMode {

<sup>8</sup> initialMode = SUPERVISION\_OK

<sup>2</sup> isService = true; <sup>3</sup> WdgMMode currentMode;

 { SUPERVISION\_OK, SUPERVISION\_FAILED, SUPERVISION\_EXPIRED, SUPERVISION\_STOPPED, SUPERVISION\_DEACTIVATED

<sup>4</sup> };

<sup>7</sup> }

<sup>9</sup> };

created.c*()*

The following listing shows the old syntax of modeling / defining ModeSwitchInterfaces

**Figure 2.23: Schematic overview of a Mode Switch Interfaces**

<span id="page-45-1"></span>**[TR\_BSWMG\_00203] Modeling of ModeDeclarationGroups** dFor each ModeDeclarationGroup a class of stereotype ModeDeclarationGroup shall be

**[TR\_BSWMG\_00209] ModeDeclarationGroup initialMode attribute** dThe initial mode of the ModeDeclarationGroup shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be "initialMode", its initial

46 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

value shall be set to one of the ModeDeclarationGroup's defined modes.c*()*

Model

**[TR\_BSWMG\_00210] ModeDeclarationGroup onTransitionValue attribute** dA ModeDeclarationGroup's optional "onTransitionValue" shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be "onTran-

<span id="page-46-1"></span>**[TR\_BSWMG\_00204] ModeDeclarationGroup Mode declarations** dThe modes of a ModeDeclarationGroup (e.g. SUPERVISION\_OK, SUPERVISION\_FAILED, ...) shall be modeled as a UML class of stereotype ModeDeclaration. Each mode shall

**[TR\_BSWMG\_00211] ModeDeclarationGroup Mode declaration integers** dIt is possible to assign concrete integer values to ModeDeclarations. In this case, the mode

**[TR\_BSWMG\_00212] ModeDeclarationGroup category** dThe category of the ModeDeclarationGroup shall be inferred from the existing information in the following

• EXPLICIT\_ORDER if all of its associated ModeDeclaration attributes have a nu-

<span id="page-46-0"></span>**[TR\_BSWMG\_00205] Modeling of ModeSwitchInterfaces** dThe relationship between ModeDeclarationGroup and the enumeration of modes shall be modeled as

**[TR\_BSWMG\_00206] ModeSwitchInterface relation to ModeDeclarationGroup** dThe ModeSwitchInterface class shall be containing a public attribute with a reference name to the current ModeDeclarationGroup (e.g. currentMode). The type of the at-

47 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

aggregation of stereotype abswModeType (target enumeration).c*()*

sitionValue", its initial value shall be set to a positive integer.c*()*

attribute's initial value shall be set to a positive integer.c*()*

be the name of a public attribute.c*()*

merical value assigned to them.

• ALPHABETIC\_ORDER otherwise.

tribute shall be the ModeDeclarationGroup.c*()*

way:

c*()*

Model

**Figure 2.24: Example of a Mode Switch Interface**

**[TR\_BSWMG\_00207] Naming of ModeSwitchInterface Diagrams** dFor each Mode Switch Interface a class diagram shall be created. The name of the diagramm shall be

**[TR\_BSWMG\_00208] Content of ModeSwitchInterface Diagrams** dA Mode Switch Interface diagram shall contain the module, the ModeSwitchInterface, the

The following listing shows the old syntax of modeling / defining

48 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

the name of the Mode Switch Interface.c*()*

<sup>2</sup> isService = true;

<sup>2</sup> lowerLimit = 0; <sup>3</sup> upperLimit = 2;

<sup>4</sup> };

Corresponding Type:

ModeDeclarationGroup and the enumeration of the modes.c*()*

SenderReceiverInterface in AUTOSAR R4.0.3 SWS documents. <sup>1</sup> SenderReceiverInterface AppModeRequestInterface {

<span id="page-47-0"></span>**2.4.10.3 Modeling of Sender Receiver Interfaces**

<sup>3</sup> AppModeRequestType requestedMode;

<sup>1</sup> ImplementationDataType AppModeRequestType {

Model

**Figure 2.25: Schematic overview of a Sender Receiver Interfaces**

<span id="page-48-0"></span>**[TR\_BSWMG\_00301] Modeling of SenderReceiverInterfaces** dType of the sending/receiving data shall be modeled as a bsw api type or as a MoS type.c*()* See also

<span id="page-48-1"></span>**[TR\_BSWMG\_00302] SenderReceiverInterface Data Element** dThe SenderReceiverInterface class shall contain a public attribute with a reference name to the current sending/receiving Type (e.g. data). The type of the attribute shall

**Figure 2.26: Example of a Sender Receiver Interface**

**[TR\_BSWMG\_00307] Naming of SenderReceiverInterface Diagrams** dFor each Sender Receiver Interface a class diagram shall be created. The name of the diagram

49 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<sup>4</sup> };

chapter [2.4.8.](#page-28-0)

be a valid type, see [\[TR\\_BSWMG\\_00301\]](#page-48-0).c*()*

shall be the name of the Mode Switch Interface.c*()*

Model

<span id="page-49-5"></span>**[TR\_BSWMG\_00308] Content of SenderReceiverInterface Diagrams** dA Sender Receiver Interface diagram shall contain the module, the SenderReceiverInterface and

The following listing shows examples of type definitions in the old syntax of modeling /

<sup>1</sup> //The data type DataPtr refers to an address and is defined as follows:

**[TR\_BSWMG\_00400] Modeling of Service Datatypes** dValid stereotypes of types are type, array, pointer, structure and enumeration.c*()*

<span id="page-49-2"></span>**[TR\_BSWMG\_00403] Array Type Definition** dAn array type shall be modeled as a class of stereotype array. To define the type of the array elements, a generaliza-

<span id="page-49-4"></span>**[TR\_BSWMG\_00409] Array Size Definition** dThe array size shall optionally be speci-

<span id="page-49-1"></span>**[TR\_BSWMG\_00404] Pointer Type Definition** dA pointer type shall be modeled as a class of stereotype pointer. To define the type of the referenced data, a gener-

<span id="page-49-3"></span>**[TR\_BSWMG\_00916] Const Pointer Type Definition** dA const pointer type shall be modeled exactly as pointer type ([\[TR\\_BSWMG\\_00404\]](#page-49-1)) with the exception that the

50 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<sup>7</sup> OUT uint8 OutBuffer[<DcmDspRequestControlOutBufferSize>], <sup>8</sup> IN uint8 InBuffer[<DcmDspRequestControlInBufferSize>],

the Type of the sending/receiving data.c*()*

<sup>2</sup> {

<sup>10</sup> }

<sup>4</sup> }

<sup>5</sup> };

<sup>3</sup> PossibleErrors { <sup>4</sup> E\_NOT\_OK = 1,

<sup>6</sup> RequestControl(

<sup>9</sup> ERR{E\_NOT\_OK });

Definition of pointer types:

<sup>2</sup> uint32\* DataLengthPtr;

<sup>2</sup> LOWER-LIMIT = 0; <sup>3</sup> UPPER-LIMIT = 255;

Definition of DataConstraints for simple types:

tion relationship to the type shall be created.c*()*

fied using the tagged value Vh.ArraySize.c*()*

alization relationship to the type shall be created.c*()*

stereotye constpointer shall be applied.c*()*

<sup>1</sup> ImplementationDataType Dem\_DTCStatusMaskType {

A simple type shall be modeled as described in chapter [2.4.8.1.](#page-29-0)

<span id="page-49-0"></span>**2.4.10.4 Modeling of special Types in Service Interfaces**

Definition of arrays on arguments of ClientServerOperations: <sup>1</sup> ClientServerInterface Dcm\_RequestControlServices

defining types in AUTOSAR R4.0.3 SWS documents.

Model

A structure type shall be modeled as described in chapter [2.4.8.4.](#page-33-0)

An enumeration type shall be modeled as described in chapter [2.4.8.2.](#page-30-0)

**Figure 2.27: Schematic overview of type definitions**

Many service interfaces are configurable since they depend on the configuration of the basis software. Therefore so called "blueprint conditions" have been introduced into BSW model to express e.g. that the existence of ports depends on the existence of

51 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<span id="page-50-0"></span>**2.4.10.5 Modeling of variability of service interfaces**

specific EcuC parameters.

Model

**2.4.10.5.1 Examples of defining of variability in AUTOSAR R4.0.3 SWS docu-**

The following listing shows examples of the old syntax of modeling / defining of variability in AUTOSAR R4.0.3 SWS documents. The variability was defined informal as

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560);

 //Request to application for synchronous comparing key //(DcmDspSecurityUsePort = USE\_SYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>], ERR{E\_NOT\_OK, E\_COMPARE\_KEY\_FAILED});

 //Request to application for asynchronous comparing key //(DcmDspSecurityUsePort = USE\_ASYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>],

Variability in provided client server operations parameters and types:

ERR{E\_NOT\_OK, E\_PENDING, E\_COMPARE\_KEY\_FAILED});

// <datatype> dataIn1,..., defines multiple parameters of

// uint8\* dataInN for the last parameter is a concrete

IN <datatype> dataIn1,..., IN uint8 dataInN[( <

OUT <datatype> dataOut1,..., OUT uint8 dataOutN[( <

52 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

DcmDspRoutineSignalLength of DcmDspStartRoutineInSignal>

DcmDspRoutineSignalLength of DcmDspStartRoutineOutSignal>

**ments**

// port present for each channel

Variability in provided client server operations:

ClientServerInterface Dcm\_SecurityAccess

IN Dcm\_OpStatusType OpStatus,

ClientServerInterface Dcm\_RoutineServices {

// type defined (not parameterized)

// ProtInterface type and name

// a parameterized type

+7)/8], IN Dcm\_OpStatusType OpStatus,

+7)/8],

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

comments.

 { ...

...

 ... }

 { ...

}

...

StartFlex(

Variability in Ports: Service ComM Model

<sup>13</sup> INOUT uint16 currentDataLength,

<sup>1</sup> ClientServerInterface DataServices:

to USE\_DATA\_SENDER\_RECEIVER):

**2.4.10.5.2 Modeling of variability in BSW UML model**

Variability in provided interface type:

<sup>1</sup> SenderReceiver DataServices:

"Vh.BlueprintCondition.1".c*()*

Variability example of a port:

<sup>5</sup> Vh.NamePattern: <sup>6</sup> CL\_{Name}

<sup>1</sup> Vh.BlueprintCondition:

<sup>16</sup> ... <sup>17</sup> };

2

2

<sup>14</sup> OUT Dcm\_NegativeResponseCodeType ErrorCode, <sup>15</sup> ERR{E\_NOT\_OK, DCM\_E\_PENDING, E\_FORCE\_RCRRP });

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

<span id="page-52-2"></span>**[TR\_BSWMG\_00500] Variability: NamePatterns** dIf the number of occurrences of e.g. a port is depending on a the occurrences of EcuC containers, the condition shall defined in tagged value Vh.NamePattern.BlueprintPolicy.DerivationGuide

<span id="page-52-0"></span>**[TR\_BSWMG\_00501] Variability: Blueprint Conditions** dTo define variability of e.g.

**[TR\_BSWMG\_00502] Variability: Multiple Conditions** dTo define multiple conditions on e.g. a port, '.' + number shall be append to the tagged value name e.g.

<span id="page-52-1"></span>**[TR\_BSWMG\_00507] Variability: Configurable reference to Port Interface** dIf the reference to a port interface is configurable by EcuC the tagged value Vh.InterfaceRef.BlueprintPolicy.DerivationGuide shall be used.c*()*

53 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

BswMSwcModeNotificationModeDeclarationGroupPrototypeRef)}.parent

and the Namepattern shall be defined in tagged value Vh.NamePattern.c*()*

<sup>2</sup> {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Configurable interface reference of a port (BswM modeNotificationPort):

<sup>2</sup> {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/ BswMModeRequestSource/BswMSwcModeNotification.

<sup>1</sup> Vh.InterfaceRef.BlueprintPolicy.DerivationGuide:

<sup>3</sup> Vh.NamePattern.BlueprintPolicy.DerivationGuide: <sup>4</sup> Name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

a port the tagged value Vh.BlueprintCondition shall be used.c*()*

follows if ClientServer interface is used (DcmDspDataUsePort set to USE\_DATA\_SYNCH\_CLIENT\_SERVER or USE\_DATA\_ASYNCH\_CLIENT\_SERVER):

follows if SenderReceiver interface is used (DcmDspDataUsePort set

Model

<span id="page-53-5"></span>**[TR\_BSWMG\_00155] Variability: Port Interface with configurable isService attribute** dIf the value of the isService attribute depends on a EcuC parameter the tagged value Vh.isService.BlueprintPolicy.DerivationGuide shall be used. The value of the tagged value shall be set to the blueprint condition referencing the EcuC

<span id="page-53-1"></span>**[TR\_BSWMG\_00917] Variability: Port Interface with configurable class** dIf the class of a port interface (ClientServerInterface, ModeSwitchInterface, or SenderReceiverInterface) is dependent on EcuC parameters, this shall be modelled by an interface with stereotype AbstractInterface which is referenced by the port. The possible classes of the interface shall be modelled by two or more interfaces with their respective stereotype that are derived from the abstract interface. The applicability of the interface class shall be modelled with the tagged value

<span id="page-53-6"></span>**[TR\_BSWMG\_00908] Variability: SenderReceiverInterface with configurable data element type** dIf the datatype of a data element of a SenderReceiverInterface depends on EcuC parameters the tagged value Vh.TypeRef.BueprintPolicy.DerivationGuide shall be used to express

<span id="page-53-4"></span>**[TR\_BSWMG\_00118] Modeling of PortAPIOptions** dA PortAPIOption shall be modeled as an UML class of stereotype PortAPIOption. The class shall be placed

**[TR\_BSWMG\_00119] PortAPIOption Name** dThe name of the PortAPIOption class shall be composed of the port name followed by underscore followed by literal string

<span id="page-53-2"></span>**[TR\_BSWMG\_00120] PortAPIOption reference to Port** dThe PortAPIOption class shall reference its affected port using a dependency with stereotype

**[TR\_BSWMG\_00121] Modeling of PortDefinedArgumentValues** dPort Defined Argument Values shall be modeled as attributes of a PortAPIOption class.c*()*

<span id="page-53-3"></span>**[TR\_BSWMG\_00122] Stereotype of PortDefinedArgumentValues** dThe attribute representing the Port Defined Argument Value shall have the stereotype PDAV.c*()*

**[TR\_BSWMG\_00123] Order of PortDefinedArgumentValues** dIf a port uses more than one Port Defined Argument Values, the attribute order within the PortAPIOption class shall reflect the argument order in the BSW functions as-

**[TR\_BSWMG\_00124] Naming of PortDefinedArgumentValues** dThe Port Defined Argument Value attribute's 'Name' field shall match the corresponding BSW-functions'

54 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Vh.blueprintCondition at the generalizations to the abstract interface.c*()*

<span id="page-53-0"></span>**2.4.10.6 Modeling of PortAPIOptions and PortDefinedArgumentValues**

in the package <module>/ARInterfaces/<affected interfaces>.c*()*

"PortAPIOption", e.g. "Func\_PortAPIOption" for a port named "Func".c*()*

sociated with the port's provided ClientServerInterface operations.c*()*

parameter.c*()*

the dependency.c*()*

abswPortRef.c*()*

parameter name.c*()*

Model

**[TR\_BSWMG\_00125] PortDefinedArgumentValue with fixed Type (nonconfigurable)** dIf the Port Defined Argument Value is of a fixed type, i.e. it is not configurable by an EcuC parameter, the attribute's 'Type' field shall reference a valid

**[TR\_BSWMG\_00126] PortDefinedArgumentValue with configurable Type** dIf the Port Defined Argument Value's type is configurable by an EcuC parameter, the 'Type' field shall be set to the literal string {DataType}. The curly braces indicate that "DataType" is treated as a place holder for the EcuC-configured type rather than a

**[TR\_BSWMG\_00127] PortDefinedArgumentValue with Type Configuration by EcuC** dIf the Port Defined Argument Value's type is configurable by an EcuC parameter, the EcuC configuration dependency shall be expressed by a tagged value attached to the attribute: Tag "TypeRef", Value: "DataType =

<span id="page-54-0"></span>**[TR\_BSWMG\_00128] PortDefinedArgumentValue with Value Configuration by EcuC** dIf the Port Defined Argument Value's value is configurable by an EcuC parameter, the EcuC configuration dependency shall be expressed by the tagged value Vh.Value.BlueprintPolicy.DerivationGuide attached to the attribute.c*()*

**Figure 2.28: PortAPIOption example for module Fim ClientServerInterface ControlFunc-**

55 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

type that is either modeled as a BSW API type or as an MoS type.c*()*

valid data type itself.c*()*

**tionAvailable**

{ecuc(some/ecuc/param/dataTypeRef)}"c*()*

Model

**[TR\_BSWMG\_00165] ErrorClassification model location** dAll additional elements of error classification modeling shall be placed in a package "ErrorClassification". This

<span id="page-55-1"></span>**[TR\_BSWMG\_00166] Modeling of ErrorSets** dFor each kind of errors a module uses a class stereotyped ErrorSet shall be created and aggregated by the module

component. The classes shall be named after the kind of errors they represent:

Note: Only the error sets that are actually used by the module shall be modeled.

bsw.swsItemId is used to specify the SWS Item ID of an error set.c*()*

<span id="page-55-5"></span>**[TR\_BSWMG\_00167] SWS Item ID of an ErrorSet** dThe tagged value

<span id="page-55-6"></span>**[TR\_BSWMG\_00168] Up-traces of an ErrorSet** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements for an error set. Multiple requirement IDs

<span id="page-55-2"></span>**[TR\_BSWMG\_00169] Modeling of DevelopmentErrors** dA Development Error shall be modeled as class stereotyped DevelopmentError aggregated at the

<span id="page-55-3"></span>**[TR\_BSWMG\_00170] Modeling of RuntimeErrors** dA Runtime Error shall be modeled as class stereotyped RuntimeError aggregated at the ErrorSet

<span id="page-55-4"></span>**[TR\_BSWMG\_00171] Modeling of TransientFaults** dA Transient Fault shall be modeled as class stereotyped TransientFault aggregated at the ErrorSet

**[TR\_BSWMG\_00172] Specific Modeling of Errors in ErrorSets** dAny Error modeled as in [\[TR\\_BSWMG\\_00169\]](#page-55-2), [\[TR\\_BSWMG\\_00170\]](#page-55-3), [\[TR\\_BSWMG\\_00171\]](#page-55-4) shall be named after the desired error name. It shall contain an attribute ErrorCode, which shall have the initial value set to the desired error value. The description of the class

56 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

ErrorSet named "DevelopmentErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-55-1)).c*()*

named "RuntimeErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-55-1)).c*()*

named "TransientFaults" (see [\[TR\\_BSWMG\\_00166\]](#page-55-1)).c*()*

<span id="page-55-0"></span>**2.4.11 Modeling of Error classification**

• Development Errors

have to be separated by a comma.c*()*

shall be the desired error description.c*()*

• Runtime Errors

• Transient Faults

c*()*

packages shall be a child package of the module package.c*()*

Model

**[TR\_BSWMG\_00600] Header File Diagram** dThe module package shall contain a

**[TR\_BSWMG\_00601] Naming of Header File Diagram** dThe name of the header file diagram shall be the name of the *module component* followed by "\_header", e.g.

<span id="page-56-4"></span>**[TR\_BSWMG\_00602] Header and Source Code Artifacts** dDocument artifacts shall be declared either as header or source file using the stereotypes header and

**[TR\_BSWMG\_00603] Document Artifact Location** dDocument artifacts shall be

**[TR\_BSWMG\_00604] Include Dependency of Document Artifacts** dDocument artifacts can include other artifacts using a dependency with stereotype include. With the additional stereotype optional, optional inclusion can be expressed.c*()*

**[TR\_BSWMG\_00605] Optional Include Dependency of Document Artifacts** dOptional inclusion can be expressed by specifying the additional stereotype

**[TR\_BSWMG\_00901] Usage of Sequence Diagrams** dFor modeling interactions of

<span id="page-56-6"></span>**[TR\_BSWMG\_00902] Location of Sequence Diagrams** dAll sequence diagrams shall

**[TR\_BSWMG\_00801] Usage of State Machine Diagrams** dFor modeling state dependencies within and between elements, state machine diagrams shall be used.c*()*

<span id="page-56-5"></span>**[TR\_BSWMG\_00920] Location of State Machine Diagrams** dAll state machine dia-

57 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

grams shall be placed within the "Documentation Drawings" package.c*()*

*header file diagram* (Enterprise Architect: UML Component Diagram).c*()*

placed in the module package of the defining BSW module.c*()*

optional on an include dependency.c*()*

different modules, sequence diagrams shall be used.c*()*

be placed within the "Interaction Views" package.c*()*

<span id="page-56-2"></span>**2.5.2 Sequence Diagrams**

<span id="page-56-3"></span>**2.5.3 State Machine Diagrams**

<span id="page-56-0"></span>**2.5 Diagrams**

"FrTp\_header".c*()*

source.c*()*

<span id="page-56-1"></span>**2.5.1 Header File Modeling**

Model

<span id="page-57-0"></span>**2.6 Support for Life Cycle concept in BSW Model**

its life cycle state - see [\[5\]](#page-5-4), chapter 11.3.2.

• API Functions

• port interfaces

• ModeDeclarationGroups

• mandatory-interfaces-lists

• optional-interfaces-lists

• error-classification-sets

"removed" model element

• imported-types-lists

• datatypes

• ports

c*()*

c*()*

AUTOSAR introduced the possibility to attach life-cycle-related information to all (Referrable) specification elements with the Life Cycle Concept in R4.1.1. In a nutshell, a LifeCycleInfo element can be created for a specification element to document

<span id="page-57-3"></span>**[TR\_BSWMG\_00700] Model elements that support life cycle information** dIn the BSW model the following modeling elements shall be able to have life cycle information:

**[TR\_BSWMG\_00701] LifeCycleInfo information in model elements** dLife cycle in-

<span id="page-57-1"></span>**[TR\_BSWMG\_00702] Valid tagged values for life cycle information on model elements** dThe following tagged values can be used to document life cycle information:

**atp.StatusUseInstead** (optional) The element that replaces an "obsolete" or a

Imported-types-lists, mandatory-interfaces-lists, and optional-interfaces-lists do not have a corresponding model element where to add tagged values representing

<span id="page-57-2"></span>**[TR\_BSWMG\_00703] Valid tagged values for life cycle information on Imported Types of a module** dThe following tagged values can be used to document

58 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

formation is represented by tagged values on the model element.c*()*

**atp.StatusComment** (optional) Explanatory comment

**atp.Status** A value from the official AUTOSAR lifecycle definitions [\[6\]](#page-5-5)

**atp.StatusRevisionBegin** Beginning of applicability of LifeCycleInfo

**atp.StatusRevisionEnd** (optional) End of applicability of LifeCycleInfo

lifecycle-information to. This is mitigated by modified tagged values:

Model

life cycle information on Imported Types of a module: All tagged values listed in

<span id="page-58-0"></span>**[TR\_BSWMG\_00704] Valid tagged values for life cycle information on Mandatory Interfaces of a module** dThe following tagged values can be used to document life cycle information on Mandatory Interfaces of a module: All tagged values listed in

<span id="page-58-1"></span>**[TR\_BSWMG\_00705] Valid tagged values for life cycle information on Optional Interfaces of a module** dThe following tagged values can be used to document life cycle information on Optional Interfaces of a module: All tagged values listed in

59 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00702\]](#page-57-1) prefixed by bsw.importedTypes..c*()*

[\[TR\\_BSWMG\\_00702\]](#page-57-1) prefixed by bsw.mandatory..c*()*

[\[TR\\_BSWMG\\_00702\]](#page-57-1) prefixed by bsw.optional..c*()*

Model

[\[TR\\_BSWMG\\_00129\]](#page-18-2)

<span id="page-59-0"></span>**A Stereotypes and Tagged Values defined for the**

**Stereotype Applicable to [UML model element] Specified in**

AbstractInterface class [\[TR\\_BSWMG\\_00917\]](#page-53-1) abswMapping dependency [\[TR\\_BSWMG\\_00111\]](#page-42-0) abswModeType composition [\[TR\\_BSWMG\\_00205\]](#page-46-0) abswOperation composition [\[TR\\_BSWMG\\_00104\]](#page-42-1) abswPortRef dependency [\[TR\\_BSWMG\\_00120\]](#page-53-2) abswPossibleError composition [\[TR\\_BSWMG\\_00109\]](#page-42-2) abswPossibleErrorRef dependency [\[TR\\_BSWMG\\_00110\]](#page-42-3) abswRequires dependency [\[TR\\_BSWMG\\_00101\]](#page-41-0) ApplicationError class [\[TR\\_BSWMG\\_00108\]](#page-42-4) array class [\[TR\\_BSWMG\\_00403\]](#page-49-2) bitfield class [\[TR\\_BSWMG\\_00079\]](#page-35-0) bitflag attribute [\[TR\\_BSWMG\\_00080\]](#page-35-1) bitrange attribute [\[TR\\_BSWMG\\_00083\]](#page-36-2) bswNoModeledType parameter, attribute [\[TR\\_BSWMG\\_00918\]](#page-39-1) callback operation [\[TR\\_BSWMG\\_00157\]](#page-24-3) callout operation [\[TR\\_BSWMG\\_00016\]](#page-15-3) ClientServerInterface class [\[TR\\_BSWMG\\_00102\]](#page-41-1) ClientServerOperation class [\[TR\\_BSWMG\\_00103\]](#page-42-5) configurable dependency [\[TR\\_BSWMG\\_00059\]](#page-26-0) constpointer class [\[TR\\_BSWMG\\_00916\]](#page-49-3) derived\_generic\_interface interface [\[TR\\_BSWMG\\_00134\]](#page-22-1) DevelopmentError class [\[TR\\_BSWMG\\_00169\]](#page-55-2) enumeration class [\[TR\\_BSWMG\\_00072\]](#page-30-2) ErrorSet class [\[TR\\_BSWMG\\_00166\]](#page-55-1) extra\_literals class [\[TR\\_BSWMG\\_00089\]](#page-31-1) function operation [\[TR\\_BSWMG\\_00016\]](#page-15-3) function\_blueprint operation [\[TR\\_BSWMG\\_00133\]](#page-21-4) functionpointer class [\[TR\\_BSWMG\\_00188\]](#page-34-3) generic\_interface interface [\[TR\\_BSWMG\\_00061\]](#page-21-5) generic\_type class [\[TR\\_BSWMG\\_00919\]](#page-39-2) header artifact [\[TR\\_BSWMG\\_00602\]](#page-56-4) interface interface [\[TR\\_BSWMG\\_00012\]](#page-14-1) mandatory dependency [\[TR\\_BSWMG\\_00043\]](#page-20-1) ModeDeclaration class [\[TR\\_BSWMG\\_00204\]](#page-46-1) ModeDeclarationGroup class [\[TR\\_BSWMG\\_00203\]](#page-45-1) ModeSwitchInterface class [\[TR\\_BSWMG\\_00102\]](#page-41-1) module component [\[TR\\_BSWMG\\_00003\]](#page-11-5) multiple parameter [\[TR\\_BSWMG\\_00130\]](#page-18-0) mutualexcl parameter [\[TR\\_BSWMG\\_00131\]](#page-18-1) optional dependency, parameter [\[TR\\_BSWMG\\_00046\]](#page-21-6),

PDAV attribute [\[TR\\_BSWMG\\_00122\]](#page-53-3)

5

60 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**BSWUMLModel**

Model

4

**Table A.1: Stereotypes used in the BSWUMLModel**

aName named bsw element [\[TR\\_BSWMG\\_00031\]](#page-10-3) atp.Status specification element [\[TR\\_BSWMG\\_00702\]](#page-57-1) atp.StatusComment specification element [\[TR\\_BSWMG\\_00702\]](#page-57-1) atp.StatusRevisionBegin specification element [\[TR\\_BSWMG\\_00702\]](#page-57-1) atp.StatusRevisionEnd specification element [\[TR\\_BSWMG\\_00702\]](#page-57-1) atp.StatusUseInstead specification element [\[TR\\_BSWMG\\_00702\]](#page-57-1) bsw.calltype configurable-dependency [\[TR\\_BSWMG\\_00903\]](#page-27-1) bsw.entryKind configurable-dependency [\[TR\\_BSWMG\\_00904\]](#page-26-1) bsw.extendsModule module [\[TR\\_BSWMG\\_00184\]](#page-13-2) bsw.headerFile API function, datatype [\[TR\\_BSWMG\\_00140\]](#page-16-5),

bsw.importedTypes.atp.Status module [\[TR\\_BSWMG\\_00703\]](#page-57-2) bsw.importedTypes.atp.StatusComment module [\[TR\\_BSWMG\\_00703\]](#page-57-2) bsw.importedTypes.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00703\]](#page-57-2) bsw.importedTypes.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00703\]](#page-57-2) bsw.importedTypes.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00703\]](#page-57-2) bsw.importedTypes.swsItemId module [\[TR\\_BSWMG\\_00098\]](#page-12-2) bsw.importedTypes.traceRefs module [\[TR\\_BSWMG\\_00099\]](#page-12-3) bsw.isService port interface [\[TR\\_BSWMG\\_00154\]](#page-42-6) bsw.mandatory.atp.Status module [\[TR\\_BSWMG\\_00704\]](#page-58-0) 5

61 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**model element]**[2](#page-60-0)

<span id="page-60-1"></span>**Tagged Value Applicable to [BSWUML**

<span id="page-60-0"></span><sup>2</sup>For the definition of the terms used here, please see Table [Table](#page-63-0) [A.3.](#page-63-0)

**Stereotype Applicable to [UML model element] Specified in**

pointer class [\[TR\\_BSWMG\\_00404\]](#page-49-1) PortAPIOption class [\[TR\\_BSWMG\\_00118\]](#page-53-4) PPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-41-2) PRPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-41-2) range attribute [\[TR\\_BSWMG\\_00071\]](#page-29-2) realize realization [\[TR\\_BSWMG\\_00015\]](#page-14-2) RPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-41-2) RuntimeError class [\[TR\\_BSWMG\\_00170\]](#page-55-3) scheduled\_function operation [\[TR\\_BSWMG\\_00037\]](#page-16-4) SenderReceiverInterface class [\[TR\\_BSWMG\\_00102\]](#page-41-1) source artifact [\[TR\\_BSWMG\\_00602\]](#page-56-4) structure class [\[TR\\_BSWMG\\_00076\]](#page-33-1) TransientFault class [\[TR\\_BSWMG\\_00171\]](#page-55-4) type class [\[TR\\_BSWMG\\_00066\]](#page-29-1) union class [\[TR\\_BSWMG\\_00185\]](#page-34-4) use dependency [\[TR\\_BSWMG\\_00921\]](#page-21-7) variablebitflag attribute [\[TR\\_BSWMG\\_00907\]](#page-39-3) Model

AUTOSAR CP R22-11

**Specified in**

[\[TR\\_BSWMG\\_00141\]](#page-29-3)

4

bsw.mandatory.atp.StatusComment module [\[TR\\_BSWMG\\_00704\]](#page-58-0) bsw.mandatory.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00704\]](#page-58-0) bsw.mandatory.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00704\]](#page-58-0) bsw.mandatory.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00704\]](#page-58-0) bsw.mandatory.swsItemId module [\[TR\\_BSWMG\\_00094\]](#page-12-4) bsw.mandatory.traceRefs module [\[TR\\_BSWMG\\_00095\]](#page-12-5) bsw.optional.atp.Status module [\[TR\\_BSWMG\\_00705\]](#page-58-1) bsw.optional.atp.StatusComment module [\[TR\\_BSWMG\\_00705\]](#page-58-1) bsw.optional.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00705\]](#page-58-1) bsw.optional.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00705\]](#page-58-1) bsw.optional.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00705\]](#page-58-1) bsw.optional.swsItemId module [\[TR\\_BSWMG\\_00096\]](#page-12-6) bsw.optional.traceRefs module [\[TR\\_BSWMG\\_00097\]](#page-12-7) bsw.swsItemId specification element [\[TR\\_BSWMG\\_00150\]](#page-16-6),

bsw.traceRefs specification element [\[TR\\_BSWMG\\_00151\]](#page-16-7),

Reentrant API function [\[TR\\_BSWMG\\_00025\]](#page-15-4) ServiceID API function [\[TR\\_BSWMG\\_00024\]](#page-15-5) Synchronous API function [\[TR\\_BSWMG\\_00026\]](#page-16-2) Synchronous.comment API function [\[TR\\_BSWMG\\_00906\]](#page-16-8) Vh.ArraySize datatype [\[TR\\_BSWMG\\_00409\]](#page-49-4) Vh.AttributeName bitfield flag [\[TR\\_BSWMG\\_00907\]](#page-39-3) Vh.AttributeValue bitfield flag [\[TR\\_BSWMG\\_00907\]](#page-39-3) Vh.BlueprintCondition named bsw element [\[TR\\_BSWMG\\_00501\]](#page-52-0) Vh.BlueprintValue datatype member [\[TR\\_BSWMG\\_00413\]](#page-38-0) Vh.compuMethod.BlueprintPolicy datatype [\[TR\\_BSWMG\\_00503\]](#page-37-0) Vh.compuMethod.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00503\]](#page-37-0) Vh.compuMethod.BlueprintPolicy.maxElements datatype [\[TR\\_BSWMG\\_00503\]](#page-37-0) Vh.compuMethod.BlueprintPolicy.minElements datatype [\[TR\\_BSWMG\\_00503\]](#page-37-0) Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00504\]](#page-37-1) Vh.dataConstr.lowerLimit.blueprintValue datatype [\[TR\\_BSWMG\\_00506\]](#page-37-2) Vh.dataConstr.lowerLimit.value datatype [\[TR\\_BSWMG\\_00505\]](#page-37-3) Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00504\]](#page-37-1) Vh.dataConstr.upperLimit.blueprintValue datatype [\[TR\\_BSWMG\\_00506\]](#page-37-2) Vh.dataConstr.upperLimit.value datatype [\[TR\\_BSWMG\\_00505\]](#page-37-3) Vh.InterfaceRef.BlueprintPolicy.DerivationGuide port [\[TR\\_BSWMG\\_00507\]](#page-52-1) Vh.isService.BlueprintPolicy.DerivationGuide port interface [\[TR\\_BSWMG\\_00155\]](#page-53-5) Vh.NamePattern named bsw element [\[TR\\_BSWMG\\_00500\]](#page-52-2) Vh.NamePattern.BlueprintPolicy.DerivationGuide named bsw element [\[TR\\_BSWMG\\_00500\]](#page-52-2) Vh.TypeRef.BueprintPolicy.DerivationGuide sender receiver data element [\[TR\\_BSWMG\\_00908\]](#page-53-6) 5

**model element]**[1](#page-61-0)

datatype member

**Tagged Value Applicable to [BSWUML**

bsw.typeRef.aName operation parameter,

<span id="page-61-0"></span><sup>1</sup>For the definition of the terms used here, please see Table [Table](#page-63-0) [A.3.](#page-63-0)

62 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

AUTOSAR CP R22-11

[\[TR\\_BSWMG\\_00152\]](#page-28-1), [\[TR\\_BSWMG\\_00167\]](#page-55-5)

[\[TR\\_BSWMG\\_00153\]](#page-29-4), [\[TR\\_BSWMG\\_00168\]](#page-55-6)

[\[TR\\_BSWMG\\_00905\]](#page-39-4)

**Specified in**

4

Vh.Value.BlueprintPolicy.DerivationGuide named bsw element [\[TR\\_BSWMG\\_00128\]](#page-54-0) xml.baseTypeCategory datatype [\[TR\\_BSWMG\\_00909\]](#page-30-3) xml.baseTypeEncoding datatype [\[TR\\_BSWMG\\_00910\]](#page-30-4) xml.baseTypeNativeDeclaration datatype [\[TR\\_BSWMG\\_00911\]](#page-30-5) xml.baseTypeSize datatype [\[TR\\_BSWMG\\_00912\]](#page-30-6) xml.category datatype [\[TR\\_BSWMG\\_00914\]](#page-30-7) xml.generateBaseType datatype [\[TR\\_BSWMG\\_00915\]](#page-30-1) xml.ignore named bsw element [\[TR\\_BSWMG\\_00913\]](#page-29-5) **Table A.2: Tagged Values used in the BSWUMLModel**

The following table [\(Table](#page-63-0) [A.3](#page-63-0) ["Definitions of terms for BSWUML model elements"](#page-63-0)) serves as legend for the second column in [Table](#page-60-1) [A.2](#page-60-1) ["Tagged Values used in the](#page-60-1)

63 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**model element]**[1](#page-61-0)

**Tagged Value Applicable to [BSWUML**

[BSWUMLModel"](#page-60-1).

Model

AUTOSAR CP R22-11

**Specified in**

<span id="page-63-0"></span>**Term for BSWUML model**

**Actual UML model elements**

API function operation of an interface, see [\[TR\\_BSWMG\\_00016\]](#page-15-3)

[\[TR\\_BSWMG\\_00059\]](#page-26-0) datatype class representing a BSW datatype of either stereotype:

see [\[TR\\_BSWMG\\_00080\]](#page-35-1)

• API functions • datatypes • ports

• port interfaces

port interface class representing a ClientServerInterface, SenderReceiverInterface, or

sender receiver data element attribute within a SenderReceiverInterface, see [\[TR\\_BSWMG\\_00302\]](#page-48-1) specification element any BSWUML model element that corresponds to a specification item:

port port of a module, see [\[TR\\_BSWMG\\_00100\]](#page-41-2)

elements

operation parameter parameter within an operation

datatype member attribute within a datatype

module component with stereotype module, see [\[TR\\_BSWMG\\_00003\]](#page-11-5)

configurable-dependency dependency from a module to an interface with stereotype configurable, see

• array ([\[TR\\_BSWMG\\_00403\]](#page-49-2)) • bitfield ([\[TR\\_BSWMG\\_00079\]](#page-35-0)) • constpointer ([\[TR\\_BSWMG\\_00916\]](#page-49-3)) • enumeration ([\[TR\\_BSWMG\\_00072\]](#page-30-2)) • extra\_literals ([\[TR\\_BSWMG\\_00089\]](#page-31-1)) • functionpointer ([\[TR\\_BSWMG\\_00188\]](#page-34-3))

• pointer ([\[TR\\_BSWMG\\_00404\]](#page-49-1)) • structure ([\[TR\\_BSWMG\\_00076\]](#page-33-1)) • type ([\[TR\\_BSWMG\\_00066\]](#page-29-1)) • union ([\[TR\\_BSWMG\\_00185\]](#page-34-4))

bitfield flag attribute with stereotype bitflag with a datatype with stereotype bitfield,

ModeSwitchInterface, see [\[TR\\_BSWMG\\_00102\]](#page-41-1)

• ModeDeclarationGroups ([\[TR\\_BSWMG\\_00203\]](#page-45-1)) • imported-types-lists ([\[TR\\_BSWMG\\_00098\]](#page-12-2)) • mandatory-interfaces-lists ([\[TR\\_BSWMG\\_00094\]](#page-12-4)) • optional-interfaces-lists ([\[TR\\_BSWMG\\_00096\]](#page-12-6)) • error-classification-sets ([\[TR\\_BSWMG\\_00166\]](#page-55-1)) named BSWUML element any named model element dependent on modules with the exception of error classification

**Table A.3: Definitions of terms for BSWUML model elements**

64 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**elements**

Model

<span id="page-64-0"></span>**B History of Specification Items**

[\[TR\\_BSWMG\\_00177\]](#page-21-3) Generic Interface model location

[\[TR\\_BSWMG\\_00179\]](#page-22-3) Override Generic Interface Properties

[\[TR\\_BSWMG\\_00182\]](#page-19-2) Illustrating purpose of Virtual Interfaces

[\[TR\\_BSWMG\\_00183\]](#page-13-3) BSW Module Extensions

[\[TR\\_BSWMG\\_00188\]](#page-34-3) Function Pointer Type Definition [\[TR\\_BSWMG\\_00189\]](#page-34-7) Function Pointer Function Definition [\[TR\\_BSWMG\\_00190\]](#page-34-8) Function Pointer Parameter Definition

[\[TR\\_BSWMG\\_00308\]](#page-49-5) MoS SenderReceiverInterface

[\[TR\\_BSWMG\\_00050\]](#page-27-2) Callback Generic Interface Name [\[TR\\_BSWMG\\_00062\]](#page-22-0) Derived Generic Interface Name [\[TR\\_BSWMG\\_00132\]](#page-21-8) Generic Interface is abstract

[\[TR\\_BSWMG\\_00133\]](#page-21-4) Generic Interface Function Definition

[\[TR\\_BSWMG\\_00156\]](#page-22-6) Derived Generic Interface contains no function

[\[TR\\_BSWMG\\_00134\]](#page-22-1) Derived Generic Interface

[\[TR\\_BSWMG\\_00185\]](#page-34-4) Union Type Definition [\[TR\\_BSWMG\\_00186\]](#page-34-5) Union Member Definition [\[TR\\_BSWMG\\_00187\]](#page-34-6) Union Member Details

<span id="page-64-3"></span>**B.1.2 Changed Traceables in R21-11**

**Number Heading**

[\[TR\\_BSWMG\\_00176\]](#page-10-4) Modeling of tagged values as tagged value notes

[\[TR\\_BSWMG\\_00178\]](#page-22-2) Override the Derived Generic Interface Name

[\[TR\\_BSWMG\\_00180\]](#page-22-4) Override Derived Generic Interface Properties [\[TR\\_BSWMG\\_00181\]](#page-22-5) Re-use existing interfaces as much as possible

[\[TR\\_BSWMG\\_00184\]](#page-13-2) Explicit modeling of BSW Module Extensions

**AUTOSAR R21-11**

<span id="page-64-2"></span>**B.1.1 Added Traceables in R21-11**

**Number Heading**

<span id="page-64-1"></span>**B.1 Specification Item History of this Document according to**

**Table B.1: Added Traceables in R21-11**

**Table B.2: Changed Traceables in R21-11**

65 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

<span id="page-65-0"></span>**B.1.3 Deleted Traceables in R21-11**

[TR\_BSWMG\_00029] Naming of Virtual Interface [TR\_BSWMG\_00039] Virtual Interface Multiplicity [TR\_BSWMG\_00040] Virtual Interface Location

[TR\_BSWMG\_00063] Provider Naming Scheme [TR\_BSWMG\_00064] User Naming Scheme

**AUTOSAR R22-11**

<span id="page-65-2"></span>**B.2.1 Added Traceables in R22-11**

**Number Heading**

[\[TR\\_BSWMG\\_00704\]](#page-58-0)

[\[TR\\_BSWMG\\_00705\]](#page-58-1)

[TR\_BSWMG\_00042] No Mixed Usage of Function Interfaces and Virtual Interfaces

**Table B.3: Deleted Traceables in R21-11**

<span id="page-65-1"></span>**B.2 Specification Item History of this Document according to**

[\[TR\\_BSWMG\\_00703\]](#page-57-2) Valid tagged values for life cycle information on Imported Types of a module

[\[TR\\_BSWMG\\_00908\]](#page-53-6) Variability: SenderReceiverInterface with configurable data element type

5

66 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00903\]](#page-27-1) Overriding the calltype of a Configurable Generic Interface

[\[TR\\_BSWMG\\_00904\]](#page-26-1) Overriding the entryKind of a Configurable Callback

Valid tagged values for life cycle information on Mandatory Interfaces of a

Valid tagged values for life cycle information on Optional Interfaces of a

[TR\_BSWMG\_00052] Callback Blueprint interface model location

[TR\_BSWMG\_00065] User-Configurable Naming Scheme

[TR\_BSWMG\_0308] MoS SenderReceiverInterface

module

module

[\[TR\\_BSWMG\\_00907\]](#page-39-3) Variable Bitflags in Bitfields

[\[TR\\_BSWMG\\_00905\]](#page-39-4) References to equally named Datatypes

[\[TR\\_BSWMG\\_00906\]](#page-16-8) Comment on synchronicity of an API Function

[\[TR\\_BSWMG\\_00909\]](#page-30-3) Tailoring the baseType category of a Simple Type [\[TR\\_BSWMG\\_00910\]](#page-30-4) Tailoring the baseTypeEncoding of a Simple Type

[\[TR\\_BSWMG\\_00912\]](#page-30-6) Tailoring the baseTypeSize of a Simple Type

[\[TR\\_BSWMG\\_00913\]](#page-29-5) Tailoring the export of a Datatype

[\[TR\\_BSWMG\\_00914\]](#page-30-7) Tailoring the category of a Simple Type

[\[TR\\_BSWMG\\_00911\]](#page-30-5) Tailoring the baseType nativeDeclaration of a Simple Type

[\[TR\\_BSWMG\\_00915\]](#page-30-1) Tailoring the export of a SwBaseType for a Simple Type

**Number Heading**

Model

4

**Table B.4: Added Traceables in R22-11**

**Number Heading**

[\[TR\\_BSWMG\\_00916\]](#page-49-3) Const Pointer Type Definition

<span id="page-66-0"></span>**B.2.2 Changed Traceables in R22-11**

<span id="page-66-1"></span>**B.2.3 Deleted Traceables in R22-11**

**Number Heading**

[\[TR\\_BSWMG\\_00031\]](#page-10-3) Alternative Anchor Name

[\[TR\\_BSWMG\\_00087\]](#page-36-3) Bitfield: Bit Range Value Definition

[\[TR\\_BSWMG\\_00902\]](#page-56-6) Location of Sequence Diagrams

[\[TR\\_BSWMG\\_00700\]](#page-57-3) Model elements that support life cycle information

[TR\_BSWMG\_00053] Callback Blueprint interface subpackage location

[TR\_BSWMG\_00086] Bitfield: Bit Mask and Bit Range Order

[TR\_BSWMG\_00088] Bitfield: Bit Range Value Details

[\[TR\\_BSWMG\\_00702\]](#page-57-1) Valid tagged values for life cycle information on model elements

**Table B.5: Changed Traceables in R22-11**

**Table B.6: Deleted Traceables in R22-11**

67 of 67 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**Number Heading**

[\[TR\\_BSWMG\\_00917\]](#page-53-1) Variability: Port Interface with configurable class [\[TR\\_BSWMG\\_00918\]](#page-39-1) References to Datatypes that are not modelled

[\[TR\\_BSWMG\\_00919\]](#page-39-2) Parent Datatypes that are not modelled [\[TR\\_BSWMG\\_00920\]](#page-56-5) Location of State Machine Diagrams

[\[TR\\_BSWMG\\_00921\]](#page-21-7) Illustrating a module's usage of an interface

Model