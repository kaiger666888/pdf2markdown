• redesigned modeling of Generic

• redesigned modeling of Virtual

• described modeling of union datatypes and function pointer

• described modeling of Generic Std\_ReturnType Extension

• described modeling of Development Errors, Runtime Errors, and Transient

• Changed Document Status from

• minor corrections / clarifications /

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

Final to published

• described modeling of BSW Module

Interfaces

Interfaces

Extensions

datatypes

Faults

Technical Office • Removed obsolete elements.

1 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Software EA UML Model

**Document Title** Modeling Guidelines of Basic

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2018-04-17 4.4.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 117

Model

• Modeling of header files has been

• Description of parameter modeling

• Change Requirements for function parameter and structure attributes

• Editorial changes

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

2016-11-30 4.3.0

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

AUTOSAR Release Management

Administration

Administration

Administration

Administration • Initial release

2 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

3 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Model

[1 Introduction](#page-7-0) 8

[2 Modeling Guide](#page-10-0) 11

[2.1 Terminology](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Model Structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Common modeling mechanisms](#page-10-3) . . . . . . . . . . . . . . . . . . . . . 11 [2.3.1 Modeling of Tagged Values](#page-10-4) . . . . . . . . . . . . . . . . . . . 11 [2.4 Modeling of BSW Modules](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1 Modules](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1.1 Packages](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.1.2 Components](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [2.4.1.3 Module Extensions](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [2.4.1.4 Component Diagrams](#page-13-0) . . . . . . . . . . . . . . . . . 14 [2.4.1.5 Type Diagrams](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [2.4.2 Function interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.3 API Functions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.4.3.1 Scheduled Functions](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [2.4.4 API Function Parameters](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [2.4.5 Module Dependencies](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [2.4.5.1 Virtual Interfaces](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [2.4.5.2 Mandatory Interfaces](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [2.4.5.3 Optional Interfaces](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [2.4.6 Generic Interface](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.4.7 Callback Notifications](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [2.4.7.1 Callback definition and usage \(non Configurable](#page-24-0)

[Callback\)](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.4.7.2 Configurable Callback definition and usage](#page-25-0) . . . . . 26 [2.4.7.3 Callback Generic Interfaces](#page-26-0) . . . . . . . . . . . . . . 27 [2.4.8 Data Type Definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [2.4.8.1 Simple Types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28

5 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[1.1 Artifacts](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.1 Header Files](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.2 Imported Type Definitions](#page-7-3) . . . . . . . . . . . . . . . . . . . . 8 [1.1.3 Type Definitions](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.4 Function Definitions](#page-7-5) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.5 Callback Notifications](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.6 Scheduled Functions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.7 Mandatory Interfaces](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.8 Optional Interfaces](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.9 Configurable Interfaces](#page-8-4) . . . . . . . . . . . . . . . . . . . . . 9 [1.1.10 Sequence Diagrams](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.11 Various Diagrams](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.12 Modeling of services](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.13 Error classification](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

Model

[2.4.8.2 Enumerations](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [2.4.8.3 Std\\_ReturnType Extensions](#page-29-0) . . . . . . . . . . . . . . 30 [2.4.8.4 Structures](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.4.8.5 Unions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.4.8.6 Function Pointers](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [2.4.8.7 Bitfields](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.4.8.8 Modeling of variability in data types](#page-35-0) . . . . . . . . . . 36 [2.4.9 Modeling of services \(MoS\)](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [2.4.9.1 Modeling of Client Server Interfaces](#page-38-0) . . . . . . . . . 39 [2.4.9.2 Modeling of Mode Switch Interfaces](#page-43-0) . . . . . . . . . 44 [2.4.9.3 Modeling of Sender Receiver Interfaces](#page-45-0) . . . . . . . 46 [2.4.9.4 Modeling of special Types in Service Interfaces](#page-47-0) . . . 48 [2.4.9.5 Modeling of variability of service interfaces](#page-48-0) . . . . . . 49

[2.4.9.6 Modeling of PortAPIOptions and PortDefinedArgu-](#page-51-0)

[2.4.10 Modeling of Error classification](#page-52-0) . . . . . . . . . . . . . . . . . 53 [2.5 Diagrams](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [2.5.1 Header File Modeling](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . 54 [2.5.2 Sequence Diagrams](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [2.5.3 State Machine Diagrams](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [2.6 Support for Life Cycle concept in BSW Model](#page-54-2) . . . . . . . . . . . . . . 55

[R21-11](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [A.1.1 Added Traceables in R21-11](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [A.1.2 Changed Traceables in R21-11](#page-56-3) . . . . . . . . . . . . . . . . . 57 [A.1.3 Deleted Traceables in R21-11](#page-57-0) . . . . . . . . . . . . . . . . . 58

[A History of Specification Items](#page-56-0) 57

6 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[A.1 Specification Item History of this Document according to AUTOSAR](#page-56-1)

[mentValues](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52

Model

**References**

<span id="page-6-2"></span>[3] Glossary

<span id="page-6-0"></span>[1] Layered Software Architecture

<span id="page-6-1"></span>[2] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_TR\_Glossary

<span id="page-6-4"></span>[5] Generic Structure Template

<span id="page-6-3"></span>[4] Specification of Standard Types

AUTOSAR\_SWS\_StandardTypes

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-6-5"></span>[6] Standardized M1 Models used for the Definition of AUTOSAR

7 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Model

This modeling guide describes the applied modeling techniques and rules, used to

The information contained in the BSW model is processed by the AUTOSAR Meta Model Tool (MMT) and provides a major input of the several Software Specifications (SWS) defined by AUTOSAR. In order to make the BSW model accessible by the MMT,

The main purpose of the AUTOSAR BSW UML model is keeping the 99+ documents synchronous with respect to file structure, provided and required interfaces, sequence diagrams, state machines etc. Therefore, all the relevant information is kept in the BSW model according to the modeling rules specified in chapter [2,](#page-10-0) Modeling Guide.

The following artifacts are contributed to the SWS documents by the BSW UML model:

Chapter 5.1 of each SWS document contains the BSW module's file structure, in particular its file inclusion structure. Most modules' include file relationships have a similar structure, in fact some parts are actually identically modeled. Therefore, the Header File structure is being modeled using a class diagram, with stereotyped classes repre-

SWS chapter 8.1 contains a tabular list of imported types. This table is automatically

SWS chapter 8.2 contains detailed descriptions of all types defined within a given BSW

SWS chapter 8.3 contains a detailed description for each function provided by the BSW module. The description is presented in form of a table with a specific layout.

8 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

module. For details on the modeling of type definitions refer to section [2.4.8.](#page-27-0)

it is essential that the model observes the rules described in this document.

specify the AUTOSAR Basic Software within a UML model.

senting the source code- and header files; see section [2.5.1.](#page-53-1)

generated from the module dependency as explained in section [2.4.5.](#page-18-0)

<span id="page-7-0"></span>**1 Introduction**

<span id="page-7-1"></span>**1.1 Artifacts**

<span id="page-7-2"></span>**1.1.1 Header Files**

<span id="page-7-3"></span>**1.1.2 Imported Type Definitions**

<span id="page-7-4"></span>**1.1.3 Type Definitions**

<span id="page-7-5"></span>**1.1.4 Function Definitions**

Model

The individual fields of the table are filled from the API function definitions according to

Very similar to the Function Definitions, SWS chapter 8.4 contains the callback definitions the BSW module provides. These are callbacks which will be called by other BSW modules, where the lower layer module is typically the caller. A table for each callback notification will be generated for a module's specified callbacks according to

Scheduled Functions are described in SWS chapter 8.5. The definition of scheduled

SWS chapter 8.6.1 contains a list of "mandatory interfaces" expected by the module. The list is generated from the BSW UML model according to the mandatory dependen-

Similarly, the list of "optional interfaces" contained in SWS chapter 8.6.2 is generated from the BSW UML model according to the optional dependencies as described in

SWS Chapter 8.6.3 contains a BSW module's "Configurable Interfaces". These are interfaces whose called function name can be configured using ECU configuration parameters. In AUTOSAR, these are typically used for issuing callback notifications, i.e. the module owning the configurable interface uses it to notify a (configurable) upper layer module's callback. In other words the module defining a "Configurable Interface" calls an other module that implements these interface definition. A table for each callback notification will be generated for a module's specified callbacks according to

9 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

functions in the BSW UML model is described in section [2.4.3.1.](#page-16-0)

section [2.4.3.](#page-15-0)

section [2.4.7.](#page-23-0)

<span id="page-8-0"></span>**1.1.5 Callback Notifications**

<span id="page-8-1"></span>**1.1.6 Scheduled Functions**

<span id="page-8-2"></span>**1.1.7 Mandatory Interfaces**

<span id="page-8-3"></span>**1.1.8 Optional Interfaces**

<span id="page-8-4"></span>**1.1.9 Configurable Interfaces**

section [2.4.5.3.](#page-21-0)

section [2.4.7.2.](#page-25-0)

cies as described in section [2.4.5.2.](#page-20-0)

Model

In order to visualize the interaction of a BSW module with other modules, SWS Chapter 9 contains UML Sequence Diagrams for the module's typical use cases. In order to keep such Sequence Diagrams consistent between different modules within the AUTOSAR BSW stack, they are also modeled within the BSW UML model. The diagrams are being exported to image files by the mmt tool; they are then being included by the SWS document files. For the detailed modeling guidelines see section [2.5.2](#page-54-0)

The SWS documents of various BSW modules use additional UML diagrams e.g. for either specifying core functionality, or for additionally illustrating dependencies between modules. Some concrete examples are the various state machines used throughout the AUTOSAR BSW stack, for example in the CAN State Manager or in COM manager. Whenever possible, such diagrams should also be modeled in the BSW UML model. This ensures that the sources of the document diagrams will not get lost, and also

BSW Modules belonging to the Service Layer of the AUTOSAR Basic Software Architecture may offer their services in the form of AUTOSAR Service Interfaces. AUTOSAR Service Interfaces are described in terms of the Software Component Template rather than C-language interfaces, and they come in different flavors, e.g. ClientServer-Interface, SenderReceiverInterface, ModeSwitchInterface. Consequently, their properties require a different style of modeling than the standard BSW API functions. Mod-

The SWS chapter "Error classification" (usually located within SWS chapter 7) contains

10 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

facilitates their maintenance and keeping a uniform modeling style.

eling of AUTOSAR services is described in section [2.4.9](#page-37-0)

detailed descriptions of all error codes the module uses for

For details on the modeling of these errors refer to section [2.4.10.](#page-52-0)

<span id="page-9-0"></span>**1.1.10 Sequence Diagrams**

<span id="page-9-1"></span>**1.1.11 Various Diagrams**

<span id="page-9-2"></span>**1.1.12 Modeling of services**

<span id="page-9-3"></span>**1.1.13 Error classification**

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

**Generic Elements:** Contains common interface definitions e.g. configurable callback

Whenever a tagged value in the BSWUML has a long value (more than 255 characters)

To mitigate this problem the following specification was introduced using tagged value

11 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

or the value contains line breaks it cannot be entered in Enterprise Architect.

the MMT tool depends on nonambiguous modeling conventions.

<span id="page-10-0"></span>**2 Modeling Guide**

<span id="page-10-1"></span>**2.1 Terminology**

<span id="page-10-2"></span>**2.2 Model Structure**

are arranged by stack vertically.

are arranged by layer horizontally.

<span id="page-10-4"></span>**2.3.1 Modeling of Tagged Values**

<span id="page-10-3"></span>**2.3 Common modeling mechanisms**

notes that can contain arbitrarily long text with line breaks:

claimer.

definitions.

Model

<span id="page-11-4"></span>**[TR\_BSWMG\_00176] Modeling of tagged values as tagged value notes** dAlternatively to setting text into the value of a tagged value the desired text may be

To mark that the desired value text is found in the tagged value note the value of the

**[TR\_BSWMG\_00001] BSW Module Packages** dFor each basic software module a UML package (the "module package") shall be placed within the package structure

<span id="page-11-3"></span>**[TR\_BSWMG\_00002] Naming of BSW Module Packages** dThe name of the *module package* shall be the 'module abbreviation' as specified in the List of Basic Software

**Figure 2.1: Example of a module package**

12 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

according to the module's role in the Layered Software Architecture[\[1\]](#page-6-0).c*()*

put into the tagged value note.

<span id="page-11-1"></span>**2.4.1 Modules**

Modules[\[2\]](#page-6-1).c*()*

<span id="page-11-2"></span>**2.4.1.1 Packages**

tagged value shall be exactly the term **@note**.c*()*

<span id="page-11-0"></span>**2.4 Modeling of BSW Modules**

Model

**[TR\_BSWMG\_00003] BSW Module Components** dEach basic software module shall be modeled as an UML component with stereotype «module» (the "module compo-

<span id="page-12-2"></span>**[TR\_BSWMG\_00004] Naming of BSW Module components** dThe name of the *mod-*

**[TR\_BSWMG\_00036] BSW Module ID** dThe tagged value "bsw.moduleId" shall be set

**[TR\_BSWMG\_00005] Location of BSW Module components** dEach *module component* shall be modeled as a top-level element of its containing module package.c

**[TR\_BSWMG\_00094] SWS Item ID of the Mandatory Interfaces table of the module** dThe tagged value "bsw.mandatory.swsItemId" is used to specify the SWS Item ID

**[TR\_BSWMG\_00095] Up-traces of the Mandatory Interfaces table of the module** dThe tagged value "bsw.mandatory.traceRefs" is used to specify up-traces to require-

**[TR\_BSWMG\_00096] SWS Item ID of the Optional Interfaces table of the module** dThe tagged value "bsw.optional.swsItemId" is used to specify the SWS Item ID of a

**[TR\_BSWMG\_00097] Up-traces of the Optional Interfaces table of the module** dThe tagged value "bsw.optional.traceRefs" is used to specify up-traces to require-

**[TR\_BSWMG\_00098] SWS Item ID of the Imported Types table of the module** dThe tagged value "bsw.importedTypes.swsItemId" is used to specify the SWS Item ID of a

**[TR\_BSWMG\_00099] Up-traces of the Imported Types table of the module** dThe tagged value "bsw.importedTypes.traceRefs" is used to specify up-traces to require-

Module extensions serve to provide additional interfaces for specific modules (e.g. *TtCan* is a module extension to *Can*). They are particular in the way that on the one hand they are needed to provide the same module ID to the outside world as they are an optional part of the same module. On the other hand, they are decribed in a separate document (e.g. *SWS\_TTCANDriver* and *SWS\_CANDriver*) and therefore are best modeled in a separate module to make clear during the development of the AUTOSAR

13 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

to the module ID as specified in the List of Basic Software Modules[\[2\]](#page-6-1).c*()*

ments. Multiple requirement IDs have to be separated by a comma.c*()*

ments. Multiple requirement IDs have to be separated by a comma.c*()*

ments. Multiple requirement IDs have to be separated by a comma.c*()*

*ule component* shall be the 'module abbreviation'[\[2\]](#page-6-1).c*()*

<span id="page-12-0"></span>**2.4.1.2 Components**

of a API function.c*()*

API function.c*()*

API function.c*()*

<span id="page-12-1"></span>**2.4.1.3 Module Extensions**

Standard: which part belongs to which document.

nent").c*()*

*()*

Model

It follows from the sections before (in particular [\[TR\\_BSWMG\\_00002\]](#page-11-3) and [\[TR\\_BSWMG\\_00004\]](#page-12-2)) that BSW modules shall be modeled as a component named

This rule cannot be applied here if the module and its extension shall be kept distinguishable. Clearly, the component of a module extension needs to be named as the module to ensure that e.g. it is correctly in UML diagrams that are exported and visible to the outside world. Hence, the only place to distinguish the extension from the

<span id="page-13-2"></span>**[TR\_BSWMG\_00183] BSW Module Extensions** dA BSW Module Extension shall be modelled as BSW Module with the same name as the extended module. The module package shall be named as the abbreviation of the BSW Module Extension according to [\[TR\\_BSWMG\\_00002\]](#page-11-3). In particular, [\[TR\\_BSWMG\\_00004\]](#page-12-2) does not apply to this

<span id="page-13-3"></span>**[TR\_BSWMG\_00184] Explicit modeling of BSW Module Extensions** dTo make explicit that a component is a BSW Module Extension it shall be tagged with the tagged value bsw.extendsModule. The value of this tagged value shall be the name of

component module Can with tagged value bsw.extendsModule=Can

**[TR\_BSWMG\_00006] Component Diagrams** dThe module package shall contain a

**[TR\_BSWMG\_00007] Naming of Component Diagrams** dThe name of the component diagram shall be identical to the name of the *module component* (module abbre-

**[TR\_BSWMG\_00008] Content of Component Diagrams** dThe component diagram contains the module component as well as all of the module's interface relationships.c

**[TR\_BSWMG\_00009] Type Diagram** dIf a BSW module defines data types, its module package shall contain a "types diagram" (Enterprise Architect: UML Class Diagram).c

14 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

"component diagram" (Enterprise Architect: UML Component Diagram).c*()*

module is the package name. The following shall be modelled:

To conclude the example, the modelling of *TtCan* is

component module Can

<span id="page-13-0"></span>**2.4.1.4 Component Diagrams**

<span id="page-13-1"></span>**2.4.1.5 Type Diagrams**

equally to its parent package.

case.c*()*

extended module.c*()*

package Can

package TtCan

viation).c*()*

*()*

*()*

Model

**[TR\_BSWMG\_00010] Naming of Types Diagram** dThe name of the types diagram shall be the name of the *module component* followed by a space character followed by

**[TR\_BSWMG\_00011] Content of Types Diagram** dThe *types diagram* shall contain

An AUTOSAR BSW modules provides services to other BSW modules in the form of Csyntax functions. These functions are also the underlying implementation of AUTOSAR

This section explains how each such function is modeled in the form of an UML operation. Each operation is placed in an UML interface owned by the BSW module realizing

**[TR\_BSWMG\_00012] Function interfaces** dFor each function to be provided by a BSW module, an UML interface (the "function interface") shall be created in its module

**[TR\_BSWMG\_00013] Naming of function interfaces** dThe *function interface* shall have the same name as the actual function (depends on TR\_BSWMG\_00017,

**Figure 2.2: Naming example of a function interface**

**[TR\_BSWMG\_00014] API functions in component diagrams** dAPI functions shall

Note: The easiest way to achieve this is to drag the new Interface directly into the

**[TR\_BSWMG\_00015] Realization relationships** dThe BSW module providing the service shall have a directed "Realization" association to the interface. The association

Note: To differ associations from explanatory diagrams from generation relevant associations the stereotype «realize» has to be added to each generation relevant realize

15 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Types, e.g. FrTp Types.c*()*

<span id="page-14-0"></span>**2.4.2 Function interfaces**

TR\_BSWMG\_00030).c*()*

shall be stereotyped «realize».c*()*

association.

all types defined by the BSW module.c*()*

Services accessed by Software Components over the RTE.

package. The stereotype of the interface shall be "interface".c*()*

be visible in the providing BSW module's component diagram.c*()*

providing module's component diagram when creating the interface.

the service. This UML interface is hereinafter called Function interface.

Model

**Figure 2.3: Realization example of an interface**

**[TR\_BSWMG\_00016] API Functions** dThe function itself shall be modeled as an UML operation (the "operation") having one of the following stereotypes: «function», «sched-

**[TR\_BSWMG\_00017] Naming of API Functions** dThe name of the *operation* shall be

**[TR\_BSWMG\_00030] Name prefixes** dThe name of the *operation* shall be prefixed with the name of the realizing module (module abbreviation) followed by an underscore,

**[TR\_BSWMG\_00018] Location of Operations** dThe operation shall be placed into its

**[TR\_BSWMG\_00019] API Function documentation** dEach API function shall provide

**[TR\_BSWMG\_00034] "Return Type" field in operation** dThe operation's "Return Type" field shall be left empty. See TR\_BSWMG\_00023 for modeling return param-

**[TR\_BSWMG\_00024] Service ID** dThe tagged value "ServiceID" shall contain a service identifier (the 'Service ID') which shall be unique within the BSW module. The parameter is specified in hexadecimal notation using lowercase characters and shall

**[TR\_BSWMG\_00025] Reentrancy** dThe tagged value "Reentrant" shall determine whether the function needs to be implemented as reentrant or not. Allowed values are "Reentrant", "Non Reentrant", "Conditionally Reentrant". Reentrancy conditions shall not be in the scope of the BSW UML model; instead, they shall be moved into

16 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

individual SWS items (i.e.: "Non Reentrant for the same device.")c*()*

Note: EA provides a text-field called 'Notes' to take the operation's description.

i.e.: <Ma>\_<operation\_name> (*Ma = Module Abbreviation*)c*()*

<span id="page-15-0"></span>**2.4.3 API Functions**

the API function name.c*()*

a short description.c*()*

eters.c*()*

uled\_function», «callout», «callback».c*()*

corresponding provider's realized interface.c*()*

be padded to two hexadecimal digits, e.g. 0x0dc*()*

Model

**[TR\_BSWMG\_00026] Synchronicity** dThe tagged value "Synchronous" shall be set either to "Synchronous" or "Asynchronous". Some modules may specify additional

**[TR\_BSWMG\_00031] Alternative Anchor Name** dThe optional tagged value "aName" is used to specify an alternative anchor name for the operation to be used when generating html-references within the BSW artifacts. This alternative anchor name shall be used in cases where the default anchor name is not suitable for usage, i.e. because it exceeds the length limit for links in Word or it includes non-standard characters.c*()*

**[TR\_BSWMG\_00150] SWS Item ID of a API function** dThe tagged value

**[TR\_BSWMG\_00151] Up-traces of a API function** dThe tagged value "bsw.traceRefs" is used to specify up-traces to requirements. Multiple requirement IDs

**[TR\_BSWMG\_00140] Header File Reference of a API function** dThe tagged value "bsw.headerFile" is used to specify the header file where the API function is provided.c

**Figure 2.4: TaggedValues example of a API function**

**[TR\_BSWMG\_00037] Stereotype for Scheduled Functions** dScheduled Functions shall be modeled by setting the operation's stereotype to «scheduled\_function».c*()*

Note: The Schedule attribute of a Scheduled Function is not used in any artifact any

<span id="page-16-2"></span>**[TR\_BSWMG\_00020] Function Parameters** dThe function parameters shall have

17 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

mandatory entries for "Name", "Type", "Direction" and "Notes".c*()*

"bsw.swsItemId" is used to specify the SWS Item ID of a API function.c*()*

have to be separated by a comma.c*()*

<span id="page-16-0"></span>**2.4.3.1 Scheduled Functions**

<span id="page-16-1"></span>**2.4.4 API Function Parameters**

clauses.c*()*

*()*

more.

Model

<span id="page-17-0"></span>**[TR\_BSWMG\_00032] Parameter types** dThe parameter "Type" shall be one of the

<span id="page-17-1"></span>**[TR\_BSWMG\_00033] C-Style Pointers** dParameters may be modeled as C-Style

**[TR\_BSWMG\_00027] Mandatory pointers for output parameters** dParameters must

**[TR\_BSWMG\_00035] Mandatory constant types for pointers of input parameters** dPointer-type parameters of direction type "in", i.e. parameters that represent read-only structures or arrays, may prepend the parameter type with the const keyword. This enforces that the data pointed to by the parameter is read-only and will not be altered

<span id="page-17-2"></span>**[TR\_BSWMG\_00021] Parameter Direction** dThe parameter's direction type attribute

**[TR\_BSWMG\_00022] Parameter Description** dEach parameter shall provide a short

<span id="page-17-3"></span>**[TR\_BSWMG\_00023] Return Parameter** dIf the function's return type is not equal to void, the return value shall be modeled like an operation parameter with the following exceptions: It shall be the first parameter in the list. Additionally, it shall be the only parameter to have its "Direction" set to "return". The notes field shall concisely describe

**Figure 2.5: Parameter example of a API function**

**[TR\_BSWMG\_00129] Optional Parameters** dThe existence of a parameter may depend on the module configuration. In this case, the parameter shall have the stereotype

18 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Note: EA provides a textfield called 'Notes' to take the parameters description.

pointers by appending \* to the parameter type, e.g. PduInfoType\*c*()*

by the function. Example: const FrIf\_ConfigType\*c*()*

shall be set to one of the values in, out, inout, return.c*()*

be modeled as pointers if their "Direction" attribute is set to out or inout.c*()*

existing types defined in the BSW model.c*()*

description about its purpose.c*()*

the possible return values.c*()*

«optional».c*()*

Model

**[TR\_BSWMG\_00130] Multiplicity of Parameters** dA parameter with a given type may occur several times, where the multiplicity is specified by configuration. In this case,

Hint: Don't use the multiplicity button in the parameter edit mask to configure the mul-

**[TR\_BSWMG\_00131] Mutual Exclusive Variants of Parameters** dA parameter may appear in different variants within the same position of the function signature, where one specific variant will be selected by configuration. In this case, the parameter shall be modeled several times in all its possible variants and each variant of the parameter

Example: The parameter "buffer" of the Xfrm function "<Mip>\_<transformerId>" can be configured either as "inout" or "out". It therefore shall be modeled two times, one time with Direction "inout" and the second time with Direction "out". Since Enterprise Architect requires parameter names to be unique, the first parameter variant may be

Hint: All variants of a mutual exclusive parameter shall have the same name; the name

**Figure 2.6: Mutual Exclusive Parameter example of a API function**

In general AUTOSAR BSW modules require functions from the APIs of other BSW modules in order to fulfill their own functionality. The general modeling pattern of dependencies between one BSW module and another uses so called *function interfaces*:

19 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

the parameter shall have the stereotype «multiple».c*()*

named "buffer{inout}" and the second one "buffer{out}".

without the curly brackets (including the text) have to be the same.

shall have the stereotype «mutualexcl».c*()*

<span id="page-18-0"></span>**2.4.5 Module Dependencies**

<span id="page-18-1"></span>**2.4.5.1 Virtual Interfaces**

tiplicity.

Model

Due to the fact that dependencies between APIs have to be expressed on a single API level of detail, each API function requires a representation on module level. For this

In order to further enhance the expressiveness of the BSW module in UML diagrams, the concept of *function interfaces* is extended by *virtual interfaces*. *Virtual interfaces* are derived from *function interfaces* to merge a certain set of API functions. Recursive structures of *virtual interfaces* are also allowed, so a *virtual interface* is allowed to be derived from other *virtual interfaces*. This concept basically allows to reduce the number of visible module dependencies in diagrams, by e.g. providing a single *virtual*

**[TR\_BSWMG\_00028] Virtual Interfaces** dA *virtual interface* shall be modeled as an

**[TR\_BSWMG\_00041] Virtual Interface Contents** dA *virtual interface* shall inherit its

<span id="page-19-0"></span>**[TR\_BSWMG\_00182] Illustrating purpose of Virtual Interfaces** d*Virtual interfaces* have illustrating purpose only and shall be ignored during the functional processing of

20 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

*interface* per providing module, collecting all functions required by this module.

interface with the stereotype «interface» (just like a normal interface).c*()*

functions from the realizer's function interfaces.c*()*

the model.c*()*

purpose, the *function interfaces* have been introduced (see [2.4.2\)](#page-14-0).

Model

**Figure 2.7: Virtual interfaces example for displaying optional interfaces**

**[TR\_BSWMG\_00043] Stereotype for Mandatory Dependencies on Interfaces** dThe user module shall have dependencies with stereotype «mandatory» to all its mandatory

**[TR\_BSWMG\_00044] Mandatory Dependencies** dAll *mandatory* dependencies held by a user module onto a provider module shall be modeled as exactly one virtual inter-

**[TR\_BSWMG\_00045] Naming of Mandatory Usage Collections** dThe virtual inter-

21 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

face shall have the name <user\_module>\_<provider\_module>\_Mandatory.c*()*

<span id="page-20-0"></span>**2.4.5.2 Mandatory Interfaces**

interfaces.c*()*

face.c*()*

Model

**[TR\_BSWMG\_00046] Stereotypes for Optional Dependencies on Interfaces** dThe user module shall have dependencies with stereotype «optional» to all its optional in-

**[TR\_BSWMG\_00047] Optional Dependencies** dAll *optional* dependencies held by a user module onto a provider module shall be modeled as exactly one virtual interface.c

**[TR\_BSWMG\_00048] Naming of Optional Usage Collections** dThe virtual interface

In some occasions the AUTOSAR BSW stack defines a number of interfaces which have basically the same function signature but slightly differ with regards to a modulespecific naming. In these cases, redundant definitions of interfaces shall be prevented by usage of only one interface definition, called a "Generic Interface". To define a specific realization and/or usage of such a "Generic Interface", a "Derived Generic Interface" shall be used. A "Derived Generic Interface" inherits from the generic interface definition and sets the module specific properties, such as name, specitem-ID,

The following modeling pattern shall be used for defining "Generic Interfaces" and "De-

**[TR\_BSWMG\_00061] Generic Interface Definition** dThe function definition shall be

<span id="page-21-3"></span>**[TR\_BSWMG\_00132] Generic Interface is abstract** dThis "generic interface" definition shall be considered abstract and not directly be referenced by any module.c*()*

<span id="page-21-4"></span>**[TR\_BSWMG\_00133] Generic Interface Function Definition** dA generic interface definition shall contain exactly one operation with stereotype «function\_blueprint».c*()*

<span id="page-21-2"></span>**[TR\_BSWMG\_00177] Generic Interface model location** dThe generic interface definition shall be located within the top-level package "Generic Elements" in sub-package

<span id="page-21-5"></span>**[TR\_BSWMG\_00134] Derived Generic Interface** dIn order to assign a derived generic interface to a generic interface definition, an interface stereotyped «derived\_generic\_interface» with a generalization association shall be modeled (targeting

<span id="page-21-6"></span>**[TR\_BSWMG\_00156] Derived Generic Interface contains no function** dA derived

22 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

placed into an UML interface having the stereotype «generic\_interface».c*()*

shall have the name <user\_module>\_<provider\_module>\_Optional.c*()*

<span id="page-21-0"></span>**2.4.5.3 Optional Interfaces**

<span id="page-21-1"></span>**2.4.6 Generic Interface**

rived Generic Interfaces":

"Generic Interfaces".c*()*

the generic interface definition).c*()*

generic interface shall not contain a function definition.c*()*

and headerfile.

terfaces.c*()*

*()*

Model

<span id="page-22-0"></span>**[TR\_BSWMG\_00062] Derived Generic Interface Name** dIn order to assign a concrete name to a function defined within a generic interface, the derived generic inter-

<span id="page-22-1"></span>**[TR\_BSWMG\_00178] Override the Derived Generic Interface Name** dIf a module uses a derived generic interface that is realized by another module, but requires a name different from the derived generic interface, another interface stereotyped «derived\_generic\_interface» with a generalization association shall be modeled (targeting the derived generic interface definition). This new interface shall override the name as

<span id="page-22-2"></span>**[TR\_BSWMG\_00179] Override Generic Interface Properties** dProperties of the generic interface that are modeled as tagged values may be overridden on a derived generic interface by applying those tagged values to the derived generic interface with

<span id="page-22-3"></span>**[TR\_BSWMG\_00180] Override Derived Generic Interface Properties** dProperties of the derived generic interface that are modeled as tagged values may be overridden on an interface with generalization association to the interface by applying those tagged

<span id="page-22-4"></span>**[TR\_BSWMG\_00181] Re-use existing interfaces as much as possible** dOnly when no derived generic interface with desired name and properties is already present in the

23 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

in [\[TR\\_BSWMG\\_00062\]](#page-22-0) and shall be referenced by the module.c*()*

face shall be named with the desired name.c*()*

values to the second interface with new values.c*()*

model, a new derived generic interface shall be created.c*()*

new values.c*()*

Model

«optional»

«mandatory»

«generic\_interface» **Transmit**

«derived\_generic\_interface»

**CanTp\_Transmit**

«realize»

**Figure 2.8: Generic Interface/Derived Generic Interface example**

In AUTOSAR, a "callback" is defined as functionality in an upper-layer BSW module that is called by a lower-layer module in order to provide notification as required[\[3\]](#page-6-2).

24 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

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

AUTOSAR CP R21-11

«derived\_generic\_interface»

**CanIf\_Transmit**

«derived\_generic\_interface» **<Provider:Lo>\_Transmit**

**Figure 2.9: Difference between a callback and a regular function call**

**[TR\_BSWMG\_00157] Callback definition** dCallback definitions shall be modeled as

**[TR\_BSWMG\_00158] Callback interface** dFor each callback to be called by a BSW module, an UML interface (the "function interface") shall be created in its module pack-

**[TR\_BSWMG\_00159] Naming of callback interfaces** dThe *callback interface* shall have the same name as the actual function (depends on TR\_BSWMG\_00017,

**[TR\_BSWMG\_00161] Callback function definition** dThe *callback interface* shall contain one function with stereotype «callback».c*()* The modeling of the function is de-

**[TR\_BSWMG\_00162] Callback function usage/call** dFor all callbacks a lower module can call, a dependency of stereotype «mandatory» or «optional» (target callback

**[TR\_BSWMG\_00163] Callback function realization/implementation** dFor all callbacks a upper module implements, a realization of stereotype «realize» (target callback

**[TR\_BSWMG\_00164] Callback function realization/implementation** dEach callback interface shall be referenced by exactly ONE dependency of stereotype «mandatory»

25 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

interfaces) shall be modeled.c*()* See also chapter [2.4.5.2](#page-20-0) and [2.4.5.3.](#page-21-0)

<span id="page-24-0"></span>**2.4.7.1 Callback definition and usage (non Configurable Callback)**

UML operations and shall use the stereotype «callback».c*()*

age. The stereotype of the interface shall be «interface».c*()*

TR\_BSWMG\_00030).c*()*

scribed in chapter [2.4.3.](#page-15-0)

interfaces) shall be modeled.c*()*

Model

or «optional» or «configurable» (There is only one caller, but multiple implementation

**Figure 2.10: Example of a Callback definition and usage**

Lower-layer modules are caller of callbacks. Often, these modules can configure which actual instance of a callback definition will be called, i.e. which upper layer will be called in the callback situation. In the SWS the configurability of a callback is described in two parts: An API table for the configurable callback function including details like the callback signature and arguments, and the actual ECU configuration parameters

**Figure 2.11: Configurable Callback: The lower module have to be configured which im-**

26 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

can exit and will be assigned by configuration).c*()*

<span id="page-25-0"></span>**2.4.7.2 Configurable Callback definition and usage**

**plementation of an upper module will be called.**

described in chapter 10.

Model

**[TR\_BSWMG\_00059] Configurable Dependency** dA lower-layer module shall have dependencies with stereotype «configurable» to each of its configurable callback defi-

**[TR\_BSWMG\_00060] Target of a Configurable Dependency is a Generic Definition** dA lower-layer module shall have a generic callback definition as target of the

The naming of callback functions currently differs between BSW modules, and in particular between BSW stacks. Therefore, no definitive rules for naming patterns of callbacks can be stated here. However, as a guideline for adding new callback functions,

(1) Module abbreviation, followed by an underscore, followed by the callback function

(2) The literal string "User", followed by an underscore, followed by the callback function name. Additionally, the whole function name is put in angular brackets "<>" in order to

Similar to the definition of Generic Interfaces, it is possible to define Generic Interfaces for Callbacks. The purpose of a Callback Generic Interface is to serve as a one-time definition of a callback. The callback may then be referenced in different contexts, using different names in the contexts of different modules, and also varying in attributes like

**[TR\_BSWMG\_00049] Callback Generic Interface Definitions** dCallback definitions shall be modeled as UML operations and shall use the stereotype «callback» and

<span id="page-26-1"></span>**[TR\_BSWMG\_00050] Callback Generic Interface Name** dThe Callback definition

**[TR\_BSWMG\_00051] Callback Blueprint Interface placement** dEach callback blueprint definition shall be placed inside an UML interface having the same name

**[TR\_BSWMG\_00053] Callback Blueprint interface subpackage location** dWithin package "Generic Elements" the Callback Blueprint interface shall be placed in a sub

27 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

emphasize that this is just a placeholder for the real, configurable name.

nitions.c*()*

name.

Service ID.

«function\_blueprint».c*()*

• ComStack

• MemoryStack

• IoStack

c*()*

configurable dependency.c*()*

<span id="page-26-0"></span>**2.4.7.3 Callback Generic Interfaces**

name shall be set as in [\[TR\\_BSWMG\\_00062\]](#page-22-0).c*()*

as the contained operation with stereotype «generic\_interface».c*()*

package representing the BSW stack associated with the interface:

either one of the following patterns should be followed:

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

**[TR\_BSWMG\_00066] Simple Type Definition** dEach simple type definition, i.e. a type definition which is directly derived from another type or which defines a basic type like

**[TR\_BSWMG\_00067] Base Types vs. Derived Types** dA simple type definitions shall

28 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

either define a base type or be derived from another data type definition.c*()*

'int' shall be modeled as an UML Class with stereotype «type».c*()*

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

<span id="page-27-0"></span>**2.4.8 Data Type Definitions**

<span id="page-27-1"></span>**2.4.8.1 Simple Types**

«module»

«module» **CanNm**

«module» **PduR**

Model

**[TR\_BSWMG\_00068] Base Type Dependencies** dA base type shall not derive from

**[TR\_BSWMG\_00069] Derived Types Dependencies** dNormally, a derived type shall be derived from exactly only one other data type. However, if the type depends on platform or is configuration specific, it may be derived from more than one type.c*()*

**[TR\_BSWMG\_00071] Range** dIf a simple type has a restricted set of ranges, an attribute with stereotype «range» has to be created for each such range. The name of the attribute specifies the range label and the notes field describes the range.c*()* Example:

**[TR\_BSWMG\_00152] SWS Item ID of a type** dThe tagged value "bsw.swsItemId" is

**[TR\_BSWMG\_00153] Up-traces of a type** dThe tagged value "bsw.traceRefs" is used to specify up-traces to requirements. Multiple requirement IDs have to be separated by

**[TR\_BSWMG\_00141] Header File Reference of a type** dThe tagged value

**Figure 2.13: Simple type example**

**[TR\_BSWMG\_00072] Enumeration Definition** dEach type definition representing an enumeration shall be modeled as UML Class with stereotype «enumeration». It shall

**[TR\_BSWMG\_00073] Enumeration Literal Definition** dAll possible literals of the enumeration shall be modeled as attributes of this class. The order of the attributes from

**[TR\_BSWMG\_00074] Enumeration Literal Details** dThe following shall be respected

29 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

top to bottom shall represent the order of the enumeration specified.c*()*

"bsw.headerFile" is used to specify the header file where the type is provided.c*()*

Hint: "Name" is the name of the editing field in the EA edit mask.

used to specify the SWS Item ID of a API function.c*()*

another data type.c*()*

Name: "0..2^16-1"

a comma.c*()*

<span id="page-28-0"></span>**2.4.8.2 Enumerations**

for attributes:

be placed inside the interface specifying it.c*()*

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The Name field shall contain the literal name.

Model

• The field "Scope" shall be "Public".

• The field "Notes" shall contain the literal description.

value; in this case it shall be placed in the field "Initial Value".c*()*

**[TR\_BSWMG\_00075] Enumeration Literal Value** dLiterals may have a specified

**Figure 2.14: Enumeration example**

AUTOSAR defines a standard API return type that is being used throughout the BSW stack. It is also the only return type that can be used in ClientServer type Service

"Std\_ReturnType" is being defined in the SWS Standard Types [\[4\]](#page-6-3) ([SRS\_BSW\_00377]). Additionally, two standard values E\_OK and E\_NOT\_OK

If these two return values are not sufficient, a BSW module is allowed to define additional return values to be used with Std\_ReturnType. Such user defined values shall

**[TR\_BSWMG\_00089] Std\_ReturnType Extension Definition** dThe definition of a BSW module specific Std\_ReturnType extension shall be modeled as an UML Class

**[TR\_BSWMG\_00090] Std\_ReturnType Extension Name** dThe UML Class containing the Std\_ReturnType extensions shall be named <Ma>\_ReturnType (*Ma = Module*

**[TR\_BSWMG\_00091] Std\_ReturnType Extension Literal Definition** dAll BSW module specific possible return type extension literals shall be modeled as attributes of this class. The order of the attributes from top to bottom shall represent the order of the

**[TR\_BSWMG\_00092] Std\_ReturnType Extension Literal Details** dThe following

30 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

• The "Name" field shall contain the Std\_ReturnType extension literal name.

are defined which should normally be used with Std\_ReturnType.

be prefixed with the module prefix and can be in the range 0x02–0x3f.

fields shall be used for specifying the return type extension literals:

• The flag "Is Literal" shall be set.

<span id="page-29-0"></span>**2.4.8.3 Std\_ReturnType Extensions**

with stereotype «extra\_literals».c*()*

Interface Operations.

*Abbreviation*).c*()*

enumeration specified.c*()*

c*()*

Model

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The field "Notes" shall contain the description of the custom return value.

**[TR\_BSWMG\_00093] Std\_ReturnType Extension Literal Value** dCustom Std\_ReturnType values shall always be defined with a specified unsigned integer value larger than 1 (i.e. E\_NOT\_OK). The integral value shall be placed in the field

**Figure 2.15: Std\_ReturnType Extensions example**

In case multiple modules of a stack need to extend Std\_ReturnType in the same way, there is no need to define the extension separately for each module of the stack. The

**[TR\_BSWMG\_00173] Generic Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension specific to multiple modules shall be modeled as an UML

**[TR\_BSWMG\_00174] Generic Std\_ReturnType Extension is no Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension is no extension to be used by BSW modules directly. Therefore it shall not be in an realization relationship

**[TR\_BSWMG\_00175] Users of Generic Std\_ReturnType Extension** dThe definition of a BSW module specific Std\_ReturnType extension that has the literals as defined by Generic Std\_ReturnType Extension shall be modeled as an UML Class with stereotype

31 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Class with stereotypes «extra\_literals» and «generic\_type».c*()*

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall be set.

following modeling shall be applied:

to any BSW module.c*()*

c*()*

"Initial Value".c*()*

Model

«extra\_literals» and derived from that Generic Std\_ReturnType Extension. Apart from

Note that Std\_ReturnType Extensions derived from a Generic Std\_ReturnType Extension may define their own literals as well, in addition to the literals they derive from the

**[TR\_BSWMG\_00076] Structure Type Definition** dEach type definition representing a structure declaration shall be modeled as a UML Class with the stereotype «struc-

**[TR\_BSWMG\_00077] Structure Member Definition** dAll members of a structure shall be defined as attributes of this class. The ordering of the attributes shall be the same

**[TR\_BSWMG\_00078] Structure Member Details** dThe following shall be respected

**Figure 2.16: Structure example**

<span id="page-31-2"></span>**[TR\_BSWMG\_00185] Union Type Definition** dEach type definition representing a union declaration shall be modeled as a UML Class with the stereotype «union».c

<span id="page-31-3"></span>**[TR\_BSWMG\_00186] Union Member Definition** dAll members of a union shall be defined as attributes of this class. The ordering of the attributes shall be the same as

32 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

that it shall be modeled as a usual Std\_ReturnType Extension.c*()*

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

Generic Std\_ReturnType Extension.

as expected in the generated table.c*()*

<span id="page-31-0"></span>**2.4.8.4 Structures**

ture».c*()*

for attributes:

<span id="page-31-1"></span>**2.4.8.5 Unions**

expected in the generated table.c*()*

c*()*

*()*

Model

<span id="page-32-2"></span>**[TR\_BSWMG\_00187] Union Member Details** dThe following shall be respected for

<span id="page-32-3"></span>**[TR\_BSWMG\_00188] Function Pointer Type Definition** dEach type definition representing a function pointer declaration shall be modeled as a UML Class with the

<span id="page-32-4"></span>**[TR\_BSWMG\_00189] Function Pointer Function Definition** dThe signature of the anonymous function for the function pointer shall be modeled as operation within the UML Class representing the type definition. It shall be named equally to the UML Class

<span id="page-32-5"></span>**[TR\_BSWMG\_00190] Function Pointer Parameter Definition** dFunction parameters and return value for Function Pointers are optional and shall be modeled as for API Functions i.e. according to [\[TR\\_BSWMG\\_00020\]](#page-16-2), [\[TR\\_BSWMG\\_00032\]](#page-17-0),

Bitfield types represent an efficient way of encoding a number of independent variables within one type. This is done by breaking down the bitfield type into compartments of

One typical application is the implementation of independent boolean variables or "bit flags" (i.e. binary flags); each of these flags takes up one bit in the bitfield, and can be

However, Bitfields are not limited to bit flags: They can also contain one or more groups of bits that can be interpreted as a small-range enumeration type per group

Both use cases can be mixed and implemented in several instances within the same

The bitfield type can additionally define value literals in order to assign concrete mean-

33 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

bitfield type. The definition of the bitfield compartments is done using bitmasks.

[\[TR\\_BSWMG\\_00033\]](#page-17-1), [\[TR\\_BSWMG\\_00021\]](#page-17-2), [\[TR\\_BSWMG\\_00023\]](#page-17-3).c*()*

set to true or false independently of all other flags contained in the type.

individual bit flags or bit ranges containing a series of bits.

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

<span id="page-32-0"></span>**2.4.8.6 Function Pointers**

stereotype «functionpointer».c*()*

attributes:

c*()*

name.c*()*

<span id="page-32-1"></span>**2.4.8.7 Bitfields**

("bit range").

ing to the masked values.

Model

**[TR\_BSWMG\_00079] Bitfield Type Definition** dEach type definition representing a bitfield declaration shall be modeled as a UML Class with the stereotype «bitfield».c*()*

**[TR\_BSWMG\_00080] Bitfield: Bit Flag Definitions** dBinary "bit flags" shall be mod-

**[TR\_BSWMG\_00081] Bitfield: Bit Flag Value interpretation** dThe two possible values of "bit flags" shall always be interpreted as "TRUE" and "FALSE". In case a binary value shall be interpreted differently, it shall be modeled as a Bit Range (see below).c*()*

**[TR\_BSWMG\_00082] Bitfield: Bit Flag Details** dThe following shall be respected for

• The "Name" field shall contain the name of the bit flag. (ARXML: Short-Label of

• The field "Initial Value" shall contain the bit flag value either in hexadecimal (e.g.

**Figure 2.17: Bitfield bitflag example**

**[TR\_BSWMG\_00083] Bitfield: Bit Range Definitions** dBit Ranges are continuous bit regions containing one or more bits. Bit Ranges shall be modeled as attributes of the

**[TR\_BSWMG\_00084] Bitfield: Bit Range Details** dThe following shall be respected

• The "Name" field shall contain the name of the bit range. (ARXML: Short-Label)

34 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

eled as attributes of the bitfield type using the stereotype «bitflag».c*()*

0x10) or in binary (e.g. 0b00010000) representation.

• The field "Notes" shall describe the meaning of the bit flag.

Bit Flag attributes:

c*()*

CompuScale)

• The field "Type" shall be empty.

• The field "Alias" shall be empty.

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall not be set.

bitfiled type using the stereotype «bitrange>.c*()*

• The field "Type" shall be empty.

for Bit Range attributes:

• The field "Stereotype" shall be «bitflag».

Model

• The field "Initial Value" shall contain a bit mask representing the bit range, see

**[TR\_BSWMG\_00085] Bitfield: Bit Range Mask Value** dThe size and location of the bits used for the bit range shall be specified as a bitmask using either hexadecimal (e.g. 0x1c) or GCC binary notation, e.g. 0b00011100. This mask value shall be placed

**[TR\_BSWMG\_00086] Bitfield: Bit Mask and Bit Range Order** dThe order of the attributes from top to bottom shall be increasing with bit flag or bit mask values (i.e. the

**[TR\_BSWMG\_00087] Bitfield: Bit Range Value Definition** dA bit range can assume a number of different values. The meaning of these values shall be specified using

**[TR\_BSWMG\_00088] Bitfield: Bit Range Value Details** dEach bit range value spec-

Each group starts with the keyword "value.", followed by a number starting from '0',

• "value" (e.g.: value.0.value): Hexadecimal or binary value; this shall lie within the

• "description" (e.g.: value.0.description): Optional description of the value. Exam-

**Figure 2.18: Bitfield Bitflag and Bitrange combined example**

35 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

• "name" (e.g.: value.0.name): Name of the value. Example: "PHYS\_REQ"

below.

c*()*

c*()*

• The field "Stereotype" shall be «bitrange».

• The field "Notes" shall describe the meaning of the bit range.

• The field "Alias" shall be empty.

in the field "Initial Value".c*()*

value specified in field "Initial Value".c*()*

followed by one of three keywords.

ple: "physical request"

tagged values on the bitfield type's attributes.c*()*

ification consists of a group up to three tagged values.

range of one of the bit masks. Example: 0b00010000

• The field "Scope" shall be "Public".

• The flag "Is Literal" shall not be set.

Model

**Figure 2.19: Taggedvalues of the Bitrange "DTC\_CLASS"**

Many data types are configurable since they depend on the configuration of the basis software. Therefore so called "blueprint conditions" have been introduced into BSW

**[TR\_BSWMG\_00070] Derived Types Blueprint Conditions** dIf a type is derived from more than one other data type, the generalization dependency shall have a tagged value "Vh.BlueprintCondition" which specifies the exact conditions for selecting the as-

**[TR\_BSWMG\_00503] Blueprint Policies for CompuMethods** dTo define blueprint policies for a type's compu method the tagged value "Vh.compuMethod.BlueprintPolicy" with the legal values "not-modifiable", "list", or

The blueprint derivation guide shall be described by the tagged value

To explicitly set the maximal and minimal number of elements for a blueprint policy list the tagged values "Vh.compuMethod.BlueprintPolicy.maxElements" and

36 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

"Vh.compuMethod.BlueprintPolicy.DerivationGuide" or for multi-line guides by

• "Vh.compuMethod.BlueprintPolicy.DerivationGuide.1"

• "Vh.compuMethod.BlueprintPolicy.DerivationGuide.2"

"Vh.compuMethod.BlueprintPolicy.minElements" shall be used.c*()*

It is not applicable for blueprint policy not-modifiable.

<sup>3</sup> Vh.compuMethod.BlueprintPolicy.maxElements:

<sup>1</sup> Vh.compuMethod.BlueprintPolicy:

sociated data type. (e.g., Vh.BlueprintCondition = platform dependend)c*()*

<span id="page-35-0"></span>**2.4.8.8 Modeling of variability in data types**

model to express e.g. configurable inheritance.

"single" shall be used.

• ...

<sup>2</sup> list

Model

<sup>4</sup> 3

<sup>6</sup> 1

<sup>8</sup> 0x00 is locked

upper limit shall be used.c*()*

<sup>4</sup> min 0

7

<sup>6</sup> undefined

<sup>11</sup> max 254

<sup>13</sup> undefined

<sup>5</sup> Vh.compuMethod.BlueprintPolicy.minElements:

<sup>10</sup> 0x01...0x3F is configuration dependent

and "Vh.dataConstr.upperLimit.value" shall be used.c*()*

"Vh.dataConstr.upperLimit.blueprintValue" shall be used.c*()*

<sup>3</sup> Vh.dataConstr.lowerLimit.blueprintValue:

<sup>10</sup> Vh.dataConstr.upperLimit.blueprintValue:

using the tagged value "Vh.BlueprintCondition".c*()*

<sup>5</sup> Vh.dataConstr.lowerLimit.value:

<sup>12</sup> Vh.dataConstr.upperLimit.value:

<sup>1</sup> Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide:

IDs are in the range 0 .. 254;

<sup>8</sup> Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide:

IDs are in the range 0 .. 254;

name of the attribute have to be the namepattern e.g. ResetMode.c*()*

<sup>9</sup> For each user, a unique value must be defined at system

**[TR\_BSWMG\_00411] Configurable literals for Enumeration Types** dFor each BlueprintCondition delivering names of literals an attribute have to be defined. The

**[TR\_BSWMG\_00412] Configurable literals for Enumeration Types** dThe Blueprint-Condition delivering names of literals an attribute have to be defined on the attribute

**[TR\_BSWMG\_00413] Configurable literals for Enumeration Types** dThe value of configurable literals shall be defined on the attribute using the tagged value

37 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<sup>2</sup> For each user, a unique value must be defined at system

<sup>12</sup> 0x40...0xFF is Reserved by Document

<sup>7</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.1:

<sup>9</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.2:

<sup>11</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.3:

**[TR\_BSWMG\_00504] Blueprint Policies for DataContraints** dTo define blueprint policies for a type's data constr the tagged value "Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide" for the lower limit and the tagged value "Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide" for the

**[TR\_BSWMG\_00505] Blueprint Policies for DataContraints explicit limits** dTo explicitly set the lower and upper limit the tagged values "Vh.dataConstr.lowerLimit.value"

**[TR\_BSWMG\_00506] Blueprint Policies for DataContraints explicit blueprintValues** dTo explicitly set the lower and upper blueprint-Value the tagged values "Vh.dataConstr.lowerLimit.blueprintValue" and

generation time. Maximum number of users is 255. Legal user

generation time. Maximum number of users is 255. Legal user

Model

"Vh.BlueprintValue". The value field shall be set to the variable used in tagged value

Example of configurable literals for an enumeration type (EcuM\_ShutdownModeType): The literals of this data type is a union of configured EcuMResetModes and EcuM-SleepModes. Therefor two attribute have to be modeled containing the condition to get

<sup>5</sup> ResetMode = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/

EcuMFlexConfiguration/EcuMResetMode.EcuMResetModeId)}

EcuMCommonConfiguration/EcuMSleepMode.SHORT-NAME)}

Services are provided through ports. A port implements a port interface. A port interface can be a ClientServerInterface, a SenderReceiverInterface or a

A ClientServerInterface defines the available service operations. A service operation defines return, input and output parameters. Each service operation has a relationship to an existing api function (c function). Blueprints allow to configure things like

A SenderReceiverInterface defines DataElements. Each data element have to be

Note: To get a better understanding of the modeling, listing examples of the informal textual definition of service interfaces in AUTOSAR R4.0.3 SWS documents are used.

38 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

A ModeSwitchInterface defines modes within a ModeDeclarationGroup.

If you are not familiar with this old definition, please ignore these listings.

EcuMCommonConfiguration/EcuMSleepMode.EcuMSleepModeId)}

the literals names and the condition to get the IDs for the literals.

EcuMResetMode.SHORT-NAME)}

<sup>5</sup> SleepMode = {ecuc(EcuM/EcuMConfiguration/

<sup>7</sup> SleepModeId = {ecuc(EcuM/EcuMConfiguration/

<sup>7</sup> ResetModeId = {256 + ecuc(EcuM/EcuMConfiguration/

"Vh.BlueprintValue".c*()*

3

3

<sup>1</sup> Attribute name: {ResetMode} <sup>2</sup> Attribute value: {ResetModeId}

<sup>1</sup> Attribute name: {SleepMode} <sup>2</sup> Attribute value : {SleepModeId}

<sup>4</sup> Vh.BlueprintCondition:

<span id="page-37-0"></span>**2.4.9 Modeling of services (MoS)**

<sup>6</sup> Vh.BlueprintValue:

ModeSwitchInterface.

parameters, services, ...

linked to a data type.

<sup>4</sup> Vh.BlueprintCondition:

<sup>6</sup> Vh.BlueprintValue:

Model

<span id="page-38-0"></span>**2.4.9.1 Modeling of Client Server Interfaces**

in AUTOSAR R4.0.3 SWS documents.

PossibleErrors {

 

};

//

);

);

);

};

HashStart (

HashUpdate (

HashFinish (

ClientServerInterface Csm\_Hash {

//containing operations

//ERR is not a parameter

 CSM\_E\_NOT\_OK = 1 CSM\_E\_BUSY = 2 CSM\_E\_SMALL\_BUFFER = 3

The following listing shows the old syntax of modeling / defining ClientServerInterface

// errors assisioated with the ProtInterface

//parameter kinds can be IN, OUT and INOUT

IN HashDataBuffer dataBuffer,

 OUT HashResultBuffer resultBuffer, INOUT HashLengthBuffer resultLength, IN boolean TruncationIsAllowed,

ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

 IN uint32 dataLength, ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

// -> should be a associated error to an operation

ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY, CSM\_E\_SMALL\_BUFFER)

39 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

**Figure 2.20: Schematic overview of Client Server Interfaces**

**[TR\_BSWMG\_00160] MoS** dAll additional elements of service modeling shall be placed in a package "ARInterfaces". This packages shall be a child package of the

**[TR\_BSWMG\_00100] MoS Port** dA port shall be modeled as an UML port having one of the following stereotype «RPortPrototype», «PPortPrototype», «PRPortPrototype».

**[TR\_BSWMG\_00101] MoS Port** dThe port interface, that the port implements, shall be modeled as a dependency of stereotype «abswRequires» to a ClientServerInterface,

**[TR\_BSWMG\_00102] MoS Port Interface** dA port interface shall be modeled as a class of stereotype «ClientServerInterface», a «SenderReceiverInterface» or a «ModeSwitchInterface». The stereotype «ClientServerInterface» shall be used to model a Client Server Interface. The stereotype «SenderReceiverInterface» shall be used to model a Sender Receiver Interface. The stereotype «ModeSwitchInterface»

**[TR\_BSWMG\_00154] MoS Port Interface isService attribute** dThe value of the isService attribute of an interface is true by default. To set the attribute to false the tagged value "bsw.isService" shall be used. The value of the tagged value shall be

**[TR\_BSWMG\_00103] MoS ClientServerInterface** dThe operations defined through a Client Server Interface shall be modeled as a class of stereotype

40 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

«ClientServerOperation» per operation (for each operation a separate class).c*()*

The port shall be provided by the module component.c*()*

a SenderReceiverInterface or a ModeSwitchInterface.c*()*

shall be used to model a Mode Switch Interface.c*()*

module package.c*()*

"false".c*()*

Model

**[TR\_BSWMG\_00104] MoS ClientServerInterface** dThe relationship between ClientServerInterface and ClientServerOperation shall be modeled as an aggregation

**[TR\_BSWMG\_00105] MoS ClientServerOperation** dEach class of stereotype «ClientServerOperation» shall contain one operation with the same name as the

**[TR\_BSWMG\_00106] MoS ClientServerOperation** dThe parameters of an operation shall be modeled as parameters of the UML operation. «ClientServerOperation» Class

**[TR\_BSWMG\_00107] MoS ClientServerOperation** dThe parameter's "Kind" attribute

**[TR\_BSWMG\_00108] MoS ClientServerInterface** dFor each possible error a class of stereotype «ApplicationError» shall be created. The name of the class shall be the error abbreviation (e.g. E\_FORCE\_RCRRP). The error code shall be modeled as a public attribute. The name shall be ErrorCode and the error code shall be modeled as

**[TR\_BSWMG\_00109] MoS ClientServerInterface** dAll possible errors of a Client Server Interface shall be referenced by an aggregation of stereotype

**[TR\_BSWMG\_00110] MoS ClientServerOperation** dAll possible errors of a Client Server Interface Operation shall be referenced by a dependency of stereotype

**[TR\_BSWMG\_00111] MoS ClientServerOperation** dEach ClientServerOperation shall have a relationship to the corresponding bsw api function. So the relationship between ClientServerOperation and bsw api function (interface of the function) shall be modeled as a dependency of stereotype «abswMapping» (target bsw api function).c*()*

41 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

of stereotype «abswOperation» (target ClientServerOperation).c*()*

class.c*()*

initial value.c*()*

-> Operation -> Parameterc*()*

shall be set to one of the values 'in', 'out', 'inout'.c*()*

«abswPossibleError» (target ApplicationError).c*()*

«abswPossibleErrorRef» (target ApplicationError).c*()*

Model

**Figure 2.21: Example ClientServerInterface diagamm (CSI diagram)**

**[TR\_BSWMG\_00112] MoS ClientServerInterface** dFor each Client Server Interface a class diagram (CSI diagram) shall be created. The name of the diagramm shall be

**[TR\_BSWMG\_00113] MoS ClientServerInterface** dA CSI diagram shall contain the module, the ClientServerInterface, the Application Errors of the ClientServerInterface

42 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

the name of the Client Server Interface.c*()*

and the ClientServerOperations of the ClientServerInterface.c*()*

Model

**Figure 2.22: Example ClientServerInterface errors diagram (CSI errors diagram)**

**[TR\_BSWMG\_00114] MoS ClientServerInterface** dFor each Client Server Interface a class diagram (CSI errors diagram) shall be created. The name of the diagram shall

**[TR\_BSWMG\_00115] MoS ClientServerInterface** dA CSI errors diagram shall contain the Application Errors of the ClientServerInterface and the ClientServerOperations

**Figure 2.23: Example ClientServerInterface BSW mapping diagamm (CSI bsw mapping**

**[TR\_BSWMG\_00116] MoS ClientServerInterface** dFor each Client Server Interface a class diagram (CSI mapping diagram) shall be created. The name of the diagram shall be the name of the Client Server Interface concatenated with "\_BSWMapping".c

**[TR\_BSWMG\_00117] MoS ClientServerInterface** dA CSI errors diagram shall contain the ClientServerOperations of the ClientServerInterface and the corresponding

43 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

be the name of the Client Server Interface concatenated with "\_Error".c*()*

of the ClientServerInterface.c*()*

**diagram)**

bsw api interfaces.c*()*

*()*

Model

<span id="page-43-0"></span>**2.4.9.2 Modeling of Mode Switch Interfaces**

<sup>1</sup> ModeSwitchInterface WdgM\_IndividualMode {

in AUTOSAR R4.0.3 SWS documents.

<sup>2</sup> isService = true; <sup>3</sup> WdgMMode currentMode;

Corresponding ModeDeclarationGroup:

 { SUPERVISION\_OK, SUPERVISION\_FAILED, SUPERVISION\_EXPIRED, SUPERVISION\_STOPPED, SUPERVISION\_DEACTIVATED

<sup>1</sup> ModeDeclarationGroup WdgMMode {

<sup>8</sup> initialMode = SUPERVISION\_OK

<sup>4</sup> };

<sup>7</sup> }

<sup>9</sup> };

created.c*()*

The following listing shows the old syntax of modeling / defining ModeSwitchInterfaces

**Figure 2.24: Schematic overview of a Mode Switch Interfaces**

**[TR\_BSWMG\_00203] MoS ModeDeclarationGroup** dFor each ModeDeclarationGroup a class of stereotype «ModeDeclarationGroup» shall be

**[TR\_BSWMG\_00209] MoS ModeDeclarationGroup initialMode** dThe initial mode of the ModeDeclarationGroup shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be "initialMode", its initial

44 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

value shall be set to one of the ModeDeclarationGroup's defined modes.c*()*

Model

**[TR\_BSWMG\_00210] MoS ModeDeclarationGroup onTransitionValue** dA ModeDeclarationGroup's optional "onTransitionValue" shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be

**[TR\_BSWMG\_00204] MoS ModeDeclarationGroup Mode declarations** dThe modes of a ModeDeclarationGroup (e.g. SUPERVISION\_OK, SUPERVISION\_FAILED, ...) shall be modeled as a UML class of stereotype «ModeDeclaration». Each mode shall

**[TR\_BSWMG\_00211] MoS ModeDeclarationGroup Mode declaration integers** dIt is possible to assign concrete integer values to ModeDeclarations. In this case, the

**[TR\_BSWMG\_00212] MoS ModeDeclarationGroup category** dThe category of the ModeDeclarationGroup shall be inferred from the existing information in the following

• EXPLICIT\_ORDER if all of its associated ModeDeclaration attributes have a nu-

**[TR\_BSWMG\_00205] MoS ModeSwitchInterface** dThe relationship between ModeDeclarationGroup and the enumeration of modes shall be modeled as aggre-

**[TR\_BSWMG\_00206] MoS ModeSwitchInterface** dThe ModeSwitchInterface class shall be containing a public attribute with a reference name to the current ModeDeclarationGroup (e.g. currentMode). The type of the attribute shall be the

45 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

"onTransitionValue", its initial value shall be set to a positive integer.c*()*

mode attribute's initial value shall be set to a positive integer.c*()*

gation of stereotype «abswModeType» (target enumeration).c*()*

be the name of a public attribute.c*()*

merical value assigned to them.

• ALPHABETIC\_ORDER otherwise.

ModeDeclarationGroup.c*()*

way:

c*()*

Model

**Figure 2.25: Example of a Mode Switch Interface**

**[TR\_BSWMG\_00207] MoS ClientServerInterface** dFor each Mode Switch Interface a class diagram shall be created. The name of the diagramm shall be the name of the

**[TR\_BSWMG\_00208] MoS ClientServerInterface** dA Mode Switch Interface diagram shall contain the module, the ModeSwitchInterface, the ModeDeclarationGroup and

The following listing shows the old syntax of modeling / defining

46 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Mode Switch Interface.c*()*

the enumeration of the modes.c*()*

<sup>2</sup> isService = true;

<sup>2</sup> lowerLimit = 0; <sup>3</sup> upperLimit = 2;

<sup>4</sup> };

Corresponding Type:

<span id="page-45-0"></span>**2.4.9.3 Modeling of Sender Receiver Interfaces**

<sup>3</sup> AppModeRequestType requestedMode;

<sup>1</sup> ImplementationDataType AppModeRequestType {

SenderReceiverInterface in AUTOSAR R4.0.3 SWS documents. <sup>1</sup> SenderReceiverInterface AppModeRequestInterface {

Model

**Figure 2.26: Schematic overview of a Sender Receiver Interfaces**

**[TR\_BSWMG\_00301] MoS SenderReceiverInterface** dType of the sending/receiving data shall be modeled as a bsw api type or as a MoS type.c*()* See also chapter [2.4.8.](#page-27-0)

**[TR\_BSWMG\_00302] MoS SenderReceiverInterface** dThe SenderReceiverInterface class shall contain a public attribute with a reference name to the current sending/receiving Type (e.g. data). The type of the attribute shall be a valid type, see

**Figure 2.27: Example of a Sender Receiver Interface**

**[TR\_BSWMG\_00307] MoS SenderReceiverInterface** dFor each Sender Receiver Interface a class diagram shall be created. The name of the diagram shall be the name

47 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<sup>4</sup> };

TR\_BSWMG\_00301.c*()*

of the Mode Switch Interface.c*()*

Model

<span id="page-47-1"></span>**[TR\_BSWMG\_00308] MoS SenderReceiverInterface** dA Sender Receiver Interface diagram shall contain the module, the SenderReceiverInterface and the Type of the

The following listing shows examples of type definitions in the old syntax of modeling /

<sup>1</sup> //The data type DataPtr refers to an address and is defined as follows:

**[TR\_BSWMG\_00400] Mos Types** dValid stereotypes of types are «type», «array»,

**[TR\_BSWMG\_00403] MoS Array Types** dAn array type shall be modeled as a class of stereotype «array». To define the type of the array elements, a generalization rela-

**[TR\_BSWMG\_00409] MoS Array Types** dThe array size shall optionally be specified

**[TR\_BSWMG\_00404] MoS Pointer Types** dA pointer type shall be modeled as a class of stereotype «pointer». To define the type of the referenced data, a generalization

48 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<sup>7</sup> OUT uint8 OutBuffer[<DcmDspRequestControlOutBufferSize>], <sup>8</sup> IN uint8 InBuffer[<DcmDspRequestControlInBufferSize>],

<span id="page-47-0"></span>**2.4.9.4 Modeling of special Types in Service Interfaces**

Definition of arrays on arguments of ClientServerOperations: <sup>1</sup> ClientServerInterface Dcm\_RequestControlServices

defining types in AUTOSAR R4.0.3 SWS documents.

sending/receiving data.c*()*

<sup>3</sup> PossibleErrors { <sup>4</sup> E\_NOT\_OK = 1,

<sup>6</sup> RequestControl(

<sup>9</sup> ERR{E\_NOT\_OK });

Definition of pointer types:

<sup>2</sup> uint32\* DataLengthPtr;

<sup>2</sup> LOWER-LIMIT = 0; <sup>3</sup> UPPER-LIMIT = 255;

Definition of DataConstraints for simple types:

«pointer», «structure» and «eumeration».c*()*

tionship to the type shall be created.c*()*

using the tagged value "Vh.ArraySize".c*()*

relationship to the type shall be created.c*()*

<sup>1</sup> ImplementationDataType Dem\_DTCStatusMaskType {

A simple type shall be modeled as described in chapter [2.4.8.1.](#page-27-1)

A structure type shall be modeled as described in chapter [2.4.8.4.](#page-31-0)

An enumeration type shall be modeled as described in chapter [2.4.8.2.](#page-28-0)

<sup>2</sup> {

<sup>10</sup> }

<sup>4</sup> }

<sup>5</sup> };

Model

**Figure 2.28: Schematic overview of type definitions**

Many service interfaces are configurable since they depend on the configuration of the basis software. Therefore so called "blueprint conditions" have been introduced into BSW model to express e.g. that the existence of ports depends on the existence of

**2.4.9.5.1 Examples of defining of variability in AUTOSAR R4.0.3 SWS docu-**

The following listing shows examples of the old syntax of modeling / defining of variability in AUTOSAR R4.0.3 SWS documents. The variability was defined informal as

49 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

<span id="page-48-0"></span>**2.4.9.5 Modeling of variability of service interfaces**

specific EcuC parameters.

**ments**

comments.

Variability in Ports: <sup>1</sup> Service ComM Model

 { ...

 ... }

 { ...

}

...

 ... };

...

// port present for each channel

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

 //Request to application for synchronous comparing key //(DcmDspSecurityUsePort = USE\_SYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>], ERR{E\_NOT\_OK, E\_COMPARE\_KEY\_FAILED});

 //Request to application for asynchronous comparing key //(DcmDspSecurityUsePort = USE\_ASYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>],

Variability in provided client server operations parameters and types:

ERR{E\_NOT\_OK, E\_PENDING, E\_COMPARE\_KEY\_FAILED});

// <datatype> dataIn1,..., defines multiple parameters of

 IN <datatype> dataIn1,..., IN uint8 dataInN[( < DcmDspRoutineSignalLength of

 OUT <datatype> dataOut1,..., OUT uint8 dataOutN[( < DcmDspRoutineSignalLength of

DcmDspStartRoutineInSignal> +7)/8],

DcmDspStartRoutineOutSignal> +7)/8],

50 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

// uint8\* dataInN for the last parameter is a concrete

 OUT Dcm\_NegativeResponseCodeType ErrorCode, ERR{E\_NOT\_OK, DCM\_E\_PENDING, E\_FORCE\_RCRRP });

// there are NC channels;

Variability in provided client server operations:

ClientServerInterface Dcm\_SecurityAccess

IN Dcm\_OpStatusType OpStatus,

ClientServerInterface Dcm\_RoutineServices {

// type defined (not parameterized)

IN Dcm\_OpStatusType OpStatus,

INOUT uint16 currentDataLength,

// ProtInterface type and name

// a parameterized type

StartFlex(

Variability in provided interface type:

ClientServerInterface DataServices:

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560);

Model

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

**[TR\_BSWMG\_00500] MoS Variability NamePattern (number of occurrences)** dIf the number of occurrences of e.g. a port is depending on a the occurrences of EcuC containers, the condition shall defined in tagged value "Vh.NamePattern.BlueprintPolicy.DerivationGuide" and the Namepattern shall be de-

**[TR\_BSWMG\_00501] MoS Variability (existence)** dTo define variability of e.g. a port

**[TR\_BSWMG\_00502] MoS Variability multiple conditions** dTo define multiple conditions on e.g. a port, '.' + number shall be append to the tagged value name e.g.

<sup>2</sup> {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

**[TR\_BSWMG\_00507] MoS port interface reference is configurable** dIf the reference to a port interface is configurable by EcuC the tagged value

<sup>2</sup> {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/ BswMModeRequestSource/BswMSwcModeNotification.

**[TR\_BSWMG\_00155] MoS Port Interface configurable isService attribute** dIf the value of the isService attribute depends on a EcuC parameter the tagged value "Vh.isService.BlueprintPolicy.DerivationGuide" shall be used. The value of the tagged

51 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

value shall be set to the blueprint condition referencing the EcuC parameter.c*()*

BswMSwcModeNotificationModeDeclarationGroupPrototypeRef)}.

<sup>1</sup> SenderReceiver DataServices:

fined in tagged value "Vh.NamePattern".c*()*

"Vh.BlueprintCondition.1".c*()*

Variability example of a port:

<sup>5</sup> Vh.NamePattern: <sup>6</sup> CL\_{Name}

<sup>1</sup> Vh.BlueprintCondition:

to USE\_DATA\_SENDER\_RECEIVER):

**2.4.9.5.2 Modeling of variability in BSW UML model**

the tagged value "Vh.BlueprintCondition" shall be used.c*()*

<sup>3</sup> Vh.NamePattern.BlueprintPolicy.DerivationGuide:

<sup>4</sup> Name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

"Vh.InterfaceRef.BlueprintPolicy.DerivationGuide" shall be used.c*()*

<sup>1</sup> Vh.InterfaceRef.BlueprintPolicy.DerivationGuide:

parent

Configurable interface reference of a port (BswM modeNotificationPort):

2

follows if ClientServer interface is used (DcmDspDataUsePort set to USE\_DATA\_SYNCH\_CLIENT\_SERVER or USE\_DATA\_ASYNCH\_CLIENT\_SERVER):

follows if SenderReceiver interface is used (DcmDspDataUsePort set

Model

<span id="page-51-0"></span>**2.4.9.6 Modeling of PortAPIOptions and PortDefinedArgumentValues**

<module>/ARInterfaces/<affected interfaces>.c*()*

provided ClientServerInterface operations.c*()*

{ecuc(some/ecuc/param/dataTypeRef)}"c*()*

"{ecuc(some/ecuc/param/value)}".c*()*

«abswPortRef».c*()*

parameter name.c*()*

valid data type itself.c*()*

**[TR\_BSWMG\_00118] MoS PortAPIOption** dA PortAPIOption shall be modeled as an UML class of stereotype «PortAPIOption». The class shall be placed in the package

**[TR\_BSWMG\_00119] MoS PortAPIOption Name** dThe name of the PortAPIOption class shall be composed of the port name followed by underscore followed by literal

**[TR\_BSWMG\_00120] MoS PortAPIOption reference to Port** dThe «PortAPIOption» class shall reference its affected port using a dependency with stereotype

**[TR\_BSWMG\_00121] MoS PortDefinedArgumentValue** dPort Defined Argument Val-

**[TR\_BSWMG\_00122] MoS PortDefinedArgumentValue Stereotype** dThe attribute representing the Port Defined Argument Value shall have the stereotype «PDAV».c*()*

**[TR\_BSWMG\_00123] MoS PortDefinedArgumentValue Order** dIf a port uses more than one Port Defined Argument Values, the attribute order within the «PortAPIOption» class shall reflect the argument order in the BSW functions associated with the port's

**[TR\_BSWMG\_00124] MoS PortDefinedArgumentValue Name** dThe Port Defined Argument Value attribute's 'Name' field shall match the corresponding BSW-functions'

**[TR\_BSWMG\_00125] MoS PortDefinedArgumentValue fixed Type (nonconfigurable)** dIf the Port Defined Argument Value is of a fixed type, i.e. it is not configurable by an EcuC parameter, the attribute's 'Type' field shall reference a

**[TR\_BSWMG\_00126] MoS PortDefinedArgumentValue configurable Type** dIf the Port Defined Argument Value's type is configurable by an EcuC parameter, the 'Type' field shall be set to the literal string {DataType}. The curly braces indicate that "DataType" is treated as a place holder for the EcuC-configured type rather than a

**[TR\_BSWMG\_00127] MoS PortDefinedArgumentValue Type Configuration by EcuC** dIf the Port Defined Argument Value's type is configurable by an EcuC parameter, the EcuC configuration dependency shall be expressed by a tagged value attached to the attribute: Tag "TypeRef", Value: "DataType =

**[TR\_BSWMG\_00128] MoS PortDefinedArgumentValue Value Configuration by EcuC** dIf the Port Defined Argument Value's "value" is configurable by an EcuC parameter, the EcuC configuration dependency shall be expressed by a tagged value attached to the attribute: Tag: "Vh.Value.BlueprintPolicy.DerivationGuide", Value:

52 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

valid type that is either modeled as a BSW API type or as an MoS type.c*()*

string "PortAPIOption", e.g. "Func\_PortAPIOption" for a port named "Func".c*()*

ues shall be modeled as attributes of a «PortAPIOption» class.c*()*

Model

**Figure 2.29: PortAPIOption example for module Fim ClientServerInterface ControlFunc-**

**[TR\_BSWMG\_00165] EC model location** dAll additional elements of error classification modeling shall be placed in a package "ErrorClassification". This packages shall

<span id="page-52-1"></span>**[TR\_BSWMG\_00166] EC error set modeling** dFor each kind of errors a module uses a class stereotyped ErrorSet shall be created and aggregated by the module

component. The classes shall be named after the kind of errors they represent:

Note: Only the error sets that are actually used by the module shall be modeled.

53 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

**tionAvailable**

<span id="page-52-0"></span>**2.4.10 Modeling of Error classification**

be a child package of the module package.c*()*

• Development Errors

• Runtime Errors

• Transient Faults

c*()*

Model

**[TR\_BSWMG\_00167] EC SWS Item ID of an error set** dThe tagged value

**[TR\_BSWMG\_00168] EC Up-traces of an error set** dThe tagged value "bsw.traceRefs" is used to specify up-traces to requirements for an error set. Multi-

<span id="page-53-2"></span>**[TR\_BSWMG\_00169] EC Development Error modeling** dA Development Error shall be modeled as class stereotyped DevelopmentError aggregated at the

<span id="page-53-3"></span>**[TR\_BSWMG\_00170] EC Runtime Error modeling** dA Runtime Error shall be modeled as class stereotyped RuntimeError aggregated at the ErrorSet

<span id="page-53-4"></span>**[TR\_BSWMG\_00171] EC Transient Fault modeling** dA Transient Fault shall be modeled as class stereotyped TransientFault aggregated at the ErrorSet

**[TR\_BSWMG\_00172] EC Specific Modeling of Errors** dAny Error modeled as in [\[TR\\_BSWMG\\_00169\]](#page-53-2), [\[TR\\_BSWMG\\_00170\]](#page-53-3), [\[TR\\_BSWMG\\_00171\]](#page-53-4) shall be named after the desired error name. It shall contain an attribute ErrorCode, which shall have the initial value set to the desired error value. The description of the class shall be the

**[TR\_BSWMG\_00600] Header File Diagram** dThe module package shall contain a

**[TR\_BSWMG\_00601] Naming of Header File Diagram** dThe name of the header file diagram shall be the name of the *module component* followed by \_header, e.g.

**[TR\_BSWMG\_00602] Header and Source Code Artifacts** dDocument artifacts shall be declared either as header or source file using the stereotypes «header» and

**[TR\_BSWMG\_00603] Document Artifact Location** dDocument artifacts shall be

**[TR\_BSWMG\_00604] Include Dependency** dDocument artifacts can include other artifacts using a dependency with stereotype «include». With the additional stereotype

54 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

*header file diagram* (Enterprise Architect: UML Component Diagram).c*()*

placed in the module package of the defining BSW module.c*()*

«optional», optional inclusion can be expressed.c*()*

ErrorSet named "DevelopmentErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-52-1)).c*()*

"bsw.swsItemId" is used to specify the SWS Item ID of an error set.c*()*

ple requirement IDs have to be separated by a comma.c*()*

named "RuntimeErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-52-1)).c*()*

named "TransientFaults" (see [\[TR\\_BSWMG\\_00166\]](#page-52-1)).c*()*

desired error description.c*()*

<span id="page-53-1"></span>**2.5.1 Header File Modeling**

<span id="page-53-0"></span>**2.5 Diagrams**

FrTp\_header.c*()*

«source».c*()*

Model

**[TR\_BSWMG\_00605] Optional Include Dependency** dOptional inclusion can be expressed by specifying the additional stereotype «optional» on an include dependency.c

**[TR\_BSWMG\_00901] Usage of Sequence Diagrams** dFor modeling interactions of

**[TR\_BSWMG\_00902] Location of Sequence Diagrams** dAll sequence diagrams

**[TR\_BSWMG\_00801] Usage of State Machine Diagrams** dFor modeling state dependencies within and between elements, state machine diagrams shall be used.c*()*

AUTOSAR introduced the possibility to attach life-cycle-related information to all (Referable) specification elements with the Life Cycle Concept in R4.1.1. In a nutshell, a LifeCycleInfo element can be created for a specification element to document

**[TR\_BSWMG\_00700] Model elements that support life cycle information** dIn the BSW model the following modeling elements shall be able to have life cycle information:

**[TR\_BSWMG\_00701] LifeCycleInfo information in model elements** dLife cycle in-

**[TR\_BSWMG\_00702] Valid tagged values for life cycle information on model elements** dThe following tagged values can be used to document life cycle information:

55 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

formation is represented by tagged values on the model element.c*()*

**atp.Status** A value from the official WP-M lifecycle definitions [\[6\]](#page-6-5)

**atp.StatusRevisionBegin** Beginning of applicability of LifeCycleInfo

**atp.StatusRevisionEnd** (optional) End of applicability of LifeCycleInfo

**atp.StatusComment** (optional) Explanatory comment

*()*

<span id="page-54-0"></span>**2.5.2 Sequence Diagrams**

<span id="page-54-1"></span>**2.5.3 State Machine Diagrams**

its life cycle state - see [\[5\]](#page-6-4), chapter 11.3.2.

• Type definitions

• API Functions

• Services

c*()*

different modules, sequence diagrams shall be used.c*()*

shall be placed within the "Interaction Views Package" package.c*()*

<span id="page-54-2"></span>**2.6 Support for Life Cycle concept in BSW Model**

Model

**atp.StatusUseInstead** (optional) The element that replaces an "obsolete" or a "re-

56 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

moved" model element

c*()*

Model

<span id="page-56-0"></span>**A History of Specification Items**

[\[TR\\_BSWMG\\_00177\]](#page-21-2) Generic Interface model location

[\[TR\\_BSWMG\\_00179\]](#page-22-2) Override Generic Interface Properties

[\[TR\\_BSWMG\\_00182\]](#page-19-0) Illustrating purpose of Virtual Interfaces

[\[TR\\_BSWMG\\_00183\]](#page-13-2) BSW Module Extensions

[\[TR\\_BSWMG\\_00188\]](#page-32-3) Function Pointer Type Definition [\[TR\\_BSWMG\\_00189\]](#page-32-4) Function Pointer Function Definition [\[TR\\_BSWMG\\_00190\]](#page-32-5) Function Pointer Parameter Definition

[\[TR\\_BSWMG\\_00308\]](#page-47-1) MoS SenderReceiverInterface

[\[TR\\_BSWMG\\_00050\]](#page-26-1) Callback Generic Interface Name [\[TR\\_BSWMG\\_00062\]](#page-22-0) Derived Generic Interface Name [\[TR\\_BSWMG\\_00132\]](#page-21-3) Generic Interface is abstract

[\[TR\\_BSWMG\\_00133\]](#page-21-4) Generic Interface Function Definition

[\[TR\\_BSWMG\\_00156\]](#page-21-6) Derived Generic Interface contains no function

[\[TR\\_BSWMG\\_00134\]](#page-21-5) Derived Generic Interface

[\[TR\\_BSWMG\\_00185\]](#page-31-2) Union Type Definition [\[TR\\_BSWMG\\_00186\]](#page-31-3) Union Member Definition [\[TR\\_BSWMG\\_00187\]](#page-32-2) Union Member Details

<span id="page-56-3"></span>**A.1.2 Changed Traceables in R21-11**

**Number Heading**

[\[TR\\_BSWMG\\_00176\]](#page-11-4) Modeling of tagged values as tagged value notes

[\[TR\\_BSWMG\\_00178\]](#page-22-1) Override the Derived Generic Interface Name

[\[TR\\_BSWMG\\_00180\]](#page-22-3) Override Derived Generic Interface Properties [\[TR\\_BSWMG\\_00181\]](#page-22-4) Re-use existing interfaces as much as possible

[\[TR\\_BSWMG\\_00184\]](#page-13-3) Explicit modeling of BSW Module Extensions

**AUTOSAR R21-11**

<span id="page-56-2"></span>**A.1.1 Added Traceables in R21-11**

**Number Heading**

<span id="page-56-1"></span>**A.1 Specification Item History of this Document according to**

**Table A.1: Added Traceables in R21-11**

**Table A.2: Changed Traceables in R21-11**

57 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

Model

<span id="page-57-0"></span>**A.1.3 Deleted Traceables in R21-11**

[TR\_BSWMG\_00029] Naming of Virtual Interface [TR\_BSWMG\_00039] Virtual Interface Multiplicity [TR\_BSWMG\_00040] Virtual Interface Location

[TR\_BSWMG\_00063] Provider Naming Scheme [TR\_BSWMG\_00064] User Naming Scheme

[TR\_BSWMG\_00042] No Mixed Usage of Function Interfaces and Virtual Interfaces

**Table A.3: Deleted Traceables in R21-11**

58 of 58 Document ID 117: AUTOSAR\_TR\_BSWUMLModelModelingGuide

[TR\_BSWMG\_00052] Callback Blueprint interface model location

[TR\_BSWMG\_00065] User-Configurable Naming Scheme

[TR\_BSWMG\_0308] MoS SenderReceiverInterface

**Number Heading**

Model