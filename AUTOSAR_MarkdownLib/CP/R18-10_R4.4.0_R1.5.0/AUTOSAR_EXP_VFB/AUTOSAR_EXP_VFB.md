AUTOSAR CP Release 4.4.0

Add product abbreviations e.g. CP

Removed references to EcuMfixed

minor corrections / clarifications /

minor corrections / clarifications /

Reference to Application Interfaces

Introduction of PRPortPrototype

 Improvement of the consistency to the RTE specification for client-

Introduction of requirements for the

Support of TEXTTABLE conversion

Introduction of Features and Profiles

Enhanced graphical notation (NV

Introduction of a mixed conversion

Clarification of the use of AUTOSAR

services within compositions

data interface support)

server communication

graphical notation

block

block

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

in page header

1 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Document Title** Virtual Functional Bus

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 056

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR CP Release 4.4.0

Improved description of port

 Improved consistency to other AUTOSAR specifications

scaling

images

extension

document

Initial Release

compatibility and data conversion

Fixed outdated graphical notation in

Reformulated description of timing

(Variant Handling, Integrity and scaling at port, Mode Management, Triggers, Access to NVM, access to

parameters and calibrations) Synchronization with the current AUTOSAR Meta-Model (new

Timing extension moved to the

Legal disclaimer revised

Legal disclaimer revised

interfaces and SwComponentTypes)

AUTOSAR\_TPS\_TimingExtensions

Introduction of new concepts

2 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

AUTOSAR CP Release 4.4.0

3 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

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

AUTOSAR CP Release 4.4.0

4 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

