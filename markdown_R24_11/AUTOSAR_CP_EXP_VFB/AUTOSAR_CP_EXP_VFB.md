<span id="page-0-0"></span>**Document Title** Virtual Functional Bus

**Document Change History**

• References to the document "List of

(AUTOSAR\_CP\_TR\_BSWModuleList) changed to "General Specification of

(AUTOSAR\_CP\_SWS\_BSWGeneral)

• Fixed specification items with colliding

• Replaced "Figure [2.1"](#page-11-0) in the document

• Changed the caption of "Figure [2.2"](#page-12-0) to "Concept of the virtual functional bus"

• Rephrased references to the obsolete step called "Configure System"

• Editorial changes mostly related to spacing, subtitles and phrasing

Basic Software Modules"

Basic Software Modules"

with the "Figure 2.9" from

TR\_Methodology

• No content changes

• Added docproperty

ConfidentialityInformation

• Fixed topmost table on frontpage (removed additional column)

ID-s

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**Document Identification No** 56

4

• No content changes

published

page header

• Changed Document Status from Final to

• Add product abbreviations e.g. CP in

• Removed references to EcuMfixed

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications /

to the ChangeDocumentation

• Introduction of PRPortPrototype

communication

graphical notation

Administration • Introduction of Features and Profiles

interface support)

block

• Improvement of the consistency to the RTE specification for client-server

• Introduction of requirements for the

• Support of TEXTTABLE conversion

• Enhanced graphical notation (NV data

• Introduction of a mixed conversion block

• Clarification of the use of AUTOSAR services within compositions

• Reference to Application Interfaces

editorial changes; For details pleaserefer

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

2 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

4

• Improved description of port

• Improved consistency to other AUTOSAR specifications

images

extension

calibrations)

document

• Fixed outdated graphical notation in

• Reformulated description of timing

NVM, access to parameters and

• Synchronization with the current

and SwComponentTypes)

• Legal disclaimer revised

• Legal disclaimer revised

