• restructured chapters of the document

• removed modeling of "Transient Faults"

• support to mark model elements as externally modelled (i.e. use definition

• support to mark ClientServerInterfaces

• introduced stereotype symbol for

• support for API functions with multiple

• described modeling of links from API functions to possible return values

• support for explicitly modeling dependencies between datatypes

([\[TR\\_BSWMG\\_00933\]](#page-59-0))

from other standards, see [\[TR\\_BSWMG\\_00930\]](#page-14-0))

as unmapped to any API ([\[TR\\_BSWMG\\_00932\]](#page-37-0))

symbol definitions

• described modeling of bsw.sequenceOffset

Service IDs

5

1 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Software EA UML Model

<span id="page-0-0"></span>**Document Title** Modeling Guidelines of Basic

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 117

Model

• described adapted package structure in

• added appendix with all supported stereotypes and tagged values

• clarified and simplified modeling of

• redesigned modeling of Generic

• redesigned modeling of Virtual

• described modeling of BSW Module

• described modeling of union datatypes

and function pointer datatypes

• described modeling of Generic Std\_ReturnType Extension

• described modeling of Development Errors, Runtime Errors, and Transient

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Changed Document Status from Final to

BSWUMLModel

bitrange in bitfields

Interfaces

Interfaces

Extensions

Faults

Technical Office • Removed obsolete elements.

Administration • Finalized for Release 4.1

5

2 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

• Editorial changes

• Editorial changes

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2018-04-17 4.4.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Model

• Modeling of header files has been

• Description of parameter modeling has

• Added description for range stereotype

• Document meta information extended

• Sequence diagram modeling clarified

• Change Requirements for function parameter and structure attributes

• Small layout adaptations made

• Usage of packages clarified

• Legal disclaimer revised

4

revised

been reworked

• Legal disclaimer revised

• Legal disclaimer revised

Administration

Administration

Administration

Administration

Administration • Initial release

3 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Model

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Model

[1 Introduction](#page-8-0) 9

[2 Modeling Guide](#page-11-0) 12

[2.1 Terminology](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Model Structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.3 Common modeling mechanisms](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.1 Modeling of element names](#page-12-1) . . . . . . . . . . . . . . . . . . . . 13 [2.3.2 Modeling of Tagged Values](#page-12-2) . . . . . . . . . . . . . . . . . . . . 13 [2.3.3 Modeling of predefined order of elements](#page-13-0) . . . . . . . . . . . . 14 [2.3.4 Modeling of elements with an external specification](#page-14-1) . . . . . . 15 [2.4 Modeling of BSW Modules](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.1 Packages](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.2 Components](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.4.3 Module Extensions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.4.4 Component Diagrams](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [2.4.5 Type Diagrams](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.5 Modeling of API Functions](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.5.1 Scheduled Functions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [2.5.2 API Function Parameters](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [2.5.3 Generic Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [2.5.4 Callback Notifications](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [2.5.4.1 Callback definition and usage \(non Configurable](#page-27-0)

[Callback\)](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[2.5.4.2 Configurable Callback definition and usage](#page-28-0) . . . . . . 29 [2.5.4.3 Callback Generic Interfaces](#page-30-0) . . . . . . . . . . . . . . . 31

[2.6 Module Dependencies](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.6.1 Virtual Interfaces](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.6.2 Mandatory Interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [2.6.3 Optional Interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.6.4 Illustrative Dependencies](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35

5 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[1.1 Artifacts](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.1 Header Files](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.2 Imported Type Definitions](#page-8-3) . . . . . . . . . . . . . . . . . . . . . 9 [1.1.3 Type Definitions](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.4 Function Definitions](#page-8-5) . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.1.5 Callback Notifications](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.6 Scheduled Functions](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.7 Mandatory Interfaces](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.8 Optional Interfaces](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.9 Configurable Interfaces](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . 10 [1.1.10 Sequence Diagrams](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.1.11 Various Diagrams](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.1.12 Modeling of services](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.1.13 Error classification](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

Model

[2.7 Modeling of Service Interfaces](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.7.1 Client Server Interfaces](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [2.7.2 Mode Switch Interfaces](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [2.7.3 Sender Receiver Interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [2.7.4 Ports \(with PortAPIOptions and PortDefinedArgumentValues\)](#page-44-0) . 45 [2.8 Data Type Definitions](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.8.1 Simple Types](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [2.8.2 Enumerations](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.8.3 Std\\_ReturnType Extensions](#page-51-0) . . . . . . . . . . . . . . . . . . . 52 [2.8.4 Symbols \(#define\)](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [2.8.5 Arrays](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [2.8.6 Structures](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [2.8.7 Unions](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [2.8.8 Pointer Types](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [2.8.9 Function Pointers](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.8.10 Bitfields](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.8.11 Implicit Dependencies between Data Types](#page-58-0) . . . . . . . . . . . 59 [2.8.12 References to Data Types](#page-59-1) . . . . . . . . . . . . . . . . . . . . . 60 [2.9 Variability of model elements](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [2.9.1 Examples of defining of variability in AUTOSAR R4.0.3 SWS](#page-60-1)

[documents](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[2.9.2 Modeling of variability](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [2.10 Modeling of Error classification](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [2.11 Modeling of Life Cycle information](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [2.12 Diagrams](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [2.12.1 Header File Modeling](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . 69 [2.12.2 Sequence Diagrams](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [2.12.3 State Machine Diagrams](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70

[A Stereotypes and Tagged Values defined for the BSWUMLModel](#page-70-0) 71

[B History of Specification Items](#page-75-0) 76

[R24-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [B.1.1 Added Specification Items in R24-11](#page-75-2) . . . . . . . . . . . . . . . 76 [B.1.2 Changed Specification Items in R24-11](#page-75-3) . . . . . . . . . . . . . 76 [B.1.3 Deleted Specification Items in R24-11](#page-76-0) . . . . . . . . . . . . . . 77

[R23-11](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [B.2.1 Added Specification Items in R23-11](#page-76-2) . . . . . . . . . . . . . . . 77 [B.2.2 Changed Specification Items in R23-11](#page-77-0) . . . . . . . . . . . . . 78 [B.2.3 Deleted Specification Items in R23-11](#page-77-1) . . . . . . . . . . . . . . 78

[R22-11](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [B.3.1 Added Specification Items in R22-11](#page-77-3) . . . . . . . . . . . . . . . 78 [B.3.2 Changed Specification Items in R22-11](#page-78-0) . . . . . . . . . . . . . 79 [B.3.3 Deleted Specification Items in R22-11](#page-78-1) . . . . . . . . . . . . . . 79

[B.1 Specification Item History of this Document according to AUTOSAR](#page-75-1)

[B.2 Specification Item History of this Document according to AUTOSAR](#page-76-1)

[B.3 Specification Item History of this Document according to AUTOSAR](#page-77-2)

6 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Model

[B.4 Specification Item History of this Document according to AUTOSAR](#page-79-0)

7 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[R21-11](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [B.4.1 Added Specification Items in R21-11](#page-79-1) . . . . . . . . . . . . . . . 80 [B.4.2 Changed Specification Items in R21-11](#page-79-2) . . . . . . . . . . . . . 80 [B.4.3 Deleted Specification Items in R21-11](#page-80-0) . . . . . . . . . . . . . . 81

Model

**References**

<span id="page-7-1"></span>[2] Glossary

<span id="page-7-0"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-2"></span>[3] Specification of Standard Types

<span id="page-7-3"></span>[4] Generic Structure Template

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_FO\_MOD\_GeneralDefinitions

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<span id="page-7-4"></span>[5] Standardized M1 Models used for the Definition of AUTOSAR

8 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Model

This modeling guide describes the applied modeling techniques and rules, used to

The information contained in the BSW model is processed by the AUTOSAR Meta Model Tool (MMT) and provides a major input of the several Software Specifications (SWS) defined by AUTOSAR. In order to make the BSW model accessible by the MMT,

The main purpose of the AUTOSAR BSW UML model is keeping the 99+ documents synchronous with respect to file structure, provided and required interfaces, sequence diagrams, state machines etc. Therefore, all the relevant information is kept in the

The following artifacts are contributed to the SWS documents by the BSW UML model:

Chapter 5.1 of each SWS document contains the BSW module's file structure, in particular its file inclusion structure. Most modules' include file relationships have a similar structure, in fact some parts are actually identically modeled. Therefore, the Header File structure is being modeled using a class diagram, with stereotyped classes repre-

SWS chapter 8.1 contains a tabular list of imported types. This table is automatically

SWS chapter 8.2 contains detailed descriptions of all types defined within a given BSW

SWS chapter 8.3 contains a detailed description for each function provided by the BSW module. The description is presented in form of a table with a specific layout.

9 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

module. For details on the modeling of type definitions refer to section [2.8.](#page-46-0)

it is essential that the model observes the rules described in this document.

BSW model according to the modeling rules specified in chapter [2.](#page-11-0)

senting the source code- and header files; see section [2.12.1.](#page-68-1)

generated from the module dependency as explained in section [2.6.](#page-31-0)

specify the AUTOSAR Basic Software within a UML model.

<span id="page-8-0"></span>**1 Introduction**

<span id="page-8-1"></span>**1.1 Artifacts**

<span id="page-8-2"></span>**1.1.1 Header Files**

<span id="page-8-3"></span>**1.1.2 Imported Type Definitions**

<span id="page-8-4"></span>**1.1.3 Type Definitions**

<span id="page-8-5"></span>**1.1.4 Function Definitions**

Model

The individual fields of the table are filled from the API function definitions according to

Very similar to the Function Definitions, SWS chapter 8.4 contains the callback definitions the BSW module provides. These are callbacks which will be called by other BSW modules, where the lower layer module is typically the caller. A table for each callback notification will be generated for a module's specified callbacks according to

Scheduled Functions are described in SWS chapter 8.5. The definition of scheduled

SWS chapter 8.6.1 contains a list of "mandatory interfaces" expected by the module. The list is generated from the BSW UML model according to the mandatory dependen-

Similarly, the list of "optional interfaces" contained in SWS chapter 8.6.2 is generated from the BSW UML model according to the optional dependencies as described in

SWS Chapter 8.6.3 contains a BSW module's "Configurable Interfaces". These are interfaces whose called function name can be configured using ECU configuration parameters. In AUTOSAR, these are typically used for issuing callback notifications, i.e. the module owning the configurable interface uses it to notify a (configurable) upper layer module's callback. In other words the module defining a "Configurable Interface" calls an other module that implements these interface definition. A table for each callback notification will be generated for a module's specified callbacks according to

10 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

functions in the BSW UML model is described in section [2.5.1.](#page-20-0)

section [2.5.](#page-17-2)

section [2.5.4.](#page-26-0)

<span id="page-9-0"></span>**1.1.5 Callback Notifications**

<span id="page-9-1"></span>**1.1.6 Scheduled Functions**

<span id="page-9-2"></span>**1.1.7 Mandatory Interfaces**

cies as described in section [2.6.2.](#page-33-0)

<span id="page-9-3"></span>**1.1.8 Optional Interfaces**

<span id="page-9-4"></span>**1.1.9 Configurable Interfaces**

section [2.6.3.](#page-34-0)

section [2.5.4.2.](#page-28-0)

Model

In order to visualize the interaction of a BSW module with other modules, SWS Chapter 9 contains UML Sequence Diagrams for the module's typical use cases. In order to keep such Sequence Diagrams consistent between different modules within the AUTOSAR BSW stack, they are also modeled within the BSW UML model. The diagrams are being exported to image files by the mmt tool; they are then being included by the SWS document files. For the detailed modeling guidelines see section [2.12.2.](#page-69-0)

The SWS documents of various BSW modules use additional UML diagrams e.g. for either specifying core functionality, or for additionally illustrating dependencies between modules. Some concrete examples are the various state machines used throughout the AUTOSAR BSW stack, for example in the CAN State Manager or in COM manager. Whenever possible, such diagrams should also be modeled in the BSW UML model. This ensures that the sources of the document diagrams will not get lost, and also

BSW Modules belonging to the Service Layer of the AUTOSAR Basic Software Architecture may offer their services in the form of AUTOSAR Service Interfaces. AUTOSAR Service Interfaces are described in terms of the Software Component Template rather than C-language interfaces, and they come in different flavors, e.g. ClientServerInterface, SenderReceiverInterface, ModeSwitchInterface. Consequently, their properties require a different style of modeling than the standard BSW API func-

The SWS chapter "Error classification" (usually located within SWS chapter 7) contains

11 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

facilitates their maintenance and keeping a uniform modeling style.

tions. Modeling of AUTOSAR services is described in section [2.7.](#page-34-2)

detailed descriptions of all error codes the module uses for

For details on the modeling of these errors refer to section [2.10.](#page-66-0)

<span id="page-10-0"></span>**1.1.10 Sequence Diagrams**

<span id="page-10-1"></span>**1.1.11 Various Diagrams**

<span id="page-10-2"></span>**1.1.12 Modeling of services**

<span id="page-10-3"></span>**1.1.13 Error classification**

• Development Errors

• Runtime Errors

Model

This Chapter contains the modeling rules that shall be followed when modeling AUTOSAR BSW artifacts within the BSW UML model. It is important that these rules are used consistently throught the model for the following reasons: The model stays readable, additions and modifications are done in a reproducible way preventing the duplication of elements, and most importantly, the automated artifact generation using

The agreed tool for UML modeling in AUTOSAR is *Enterprise Architect* by Sparx Systems. Accordingly the BSW model is being maintained using Enterprise Architect version 7.5 and above. This guide focusses on modeling techniques rather than tools, therefore this document strives to describe the concepts in terms of UML. Nevertheless, in order to be precise, sometimes terms specific to Enterprise Architect are used.

The root structure of the BSW UML model consists of the following packages:

**ReadMe:** Contains diagrams providing version number, known limitations and dis-

**Interaction Views:** Contains sequence charts for modeling interactions of different modules. Only sequence diagrams shall be placed into this packages. The modules

**SoftwarePackages:** Contains the BSW modules definitions including interfaces and type definitions. Moreover state and header diagrams are modelled here. The modules

**Documentation Drawings:** Used for additional illustrations of the BSW modules and

**Specification Diagrams:** Used for diagrams that shall explicitly be exported as SWS Items i.e. as normative part of the AUTOSAR Specification. Diagrams here are exported in a way that allows relevant changes (non-layout changes) to be tracked and documented. The following diagram types of the UML are supported in this package:

12 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

the MMT tool depends on nonambiguous modeling conventions.

<span id="page-11-0"></span>**2 Modeling Guide**

<span id="page-11-1"></span>**2.1 Terminology**

<span id="page-11-2"></span>**2.2 Model Structure**

are arranged by stack vertically.

are arranged by layer horizontally.

• Sequence charts

• Activity diagrams

• State diagrams

for state diagrams to be included into SWS documents.

claimer.

Model

<span id="page-12-0"></span>**2.3 Common modeling mechanisms**

Element names in the BSWUMLModel might be arbitrarily long, ambiguous, and contain various special characters e.g. for expressing different variants of an element.

• exporting elements to files with the file name containing the element name

• exporting elements to Blueprint files in ARXML format and cross-referencing to

<span id="page-12-5"></span>**[TR\_BSWMG\_00031] Alternative Anchor Name** dThe optional tagged value aName is used to specify an alternative anchor name for BSWUML elements intended for

This alternative anchor name shall be used in cases where the element name is not

• start with a letter, followed by only letters, numbers, and underscore characters

Whenever a tagged value in the BSWUML has a long value (more than 255 characters)

To mitigate this problem the following specification was introduced using tagged value

<span id="page-12-6"></span>**[TR\_BSWMG\_00176] Modeling of tagged values as tagged value notes** dAlternatively to setting text into the value of a tagged value the desired text may be

<span id="page-12-3"></span><sup>1</sup>The scope is dependent of the UML type of the element. E.g. within a function, all parameters shall have a unique name. The function itself, however, shall have a unique name within the entire

<span id="page-12-4"></span><sup>2</sup>E.g. the maximal shortName length in ARXML is 128 characters - there might be other tools that

13 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

or the value contains line breaks it cannot be entered in Enterprise Architect.

notes that can contain arbitrarily long text with line breaks:

suitable because it is either ambiguous or contains special characters.

Hence, if the alternative anchor name is set it shall

<span id="page-12-1"></span>**2.3.1 Modeling of element names**

This might cause issues when

elements in Blueprints.

• be unique within its scope[1](#page-12-3)

<span id="page-12-2"></span>**2.3.2 Modeling of Tagged Values**

put into the tagged value note.

BSWUMLModel.

restrict the length even more.

.

further processing by tools.

• not be too long[2](#page-12-4)

c

Model

To mark that the desired value text is found in the tagged value note the value of the

Elements in the BSWUMLModel are ordered either by the explicitly set order in Enterprise Architect (e.g. for parameters of operations) or – if the order has no meaning in UML – they are ordered alphabetically by name. This order guarantees a stable

In case the alphabetical order does not provide an satisfying result (e.g. for a enumeration with the literals MAX\_VALUE and MIN\_VALUE) there is the option to override the

<span id="page-13-2"></span>**[TR\_BSWMG\_00925] Explicit ordering of model elements** dTo apply an explicit order to model elements to appear in the generated artifacts from BSWUMLModel the tagged value bsw.sequenceOffset shall be set at the elements that are listed.

For the ordering of the elements during the artifact generation the following rules apply:

1. The default value for all elements where bsw.sequenceOffset is not set is 0.

2. Elements with lower value of bsw.sequenceOffset appear in the list before

3. Elements with the same value of bsw.sequenceOffset are ordered alphabeti-

The order of elements can not always be changed as sometimes the order also has

<span id="page-13-1"></span>**[TR\_BSWMG\_00926] Restriction on explicit ordering of model elements** dThe tagged value bsw.sequenceOffset may only be applied at the following model ele-

• Values and Ranges of Simple Type Definitions (see [\[TR\\_BSWMG\\_00927\]](#page-48-0),

14 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

semantical meaning (e.g. for the above mentioned parameters of operations):

The values of bsw.sequenceOffset shall be integer numbers.

elements with higher value of bsw.sequenceOffset.

• Enumeration Literals (see [\[TR\\_BSWMG\\_00073\]](#page-50-1))

• ClientServerOperations (see [\[TR\\_BSWMG\\_00103\]](#page-36-0))

• SenderReceiver-DataElements (see [\[TR\\_BSWMG\\_00302\]](#page-43-0))

tagged value shall be exactly the term **"@note"**.c

<span id="page-13-0"></span>**2.3.3 Modeling of predefined order of elements**

generation of artifacts from the model.

cally by name.

[\[TR\\_BSWMG\\_00071\]](#page-48-1))

c

ments:

alphabetical order by setting tagged values.

Model

• Modes in ModeDeclarationGroups (see [\[TR\\_BSWMG\\_00204\]](#page-41-0))

<span id="page-14-1"></span>**2.3.4 Modeling of elements with an external specification**

c

diagrams.

AUTOSAR Specification.

<span id="page-14-3"></span>**2.4.1 Packages**

the name of that Standard/Specification.c

<span id="page-14-2"></span>**2.4 Modeling of BSW Modules**

• Errors in ErrorSets (see [\[TR\\_BSWMG\\_00169\]](#page-67-1), [\[TR\\_BSWMG\\_00170\]](#page-67-2))

There might be elements (e.g. datatypes or interfaces) that are used in the AUTOSAR context, but are specified in another, external Standard (e.g. the TickType or the GetResource interface are specified in OSEK and are used in the AUTOSAR Os module).

It is not desired to repeat that specification in an AUTOSAR document. So, those elements shall only be modelled as detailed as required for a correct appearance in

Additionally, they shall not be given an SWS Item ID as they are not part of the

<span id="page-14-0"></span>**[TR\_BSWMG\_00930] Model elements with an external specification** dModel elements used in AUTOSAR that come from an external Standard/Specification shall be marked with the tagged value bsw.externalSpecification with the value being

**[TR\_BSWMG\_00001] BSW Module Packages** dFor each basic software module a UML package (the "module package") shall be placed within the package structure

<span id="page-14-4"></span>**[TR\_BSWMG\_00002] Naming of BSW Module Packages** dThe name of the *module*

15 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

according to the module's role in the Layered Software Architecture[\[1\]](#page-7-0).c

*package* shall be the 'module abbreviation' of the BSW module.c

Model

**Figure 2.1: Example of a module package**

<span id="page-15-2"></span>**[TR\_BSWMG\_00003] BSW Module Components** dEach basic software module shall be modeled as an UML component with stereotype module (the "module compo-

<span id="page-15-1"></span>**[TR\_BSWMG\_00004] Naming of BSW Module components** dThe name of the *mod-*

<span id="page-15-3"></span>**[TR\_BSWMG\_00036] BSW Module ID** dThe tagged value bsw.moduleId shall be

<span id="page-15-4"></span>**[TR\_BSWMG\_00931] BSW Module Name** dThe tagged value

**[TR\_BSWMG\_00005] Location of BSW Module components** dEach *module component* shall be modeled as a top-level element of its containing module package.c

16 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

bsw.moduleLongName shall be set to the module name of the BSW module.c

*ule component* shall be the 'module abbreviation' of the BSW module.c

set to the module ID of the BSW module.c

<span id="page-15-0"></span>**2.4.2 Components**

nent").c

Model

<span id="page-16-1"></span>**[TR\_BSWMG\_00098] SWS Item ID of the Imported Types table of the module** dThe tagged value bsw.importedTypes.swsItemId is used to specify the SWS Item ID

<span id="page-16-3"></span>**[TR\_BSWMG\_00099] Up-traces of the Imported Types table of the module** dThe tagged value bsw.importedTypes.traceRefs is used to specify up-traces to requirements of the SWS Item containing the table of datatypes imported into the mod-

Module extensions serve to provide additional interfaces for specific modules (e.g. *TtCan* is a module extension to *Can*). They are particular in the way that on the one hand they are needed to provide the same module ID to the outside world as they are an optional part of the same module. On the other hand, they are decribed in a separate document (e.g. *SWS\_TTCANDriver* and *SWS\_CANDriver*) and therefore are best modeled in a separate module to make clear during the development of the AUTOSAR

It follows from the sections before (in particular [\[TR\\_BSWMG\\_00002\]](#page-14-4) and [\[TR\\_BSWMG\\_00004\]](#page-15-1)) that BSW modules shall be modeled as a component named

This rule cannot be applied here if the module and its extension shall be kept distinguishable. Clearly, the component of a module extension needs to be named as the module to ensure that e.g. it is correctly in UML diagrams that are exported and visible to the outside world. Hence, the only place to distinguish the extension from the

<span id="page-16-4"></span>**[TR\_BSWMG\_00183] BSW Module Extensions** dA BSW Module Extension shall be modelled as BSW Module with the same name as the extended module. The module package shall be named as the abbreviation of the BSW Module Extension according to [\[TR\\_BSWMG\\_00002\]](#page-14-4). In particular, [\[TR\\_BSWMG\\_00004\]](#page-15-1) does not apply to this

<span id="page-16-2"></span>**[TR\_BSWMG\_00184] Explicit modeling of BSW Module Extensions** dTo make explicit that a component is a BSW Module Extension it shall be tagged with the tagged value bsw.extendsModule. The value of this tagged value shall be the name of

17 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

for the table of datatypes imported into the module.c

Standard: which part belongs to which document.

module is the package name. The following shall be modelled:

To conclude the example, the modelling of *TtCan* is

component module Can

<span id="page-16-0"></span>**2.4.3 Module Extensions**

equally to its parent package.

case.c

extended module.c

package Can

ule. Multiple requirement IDs have to be separated by a comma.c

Model

component module Can with tagged value bsw.extendsModule=Can

**[TR\_BSWMG\_00006] Component Diagrams** dThe module package shall contain a

**[TR\_BSWMG\_00007] Naming of Component Diagrams** dThe name of the component diagram shall be identical to the name of the *module component* (module abbre-

**[TR\_BSWMG\_00008] Content of Component Diagrams** dThe component diagram contains the module component as well as all of the module's interface relationships.c

**[TR\_BSWMG\_00009] Type Diagrams** dIf a BSW module defines data types, its module package shall contain a "types diagram" (Enterprise Architect: UML Class Dia-

**[TR\_BSWMG\_00010] Naming of Types Diagrams** dThe name of the types diagram shall be the name of the *module component* followed by a space character followed by

**[TR\_BSWMG\_00011] Content of Types Diagrams** dThe *types diagram* shall contain

An AUTOSAR BSW module provides services to other BSW modules in the form of Csyntax functions. These functions are also the underlying implementation of AUTOSAR

This section explains how each such function is modeled in the form of an UML operation. Each operation is placed in an UML interface owned by the BSW module realizing

18 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

"component diagram" (Enterprise Architect: UML Component Diagram).c

package TtCan

viation).c

gram).c

<span id="page-17-1"></span>**2.4.5 Type Diagrams**

Types, e.g. FrTp Types.c

all types defined by the BSW module.c

<span id="page-17-2"></span>**2.5 Modeling of API Functions**

Services accessed by Software Components over the RTE.

the service. This UML interface is hereinafter called Function interface.

<span id="page-17-0"></span>**2.4.4 Component Diagrams**

Model

<span id="page-18-1"></span>**[TR\_BSWMG\_00012] Function interfaces** dFor each function to be provided by a BSW module, an UML interface (the "function interface") shall be created in its module

**[TR\_BSWMG\_00013] Naming of function interfaces** dThe *function interface* shall have the same name as the actual function (depends on TR\_BSWMG\_00017,

**Figure 2.2: Naming example of a function interface**

**[TR\_BSWMG\_00014] API functions in component diagrams** dAPI functions shall

Note: The easiest way to achieve this is to drag the new Interface directly into the

<span id="page-18-2"></span>**[TR\_BSWMG\_00015] Realization relationships** dThe BSW module providing the service shall have a directed "Realization" association to the interface. The association

Note: To differ associations from explanatory diagrams from generation relevant associations the stereotype realize has to be added to each generation relevant

**Figure 2.3: Realization example of an interface**

<span id="page-18-0"></span>**[TR\_BSWMG\_00016] API Functions** dThe function itself shall be modeled as an UML operation (the "operation") having one of the following stereotypes: function,

19 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

scheduled\_function, callout, callback.c

package. The stereotype of the interface shall be interface.c

be visible in the providing BSW module's component diagram.c

providing module's component diagram when creating the interface.

TR\_BSWMG\_00030).c

shall be stereotyped realize.c

realize association.

Model

<span id="page-19-1"></span>**[TR\_BSWMG\_00017] Naming of API Functions** dThe name of the *operation* shall be

<span id="page-19-2"></span>**[TR\_BSWMG\_00030] Name prefixes of API Functions** dThe name of the *operation* shall be prefixed with the name of the realizing module (module abbreviation) followed

**[TR\_BSWMG\_00018] Model Location of API Functions** dThe operation shall be

**[TR\_BSWMG\_00019] API Function documentation** dEach API function shall provide

**[TR\_BSWMG\_00034] "Return Type" field in API Functions** dThe operation's "Return Type" field shall be left empty. See [\[TR\\_BSWMG\\_00023\]](#page-21-1) for modeling return

<span id="page-19-4"></span>**[TR\_BSWMG\_00024] Service ID of an API Function** dThe tagged value ServiceID shall contain a service identifier (the 'Service ID') which shall be unique within the BSW module. The parameter is specified in hexadecimal notation using lowercase

Multiple Service IDs are permissable for genericly defined API functions. In that case,

<span id="page-19-3"></span>**[TR\_BSWMG\_00025] Reentrancy value of an API Function** dThe tagged value Reentrant shall determine whether the function needs to be implemented as reentrant or not. The values are "Reentrant", "Non Reentrant", "Conditionally Reentrant" should be used. However, this is no hard restriction and arbitrary values are also al-

<span id="page-19-0"></span>**[TR\_BSWMG\_00026] Synchronicity value of an API Function** dThe tagged value Synchronous shall be set either to "Synchronous", "Asynchronous", or "Depends on

20 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

• Concatenate different Service IDs by ",", ";", or "and", e.g. "0x0e and 0x0f".

characters and shall be padded to two hexadecimal digits, e.g. "0x0d".

the values shall be written in one of the following forms:

• Define a range by "to", e.g. "0x10 to 0x15".

Note: EA provides a text-field called "Notes" to take the operation's description.

by an underscore, i.e.: "<Ma>\_<operation\_name>" (*Ma = Module Abbreviation*)c

placed into its corresponding provider's realized interface.c

the API function name.c

a short description.c

parameters.c

c

lowed.c

configuration".c

Model

<span id="page-20-5"></span>**[TR\_BSWMG\_00906] Comment on synchronicity of an API Function** dThe tagged value Synchronous.comment may be set to give additional information to the syn-

<span id="page-20-3"></span>**[TR\_BSWMG\_00150] SWS Item ID of an API Function** dThe tagged value

<span id="page-20-4"></span>**[TR\_BSWMG\_00151] Up-traces of an API Function** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements. Multiple requirement

<span id="page-20-2"></span>**[TR\_BSWMG\_00140] Header File Reference of an API Function** dThe tagged value bsw.headerFile is used to specify the header file where the API function is pro-

**Figure 2.4: TaggedValues example of a API function**

<span id="page-20-1"></span>**[TR\_BSWMG\_00037] Stereotype for Scheduled Functions** dScheduled Functions shall be modeled by setting the operation's stereotype to

Note: The Schedule attribute of a Scheduled Function is not used in any artifact any

21 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

bsw.swsItemId is used to specify the SWS Item ID of a API function.c

chronicity (see [\[TR\\_BSWMG\\_00026\]](#page-19-0)) of the API function.c

IDs have to be separated by a comma.c

<span id="page-20-0"></span>**2.5.1 Scheduled Functions**

scheduled\_function.c

more.

vided.c

Model

<span id="page-21-2"></span>**[TR\_BSWMG\_00020] API Function Parameters** dThe function parameters shall have

<span id="page-21-3"></span>**[TR\_BSWMG\_00032] API Function Parameter types** dThe parameter "Type" shall

<span id="page-21-4"></span>**[TR\_BSWMG\_00033] C-Style Pointers as API Function Parameters** dParameters may be modeled as C-Style pointers by appending \* to the parameter type, e.g.

**[TR\_BSWMG\_00035] Mandatory constant types for pointers of API Function Input Parameters** dPointer-type parameters of direction type "in", i.e. parameters that represent read-only structures or arrays, may prepend the parameter type with the const keyword. This enforces that the data pointed to by the parameter is read-only

<span id="page-21-5"></span>**[TR\_BSWMG\_00021] API Function Parameter Direction** dThe parameter's direction

**[TR\_BSWMG\_00022] API Function Parameter Description** dEach parameter shall

<span id="page-21-1"></span>**[TR\_BSWMG\_00023] API Function Return Parameter** dIf the function's return type is not equal to void, the return value shall be modeled like an operation parameter with the following exceptions: It shall be the first parameter in the list. Additionally, it shall be the only parameter to have its "Direction" set to "return". The notes field shall

22 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

and will not be altered by the function. Example: const FrIf\_ConfigType\*c

type attribute shall be set to one of the values in, out, inout, return.c

Note: EA provides a textfield called 'Notes' to take the parameters description.

mandatory entries for "Name", "Type", "Direction" and "Notes".c

be one of the existing types defined in the BSW model.c

provide a short description about its purpose.c

concisely describe the possible return values.c

<span id="page-21-0"></span>**2.5.2 API Function Parameters**

PduInfoType\*c

Model

<span id="page-22-0"></span>**Figure 2.5: Parameter example of a API function**

<span id="page-22-1"></span>**[TR\_BSWMG\_00922] API Function Return Value Links** dAll possible return values for an API function's return parameter that are described in the notes field of the pa-

In particular, if the function's return type is a simple type (see [\[TR\\_BSWMG\\_00066\]](#page-47-1))

Note that <DataTypeName> shall be set to the anchor name (see

**Example:** The correct way to link the return values in the example of Figure [2.5](#page-22-0) is to

[ARDataTypeElement{E\_OK}{Std\_ReturnType}]: Cancellation of request timeout was successful<br/>

**Note:** If the return type has an extension (as defined in [2.8.3\)](#page-51-0) then always the type in

**Example:** If an API function in the Csm module returns the Std\_ReturnType then e.g. values E\_OK and CRYPTO\_E\_BUSY may be returned as the latter value is defined in Csm\_ReturnType, which is an extension to Std\_ReturnType. In that case the links

23 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[ARDataTypeElement{E\_NOT\_OK}{Std\_ReturnType}]: Cancellation of request timeout was not

[ARDataTypeElement{<AttributeName>}{<DataTypeName>}].

If it is an enumeration (see [\[TR\\_BSWMG\\_00072\]](#page-50-2)) the link shall be put as

[AREnumLiteral{<LiteralName>}{<DataTypeName>}].

put this description into the notes field of the return parameter:

[\[TR\\_BSWMG\\_00031\]](#page-12-5)) of the datatype if one is defined.c

the model defining the current value has to be linked.

[ARDataTypeElement{E\_OK}{Std\_ReturnType}]: ...<br/> [ARDataTypeElement{CRYPTO\_E\_BUSY}{Csm\_ReturnType}]: ...

rameter shall be linked to the definition of the value.

the link shall be put as

have to be set like this:

successful

Model

<span id="page-23-2"></span>**[TR\_BSWMG\_00129] Optional Parameters of API Functions** dThe existence of a parameter may depend on the module configuration. In this case, the parameter shall

<span id="page-23-0"></span>**[TR\_BSWMG\_00130] Multiplicity of API Function Parameters** dA parameter with a given type may occur several times, where the multiplicity is specified by configuration.

Hint: Don't use the multiplicity button in the parameter edit mask to configure the mul-

<span id="page-23-1"></span>**[TR\_BSWMG\_00131] Mutual Exclusive Variants of API Function Parameters** dA parameter may appear in different variants within the same position of the function signature, where one specific variant will be selected by configuration. In this case, the parameter shall be modeled several times in all its possible variants and each variant

Example: The parameter "buffer" of the Xfrm function "<Mip>\_<transformerId>" can be configured either as "inout" or "out". It therefore shall be modeled two times, one time with Direction "inout" and the second time with Direction "out". Since Enterprise Architect requires parameter names to be unique, the first parameter variant may be

Hint: All variants of a mutual exclusive parameter shall have the same name; the name

**Figure 2.6: Mutual Exclusive Parameter example of a API function**

24 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

In this case, the parameter shall have the stereotype multiple.c

of the parameter shall have the stereotype mutualexcl.c

without the curly brackets (including the text) have to be the same.

named "buffer{inout}" and the second one "buffer{out}".

have the stereotype optional.c

tiplicity.

Model

In some occasions the AUTOSAR BSW stack defines a number of interfaces which have basically the same function signature but slightly differ with regards to a modulespecific naming. In these cases, redundant definitions of interfaces shall be prevented by usage of only one interface definition, called a "Generic Interface". To define a specific realization and/or usage of such a "Generic Interface", a "Derived Generic Interface" shall be used. A "Derived Generic Interface" inherits from the generic interface definition and sets the module specific properties, such as name, specitem-ID,

The following modeling pattern shall be used for defining "Generic Interfaces" and "De-

<span id="page-24-5"></span>**[TR\_BSWMG\_00061] Generic Interface Definition** dThe function definition shall be placed into an UML interface having the stereotype generic\_interface.c

<span id="page-24-7"></span>**[TR\_BSWMG\_00132] Generic Interface is abstract** dThis "generic interface" defini-

<span id="page-24-4"></span>**[TR\_BSWMG\_00133] Generic Interface Function Definition** dA generic interface definition shall contain exactly one operation with stereotype

<span id="page-24-2"></span>**[TR\_BSWMG\_00177] Generic Interface model location** dThe generic interface definition shall be located within the package "GenericInterfaces" within the package path

<span id="page-24-3"></span>**[TR\_BSWMG\_00134] Derived Generic Interface** dIn order to assign a derived generic interface to a generic interface definition, an interface stereotyped derived\_generic\_interface with a generalization association shall be mod-

<span id="page-24-8"></span>**[TR\_BSWMG\_00156] Derived Generic Interface contains no function** dA derived

<span id="page-24-1"></span>**[TR\_BSWMG\_00062] Derived Generic Interface Name** dIn order to assign a concrete name to a function defined within a generic interface, the derived generic inter-

<span id="page-24-6"></span>**[TR\_BSWMG\_00178] Override the Derived Generic Interface Name** dIf a module uses a derived generic interface that is realized by another module, but requires a name different from the derived generic interface, another interface stereotyped

25 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

tion shall be considered abstract and not directly be referenced by any module.c

<span id="page-24-0"></span>**2.5.3 Generic Interfaces**

and headerfile.

rived Generic Interfaces":

function\_blueprint.c

"SoftwarePackages/GenericElements".c

eled (targeting the generic interface definition).c

face shall be named with the desired name.c

generic interface shall not contain a function definition.c

Model

derived\_generic\_interface with a generalization association shall be modeled (targeting the derived generic interface definition). This new interface shall override the name as in [\[TR\\_BSWMG\\_00062\]](#page-24-1) and shall be referenced by the module.c

<span id="page-25-0"></span>**[TR\_BSWMG\_00179] Override Generic Interface Properties** dProperties of the generic interface that are modeled as tagged values may be overridden on a derived generic interface by applying those tagged values to the derived generic interface with

<span id="page-25-1"></span>**[TR\_BSWMG\_00180] Override Derived Generic Interface Properties** dProperties of the derived generic interface that are modeled as tagged values may be overridden on an interface with generalization association to the interface by applying those tagged

<span id="page-25-2"></span>**[TR\_BSWMG\_00181] Re-use existing interfaces as much as possible** dOnly when no derived generic interface with desired name and properties is already present in the

26 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

values to the second interface with new values.c

model, a new derived generic interface shall be created.c

new values.c

Model

«optional»

«mandatory»

«generic\_interface» **Transmit**

«derived\_generic\_interface»

**CanTp\_Transmit**

«realize»

**Figure 2.7: Generic Interface/Derived Generic Interface example**

In AUTOSAR, a "callback" is defined as functionality in an upper-layer BSW module that is called by a lower-layer module in order to provide notification as required [\[2\]](#page-7-1).

27 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

«derived\_generic\_interface» **<Provider:LoTp>\_Transmit**

+ Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*): void

«optional»

«function\_blueprint»

«module» **PduR**

«module» **CanTp**

«module» **CanIf**

<span id="page-26-0"></span>**2.5.4 Callback Notifications**

«derived\_generic\_interface» **PduR\_<User:Up>Transmit**

«realize»

«realize»

Model

AUTOSAR CP R24-11

«derived\_generic\_interface»

**CanIf\_Transmit**

«derived\_generic\_interface» **<Provider:Lo>\_Transmit**

**Figure 2.8: Difference between a callback and a regular function call**

<span id="page-27-3"></span>**[TR\_BSWMG\_00157] Callback definition** dCallback definitions shall be modeled as

**[TR\_BSWMG\_00158] Callback interface** dFor each callback to be called by a BSW module, an UML interface (the "function interface") shall be created in its module pack-

**[TR\_BSWMG\_00159] Naming of callback interfaces** dThe *callback interface* shall have the same name as the actual function (depends on [\[TR\\_BSWMG\\_00017\]](#page-19-1),

<span id="page-27-1"></span>**[TR\_BSWMG\_00161] Callback function definition** dThe *callback interface* shall con-

The modeling of the function from [\[TR\\_BSWMG\\_00161\]](#page-27-1) is described in chapter [2.5.](#page-17-2)

<span id="page-27-2"></span>**[TR\_BSWMG\_00162] Callback function usage/call** dFor all callbacks a lower module can call, a dependency of stereotype mandatory or optional (target

28 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<span id="page-27-0"></span>**2.5.4.1 Callback definition and usage (non Configurable Callback)**

UML operations and shall use the stereotype callback.c

age. The stereotype of the interface shall be interface.c

tain one function with stereotype callback.c

callback interfaces) shall be modeled.c

[\[TR\\_BSWMG\\_00030\]](#page-19-2)).c

Model

For details to [\[TR\\_BSWMG\\_00162\]](#page-27-2) see also chapter [2.6.2](#page-33-0) and [2.6.3.](#page-34-0)

callback interfaces) shall be modeled.c

**[TR\_BSWMG\_00163] Callback function realization/implementation** dFor all callbacks a upper module implements, a realization of stereotype realize (target

**[TR\_BSWMG\_00164] Callback function realization/implementation** dEach callback interface shall be referenced by exactly ONE dependency of stereotype mandatory or optional or configurable (There is only one caller,

**Figure 2.9: Example of a Callback definition and usage**

Lower-layer modules are caller of callbacks. Often, these modules can configure which actual instance of a callback definition will be called, i.e. which upper layer will be called in the callback situation. In the SWS the configurability of a callback is described in two parts: An API table for the configurable callback function including details like the callback signature and arguments, and the actual ECU configuration parameters

29 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<span id="page-28-0"></span>**2.5.4.2 Configurable Callback definition and usage**

described in chapter 10.

but multiple implementation can exit and will be assigned by configuration).c

Model

**Figure 2.10: Configurable Callback: The lower module have to be configured which im-**

<span id="page-29-0"></span>**[TR\_BSWMG\_00059] Configurable Dependency for Callback definitions** dA lowerlayer module shall have dependencies with stereotype configurable to each of

**[TR\_BSWMG\_00060] Target of a Configurable Dependency is a Generic Definition** dA lower-layer module shall have a generic callback definition as target of the

The naming of callback functions currently differs between BSW modules, and in particular between BSW stacks. Therefore, no definitive rules for naming patterns of callbacks can be stated here. However, as a guideline for adding new callback functions,

(1) Module abbreviation, followed by an underscore, followed by the callback function

(2) The literal string "User", followed by an underscore, followed by the callback function name. Additionally, the whole function name is put in angular brackets "<>" in order to

<span id="page-29-1"></span>**[TR\_BSWMG\_00904] Overriding the entryKind of a Configurable Callback** dConfigurable Callbacks are by default exported as BswModuleEntry with entryKind = "abstract". This value may be overriden by adding the tagged value bsw.entryKind at the configurable dependency from module to interface with the value "con-

30 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

emphasize that this is just a placeholder for the real, configurable name.

**plementation of an upper module will be called.**

either one of the following patterns should be followed:

its configurable callback definitions.c

configurable dependency.c

name.

crete".c

Model

Similar to the definition of Generic Interfaces, it is possible to define Generic Interfaces for Callbacks. The purpose of a Callback Generic Interface is to serve as a one-time definition of a callback. The callback may then be referenced in different contexts, using different names in the contexts of different modules, and also varying in attributes like

**[TR\_BSWMG\_00049] Callback Generic Interface Definitions** dCallback definitions shall be modeled as UML operations and shall use the stereotype callback and

<span id="page-30-2"></span>**[TR\_BSWMG\_00050] Callback Generic Interface Name** dThe Callback definition

**[TR\_BSWMG\_00051] Callback Blueprint Interface placement** dEach callback blueprint definition shall be placed inside an UML interface having the same name

Note that [\[TR\\_BSWMG\\_00177\]](#page-24-2) also applies for Callback Generic Interfaces when de-

<span id="page-30-1"></span>**[TR\_BSWMG\_00903] Overriding the calltype of a Configurable Generic Interface** dThe calltype of a Generic Interface for a specific user module may be overridden to "callout" by adding the tagged value bsw.calltype at the configurable

31 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

dependency from module to derived generic interface with the value "callout".c

as the contained operation with stereotype generic\_interface.c

<span id="page-30-0"></span>**2.5.4.3 Callback Generic Interfaces**

function\_blueprint.c

name shall be set as in [\[TR\\_BSWMG\\_00062\]](#page-24-1).c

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

**Figure 2.11: Generic Interface/Derived Generic Interface callback example**

In general AUTOSAR BSW modules require functions from the APIs of other BSW modules in order to fulfill their own functionality. The general modeling pattern of dependencies between one BSW module and another uses so called *function interfaces*: Due to the fact that dependencies between APIs have to be expressed on a single API level of detail, each API function requires a representation on module level. For this

32 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

purpose, the *function interfaces* have been introduced (see [2.5\)](#page-17-2).

«function\_blueprint, callback»

+ RxIndication(PduIdType, const PduInfoType\*)

«derived\_generic\_interface» **PduR\_<User:Lo>RxIndication**

**CanTp** «derived\_generic\_interface»

«derived\_generic\_interface» **PduR\_CanNmRxIndication**

«optional»

«optional»

«realize»

<span id="page-31-0"></span>**2.6 Module Dependencies**

<span id="page-31-1"></span>**2.6.1 Virtual Interfaces**

«realize»

«realize»

«module» **CanIf**

«module»

«module» **CanNm**

«module» **PduR**

Model

In order to further enhance the expressiveness of the BSW module in UML diagrams, the concept of *function interfaces* is extended by *virtual interfaces*. *Virtual interfaces* are derived from *function interfaces* to merge a certain set of API functions. Recursive structures of *virtual interfaces* are also allowed, so a *virtual interface* is allowed to be derived from other *virtual interfaces*. This concept basically allows to reduce the number of visible module dependencies in diagrams, by e.g. providing a single *virtual*

**[TR\_BSWMG\_00028] Virtual Interfaces** dA *virtual interface* shall be modeled as an

**[TR\_BSWMG\_00041] Virtual Interface Contents** dA *virtual interface* shall inherit its

<span id="page-32-0"></span>**[TR\_BSWMG\_00182] Illustrating purpose of Virtual Interfaces** d*Virtual interfaces* have illustrating purpose only and shall be ignored during the functional processing of

33 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

*interface* per providing module, collecting all functions required by this module.

interface with the stereotype interface (just like a normal interface).c

functions from the realizer's function interfaces.c

the model.c

Model

**Figure 2.12: Virtual interfaces example for displaying optional interfaces**

<span id="page-33-1"></span>**[TR\_BSWMG\_00043] Stereotype for Mandatory Dependencies on Interfaces** dThe user module shall have dependencies with stereotype mandatory to all its

<span id="page-33-2"></span>**[TR\_BSWMG\_00094] SWS Item ID of the Mandatory Interfaces table of the module** dThe tagged value bsw.mandatory.swsItemId is used to specify the SWS Item

34 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

ID for the table of mandatory interface dependencies of the module.c

<span id="page-33-0"></span>**2.6.2 Mandatory Interfaces**

mandatory interfaces.c

Model

<span id="page-34-5"></span>**[TR\_BSWMG\_00095] Up-traces of the Mandatory Interfaces table of the module** dThe tagged value bsw.mandatory.traceRefs is used to specify up-traces to requirements of the SWS Item containing the table of mandatory interface dependencies

<span id="page-34-3"></span>**[TR\_BSWMG\_00046] Stereotypes for Optional Dependencies on Interfaces** dThe user module shall have dependencies with stereotype optional to all its optional

<span id="page-34-6"></span>**[TR\_BSWMG\_00096] SWS Item ID of the Optional Interfaces table of the module** dThe tagged value bsw.optional.swsItemId is used to specify the SWS Item ID

<span id="page-34-7"></span>**[TR\_BSWMG\_00097] Up-traces of the Optional Interfaces table of the module** dThe tagged value bsw.optional.traceRefs is used to specify up-traces to requirements of the SWS Item containing the table of optional interface dependencies of

<span id="page-34-4"></span>**[TR\_BSWMG\_00921] Illustrating a module's usage of an interface** dIf a module has a usage dependency to an interface, which has only illustrative purpose for diagrams, the dependency shall be modeled with the stereotype use. This dependency shall

Services are provided through ports. A port implements a port interface. A port interface can be a ClientServerInterface, a SenderReceiverInterface or a

A ClientServerInterface defines the available service operations. A service operation defines return, input and output parameters. Each service operation has a relationship to an existing api function (c function). Blueprints allow to configure things like

35 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

the module. Multiple requirement IDs have to be separated by a comma.c

for the table of optional interface dependencies of the module.c

be ignored during the functional processing of the model.c

<span id="page-34-2"></span>**2.7 Modeling of Service Interfaces**

of the module. Multiple requirement IDs have to be separated by a comma.c

<span id="page-34-0"></span>**2.6.3 Optional Interfaces**

<span id="page-34-1"></span>**2.6.4 Illustrative Dependencies**

ModeSwitchInterface.

parameters, services, ...

interfaces.c

Model

A SenderReceiverInterface defines DataElements. Each data element have to be

Note: To get a better understanding of the modeling, listing examples of the informal textual definition of service interfaces in AUTOSAR R4.0.3 SWS documents are used.

**[TR\_BSWMG\_00160] Model location of Service Interfaces** dAll additional elements of service modeling shall be placed in a package "ARInterfaces". This packages shall

<span id="page-35-1"></span>**[TR\_BSWMG\_00102] Port Interfaces** dA port interface shall be modeled as a class of stereotype ClientServerInterface, a SenderReceiverInterface or a ModeSwitchInterface. The stereotype ClientServerInterface shall be used to model a Client Server Interface. The stereotype SenderReceiverInterface shall be used to model a Sender Receiver Interface. The stereotype ModeSwitchInterface shall be used to model a

<span id="page-35-2"></span>**[TR\_BSWMG\_00154] Port Interface isService attribute** dThe value of the isService attribute of an interface is true by default. To set the attribute to false the tagged value

The following listing shows the old syntax of modeling / defining ClientServerInterface

36 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

bsw.isService shall be used. The value of the tagged value shall be "false".c

A ModeSwitchInterface defines modes within a ModeDeclarationGroup.

If you are not familiar with this old definition, please ignore these listings.

be a child package of the module package.c

linked to a data type.

Mode Switch Interface.c

<span id="page-35-0"></span>**2.7.1 Client Server Interfaces**

<sup>4</sup> PossibleErrors {

2

9 10

12

<sup>8</sup> };

<sup>14</sup> //

<sup>17</sup> HashStart (

in AUTOSAR R4.0.3 SWS documents.

<sup>5</sup> CSM\_E\_NOT\_OK = 1 <sup>6</sup> CSM\_E\_BUSY = 2 <sup>7</sup> CSM\_E\_SMALL\_BUFFER = 3

<sup>11</sup> //containing operations

<sup>15</sup> //ERR is not a parameter

<sup>18</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

<sup>1</sup> ClientServerInterface Csm\_Hash {

<sup>3</sup> // errors assisioated with the ProtInterface

<sup>13</sup> //parameter kinds can be IN, OUT and INOUT

<sup>16</sup> // -> should be a associated error to an operation

Model

<sup>19</sup> );

<sup>25</sup> );

<sup>32</sup> ); <sup>33</sup> };

<sup>21</sup> HashUpdate (

<sup>27</sup> HashFinish (

<sup>22</sup> IN HashDataBuffer dataBuffer,

<sup>28</sup> OUT HashResultBuffer resultBuffer, <sup>29</sup> INOUT HashLengthBuffer resultLength, <sup>30</sup> IN boolean TruncationIsAllowed,

<sup>31</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY, CSM\_E\_SMALL\_BUFFER)

**Figure 2.13: Schematic overview of Client Server Interfaces**

<span id="page-36-0"></span>**[TR\_BSWMG\_00103] Modeling of ClientServerOperations** dThe operations defined through a Client Server Interface shall be modeled as a class of stereotype ClientServerOperation per operation (for each operation a separate class).c

<span id="page-36-1"></span>**[TR\_BSWMG\_00104] Dependency from ClientServerInterface to ClientServerOperation** dThe relationship between ClientServerInterface and ClientServerOperation shall be modeled as an aggregation of stereotype

37 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

abswOperation (target ClientServerOperation).c

<sup>23</sup> IN uint32 dataLength, <sup>24</sup> ERR(CSM\_E\_NOT\_OK, CSM\_E\_BUSY)

20

26

Model

**[TR\_BSWMG\_00105] UML operation within ClientServerOperation** dEach class of stereotype ClientServerOperation shall contain one operation with the same

**[TR\_BSWMG\_00106] Modeling of ClientServerOperation Parameters** dThe parameters of an operation shall be modeled as parameters of the UML operation.

**[TR\_BSWMG\_00107] ClientServerOperation Parameter Direction** dThe parame-

<span id="page-37-4"></span>**[TR\_BSWMG\_00108] Modeling of ApplicationErrors** dFor each possible error a class of stereotype ApplicationError shall be created. The name of the class shall be the error abbreviation (e.g. E\_FORCE\_RCRRP). The error code shall be modeled as a public attribute. The name shall be ErrorCode and the error code shall be

<span id="page-37-2"></span>**[TR\_BSWMG\_00109] ApplicationErrors of an ClientServerInterface** dAll possible errors of a Client Server Interface shall be referenced by an aggregation of stereotype

<span id="page-37-3"></span>**[TR\_BSWMG\_00110] ApplicationErrors of an ClientServerOperation** dAll possible errors of a Client Server Interface Operation shall be referenced by a dependency of

<span id="page-37-1"></span>**[TR\_BSWMG\_00111] Mapping ClientServerOperations to API Functions** dEach ClientServerOperation, where the corresponding ClientServerInterface is implemented by a UML port of stereotype PPortPrototype or PRPortPrototype, shall have a relationship to the corresponding bsw api function. So the relationship between ClientServerOperation and bsw api function (interface of the function) shall be modeled

<span id="page-37-0"></span>**[TR\_BSWMG\_00932] ClientServerOperation intentionally not mapped to an API Function** dIn case there is an intention not to map a ClientServerOperation to an API Function according to [\[TR\\_BSWMG\\_00111\]](#page-37-1), that intention shall be modeled by instead mapping the ClientServerOperation to a placeholder interface named "<Unmapped>". That interface shall be located in in the package "SoftwarePackages/-

38 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

as a dependency of stereotype abswMapping (target bsw api function).c

ClientServerOperation Class -> Operation -> Parameterc

ter's "Kind" attribute shall be set to one of the values 'in', 'out', 'inout'.c

stereotype abswPossibleErrorRef (target ApplicationError).c

abswPossibleError (target ApplicationError).c

name as the class.c

modeled as initial value.c

GenericElements/Supplementary".c

Model

**Figure 2.14: Example ClientServerInterface diagamm (CSI diagram)**

**[TR\_BSWMG\_00112] Naming of ClientServerInterface Diagrams** dFor each Client Server Interface a class diagram (CSI diagram) shall be created. The name of the

**[TR\_BSWMG\_00113] Content of ClientServerInterface Diagrams** dA CSI diagram shall contain the module, the ClientServerInterface, the Application Errors of the ClientServerInterface and the ClientServerOperations of the ClientServerInterface.c

39 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

diagramm shall be the name of the Client Server Interface.c

Model

**Figure 2.15: Example ClientServerInterface errors diagram (CSI errors diagram)**

**[TR\_BSWMG\_00114] Naming of ClientServerInterface Error Diagrams** dFor each Client Server Interface a class diagram (CSI errors diagram) shall be created. The name of the diagram shall be the name of the Client Server Interface concatenated

**[TR\_BSWMG\_00115] Content of ClientServerInterface Error Diagrams** dA CSI errors diagram shall contain the Application Errors of the ClientServerInterface and the

**Figure 2.16: Example ClientServerInterface BSW mapping diagamm (CSI bsw mapping**

**[TR\_BSWMG\_00116] Naming of ClientServerInterface Mapping Diagrams** dFor each Client Server Interface a class diagram (CSI mapping diagram) shall be created. The name of the diagram shall be the name of the Client Server Interface concatenated

40 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

ClientServerOperations of the ClientServerInterface.c

with "\_Error".c

**diagram)**

with "\_BSWMapping".c

Model

**[TR\_BSWMG\_00117] Content of ClientServerInterface Mapping Diagrams** dA CSI errors diagram shall contain the ClientServerOperations of the ClientServerInterface

The following listing shows the old syntax of modeling / defining ModeSwitchInterfaces

**Figure 2.17: Schematic overview of a Mode Switch Interfaces**

41 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

and the corresponding bsw api interfaces.c

<span id="page-40-0"></span>**2.7.2 Mode Switch Interfaces**

<sup>2</sup> isService = true; <sup>3</sup> WdgMMode currentMode;

 { SUPERVISION\_OK, SUPERVISION\_FAILED, SUPERVISION\_EXPIRED, SUPERVISION\_STOPPED, SUPERVISION\_DEACTIVATED

<sup>4</sup> };

<sup>7</sup> }

<sup>9</sup> };

in AUTOSAR R4.0.3 SWS documents.

Corresponding ModeDeclarationGroup:

<sup>1</sup> ModeDeclarationGroup WdgMMode {

<sup>8</sup> initialMode = SUPERVISION\_OK

<sup>1</sup> ModeSwitchInterface WdgM\_IndividualMode {

Model

<span id="page-41-2"></span>**[TR\_BSWMG\_00203] Modeling of ModeDeclarationGroups** dFor each ModeDeclarationGroup a class of stereotype ModeDeclarationGroup shall be

**[TR\_BSWMG\_00209] ModeDeclarationGroup initialMode attribute** dThe initial mode of the ModeDeclarationGroup shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be "initialMode", its initial

**[TR\_BSWMG\_00210] ModeDeclarationGroup onTransitionValue attribute** dA ModeDeclarationGroup's optional "onTransitionValue" shall be modeled as a public attribute of the ModeDeclarationGroup class. The attribute's name shall be "onTran-

<span id="page-41-0"></span>**[TR\_BSWMG\_00204] ModeDeclarationGroup Mode declarations** dThe modes of a ModeDeclarationGroup (e.g. SUPERVISION\_OK, SUPERVISION\_FAILED, ...) shall be modeled as a UML class of stereotype ModeDeclaration. Each mode shall

**[TR\_BSWMG\_00211] ModeDeclarationGroup Mode declaration integers** dIt is possible to assign concrete integer values to ModeDeclarations. In this case, the mode

**[TR\_BSWMG\_00212] ModeDeclarationGroup category** dThe category of the ModeDeclarationGroup shall be inferred from the existing information in the following

• EXPLICIT\_ORDER if all of its associated ModeDeclaration attributes have a nu-

<span id="page-41-1"></span>**[TR\_BSWMG\_00205] Modeling of ModeSwitchInterfaces** dThe relationship between ModeDeclarationGroup and the enumeration of modes shall be modeled as

**[TR\_BSWMG\_00206] ModeSwitchInterface relation to ModeDeclarationGroup** dThe ModeSwitchInterface class shall be containing a public attribute with a reference name to the current ModeDeclarationGroup (e.g. currentMode). The type of the

42 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

aggregation of stereotype abswModeType (target enumeration).c

value shall be set to one of the ModeDeclarationGroup's defined modes.c

sitionValue", its initial value shall be set to a positive integer.c

attribute's initial value shall be set to a positive integer.c

merical value assigned to them.

• ALPHABETIC\_ORDER otherwise.

attribute shall be the ModeDeclarationGroup.c

be the name of a public attribute.c

created.c

way:

c

Model

**Figure 2.18: Example of a Mode Switch Interface**

**[TR\_BSWMG\_00207] Naming of ModeSwitchInterface Diagrams** dFor each Mode Switch Interface a class diagram shall be created. The name of the diagramm shall be

**[TR\_BSWMG\_00208] Content of ModeSwitchInterface Diagrams** dA Mode Switch Interface diagram shall contain the module, the ModeSwitchInterface, the

The following listing shows the old syntax of modeling / defining

43 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

the name of the Mode Switch Interface.c

<span id="page-42-0"></span>**2.7.3 Sender Receiver Interfaces**

<sup>3</sup> AppModeRequestType requestedMode;

<sup>2</sup> isService = true;

<sup>4</sup> };

Corresponding Type:

ModeDeclarationGroup and the enumeration of the modes.c

SenderReceiverInterface in AUTOSAR R4.0.3 SWS documents. <sup>1</sup> SenderReceiverInterface AppModeRequestInterface {

Model

<sup>1</sup> ImplementationDataType AppModeRequestType {

**Figure 2.19: Schematic overview of a Sender Receiver Interfaces**

<span id="page-43-1"></span>**[TR\_BSWMG\_00301] Modeling of SenderReceiverInterfaces** dType of the send-

<span id="page-43-0"></span>**[TR\_BSWMG\_00302] SenderReceiverInterface Data Element** dThe SenderReceiverInterface class shall contain a public attribute with a reference name to the current sending/receiving Type (e.g. data). The type of the attribute shall

**Figure 2.20: Example of a Sender Receiver Interface**

44 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

ing/receiving data shall be modeled as a bsw api type or as a MoS type.c

<sup>2</sup> lowerLimit = 0; <sup>3</sup> upperLimit = 2;

See also chapter [2.8.](#page-46-0)

be a valid type, see [\[TR\\_BSWMG\\_00301\]](#page-43-1).c

<sup>4</sup> };

Model

**[TR\_BSWMG\_00307] Naming of SenderReceiverInterface Diagrams** dFor each Sender Receiver Interface a class diagram shall be created. The name of the diagram

<span id="page-44-6"></span>**[TR\_BSWMG\_00308] Content of SenderReceiverInterface Diagrams** dA Sender Receiver Interface diagram shall contain the module, the SenderReceiverInterface and

<span id="page-44-5"></span>**[TR\_BSWMG\_00100] Modeling of Ports** dA port shall be modeled as an UML port having one of the following stereotype RPortPrototype, PPortPrototype, PRPortPrototype. The port shall be provided by the

<span id="page-44-2"></span>**[TR\_BSWMG\_00101] Dependency from Port to Port Interface** dThe port interface, that the port implements, shall be modeled as a dependency of stereotype abswRequires to a ClientServerInterface, a SenderReceiverInterface or a

<span id="page-44-4"></span>**[TR\_BSWMG\_00118] Modeling of PortAPIOptions** dA PortAPIOption shall be modeled as an UML class of stereotype PortAPIOption. The class shall be placed

**[TR\_BSWMG\_00119] PortAPIOption Name** dThe name of the PortAPIOption class shall be composed of the port name followed by underscore followed by literal string

<span id="page-44-1"></span>**[TR\_BSWMG\_00120] PortAPIOption reference to Port** dThe PortAPIOption class shall reference its affected port using a dependency with stereotype

**[TR\_BSWMG\_00121] Modeling of PortDefinedArgumentValues** dPort Defined Ar-

<span id="page-44-3"></span>**[TR\_BSWMG\_00122] Stereotype of PortDefinedArgumentValues** dThe attribute representing the Port Defined Argument Value shall have the stereotype PDAV.c

**[TR\_BSWMG\_00123] Order of PortDefinedArgumentValues** dIf a port uses more than one Port Defined Argument Values, the attribute order within the

45 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

gument Values shall be modeled as attributes of a PortAPIOption class.c

in the package <module>/ARInterfaces/<affected interfaces>.c

"PortAPIOption", e.g. "Func\_PortAPIOption" for a port named "Func".c

<span id="page-44-0"></span>**2.7.4 Ports (with PortAPIOptions and PortDefinedArgumentValues)**

shall be the name of the Mode Switch Interface.c

the Type of the sending/receiving data.c

module component.c

ModeSwitchInterface.c

abswPortRef.c

Model

PortAPIOption class shall reflect the argument order in the BSW functions as-

**[TR\_BSWMG\_00124] Naming of PortDefinedArgumentValues** dThe Port Defined Argument Value attribute's 'Name' field shall match the corresponding BSW-functions'

**[TR\_BSWMG\_00125] PortDefinedArgumentValue with fixed Type (nonconfigurable)** dIf the Port Defined Argument Value is of a fixed type, i.e. it is not configurable by an EcuC parameter, the attribute's 'Type' field shall reference a valid

**[TR\_BSWMG\_00126] PortDefinedArgumentValue with configurable Type** dIf the Port Defined Argument Value's type is configurable by an EcuC parameter, the 'Type' field shall be set to the literal string {DataType}. The curly braces indicate that "DataType" is treated as a place holder for the EcuC-configured type rather than a

<span id="page-45-0"></span>**[TR\_BSWMG\_00128] PortDefinedArgumentValue with Value Configuration by EcuC** dIf the Port Defined Argument Value's value is configurable by an EcuC parameter, the EcuC configuration dependency shall be expressed by the tagged value

46 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Vh.Value.BlueprintPolicy.DerivationGuide attached to the attribute.c

sociated with the port's provided ClientServerInterface operations.c

type that is either modeled as a BSW API type or as an MoS type.c

parameter name.c

valid data type itself.c

Model

**Figure 2.21: PortAPIOption example for module Fim ClientServerInterface ControlFunc-**

Datatypes in the BSWUMLModel are modelled as an UML Class with a specific stereo-

<span id="page-46-1"></span>**[TR\_BSWMG\_00152] SWS Item ID of a Datatype** dThe tagged value

<span id="page-46-3"></span>**[TR\_BSWMG\_00153] Up-traces of a Datatype** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements of a datatype. Multiple requirement IDs

<span id="page-46-2"></span>**[TR\_BSWMG\_00141] Header File Reference of a Datatype** dThe tagged value bsw.headerFile is used to specify the header file where the type is provided.c

47 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

**tionAvailable**

<span id="page-46-0"></span>**2.8 Data Type Definitions**

type are described in the sections below.

have to be separated by a comma.c

Common modelling patterns for all datatypes are the following:

bsw.swsItemId is used to specify the SWS Item ID of a datatype.c

Model

**Additional information on Datatypes used in Service Interfaces**

defining types in AUTOSAR R4.0.3 SWS documents.

Definition of arrays on arguments of ClientServerOperations: <sup>1</sup> ClientServerInterface Dcm\_RequestControlServices

structure.c

<sup>3</sup> PossibleErrors { <sup>4</sup> E\_NOT\_OK = 1,

<sup>6</sup> RequestControl(

<sup>9</sup> ERR{E\_NOT\_OK });

Definition of pointer types:

<sup>2</sup> uint32\* DataLengthPtr;

<sup>2</sup> LOWER-LIMIT = 0; <sup>3</sup> UPPER-LIMIT = 255;

not derive from another data type.c

<span id="page-47-0"></span>**2.8.1 Simple Types**

Definition of DataConstraints for simple types:

<sup>1</sup> ImplementationDataType Dem\_DTCStatusMaskType {

'int' shall be modeled as an UML Class with stereotype type.c

<sup>2</sup> {

<sup>10</sup> }

<sup>4</sup> }

definition.c

<sup>5</sup> };

<span id="page-47-2"></span>**[TR\_BSWMG\_00400] Modeling of Service Datatypes** dValid stereotypes of datatypes used Service Interfaces are type, array, pointer, and

The following listing shows examples of type definitions in the old syntax of modeling /

<sup>1</sup> //The data type DataPtr refers to an address and is defined as follows:

<span id="page-47-1"></span>**[TR\_BSWMG\_00066] Simple Type Definition** dEach simple type definition, i.e. a type definition which is directly derived from another type or which defines a basic type like

**[TR\_BSWMG\_00067] Simple Types: Base Types vs. Derived Types** dA simple type definition shall either define a base type or be derived from another data type

**[TR\_BSWMG\_00068] Simple Types: Base Types are not derived** dA base type shall

48 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<sup>7</sup> OUT uint8 OutBuffer[<DcmDspRequestControlOutBufferSize>], <sup>8</sup> IN uint8 InBuffer[<DcmDspRequestControlInBufferSize>],

Model

**[TR\_BSWMG\_00069] Simple Types: Variability of Derived Types** dNormally, a derived type shall be derived from exactly only one other data type. However, if the type depends on platform or is configuration specific, it may be derived from more than one

<span id="page-48-1"></span>**[TR\_BSWMG\_00071] Range of Simple Types** dIf a simple type has a restricted set of ranges, an attribute with stereotype range has to be created for each such range. The name of the attribute specifies the range label and the notes field describes the

**Figure 2.22: Simple type example**

<span id="page-48-0"></span>**[TR\_BSWMG\_00927] Predefined values of Simple Types** dIf a simple type has a set of predefined values with special meaning, an attribute without stereotype has to be created for each such value. The Name field of the attribute specifies the label of the value and the Initial Value field specifies the value as number. The Notes field of

The following tagged values may be used to tailor the export of a datatype for the Blueprints (in ARXML format). They have no effect on the representation of the

<span id="page-48-2"></span>**[TR\_BSWMG\_00913] Tailoring the export of a Datatype** dIf a datatype shall not be exported to the Blueprints the tagged value xml.ignore shall be added – with an arbitrary value. This holds for all Datatypes and is not restricted to Simple Types (see

49 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Example: The datatype float64 has the following predefined values:

Hint: "Name" is the name of the editing field in the EA edit mask.

the attribute may be used to describe the value.c

datatypes in AUTOSAR SWS documents.

[\[TR\\_BSWMG\\_00066\]](#page-47-1)).c

• FLOAT64\_MIN = 2.2250738585072014e-308

• FLOAT64\_MAX = 1.7976931348623157e+308

• FLOAT64\_EPSILON = 2.2204460492503131e-16

type.c

range.c

Example: Name: "0..2^16-1"

Model

<span id="page-49-6"></span>**[TR\_BSWMG\_00914] Tailoring the category of a Simple Type** dTo override the calculated category of a simple type in the Blueprints the tagged value xml.category

<span id="page-49-0"></span>**[TR\_BSWMG\_00915] Tailoring the export of a SwBaseType for a Simple Type** dTo control the export of a simple type as SwBaseType in the Blueprints the tagged value

**yes** export the datatype as ImplementationDataType and additionally as SwBaseType

**exclusively** export the datatype as SwBaseType only. Do not export the

<span id="page-49-2"></span>**[TR\_BSWMG\_00909] Tailoring the baseType category of a Simple Type** dTo set the category of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeCategory shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to

<span id="page-49-3"></span>**[TR\_BSWMG\_00910] Tailoring the baseTypeEncoding of a Simple Type** dTo set the baseTypeEncoding of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeEncoding shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to

<span id="page-49-4"></span>**[TR\_BSWMG\_00911] Tailoring the baseType nativeDeclaration of a Simple Type** dTo set the nativeDeclaration of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeNativeDeclaration shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported

<span id="page-49-5"></span>**[TR\_BSWMG\_00912] Tailoring the baseTypeSize of a Simple Type** dTo set the baseTypeSize of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeSize shall be added with the desired category as value. This tagged value has no effect if no SwBaseType is exported according to [\[TR\\_BSWMG\\_00915\]](#page-49-0).c

<span id="page-49-1"></span>**[TR\_BSWMG\_00935] Tailoring the byteOrder of a Simple Type** dTo set the byteOrder of the SwBaseType for a simple type in the Blueprints the tagged value xml.baseTypeByteOrder shall be added with the desired byte order as

50 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

datatype as Specification Item, thus ignoring a potential bsw.swsItemID (see

**no** export the datatype as ImplementationDataType only (this is the default case)

with the ImplementationDataType referencing the SwBaseType

xml.generateBaseType shall be added with one of these values:

shall be added with the desired category as value.c

[\[TR\\_BSWMG\\_00152\]](#page-46-1)).

[\[TR\\_BSWMG\\_00915\]](#page-49-0).c

[\[TR\\_BSWMG\\_00915\]](#page-49-0).c

according to [\[TR\\_BSWMG\\_00915\]](#page-49-0).c

c

Model

value. This tagged value has no effect if no SwBaseType is exported according to

<span id="page-50-3"></span>**[TR\_BSWMG\_00923] Tailoring the export of a CompuMethod for a DataType** dTo control the export of a CompuMethod of a DataType in the Blueprints the tagged value

This holds for all Datatypes and is not restricted to Simple Types (see

<span id="page-50-4"></span>**[TR\_BSWMG\_00924] Tailoring the export of DataConstr for a DataType** dTo control the export of DataConstr of a DataType in the Blueprints the tagged value

This holds for all Datatypes and is not restricted to Simple Types (see

<span id="page-50-2"></span>**[TR\_BSWMG\_00072] Enumeration Definition** dEach type definition representing an enumeration shall be modeled as UML Class with stereotype enumeration. It

<span id="page-50-1"></span>**[TR\_BSWMG\_00073] Enumeration Literal Definition** dAll possible literals of the enumeration shall be modeled as attributes of this class. The order of the attributes from

<span id="page-50-5"></span>**[TR\_BSWMG\_00074] Enumeration Literal Details** dThe following shall be respected

51 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

top to bottom shall represent the order of the enumeration specified.c

xml.generateCompuMethod shall be added with one of these values:

xml.generateDataConstr shall be added with one of these values:

**yes** export DataConstr if required (this is the default case)

shall be placed inside the interface specifying it.c

• The Name field shall contain the literal name.

• The field "Notes" shall contain the literal description.

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The field "Scope" shall be "Public".

**yes** export a CompuMethod if required (this is the default case)

[\[TR\\_BSWMG\\_00915\]](#page-49-0).c

**no** export no CompuMethod.

[\[TR\\_BSWMG\\_00066\]](#page-47-1)).c

**no** export no DataConstr.

[\[TR\\_BSWMG\\_00066\]](#page-47-1)).c

<span id="page-50-0"></span>**2.8.2 Enumerations**

for attributes:

Model

**[TR\_BSWMG\_00075] Enumeration Literal Value** dLiterals may have a specified

**Figure 2.23: Enumeration example**

AUTOSAR defines a standard API return type that is being used throughout the BSW stack. It is also the only return type that can be used in ClientServer type Service

"Std\_ReturnType" is being defined in the SWS Standard Types [\[3\]](#page-7-2) ([SRS\_BSW\_- 00377]). Additionally, two standard values E\_OK and E\_NOT\_OK are defined which

If these two return values are not sufficient, a BSW module is allowed to define additional return values to be used with Std\_ReturnType. Such user defined values shall

<span id="page-51-1"></span>**[TR\_BSWMG\_00089] Std\_ReturnType Extension Definition** dThe definition of a BSW module specific Std\_ReturnType extension shall be modeled as an UML Class

**[TR\_BSWMG\_00090] Std\_ReturnType Extension Name** dThe UML Class containing the Std\_ReturnType extensions shall be named "<Ma>\_ReturnType" (*Ma = Module*

**[TR\_BSWMG\_00091] Std\_ReturnType Extension Literal Definition** dAll BSW module specific possible return type extension literals shall be modeled as attributes of this class. The order of the attributes from top to bottom shall represent the order of the

<span id="page-51-2"></span>**[TR\_BSWMG\_00092] Std\_ReturnType Extension Literal Details** dThe following

52 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

fields shall be used for specifying the return type extension literals:

be prefixed with the module prefix and can be in the range 0x02–0x3f.

value; in this case it shall be placed in the field "Initial Value".c

<span id="page-51-0"></span>**2.8.3 Std\_ReturnType Extensions**

should normally be used with Std\_ReturnType.

with stereotype extra\_literals.c

Interface Operations.

*Abbreviation*).c

enumeration specified.c

c

Model

• The "Name" field shall contain the Std\_ReturnType extension literal name.

• The field "Notes" shall contain the description of the custom return value.

**[TR\_BSWMG\_00093] Std\_ReturnType Extension Literal Value** dCustom Std\_ReturnType values shall always be defined with a specified unsigned integer value larger than 1 (i.e. E\_NOT\_OK). The integral value shall be placed in the field

**Figure 2.24: Std\_ReturnType Extensions example**

In case multiple modules of a stack need to extend Std\_ReturnType in the same way, there is no need to define the extension separately for each module of the stack. The

**[TR\_BSWMG\_00173] Generic Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension specific to multiple modules shall be modeled as an UML

**[TR\_BSWMG\_00174] Generic Std\_ReturnType Extension is no Std\_ReturnType Extension** dThe generic definition of a Std\_ReturnType extension is no extension to be used by BSW modules directly. Therefore it shall not be in an realization relationship

53 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Class with stereotypes extra\_literals and generic\_type.c

• The field "Type" shall be empty.

• The field "Stereotype" shall be empty.

• The field "Scope" shall be "Public".

following modeling shall be applied:

to any BSW module.c

c

"Initial Value".c

Model

**[TR\_BSWMG\_00175] Users of Generic Std\_ReturnType Extension** dThe definition of a BSW module specific Std\_ReturnType extension that has the literals as defined by Generic Std\_ReturnType Extension shall be modeled as an UML Class with stereotype extra\_literals and derived from that Generic Std\_ReturnType Exten-

Note that Std\_ReturnType Extensions derived from a Generic Std\_ReturnType Extension may define their own literals as well, in addition to the literals they derive from the

<span id="page-53-5"></span>**[TR\_BSWMG\_00928] Symbol Definition** dTo model symbol definitions (#define in

<span id="page-53-7"></span>**[TR\_BSWMG\_00929] Symbol Basetypes** dThe optional basetype of a symbol shall be modeled as generalization to the class stereotyped type representing the

<span id="page-53-3"></span>**[TR\_BSWMG\_00403] Array Type Definition** dAn array type shall be modeled as a class of stereotype array. To define the type of the array elements, a generaliza-

<span id="page-53-6"></span>**[TR\_BSWMG\_00409] Array Size Definition** dThe array size shall optionally be spec-

<span id="page-53-4"></span>**[TR\_BSWMG\_00076] Structure Type Definition** dEach type definition representing a structure declaration shall be modeled as a UML Class with the stereotype

**[TR\_BSWMG\_00077] Structure Member Definition** dAll members of a structure shall be defined as attributes of this class. The ordering of the attributes shall be the same

54 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

resulting code), a class shall be modeled with the stereotype symbol.c

sion. Apart from that it shall be modeled as a usual Std\_ReturnType Extension.c

Generic Std\_ReturnType Extension.

tion relationship to the type shall be created.c

ified using the tagged value Vh.ArraySize.c

<span id="page-53-0"></span>**2.8.4 Symbols (#define)**

basetype.c

<span id="page-53-1"></span>**2.8.5 Arrays**

<span id="page-53-2"></span>**2.8.6 Structures**

structure.c

as expected in the generated table.c

Model

**[TR\_BSWMG\_00078] Structure Member Details** dThe following shall be respected

**Figure 2.25: Structure example**

<span id="page-54-1"></span>**[TR\_BSWMG\_00185] Union Type Definition** dEach type definition representing a union declaration shall be modeled as a UML Class with the stereotype union.c

<span id="page-54-2"></span>**[TR\_BSWMG\_00186] Union Member Definition** dAll members of a union shall be defined as attributes of this class. The ordering of the attributes shall be the same as

<span id="page-54-3"></span>**[TR\_BSWMG\_00187] Union Member Details** dThe following shall be respected for

55 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

• The "Name" field shall contain the name of the attribute.

• The field "Type" shall select the existing type.

• The "Containtment" shall be "Not Specified".

• The field "Scope" shall be "Public".

for attributes:

<span id="page-54-0"></span>**2.8.7 Unions**

attributes:

c

expected in the generated table.c

c

Model

<span id="page-55-1"></span>**[TR\_BSWMG\_00404] Pointer Type Definition** dA pointer type shall be modeled as a class of stereotype pointer. To define the type of the referenced data, a gener-

<span id="page-55-2"></span>**[TR\_BSWMG\_00916] Const Pointer Type Definition** dA const pointer type shall be modeled exactly as pointer type ([\[TR\\_BSWMG\\_00404\]](#page-55-1)) with the exception that the

**Figure 2.26: Schematic overview of type definitions**

56 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<span id="page-55-0"></span>**2.8.8 Pointer Types**

alization relationship to the type shall be created.c

stereotye constpointer shall be applied.c

Model

<span id="page-56-4"></span>**[TR\_BSWMG\_00188] Function Pointer Type Definition** dEach type definition representing a function pointer declaration shall be modeled as a UML Class with the

<span id="page-56-5"></span>**[TR\_BSWMG\_00189] Function Pointer Function Definition** dThe signature of the anonymous function for the function pointer shall be modeled as operation within the UML Class representing the type definition. It shall be named equally to the UML Class

<span id="page-56-6"></span>**[TR\_BSWMG\_00190] Function Pointer Parameter Definition** dFunction parameters and return value for Function Pointers are optional and shall be modeled as for API Functions i.e. according to [\[TR\\_BSWMG\\_00020\]](#page-21-2), [\[TR\\_BSWMG\\_00032\]](#page-21-3),

Bitfield types represent an efficient way of encoding a number of independent variables within one type. This is done by breaking down the bitfield type into compartments of

One typical application is the implementation of independent boolean variables or "bit flags" (i.e. binary flags); each of these flags takes up one bit in the bitfield, and can be

However, Bitfields are not limited to bit flags: They can also contain one or more groups of bits that can be interpreted as a small-range enumeration type per group

Both use cases can be mixed and implemented in several instances within the same

The bitfield type can additionally define value literals in order to assign concrete mean-

<span id="page-56-2"></span>**[TR\_BSWMG\_00079] Bitfield Type Definition** dEach type definition representing a bitfield declaration shall be modeled as a UML Class with the stereotype

<span id="page-56-3"></span>**[TR\_BSWMG\_00080] Bitfield: Bit Flag Definitions** dBinary "bit flags" shall be mod-

57 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

eled as attributes of the bitfield type using the stereotype bitflag.c

bitfield type. The definition of the bitfield compartments is done using bitmasks.

[\[TR\\_BSWMG\\_00033\]](#page-21-4), [\[TR\\_BSWMG\\_00021\]](#page-21-5), [\[TR\\_BSWMG\\_00023\]](#page-21-1).c

set to true or false independently of all other flags contained in the type.

individual bit flags or bit ranges containing a series of bits.

<span id="page-56-0"></span>**2.8.9 Function Pointers**

name.c

<span id="page-56-1"></span>**2.8.10 Bitfields**

("bit range").

ing to the masked values.

bitfield.c

stereotype functionpointer.c

Model

**[TR\_BSWMG\_00081] Bitfield: Bit Flag Value interpretation** dThe two possible values of "bit flags" shall always be interpreted as "TRUE" and "FALSE". In case a binary value shall be interpreted differently, it shall be modeled as a Bit Range (see below).c

<span id="page-57-1"></span>**[TR\_BSWMG\_00082] Bitfield: Bit Flag Details** dThe following shall be respected for

• The "Name" field shall contain the name of the bit flag. (ARXML: Short-Label of

• The field "Initial Value" shall contain the bit flag value either in hexadecimal (e.g.

**Figure 2.27: Bitfield bitflag example**

<span id="page-57-0"></span>**[TR\_BSWMG\_00083] Bitfield: Bit Range Definitions** dBit Ranges are continuous bit regions containing one or more bits. Bit Ranges shall be modeled as attributes of the

<span id="page-57-2"></span>**[TR\_BSWMG\_00084] Bitfield: Bit Range Details** dThe following shall be respected

• The "Name" field shall contain the name of the bit range. (ARXML: Short-Label)

• The field "Initial Value" shall contain a bit mask representing the bit range, see

58 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Bit Flag attributes:

c

CompuScale)

• The field "Type" shall be empty.

• The field "Alias" shall be empty.

• The field "Scope" shall be "Public".

bitfield type using the stereotype bitrange.c

• The field "Type" shall be empty.

for Bit Range attributes:

below.

0x10) or in binary (e.g. 0b00010000) representation.

• The field "Notes" shall describe the meaning of the bit flag.

• The field "Stereotype" shall be bitflag.

Model

• The field "Stereotype" shall be bitrange.

<span id="page-58-0"></span>**2.8.11 Implicit Dependencies between Data Types**

• The field "Notes" shall describe the meaning of the bit range.

<span id="page-58-1"></span>**[TR\_BSWMG\_00085] Bitfield: Bit Range Mask Value** dThe size and location of the bits used for the bit range shall be specified as a bitmask using either hexadecimal (e.g. 0x1c) or GCC binary notation, e.g. 0b00011100. This mask value shall be placed

<span id="page-58-2"></span>**[TR\_BSWMG\_00087] Bitfield: Bit Range Value Definition** dA bit range can assume a number of different values. The meaning of these values shall be specified by corresponding bitflag attributes that match the mask from the Bit Range Mask Value

**Figure 2.28: Bitfield Bitflag and Bitrange combined example**

There are use cases where modeled datatypes implicitly depend on other datatypes.

For example the enumeration WEthTrcv\_SetChanRxParamIdType – when used in an API call – defines which other datatype to use for another parameter of the API

This is an implicit dependency i.e. it is not explicitly modeled which the dependent datatypes are. It is only described in prose and not even in the BSWUMLModel but in

In order to create tables of imported types of a module (see [\[TR\\_BSWMG\\_00098\]](#page-16-1)), implicit dependencies are unfortunate as they cannot be recognized by an automated

To mitigate this problem, whenever such implicit dependencies occur, they shall be

59 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

made explicit by adding a dependency relation between the two datatypes.

• The field "Alias" shall be empty.

in the field "Initial Value".c

([\[TR\\_BSWMG\\_00085\]](#page-58-1)).c

function.

the SWS.

model processor.

c

• The field "Scope" shall be "Public".

Model

<span id="page-59-0"></span>**[TR\_BSWMG\_00933] Make implicit datatype dependencies explicit** dIn order to explicitly model an otherwise implicit dependency between two datatypes, a dependency relation shall be added from the depending datatype to the dependent datatype. This

For the datatype WEthTrcv\_SetChanRxParamIdType from the example above, the

«dependentType»

«dependentType»

«dependentType»

«dependentType»

«dependentType»

«dependentType»

**Figure 2.29: Example for explicit datatype dependencies in the WEthTrcv module**

Parameters of API functions as well as datatype members (e.g. structure elements) may reference data types. Usually, those references to datatypes are straight forward

However, there is need to support cases where the simple reference by type name is

<span id="page-59-2"></span>**[TR\_BSWMG\_00905] References to equally named Datatypes** dIn case a API function parameter or datatype member has a type that cannot be uniquely determined by name (e.g. a datatype that exists in different equally named variants) the reference to the datatype shall be supported by adding the tagged value bsw.typeRef.aName at

60 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

cross-references by setting the type (see [\[TR\\_BSWMG\\_00032\]](#page-21-3)).

dependencies shall have the stereotype dependentType.c

following dependencies shall be modelled:

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanRxParamIdType literals WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanTxParamIdType literals WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

<span id="page-59-1"></span>**2.8.12 References to Data Types**

not sufficient:

Model

uint8

uint16

uint32

uint16

«type» WEthTrcv\_Types::WEthTrcv\_RadioModeType + WETHTRCV\_MODE\_OFF: uint32 = 0x00 + WETHTRCV\_MODE\_RX: uint32 = 0x01 + WETHTRCV\_MODE\_RX\_TX: uint32 = 0x03 + WETHTRCV\_MODE\_SWITCHED: uint32 = 0x04 + WETHTRCV\_MODE\_TX: uint32 = 0x02

«type» WEthTrcv\_Types::WEthTrcv\_TxPwrLvlType

+ 0x0000004..0xFFFFFFF: uint32

«type» WEthTrcv\_Types::WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

«type» WEthTrcv\_Types::WEthTrcv\_RssiType

«range» + 0x05..0xFF: uint32

«range» + 0..399: uint16 + 400..65535: uint16

«range»

+ 0..399: uint16 + 400..65535: uint16

the parameter/type member. The value shall be the aName of the referenced datatype,

<span id="page-60-2"></span>**[TR\_BSWMG\_00918] References to Datatypes that are not modelled** dIn case a API function parameter or datatype member has a type that is not part of the BSWUMLModel (e.g. a placeholder for an implementation-defined type) this shall be marked by setting the stereotype bswNoModeledType at the parameter/type

Rationale for [\[TR\\_BSWMG\\_00918\]](#page-60-2): Only by setting the stereotpye bswNoModeledType it can be clearly distinguished between explicitly set-

There is a similar use case to model a datatype derived from a datatype that does not exist in the model. In this case a generalization and a parent datatype as target of that generalization have to be modeled anyway. But the parent datatype shall be marked as being no BSWUML datatype in order to be able to suppress export of that datatype:

<span id="page-60-3"></span>**[TR\_BSWMG\_00919] Parent Datatypes that are not modelled** dIn case a datatype is derived from a parent type that is not part of the BSWUMLModel (e.g. a placeholder for an implementation-defined type) this shall be modelled by creating a class for the parent type with the stereotype generic\_type and a generalization from the

**Note:** It might happen that a datatype reference (e.g. from a operation parameter or a datatype attribute) occurs that points to a generic\_type. Please note that this is not supported per se as generic\_types are a vehicle to model supertypes / type hierarchies only. In those cases, the stereotype bswNoModeledType still

Many model elements in the BSW UML Model are configurable since they depend on the configuration of the basis software (EcuC). Therefore, so called "blueprint conditions" have been introduced into BSW model to express e.g. that the existence of ports

<span id="page-60-1"></span>**2.9.1 Examples of defining of variability in AUTOSAR R4.0.3 SWS documents**

The following listing shows examples of the old syntax of modeling / defining of variability in AUTOSAR R4.0.3 SWS documents. The variability was defined informal as

61 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

which will uniquely determine the datatype as of [\[TR\\_BSWMG\\_00031\]](#page-12-5).c

ting a datatype that is not modelled or a typographical error.

derived datatype to the parent datatype.c

has to be added to the referencing element.

<span id="page-60-0"></span>**2.9 Variability of model elements**

depends on the existence of specific EcuC parameters.

member.c

comments.

Model

Variability in Ports: Service ComM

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

Variability in provided interface type:

INOUT uint16 currentDataLength,

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560);

 //Request to application for synchronous comparing key //(DcmDspSecurityUsePort = USE\_SYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>], ERR{E\_NOT\_OK, E\_COMPARE\_KEY\_FAILED});

 //Request to application for asynchronous comparing key //(DcmDspSecurityUsePort = USE\_ASYNCH\_CLIENT\_SERVER) CompareKey(IN uint8 Key[<DcmDspSecurityKeySize>],

Variability in provided client server operations parameters and types:

ERR{E\_NOT\_OK, E\_PENDING, E\_COMPARE\_KEY\_FAILED});

// <datatype> dataIn1,..., defines multiple parameters of

// uint8\* dataInN for the last parameter is a concrete

IN <datatype> dataIn1,..., IN uint8 dataInN[( <

 OUT Dcm\_NegativeResponseCodeType ErrorCode, ERR{E\_NOT\_OK, DCM\_E\_PENDING, E\_FORCE\_RCRRP });

OUT <datatype> dataOut1,..., OUT uint8 dataOutN[( <

62 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

DcmDspRoutineSignalLength of DcmDspStartRoutineInSignal>

DcmDspRoutineSignalLength of DcmDspStartRoutineOutSignal>

 { ...

...

 ... }

 { ...

}

...

StartFlex(

 ... };

Model

<sup>1</sup> ClientServerInterface DataServices:

to USE\_DATA\_SENDER\_RECEIVER):

tern shall be defined in tagged value Vh.NamePattern.c

<sup>3</sup> Vh.NamePattern.BlueprintPolicy.DerivationGuide: <sup>4</sup> Name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

<sup>1</sup> SenderReceiver DataServices:

<span id="page-62-0"></span>**2.9.2 Modeling of variability**

Variability example of a port:

<sup>5</sup> Vh.NamePattern: <sup>6</sup> CL\_{Name}

<sup>1</sup> Vh.BlueprintCondition:

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

<sup>3</sup> Using the concepts of the SW-C template, the interface is defined as

<span id="page-62-4"></span>**[TR\_BSWMG\_00500] Variability: NamePatterns** dIf the number of occurrences of a model element is depending on a the occurrences of EcuC containers, the condition shall defined in tagged value Vh.NamePattern.BlueprintPolicy.DerivationGuide and the Namepat-

<span id="page-62-1"></span>**[TR\_BSWMG\_00501] Variability: Blueprint Conditions** dTo define variability of a

<span id="page-62-2"></span>**[TR\_BSWMG\_00507] Variability: Configurable reference to Port Interface** dIf the reference to a port interface is configurable by EcuC the tagged value

<span id="page-62-3"></span>**[TR\_BSWMG\_00155] Variability: Port Interface with configurable isService attribute** dIf the value of the isService attribute depends on a EcuC parameter the tagged value Vh.isService.BlueprintPolicy.DerivationGuide shall be used. The

63 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

BswMSwcModeNotificationModeDeclarationGroupPrototypeRef)}.parent

Vh.InterfaceRef.BlueprintPolicy.DerivationGuide shall be used.c

Configurable interface reference of a port (BswM modeNotificationPort):

<sup>2</sup> {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/ BswMModeRequestSource/BswMSwcModeNotification.

<sup>1</sup> Vh.InterfaceRef.BlueprintPolicy.DerivationGuide:

model element the tagged value Vh.BlueprintCondition shall be used.c

<sup>2</sup> {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

follows if ClientServer interface is used (DcmDspDataUsePort set to USE\_DATA\_SYNCH\_CLIENT\_SERVER or USE\_DATA\_ASYNCH\_CLIENT\_SERVER):

follows if SenderReceiver interface is used (DcmDspDataUsePort set

2

2

Model

value of the tagged value shall be set to the blueprint condition referencing the EcuC

<span id="page-63-0"></span>**[TR\_BSWMG\_00917] Variability: Port Interface with configurable class** dIf the class of a port interface (ClientServerInterface, ModeSwitchInterface, or SenderReceiverInterface) is dependent on EcuC parameters, this shall be modelled by an interface with stereotype AbstractInterface which is referenced by the port. The possible classes of the interface shall be modelled by two or more interfaces with their respective stereotype that are derived from the abstract interface. The applicability of the interface class shall be modelled with the tagged value

<span id="page-63-2"></span>**[TR\_BSWMG\_00908] Variability: SenderReceiverInterface with configurable data element type** dIf the datatype of a data element of a SenderReceiverInterface depends on EcuC parameters the tagged value Vh.TypeRef.BueprintPolicy.DerivationGuide shall be used to express

**[TR\_BSWMG\_00070] Blueprint Conditions for Derived Datatypes** dIf a type is derived from more than one other data type, the generalization dependency shall have a tagged value Vh.BlueprintCondition which specifies the exact conditions for selecting the associated data type. (e.g., Vh.BlueprintCondition=platform de-

<span id="page-63-1"></span>**[TR\_BSWMG\_00503] Blueprint Policies for Datatype CompuMethods** dTo define blueprint policies for a type's compu method the tagged value Vh.compuMethod.BlueprintPolicy with the legal values "not-modifiable",

The blueprint derivation guide shall be described by the tagged value

To explicitly set the maximal and minimal number of elements for a blueprint policy list the tagged values Vh.compuMethod.BlueprintPolicy.maxElements and

64 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

Vh.compuMethod.BlueprintPolicy.minElements shall be used.c

Vh.compuMethod.BlueprintPolicy.DerivationGuide.

It is not applicable for blueprint policy not-modifiable.

<sup>3</sup> Vh.compuMethod.BlueprintPolicy.maxElements:

<sup>5</sup> Vh.compuMethod.BlueprintPolicy.minElements:

<sup>10</sup> 0x01...0x3F is configuration dependent

<sup>7</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.1:

<sup>9</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.2:

<sup>1</sup> Vh.compuMethod.BlueprintPolicy:

Vh.blueprintCondition at the generalizations to the abstract interface.c

parameter.c

the dependency.c

pendent)c

<sup>2</sup> list

<sup>4</sup> 3

<sup>6</sup> 1

<sup>8</sup> 0x00 is locked

"list", or "single" shall be used.

Model

<sup>11</sup> Vh.compuMethod.BlueprintPolicy.DerivationGuide.3:

<span id="page-64-0"></span>**[TR\_BSWMG\_00504] Blueprint Policies for Datatype DataContraints** dTo define blueprint policies for a type's data constr the tagged value Vh.dataConstr.lower-Limit.BlueprintPolicy.DerivationGuide for the lower limit and the tagged value Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide for

<span id="page-64-2"></span>**[TR\_BSWMG\_00505] Blueprint Policies for Datatype DataContraints explicit limits** dTo explicitly set the lower and upper limit the tagged values Vh.dataConstr.lowerLimit.value and

<span id="page-64-1"></span>**[TR\_BSWMG\_00506] Blueprint Policies for Datatype DataContraints explicit blueprintValues** dTo explicitly set the lower and upper blueprintValue the tagged values Vh.dataConstr.lowerLimit.blueprintValue and

<sup>2</sup> For each user, a unique value must be defined at system generation

<sup>9</sup> For each user, a unique value must be defined at system generation

**[TR\_BSWMG\_00411] Configurable literals for Enumeration Types** dFor each BlueprintCondition delivering names of literals an attribute have to be defined. The

**[TR\_BSWMG\_00412] Configurable literals for Enumeration Types** dThe Blueprint-Condition delivering names of literals an attribute have to be defined on the attribute

65 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

time. Maximum number of users is 255. Legal user IDs are in the

time. Maximum number of users is 255. Legal user IDs are in the

<sup>12</sup> 0x40...0xFF is Reserved by Document

Vh.dataConstr.upperLimit.value shall be used.c

Vh.dataConstr.upperLimit.blueprintValue shall be used.c

<sup>1</sup> Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide:

<sup>8</sup> Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide:

name of the attribute has to be the namepattern e.g. "ResetMode".c

the upper limit shall be used.c

range 0 .. 254;

range 0 .. 254;

<sup>12</sup> Vh.dataConstr.upperLimit.value:

<sup>5</sup> Vh.dataConstr.lowerLimit.value:

<sup>4</sup> min 0

7

<sup>6</sup> undefined

<sup>11</sup> max 254

<sup>13</sup> undefined

<sup>3</sup> Vh.dataConstr.lowerLimit.blueprintValue:

<sup>10</sup> Vh.dataConstr.upperLimit.blueprintValue:

using the tagged value Vh.BlueprintCondition.c

Model

<span id="page-65-2"></span>**[TR\_BSWMG\_00413] Configurable literals for Enumeration Types** dThe value of configurable literals shall be defined on the attribute using the tagged value Vh.BlueprintValue. The value field shall be set to the variable used in tagged

Example of configurable literals for an enumeration type (EcuM\_ShutdownModeType): The literals of this data type is a union of configured EcuMResetModes and EcuM-SleepModes. Therefor two attribute have to be modeled containing the condition to get

<sup>5</sup> ResetMode = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/

EcuMFlexConfiguration/EcuMResetMode.EcuMResetModeId)}

<sup>5</sup> SleepMode = {ecuc(EcuM/EcuMConfiguration/EcuMCommonConfiguration/

<sup>7</sup> SleepModeId = {ecuc(EcuM/EcuMConfiguration/EcuMCommonConfiguration/

<span id="page-65-1"></span>**[TR\_BSWMG\_00907] Variable Bitflags in Bitfields** dBitflags in Bitfields might be subject to variability. In this case the stereotype variablebitflag shall be applied to the attribute representing the bitflag instead of bitflag. The variable name and value of this bitflag may be set via the respective tagged values

The tagged values defined in this section now describe legacy-notation of variability in

They are still widely in use and supported by the model processing. However, at some point in the future that notation will be marked as deprecated and eventually removed

Instead, the new notation, as decribed below ([\[TR\\_BSWMG\\_00934\]](#page-65-0)), will be used

<span id="page-65-0"></span>**[TR\_BSWMG\_00934] Variability of model elements expressed in ARMQL** dTo express the variability of a model element using the ARMQL notation (as defined in [\[4\]](#page-7-3),

66 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

the literals names and the condition to get the IDs for the literals.

<sup>7</sup> ResetModeId = {256 + ecuc(EcuM/EcuMConfiguration/

value Vh.BlueprintValue.c

3

3

<sup>1</sup> Attribute name: {ResetMode} <sup>2</sup> Attribute value: {ResetModeId}

<sup>1</sup> Attribute name: {SleepMode} <sup>2</sup> Attribute value : {SleepModeId}

<sup>4</sup> Vh.BlueprintCondition:

<sup>6</sup> Vh.BlueprintValue:

the BSW UML Model.

exclusively.

EcuMResetMode.SHORT-NAME)}

EcuMSleepMode.SHORT-NAME)}

Vh.AttributeName and Vh.AttributeValue.c

from the model and from this modeling guide entirely.

**Note: Changes to modeling of variability**

EcuMSleepMode.EcuMSleepModeId)}

<sup>4</sup> Vh.BlueprintCondition:

<sup>6</sup> Vh.BlueprintValue:

Model

section 4.10) the required ARMQL-statements shall be appended to the "Notes" field of the element following the keyword @FORMAL\_BLUEPRINT\_GENERATOR!. All text after

**[TR\_BSWMG\_00165] ErrorClassification model location** dAll additional elements of error classification modeling shall be placed in a package "ErrorClassification". This

<span id="page-66-1"></span>**[TR\_BSWMG\_00166] Modeling of ErrorSets** dFor each kind of errors a module uses a class stereotyped ErrorSet shall be created and aggregated by the module

component. The classes shall be named after the kind of errors they represent:

Note: Only the error sets that are actually used by the module shall be modeled.

bsw.swsItemId is used to specify the SWS Item ID of an error set.c

<span id="page-66-2"></span>**[TR\_BSWMG\_00167] SWS Item ID of an ErrorSet** dThe tagged value

<span id="page-66-3"></span>**[TR\_BSWMG\_00168] Up-traces of an ErrorSet** dThe tagged value bsw.traceRefs is used to specify up-traces to requirements for an error set. Multiple requirement IDs

67 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

that keyword is interpreted as ARMQL statements.c

element : ECV.subEltList("MyModule");

Applicable = element.subElt("IsAppl").value();

Name = element.shortname();

<span id="page-66-0"></span>**2.10 Modeling of Error classification**

packages shall be a child package of the module package.c

Example note to an element with ARMQL: ... the element's desription...

@FORMAL\_BLUEPRINT\_GENERATOR!

FOR

LET

WHERE

Applicable;

• Development Errors

have to be separated by a comma.c

• Runtime Errors

c

Model

<span id="page-67-1"></span>**[TR\_BSWMG\_00169] Modeling of DevelopmentErrors** dA Development Error shall be modeled as class stereotyped DevelopmentError aggregated at the

<span id="page-67-2"></span>**[TR\_BSWMG\_00170] Modeling of RuntimeErrors** dA Runtime Error shall be modeled as class stereotyped RuntimeError aggregated at the ErrorSet

<span id="page-67-5"></span>**[TR\_BSWMG\_00172] Specific Modeling of Errors in ErrorSets** dAny Error modeled as in [\[TR\\_BSWMG\\_00169\]](#page-67-1) and [\[TR\\_BSWMG\\_00170\]](#page-67-2) shall be named after the desired error name. It shall contain an attribute ErrorCode, which shall have the initial value set to the desired error value. The description of the class shall be the desired error

AUTOSAR introduced the possibility to attach life-cycle-related information to all (Referrable) specification elements with the Life Cycle Concept in R4.1.1. In a nutshell, a LifeCycleInfo element can be created for a specification element to document

<span id="page-67-3"></span>**[TR\_BSWMG\_00700] Model elements that support life cycle information** dIn the BSW model the following modeling elements shall be able to have life cycle information:

<span id="page-67-4"></span>**[TR\_BSWMG\_00702] Tagged values for life cycle information on model elements** dThe following tagged values can be used to document life cycle information of a model

68 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

ErrorSet named "DevelopmentErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-66-1)).c

named "RuntimeErrors" (see [\[TR\\_BSWMG\\_00166\]](#page-66-1)).c

<span id="page-67-0"></span>**2.11 Modeling of Life Cycle information**

its life cycle state - see [\[4\]](#page-7-3), chapter 11.3.2.

• API Functions

• port interfaces

• ModeDeclarationGroups

• mandatory-interfaces-lists

• optional-interfaces-lists

• error-classification-sets

element (see [\[TR\\_BSWMG\\_00700\]](#page-67-3)):

• imported-types-lists

• datatypes

• ports

c

description.c

Model

**atp.Status** A value from the official AUTOSAR lifecycle definitions [\[5\]](#page-7-4)

**atp.StatusRevisionEnd** (optional) End of applicability of LifeCycleInfo

lifecycle-information to. This is mitigated by modified tagged values:

[\[TR\\_BSWMG\\_00702\]](#page-67-4) prefixed by bsw.importedTypes..c

[\[TR\\_BSWMG\\_00702\]](#page-67-4) prefixed by bsw.mandatory..c

[\[TR\\_BSWMG\\_00702\]](#page-67-4) prefixed by bsw.optional..c

<span id="page-68-0"></span>**2.12 Diagrams**

"FrTp\_header".c

<span id="page-68-1"></span>**2.12.1 Header File Modeling**

**atp.StatusRevisionBegin** (optional) Beginning of applicability of LifeCycleInfo

**atp.StatusUseInstead** (optional) The element that replaces an "obsolete" or a

Imported-types-lists, mandatory-interfaces-lists, and optional-interfaces-lists do not have a corresponding model element where to add tagged values representing

<span id="page-68-2"></span>**[TR\_BSWMG\_00703] Valid tagged values for life cycle information on Imported Types of a module** dThe following tagged values can be used to document life cycle information on Imported Types of a module: All tagged values listed in

<span id="page-68-3"></span>**[TR\_BSWMG\_00704] Valid tagged values for life cycle information on Mandatory Interfaces of a module** dThe following tagged values can be used to document life cycle information on Mandatory Interfaces of a module: All tagged values listed in

<span id="page-68-4"></span>**[TR\_BSWMG\_00705] Valid tagged values for life cycle information on Optional Interfaces of a module** dThe following tagged values can be used to document life cycle information on Optional Interfaces of a module: All tagged values listed in

**[TR\_BSWMG\_00600] Header File Diagram** dThe module package shall contain a

**[TR\_BSWMG\_00601] Naming of Header File Diagram** dThe name of the header file diagram shall be the name of the *module component* followed by "\_header", e.g.

69 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

*header file diagram* (Enterprise Architect: UML Component Diagram).c

**atp.StatusComment** (optional) Explanatory comment

"removed" model element

c

Model

<span id="page-69-2"></span>**[TR\_BSWMG\_00602] Header and Source Code Artifacts** dDocument artifacts shall be declared either as header or source file using the stereotypes header and

**[TR\_BSWMG\_00603] Document Artifact Location** dDocument artifacts shall be

**[TR\_BSWMG\_00604] Include Dependency of Document Artifacts** dDocument artifacts can include other artifacts using a dependency with stereotype include. With the additional stereotype optional, optional inclusion can be expressed.c

**[TR\_BSWMG\_00605] Optional Include Dependency of Document Artifacts** dOptional inclusion can be expressed by specifying the additional stereotype

**[TR\_BSWMG\_00901] Usage of Sequence Diagrams** dFor modeling interactions of

<span id="page-69-4"></span>**[TR\_BSWMG\_00902] Location of Sequence Diagrams** dAll sequence diagrams shall

**[TR\_BSWMG\_00801] Usage of State Machine Diagrams** dFor modeling state dependencies within and between elements, state machine diagrams shall be used.c

<span id="page-69-3"></span>**[TR\_BSWMG\_00920] Location of State Machine Diagrams** dAll state machine dia-

70 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

grams shall be placed within the "Documentation Drawings" package.c

placed in the module package of the defining BSW module.c

optional on an include dependency.c

different modules, sequence diagrams shall be used.c

be placed within the "Interaction Views" package.c

<span id="page-69-0"></span>**2.12.2 Sequence Diagrams**

<span id="page-69-1"></span>**2.12.3 State Machine Diagrams**

source.c

Model

[\[TR\\_BSWMG\\_00129\]](#page-23-2)

5

71 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<span id="page-70-0"></span>**A Stereotypes and Tagged Values defined for the**

**Stereotype Applicable to [UML model element] Specified in**

AbstractInterface class [\[TR\\_BSWMG\\_00917\]](#page-63-0) abswMapping dependency [\[TR\\_BSWMG\\_00111\]](#page-37-1) abswModeType composition [\[TR\\_BSWMG\\_00205\]](#page-41-1) abswOperation composition [\[TR\\_BSWMG\\_00104\]](#page-36-1) abswPortRef dependency [\[TR\\_BSWMG\\_00120\]](#page-44-1) abswPossibleError composition [\[TR\\_BSWMG\\_00109\]](#page-37-2) abswPossibleErrorRef dependency [\[TR\\_BSWMG\\_00110\]](#page-37-3) abswRequires dependency [\[TR\\_BSWMG\\_00101\]](#page-44-2) ApplicationError class [\[TR\\_BSWMG\\_00108\]](#page-37-4) array class [\[TR\\_BSWMG\\_00403\]](#page-53-3) bitfield class [\[TR\\_BSWMG\\_00079\]](#page-56-2) bitflag attribute [\[TR\\_BSWMG\\_00080\]](#page-56-3) bitrange attribute [\[TR\\_BSWMG\\_00083\]](#page-57-0) bswNoModeledType parameter, attribute [\[TR\\_BSWMG\\_00918\]](#page-60-2) callback operation [\[TR\\_BSWMG\\_00157\]](#page-27-3) callout operation [\[TR\\_BSWMG\\_00016\]](#page-18-0) ClientServerInterface class [\[TR\\_BSWMG\\_00102\]](#page-35-1) ClientServerOperation class [\[TR\\_BSWMG\\_00103\]](#page-36-0) configurable dependency [\[TR\\_BSWMG\\_00059\]](#page-29-0) constpointer class [\[TR\\_BSWMG\\_00916\]](#page-55-2) dependentType dependency [\[TR\\_BSWMG\\_00933\]](#page-59-0) derived\_generic\_interface interface [\[TR\\_BSWMG\\_00134\]](#page-24-3) DevelopmentError class [\[TR\\_BSWMG\\_00169\]](#page-67-1) enumeration class [\[TR\\_BSWMG\\_00072\]](#page-50-2) ErrorSet class [\[TR\\_BSWMG\\_00166\]](#page-66-1) extra\_literals class [\[TR\\_BSWMG\\_00089\]](#page-51-1) function operation [\[TR\\_BSWMG\\_00016\]](#page-18-0) function\_blueprint operation [\[TR\\_BSWMG\\_00133\]](#page-24-4) functionpointer class [\[TR\\_BSWMG\\_00188\]](#page-56-4) generic\_interface interface [\[TR\\_BSWMG\\_00061\]](#page-24-5) generic\_type class [\[TR\\_BSWMG\\_00919\]](#page-60-3) header artifact [\[TR\\_BSWMG\\_00602\]](#page-69-2) interface interface [\[TR\\_BSWMG\\_00012\]](#page-18-1) mandatory dependency [\[TR\\_BSWMG\\_00043\]](#page-33-1) ModeDeclaration class [\[TR\\_BSWMG\\_00204\]](#page-41-0) ModeDeclarationGroup class [\[TR\\_BSWMG\\_00203\]](#page-41-2) ModeSwitchInterface class [\[TR\\_BSWMG\\_00102\]](#page-35-1) module component [\[TR\\_BSWMG\\_00003\]](#page-15-2) multiple parameter [\[TR\\_BSWMG\\_00130\]](#page-23-0) mutualexcl parameter [\[TR\\_BSWMG\\_00131\]](#page-23-1) optional dependency, parameter [\[TR\\_BSWMG\\_00046\]](#page-34-3),

**BSWUMLModel**

Model

4

**Table A.1: Stereotypes used in the BSWUMLModel**

aName named bsw element [\[TR\\_BSWMG\\_00031\]](#page-12-5) atp.Status specification element [\[TR\\_BSWMG\\_00702\]](#page-67-4) atp.StatusComment specification element [\[TR\\_BSWMG\\_00702\]](#page-67-4) atp.StatusRevisionBegin specification element [\[TR\\_BSWMG\\_00702\]](#page-67-4) atp.StatusRevisionEnd specification element [\[TR\\_BSWMG\\_00702\]](#page-67-4) atp.StatusUseInstead specification element [\[TR\\_BSWMG\\_00702\]](#page-67-4) bsw.calltype configurable-dependency [\[TR\\_BSWMG\\_00903\]](#page-30-1) bsw.entryKind configurable-dependency [\[TR\\_BSWMG\\_00904\]](#page-29-1) bsw.extendsModule module [\[TR\\_BSWMG\\_00184\]](#page-16-2) bsw.externalSpecification API function, datatype [\[TR\\_BSWMG\\_00930\]](#page-14-0) bsw.headerFile API function, datatype [\[TR\\_BSWMG\\_00140\]](#page-20-2),

bsw.importedTypes.atp.Status module [\[TR\\_BSWMG\\_00703\]](#page-68-2) bsw.importedTypes.atp.StatusComment module [\[TR\\_BSWMG\\_00703\]](#page-68-2) bsw.importedTypes.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00703\]](#page-68-2) bsw.importedTypes.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00703\]](#page-68-2) bsw.importedTypes.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00703\]](#page-68-2) bsw.importedTypes.swsItemId module [\[TR\\_BSWMG\\_00098\]](#page-16-1) bsw.importedTypes.traceRefs module [\[TR\\_BSWMG\\_00099\]](#page-16-3) 5

72 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

**model element]**[2](#page-71-0)

**Tagged Value Applicable to [BSWUML**

<span id="page-71-0"></span><sup>2</sup>For the definition of the terms used here, please see Table [Table](#page-0-0) [A.3.](#page-0-0)

**Stereotype Applicable to [UML model element] Specified in**

PDAV attribute [\[TR\\_BSWMG\\_00122\]](#page-44-3) pointer class [\[TR\\_BSWMG\\_00404\]](#page-55-1) PortAPIOption class [\[TR\\_BSWMG\\_00118\]](#page-44-4) PPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-44-5) PRPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-44-5) range attribute [\[TR\\_BSWMG\\_00071\]](#page-48-1) realize realization [\[TR\\_BSWMG\\_00015\]](#page-18-2) RPortPrototype port [\[TR\\_BSWMG\\_00100\]](#page-44-5) RuntimeError class [\[TR\\_BSWMG\\_00170\]](#page-67-2) scheduled\_function operation [\[TR\\_BSWMG\\_00037\]](#page-20-1) SenderReceiverInterface class [\[TR\\_BSWMG\\_00102\]](#page-35-1) source artifact [\[TR\\_BSWMG\\_00602\]](#page-69-2) structure class [\[TR\\_BSWMG\\_00076\]](#page-53-4) symbol class [\[TR\\_BSWMG\\_00928\]](#page-53-5) type class [\[TR\\_BSWMG\\_00066\]](#page-47-1) union class [\[TR\\_BSWMG\\_00185\]](#page-54-1) use dependency [\[TR\\_BSWMG\\_00921\]](#page-34-4) variablebitflag attribute [\[TR\\_BSWMG\\_00907\]](#page-65-1) Model

AUTOSAR CP R24-11

**Specified in**

[\[TR\\_BSWMG\\_00141\]](#page-46-2)

4

bsw.isService port interface [\[TR\\_BSWMG\\_00154\]](#page-35-2) bsw.mandatory.atp.Status module [\[TR\\_BSWMG\\_00704\]](#page-68-3) bsw.mandatory.atp.StatusComment module [\[TR\\_BSWMG\\_00704\]](#page-68-3) bsw.mandatory.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00704\]](#page-68-3) bsw.mandatory.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00704\]](#page-68-3) bsw.mandatory.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00704\]](#page-68-3) bsw.mandatory.swsItemId module [\[TR\\_BSWMG\\_00094\]](#page-33-2) bsw.mandatory.traceRefs module [\[TR\\_BSWMG\\_00095\]](#page-34-5) bsw.moduleId module [\[TR\\_BSWMG\\_00036\]](#page-15-3) bsw.moduleLongName module [\[TR\\_BSWMG\\_00931\]](#page-15-4) bsw.optional.atp.Status module [\[TR\\_BSWMG\\_00705\]](#page-68-4) bsw.optional.atp.StatusComment module [\[TR\\_BSWMG\\_00705\]](#page-68-4) bsw.optional.atp.StatusRevisionBegin module [\[TR\\_BSWMG\\_00705\]](#page-68-4) bsw.optional.atp.StatusRevisionEnd module [\[TR\\_BSWMG\\_00705\]](#page-68-4) bsw.optional.atp.StatusUseInstead module [\[TR\\_BSWMG\\_00705\]](#page-68-4) bsw.optional.swsItemId module [\[TR\\_BSWMG\\_00096\]](#page-34-6) bsw.optional.traceRefs module [\[TR\\_BSWMG\\_00097\]](#page-34-7) bsw.sequenceOffset see [\[TR\\_BSWMG\\_00926\]](#page-13-1) [\[TR\\_BSWMG\\_00925\]](#page-13-2) bsw.swsItemId specification element [\[TR\\_BSWMG\\_00150\]](#page-20-3),

bsw.traceRefs specification element [\[TR\\_BSWMG\\_00151\]](#page-20-4),

Reentrant API function [\[TR\\_BSWMG\\_00025\]](#page-19-3) ServiceID API function [\[TR\\_BSWMG\\_00024\]](#page-19-4) Synchronous API function [\[TR\\_BSWMG\\_00026\]](#page-19-0) Synchronous.comment API function [\[TR\\_BSWMG\\_00906\]](#page-20-5) Vh.ArraySize datatype [\[TR\\_BSWMG\\_00409\]](#page-53-6) Vh.AttributeName bitfield flag [\[TR\\_BSWMG\\_00907\]](#page-65-1) Vh.AttributeValue bitfield flag [\[TR\\_BSWMG\\_00907\]](#page-65-1) Vh.BlueprintCondition named bsw element [\[TR\\_BSWMG\\_00501\]](#page-62-1) Vh.BlueprintValue datatype member [\[TR\\_BSWMG\\_00413\]](#page-65-2) Vh.compuMethod.BlueprintPolicy datatype [\[TR\\_BSWMG\\_00503\]](#page-63-1) Vh.compuMethod.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00503\]](#page-63-1) Vh.compuMethod.BlueprintPolicy.maxElements datatype [\[TR\\_BSWMG\\_00503\]](#page-63-1) Vh.compuMethod.BlueprintPolicy.minElements datatype [\[TR\\_BSWMG\\_00503\]](#page-63-1) Vh.dataConstr.lowerLimit.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00504\]](#page-64-0) Vh.dataConstr.lowerLimit.blueprintValue datatype [\[TR\\_BSWMG\\_00506\]](#page-64-1) Vh.dataConstr.lowerLimit.value datatype [\[TR\\_BSWMG\\_00505\]](#page-64-2) Vh.dataConstr.upperLimit.BlueprintPolicy.DerivationGuide datatype [\[TR\\_BSWMG\\_00504\]](#page-64-0) Vh.dataConstr.upperLimit.blueprintValue datatype [\[TR\\_BSWMG\\_00506\]](#page-64-1) Vh.dataConstr.upperLimit.value datatype [\[TR\\_BSWMG\\_00505\]](#page-64-2) Vh.InterfaceRef.BlueprintPolicy.DerivationGuide port [\[TR\\_BSWMG\\_00507\]](#page-62-2)

datatype member

bsw.typeRef.aName operation parameter,

<span id="page-72-0"></span><sup>1</sup>For the definition of the terms used here, please see Table 5 [Table](#page-0-0) [A.3.](#page-0-0)

73 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

**model element]**[1](#page-72-0)

**Tagged Value Applicable to [BSWUML**

Model

AUTOSAR CP R24-11

[\[TR\\_BSWMG\\_00152\]](#page-46-1), [\[TR\\_BSWMG\\_00167\]](#page-66-2)

[\[TR\\_BSWMG\\_00153\]](#page-46-3), [\[TR\\_BSWMG\\_00168\]](#page-66-3)

[\[TR\\_BSWMG\\_00905\]](#page-59-2)

**Specified in**

4

Vh.isService.BlueprintPolicy.DerivationGuide port interface [\[TR\\_BSWMG\\_00155\]](#page-62-3) Vh.NamePattern named bsw element [\[TR\\_BSWMG\\_00500\]](#page-62-4) Vh.NamePattern.BlueprintPolicy.DerivationGuide named bsw element [\[TR\\_BSWMG\\_00500\]](#page-62-4) Vh.TypeRef.BueprintPolicy.DerivationGuide sender receiver data element [\[TR\\_BSWMG\\_00908\]](#page-63-2) Vh.Value.BlueprintPolicy.DerivationGuide named bsw element [\[TR\\_BSWMG\\_00128\]](#page-45-0) xml.baseTypeByteOrder datatype [\[TR\\_BSWMG\\_00935\]](#page-49-1) xml.baseTypeCategory datatype [\[TR\\_BSWMG\\_00909\]](#page-49-2) xml.baseTypeEncoding datatype [\[TR\\_BSWMG\\_00910\]](#page-49-3) xml.baseTypeNativeDeclaration datatype [\[TR\\_BSWMG\\_00911\]](#page-49-4) xml.baseTypeSize datatype [\[TR\\_BSWMG\\_00912\]](#page-49-5) xml.category datatype [\[TR\\_BSWMG\\_00914\]](#page-49-6) xml.generateBaseType datatype [\[TR\\_BSWMG\\_00915\]](#page-49-0) xml.generateCompuMethod datatype [\[TR\\_BSWMG\\_00923\]](#page-50-3) xml.generateDataConstr datatype [\[TR\\_BSWMG\\_00924\]](#page-50-4) xml.ignore named bsw element [\[TR\\_BSWMG\\_00913\]](#page-48-2) **Table A.2: Tagged Values used in the BSWUMLModel**

The following table [\(Table](#page-0-0) [A.3](#page-0-0) ["Definitions of terms for BSWUML model elements"](#page-0-0)) serves as legend for the second column in [Table](#page-0-0) [A.2](#page-0-0) ["Tagged Values used in the](#page-0-0)

74 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

**model element]**[1](#page-72-0)

**Tagged Value Applicable to [BSWUML**

[BSWUMLModel"](#page-0-0).

Model

AUTOSAR CP R24-11

**Specified in**

**Term for BSWUML model**

**Actual UML model elements**

API function operation of an interface, see [\[TR\\_BSWMG\\_00016\]](#page-18-0)

[\[TR\\_BSWMG\\_00059\]](#page-29-0) datatype class representing a BSW datatype of either stereotype:

operation parameter parameter within an operation

datatype member attribute within a datatype

module component with stereotype module, see [\[TR\\_BSWMG\\_00003\]](#page-15-2)

• array ([\[TR\\_BSWMG\\_00403\]](#page-53-3)) • bitfield ([\[TR\\_BSWMG\\_00079\]](#page-56-2)) • constpointer ([\[TR\\_BSWMG\\_00916\]](#page-55-2)) • enumeration ([\[TR\\_BSWMG\\_00072\]](#page-50-2)) • extra\_literals ([\[TR\\_BSWMG\\_00089\]](#page-51-1)) • functionpointer ([\[TR\\_BSWMG\\_00188\]](#page-56-4))

• pointer ([\[TR\\_BSWMG\\_00404\]](#page-55-1)) • structure ([\[TR\\_BSWMG\\_00076\]](#page-53-4)) • symbol ([\[TR\\_BSWMG\\_00928\]](#page-53-5)) • type ([\[TR\\_BSWMG\\_00066\]](#page-47-1)) • union ([\[TR\\_BSWMG\\_00185\]](#page-54-1))

see [\[TR\\_BSWMG\\_00080\]](#page-56-3)

port interface class representing a ClientServerInterface, SenderReceiverInterface, or

sender receiver data element attribute within a SenderReceiverInterface, see [\[TR\\_BSWMG\\_00302\]](#page-43-0) specification element any BSWUML model element that corresponds to a specification item:

port port of a module, see [\[TR\\_BSWMG\\_00100\]](#page-44-5)

• API functions • datatypes • ports

• port interfaces

elements

bitfield flag attribute with stereotype bitflag with a datatype with stereotype bitfield,

ModeSwitchInterface, see [\[TR\\_BSWMG\\_00102\]](#page-35-1)

• ModeDeclarationGroups ([\[TR\\_BSWMG\\_00203\]](#page-41-2)) • imported-types-lists ([\[TR\\_BSWMG\\_00098\]](#page-16-1)) • mandatory-interfaces-lists ([\[TR\\_BSWMG\\_00094\]](#page-33-2)) • optional-interfaces-lists ([\[TR\\_BSWMG\\_00096\]](#page-34-6)) • error-classification-sets ([\[TR\\_BSWMG\\_00166\]](#page-66-1)) named BSWUML element any named model element dependent on modules with the exception of error classification

**Table A.3: Definitions of terms for BSWUML model elements**

75 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

configurable-dependency dependency from a module to an interface with stereotype configurable, see

**elements**

Model

<span id="page-75-0"></span>**B History of Specification Items**

<span id="page-75-2"></span>**B.1.1 Added Specification Items in R24-11**

[\[TR\\_BSWMG\\_00930\]](#page-14-0) Model elements with an external specification

[\[TR\\_BSWMG\\_00933\]](#page-59-0) Make implicit datatype dependencies explicit

[\[TR\\_BSWMG\\_00935\]](#page-49-1) Tailoring the byteOrder of a Simple Type

<span id="page-75-3"></span>**B.1.2 Changed Specification Items in R24-11**

[\[TR\\_BSWMG\\_00002\]](#page-14-4) Naming of BSW Module Packages [\[TR\\_BSWMG\\_00004\]](#page-15-1) Naming of BSW Module components

[\[TR\\_BSWMG\\_00934\]](#page-65-0) Variability of model elements expressed in ARMQL

**AUTOSAR R24-11**

[\[TR\\_BSWMG\\_00931\]](#page-15-4) BSW Module Name

**Number Heading**

**Number Heading**

[\[TR\\_BSWMG\\_00036\]](#page-15-3) BSW Module ID

[\[TR\\_BSWMG\\_00166\]](#page-66-1) Modeling of ErrorSets

[\[TR\\_BSWMG\\_00172\]](#page-67-5) Specific Modeling of Errors in ErrorSets

[\[TR\\_BSWMG\\_00503\]](#page-63-1) Blueprint Policies for Datatype CompuMethods

[\[TR\\_BSWMG\\_00702\]](#page-67-4) Tagged values for life cycle information on model elements [\[TR\\_BSWMG\\_00915\]](#page-49-0) Tailoring the export of a SwBaseType for a Simple Type

5

76 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00400\]](#page-47-2) Modeling of Service Datatypes [\[TR\\_BSWMG\\_00500\]](#page-62-4) Variability: NamePatterns

[\[TR\\_BSWMG\\_00501\]](#page-62-1) Variability: Blueprint Conditions

<span id="page-75-1"></span>**B.1 Specification Item History of this Document according to**

[\[TR\\_BSWMG\\_00932\]](#page-37-0) ClientServerOperation intentionally not mapped to an API Function

[\[TR\\_BSWMG\\_00094\]](#page-33-2) SWS Item ID of the Mandatory Interfaces table of the module [\[TR\\_BSWMG\\_00095\]](#page-34-5) Up-traces of the Mandatory Interfaces table of the module [\[TR\\_BSWMG\\_00096\]](#page-34-6) SWS Item ID of the Optional Interfaces table of the module [\[TR\\_BSWMG\\_00097\]](#page-34-7) Up-traces of the Optional Interfaces table of the module [\[TR\\_BSWMG\\_00098\]](#page-16-1) SWS Item ID of the Imported Types table of the module [\[TR\\_BSWMG\\_00099\]](#page-16-3) Up-traces of the Imported Types table of the module [\[TR\\_BSWMG\\_00111\]](#page-37-1) Mapping ClientServerOperations to API Functions

**Table B.1: Added Specification Items in R24-11**

Model

4

**Table B.2: Changed Specification Items in R24-11**

[\[TR\\_BSWMG\\_00926\]](#page-13-1) Restriction on explicit ordering of model elements

[TR\_BSWMG\_00027] Mandatory pointers for API Function Output Parameters

[TR\_BSWMG\_00127] PortDefinedArgumentValue with Type Configuration by EcuC

**Table B.3: Deleted Specification Items in R24-11**

<span id="page-76-1"></span>**B.2 Specification Item History of this Document according to**

**Table B.4: Added Specification Items in R23-11**

77 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

<span id="page-76-0"></span>**B.1.3 Deleted Specification Items in R24-11**

[TR\_BSWMG\_00044] Mandatory Dependencies

[TR\_BSWMG\_00047] Optional Dependencies

[TR\_BSWMG\_00171] Modeling of TransientFaults [TR\_BSWMG\_00502] Variability: Multiple Conditions

**AUTOSAR R23-11**

[\[TR\\_BSWMG\\_00928\]](#page-53-5) Symbol Definition [\[TR\\_BSWMG\\_00929\]](#page-53-7) Symbol Basetypes

**Number Heading**

<span id="page-76-2"></span>**B.2.1 Added Specification Items in R23-11**

[\[TR\\_BSWMG\\_00922\]](#page-22-1) API Function Return Value Links

[\[TR\\_BSWMG\\_00925\]](#page-13-2) Explicit ordering of model elements

[\[TR\\_BSWMG\\_00927\]](#page-48-0) Predefined values of Simple Types

[\[TR\\_BSWMG\\_00923\]](#page-50-3) Tailoring the export of a CompuMethod for a DataType [\[TR\\_BSWMG\\_00924\]](#page-50-4) Tailoring the export of DataConstr for a DataType

[\[TR\\_BSWMG\\_00926\]](#page-13-1) Restriction on explicit ordering of model elements

[TR\_BSWMG\_00045] Naming of Mandatory Usage Collections

[TR\_BSWMG\_00048] Naming of Optional Usage Collections

[TR\_BSWMG\_00701] LifeCycleInfo information in model elements

**Number Heading**

**Number Heading**

Model

<span id="page-77-0"></span>**B.2.2 Changed Specification Items in R23-11**

[\[TR\\_BSWMG\\_00024\]](#page-19-4) Service ID of an API Function

[\[TR\\_BSWMG\\_00074\]](#page-50-5) Enumeration Literal Details [\[TR\\_BSWMG\\_00082\]](#page-57-1) Bitfield: Bit Flag Details [\[TR\\_BSWMG\\_00084\]](#page-57-2) Bitfield: Bit Range Details

<span id="page-77-1"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-77-3"></span>**B.3.1 Added Specification Items in R22-11**

module

module

[\[TR\\_BSWMG\\_00907\]](#page-65-1) Variable Bitflags in Bitfields

[\[TR\\_BSWMG\\_00905\]](#page-59-2) References to equally named Datatypes

[\[TR\\_BSWMG\\_00906\]](#page-20-5) Comment on synchronicity of an API Function

[\[TR\\_BSWMG\\_00909\]](#page-49-2) Tailoring the baseType category of a Simple Type [\[TR\\_BSWMG\\_00910\]](#page-49-3) Tailoring the baseTypeEncoding of a Simple Type

[\[TR\\_BSWMG\\_00912\]](#page-49-5) Tailoring the baseTypeSize of a Simple Type

[\[TR\\_BSWMG\\_00911\]](#page-49-4) Tailoring the baseType nativeDeclaration of a Simple Type

**AUTOSAR R22-11**

**Number Heading**

[\[TR\\_BSWMG\\_00704\]](#page-68-3)

[\[TR\\_BSWMG\\_00705\]](#page-68-4)

[\[TR\\_BSWMG\\_00025\]](#page-19-3) Reentrancy value of an API Function [\[TR\\_BSWMG\\_00026\]](#page-19-0) Synchronicity value of an API Function

[\[TR\\_BSWMG\\_00092\]](#page-51-2) Std\_ReturnType Extension Literal Details

**Table B.5: Changed Specification Items in R23-11**

<span id="page-77-2"></span>**B.3 Specification Item History of this Document according to**

[\[TR\\_BSWMG\\_00703\]](#page-68-2) Valid tagged values for life cycle information on Imported Types of a module

[\[TR\\_BSWMG\\_00908\]](#page-63-2) Variability: SenderReceiverInterface with configurable data element type

5

78 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00903\]](#page-30-1) Overriding the calltype of a Configurable Generic Interface

[\[TR\\_BSWMG\\_00904\]](#page-29-1) Overriding the entryKind of a Configurable Callback

Valid tagged values for life cycle information on Mandatory Interfaces of a

Valid tagged values for life cycle information on Optional Interfaces of a

**Number Heading**

none

Model

4

**Table B.6: Added Specification Items in R22-11**

**Number Heading**

**Number Heading**

**Number Heading**

[\[TR\\_BSWMG\\_00913\]](#page-48-2) Tailoring the export of a Datatype

[\[TR\\_BSWMG\\_00916\]](#page-55-2) Const Pointer Type Definition

<span id="page-78-0"></span>**B.3.2 Changed Specification Items in R22-11**

[\[TR\\_BSWMG\\_00087\]](#page-58-2) Bitfield: Bit Range Value Definition

[\[TR\\_BSWMG\\_00902\]](#page-69-4) Location of Sequence Diagrams

<span id="page-78-1"></span>**B.3.3 Deleted Specification Items in R22-11**

[\[TR\\_BSWMG\\_00700\]](#page-67-3) Model elements that support life cycle information

[TR\_BSWMG\_00053] Callback Blueprint interface subpackage location

[TR\_BSWMG\_00086] Bitfield: Bit Mask and Bit Range Order

[TR\_BSWMG\_00088] Bitfield: Bit Range Value Details

[\[TR\\_BSWMG\\_00702\]](#page-67-4) Valid tagged values for life cycle information on model elements

**Table B.7: Changed Specification Items in R22-11**

**Table B.8: Deleted Specification Items in R22-11**

79 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[\[TR\\_BSWMG\\_00031\]](#page-12-5) Alternative Anchor Name

[\[TR\\_BSWMG\\_00914\]](#page-49-6) Tailoring the category of a Simple Type

[\[TR\\_BSWMG\\_00919\]](#page-60-3) Parent Datatypes that are not modelled [\[TR\\_BSWMG\\_00920\]](#page-69-3) Location of State Machine Diagrams

[\[TR\\_BSWMG\\_00921\]](#page-34-4) Illustrating a module's usage of an interface

[\[TR\\_BSWMG\\_00915\]](#page-49-0) Tailoring the export of a SwBaseType for a Simple Type

[\[TR\\_BSWMG\\_00917\]](#page-63-0) Variability: Port Interface with configurable class [\[TR\\_BSWMG\\_00918\]](#page-60-2) References to Datatypes that are not modelled

Model

<span id="page-79-0"></span>**B.4 Specification Item History of this Document according to**

**Table B.9: Added Specification Items in R21-11**

**Table B.10: Changed Specification Items in R21-11**

80 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

**AUTOSAR R21-11**

**Number Heading**

<span id="page-79-1"></span>**B.4.1 Added Specification Items in R21-11**

[\[TR\\_BSWMG\\_00177\]](#page-24-2) Generic Interface model location

[\[TR\\_BSWMG\\_00179\]](#page-25-0) Override Generic Interface Properties

[\[TR\\_BSWMG\\_00182\]](#page-32-0) Illustrating purpose of Virtual Interfaces

[\[TR\\_BSWMG\\_00183\]](#page-16-4) BSW Module Extensions

[\[TR\\_BSWMG\\_00188\]](#page-56-4) Function Pointer Type Definition [\[TR\\_BSWMG\\_00189\]](#page-56-5) Function Pointer Function Definition [\[TR\\_BSWMG\\_00190\]](#page-56-6) Function Pointer Parameter Definition

[\[TR\\_BSWMG\\_00308\]](#page-44-6) MoS SenderReceiverInterface

<span id="page-79-2"></span>**B.4.2 Changed Specification Items in R21-11**

[\[TR\\_BSWMG\\_00050\]](#page-30-2) Callback Generic Interface Name [\[TR\\_BSWMG\\_00062\]](#page-24-1) Derived Generic Interface Name [\[TR\\_BSWMG\\_00132\]](#page-24-7) Generic Interface is abstract

[\[TR\\_BSWMG\\_00133\]](#page-24-4) Generic Interface Function Definition

[\[TR\\_BSWMG\\_00156\]](#page-24-8) Derived Generic Interface contains no function

[\[TR\\_BSWMG\\_00134\]](#page-24-3) Derived Generic Interface

**Number Heading**

[\[TR\\_BSWMG\\_00185\]](#page-54-1) Union Type Definition [\[TR\\_BSWMG\\_00186\]](#page-54-2) Union Member Definition [\[TR\\_BSWMG\\_00187\]](#page-54-3) Union Member Details

[\[TR\\_BSWMG\\_00176\]](#page-12-6) Modeling of tagged values as tagged value notes

[\[TR\\_BSWMG\\_00178\]](#page-24-6) Override the Derived Generic Interface Name

[\[TR\\_BSWMG\\_00180\]](#page-25-1) Override Derived Generic Interface Properties [\[TR\\_BSWMG\\_00181\]](#page-25-2) Re-use existing interfaces as much as possible

[\[TR\\_BSWMG\\_00184\]](#page-16-2) Explicit modeling of BSW Module Extensions

Model

<span id="page-80-0"></span>**B.4.3 Deleted Specification Items in R21-11**

[TR\_BSWMG\_00029] Naming of Virtual Interface [TR\_BSWMG\_00039] Virtual Interface Multiplicity [TR\_BSWMG\_00040] Virtual Interface Location

[TR\_BSWMG\_00063] Provider Naming Scheme [TR\_BSWMG\_00064] User Naming Scheme

[TR\_BSWMG\_00042] No Mixed Usage of Function Interfaces and Virtual Interfaces

**Table B.11: Deleted Specification Items in R21-11**

81 of 81 Document ID 117: AUTOSAR\_CP\_TR\_BSWUMLModelModelingGuide

[TR\_BSWMG\_00052] Callback Blueprint interface model location

[TR\_BSWMG\_00065] User-Configurable Naming Scheme

[TR\_BSWMG\_0308] MoS SenderReceiverInterface

**Number Heading**

Model