1 [Introduction to this document...........................................................................](#page-5-0) 6 1.1 Contents [..........................................................................................................](#page-5-1) 6 1.2 [Prereads..........................................................................................................](#page-5-2) 6 1.3 [Relationship to other AUTOSAR specifications](#page-6-0) ............................................... 7 1.4 [Structure and conventions of this document....................................................](#page-7-0) 8 1.4.1 Structure of this document [.........................................................................](#page-7-1) 8 1.4.2 [Specification Items.....................................................................................](#page-7-2) 8 2 [The Virtual Functional Bus...............................................................................](#page-8-0) 9 3 [Overall mechanisms and concepts................................................................](#page-11-0) 12 3.1 Components [..................................................................................................](#page-11-1) 12 3.2 Port-Interfaces [...............................................................................................](#page-13-0) 14 3.3 Ports [..............................................................................................................](#page-16-0) 17 3.3.1 [Port Types................................................................................................](#page-16-1) 17 3.3.2 Port Compatibility [.....................................................................................](#page-24-0) 25 3.3.3 Data Type Policies [...................................................................................](#page-25-0) 26 3.4 Connectors [....................................................................................................](#page-25-1) 26 3.4.1 [Unconnected Ports...................................................................................](#page-27-0) 28 3.5 [Compositions versus atomic components](#page-28-0) ..................................................... 29 3.6 [Relationship between the VFB and the ECU Software Architecture..............](#page-29-0) 30 3.7 [Kinds of software components.......................................................................](#page-32-0) 33 3.8 [Resources for components and "runnables"..................................................](#page-35-0) 36 3.8.1 [Background..............................................................................................](#page-35-1) 36 3.8.2 The "runnable" concept [............................................................................](#page-36-0) 37 3.8.3 [The implementation of a component and the role of the RTE..................](#page-38-0) 39 3.9 Interface Conversion Blocks [..........................................................................](#page-39-0) 40 3.9.1 [Supported Conversions and Mappings](#page-39-1) .................................................... 40 3.10 Variant Handling [............................................................................................](#page-41-0) 42 3.10.1 Binding Times [..........................................................................................](#page-41-1) 42 3.10.2 [Choosing a Variant...................................................................................](#page-41-2) 42 3.10.3 Variability [.................................................................................................](#page-42-0) 43 4 [Communication on the VFB...........................................................................](#page-43-0) 44 4.1 [Introduction....................................................................................................](#page-43-1) 44 4.2 Error types [.....................................................................................................](#page-43-2) 44 4.3 [Sender-Receiver communication...................................................................](#page-43-3) 44 4.3.1 [From the point of view of the sender........................................................](#page-44-0) 45 4.3.2 [From the point of view of the receiver](#page-46-0) ...................................................... 47 4.3.3 [Multiplicity of sender-receiver...................................................................](#page-50-0) 51 4.3.4 [Filtering between the sender and the receiver](#page-51-0) ......................................... 52 4.3.5 [Concurrency and ordering within a sender-receiver connector................](#page-51-1) 52 4.4 [Client-Server communication.........................................................................](#page-52-0) 53 4.4.1 [From the point of view of the client...........................................................](#page-55-0) 56 4.4.2 From [the point of view of the server.........................................................](#page-56-0) 57 4.4.3 [Multiplicity of client-server........................................................................](#page-57-0) 58 4.4.4 [Ordering and concurrency within a client-server connector](#page-57-1) ..................... 58 4.5 [Remarks regarding the identification of communication partners](#page-58-0) .................. 59 5 Timing Extensions [.........................................................................................](#page-60-0) 61 5.1 [Main Purpose of Timing Extensions for AUTOSAR.......................................](#page-60-1) 61 5.2 [Timing in different phases of the AUTOSAR methodology](#page-61-0) ............................ 62

**Table of Content**

AUTOSAR CP Release 4.4.0

6 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-5-0"></span>**1 Introduction to this document**

<span id="page-5-2"></span>This specification describes the AUTOSAR Virtual Functional Bus (VFB).

This document is one of the high-level conceptual documents of AUTOSAR.

in parallel to this document include the "Methodology" [\[1\]](#page-103-2) and the "Glossary" [\[2\].](#page-103-3)

Useful pre-reads are the "Main Requirements" [\[3\].](#page-103-1) Documents that can be consulted

<span id="page-5-1"></span>**1.1 Contents**

**1.2 Prereads**

Glossary (055)

AUTOSAR CP Release 4.4.0

List of Basic Software Modules (150)

Specification of RTE (084)

BSW SWS

Layered Software Architecture (053)

7 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The numbers in brackets refer to the Document Identification Number of the specification.

These conceptual documents are refined and made concrete into a large set of

<span id="page-6-1"></span>**Figure 1.1: Relationship of the Specification of the "Virtual Functional Bus" to other AUTOSAR specifications<sup>1</sup>**

[Figure 1.1](#page-6-1) illustrates the relationship between the specification of the "Virtual Functional Bus" and other major AUTOSAR specifications. The specification of the "Virtual Functional Bus" is part of a set of specifications describing the overall concepts of AUTOSAR. These documents give a conceptual overview of AUTOSAR and serve as requirements to the more detailed specifications. The conceptual

the "Methodology" [\[1\]](#page-103-2) describes the method that is used when building

<span id="page-6-0"></span>**1.3 Relationship to other AUTOSAR specifications**

Metamodel and Template RTE and BSW Specifications

Conceptual specifications

Virtual Functional Bus (056)

Main Requirements(054)

Specifications

Software Component Template (062)

specifications include:

1

systems with AUTOSAR

the specification of the "Virtual Functional Bus"

 the "Layered Software Architecture" [\[5\]](#page-103-4) and the "List of Basic Software Modules" [\[4\]](#page-103-5)

AUTOSAR specifications, which can be grouped into:

Methodology (068)

AUTOSAR CP Release 4.4.0

Interaction with Hardware

Mode Management

AUTOSAR Services

Measurement and Calibration

Interaction with non-AUTOSAR ECU's

 The specifications defining the AUTOSAR meta-model and templates: In this group the "Software Component Template" [\[6\]](#page-103-6) is directly influenced by the

 The specifications defining the AUTOSAR basic-software modules and the RTE: In this group the "Specification of RTE" [\[7\]](#page-103-7) is directly influenced by the

[Figure 1.2](#page-7-3) shows the structure of this document. The first chapters define the VFB concepts generically and should be read in order. The last chapters define and clarify specific issues, such as the interaction with hardware, mode-management, AUTOSAR-Services or Measurement and Calibration. The chapter about the timing model is for information purposes only and is not part of the standard. It is made

available to show the early conceptual work to model time aspects in the VFB.

<span id="page-7-1"></span><span id="page-7-0"></span>**1.4 Structure and conventions of this document**

VFB concepts.

VFB concepts.

**1.4.1 Structure of this document**

The Virtual Functional Bus

Generic Chapters

Overall mechanisms and concepts

Communication on the VFB

<span id="page-7-3"></span>Timing Model for the VFB

<span id="page-7-2"></span>**1.4.2 Specification Items**

VBF-XXX : Example of a specification Item

8 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Figure 1.2: Structure of the document**

The requirements on the "Virtual Functional Bus" resulting from this document are listed explicitly as numbered "specification items". Each specification item has a

unique ID of the form "VFB-XXX" and has the following format:

AUTOSAR CP Release 4.4.0

9 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-8-0"></span>**2 The Virtual Functional Bus**

System

**.XML System Configuration Description :System**

> **.XML ECU related templates**

**Component related templates**

**Extract ECU-Specific Information**

focuses on the VFB.

**.XML System Configuration Input : System**

**Configure System**

[Figure 2.1](#page-8-1) shows an overview out of the "Methodology" specification [\[1\].](#page-103-2) [Figure 2.2](#page-9-0) illustrates the "Configure System" activity out of the methodology (top-left), which

Component

<span id="page-8-1"></span>**Figure 2.1: Overview of the AUTOSAR Methodology [\[1\]](#page-103-2)**

**Implement Component**

**.XML ECU Extract of System Configuration :System**

ECU

**.XML ECU Configuration Description**

**Implemented Component**

**Generate Executable**

**.exe ECU Executable**

**Configure ECU**

AUTOSAR CP Release 4.4.0

AUTOSAR

ECU n

...

Gateway

AUTOSAR SW-C n

System Constraint

RTE Basic Software

... SW-C n

SW-C Description

10 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

A component encapsulates complete or partial automotive functionality. Components consist of an implementation and of an associated formal software-component description (defined in the "Software Component Template" specification [\[6\]\)](#page-103-6). The

Virtual Functional Bus

Tool Supporting development of SW components

ECU II

Description ECU

AUTOSAR SW-C 3

ECU Description

Flex Ray CAN

RTE Basic Software

**Figure 2.2: Detailed view on the activity "Configure System"**

<span id="page-9-0"></span>In AUTOSAR, an application is modeled as a composition of interconnected components. This is illustrated in the top half of [Figure 2.2](#page-9-0) (labeled "VFB view"). The "virtual functional bus" is the communication mechanism that allows these components to interact. In a design step called "Configure System", the components are mapped on specific system resources (ECUs). Thereby, the virtual connections between the components are mapped onto local connections (within a single ECU) or on network-technology specific communication mechanisms (such as CAN or FlexRay frames). Finally, the individual ECUs in such a system can be configured. The concrete interface between the individual components and between the components and the Basic Software (BSW) [\[5\]\[4\]](#page-103-4) is called the Run-Time

AUTOSAR SW-C 3

ECU I

Environment (RTE) [\[7\]](#page-103-7)

Descriptions

AUTOSAR SW-C 1

AUTOSAR SW-C 2

ECU Description

RTE Basic Software

AUTOSAR SW-C 1

SW-C Description

SW-C Description

> AUTOSAR SW-C 2

SW-C Description

AUTOSAR CP Release 4.4.0

11 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

concept of the virtual functional bus allows for a strict separation between applications and infrastructure. The software components implementing the application are largely independent of the communication mechanisms through which the component interacts with other components or with hardware (such as sensor or actuators). This fulfills AUTOSAR's goal of relocatability (see also AUTOSAR "Main

With this the complete communication of a system can be specified including all communication sources and sinks. The VFB can therefore be used for plausibility checks concerning the communication of software components. The communication connections and the connected software components are saved in one description, which will be used for the next process steps (mapping, software configuration, etc.). The VFB specification needs to provide concepts for all infrastructure-services that are needed by a component implementing an automotive application. These include:

Communication to sensors and actuators in the system (see Chapter [6,](#page-62-0)

Access to standardized services, such as reading to or writing from non-

Responding to mode-changes, such as changes in the power-status of the

Interacting with calibration and measurement systems (see Chapter [10\)](#page-76-0)

Communication to other components in the system

volatile ram (see Chapter [7, AUTOSAR Services\)](#page-66-0)

local ECU (see Chapter [8, Mode Management\)](#page-70-0)

[Interaction with hardware\)](#page-62-0)

Requirements" [\[3\]\)](#page-103-1).

AUTOSAR CP Release 4.4.0

12 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-11-2"></span>**Figure 3.1: Example of the definition of the component-type "SeatHeatingControl" with eight ports**

<span id="page-11-0"></span>**3 Overall mechanisms and concepts**

The central structural element used when building a system at the VFB-level is the "component". A component has well-defined "ports", through which the component can interact with other components. A port always belongs to exactly one component and represents a point of interaction between a component and other components.

[Figure 3.1](#page-11-2) shows an example of the definition of a component-type called "SeatHeatingControl", which controls the heating element in a seat based on several

 and some information from a central power management system (through the port "PowerManagement"), which could decide to disable seat heating in

the DialLED that is associated with the seat temperature dial (port "DialLED")

Finally, the component can be calibrated (port "Calibration"), needs the status of the ECU on which the component runs (port "ecuMode") and requires access to local

**SeatHeatingControl**

PowerManagement

Calibration

ecuMode

HeatingElement

In this example, the component-type requires the following information as input: whether a passenger is sitting on the seat (through the port "SeatSwitch")

the setting of the seat temperature dial (through the port "Setting")

and the heating element (through the port "HeatingElement").

SeatSwitch

DialLED

nv

Setting

<span id="page-11-1"></span>**3.1 Components**

information sources.

It controls

certain conditions.

non-volatile memory (port "nv").

called

AUTOSAR CP Release 4.4.0

13 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<sup>2</sup> Chapter [6, Interaction with hardware,](#page-62-0) defines the exact purpose of the "sensor-actuator" components

<sup>3</sup> Dynamic instantiation at runtime is not in scope of the present release of AUTOSAR.

<span id="page-12-1"></span>**Figure 3.3: Example showing the multiple instantiation of the component "SeatHeatingControl" as "SHCFrontLeft" and "SHCFrontRight"**

[Figure 3.2](#page-12-0) shows an example of the definition of a sensor-actuator component<sup>2</sup>

Setting

the port "IO").

be several instances<sup>3</sup>

to support this).

"SeatHeating". This component inputs the desired setting of the heating element (through the port "Setting") and directly controls the seat heating hardware (through

**SeatHeating**

<span id="page-12-0"></span>**Figure 3.2: Example of the definition of a component-type "SeatHeating" with two ports**

A single component can implement both very simple but also very complex functionality. A component may have a small number of ports providing or requiring simple pieces of information, but can also have a large number of ports providing or

AUTOSAR supports multiple instantiation of components. This means that there can

how two instances of the "SeatHeatingControl" component-type are used to control the left front seat, respectively the right front seat. These components will typically have their own separate internal state (stored in separate memory locations) but might for example share the same code (in as far as the code is appropriately written

of the same component in a vehicle system. [Figure 3.3](#page-12-1) shows

**SHCFrontRight: SeatHeatingControl**

PowerManagement

Calibration

ecuMode

HeatingElement

SeatSwitch

DialLED

nv

Setting

requiring complex combinations of data and operations.

**SHCFrontLeft: SeatHeatingControl**

PowerManagement

Calibration

ecuMode

HeatingElement

SeatSwitch

DialLED

nv

Setting

IO

AUTOSAR CP Release 4.4.0

14 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

[EXP\_Vfb\_00001] ⌈ At configuration time, the component's ports are known⌋ ()

<span id="page-13-0"></span>⌋ ()

interface.

interface⌋ ()

**3.2 Port-Interfaces**

[EXP\_Vfb\_00002] ⌈ Components interact with each other through their ports only⌋ ()

[EXP\_Vfb\_00084] ⌈ A component-type can be instantiated multiple times on the VFB

A port of a component is associated with a "port-interface". The port-interface defines the contract that must be fulfilled by the port providing or requiring that

[EXP\_Vfb\_00003] ⌈ At configuration time, each port is typed by exactly one port-

[Table 3.1](#page-15-0) lists the port-interfaces supported by AUTOSAR.

this section and

this section and

AUTOSAR CP Release 4.4.0

Section [4.4](#page-52-0)

Section [4.3](#page-43-3)

Chapter [10](#page-76-0)

Section 4.3

Section 3.8

**Comment Further reading**

several clients can invoke those

several receivers, or one receiver gets information (events) from several

mode switches to one or several

components access to either constant data, fixed data or calibration data. It should be noted that depending on the type of access (i.e. fixed, const or standard respectively) that compatibility rules apply. For example a parameter interface which uses a fixed implementation policy will not be allowed to connect to a port of a Parameter SW Component if the provider uses a variable data implementation (i.e. standard). The reason is plain and simple; The application will use a #define (pre-compile value optimization) and so will not take actual values from the Parameter SW component at runtime.

Provide element level access (read only or read/write) to non volatile data as

components to trigger the execution of other software components. The purpose of the trigger interface is to allow for fast response times with regards to the occurrence of a trigger which might occur

Example: triggering based on the crank

sporadic or at a variable cycle time.

shaft and cam shaft position.

opposed to NV block access.

Trigger Interface The trigger interface allows software

. A mode manager can notify

Client-server The server is provider of operations and

Sender-receiver A sender distributes information to one or

Parameter Interface A parameter interface allows software

operations.

senders<sup>4</sup>

receivers

15 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

In the context of AUTOSAR, sending, receiving and distributing of events is seen as part of the

**Kind of port-**

**interface**

Non volatile Data Interface

4

sender-receiver communication pattern.

AUTOSAR CP Release 4.4.0

Section 8

16 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The mode switch interface is used to notify a software component of a mode. The mode manager provides modes that can be used by mode users to adjust the behavior according to modes or synchronize activities to mode switches.

**Table 3.1: The kinds of port-interfaces provided by AUTOSAR.**

<span id="page-15-0"></span>A client-server interface defines a set of operations that can be invoked by a client and implemented by a server. [Figure 3.4](#page-15-1) shows an example of the definition of a simple client-server interface. The interface "HeatingElementControl" defines a single operation called "SetPower" with a single ingoing argument called "Power".

> **<<ClientServerInterface>> HeatingElementControl**

The operation can return an application error called "HardwareProblem".

**ApplicationErrors:**  HardwareProblem

IN ARGUMENTint32 Power,

POSSIBLEERROR=HardwareProblem)

<span id="page-15-1"></span>**Figure 3.4: Example of a client-server interface "HeatingElementControl" with a single operation**

A sender-receiver interface defines a set of data-elements that are sent and received over the VFB. [Figure 3.5](#page-15-2) shows the definition of a simple sender-receiver interface called "SeatSwitch" containing a single data-element called "PassengerDetected".

> **<<SenderReceiverInterface>> SeatSwitch**

<span id="page-15-2"></span>**Figure 3.5: Example of a Sender-Receiver Interface "SeatSwitch" with a single data-element**

[EXP\_Vfb\_00004] ⌈ At configuration time it is known whether the port-interface is a

[EXP\_Vfb\_00005] ⌈ At configuration time, it is known which operations a client-

[EXP\_Vfb\_00006] ⌈ At configuration time, it is known which data-elements a sender-

boolean PassengerDetected

**DataElements:**

client-server interface or a sender-receiver interface⌋ ()

server interface contains⌋ ()

receiver interface contains⌋ ()

**Operations:** SetPower(

Mode Switch Interface

AUTOSAR CP Release 4.4.0

17 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

This implies that a port only provides one elementary communication pattern (either sender-receiver or client-server). This is necessary because otherwise a reasonable connection of ports is not

AUTOSAR has standardized stable and widely accepted application interfaces to ensure the interoperability of software components from different vendors. The

The application interfaces make use of the concept of blueprint. A blueprint is a predefinition of a model element and can be used as a basis for further modeling. A user

As defined before, the ports of a component are the interaction points between

A port of a component is either a "PPort", a "RPort" or a "PRPort". A "PPort" or a "PRPort" provides the elements defined in a port-interface. A "RPort" or a "PRPort" requires the elements defined in a port-interface. A port is thus typed by exactly one

[EXP\_Vfb\_00007] ⌈ At configuration time, it is known whether a component's port is

[Table 3.2](#page-23-0) shows the port-icons for the various combinations and summarizes the semantics of those ports. Please note that PRPorts typed by a parameter interface

Port-Icon and description

Port

possible. Additionally only in this way a reasonable modeling e.g. of data flow is possible.

<span id="page-16-0"></span>guide [\[14\]](#page-103-13) dedicated to application interfaces is available for more information.

application interfaces aim to cover a wide range of automotive domains.

Body and Comfort [\[9\]](#page-103-8)

Occupant and Pedestrian Safety Systems [\[12\]](#page-103-11)

HMI, Multimedia and Telematics [\[13\]](#page-103-12)

Powertrain [\[10\]](#page-103-9) Chassis [\[11\]](#page-103-10)

**3.3 Ports**

components.

<span id="page-16-1"></span>port-interface<sup>5</sup>

**3.3.1 Port Types**

are not supported.

5

.

a PPort, a RPort or a PRPort⌋ ()

A single port-interface can type several different ports.

Kind of Port Kind of Interface Service

AUTOSAR CP Release 4.4.0

[EXP\_Vfb\_00096]

The component reads/consumes values of data-elements

[EXP\_Vfb\_00097]

The component provides values of data-elements

[EXP\_Vfb\_00129]

The component provides and reads values of data-elements

[EXP\_Vfb\_00098]

The component reads/consumes values of data-elements from an AUTOSAR service

[EXP\_Vfb\_00099]

The component provides values of data-elements to an AUTOSAR service

[EXP\_Vfb\_00132]

18 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

RPort sender-receiver No

PPort sender-receiver No

PRPort sender-receiver No

RPort sender-receiver Yes

PPort sender-receiver Yes

PRPort sender-receiver Yes

AUTOSAR CP Release 4.4.0

The component provides and reads values of data-elements to/from an AUTOSAR service

[EXP\_Vfb\_00100]

The component requires (=uses or invokes) the operations defined in the interface

[EXP\_Vfb\_00101]

The component provides (=implements) the operations defined in the interface

[EXP\_Vfb\_00133]

The component requires and provides the operations defined in the interface

[EXP\_Vfb\_00102]

The component requires (=uses or invokes) the operations defined in the interface from an AUTOSAR service

[EXP\_Vfb\_00103]

The component provides

19 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

RPort client-server No

PPort client-server No

PRPort client-server No

RPort client-server Yes

PPort client-server Yes

AUTOSAR CP Release 4.4.0

(=implements) the operations defined in the interface to an AUTOSAR service

[EXP\_Vfb\_00134]

The component provides and requires the operations defined in the interface to/from an AUTOSAR service

[EXP\_Vfb\_00104]

The component requires parameter data (either fixed, const or variable)

[EXP\_Vfb\_00105]

The component provides parameter data (either fixed, const or variable)

[EXP\_Vfb\_00106]

The component requires parameter data (either fixed, const or variable) from an AUTOSAR service

[EXP\_Vfb\_00107]

The component provides parameter data (either fixed, const or variable) to an AUTOSAR service

20 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

PRPort client-server Yes

RPort parameter (this

PPort parameter (this

RPort parameter (this

PPort parameter (this

includes providing

calibration data)

includes providing

calibration data)

includes requiring calibration data)

includes requiring calibration data)

No

No

Yes

Yes

AUTOSAR CP Release 4.4.0

[EXP\_Vfb\_00108]

Component with a trigger sink

[EXP\_Vfb\_00109]

Component with a trigger source

[EXP\_Vfb\_00135]

Component with a trigger source and sink

[EXP\_Vfb\_00110]

Component with a trigger sink from an AUTOSAR service

[EXP\_Vfb\_00111]

Component with a trigger source to an AUTOSAR service

[EXP\_Vfb\_00136]

Component with a trigger source and sink to/from an AUTOSAR service

[EXP\_Vfb\_00112]

21 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

RPort Trigger No

PPort Trigger No

PRPort Trigger No

RPort Trigger Yes

PPort Trigger Yes

PRPort Trigger Yes

RPort mode switch No

AUTOSAR CP Release 4.4.0

Component with a mode switch user

[EXP\_Vfb\_00113]

Component with a mode switch manager

[EXP\_Vfb\_00130]

Component with a mode switch manager and user

[EXP\_Vfb\_00114]

Component with a mode switch user with an AUTOSAR service

[EXP\_Vfb\_00115]

Component with a mode switch manager with an AUTOSAR service

[EXP\_Vfb\_00137]

Component with a mode switch manager and user with an AUTOSAR service

[EXP\_Vfb\_00116]

22 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

PPort mode switch No

PRPort mode switch No

RPort mode switch Yes

PPort mode switch Yes

PRPort mode switch Yes

RPort NV data No

AUTOSAR CP Release 4.4.0

The component requires access to non volatile data provided by an NV Block Component

[EXP\_Vfb\_00117]

The NV Block Component provides access to non volatile data

[EXP\_Vfb\_00131]

The component provides and requires access to/from non volatile data

[EXP\_Vfb\_00118]

The component requires access to non volatile data provided by an AUTOSAR service

[EXP\_Vfb\_00119]

The component provides access to non volatile data to an AUTOSAR service

[EXP\_Vfb\_00138]

23 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

PPort NV data No

PRPort NV data No

RPort NV data Yes

PPort NV data Yes

PRPort NV data Yes

**SeatHeating**

IO

Setting

**<<Interface>> HeatingElementControl**

**ApplicationErrors:**  HardwareProblem

IN ARGUMENTint32 Power,

POSSIBLEERROR=HardwareProblem)

**Operations:** SetPower(

<span id="page-23-1"></span>**Figure 3.6: Example showing the use of the Client-Server Interface "HeatingElementControl" to type the Port "HeatingElement" of the component "SeatHeatingControl" and the port "Setting" of the component "SeatHeating"**

A component providing a sender-receiver interface generates values for the data-

In the example of [Figure 3.7,](#page-24-1) the component "SeatSwitch" generates values for the Boolean value "PassengerDetected" through its port "Switch". Similarly, the component "SeatHeatingControl" can read the data-element "PassengerDetected"

AUTOSAR CP Release 4.4.0

The component provides and requires access to/from non volatile data of an AUTOSAR service

24 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Table 3.2: Semantics of the port-icons**

<span id="page-23-0"></span>When a PPort of a component provides a client-server interface, the component to which the port belongs provides an implementation of the operations defined in the

In the example of [Figure 3.6,](#page-23-1) the component "SeatHeating" implements the operation "SetPower" and makes it available to other components through the port "Setting". The component "SeatHeatingControl" uses the operation "SetPower" and expects

such an operation to be available through the port "HeatingElement".

interface.

**SeatHeatingControl**

PowerManagement

elements defined in the interface.

through its port "SeatSwitch".

HeatingElement

Calibration

ecuMode

SeatSwitch

DialLED

nv

Setting

AUTOSAR CP Release 4.4.0

PowerManagement

HeatingElement

Calibration

ecuMode

**SeatHeatingControl**

SeatSwitch

**SeatSwitch**

**DataElements:**

<span id="page-24-0"></span>**3.3.2 Port Compatibility**

Component Template" [\[6\].](#page-103-6)

mappings (see section [3.9.1\)](#page-39-1).

data) can be compiled in this case.

Switch

**<<Interface>> SeatSwitch**

boolean PassengerDetected

IO

DialLED

nv

Setting

25 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-24-1"></span>**Figure 3.7: Example showing the use of the Sender-Receiver Interface "SeatSwitch" to type the Port "SeatSwitch" of the components "SeatHeatingControl" and the port "Switch" of the component "SeatSwitch"**

A receiver port can only be connected to a compatible provider port. [Table 3.3](#page-25-2) gives an overview over the compatibility of ports. The following comments describe some basic compatibility rules. Please note that this overview only contains some basic rules. A more comprehensive and detailed description is given in the "Software

(1) For each element in the interface of the require port there must be a compatible element in the interface of the provide port. The mapping is realized implicitly via the shortname of the element or explicitly via explicit

(2) For mode switch ports all elements of the interface of the provide port must

For example, a Require Port that expects a fixed parameter can only be connected to a Port that provides a fixed Parameter. This is because this fixed data may be used in a compilation directive like #if and only macro #define (fixed

(3) Require and provide port are both service ports or are both not service ports. (4) For connecting ports with Sender Receiver Interface, Parameter Interface or Non Volatile Data Interface, corresponding elements must have compatible

have a corresponding element in the interface of the require port.

implementation policies (see "Software Component Template" [\[6\]\)](#page-103-6).

(5) PRPorts typed by a parameter interface is not supported.

Trigger Mode

Switch

AUTOSAR CP Release 4.4.0

no no no

no no no

no no no

(1,3)

no no

no

(1,2,3)

26 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Kind of port**

PPort or PRPort **Kind of interface**

Sender Receiver

Non Volatile Data

Client Server

Mode Switch

<span id="page-25-0"></span>**3.3.3 Data Type Policies**

**3.4 Connectors**

Parameter yes

RPort or PRPort

Parameter Non

no yes

no yes

no no no yes

Trigger no no no no yes

<span id="page-25-2"></span>**Table 3.3: Compatibility of kinds of ports (numbers in this table correspond to the compatibility rules described before)**

Data elements on a port are typed properly as part of the port interface description of a SWC. However it should be noted though that the data type of elements to be communicated between two ports can be overridden by the integrator by overriding the data type using a data type policy which allows for reducing the number of bits to be transmitted over a physical network. The data type has to be compatible and

During the design of an AUTOSAR system, ports between components that need to communicate with each other are hooked up using assembly-connectors. Such an

assembly-connector connects one RPort or PRPort with one PPort or PRPort.

<span id="page-25-1"></span>usually result in loss of precision and introduce quantization artifacts.

yes (1,3,4,5) Volatile Data

(1,3,4)

yes (1,3,4,5)

(1,3,4)

no no no no no yes

Client Server

(1,3)

Sender Receiver

yes (1,3,4)

(1,3,4,5)

yes (1,3,4)

**PM: PowerManagement**

PowerStatus

SeatHeating

WindowDefrost

**SHFrontRight: SeatHeating**

AUTOSAR CP Release 4.4.0

**SHFrontLeft: SeatHeating**

IO

27 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**SHCFrontLeft: SeatHeatingControl**

PowerManagement

Calibration

ecuMode

**SHCFrontRight: SeatHeatingControl**

PowerManagement

DialLED HeatingElement

IO IO

Calibration

ecuMode

<span id="page-26-0"></span>**Figure 3.8: Example of the use of eight assembly-connectors to connect the ports of seven components**

For the case of sender-receiver communication, the presence of an assemblyconnector represents the fact that the data generated by the PPort on the connector is transmitted to the RPort. In the example of [Figure 3.8](#page-26-0) the data generated on the PPort "DialLED" of the component "SHCFrontRight" (of component-type "SeatHeatingControl") is transmitted to the RPort "LED" of the component

For the case of client-server communication, an invocation of the operations provided on a PPort is possible from the components that have an RPort connected to this PPort. In the example of [Figure 3.8:](#page-26-0) when the component "SHDialFrontLeft" invokes an operation through the port "Position", this operation will be invoked on the port

Both for sender-receiver communication and for client-server communication, one PPort can be connected to one or more RPorts (for multicast sending and multiple clients connected to a server, respectively). In the example of [Figure 3.8,](#page-26-0) the data coming out of the port "SeatHeating" of the component "PM" is sent to both

Furthermore, in sender-receiver communication one or more PPorts can be connected to one RPort (e.g. for information collected from different senders in a

The exact communication behavior that such a connector represents depends on the kind of operations or data that is provided and/or required on the ports that the

HeatingElement

SeatSwitch

DialLED

nv

SeatSwitch

Setting

nv

"SHDialFrontRight" (of component-type "HeatingDial").

"Setting" of the component "SHCFrontLeft".

single receiver).

connector connects.

components "SHCFrontLeft" and "SHCFrontRight".

Setting

**SHDialFrontLeft: HeatingDial**

IO

**SHDialFrontRight: HeatingDial**

Position

LED

Position

LED

AUTOSAR CP Release 4.4.0

.⌋ ()

28 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The exact meaning of "compatibility" is defined in the Software Component Template [\[6\].](#page-103-6)

The AUTOSAR-Services are an exception to this rule. The connections related to AUTOSAR-Services are made later in the AUTOSAR-method, namely during ECU-configuration. See [AUTOSAR](#page-66-0) 

[EXP\_Vfb\_00008] ⌈ At configuration time, all components instantiated on the VFB

[EXP\_Vfb\_00009] ⌈ At configuration time, all communication possibilities between components on the VFB are modeled through the presence of connectors. Communication between ports not connected through such a connector is not

[EXP\_Vfb\_00010] ⌈ An assembly-connector connects exactly one PPort or PRPort

[EXP\_Vfb\_00113] ⌈ An assembly-connector can connect one PPort or PRPort with one RPort or PRPort only if their port types, interfaces and attributes, characterizing

The occurrence of an unconnected port is not per se a design mistake. It can be valid when an application provider for the data element is absent and the default init value is good enough to operate with or it could be that an end point was removed from the

A PRPort is never considered unconnected, even if there are no connectors actually

If a PPort of a sender receiver communication is unconnected then the data being published by the provider will not appear on the VFB and as such will not be

If an RPort of a sender receiver communication is unconnected then the RPort shall

If a PPort of a client server communication is not connected the server will not

system because it is subjected to variability (See section Variant Handling).

<span id="page-27-0"></span>their communication abilities, are compatible with each other<sup>7</sup>

are known⌋ ()

possible.<sup>6</sup>

⌋ ()

with exactly one RPort or PRPort⌋ ()

**3.4.1 Unconnected Ports**

**3.4.1.1 Unconnected PRPorts**

**3.4.1.2 Unconnected Sender/Receiver Ports**

accessible by any other software component.

**3.4.1.3 Unconnected Client/Server Ports**

provide the initial value and report of an unconnected RPort.

referring to it.

receive any requests.

[Services,](#page-66-0) for a deeper explanation.

6

7

AUTOSAR CP Release 4.4.0

**SH: SeatHeating**

IO

PowerManagement

29 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

If an RPort of a client server communication is unconnected then the RPort shall

A sub-system consisting of usages of components and connectors is packaged into a "composition". In AUTOSAR, the usage of a component-type within a composition is called a "prototype". A composition is itself a component-type and can have its own ports. Compositions can be used as structuring elements to build up hierarchical

[Figure 3.9](#page-28-1) shows the definition of the composition "SeatHeatingControlAndDrivers". This composition contains three prototypes: the prototype "SHDial" (of componenttype "HeatingDial"), the prototype "SHC" (of component-type "SeatHeatingControl") and the prototype "SH" (of component-type "SeatHeating"). The composition itself is

> **SHC: SeatHeatingControl**

**SeatHeatingControlAndDrivers**

PowerManagement

HeatingElement

ecuMode

**Figure 3.9: Example of the definition of the Composition "SeatHeatingControlAndDrivers"**

<span id="page-28-1"></span>[Figure 3.10](#page-29-1) shows the use of a composition as a component-type. [Figure 3.10](#page-29-1)  essentially shows another composition containing three prototypes: the prototypes "SHFrontLeft" and "SHFrontRight" (both of type "SeatHeatingControlAndDrivers") and

A component-type in AUTOSAR is either a "composition" or "atomic". A composition is defined through interconnected prototypes (as in [Figure 3.9\)](#page-28-1). An atomic

When designing a composition, service ports have to be specially handled. The configuration of AUTOSAR services takes place in the ECU configuration phase by adding the necessary service components and connecting them to the flattened set of atomic software components which require access to the services. As a

IODial nv Calibration IOHeating

SeatSwitch

DialLED

component cannot be further decomposed into smaller components.

Setting

<span id="page-28-0"></span>report of an unconnected RPort.

**3.5 Compositions versus atomic components**

systems with an arbitrary number of hierarchies.

a component-type and has seven ports.

**SHDial: HeatingDial**

IO

SeatSwitch

Position

LED

the prototype "PM" of type "PowerManagement".

**PM: PowerManagement**

PowerStatus

SeatHeating

WindowDefrost

AUTOSAR CP Release 4.4.0

30 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

consequence, compositions are not allowed to have ports for use with services. For

Calibration

Calibration

**Figure 3.10: Example of the use of the Composition "SeatHeatingControlAndDrivers"**

<span id="page-29-0"></span>**3.6 Relationship between the VFB and the ECU Software** 

When a sub-system consisting of atomic components and assembly-connectors is deployed on a network of ECUs, all atomic components are mapped on an ECU. The corresponding connectors between the components are implemented by intra- or

In the example of [Figure 3.11,](#page-30-0) atomic components "SHDialFrontLeft" and "SHCFrontLeft" are mapped onto "ECU1", whereas the atomic component "PM" is mapped onto "ECU3". This implies that the connectors between the first two components are handled within ECU1, whereas the connection between the component "SHCFrontLeft" and the component "PM" will run through a network

more details about services, see [AUTOSAR Services.](#page-66-0)

**SHFrontLeft: SeatHeatingControlAndDrivers**

SeatSwitch PowerManagement

nv

IODial

IOHeating

IOHeating

**Architecture**

inter-ECU communication mechanisms.

connection between ECU1 and ECU3.

<span id="page-29-1"></span>IODial

**SHFrontRight: SeatHeatingControlAndDrivers**

SeatSwitch PowerManagement

nv

RTE3

…

**PM: PowerManag ement**

BSW3

**PM: PowerManag ement**

AUTOSAR CP Release 4.4.0

**HFront Right: SeatHe ating**

**SHCFrontRight: SeatHeatingControl**

…

31 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

VFB

…

<span id="page-30-0"></span>**Figure 3.11: Example illustrating the mapping of a composition of components on three ECUs.**

[Figure 3.12](#page-31-0) shows the standard component-view on the AUTOSAR layered software architecture, which is the architecture of a single AUTOSAR ECU. The "AUTOSAR Interface" of a component refers to the full set of ports of a component (as defined before, a port-interface characterizes a single port of a component). A "Standardized AUTOSAR Interface" is an AUTOSAR Interface which is standardized by AUTOSAR. Typically, an AUTOSAR service will have such a "Standardized AUTOSAR Interface". For a formal definition of the term AUTOSAR Interface and Standardized

**SHDialFront Right: HeatingDial**

**HFront Left: SeatHe ating**

IO IO IO IO

…

AUTOSAR Interface see specification "Layered Software Architecture" [\[5\].](#page-103-4)

Power Management

ECU1 ECU3

ECU2

…

RTE1

…

**SHCFrontLeft: SeatHeatingControl**

nvecuMode Calibration

**SHCFrontLeft: SeatHeatingControl**

…

**SHDialFrontL eft: HeatingDial**

> **SHDialFrontL eft: HeatingDial**

IO

BSW1

**Application Software Component**

**AUTOSAR Interface**

**Complex Drivers**

**AUTOSAR Interface**

AUTOSAR CP Release 4.4.0

**..............**

**Standardized Interface**

**ECU Abstraction**

**Standardized Interface**

**AUTOSAR Interface**

**Microcontroller Abstraction**

AUTOSAR Software

32 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

ECU-Hardware

Basic Software

**Figure 3.12: Component-View on the AUTOSAR layered software architecture**

[Figure 3.13](#page-32-1) shows what a possible concrete architecture of ECU1 out of the example of [Figure 3.11](#page-30-0) might look like. The atomic software components that are mapped on ECU1 are hooked into the Run-Time Environment that is generated for ECU1. This Run-Time Environment will typically implement the local connections between the

In addition, the Run-Time Environment has the responsibility to route information that is coming from or going to remote components. In the example, the port "Power Management" is routed to the communication stack in the underlying basic software. The RTE also hooks up the component "SHCFrontLeft" to local standardized AUTOSAR services, such as the local non-volatile memory (through the port "nv")

and information on the local state of the ECU ("through the port "ecuMode").

**AUTOSAR Runtime Environment (RTE)**

**Standardized Interface Communication Standardized Interface**

**Sensor Software Component**

**AUTOSAR Interface**

**Actuator Software Component**

**AUTOSAR Interface**

> **Standardized AUTOSAR Interface Services Standardized Interface**

**AUTOSAR Interface**

**Standardized Interface**

> **Operating System**

**Standardized**

<span id="page-31-0"></span>Note: This figure is incomplete with respect to the possible interactions between the layers.

local components "SHCFrontLeft" and "SHDialFrontLeft".

**Interface**

**Application Software Component**

**AUTOSAR Software Component**

> **Standard Software**

**Interface**

**VFB & RTE relevant**

**RTE relevant BSW relevant**

**Possible interfaces inside Basic Software (which are not specified within AUTOSAR)**

AUTOSAR CP Release 4.4.0

AUTOSAR Software

**SHDialFrontLeft: HeatingDial**

IO

**ECU Abstraction Component**

IO

[EXP\_Vfb\_00120]

**Standardized Interface Microcontroller Abstraction**

33 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

ECU-Hardware

<span id="page-32-1"></span>**Figure 3.13: Example showing the relationship between the components mapped on an ECU and the ECU Software Architecture**

This section gives a final overview of the various kinds of components that are

**Standardized Interface**

**Communication Standardized Interface**

Basic Software

Kind Description Illustration

The Application Software Component is an Atomic Software Component that implements (part of) an application. It can use all AUTOSAR communication mechanisms and services. The Application Software Component interacts with sensors or actuators through a Sensor-Actuator Software

 **Manager**

**SHCFrontLeft: SeatHeatingControl**

**NvBlockSw Component**

nvPower

 Management

RTE

**Standardized Interface**

> **Operating System**

relevant to AUTOSAR.

Application software component

**Standardized**

**Interface**

<span id="page-32-0"></span>**3.7 Kinds of software components**

Component.

Calibration

ecuMode

**ECU NvRam**

**State Manager**

AUTOSAR CP Release 4.4.0

**<<ApplicationSw ComponentType>>**

[EXP\_Vfb\_00121]

**<<SensorActuatorSw ComponentType>>**

[EXP\_Vfb\_00122]

**<<ParameterSw ComponentType>>**

[EXP\_Vfb\_00123]

**<<CompositionSw ComponentType>>**

IO

34 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The Sensor-Actuator Software Component is an Atomic Software Component that handles the specifics of a sensor and/or actuator. It directly interacts with the ECU-Abstraction (this is illustrated by a port called "IO"). See Chapter [6,](#page-62-0) [Interaction with](#page-62-0) 

A Parameter Software Component provides parameter values. These can be fixed data, const or variable. This Software Component allows for data access to either fixed data or calibration data. See chapter [10.](#page-76-0)

A Composition Software Component encapsulates a collaboration of Software Components, thereby hiding detail and allowing the creation of higher abstraction levels. Through delegation connectors a composition software component explicitly specifies, which ports of the internal components are visible

Composition Software Components are a specialized type of Software Components, e.g. they can be part of further Composition Software

[hardware.](#page-62-0)

.

from the outside.

Components.

Sensoractuator software component

Parameter software component

Composition software component

AUTOSAR CP Release 4.4.0

[EXP\_Vfb\_00124]

**<<ServiceProxySw ComponentType>>**

[EXP\_Vfb\_00125]

**<<ServiceSw ComponentType>>**

[EXP\_Vfb\_00126]

**<<EcuAbstractionSw ComponentType>>**

[EXP\_Vfb\_00127]

**<<ComplexDeviceDriverSw ComponentType>>**

IO

35 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Service Proxy software component

Service software component

ECU-

abstraction software component

Complex driver software component The Service Proxy SW Component is responsible for distribution of modes throughout the system. Once deployed each ECU should have a copy of every instance of this software component type. However at the VFB level only one is

A Service Software Component provides standardized services through standardized interfaces. To provide these services, this component may interact directly with certain other basic-software modules (this is represented by the

double arrow). See Chapter [7.](#page-66-0)

The ECU-Abstraction Software Component provides access to the ECU's specific IO capabilities. These services are typically provided through client-server PPorts and are used by the sensoractuator software components. The ECU-abstraction may directly interact with certain other basicsoftware modules (this is represented by the double arrow). See Chapter [6,](#page-62-0) [Interaction with](#page-62-0) 

The Complex Driver Software Component generalizes the "ECUabstraction component". It can define ports to interact with other components in specific ways and can also interact directly with other basic-software modules. The purpose of the Complex Driver Software Component is described further in Section [6.5](#page-64-2) [Complex](#page-64-2) 

necessary.

[hardware.](#page-62-0)

[Driver.](#page-64-2)

AUTOSAR CP Release 4.4.0

[EXP\_Vfb\_00128]

**<<NvBlockSw ComponentType>>**

36 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

NVBlock software component

<span id="page-35-1"></span>**3.8.1 Background**

connected).

certain events).

The NV Block Software Component allows SWC-S access to non volatile data. Specifically this block allows for the modeling of the NV data at the VFB level. It is the responsibility of the NV Block to map individual NV data elements to NV Blocks and to interact with the NV Manager in the BSW. The behavior of this component is to be generated based on the port

**Table 3.4: Kinds of software components**

The VFB is a system modeling and communication concept, which allows components to be distributed in a network of ECUs. The interaction possibilities between a component and other components are described through the component's ports and their associated interfaces, which define the operations, data-elements, mode-groups or calibration parameters that are provided or required by the component. Through the same communication mechanisms, the component can interact with standardized AUTOSAR services (available on each properly configured AUTOSAR ECU) or the ECU-specific IO capabilities (available on the specific ECU on which the appropriate hardware is present and to which the correct devices are

However, implementations of components need access to additional resources, mainly memory (the component's implementation typically needs memory to maintain its internal state) and CPU-power (the component's implementation contains code that must be executed according to a certain timing schedule or in response to

As these scheduling issues are closely linked to the communication needs of the component, the RTE must provide both aspects. Therefore, the RTE must provide a

o Provide values for data-elements in the component's PPorts

Appropriate mechanisms through which the component's implementation (for

o Read/Consume values for data-elements in the component's RPorts

o Provide implementations for the operations in the component's PPorts o Invoke operations provided by other components through the

services in the RTE.

complete environment for the component, including:

component's RPorts

o Etc.

example in a programming language like "C") can:

o Access the component's calibration parameters

<span id="page-35-0"></span>**3.8 Resources for components and "runnables"**

AUTOSAR CP Release 4.4.0

Appropriate mechanisms through which the component's implementation (for

o Events related to physical occurrences (i.e. a triggered event). Appropriate mechanisms through which the component's implementation can

As an AUTOSAR ECU typically is a multi-threaded environment, the RTE

This section introduces the AUTOSAR construct that addresses these various needs: the "runnable". Note that there are use cases where a SoftwareComponentType might be defined with no InternalBehavior resp. Runnable. For example, NvBlockSoftwareComponent does not require any RunnableEntity if there is no need

The "atomicity" of an atomic software-component refers to the fact that the component cannot be divided in smaller components and must therefore be mapped

For example, [Figure 3.14](#page-36-1) shows a logical component view of the mapped application-software component "SHCFrontLeft" on a specific ECU. Through its ports, the component expresses which information it requires from and provides to other

**SHCFrontLeft: SeatHeatingControl**

access other common resources, such as instance-specific memory

must also provide all common synchronization mechanisms

o Fixed-time schedules (for example: many components need to run

o Events related to the communication mechanisms (for example some components might want to be notified upon the reception of data from

example "C" functions) is invoked in response to:

"cyclically")

other components)

<span id="page-36-0"></span>to proxy any NvMService port or NvMAdmin port.

Calibration

ecuMode

**3.8.2 The "runnable" concept**

onto a single ECU.

components.

37 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

RTE

<span id="page-36-1"></span>**Figure 3.14: Component-view on the interaction between an atomic software component and the RTE on an ECU**

nv

Power

Management

SeatSwitch

Setting

AUTOSAR CP Release 4.4.0

Setting

Setting

38 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

be implemented as a direct function-call into the calling component.

The usage of the word "runnable" is for example consistent with the "Runnable" Interface in Java: "the Runnable Interface should be implemented by any class whose instances are intended to be

In certain cases, optimization of the RTE could cause a runnable entity to be started directly from another software-component without real intervention of the RTE. For example a synchronous call to a component that runs on the same ECU and can execute within the context (task) of the caller could

However, the actual implementation of a component consists of a set of "runnable

instructions (provided by the component) that can be started by the Run-Time

**SHCFrontLeft: SeatHeatingControl**

**Implementation**

Power Management

**Figure 3.15: Implementation-view on the interaction between an atomic software component and the RTE on an ECU**

[Figure 3.15](#page-37-0) shows an example of this. Logically, the component-type "SeatHeatingControl" has defined six ports, through which it wants to interact with other components or services. The implementation of the component on the other hand contains two runnables: "MainCyclic" and "Setting". The component requires the runnable "MainCyclic" to be invoked cyclically (at a specific rate) by the RTE. The component requires that the second runnable "Setting" is invoked whenever another component invokes an operation on the PPort "Setting". The implementation of the runnables will use the operations provided by the RTE to actually for communication via the ports of the component. E.g. to access the information "PassengerDetected" provided to the component through the RPort "SeatSwitch" the

SeatSwitch

(also more simply called "runnables"). A "runnable entity" is a sequence of

Rte\_Read\_SeatSwitch\_PassengerDetected()

entities"<sup>8</sup>

<span id="page-37-0"></span>RTE

8

9

executed by a thread".

Calibration

Environment<sup>9</sup>

.

MainCyclic

ecuMode

nv

AUTOSAR CP Release 4.4.0

39 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<sup>10</sup> Within this discussion, it is not necessary to make a distinction between "processes" (heavy-weight tasks which are often protected from other processes through memory-management) and "threads"

runnable "Setting" will invoke the operation

In general, an atomic software-component can provide just one runnable or it can contain a large number of runnables. A runnable can be a very simple piece of code

[EXP\_Vfb\_00043] ⌈ At configuration time, the runnables of a component must be

A "runnable entity" runs in the context of a "task"<sup>10</sup>. The task provides the common resources to the "runnable entities" such as a context and stack-space. Typically the operating-system scheduler has the responsibility to decide during run-time when which "task" can run on the CPU (or multiple CPUs) of the ECU. There are many standard strategies that schedulers can use (e.g. priority-based preemptive, round-

**3.8.3 The implementation of a component and the role of the RTE**

used to hook up the component with other components at the VFB-level

"runnables" which are pieces of code that can be executed by the RTE

the operations that it requires from other components

Ensure that the runnables are invoked at the correct times

Provide all other resources the component needs

(light-weight tasks running inside a process). The "task" refers to both.

In conclusion, the implementation of an atomic software-component essentially

A model of the component (using the concept of ports and port-interfaces) that is

An implementation ("code"). The implementation of the component is structured in

A software-component description [\[6\]](#page-103-6) in which the component describes

Which runnables need to be called in response to events related to

How the component would like to access the information in its ports or invoke

Any other resources the component requires, such as AUTOSAR services or

Provide the functions that the component needs to access data or invoke

In a properly configured AUTOSAR ECU, the RTE (in cooperation with a properly configured basic software), will satisfy the component's requirements. The RTE will

"Rte\_Read\_SeatSwitch\_PassengerDetected()".

known⌋ ()

<span id="page-38-0"></span>robin, time-triggered…).

consists of three aspects:

local memory

operations

for example:

requirements on the RTE. These include:

communication or other sources

Which runnables need to be called cyclically

that executes a simple algorithm or a complex program.

AUTOSAR CP Release 4.4.0

40 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

[EXP\_Vfb\_00141] ⌈ A conversion block involving either IDENTICAL, LINEAR, TEXTTABLE, SCALE\_LINEAR or SCALE\_LINEAR\_AND\_TEXTTABLE data types shall use the COMPU-METHODS for the respective data types to determine the

<span id="page-39-0"></span>**3.9 Interface Conversion Blocks**

<span id="page-39-1"></span>Incomplete conversion will not be allowed⌋ ()

**3.9.1.1 Interface Element Mapping**

elements of the other interface.

**3.9.1.2 Linear Data Conversion**

conversion function.⌋ ()

SCALE\_LINEAR\_AND\_TEXTTABLE, where the

equal to the internal representation and the

per range in one or more ranges (SCALE\_LINEAR only).

**3.9.1 Supported Conversions and Mappings**

When software components are developed by different organizations (e.g. two distinct suppliers delivering code to an OEM who integrates the SWCs) it may happen that two or more SWCs have the same engineering semantics but are represented with different data types. Instead of requiring the integrator to develop specific SWC conversion software the VFB will add a conversion block to a connector connecting Sender Receiver ports with mismatched interface definitions at the VFB level. The addition of this conversion block allows the designer to add which elements of the provided port map to the elements of the required port as well as provide the conversion semantics. In the RTE these mappings will be described with the PortInterfaceMappings. This construct maps an interface pair to the connection.

[EXP\_Vfb\_00140] ⌈ If a P-port specified by a Sender Receiver Interface is connected to an R-port with an incompatible interface then a conversion block must be added for the connector to allow the designer to describe the conversion.

In case two interfaces only differentiate in the shortnames of their elements, then a mapping can be provided which maps the elements of the one interface to the

If the elements of two interfaces are logically equivalent but the range and resolution are different, then the linear conversion factor can be calculated out of the semantical information of the elements. In this case the data semantics is described using a CompuMethod with category IDENTICAL, LINEAR, SCALE\_LINEAR or

IDENTICAL category means that the value of the physical representation is

 LINEAR, SCALE\_LINEAR or SCALE\_LINEAR\_AND\_TEXTTABLE categories mean that the internal representation is calculated out of the physical representation by means of a linear formula (factor \* external value + offset)

AUTOSAR CP Release 4.4.0

41 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

In case the data semantics is described using a list of values (CompuMethod with category TEXTTABLE) or partially described using a list of values (CompuMethod with category SCALE\_LINEAR\_AND\_TEXTTABLE), then an explicit mapping needs

[EXP\_Vfb\_00142] ⌈ A conversion block involving TEXTTABLE or SCALE\_LINEAR\_AND\_TEXTTABLE data types shall use explicit mapping of each

The following examples show the conversion of data that is described using

1) A software component (A) that provides the vehicle speed in m/s with resolution 0,1 m/s can be connected with a component (B) that requires the vehicle speed in m/s with a resolution of 0,01 m/s if both components assume a **linear** relation between physical representation and internal representation.

Example: Component A provides the value 100 (internal representation for 10 m/s). Multiplying the value with 10 we get the value 1000 as input for component B (internal representation of 1000 in component B corresponds to

2) A special case of data scaling is the conversion of units: Software component (A) that provides the vehicle speed in m/s can be connected with a component (B) that requires the vehicle speed in km/h if both components assume a **linear** or **identical** relation between physical representation and internal

Example: Component A provides the value 10 (internal representation for 10 m/s). Multiplying the value with 3,6 we get the value 36 as input for component B (internal representation of 36 corresponds to 36 km/h which is equivalent to

CompuMethods with category LINEAR and IDENTICAL:

internal (A) = 10 \* physical as m/s internal (B) = 100 \* physical as m/s

internal (B) = 100 \* physical as m/s

= 100 \* (internal (A) / 10)

= 10 \* internal (A)

The foll

10 m/s)

10 m/s)

**3.9.1.3 Data Mapping**

to be given for each individual value.

RPort table element to a PPort table element.⌋ ()

representation.

internal (A) = physical as m/s internal (B) = physical as km/h

internal (B) = physical as km/h

= 3,6 \* physical as m/s = 3,6 \* internal (A)

AUTOSAR CP Release 4.4.0

42 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Typically designers will define collections of validated assignments for Software System Constants and Post Build Variant Criterions. These collections of value

design which was conditional upon the Variation Point will exist in the design.

It is possible in a conversion block to mix both linear conversion and texttable

An example would be a conversion block consisting of an input value of type uint8 which is linearly converted in the range 0..200 and has 2 texttable mappings for the

To support variation in automotive applications AUTOSAR has a mechanism referred to as variant handling. This allows designers at many levels to put together a super set of functionality and choose which actual pieces of this functionality will be enabled in a specific variant. The place in the design where a choice is given between 2 or more variants is called a variation point. The time at which a choice

Although variability could exist at function design time and run-time AUTOSAR explicitly prohibits the later and does not provide support for the function design time.

To choose a variant the AUTOSAR designer must assign no later than the required binding time one of a predefined set of values to a Software System Constant or to a Post Build Variant Criterion. The Post Build Variant Criterion is used for enabling Post Build binding times while the Software System Constant can be used for

By assigning a value to either a Software System Constant or Post Build Variant Criterion the AUTOSAR system can determine which variant is enabled for each Variation Point in the design by evaluating either a Software System Dependant Formula (uses System Constants to determine if a Variation Point is enabled or disabled) or by evaluating one or more a Post Build Variant Conditions (uses Post Build Variant Criterions to determine if a Variation Point is enabled or disabled). If the Variation Points Formula or Condition evaluates to true then the element in the

<span id="page-41-1"></span>must be made is called the latest binding time. Binding earlier is always allowed.

**3.9.1.4 Mixed Conversion**

**3.10 Variant Handling**

**3.10.1 Binding Times**

<span id="page-41-2"></span>**3.10.2 Choosing a Variant**

 System Design Code Generation Pre Compile Link Time Post Build

mappings (SCALE\_LINEAR\_AND\_TEXTTABLE).

AUTOSAR supports several discreet binding times:

everything that has a latest binding time of Link Time.

<span id="page-41-0"></span>values 254 "SensorNotAvailable" and 255 "SensorFault".

AUTOSAR CP Release 4.4.0

43 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

assignments are also known as Predefined Variants. Predefined Variant Sets are typically defined at a composition level like a subsystem or system design. A complete variant for a system therefore typically exists of a collection of Predefined

Although variability exists within the internal behavior of Software Components from

The existence of a Software Component either Atomic or Composition can be subjected to the existence of a Variation Point. If a Variation Point exists and its conditions (see section choosing a Variant) evaluate to true then the Software Component exists and its behavior will be scheduled and its ports produce output. If the Component however is removed from a composition (I.e. application or system design) then all Software components which are connected to the removed Software Component will have ports which will be considered unconnected and will behave as unconnected ports (see section Unconnected Ports for more details) and non of the behavior of the removed component will execute. Software Components variability in

Ports on a Software Component can also be subjected to variability. However their latest binding time is Pre Compile time and as such their variability can only be constrained using Software System Constants. If a Port is removed from the design then any connecting port must behave as an unconnected port. In a properly configured system if a Port is "disabled" the connector connecting to this port should

A connection between two ports can be subjected to variability with a binding time of Post Build. If a connector is "disabled" then the two ports at either end of the

<span id="page-42-0"></span>Variants binding every Variation Point in the system.

Software Component Variability

**3.10.3.1 Software Component Variability**

a Composition can be bound as late as Post Build.

also be subjected to the same variability conditions.

connector must behave as unconnected ports.

a VFB perspective only three elements of variability are of interest:

**3.10.3 Variability**

Port Variability

Connector Variability.

**3.10.3.2 Port Variability**

**3.10.3.3 Connector Variability**

AUTOSAR CP Release 4.4.0

44 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

This section specifies the communication mechanisms of the VFB, which atomic

Section [4.2,](#page-43-2) Error types, defines the types of errors that can appear in both Sender-

Section [4.3,](#page-43-3) [Sender-Receiver communication,](#page-43-3) defines the functional semantics of sender-receiver communication in more detail. This section also defines the communication attributes that define the exact characteristics of the communication patterns provided by AUTOSAR. Some details related to mode-switches are covered

Errors are divided into two simple classes: infrastructure errors and application

Infrastructure errors are returned when the infrastructure between the sender and the receiver, for sender-receiver communication, or between the client and the server, for client-server communication, failed. A typical example of an infrastructure error is a timeout. In case the client does not receive a response from the server within a certain amount of time (because the communication channel between client and server is not available or a message was lost) a "time-out" infrastructure error is returned to the client. The possible infrastructure errors are standardized by

Application errors are application-specific and must be defined as part of the senderreceiver interface, for sender-receiver communication, or client-server interface, for

The sender-receiver pattern enables the distribution of information where a sender distributes information to one or several receivers or a receiver receives information from several senders. [Figure 4.1](#page-44-1) gives an example how sender-receiver

<span id="page-43-2"></span>Section [4.4, Client-Server communication,](#page-52-0) does the same for client-server.

software components can use to communicate with each other.

Receiver and Client-Server communication models.

in Chapter [8, Mode Management.](#page-70-0)

<span id="page-43-0"></span>**4 Communication on the VFB**

<span id="page-43-1"></span>**4.1 Introduction**

**4.2 Error types**

errors.

AUTOSAR.

<span id="page-43-3"></span>client-server communication.

**4.3 Sender-Receiver communication**

communication is modeled in the AUTOSAR VFB View.

AUTOSAR CP Release 4.4.0

**Receiver 1**

**Receiver 2**

45 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Each data-element with "last-is-best"-semantics in a PPort of a sender-component always has a current value. The initial current value of such a data-element can be defined through configuration of the VFB (see attribute "INIT\_VALUE" in [Table 4.1](#page-46-1)

**Figure 4.1: Example of sender-receiver communication at VFB level**

<span id="page-44-1"></span>In this example there are two assembly-connectors connecting the PPort of the

The sender-receiver interface associated with those ports consists of data-elements

The type of a data-element can be something very simple (like an "integer") or can be a complex (potentially large) data type (e.g. an array or a string). The transfer of a

[EXP\_Vfb\_00011] ⌈ At configuration time, the data-type of each data-element in a

A sender can provide a new value for each data-element defined in the Sender-Receiver Interface. The precise semantics depend on whether the data-element is

[EXP\_Vfb\_00012] ⌈ At configuration time, each data-element in a sender-receiver

Each data-element with "last-is-best" semantics can be configured to support invalidation. If the "last-is-best" data-element supports invalidation, the sending component can indicate the receivers that the data-element is "invalid" (see attributes

[EXP\_Vfb\_00101] ⌈ At configuration time, it must be known for each "last-is-best" data-element in a sender-receiver interface, whether the data-element supports the

component "Sender" with the RPort of "Receiver 1" (respectively "Receiver 2").

that define the data that is sent by the sender and received by the receivers.

defined to be of type "last-is-best" or whether the data-element is "queued".

RECEIVE\_INVALID and CAN\_INVALIDATE in [Table 4.1](#page-46-1) and [Table 4.2\)](#page-49-0).

interface must be defined to have either "queued" or "last-is-best" semantics⌋ ()

value, even of a complex data type, is always logically atomic.

sender-receiver interface is known⌋ ()

<span id="page-44-0"></span>ability to be "invalid" or not⌋ ()

**4.3.1 From the point of view of the sender**

**Sender**

Kind of dataelement or modeGroup

event

mode

not

available

available12

data

required

optional

not available

not

not

not available

available11

available

not

required

AUTOSAR CP Release 4.4.0

46 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

machine.

and in [Table 4.2\)](#page-49-0). The sending component can change the current value of the data-

When a data-element has "queued" semantics, the consecutive values produced by the sender are stored in a queue. The initial queue has length zero (no values are available). Each time the sender produces a new value, this value is added to the

A sending component does not know the identity and the number of receivers. Its behavior is independent of the presence or absence of receivers. Sender-receiver communication allows for a strong decoupling between sender and receiver. The sender just provides the information and the receivers decide autonomously when and how to use this information. It is the responsibility of the communication infrastructure to distribute the information. In certain cases, however, the sending application wants to be notified when the expected quality-of-service of the communication system between the sender and its receivers is known to be violated

[EXP\_Vfb\_00103] ⌈ At configuration time, it must be known for each data-element in a PPort or PRPort of a component, whether the component wants to be informed on

[Table 4.1](#page-46-1) gives an overview of the communication attributes that a sender can use to control the behavior of the sender-receiver communication pattern. These attributes

Description

the receiver side.

This attribute defines the initial value of the dataelement, seen by all receivers of this dataelement. This initial value can be overwritten by the attribute INIT\_VALUE on

In case this feature is used, the sender can invalidate a data-element.

This attribute defines the size of the input queue of the of mode switch notifications to a mode

queue, until an arbitrary and configurable number of entries has been reached.

(see attribute "TRANSMISSION\_ACKNOWLEDGEMENT" in [Table 4.1\)](#page-46-1).

successful transmission or timed-out transmission⌋ ()

template [\[6\]](#page-103-6)

of

mpSpec"

attribute

omSpec"

omSpec

<sup>11</sup> The initial condition of a queued data-element is the empty queue <sup>12</sup> The initial mode is defined as part of the ModeDeclarationGroup

Attribute/Feature

INIT\_VALUE

CAN\_INVALIDAT

MODE\_QUEUE\_L

E

ENGTH

Name

are defined at the level of a single data-element or mode-group.

Realization in software component

attribute "initValue"

"UnqueuedSenderCo

"canInvalidate" of "NonqueuedSenderC

"queueLength" of ModeSwitchSenderC

element, thereby overwriting the previous value of the data-element.

optional

optional

FALS

E

optional

TRUE

optional

not available

not available

not available

AUTOSAR CP Release 4.4.0

Normally, a sender must make an explicit functioncall to send a dataelement or change the current mode. "Implicit sending" means that a runnable can modify a data-element while it is running. After the

terminates, the RTE will make the latest value available to receivers of

The sending component is informed when the data has been sent correctly OR when the mode switch has been executed by the RTE. If the timeout occurs before this acknowledgement, the sender is informed of an

runnable

data-element.

infrastructure error.

best" semantics.

When this parameter is TRUE, the data-element is queued (=used for "events"). When this parameter is false, the data-element has "last-is-

the

"TransmissionAckno wledgementRequest" with attribute "timeout" or "ModeSwitchedAckR equest" with attribute

"isQueued" in "VariableDataPrototy

"timeout"

pe"

**4.3.2 From the point of view of the receiver**

47 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Table 4.1: Communication Attributes for a Sender**

<span id="page-46-1"></span>Details can be found in the "Software Component Template" [\[6\]](#page-103-6) and the "SWS RTE"

A receiver can access the value of each data-element defined in the Sender-

For a data-element that has "last-is-best" semantics, the receiver has access to the latest value of that data-element. Alternatively, the receiver is informed that the dataelement is "invalid" (in case the data-element supports this feature). The receiver may have access to the livelihood of the data-element, whether its value is valid or outdated. The livelihood is defined by configuring the VFB (see attributes

Receiver Interface associated with the RPort of the receiving component.

"TIME\_FOR\_RESYNC" and "ALIVE\_TIMEOUT" in [Table 4.2\)](#page-49-0).

IMPLICIT\_SEND "DataWriteAccess"

TRANSMISSION\_ ACKNOWLEDGE

MENT

IS\_QUEUED

<span id="page-46-0"></span>[\[7\].](#page-103-7)

Kind of dataelement or modeGroup

data event mode

AUTOSAR CP Release 4.4.0

48 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

[EXP\_Vfb\_00014] ⌈ At configuration time, the initial value of each last-is-best data-

[EXP\_Vfb\_00015] ⌈ The current value of a data-element seen by a receiving component, when a sending-component has not provided a value, is the configured

[EXP\_Vfb\_00017] ⌈ The initial value of the receiving component can be "invalid" if

[EXP\_Vfb\_00094] ⌈ At configuration time, it must be known for each last-is-best data-element in a RPort or a PRPort of a component whether the component wants

[EXP\_Vfb\_00095] ⌈ A receiver that gets informed of the livelihood of a data-element must configure the period of time between receptions. This threshold determines the

For a data-element that has "queued" semantics, the receiver has essentially one operation: to obtain the next data-element from the queue. In case the queue is empty, this fact is returned to the receiver. Otherwise, the next data-element value is read and taken from the queue (in other words, this is a "consuming read"). The capacity of the queue is defined by configuring the VFB (see attribute

[EXP\_Vfb\_00019] ⌈ The queue associated with a data-element with "queued"

[EXP\_Vfb\_00021] ⌈ At configuration time, the size of the receiver's queue must be

[EXP\_Vfb\_00023] ⌈ When the receiver's queue is full and a new value arrives, this

[EXP\_Vfb\_00024] ⌈ The receiver can be notified of "queue overflow" if it indicates

[Table 4.2](#page-49-0) gives an overview of the communication attributes that a receiver can use to control the behavior of the sender-receiver communication pattern. These

semantics is initially (before a sender has added values to the queue) empty⌋ ()

[EXP\_Vfb\_00020] ⌈ Logically, the queue is located on the receiver's side⌋ ()

[EXP\_Vfb\_00022] ⌈ The receiver's queue has first-in first-out semantics⌋ ()

attributes are defined at the level of a single data-element or mode-group.

Value Description

element in a RPort or a PRPort of a component must be defined⌋ ()

to get informed of the livelihood of the data-element⌋ ()

livelihood of the data-element: actual or outdated⌋ ()

"RECEIVER\_QUEUE\_LENGTH" in [Table 4.2\)](#page-49-0).

value is dropped ("queue overflow")⌋ ()

Attribute Name Attribute

that it desires this notification at configuration time⌋ ()

known⌋ ()

initial value of the RPort or PRPort⌋ ()

the data-element supports this⌋ ()

optional

optional

optional

optional

optional

optional

optional

optional

not available

not available

not

not available

not available

not available

available13

not

not available

not available

not available

available14

AUTOSAR CP Release 4.4.0

A receiver can optionally specify its own initial value, which overrides the initial

The receiver can specify how it wants to respond when an invalid value for a data-

Time allowed for resynchronization of data values after current data is lost, e.g. after an ECU reset.

The receiver specifies the maximum period of time it may take to receive a dataelement If the data-element is not received within the defined period, the data-element is

Normally, a runnable wishing to read a data-element needs to do this through an explicit call to the RTE. The "IMPLICIT\_RECEIVE" means that the runnable has access to the value of the dataelement that was available at the time of the start of the runnable. It does not need to invoke an explicit API to fetch

This implies that the receiving applications is notified by the RTE when a new value of a data-element or a modeswitch is received. This implies that the receiving component does not need to poll but can wait for new dataelements or mode-changes.

value of the sender.

element is received.

"outdated"

the latest data.

49 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

INIT\_VALUE

RECEIVE\_INVALID

TIME\_FOR\_RESYN

ALIVE\_TIMEOUT

RECEIVE\_EVENT

C

" initValue" of "NonqueuedR eceiverComS

"handleInvalid " in "NonqueuedR eceiverComS

" resyncTime"

"NonqueuedR eceiverComS

"aliveTimeout"

"UnqueudRec eiverComSpe

pec"

pec"

of

pec"

of

c"

ess"

"DataReceive dEvent" and "SwcModeSwi tchEvent"

<sup>13</sup> The initial condition of a queued data-element is the empty queue <sup>14</sup> The initial mode is defined as part of the ModeDeclarationGroup

IMPLICIT\_RECEIVE "dataReadAcc

FALSE

not available

optional

optional

optional

not available

not available

not available

TRUE

required

not available

not available

AUTOSAR CP Release 4.4.0

When this parameter is TRUE, the data-element is queued (=used for "events"). When this parameter is false, the data-element has "last-is-best"

Received values are added to the end of the queue and values are read (consuming) from the front of the queue (i.e. the queue is first-in-firstout). If the queue is full and another data-item arrives this data item is discarded and the receiver is informed by error-

handling mechanisms.

are of a primitive type.

When using a parameter interface one can type the mechanism for access of the parameters. This will allow for precompile time and compile time optimization when dealing with fixed data

A data-element is only passed to the application if the value of the data-element passes the conditions of the filter. If a newly received value for a data-element does not pass the conditions of the filter, the value is discarded (not added to queue for a queued receiver OR the current value of the dataelement is not updated for a last-is-best receiver). The VFB provides the same filters as defined in ISO 17356-4 [\[15\].](#page-103-14) These filters can only be applied to data-elements that

semantics.

50 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

exchange

**Table 4.2: Communication Attributes for a Receiver**

<span id="page-49-0"></span>Details can be found in the "Software Component Template" [\[6\]](#page-103-6) and the "SWS RTE"

IS\_QUEUED

RECEIVER\_QUEUE

\_LENGTH

FILTER

SW\_IMPLEMENTATI

ON\_POLICY

[\[7\].](#page-103-7)

"isQueued" in "VariableData Prototype"

queueLength

QueuedRecei verComSpec

Attribute " DataFilter"

"ReceiverCom

"swImplPolicy

"

of

Spec"

of

AUTOSAR CP Release 4.4.0

**SW Component 2**

A

**...**

**SW Component** *n*

A

**SW Component 2**

**SW Component n**

**...**

51 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Communication System**

transport A

<span id="page-50-1"></span>**Figure 4.2: "last-is-best" semantics. The upper part of this figure shows the model view of "last-is-best" semantics. The lower part shows the implementation view of this pattern.**

From an implementation point of view, this could for example be realized by having the sender periodically broadcast the latest value of the data-element to its receivers. A second implementation could only communicate actual changes to the receivers. With "queued" semantics and n:1 communication the queue is on the receiving side and several senders can add values for the data-element to the single receiver's queue. To avoid a further increase of the complexity of the VFB mechanisms all other

A

<span id="page-50-0"></span>**4.3.3 Multiplicity of sender-receiver**

publish A

A A

publish A

communication scenarios like n:m (n, m > 1) are not possible.

ports of another software component.

**SW Component 1**

**Model View**

**SW Component 1**

**Implementation View**

A

[4.2.](#page-50-1)

The term multiplicity discussed in the following two sections applies to the connection multiplicity of a specific port to one or more other ports; it does not concern two distinct ports of a software component that are connected separately to two distinct

Both types of sender receiver semantics (i.e. an interface with data-elements of "lastis-best" semantics or queued semantics), support either 1:n communication (1 sender and n receivers, with n 0) or n:1 communication (n senders and 1 receiver). The sender(s) own(s) the current value of the data-element. With last-is-best semantics the receiver(s) of the data always want(s) to have only the most recent value of the data. It is the responsibility of the communication system to ensure the availability of the correct value of the data-element on the receiver side. This is illustrated in [Figure](#page-50-1) 

use A

read value of A from communication system

use A

A

AUTOSAR CP Release 4.4.0

52 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

[EXP\_Vfb\_00025] ⌈ For sender-receiver with data-elements with "last-is-best" semantics, both 1:n as well as n:1 communication (1 sender to multiple receivers) is

[EXP\_Vfb\_00026] ⌈ For sender-receiver with data-elements with "queued" semantics, both 1:n (1 sender to multiple receivers) and n:1 communication (multiple

[EXP\_Vfb\_00120] ⌈ For sender-receiver with ModeDeclarationGroups, only 1:n (1

As a component can have an arbitrary number of ports, a single component can

The VFB supports the definition of an additional filter that sits between the sender

A new value for a data-element is only passed to the application if the value passes the conditions of the filter. If a newly received value for a data-element does not pass the conditions of the filter, the value is rejected (not added to queue for a queued data-element) or the current value of the data-element is not updated (for a

The filters supported by AUTOSAR are the same as the filters, defined in OSEK-COM V3.0.3. These filters can only be applied to data-elements that are of a primitive

[EXP\_Vfb\_00027] ⌈ At configuration time, the optional filter on the receiver's side

In the VFB-model, such a filter can only be specified on the receiving side. This however, does not imply that the filtering should be implemented in the RTE on the receiving side. For example, consider the case that a receiving filter indicates that the receiver only wants to receive data-elements above a certain value, and that this is the only receiver hooked up to the sender over a network-connection. In that case a good implementation might decide to filter out the unnecessary values before they

**4.3.5 Concurrency and ordering within a sender-receiver connector**

Within the scope of a single connector between a sender's PPort and a receiver's RPort, the VFB preserves the order of the consecutive changes to the value of a

[EXP\_Vfb\_00028] ⌈ The filter has the capabilities of the ISO 17356-4 [\[15\]](#page-103-14) filter⌋ ()

possible⌋ ()

and the receiver.

type.

last-is-best data-element).

must be defined⌋ ()

specific data-element.

senders to 1 receiver) is possible⌋ ()

sender to multiple receivers) is possible⌋ ()

<span id="page-51-0"></span>assume the role of sender and/or receiver.

<span id="page-51-1"></span>are sent onto the network (on the sending side).

**4.3.4 Filtering between the sender and the receiver**

AUTOSAR CP Release 4.4.0

data-element d1 changed

data-element d2 changed

data-element d1 changed 2nd time

53 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

up with an AUTOSAR service, defined more precisely in section [7, AUTOSAR Services.](#page-66-0)

<sup>15</sup> Service in this chapter is a functionality which is offered by a certain AUTOSAR SW-component, the server, and which can be used by other AUTOSAR SW-component, the clients. It is not to be mixed

**sender VFB receiv er**

**Figure 4. 3: concurrency and ordering within a sender-receiver connector**

In the case of a queued data-element, the receiver must see the consecutive queued values of the data-element in the same order as the order in which they were

In the case of "last-is-best" semantics, the semantics directly imply that "older" values

However, the VFB does not guarantee any ordering between changes to different data-elements (even not within the same interface) or between different connectors. The VFB does not guarantee any ordering between mode switches of different ModeDeclarationGroups (even not within the same interface) or between different

[EXP\_Vfb\_00029] ⌈ Within an individual sender-receiver connector, the VFB

A widely used communication pattern in distributed systems is the client-server pattern, in which the server is a provider of a service<sup>15</sup> and the client is a user of a service. One simple example is the decoding of encrypted wireless key data

<span id="page-52-0"></span>guarantees ordering in the changes made to an individual data-element⌋ ()

data-element d1 changed

data-element d1 changed 2nd time

data-element d2 changed

produced by one specific sender.

connectors.

should never overwrite "newer" values.

**4.4 Client-Server communication**

(immobilizer, see [Figure 4.4\)](#page-53-0).

«server» **cryptology**

AUTOSAR CP Release 4.4.0

decodeCryptedSignal

decryptedSignal

**Communication System**

<span id="page-53-0"></span>**Figure 4.4: Example of a synchronous client-server communication: decoding of encrypted wireless-key data (immobilizer).**

AUTOSAR defines a very simple, static n:1 client-server mechanism (n clients and 1

for a composition of three components and two connections is visualized in the VFB

. [Figure 4.5](#page-53-1) gives an example how client-server communication

**Server**

uint16:= decodeCryptedSignal(uint16 encryptedSignal)

decryptedSignal

**Client 1**

**Client 2**

server and used by the client.

[AUTOSAR Services\)](#page-66-0).

54 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<sup>16</sup> More complex client-server architectures might involve brokers that register services provided by servers and clients subscribing dynamically to certain services. To support the realization of such mechanisms, AUTOSAR could be extended by defining additional AUTOSAR Services (see section [7,](#page-66-0)

**Figure 4.5: Client-server communication in the VFB View**

<span id="page-53-1"></span>In this example, there are 2 assembly-connectors. They hook up the RPort of "Client 1" (respectively "Client 2") with the PPort of the server. Each port is associated with a client-server interface, which defines the operations that are made available by the

Each operation in such a client-server interface is associated with arguments, which are transported between the client and the server. These arguments are typed. The

«client» **wirelessKeyHandling**

server, with n 0)<sup>16</sup>

View.

AUTOSAR CP Release 4.4.0

invoke operation with outgoing arguments

return operation with return-arguments

return operation with application-error

55 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Details about the data-types supported by AUTOSAR in arguments can be found in [SW-C

<span id="page-54-0"></span>**Figure 4.6: Client-server on the VFB (synchronous and asynchronous)**

type of an argument in an operation could be a simple elementary data-type (like an

[EXP\_Vfb\_00031] ⌈ At configuration time, for each operation in a client-server interface, the ingoing arguments, the returning arguments and their data-types must

**client :RPort VFB serv er :PPort**

integer in a certain range or a boolean) or complex structures or arrays.<sup>17</sup>

invoke operation with outgoing arguments

return operation with infrastructure error

return operation with infrastructure-error

return operation with return-arguments

return operation with infrastructure-error

return operation with application-error

[Figure 4.6](#page-54-0) illustrates the client-server mechanism through the VFB.

be known⌋ ()

**alt operation reaches serv er**

**alt serv er returns error**

[error]

[successful]

[error]

[successful]

**alt transmission of response to client**

**alt transmission of response to client**

[no]

[yes]

17

Template] .

[no] [yes]

AUTOSAR CP Release 4.4.0

56 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-55-0"></span>**4.4.1 From the point of view of the client**

be repeated an arbitrary number of times.

each outgoing argument defined for that operation⌋ ()

error, an application-error or a valid server-response⌋ ()

[Table 4.3](#page-56-1) shows the communication attributes of a client.

Realization in software component

Covered indirectly by

"SynchronousServerC allpoint", the "AsynchronousServer Callpoint" and the

template [\[6\]](#page-103-6)

the

value for each return-argument of the operation⌋ ()

interface of one of its RPorts⌋ ()

Server Interface.

invocation⌋ ()

Attribute Name

CLIENT\_MO

DE

The client initiates the client-server mechanism by requesting that the server performs a specific operation defined in the interface. The client thereby provides a value for each of the outgoing arguments defined for that operation in the Client-

Eventually, the client will either receive a valid response for the invocation or it will receive an error in response to the invocation of the operation. A valid response means that the server has executed the operation. In this case, the client receives a

In case the operations change the state of the server, they should be designed carefully, so that the client can put the server easily in a known state or can simply repeat the operation in case of an infrastructure error. A good rule is to make the operation "idempotent", which means that an operation (with specific arguments) can

[EXP\_Vfb\_00032] ⌈ A client can invoke an operation defined in a client-server

[EXP\_Vfb\_00033] ⌈ When invoking an operation, the client must provide a value for

[EXP\_Vfb\_00034] ⌈ A client will receive exactly one response for each operation

[EXP\_Vfb\_00035] ⌈ The response which the client receives can be an infrastructure-

[EXP\_Vfb\_00036] ⌈ When the client receives a valid server-response, it obtains a

[EXP\_Vfb\_00037] ⌈ At configuration time, the possible application-errors that can be

[EXP\_Vfb\_00038] ⌈ The possible infrastructure-errors provided to the client as a

Description

interact with the server.

The developer of a client can choose how to

In case the CLIENT\_MODE is "synchronous", the runnable invoking the operation is blocked until either a response has been received from the server, an

returned by the server to the client for the operation must be known⌋ ()

possible response to a client invocation are standardized by AUTOSAR⌋ ()

value for each return argument defined for the operation in the interface.

AUTOSAR CP Release 4.4.0

infrastructure error is returned or the configured maximal blocking time expires. In case the CLIENT\_MODE is "asynchronous - wakeup\_of\_wait\_point" the runnable invoking the operation is not blocked. A runnable can wait for the response (from the server or because of an

In case the CLIENT-MODE is "asynchronous - activation\_of\_runnable entity", the runnable invoking the operation is not blocked. When the response (from the server or an infrastructure error) is available, a runnable is started which can process the response of

Time in seconds before the server call times out and returns with an error message. How this infrastructure-error is reported depends on the call type (synchronous or

On server side, there is a queue with length *n*, consuming reading and first-in-first-out strategy. If the queue is full, and another request arrives, the new request is discarded and the client will receive a "time-out"

infrastructure error) in a wait-point.

the server

**Table 4.3: Communication Attributes for a Client**

A server waits for incoming invocations of operations from its clients. It performs the requested operation using the argument-values provided by the client. On finishing the execution of the requested operation, the server provides a value for each of the return-arguments to the client. In case the server encountered an error, it can alternatively return an application-error to the client instead of a set of values for the

Description

infrastructure error.

asynchronous).

57 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Table 4.4: Communication Attributes for Server**

"AsynchronousServer CallReturnsEvent"

<span id="page-56-1"></span>TIMEOUT Attribute "timeout" of

return-arguments.

Attribute Name

QUEUELEN

<span id="page-56-2"></span>GTH

ServerCallPoint

<span id="page-56-0"></span>**4.4.2 From the point of view of the server**

[Table 4.4](#page-56-2) shows the communication attributes of a server.

Realization in software component

"queuelength" of ServerCompSpec

template [\[6\]](#page-103-6)

Attribute

AUTOSAR CP Release 4.4.0

58 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-57-0"></span>**4.4.3 Multiplicity of client-server**

clients, 1 server) is supported⌋ ()

dispatched to the correct client.

<span id="page-57-1"></span>assume the role of both client and server.

**neg** 

is supported.

For client-server communication only "n:1"-communication (n clients, n>=0, 1 server)

[EXP\_Vfb\_00039] ⌈ For client-server communication, only n:1-communication (n

Each client RPort must be hooked up to exactly one connector, which links that RPort to exactly one PPort of a server. A PPort of a server on the other hand can be hooked up to an arbitrary number of client RPorts, i.e. none or more clients can invoke operations from the same server. The implementation of the client-server communication has to ensure, that the result of the invocation of an operation is

As a component can have an arbitrary number of ports, a single component can

A client is not allowed to invoke a specific operation on an RPort before the previous invocation of the same operation in the same RPort has returned (with either a valid

**4.4.4 Ordering and concurrency within a client-server connector**

**client :RPort VFB**

invoke operation o1

invoke operation o1

operation o1 returns

**Figure 4.7: Concurrent invocation of the same operation is not allowed**

<span id="page-57-2"></span>The client is however allowed to make an invocation of a different operation on the same RPort before the invocation of a first operation has returned. However, in this case, the VFB does not make any guarantees on the ordering of those invocations. More specifically, it does not guarantee that the server sees the invocation of operations in the same order, as the order in which the client made those invocations. Similarly, there is no guarantee that the responses are made available

response from the server or with an error). This is illustrated in [Figure 4.7.](#page-57-2)

AUTOSAR CP Release 4.4.0

59 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Figure 4.8: The VFB does not support ordering between different operations**

<span id="page-58-0"></span>**4.5 Remarks regarding the identification of communication** 

One of the main goals of AUTOSAR is the transferability of AUTOSAR softwarecomponents and the possibility to integrate the same component in different systems. Therefore, the basic communication mechanisms must not depend on the identity of the communication partners. Which component communicates by which port to which other port of another component is specified by connectors in the VFB View and is not visible to a software-component. If a software-component does need to know the identity of a communication partner for specific communication scenarios the

to the client in any specific order (for example, in the order in which the client invoked

Although ordering is not guaranteed, the implementation of the VFB must make it possible for a client to associate a response from a server (or from the infrastructure in case an infrastructure-error is returned) with the correct corresponding invocation

[EXP\_Vfb\_00040] ⌈ A client is not allowed to invoke a specific operation on an RPort

[EXP\_Vfb\_00042] ⌈ It must be possible for a client to associate a response with the

**Client VFB Serv er**

invoke operation o2

operation o2 returns

invoke operation o1

operation o1 returns

before the previous invocation of the same operation has returned⌋ ()

correct corresponding invocation made by the client⌋ ()

invoke operation o1

invoke operation o2

operation o2 returns

operation o1 returns

those operations).

made by the client.

**partners** 

AUTOSAR CP Release 4.4.0

.

60 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<sup>18</sup> For future extensions like "dynamic components" and "dynamic communication" communication

<sup>19</sup> For example, in client-server communication the result of the invocation of an operation has to be dispatched to the correct client, i.e. the client that invoked the service. Therefore, the identity of the client, i.e. AUTOSAR SW-component and the port, has to be known - at least at runtime - to the RTE

partners have to provide means to be identified on application level.

and the basic software.

identification has to be done by the components itself on application level by using

By contrast, the unambiguous identification of communication partners, i.e. instances of components and their ports/interface elements, is necessary for the

.

the general AUTOSAR communication patterns<sup>18</sup>

implementation of the RTE and maybe for the basic software<sup>19</sup>

AUTOSAR CP Release 4.4.0

61 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The research field of real time systems offers a variety of timing models and specification techniques. This section just serves as a high level introduction to the "AUTOSAR Specification of Timing Extensions" [\[8\]](#page-103-15) and only has the intent to make the reader aware of a different and more detailed document which addresses the

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the event is the basic entity. It is used to refer to an observable behavior within a system (e.g. the activation of a RunnableEntity, the transmission of

Having to deal with different abstraction levels and views, and in order to avoid semantic confusion with existing concepts, a new abstract type TimingDescriptionEvent is introduced as a formal basis for the timing extensions. Depending on the concrete model entity and the associated observable behavior,

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of interest. To relate timing events to each other, a further concept called TimingDescriptionEventChain is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type TimingConstraint. These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of TimingDescriptionEvents

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing contracts for AUTOSAR systems in a top-down as well as bottom-up

**5.1 Main Purpose of Timing Extensions for AUTOSAR**

specific timing events are defined and linked to the different views.

<span id="page-60-0"></span>**5 Timing Extensions**

<span id="page-60-1"></span>concerns of modeling time.

a frame etc.) at a certain point in time.

causes subsequent chain events.

and TimingDescriptionEventChains.

approach.

AUTOSAR CP Release 4.4.0

62 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-61-0"></span>**5.2 Timing in different phases of the AUTOSAR methodology**

Several timing views can be applied in the different phases of the AUTOSAR methodology which provides several well defined process steps, and furthermore artifacts that are provided or needed by these steps. Five different timing views can

**SwcTiming** – this view deals with timing information related to the

**EcuTiming** - this view deals with timing information related to the

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is

SwcInternalBehavior of AtomicSwComponentTypes.

BswInternalBehavior of a single BswModuleDescription.

playing and the development phase, which is associated with the view.

description of timing relevant information in AUTOSAR.

of SwComponentTypes at VFB level.

**VfbTiming** – this view deals with timing information related to the interaction

 **SystemTiming** – this view deals with timing information related to a System, utilizing information about topology, software deployment, and signal mapping.

EcucValueCollection, particularly with the EcucModuleConfigurationValues.

The "AUTOSAR Specification of Timing Extensions" [\[8\]](#page-103-15) provides a concept for the

**BswModuleTiming** – this view deals with timing information related to the

be identified:

AUTOSAR CP Release 4.4.0

63 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The goal of this section is to focus on standardized interaction between application software-components and hardware via the Virtual Functional Bus. Hardware interaction means access to the following three kinds of hardware (see also [Figure](#page-63-1) 

Actuator and sensor hardware typically needs specialized software to provide an interface towards application software. This interface typically includes a software interface to read sensor values, functions to set an actuator, diagnostic interfaces etc. The integrator needs the flexibility to connect the sensors and actuators of his

In some cases, even specialized hardware on the ECU is needed, and an interaction with that hardware is not possible over the standardized basic software. In those cases, complex drivers may be used to interact with this specific hardware. Complex

[Figure 6.1](#page-63-1) shows the typical conversion process from physical signals to software signals (e.g. car velocity) and back (e.g. car light). This interface architecture is taken

component and the application software-component

The best reuse potential (when all other integration requirements like performance

o if the µC changes, it is possible to reuse the ECU Abstraction, the sensoractuator software-component and the application software-component o if the ECU changes, it is possible to reuse the sensor-actuator software-

o if the sensor or actuator changes, it is still possible to reuse the application

The various modules can be developed by different experts and/or companies (µC, ECU,

<span id="page-62-0"></span>**6 Interaction with hardware**

Microcontroller peripherals

Sensors and Actuators

system to a suitable ECU of his choice.

requirements are fulfilled):

software-component

Sensor/Actuator, Application)

ECU electronics

drivers are supplier specific.

because of 2 reasons:

<span id="page-62-1"></span>**6.1 Introduction**

[6.1\)](#page-63-1):

software

hardware

hardware

AUTOSAR CP Release 4.4.0

**MCAL**

**mC Peripherals**

**mC Peripherals**

64 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<sup>20</sup> Please consult [List of BSW Modules] for the actual hardware supported by AUTOSAR.

**Sensor**

<span id="page-63-0"></span>**6.2 Microcontroller Abstraction Layer (MCAL)**

commands, responses and information to different processes.

The MCAL is available on each standard microcontroller.

**Sensor**

**Application 1**

e.g. Car light

e.g. Car Velocity

**Application 2 Actuator**

Electrical/Physical signal

Among others it can include<sup>20</sup>: Digital Input/Output Analog/Digital Converter Pulse Width (De)Modulator

> Capture Compare Unit Watchdog Timer

Serial Peripheral Interface

 EEPROM FLASH

I²C Bus

<span id="page-63-1"></span>API 0 (standardized interface)

IO

**ECU Abstraction**

**ECU Electronics**

**Electronics**

IO

**Actuator ECU**

HW/SW Transition

**Figure 6.1: Signal conversions between physical signals and software signals**

Access to the hardware is routed through the Microcontroller Abstraction Layer (MCAL) to avoid direct access to microcontroller registers from higher-level software. MCAL is a hardware specific layer that ensures a standard interface to the components of the basic software. It manages the microcontroller peripherals and provides the components of the basic software with microcontroller independent values. MCAL implements notification mechanisms to support the distribution of

AUTOSAR CP Release 4.4.0

**POWER IC X**

DIO current

**POWER IC Y**

current

current

65 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The Complex Driver (CDD) allows direct access to the hardware in particular for

The Complex Driver is a loosely coupled container, where specific software implementations can be placed. The only requirement to the software parts is that the interface to the AUTOSAR world has to be implemented according to the AUTOSAR

The ECU Abstraction provides a software interface to the electrical values of any specific ECU in order to decouple higher-level software from all underlying hardware

[Figure 6.2](#page-64-3) shows a typical example for the ECU abstraction. In this case the service "ECU\_Set\_I" is provided in 3 different ways on the ECU, but the SW-Interface is

software hardware

**Figure 6.2: example "ECU\_Set\_I" for the ECU abstraction**

A sensor-actuator software-component is an atomic software-component that makes the functionality of a sensor or actuator usable for other SW-components. That means that the sensor-actuator software-component provides the application software-components an interface for the physical values of the sensors and actuators. A sensor-actuator software-component is written for a concrete sensor or

**mC Peripherals**

**mC Peripherals**

**Peripherals**

PWM

ADC

**mC ASIC**

<span id="page-64-0"></span>**6.3 ECU Abstraction**

**ECU** 

**ECU** 

**ECU** 

Electrical/Physical signal

**Abstraction MCAL**

DIO\_Set()

DIO\_Get()

PWM\_Set()

**Abstraction MCAL**

**Abstraction MCAL**

<span id="page-64-1"></span>**6.4 Sensor-Actuator Software Component**

<span id="page-64-2"></span>actuator and uses the ECU abstraction interface.

**6.5 Complex Driver Component**

resource critical applications.

port and interface specifications.

SPI\_Write()

ADC\_Get()

SPI\_Read()

<span id="page-64-3"></span>API 0 (standardized interface) HW/SW Transition

dependencies.

always the same.

ECU\_Set\_I()

ECU\_Set\_I()

ECU\_Set\_I()

AUTOSAR CP Release 4.4.0

66 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The main task of the complex drivers is to implement complex sensor evaluation and actuator control with direct access to the μC using specific interrupts and/or complex

Further on the Complex Drivers will be used to implement drivers for hardware which

If for example a new communication system will be introduced in general no AUTOSAR driver will be available controlling the communication controller. To enable the communication via this medium, the driver will be implemented proprietarily inside the Complex Drivers. In case of a communication request via that medium the communication services will call the Complex Driver instead of the communication

Another example where non-standard drivers are needed is to support ASICs that

Last but not least the Complex Drivers are to some extend intended as a migration mechanism. Due to the fact that direct hardware access is possible within the Complex Drivers already existing applications can be defined as Complex Drivers. If interfaces for extensions are defined according to the AUTOSAR standards new extensions can be implemented according to the AUTOSAR standards, which will not

force the OEM or the supplier to reengineer all existing applications.

μC peripherals (like PCP, TPU), e.g.

incremental position detection

hardware abstraction to communicate.

implement a non-standardized functionality.

 injection control electric valve control

is not supported by AUTOSAR.

AUTOSAR CP Release 4.4.0

67 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

When it comes to model and configure AUTOSAR services main challenges are:

This section describes the handling of AUTOSAR services in the VFB view and

AUTOSAR services depict a hybrid concept composed of Basic Software Modules as well as of AUTOSAR Software Components. They provide standardized functionality of the particular ECU infrastructure (AUTOSAR BSW) for Application Software

For the sake of simplicity sometimes the term "service" is used instead of the full term "AUTOSAR service". However, it has nothing to do with the service part of a client-

> **<<Interface>> OsService**

**Figure 7.1 A software component accesses services of the Os**

<span id="page-66-3"></span>[Figure 7.1](#page-66-3) shows an example for requiring a service: the software component type ApplicationMonitor has a port typed with the interface OsService. Since this clientserver interface contains operations like GetActiveApplicationMode or GetApplicationState, the software component ApplicationMonitor is able to query the

[Figure 8.4](#page-74-0) shows another example: here, the software component has access to the

GetActiveApplicationMode(OUT AppModeType CurrentMode) GetApplicationState(IN ApplicationType Application, OUT

ApplicationStateType Value, ERR{E\_OS\_ID})

Os about the OsApplication states or the Os start mode.

<span id="page-66-2"></span>ECU state manager of the ECU Basic Software and its capabilities.

 the selection of appropriate communication paradigm, the fulfillment of prerequisites defined by RTE (see [\[7\]\)](#page-103-7)

**ApplicationMonitor**

os

<span id="page-66-0"></span>**7 AUTOSAR Services**

Components mapped onto it.

…

…

**7.2 VFB Representation**

the configuration

the platform dependent types

defines how they can be represented graphically.

<span id="page-66-1"></span>**7.1 Introduction**

server interface.

AUTOSAR CP Release 4.4.0

68 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

A direct communication from an application software component to a remote ECU's AUTOSAR service is not possible. On the other hand, the concept of application and vehicle mode management requires the distribution of mode requests from one mode

<span id="page-67-0"></span>**7.2.1 Selection of a communication mechanism**

has to be activated but no immediate answer is needed.

specifications of the AUTOSAR Basic Software service layer.

using a specific graphical notation (see [Table 3.2\)](#page-23-0) for ports.

<span id="page-67-1"></span>components set the attribute ServiceNeeds to an appropriate value.

**7.2.3 Distribution of Requests to Remote Services**

Depending on the nature of the service, all kinds of ports are possible:

inherently present.

state.

the example shown in [Figure 7.1.](#page-66-3)

immediate answer is needed.

**7.2.2 Location of a Service**

<span id="page-67-2"></span>we will have instances on different ECUs.

AUTOSAR Basic Software.

In general AUTOSAR services communicate via Standardized AUTOSAR Interfaces. On the VFB they are only visible at the software components requesting the services. The corresponding counterparts in the Basic Software are not visible on the VFB, but

The most natural way is a service offered to an AUTOSAR component via a provide port typed by a client-server interface: This acts just like a library call returning some data. The corresponding software component would then have a require port like in

A require port typed by a sender-receiver interface may be used instead, if a service

A service may also use a require port typed by a client-server interface in order to communicate with an AUTOSAR component. An example is a state manager, which may need an acknowledgement of an AUTOSAR component before it can change a

Instead of the previous case, a service may use the provide port typed by a senderreceiver interface to inform AUTOSAR components about e.g. state changes, if no

In general, the selection of the appropriate communication paradigm is use-case dependent. No general concept except the already defined rules is required. However, note that many services are already predefined by the module

In the VFB view the usage of services by AUTOSAR components is modeled by

The SWC-Template provides means to attribute the associated interfaces as well as the software components: interfaces mark the attribute isService as true, software

The examples shown in [Figure 7.1](#page-66-3) and [Figure 8.4](#page-74-0) point to a characteristic property of software components accessing specific AUTOSAR services. They can only be integrated onto those ECUs which provide the binding counterparts within the

This means that the implementation of a service must be located on the same ECU as the AUTOSAR component instance, which is using the service. This is required for good performance and reliability as well as for technical reasons. For example, a timer service is much easier to use locally on the same CPU. For that kind of services

AUTOSAR CP Release 4.4.0

69 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Many data types within the Basic software are platform dependent to gain efficiency. For example: the type of IDs can depend on the entities to be handled within a specific ECU, which would restrict the reusability of application software components.

**Figure 7.2: Example for distributing a mode request from a VehicleClampControl to the BswM of several ECUs**

requestor to the service of a Basic Software Mode Manager (BswM) on every ECU.

The service proxy SW component is similar to an application SW component. But, the same service proxy SW component instance is copied during the system design to several ECUs while an application SW component instance is mapped to exactly

As a consequence, a connection between an application software component and a service proxy SW component that is shown as 1:1 connection in the VFB will be a 1:n connection in the system. This allows the distribution of a request to several ECUs.

> **App1: Application1**

VFB

**App1: Application1**

RTE2

ECU2

**App2: Application2**

**BswM Service**

**VCP: VehicleClampProxy**

**App2: Application2**

BSW2

ECU1

<span id="page-68-0"></span>**7.2.4 Platform dependent types**

**VCP: VehicleClampProxy**

**BswM Service**

**VCP: VehicleClampProxy**

To distribute the requests, service proxy SW components are used.

one ECU in the system.

**VCC: VehicleClampControl**

**VCC: VehicleClampControl**

RTE1

BSW1

AUTOSAR CP Release 4.4.0

70 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

For source code integrated SW-C no problem occurs, because the type will be known at compile time. For SW-C integrated as object code a problem might occur, because the assumed type during compilation of the SW-C might differ from the type

The solution to this problem is currently that at least parts of SW-C's have to be recompiled after the contract phase although they should be integrated as object code. The integrator in this case has to define the appropriate types and provide the appropriate header file to the suppliers of basic software and application software

This results in the restriction that code optimizations within the SW-C and the basic software shall not rely on specific platform dependent types, e.g., the size of data

As most parts of the Basic Software, a service may offer static configuration parameters (i.e. configuration parameters to be defined prior to compile time) in order to be implemented efficiently, e.g. by keeping memory usage low. In many cases these configuration parameters will depend on the number and type of AUTOSAR components by which the service will be used. In these cases at least parts of the software for AUTOSAR services on a specific ECU have to be recompiled at system

However, this configuration is not part of the VFB view. A good overview of the necessary configuration process needed for AUTOSAR services is given in the

integration time. Appropriate processes and tools for this have to be specified.

assumed by the basic software modules during their compilation.

<span id="page-69-0"></span>types may vary between different platforms.

<span id="page-69-1"></span>"Software Component Template" specification [\[6\].](#page-103-6)

1. Basic Software Mode Manager - BswM 2. Communication Manager - ComM 3. Crypto Service Manager - Csm

5. Diagnostic Communication Manager - Dcm

11.Secure Onboard Communication - SecOC

14.Request Manager for SAE J1939 - J1939Rm 15.Synchronized Time-Base Manager - StbM

4. Default Error Tracer - Det

12.NVRAM Manager - NvM 13.Operating System - Os

16.Watchdog Manager - WdgM

7. Diagnostic Event Manager - Dem 8. Diagnostic Log and Trace - Dlt 9. Diagnostic over IP - DoIP 10.ECU State Manager - EcuM

AUTOSAR services of the following BSW modules are available:

6. Diagnostic Communication Manager for SAE J1939 - J1939Dcm

components.

**7.2.5 Configuration**

**7.3 List of Services**

AUTOSAR CP Release 4.4.0

71 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The modes are mutually exclusive: at run-time, there is always one active mode in a ModeDeclarationGroup. The initial mode of a ModeDeclarationGroup is active before

Most software components possess specific runnables for initialization, for finalization and for an operational or run mode. The behavior of certain software components might depend in even more complex ways on some system modes. As these components typically do not change their modes themselves, they need to react to

Communication mechanisms that allow components (including AUTOSAR

Scheduling mechanisms that allow components to specify how they behave in

services) to exchange information about modes and mode-changes

This section briefly describes the generic mechanisms provided by AUTOSAR to support this. These generic mechanisms can then be applied to typical automotive use-cases, such as changes in the ECU's power-state or in the mode of the

In AUTOSAR the mode switch notification mechanism is used to exchange modes between components. A mode switch interface includes a so called

[Figure 8.1](#page-70-3) shows an example of the definition of the mode switch interface "ECUMCurrentMode" containing a single reference to the ModeDeclarationGroup

> **<<ModeSwitchInterface >> EcuMCurrentMode**

**ModeDeclarationGroups:** ECUMMode currentMode

<span id="page-70-3"></span>**Figure 8.1: Example of a Sender-Receiver Interface "ECUMCurrentMode" with a single ModeDeclarationGroup**

The ModeDeclarationGroup is a set of ModeDeclarations. Within the definition of the group, one ModeDeclaration describes the initial mode that is assumed at startup. For example, for the case of the ECU power state, the ModeDeclarationGroup "ECUMMode" could define the group of modes named { STARTUP\_SHUTDOWN, RUN, POST\_RUN, SLEEP, WAKE\_SLEEP }, with STARTUP\_SHUTDOWN as the

<span id="page-70-0"></span>**8 Mode Management**

mode changes triggered by other components.

Ergo, AUTOSAR needs to support The definition of modes

different modes

<span id="page-70-1"></span>**8.1 Introduction**

<span id="page-70-2"></span>communication bus.

**8.2 Defining modes**

"ModeDeclarationGroup".

"ECUMMode".

initial mode.

any mode switches occurred.

AUTOSAR CP Release 4.4.0

72 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

BSW

<span id="page-71-1"></span>**Figure 8.2: Example of a the communication of a mode from the "ECU State Manager" Service-component to an application software-component**

RTE

[EXP\_Vfb\_00115] ⌈ There shall be exactly one active mode for each

[EXP\_Vfb\_00116] ⌈ At configuration time, the initial mode of each

[EXP\_Vfb\_00112] ⌈ At configuration time, it is known which ModeDeclarationGroup

[EXP\_Vfb\_00114] ⌈ At configuration time, the modes of each ModeDeclarationGroup

There will be software-components that have PPorts typed by mode switch interfaces. The components that provide these interfaces set the current mode within

The counterparts of the "mode-managers" are components whose behavior depends on the current mode. These modules have RPorts typed by the same interface. If the corresponding PPorts and RPorts are connected via a connector, these components are informed about mode-switches and the current mode set by the mode-manager. [Figure 8.2](#page-71-1) shows an example of this for the case that the modemanager is an AUTOSAR Service. This figure is an extract out of the example of

**SHCFrontLeft: SeatHeatingControl**

nv

Power

Management

ModeDeclarationGroup in a mode PPort of a component⌋ ()

ModeDeclarationGroup in a mode switch interface is known⌋ ()

Modes are transmitted via the mode switch notification mechanism.

the group and are therefore called "mode-managers".

Calibration

ecuMode

**ECU State**

**Manager**

a mode switch interface contains⌋ ()

**8.3 Communicating modes**

[Figure 3.13.](#page-32-1)

<span id="page-71-0"></span>in a mode switch interface are known⌋ ()

AUTOSAR CP Release 4.4.0

73 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Entering and leaving modes is initiated by a mode manager. A mode manager might for example be the Communication Manager, the ECU State Manager, or an application mode manager. An application mode manager is a software-component

For mode switch interfaces, only 1:n communication (1 mode manager and n mode users, with n 0) is possible. The single mode manager owns the current mode of the ModeDeclarationGroup. The users are informed of any mode switch of the

For the mode managers of the AUTOSAR basic software, there is typically for each mode switch based service also a sender receiver based service to request a mode. E.g., for each ComM user one mode switch interface indicates the currently available communication mode and a sender receiver interface is used to request the desired communication mode. In this pattern there is usually one mode requestor that is at

**MU:ModeUser**

communication

mode

RTE

BSW

<span id="page-72-1"></span>**Figure 8.3: Example of a the communication of a mode from the "ECU State Manager" Service-component to an application software-component**

Due to the strong synchronization between a mode manager and the mode users, mode switch communication is only supported in ECU local communication. For a mode management that spans several ECUs, a communication pattern including service software proxy components for the distribution of mode requests and the BswM for the switching of modes on each ECU is recommended (see section [7.2.3\)](#page-67-2).

the same time a mode user. [Figure 8.3](#page-72-1) shows this pattern for the ComM.

**MR:ModeRequestor**

communication

mode

request

communication

**ComM Service**

<span id="page-72-0"></span>**8.4 Mode-managers: components that control modes**

that provides the service of switching modes.

manager.

AUTOSAR CP Release 4.4.0

74 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Such a mode manager contains a PPort typed by a mode switch interface which references the appropriate ModeDeclarationGroup. The state of the mode managers

Optionally, a mode manager can have an RPort typed by a sender receiver interface with a data element that is mapped to the same ModeDeclarationGroup to receive

Some software components need to be capable of reacting to state changes issued by mode managers and adapt their behavior to the new situation. Such softwarecomponents include an RPort typed by a mode switch interface which references the

[Figure 8.4](#page-74-0) shows an example whereby the mode switch interface "EcuMCurrentMode" is used to type the RPort "ecuMode" of the component "SeatHeatingControl". As the interface contains the ModeDeclarationGroup "ECUMMode", this indicates that the component "SeatHeatingControl" wants to be notified through its port "ecuMode" whenever there is a change in the "ECUMMode" (this could for example be the current mode of the ECU on which the component runs). The component could disable the execution of certain runnables during the mode STARTUP\_SHUTDOWN and start initialization runnables on the transition to

will be sent to other component using sender-receiver communication.

<span id="page-73-0"></span>mode requests from a mode requestor.

appropriate ModeDeclarationGroup.

the mode RUN.

**8.5 Components that depend on modes**

AUTOSAR CP Release 4.4.0

75 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**SeatHeatingControl**

PowerManagement

HeatingElement

Calibration

ecuMode

**<<ModeSwitchInterface>> EcuMCurrentMode**

**ModeDeclarationGroup:** ECUMMode currentMode

<span id="page-74-0"></span>**Figure 8.4: Example showing the use of the mode switch Interface "ECUMCurrentMode" to type the Port "ecuMode" of the component "SeatHeatingControl"**

[EXP\_Vfb\_00117] ⌈ At configuration time, it must be known which mode switches, the receiver of a ModeDeclarationGroup in a mode switch interface wants to be

[EXP\_Vfb\_00119] ⌈ The transition of modes received from the same ModeDeclarationGroup instance of a mode manager shall be perceived

Since the behavior of an atomic software component is mainly determined by its set of runnables, the component can specify its reaction to mode changes at the level of runnables: the component can specify that certain runnables are called when mode-

switches occur or that certain runnables only run in specific modes.

SeatSwitch

DialLED

informed of⌋ ()

synchronously by all mode users⌋ ()

nv

Setting

AUTOSAR CP Release 4.4.0

76 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Figure 9.1: Example of the use of port groups 'PowerSave' that denote ports that are required during a PowerSave mode. Not required communication resources could be deactivated during PowerSave mode.**

There is a natural hierarchical grouping of ports given by the aggregation of port prototypes in software components. In addition, AUTOSAR supports alternative grouping of ports according to other aspects of the vehicle system software. This is expressed by port groups. The main use case for port groups is to express the required communication resources during a certain mode of operation like a limp home mode or a diagnostic mode. These modes are usually orthogonal to the

list of require and provide port prototypes of the software component

reference to the sub component port groups that are merged into the port group.

As a practical use case, a port group can reflect a ComM user in the VFB. The configuration of communication channels associated with a ComM user can be

There can be independent mode managers for terminal clamp control, for power saving, for diagnostic mode, etc. Each of these mode mangers can also have

PowerSave

<span id="page-75-0"></span>**9 Port Groups**

PowerSave

PowerSave

decomposition in components and sub-components.

aggregated to a software component type

A port group has the following features:

extracted from the VFB model automatically.

independent partially overlapping port groups.

AUTOSAR CP Release 4.4.0

77 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-76-0"></span>**10 Measurement and Calibration**

<span id="page-76-1"></span>during the development process until near completion.

AUTOSAR provides two mechanisms for calibration:

port- and connector-mechanisms

<span id="page-76-2"></span>**10.1.1 Port-based calibration**

measurable.

**10.1Calibration**

component.

parameter software component.

interface.

In embedded automotive software design, measurement means "monitoring" of ECU internal signals, state variables and intermediate data. It's realized by reading content of memory cells of a running ECU. In AUTOSAR such data is referred to as

"Calibration" means the manipulation of particular calibration parameters. In general, a calibration parameter characterizes the dynamics of a control algorithm. From a software implementation point of view it is a variable with read-only access during the normal operation of an ECU. Since the calibration parameter can be set by the calibration system, it is possible to manipulate and readjust the determining factors of closed or open control loop algorithms. Thus, calibration plays an important role

 **Port-based calibration** (based on the Parameter Software Components): this mechanism is explicitly visible on the VFB and reuses the already described

**Private calibration parameters**: these reside within an atomic software-

This mechanism builds upon the common VFB patterns in the following way:

A component requiring calibration parameters defines an RPort typed by a parameter

The components that contain the actual values of the calibration parameters are called "parameter software components". In contrast to normal software-components, parameter software components do not possess an internal behavior but are simple containers that provide (calibration) parameters. They do this through a PPort typed by a compatible parameter interface. Note that the parameter interface as well as the parameter software components are also used for fixed data exchange and not just used for calibration. The "implementation policy" of the elements on the port interface determines if it is fixed, const or variable data that is being accessed from the

The fact that a component is calibrated by a specific parameter software component is expressed through a connector between the corresponding ports. The calibration data is made available via the provide port of the parameter software component to a corresponding require port of any software component (compatibility rules do apply). Since in this model the parameters are visible on the virtual bus, parameter software

Depending on whether the corresponding components are instantiated or not,

several different cases can be distinguished, described in the following sections.

components are the way to express public calibration parameters.

AUTOSAR CP Release 4.4.0

**<<SoftwareComponentType>> : SWC**

**<<SoftwareComponentType>> A : SWC 1**

**<<SoftwareComponentType>> B : SWC 1**

**<<SoftwareComponentType>> : SWC 2**

78 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**10.1.1.1 Pure single instantiation**

providing parameter software component.

encapsulated (calibration) parameter.

of (calibration) parameters.

**<<ParameterSw ComponentType>> : Prm**

**<<ParameterSw ComponentType>> : Prm**

Figure 10.1 shows the simplest case, where a software component has access to a particular set of calibration parameters by 'receiving' them via a connection from a

Context of a ECU

**Figure 10.1 A software component has access to a calibration parameter encapsulated in a parameter software component**

It should be noted here that the parameter software components and software components connected are residing per se on the same ECU. Actually, the parameter software components are only representing memory containing the

Figure 10.2 and Figure 10.3 depict the case, where several software components (instances) of the same or of different component-type have access to the same set

Context of a particular ECU

**10.1.1.2 Multiple instantiation of the involved software components**

AUTOSAR CP Release 4.4.0

**<<SoftwareComponentType>> B : SWC**

**<<SoftwareComponentType>> A : SWC**

79 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Figure 10.2 Two software components of the same type access the same calibration parameter encapsulated in a parameter software component**

Since the (calibration) parameters need to reside on the same ECU as the software component accessing them, the parameter software component needs to be duplicated if the different software component instances are mapped onto different

Context of ECU A

Context of ECU B

**Figure 10.3 Like in Figure 10.1, but the software components are mapped onto different ECUs**

Figure 10.4 shows a configuration, where different software component instances

Here, it is only required – as explained above – that connected instances of calibration and software components are integrated on the same ECU. Beyond it, the

**10.1.1.3 Multiple instantiation of the involved calibration components**

need to access different sets of the same type of calibration parameter.

different instances can reside on a single or different ECUs.

ECUs (see Figure 10.3).

**<<ParameterSw ComponentType>> : Prm**

**<<ParameterSw ComponentType>> : Prm**

AUTOSAR CP Release 4.4.0

**<<SoftwareComponentType>> A : SWC**

**<<SoftwareComponentType>> B : SWC**

80 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Arguments of ClientServerOperations enclosed in a client-server interface

VariableDataPrototypes enclosed in a sender-receiver interface

In AUTOSAR systems, only actual instances of the following prototypes if marked as

Context of ECU B

**Figure 10.4 Two software components of the same type have been assigned different instances of the same Parameter Software Component Type.**

The private calibration mechanism is based on parameters that are private and internal to a software component. From the software component implementation point of view a calibration parameter is a variable with only read-access during the normal operation of the ECU. A calibration parameter can be defined per instance of a software component (perInstanceParameter) or can be shared between all

Calibration parameters are not visible per se on the virtual functional bus, since it is considered an element associated to an internal behaviour of a software component.

Unlike the structure of software components and compositions which is considered to be specified during system design, the internal behaviour can be defined later in time when particular software components are supplied. With this respect the visibility of the private calibration parameters is rather a function of time, depending on who

**<<ParameterSw ComponentType>> B: Prm**

<span id="page-79-0"></span>**10.1.2 Private calibration**

<span id="page-79-1"></span>assigns them when.

**10.2Measurement**

measurable can be monitored:

instances of a software component (sharedParameter).

Communication between AUTOSAR SW-Components:

**<<ParameterSw ComponentType>> A: Prm**

Context of ECU A

AUTOSAR CP Release 4.4.0

Content of InterrunnableVariables which are used for communication

between Runnables of one AUTOSAR SW-Component.

81 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

AUTOSAR SW-Component internal:

AUTOSAR CP Release 4.4.0

82 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

The idea of identifying features and profiles on VFB level came from the fact that there are many mechanisms on the RTE and communication paradigms between SW-Cs. The resulting tables of RTE/VFB features enhance the documentation of RTE/VFB mechanisms to have a high level means to characterize SW-Cs, ECU

The integration effort of SW-Cs into given platforms depends on which features are used. In case SW-Cs have to be integrated into a given system where design decisions like scheduling are already made and implemented in CDDs or other SW-Cs, integrating SW-Cs that use certain RTE features might even lead to a

These tables can support discussions of integration projects in supplier - OEM collaboration in an early project stage. Here they characterize the bundle of SW-Cs that have to be integrated into an ECU or to identify the integration capability of a given system. This means which features on VFB level a given ECU can support.

On the other hand, SW-C code generators and other tools supporting AUTOSAR methodology might support only a subset of VFB and RTE features. The supported features may be even configurable to be or not to be used in project context. Also these subsets of features are worth to be characterized with this approach to simplify

The tables provided also serve to define reduced feature sets (so called VFB/RTE profiles), which can also be applied in different projects or SW-C integration scenarios. The definition of these profiles as reduced feature sets is up to the different partners and not part of the standard. These profiles will probably be OEM,

Note that this approach is intentionally different and more fine-grained than the "Feature Specification of the BSW Architecture and the RTE" document, but focuses

The features are described in the tables below. They result from real project experience and forecast of application SW-Cs to be shared. Thus, they can serve as a basis and can be extended by partners in a feature/profile based technical

A table entry i.e. a VFB feature is a single aspect of functionality on VFB/RTE level

relevant from a single ECU's perspective that have major influence on

<span id="page-81-0"></span>**11 VFB Features and Profiles**

<span id="page-81-1"></span>**11.1Motivation and Introduction**

platform or even tool capabilities.

software sharing and integration.

supplier and even domain specific.

contradiction.

<span id="page-81-2"></span>on VFB only."

discussion.

**11.2Feature tables**

 SW-C complexity, integration effort,

AUTOSAR CP Release 4.4.0

83 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

architectural effort, and

**11.2.1 Intra-ECU features**

R 1.1 PRIMITIVE VALUE,

**Informal "Category"**

R 2.1 Data (Last-isbest)

R 2.2 Data (Last-isbest)

R 2.3 Data (Last-isbest)

R 2.4 Data (Last-isbest)

R 2.5 Data (Last-isbest)

R 2.6 Data (Last-isbest)

ECU table.

<span id="page-82-0"></span>project.

compatibility with decisions taken in ECU design.

*R 1 SENDER-REICEIVER IMPLEMENTATION DATA TYPE* 

E

UNION

R 1.2 COMPLEX STRUCTURE, ARRAY,

*R 2 SENDER-RECEIVER COMMUNICATION* 

DATA\_REFERENCE, FUNCTION\_REFERENC

R 1.3 DYNAMIC VARIABLE\_LENGTH *SwBaseType* with *category* =

**Semantics Feature Refinements of the feature description in** 

**SWC terms**

INIT value *PPortPrototype/RPortPrototypes*

used.

Invalidation *SenderReceiverInterfaces* used by

*replace*.

are used.

Filter *RPortPrototypes* configured with *Filter* 

Alive Timeout One or more *RPortPrototype* configured

Acknowledgement One or more *PPortPrototype* configured with Attribute

The tables distinguish between INT**R**A-ECU (number R) and INT**E**R-ECU (number E) aspects. The separation of inter-ECU communication (RTE with COM Stack) from the other RTE features was found to be useful due to their different nature in technical realisation. Inter-Partition aspects are also covered in the partition part of the Intra-

Note that features can be used to describe single SW-Cs but mainly have the focus to describe the whole "subsystem" mapped to a particular ECU in a SW sharing

> **CATEGORY Refinements of the feature description in SWC terms**

> > category "VALUE", "DATA\_REFERENCE"

Structures, Unions or arrays are used as category for *ImplementationDataType* for

*VARIABLE\_LENGTH* are used for Sender-

*VariableDataPrototypes* configured with *swImplPolicy = Standard* are used in S/R *PortPrototypes' SenderReceiverInterface*

configured with *InitValue* attribute in the

*NonqueuedSenderComSpec, NonqueuedReceiverComSpec* or at corresponding *VariableDataPrototypes* are

*PortPrototype* are configured with *handleInvalid* attribute of the *InvalidationPolicy* is set to *keep* or

attributes in *NonqueuedReceiverComSpec* 

with *AliveTimeOut* attribute greater than 0

*TransmissionAcknowledgmentRequest* in

in *NonqueuedReceiverComSpec*

or "FUNCTION\_REFERENCE" for *ImplementationDataType* for Sender-Receiver Communication is used

Sender-Receiver Communication

Receiver Communication.

AUTOSAR CP Release 4.4.0

One or more *RPortPrototype* configured with Attribute *HandleNeverReceived = true*

One or more *RPortPrototype* configured with Attribute *enableUpdate = true* in *NonqueuedReceiverComSpec*.

*DataReceivePoint* / *DataSendPoint* exist at

*DataReadAccess* / *DataWriteAccess* exist

*DataReadAccess* / *DataWriteAccess* exist

*RteImplicitCommunication* containers are defined with with *RteCoherentAccess* set to "TRUE" (i.e. Coherency groups are

*DataReadAccess* / *DataWriteAccess* exist

*RteImplicitCommunication* containers are

*RteImmediateBufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit read/write access)

*PPortPrototype* configured with Attribute *handleOutOfRange* (value must be different

*SenderComSpec* or *ReceiverComSpec*.

*PPortPrototype* configured with Attribute *usesEndToEndProtection = TRUE* in the

*SenderReceiverInterface* is configured with

with *TriggerRef* to a *DataReceivedEvent* is

*RPortPrototype* configured with Attribute *handleOutOfRange* attribute in the respective *SenderComSpec* or

*RPortPrototype* configured with Attribute *usesEndToEndProtection = TRUE* in the

declared as *primitive* (implementation data

*VariableDataPrototype* and used in a

in *NonqueuedReceiverComSpec.*

least in one *RunnableEntity*.

at least in one *RunnableEntity*.

at least in one *RunnableEntity.* 

at least in one *RunnableEntity.* 

that *NONE*) of the respective

*ReceiverComSpec* and/or

*swImplPolicy = Queued*

*SenderComSpec*.

*ReceiverComSpec*.

*SenderComSpec*.

**SWC terms**

*ReceiverComSpec* and/or

type of category "value")

*SenderComSpec.*

defined)

Handle out of range One or more *RPortPrototype* /

End to end protection One or more *RPortPrototype* /

used.

defined with with

NeverReceived indication

Enableupdate indication

(RcvSide)

(RcvSide)

Explicit access (Read/Write API)

Implicit access (IRead/Iwrite)

Implicit access with special semantics: coherency groups

Implicit access with special semantics: Immediate buffer update

R 2.15 Event (queued) *VariableDataPrototype* in

R 2.17 Event (queued) Handle out of range One or more *PPortPrototype* /

R 2.18 Event (queued) End to end protection One or more *PPortPrototype* /

R 2.16 Event (queued) Blocking Receive Attribute *WaitPoint* in a *RunnableEntity*

R 2.7 Data (Last-isbest)

R 2.8 Data (Last-isbest)

R 2.9 Data (Last-isbest)

R 2.10 Data (Last-isbest)

R 2.11 Data (Last-isbest)

R 2.12 Data (Last-isbest)

R 2.13 Data (Last-isbest)

R 2.14 Data (Last-isbest)

*R 3 INTER-RUNNABLE VARIABLE*

84 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 3.1 EXPLICIT PRIMITIVE DATA A *explicitInterRunnableVariable* is

**Access Feature Refinements of the feature description in** 

AUTOSAR CP Release 4.4.0

declared as *complex* (implementation data type of category "array", "structure" or "union") *VariableDataPrototype* and used

declared as *primitive* (implementation data

declared as *complex* (implementation data type of category "array", "structure" or "union") *VariableDataPrototype* and used

the corresponding *ServerRunnableEntity* is

the corresponding *ServerRunnableEntity* is

*"canBeInvokedConcurrently* = **true"**

*"canBeInvokedConcurrently* = **false"**

the corresponding *ServerRunnableEntity*

the corresponding *ServerRunnableEntity* is

An *AsynchronousServerCallPoint* and

*AsynchronousServerCallResultPoint*

*AsynchronousServerCallReturnEvent* 

An *AsynchronousServerCallPoint* and

*AsynchronousServerCallResultPoint*

*AsynchronousServerCallReturnEvent*  triggers a runnbable but no *WaitPoint* 

exists and a *WaitPoint* references it.

An *AsynchronousServerCallReturnEvent* 

A *PortAPIOption* is configured with attribute *portArgValue* in a *SwcInternalBehavior*.

An *AsynchronousServerCallPoint* with

*VariableDataPrototype* and used in a

*SwcInternalBehavior.*

in a *SwcInternalBehavior.* 

type of category "value")

*SwcInternalBehavior.* 

in a *SwcInternalBehavior.* 

configured with attribute

configured with attribute

applies *ExclusiveAreas* (runsInsideExclusiveArea or canEnterExclusiveArea)

not in the same RTE partition.

attribute *TimeOut* > 0 exists.

exists but no correspnding

exists and a corresponding

attribute *TimeOut* > 0 exists.

corresponding

corresponding

references it

exists*.*

R 3.2 EXPLICIT COMPLEX DATA A *explicitInterRunnableVariable* is

R 3.3 IMPLICIT PRIMITIVE DATA A *implicitInterRunnableVariable* is

R 3.4 IMPLICIT COMPLEX DATA A *implicitInterRunnableVariable* is

**Semantics Feature Refinements of the feature description in** 

R 4.1 Synchronous Reentrant server A *SynchronousServerCallPoint* exists and

R 4.2 Synchronous Non-reentrant server A *SynchronousServerCallPoint* exists and

R 4.3 Synchronous Exclusive areas A *SynchronousServerCallPoint* exists and

R 4.4 Synchronous Cross Partition A *SynchronousServerCallPoint* exists and

R 4.5 Synchronous With timeout A *SynchronousServerCallPoint* with

**SWC terms**

*R 4 CLIENT-SERVER COMMUNICATION*

R 4.6 Asynchronous Clients uses Rte\_Result

R 4.7 Asynchronous Clients uses Rte\_Result

R 4.8 Asynchronous with WaitPoint i.e.

R 4.9 Asynchronous with Timeout (also

R 4.10 PORT-DEFINED ARGUMENT

API to poll (no

API to poll (with

blocking Rte\_Result

without Waitpoint)

EVENT Re)

EVENT Re)

ASYNCHRONOUS\_SER VER CALL\_RETURNS

ASYNCHRONOUS\_SER VER CALL\_RETURNS

85 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

AUTOSAR CP Release 4.4.0

with *triggers* configured with *swImplPolicy* 

with *triggers* configured with *swImplPolicy* 

*= Standard* referenced by an *ExternalTriggeringPoint* are used

*= Queued* referenced by an *ExternalTriggeringPoint* are used

*swImplPolicy = Standard* are used

*swImplPolicy = Queued* are used

A *DataReceivedEvent* references a

*VariableDataPrototype* but no *WaitPoint* references the *DataReceivedEvent*.

A *DataReceivedErrorEvent* references a

*VariableDataPrototype* but no *WaitPoint* references the *DataReceivedErrorEvent*.

A *DataSendCompletedEvent* references a

*VariableDataPrototype* but no *WaitPoint* references the *DataSendCompletedEvent*.

An *OperationInvokedEvent* references a

A *ModeSwitchAckEvent* references a

A *ModeSwitchAckEvent* references a

*ModeDeclarationGroupPrototype* and the Attribute *ModeSwitchedAckRequest* is not configured in *NonqueuedSenderComSpec.*

*ModeDeclarationGroupPrototype* and the

*ModeSwitchedAckRequest* is configured

*AsynchronousServerCallReturnsEvent*

in *NonqueuedSenderComSpec.*

references a *RunnableEntity*.

*RunnableEntity,* a required

*RunnableEntity,* a required

*RunnableEntity*, a required

**Semantics Feature Refinements of the feature description in** 

**Reaction Event Type Refinements of the feature description in** 

R 5.1 External Trigger Non Queued *Portinterface* typed by *TriggerInterface* 

R 5.2 External Trigger Queued *Portinterface* typed by *TriggerInterface* 

R 6.1 RE Activation TIMING\_EVENT A *TimingEvent* references a

R 6.6 RE Activation MODE\_SWITCH\_EVENT A *ModeSwitchEvent* references a

EVENT with Timeout

EVENT without Timeout

VER CALL\_RETURNS

R 6.2 RE Activation DATA\_RECEIVED\_EVE NT

R 6.3 RE Activation DATA\_RECEIVED\_ERR

R 6.4 RE Activation DATA\_SEND\_COMPLET

R 6.5 RE Activation OPERATION\_INVOKED

R 6.7 RE Activation MODE SWITCH ACK

R 6.8 RE Activation MODE SWITCH ACK

R 6.9 RE Activation ASYNCHRONOUS\_SER

EVENT

OR\_EVENT

ED\_EVENT

\_EVENT

**SWC terms**

Non Queued *InternalTriggeringPoint* configured with

Queued *InternalTriggeringPoint* configured with

**SWC terms**

*RunnableEntity*.

*RunnableEntity*.

*RunnableEntity*.

*RunnableEntity*, a

*RunnableEntity*, a

Attribute *TimeOut* in

*RunnableEntity*.

An

86 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 6.10 RE Activation BACKGROUND\_EVENT An *BackGroundEvent* references a

VALUES

R 5.3 Inter runnable Trigger

R 5.4 Inter runnable Trigger

*R 6 RTE EVENTS*

*R 5 TRIGGER COMMUNICATION*

AUTOSAR CP Release 4.4.0

A *DataWriteCompletedEvent* references a

*VariableDataPrototype* but no *WaitPoint* references the *DataWriteCompletedEvent*.

An *ExternalTriggerOccurredEvent* references a *RunnableEntity.*

An *InternalTriggerOccurredEvent* references a *RunnableEntity.*

An *SwcModeManagerErrorEvent* references a *RunnableEntity.*

*RunnableEntity* and a provided *VariableDataPrototype. A WaitPoint* references the *DataSendCompletedEvent.*

*WaitPoint* references the

One *WaitPoint* references the *ModeSwitchAckEvent*.

*RunnableEntity,* a

one *WaitPoint*

**SWC terms**

*readOnly.*

**Feature Sub-feature Refinements of the feature description in** 

R 7.2 Measurement IRV One *swCalibrationAccess* exists for a

A *DataReceivedEvent* references a *RunnableEntity* and a required *VariableDataPrototype. A WaitPoint* references the *DataReceivedEvent*.

A *DataSendCompletedEvent* references a

*AsynchronousServerCallReturnsEvent* references a *RunnableEntity* and a

*AsynchronousServerCallReturnsEvent*

*ModeDeclarationGroupPrototype* and the Attribute *TransmissionAcknowledge* is configured in *NonqueuedSenderComSpec*.

A timout attribute > 0 is specified for at least

A *swCalibrationAccess* exists for a

*VariableDataPrototype* in the role *implicitInterRunnableVariable* or

A *swCalibrationAccess* exists for an *ArgumentDataPrototype* used in an interface of a *client-server* port and is set to

One *swCalibrationAccess* exists for a *VariableDataPrototype* used in an *NvDataInterface* of a non volatile port of a

*SwComponentPrototype* is set to

*VariableDataPrototype* in the role

*readOnly* or *readWrite*.

*readOnly* or *readWrite.*

*readOnly* or *readWrite.*

*VariableDataPrototype* used in an interface of a sender-receiver port and is set to

*explicitInterRunnableVariable* and is set to

A *ModeSwitchAckEvent* references a

*RunnableEntity*, a provided

87 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 7.5 Measurement PIM One *swCalibrationAccess* exists for a

R 6.11 RE Activation DATA\_WRITE\_COMPLE

R 6.12 RE Activation EXTERNAL\_TRIGGER\_

R 6.13 RE Activation INTERNAL\_TRIGGER\_O

R 6.15 RE Activation SWC\_MODE\_MANAGE

NT

ED\_EVENT

EVENT

VENT

communication

communication

communication

R 6.16 Wakeup of

R 6.17 Wakeup of

R 6.18 Wakeup of

R 6.19 Wakeup of

R 6.20 Wakeup of

timeout

Waitpoints

Waitpoints

Waitpoints

Waitpoints

Waitpoints with

*R 7 MEASUREMENT & CALIBRATION*

R 7.1 Measurement Port-to-Port S/R

R 7.3 Measurement Port-to-Port C/S

R 7.4 Measurement Non-volatile data

TED\_EVENT

OCCURED\_EVENT

CCURED\_EVENT

R\_ERROR\_EVENT

DATA\_RECEIVED\_EVE

DATA\_SEND\_COMPLET

ASYNCHRONOUS\_SER VER CALL\_RETURNS

MODE\_SWITCH\_ACK\_E

R 6.14 RE Activation INIT\_EVENT An *InitEvent* references a *RunnableEntity.*

An

AUTOSAR CP Release 4.4.0

*arTypedPerInstanceMemory* and is set to

*NvBlockDescriptor* and is set to *readOnly*

A *ParameterDataPrototype* is attached to a *SwcInternalBehavior* in *sharedParameter*

used as a *SwComponentPrototype* within a *CompositionSwComponentType.*

*VariableDataPrototype* is used in an *NvDataInterface* of a non volatile data port of a *SwComponentPrototype* and is set to

One *swCalibrationAccess* exists for a *VariableDataPrototype* in the role

*NvBlockSwComponentType*'s

*readOnly* or *readWrite.*

*SwcInternalBehavior* in *PerInstanceParameter* role.

A *swCalibrationAccess* of a

A *swCalibrationAccess* of a *VariableDataPrototype* in the role

configured with value *NONE.*

configured with value *SINGLE\_POINTERED*.

configured with value *DOUBLE\_POINTERED*.

*NvBlockSwComponentTypes's NvBlockDescriptor* is set to *readWrite.*

The attribute *RteCalibrationSupport* ís

The attribute *RteCalibrationSupport* ís

The attribute *RteCalibrationSupport* is

The attribute *RteCalibrationSupport* is configured with value *INITIALIZED\_RAM*.

One *RTEEvent* is configured with attribute

A *ModeAccessPoint* exists in at least one

*ModeSwitchedAckrequest* attribute exists in the *ModeSwitchSenderComSpec.*

*supportsAsynchronousModeSwitch* is not

*ModeSwitchReceiverComSpec* (for

*BswModeReceiverPolicy* (for BSW modules) of at least one ModeUser of a mode manager => mode machine instance uses synchronous mode switch behavior

*ModeDisablingDependency.*

*ramBlock* of a

or *readWrite.*

*readWrite.*

*romBlock* of a

role.

R 7.8 Calibration SWC internal: CData API A *ParameterDataPrototype* is attached to a

R 7.9 Calibration ParameterSwComponent A *ParameterSwComponentPrototype* is

R 7.6 Measurement RAM Block of a NV Block

R 7.7 Calibration SWC internal: CData API

R 7.10 Calibration Non-volatile data

R 7.11 Calibration ROM Block of a NV Block

R 7.12 Calibration Data emulation without

R 7.13 Calibration Data emulation with SW

R 7.14 Calibration Data emulation with SW

R 7.15 Calibration Data emulation with SW

*R 8 MODES*

R 8.1 Mode

Dependency

mode switches

R 8.2 Mode Access (reading of current mode)

R 8.4 Synchonous

R 8.3 ModeSwitchAckn owledgement

SW-C Type

Parameters)

communication

SW-C Type

SW support

method

method

support, single-pointed

support, double-pointed

support, init-RAM parameter method

(Shared Calibration

88 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Feature Sub-feature Refinements of the feature description in** 

**SWC terms**

*RunnableEntity*

The attribute

configured to *TRUE* in

software components) or

AUTOSAR CP Release 4.4.0

*supportsAsynchronousModeSwitch* is

ModeDeclarationGroupPrototype). => mode machine instance can use asynchronous

*SwcInternalBehavior* and is used in the role "*canEnterExclusiveArea*" in the

*SwcInternalBehavior* and is used in the role *"runsInsideExclusiveArea"* in the

The *SwcToEcuMapping* element in the SystemTemplate references more than one

*Partitions* are used to separate memory

*Partitions* are used to separate Timing

*Partitions* are used to place SWC on

*PortPrototypes* connections with *SenderReceiverInterfaces* of SWCs mapped to different partitions are used (corresponding swImplPolicy = Standard)

*PortPrototypes* connections with *SenderReceiverInterfaces* of SWCs mapped to different partitions are used (corresponding swImplPolicy = Queued)

different partitions are used

different partitions are used.

different partitions are used.

*ModeSwitchInterfaces* of SWCs mapped to

*ClientServerInterfaces* of SWCs mapped to

*ClientServerInterfaces* of SWCs mapped to

*SynchronousServerCallPoint* is used

*AsynchronousServerCallPoint* is used

EcuPartitions for the given ECU.

*ModeSwitchReceiverComSpec* (for

*BswModeReceiverPolicy* (for BSW modules) of all mode users for a mode

configured with *TRUE* in all

software components) or

The attribute

manager (same

**SWC terms**

*RunnableEntity.*

*RunnableEntity.*

**SWC terms**

area for SWC.

budget for SWC.

diiferent cores.

required.

ModeSwitch *PortPrototypes* connections with

ClientServer (Sync) *PortPrototypes* connections with

ClientServer (Async) *PortPrototypes* connections with

**Feature Sub-feature Refinements of the feature description in** 

**Feature Sub-feature Refinements of the feature description in** 

Partition used for Memory Protection

Partitions used on

Protection

MultiCores

semantics)

best)

Partition used for Timing

SenderReceiver (Last-is-

SenderReceiver (Event

R 10.5 Partition Restart A *Restart of a stopped Partition* is

mode switch behavior.

An *ExclusiveArea* exists in

An *ExclusiveArea* exists in

89 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 8.5 Asynchonous

mode switches

*R 9 EXCLUSIVE AREA*

R 9.1 RunnableCanEnt

R 9.2 RunnableRunsIn ExclusiveArea

*R 10 Partitions*

R 10.1 More than one Partiton

R 10.2 More than one Partiton

R 10.3 More than one Partiton

R 10.4 More than one Partiton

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

erExclusiveArea

AUTOSAR CP Release 4.4.0

Connections between *PortInterfaces* of

*NvDataInterface,* or *ParameterInterface*

*VariableAndParameterInterfaceMapping* is associated with the connection. The *DataProtoTypeMapping* are used to connect compatible *DataPrototypes* which different shortnames (element name

Connections between *PortInterfaces* of

*NvDataInterface,* or *ParameterInterface*

*VariableAndParameterInterfaceMapping* is associated with the connection. The *DataProtoTypeMapping* uses a *TextTableMapping* to connect

*DataPrototypes* with *CompuMethods* of category TEXTTABLE (i.e. to make the RTE generating a remapping between table

Connections between *PortInterfaces* of

*NvDataInterface,* or *ParameterInterface*

*VariableAndParameterInterfaceMapping* is associated with the connection. The *DataProtoTypeMapping* connects *DataPrototypes* with *CompuMethods* of category LINEAR or IDENTICAL (with

*PhysicalRepresentation)* to rescale the elements (i.e. to make the RTE generating a linear conversion between port elements).

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *ClientServerInterfaceMapping* is

associated with the connection to connect compatible operations which different shortnames (just name mapping).

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *ClientServerInterfaceMapping* is

associated with the connection including a

argumentMapping) to map arguments with different names (just name mapping of

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *ClientServerInterfaceMapping* is

associated with the connection including a

argumentMapping) + *TextTableMapping*

*DataPrototypeMapping* (role

*DataPrototypeMapping* (role

arguments).

*SenderReceiverInterface,*

*SenderReceiverInterface,*

*SenderReceiverInterface,*

compatible *Units* or identical

90 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

*R 11 PortInterface Mapping & Data Scaling*

Port connection with DataInterface with port element name mapping

Port connection with DataInterface with TEXTTABLE data

Port connection with DataInterface with LINEAR conversion

ClientServer mapping with port element name

ClientServer mapping with argument mapping

ClientServer mapping

with argument TEXTTABLE data

conversion

mapping

conversion

R 11.1 Connections with DataInterfaces

R 11.2 Connections with DataInterfaces

R 11.3 Connections with DataInterfaces

R 11.4 Client/Server

R 11.5 Client/Server

R 11.6 Client/Server

connections

connections

connections

**Feature Sub-feature Refinements of the feature description in** 

**SWC terms**

exist and a

mapping).

exist and a

elements).

exist and a

AUTOSAR CP Release 4.4.0

to map arguments of types with

*DataPrototypeMapping* (role

the connection (the referred

the connection (the referred

manager and mode user side)

*TriggerInterfaces* exist and a

values).

arguments) .

compatible)

mode

the connection.

(n:1) mapping.

mapping.

**SWC terms**

to map elements of

to map elements of

to map elements of

STRUCTURE) or vice versa

ClientServer mapping with argument LINEAR

Mode Switch mapping, compatiple mode declarations

Mode Switch mapping, different number of ModeDeclarations

Trigger Interface

ImplementationsDataTyp es (category ARRAY, STRUCTURE)

ApplicationCompositeDat

ImplementationsDataTyp

ApplicationCompositeDat

mapping

for

for

aTypes

es and

aTypes

*R 12 RUNNABLE ACTIVATION OPTIONS*

Mix between

data conversion

R 11.7 Client/Server

R 11.8 Mode Switch

R 11.9 Mode Switch

R 11.10 Trigger

R 11.11 Element

R 11.12 Element

R 11.13 Element

connections

connections

connections

mapping for composite data types used

mapping for composite data types used

mapping for composite data types used

connections

CompuMethods of category TEXTTABLE (i.e. to make the RTE generating a remapping between operation argument

Connections between *PortInterfaces* of *ClientServerInterface* exist and a *ClientServerInterfaceMapping* is

associated with the connection including a

argumentMapping) to map arguments of types with CompuMethods of category LINEAR or IDENTICAL to rescale the arguments (i.e. to make the RTE generating a linear conversion between operation

Connections between *PortInterfaces* of *ModeSwitchInterface*exist and a

*ModeInterfaceMapping* is associated with

*ModeDeclarationGroupPrototypes* are

Connections between *PortInterfaces* of *ModeSwitchInterface*exist and a

*ModeInterfaceMapping* is associated with

*ModeDeclarationGroupPrototypes* have different number of ModeDeclarations on

Connections between *PortInterfaces* of

*DataProtoTypeMapping* is used for *DataInterfaces* with *SubElementMapping*

*ImplementationDataTypes* category ARRAY, STRUCTURE or to map/select a composite data type to a primitive element

*DataProtoTypeMapping* is used for *DataInterfaces* with *SubElementMapping*

ApplicationCompositeDataTypes or to map/select a single element for a n:1

*DataProtoTypeMapping* is used for *DataInterfaces* with *SubElementMapping*

ApplicationCompositeDataTypes against ImplementationsDataTypes (ARRAY,

*TriggerInterfaceMapping* is associated with

91 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 12.1 Runnable The *RteActivationOffset* attribute is

**Feature Sub-feature Refinements of the feature description in** 

AUTOSAR CP Release 4.4.0

configured in *RteEventToTaskMapping*.

The attribute *minimumStartInterval* is configured for a *RunnableEntity.*

Please refer to wake of waitpoints section

A *Code* element of *SwcImplementation* is configured with attribute *Category =*

A *Code* element of *SwcImplementation* is configured with attribute *Category =*

*supportsMultipleInstantiation* is set to *TRUE* for one *AtomicSwComponentType*.

the role *arTypedPerInstanceMemory* in a

Referrable C-functions are enforced for at least one port/function. The attribute *enableTakeAddress* is set to *TRUE* in one

Variability defined with *VariantionPoint* or *AttributeValueVariationPoint* with latest bindingTime PreCompileTime is applied to

An *ExecutableEntity* aggregates an *ExecutableEntityActivationReason* to retrieve the activating event via RTE API

VFB/RTE relevant model elements

RootSwCompositionPrototype) for

*SwComponentPrototype* with *PRPortPrototype* as *Ports* are used

only implicit S/R API's are used

*postBuildVariantCriterion* is applied to VFB/RTE relevant model elements

EcuExtract or SystemExtract (this is mainly used to refer to elements in the flat ECU extract) for measurement and calibration

RTEEVENTS.

**SWC terms**

*SWSRC*.

*SWOBJ*.

The attribute

c typed A *PerInstanceMemory* is defined in a

AR typed A *VariableDataPrototype* is referenced in

*SwcInternalBehavior*

*SwcInternalBehavior.*

PortApiOption Element

in the model.

one PortApiOption Element.

**Feature Sub-feature Refinements of the feature description in** 

R 13.6 Indirect API The attribute *IndirectAPI* is set to *TRUE* in

R 13.9 Variant handling Variant handling via *VariationPoints* is used

R 13.11 Variant handling PostBuild Variability Variability defined with *VariantionPoint* with

R 13.12 FlatMap A FlatMap is defined (and referenced in the

92 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 14.1 Cat 1A *RunnableEntitys* without *WaitPoint*s, using

**Feature Sub-feature Refinements of the feature description in** 

**SWC terms**

activation offset (Load balancing)

minimum start

interval

R 12.3 Wake up of wait point

R 13.1 SWCs as Source code

R 13.2 SWCs as Object code

Instantiation

R 12.2 Runnable

*R 13 Others*

R 13.3 Multiple

R 13.4 Per Instance Memory

R 13.5 Per Instance Memory

R 13.7 Enable take address

R 13.8 Activating Rte Event

R 13.13 Combined

Require and Provide Ports

*R 14 Runnable Category*

R 13.10 Variant handling PreCompileTime

Variability

AUTOSAR CP Release 4.4.0

implicit and explicit API's are used

A *ComponentPrototype* of type *ApplicationSwComponentType* exists.

A *ComponentPrototype* of type

A *ComponentPrototype* of type *NvBlockSwComponenType* exists.

A *ComponentPrototype* of type

A *ComponentPrototype* of type *SensorActuatorSwComponentType* 

A *ComponentPrototype* of type *ServiceSwComponentType* exists.

A *componentPrototype* of type

A *ComponentPrototype* of type *ParameterSwComponentType* exists.

*EcuAbstractionSwComponentType* exists.

*ComplexDeviceDriverSwComponentType*

*ServiceProxySwComponentType* exists.

*SYSTEM\_DESCRIPTION* are exchanged in

*SYSTEM\_EXTRACT* are exchanged in the

*Systems* with category *ECU\_EXTRACT* are

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

*ClientServerInterface* NvMService) and

*ClientServerInterface* NvMService) and *ServiceSwComponent* is used. Data is represented and accessed as Per Instance

*WaitPoint* are used

**SWC terms**

exists.

exists.

**Feature Refinements of the feature description in** 

**BSW Module Sub-feature Refinements of the feature description in** 

**SWC terms**

cooperation

**SWC terms**

Memory.

the cooperation

*Systems* with category

*Systems* with category

exchanged in the cooperation

*NvM* Interfaces (example:

*NvM* Interfaces (example:

*ComM* Interfaces (example: *ClientServerInterface*

*NvBlockSwComponenType*.

93 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

R 14.2 Cat 1B *RunnableEntitys* without *WaitPoint*s, using

**Feature Sub-feature Refinements of the feature description in** 

R 14.3 Cat 2 *RunnableEntitys* with at least one

*R 15 Component Types*

R 15.1 ApplicationSwCo mponent

R 15.2 EcuAbstractionS wComponent

R 15.3 NvBlockSwComp onent

R 15.4 ComplexDeviceD

R 15.5 SensorActuatorS wComponent

R 15.6 ServiceSwComp onent

R 15.7 ServiceProxySw Component

R 15.8 ParameterSwCo mponent

R 16.1 System

*R 16 System Configuration*

Description exchanged

exchanged

*R 17 Interfaces to BSW Services*

with

pe.

NvBlockSwComponenTy

NvBlockSwComponenTy

pe (old style).

Manager – NvM

R 17.2 without

R 17.3 Communication Manager – ComM

R 16.2 System Extract exchanged

R 16.3 Ecu Extract

R 17.1 NVRAM

nt

riverSwCompone

AUTOSAR CP Release 4.4.0

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

*ClientServerInterface* DiagnosticMonitor, DiagnosticInfo, GeneralDiagnosticInfo).

A *ComponentPrototype* is requiring some

*ClientServerInterface* FunctionInhibition).

A *ComponentPrototype* is requiring some

EcuM\_ShutdownTarget, EcuM\_BootTarget,

A *ComponentPrototype* is requiring some

modeNotificationPort<number> etc...).

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

A *ComponentPrototype* is requiring some

RoutingActivation>\_RoutingActivation or CallbackTriggerGIDSynchronization or

*ClientServerInterface* Csm<Service>, CsmHash, CsmMacGenerate, etc...).

*ClientServerInterface* DLTService,

*ClientServerInterface* StartTimer or

*ClientServerInterface* DETService).

*ClientServerInterface* OsService).

*ClientServerInterface* DcmServices, DCM\_Roe, PidDataServices\_<PIDData>,

ComM\_UserRequest, ComM\_ECUModeLimitation, ComM\_ChannelWakeUp, ComM\_ChannelLimitation or *SenderReceiverInterface* ComM\_CurrentMode).

*Dcm* Interfaces (example:

*Dem* Interfaces (example:

*Fim* Interfaces (example:

*EcuM* Interfaces (example: *ClientServerInterface*

EcuM\_AlarmClock, etc...).

*BswM* Interfaces (example: *ModeSwitchInterface* modeRequestPort<number>, modeSwitchPort<number>,

*WdgM* Interfaces (example: *ClientServerInterface* WdgM\_AliveSupervision).

*DET* Interfaces (example:

*OS* Interfaces (example:

*Csm* Interfaces (example:

*DLT* Interfaces (example:

LogTraceSessionControl, VerboseModeControl, etc...).

*StbM* Interfaces (example:

*SenderReceiverInterface*

*DoIP* Interfaces (example: ClientServerInterface

CallbackGetPowerMode)

StatusNotification).

etc... ).

R 17.4 Diagnostic

R 17.6 Function

R 17.7 ECU State

R 17.8 Basic Software

BswM

Manager – WdgM

Tracer – DET

System - OS

Manager – Csm

and Trace - Dlt

R 17.9 Watchdog

R 17.10 Default Error

R 17.11 Operating

R 17.12 Crypto Service

R 17.13 Diagnostic Log

R 17.14 Synchronized Time-Base Manager - StbM

R 17.15 Diagnostic over IP - DoIP

R 17.5 Diagnostic Event

Inhibition Manager – Fim

Communication Manager – Dcm

Manager – Dem

Manager – EcuM

Mode Manager –

94 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

AUTOSAR CP Release 4.4.0

The Attribute *RteDevErrorDetect* is set to

Parameter *RteBypassSupport* is set to

*RteBypassSupportEnabled* is set to true

Parameter *RteBypassSupportEnabled* is set to true for a software component type

**description in SWC terms**

Structures, Unions or arrays are

*ImplementationDataType* for Sender-Receiver Communication

*SwBaseType* with *category* VARIABLE\_LENGHT are in use for SenderReceiver Communication.

**description in SWC terms**

*InitValue* attribute in the

*VariableDataPrototypes* configured with *swImplPolicy = Standard* are used in S/R *PortPrototypes' SenderReceiverInterface* as

*NonqueuedSenderComSpec* or at

category "VALUE", "DATA\_REFERENCE" or "FUNCTION\_REFERENCE" for *ImplementationDataType* for Sender-Receiver Communication is

used as category for

used

PPorts

INIT value *PPortPrototype* configured with

corresponding

*COMPONENT\_WRAPPER* and

for a software component type

**Feature Sub-feature Refinements of the feature description in** 

R 18.1 VFB Tracing The RTE Generator *RteVfbTrace* is set to

**Table 11.1: Intra-ECU VFB/RTE features for profile definition**

These are features that might be relevant for interaction between ECUs. Their

**CATEGORY Refinements of the feature** 

**Semantics Feature Refinements of the feature** 

technical realization and impact might be different in comparison to intra ECU.

**SWC terms**

*TRUE*.

*TRUE*.

95 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

*R 18 RTE Integration features*

development errors to DET

R 18.3 Bypass Support Component wrapper

R 18.4 Bypass Support Direct buffer access

<span id="page-94-0"></span>**11.2.2 Inter-ECU features**

**Informal "Category"**

E 1.1 PRIMITIVE VALUE,

E 1.2 COMPLEX STRUCTURE,

E 1.3 DYNAMIC VARIABLE\_LE

**Inter ECU Role**

E 2.1 As Sender Data (Last-is-

E 2.2 As Sender Data (Last-is-

method

method

*E 1 SENDER-REICEIVER IMPLEMENTATION DATA TYPE* 

DATA\_REFERE

FUNCTION\_RE FERENCE

ARRAY, UNION

NCE,

NGTH

*E 2 SENDER-RECEIVER COMMUNICATION* 

best)

best)

R 18.2 Report RTE

AUTOSAR CP Release 4.4.0

*VariableDataPrototypes* are used.

*PortPrototype* are configured with *handleInvalid* attribute of the *InvalidationPolicy* is set to keep or

*TransmissionAcknowledgmentRe*

*DataSendPoint* exist at least in one

*DataWriteAccess* exist at least in

*DataWriteAccess* exist at least in

*DataWriteAccess* exist at least in

Invalidation *SenderReceiverInterfaces* used by

*RunnableEntity*.

one *RunnableEntity*.

one *RunnableEntity. RteImplicitCommunication* containers are defined with with *RteCoherentAccess* set to "TRUE" (i.e. Coherency groups are defined)

*DataReadAccess* /

one *RunnableEntity. RteImplicitCommunication* containers are defined with with *RteImmediateBufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit

read/write access)

One or more *PPortPrototype* configured with Attribute

different that *NONE*) of the respective *SenderComSpec*.

in the *SenderComSpec*.

*Queued* 

RPorts

INIT value *RPortPrototypes* configured with

at corresponding

Invalidation *SenderReceiverInterfaces* used by

*InitValue* attribute in the

One or more *PPortPrototype* configured with Attribute

*handleOutOfRange* (value must be

*usesEndToEndProtection = TRUE*

*VariableDataPrototypes* configured with *swImplPolicy = Standard* are used in S/R *PortPrototypes' SenderReceiverInterface* as

*NonqueuedReceiverComSpec* or

*VariableDataPrototypes* are used.

*PortPrototype* are configured with *handleInvalid* attribute of the

*VariableDataPrototype* used in *SenderReceiverInterface* configured with *swImplPolicy =* 

*DataReadAccess* /

configured with Attribute

*quest* in *SenderComSpec.*

replace.

Acknowledgement One or more *PPortPrototype*

Explicit access (Write API)

Implicit access (Iwrite API)

Implicit access with special semantics: coherency groups

Implicit access with special semantics: Immediate buffer

update

range

E 2.11 As Sender Event (queued) One or more

Handle out of

End to end protection

96 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

E 2.3 As Sender Data (Last-is-

E 2.4 As Sender Data (Last-is-

E 2.5 As Sender Data (Last-is-

E 2.6 As Sender Data (Last-is-

E 2.7 As Sender Data (Last-is-

E 2.8 As Sender Data (Last-is-

E 2.9 As Sender Data (Last-is-

E 2.10 As Sender Data (Last-is-

E 2.12 As Receiver Data (Last-is-

E 2.13 As Receiver Data (Last-is-

E 2.14 As Receiver Data (Last-is-

best)

best)

best)

best)

best)

best)

best)

best)

best)

best)

best)

AUTOSAR CP Release 4.4.0

*InvalidationPolicy* is set to keep or

*NonqueuedReceiverComSpec* are

configured with *AliveTimeOut*  attribute greater than 0 in *NonqueuedReceiverComSpec*

One or more *RPortPrototype* configured with Attribute

One or more *RPortPrototype* configured with Attribute *enableUpdate = true* in

*HandleNeverReceived = true* in *NonqueuedReceiverComSpec.*

*NonqueuedReceiverComSpec*.

one *RunnableEntity*.

one *RunnableEntity*.

one *RunnableEntity. RteImplicitCommunication* containers are defined with with *RteCoherentAccess* set to "TRUE" (i.e. Coherency groups are defined)

*DataReadAccess* /

one *RunnableEntity. RteImplicitCommunication* containers are defined with with *RteImmediateBufferUpdate* set to "TRUE" (i.e. specific buffer update handling is required for some implicit

read/write access)

One or more

*Queued* 

One or more *RPortPrototype* configured with Attribute

different that *NONE*) of the respective *ReceiverComSpec*.

*RPortPrototype*configured with Attribute *usesEndToEndProtection = TRUE* in the *ReceiverComSpec*

*SenderReceiverInterface* is configured with *swImplPolicy =* 

*RunnableEntity* with *TriggerRef* to a *DataReceivedEvent* is used.

*handleOutOfRange* (value must be

*DataReadAccess* /

*DataReceivePoint* exist at least in

*DataReadAccess* exist at least in

*DataWriteAccess* exist at least in

*DataWriteAccess* exist at least in

replace.

used.

NeverReceived indication (RcvSide)

Enableupdate indication (RcvSide)

Explicit access (Read API)

Implicit access (Iread API)

Implicit access with special semantics: coherency groups

Implicit access with special semantics: Immediate buffer

update

range

E 2.25 As Receiver Event (queued) *VariableDataPrototype* in

E 2.26 As Receiver Event (queued) Blocking Receive Attribute *WaitPoint* in a

Handle out of

End to end protection

Alive Timeout One or more *RPortPrototype* 

Filter *RPortPrototypes* configured with *Filter* attributes in

E 2.15 As Receiver Data (Last-is-

E 2.16 As Receiver Data (Last-is-

E 2.17 As Receiver Data (Last-is-

E 2.18 As Receiver Data (Last-is-

E 2.19 As Receiver Data (Last-is-

E 2.20 As Receiver Data (Last-is-

E 2.21 As Receiver Data (Last-is-

E 2.22 As Receiver Data (Last-is-

E 2.23 As Receiver Data (Last-is-

E 2.24 As Receiver Data (Last-is-

best)

best)

best)

best)

best)

best)

best)

best)

best)

best)

*E 3 CLIENT-SERVER COMMUNICATION*

97 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Inter ECU Semantics Feature Refinements of the feature** 

AUTOSAR CP Release 4.4.0

exists (the client is located on

with attribute *TimeOut* > 0 exists.

An *AsynchronousServerCallPoint*

*AsynchronousServerCallResultP oint* exists but no corresponding *AsynchronousServerCallReturnE*

An *AsynchronousServerCallPoint*

*AsynchronousServerCallResultP oint* exists and a corresponding *AsynchronousServerCallReturnE vent* triggers a runnbable but no

*AsynchronousServerCallReturnE vent* exists and a *WaitPoint* 

*AsynchronousServerCallPoint* with attribute *TimeOut* > 0

*"canBeInvokedConcurrently* =

*"canBeInvokedConcurrently* =

Server runnable attribute

**description in SWC terms**

*TriggerInterface* with *triggers*  configured with *swImplPolicy = Standard* referenced by an

*TriggerInterface* with *triggers*  configured with *swImplPolicy = Standard* and *runnables* 

*ExternalTriggerOccurredEvent* 

**description in SWC terms**

*RunnableEntity,* a required

A *DataReceivedEvent* references a

referenced by an

are used

*ExternalTriggeringPoint* are used

another ECU)

*vent* exists*.*

An

reentrant Server runnable attribute

**tue"**

*false"*

**Semantics Refinements of the feature** 

Non Queued *Portinterface* typed by

Non Queued *Portinterface* typed by

references it.

and corresponding

and corresponding

*WaitPoint* references it

98 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

*Reaction Event Type* **Refinements of the feature** 

**Role description in SWC terms** E 3.1 As Client Synchronous A *SynchronousServerCallPoint* 

E 3.2 As Client Synchronous With timeout A *SynchronousServerCallPoint*

poll (no

\_SERVER CALL\_RETURNS EVENT Re)

poll (with

\_SERVER CALL\_RETURNS EVENT Re)

blocking Rte\_Result

Rte\_Result API to

ASYNCHRONOUS

Rte\_Result API to

ASYNCHRONOUS

without Waitpoint)

not invokeable concurrently

E 3.3 As Client Asynchronous Clients uses

E 3.4 As Client Asynchronous Clients uses

E 3.5 As Client Asynchronous with WaitPoint i.e.

E 3.6 As Client Asynchronous with Timeout (also

ynchronous

ynchronous

E 3.7 As Server Synchronous/As

E 3.8 As Server Synchronous/As

*E 4 TRIGGER COMMUNICATION*

**Inter ECU Role**

E 4.1 As trigger source

E 4.2 As trigger sink

*E 5 RTE EVENTS*

E 5.1 RE Activation DATA\_RECEIV

ED\_EVENT

AUTOSAR CP Release 4.4.0

*VariableDataPrototype* but no *WaitPoint* references the *DataReceivedEvent*.

collect the error status of a

A *DataSendCompletedEvent* references a *RunnableEntity*, a required *VariableDataPrototype* but no *WaitPoint* references the *DataSendCompletedEvent*.

An *OperationInvokedEvent* references a *RunnableEntity*.

*Event* references a *RunnableEntity*.

*AsynchronousServerCallReturns*

An *ExternalTriggerOccurredEvent* references a *RunnableEntity.*

A *DataReceivedEvent* references a *RunnableEntity* and a required *VariableDataPrototype. One WaitPoint* references the *DataReceivedEvent*.

A *DataSendCompletedEvent* references a *RunnableEntity* and a provided *VariableDataPrototype. One WaitPoint* references the *DataSendCompletedEvent*

*AsynchronousServerCallReturns Event* references a *RunnableEntity*  and a *WaitPoint* references the *AsynchronousServerCallReturns*

**description in SWC terms**

A *DataWriteCompletedEvent* references a *RunnableEntity,* a provided *VariableDataPrototype* but no *WaitPoint* references the *DataWriteCompletedEvent.*

An

An

*Event*

attribute greater than 0.

Triggers a *RunnableEntity* used to

dataelement with data semantics on the receiver side like *AliveTimeOut*

99 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Feature Sub-feature Refinements of the feature** 

E 5.2 RE Activation DATA\_RECEIV

E 5.3 RE Activation DATA\_SEND\_C

E 5.4 RE Activation OPERATION\_I

E 5.5 RE Activation ASYNCHRONO

E 5.7 RE Activation DATA\_WRITE\_

E 5.8 RE Activation EXTERNAL\_TR

E 5.9 Wakeup of

E 5.10 Wakeup of

E 5.11 Wakeup of

Waitpoints

Waitpoints

Waitpoints

*See Intra ECU* 

*PortInterface ElementMap ping and Data Scaling (transfer similar to InterECU communicati*

ED\_ERROR\_E

OMPLETED\_E

NVOKED\_EVE

US\_SERVER CALL\_RETURN S EVENT

COMPLETED\_

IGGER\_OCCU RED\_EVENT

DATA\_RECEIV ED\_EVENT

DATA\_SEND\_C OMPLETED\_E

ASYNCHRONO US\_SERVER CALL\_RETURN S EVENT

*E 6 PortInterfaceElementMapping & Data Scaling over network*

VENT

EVENT

VENT

VENT

NT

AUTOSAR CP Release 4.4.0

The RTE has to convert data to the relevant network representation. A *SwDataDefProps* is attached to

*ReceiverComSpec* of a S/R port as "networkRepresentation" or to corresponding *ISignal* as "networkRepresentationProps".

*SenderComSpec* or

100 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

**Table 11.2: Inter-ECU VFB/RTE features for profile definition**

*on)*

E 6.1 Conversion

n

to network representatio

AUTOSAR CP Release 4.4.0

101 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Problem of support of enhanced services/protocols (e.g. Network Management,

<span id="page-100-0"></span>**12 Interaction with Non-AUTOSAR-ECUs**

kind of interaction is e.g. necessary to provide a migration path.

AUTOSAR VFB / AUTOSAR RTE. This is useful for e.g.:

Interaction with interfaces of applications on Non-AUTOSAR-ECUs:

Interaction/support of services implemented on Non-AUTOSAR ECUs

by master node (in this case AUTOSAR ECU)

Diagnosis (connection to AUTOSAR SW-C), Transport Protocol Layer, ...)

(possible to be routed through gateway)

o Hidden communication load Client-Server not supported in old systems.

o Using Commercial of the shelf LIN nodes.

unchanged now. This is useful for e.g.:

This section describes the interaction with Non-AUTOSAR-ECUs on VFB level. This

o Re-use already existing ECU in system of AUTOSAR ECUs

ECUs that have not been developed according to AUTOSAR mechanisms. This is useful

o Integration of an AUTOSAR ECU into an already existing system of ECUs o Connect system of AUTOSAR ECUs to already existing system of ECUs

ECUs that have been developed according to AUTOSAR mechanisms once, but stay

Intelligent ('Smart') Sensors/Actuators with an ECU which do not implement the

Interaction of AUTOSAR SW-C with non AUTOSAR software within one ECU is not

The following problems will arise from the interaction with Non-AUTOSAR-ECUs:

 Non-AUTOSAR-SW-Components are currently not modeled at VFB level o Unconnected ports of AUTOSAR-SW-Components

o Reuse strategies (taking over of complete unchangeable AUTOSAR (!!!)

Ports/Interfaces have to be mapped to pre-defined communication messages

Old services/protocols have to be supported in parallel, to enable interoperability, e.g.

Additional services supported by communication system (e.g. bus sleep/bus

o Required configuration data available in node capability file (NCF)

o services/protocols have to be managed and implemented in any case

LIN nodes inherently are not affected because it is using the master slave paradigm

<span id="page-100-1"></span>**12.1Introduction**

for e.g.:

Non-AUTOSAR-ECUs are:

ECUs)

<span id="page-100-2"></span>analyzed in this document.

**12.2Problems of interaction**

Network Management.

wake-up).

AUTOSAR CP Release 4.4.0

102 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

Whether the non-AUTOSAR ECUs are connected to the same or a different communication system is not relevant for VFB, because no hardware is considered on VFB level. For the same reason gateway configuration is not relevant for the VFB.

The modeling of the interaction with non-AUTOSAR-ECUs is done the same for all

 Non-AUTOSAR ECUs are modeled as separate ECUs with separate AUTOSAR SW-C (with AUTOSAR SW-C Description), which will not be implemented. To enable communication with the non-AUTOSAR ECU the RTE on the AUTOSAR

ECU must implement wrapper code for the non-AUTOSAR communication Communication messages, configuration and load is defined by System Constraint Template (for LIN Nodes the information contained within the node capability files (NCF) has to be integrated into the System Constraint Template)

The following figure [\(Figure 12.1: Interaction with non-AUTOSAR ECUs\)](#page-102-0) shall clarify the interaction by giving an example of non-AUTOSAR-ECU(s) interacting with an AUTOSAR ECU. A Port type converter (adapting client server/sender receiver communication) is shown in the example. The port type converter has to be situated on an AUTOSAR-ECU; it doesn't necessarily need to be on the same ECU the final communication partner is on. Since the converter is here from the class 'AUTOSAR SW-C' it has to be implemented as a separate component. In later solutions it might

For the sender-receiver communication no adaption is shown. But even when using the same communication paradigm an adaption might be required due to different communication attributes. This would be done the same way like the port type conversion. The adaption has to be implemented as a separate AUTOSAR SW-C; in

The way between the communication system signals (e.g. signals on CAN) and the

later solutions it might be done within an automatically generated RTE.

RTE layer is the same for AUTOSAR and non-AUTOSAR signals.

<span id="page-101-0"></span>**12.3Description of interaction**

be part of an automatically generated RTE.

kinds of non-AUTOSAR-ECUs.

System Constraint Description

AUTOSAR CP Release 4.4.0

**Non-AUTOSAR ECU**

AUTOSAR SW-C Description

**AUTOSAR**

**SW-C**

**AUTOSAR**

**SW-C**

**non**

**AUTOSAR**

**Component**

**AUTOSAR ECU Non-AUTOSAR ECU**

**Figure 12.1: Interaction with non-AUTOSAR ECUs**

<span id="page-102-0"></span>The support of enhanced services/protocols (e.g. Network Management, Diagnosis (connection to AUTOSAR SW-C), Transport Protocol Layer ...) may be handled by Complex Drivers or 'special' implementations of the corresponding basic-software

**AUTOSAR**

AUTOSAR SW-C Description

**SW-C**

module(s).

**Non-AUTOSAR ECU**

AUTOSAR SW-C Description

AUTOSAR SW-C Description

103 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

AUTOSAR CP Release 4.4.0

104 of 104 Document ID 056: AUTOSAR\_EXP\_VFB - AUTOSAR Confidential -

<span id="page-103-0"></span>**13 References**

**ECU State Manager**

**Left: SeatHeati**

**ngContro l**

Calibratio

ecuMode nv**SHCFront**

Power Managem

RTE

ent

n

<span id="page-103-2"></span>[1] Methodology

<span id="page-103-1"></span>[3] Main Requirements

<span id="page-103-7"></span>[7] Specification of RTE

Systems Domain

Domain

<span id="page-103-14"></span>[15] ISO 17356-4

www.iso.org

<span id="page-103-3"></span>[2] Glossary

AUTOSAR\_TR\_Methodology.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-103-8"></span>[9] Explanation of Application Interfaces of the Body and Comfort Domain

<span id="page-103-11"></span>[12] Explanation of Application Interfaces of Occupant and Pedestrian Safety

<span id="page-103-12"></span>[13] Explanation of Application Interfaces of the HMI, Multimedia and Telematics

<span id="page-103-9"></span>[10] Explanation of Application Interfaces of the Powertrain Domain

<span id="page-103-10"></span>[11] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety.pdf

AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics.pdf

AUTOSAR\_TR\_Glossary.pdf

<span id="page-103-5"></span>AUTOSAR\_RS\_Main.pdf [4] List of Basic Software Modules

<span id="page-103-4"></span>[5] Layered Software Architecture

<span id="page-103-6"></span>[6] Software Component Template

AUTOSAR\_SWS\_RTE.pdf

<span id="page-103-15"></span>[8] Specification of Timing Extensions

AUTOSAR\_TPS\_TimingExtensions.pdf

AUTOSAR\_EXP\_AIBodyAndComfort.pdf

AUTOSAR\_EXP\_AIPowertrain.pdf

AUTOSAR\_EXP\_AIChassis.pdf

<span id="page-103-13"></span>[14] Application Interfaces User Guide

AUTOSAR\_EXP\_AIUserGuide.pdf

OSEK/VDX Communication (COM)