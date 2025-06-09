Integration of Franca IDL

• Editorial changes

• Editorial changes

• No content changes

• No content changes

• No content changes

• Changed Document Status from Final to

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

published

Software Component

Descriptions

**Document Change History**

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 663

Descriptions

• Editorial changes

• Editorial changes

• Initial Release

4

2 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

Descriptions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Descriptions

[1 Introduction](#page-6-0) 7

[2 Franca Connector](#page-17-0) 18

[3 Franca-to-AUTOSAR Translation](#page-22-0) 23

[3.1 Notation](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.2 Franca Models](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.3 Franca Types](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.3.1 Franca Type Collections](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.2 Primitive Types](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.3.3 Franca Inline Arrays](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.3.4 User-defined Types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.3.4.1 Mapping to Application Data Types](#page-31-0) . . . . . . . . . . . 32 [3.3.4.2 Mapping to Implementation Data Types](#page-32-0) . . . . . . . . 33 [3.3.5 Type Inheritance](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.4 Franca Interfaces](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.4.1 Franca Interfaces](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.4.2 Franca Methods](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.4.3 Franca Attributes](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.4 Franca Broadcasts](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.5 Interface Inheritance](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.5 Franca Connector](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.5.1 AUTOSAR-to-Franca Client Server Link](#page-43-0) . . . . . . . . . . . . . 44 [3.5.2 AUTOSAR-to-Franca Sender Receiver Link](#page-43-1) . . . . . . . . . . . 44

[3.5.3 AUTOSAR-to-Franca Sender Receiver Link for Fire-And-](#page-44-0)

4 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

[3.5.4 Franca-to-AUTOSAR Client Server Link](#page-45-0) . . . . . . . . . . . . . 46

[Forget-Methods](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[2.1 Imports and Franca Instances](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.2 Links](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.1 AUTOSAR-to-Franca Client Server Link](#page-20-0) . . . . . . . . . . . . . 21 [2.2.2 AUTOSAR-to-Franca Sender Receiver Link](#page-20-1) . . . . . . . . . . . 21 [2.2.3 Franca-to-AUTOSAR Client Server Link](#page-21-0) . . . . . . . . . . . . . 22 [2.2.4 Franca-to-AUTOSAR Sender Receiver Link](#page-21-1) . . . . . . . . . . . 22 [2.3 Constraints](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[1.1 Objective](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Goal](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Motivation](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Integration Method](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.4.1 Integrated System Description as AUTOSAR SWC Description](#page-11-0) 12 [1.4.2 Integrated System Description as Franca Model](#page-13-0) . . . . . . . . 14 [1.4.3 Complete View](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.5 Limitations and Extensions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.5.1 Dynamic Communication](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [1.5.2 RTE Contract and RTE Generation](#page-16-0) . . . . . . . . . . . . . . . 17

**Contents**

Descriptions

[3.5.5 Franca-to-AUTOSAR Sender Receiver Link](#page-45-1) . . . . . . . . . . . 46 [3.5.6 Connecting Instances in Disjoint Containers](#page-46-0) . . . . . . . . . . 47

[4 AUTOSAR-to-Franca Translation](#page-48-0) 49

[4.1 Data Types](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [4.1.1 Platform Types](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [4.1.2 User-defined Types](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [4.1.2.1 Application Data Types](#page-49-1) . . . . . . . . . . . . . . . . . . 50 [4.1.2.2 Implementation Data Types](#page-50-0) . . . . . . . . . . . . . . . 51

[4.2 Port Interfaces](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [4.3 Franca special data](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[A Examples](#page-54-0) 55

[B Mentioned Class Tables](#page-60-0) 61

[C Change history of AUTOSAR traceable items](#page-75-0) 76

[lease R23-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [C.1.1 Added Specification Items in R23-11](#page-75-2) . . . . . . . . . . . . . . . 76 [C.1.2 Changed Specification Items in R23-11](#page-75-3) . . . . . . . . . . . . . 76 [C.1.3 Deleted Specification Items in R23-11](#page-75-4) . . . . . . . . . . . . . . 76 [C.1.4 Added Constraints in R23-11](#page-75-5) . . . . . . . . . . . . . . . . . . . 76 [C.1.5 Changed Constraints in R23-11](#page-75-6) . . . . . . . . . . . . . . . . . 76 [C.1.6 Deleted Constraints in R23-11](#page-75-7) . . . . . . . . . . . . . . . . . . 76

[lease R24-11](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [C.2.1 Added Specification Items in R24-11](#page-76-1) . . . . . . . . . . . . . . . 77 [C.2.2 Changed Specification Items in R24-11](#page-76-2) . . . . . . . . . . . . . 77 [C.2.3 Deleted Specification Items in R24-11](#page-76-3) . . . . . . . . . . . . . . 77 [C.2.4 Added Constraints in R24-11](#page-76-4) . . . . . . . . . . . . . . . . . . . 77 [C.2.5 Changed Constraints in R24-11](#page-76-5) . . . . . . . . . . . . . . . . . 77 [C.2.6 Deleted Constraints in R24-11](#page-76-6) . . . . . . . . . . . . . . . . . . 77

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-75-1)

[C.2 Traceable item history of this document according to AUTOSAR Re-](#page-76-0)

5 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

Descriptions

[https://code.google.com/a/eclipselabs.org/p/franca/downloads/ detail?](https://code.google.com/a/eclipselabs.org/p/franca/downloads/ detail?name=FrancaUserGuide-0.3.0.pdf)

6 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**References**

<span id="page-5-0"></span>[1] Franca User Guide

<span id="page-5-1"></span>[2] Virtual Functional Bus

<span id="page-5-5"></span>[6] IPC CommonAPI C++

AUTOSAR\_CP\_EXP\_VFB

<span id="page-5-2"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-5-3"></span>[4] Software Component Template

<span id="page-5-4"></span>[5] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<http://projects.genivi.org/commonapi/>

AUTOSAR\_CP\_SWS\_PlatformTypes

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-5-6"></span>[7] Specification of Platform Types for Classic Platform

[name=FrancaUserGuide-0.3.0.pdf](https://code.google.com/a/eclipselabs.org/p/franca/downloads/ detail?name=FrancaUserGuide-0.3.0.pdf)

Descriptions

AUTOSAR covers different automotive application domains, but not necessarily all of them. Instead of trying to ever extend AUTOSAR to make it easily applicable to domains that are yet difficult to implement in AUTOSAR, it seems more reasonable to open AUTOSAR for an integration with standards and technologies that are specifically designed fur such application domains. The open-source development platform GENIVI (see www.genivi.org) for instance defines a standard and technology for invehicle infotainment systems and is supported and employed by many companies. The GENIVI architecture is similar to the one of AUTOSAR in that it distinguishes application level, middleware, and basic software, which facilitates the integration. For the description of the software components at the application level GENIVI uses the

Also the processes of AUTOSAR and GENIVI are similar. Both strive for a generation of middleware and basic software from a description of the application level components and their distribution onto a network of ECUs. Therefore it is possible also to split the integration of AUTOSAR and GENIVI systems into an application level part and a

The purpose of the Franca Integration is to support the integration of AUTOSAR and GENIVI systems at the application level. That means that a virtual integration of functions is addressed, corresponding to the Virtual Functional Bus view of AUTOSAR (see [\[2\]](#page-5-1)). The Franca Integration provides a notation for the specification of the connections of the AUTOSAR and the GENIVI application components and a bidirectional translation between the descriptions of these components. With these means the Franca Integration makes it possible to interconnect the development and generation

This application level integration has to be combined with a communication level integration that realizes the message exchange among the AUTOSAR and the GENIVI systems *on the wire*. That means that common protocols and means for the generation of basic software and middleware from software and system descriptions have to be provided. This level is addressed in other AUTOSAR contributions, for instance by the

When an AUTOSAR system and a GENIVI system are developed, their application level components are described using the formats defined by the two standards: an AUTOSAR software component description for the AUTOSAR part and a Franca IDL description for the GENIVI part. The AUTOSAR software component description is given by one or several arxml-files that contain the XML-representation of the description; the Franca description is given by one or several fidl- and fdepl-files that contain

7 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

processes of the AUTOSAR and the GENIVI parts of the overall system.

serialization protocol SOME/IP for the communication via Ethernet.

Franca Interface Definition Language (Franca IDL, see [\[1\]](#page-5-0)).

<span id="page-6-0"></span>**1 Introduction**

communication level part.

<span id="page-6-2"></span>**1.2 Goal**

<span id="page-6-1"></span>**1.1 Objective**

Descriptions

the textual representation of the description according to the textual grammar defined by the Franca IDL. In this process state there is no complete description of the integrated system in either format yet, nor can the desired inter-operation of the two systems be described in one of the formats. This is due to the fact that the names of the methods, operations, attributes, etc. of the respective other part are not yet contained in the description of the own part. These two features – (1) a description of the interconnections for the inter-operation and (2) a complete system description – shall

be achieved by the Franca Integration. For that purpose it comprises three parts.

AUTOSAR and the GENIVI part, the *Franca Connector*.

component descriptions.

from the Franca Connector.

detailing of the AUTOSAR description are larger.

tem descriptions as the overall goal of the Franca Integration:

1. A new format for the specification of the application level interconnection of the

2. A translation of Franca models with Franca Connectors to AUTOSAR software

3. A translation of AUTOSAR software component descriptions to Franca models.

The Franca Connector shall be used to specify which GENIVI component calls which AUTOSAR component and vice versa. Although the Franca IDL contains an extension mechanism – the deployment specification – that would allow the definition of the desired interconnection within Franca IDL, the Franca Connector is defined as a new format. The reason for that is to support an easy generalization of the integration approach to other component or interface description languages. Moreover, this approach also leaves open the possibility to define the desired interconnection by a Franca deployment definition, and then to generate the corresponding Franca Connector from this deployment definition, or to generate the Franca deployment definition

Given a specification of the desired interconnection by a Franca Connector, the two translations make it possible to obtain a description of the complete, integrated system at the application level in either format: an AUTOSAR software component description or a Franca model. It is important to note, however, that a Franca model only addresses the type level – component types and data types – whereas an AUTOSAR description in addition specifies component instances (called prototypes) and their connections. Moreover, the AUTOSAR data types are much more detailed than the corresponding data type definitions in Franca. For these reasons the complete integrated application level Franca model and the complete integrated application level AUTOSAR description will not be semantically equivalent. They will be consistent, but both the scope and the

Seen from the AUTOSAR perspective we state the achievement of the complete sys-

**[TR\_FRANCA\_00000] Goal of the Franca Integration** dThe goal of the Franca Integration is to obtain two consistent complete descriptions of the application level of a system that consists of AUTOSAR parts and parts that are described with the Franca IDL: one as an AUTOSAR software component description and one as a Franca model.

8 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

Descriptions

The completeness of the descriptions is thereby relative to the expression means of the

In order to motivate in more detail the need for the Franca Integration as part of an integration of an AUTOSAR and a non-AUTOSAR system, we sketch as an overall use case the development of an integrated system in which an automotive application component *AutoComp* and an infotainment application component *InfoComp* inter-operate (see [Figure](#page-9-1) [1.1\)](#page-9-1). Thereby the former is a part of an AUTOSAR system and the latter is a part of a GENIVI system. The integrated system might include e.g. the following two

• *InfoComp* requests a service from *AutoComp*, e.g. information on a vehicle state.

• *AutoComp* requests a service from *InfoComp*, e.g. information for diagnosis.

For sake of simplicity we assume that the two components run on different ECUs, an AUTOSAR ECU and a GENIVI ECU, that are connected via Ethernet. The reason for assuming this setting is that with SOME/IP there is already a fitting protocol that can be implemented both within AUTOSAR and GENIVI. Other system configurations, e.g. a connection via a slow bus like SPI or a solution where the two systems run on the same processor, would require other protocols. In the considered setting the basic side conditions of the overall AUTOSAR-GENIVI integration can be formulated as follows.

• *AutoComp* is realized as an AUTOSAR software component for an AUTOSAR

2. *AutoComp* has an AUTOSAR software component description (see [\[4\]](#page-5-3)).

• *InfoComp* is realized as a GENIVI component for a GENIVI ECU, that means

ured according to the AUTOSAR process (see [\[5\]](#page-5-4)).

and proxies generated from Franca IDL descriptions.

3. RTE and basic software of the AUTOSAR ECU are generated and config-

1. *InfoComp* uses for the communication only the services provided by GENIVI Inter Node Communication Middleware (INC MW) and Transport Protocol

2. *InfoComp* has a description of the interfaces it implements in Franca IDL.

9 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

3. The implementation of *InfoComp* depends only on the Common API stubs

1. *AutoComp* uses for the communication only the AUTOSAR communication services provided via the software component API of the AUTOSAR Run

concerned description format.c

<span id="page-8-0"></span>**1.3 Motivation**

inter-operations.

ECU, that means

Time Environment (RTE, see [\[3\]](#page-5-2)).

(INC TP) via the Common API (see [\[6\]](#page-5-5)).

Descriptions

<span id="page-9-1"></span>**Figure 1.1: Inter-operation of GENIVI and AUTOSAR Application Components**

According to these conditions, in order to be able to communicate with *InfoComp* the AUTOSAR component *AutoComp* first needs an RTE API operation to call the desired *InfoComp* method *getDiagnosisInfo()* at one of its ports. Secondly, it needs an Ethernet communication stack that realizes the signal routing to the bus. RTE API and communication stack are only generated properly if the communication link between *AutoComp* and *InfoComp* is contained in the AUTOSAR software component description as a connector. This in turn is only possible if there is also a representation of *InfoComp* in the AUTOSAR Software Component Description. In order to obtain that, the translation of

The same holds for the generation of the Common API for the GENIVI part of the system: it needs information on the AUTOSAR components it wants to communicate with, specified in Franca IDL. Given the translation from AUTOSAR software component

The AUTOSAR process as described in [\[5\]](#page-5-4) starts with a description of the system with the AUTOSAR notation. That means that the corresponding templates for the description of the application components and their connections, the ECUs and their connections, and the mapping of the application components to the ECUs are filled. The Franca Integration addresses a methodological step that lies ahead of this starting point. When it starts only incomplete descriptions are provided – in particular at the application level – because the interconnection of the AUTOSAR and GENIVI applica-

10 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

Franca Models to AUTOSAR software component descriptions is needed.

descriptions to Franca models this can also be achieved.

<span id="page-9-0"></span>**1.4 Integration Method**

Descriptions

tion components is not yet specified. The description of the integrated system is only

• There is an AUTOSAR software component description of application components that are connected among each other. Some ports may not be connected and some ports may have no or incomplete interfaces. These represent either operations offered to the GENIVI part (provided port not connected) or operations

• There is a Franca model that contains a set of interface and data type definitions.

• It is known – but not yet formally represented – which AUTOSAR component shall inter-operate with which GENIVI component and vice versa. Inter-operation may consist of a client server communication or a sender receiver communication.

The main methodical steps of the Franca Integration in this situation as seen from the

2. Apply the Franca-to-AUTOSAR translation to the Franca model and the Franca

The result is an AUTOSAR software component description of the complete, integrated

The GENIVI perspective is analogous. Due to the fact that instances and connections are not represented in Franca IDL the Franca Connector is not relevant for the deriva-

1. Apply the AUTOSAR-to-Franca translation to the AUTOSAR software component

The result is a Franca model of the complete, integrated application level of the system. It consists of the complete set of interfaces of the system, the ones of the GENIVI part

As mentioned above, the two complete integrated application level descriptions are semantically consistent, but not equivalent. First of all this is due to the fact that a Franca model specifies types, but no instances or connections. Moreover, a Franca interface defines only the methods and attributes a component offers (provides), not the ones it requires. In [Figure](#page-11-1) [1.2](#page-11-1) the different aspects addressed by Franca models and AU-TOSAR software component descriptions are depicted. Both specify data types and interfaces. Component instances and intra-connections (i.e. connections among component instances within either the GENIVI or the AUTOSAR part of the system) are only specified in the AUTOSAR software component description. Interconnections (i.e. connections between an AUTOSAR and a GENIVI component instance) are obviously specified neither in a Franca model nor in an AUTOSAR software component description. This dissymmetry is captured by the Franca Connector. It offers the possibility to

11 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

1. Represent the knowledge on the inter-operation by a Franca Connector.

application level of the system, i.e. a complete VFB view.

tion of the complete Franca Model. Thus there is only one step.

required from the GENIVI part (no or incomplete required port interface).

The initial situation of a Franca Integration can be defined as follows.

the goal of the Franca Integration.

AUTOSAR perspective are:

Connector.

description.

and the ones of the AUTOSAR part.

Descriptions

define component instances that implement Franca interfaces and interconnections of Franca and AUTOSAR component instances. This is defined in detail in [Chapter](#page-17-0) [2.](#page-17-0)

As a consequence, also the two translations have different results. The Franca-to-AUTOSAR translation takes the information from the Franca model and the Franca Connector and constructs an AUTOSAR software component description that contains the Franca interfaces, component instances, and interconnections as port interfaces, component prototypes, and connectors respectively. The AUTOSAR-to-Franca translation only considers the port interfaces and data types of the AUTOSAR software component description and translates them to the Franca IDL. The instances and in-

<span id="page-11-1"></span>**Figure 1.2: Scopes of Franca Models and AUTOSAR Software Component Descriptions**

[Figure](#page-12-0) [1.3](#page-12-0) shows an example for the Franca-to-AUTOSAR translation in a scenario where an AUTOSAR operation requests a GENIVI method. Initially the following spec-

• The AUTOSAR software component description defines a component type *A* and

• *A* has a required port *p* where the Franca method *m* shall be called. The interface of this port is not yet defined since there is no representation within the AUTOSAR

**–** that there is a component instance *f* that implements the interface *F* and

The Franca-to-AUTOSAR translation then adds the following parts to the AUTOSAR

12 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**–** that the required port *p* of the AUTOSAR component instance *a* is connected

<span id="page-11-0"></span>**1.4.1 Integrated System Description as AUTOSAR SWC Description**

• The Franca model defines an interface *F* that contains a method *m*.

with the interface *F* provided by the Franca instance *f*.

software component description (depicted in blue in [Figure](#page-12-0) [1.3\)](#page-12-0).

ifications are given (depicted in black in [Figure](#page-12-0) [1.3\)](#page-12-0).

an instance *a* of *A* in a composition type *AC*.

software component description of *m*.

• The Franca Connector specifies

terconnections cannot be represented in Franca IDL, anyway.

Descriptions

• An interface that contains an operation *m* and a declaration that the required

• A connector of the open AUTOSAR port *p* and the port of the new component

Thus within the AUTOSAR software component description now the desired interconnection of the AUTOSAR component instance *a* and the Franca component instance *f*

<span id="page-12-0"></span>**Figure 1.3: Franca-to-AUTOSAR Translation**

The opposite scenario – a GENIVI methods requests an AUTOSAR operation – is of no further interest for the Franca-to-AUTOSAR translation, because a request is not represented in a Franca interface. The Franca interface could be translated to an AUTOSAR component type, but neither a new AUTOSAR instance would be generated

Sender receiver communication instead of client server communication (operation calling) is handled in the same way as the operation call scenario described above. The provision of signals is expressed in Franca IDL by broadcasts. A Franca instance implementing an interface that contains a broadcast is translated to an AUTOSAR component that offers a data element of the same data type as the broadcast at a provided port. The latter can be connected to a port of an AUTOSAR component that requires

13 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

• A component type *F* with a provided port that is also typed by this interface.

AUTOSAR port *p* is typed by this interface.

• An instance *f* of *F* in the composition type *AC*.

type *F* in the composition type *AC*.

is represented.

nor a connection.

the data element.

Descriptions

<span id="page-13-0"></span>**1.4.2 Integrated System Description as Franca Model**

A scenario in which an AUTOSAR component offers an operation for a GENIVI component is depicted in [Figure](#page-13-2) [1.4.](#page-13-2) In this case the AUTOSAR Software Component Description is complete, but there is no component instance that requests the operation *op* provided at port *q* of component *B*. The Franca model is yet empty because the request for an operation cannot be expressed. The information that there is an instance *g* that requests the AUTOSAR operation *op* is represented in the Franca Connector. In this (artificial) example *g* is a Franca component instance that implements none of the considered Franca interfaces. It is only introduced to define within the complete system description who calls the operation at port *q* of the AUTOSAR component instance *b*.

The AUTOSAR-to-Franca translation adds an interface *B* with a method *op* to the Franca Model that can now be used by other Franca components. Since instances and connections are not represented in Franca IDL this is all the translation does.

<span id="page-13-2"></span>**Figure 1.4: AUTOSAR-to-Franca Translation**

Putting together the scenarios discussed above we obtain the two complete application level system views that have been announced as goal of the Franca Integration. [Figure](#page-14-0) [1.5](#page-14-0) shows the initial situation: descriptions of application components as Franca models, descriptions of application components as AUTOSAR software component descriptions, and a Franca Connector. The results of the Franca-to-AUTOSAR translation and the AUTOSAR-to-Franca translation are shown in [Figure](#page-15-2) [1.6.](#page-15-2) The AUTOSAR description is extended by component types ([AtomicSwComponentType](#page-63-0)s) and instances ([SwComponentPrototype](#page-73-0)) for the Franca interfaces and instances, an interface that contains the method that is offered by a Franca component and requested

14 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-13-1"></span>**1.4.3 Complete View**

Descriptions

by an AUTOSAR component, and the two connections that correspond to the two connection entries in the Franca Connector. The Franca Model is extended by interface

<span id="page-14-0"></span>**Figure 1.5: Initial State of the Franca Integration**

15 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

definitions for the AUTOSAR component types.

Descriptions

<span id="page-15-2"></span>**Figure 1.6: Integrated System Views in Franca and AUTOSAR**

The AUTOSAR process requires that all inter-operations among application component instances that may occur during run time are declared statically (before compile time) in the AUTOSAR software component description. Inter-operation in an infotainment system on the other hand is typically dynamic. GENIVI for instance uses sockets that allow the dynamic discovery and connection with service providers at run time. Future AUTOSAR releases may support dynamic communication, too, but in the present state static declaration of communication links is mandatory. Thus at least the AU-TOSAR and the GENIVI component instances that shall inter-operate must be known and identified at design time. At the GENIVI side it may be possible to introduce these component instances as place holders and establish the connection with the real component instances at run time via a corresponding dynamic discovery and connection

16 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-15-0"></span>**1.5 Limitations and Extensions**

<span id="page-15-1"></span>**1.5.1 Dynamic Communication**

Descriptions

service. At the AUTOSAR side the instances have to be declared at design time anyway, so they are present and can be used for the specification of the interconnection. With a solution of this kind the static interconnection declaration would be limited to the AUTOSAR part that underlies this restriction anyway, whereas the GENIVI part would not be constrained. A more detailed discussion of the integration of dynamic communication with an AUTOSAR system is necessary, but not in the scope of this

The Franca Integration aims at a Virtual Functional Bus View of the integrated system, which is only the first step of an AUTOSAR development. In order to generate the AUTOSAR RTE further information on the ECU network, the application components, and the mapping of the application components to the ECU network is needed. This information is defined in [\[3\]](#page-5-2). In the first step, the RTE Contract Phase, the behavior of the components needs to be defined and implemented and the information on the data types has to be refined. The second one, the RTE Generation Phase, also requires information on the ECU resources and the mapping of the application components to the resources. For a complete integration of an AUTOSAR and a GENIVI system these phases and the corresponding description requirements have to be considered, too. Since the Franca IDL has no fixed means to specify behavior, resources, or allocations the Franca Integration cannot define corresponding translations. It would rather be a task to define a Franca deployment specification for the AUTOSAR integration that

17 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

report.

covers these aspects.

<span id="page-16-0"></span>**1.5.2 RTE Contract and RTE Generation**

Descriptions

The Franca connector is the new format that is introduced to specify the desired interoperation of the Franca and the AUTOSAR application components. It consists of three

**Imports** References to the Franca models and the AUTOSAR software component

**Franca Instances** Definitions of the Franca component instances that shall take part

**Links** Definitions of the interconnections of AUTOSAR and Franca component in-

An **import** is a string that indicates the location of a Franca model (fidl-file) or an AU-TOSAR software component description (arxml-file). The imports define in particular the Franca interfaces and AUTOSAR ports that can be referenced in the Franca Con-

A **Franca instance** is declared by its name and the list of Franca interfaces it implements. The Franca interfaces must be contained in the imported Franca models. The

A possible concrete notation for a Franca instance definition in a Franca Connector is

where g is the name of the defined Franca instance and F1, . . . , F n are the names of

A **link** has an AUTOSAR side and a Franca side. The AUTOSAR side is always given by a port instance reference, i.e. a [SwComponentPrototype](#page-73-0) and a [PortPrototype](#page-72-0) that belongs to the [SwComponentType](#page-73-1) of the [SwComponentPrototype](#page-73-0). A possible concrete notation for the AUTOSAR side is *autosar\_port comp : p* where *comp* is the name of the [SwComponentPrototype](#page-73-0) and *p* is the name of the [PortPrototype](#page-72-0).

The Franca side of a link is given either by a Franca instance alone or by a Franca

18 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

descriptions that define the Franca and the AUTOSAR application components

<span id="page-17-0"></span>**2 Franca Connector**

in the desired inter-operations.

<span id="page-17-1"></span>**2.1 Imports and Franca Instances**

**franca\_instance** g **implements** F1, . . . , F n

the implemented Franca interfaces.

list of implemented interfaces of an instance may be empty.

instance and one of the Franca interfaces it implements.

*franca\_instance g:F* or *franca\_instance g*

major parts:

respectively.

stances.

nector.

<span id="page-17-2"></span>**2.2 Links**

Descriptions

where *g* is the name of the Franca instance and *F* is the name of the Franca interface.

A link is directed in the sense of the intended communication flow. The left side of the link defines the instance that emits the data element or the operation call; the right side

Each AUTOSAR port is typed by an interface which may be a client server interface or a sender receiver interface. In the first case it contains operations that are either offered (provided, [PPortPrototype](#page-71-0)) or required ([RPortPrototype](#page-72-1)) at the port. In the second case it contains data elements that are either sent (provided, [PPortPro](#page-71-0)[totype](#page-71-0)) or expected (required, [RPortPrototype](#page-72-1)) at the port. The two kinds of AU-TOSAR interfaces and two directions of Franca Connector links (AUTOSAR-to-Franca

[Figure](#page-19-0) [2.1](#page-19-0) shows examples for the four possible types of links. It uses a mixed notation and is only intended to explain the Franca link types, their representation within a Franca connector, and the result of the translation to AUTOSAR. Components and ports are shown in an AUTOSAR style. The links are depicted, for sake of brevity, at the type level; in a more faithful figure the connections of the port instance references should be shown. The connectors are labeled using the concrete notation for links introduced above, where for sake of brevity the labels **autosar\_port** and **franca\_instance** are omitted. The names of the links (*AF\_CS*, *AF\_SR*, *FA\_CS*, and *FA\_SR*) indicate the direction (AUTOSAR-to-Franca or Franca-to-AUTOSAR) and the AUTOSAR port interface type (Client-Server or Sender-Receiver). The distinction of the two Autosar-to-Franca sender receiver links *AF\_SRPull* and *AF\_SRPull* is due to the possibility in Franca to declare methods as fire-and-forget methods. This will be

19 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

defines the instance that receives the data element or operation call.

and Franca-to-AUTOSAR) yield four types of links.

2. AUTOSAR-to-Franca Sender Receiver Link

4. Franca-to-AUTOSAR Sender Receiver Link

explained in more detail below and in [Section](#page-37-0) [3.4.2.](#page-37-0)

1. AUTOSAR-to-Franca Client Server Link

3. Franca-to-AUTOSAR Client Server Link

Descriptions

<span id="page-19-0"></span>**Figure 2.1: Links of AUTOSAR and Franca component instances**

In the discussion below we assume that the following AUTOSAR and Franca elements

3. A Franca Interface *F1* with a method *m1* and a broadcast *b1*, and a second

**port interface interface contents**

**Table 2.1: Ports of AUTOSAR component** *A*

The translation of the Franca interfaces and the Franca instance to AUTOSAR – that is discussed in the following chapter – yields the component type shown on the right side of [Figure](#page-19-0) [2.1.](#page-19-0) For each Franca interface (for example *F1*) there three three ports,

1. one that provides the methods of the Franca interface as AUTOSAR operations

2. one that provides the broadcasts of the Franca interface as AUTOSAR data ele-

3. one that requests the fire-and-forget methods of the Franca interface as AU-

TOSAR data elements (*srReqPort\_F1* typed by *req\_dataElements\_F1*).

20 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

1. An AUTOSAR component *A* with ports as defined in [Table](#page-19-1) [2.1.](#page-19-1)

*reqPort\_CS reqCS* ∅ *reqPort\_SR reqSR* ∅ *provPort\_CS provCS* { *op* } *provPort\_SRPush provSRPush* { *sig* } *provPort\_SRPull provSRPull* ∅

2. An AUTOSAR component prototype *a* whose type is *A*.

Franca Interface *F2* with a fire-and-forget method *m2*.

<span id="page-19-1"></span>4. A Franca instance *g* that implements *F1* and *F2*.

(*csProvPort\_F1* typed by *prov\_operations\_F1*).

ments (*srProvPort\_F1* typed by *prov\_dataElements\_F1*).

are given as starting point.

Descriptions

The five connectors are generated by the five Franca links as discussed next.

specifies that the AUTOSAR component prototype *a* requires (calls) at its port *req-Port\_CS* the operations (methods) defined in the Franca interface *F1* from the Franca instance *g*. The correctness condition for an AUTOSAR-to-Franca client server link is that the AUTOSAR side of the link is a required port ([RPortPrototype](#page-72-1)) typed by a client server interface ([ClientServerInterface](#page-64-0)) and that the Franca side has a

There are two kinds of AUTOSAR-to-Franca sender receiver links that are distinguished by their Franca sides. If the Franca side contains an interface it means that the Franca instance that implements this interface offers a fire-and-forget method. The

states that the fire-and-forget method is called by the AUTOSAR component prototype *a*. The fire-and-forget method that has not been known in the AUTOSAR description yet is *pulled* via the link into the interface that types the AUTOSAR port *provPort\_SRPull*.

specifies that the AUTOSAR component prototype *a* sends the data elements declared in the interface *provSRPush* that types the port *provPort\_SRPush* to the Franca Instance *g*. Since the Franca model does not specify which data elements can be sent to an instance the corresponding elements are now created. The port *provPort\_SRPush*, the interface *provSRPush*, and the data element *sig* provided at port *provPort\_SRPush*

The correctness condition for an AUTOSAR-to-Franca Sender Receiver Link is that the AUTOSAR side is a provided port ([PPortPrototype](#page-71-0)) typed by a sender receiver interface ([SenderReceiverInterface](#page-73-2)) and that the Franca side either has a Franca interface that contains at least one fire-and-forget method (pull link), or the Franca side

21 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-20-0"></span>**2.2.1 AUTOSAR-to-Franca Client Server Link**

**autosar\_port** *a : reqPort\_CS* → **franca\_instance** *g : F1*

<span id="page-20-1"></span>**2.2.2 AUTOSAR-to-Franca Sender Receiver Link**

**autosar\_port** *a : provPort\_SRPull* → **franca\_instance** *g : F2*

(This is indicated by the blue *m2* in the interface *provSRPull*.)

If the Franca side does not contain an interface the link

are *pushed* to the Franca side.

has no interface (push link).

**autosar\_port** *a : provPort\_SRPush* → **franca\_instance** *g*

An AUTOSAR-to-Franca client server link

Franca interface.

link

Descriptions

<span id="page-21-0"></span>**2.2.3 Franca-to-AUTOSAR Client Server Link**

**franca\_instance** *g* → **autosar\_port** *a : provPort\_CS*

<span id="page-21-1"></span>**2.2.4 Franca-to-AUTOSAR Sender Receiver Link**

**franca\_instance** *g : F1* → **autosar\_port** *a : reqPort\_SR*

The first constraint is a formal one; it prevents duplicate links.

A Franca-to-AUTOSAR sender receiver link

<span id="page-21-2"></span>**2.3 Constraints**

than one Franca instance.c

connector.

specifies that the Franca instance *g* requires (calls) AUTOSAR operations. The correctness condition for a Franca-to-AUTOSAR client server link is that the Franca side does not have a Franca interface and that the AUTOSAR side is a provided port [\(](#page-71-0) [PPortPrototype](#page-71-0)) typed by a client server interface ([ClientServerInterface](#page-64-0)).

specifies that the Franca instance *g* sends the broadcasts (and the notifications of the attributes) of the Franca interface *F1* to the AUTOSAR port *reqPort\_SR*. The correctness condition for a Franca-to-AUTOSAR sender receiver link is that that Franca side must have a Franca interface and the AUTOSAR side is a required port ([RPortPro-](#page-72-1)

The following constraints must be respected by the set of links contained in a Franca

<span id="page-21-3"></span>**[TR\_FRANCA\_00001] Franca connector has no duplicate links** dThere must not

<span id="page-21-4"></span>**[TR\_FRANCA\_00002] Franca connector has no client server fan out** dA required client server port of an AUTOSAR component prototype must not be connected to more

22 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

be two links with the same AUTOSAR and Franca sides in a Franca connector.c

The second constraint prevents that a client is connected to more than one server.

[totype](#page-72-1)) typed by a sender receiver interface ([SenderReceiverInterface](#page-73-2)).

A Franca-to-AUTOSAR client server link

Descriptions

<span id="page-22-0"></span>**3 Franca-to-AUTOSAR Translation**

model (AUTOSAR-to-Franca translation).

data types as an AUTOSAR XML document.

<span id="page-22-1"></span>**3.1 Notation**

The input for a translation in either direction – Franca to AUTOSAR or AUTOSAR to Franca – is always a Franca Connector. Via its imports the Franca Connector references the Franca models and AUTOSAR software component descriptions that shall be interconnected and translated. The target of a translation can be either an AU-TOSAR software component description (Franca-to-AUTOSAR translation) or a Franca

It is possible to define a Franca Connector that consists only of a Franca import; that means that its AUTOSAR import is empty and it does not contain links. In this case the Franca-to-AUTOSAR translation only translates a specification of interfaces and data types in Franca IDL to a semantically equivalent representation of these interfaces and

The more general case is the one in which both Franca and AUTOSAR specifications are imported and the two are connected. In this case the Franca-to-AUTOSAR trans-

• a representation of the interconnections of the Franca and AUTOSAR instances.

A pure translation is thus a special case of the more general integration of Franca

The definition of the translation of Franca IDL elements to AUTOSAR elements follows their presentation in [\[1\]](#page-5-0). For each Franca IDL metaclass we name a generic element and define the AUTOSAR element or set of elements that this element is mapped to. For that purpose we use a table – or a set of tables, in case the France IDL element is

**AR Element** This entry defines the AUTOSAR metaclass the Franca metaclass is

**AR Container** This entry specifies the AUTOSAR element that contains the target element defined in the entry above by its *name*. **Attributes** This entry defines the attributes and cross references of the target

**Condition** In this entry a condition for the mapping can be given. If the condition

23 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

mapped to. Moreover, a *name* for the target element is introduced in order to refer to the result of the mapping in further entries or rules.

is false the Franca element does not generate a target element in the

lation yields an AUTOSAR software component description that contains

• the translation of the Franca model (interfaces and data types),

mapped to a set of AUTOSAR elements – with the following meaning.

AUTOSAR representation.

• the imported AUTOSAR software component description,

models and AUTOSAR software component descriptions

element.

Descriptions

The translation of the top level element FModel of a Franca Model yields a structure of AUTOSAR packages that are used later on as containers for the further elements. A top package (the *FrancaModelPackage*) is generated that contains the complete result

of the translation. It is added to the root of the AUTOSAR XML.

<span id="page-23-2"></span>**[TR\_FRANCA\_01011] Package FrancaApplicationDataTypes** d

**AR Element** [ARPackage](#page-60-1) *FrancaApplicationDataTypes*

**Attributes** shortName = "FrancaApplicationDataTypes"

**AR Element** [ARPackage](#page-60-1) *FrancaImplementationDataTypes*

**Attributes** shortName = "FrancaImplementationDataTypes"

<span id="page-23-4"></span>**[TR\_FRANCA\_01013] Package FrancaBaseDataTypes** d

**AR Element** [ARPackage](#page-60-1) *FrancaBaseDataTypes*

**Attributes** shortName = "FrancaBaseDataTypes"

24 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-23-3"></span>**[TR\_FRANCA\_01012] Package FrancaImplementationDataTypes** d

<span id="page-23-1"></span>**[TR\_FRANCA\_01010] Package FrancaModelPackage** d

**AR Element** [ARPackage](#page-60-1) *FrancaModelPackage*

**Attributes** shortName = *fModel*.name

**AR Container** *FrancaModelPackage*

**AR Container** *FrancaModelPackage*

**AR Container** *FrancaModelPackage*

<span id="page-23-0"></span>**3.2 Franca Models**

**AR Container** *AUTOSAR*

**Condition** —

**Condition** —

**Condition** —

**Condition** —

c

c

c

c

Descriptions

<span id="page-24-1"></span>**[TR\_FRANCA\_01014] Package FrancaDataTypeMaps** d

**AR Element** [ARPackage](#page-60-1) *FrancaDataTypeMaps*

**Attributes** shortName = "FrancaDataTypeMaps"

<span id="page-24-2"></span>**[TR\_FRANCA\_01015] Package FrancaPortInterfaces** d

**AR Element** [ARPackage](#page-60-1) *FrancaPortInterfaces*

**Attributes** shortName = "FrancaPortInterfaces"

<span id="page-24-3"></span>**[TR\_FRANCA\_01016] Package FrancaSwComponentTypes** d

**AR Element** [ARPackage](#page-60-1) *FrancaSwComponentTypes*

**Attributes** shortName = "FrancaSwComponentTypes"

docRevision = fVersion.major + "." + fVersion.minor

of the AUTOSAR element to which *fElement* is mapped.c

Franca version information is mapped to the AUTOSAR document revision.

**[TR\_FRANCA\_00011] Franca version is mapped to AUTOSAR document revision** dAn FVersion *fVersion* of a Franca element *fElement* is mapped to the document

AUTOSAR distinguishes application data types and implementation data types. Application data types allow to define all the data attributes which are needed from the

25 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**AR Container** *FrancaModelPackage*

**AR Container** *FrancaModelPackage*

**AR Container** *FrancaModelPackage*

**Condition** —

**Condition** —

**Condition** —

<span id="page-24-0"></span>**3.3 Franca Types**

c

c

c

revision

Descriptions

application point of view, in order to exchange data between software components or between a software component and a measurement and calibration tool. Implementation data types correspond to the actual binary numbers handled by the programming language on the CPU. They contain concepts like pointers and unions which relate to the organization of data in memory and are not relevant for the application level. Implementation data types are in particular the source for the generation of C code. According to the goal of the Franca Integration stated in [Chapter](#page-6-0) [1](#page-6-0) – to obtain an application level view of the integrated system – application data types are the appropriate target for the Franca-to-AUTOSAR translation. However, Franca IDL includes union types and type definitions as data type constructors; and these are not covered by the

AUTOSAR implementation data type constructors on the other hand comprise union types and type definitions, as well as the other Franca type constructors.[1](#page-25-0) They could thus be used as targets for the Franca-to-AUTOSAR translation of data types. Since they are used for code generation, however, their specification requires many more details than given in a Franca model. Moreover, if a Franca model shall be used also for calibration or measurement purposes the expressiveness of AUTOSAR application

For these reasons the Franca-to-AUTOSAR translation attempts to map a Franca data

• and an AUTOSAR data type mapping that relates these two data types.

As mentioned above it may happen that no AUTOSAR application data type is generated for a Franca data type. An AUTOSAR implementation data type is always generated, except for Franca map types that are not translated at all. When both an application data type and an implementation data type are generated they are related by a

**[TR\_FRANCA\_00015] Application and implementation data type of a Franca data type are related** dWhen a Franca data type is mapped to an AUTOSAR [Ap](#page-61-0)[plicationDataType](#page-61-0) *appType* and an AUTOSAR [ImplementationDataType](#page-69-0) *implType* then *appType* and *implType* are related by a [DataTypeMap](#page-68-0). The data type maps that arise from the translation of a Franca model are collected in one global [DataTypeMappingSet](#page-68-1) that is contained in the package *FrancaDataTypeMaps* de-

The translation of Franca data types to AUTOSAR data types induces a mapping

<span id="page-25-0"></span><sup>1</sup>The only exception are map types, that are beyond the expressiveness of AUTOSAR. They are not

26 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

AUTOSAR application data type constructors.

• an AUTOSAR application data type,

• an AUTOSAR implementation data type,

data types is needed again.

type to

data type map.

translated.

fined in [\[TR\\_FRANCA\\_01014\]](#page-24-1).c

*ARType* that is defined as follows.

Descriptions

**[TR\_FRANCA\_00016] Mapping from Franca data types to AUTOSAR data types**

1. If *fDataType* can be translated to an AUTOSAR application data type *arApp-*

2. If *fDataType* cannot be translated to an AUTOSAR application data type but to an

3. If *fDataType* can neither be translated to an AUTOSAR application data type nor

A Franca type collection is a container for Franca data types, corresponding to an AUTOSAR package. According to the discussion above, each type collection yields two packages, one for the generated application data types and one for the generated

**[TR\_FRANCA\_00090] Franca type collection is mapped to AUTOSAR packages** dAn FTypeCollection *fTypeCollection* is mapped to a sub-package of the application type package *FrancaApplicationDataTypes* defined in [\[TR\\_FRANCA\\_00091\]](#page-26-1)and a sub-package of the implementation type package *FrancaImplementationDataTypes*

<span id="page-26-1"></span>**[TR\_FRANCA\_00091] AUTOSAR packages for Franca application type collection**

27 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**AR Element** [ARPackage](#page-60-1) *applicationTypeCollectionPackage*

**AR Container** *FrancaApplicationDataTypes*

**Attributes** shortName = *fTypeCollection*.name

AUTOSAR implementation data type *arImplDataType* then

dLet *fDataType* be a Franca data type.

*ARType*(*fDataType*) = *arAppDataType*.

*ARType*(*fDataType*) = *arImplDataType*.

*ARType*(*fDataType*) is undefined.

<span id="page-26-0"></span>**3.3.1 Franca Type Collections**

defined in [\[TR\\_FRANCA\\_00092\]](#page-27-1)c

implementation data types.

**Condition** —

to an AUTOSAR implementation data type then

*DataType* then

c

d

c

Descriptions

<span id="page-27-1"></span>**[TR\_FRANCA\_00092] AUTOSAR packages for Franca implementation type col-**

Franca IDL has a set of predefined, so called primitive, data types: integers, floats, Boolean values, and strings. Whereas integers, floats, and booleans are covered by the AUTOSAR platform types, strings have to be encoded. In the following we define the application and implementation data types that are generated by the Franca-to-AUTOSAR translation to represent the primitive types of Franca IDL. Both application and implementation types obtain the short names given in [\[TR\\_FRANCA\\_00426\]](#page-27-2).

<span id="page-27-2"></span>**[TR\_FRANCA\_00426] Franca primitive types and the corresponding AUTOSAR**

A Franca primitive type is mapped to an [ApplicationPrimitiveDataType](#page-61-1) with the

28 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

categories and data properties as defined in [\[TR\\_FRANCA\\_00100\]](#page-28-0).

**AR Element** [ARPackage](#page-60-1) *implementationTypeCollectionPackage*

**AR Container** *FrancaImplementationDataTypes* **Attributes** shortName = *fTypeCollection*.name

**Franca primitive type AUTOSAR short name**

UInt8 uint8 Int8 sint8 UInt16 uint16 Int16 sint16 UInt32 uint32 Int32 sint32 UInt64 uint64 Int64 sint64 Boolean boolean Float float32 Double float64

**lection** d

c

c

**Condition** —

<span id="page-27-0"></span>**3.3.2 Primitive Types**

**platform types** d

Descriptions

<span id="page-28-0"></span>**[TR\_FRANCA\_00100] Primitive Type is mapped to [ApplicationPrimitive-](#page-61-1)**

Int16 VALUE data constraint: lower limit = -32768, upper limit = 32767

Int32 VALUE data constraint: lower limit = -(231), upper limit = 231-1

Int64 VALUE data constraint: lower limit = -(263), upper limit = 263-1

String STRING maximum text size default = 256, can be redefined in the

Application primitive data types are defined directly by the metaclass [Application-](#page-61-1)[PrimitiveDataType](#page-61-1) in AUTOSAR. To express that an implementation data type represents a primitive type in AUTOSAR its name must coincide with one of the AUTOSAR platform types (see [\[7\]](#page-5-6)) and it must be associated to a base type that does not have a native declaration. This is reflected in the following definition of the translation of

**[TR\_FRANCA\_00110] Primitive Type is mapped to [ImplementationDataType](#page-69-0) corresponding to AUTOSAR platform type** dA Franca primitive type, except the primitive type String, is mapped to an [ImplementationDataType](#page-69-0) with the short name defined in table described by [\[TR\\_FRANCA\\_00426\]](#page-27-2). The base type of each of these

The primitive type String of Franca is interpreted as an array of characters. Franca does not defined whether strings have a fixed or a variable size. This can be defined in a Franca deployment definition. Strings of fixed size can represented directly as fixed size arrays in AUTOSAR. Arrays of variable size are encoded in AUTOSAR as structures with two elements: an integer field that defines the actual size of an array and an array field that contains the array itself. The latter also contains the maximal

29 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

Franca deployment definition

UInt8 VALUE data constraint: lower limit = 0, upper limit = 255 Int8 VALUE data constraint: lower limit = -128, upper limit = 127 UInt16 VALUE data constraint: lower limit = 0, upper limit = 65535

UInt32 VALUE data constraint: lower limit = 0, upper limit = 2<sup>32</sup>

UInt64 VALUE data constraint: lower limit = 0, upper limit = 2<sup>64</sup>

Boolean BOOLEAN data constraint: lower limit = 0, upper limit = 1

Franca primitive data types to AUTOSAR implementation types.

implementation data types must not have a native declaration.c

**[DataType](#page-61-1)** d

c

**Franca Type AR Category AR Property**

Float VALUE — Double VALUE —

size of the array instances.

Descriptions

<span id="page-29-0"></span>**[TR\_FRANCA\_00120] Primitive type String of fixed size is mapped to AUTOSAR array implementation data type** dIf the property *FixedStringLength* of the Franca primitive type String is set to *true* and the property *MaxStringLength* is *n* then the type String is mapped to the [ImplementationDataType](#page-69-0) *stringImplType* defined as

The default values of the two String properties are *FixedStringLength = false* and

<span id="page-29-1"></span>**[TR\_FRANCA\_00121] Primitive type String of variable size is mapped to AU-TOSAR structure implementation data type** dIf the property *FixedStringLength* of the Franca primitive type String is not set (which means that is has the default value *false*) and the property *MaxStringLength* is *n* then the type String is mapped to the

30 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

follows.

• *stringImplType*.shortName = *String*

• *stringImplType*.category = ARRAY

• *subElement*.shortName = *Char*

• *subElement*.category = VALUE

• *stringImplType*.shortName = *String*

• *size*.shortName = *size*

• *chars*.shortName = *chars*

• *chars*.category = ARRAY

• *char*.shortName = *char*

• *char*.arraySize = n

• *chars*.subElement = *char*, with

• *char*.category = TYPE\_REFERENCE

• *char*.arraySizeSemantics = variableSize

• *stringImplType*.category = STRUCTURE

• *size*.category = TYPE\_REFERENCE

• *stringImplType*.subElements = {*size*, *chars*}

• *subElement*.arraySize = n

*MaxStringLength = 256*.c

• *stringImplType*.subElement = *subElement*, with

• *subElement*.arraySizeSemantics = fixedSize

[ImplementationDataType](#page-69-0) *stringImplType* defined as follows.

with the [ImplementationDataTypeElement](#page-70-0)s *size* and *chars*

• *size*.swDataDefProps.implementationDataType = *uint8*

Descriptions

• *char*.swDataDefProps.implementationDataType = *uint8*

The types of method and broadcast arguments, attributes, and fields of union and structure types can be defined in Franca as inline arrays. That means that instead of

Since AUTOSAR does not support inline arrays the implicitly defined Franca array types have to be translated to explicit AUTOSAR application and implementation array types. This is achieved as specified in [\[TR\\_FRANCA\\_00200\]](#page-31-1), [\[TR\\_FRANCA\\_00205\]](#page-32-1), and

In order to recover the original Franca model when the AUTOSAR description is translated back to Franca these array types are annotated with special data in the Franca special data group. Since this does not affect the semantics of the translation but only

In the following we do not explicitly indicate the treatment of inline arrays but take it for granted that inline arrays are translated to explicitly defined AUTOSAR array types.

Franca's user defined types comprise compound types like arrays, structures, and unions. The translation to AUTOSAR data types is defined in such a way that each type is either translated completely or not at all. Consider for instance a Franca array type whose elements are typed by a union type. A Franca array type can be translated to an AUTOSAR application data type; a Franca union type, however, cannot be translated to an AUTOSAR application data type. Therefore the above mentioned example of a Franca array of unions is not translated to an AUTOSAR application data type.

On the other hand, both array and union types can be translated to AUTOSAR implementation data types. Therefore also the Franca array of union type can be translated

The only Franca data type that cannot be translated to an AUTOSAR data type at all is the map type. If this occurs in a compound type the whole compound type is also not

31 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

The default value *MaxStringLength* is *256*.c

an explicitly defined array type the inline notation

the syntactical representation it is not further specified here.

<span id="page-30-0"></span>**3.3.3 Franca Inline Arrays**

t[] element

can be used.

[\[TR\\_FRANCA\\_00206\]](#page-33-0).

<span id="page-30-1"></span>**3.3.4 User-defined Types**

to an AUTOSAR implementation data type.

mapped to any AUTOSAR data type.

Descriptions

<span id="page-31-0"></span>**3.3.4.1 Mapping to Application Data Types**

• *arArrayType*.shortName = *fArrayType*.name

• *arArrayType*.element = *element* defined by

• *element*.shortName = *fArrayType*.name + "element"

• *element*.type = *ARType*(*fArrayType*.elementType)

• *element*.maxNumberOfElements = *fArrayType*.ArraySize

• *element*.category = *ARType*(*fArrayType*.elementType).category

ployment definition of the Franca model that contains the data type.

• *arEnumerationType*.shortName = *fEnumerationType*.name

• *arEnumerationType*.category = VALUE

• *arStructType*.shortName = *fStructType*.name

• *arStructType*.category = STRUCTURE

• *recordElement*.shortName = *fField*.name

• *recordElement*.type = *ARType*(*fField*.type)

defined in [\[4\]](#page-5-3) [TPS\_SWCT\_01562].c

• *arArrayType*.category = ARRAY

*Type* is not defined.c

*merationType* defined by

fined by

<span id="page-31-1"></span>**[TR\_FRANCA\_00200] Application Array Type** dAn FArrayType *fArrayType* is mapped to the AUTOSAR [ApplicationArrayDataType](#page-60-2) *arArrayType* defined by

• *element*.arraySizeSemantics = fixedSize if *fArrayType*.ArrayFixedSize == true

The values *fArrayType*.ArraySize and *fArrayType*.ArrayFixedSize are defined in the de-

If the *ARType*(*fArrayType*.elementType) is undefined then also the translation of *fArray-*

**[TR\_FRANCA\_00210] Application Enumeration Type** dAn FEnumerationType *fEnumerationType* is translated to the [ApplicationPrimitiveDataType](#page-61-1) *arEnu-*

The set of FEnumerators of *fEnumerationType* is mapped to a [CompuMethod](#page-67-0) as

**[TR\_FRANCA\_00220] Application Structure Type** dAn FStructType *fStructType* is mapped to the AUTOSAR [ApplicationRecordDataType](#page-61-2) *arStructType* defined by

and for each FField *fField* an [ApplicationRecordElement](#page-62-0) *recordElement* de-

32 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*element*.arraySizeSemantics = variableSize if *fArrayType*.ArrayFixedSize == false

Descriptions

**[TR\_FRANCA\_00230] Application Union Type** dAn FUnionType *fUnionType* is not

**[TR\_FRANCA\_00240] Application Type Definition** dAn FTypeDef *fTypeDef* is not

**[TR\_FRANCA\_00250] Application Map Type** dAn FMapType *fMapType* is not

Analogous to the distinction of fixed size strings ([\[TR\\_FRANCA\\_00120\]](#page-29-0)) and variable size strings ([\[TR\\_FRANCA\\_00121\]](#page-29-1)) the translation of Franca array types to AUTOSAR

<span id="page-32-1"></span>**[TR\_FRANCA\_00205] Implementation Array Type of fixed size** dAn FArrayType *fArrayType* whose property *ArrayFixedSize* is set to *true* is mapped to the [Implemen-](#page-69-0)

where *fArrayType*.ArraySize and *fArrayType*.ArrayFixedSize are defined in the deployment definition of the Franca model. The default value of *fArrayType*.ArrayFixedSize is

An arrays of variable size is represented in AUTOSAR at the implementation type level as a structure whose first element is an integer that denotes the actual size of the array

33 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

If *ARType*(*fArrayType*.elementType) is undefined *fArrayType* is not translated.c

implementation data types distinguishes array types of fixed and variable size.

mapped to an AUTOSAR application data type.c

mapped to an AUTOSAR application data type.c

mapped to an AUTOSAR application data type.c

<span id="page-32-0"></span>**3.3.4.2 Mapping to Implementation Data Types**

[tationDataType](#page-69-0) *arArrayType* defined by

• *arArrayType*.category = ARRAY

• *arArrayType*.shortName = *fArrayType*.name

• *subElement*.category = TYPE\_REFERENCE

• *subElement*.arraySize = *fArrayType*.ArraySize

• *subElement*.arraySizeSemantics = fixedSize

= *ARType*(*fArrayType*.elementType)

and whose second element is the array itself.

*false*.

• *arArrayType*.subElement = *subElement* defined by

• *subElement*.shortName = *fArrayType*.name + "\_elements"

• *subElement*.swDataDefProps.implementationDataType

c

Descriptions

<span id="page-33-0"></span>**[TR\_FRANCA\_00206] Implementation Array Type of variable size** dAn FArray-Type *fArrayType* whose property *ArrayFixedSize* is not set (which means that it has the default value *false*) or is set to *false* is mapped to the [ImplementationDataType](#page-69-0)

*stringImplType* defined as follows.

• *size*.shortName = *size*

• *array*.shortName = *array*

• *array*.category = ARRAY

= *ARType*(*fArrayType*.type)

• *arEnumerationType*.category = VALUE

• *arStructType*.shortName = *fStructType*.name

• *arStructType*.category = STRUCTURE

defined in [\[4\]](#page-5-3) [TPS\_SWCT\_01562].c

*merationType* defined by

c

• *stringImplType*.shortName = *fArrayType*.name

• *stringImplType*.category = STRUCTURE

• *size*.category = TYPE\_REFERENCE

• *array*.subElement = *array\_element*, with

• *array\_element*.shortName = *array\_element*

• *array\_element*.category = TYPE\_REFERENCE

• *array\_element*.arraySize = *fArrayType*.ArraySize

• *array\_element*.arraySizeSemantics = variableSize

• *array\_element*.swDataDefProps.implementationDataType

• *arEnumerationType*.shortName = *fEnumerationType*.name

**[TR\_FRANCA\_00215] Implementation Enumeration Type** dAn FEnumerationType *fEnumerationType* is translated to the [ImplementationDataType](#page-69-0) *arEnu-*

The set of FEnumerators of *fEnumerationType* is mapped to an [CompuMethod](#page-67-0) as

**[TR\_FRANCA\_00225] Implementation Structure Type** dAn FStructType *fStruct-*

34 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Type* is mapped to the [ImplementationDataType](#page-69-0) *arStructType* defined by

• *stringImplType*.subElements = {*size*, *array*}

with the [ImplementationDataTypeElement](#page-70-0)s *size* and *array*

• *size*.swDataDefProps.implementationDataType = *uint8*

Descriptions

and for each FField *fField* of *fStructType* an [ImplementationDataTypeElement](#page-70-0)

**[TR\_FRANCA\_00235] Implementation Union Type** dAn FUnionType *fUnionType* is

and for each FField *fField* of *fUnionType* an [ImplementationDataTypeElement](#page-70-0)

**[TR\_FRANCA\_00245] Implementation Type Definition** dAn FTypeDef *fTypeDef* is

**[TR\_FRANCA\_00255] Implementation Map Type** dAn FMapType *fMapType* is not

Franca IDL allows type inheritance for enumerations, structures, and unions. Since AU-TOSAR does not support inheritance the Franca type definitions have to be resolved

35 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*subElement* defined by

*subElement* defined by

= *ARType*(*fField*.type)

= *ARType*(*fField*.type)

• *subElement*.shortName = *fField*.name

• *subElement*.category = TYPE\_REFERENCE

• *arUnionType*.shortName = *fUnionType*.name

• *subElement*.category = TYPE\_REFERENCE

• *subElement*.swDataDefProps.implementationDataType

If *ARType*(*fField*.type) is undefined *fUnionType* is not translated.c

mapped to the [ImplementationDataType](#page-69-0) *arTypeDef* defined by

• *arTypeDef*.swDataDefProps.implementationDataType

If *ARType*(*fTypeDef*.actualType) is not defined *fTypeDef* is not translated.c

• *arUnionType*.category = UNION

• *subElement*.shortName = *fField*.name

• *arTypeDef*.shortName = *fTypeDef*.name

= *ARType*(*fTypeDef*.actualType)

<span id="page-34-0"></span>**3.3.5 Type Inheritance**

• *arTypeDef*.category = TYPE\_REFERENCE

mapped to an AUTOSAR implementation data type.c

• *subElement*.swDataDefProps.implementationDataType

If *ARType*(*fField*.type) is undefined *fStructType* is not translated.c

mapped to the [ImplementationDataType](#page-69-0) *arUnionType* defined by

Descriptions

when they are translated to AUTOSAR. That means that the resulting AUTOSAR type of a Franca enumeration directly contains all literals that are directly or indirectly contained in the Franca enumeration via its chain of base types. Analogously, the translation of a Franca structure or union type contains all fields that are directly or indirectly

This resolution does not change the semantics of the data types; however, it affects their syntactical representation. In order to be able to reconstruct the original Franca data type definition as close as possible when inverting the translation to AUTOSAR, the target AUTOSAR data types and their elements are annotated. The AUTOSAR means for that purpose are special data. A specific special data group with the gid *Franca\_Transformation* is introduced that contains this annotation. None of the data contained in this special data group affects the semantics of the AUTOSAR software component description that results from the translation. Only information on the syn-

A single Franca interface may contain methods, attributes, and broadcasts. The corresponding elements on the AUTOSAR side are operations and data elements. Since an AUTOSAR operation can only be contained in a client server interface and an AU-TOSAR data element can only be contained in a sender receiver interface, at least two AUTOSAR interfaces must be generated for one Franca interface. Franca IDL supports fire-and-forget methods that are mapped to data elements (sender receiver communication) instead of operations (client server communication). A fire-and-forget method offered by a Franca instance is called by an AUTOSAR component prototype in that the latter sends the corresponding data element to the Franca instance. As opposed to the methods and broadcasts, that are provided by a Franca instance that implements the correpsonding interface, the fire-and-forget methods – interpreted as data elements – are required by the Franca instance. This is reflected in the definition of the corresponding ports ([\[TR\\_FRANCA\\_00310\]](#page-41-0)) and leads to the definition of a third AUTOSAR port interface corresponding to a Franca interface to represent the

• a Franca method is mapped to an AUTOSAR operation, with the exception of a Franca fire-and-forget method that is mapped to an AUTOSAR data element

• a Franca attribute is mapped to a getter operation, a setter operation, and a

36 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

• a Franca broadcast is mapped to an AUTOSAR data element.

defined for the type.

<span id="page-35-0"></span>**3.4 Franca Interfaces**

<span id="page-35-1"></span>**3.4.1 Franca Interfaces**

fire-and-forget methods.

The rules given below essentially define that

notification data element,

tactic structuring is represented by this special data.

Descriptions

The getter operation corresponding to a Franca attribute always exists. If the Franca flags *readonly* or *noSubscriptions* are set, the generation of the setter operation and the notification data elements respectively are prohibited. Thus if all attributes are read-only and not-subscribable and there are no broadcasts, no data elements will be generated. In this case also no provided sender receiver interface is generated. If there are no fire-and-forget methods no required sender receiver interface is generated.

An FInterface *fInterface* is mapped to AUTOSAR interfaces as described in

<span id="page-36-1"></span>**[TR\_FRANCA\_00021] SenderReceiverInterface for provided elements of Fran-**

**AR Element** [SenderReceiverInterface](#page-73-2) *FrancaProvDataElementsInterface*

**Condition** *fInterface* has at least one subscribable attribute that is not read-only

<span id="page-36-2"></span>**[TR\_FRANCA\_00022] SenderReceiverInterface for required elements of Fran-**

37 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**AR Element** [SenderReceiverInterface](#page-73-2) *FrancaReqDataElementsInterface*

**Attributes** shortName = "prov\_dataElements\_" + *fInterface*.name

**Attributes** shortName = "req\_dataElements\_" + *fInterface*.name **Condition** *fInterface* has at least one fire-and-forget method.

or at least one broadcast.

[\[TR\\_FRANCA\\_00020\]](#page-36-0), [\[TR\\_FRANCA\\_00021\]](#page-36-1) and [\[TR\\_FRANCA\\_00022\]](#page-36-2).

**AR Element** [ClientServerInterface](#page-64-0) *FrancaProvOperationsInterface*

<span id="page-36-0"></span>**[TR\_FRANCA\_00020] ClientServerInterface for FrancaInterface** d

**Attributes** shortName = "prov\_operations\_" + *fInterface*.name

**AR Container** *FrancaPortInterfaces*

**AR Container** *FrancaPortInterfaces*

**AR Container** *FrancaPortInterfaces*

**Condition** —

**caInterface** d

**caInterface** d

c

c

c

Descriptions

A Franca method is mapped to an AUTOSAR client server operation. An exception are fire-and-forget methods that are consumed when called but do not deliver a return

An FMethod *fMethod* that is not a fire-and-forget method is mapped to the

<span id="page-37-1"></span>**[TR\_FRANCA\_00030] Franca method is mapped to AUTOSAR client server oper-**

An FMethod *fMethod* whose *fireAndForget*-flag is set to *true* is mapped to the [Vari-](#page-74-0)

<span id="page-37-2"></span>**[TR\_FRANCA\_00031] Franca fire-and-forget method is mapped to AUTOSAR**

The type of the data element *srDataElement* is the structure type *fMethod\_type* whose elements correspond to the types of the input arguments of *fMethod*. Depending on the types of the input arguments *fMethod\_type* is either an [ApplicationRecord-](#page-61-2)

If *ARType*(*inArg*) is defined for each FArgument *inArg* contained in *fMethod*.inArgs and yields an [ApplicationDataType](#page-61-0) then *fMethod\_type* is the [Application-](#page-61-2)

38 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-37-0"></span>**3.4.2 Franca Methods**

**variable data prototype** d

**ation** d

c

c

value. They are mapped to AUTOSAR data elements.

**AR Element** [ClientServerOperation](#page-64-1) *csOperation*

**Condition** *fMethod* is not a fire-and-forget method.

[ableDataPrototype](#page-74-0) as described in [\[TR\\_FRANCA\\_00031\]](#page-37-2).

**AR Element** [VariableDataPrototype](#page-74-0) *srDataElement*

• *fMethod\_type*.shortName = *fMethod*.name + "\_type"

**AR Container** *FrancaReqDataElementsInterface*

**Condition** *fMethod* is a fire-and-forget method.

**Attributes** shortName = *fMethod*.name

[DataType](#page-61-2) or an [ImplementationDataType](#page-69-0).

• *fMethod\_type*.category = STRUCTURE

[RecordDataType](#page-61-2) defined as follows.

**AR Container** *FrancaProvOperationsInterface* **Attributes** shortName = *fMethod*.name

[ClientServerOperation](#page-64-1) as described in [\[TR\\_FRANCA\\_00030\]](#page-37-1).

Descriptions

For each *inArg* contained in *fMethod*.inArgs the type *fMethod\_type* contains an [Ap-](#page-62-0)

If *ARType*(*inArg*) is defined for each FArgument *inArg* of *fMethod*.inArgs and at least one of them yields an [ImplementationDataType](#page-69-0) then *fMethod\_type* is the [Imple-](#page-69-0)

For each *inArg* contained in *fMethod*.inArgs the type *fMethod\_type* contains an [Im-](#page-70-0)

• *recordElement*.swDataDefProps.implementationDataType = *ARType*(*inArg*)

If *ARType*(*inArg*) is undefined for at least one FArgument *inArg* of *fMethod*.inArgs

An FArgument *fArgument* is mapped to an [ArgumentDataPrototype](#page-62-1) if it is an ar-

<span id="page-38-1"></span>**[TR\_FRANCA\_00040] Franca argument of a method is mapped to AUTOSAR ar-**

**Condition** The method that contains *fArgument* as an input or output argument is

An FAttribute *fAttribute* is mapped to AUTOSAR client server operations and data elements according to [\[TR\\_FRANCA\\_00050\]](#page-39-1), [\[TR\\_FRANCA\\_00051\]](#page-39-2),

39 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

direction = ArgumentDirectionEnum.IN if *arg* is an input argument direction = ArgumentDirectionEnum.OUT if *arg* is an output argument

mapped to the AUTOSAR client server operation *csOperation*.

[plicationRecordElement](#page-62-0) *recordElement* defined by

• *fMethod\_type*.shortName = *fMethod*.name + "\_type"

[plementationDataTypeElement](#page-70-0) *recordElement* defined by

• *recordElement*.shortName = *inArg*.name

• *recordElement*.type = *ARType*(*inArg*)

[mentationDataType](#page-69-0) defined as follows.

• *fMethod\_type*.category = STRUCTURE

• *recordElement*.shortName = *inArg*.name

**gument data prototype** d

<span id="page-38-0"></span>**3.4.3 Franca Attributes**

[\[TR\\_FRANCA\\_00052\]](#page-39-3).

c

**AR Container** *csOperation*

• *recordElement*.category = TYPE\_REFERENCE

then the the fire-and-forget method *fMethod* is not mapped.

gument of a method as described in [\[TR\\_FRANCA\\_00040\]](#page-38-1).

**AR Element** [ArgumentDataPrototype](#page-62-1) *arg*

**Attributes** shortName = *fArgument*.name

Descriptions

<span id="page-39-1"></span>**[TR\_FRANCA\_00050] AUTOSAR getter operations for Franca attribute** d

<span id="page-39-2"></span>**[TR\_FRANCA\_00051] AUTOSAR setter operations for Franca attribute** d

**AR Element** [ClientServerOperation](#page-64-1) *getter* **AR Container** *FrancaProvOperationsInterface*

**Attributes** shortName = "get\_" + *fAttribute*.name

**AR Element** [ClientServerOperation](#page-64-1) *setter* **AR Container** *FrancaProvOperationsInterface*

**Attributes** shortName = "set\_" + *fAttribute*.name

**AR Element** [VariableDataPrototype](#page-74-0) *notification*

**AR Container** *FrancaProvDataElementsInterface* **Attributes** shortName = "notify\_" + *fAttribute*.name

data prototype according to [\[TR\\_FRANCA\\_00070\]](#page-40-2).

**Condition** *fAttribute* is subscribable.

<span id="page-39-0"></span>**3.4.4 Franca Broadcasts**

<span id="page-39-3"></span>**[TR\_FRANCA\_00052] AUTOSAR notifier for Franca attribute** d

type = *ARType*(*fAttribute*.type)

A Franca broadcast is mapped to an AUTOSAR data element. The type of the data element is a structure type whose elements are determined by the out-arguments of the broadcast. That means that an FBroadcast *fBroadcast* is mapped to the variable

40 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**Condition** *fAttribute* is not read-only.

**Condition** —

c

c

c

Descriptions

<span id="page-40-2"></span>**[TR\_FRANCA\_00070] Franca broadcast is mapped to AUTOSAR variable data**

Franca interface inheritance is handled in the same way as Franca data type inheritance. The translation generates target elements for all elements that are directly or indirectly contained in a Franca interface according to its inheritance hierarchy. The elements that are indirectly contained are annotated by special data in the *Franca\_Transformation* special data group. Using this annotation they can be handled

A Franca Connector declares Franca instances and connections between Franca instances and AUTOSAR component prototypes. A Franca instance implements a set of Franca interfaces. This set may also be empty, which can be used to declare Franca instances that use AUTOSAR operations, but whose provided interfaces are not relevant

A Franca instance is translated to an AUTOSAR component prototype. The type of this component prototype is determined by the list of interfaces that are implemented by the Franca instance. For each list of implemented interfaces that appears in the instance declaration part of the Franca Connector one AUTOSAR [Application-](#page-62-2)[SwComponentType](#page-62-2) is generated. It contains, for each Franca interface in the list, three ports. The first one is a provided port typed by a client server interface that contains operations representing the methods and the getter and setter operations for the attributes contained in the Franca interface. The second one is also a provided port, typed by a sender receiver interface that contains data elements representing the attribute change notifications and the broadcasts contained the Franca interface. The third one is a required port, also typed by a sender receiver interface, which contains

data elements representing the fire-and-forget methods of the Franca interface.

41 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

type: AUTOSAR struct-type whose fields are given by the names and

the Franca-to-AUTOSAR type translations of the types of the

**AR Element** [VariableDataPrototype](#page-74-0) *broadcast*

**Attributes** shortName = "broadcast\_" + *fBroadcast*.name

out-arguments of *fBroadcast*.

appropriately by the inverse translation from AUTOSAR to Franca IDL.

**AR Container** *FrancaProvDataElementsInterface*

**prototype** d

c

**Condition** —

<span id="page-40-0"></span>**3.4.5 Interface Inheritance**

<span id="page-40-1"></span>**3.5 Franca Connector**

for the Franca Integration.

Descriptions

<span id="page-41-1"></span>**[TR\_FRANCA\_00300] Franca instance is mapped to AUTOSAR component prototype and AUTOSAR application component type** dA Franca instance *g* that implements the Franca Interfaces *F1*, ..., *Fn* is mapped to a [SwComponentPrototype](#page-73-0)

Depending on the links of the Franca Connector in which the *componentInstance g* appears the [CompositionSwComponentType](#page-65-0) that contains *g* is determined. If there is a link that contains the *g* then the container of *g* is the container of the [Composition-](#page-65-0)[SwComponentType](#page-65-0) that also contains the [SwComponentPrototype](#page-73-0) at the other end of the link. If none of the links contains the *componentInstance* then its container is a

The type of *g* is given by the following [ApplicationSwComponentType](#page-62-2) *component-*

**Condition** The type for the list of Franca Interfaces implemented by *g* has not yet

Each Franca interface that is implemented by a Franca instance induces ports for the type *componentType* of the component instance defined above. There are two provided ports for the methods and broadcasts respectively of the Franca interface, and one required port for the fire-and-forget methods. Recall that the latter are mapped to

That means: Each Franca interface *F* implemented by a Franca instance *g* generates [PortPrototype](#page-72-0)s described in [\[TR\\_FRANCA\\_00310\]](#page-41-0), [\[TR\\_FRANCA\\_00310\]](#page-41-0), [\[TR\\_FRANCA\\_00310\]](#page-41-0) for the *componentType* of *g* defined in [\[TR\\_FRANCA\\_00300\]](#page-41-1).

<span id="page-41-0"></span>**[TR\_FRANCA\_00310] Franca interface implemented by a Franca instance yields**

providedInterface = *FrancaProvOperations*

42 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**AR Element** [ApplicationSwComponentType](#page-62-2) *componentType*

*componentInstance* with *shortName g*.

*Type*.

newly created [CompositionSwComponentType](#page-65-0).c

**AR Container** *FrancaSwComponentTypes* **Attributes** shortName = "type\_" + *g*

been generated.

data elements that are sent to the component instance.

**AR Element** [PPortPrototype](#page-71-0) *csProvPort*

**AR Container** *componentType*

**Condition** —

c

**AUTOSAR provided client-server ports of** *componentType* d

**Attributes** shortName = "csProvPort\_" + *fInterface*.name,

Descriptions

<span id="page-42-1"></span>**[TR\_FRANCA\_00311] Franca interface implemented by a Franca instance yields**

providedInterface = *FrancaProvDataElements*

<span id="page-42-2"></span>**[TR\_FRANCA\_00312] Franca interface implemented by a Franca instance yields**

requiredInterface = *FrancaReqDataElements*

<span id="page-42-0"></span>**Figure 3.1: Translation of Franca links to AUTOSAR**

[Figure](#page-42-0) [3.1](#page-42-0) indicates the translation of the links contained in a Franca Connector. Essentially, a Franca link generates an AUTOSAR assembly software connector. The direction of the link – AUTOSAR-to-Franca or Franca-to-AUTOSAR – and the type of the AUTOSAR port of the link – client-server-interface or sender-receiver-interface –

43 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**AUTOSAR provided sender-receiver ports of** *componentType* d

**Attributes** shortName = "srProvPort\_" + *fInterface*.name,

**AUTOSAR required sender-receiver ports of** *componentType* d

**Attributes** shortName = "srReqPort\_" + *fInterface*.name,

**AR Element** [PPortPrototype](#page-71-0) *srProvPort*

**Condition** *FrancaProvDataElements* exists.

**AR Element** [RPortPrototype](#page-72-1) *srReqPort*

**AR Container** *componentType*

**AR Container** *componentType*

**Condition** *srInterface* exists.

c

c

Descriptions

determine the context components and the target ports of the assembly's provider and requester. The translation of the four kinds of links (see [Section](#page-17-2) [2.2\)](#page-17-2) is discussed in

Throughout the discussion we use the names for ports, interfaces, and links introduced in [Figure](#page-42-0) [3.1.](#page-42-0) We first consider the case in which each Franca instance can be placed into the same container ([CompositionSwComponentType](#page-65-0)) as the AUTOSAR component prototype it is linked to. This holds if all links that contain the Franca instance have AUTOSAR component prototypes on the other side that are contained in one and same container. This is then also the container of the [AssemblySwConnector](#page-63-1)s that

are generated for the links. The more general case is discussed in [Section](#page-46-0) [3.5.6.](#page-46-0)

is translated to an [AssemblySwConnector](#page-63-1) *assemblyConnector* with the [PPort-](#page-71-1)[InCompositionInstanceRef](#page-71-1) *assemblyProvider* and [RPortInCompositionIn-](#page-72-2)

**provided context component** the *componentInstance g* that is generated by the

**provided target port** the port *csProvPort\_F1* that is generated by the translation of

The [ClientServerInterface](#page-64-0) *reqCS* that types *reqPort\_CS* is updated as follows. For each [ClientServerOperation](#page-64-1) *op* in the interface *prov\_operations\_F1* that types *csProvPort\_F1* a copy of *op* is added to *reqCS*. That means that *reqCS* con-

An implementation of the transformation must ensure that the names of the client server operations in the updated interface *reqCS* are unique. If *reqCS* already contained an operation with the same name as an operation *op* carried over from *prov\_operations\_F1* then a new name – for instance the full qualified name of *op* – has to be generated for the copy. In addition to that a [ClientServerInterfaceMapping](#page-64-2) that relates the two names has to be added and referenced by the *assemblyConnector*.

44 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-43-0"></span>**3.5.1 AUTOSAR-to-Franca Client Server Link**

**autosar\_port** *a : reqPort\_CS* → **franca\_instance** *g : F1*

translation of the Franca component instance *g*.

**requested target port** the [RPortPrototype](#page-72-1) *reqPort\_CS*.

<span id="page-43-1"></span>**3.5.2 AUTOSAR-to-Franca Sender Receiver Link**

An AUTOSAR-to-Franca sender receiver link

**requested context component** the [SwComponentPrototype](#page-73-0) *a*.

tains representations of all methods and getter/setter operations of *F1*.

[stanceRef](#page-72-2) *assemblyRequester* defined as follows.

An AUTOSAR-to-Franca client server link

the Franca Interface *F1*

the following.

Descriptions

**autosar\_port** *a : provPort\_SRPush* → **franca\_instance** *g*

**provided context component** the [SwComponentPrototype](#page-73-0) *a*.

**provided target port** the [PPortPrototype](#page-71-0) *provPort\_SRPush*.

copy that is unique within the name space of *componentType*.

translation of the Franca component instance *g*.

[stanceRef](#page-72-2) *assemblyRequester* defined as follows.

An AUTOSAR-to-Franca sender receiver link

[stanceRef](#page-72-2) *assemblyRequester* defined as follows.

**autosar\_port** *a : provPort\_SRPull* → **franca\_instance** *g : F2*

**provided context component** the [SwComponentPrototype](#page-73-0) *a*.

**provided target port** the [PPortPrototype](#page-71-0) *provPort\_SRPull*.

translation of the Franca component instance *g*.

**requested target port** the [RPortPrototype](#page-72-1) *srReqPort\_F2*.

*provPort\_SRPush*.

*provSRPull*.

is translated to an [AssemblySwConnector](#page-63-1) *assemblyConnector* with the [PPort-](#page-71-1)[InCompositionInstanceRef](#page-71-1) *assemblyProvider* and [RPortInCompositionIn-](#page-72-2)

**requested context component** the *componentInstance g* that is generated by the

**requested target port** a copy of *provPort\_SRPush* that is attached to the [Appli-](#page-62-2)

The type of the new [RPortPrototype](#page-72-1) is the interface *provSRPush* that also types

<span id="page-44-0"></span>**3.5.3 AUTOSAR-to-Franca Sender Receiver Link for Fire-And-Forget-Methods**

is translated to an [AssemblySwConnector](#page-63-1) *assemblyConnector* with the [PPort-](#page-71-1)[InCompositionInstanceRef](#page-71-1) *assemblyProvider* and [RPortInCompositionIn-](#page-72-2)

**requested context component** the *componentInstance g* that is generated by the

The [SenderReceiverInterface](#page-73-2) *provSRPull* that types *provPort\_SRPull* is updated as follows. For each [VariableDataPrototype](#page-74-0) *m* in the interface *req\_dataElements\_F2* that types *srReqPort\_F2* a copy of *m* is added to *provSRPull*. That means that *provSRPull* contains representations of all fire-and-forget methods of *F2*. If the interface *provSRPull* already contained a data element with the same name as *m* a new name has to be generated that is unique within the name space of

45 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

[cationSwComponentType](#page-62-2) *componentType* generated by the translation of the Franca component instance *g*. If the *componentType* already contains a port with the same name as *provPort\_SRPush* a new name has to be generated for the

Descriptions

<span id="page-45-0"></span>**3.5.4 Franca-to-AUTOSAR Client Server Link**

**franca\_instance** *g* → **autosar\_port** *a : provPort\_CS*

[stanceRef](#page-72-2) *assemblyRequester* defined as follows.

**provided context component** the [SwComponentPrototype](#page-73-0) *a*.

**provided target port** the [PPortPrototype](#page-71-0) *provPort\_CS*.

translation of the Franca component instance *g*.

is translated to an [AssemblySwConnector](#page-63-1) *assemblyConnector* with the [PPort-](#page-71-1)[InCompositionInstanceRef](#page-71-1) *assemblyProvider* and [RPortInCompositionIn-](#page-72-2)

**requested context component** the *componentInstance* that is generated by the

**requested target port** a copy of *provPort\_CS* is attached to the [Application-](#page-62-2)

The type of the new [RPortPrototype](#page-72-1) is the interface *provCS* that also types *prov-*

is translated to an [AssemblySwConnector](#page-63-1) *assemblyConnector* with the [PPort-](#page-71-1)[InCompositionInstanceRef](#page-71-1) *assemblyProvider* and [RPortInCompositionIn-](#page-72-2)

**provided context component** the *componentInstance g* that is generated by the

**provided target port** the *srProvPort\_F1* that is generated by the translation of the

The [SenderReceiverInterface](#page-73-2) *reqSR* that types *reqPort\_SR* is updated as follows. For each [VariableDataPrototype](#page-74-0) *b* in the interface *prov\_dataElements\_F1*

46 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

[SwComponentType](#page-62-2) *componentType* generated by the translation of the Franca component instance *g*. If *componentType* already contains a port with the same name as *provPort\_CS* a new name has to be generated that is unique within the

A Franca-to-AUTOSAR Client Server Link

name space of *componentType*.

A Franca-to-AUTOSAR Attribute Link

Franca Interface *F1*

<span id="page-45-1"></span>**3.5.5 Franca-to-AUTOSAR Sender Receiver Link**

[stanceRef](#page-72-2) *assemblyRequester* defined as follows.

**franca\_instance** *g : F1* → **autosar\_port** *a : reqPort\_SR*

translation of the Franca component instance *g*.

**requested target port** the [RPortPrototype](#page-72-1) *reqPort\_SR*.

**requested context component** the [SwComponentPrototype](#page-73-0) *a*.

*Port\_CS*.

Descriptions

that types *srProvPort\_F1* a copy of *b* is added to *reqSR*. That means that *reqSR* contains representations of all attribute change notifications and broadcasts of *F1*. If *reqSR* already contains a data element with the same name as *b* two cases have to be

1. If *b* is already contained in *reqSR* due to the translation of another link with the same Franca side **franca\_instance** *g : F1* as the currently considered link then

2. Otherwise the copy is added an a new name is generated that is unique within

The precondition for the definitions above has been that the Franca instance and the AUTOSAR component prototype of a link are contained in the same container ([Com](#page-65-0)[positionSwComponentType](#page-65-0)). As soon as there are two links connecting a Franca instance to two AUTOSAR component prototypes that are contained in different composition types this precondition no longer holds. In this case instead of a single assembly connector a chain of delegation and assembly connectors has to be generated. Let *C0* be the least composition type that contains – via a chain of containment and type relations – the Franca instance *f* and the AUTOSAR component prototype *a*. [Figure](#page-47-0) [3.2](#page-47-0) shows a prototypical constellation. [CompositionSwComponentType](#page-65-0) *C2* contains the AUTOSAR [SwComponentPrototype](#page-73-0) *a*; [CompositionSwComponent-](#page-65-0)[Type](#page-65-0) *C1* contains a [SwComponentPrototype](#page-73-0) *c2* whose type is *C2*, and *C0* contains a [SwComponentPrototype](#page-73-0) *c1* whose type is *C1*. An analogous hierarchy whose for the containment of the Franca instance *f* is shown on the right side of the figure. In order to connect *a* and *f* the [DelegationSwConnector](#page-69-1)s *del2\_p* and *del1\_p* have to added to the component types *C2* and *C1* respectively. In this step also new [Port-](#page-72-0)[Prototype](#page-72-0)s have to be added to *C2* and *C1* as *proxies* of the start port *p* that shall be connected. In this step name clashes have to be avoided concerning both the new delegations and the new ports. Analogous delegations and ports have to be generated on the other side. Finally within *C0* the [AssemblySwConnector](#page-63-1) *assembly* can be

47 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

distinguished.

generated.

no new copy is generated.

the name space of *reqSR*.

<span id="page-46-0"></span>**3.5.6 Connecting Instances in Disjoint Containers**

Descriptions

<span id="page-47-0"></span>**Figure 3.2: Connection of component prototypes in different composition component**

48 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**types.**

Descriptions

<span id="page-48-0"></span>**4 AUTOSAR-to-Franca Translation**

filter than a translation.

<span id="page-48-1"></span>**4.1 Data Types**

The AUTOSAR-to-Franca translation collects the data types and port interfaces from an AUTOSAR xml-file and brings them into the Franca IDL format. It is thus rather a

Franca does not distinguish application and implementation data types. Since all data type attributes that are relevant for a Franca model are covered by the AUTOSAR application data type attributes, in the first line application data types are considered. Whenever an AUTOSAR implementation data type is related to an application data type via a data type map the latter is considered as the representative of the implementation data type. That means that only the application data type is translated to Franca IDL. The implementation data type must be semantically compatible with the application

If an implementation data type is not related to any application data type, however, it will be translated. This will always be the case for union types and type definitions that are not available at the AUTOSAR application type level. Since it might happen that the AUTOSAR input does not contain data type maps the translation must be defined

The translation selects the data types from the AUTOSAR input that have a representation in Franca IDL. AUTOSAR data types that do not fit into any of the patterns that

**[TR\_FRANCA\_00380] Mapping from AUTOSAR data types to Franca data types** dThe translation of AUTOSAR data types to Franca data types induces a mapping

An AUTOSAR implementation data type is a platform type if its short name coincides with the short name of one of the AUTOSAR platform types defined in [\[7\]](#page-5-6) and its base

49 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*FType* that is defined as follows. Let *arDataType* be an AUTOSAR data type.

data type and therefore yields no further information for the translation.

for all kinds of both implementation and application data types.

if *arDataType* is translated to the Franca data type *fDataType*;

if *arDataType* cannot be translated to a Franca data type.c

are defined below are not translated.

FType(arDataType) = fDataType

FType(arDataType) is undefined

<span id="page-48-2"></span>**4.1.1 Platform Types**

Descriptions

type has no native declaration. The name correspondence of Franca primitive types and AUTOSAR platform types has been defined in [\[TR\\_FRANCA\\_00426\]](#page-27-2). Read from right to left this yields the mapping of AUTOSAR implementation types to Franca prim-

**[TR\_FRANCA\_00390] Implementation platform type is mapped to primitive type** dIf an AUTOSAR implementation type *implDataType* is a platform type it is mapped to the Franca primitive type defined by the name correspondence according to the table

The corresponding mapping of application data types is also induced by the names. In this case the data properties defined in **TR\_FRANCA\_0100** are used to detect the

**[TR\_FRANCA\_00395] Application data type with appropriate propterties is mapped to primitive type** dAn AUTOSAR application type *applDataType* is mapped to the Franca primitive type *fPrimitiveType* if the category and properties of *applDataType* coincide with the ones stated in **TR\_FRANCA\_0100** and the short name of *appl-DataType* corresponds to the name of *fPrimitiveType* via the relation defined in table

**[TR\_FRANCA\_00400] Application array data type is mapped to Franca array type** dAn [ApplicationArrayDataType](#page-60-2) *appArrayType* is mapped to the FArrayType

If *FType*(*arArrayDataType.element.type*) is not defined then *appArrayType* is not trans-

**[TR\_FRANCA\_00410] Application value data type is mapped to Franca enumeration type** dAn ApplicationPrimitiveDataType *applicationPrimitiveType* of category VALUE is translated to the FEnumerationType *fEnumerationType* with *fEnumerationType*.name = *applicationPrimitiveType*.shortName if the algorithm for the detection of enumeration types defined in [\[3\]](#page-5-2) can be applied. The latter also yields the

50 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

application data types that correspond to Franca primitive types.

itive types.

described in [\[TR\\_FRANCA\\_00426\]](#page-27-2).c

described by [\[TR\\_FRANCA\\_00426\]](#page-27-2).c

<span id="page-49-0"></span>**4.1.2 User-defined Types**

*fArrayType* defined by

lated.c

<span id="page-49-1"></span>**4.1.2.1 Application Data Types**

FEnumerators of *fEnumerationType*.c

• *fArrayType*.name = *appArrayType*.shortName

• *fArrayType*.elementType = *FType*(*arArrayType.element.type*)

Descriptions

**[TR\_FRANCA\_00420] Application record data type is mapped to Franca struct type** dAn ApplicationRecordDataType *appRecordType* is mapped to the FStructType *fStructType* with *fStructType*.name = *appStructType*.shortName and for each ApplicationRecordElement *recordElement* in *arRecordType*.elements an

If *FType*(*recordElement.type*) is not defined then *appRecordType* is not translated.c

<span id="page-50-1"></span>**[TR\_FRANCA\_00405] Array** dAn ImplementationDataType *implDataType* of cat-

• *fArrayType*.elementType = *FType*(*swDataDefProps*.implementationDataType)

where *swDataDefProps* is the SwDataDefProps of the (unique) sub-element of *impl-*

If *FType*(*swDataDefProp*.implementationDataType) is not defined then *implArrayType*

**[TR\_FRANCA\_00415] Value** dAn ImplementationDataType *implDataType* of category VALUE is mapped to the FEnumerationType *fEnumerationType* with *fEnumerationType*.name = *implDataType*.shortName if the algorithm for the detection of enumeration types defined in [\[3\]](#page-5-2) can be applied. The latter also yields the FEnumerators

<span id="page-50-2"></span>**[TR\_FRANCA\_00424] Struct representing an array** dLet *implDataType* be an ImplementationDataType of category STRUCTURE that matches the pattern defined in [\[TR\\_FRANCA\\_00206\]](#page-33-0). That means that *implDataType* contains exactly two *subEle-*

• *size* which is an [ImplementationDataTypeElement](#page-70-0) of category TYPE\_REFERENCE that references the [ImplementationDataType](#page-69-0) *uint8*,

• *array* which is an [ImplementationDataTypeElement](#page-70-0) of category ARRAY.

*implDataType* is mapped to the FArrayType that is obtained by the application of rule

51 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

[\[TR\\_FRANCA\\_00405\]](#page-50-1) to the [ImplementationDataTypeElement](#page-70-0) *array*.c

egory ARRAY is mapped to the FArrayType *fArrayType* defined by

• *fArrayType*.name = *implArrayType*.shortName

FField *fField* with

*DataType*.

*ments*

and

is not translated.c

of *fEnumerationType*.c

• *fField*.name = *recordElement*.shortName

• *fField*.type = *FType*(*recordElement.type*)

<span id="page-50-0"></span>**4.1.2.2 Implementation Data Types**

Descriptions

**[TR\_FRANCA\_00425] Struct** dAn ImplementationDataType *implDataType* of category STRUCTURE that does not match the pattern defined in [\[TR\\_FRANCA\\_00424\]](#page-50-2) is mapped to the FStructType *fStructType* with *fStructType*.name = *impl-DataType*.shortName and for each ImplementationDataTypeElement *element* in

• *fField*.type = *FType*(*element*.swDataDefProps.implementationDataType)

If *FType*(*element*.swDataDefProps.implementationDataType) is not defined then *impl-*

**[TR\_FRANCA\_00435] Union** dAn ImplementationDataType *implDataType* of category UNION is mapped to the FStructType *fStructType* with *fStructType*.name = *implDataType*.shortName and for each ImplementationDataTypeElement *element*

• *fField*.type = *FType*(*element*.swDataDefProps.implementationDataType)

If *FType*(*element*.swDataDefProps.implementationDataType) is not defined then *impl-*

**[TR\_FRANCA\_00445] Type Definition** dAn ImplementationDataType *impl-DataType* of category TYPE\_REFERENCE is mapped to the FTypeDef *fTypeDef* de-

If *FType*(*implDataType*.swDataDefProps.implementationDataType) is not defined then

AUTOSAR port interfaces are mapped to Franca interfaces. In general an AUTOSAR operation is mapped to a Franca method and an AUTOSAR data element is mapped to a Franca broadcast. Only if the AUTOSAR input contains Franca special data Franca attributes will be recovered from the getter methods and fire-and-forget methods will be recovered from data elements. In the first case the corresponding setter methods and notifications will be ignored since they all represent the same Franca attribute that has already been derived from the getter method. In the second case a method is

52 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

• *fTypeDef*.actualType = *FType*(*implDataType*.swDataDefProps.implementationDataType)

*implDataType*.subElements an FField *fField* with

in *implDataType*.subElements an FField *fField* with

• *fTypeDef*.name = *implDataType*.shortName

• *fField*.name = *element*.shortName

• *fField*.name = *element*.shortName

*DataType* is not translated.c

*DataType* is not translated.

*implDataType* is not translated.c

generated instead of a broadcast.

<span id="page-51-0"></span>**4.2 Port Interfaces**

c

fined by

Descriptions

Franca special data is also used to identify AUTOSAR sender receiver interfaces that represents the same Franca interfaces as a client server interface. As defined in [Chapter](#page-22-0) [3](#page-22-0) a Franca interface is translated to three interfaces: a client server interface for the methods, a sender receiver interface for the attribute change notifications and the broadcasts, and a sender receiver interface for the fire-and-forget methods. These

**[TR\_FRANCA\_00500] Port Interface** dA PortInterface *arPortInterface* is mapped

**[TR\_FRANCA\_00510] Client Server Operation** dA ClientServerOperation *csOperation* that is not tagged as Franca getter or setter method is mapped to the

• *fMethod*.inArgs is given by the translation of the *csOperation*.arguments that have

• *fMethod*.outArgs is given by the translation of the *csOperation*.arguments that

An ArgumentDataPrototype *arArgument* of *csOperation*.arguments is mapped to

**[TR\_FRANCA\_00520] Variable Data Prototype** dA VariableDataPrototype *dataElement* that is not tagged as a Franca fire-and-forget methods is mapped to the

If *dataElement* that tagged as a Franca fire-and-forget method it is mapped to the FMethod *fMethod* with *fMethod*.name = *dataElement*.shortName and the following FArguments *fArgument* as inputs. For each [ApplicationRecordElement](#page-62-0) or [Im](#page-70-0)[plementationDataTypeElement](#page-70-0) *recordElement* contained in the type of *dataEle-*

53 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

If *FType*(*arArgument*.type) is not defined *csOperation* is not translated.c

• *fBroadcast*.name = "broadcast\_" + *dataElement*.shortName

• *fBroadcast*.outArgs = (*fArgument*), the singleton list defined by

If *FType*(*dataElement*.type) is not defined *dataElement* is not translated.

AUTOSAR interfaces are accordingly mapped back to one Franca interface.

to an FInterface *fInterface* with the contents defined in the following rules.c

FMethod *fMethod* defined by

the direction IN

have the direction OUT

FBroadcast *fBroadcast* defined by

• *fMethod*.name = *csOperation*.shortName

an FArgument *fArgument* of *fMethod* defined by

• *fArgument*.name = *arArgument*.shortName

• *fArgument*.type = *FType*(*arArgument*.type)

• *fArgument*.name = *dataElement*.shortName

• *fArgument*.type = *FType*(*dataElement*.type)

*ment* as defined in [\[TR\\_FRANCA\\_00031\]](#page-37-2)

Descriptions

• *fArgument*.name = *recordElement*.shortName

• *fArgument*.type = *FType*(*recordElement*.type)

As discussed in [Section](#page-34-0) [3.3.5](#page-34-0) and [Section](#page-40-0) [3.4.5](#page-40-0) inherited elements of Franca Models are annotated using Franca special data. During the Franca-to-AUTOSAR translation inherited elements are resolved and the completed models are translated to AU-TOSAR. In order to receive a Franca Model that resembles the original as close as possible, in particular the inheritance structure has to be recovered. The two special data elements that are used for this purpose are the derived-tag that indicates that a Franca element is derived and the base-reference-tag that points to the base of a Franca element. These two tags are evaluated in the AUTOSAR-to-Franca translation. When an AUTOSAR element has a derived-tag it is ignored. When an AUTOSAR element has a base-reference-tag the referenced element is added as *base*-attribute to the Franca element. This is done for all Franca elements that have a *base*-attribute.

54 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

<span id="page-53-0"></span>**4.3 Franca special data**

c

Descriptions

The following listings show the major parts of the Franca Integration example indicated in [Figure](#page-19-0) [2.1.](#page-19-0) Listing [A.1](#page-54-1) shows the Franca model of the Franca interfaces *F1* and *F2*. The AUTOSAR XML-file that defines the component prototype *a* is shown in listing [A.2.](#page-54-2) Listing [A.3](#page-56-0) shows the Franca Connector that defines the Franca instance*g* that implements the Franca interfaces *F1* and *F2* and its links to the AUTOSAR component

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<APPLICATION-PRIMITIVE-DATA-TYPE UUID=**"d2cf9cc2-9c01-3324-971d-738

**<DATA-TYPE-MAPPING-SET UUID=**"9293a76d-8ea6-3fff-9035-1afc9c97f086"**>**

55 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**<IMPLEMENTATION-DATA-TYPE UUID=**"45007175-9d62-360a-98a2-7054

<span id="page-54-0"></span>**A Examples**

<span id="page-54-1"></span>prototype *a*.

**Example A.1** interface F1 { method m1 {} broadcast b1 {

out{

interface F2 {

<span id="page-54-2"></span>**Example A.2**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

} } }

}

UInt8 mb1 UInt8 mb2

method m2 fireAndForget {}

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 autosar\_4-1-1.xsd"**>**

afdfabf20"**>**

be84318d"**>**

**<SHORT-NAME>**autosar**</SHORT-NAME>**

**<SHORT-NAME>**UInt8**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**UInt8Impl**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL/>**

**<SHORT-NAME>**dataTypeMappingSet**</SHORT-NAME>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>** Descriptions

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/autosar/UInt8**</APPLICATION-DATA-TYPE-REF>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE" **>**/autosar/UInt8Impl**</IMPLEMENTATION-DATA-TYPE-REF>**

**<CLIENT-SERVER-INTERFACE UUID=**"3734d142-7bb9-36d8-91b4-09bb0b575d42

**<SENDER-RECEIVER-INTERFACE UUID=**"04b5ab3e-601f-3386-9f7d-63

**<SENDER-RECEIVER-INTERFACE UUID=**"755e8152-0c87-3427-94dd-

**<SENDER-RECEIVER-INTERFACE UUID=**"f9b76c74-bb67-30c1-bff7-2

**<VARIABLE-DATA-PROTOTYPE UUID=**"693ee17a-86f2-34a6-bd36-

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/autosar/

**<CLIENT-SERVER-INTERFACE UUID=**"56dc14c0-6550-30e5-9e62-a7d7e03e9150

**<CLIENT-SERVER-OPERATION UUID=**"e877d6a3-1f83-3dec-b9b1-

**<APPLICATION-SW-COMPONENT-TYPE UUID=**"ded260d5-532f-3250-9227-

56 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**</CLIENT-SERVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE>**

d70148e3da35"**>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</SENDER-RECEIVER-INTERFACE>**

addef11e3ca8"**>**

**</CLIENT-SERVER-INTERFACE>**

**<SHORT-NAME>**A**</SHORT-NAME>**

UInt8**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**provCS**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**op**</SHORT-NAME> </CLIENT-SERVER-OPERATION>**

a6f55e11c8"**>**

da407ab39759"**>**

fe79bef5106"**>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<OPERATIONS>**

**</OPERATIONS>**

ccdc1d0d0a2f"**>**

"**>**

**<SHORT-NAME>**reqCS**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**reqSR**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**provSRPull**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**provSRPush**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**sig**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

"**>**

Descriptions

**<R-PORT-PROTOTYPE UUID=**"5cd37e72-4682-3fda-92fa-95a810de29c7"**>**

**<REQUIRED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/

**<R-PORT-PROTOTYPE UUID=**"6330886b-e7e5-30ef-ada6-32324ce4d5a6"**>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/

**<P-PORT-PROTOTYPE UUID=**"b55ce023-9a76-37a1-a941-80f27a10f72e"**>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/

**<P-PORT-PROTOTYPE UUID=**"0673841e-a393-32d6-ad0b-d6dad901310c"**>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/

**<P-PORT-PROTOTYPE UUID=**"b009abfe-1538-3c83-b2cc-d596b65d8d11"**>**

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/

autosar/reqCS**</REQUIRED-INTERFACE-TREF>**

autosar/reqSR**</REQUIRED-INTERFACE-TREF>**

autosar/provSRPull**</PROVIDED-INTERFACE-TREF>**

autosar/provSRPush**</PROVIDED-INTERFACE-TREF>**

autosar/provCS**</PROVIDED-INTERFACE-TREF>**

**<COMPOSITION-SW-COMPONENT-TYPE UUID=**"acb0061a-b365-32d4-b0e4-9

57 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**<SW-COMPONENT-PROTOTYPE UUID=**"2dcf4e8f-1ca0-3270-b247-9278

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/autosar/A**</**

**<SHORT-NAME>**provPort\_SRPull**</SHORT-NAME>**

**<SHORT-NAME>**provPort\_SRPush**</SHORT-NAME>**

**<SHORT-NAME>**provPort\_CS**</SHORT-NAME>**

**<SHORT-NAME>**reqPort\_CS**</SHORT-NAME>**

**<SHORT-NAME>**reqPort\_SR**</SHORT-NAME>**

**<PORTS>**

**</R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**C**</SHORT-NAME>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

import\_franca "../franca/componentF.fidl"; import\_autosar "../autosar/componentA.arxml"

franca\_instance g implements franca.F1, franca.F2

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**a**</SHORT-NAME>**

f627d8ee"**>**

**</PORTS>**

fea3427044d"**>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

connector FA\_Connection {

**</AUTOSAR>**

<span id="page-56-0"></span>**Example A.3**

instances {

}

Descriptions

AF\_CS autosar\_port autosar.C : a : autosar.A.reqPort\_CS ->

AF\_SRPull autosar\_port autosar.C : a : autosar.A.provPort\_SRPull ->

AF\_SRPush autosar\_port autosar.C : a : autosar.A.provPort\_SRPush ->

FA\_SR franca\_instance g : F1 -> autosar\_port autosar.C : a : autosar.A.

FA\_CS franca\_instance g -> autosar\_port autosar.C : a : autosar.A.

The result of the translation of the Franca Connector [\(A.3\)](#page-56-0) is indicated in listing [A.4.](#page-57-0) Only the composition software component type *C* is shown that contains the two component prototypes *a* and *g*, and the five assembly connectors *AF\_CS*, *AF\_SRPull*,

**<COMPOSITION-SW-COMPONENT-TYPE UUID=**"acb0061a-b365-32d4-b0e4-9fea3427044d"**>**

**<SW-COMPONENT-PROTOTYPE UUID=**"2dcf4e8f-1ca0-3270-b247-9278f627d8ee"**>**

**<SW-COMPONENT-PROTOTYPE UUID=**"269da27d-413f-4969-a931-0fa13019360c"**>**

**<ASSEMBLY-SW-CONNECTOR UUID=**"b33c857a-681f-44c2-a622-2f97d1548e30"**>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/g**</**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/SwComponentTypes/type\_g

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/a**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/autosar/A/reqPort\_CS**</**

**<ASSEMBLY-SW-CONNECTOR UUID=**"6644e6ab-b794-4547-bf01-f6d5b158bb86"**>**

58 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/SwComponentTypes/

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/autosar/A**</TYPE-TREF**

connections {

franca\_instance g : F1

franca\_instance g : F2

franca\_instance g

<span id="page-57-0"></span>*AF\_SRPush*, *FA\_SR*, and *FA\_CS*.

**<SHORT-NAME>**a**</SHORT-NAME>**

**<SHORT-NAME>**g**</SHORT-NAME>**

type\_g**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**AF\_CS**</SHORT-NAME>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**<SHORT-NAME>**AF\_SRPull**</SHORT-NAME>**

**TARGET-R-PORT-REF>**

/csPPort\_F1**</TARGET-P-PORT-REF>**

**</SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**C**</SHORT-NAME>**

reqPort\_SR

provPort\_CS

} }

**Example A.4**

**<COMPONENTS>**

**>**

**</COMPONENTS> <CONNECTORS>**

**<PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**<PROVIDER-IREF>**

Descriptions

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/a**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/g**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SwComponentTypes/type\_g

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/a**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/g**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SwComponentTypes/type\_g

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/g**</**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/SwComponentTypes/type\_g

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/a**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/autosar/A/reqPort\_SR**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/a**</**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/autosar/A/provPort\_CS**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/autosar/C/g**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SwComponentTypes/type\_g

59 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**<ASSEMBLY-SW-CONNECTOR UUID=**"8d417245-bd8d-4dde-bfd8-ae01370ce907"**>**

**<ASSEMBLY-SW-CONNECTOR UUID=**"ce3b9a48-65ec-43bd-af47-61c27615e42c"**>**

**<ASSEMBLY-SW-CONNECTOR UUID=**"cca795d9-1e42-4842-b65b-15805f37d04f"**>**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/autosar/A/

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/autosar/A/

provPort\_SRPull**</TARGET-P-PORT-REF>**

/srRPort\_F2**</TARGET-R-PORT-REF>**

provPort\_SRPush**</TARGET-P-PORT-REF>**

/provPort\_SRPush**</TARGET-R-PORT-REF>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**<SHORT-NAME>**AF\_SRPush**</SHORT-NAME>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**<SHORT-NAME>**FA\_SR**</SHORT-NAME>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**TARGET-R-PORT-REF>**

**<SHORT-NAME>**FA\_CS**</SHORT-NAME>**

**TARGET-P-PORT-REF>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

/provPort\_CS**</TARGET-R-PORT-REF>**

/srPPort\_F1**</TARGET-P-PORT-REF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**<PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**<PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**<PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF>**

Descriptions

60 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**</ASSEMBLY-SW-CONNECTOR>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**</CONNECTORS>**

Descriptions

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

<span id="page-60-0"></span>**B Mentioned Class Tables**

*Class* **ARPackage**

*Referrable*

*Class* **ApplicationArrayDataType**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

dynamicArray SizeProfile

*Aggregated by* [ARPackage](#page-60-1)[.arPackage,](#page-60-3) AUTOSAR.arPackage *Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

<span id="page-60-4"></span>element PackageableElement \* aggr Elements that are part of this package

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-60-3"></span>arPackage [ARPackage](#page-60-1) \* aggr This represents a sub package within an ARPackage,

<span id="page-60-1"></span>ARPackages are open sets. This means that in a file based description system multiple files can be used

**Tags:**

**Tags:**

**Tags:**

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *Multilanguage*

String 0..1 attr Specifies the profile which the array will follow if it is a

5

61 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

variable size array.

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-60-2"></span>**Table B.1: ARPackage**

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-61-0)*, *AtpBlueprint*, *Atp*

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

Descriptions

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

0..1 aggr This association implements the concept of an array

an interpolation routine.

4

<span id="page-61-0"></span>**Table B.2: ApplicationArrayDataType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-61-1"></span>**Table B.3: ApplicationDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-61-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-61-2"></span>**Table B.4: ApplicationPrimitiveDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-61-0)*, *AtpBlueprint*, *Atp*

5

62 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, [ApplicationPrimitiveDataType](#page-61-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mult. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Class* **ApplicationArrayDataType**

Element

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*Referrable*

*Class* **ApplicationRecordDataType**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

element ApplicationArray

Descriptions

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

atp.Splitkey=element.shortName, element.variation

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

<span id="page-62-0"></span>**Table B.5: ApplicationRecordDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

**Table B.6: ApplicationRecordElement**

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-63-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-62-1"></span>**Table B.7: ApplicationSwComponentType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

5

63 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by* [ApplicationRecordDataType](#page-61-2)[.element,](#page-62-3) *AtpClassifier*.atpFeature

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

\* aggr Specifies an element of a record.

Point.shortLabel

therefore be ignored.

<span id="page-62-2"></span>receiving end.

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-73-1)*

Type.

**Tags:**

*Class* **ApplicationRecordDataType**

[Element](#page-62-0)

*Class* **ApplicationRecordElement**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-73-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Class* **ArgumentDataPrototype**

[ApplicationRecord](#page-62-0)

<span id="page-62-3"></span>element (ordered) Descriptions

0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

**InstanceRef implemented by:** [PPortInComposition](#page-71-1)

**InstanceRef implemented by:** [RPortInComposition](#page-72-2)

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

prototype.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

[InstanceRef](#page-71-1)

[InstanceRef](#page-72-2)

4

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

<span id="page-63-1"></span>**Table B.8: ArgumentDataPrototype**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

<span id="page-63-0"></span>**Table B.9: AssemblySwConnector**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

5

64 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-73-1) Subclasses* [ApplicationSwComponentType,](#page-62-2) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

*Class* **AssemblySwConnector**

<span id="page-63-2"></span>provider AbstractProvidedPort Prototype

<span id="page-63-3"></span>requester AbstractRequiredPort Prototype

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

serverArgument ImplPolicy

*Referrable*, *Referrable*

ServerArgumentImpl PolicyEnum

*Aggregated by AtpClassifier*.atpFeature, [ClientServerOperation](#page-64-1)[.argument](#page-65-1) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-65-0)[connector](#page-66-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*Referrable*, *SwConnector*

*Class AtomicSwComponentType* (abstract)

Descriptions

4

<span id="page-64-0"></span>**Table B.10: AtomicSwComponentType**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

<span id="page-64-3"></span>operation [ClientServerOperation](#page-64-1) \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table B.11: ClientServerInterface**

*Note* Defines the mapping of ClientServerOperations in context of two different ClientServerInterfaces. *Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *Identifiable*, *MultilanguageReferrable*, *PortInterfaceMapping*,

<span id="page-64-1"></span>**Table B.12: ClientServerInterfaceMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

5

65 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**Tags:**

Point.shortLabel

ComponentType.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=symbolProps.shortName

**Stereotypes:** atpSplitable; atpVariation

\* aggr Map two different ApplicationErrors defined in the context of two different ClientServerInterfaces.

\* aggr Mapping of two ClientServerOperations in two different

**Tags:** atp.Splitkey=operationMapping

ClientServerInterfaces **Stereotypes:** atpSplitable

atp.Splitkey=operation.shortName, operation.variation

<span id="page-64-2"></span>vh.latestBindingTime=blueprintDerivationTime

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Class AtomicSwComponentType* (abstract)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

*Class* **ClientServerInterface**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Class* **ClientServerInterfaceMapping**

*Referrable*

ErrorMapping

Mapping

ClientServerOperation

errorMapping ClientServerApplication

*Class* **ClientServerOperation**

*Referrable*

operation Mapping

*Aggregated by* PortInterfaceMappingSet.portInterfaceMapping *Attribute Type Mult. Kind Note* Descriptions

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

4

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

<span id="page-65-0"></span>operation.

SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-73-0)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, [ClientServerInterface.](#page-64-0)[operation,](#page-64-3) Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

[ArgumentDataPrototype](#page-62-1) \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table B.13: ClientServerOperation**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-73-0)s (that in turn are typed by

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

66 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-73-1)*

*Class* **ClientServerOperation**

*Class* **CompositionSwComponentType**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

<span id="page-65-1"></span>argument (ordered)

*Attribute Type Mult. Kind Note*

Descriptions

[SwComponentPrototype](#page-73-0) is subject to variability with the purpose to support the conditional existence of a [SwComponentPrototype](#page-73-0). Please be aware: if the conditional existence of [SwComponentPrototype](#page-73-0)s is

[SwComponentPrototype](#page-73-0)s are still contained in the ECUs build but the instances are inactive in that they are

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the [CompositionSwComponentType](#page-65-0) could be to deliver an empty [CompositionSwComponentType](#page-65-0) to e.g. a

atp.Splitkey=component.shortName, component.variation

connection among [PortPrototype](#page-72-0)s. They can have

[CompositionSwComponentType](#page-65-0). Details are refined

atp.Splitkey=connector.shortName, connector.variation

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with [AssemblySwConnector](#page-63-1)s between [ApplicationSwComponentType](#page-62-2)s and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* aggr The instantiated components that are part of this composition. The aggregation of

resolved post-build, the deselected

extract during the ECU integration.

supplier for filling the internal structure. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

many roles in the context of a

not scheduled by the RTE.

**Tags:**

<span id="page-66-0"></span>connector SwConnector \* aggr SwConnectors have the principal ability to establish a

Point.shortLabel

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

**Tags:**

5

67 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

4

*Class* **CompositionSwComponentType**

<span id="page-66-1"></span>[Prototype](#page-73-0)

component [SwComponent](#page-73-0)

constantValue Mapping

ConstantSpecification MappingSet

Descriptions

for the used [ApplicationDataType](#page-61-0)s in

the RTE generator is not concerned about the [CompositionSwComponentType](#page-65-0)s.

Rationale: if the mapping of [ApplicationDataType](#page-61-0)s on the delegated and inner [PortPrototype](#page-72-0) matches then the mapping to [ImplementationDataType](#page-69-0)s is not

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

PhysicalDimensionMappingSet that is applicable in

Background: when developing subsystems it may happen that [ApplicationDataType](#page-61-0)s are used on the surface of [CompositionSwComponentType](#page-65-0)s. In this case it would be reasonable to be able to also provide the intended mapping to the [ImplementationDataType](#page-69-0)s. However, this mapping shall be informal and not technically binding for the implementors mainly because

4

[DataTypeMappingSet](#page-68-1) \* ref Reference to the [DataTypeMappingSet](#page-68-1) to be applied

PortInterfaces.

impacting compatibility. **Stereotypes:** atpSplitable

the context of the enclosing

**Tags:**

0..1 ref This reference identifies the

<span id="page-67-0"></span>**Table B.14: CompositionSwComponentType**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

5

68 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *Referrable*

Note that this is still independent of the technical implementation in data types. It only specifies the

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

[CompositionSwComponentType](#page-65-0). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-65-0).

*Class* **CompositionSwComponentType**

InstantiationRTEEvent

PhysicalDimension MappingSet

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

Props

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

dataType Mapping

instantiation RTEEventProps

physical Dimension Mapping

Descriptions

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-68-0"></span>**Table B.15: CompuMethod**

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-61-0) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-68-1"></span>**Table B.16: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-68-0) \* aggr This is one particular association between an Application

5

69 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-68-2"></span>*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

ImplementationDataType.

AbstractImplementation

*Attribute Type Mult. Kind Note*

*Aggregated by* [DataTypeMappingSet.](#page-68-1)[dataTypeMap](#page-68-2)

DataType

*Class* **DataTypeMappingSet**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

0..1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

*Class* **CompuMethod**

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

Type

compuInternal ToPhys

compuPhysTo Internal

Descriptions

DeclarationGroup and its AbstractImplementationData

**InstanceRef implemented by:** PortInCompositionType

4

<span id="page-69-1"></span>**Table B.17: DataTypeMappingSet**

*Note* A delegation connector delegates one inner PortPrototype (a port of a component that is used inside the

<span id="page-69-2"></span>innerPort [PortPrototype](#page-72-0) 0..1 iref The port that belongs to the ComponentPrototype in the

outerPort [PortPrototype](#page-72-0) 0..1 ref The port that is located on the outside of the Composition

<span id="page-69-0"></span>**Table B.18: DelegationSwConnector**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

70 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

composition) to a outer PortPrototype of compatible type that belongs directly to the composition (a port

composition

InstanceRef

Type

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

**Tags:** xml.typeElement=true

*Class* **DataTypeMappingSet**

*Class* **DelegationSwConnector**

*Class* **ImplementationDataType**

C-code.

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

dynamicArray SizeProfile

isStructWith Optional Element

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-65-0)[connector](#page-66-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

that is owned by the composition).

*Attribute Type Mult. Kind Note*

*Referrable*, *SwConnector*

modeRequest TypeMap

Descriptions

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

of an array. It shall only be used if the enclosing ImplementationDataType constitutes an array.

**Tags:** vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table B.19: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

• It can represent the elements of an array, defining the element type and array size

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

*Aggregated by AtpClassifier*.atpFeature, [ImplementationDataType.](#page-69-0)[subElement,](#page-70-1) [ImplementationDataTypeElement.](#page-70-0)[sub](#page-71-2)

arrayImplPolicy ArrayImplPolicyEnum 0..1 attr This attribute controls the implementation of the payload

arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

5

71 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

array element.

variable size array.

array size.

**Stereotypes:** atpVariation

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

*Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

type.

**Tags:**

DataType.

<span id="page-70-0"></span>definitions.

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

<span id="page-70-1"></span>[ImplementationData](#page-70-0) [TypeElement](#page-70-0)

*Class* **ImplementationDataTypeElement**

[Element](#page-71-2)

ArraySizeHandling

ArraySizeSemantics

Enum

Enum

arraySize Handling

arraySize Semantics where it is aggregated.

subElement (ordered)

Descriptions

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

therefore be ignored.

**Tags:**

SwDataDefProps 0..1 aggr The properties of this ImplementationDataTypeElement.

<span id="page-71-1"></span>0..1 ref **Tags:** xml.sequenceOffset=20

0..1 ref **Tags:** xml.sequenceOffset=30

**Stereotypes:** isOfType

**Table B.20: ImplementationDataTypeElement**

*Aggregated by* [AssemblySwConnector.](#page-63-1)[provider,](#page-63-2) [DelegationSwConnector](#page-69-1)[.innerPort,](#page-69-2) *TDEventVfbPort*.portPrototype

<span id="page-71-0"></span>**Table B.21: PPortInCompositionInstanceRef**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

**Table B.22: PPortPrototype**

72 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

*Base ARObject*, *AtpInstanceRef*, *PortInCompositionTypeInstanceRef*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-72-0)*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-73-1)*[.port](#page-74-1) *Attribute Type Mult. Kind Note*

validity at the receiving end.

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

> DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

*Class* **ImplementationDataTypeElement**

<span id="page-71-2"></span>[ImplementationData](#page-70-0) [TypeElement](#page-70-0)

*Class* **PPortInCompositionInstanceRef**

[SwComponent](#page-73-0) [Prototype](#page-73-0)

targetPPort AbstractProvidedPort Prototype

*Class* **PPortPrototype**

subElement (ordered)

swDataDef Props

*Note*

context Component

provided Interface Descriptions

<span id="page-72-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

0..1 ref **Tags:** xml.sequenceOffset=20

0..1 ref **Tags:** xml.sequenceOffset=30

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

*Base ARObject*, *AtpInstanceRef*, *PortInCompositionTypeInstanceRef*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-72-0)*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-73-1)*[.port](#page-74-1) *Attribute Type Mult. Kind Note*

<span id="page-72-2"></span>**Table B.23: PortPrototype**

*Aggregated by* [AssemblySwConnector.](#page-63-1)[requester,](#page-63-3) [DelegationSwConnector](#page-69-1)[.innerPort,](#page-69-2) SecurityEventReportToSecurity EventDefinitionMapping.reportedSecurityEvent, *TDEventVfbPort*.portPrototype

<span id="page-72-1"></span>**Table B.24: RPortInCompositionInstanceRef**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

5

73 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

*Note*

context Component existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class* **RPortInCompositionInstanceRef**

[SwComponent](#page-73-0) [Prototype](#page-73-0)

targetRPort AbstractRequiredPort Prototype

*Class* **RPortPrototype**

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-73-1)*[.port](#page-74-1) *Attribute Type Mult. Kind Note* Descriptions

RPortPrototype may be left unconnected and that this

associated with dataElements of the enclosing Sender

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

4

PortInterface 0..1 tref The interface that this port requires.

<span id="page-73-2"></span>**Table B.25: RPortPrototype**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-74-0) \* aggr The data elements of this SenderReceiverInterface.

Boolean 0..1 attr If set to true, this attribute indicates that the enclosing

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

**Stereotypes:** isOfType

<span id="page-73-3"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-73-0"></span>**Table B.26: SenderReceiverInterface**

<span id="page-73-1"></span>**Table B.27: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses [AtomicSwComponentType](#page-63-0)*, [CompositionSwComponentType,](#page-65-0) ParameterSwComponentType

5

74 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

*Class* **RPortPrototype**

*Class* **SenderReceiverInterface**

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-60-1)[.element](#page-60-4)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-65-0)[component](#page-66-1)

type [SwComponentType](#page-73-1) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

mayBe Unconnected

required Interface

invalidation Policy

Set

metaDataItem

Descriptions

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

4

<span id="page-74-1"></span>port [PortPrototype](#page-72-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-74-0"></span>**Table B.28: SwComponentType**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.29: VariableDataPrototype**

75 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-73-2)[.dataElement,](#page-73-3) ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

Point.shortLabel

ComponentType.

*Class SwComponentType* (abstract)

SwComponentMapping

Constraints

*Class* **VariableDataPrototype**

*Referrable*, *Referrable*

RunnableVariable

*Attribute Type Mult. Kind Note*

SwComponent Documentation

consistency Needs

swcMapping Constraint

swComponent Documentation Descriptions

<span id="page-75-0"></span>**C Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

<span id="page-75-2"></span>**C.1.1 Added Specification Items in R23-11**

<span id="page-75-3"></span>**C.1.2 Changed Specification Items in R23-11**

<span id="page-75-4"></span>**C.1.3 Deleted Specification Items in R23-11**

<span id="page-75-5"></span>**C.1.4 Added Constraints in R23-11**

<span id="page-75-6"></span>**C.1.5 Changed Constraints in R23-11**

<span id="page-75-7"></span>**C.1.6 Deleted Constraints in R23-11**

[TR\_FRANCA\_CONSTR\_00010] [TR\_FRANCA\_CONSTR\_00020]

76 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

none

none

none

[TR\_FRANCA\_00010]

[FRANCA\\_01014\]](#page-24-1) [\[TR\\_FRANCA\\_01015\]](#page-24-2) [\[TR\\_FRANCA\\_01016\]](#page-24-3)

<span id="page-75-1"></span>**C.1 Traceable item history of this document according to AU-**

[\[TR\\_FRANCA\\_00001\]](#page-21-3) [\[TR\\_FRANCA\\_00002\]](#page-21-4) [\[TR\\_FRANCA\\_00021\]](#page-36-1) [\[TR\\_FRANCA\\_-](#page-36-2) [00022\]](#page-36-2) [\[TR\\_FRANCA\\_00051\]](#page-39-2) [\[TR\\_FRANCA\\_00052\]](#page-39-3) [\[TR\\_FRANCA\\_00091\]](#page-26-1) [\[TR\\_-](#page-27-1) [FRANCA\\_00092\]](#page-27-1) [\[TR\\_FRANCA\\_00311\]](#page-42-1) [\[TR\\_FRANCA\\_00312\]](#page-42-2) [\[TR\\_FRANCA\\_-](#page-23-1) [01010\]](#page-23-1) [\[TR\\_FRANCA\\_01011\]](#page-23-2) [\[TR\\_FRANCA\\_01012\]](#page-23-3) [\[TR\\_FRANCA\\_01013\]](#page-23-4) [\[TR\\_-](#page-24-1)

Descriptions

<span id="page-76-0"></span>**C.2 Traceable item history of this document according to AU-**

77 of 77 Document ID 663: AUTOSAR\_CP\_TR\_FrancaIntegration

**TOSAR Release R24-11**

none

none

none

none

none

none

<span id="page-76-1"></span>**C.2.1 Added Specification Items in R24-11**

<span id="page-76-2"></span>**C.2.2 Changed Specification Items in R24-11**

<span id="page-76-3"></span>**C.2.3 Deleted Specification Items in R24-11**

<span id="page-76-4"></span>**C.2.4 Added Constraints in R24-11**

<span id="page-76-5"></span>**C.2.5 Changed Constraints in R24-11**

<span id="page-76-6"></span>**C.2.6 Deleted Constraints in R24-11**

Descriptions