• Timing extension moved to the

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR Meta-Model (new interfaces

• Introduction of new concepts (Variant Handling, Integrity and scaling at port, Mode Management, Triggers, Access to

compatibility and data conversion scaling

Administration

Administration

Administration

Administration • Initial release

3 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction to this document](#page-7-0) 8

[2 The Virtual Functional Bus](#page-10-0) 11

[3 Overall mechanisms and concepts](#page-14-0) 15

[3.1 Components](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.2 Port-Interfaces](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.3 Ports](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.1 Port Types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.2 Port Compatibility](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [3.3.3 Data Type Policies](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56 [3.4 Connectors](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [3.4.1 Unconnected Ports](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [3.4.1.1 Unconnected PRPorts](#page-57-1) . . . . . . . . . . . . . . . . . 58 [3.4.1.2 Unconnected Sender/Receiver Ports](#page-57-2) . . . . . . . . . 58 [3.4.1.3 Unconnected Client/Server Ports](#page-58-0) . . . . . . . . . . . 59

[3.5 Compositions versus atomic components](#page-58-1) . . . . . . . . . . . . . . . . 59 [3.6 Relationship between the VFB and the ECU Software Architecture](#page-59-0) . . 60 [3.7 Kinds of software components](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [3.8 Resources for components and "runnables"](#page-72-0) . . . . . . . . . . . . . . . 73 [3.8.1 Background](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [3.8.2 The "runnable" concept](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [3.8.3 The implementation of a component and the role of the RTE](#page-75-0) 76 [3.9 Interface Conversion Blocks](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [3.9.1 Supported Conversions and Mappings](#page-76-1) . . . . . . . . . . . . 77 [3.9.1.1 Interface Element Mapping](#page-76-2) . . . . . . . . . . . . . . 77 [3.9.1.2 Linear Data Conversion](#page-76-3) . . . . . . . . . . . . . . . . 77 [3.9.1.3 Data Mapping](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [3.9.1.4 Mixed Conversion](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79

[3.10 Variant Handling](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [3.10.1 Binding Times](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [3.10.2 Choosing a Variant](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [3.10.3 Variability](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [3.10.3.1 Software Component Variability](#page-79-2) . . . . . . . . . . . . 80 [3.10.3.2 Port Variability](#page-80-0) . . . . . . . . . . . . . . . . . . . . . 81 [3.10.3.3 Connector Variability](#page-80-1) . . . . . . . . . . . . . . . . . . 81

[4 Communication on the VFB](#page-81-0) 82

5 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

[1.1 Contents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Prereads](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Relationship to other AUTOSAR specifications](#page-7-3) . . . . . . . . . . . . . . 8 [1.4 Structure and conventions of this document](#page-8-0) . . . . . . . . . . . . . . . 9 [1.4.1 Structure of this document](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [1.4.2 Specification Items](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4.1 Introduction](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [4.2 Error types](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [4.3 Sender-Receiver communication](#page-81-3) . . . . . . . . . . . . . . . . . . . . . 82 [4.3.1 From the point of view of the sender](#page-83-0) . . . . . . . . . . . . . . 84 [4.3.2 From the point of view of the receiver](#page-84-0) . . . . . . . . . . . . . 85 [4.3.3 Multiplicity of sender-receiver](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [4.3.4 Filtering between the sender and the receiver](#page-89-0) . . . . . . . . . 90 [4.3.5 Concurrency and ordering within a sender-receiver connector](#page-89-1) 90 [4.4 Client-Server communication](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [4.4.1 From the point of view of the client](#page-93-0) . . . . . . . . . . . . . . . 94 [4.4.2 From the point of view of the server](#page-94-0) . . . . . . . . . . . . . . 95 [4.4.3 Multiplicity of client-server](#page-94-1) . . . . . . . . . . . . . . . . . . . . 95 [4.4.4 Ordering and concurrency within a client-server connector](#page-95-0) . 96 [4.5 Remarks regarding the identification of communication partners](#page-96-0) . . . . 97

[5 Timing Extensions](#page-98-0) 99

[6 Interaction with hardware](#page-100-0) 101

[7 AUTOSAR Services](#page-104-0) 105

[8 Mode Management](#page-110-0) 111

[9 Port Groups](#page-116-0) 117

[10 Measurement and Calibration](#page-117-0) 118

6 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

[10.1 Calibration](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118

[8.1 Introduction](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.2 Defining modes](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.3 Communicating modes](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.4 Mode-managers: components that control modes](#page-113-0) . . . . . . . . . . . . 114 [8.5 Components that depend on modes](#page-113-1) . . . . . . . . . . . . . . . . . . . 114

[7.1 Introduction](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.2 VFB Representation](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.2.1 Selection of a communication mechanism](#page-105-0) . . . . . . . . . . . 106 [7.2.2 Location of a Service](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [7.2.3 Distribution of Requests to Remote Services](#page-106-0) . . . . . . . . . 107 [7.2.4 Platform dependent types](#page-107-0) . . . . . . . . . . . . . . . . . . . . 108 [7.2.5 Configuration](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.3 List of Services](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[5.1 Main Purpose of Timing Extensions for AUTOSAR](#page-98-1) . . . . . . . . . . . 99 [5.2 Timing in different phases of the AUTOSAR methodology](#page-99-0) . . . . . . . 100

[6.1 Introduction](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [6.2 Microcontroller Abstraction Layer \(MCAL\)](#page-101-0) . . . . . . . . . . . . . . . . 102 [6.3 ECU Abstraction](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [6.4 Sensor-Actuator Software Component](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [6.5 Complex Driver Component](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104

[10.1.1 Port-based calibration](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . 118 [10.1.1.1 Pure single instantiation](#page-118-0) . . . . . . . . . . . . . . . . 119

[10.1.1.2 Multiple instantiation of the involved software compo-](#page-118-1)

[10.1.1.3 Multiple instantiation of the involved calibration com-](#page-120-0)

[10.1.2 Private calibration](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2 Measurement](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122

[11 VFB Features and Profiles](#page-123-0) 124

[12 Interaction with Non-AUTOSAR-ECUs](#page-141-0) 142

[13 References](#page-144-0) 145

[A Change history of AUTOSAR traceable items](#page-145-0) 146

[lease R24-11](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [A.1.1 Added Specification Items in R24-11](#page-145-2) . . . . . . . . . . . . . . 146 [A.1.2 Changed Specification Items in R24-11](#page-145-3) . . . . . . . . . . . . 146 [A.1.3 Deleted Specification Items in R24-11](#page-145-4) . . . . . . . . . . . . . 146

[lease R23-11](#page-145-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [A.2.1 Added Advisories in R23-11](#page-145-6) . . . . . . . . . . . . . . . . . . 146 [A.2.2 Changed Advisories in R23-11](#page-145-7) . . . . . . . . . . . . . . . . . 146 [A.2.3 Deleted Advisories in R23-11](#page-145-8) . . . . . . . . . . . . . . . . . . 146 [A.2.4 Added Constraints in R23-11](#page-146-0) . . . . . . . . . . . . . . . . . . 147 [A.2.5 Changed Constraints in R23-11](#page-146-1) . . . . . . . . . . . . . . . . 147 [A.2.6 Deleted Constraints in R23-11](#page-146-2) . . . . . . . . . . . . . . . . . 147 [A.2.7 Added Specification Items in R23-11](#page-146-3) . . . . . . . . . . . . . . 147 [A.2.8 Changed Specification Items in R23-11](#page-146-4) . . . . . . . . . . . . 147 [A.2.9 Deleted Specification Items in R23-11](#page-146-5) . . . . . . . . . . . . . 147

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-145-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-145-5)

7 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

[12.1 Introduction](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [12.2 Problems of interaction](#page-141-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [12.3 Description of interaction](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 143

[11.1 Motivation and Introduction](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . 124 [11.2 Feature tables](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [11.2.1 Intra-ECU features](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . 125 [11.2.2 Inter-ECU features](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . 136

[nents](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

[ponents](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . 121

<span id="page-7-0"></span>**1 Introduction to this document**

This specification describes the AUTOSAR Virtual Functional Bus (VFB).

This document is one of the high-level conceptual documents of AUTOSAR.

<span id="page-7-3"></span>**1.3 Relationship to other AUTOSAR specifications**

Useful pre-reads are the "Main Requirements" [\[1\]](#page-144-1). Documents that can be consulted

<span id="page-7-4"></span>**Figure 1.1: Relationship of the Specification of the "Virtual Functional Bus" to other**

8 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

in parallel to this document include the "Methodology" [\[2\]](#page-144-2) and the "Glossary" [\[3\]](#page-144-3).

<span id="page-7-1"></span>**1.1 Contents**

<span id="page-7-2"></span>**1.2 Prereads**

**AUTOSAR specifications**

illustrates the relationship between the specification of the "Virtual Func-

tional Bus" and other major AUTOSAR specifications. The specification of the "Virtual Functional Bus" is part of a set of specifications describing the overall concepts of AUTOSAR. These documents give a conceptual overview of AUTOSAR and serve as requirements to the more detailed specifications. The conceptual specifications in-

• the "Methodology" [\[2\]](#page-144-2) describes the method that is used when building systems

These conceptual documents are refined and made concrete into a large set of AU-

• The specifications defining the AUTOSAR meta-model and templates: In this group the "Software Component Template" [\[6\]](#page-144-6) is directly influenced by the VFB

• The specifications defining the AUTOSAR basic-software modules and the RTE: In this group the "Specification of RTE" [\[7\]](#page-144-7) is directly influenced by the VFB con-

Figure [1.2](#page-9-1) shows the structure of this document. The first chapters define the VFB concepts generically and should be read in order. The last chapters define and clarify specific issues, such as the interaction with hardware, mode-management, AUTOSAR-Services or Measurement and Calibration. The chapter about the timing model is for information purposes only and is not part of the standard. It is made available to show

<span id="page-8-2"></span><sup>1</sup>The numbers in brackets refer to the Document Identification Number of the specification.

9 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Figure [1.1](#page-7-4)[1](#page-8-2)

clude:

with AUTOSAR

concepts.

cepts.

<span id="page-8-1"></span>**1.4.1 Structure of this document**

• the specification of the "Virtual Functional Bus"

• and the "List of Basic Software Modules" [\[5\]](#page-144-5)

TOSAR specifications, which can be grouped into:

<span id="page-8-0"></span>**1.4 Structure and conventions of this document**

the early conceptual work to model time aspects in the VFB.

• the "Layered Software Architecture" [\[4\]](#page-144-4)

<span id="page-9-1"></span>**Figure 1.2: Structure of the document**

The requirements on the "Virtual Functional Bus" resulting from this document are listed explicitly as numbered "specification items". Each specification item has a unique

10 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-9-0"></span>**1.4.2 Specification Items**

ID of the form "VFB-XXX" and has the following format:

VBF-XXX : Example of a specification Item

<span id="page-10-0"></span>**2 The Virtual Functional Bus**

illustrates the concept of the VFB.

Figure [2.1](#page-11-0) shows an overview out of the "Methodology" specification [\[2\]](#page-144-2). Figure [2.2](#page-12-0)

<span id="page-11-0"></span>**Figure 2.1: Overview of the AUTOSAR Methodology**

<span id="page-12-0"></span>**Figure 2.2: Concept of the virtual functional bus**

In AUTOSAR, an application is modeled as a composition of interconnected components. This is illustrated in the top half of Figure [2.2](#page-12-0) (labeled "VFB view"). The "virtual functional bus" is the communication mechanism that allows these components to interact. The components are mapped on specific system resources (ECUs). Thereby, the virtual connections between the components are mapped onto local connections (within a single ECU) or on network-technology specific communication mechanisms (such as CAN or FlexRay frames). Finally, the individual ECUs in such a system can be configured. The concrete interface between the individual components and between the components and the Basic Software (BSW) [\[4\]](#page-144-4)[\[5\]](#page-144-5) is called the Run-Time Environ-

A component encapsulates complete or partial automotive functionality. Components consist of an implementation and of an associated formal software-component descrip-

13 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

ment (RTE) [\[7\]](#page-144-7).

tion (defined in the "Software Component Template" specification [\[6\]](#page-144-6)). The concept of the virtual functional bus allows for a strict separation between applications and infrastructure. The software components implementing the application are largely independent of the communication mechanisms through which the component interacts with other components or with hardware (such as sensor or actuators). This fulfills

AUTOSAR's goal of relocatability (see also AUTOSAR "Main Requirements" [\[1\]](#page-144-1)).

be used for the next process steps (mapping, software configuration, etc.).

• Communication to other components in the system

ram (see Chapter [7,](#page-104-0) AUTOSAR Services)

ECU (see Chapter [8,](#page-110-0) Mode Management)

tion with hardware)

With this the complete communication of a system can be specified including all communication sources and sinks. The VFB can therefore be used for plausibility checks concerning the communication of software components. The communication connections and the connected software components are saved in one description, which will

The VFB specification needs to provide concepts for all infrastructure-services that are needed by a component implementing an automotive application. These include:

• Communication to sensors and actuators in the system (see Chapter [6,](#page-100-0) Interac-

• Access to standardized services, such as reading to or writing from non-volatile

• Responding to mode-changes, such as changes in the power-status of the local

• Interacting with calibration and measurement systems (see Chapter [10\)](#page-117-0)

<span id="page-14-0"></span>**3 Overall mechanisms and concepts**

The central structural element used when building a system at the VFB-level is the "component". A component has well-defined "ports", through which the component can interact with other components. A port always belongs to exactly one component and represents a point of interaction between a component and other components.

Figure [3.1](#page-14-2) shows an example of the definition of a component-type called "SeatHeating Control", which controls the heating element in a seat based on several information

In this example, the component-type requires the following information as input:

• the setting of the seat temperature dial (through the port "Setting")

• and the heating element (through the port "HeatingElement").

• whether a passenger is sitting on the seat (through the port "SeatSwitch")

• and some information from a central power management system (through the port "PowerManagement"), which could decide to disable seat heating in certain

• the DialLED that is associated with the seat temperature dial (port "DialLED")

Finally, the component can be calibrated (port "Calibration"), needs the status of the ECU on which the component runs (port "ecuMode") and requires access to local non-

<span id="page-14-2"></span>**Figure 3.1: Example of the definition of the component-type "SeatHeatingControl" with**

15 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-14-1"></span>**3.1 Components**

conditions.

volatile memory (port "nv").

sources.

It controls

**eight ports**

Figure [3.2](#page-15-0) shows an example of the definition of a sensor-actuator component[1](#page-15-1) called "SeatHeating". This component inputs the desired setting of the heating element (through the port "Setting") and directly controls the seat heating hardware (through

<span id="page-15-0"></span>**Figure 3.2: Example of the definition of a component-type "SeatHeating" with two ports**

A single component can implement both very simple but also very complex functionality. A component may have a small number of ports providing or requiring simple pieces of information, but can also have a large number of ports providing or requiring

AUTOSAR supports multiple instantiation of components. This means that there can [2](#page-15-2) of the same component in a vehicle system. Figure [3.3](#page-15-3) shows how two instances of the "SeatHeatingControl" component-type are used to control the left front seat, respectively the right front seat. These components will typically have their own separate internal state (stored in separate memory locations) but might for example share the

<span id="page-15-3"></span>**Figure 3.3: Example showing the multiple instantiation of the component "SeatHeating**

<span id="page-15-1"></span><sup>1</sup>Chapter [6,](#page-100-0) Interaction with hardware, defines the exact purpose of the "sensor-actuator" compo-

16 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**[EXP\_VFB\_00001]** dAt configuration time, the component's ports are knownc

<span id="page-15-2"></span><sup>2</sup>Dynamic instantiation at runtime is not in scope of the present release of AUTOSAR.

same code (in as far as the code is appropriately written to support this).

complex combinations of data and operations.

**Control" as "SHCFrontLeft" and "SHCFrontRight"**

nents

the port "IO").

this section and Section [4.4](#page-90-0)

this section and Section [4.3](#page-81-3)

Chapter [10](#page-117-0)

Section [4.3](#page-81-3)

Section [3.8](#page-72-0)

Chapter [8](#page-110-0)

**[EXP\_VFB\_00002]** dComponents interact with each other through their ports onlyc

<span id="page-16-0"></span>**3.2 Port-Interfaces**

interfacec

Non volatile Data Interface

Mode Switch Interface

3

sender-receiver communication pattern.

**[EXP\_VFB\_00084]** dA component-type can be instantiated multiple times on the VFBc

A port of a component is associated with a "port-interface". The port-interface defines

**[EXP\_VFB\_00003]** dAt configuration time, each port is typed by exactly one port-

the contract that must be fulfilled by the port providing or requiring that interface.

Kind of port-interface Comment Further reading

receivers, or one receiver gets information (events) from

to either constant data, fixed data or calibration data. It should be noted that depending on the type of access (i.e. fixed, const or standard respectively) that compatibility rules apply. For example a parameter interface which uses a fixed implementation policy will not be allowed to connect to a port of a Parameter SW Component if the provider uses a variable data implementation (i.e. standard). The reason is plain and simple; The application will use a #define (pre-compile value optimization) and so will not take actual values from the Parameter SW component at

Provide element level access (read only or read/write) to non volatile data as opposed to NV block access.

the execution of other software components. The purpose of the trigger interface is to allow for fast response times with regards to the occurrence of a trigger which might

Example: triggering based on the crank shaft and cam

The mode switch interface is used to notify a software component of a mode. The mode manager provides modes that can be used by mode users to adjust the behavior according to modes or synchronize activities to

**Table 3.1: The kinds of port-interfaces provided by AUTOSAR.**

<span id="page-16-1"></span>In the context of AUTOSAR, sending, receiving and distributing of events is seen as part of the

17 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

occur sporadic or at a variable cycle time.

. A mode manager can notify mode

Table [3.1](#page-0-0) lists the port-interfaces supported by AUTOSAR.

Sender-receiver A sender distributes information to one or several

several senders[3](#page-16-1)

runtime.

shaft position.

mode switches.

Client-server The server is provider of operations and several clients can invoke those operations.

Parameter Interface A parameter interface allows software components access

Trigger Interface The trigger interface allows software components to trigger

switches to one or several receivers

A client-server interface defines a set of operations that can be invoked by a client and implemented by a server. Figure [3.4](#page-17-0) shows an example of the definition of a simple client-server interface. The interface "HeatingElementControl" defines a single operation called "SetPower" with a single ingoing argument called "Power". The operation

<span id="page-17-0"></span>**Figure 3.4: Example of a client-server interface "HeatingElementControl" with a single**

A sender-receiver interface defines a set of data-elements that are sent and received over the VFB. Figure [3.5](#page-17-1) shows the definition of a simple sender-receiver interface called "SeatSwitch" containing a single data-element called "PassengerDetected".

<span id="page-17-1"></span>**Figure 3.5: Example of a Sender-Receiver Interface "SeatSwitch" with a single data-**

**[EXP\_VFB\_00004]** dAt configuration time it is known whether the port-interface is a

**[EXP\_VFB\_00005]** dAt configuration time, it is known which operations a client-server

**[EXP\_VFB\_00006]** dAt configuration time, it is known which data-elements a sender-

AUTOSAR has standardized stable and widely accepted application interfaces to ensure the interoperability of software components from different vendors. The applica-

18 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

tion interfaces aim to cover a wide range of automotive domains.

can return an application error called "HardwareProblem".

client-server interface or a sender-receiver interfacec

**operation**

**element**

interface containsc

receiver interface containsc

Body and Comfort [\[8\]](#page-144-8)

Powertrain [\[9\]](#page-144-9)

Chassis [\[10\]](#page-144-10)

Occupant and Pedestrian Safety Systems [\[11\]](#page-144-11)

<span id="page-18-3"></span>**Figure 3.6: AUTOSAR Application Software and the VFB**

The application interfaces make use of the concept of blueprint. A blueprint is a predefinition of a model element and can be used as a basis for further modeling. A user

As defined before, the ports of a component are the interaction points between com-

A port of a component is either a "PPort", a "RPort" or a "PRPort". A "PPort" or a "PRPort" provides the elements defined in a port-interface. A "RPort" or a "PRPort" requires the elements defined in a port-interface. A port is thus typed by exactly one

**[EXP\_VFB\_00007]** dAt configuration time, it is known whether a component's port is a

The following shows the port-icons for the various combinations and summarizes the semantics of those ports. Please note that PRPorts typed by a parameter interface are

<span id="page-18-2"></span><sup>4</sup>This implies that a port only provides one elementary communication pattern (either sender-receiver or client-server). This is necessary because otherwise a reasonable connection of ports is not possible.

19 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Additionally only in this way a reasonable modeling e.g. of data flow is possible.

guide [\[13\]](#page-144-13) dedicated to application interfaces is available for more information.

HMI, Multimedia and Telematics [\[12\]](#page-144-12)

<span id="page-18-0"></span>**3.3 Ports**

port-interface[4](#page-18-2)

not supported.

<span id="page-18-1"></span>**3.3.1 Port Types**

.

PPort, a RPort or a PRPortc

A single port-interface can type several different ports.

ponents.

**[EXP\_VFB\_00096]** d

• Kind of Port: RPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: sender-receiver

• Port Description: The component reads/consumes values of data-elements

**[EXP\_VFB\_00097]** d

• Kind of Port: PPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: sender-receiver

• Port Description: The component provides values of data-elements

**[EXP\_VFB\_00129]** d

• Kind of Port: PRPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: sender-receiver

• Port Description: The component provides and reads values of data-elements

**[EXP\_VFB\_00098]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

an AUTOSAR service

• Kind of Interface: sender-receiver

• Port Description: The component reads/consumes values of data-elements from

**[EXP\_VFB\_00099]** d

• Kind of Port: PPort

• Service Port: Yes

TOSAR service

• Port-Icon:

c

• Kind of Interface: sender-receiver

• Port Description: The component provides values of data-elements to an AU-

**[EXP\_VFB\_00132]** d

• Kind of Port: PRPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: sender-receiver

from an AUTOSAR service

• Port Description: The component provides and reads values of data-elements to/

**[EXP\_VFB\_00100]** d

• Kind of Port: RPort

• Service Port: No

• Port-Icon:

c

fined in the interface

• Kind of Interface: client-server

• Port Description: The component requires (=uses or invokes) the operations de-

**[EXP\_VFB\_00200]** d

• Kind of Port: PPort

• Service Port: No

in the interface

• Port-Icon:

c

• Kind of Interface: client-server

• Port Description: The component provides (=implements) the operations defined

**[EXP\_VFB\_00133]** d

• Kind of Port: PRPort

• Service Port: No

the interface

• Port-Icon:

c

• Kind of Interface: client-server

• Port Description: The component requires and provides the operations defined in

**[EXP\_VFB\_00102]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: client-server

fined in the interface from an AUTOSAR service

• Port Description: The component requires (=uses or invokes) the operations de-

**[EXP\_VFB\_00201]** d

• Kind of Port: PPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: client-server

in the interface to an AUTOSAR service

• Port Description: The component provides (=implements) the operations defined

**[EXP\_VFB\_00134]** d

• Kind of Port: PRPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: client-server

the interface to/from an AUTOSAR service

• Port Description: The component provides and requires the operations defined in

**[EXP\_VFB\_00104]** d

• Kind of Port: RPort

• Service Port: No

variable)

• Port-Icon:

c

• Kind of Interface: parameter (this includes requiring calibration data)

• Port Description: The component requires parameter data (either fixed, const or

**[EXP\_VFB\_00105]** d

• Kind of Port: PPort

• Service Port: No

variable)

• Port-Icon:

c

• Kind of Interface: parameter (this includes requiring calibration data)

• Port Description: The component provides parameter data (either fixed, const or

**[EXP\_VFB\_00106]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

variable) from an AUTOSAR service

• Kind of Interface: parameter (this includes requiring calibration data)

• Port Description: The component requires parameter data (either fixed, const or

**[EXP\_VFB\_00107]** d

• Kind of Port: PPort

• Service Port: Yes

• Port-Icon:

c

variable) to an AUTOSAR service

• Kind of Interface: parameter (this includes requiring calibration data)

• Port Description: The component provides parameter data (either fixed, const or

**[EXP\_VFB\_00108]** d

• Kind of Port: RPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger sink

**[EXP\_VFB\_00109]** d

• Kind of Port: PPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger source

**[EXP\_VFB\_00135]** d

• Kind of Port: PRPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger source and sink

**[EXP\_VFB\_00110]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger sink from an AUTOSAR service

**[EXP\_VFB\_00111]** d

• Kind of Port: PPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger source to an AUTOSAR service

**[EXP\_VFB\_00136]** d

• Kind of Port: PRPort

• Service Port: Yes

service

• Port-Icon:

c

• Kind of Interface: Trigger

• Port Description: Component with a trigger source and sink to/from an AUTOSAR

**[EXP\_VFB\_00202]** d

• Kind of Port: RPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch user

**[EXP\_VFB\_00203]** d

• Kind of Port: PPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch manager

**[EXP\_VFB\_00130]** d

• Kind of Port: PRPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch manager and user

**[EXP\_VFB\_00204]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch user with an AUTOSAR service

**[EXP\_VFB\_00205]** d

• Kind of Port: PPort

• Service Port: Yes

service

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch manager with an AUTOSAR

**[EXP\_VFB\_00137]** d

• Kind of Port: PRPort

• Service Port: Yes

TOSAR service

• Port-Icon:

c

• Kind of Interface: mode switch

• Port Description: Component with a mode switch manager and user with an AU-

**[EXP\_VFB\_00206]** d

• Kind of Port: RPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: NV data

by an NV Block Component

• Port Description: The component requires access to non volatile data provided

**[EXP\_VFB\_00207]** d

• Kind of Port: PPort

• Service Port: No

• Port-Icon:

c

• Kind of Interface: NV data

• Port Description: The NV Block Component provides access to non volatile data

**[EXP\_VFB\_00131]** d

• Kind of Port: PRPort

• Service Port: No

volatile data

• Port-Icon:

c

• Kind of Interface: NV data

• Port Description: The component provides and requires access to/from non

**[EXP\_VFB\_00118]** d

• Kind of Port: RPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: NV data

by an AUTOSAR service

• Port Description: The component requires access to non volatile data provided

**[EXP\_VFB\_00208]** d

• Kind of Port: PPort

• Service Port: Yes

TOSAR service

• Port-Icon:

c

• Kind of Interface: NV data

• Port Description: The component provides access to non volatile data to an AU-

**[EXP\_VFB\_00138]** d

• Kind of Port: PRPort

• Service Port: Yes

• Port-Icon:

c

• Kind of Interface: NV data

volatile data of an AUTOSAR service

• Port Description: The component provides and requires access to/from non

When a PPort of a component provides a client-server interface, the component to which the port belongs provides an implementation of the operations defined in the

In the example of Figure [3.6,](#page-18-3) the component "SeatHeating" implements the operation "SetPower" and makes it available to other components through the port "Setting". The component "SeatHeatingControl" uses the operation "SetPower" and expects such an

<span id="page-53-0"></span>**Figure 3.7: Example showing the use of the Client-Server Interface "HeatingElement Control" to type the Port "HeatingElement" of the component "SeatHeatingControl" and**

A component providing a sender-receiver interface generates values for the data-

In the example of Figure [3.7,](#page-53-0) the component "SeatSwitch" generates values for the Boolean value "PassengerDetected" through its port "Switch". Similarly, the component "SeatHeatingControl" can read the data-element "PassengerDetected" through its port

54 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

operation to be available through the port "HeatingElement".

**the port "Setting" of the component "SeatHeating"**

elements defined in the interface.

"SeatSwitch".

interface.

<span id="page-54-1"></span>**Figure 3.8: Example showing the use of the Sender-Receiver Interface "SeatSwitch" to type the Port "SeatSwitch" of the components "SeatHeatingControl" and the port**

A receiver port can only be connected to a compatible provider port. Table [3.2](#page-0-0) gives an overview over the compatibility of ports. The following comments describe some basic compatibility rules. Please note that this overview only contains some basic rules. A more comprehensive and detailed Port Description is given in the "Software

1. For each element in the interface of the require port there must be a compatible element in the interface of the provide port. The mapping is realized implicitly via the shortname of the element or explicitly via explicit mappings (see Sec-

2. For mode switch ports all elements of the interface of the provide port must have

4. For connecting ports with Sender Receiver Interface, Parameter Interface or Non Volatile Data Interface, corresponding elements must have compatible implemen-

3. Require and provide port are both service ports or are both not service ports.

For example, a Require Port that expects a fixed parameter can only be connected to a Port that provides a fixed Parameter. This is because this fixed data may be used in a compilation directive like #if and only macro #define (fixed data) can be compiled in

55 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

a corresponding element in the interface of the require port.

tation policies (see "Software Component Template" [\[6\]](#page-144-6)).

5. PRPorts typed by a parameter interface is not supported.

**"Switch" of the component "SeatSwitch"**

<span id="page-54-0"></span>**3.3.2 Port Compatibility**

Component Template" [\[6\]](#page-144-6).

tion [3.9.1\)](#page-76-1).

this case.

Trigger Mode

no no

no no no

no no no

no no no

(1,3)

Switch

no

(1,2,3)

**Kind of port**

PPort or PRPort

**Kind of interface**

Sender Receiver

Parameter yes

Non Volatile Data

Client Server

Mode Switch

<span id="page-55-0"></span>**3.3.3 Data Type Policies**

<span id="page-55-1"></span>**3.4 Connectors**

RPort or PRPort

Parameter Non Volatile Data

(1,3,4)

(1,3,4)

no no no no no yes

yes (1,3,4,5)

no yes

no yes

no no no yes

Trigger no no no no yes

(numbers in this table correspond to the compatibility rules described before)

result in loss of precision and introduce quantization artifacts.

**Table 3.2: Compatibility of kinds of ports**

Data elements on a port are typed properly as part of the port interface Port Description of a SWC. However it should be noted though that the data type of elements to be communicated between two ports can be overridden by the integrator by overriding the data type using a data type policy which allows for reducing the number of bits to be transmitted over a physical network. The data type has to be compatible and usually

During the design of an AUTOSAR system, ports between components that need to communicate with each other are hooked up using assembly-connectors. Such an

56 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

assembly-connector connects one RPort or PRPort with one PPort or PRPort.

yes (1,3,4,5) Client Server

(1,3)

Sender Receiver

(1,3,4,5)

yes (1,3,4)

yes (1,3,4)

<span id="page-56-0"></span>**Figure 3.9: Example of the use of eight assembly-connectors to connect the ports of**

For the case of sender-receiver communication, the presence of an assemblyconnector represents the fact that the data generated by the PPort on the connector is transmitted to the RPort. In the example of Figure [3.8](#page-54-1) the data generated on the PPort "DialLED" of the component "SHCFrontRight" (of component-type "SeatHeating Control") is transmitted to the RPort "LED" of the component "SHDialFrontRight" (of

For the case of client-server communication, an invocation of the operations provided on a PPort is possible from the components that have an RPort connected to this PPort. In the example of Figure [3.8:](#page-54-1) when the component "SHDialFrontLeft" invokes an operation through the port "Position", this operation will be invoked on the port

Both for sender-receiver communication and for client-server communication, one PPort can be connected to one or more RPorts (for multicast sending and multiple clients connected to a server, respectively). In the example of Figure [3.8,](#page-54-1) the data coming out of the port "SeatHeating" of the component "PM" is sent to both compo-

Furthermore, in sender-receiver communication one or more PPorts can be connected to one RPort (e.g. for information collected from different senders in a single receiver).

57 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**seven components**

component-type "HeatingDial").

"Setting" of the component "SHCFrontLeft".

nents "SHCFrontLeft" and "SHCFrontRight".

.c

The exact communication behavior that such a connector represents depends on the kind of operations or data that is provided and/or required on the ports that the con-

**[EXP\_VFB\_00008]** dAt configuration time, all components instantiated on the VFB are

**[EXP\_VFB\_00009]** dAt configuration time, all communication possibilities between components on the VFB are modeled through the presence of connectors. Communi-

**[EXP\_VFB\_00010]** dAn assembly-connector connects exactly one PPort or PRPort

**[EXP\_VFB\_00113]** dAn assembly-connector can connect one PPort or PRPort with one RPort or PRPort only if their port types, interfaces and attributes, characterizing

The occurrence of an unconnected port is not per se a design mistake. It can be valid when an application provider for the data element is absent and the default init value is good enough to operate with or it could be that an end point was removed from the system because it is subjected to variability (See Section [3.10,](#page-78-1) Variant Handling).

A PRPort is never considered unconnected, even if there are no connectors actually

If a PPort of a sender receiver communication is unconnected then the data being published by the provider will not appear on the VFB and as such will not be accessible

<span id="page-57-3"></span><sup>5</sup>The AUTOSAR-Services are an exception to this rule. The connections related to AUTOSAR-Services are made later in the AUTOSAR-method, namely during ECU-configuration. See AUTOSAR

58 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-57-4"></span><sup>6</sup>The exact meaning of "compatibility" is defined in the Software Component Template [\[6\]](#page-144-6).

.c

cation between ports not connected through such a connector is not possible[5](#page-57-3)

their communication abilities, are compatible with each other[6](#page-57-4)

nector connects.

with exactly one RPort or PRPortc

<span id="page-57-0"></span>**3.4.1 Unconnected Ports**

<span id="page-57-1"></span>**3.4.1.1 Unconnected PRPorts**

by any other software component.

Services, for a deeper explanation.

<span id="page-57-2"></span>**3.4.1.2 Unconnected Sender/Receiver Ports**

referring to it.

knownc

If an RPort of a sender receiver communication is unconnected then the RPort shall

If a PPort of a client server communication is not connected the server will not receive

If an RPort of a client server communication is unconnected then the RPort shall report

A sub-system consisting of usages of components and connectors is packaged into a "composition". In AUTOSAR, the usage of a component-type within a composition is called a "prototype". A composition is itself a component-type and can have its own ports. Compositions can be used as structuring elements to build up hierarchical

Figure [3.9](#page-56-0) shows the definition of the composition "SeatHeatingControlAndDrivers". This composition contains three prototypes: the prototype "SHDial" (of componenttype "HeatingDial"), the prototype "SHC" (of component-type "SeatHeatingControl") and the prototype "SH" (of component-type "SeatHeating"). The composition itself is a

<span id="page-58-2"></span>**Figure 3.10: Example of the definition of the Composition "SeatHeatingControlAnd**

Figure [3.10](#page-58-2) shows the use of a composition as a component-type. Figure [3.10](#page-58-2) essentially shows another composition containing three prototypes: the prototypes "SHFront

59 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

provide the initial value and report of an unconnected RPort.

<span id="page-58-1"></span>**3.5 Compositions versus atomic components**

systems with an arbitrary number of hierarchies.

component-type and has seven ports.

<span id="page-58-0"></span>**3.4.1.3 Unconnected Client/Server Ports**

any requests.

**Drivers"**

of an unconnected RPort.

Left" and "SHFrontRight" (both of type "SeatHeatingControlAndDrivers") and the pro-

A component-type in AUTOSAR is either a "composition" or "atomic". A composition is defined through interconnected prototypes (as in Figure [3.9\)](#page-56-0). An atomic component

When designing a composition, service ports have to be specially handled. The configuration of AUTOSAR services takes place in the ECU configuration phase by adding the necessary service components and connecting them to the flattened set of atomic software components which require access to the services. As a consequence, compositions are not allowed to have ports for use with services. For more details about

<span id="page-59-1"></span>**Figure 3.11: Example of the use of the Composition "SeatHeatingControlAndDrivers"**

<span id="page-59-0"></span>**3.6 Relationship between the VFB and the ECU Software Archi-**

When a sub-system consisting of atomic components and assembly-connectors is deployed on a network of ECUs, all atomic components are mapped on an ECU. The corresponding connectors between the components are implemented by intra- or inter-

In the example of Figure [3.11,](#page-59-1) atomic components "SHDialFrontLeft" and "SHCFront Left" are mapped onto "ECU1", whereas the atomic component "PM" is mapped onto "ECU3". This implies that the connectors between the first two components are handled within ECU1, whereas the connection between the component "SHCFrontLeft" and the component "PM" will run through a network connection between ECU1 and

60 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

totype "PM" of type "PowerManagement".

services, see AUTOSAR Services.

**tecture**

ECU3.

ECU communication mechanisms.

cannot be further decomposed into smaller components.

<span id="page-60-0"></span>**Figure 3.12: Example illustrating the mapping of a composition of components on three**

Figure [3.12](#page-60-0) shows the standard component-view on the AUTOSAR layered software architecture, which is the architecture of a single AUTOSAR ECU. The "AUTOSAR Interface" of a component refers to the full set of ports of a component (as defined before, a port-interface characterizes a single port of a component). A "Standardized AUTOSAR Interface" is an AUTOSAR Interface which is standardized by AUTOSAR. Typically, an AUTOSAR service will have such a "Standardized AUTOSAR Interface". For a formal definition of the term AUTOSAR Interface and Standardized AUTOSAR

61 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Interface see specification "Layered Software Architecture" [\[4\]](#page-144-4).

**ECUs.**

<span id="page-61-0"></span>**Figure 3.13: Component-View on the AUTOSAR layered software architecture**

Figure [3.13](#page-61-0) shows what a possible concrete architecture of ECU1 out of the example of Figure [3.11](#page-59-1) might look like. The atomic software components that are mapped on ECU1 are hooked into the Run-Time Environment that is generated for ECU1. This Run-Time Environment will typically implement the local connections between the local

In addition, the Run-Time Environment has the responsibility to route information that is coming from or going to remote components. In the example, the port "Power Man-

The RTE also hooks up the component "SHCFrontLeft" to local standardized AU-TOSAR services, such as the local non-volatile memory (through the port "nv") and

62 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

agement" is routed to the communication stack in the underlying basic software.

information on the local state of the ECU ("through the port "ecuMode").

components "SHCFrontLeft" and "SHDialFrontLeft".

<span id="page-62-1"></span>**Figure 3.14: Example showing the relationship between the components mapped on an**

This section gives a final overview of the various kinds of components that are relevant

63 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**ECU and the ECU Software Architecture**

to AUTOSAR.

<span id="page-62-0"></span>**3.7 Kinds of software components**

**[EXP\_VFB\_00209]** d

• Illustration:

c

• Kind: Application software component

• Description: The Application Software Component is an Atomic Software Component that implements (part of) an application. It can use all AUTOSAR communication mechanisms and services. The Application Software Component interacts

with sensors or actuators through a Sensor-Actuator Software Component.

**[EXP\_VFB\_00121]** d

• Illustration:

c

• Kind: Sensor-actuator software component

See Chapter [6,](#page-100-0) Interaction with hardware.

• Description: The Sensor-Actuator Software Component is an Atomic Software Component that handles the specifics of a sensor and/or actuator. It directly

interacts with the ECU-Abstraction (this is illustrated by a port called "IO").

**[EXP\_VFB\_00122]** d

• Illustration:

See Chapter [10.](#page-117-0)

c

• Kind: Parameter software component

for data access to either fixed data or calibration data.

• Description: A Parameter Software Component provides parameter values. These can be fixed data, const or variable. This Software Component allows

**[EXP\_VFB\_00123]** d

ponents.

• Illustration:

c

• Kind: Composition software component

• Description: A Composition Software Component encapsulates a collaboration of Software Components, thereby hiding detail and allowing the creation of higher abstraction levels. Through delegation connectors a composition software component explicitly specifies, which ports of the internal components are visible from the outside. Composition Software Components are a specialized type of Software Components, e.g. they can be part of further Composition Software Com-

**[EXP\_VFB\_00124]** d

• Illustration:

c

one is necessary.

• Kind: Service Proxy software component

• Description: The Service Proxy SW Component is responsible for distribution of modes throughout the system. Once deployed each ECU should have a copy of every instance of this software component type. However at the VFB level only

**[EXP\_VFB\_00125]** d

• Illustration:

See Chapter [7.](#page-104-0)

c

the double arrow).

• Kind: Service software component

• Description: A Service Software Component provides standardized services through standardized interfaces. To provide these services, this component may interact directly with certain other basic-software modules (this is represented by

**[EXP\_VFB\_00126]** d

• Illustration:

c

• Kind: ECU-abstraction software component

ules (this is represented by the double arrow).

See Chapter [6,](#page-100-0) Interaction with hardware.

• Description: The ECU-Abstraction Software Component provides access to the ECU's specific IO capabilities. These services are typically provided through client-server PPorts and are used by the sensor-actuator software components. The ECU-abstraction may directly interact with certain other basic-software mod-

**[EXP\_VFB\_00127]** d

• Illustration:

tion [6.5,](#page-103-0) Complex Driver.

c

• Kind: Complex driver software component

• Description: The Complex Driver Software Component generalizes the "ECUabstraction component". It can define ports to interact with other components in specific ways and can also interact directly with other basic-software modules.

The purpose of the Complex Driver Software Component is described further in Sec-

**[EXP\_VFB\_00128]** d

RTE.

c

• Illustration:

• Kind: NVBlock software component

• Description: The NV Block Software Component allows SWC-S access to non volatile data. Specifically this block allows for the modeling of the NV data at the VFB level. It is the responsibility of the NV Block to map individual NV data elements to NV Blocks and to interact with the NV Manager in the BSW. The behavior of this component is to be generated based on the port services in the

<span id="page-72-0"></span>**3.8 Resources for components and "runnables"**

present and to which the correct devices are connected).

ample in a programming language like "C") can:

ample "C" functions) is invoked in response to:

**–** Access the component's calibration parameters

plete environment for the component, including:

RPorts

cally")

components)

**–** Etc.

The VFB is a system modeling and communication concept, which allows components to be distributed in a network of ECUs. The interaction possibilities between a component and other components are described through the component's ports and their associated interfaces, which define the operations, data-elements, mode-groups or calibration parameters that are provided or required by the component. Through the same communication mechanisms, the component can interact with standardized AUTOSAR services (available on each properly configured AUTOSAR ECU) or the ECU-specific IO capabilities (available on the specific ECU on which the appropriate hardware is

However, implementations of components need access to additional resources, mainly memory (the component's implementation typically needs memory to maintain its internal state) and CPU-power (the component's implementation contains code that must be executed according to a certain timing schedule or in response to certain events).

As these scheduling issues are closely linked to the communication needs of the component, the RTE must provide both aspects. Therefore, the RTE must provide a com-

• Appropriate mechanisms through which the component's implementation (for ex-

**–** Read/Consume values for data-elements in the component's RPorts

**–** Provide implementations for the operations in the component's PPorts

• Appropriate mechanisms through which the component's implementation (for ex-

**–** Invoke operations provided by other components through the component's

**–** Fixed-time schedules (for example: many components need to run "cycli-

**–** Events related to the communication mechanisms (for example some components might want to be notified upon the reception of data from other

**–** Events related to physical occurrences (i.e. a triggered event).

73 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**–** Provide values for data-elements in the component's PPorts

<span id="page-72-1"></span>**3.8.1 Background**

• Appropriate mechanisms through which the component's implementation can ac-

• As an AUTOSAR ECU typically is a multi-threaded environment, the RTE must

This section introduces the AUTOSAR construct that addresses these various needs: the "runnable". Note that there are use cases where a SoftwareComponentType might be defined with no InternalBehavior resp. Runnable. For example, NvBlockSoftware Component does not require any RunnableEntity if there is no need to proxy any Nv

The "atomicity" of an atomic software-component refers to the fact that the component cannot be divided in smaller components and must therefore be mapped onto a single

For example, Figure [3.14](#page-62-1) shows a logical component view of the mapped applicationsoftware component "SHCFrontLeft" on a specific ECU. Through its ports, the component expresses which information it requires from and provides to other components.

<span id="page-73-3"></span>**Figure 3.15: Component-view on the interaction between an atomic software component**

However, the actual implementation of a component consists of a set of "runnable en-

instructions (provided by the component) that can be started by the Run-Time Environ-

<span id="page-73-1"></span><sup>7</sup>The usage of the word "runnable" is for example consistent with the "Runnable" Interface in Java: "the Runnable Interface should be implemented by any class whose instances are intended to be exe-

In certain cases, optimization of the RTE could cause a runnable entity to be started directly from another software-component without real intervention of the RTE. For example a synchronous call to a component that runs on the same ECU and can execute within the context (task) of the caller could be

74 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

implemented as a direct function-call into the calling component.

(also more simply called "runnables"). A "runnable entity" is a sequence of

cess other common resources, such as instance-specific memory

also provide all common synchronization mechanisms

MService port or NvMAdmin port.

<span id="page-73-0"></span>**3.8.2 The "runnable" concept**

**and the RTE on an ECU**

ECU.

tities"[7](#page-73-1)

ment[8](#page-73-2) .

<span id="page-73-2"></span>8

cuted by a thread".

**Figure 3.16: Implementation-view on the interaction between an atomic software com-**

Figure [3.15](#page-73-3) shows an example of this. Logically, the component-type "SeatHeating Control" has defined six ports, through which it wants to interact with other components or services. The implementation of the component on the other hand contains two runnables: "MainCyclic" and "Setting". The component requires the runnable "Main Cyclic" to be invoked cyclically (at a specific rate) by the RTE. The component requires that the second runnable "Setting" is invoked whenever another component invokes an operation on the PPort "Setting". The implementation of the runnables will use the operations provided by the RTE to actually for communication via the ports of the component. E.g. to access the information "PassengerDetected" provided to the component through the RPort "SeatSwitch" the runnable "Setting" will invoke the operation

In general, an atomic software-component can provide just one runnable or it can contain a large number of runnables. A runnable can be a very simple piece of code that

**[EXP\_VFB\_00043]** dAt configuration time, the runnables of a component must be

75 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**ponent and the RTE on an ECU**

knownc

"Rte\_Read\_SeatSwitch\_PassengerDetected()".

executes a simple algorithm or a complex program.

. The task provides the common

A "runnable entity" runs in the context of a "task"[9](#page-75-1)

time-triggered. . . ).

sists of three aspects:

on the RTE. These include:

tion or other sources

local memory

example:

tions

resources to the "runnable entities" such as a context and stack-space. Typically the operating-system scheduler has the responsibility to decide during run-time when which "task" can run on the CPU (or multiple CPUs) of the ECU. There are many standard strategies that schedulers can use (e.g. priority-based preemptive, round-robin,

In conclusion, the implementation of an atomic software-component essentially con-

A model of the component (using the concept of ports and port-interfaces) that is used

An implementation ("code"). The implementation of the component is structured in

A software-component description [\[6\]](#page-144-6) in which the component describes requirements

• Which runnables need to be called in response to events related to communica-

• How the component would like to access the information in its ports or invoke the

• Any other resources the component requires, such as AUTOSAR services or

• Provide the functions that the component needs to access data or invoke opera-

<span id="page-75-1"></span><sup>9</sup>Within this discussion, it is not necessary to make a distinction between "processes" (heavy-weight tasks which are often protected from other processes through memory-management) and "threads"

76 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

In a properly configured AUTOSAR ECU, the RTE (in cooperation with a properly configured basic software), will satisfy the component's requirements. The RTE will for

<span id="page-75-0"></span>**3.8.3 The implementation of a component and the role of the RTE**

to hook up the component with other components at the VFB-level

• Which runnables need to be called cyclically

operations that it requires from other components

• Ensure that the runnables are invoked at the correct times

• Provide all other resources the component needs

(light-weight tasks running inside a process). The "task" refers to both.

"runnables" which are pieces of code that can be executed by the RTE

<span id="page-76-0"></span>**3.9 Interface Conversion Blocks**

maps an interface pair to the connection.

<span id="page-76-1"></span>**3.9.1 Supported Conversions and Mappings**

<span id="page-76-2"></span>**3.9.1.1 Interface Element Mapping**

<span id="page-76-3"></span>**3.9.1.2 Linear Data Conversion**

EAR\_AND\_TEXTTABLE, where the

to the internal representation and the

one or more ranges (SCALE\_LINEAR only).

will not be allowedc

of the other interface.

When software components are developed by different organizations (e.g. two distinct suppliers delivering code to an OEM who integrates the SWCs) it may happen that two or more SWCs have the same engineering semantics but are represented with different data types. Instead of requiring the integrator to develop specific SWC conversion software the VFB will add a conversion block to a connector connecting Sender Receiver ports with mismatched interface definitions at the VFB level. The addition of this conversion block allows the designer to add which elements of the provided port map to the elements of the required port as well as provide the conversion semantics. In the RTE these mappings will be described with the PortInterfaceMappings. This construct

**[EXP\_VFB\_00140]** dIf a P-port specified by a Sender Receiver Interface is connected to an R-port with an incompatible interface then a conversion block must be added for the connector to allow the designer to describe the conversion. Incomplete conversion

In case two interfaces only differentiate in the shortnames of their elements, then a mapping can be provided which maps the elements of the one interface to the elements

If the elements of two interfaces are logically equivalent but the range and resolution are different, then the linear conversion factor can be calculated out of the semantical information of the elements. In this case the data semantics is described using a CompuMethod with category IDENTICAL, LINEAR, SCALE\_LINEAR or SCALE\_LIN-

• IDENTICAL category means that the value of the physical representation is equal

• LINEAR, SCALE\_LINEAR or SCALE\_LINEAR\_AND\_TEXTTABLE categories mean that the internal representation is calculated out of the physical representation by means of a linear formula (factor \* external value + offset) per range in

**[EXP\_VFB\_00141]** dA conversion block involving either IDENTICAL, LINEAR, TEXT-TABLE, SCALE\_LINEAR or SCALE\_LINEAR\_AND\_TEXTTABLE data types shall use the COMPU-METHODS for the respective data types to determine the conversion func-

The following examples show the conversion of data that is described using Compu

1. A software component (A) that provides the vehicle speed in m/s with resolution 0,1 m/s can be connected with a component (B) that requires the vehicle speed in m/s with a resolution of 0,01 m/s if both components assume a linear relation

Example: Component A provides the value 100 (internal representation for 10 m/ s). Multiplying the value with 10 we get the value 1000 as input for component B

2. A special case of data scaling is the conversion of units: Software component (A) that provides the vehicle speed in m/s can be connected with a component (B) that requires the vehicle speed in km/h if both components assume a linear or identical relation between physical representation and internal representation.

Example: Component A provides the value 10 (internal representation for 10 m/ s). Multiplying the value with 3,6 we get the value 36 as input for component B (internal representation of 36 corresponds to 36 km/h which is equivalent to 10

In case the data semantics is described using a list of values (CompuMethod with category TEXTTABLE) or partially described using a list of values (CompuMethod with

78 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

(internal representation of 1000 in component B corresponds to 10 m/s)

between physical representation and internal representation. The foll

Methods with category LINEAR and IDENTICAL:

internal (A) = 10 \* physical as m/s

internal (B) = 100 \* physical as m/s

internal (B) = 100 \* physical as m/s

= 100 \* (internal (A) / 10)

internal (A) = physical as m/s

internal (B) = physical as km/h

internal (B) = physical as km/h

= 3,6 \* physical as m/s

= 3,6 \* internal (A)

m/s)

<span id="page-77-0"></span>**3.9.1.3 Data Mapping**

= 10 \* internal (A)

tion.c

category SCALE\_LINEAR\_AND\_TEXTTABLE), then an explicit mapping needs to be

**[EXP\_VFB\_00142]** dA conversion block involving TEXTTABLE or SCALE\_LINEAR\_ AND\_TEXTTABLE data types shall use explicit mapping of each RPort table element

It is possible in a conversion block to mix both linear conversion and texttable mappings

An example would be a conversion block consisting of an input value of type uint8 which is linearly converted in the range 0..200 and has 2 texttable mappings for the

To support variation in automotive applications AUTOSAR has a mechanism referred to as variant handling. This allows designers at many levels to put together a super set of functionality and choose which actual pieces of this functionality will be enabled in a specific variant. The place in the design where a choice is given between 2 or more variants is called a variation point. The time at which a choice must be made is called

Although variability could exist at function design time and run-time AUTOSAR explicitly

79 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

prohibits the later and does not provide support for the function design time.

given for each individual value.

to a PPort table element.c

<span id="page-78-0"></span>**3.9.1.4 Mixed Conversion**

<span id="page-78-1"></span>**3.10 Variant Handling**

<span id="page-78-2"></span>**3.10.1 Binding Times**

• System Design

• Pre Compile

• Link Time

• Post Build

• Code Generation

(SCALE\_LINEAR\_AND\_TEXTTABLE).

values 254 "SensorNotAvailable" and 255 "SensorFault".

the latest binding time. Binding earlier is always allowed.

AUTOSAR supports several discreet binding times:

<span id="page-79-0"></span>**3.10.2 Choosing a Variant**

that has a latest binding time of Link Time.

the Variation Point will exist in the design.

• Software Component Variability

<span id="page-79-2"></span>**3.10.3.1 Software Component Variability**

Variation Point in the system.

<span id="page-79-1"></span>**3.10.3 Variability**

• Port Variability

• Connector Variability.

To choose a variant the AUTOSAR designer must assign no later than the required binding time one of a predefined set of values to a Software System Constant or to a Post Build Variant Criterion. The Post Build Variant Criterion is used for enabling Post Build binding times while the Software System Constant can be used for everything

By assigning a value to either a Software System Constant or Post Build Variant Criterion the AUTOSAR system can determine which variant is enabled for each Variation Point in the design by evaluating either a Software System Dependant Formula (uses System Constants to determine if a Variation Point is enabled or disabled) or by evaluating one or more a Post Build Variant Conditions (uses Post Build Variant Criterions to determine if a Variation Point is enabled or disabled). If the Variation Points Formula or Condition evaluates to true then the element in the design which was conditional upon

Typically designers will define collections of validated assignments for Software System Constants and Post Build Variant Criterions. These collections of value assignments are also known as Predefined Variants. Predefined Variant Sets are typically defined at a composition level like a subsystem or system design. A complete variant for a system therefore typically exists of a collection of Predefined Variants binding every

Although variability exists within the internal behavior of Software Components from a

The existence of a Software Component either Atomic or Composition can be subjected to the existence of a Variation Point. If a Variation Point exists and its conditions (see Section [3.10.2,](#page-79-0) Choosing a Variant) evaluate to true then the Software Component exists and its behavior will be scheduled and its ports produce output. If the Component however is removed from a composition (I.e. application or system design) then all Software components which are connected to the removed Software Component will have ports which will be considered unconnected and will behave as unconnected ports (see Section [3.4.1,](#page-57-0) Unconnected Ports for more details) and non of the behavior

80 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

VFB perspective only three elements of variability are of interest:

of the removed component will execute. Software Components variability in a Compo-

Ports on a Software Component can also be subjected to variability. However their latest binding time is Pre Compile time and as such their variability can only be constrained using Software System Constants. If a Port is removed from the design then any connecting port must behave as an unconnected port. In a properly configured system if a Port is "disabled" the connector connecting to this port should also be sub-

A connection between two ports can be subjected to variability with a binding time of Post Build. If a connector is "disabled" then the two ports at either end of the connector

81 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

sition can be bound as late as Post Build.

jected to the same variability conditions.

<span id="page-80-1"></span>**3.10.3.3 Connector Variability**

must behave as unconnected ports.

<span id="page-80-0"></span>**3.10.3.2 Port Variability**

<span id="page-81-0"></span>**4 Communication on the VFB**

ware components can use to communicate with each other.

Receiver and Client-Server communication models.

This section specifies the communication mechanisms of the VFB, which atomic soft-

Section [4.2,](#page-81-2) Error types, defines the types of errors that can appear in both Sender-

Section [4.3,](#page-81-3) Sender-Receiver communication, defines the functional semantics of sender-receiver communication in more detail. This section also defines the communication attributes that define the exact characteristics of the communication patterns provided by AUTOSAR. Some details related to mode-switches are covered in Chap-

Errors are divided into two simple classes: infrastructure errors and application errors.

Infrastructure errors are returned when the infrastructure between the sender and the receiver, for sender-receiver communication, or between the client and the server, for client-server communication, failed. A typical example of an infrastructure error is a timeout. In case the client does not receive a response from the server within a certain amount of time (because the communication channel between client and server is not available or a message was lost) a "time-out" infrastructure error is returned to the

Application errors are application-specific and must be defined as part of the senderreceiver interface, for sender-receiver communication, or client-server interface, for

The sender-receiver pattern enables the distribution of information where a sender distributes information to one or several receivers or a receiver receives information from several senders. Figure [4.1](#page-82-0) gives an example how sender-receiver communication is

82 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Section [4.4,](#page-90-0) Client-Server communication, does the same for client-server.

client. The possible infrastructure errors are standardized by AUTOSAR.

<span id="page-81-1"></span>**4.1 Introduction**

ter [8,](#page-110-0) Mode Management.

<span id="page-81-2"></span>**4.2 Error types**

client-server communication.

<span id="page-81-3"></span>**4.3 Sender-Receiver communication**

modeled in the AUTOSAR VFB View.

<span id="page-82-0"></span>**Figure 4.1: Example of sender-receiver communication at VFB level**

In this example there are two assembly-connectors connecting the PPort of the com-

The sender-receiver interface associated with those ports consists of data-elements

The type of a data-element can be something very simple (like an "integer") or can be a complex (potentially large) data type (e.g. an array or a string). The transfer of a

**[EXP\_VFB\_00011]** dAt configuration time, the data-type of each data-element in a

A sender can provide a new value for each data-element defined in the Sender-Receiver Interface. The precise semantics depend on whether the data-element is

**[EXP\_VFB\_00012]** dAt configuration time, each data-element in a sender-receiver in-

Each data-element with "last-is-best" semantics can be configured to support invalidation. If the "last-is-best" data-element supports invalidation, the sending component can indicate the receivers that the data-element is "invalid" (see attributes RECEIVE\_

**[EXP\_VFB\_00101]** dAt configuration time, it must be known for each "last-is-best" data-element in a sender-receiver interface, whether the data-element supports the

83 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

defined to be of type "last-is-best" or whether the data-element is "queued".

terface must be defined to have either "queued" or "last-is-best" semanticsc

ponent "Sender" with the RPort of "Receiver 1" (respectively "Receiver 2").

that define the data that is sent by the sender and received by the receivers.

value, even of a complex data type, is always logically atomic.

INVALID and CAN\_INVALIDATE in Table [4.1](#page-0-0) and Table [4.2\)](#page-0-0).

sender-receiver interface is knownc

ability to be "invalid" or notc

Kind of data-element or

event

not available

not available mode

not available

not available

modeGroup

data

required

optional

<span id="page-83-0"></span>**4.3.1 From the point of view of the sender**

ACKNOWLEDGEMENT" in Table [4.1\)](#page-0-0).

Attribute/Feature Name Realization in software

INIT\_VALUE

CAN\_INVALIDATE

successful transmission or timed-out transmissionc

are defined at the level of a single data-element or mode-group.

component template [\[6\]](#page-144-6)

attribute "initValue" of "UnqueuedSenderComp

attribute "canInvalidate" of "NonqueuedSenderCom

Spec"

Spec"

thereby overwriting the previous value of the data-element.

Each data-element with "last-is-best"-semantics in a PPort of a sender-component always has a current value. The initial current value of such a data-element can be defined through configuration of the VFB (see attribute "INIT\_VALUE" in Table [4.1](#page-0-0) and in Table [4.2\)](#page-0-0). The sending component can change the current value of the data-element,

When a data-element has "queued" semantics, the consecutive values produced by the sender are stored in a queue. The initial queue has length zero (no values are available). Each time the sender produces a new value, this value is added to the

A sending component does not know the identity and the number of receivers. Its behavior is independent of the presence or absence of receivers. Sender-receiver communication allows for a strong decoupling between sender and receiver. The sender just provides the information and the receivers decide autonomously when and how to use this information. It is the responsibility of the communication infrastructure to distribute the information. In certain cases, however, the sending application wants to be notified when the expected quality-of-service of the communication system between the sender and its receivers is known to be violated (see attribute "TRANSMISSION\_

**[EXP\_VFB\_00103]** dAt configuration time, it must be known for each data-element in a PPort or PRPort of a component, whether the component wants to be informed on

Table [4.1](#page-0-0) gives an overview of the communication attributes that a sender can use to control the behavior of the sender-receiver communication pattern. These attributes

Description

receiver side.

5

84 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

This attribute defines the initial value of the data-element, seen by all receivers of this data-element. This initial value can be overwritten by the attribute INIT\_VALUE on the

In case this feature is used, the sender can invalidate a data-element.

queue, until an arbitrary and configurable number of entries has been reached.

> not available

> not available

optional

TRUE

required

not available

optional

not available

not available

optional

optional

FALSE

4

machine.

receivers of the data-element.

semantics.

**Table 4.1: Communication Attributes for a Sender**

Details can be found in the "Software Component Template" [\[6\]](#page-144-6) and the "SWS RTE"

A receiver can access the value of each data-element defined in the Sender-Receiver

For a data-element that has "last-is-best" semantics, the receiver has access to the latest value of that data-element. Alternatively, the receiver is informed that the dataelement is "invalid" (in case the data-element supports this feature). The receiver may have access to the livelihood of the data-element, whether its value is valid or outdated. The livelihood is defined by configuring the VFB (see attributes "TIME\_FOR\_RESYNC"

**[EXP\_VFB\_00014]** dAt configuration time, the initial value of each last-is-best data-

85 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Note that the initial condition of a queued data-element is the empty queue.

Note that the initial mode is defined as part of the ModeDeclarationGroup.

The sending component is informed when the data has been sent correctly OR when the mode switch has been executed by the RTE. If the timeout occurs before this acknowledgement, the sender is informed of an infrastructure error.

When this parameter is TRUE, the data-element is queued (=used for "events"). When this parameter is false, the data-element has "last-is-best"

This attribute defines the size of the input queue of the of mode switch notifications to a mode

Normally, a sender must make an explicit function-call to send a data-element or change the current mode. "Implicit sending" means that a runnable can modify a data-element while it is running. After the runnable terminates, the RTE will make the latest value available to

MODE\_QUEUE\_LENGTH "queueLength" of Mode

IMPLICIT\_SEND "DataWriteAccess"

IS\_QUEUED "isQueued" in "Variable

TRANSMISSION\_ ACKNOWLEDGEMENT

[\[7\]](#page-144-7).

SwitchSenderComSpec

"Transmission Acknowledgement Request" with attribute "timeout" or "Mode SwitchedAckRequest" with attribute "timeout"

DataPrototype"

<span id="page-84-0"></span>**4.3.2 From the point of view of the receiver**

and "ALIVE\_TIMEOUT" in Table [4.2\)](#page-0-0).

Interface associated with the RPort of the receiving component.

element in a RPort or a PRPort of a component must be definedc

**[EXP\_VFB\_00015]** dThe current value of a data-element seen by a receiving component, when a sending-component has not provided a value, is the configured initial

**[EXP\_VFB\_00017]** dThe initial value of the receiving component can be "invalid" if the

**[EXP\_VFB\_00094]** dAt configuration time, it must be known for each last-is-best dataelement in a RPort or a PRPort of a component whether the component wants to get

**[EXP\_VFB\_00095]** dA receiver that gets informed of the livelihood of a data-element must configure the period of time between receptions. This threshold determines the

For a data-element that has "queued" semantics, the receiver has essentially one operation: to obtain the next data-element from the queue. In case the queue is empty, this fact is returned to the receiver. Otherwise, the next data-element value is read and taken from the queue (in other words, this is a "consuming read"). The capacity of the queue is defined by configuring the VFB (see attribute "RECEIVER\_QUEUE\_

**[EXP\_VFB\_00019]** dThe queue associated with a data-element with "queued" seman-

**[EXP\_VFB\_00021]** dAt configuration time, the size of the receiver's queue must be

**[EXP\_VFB\_00023]** dWhen the receiver's queue is full and a new value arrives, this

**[EXP\_VFB\_00024]** dThe receiver can be notified of "queue overflow" if it indicates that

Table [4.2](#page-0-0) gives an overview of the communication attributes that a receiver can use to control the behavior of the sender-receiver communication pattern. These attributes

86 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

tics is initially (before a sender has added values to the queue) emptyc

**[EXP\_VFB\_00020]** dLogically, the queue is located on the receiver's sidec

**[EXP\_VFB\_00022]** dThe receiver's queue has first-in first-out semanticsc

value of the RPort or PRPortc

data-element supports thisc

LENGTH" in Table [4.2\)](#page-0-0).

value is dropped ("queue overflow")c

it desires this notification at configuration timec

are defined at the level of a single data-element or mode-group.

knownc

informed of the livelihood of the data-elementc

livelihood of the data-element: actual or outdatedc

Kind of data-element or

event

not available

not available

not available

not available

not available

optional

TRUE

required

mode

not available

not available

not available

not available

not available

optional

not available

not available

modeGroup

data

optional

optional

optional

optional

optional

optional

FALSE

not available

A receiver can optionally specify its own initial value, which overrides the initial value of the sender.

The receiver can specify how it wants to respond when an invalid value for a data-element is

Time allowed for resynchronization of data values after current data is lost, e.g. after an ECU reset.

The receiver specifies the maximum period of time it may take to receive a data-element If the data-element is not received within

the defined period, the data-element is "outdated"

Normally, a runnable wishing to read a data-element needs to do this through an explicit call to the RTE. The "IMPLICIT\_RECEIVE" means that the runnable has access to the value of the data-element that was available at the time of the start of the runnable. It does not need to invoke an explicit API to fetch the latest data.

This implies that the receiving applications is notified by the RTE

data-element or a mode-switch is received. This implies that the receiving component does not need to poll but can wait for new data-elements or mode-changes.

When this parameter is TRUE, the data-element is queued (=used for "events"). When this parameter is false, the data-element has "last-is-best" semantics.

Received values are added to the end of the queue and values are read (consuming) from the front of the queue (i.e. the queue is first-in-first-out). If the queue is full and another data-item arrives this data item is discarded and the receiver is informed by error-handling mechanisms.

5

87 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

when a new value of a

received.

Attribute/Feature Name Attribute Value Description

" initValue" of "NonqueuedReceiver

"handleInvalid" in "NonqueuedReceiver

" resyncTime" of "NonqueuedReceiver

"aliveTimeout" of "UnqueudReceiver ComSpec"

"DataReceived Event" and "Swc ModeSwitchEvent"

"isQueued" in "VariableData Prototype"

queueLength of QueuedReceiver ComSpec

ComSpec"

ComSpec"

ComSpec"

IMPLICIT\_RECEIVE "dataReadAccess"

INIT\_VALUE

RECEIVE\_INVALID

TIME\_FOR\_RESYNC

ALIVE\_TIMEOUT

RECEIVE\_EVENT

IS\_QUEUED

LENGTH

RECEIVER\_QUEUE\_

optional

optional

optional

not available

not available

not available

4

value is

primitive type.

**Table 4.2: Communication Attributes for a Receiver**

Details can be found in the "Software Component Template" [\[6\]](#page-144-6) and the "SWS RTE"

The term multiplicity discussed in the following two sections applies to the connection multiplicity of a specific port to one or more other ports; it does not concern two distinct ports of a software component that are connected separately to two distinct ports of

Both types of sender receiver semantics (i.e. an interface with data-elements of "lastis-best" semantics or queued semantics), support either 1:n communication (1 sender and n receivers, with n ≥ 0) or n:1 communication (n senders and 1 receiver). The sender(s) own(s) the current value of the data-element. With last-is-best semantics the receiver(s) of the data always want(s) to have only the most recent value of the data. It is the responsibility of the communication system to ensure the availability of the correct value of the data-element on the receiver side. This is illustrated in Figure [4.2.](#page-88-0)

88 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Note that the initial condition of a queued data-element is the empty queue.

Note that the initial mode is defined as part of the ModeDeclarationGroup.

A data-element is only passed to the application if the value of the data-element passes the conditions of the filter. If a newly received value for a data-element does not pass the conditions of the filter, the

discarded (not added to queue for a queued receiver OR the current value of the data-element is not updated for a last-is-best receiver). The VFB provides the same filters as defined in ISO 17356-4 [\[14\]](#page-144-14). These filters can only be applied to data-elements that are of a

When using a parameter interface one can type the mechanism for access of the parameters. This will allow for precompile time and compile time optimization when dealing with fixed data exchange

Attribute " DataFilter" of "ReceiverCom

Spec"

FILTER

[\[7\]](#page-144-7).

SW\_IMPLEMENTATION\_

POLICY "swImplPolicy"

<span id="page-87-0"></span>**4.3.3 Multiplicity of sender-receiver**

another software component.

<span id="page-88-0"></span>**Figure 4.2: "last-is-best" semantics. The upper part of this figure shows the model view of "last-is-best" semantics. The lower part shows the implementation view of this**

From an implementation point of view, this could for example be realized by having the sender periodically broadcast the latest value of the data-element to its receivers. A second implementation could only communicate actual changes to the receivers.

With "queued" semantics and n:1 communication the queue is on the receiving side and several senders can add values for the data-element to the single receiver's queue. To avoid a further increase of the complexity of the VFB mechanisms all other commu-

**[EXP\_VFB\_00025]** dFor sender-receiver with data-elements with "last-is-best" semantics, both 1:n as well as n:1 communication (1 sender to multiple receivers) is possiblec

**[EXP\_VFB\_00026]** dFor sender-receiver with data-elements with "queued" semantics, both 1:n (1 sender to multiple receivers) and n:1 communication (multiple senders to 1

**[EXP\_VFB\_00120]** dFor sender-receiver with ModeDeclarationGroups, only 1:n (1

As a component can have an arbitrary number of ports, a single component can as-

89 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

nication scenarios like n:m (n, m > 1) are not possible.

**pattern.**

receiver) is possiblec

sender to multiple receivers) is possiblec

sume the role of sender and/or receiver.

<span id="page-89-0"></span>**4.3.4 Filtering between the sender and the receiver**

the receiver.

data-element).

be definedc

cific data-element.

onto the network (on the sending side).

The VFB supports the definition of an additional filter that sits between the sender and

A new value for a data-element is only passed to the application if the value passes the conditions of the filter. If a newly received value for a data-element does not pass the conditions of the filter, the value is rejected (not added to queue for a queued data-element) or the current value of the data-element is not updated (for a last-is-best

The filters supported by AUTOSAR are the same as the filters, defined in OSEK-COM V3.0.3. These filters can only be applied to data-elements that are of a primitive type.

**[EXP\_VFB\_00027]** dAt configuration time, the optional filter on the receiver's side must

In the VFB-model, such a filter can only be specified on the receiving side. This however, does not imply that the filtering should be implemented in the RTE on the receiving side. For example, consider the case that a receiving filter indicates that the receiver only wants to receive data-elements above a certain value, and that this is the only receiver hooked up to the sender over a network-connection. In that case a good implementation might decide to filter out the unnecessary values before they are sent

Within the scope of a single connector between a sender's PPort and a receiver's RPort, the VFB preserves the order of the consecutive changes to the value of a spe-

90 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**[EXP\_VFB\_00028]** dThe filter has the capabilities of the ISO 17356-4 [\[14\]](#page-144-14) filterc

<span id="page-89-1"></span>**4.3.5 Concurrency and ordering within a sender-receiver connector**

**Figure 4.3: concurrency and ordering within a sender-receiver connector**

In the case of a queued data-element, the receiver must see the consecutive queued values of the data-element in the same order as the order in which they were produced

In the case of "last-is-best" semantics, the semantics directly imply that "older" values

However, the VFB does not guarantee any ordering between changes to different data-

The VFB does not guarantee any ordering between mode switches of different Mode DeclarationGroups (even not within the same interface) or between different connec-

**[EXP\_VFB\_00029]** dWithin an individual sender-receiver connector, the VFB guaran-

A widely used communication pattern in distributed systems is the client-server pattern, in which the server is a provider of a service[1](#page-90-1) and the client is a user of a service. One simple example is the decoding of encrypted wireless key data (immobilizer, see

<span id="page-90-1"></span><sup>1</sup>Service in this chapter is a functionality which is offered by a certain AUTOSAR SW-component, the server, and which can be used by other AUTOSAR SW-component, the clients. It is not to be mixed up

91 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

with an AUTOSAR service, defined more precisely in Chapter [7,](#page-104-0) AUTOSAR Services.

elements (even not within the same interface) or between different connectors.

tees ordering in the changes made to an individual data-elementc

by one specific sender.

tors.

Figure [4.4\)](#page-91-0).

should never overwrite "newer" values.

<span id="page-90-0"></span>**4.4 Client-Server communication**

<span id="page-91-0"></span>**Figure 4.4: Example of a synchronous client-server communication: decoding of en-**

AUTOSAR defines a very simple, static n:1 client-server mechanism (n clients and 1

a composition of three components and two connections is visualized in the VFB View.

<span id="page-91-2"></span>**Figure 4.5: Client-server communication in the VFB View**

In this example, there are 2 assembly-connectors. They hook up the RPort of "Client 1" (respectively "Client 2") with the PPort of the server. Each port is associated with a client-server interface, which defines the operations that are made available by the

Each operation in such a client-server interface is associated with arguments, which are transported between the client and the server. These arguments are typed. The

<span id="page-91-1"></span><sup>2</sup>More complex client-server architectures might involve brokers that register services provided by servers and clients subscribing dynamically to certain services. To support the realization of such mechanisms, AUTOSAR could be extended by defining additional AUTOSAR Services (see Chapter [7,](#page-104-0) AU-

92 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

. Figure [4.5](#page-91-2) gives an example how client-server communication for

**crypted wireless-key data (immobilizer).**

server, with n ≥ 0)[2](#page-91-1)

server and used by the client.

TOSAR Services

type of an argument in an operation could be a simple elementary data-type (like an

**[EXP\_VFB\_00031]** dAt configuration time, for each operation in a client-server interface, the ingoing arguments, the returning arguments and their data-types must be

<span id="page-92-1"></span>**Figure 4.6: Client-server on the VFB (synchronous and asynchronous)**

<span id="page-92-0"></span><sup>3</sup>Details about the data-types supported by AUTOSAR in arguments can be found in [SW-C Template]

93 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

integer in a certain range or a boolean) or complex structures or arrays.[3](#page-92-0)

Figure [4.6](#page-92-1) illustrates the client-server mechanism through the VFB.

knownc

<span id="page-93-0"></span>**4.4.1 From the point of view of the client**

repeated an arbitrary number of times.

each outgoing argument defined for that operationc

error, an application-error or a valid server-responsec

value for each return-argument of the operationc

face of one of its RPortsc

cationc

The client initiates the client-server mechanism by requesting that the server performs a specific operation defined in the interface. The client thereby provides a value for each of the outgoing arguments defined for that operation in the Client-Server Interface.

Eventually, the client will either receive a valid response for the invocation or it will receive an error in response to the invocation of the operation. A valid response means that the server has executed the operation. In this case, the client receives a value for

In case the operations change the state of the server, they should be designed carefully, so that the client can put the server easily in a known state or can simply repeat the operation in case of an infrastructure error. A good rule is to make the operation "idempotent", which means that an operation (with specific arguments) can be

**[EXP\_VFB\_00032]** dA client can invoke an operation defined in a client-server inter-

**[EXP\_VFB\_00033]** dWhen invoking an operation, the client must provide a value for

**[EXP\_VFB\_00034]** dA client will receive exactly one response for each operation invo-

**[EXP\_VFB\_00035]** dThe response which the client receives can be an infrastructure-

**[EXP\_VFB\_00036]** dWhen the client receives a valid server-response, it obtains a

**[EXP\_VFB\_00037]** dAt configuration time, the possible application-errors that can be

**[EXP\_VFB\_00038]** dThe possible infrastructure-errors provided to the client as a pos-

94 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

returned by the server to the client for the operation must be knownc

sible response to a client invocation are standardized by AUTOSARc

Table [4.3](#page-0-0) shows the communication attributes of a client.

each return argument defined for the operation in the interface.

The developer of a client can choose how to interact with the server.

In case the CLIENT\_MODE is "asynchronous - wakeup\_of\_wait\_ point" the runnable invoking the operation is not blocked. A runnable can wait for the response (from the server or because of

In case the CLIENT-MODE is "asynchronous - activation\_of\_ runnable entity", the runnable invoking the operation is not blocked. When the response (from the server or an infrastructure error) is available, a runnable is started which can process the response of

Time in seconds before the server call times out and returns with an error message. How this infrastructure-error is reported depends on the call type (synchronous or asynchronous).

On server side, there is a queue with length n, consuming reading and first-in-first-out strategy. If the queue is full, and another request arrives, the new request is discarded and the client will

receive a "time-out" infrastructure error.

In case the CLIENT\_MODE is "synchronous", the runnable invoking the operation is blocked until either a response has been received from the server, an infrastructure error is returned or the

configured maximal blocking time expires.

an infrastructure error) in a wait-point.

Attribute Name Realization in software

CLIENT\_MODE

return-arguments.

QUEUE-LENGTH

is supported.

Attribute Name Realization in software

CompSpec

<span id="page-94-1"></span>**4.4.3 Multiplicity of client-server**

clients, 1 server) is supportedc

component template [\[6\]](#page-144-6)

Covered indirectly by the "SynchronousServerCallpoint", the "AsynchronousServer Callpoint" and the "Asynchronous ServerCallReturnsEvent"

TIMEOUT Attribute "timeout" of ServerCall Point

<span id="page-94-0"></span>**4.4.2 From the point of view of the server**

component template [\[6\]](#page-144-6)

Attribute "queuelength" of Server

Table [4.4](#page-0-0) shows the communication attributes of a server.

Description

the server

**Table 4.3: Communication Attributes for a Client**

A server waits for incoming invocations of operations from its clients. It performs the requested operation using the argument-values provided by the client. On finishing the execution of the requested operation, the server provides a value for each of the return-arguments to the client. In case the server encountered an error, it can alternatively return an application-error to the client instead of a set of values for the

Description

**Table 4.4: Communication Attributes for Server**

For client-server communication only "n:1"-communication (n clients, n>=0, 1 server)

**[EXP\_VFB\_00039]** dFor client-server communication, only n:1-communication (n

Each client RPort must be hooked up to exactly one connector, which links that RPort to exactly one PPort of a server. A PPort of a server on the other hand can be hooked up to an arbitrary number of client RPorts, i.e. none or more clients can invoke operations from the same server. The implementation of the client-server communication has to ensure, that the result of the invocation of an operation is dispatched to the correct

As a component can have an arbitrary number of ports, a single component can as-

A client is not allowed to invoke a specific operation on an RPort before the previous invocation of the same operation in the same RPort has returned (with either a valid

<span id="page-95-1"></span>**Figure 4.7: Concurrent invocation of the same operation is not allowed**

The client is however allowed to make an invocation of a different operation on the same RPort before the invocation of a first operation has returned. However, in this case, the VFB does not make any guarantees on the ordering of those invocations.

More specifically, it does not guarantee that the server sees the invocation of operations in the same order, as the order in which the client made those invocations. Similarly, there is no guarantee that the responses are made available to the client in any specific

Although ordering is not guaranteed, the implementation of the VFB must make it possible for a client to associate a response from a server (or from the infrastructure in case

96 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

order (for example, in the order in which the client invoked those operations).

<span id="page-95-0"></span>**4.4.4 Ordering and concurrency within a client-server connector**

response from the server or with an error). This is illustrated in Figure [4.7.](#page-95-1)

client.

sume the role of both client and server.

an infrastructure-error is returned) with the correct corresponding invocation made by

**[EXP\_VFB\_00040]** dA client is not allowed to invoke a specific operation on an RPort

**[EXP\_VFB\_00042]** dIt must be possible for a client to associate a response with the

**Figure 4.8: The VFB does not support ordering between different operations**

<span id="page-96-0"></span>**4.5 Remarks regarding the identification of communication part-**

One of the main goals of AUTOSAR is the transferability of AUTOSAR softwarecomponents and the possibility to integrate the same component in different systems. Therefore, the basic communication mechanisms must not depend on the identity of the communication partners. Which component communicates by which port to which other port of another component is specified by connectors in the VFB View and is not visible to a software-component. If a software-component does need to know the identity of a communication partner for specific communication scenarios the identifi-

97 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

before the previous invocation of the same operation has returnedc

correct corresponding invocation made by the clientc

the client.

**ners**

cation has to be done by the components itself on application level by using the general

By contrast, the unambiguous identification of communication partners, i.e. instances of components and their ports/interface elements, is necessary for the implementation

.

<span id="page-97-0"></span><sup>4</sup>For future extensions like "dynamic components" and "dynamic communication" communication

<span id="page-97-1"></span><sup>5</sup>For example, in client-server communication the result of the invocation of an operation has to be dispatched to the correct client, i.e. the client that invoked the service. Therefore, the identity of the client, i.e. AUTOSAR SW-component and the port, has to be known - at least at runtime - to the RTE

98 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

partners have to provide means to be identified on application level.

and the basic software.

.

AUTOSAR communication patterns[4](#page-97-0)

of the RTE and maybe for the basic software[5](#page-97-1)

<span id="page-98-0"></span>**5 Timing Extensions**

modeling time.

point in time.

chain events.

EventChains.

and linked to the different views.

The research field of real time systems offers a variety of timing models and specification techniques. This section just serves as a high level introduction to the "AUTOSAR Specification of Timing Extensions" [\[15\]](#page-144-15) and only has the intent to make the reader aware of a different and more detailed document which addresses the concerns of

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the event is the basic entity. It is used to refer to an observable behavior within a system (e.g. the activation of a RunnableEntity, the transmission of a frame etc.) at a certain

Having to deal with different abstraction levels and views, and in order to avoid semantic confusion with existing concepts, a new abstract type TimingDescriptionEvent is introduced as a formal basis for the timing extensions. Depending on the concrete model entity and the associated observable behavior, specific timing events are defined

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of interest. To relate timing events to each other, a further concept called TimingDescriptionEventChain is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow causes subsequent

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type TimingConstraint. These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of TimingDescriptionEvents and TimingDescription

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

99 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

<span id="page-98-1"></span>**5.1 Main Purpose of Timing Extensions for AUTOSAR**

<span id="page-99-0"></span>**5.2 Timing in different phases of the AUTOSAR methodology**

SwComponentTypes at VFB level.

Behavior of AtomicSwComponentTypes.

InternalBehavior of a single BswModuleDescription.

the development phase, which is associated with the view.

description of timing relevant information in AUTOSAR.

Several timing views can be applied in the different phases of the AUTOSAR methodology which provides several well defined process steps, and furthermore artifacts that are provided or needed by these steps. Five different timing views can be identified:

• **VfbTiming** - this view deals with timing information related to the interaction of

• **SwcTiming** - this view deals with timing information related to the SwcInternal

• **SystemTiming** - this view deals with timing information related to a System, utilizing information about topology, software deployment, and signal mapping.

• **BswModuleTiming** - this view deals with timing information related to the Bsw

• **EcuTiming** - this view deals with timing information related to the EcucValue

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

The "AUTOSAR Specification of Timing Extensions" [\[15\]](#page-144-15) provides a concept for the

100 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Collection, particularly with the EcucModuleConfigurationValues.

<span id="page-100-0"></span>**6 Interaction with hardware**

• Microcontroller peripherals

• Sensors and Actuators

The goal of this section is to focus on standardized interaction between application software-components and hardware via the Virtual Functional Bus. Hardware interaction means access to the following three kinds of hardware (see also Figure [6.1\)](#page-101-1):

Actuator and sensor hardware typically needs specialized software to provide an interface towards application software. This interface typically includes a software interface to read sensor values, functions to set an actuator, diagnostic interfaces etc. The integrator needs the flexibility to connect the sensors and actuators of his system to a

In some cases, even specialized hardware on the ECU is needed, and an interaction with that hardware is not possible over the standardized basic software. In those cases, complex drivers may be used to interact with this specific hardware. Complex drivers

Figure [6.1](#page-101-1) shows the typical conversion process from physical signals to software signals (e.g. car velocity) and back (e.g. car light). This interface architecture is taken

The best reuse potential (when all other integration requirements like performance

software-component and the application software-component

component and the application software-component

• if the µC changes, it is possible to reuse the ECU Abstraction, the sensor-actuator

• if the ECU changes, it is possible to reuse the sensor-actuator software-

• if the sensor or actuator changes, it is still possible to reuse the application

The various modules can be developed by different experts and/or companies (µC,

101 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-100-1"></span>**6.1 Introduction**

• ECU electronics

suitable ECU of his choice.

are supplier specific.

because of 2 reasons:

requirements are fulfilled):

software-component

ECU, Sensor/Actuator, Application)

<span id="page-101-1"></span>**Figure 6.1: Signal conversions between physical signals and software signals**

Access to the hardware is routed through the Microcontroller Abstraction Layer (MCAL)

MCAL is a hardware specific layer that ensures a standard interface to the components of the basic software. It manages the microcontroller peripherals and provides the components of the basic software with microcontroller independent values. MCAL implements notification mechanisms to support the distribution of commands, responses

to avoid direct access to microcontroller registers from higher-level software.

<span id="page-101-2"></span><sup>1</sup>Please consult [List of BSW Modules] for the actual hardware supported by AUTOSAR.

102 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-101-0"></span>**6.2 Microcontroller Abstraction Layer (MCAL)**

:

and information to different processes.

Among others it can include[1](#page-101-2)

• Digital Input/Output

• EEPROM

• FLASH

• Analog/Digital Converter

• Pulse Width (De)Modulator

• Capture Compare Unit

• Serial Peripheral Interface

The MCAL is available on each standard microcontroller.

The ECU Abstraction provides a software interface to the electrical values of any specific ECU in order to decouple higher-level software from all underlying hardware de-

Figure [6.2](#page-102-2) shows a typical example for the ECU abstraction. In this case the service "ECU\_Set\_I" is provided in 3 different ways on the ECU, but the SW-Interface is always

<span id="page-102-2"></span>**Figure 6.2: example "ECU\_Set\_I" for the ECU abstraction**

A sensor-actuator software-component is an atomic software-component that makes the functionality of a sensor or actuator usable for other SW-components. That means that the sensor-actuator software-component provides the application softwarecomponents an interface for the physical values of the sensors and actuators. A

103 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-102-1"></span>**6.4 Sensor-Actuator Software Component**

• Watchdog Timer

<span id="page-102-0"></span>**6.3 ECU Abstraction**

<sup>2</sup>C Bus

• I

pendencies.

the same.

sensor-actuator software-component is written for a concrete sensor or actuator and

The Complex Driver (CDD) allows direct access to the hardware in particular for re-

The Complex Driver is a loosely coupled container, where specific software implementations can be placed. The only requirement to the software parts is that the interface to the AUTOSAR world has to be implemented according to the AUTOSAR port and

The main task of the complex drivers is to implement complex sensor evaluation and actuator control with direct access to the µC using specific interrupts and/or complex

Further on the Complex Drivers will be used to implement drivers for hardware which

If for example a new communication system will be introduced in general no AUTOSAR driver will be available controlling the communication controller. To enable the communication via this medium, the driver will be implemented proprietarily inside the Complex Drivers. In case of a communication request via that medium the communication services will call the Complex Driver instead of the communication hardware abstrac-

Another example where non-standard drivers are needed is to support ASICs that

Last but not least the Complex Drivers are to some extend intended as a migration mechanism. Due to the fact that direct hardware access is possible within the Complex Drivers already existing applications can be defined as Complex Drivers. If interfaces for extensions are defined according to the AUTOSAR standards new extensions can be implemented according to the AUTOSAR standards, which will not force the OEM

104 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

uses the ECU abstraction interface.

µC peripherals (like PCP, TPU), e.g.

• incremental position detection

implement a non-standardized functionality.

or the supplier to reengineer all existing applications.

source critical applications.

interface specifications.

• injection control

tion to communicate.

• electric valve control

is not supported by AUTOSAR.

<span id="page-103-0"></span>**6.5 Complex Driver Component**

<span id="page-104-0"></span>**7 AUTOSAR Services**

how they can be represented graphically.

Application states or the Os start mode.

<span id="page-104-2"></span>**7.2 VFB Representation**

This section describes the handling of AUTOSAR services in the VFB view and defines

AUTOSAR services depict a hybrid concept composed of Basic Software Modules as well as of AUTOSAR Software Components. They provide standardized functionality of the particular ECU infrastructure (AUTOSAR BSW) for Application Software Com-

For the sake of simplicity sometimes the term "service" is used instead of the full term "AUTOSAR service". However, it has nothing to do with the service part of a client-

<span id="page-104-3"></span>**Figure 7.1: A software component accesses services of the Os**

Figure [7.1](#page-104-3) shows an example for requiring a service: the software component type ApplicationMonitor has a port typed with the interface OsService. Since this clientserver interface contains operations like GetActiveApplicationMode or GetApplication State, the software component ApplicationMonitor is able to query the Os about the Os

Figure [8.4](#page-114-0) shows another example: here, the software component has access to the

When it comes to model and configure AUTOSAR services main challenges are:

105 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

ECU state manager of the ECU Basic Software and its capabilities.

• the selection of appropriate communication paradigm,

• the fulfillment of prerequisites defined by RTE (see [\[7\]](#page-144-7))

<span id="page-104-1"></span>**7.1 Introduction**

ponents mapped onto it.

server interface.

• the platform dependent types

<span id="page-105-0"></span>**7.2.1 Selection of a communication mechanism**

has to be activated but no immediate answer is needed.

a specific graphical notation (see Section [3.3.1\)](#page-18-1) for ports.

components set the attribute ServiceNeeds to an appropriate value.

In general AUTOSAR services communicate via Standardized AUTOSAR Interfaces. On the VFB they are only visible at the software components requesting the services. The corresponding counterparts in the Basic Software are not visible on the VFB, but

The most natural way is a service offered to an AUTOSAR component via a provide port typed by a client-server interface: This acts just like a library call returning some data. The corresponding software component would then have a require port like in

A require port typed by a sender-receiver interface may be used instead, if a service

A service may also use a require port typed by a client-server interface in order to communicate with an AUTOSAR component. An example is a state manager, which may need an acknowledgement of an AUTOSAR component before it can change a

Instead of the previous case, a service may use the provide port typed by a senderreceiver interface to inform AUTOSAR components about e.g. state changes, if no

In general, the selection of the appropriate communication paradigm is use-case dependent. No general concept except the already defined rules is required. However, note that many services are already predefined by the module specifications of the

In the VFB view the usage of services by AUTOSAR components is modeled by using

The SWC-Template provides means to attribute the associated interfaces as well as the software components: interfaces mark the attribute isService as true, software

The examples shown in Figure [7.1](#page-104-3) and Figure [8.4](#page-114-0) point to a characteristic property of software components accessing specific AUTOSAR services. They can only be integrated onto those ECUs which provide the binding counterparts within the AUTOSAR

106 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Depending on the nature of the service, all kinds of ports are possible:

• the configuration

inherently present.

state.

the example shown in Figure [7.1.](#page-104-3)

immediate answer is needed.

<span id="page-105-1"></span>**7.2.2 Location of a Service**

Basic Software.

AUTOSAR Basic Software service layer.

This means that the implementation of a service must be located on the same ECU as the AUTOSAR component instance, which is using the service. This is required for good performance and reliability as well as for technical reasons. For example, a timer service is much easier to use locally on the same CPU. For that kind of services we

A direct communication from an application software component to a remote ECU's AUTOSAR service is not possible. On the other hand, the concept of application and vehicle mode management requires the distribution of mode requests from one mode requestor to the service of a Basic Software Mode Manager (BswM) on every ECU. To

The service proxy SW component is similar to an application SW component. But, the same service proxy SW component instance is copied during the system design to several ECUs while an application SW component instance is mapped to exactly one

As a consequence, a connection between an application software component and a service proxy SW component that is shown as 1:1 connection in the VFB will be a 1:n connection in the system. This allows the distribution of a request to several ECUs.

107 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

will have instances on different ECUs.

ECU in the system.

<span id="page-106-0"></span>**7.2.3 Distribution of Requests to Remote Services**

distribute the requests, service proxy SW components are used.

**Figure 7.2: Example of a Sender-Receiver Interface "ECUMCurrentMode" with a single**

Many data types within the Basic software are platform dependent to gain efficiency. For example: the type of IDs can depend on the entities to be handled within a specific

For source code integrated SW-C no problem occurs, because the type will be known at compile time. For SW-C integrated as object code a problem might occur, because the assumed type during compilation of the SW-C might differ from the type assumed

The solution to this problem is currently that at least parts of SW-C's have to be recompiled after the contract phase although they should be integrated as object code. The integrator in this case has to define the appropriate types and provide the appropriate header file to the suppliers of basic software and application software components.

108 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

ECU, which would restrict the reusability of application software components.

by the basic software modules during their compilation.

**ModeDeclarationGroup**

<span id="page-107-0"></span>**7.2.4 Platform dependent types**

This results in the restriction that code optimizations within the SW-C and the basic software shall not rely on specific platform dependent types, e.g., the size of data

As most parts of the Basic Software, a service may offer static configuration parameters (i.e. configuration parameters to be defined prior to compile time) in order to be implemented efficiently, e.g. by keeping memory usage low. In many cases these configuration parameters will depend on the number and type of AUTOSAR components by which the service will be used. In these cases at least parts of the software for AU-TOSAR services on a specific ECU have to be recompiled at system integration time.

However, this configuration is not part of the VFB view. A good overview of the necessary configuration process needed for AUTOSAR services is given in the "Software

109 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

types may vary between different platforms.

Component Template" specification [\[6\]](#page-144-6).

Appropriate processes and tools for this have to be specified.

<span id="page-108-0"></span>**7.2.5 Configuration**

<span id="page-109-0"></span>**7.3 List of Services**

AUTOSAR services of the following BSW modules are available:

• Diagnostic Communication Manager for SAE J1939 - J1939Dcm

110 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

• Basic Software Mode Manager - BswM

• Diagnostic Communication Manager - Dcm

• Secure Onboard Communication - SecOC

• Request Manager for SAE J1939 - J1939Rm

• Synchronized Time-Base Manager - StbM

• Communication Manager - ComM

• Crypto Service Manager - Csm

• Diagnostic Event Manager - Dem

• Diagnostic Log and Trace - Dlt

• Diagnostic over IP - DoIP

• NVRAM Manager - NvM

• Operating System - Os

• Watchdog Manager - WdgM

• ECU State Manager - EcuM

• Default Error Tracer - Det

<span id="page-110-0"></span>**8 Mode Management**

triggered by other components.

Ergo, AUTOSAR needs to support

• The definition of modes

different modes

<span id="page-110-2"></span>**8.2 Defining modes**

**ModeDeclarationGroup**

bus.

Group".

mode.

Most software components possess specific runnables for initialization, for finalization and for an operational or run mode. The behavior of certain software components might depend in even more complex ways on some system modes. As these components typically do not change their modes themselves, they need to react to mode changes

• Communication mechanisms that allow components (including AUTOSAR ser-

• Scheduling mechanisms that allow components to specify how they behave in

This section briefly describes the generic mechanisms provided by AUTOSAR to support this. These generic mechanisms can then be applied to typical automotive usecases, such as changes in the ECU's power-state or in the mode of the communication

In AUTOSAR the mode switch notification mechanism is used to exchange modes between components. A mode switch interface includes a so called "ModeDeclaration

Figure [8.1](#page-110-3) shows an example of the definition of the mode switch interface "ECUMCurrentMode" containing a single reference to the ModeDeclarationGroup "ECUMMode".

<span id="page-110-3"></span>**Figure 8.1: Example of a Sender-Receiver Interface "ECUMCurrentMode" with a single**

The ModeDeclarationGroup is a set of ModeDeclarations. Within the definition of the group, one ModeDeclaration describes the initial mode that is assumed at startup. For example, for the case of the ECU power state, the ModeDeclarationGroup "ECUM-Mode" could define the group of modes named { STARTUP\_SHUTDOWN, RUN, POST\_RUN, SLEEP, WAKE\_SLEEP }, with STARTUP\_SHUTDOWN as the initial

111 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

vices) to exchange information about modes and mode-changes

<span id="page-110-1"></span>**8.1 Introduction**

The modes are mutually exclusive: at run-time, there is always one active mode in a ModeDeclarationGroup. The initial mode of a ModeDeclarationGroup is active before

**[EXP\_VFB\_00115]** dThere shall be exactly one active mode for each ModeDeclaration

**[EXP\_VFB\_00116]** dAt configuration time, the initial mode of each ModeDeclaration

**[EXP\_VFB\_00112]** dAt configuration time, it is known which ModeDeclarationGroup a

**[EXP\_VFB\_00114]** dAt configuration time, the modes of each ModeDeclarationGroup

There will be software-components that have PPorts typed by mode switch interfaces. The components that provide these interfaces set the current mode within the group

The counterparts of the "mode-managers" are components whose behavior depends on the current mode. These modules have RPorts typed by the same interface. If the corresponding PPorts and RPorts are connected via a connector, these components are informed about mode-switches and the current mode set by the mode-manager. Figure [8.2](#page-112-0) shows an example of this for the case that the mode-manager is an AU-

112 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

TOSAR Service. This figure is an extract out of the example of Figure [3.13.](#page-61-0)

Modes are transmitted via the mode switch notification mechanism.

any mode switches occurred.

mode switch interface containsc

in a mode switch interface are knownc

<span id="page-111-0"></span>**8.3 Communicating modes**

and are therefore called "mode-managers".

Group in a mode PPort of a componentc

Group in a mode switch interface is knownc

<span id="page-112-0"></span>**Figure 8.2: Example of a the communication of a mode from the "ECU State Manager"**

For mode switch interfaces, only 1:n communication (1 mode manager and n mode users, with n ≥ 0) is possible. The single mode manager owns the current mode of the ModeDeclarationGroup. The users are informed of any mode switch of the manager.

For the mode managers of the AUTOSAR basic software, there is typically for each mode switch based service also a sender receiver based service to request a mode. E.g., for each ComM user one mode switch interface indicates the currently available communication mode and a sender receiver interface is used to request the desired communication mode. In this pattern there is usually one mode requestor that is at the

113 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

same time a mode user. Figure [8.3](#page-113-2) shows this pattern for the ComM.

**Service-component to an application software-component**

<span id="page-113-2"></span>**Figure 8.3: Example of a the communication of a mode from the "ECU State Manager"**

Due to the strong synchronization between a mode manager and the mode users, mode switch communication is only supported in ECU local communication. For a mode management that spans several ECUs, a communication pattern including service software proxy components for the distribution of mode requests and the BswM

Entering and leaving modes is initiated by a mode manager. A mode manager might for example be the Communication Manager, the ECU State Manager, or an application mode manager. An application mode manager is a software-component that provides

Such a mode manager contains a PPort typed by a mode switch interface which references the appropriate ModeDeclarationGroup. The state of the mode managers will

Optionally, a mode manager can have an RPort typed by a sender receiver interface with a data element that is mapped to the same ModeDeclarationGroup to receive

Some software components need to be capable of reacting to state changes issued by mode managers and adapt their behavior to the new situation. Such software-

114 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

for the switching of modes on each ECU is recommended (see Section [7.2.3\)](#page-106-0).

<span id="page-113-0"></span>**8.4 Mode-managers: components that control modes**

be sent to other component using sender-receiver communication.

**Service-component to an application software-component**

the service of switching modes.

mode requests from a mode requestor.

<span id="page-113-1"></span>**8.5 Components that depend on modes**

components include an RPort typed by a mode switch interface which references the

Figure [8.4](#page-114-0) shows an example whereby the mode switch interface "EcuMCurrentMode" is used to type the RPort "ecuMode" of the component "SeatHeatingControl". As the interface contains the ModeDeclarationGroup "ECUMMode", this indicates that the component "SeatHeatingControl" wants to be notified through its port "ecuMode" whenever there is a change in the "ECUMMode" (this could for example be the current mode of the ECU on which the component runs). The component could disable the execution of certain runnables during the mode STARTUP\_SHUTDOWN and start initialization

<span id="page-114-0"></span>**Figure 8.4: Example showing the use of the mode switch Interface "ECUMCurrentMode"**

**[EXP\_VFB\_00117]** dAt configuration time, it must be known which mode switches, the receiver of a ModeDeclarationGroup in a mode switch interface wants to be informed

**[EXP\_VFB\_00119]** dThe transition of modes received from the same ModeDeclaration Group instance of a mode manager shall be perceived synchronously by all mode

115 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**to type the Port "ecuMode" of the component "SeatHeatingControl"**

ofc

usersc

appropriate ModeDeclarationGroup.

runnables on the transition to the mode RUN.

Since the behavior of an atomic software component is mainly determined by its set of runnables, the component can specify its reaction to mode changes at the level of runnables: the component can specify that certain runnables are called when mode-

116 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

switches occur or that certain runnables only run in specific modes.

<span id="page-116-0"></span>**9 Port Groups**

ponents and sub-components.

A port group has the following features:

from the VFB model automatically.

partially overlapping port groups.

**deactivated during PowerSave mode.**

• aggregated to a software component type

There is a natural hierarchical grouping of ports given by the aggregation of port prototypes in software components. In addition, AUTOSAR supports alternative grouping of ports according to other aspects of the vehicle system software. This is expressed by port groups. The main use case for port groups is to express the required communication resources during a certain mode of operation like a limp home mode or a diagnostic mode. These modes are usually orthogonal to the decomposition in com-

• list of require and provide port prototypes of the software component

• reference to the sub component port groups that are merged into the port group.

As a practical use case, a port group can reflect a ComM user in the VFB. The configuration of communication channels associated with a ComM user can be extracted

There can be independent mode managers for terminal clamp control, for power saving, for diagnostic mode, etc. Each of these mode mangers can also have independent

**Figure 9.1: Example of the use of port groups 'PowerSave' that denote ports that are required during a PowerSave mode. Not required communication resources could be**

<span id="page-117-0"></span>**10 Measurement and Calibration**

the development process until near completion.

AUTOSAR provides two mechanisms for calibration:

and connector-mechanisms

<span id="page-117-2"></span>**10.1.1 Port-based calibration**

<span id="page-117-1"></span>**10.1 Calibration**

component.

software component.

interface.

able.

In embedded automotive software design, measurement means "monitoring" of ECU internal signals, state variables and intermediate data. It's realized by reading content of memory cells of a running ECU. In AUTOSAR such data is referred to as measur-

"Calibration" means the manipulation of particular calibration parameters. In general, a calibration parameter characterizes the dynamics of a control algorithm. From a software implementation point of view it is a variable with read-only access during the normal operation of an ECU. Since the calibration parameter can be set by the calibration system, it is possible to manipulate and readjust the determining factors of closed or open control loop algorithms. Thus, calibration plays an important role during

• Port-based calibration (based on the Parameter Software Components): this mechanism is explicitly visible on the VFB and reuses the already described port-

• Private calibration parameters: these reside within an atomic software-

This mechanism builds upon the common VFB patterns in the following way:

A component requiring calibration parameters defines an RPort typed by a parameter

The components that contain the actual values of the calibration parameters are called "parameter software components". In contrast to normal software-components, parameter software components do not possess an internal behavior but are simple containers that provide (calibration) parameters. They do this through a PPort typed by a compatible parameter interface. Note that the parameter interface as well as the parameter software components are also used for fixed data exchange and not just used for calibration. The "implementation policy" of the elements on the port interface determines if it is fixed, const or variable data that is being accessed from the parameter

The fact that a component is calibrated by a specific parameter software component is expressed through a connector between the corresponding ports. The calibration

data is made available via the provide port of the parameter software component to a corresponding require port of any software component (compatibility rules do apply).

Since in this model the parameters are visible on the virtual bus, parameter software

Depending on whether the corresponding components are instantiated or not, several

Figure [10.1](#page-118-2) shows the simplest case, where a software component has access to a particular set of calibration parameters by 'receiving' them via a connection from a

<span id="page-118-2"></span>**Figure 10.1: A software component has access to a calibration parameter encapsulated**

It should be noted here that the parameter software components and software components connected are residing per se on the same ECU. Actually, the parameter software components are only representing memory containing the encapsulated (calibra-

Figure [10.2](#page-119-0) and Figure [10.3](#page-120-1) depict the case, where several software components (instances) of the same or of different component-type have access to the same set of

119 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-118-1"></span>**10.1.1.2 Multiple instantiation of the involved software components**

components are the way to express public calibration parameters.

<span id="page-118-0"></span>**10.1.1.1 Pure single instantiation**

**in a parameter software component**

tion) parameter.

(calibration) parameters.

providing parameter software component.

different cases can be distinguished, described in the following sections.

<span id="page-119-0"></span>**Figure 10.2: Two software components of the same type access the same calibration**

Since the (calibration) parameters need to reside on the same ECU as the software component accessing them, the parameter software component needs to be duplicated if the different software component instances are mapped onto different ECUs (see

120 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**parameter encapsulated in a parameter software component**

Figure [10.3\)](#page-120-1).

<span id="page-120-1"></span>**Figure 10.3: Two software components of the same type have access to a calibration parameter encapsulated in a parameter software component but the software components**

Figure [10.4](#page-121-2) shows a configuration, where different software component instances need

Here, it is only required - as explained above - that connected instances of calibration and software components are integrated on the same ECU. Beyond it, the different

121 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-120-0"></span>**10.1.1.3 Multiple instantiation of the involved calibration components**

to access different sets of the same type of calibration parameter.

instances can reside on a single or different ECUs.

**are mapped onto different ECUs**

<span id="page-121-2"></span>**Figure 10.4: Two software components of the same type have been assigned different**

The private calibration mechanism is based on parameters that are private and internal to a software component. From the software component implementation point of view a calibration parameter is a variable with only read-access during the normal operation of the ECU. A calibration parameter can be defined per instance of a software component (perInstanceParameter) or can be shared between all instances of a software

Calibration parameters are not visible per se on the virtual functional bus, since it is considered an element associated to an internal behaviour of a software component.

Unlike the structure of software components and compositions which is considered to be specified during system design, the internal behaviour can be defined later in time when particular software components are supplied. With this respect the visibility of the private calibration parameters is rather a function of time, depending on who assigns

In AUTOSAR systems, only actual instances of the following prototypes if marked as

122 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

• VariableDataPrototypes enclosed in a sender-receiver interface

**instances of the same Parameter Software Component Type**

<span id="page-121-0"></span>**10.1.2 Private calibration**

component (sharedParameter).

them when.

<span id="page-121-1"></span>**10.2 Measurement**

measurable can be monitored:

Communication between AUTOSAR SW-Components:

• Arguments of ClientServerOperations enclosed in a client-server interface

• Content of InterrunnableVariables which are used for communication between

123 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

AUTOSAR SW-Component internal:

Runnables of one AUTOSAR SW-Component.

<span id="page-123-0"></span>**11 VFB Features and Profiles**

The idea of identifying features and profiles on VFB level came from the fact that there are many mechanisms on the RTE and communication paradigms between SW-Cs. The resulting tables of RTE/VFB features enhance the documentation of RTE/VFB mechanisms to have a high level means to characterize SW-Cs, ECU platform or even

The integration effort of SW-Cs into given platforms depends on which features are used. In case SW-Cs have to be integrated into a given system where design decisions like scheduling are already made and implemented in CDDs or other SW-Cs, integrating SW-Cs that use certain RTE features might even lead to a contradiction.

These tables can support discussions of integration projects in supplier - OEM collaboration in an early project stage. Here they characterize the bundle of SW-Cs that have to be integrated into an ECU or to identify the integration capability of a given system.

On the other hand, SW-C code generators and other tools supporting AUTOSAR methodology might support only a subset of VFB and RTE features. The supported features may be even configurable to be or not to be used in project context. Also these subsets of features are worth to be characterized with this approach to simplify

The tables provided also serve to define reduced feature sets (so called VFB/RTE profiles), which can also be applied in different projects or SW-C integration scenarios. The definition of these profiles as reduced feature sets is up to the different partners and not part of the standard. These profiles will probably be OEM, supplier and even

Note that this approach is intentionally different and more fine-grained than the "Feature Specification of the BSW Architecture and the RTE" document, but focuses on

The features are described in the tables below. They result from real project experience and forecast of application SW-Cs to be shared. Thus, they can serve as a basis and

A table entry i.e. a VFB feature is a single aspect of functionality on VFB/RTE level

124 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

can be extended by partners in a feature/profile based technical discussion.

relevant from a single ECU's perspective that have major influence on

This means which features on VFB level a given ECU can support.

<span id="page-123-1"></span>**11.1 Motivation and Introduction**

tool capabilities.

domain specific.

<span id="page-123-2"></span>**11.2 Feature tables**

• SW-C complexity,

• integration effort,

VFB only."

software sharing and integration.

• architectural effort, and

<span id="page-124-0"></span>**11.2.1 Intra-ECU features**

ECU table.

• compatibility with decisions taken in ECU design.

*R 1 SENDER-REICEIVER IMPLEMENTATION DATA TYPE*

R 1.1 PRIMITIVE VALUE, DATA\_REFERENCE,

*R 2 SENDER-RECEIVER COMMUNICATION*

The tables distinguish between INTRA-ECU (number R) and INTER-ECU (number E) aspects. The separation of inter-ECU communication (RTE with COM Stack) from the other RTE features was found to be useful due to their different nature in technical realisation. Inter-Partition aspects are also covered in the partition part of the Intra-

Note that features can be used to describe single SW-Cs but mainly have the focus to describe the whole "subsystem" mapped to a particular ECU in a SW sharing project.

FUNCTION\_REFERENCE

R 1.2 COMPLEX STRUCTURE, ARRAY, UNION Structures, Unions or arrays are used as

R 1.3 DYNAMIC VARIABLE\_LENGTH *SwBaseType* with *category = VARIABLE\_*

R 2.1 Data (Last-is-best) *VariableDataPrototypes* configured with *sw*

R 2.2 Data (Last-is-best) INIT value *PPortPrototype/RPortPrototypes*

R 2.3 Data (Last-is-best) Invalidation *SenderReceiverInterfaces* used by *Port*

R 2.4 Data (Last-is-best) Filter *RPortPrototypes* configured with *Filter*

R 2.5 Data (Last-is-best) Alive Timeout One or more *RPortPrototype* configured with

5

125 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**Informal "Category" CATEGORY Refinements of the feature description in**

**Semantics Feature Refinements of the feature description in**

**SWC terms**

Communication.

**SWC terms**

*keep* or *replace*.

are used.

category "VALUE", "DATA\_REFERENCE" or

Sender-Receiver Communication is used

category for *ImplementationDataType* for Sender-Receiver Communication

*LENGTH* are used for Sender-Receiver

*ImplPolicy* = Standard are used in S/R *Port Prototypes' SenderReceiverInterface*

*Prototype* are configured with *handleInvalid* attribute of the *InvalidationPolicy* is set to

attributes in *NonqueuedReceiverComSpec*

*AliveTimeOut* attribute greater than 0 in *NonqueuedReceiverComSpec*

configured with *InitValue* attribute in the *NonqueuedSenderComSpec*, *Nonqueued ReceiverComSpec* or at corresponding *VariableDataPrototypes* are used.

"FUNCTION\_REFERENCE" for *ImplementationDataType* for

Attribute *TransmissionAcknowledgment*

One or more *RPortPrototype* configured with Attribute *HandleNeverReceived* = *TRUE* in

One or more *RPortPrototype* configured with

*DataReadAccess / DataWriteAccess* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteCoherentAccess* set to "TRUE" (i.e.

*DataReadAccess / DataWriteAccess* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteImmediateBufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit read/write access)

*Prototype* configured with Attribute *handle OutOfRange* (value must be different that *NONE*) of the respective *SenderComSpec*

*Prototype* configured with Attribute *usesEnd ToEndProtection = TRUE* in the *Receiver ComSpec* and/or *SenderComSpec*.

*Interface* is configured with *swImplPolicy =*

*TriggerRef* to a *DataReceivedEvent* is

*Prototype* configured with Attribute *handle OutOfRange* attribute in the respective *SenderComSpec* or *ReceiverComSpec*.

*Prototype* configured with Attribute *usesEnd ToEndProtection = TRUE* in the *Receiver ComSpec* and/or *SenderComSpec*.

as *primitive* (implementation data type of category "value") *VariableDataPrototype* and used in a *SwcInternalBehavior*.

*Request* in *SenderComSpec*.

*NonqueuedReceiverComSpec*.

Attribute *enableUpdate = true* in *NonqueuedReceiverComSpec*.

least in one *RunnableEntity*.

at least in one *RunnableEntity*.

Coherency groups are defined)

or *ReceiverComSpec*.

*Queued*

used.

**SWC terms**

4 R 2.6 Data (Last-is-best) Acknowledgement One or more *PPortPrototype* configured with

R 2.9 Data (Last-is-best) Explicit access (Read/Write API) *DataReceivePoint / DataSendPoint* exist at

R 2.10 Data (Last-is-best) Implicit access (IRead/Iwrite) *DataReadAccess / DataWriteAccess* exist

semantics: coherency groups

semantics: Immediate buffer

R 2.13 Data (Last-is-best) Handle out of range One or more *RPortPrototype / PPort*

R 2.14 Data (Last-is-best) End to end protection One or more *RPortPrototype / PPort*

R 2.15 Event (queued) *VariableDataPrototype* in *SenderReceiver*

R 2.16 Event (queued) Blocking Receive Attribute *WaitPoint* in a *RunnableEntity* with

R 2.17 Event (queued) Handle out of range One or more *PPortPrototype / RPort*

R 2.18 Event (queued) End to end protection One or more *PPortPrototype / RPort*

**Access Feature Refinements of the feature description in**

R 3.1 EXPLICIT PRIMITIVE DATA A *explicitInterRunnableVariable* is declared

5

126 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

R 2.7 Data (Last-is-best) NeverReceived indication (Rcv

R 2.8 Data (Last-is-best) Enableupdate indication (Rcv

R 2.11 Data (Last-is-best) Implicit access with special

R 2.12 Data (Last-is-best) Implicit access with special

*R 3 INTER-RUNNABLE VARIABLE*

Side)

Side)

update

as *complex* (implementation data type of category "array", "structure" or "union") *VariableDataPrototype* and used in a *Swc*

as *primitive* (implementation data type of category "value") *VariableDataPrototype* and used in a *SwcInternalBehavior*.

as *complex* (implementation data type of category "array", "structure" or "union") *VariableDataPrototype* and used in a *Swc*

the corresponding *ServerRunnableEntity* is configured with attribute *"canBeInvoked*

the corresponding *ServerRunnableEntity* is configured with attribute *"canBeInvoked*

the corresponding *ServerRunnableEntity* applies *ExclusiveAreas* (runsInside ExclusiveArea or canEnterExclusiveArea)

the corresponding *ServerRunnableEntity* is

An *AsynchronousServerCallPoint* and corresponding *AsynchronousServerCall ResultPoint* exists but no correspnding *AsynchronousServerCallReturnEvent*

An *AsynchronousServerCallPoint* and corresponding *AsynchronousServerCall ResultPoint* exists and a corresponding *AsynchronousServerCallReturnEvent* triggers a runnbable but no *WaitPoint*

An *AsynchronousServerCallReturnEvent* exists and a *WaitPoint* references it.

A *PortAPIOption* is configured with attribute *portArgValue* in a *SwcInternalBehavior*.

An *AsynchronousServerCallPoint* with

attribute *TimeOut* > 0 exists.

*InternalBehavior*.

*InternalBehavior*.

**SWC terms**

*Concurrently = true"*

*Concurrently = false"*

not in the same RTE partition.

attribute *TimeOut* > 0 exists.

exists.

references it

4 R 3.2 EXPLICIT COMPLEX DATA A *explicitInterRunnableVariable* is declared

R 3.3 IMPLICIT PRIMITIVE DATA A *implicitInterRunnableVariable* is declared

R 3.4 IMPLICIT COMPLEX DATA A *implicitInterRunnableVariable* is declared

R 4.1 Synchronous Reentrant server A *SynchronousServerCallPoint* exists and

R 4.2 Synchronous Non-reentrant server A *SynchronousServerCallPoint* exists and

R 4.3 Synchronous Exclusive areas A *SynchronousServerCallPoint* exists and

R 4.4 Synchronous Cross Partition A *SynchronousServerCallPoint* exists and

R 4.5 Synchronous With timeout A *SynchronousServerCallPoint* with

poll (no ASYNCHRONOUS\_ SERVER CALL\_RETURNS

poll (with ASYNCHRONOUS\_ SERVER CALL\_RETURNS

127 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

EVENT Re)

EVENT Re)

Result

Waitpoint)

**Semantics Feature Refinements of the feature description in**

*R 4 CLIENT-SERVER COMMUNICATION*

R 4.6 Asynchronous Clients uses Rte\_Result API to

R 4.7 Asynchronous Clients uses Rte\_Result API to

R 4.8 Asynchronous with WaitPoint i.e. blocking Rte\_

R 4.9 Asynchronous with Timeout (also without

ARGUMENT VALUES

R 4.10 PORT-DEFINED

**Semantics Feature Refinements of the feature description in**

R 5.1 External Trigger Non Queued *Portinterface* typed by *TriggerInterface* with

R 5.2 External Trigger Queued *Portinterface* typed by *TriggerInterface* with

R 5.3 Inter runnable Trigger Non Queued *InternalTriggeringPoint* configured with *sw*

R 5.4 Inter runnable Trigger Queued *InternalTriggeringPoint* configured with *sw*

R 6.1 RE Activation TIMING\_EVENT A *TimingEvent* references a *Runnable*

R 6.5 RE Activation OPERATION\_INVOKED\_EVENT An *OperationInvokedEvent* references a

R 6.6 RE Activation MODE\_SWITCH\_EVENT A *ModeSwitchEvent* references a *Runnable*

R 6.2 RE Activation DATA\_RECEIVED\_EVENT A *DataReceivedEvent* references a

R 6.3 RE Activation DATA\_RECEIVED\_ERROR\_

R 6.4 RE Activation DATA\_SEND\_COMPLETED\_

R 6.7 RE Activation MODE SWITCH ACK EVENT with

R 6.8 RE Activation MODE SWITCH ACK EVENT

R 6.9 RE Activation ASYNCHRONOUS\_SERVER

R 6.11 RE Activation DATA\_WRITE\_COMPLETED\_

R 6.12 RE Activation EXTERNAL\_TRIGGER\_

EVENT

EVENT

Timeout

EVENT

without Timeout

CALL\_RETURNS EVENT

OCCURED\_EVENT

R 6.10 RE Activation BACKGROUND\_EVENT An *BackGroundEvent* references a

5

128 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**Reaction Event Type Refinements of the feature description in**

**SWC terms**

**SWC terms**

*DataReceivedEvent*.

*DataReceivedErrorEvent*.

*DataSendCompletedEvent*.

*RunnableEntity*.

*Entity*.

*Entity*.

*triggers* configured with *swImplPolicy = Standard* referenced by an *External*

*triggers* configured with *swImplPolicy = Queued* referenced by an *External TriggeringPoint* are used

*RunnableEntity*, a required *VariableData Prototype* but no *WaitPoint* references the

A *DataReceivedErrorEvent* references a *RunnableEntity*, a required *VariableData Prototype* but no *WaitPoint* references the

A *DataSendCompletedEvent* references a *RunnableEntity*, a required *VariableData Prototype* but no *WaitPoint* references the

A *ModeSwitchAckEvent* references a *RunnableEntity*, a *ModeDeclarationGroup Prototype* and the Attribute *ModeSwitched*

A *ModeSwitchAckEvent* references a *RunnableEntity*, a *ModeDeclarationGroup Prototype* and the Attribute *TimeOut* in *ModeSwitchedAckRequest* is configured in

An *AsynchronousServerCallReturnsEvent*

A *DataWriteCompletedEvent* references a *RunnableEntity*, a provided *VariableData Prototype* but no *WaitPoint* references the

*AckRequest* is not configured in *NonqueuedSenderComSpec*.

*NonqueuedSenderComSpec*.

references a *RunnableEntity*.

*DataWriteCompletedEvent*.

An *ExternalTriggerOccurredEvent* references a *RunnableEntity*.

*RunnableEntity*.

*ImplPolicy = Standard* are used

*ImplPolicy = Queued* are used

*TriggeringPoint* are used

*R 5 TRIGGER COMMUNICATION*

*R 6 RTE EVENTS*

An *InternalTriggerOccurredEvent* references a *RunnableEntity*.

An *SwcModeManagerErrorEvent* references a *RunnableEntity*.

*DataReceivedEvent*.

*CallReturnsEvent*

one *WaitPoint*

**SWC terms**

or *readWrite*.

*readWrite*.

*readOnly*.

*readWrite*.

or *readWrite*.

*Write*.

*DataSendCompletedEvent*.

*RunnableEntity* and a required *Variable DataPrototype*. A *WaitPoint* references the

A *DataSendCompletedEvent* references a *RunnableEntity* and a provided *Variable DataPrototype*. A *WaitPoint* references the

An *AsynchronousServerCallReturnsEvent* references a *RunnableEntity* and a *Wait Point* references the *AsynchronousServer*

*RunnableEntity*, a *ModeDeclarationGroup Prototype* and the Attribute *Transmission Acknowledge* is configured in *Nonqueued SenderComSpec*. One *WaitPoint* references the *ModeSwitchAckEvent*.

A timout attribute > 0 is specified for at least

*DataPrototype* used in an interface of a sender-receiver port and is set to *readOnly*

*VariableDataPrototype* in the role *implicit InterRunnableVariable* or *explicitInter RunnableVariable* and is set to *readOnly* or

*VariableDataPrototype* used in an *NvData Interface* of a non volatile port of a *Sw ComponentPrototype* is set to *readOnly* or

*VariableDataPrototype* in the role *arTyped PerInstanceMemory*and is set to *readOnly*

One *swCalibrationAccess* exists for a *VariableDataPrototype* in the role *ramBlock* of a *NvBlockSwComponentType's NvBlock Descriptor* and is set to *readOnly* or *read*

*ArgumentDataPrototype* used in an interface of a *client-server* port and is set to

4

R 6.14 RE Activation INIT\_EVENT An *InitEvent* references a *RunnableEntity*.

R 6.16 Wakeup of Waitpoints DATA\_RECEIVED\_EVENT A *DataReceivedEvent* references a

CALL\_RETURNS EVENT

R 6.19 Wakeup of Waitpoints MODE\_SWITCH\_ACK\_EVENT A *ModeSwitchAckEvent* references a

**Feature Sub-feature Refinements of the feature description in**

R 7.1 Measurement Port-to-Port S/R communication A *swCalibrationAccess* exists for a *Variable*

R 7.2 Measurement IRV One *swCalibrationAccess* exists for a

R 7.3 Measurement Port-to-Port C/S communication A *swCalibrationAccess* exists for an

R 7.4 Measurement Non-volatile data communication One *swCalibrationAccess* exists for a

R 7.5 Measurement PIM One *swCalibrationAccess* exists for a

5

129 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

OCCURED\_EVENT

ERROR\_EVENT

EVENT

R 6.13 RE Activation INTERNAL\_TRIGGER\_

R 6.15 RE Activation SWC\_MODE\_MANAGER\_

R 6.17 Wakeup of Waitpoints DATA\_SEND\_COMPLETED\_

R 6.18 Wakeup of Waitpoints ASYNCHRONOUS\_SERVER

R 7.6 Measurement RAM Block of a NV Block SW-C

Type

R 6.20 Wakeup of Waitpoints with timeout

*R 7 MEASUREMENT & CALIBRATION*

A *ParameterDataPrototype* is attached to a *SwcInternalBehavior* in *sharedParameter*

used as a *SwComponentPrototype* within a *CompositionSwComponentType*.

*Prototype* is used in an *NvDataInterface* of a non volatile data port of a *SwComponent Prototype* and is set to *readWrite*.

A *swCalibrationAccess* of a *VariableData Prototype* in the role *romBlock* of a *Nv BlockSwComponentTypes's NvBlock Descriptor* is set to *readWrite*.

The attribute *RteCalibrationSupport* is

The attribute *RteCalibrationSupport* is configured with value *SINGLE\_POINTERED*.

The attribute *RteCalibrationSupport* is configured with value *DOUBLE\_*

The attribute *RteCalibrationSupport* is configured with value *INITIALIZED\_RAM*.

configured with value *NONE*.

*ModeDisablingDependency*.

A *ModeAccessPoint* exists in at least one

the *ModeSwitchSenderComSpec*.

*ModeSwitchedAckrequest* attribute exists in

The attribute *supportsAsynchronousMode Switch* is not configured to *TRUE* in *Mode SwitchRecieverComSpec* (for software components) or *BswModeReceiverPolicy* (for BSW modules) of at least one ModeUser of a mode manager => mode machine instance uses synchronous mode switch

The attribute *supportsAsynchronousMode Switch* is configured with *TRUE* in all *Mode SwitchReceiverComSpec* (for software components) or *BswModeReceiverPolicy* (for BSW modules) of all mode users for a mode manager (same ModeDeclaration GroupPrototype). => mode machine instance can use asynchronous mode switch behavior.

*POINTERED*.

**SWC terms**

*RunnableEntity*

behavior

*SwcInternalBehavior* in *PerInstance*

4

R 7.8 Calibration SWC internal: CData API A *ParameterDataPrototype* is attached to a

R 7.9 Calibration ParameterSwComponent A *ParameterSwComponentPrototype* is

R 7.10 Calibration Non-volatile data communication A *swCalibrationAccess* of a *VariableData*

role.

*Parameter* role.

Calibration Parameters)

R 7.7 Calibration SWC internal: CData API (Shared

R 7.11 Calibration ROM Block of a NV Block SW-C

R 7.13 Calibration Data emulation with SW support,

R 7.14 Calibration Data emulation with SW support,

R 7.15 Calibration Data emulation with SW support,

*R 8 MODES*

R 8.2 Mode Access (reading of current mode)

Acknowledgement

R 8.3 ModeSwitch

R 8.4 Synchonous mode switches

R 8.5 Asynchonous mode switches

R 7.12 Calibration Data emulation without SW

Type

support

single-pointed method

double-pointed method

init-RAM parameter method

**Feature Sub-feature Refinements of the feature description in**

R 8.1 Mode Dependency One *RTEEvent* is configured with attribute

**Feature Sub-feature Refinements of the feature description in**

**Feature Sub-feature Refinements of the feature description in**

R 10.1 More than one Partiton The *SwcToEcuMapping* element in the

R 10.4 More than one Partiton Partitions used on MultiCores *Partitions* are used to place SWC on

SenderReceiver (Event

Port connection with Data Interface with port element name

mapping

R 10.5 Partition Restart A *Restart of a stopped Partition* is required.

**SWC terms**

**SWC terms**

for SWC.

SenderReceiver (Last-is-best) *PortPrototypes* connections with *Sender*

ModeSwitch *PortPrototypes* connections with *Mode*

ClientServer (Sync) *PortPrototypes* connections with *Client*

ClientServer (Async) *PortPrototypes* connections with Client

**Feature Sub-feature Refinements of the feature description in**

5

131 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

budget for SWC.

diiferent cores.

swImplPolicy = Standard)

swImplPolicy = Queued)

different partitions are used

*ServerCallPoint* is used

*ServerCallPoint* is used

**SWC terms**

An *ExclusiveArea* exists in *SwcInternal Behavior* and is used in the role *"canEnter ExclusiveArea"* in the *RunnableEntity*.

An *ExclusiveArea* exists in *SwcInternal Behavior* and is used in the role *"runsInside ExclusiveArea"* in the *RunnableEntity*.

SystemTemplate references more than one

*Partitions* are used to separate memory area

*Partitions* are used to separate Timing

*ReceiverInterfaces* of SWCs mapped to different partitions are used (corresponding

*PortPrototypes* connections with *Sender ReceiverInterfaces* of SWCs mapped to different partitions are used (corresponding

*SwitchInterfaces* of SWCs mapped to

*ServerInterfaces* of SWCs mapped to different partitions are used. *Synchronous*

ServerInterfaces of SWCs mapped to different partitions are used. *Asynchronous*

Connections between *PortInterfaces* of *SenderReceiverInterface*, *NvDataInterface*, or *ParameterInterface* exist and a *Variable AndParameterInterfaceMapping* is associated with the connection. The *Data ProtoTypeMapping* are used to connect compatible *DataPrototypes* which different shortnames (element name mapping).

EcuPartitions for the given ECU.

*R 9 EXCLUSIVE AREA*

R 9.1 RunnableCanEnter

R 9.2 RunnableRunsIn

*R 10 Partitions*

R 10.6 Inter Partition

R 10.7 Inter Partition

R 10.8 Inter Partition

R 10.9 Inter Partition

R 10.10 Inter Partition

Communication

Communication

Communication

Communication

Communication

R 11.1 Connections with Data Interfaces

*R 11 PortInterface Mapping & Data Scaling*

ExclusiveArea

ExclusiveArea

R 10.2 More than one Partiton Partition used for Memory

R 10.3 More than one Partiton Partition used for Timing

Protection

Protection

semantics)

Connections between *PortInterfaces* of *SenderReceiverInterface*, *NvDataInterface*, or *ParameterInterface* exist and a *Variable AndParameterInterfaceMapping* is associated with the connection. The *Data ProtoTypeMapping* uses a *TextTable Mapping* to connect *DataPrototypes* with *CompuMethods* of category TEXTTABLE (i.e. to make the RTE generating a remapping

Connections between *PortInterfaces* of *SenderReceiverInterface*, *NvDataInterface*, or *ParameterInterface* exist and a *Variable AndParameterInterfaceMapping* is associated with the connection. The *Data ProtoTypeMapping* connects *Data Prototypes* with *CompuMethods* of category LINEAR or IDENTICAL (with compatible *Units* or identical *Physical Representation*) to rescale the elements (i.e. to make the RTE generating a linear conversion between port elements).

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *Client ServerInterfaceMapping* is associated with the connection to connect compatible operations which different shortnames (just

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *Client ServerInterfaceMapping* is associated with the connection including a *DataPrototype Mapping* (role argumentMapping) to map arguments with different names (just name

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *Client ServerInterfaceMapping* is associated with the connection including a *DataPrototype Mapping* (role argumentMapping) + *Text TableMapping* to map arguments of types with CompuMethods of category TEXTTABLE (i.e. to make the RTE generating a remapping between operation argument values).

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *Client ServerInterfaceMapping* is associated with the connection including a *DataPrototype Mapping* (role argumentMapping) to map arguments of types with CompuMethods of category LINEAR or IDENTICAL to rescale the arguments (i.e. to make the RTE generating a linear conversion between

Connections between *PortInterfaces* of *ModeSwitchInterface* exist and a *Mode InterfaceMapping* is associated with the connection (the referred *ModeDeclaration GroupPrototypes* are compatible)

name mapping).

mapping of arguments).

operation arguments) .

between table elements).

4

Port connection with Data Interface with TEXTTABLE data

Port connection with Data Interface with LINEAR conversion

ClientServer mapping with port element name mapping

ClientServer mapping with argument mapping

ClientServer mapping with argument TEXTTABLE data

ClientServer mapping with argument LINEAR data

Mode Switch mapping, compatiple mode declarations

5

132 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

conversion

conversion

conversion

R 11.2 Connections with Data Interfaces

R 11.3 Connections with Data Interfaces

R 11.4 Client/Server

R 11.5 Client/Server

R 11.6 Client/Server

R 11.7 Client/Server

R 11.8 Mode Switch

connections

connections

connections

connections

connections

Connections between *PortInterfaces* of *ModeSwitchInterface* exist and a *Mode InterfaceMapping* is associated with the connection (the referred *ModeDeclaration GroupPrototypes* have different number of ModeDeclarations on mode manager and

*TriggerInterfaces* exist and a *Trigger InterfaceMapping* is associated with the

*DataProtoTypeMapping* is used for *Data Interfaces* with *SubElementMapping* to map elements of *ImplementationDataTypes* category ARRAY, STRUCTURE or to map/ select a composite data type to a *primitive*

*DataProtoTypeMapping* is used for *Data Interfaces* with *SubElementMapping* to map elements of ApplicationCompositeData Types or to map/select a single element for a

*DataProtoTypeMapping* is used for *Data Interfaces* with *SubElementMapping* to map elements of ApplicationCompositeData Types against ImplementationsDataTypes (ARRAY, STRUCTURE) or vice versa

The *RteActivationOffset* attribute is configured in *RteEventToTaskMapping*.

The attribute *minimumStartInterval* is configured for a *RunnableEntity*.

configured with attribute *Category =*

is set to *TRUE* for one *AtomicSw*

configured with attribute *Category = SWOBJ*.

the role *arTypedPerInstanceMemory* in a

mode user side)

connection.

n:1 mapping.

**SWC terms**

RTEEVENTS.

**SWC terms**

*SWSRC*.

*ComponentType*.

*InternalBehavior*

*SwcInternalBehavior*.

element (n:1) mapping.

4

Mode Switch mapping, different number of ModeDeclarations

R 11.10 Trigger connections Trigger Interface mapping Connections between *PortInterfaces* of

for ImplementationsDataTypes (category ARRAY, STRUCTURE)

for ApplicationCompositeData

Mix between Implementations DataTypes and Application CompositeDataTypes

**Feature Sub-feature Refinements of the feature description in**

**Feature Sub-feature Refinements of the feature description in**

R 12.3 Wake up of wait point Please refer to wake of waitpoints section

R 13.1 SWCs as Source code A *Code* element of *SwcImplementation* is

R 13.2 SWCs as Object code A *Code* element of *SwcImplementation* is

R 13.3 Multiple Instantiation The attribute *supportsMultipleInstantiation*

R 13.4 Per Instance Memory c typed A *PerInstanceMemory* is defined in a *Swc*

R 13.5 Per Instance Memory AR typed A *VariableDataPrototype* is referenced in

5

133 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Types

R 11.9 Mode Switch

connections

R 11.11 Element mapping for

used

R 11.12 Element mapping for

used

R 11.13 Element mapping for

used

R 12.1 Runnable activation offset (Load balancing)

R 12.2 Runnable minimum start interval

*R 13 Others*

composite data types

composite data types

composite data types

*R 12 RUNNABLE ACTIVATION OPTIONS*

one PortApiOption Element.

Option Element

in the model.

**SWC terms**

are used

**SWC terms**

least one port/function. The attribute *enable TakeAddress* is set to *TRUE* in one PortApi

*ExecutableEntityActivationReason* to retrieve the activating event via RTE API

*AttributeValueVariationPoint* with latest bindingTime PreCompileTime is applied to VFB/RTE relevant model elements

*postBuildVariantCriterion* is applied to VFB/

RootSwCompositionPrototype) for EcuExtract or SystemExtract (this is mainly used to refer to elements in the flat ECU extract) for measurement and calibration

*SwComponentPrototype* with *PRPort Prototype* as *Ports* are used

only implicit S/R API's are used

*SwComponentType* exists.

*ComponenType* exists.

*ComponentType* exists.

*SwComponentTyp* exists.

implicit and explicit API's are used

A *ComponentPrototype* of type *Application*

A *ComponentPrototype* of type *NvBlockSw*

A *ComponentPrototype* of type *Complex DeviceDriverSwComponentType* exists.

A *ComponentPrototype* of type *Sensor ActuatorSwComponentType* exists.

A *ComponentPrototype* of type *Service ProxySwComponentType* exists.

A *ComponentPrototype* of type *Parameter*

A *ComponentPrototype* of type *Ecu AbstractionSwComponentType* exists.

RTE relevant model elements

4 R 13.6 Indirect API The attribute *IndirectAPI* is set to *TRUE* in

R 13.7 Enable take address Referrable C-functions are enforced for at

R 13.8 Activating Rte Event An *ExecutableEntity* aggregates an

R 13.9 Variant handling Variant handling via *VariationPoints* is used

R 13.10 Variant handling PreCompileTime Variability Variability defined with *VariantionPoint* or

R 13.11 Variant handling PostBuild Variability Variability defined with *VariantionPoint* with

R 13.12 FlatMap A FlatMap is defined (and referenced in the

R 14.1 Cat 1A *RunnableEntitys* without *WaitPoint*s, using

R 14.2 Cat 1B *RunnableEntitys* without *WaitPoint*s, using

R 14.3 Cat 2 *RunnableEntitys* with at least one *WaitPoint*

R 15.6 ServiceSwComponent A *ComponentPrototype* of type *ServiceSw*

134 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**Feature Sub-feature Refinements of the feature description in**

**Feature Sub-feature Refinements of the feature description in**

R 13.13 Combined Require

*R 14 Runnable Category*

*R 15 Component Types*

Component

Component

Component

Component

R 15.4 ComplexDeviceDriver SwComponent

R 15.5 SensorActuatorSw Component

R 15.7 ServiceProxySw

R 15.8 ParameterSw

R 15.1 ApplicationSw

R 15.3 NvBlockSw

R 15.2 EcuAbstractionSw Component

and Provide Ports

**Feature Sub-feature Refinements of the feature description in**

**BSW Module Sub-feature Refinements of the feature description in**

**SWC terms**

cooperation

**SWC terms**

*ComponenType*.

with NvBlockSwComponenType. A *ComponentPrototype* is requiring some

*Systems* with category *SYSTEM\_ DESCRIPTION* are exchanged in the

are exchanged in the cooperation

exchanged in the cooperation

*Systems* with category *SYSTEM\_EXTRACT*

*Systems* with category *ECU\_EXTRACT* are

*NvM* Interfaces (example: *ClientServer Interface* NvMService) and *NvBlockSw*

A *ComponentPrototype* is requiring some *NvM* Interfaces (example: *ClientServer Interface* NvMService) and *ServiceSw Component* is used. Data is represented and accessed as Per Instance Memory.

A *ComponentPrototype* is requiring some *ComM* Interfaces (example: *ClientServer Interface* ComM\_UserRequest, ComM\_ ECUModeLimitation, ComM\_ChannelWake Up, ComM\_ChannelLimitation or *Sender ReceiverInterface* ComM\_CurrentMode).

A *ComponentPrototype* is requiring some *Dcm* Interfaces (example: *ClientServer Interface* DcmServices, DCM\_Roe, PidData

A *ComponentPrototype* is requiring some *Dem* Interfaces (example: *ClientServer Interface* DiagnosticMonitor, DiagnosticInfo,

A *ComponentPrototype* is requiring some *Fim* Interfaces (example: *ClientServer Interface* FunctionInhibition).

A *ComponentPrototype* is requiring some *EcuM* Interfaces (example: *ClientServer Interface* EcuM\_ShutdownTarget, EcuM\_ BootTarget, EcuM\_AlarmClock, etc...).

A *ComponentPrototype* is requiring some *BswM* Interfaces (example: ModeSwitch Interface modeRequestPort<number>, mode SwitchPort<number>, modeNotification

A *ComponentPrototype* is requiring some *WdgM* Interfaces (example: *ClientServer Interface* WdgM\_AliveSupervision).

A *ComponentPrototype* is requiring some *DET Interfaces* (example: *ClientServer*

A *ComponentPrototype* is requiring some *OS Interfaces* (example: *ClientServer*

Services\_<PIDData>, etc... ).

GeneralDiagnosticInfo).

Port<number> etc...).

*Interface* DETService).

*Interface* OsService).

5

135 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

*R 16 System Configuration*

R 16.1 System Description exchanged

exchanged

exchanged

*R 17 Interfaces to BSW Services*

R 17.2 without NvBlockSwComponen

Type (old style).

R 17.1 NVRAM Manager - Nv M

R 17.3 Communication

R 17.4 Diagnostic

R 17.5 Diagnostic Event

R 17.6 Function Inhibition

R 17.7 ECU State Manager - EcuM

R 17.8 Basic Software Mode

R 17.9 Watchdog Manager - WdgM

R 17.10 Default Error Tracer - DET

R 17.11 Operating System - OS

Manager - ComM

Communication Manager - Dcm

Manager - Dem

Manager - Fim

Manager - BswM

R 16.2 System Extract

R 16.3 Ecu Extract

A *ComponentPrototype* is requiring some *Csm Interfaces* (example: *ClientServer Interface* Csm<Service>, CsmHash, Csm

A *ComponentPrototype* is requiring some *DLT Interfaces* (example: *ClientServer Interface* DLTService, LogTraceSession Control, VerboseModeControl, etc...).

A *ComponentPrototype* is requiring some *StbM* Interfaces (example: *ClientServer Interface* StartTimer or *SenderReceiver*

A *ComponentPrototype* is requiring some *DoIP* Interfaces (example: *ClientServer Interface* RoutingActivation>\_Routing Activation or CallbackTrigger

GIDSynchronization or CallbackGetPower

The Attribute *RteDevErrorDetect* is set to

*COMPONENT\_WRAPPER* and *RteBypass SupportEnabled* is set to *TRUE* for a

set to *TRUE* for a software component type

**description in SWC terms**

category "VALUE", "DATA\_ REFERENCE" or "FUNCTION\_

*ImplementationDataType* for Sender-Receiver Communication

REFERENCE" for

is used

software component type

*Interface* StatusNotification).

Mode)

**SWC terms**

*TRUE*.

*TRUE*.

**Feature Sub-feature Refinements of the feature description in**

R 18.1 VFB Tracing The RTE Generator *RteVfbTrace* is set to

R 18.3 Bypass Support Component wrapper method Parameter *RteBypassSupport* is set to

R 18.4 Bypass Support Direct buffer access method Parameter *RteBypassSupportEnabled* is

**Table 11.1: Intra-ECU VFB/RTE features for profile definition**

These are features that might be relevant for interaction between ECUs. Their technical

5

136 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

**Informal "Category" CATEGORY Feature Refinements of the feature**

realization and impact might be different in comparison to intra ECU.

REFERENCE, FUNCTION\_ REFERENCE

*E 1 SENDER-REICEIVER IMPLEMENTATION DATA TYPE*

E 1.1 PRIMITIVE VALUE, DATA\_

MacGenerate, etc...).

4

R 17.12 Crypto Service

R 17.13 Diagnostic Log and Trace - Dlt

StbM

R 17.15 Diagnostic over IP - DoIP

*R 18 RTE Integration features*

development errors to

R 18.2 Report RTE

DET

<span id="page-135-0"></span>**11.2.2 Inter-ECU features**

R 17.14 Synchronized

Manager - Csm

Time-Base Manager -

Structures, Unions or arrays are

VARIABLE\_LENGHT are in use

**description in SWC terms**

*Interface* as PPorts

*InitValue* attribute in the *NonqueuedSenderComSpec* or at corresponding *VariableData Prototypes* are used.

used by *PortPrototype* are configured with *handleInvalid* attribute of the *Invalidation Policy* is set to keep or replace.

configured with Attribute *TransmissionAcknowledgment Request* in *SenderComSpec*.

one *RunnableEntity*.

*DataSendPoint* exist at least in

*DataWriteAccess* exist at least in one *RunnableEntity*.

*DataReadAccess / DataWrite Access* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteCoherent Access* set to "TRUE" (i.e. Coherency groups are defined)

*DataReadAccess / DataWrite Access* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteImmediate BufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit read/

configured with Attribute *handle OutOfRange* (value must be different that *NONE*) of the respective *SenderComSpec*.

write access)

configured with *swImplPolicy = Standard* are used in S/R *Port Prototypes' SenderReceiver*

used as category for *ImplementationDataType* for Sender-Receiver Communication

for SenderReceiver Communication.

4

E 1.3 DYNAMIC VARIABLE\_LENGTH *SwBaseType* with *category*

E 2.1 As Sender Data (Last-is-best) *VariableDataPrototypes*

E 2.2 As Sender Data (Last-is-best) INIT value *PPortPrototype* configured with

E 2.3 As Sender Data (Last-is-best) Invalidation *SenderReceiverInterfaces*

E 2.4 As Sender Data (Last-is-best) Acknowledgement One or more *PPortPrototype*

API)

API)

special semantics: coherency groups

special semantics: Immediate buffer

update

E 2.9 As Sender Data (Last-is-best) Handle out of range One or more *PPortPrototype*

5

137 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

E 2.5 As Sender Data (Last-is-best) Explicit access (Write

E 2.6 As Sender Data (Last-is-best) Implicit access (Iwrite

E 2.7 As Sender Data (Last-is-best) Implicit access with

E 2.8 As Sender Data (Last-is-best) Implicit access with

**Inter ECU Role Semantics Feature Refinements of the feature**

ARRAY, UNION

E 1.2 COMPLEX STRUCTURE,

*E 2 SENDER-RECEIVER COMMUNICATION*

configured with Attribute *uses EndToEndProtection = TRUE* in the *SenderComSpec*.

*Prototype* used in *Sender ReceiverInterface* configured with *swImplPolicy = Queued*

*Interface* as RPorts

configured with *swImplPolicy = Standard* are used in S/R *Port Prototypes' SenderReceiver*

with *InitValue* attribute in the *NonqueuedReceiverComSpec* or at corresponding *Variable DataPrototypes* are used.

used by *PortPrototype* are configured with *handleInvalid* attribute of the *Invalidation Policy* is set to keep or replace.

with *Filter* attributes in *NonqueuedReceiverComSpec*

configured with *AliveTimeOut* attribute greater than 0 in *NonqueuedReceiverComSpec*

One or more *RPortPrototype* configured with Attribute *Handle NeverReceived = TRUE* in *NonqueuedReceiverComSpec*.

One or more *RPortPrototype* configured with Attribute *enable Update = TRUE* in *Nonqueued*

*DataReceivePoint* exist at least in one *RunnableEntity*.

*DataReadAccess* exist at least in one *RunnableEntity*.

*DataReadAccess / DataWrite Access* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteCoherent Access* set to "TRUE" (i.e. Coherency groups are defined)

*DataReadAccess / DataWrite Access* exist at least in one *RunnableEntity*. *RteImplicit Communication* containers are defined with with *RteImmediate BufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit read/

write access)

*ReceiverComSpec*.

are used.

4 E 2.10 As Sender Data (Last-is-best) End to end protection One or more *PPortPrototype*

E 2.11 As Sender Event (queued) One or more *VariableData*

E 2.12 As Receiver Data (Last-is-best) *VariableDataPrototypes*

E 2.13 As Receiver Data (Last-is-best) INIT value *RPortPrototypes* configured

E 2.14 As Receiver Data (Last-is-best) Invalidation *SenderReceiverInterfaces*

E 2.15 As Receiver Data (Last-is-best) Filter *RPortPrototypes* configured

E 2.16 As Receiver Data (Last-is-best) Alive Timeout One or more *RPortPrototype*

indication (RcvSide)

indication (RcvSide)

special semantics: coherency groups

special semantics: Immediate buffer

update

5

138 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

API)

API)

E 2.17 As Receiver Data (Last-is-best) NeverReceived

E 2.18 As Receiver Data (Last-is-best) Enableupdate

E 2.19 As Receiver Data (Last-is-best) Explicit access (Read

E 2.20 As Receiver Data (Last-is-best) Implicit access (Iread

E 2.21 As Receiver Data (Last-is-best) Implicit access with

E 2.22 As Receiver Data (Last-is-best) Implicit access with

configured with Attribute *handle OutOfRange* (value must be different that *NONE*) of the respective *ReceiverComSpec*.

configured with Attribute *uses EndToEndProtection = TRUE* in the *ReceiverComSpec*

*SenderReceiverInterface* is configured with *swImplPolicy =*

*RunnableEntity* with *Trigger Ref* to a *DataReceivedEvent* is

**description in SWC terms**

on another ECU)

exists.

references it

reentrant Server runnable attribute *"canBe*

*Point* references it.

*Point* exists (the client is located

*Point* with attribute *TimeOut* > 0

An *AsynchronousServerCall Point* and corresponding *AsynchronousServerCall ResultPoint* exists but no corresponding *Asynchronous ServerCallReturnEvent* exists.

An *AsynchronousServerCall Point* and corresponding *AsynchronousServerCall ResultPoint* exists and a corresponding *Asynchronous ServerCallReturnEvent* triggers a runnbable but no *WaitPoint*

An *AsynchronousServerCall ReturnEvent* exists and a *Wait*

*AsynchronousServerCallPoint* with attribute *TimeOut* > 0

*InvokedConcurrently = true"*

Server runnable attribute *"canBe InvokedConcurrently = false"*

*Queued*

used.

4 E 2.23 As Receiver Data (Last-is-best) Handle out of range One or more *RPortPrototype*

E 2.24 As Receiver Data (Last-is-best) End to end protection One or more *RPortPrototype*

E 2.25 As Receiver Event (queued) *VariableDataPrototype* in

E 2.26 As Receiver Event (queued) Blocking Receive Attribute *WaitPoint* in a

E 3.1 As Client Synchronous A *SynchronousServerCall*

E 3.2 As Client Synchronous With timeout A *SynchronousServerCall*

E 3.3 As Client Asynchronous Clients uses Rte\_

E 3.4 As Client Asynchronous Clients uses Rte\_

E 3.5 As Client Asynchronous with WaitPoint i.e.

E 3.6 As Client Asynchronous with Timeout (also

Asynchronous

Asynchronous

E 3.7 As Server Synchronous/

E 3.8 As Server Synchronous/

**Inter ECU Role Semantics Feature Refinements of the feature**

Re)

(with

Re)

Result API to poll (no ASYNCHRONOUS\_ SERVER CALL\_ RETURNS EVENT

Result API to poll

ASYNCHRONOUS\_ SERVER CALL\_ RETURNS EVENT

blocking Rte\_Result

without Waitpoint)

not invokeable concurrently

139 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

*E 3 CLIENT-SERVER COMMUNICATION*

**description in SWC terms**

*Interface* with *triggers* configured with *swImplPolicy = Standard* referenced by an *ExternalTriggeringPoint* are

*Interface* with *triggers* configured with *swImplPolicy = Standard* and runnables referenced by an *External TriggerOccurredEvent* are

**description in SWC terms**

Triggers a *RunnableEntity* used to collect the error status of a dataelement with data semantics on the receiver side like *Alive TimeOut* attribute greater than

A *DataSendCompletedEvent* references a *RunnableEntity*, a required *VariableDataPrototype* but no *WaitPoint* references the *DataSendCompletedEvent*.

An *OperationInvokedEvent* references a *RunnableEntity*.

An *AsynchronousServerCall ReturnsEvent* references a

A *DataWriteCompletedEvent* references a *RunnableEntity*, a provided *VariableData Prototype* but no *WaitPoint* references the *DataWrite CompletedEvent*.

An *ExternalTriggerOccurred Event* references a *Runnable*

A *DataReceivedEvent* references a *RunnableEntity* and a required *VariableData Prototype*. One *WaitPoint* references the *DataReceived*

*RunnableEntity*.

*Entity*.

*Event*.

A *DataReceivedEvent* references a *RunnableEntity*, a required *VariableDataPrototype* but no *WaitPoint* references the

*DataReceivedEvent*.

used

used

0.

*E 4 TRIGGER COMMUNICATION*

*E 5 RTE EVENTS*

E 5.1 RE Activation DATA\_RECEIVED\_

E 5.2 RE Activation DATA\_RECEIVED\_

E 5.3 RE Activation DATA\_SEND\_

E 5.4 RE Activation OPERATION\_

E 5.7 RE Activation DATA\_WRITE\_

E 5.8 RE Activation EXTERNAL\_

E 5.9 Wakeup of Waitpoints DATA\_RECEIVED\_

E 5.5 RE Activation ASYNCHRONOUS\_

EVENT

ERROR\_EVENT

COMPLETED\_ EVENT

INVOKED\_EVENT

SERVER CALL\_ RETURNS EVENT

COMPLETED\_ EVENT

TRIGGER\_ OCCURED\_EVENT

5

140 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

EVENT

**Inter ECU Role Semantics Feature Refinements of the feature**

**Reaction Event Type Feature Refinements of the feature**

E 4.1 As trigger source Non Queued *Portinterface* typed by *Trigger*

E 4.2 As trigger sink Non Queued *Portinterface* typed by *Trigger*

A *DataSendCompletedEvent* references a *RunnableEntity* and a provided *VariableData Prototype*. One *WaitPoint* references the *DataSend CompletedEvent*

An *AsynchronousServerCall ReturnsEvent* references a *RunnableEntity* and a *Wait Point* references the *AsynchronousServerCall*

**description in SWC terms**

The RTE has to convert data to

the relevant network representation. *A SwDataDef Props* is attached to *Sender ComSpec* or *ReceiverCom Spec* of a S/R port as "network

Representation" or to corresponding *ISignal* as "networkRepresentationProps".

*ReturnsEvent*

4

**Feature Sub-feature - Refinements of the feature**

**Table 11.2: Inter-ECU VFB/RTE features for profile definition**

141 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

COMPLETED\_ EVENT

SERVER CALL\_ RETURNS EVENT

E 5.10 Wakeup of Waitpoints DATA\_SEND\_

E 5.11 Wakeup of Waitpoints ASYNCHRONOUS\_

See Intra ECU Port InterfaceElement Mapping and Data Scaling (transfer similar to InterECU communication)

E 6.1 Conversion to network representation

*E 6 PortInterfaceElementMapping & Data Scaling over network*

<span id="page-141-0"></span>**12 Interaction with Non-AUTOSAR-ECUs**

kind of interaction is e.g. necessary to provide a migration path.

This section describes the interaction with Non-AUTOSAR-ECUs on VFB level. This

ECUs that have not been developed according to AUTOSAR mechanisms. This is

ECUs that have been developed according to AUTOSAR mechanisms once, but stay

• Reuse strategies (taking over of complete unchangeable AUTOSAR (!!!) ECUs)

Intelligent ('Smart') Sensors/Actuators with an ECU which do not implement the AU-

Interaction of AUTOSAR SW-C with non AUTOSAR software within one ECU is not

The following problems will arise from the interaction with Non-AUTOSAR-ECUs:

• Non-AUTOSAR-SW-Components are currently not modeled at VFB level

• Ports/Interfaces have to be mapped to pre-defined communication messages

• Old services/protocols have to be supported in parallel, to enable interoperability,

142 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

Interaction with interfaces of applications on Non-AUTOSAR-ECUs:

**–** Unconnected ports of AUTOSAR-SW-Components

Interaction/support of services implemented on Non-AUTOSAR ECUs

• Integration of an AUTOSAR ECU into an already existing system of ECUs

• Connect system of AUTOSAR ECUs to already existing system of ECUs

• Re-use already existing ECU in system of AUTOSAR ECUs

<span id="page-141-1"></span>**12.1 Introduction**

Non-AUTOSAR-ECUs are:

analyzed in this document.

unchanged now. This is useful for e.g.:

<span id="page-141-2"></span>**12.2 Problems of interaction**

TOSAR VFB / AUTOSAR RTE. This is useful for e.g.:

• Using Commercial of the shelf LIN nodes.

(possible to be routed through gateway)

**–** Hidden communication load

e.g. Network Management.

• Client-Server not supported in old systems.

useful for e.g.:

• Additional services supported by communication system (e.g. bus sleep/bus

• LIN nodes inherently are not affected because it is using the master slave

**–** Required configuration data available in node capability file (NCF)

Problem of support of enhanced services/protocols (e.g. Network Management, Diag-

Whether the non-AUTOSAR ECUs are connected to the same or a different communication system is not relevant for VFB, because no hardware is considered on VFB

The modeling of the interaction with non-AUTOSAR-ECUs is done the same for all

ECU must implement wrapper code for the non-AUTOSAR communication

bility files (NCF) has to be integrated into the System Constraint Template)

The following figure (Figure [12.1:](#page-143-0) Interaction with non-AUTOSAR ECUs) shall clarify the interaction by giving an example of non-AUTOSAR-ECU(s) interacting with an AUTOSAR ECU. A Port type converter (adapting client server/sender receiver communication) is shown in the example. The port type converter has to be situated on an AUTOSAR-ECU; it doesn't necessarily need to be on the same ECU the final communication partner is on. Since the converter is here from the class 'AUTOSAR SW-C' it has to be implemented as a separate component. In later solutions it might be part of

For the sender-receiver communication no adaption is shown. But even when using the same communication paradigm an adaption might be required due to different communication attributes. This would be done the same way like the port type conversion. The adaption has to be implemented as a separate AUTOSAR SW-C; in later solutions

The way between the communication system signals (e.g. signals on CAN) and the

143 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

• Non-AUTOSAR ECUs are modeled as separate ECUs with separate AUTOSAR SW-C (with AUTOSAR SW-C Description), which will not be implemented. To enable communication with the non-AUTOSAR ECU the RTE on the AUTOSAR

• Communication messages, configuration and load is defined by System Constraint Template (for LIN Nodes the information contained within the node capa-

level. For the same reason gateway configuration is not relevant for the VFB.

master node (in this case AUTOSAR ECU)

<span id="page-142-0"></span>**12.3 Description of interaction**

kinds of non-AUTOSAR-ECUs.

an automatically generated RTE.

it might be done within an automatically generated RTE.

RTE layer is the same for AUTOSAR and non-AUTOSAR signals.

nosis (connection to AUTOSAR SW-C), Transport Protocol Layer, ...)

**–** services/protocols have to be managed and implemented in any case by

wake-up).

paradigm

<span id="page-143-0"></span>**Figure 12.1: Interaction with non-AUTOSAR ECUs**

The support of enhanced services/protocols (e.g. Network Management, Diagnosis (connection to AUTOSAR SW-C), Transport Protocol Layer ...) may be handled by Complex Drivers or 'special' implementations of the corresponding basic-software mod-

144 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

ule(s).

<span id="page-144-0"></span>**13 References**

<span id="page-144-1"></span>[1] Main Requirements

<span id="page-144-3"></span>[3] Glossary

Domain

main

AUTOSAR\_FO\_RS\_Main

<span id="page-144-2"></span>[2] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-144-10"></span>[10] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

tions – Part 4: OSEK/VDX Communication (COM)

<span id="page-144-15"></span>[15] Specification of Timing Extensions for Classic Platform

<span id="page-144-8"></span>[8] Explanation of Application Interfaces of the Body and Comfort Domain

<span id="page-144-9"></span>[9] Explanation of Application Interfaces of the Powertrain Engine Domain

<span id="page-144-11"></span>[11] Explanation of Application Interfaces of Occupant and Pedestrian Safety Systems

<span id="page-144-12"></span>[12] Explanation of Application Interfaces of the HMI, Multimedia and Telematics Do-

<span id="page-144-14"></span>[14] ISO 17356-4: Road vehicles – Open interface for embedded automotive applica-

145 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

<span id="page-144-5"></span>[5] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_AIBodyAndComfort

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-144-13"></span>[13] Application Interfaces User Guide

AUTOSAR\_CP\_EXP\_AIUserGuide

AUTOSAR\_CP\_TPS\_TimingExtensions

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-144-4"></span>[4] Layered Software Architecture

<span id="page-144-6"></span>[6] Software Component Template

<span id="page-144-7"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-145-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**TOSAR Release R24-11**

<span id="page-145-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-145-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-145-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**TOSAR Release R23-11**

<span id="page-145-6"></span>**A.2.1 Added Advisories in R23-11**

<span id="page-145-7"></span>**A.2.2 Changed Advisories in R23-11**

<span id="page-145-8"></span>**A.2.3 Deleted Advisories in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-145-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-145-5"></span>**A.2 Traceable item history of this document according to AU-**

<span id="page-146-0"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-146-1"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-146-2"></span>**A.2.6 Deleted Constraints in R23-11**

<span id="page-146-3"></span>**A.2.7 Added Specification Items in R23-11**

<span id="page-146-4"></span>**A.2.8 Changed Specification Items in R23-11**

<span id="page-146-5"></span>**A.2.9 Deleted Specification Items in R23-11**

147 of 147 Document ID 56: AUTOSAR\_CP\_EXP\_VFB

none

none

none

none

none

none