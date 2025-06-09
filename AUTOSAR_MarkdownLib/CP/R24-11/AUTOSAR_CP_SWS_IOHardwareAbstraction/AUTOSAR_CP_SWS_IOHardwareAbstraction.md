**Document Title** Specification of I/O Hardware

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2016-11-30 4.3.0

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

**Document Identification No** 47

Abstraction

**Document Change History**

• Editorial changes

• No content changes

• No content changes

• No content changes

changed to

published

5

1 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

• Changed [SWS\_IoHwAb\_00145] to

[SWS\_IoHwAb\_NA\_00145]

• EcuAbstractionComponentType

• Debugging section removed

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

EcuAbstractionSwComponentType

• Changed Document Status from Final to

• Updated [IoHwAb\\_Init](#page-41-0) function

• Adapted the requirement format

• Removed chapter(s) on change

• Names of callback notification APIs have

underlying modules are used, instead of

• I/O Hardware Abstraction configuration

• Functional Diagnostics' interface has been added (DCM controls I/O signals)

• Unnecessary classes, attributes and

• Auto generation of chapters 8 and 10

• Update of tables and some chapters of the document to stay compliant with

• Document meta information extended

• Various images corrected in PDFversion

• Exported files <ModuleName>.h of

<ModuleName>\_Types.h

has been removed from the

4

prototype

• Editorial changes

• Editorial changes

documentation

been corrected

EcucParamDef

types removed

• Legal disclaimer revised

• Legal disclaimer revised

with the Metamodel

correlated documents

(printing problems)

Administration • Update Version Check requirement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

5

2 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

• File structure updated

concept reworked

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

template

reworked

• Traceability matrix corrected

• Restriction for the usage of the SWC

• Chapter about IOHWAB Runnable

• Chapter about IOHWAB description

• Adjustments in the configuration chapter

4

Administration • Initial Release

3 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

2006-11-28 2.1.14 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-19-0) 20

[7.1 Integration code](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.1 Background & Rationale](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20 [7.1.2 Requirements for integration code implementation](#page-19-3) . . . . . . . 20 [7.2 ECU Signals Concept](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Background & Rationale](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Requirements about ECU signals](#page-21-0) . . . . . . . . . . . . . . . . 22 [7.3 Attributes](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 Background & Rationale](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2 Requirements about ECU signal attributes](#page-22-2) . . . . . . . . . . . 23 [7.3.2.1 Filtering/Debouncing Attribute](#page-22-3) . . . . . . . . . . . . . . 23 [7.3.2.2 Age Attribute](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . 23

[7.4 I/O Hardware Abstraction and Software Component Template](#page-23-0) . . . . . . 24 [7.4.1 Background & Rationale](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24 [7.4.2 Requirements about the usage of Software Component template2](#page-23-2)4 [7.4.2.1 Ports concept and I/O Hardware Abstraction](#page-24-0) . . . . . . 25 [7.4.2.2 Software Component and Runnable concept](#page-24-1) . . . . . 25

[7.5 Scheduling concept for I/O Hardware Abstraction](#page-25-0) . . . . . . . . . . . . . 26 [7.5.1 Background & Rationale](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26

5 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Interface with MCAL drivers](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Overview](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Summary of interfaces with MCAL drivers](#page-14-0) . . . . . . . . . . . . 15 [5.2 Interface with the communication drivers](#page-14-1) . . . . . . . . . . . . . . . . . . 15 [5.3 Interface with System Services](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Interface with DCM](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 File structure](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5.1 Code file structure](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5.2 Header file structure](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.5.2 Requirements about I/O Hardware Abstraction Scheduling](#page-25-2)

[7.6 Error Classification](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.1 Development Errors](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.2 Runtime Errors](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.3 Production Errors](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.4 Extended Production Errors](#page-31-4) . . . . . . . . . . . . . . . . . . . . 32 [7.7 Other requirements](#page-31-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.8 I/O Hardware Abstraction layer description](#page-32-0) . . . . . . . . . . . . . . . . . 33 [7.8.1 Background & Rationale](#page-32-1) . . . . . . . . . . . . . . . . . . . . . 33 [7.8.2 Requirements](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.8.2.1 I/O Hardware Abstraction Ports definition](#page-32-3) . . . . . . . 33

[7.9 Examples](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.9.1 EXAMPLE 1: Use case of on-board hardware](#page-33-1) . . . . . . . . . 34 [7.9.2 EXAMPLE 2: Use case of failure monitoring](#page-34-0) . . . . . . . . . . 35 [7.9.3 EXAMPLE 3: Output power stage](#page-35-0) . . . . . . . . . . . . . . . . 36

[7.9.4 EXAMPLE 4: Setting sensor and controlling periphery in low](#page-37-0)

[8.1 Imported types](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2 Type definitions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.1 IoHwAb<Init\\_Id>\\_ConfigType](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [8.3 Function definitions](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.1 IoHwAb\\_Init<Init\\_Id>](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.2 IoHwAb\\_GetVersionInfo](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.4 Callback notifications](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.4.1 IoHwAb\\_AdcNotification<#groupID>](#page-42-2) . . . . . . . . . . . . . . . 43 [8.4.2 IoHwAb\\_Pwm\\_Notification<#channel>](#page-43-0) . . . . . . . . . . . . . 44 [8.4.3 IoHwAb\\_IcuNotification<#channel>](#page-44-0) . . . . . . . . . . . . . . . 45 [8.4.4 IoHwAb\\_GptNotification<#channel>](#page-44-1) . . . . . . . . . . . . . . . 45 [8.4.5 IoHwAb\\_OcuNotification<#channel>](#page-45-0) . . . . . . . . . . . . . . . 46 [8.4.6 IoHwAb\\_Pwm\\_NotifyReadyForPowerState<#MODE>](#page-45-1) . . . . . 46 [8.4.7 IoHwAb\\_Adc\\_NotifyReadyForPowerState<#MODE>](#page-46-0) . . . . . . 47 [8.5 Scheduled functions](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.5.1 <Name of scheduled function>](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [8.6 Functional Diagnostics Interface](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.6.1 IoHwAb\\_Dcm\\_<EcuSignalName>](#page-47-2) . . . . . . . . . . . . . . . . 48 [8.6.2 IoHwAb\\_Dcm\\_Read<EcuSignalName>](#page-48-0) . . . . . . . . . . . . . 49 [8.7 Power State Functions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.7.1 IoHwAb\\_PreparePowerState<#MODE>](#page-49-1) . . . . . . . . . . . . . 50

[8 API specification](#page-39-0) 40

6 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

[power state](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[concept](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[7.5.2.1 Operations for interfaces provided by Ports](#page-25-3) . . . . . . 26 [7.5.2.2 Notification and/or Callback](#page-26-0) . . . . . . . . . . . . . . . 27 [7.5.2.3 Main function / job processing function](#page-27-0) . . . . . . . . . 28 [7.5.2.4 Initialization, De-initialization and/or Callout](#page-28-0) . . . . . . 29 [7.5.2.5 I/O Hardware Abstraction scheduling examples](#page-28-1) . . . . 29

[8.7.2 IoHwAb\\_ EnterPowerState <#MODE>](#page-50-0) . . . . . . . . . . . . . . 51 [8.8 Expected interfaces](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.8.1 Mandatory Interfaces](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [8.8.2 Optional Interfaces](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.8.3 Job End Notification](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55

[9 Sequence diagrams](#page-55-0) 56

[9.2 Setting ADC and PWM in a low consumption power state as a result of](#page-57-0)

[10 Configuration specification](#page-59-0) 60

[A Not applicable requirements](#page-60-0) 61

7 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

[10.1 Published Information](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[9.1 ECU-signal provided by the I/O Hardware Abstraction \(example\)](#page-55-1) . . . . 56

[a request for an application low power mode \(example\)](#page-57-0) . . . . . . . . . . 58

<span id="page-7-0"></span>**1 Introduction and functional overview**

and the units of the physical layer values anymore.

features of a certain MCAL implementation.

defining an I/O Hardware Abstraction.

ECU Abstraction Layer.

Hardware Abstraction.

The intention of this document is:

The intention of this document is not:

• to provide C-APIs

other modules.

This specification specifies the functionality and the configuration of the AUTOSAR Basic Software I/O Hardware Abstraction. The I/O Hardware Abstraction is part of the

The I/O Hardware Abstraction shall not be considered as a single module, as it can be implemented as more than one module. This specification for the I/O Hardware Abstraction is not intended to standardize this module or group of modules. Instead, it is intended to be a guideline for the implementation of its functional interfaces with

Aim of the I/O Hardware Abstraction is to provide access to MCAL drivers by mapping I/O Hardware Abstraction ports to ECU signals. The data provided to the software component is completely abstracted from the physical layer values. Therefore, the software component designer does not need detailed knowledge about the MCAL driver's API

The I/O Hardware Abstraction is always an ECU specific implementation, because the requirements of the software components to the basic software have to be fitted to the

The I/O Hardware Abstraction shall provide the service for initializing the whole I/O

• to determine which part of the Software Component template shall be used when

• to provide a specific formalization for every ECU signal, like it is done via the standardization of functional data (body domain, powertrain, chassis domain)

8 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

• to explain the way to define generic ports, where ECU signals are mapped.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

BSW Basic SoftWare

C/S Client/Server DET Default Error Tracer ECU Electronic Control Unit

HW HardWare

module that are not included in the [\[1,](#page-10-2) AUTOSAR glossary].

AUTOSAR AUTomotive Open System ARchitecture API Application Programming Interface

BSWMD Basic SoftWare Module Description

IoHwAb Input/Output Hardware Abstraction

MCAL MicroController Abstraction Layer

XML eXtensible Markup Language

modules. Callout Callouts are function stubs, which can be filled at

Client / Server communication

SWC SoftWare Component (see [\[2\]](#page-10-3) for further information)

Callback Within this document, the term 'callback' is used for API

Class A class represents a set of signals that has similar electrical characteristics.

client which is the

a client or a server. Electrical Signal An electrical signal is the physical signal on the pin of the

ECU.

the service.

**Expression Description Example**

the module that provides the callout.

This definition is an extract from [\[3\]](#page-10-4):

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

services, which are intended for notifications to other BSW

configuration time, with the purpose to add functionality to

Client-server communication involves two entities, the

requirer (or user) of a service and the server that provides

The client initiates the communication, requesting that the server performs a service, transferring a parameter set if necessary. The server, in the form of the RTE, waits for incoming communication requests from a client, performs the requested service and dispatches a response to the client's request. So, the direction of initiation is used to categorize whether an AUTOSAR Software Component is

5

9 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

ISR Interrupt Service Routine

OS Operating System RTE RunTime Environment S/R Sender/Receiver SW SoftWare

The glossary below includes acronyms and abbreviations relevant to the IOHWAB

AUTOSAR CP R24-11

Analogue class, Discrete class, ...

Physical input voltage at an

ECU-Pin

4

**Expression Description Example**

This definition is an extract from [\[3\]](#page-10-4):

interface can write the data elements.

**Expression Description Example**

Symbolic name The symbolic name of a ECU signal is used by the I/O

Range This is a functional range and not an electrical range. All

diagnosis detections

can not be negative.

Resolution This attribute is for many Classes dependent on the range and the Data Type.

Accuracy It depends of hardware peripheral used for acquisition and/or generation.

Inversion Inversion between the physical value and the logical value.

ECU with the rest of the electronic system.

electrical signal. An ECU signal has attributes and a

(HW) for each kind of ECU signals existing in an ECU. Some of the Attributes are fixed by the port definitions, others can be configured in the I/O Hardware Abstraction.

Sender-receiver communication involves the transmission and reception of signals consisting of atomic data elements that are sent by one component and received by one or more components. A sender-receiver interface can contain multiple data elements. Sender-receiver

communication is one-way - any reply sent by the receiver is sent as a separate sender-receiver communication. A port of a component that requires an AUTOSAR sender-receiver interface can read the data elements described in the interface and a port that provides the

Hardware Abstraction to make a link (function, pin)

the range is used either for functional needs or for

For analogue ECU signals [lowerLimit...upperLimit] (Voltage, current). For the particular case of a resistance signal and a timing signal (period), the lowerLimit value

Example: (upperLimit - lowerLimit) / (2datatypelength -1) For the others classes, it is known and defined.

This attribute is not visible but done by I/O Hardware Abstraction to deliver expected values to users.

Sampling rate Time period required to get a signal value. Sampling rate for a sampling

**Table 2.3: ECU signal attributes**

10 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

**Table 2.2: Expressions used in this document**

ECU pin An ECU pin is an electrical hardware connection of the

ECU Signal Group An ECU Signal Group is the software representation of a group of electrical signals. Attributes Characteristics that can be Software (SW) and Hardware

ECU Signal An ECU Signal is the software representation of an

symbolic name

Sender-receiver communication

AUTOSAR CP R24-11

Input voltage ,Discrete Output, PWM Input

[-12Volts...+12Volts] (voltage)

(Duty Cycle based timing

ADC converter could be a 8/10/12/16 bits converter

Physical HighState (signal=False) Physical LowState (signal=True)

windows (burst)

[-12 Volts...+12Volts] Data Type : 16 bits Resolution => 24 / 65535

[0,1]

signal)

(discrete signals) [0...upperLimit] (period timing signal) [-100...100%]

Range, Lifetime / delay

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-3"></span>[2] Software Component Template

<span id="page-10-4"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-6"></span>[5] Layered Software Architecture

<span id="page-10-8"></span>[7] General Requirements on SPAL

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-10-10"></span>[9] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_ADCDriver

AUTOSAR\_CP\_SWS\_DIODriver

AUTOSAR\_CP\_SWS\_ICUDriver

AUTOSAR\_CP\_SWS\_PWMDriver

AUTOSAR\_CP\_SWS\_PortDriver

AUTOSAR\_CP\_SWS\_GPTDriver

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

11 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-10-17"></span>[16] Specification of SPI Handler/Driver

<span id="page-10-11"></span>[10] Specification of ADC Driver

<span id="page-10-12"></span>[11] Specification of DIO Driver

<span id="page-10-13"></span>[12] Specification of ICU Driver

<span id="page-10-14"></span>[13] Specification of PWM Driver

<span id="page-10-15"></span>[14] Specification of Port Driver

<span id="page-10-16"></span>[15] Specification of GPT Driver

<span id="page-10-18"></span>[17] Specification of OCU Driver

<span id="page-10-9"></span>[8] Specification of ECU Resource Template

AUTOSAR\_CP\_TPS\_ECUResourceTemplate

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-10-2"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-5"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-7"></span>[6] Requirements on I/O Hardware Abstraction AUTOSAR\_CP\_RS\_IOHWAbstraction

AUTOSAR\_CP\_SWS\_OCUDriver

quired specification for IO Hardware Abstraction.

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-5) CP SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

BSW General], which is also valid for IO Hardware Abstraction.

<span id="page-11-0"></span>**3.2 Related specification**

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-2"></span>**4.2 Applicability to car domains**

13 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-12-1"></span>**4.1 Limitations**

No limitations

No restrictions

<span id="page-13-0"></span>**5 Dependencies to other modules**

GPT driver is shown because it is part of the MCAL.

The following picture shows all interfaces with MCAL drivers:

The following picture shows the I/O Hardware Abstraction. It is located above MCAL drivers. That means the I/O Hardware Abstraction will call the driver's APIs for managing on chip devices. The configuration of the MCAL drivers depends on the quality of the ECU signals that is required by the SWCs. For instance, it could be necessary to have notifications when a relevant change occurs on the pin level (rising edge, falling edge). The system designer has to configure the MCAL drivers to allow notifications for a given signal. Notifications are generated by MCAL drivers and are handled within

Please notice that I/O Hardware Abstraction is not intended to abstract GPT functionalities, but rather to use them to perform its own functionalities. The interfacing with

**Figure 5.1: Interfaces with MCAL drivers**

14 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-13-1"></span>**5.1 Interface with MCAL drivers**

<span id="page-13-2"></span>**5.1.1 Overview**

the I/O Hardware Abstraction.

**driver**

<span id="page-14-0"></span>**5.1.2 Summary of interfaces with MCAL drivers**

dThe I/O Hardware Abstraction implementation shall provide Software Components

X X X X - - X

**IoHwAb ADC driver OCU driver PWM driver ICU driver DIO driver PORT**

• The I/O Hardware Abstraction calls API of the ADC driver

**Calls API of** X X X X X X X

• The I/O Hardware Abstraction receives notifications from the ADC driver.

• The I/O Hardware Abstraction does not receive notifications from the DIO driver.

dThe I/O Hardware Abstraction implementation shall provide Software Components with access to communication drivers (for instance by SPI), if on-board devices are

The following picture shows the I/O Hardware Abstraction, where some signals come

According to the Layered Software Architecture [\[5\]](#page-10-6) (ID03-16), the I/O Hardware Ab-

15 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

straction contains dedicated drivers to manage external devices for instance:

• A driver for external I/O realized on an ASIC device, connected via SPI.

**MCAL drivers**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-18-1)

The table above must be read as following:

A complete list of all APIs is given in chapter [8.8.](#page-51-0)

from / are set via the SPI handler / driver.

<span id="page-14-1"></span>**5.2 Interface with the communication drivers**

*Upstream requirements:* [SRS\\_BSW\\_00384,](#page-18-1) [SRS\\_IoHwAb\\_12242](#page-18-2)

• A driver for external ADC driver, connected via SPI.

with access to all MCAL drivers.c

<span id="page-14-2"></span>**[SWS\_IoHwAb\_00078]**

<span id="page-14-3"></span>**[SWS\_IoHwAb\_00079]**

managed.c

**Receives notifications from**

AUTOSAR CP R24-11

**GPT driver**

**Figure 5.2: Interfaces with communication drivers**

dThe I/O Hardware Abstraction implementation shall interface with the following system

16 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-18-3) [SRS\\_BSW\\_00384,](#page-18-1) [SRS\\_BSW\\_00101](#page-18-4)

<span id="page-15-0"></span>**5.3 Interface with System Services**

• ECU State Manager (init function)

• DET: Default Error Tracer

<span id="page-15-1"></span>**[SWS\_IoHwAb\_00044]**

• BSW Scheduler

services:

c

**Figure 5.3: Interfaces with system services**

The I/O Hardware Abstraction shall provide interfaces to DCM, for functional diagnostics of the software components. DCM will use functional diagnostics for reading and

The prototypes of the interfaces provided to DCM shall be within a header file Io-

**[SWS\_IoHwAb\_00097]** dThe code file structure shall not be defined within this speci-

17 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-16-0"></span>**5.4 Interface with DCM**

HwAb\_Dcm.h.

fication.c

<span id="page-16-1"></span>**5.5 File structure**

<span id="page-16-2"></span>**5.5.1 Code file structure**

controlling the implemented ECU signals.

For details of the interfaces, refer section [8.6.](#page-47-1)

As there can be multiple, project-specific instances of the I/O Hardware Abstraction,

**[SWS\_IoHwAb\_00112]** dFile names should be prefixed with 'Io-HwAb\_<ComponentName>\_<reference>' (where the field <reference> can be an implementation-specific category and the field <ComponentName> is the name of the atomic software component, i.e. the instance of the I/O Hardware Abstraction) in

18 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-17-0"></span>**5.5.2 Header file structure**

order to avoid name clashes.c

the file structure cannot be specified.

[\[SWS\\_IoHwAb\\_00036\]](#page-28-2) [\[SWS\\_IoHwAb\\_00044\]](#page-15-1) [\[SWS\\_IoHwAb\\_00059\]](#page-41-2) [\[SWS\\_IoHwAb\\_00060\]](#page-41-3)

[\[SWS\\_IoHwAb\\_00036\]](#page-28-2) [\[SWS\\_IoHwAb\\_00044\]](#page-15-1)

[\[SWS\\_IoHwAb\\_00044\]](#page-15-1) [\[SWS\\_IoHwAb\\_00078\]](#page-14-2)

[\[SWS\\_IoHwAb\\_00157\]](#page-40-3) [\[SWS\\_IoHwAb\\_00158\]](#page-41-5)

[\[SWS\\_IoHwAb\\_00135\]](#page-47-3) [\[SWS\\_IoHwAb\\_00136\]](#page-48-1) [\[SWS\\_IoHwAb\\_00138\]](#page-48-2) [\[SWS\\_IoHwAb\\_00139\]](#page-48-3) [\[SWS\\_IoHwAb\\_00140\]](#page-49-2) [\[SWS\\_IoHwAb\\_00142\]](#page-49-3)

[\[SWS\\_IoHwAb\\_00032\]](#page-26-2) [\[SWS\\_IoHwAb\\_00033\]](#page-26-1)

[\[SWS\\_IoHwAb\\_00061\]](#page-41-4)

[\[SWS\\_IoHwAb\\_00033\]](#page-26-1)

[\[SWS\\_IoHwAb\\_00079\]](#page-14-3)

[\[SWS\\_IoHwAb\\_00001\]](#page-23-3)

[\[SWS\\_IoHwAb\\_00143\]](#page-27-1)

[\[SWS\\_IoHwAb\\_00102\]](#page-42-3)

[\[SWS\\_IoHwAb\\_00035\]](#page-27-2)

[\[SWS\\_IoHwAb\\_00079\]](#page-14-3)

[\[SWS\\_IoHwAb\\_00038\]](#page-19-4)

[\[SWS\\_IoHwAb\\_00039\]](#page-20-2)

[\[SWS\\_IoHwAb\\_00034\]](#page-27-3)

<span id="page-18-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[4\]](#page-10-5), [\[6\]](#page-10-7), [\[7\]](#page-10-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

specified if it is called from interrupt

specifications shall specify at least in the description which other modules

configuration structure as single

interfaces shall be describable with the means of the SW-C Template

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

module shall return immediately

provide an interface to the DCM that allows to control and read the

hide any communication over ECU internal onboard peripherals to

shall keep the ECU hardware safe

shall not decide on its own to switch an output on again that has been switched off for hardware protection

static configuration of notification

**Table 6.1: Requirements Tracing**

19 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-18-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-18-9"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-18-3"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-18-1"></span>**[SRS\_BSW\_00384]** The Basic Software Module

context or not

they require

<span id="page-18-12"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-18-7"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-18-10"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-18-13"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-18-11"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-18-14"></span>**[SRS\_IoHwAb\_00002]** The I/O Hardware Abstraction shall

<span id="page-18-2"></span>**[SRS\_IoHwAb\_12242]** The IO Hardware Abstraction shall

<span id="page-18-5"></span>**[SRS\_IoHwAb\_12248]** The IO Hardware Abstraction module

<span id="page-18-6"></span>**[SRS\_IoHwAb\_12451]** The IO Hardware Abstraction module

reasons

mechanism

<span id="page-18-8"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

configured signals

access Signals

<span id="page-19-0"></span>**7 Functional specification**

The I/O Hardware Abstraction, as a part of the ECU abstraction, has been defined as

**Figure 7.1: AUTOSAR architecture**

According to the AUTOSAR glossary [\[1\]](#page-10-2), integration code is ECU schematic dependent

The following requirements for the I/O Hardware Abstraction are related to hardware

dIntegration code usually means that this software is designed to suite a specific ECU hardware layout. All strategies to protect the hardware shall be included in this soft-

20 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-19-1"></span>**7.1 Integration code**

<span id="page-19-2"></span>**7.1.1 Background & Rationale**

protection.

<span id="page-19-4"></span>**[SWS\_IoHwAb\_00038]**

software located below the AUTOSAR RTE.

*Upstream requirements:* [SRS\\_IoHwAb\\_12248](#page-18-5)

<span id="page-19-3"></span>**7.1.2 Requirements for integration code implementation**

**integration code**.

ware. This document does not intend to standardize or give a recommendation for

Hardware protection means, that the I/O Hardware Abstraction is able to cut off an output signal, when a failure (short circuit to ground/power supply, over temperature,

dThe I/O Hardware Abstraction shall not contain strategies for failure recovery. Failure

The internal behavior of the I/O Hardware Abstraction is project-specific and cannot be

There is no I/O Hardware Abstraction scalability. The SWC specifies what is needed

The I/O Hardware Abstraction cannot provide Standardized AUTOSAR Interfaces to AUTOSAR SW-Cs, as its interfaces to the upper layer strongly depend on the chain of signal acquisition. Instead, the I/O Hardware Abstraction provides AUTOSAR Inter-

These AUTOSAR Interfaces represent an abstraction of electrical signals coming from

Alternatively, these electrical signals may also come from other ECUs or be addressed

Ports are entry points of AUTOSAR components. They are typified by an AUTOSAR

The concept of ECU signals comes from the necessity to guarantee the interchange-

21 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

recovery actions can only be decided by the responsible SWC.c

(quality of signal) and the I/O Hardware Abstraction has to provide it.

such hardware protection.c

<span id="page-20-2"></span>**[SWS\_IoHwAb\_00039]**

standardized.

faces.

overload ...) is detected on the certain output.

*Upstream requirements:* [SRS\\_IoHwAb\\_12451](#page-18-6)

<span id="page-20-0"></span>**7.2 ECU Signals Concept**

<span id="page-20-1"></span>**7.2.1 Background & Rationale**

the ECU inputs / addressed to ECU outputs.

interface. These interfaces correspond to "ECU signals".

to other ECUs (e.g. via a CAN network).

ability of hardware platforms.

**Figure 7.2: ECU signals**

The I/O Hardware Abstraction handles all inputs and outputs directly connected to the ECU (except those that have a dedicated driver, like CAN, see requirement

It includes all inputs and outputs, directly mapped to microcontroller ports, or to an onboard peripheral. All communication between the microcontroller and the peripherals (except sensors and actuators and peripherals managed by complex drivers) are hidden by the I/O Hardware Abstraction, while considering the provided interfaces.

An ECU is connected to the rest of the system through networks and inputs and output

<span id="page-21-1"></span>**[SWS\_IoHwAb\_00063]** dAn ECU signal represents one electrical signal, which means

The software in this layer shall abstract the ECU pins. Looking from this place (for example using an oscilloscope) inputs and outputs are only electrical signals. Hence, all that is defined in this document is related to this concept of electrical signals. One extension of this concept is diagnosis (electrical failure status). Diagnosis is not visible

22 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

from ECU connectors but is provided by the I/O Hardware Abstraction.

<span id="page-21-0"></span>**7.2.2 Requirements about ECU signals**

pins. Networks are out of scope of this document.

at least one input or output ECU pin.c

[\[SWS\\_IoHwAb\\_00063\]](#page-21-1)).

Electrical signals with similar behavior may form a class. Therefore, ECU signals, which denote the software representation of electrical signals may have an association

Even though most of the characteristics of each ECU Signal are defined by the SWC, some properties have to be added to each signal to provide the signal quality the SWC

To detail the chain of signal-acquisition, a list of Attributes is defined to identify config-

**[SWS\_IoHwAb\_00019]** dAll ECU Signals shall have a Filtering/Debounce Attribute, so that the captured 'raw' - values can be filtered or debounced before passing them to the upper layer. This attribute is only reasonable for input signals. It influences the

All ECU signals handled by I/O Hardware Abstraction depend on the ECU hardware design. This means that the time to set ECU Output signals and the time to get ECU Input signals could be different from one to other ECU signal. So to guarantee a template behavior for all kind of ECU signals (Input / Output) a common Age Attribute

**[SWS\_IoHwAb\_00021]** dAll ECU signals shall have an Age Attribute. The Age Attribute has two specific names according to the direction of ECU signal (Input / Output). Anyway, it always contains a maximum time value. Following descriptions explain the

• ECU Input signals: the specific functionality of this attribute is to limit the signals lifetime. The value defines the maximum allowed age for data of this signal. If the

23 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

to an implementation-specific class.

<span id="page-22-1"></span>**7.3.1 Background & Rationale**

urable characteristics of ECU signals.

<span id="page-22-4"></span>**7.3.2.2 Age Attribute**

<span id="page-22-3"></span>**7.3.2.1 Filtering/Debouncing Attribute**

<span id="page-22-2"></span>**7.3.2 Requirements about ECU signal attributes**

implementation of acquisition and access to the signal values.c

is defined and it shall be configured for each ECU signal.

meaning of this Attribute for each kind of ECU signals.

<span id="page-22-0"></span>**7.3 Attributes**

expects.

lifetime is 0, the signal has to be retrieved from the physical register, immediately.

• ECU Output signals: the specific functionality of this attribute is to limit the signal output to a maximum delay. The value defines the maximum allowed time until this signal is actually set. If delay is 0, then the signal has to be set to the physical register, immediately. If the delay is greater than 0, the signal can be set until the

<span id="page-23-0"></span>**7.4 I/O Hardware Abstraction and Software Component Template**

This approach allows defining the standardization deepness. As explained previously, the implementation is integration code. Therefore, this chapter only summarizes how to define the I/O Hardware Abstraction as a Software Component (SWC), and gives a short overview of the internal behavior. The internal behavior description mainly covers

dThe I/O Hardware Abstraction shall be based upon the Software Component Template

In the same manner as in any other Software Component, the I/O Hardware Abstrac-

Indeed, the I/O Hardware Abstraction is a classical Component Prototype, that can be atomic or composed and that provides and requires interfaces. Moreover, I/O Hardware Abstraction may only interact by means of their PortPrototypes with other Software Components above the RTE. Hidden dependencies that are not expressed by

24 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

tion might be sub-structured, depending on the complexity of an ECU.

<span id="page-23-2"></span>**7.4.2 Requirements about the usage of Software Component template**

Note about this chapter: This chapter refers to document [\[8\]](#page-10-9).

Changes inside this document may influence the content of this chapter.

If the lifetime is greater than 0, the signal is valid for the specified time.

configured time has elapsed.

<span id="page-23-1"></span>**7.4.1 Background & Rationale**

BSW scheduling mechanisms.

*Upstream requirements:* [SRS\\_BSW\\_00423](#page-18-7)

means of PortPrototypes are not allowed.

<span id="page-23-3"></span>**[SWS\_IoHwAb\_00001]**

as specified in document [\[8\]](#page-10-9).c

c

However, the I/O Hardware Abstraction interfaces on one side the MCAL drivers via Standardized Interfaces and on the other side the RTE. Hence, I/O Hardware Abstrac-

**[SWS\_IoHwAb\_00025]** dThe I/O Hardware Abstraction shall be implemented as one

An instantiation of EcuAbstractionSwComponentType provides a set of ports. During RTE Generation, only those that are connected with Software Components are taken

This chapter gives an overview of the virtual ports concept and runnable entities applied to the I/O Hardware Abstraction needs. The following chapters of this document

This is an overview of recommendations for defining Ports of I/O Hardware Abstraction

Further chapters in this document go deeper in usage of ports for I/O Hardware Abstraction. Nevertheless, it is advised to read the Software Component Template docu-

The attributes described in chapter [7.3](#page-22-0) shall be defined by annotating the ports of the I/O Hardware Abstraction components with an IoHwAbstractionServerAnnotation

Software Components have functions to realize their strategies and internal behaviors. These are partly described using runnable entities. The former is contained in runnables and the latter depends of runnables design. Runnable entities are provided by the Atomic Software Component and are (at least indirectly) a subject for scheduling

An implementation of an atomic Software Component has to provide an entry-point to code for each Runnable in its "InternalBehavior". For more information, please refer to

The runnable entities are the smallest code-fragments, which can be activated independently. They are provided by the Atomic Software Component and are activated by the RTE. Runnables are for instance set up to respond to data exchange or operation

25 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

See [\[8\]](#page-10-9) for further information about the EcuAbstractionSwComponentType.

tion shall respect the virtual ports concept.

describe the points set out here in more detail.

using the Software Component template.

by the underlying operating system.

the specification [\[8\]](#page-10-9).

invocation on a server.

<span id="page-24-0"></span>**7.4.2.1 Ports concept and I/O Hardware Abstraction**

ment [\[8\]](#page-10-9) to be aware of all terms and all concepts used.

<span id="page-24-1"></span>**7.4.2.2 Software Component and Runnable concept**

into account.

(see [\[8\]](#page-10-9)).

or more instances of the EcuAbstractionSwComponentType.c

The runnable entities have three possible states: Suspended, Enabled and Running. During run-time, each runnable of an atomic Software Component is (by being a mem-

For a sight of available choices and attributes to define each runnables of the Atomic

The I/O Hardware Abstraction may consist of several BSW modules (e.g. onboard

Each of these BSW modules can provide BSW runnable entities (also called BswMod-

To make a parallel, a BswModuleEntity is the equivalent of SWC runnable entities, for which the AUTOSAR glossary [\[1\]](#page-10-2) gives the following definition: "A Runnable Entity is a part of an Atomic Software-Component (definition) which can be executed and scheduled independently from the other Runnable Entities of this Atomic Software-

This means that the I/O Hardware Abstraction can use Runnable Scheduling and BSW Scheduling simultaneously. The Runnable Scheduling handles the Runnable Entities and is mandatory. Unlike the Runnable Scheduling, the BSW Scheduling is optional

In case of SWC runnable entities, these are called in AUTOSAR OS Tasks bodies. Runnables are given in the SWC description. Activation of SWC runnables strongly

In the same way than SWCs are most often activated by RTEEvents, the schedulables BswModuleEntities can be activated by BswEvents. There is also a kind of BswModuleEntity which can be activated in interrupt context. This leads to two sub-classes:

The I/O Hardware Abstraction, described from the interfaces point of view, implements the counterpart of the PortInterfaces defined by the SW-C, i.e. it provides Runnable Entities that implement the Provide Ports (Server port, Sender/Receiver port) required

26 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-25-2"></span>**7.5.2 Requirements about I/O Hardware Abstraction Scheduling concept**

and the interfacing with the BSW Scheduler has to be done manually.

ber of an OS task) in one of these states.

<span id="page-25-1"></span>**7.5.1 Background & Rationale**

uleEntity in the RTE Specification (see [\[3\]](#page-10-4)).

BswSchedulableEntity and BswInterruptEntity.

<span id="page-25-3"></span>**7.5.2.1 Operations for interfaces provided by Ports**

device driver).

Component".

by the SW-C.

depends on RTE events.

Software Component, please refer to specification [\[8\]](#page-10-9).

<span id="page-25-0"></span>**7.5 Scheduling concept for I/O Hardware Abstraction**

**[SWS\_IoHwAb\_00068]** dThe implementation behind the service of the I/O Hardware Abstraction's Provide Ports is ECU specific and the mapping to the corresponding

**[SWS\_IoHwAb\_00069]** dFor an ECU Signal associated with a PortInterface configured as an input signal, the I/O Hardware Abstraction shall provide a GET operation,

**[SWS\_IoHwAb\_00070]** dFor an ECU Signal associated with a PortInterface configured as an output signal, the I/O Hardware Abstraction shall provide an SET operation,

dThe I/O Hardware Abstraction shall define BswInterruptEntities (a sub-class class of BswModuleEntity by opposition to BswSchedulableEntity) to fulfill notification and/or callback mechanisms to exchange data with other modules below the RTE within an

The I/O Hardware Abstraction may contain one or several callback functions. The available callback functions need to be hooked up to the notification interfaces of the MCAL drivers. Therefore, they have to respect the prototype definition of the MCAL

dThe implementation has to take into consideration, that the callback functions will be

27 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

"PortInterface" shall be documented in the Software Component description.c

**7.5.2.1.1 Get operation**

**7.5.2.1.2 Set operation**

<span id="page-26-2"></span>**[SWS\_IoHwAb\_00032]**

interrupt context.c

<span id="page-26-1"></span>**[SWS\_IoHwAb\_00033]**

executed in interrupt context.c

and the operation short name can be freely choose.c

and the operation shortname can be freely choose.c

drivers (no passing parameter, no return parameter).

*Upstream requirements:* [SRS\\_BSW\\_00333,](#page-18-9) [SRS\\_SPAL\\_12056](#page-18-8)

<span id="page-26-0"></span>**7.5.2.2 Notification and/or Callback**

*Upstream requirements:* [SRS\\_SPAL\\_12056](#page-18-8)

Callback functions can additionally provide the capability to trigger Software Components outside of the I/O Hardware Abstraction. These notifications need to be handled

dThe number of available callback functions and the order of execution will be implementation dependent and must be documented in the I/O Hardware Abstraction

dThe function prototype for the callback function functions of the I/O Hardware Abstraction which are routed via RTE shall be implemented according to the following

The callback functions have to be to be compatible to Rte\_Call\_<p>\_<o> API of the RTE to enable a type safe configuration and implementation of AUTOSAR Services

dThe I/O Hardware Abstraction may contain one or several job processing functions that are BswSchedulableEntities (a sub-class of BswModuleEntity by opposition to BswInterruptEntity, e.g. one for each device driver). They shall be activated according

They will be time-triggered by the BSW Scheduler. They could be synchronized to the

The number of BswSchedulableEntities and their order of execution will be implementation dependent and must be documented in the I/O Hardware Abstraction description.c

28 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

through the RTE (sender port).

*Upstream requirements:* [SRS\\_SPAL\\_12056](#page-18-8)

*Upstream requirements:* [SRS\\_BSW\\_00440](#page-18-10)

rule: StdReturnType Rte\_Call\_<p>\_<o>(<parameters>)c

<span id="page-27-0"></span>**7.5.2.3 Main function / job processing function**

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-18-11)

execution of the other runnable entities.

<span id="page-27-3"></span>**[SWS\_IoHwAb\_00034]**

<span id="page-27-1"></span>**[SWS\_IoHwAb\_00143]**

and IO Hardware Abstraction.

<span id="page-27-2"></span>**[SWS\_IoHwAb\_00035]**

to their use.

BSWMD.c

<span id="page-28-0"></span>**7.5.2.4 Initialization, De-initialization and/or Callout**

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-18-3) [SRS\\_BSW\\_00101](#page-18-4)

used by the I/O Hardware Abstraction driver to an initial state.

<span id="page-28-1"></span>**7.5.2.5 I/O Hardware Abstraction scheduling examples**

The I/O Hardware Abstraction shall provide two P-ports.

• ADC\_EnableNotification

• ADC\_StartGroupConversion

**7.5.2.5.1 Interface provided by ADC and I/O Hardware Abstraction**

The Software Component interface in this example is af\_pressure.

ADC driver (Call of Adc\_Init() with the Adc\_ConfigType structure).

Use Case: The software component needs the af\_pressure value.

1. RTE triggers the OP\_GET operation of the dedicated P-Port.

The following example shows a scheduling example for an ADC conversion.

called to perform the service / exchange the data.

dThe I/O Hardware Abstraction shall define BswModuleEntries to exchange data with other software below the RTE outside interrupt context, for example in case of BSW

These BswModuleEntries are linked to a dedicated BswModuleEntity, which will be

The I/O Hardware Abstraction may contain one or several initialization and deinitialization functions (e.g. one for each device driver). Similar to the MCAL drivers the initialization functions shall contain a parameter to be able to pass different configurations to the device drivers. This function shall initialize all local and global variables

**[SWS\_IoHwAb\_00037]** dThe initialization/de-initialization functions shall be used/han-

The number of available functions and the order of execution are implementationdependent and must be documented in the I/O Hardware Abstraction description.c

The ECU state manager is able to trigger a BswModuleEntry for initialization of the

2. R1 is a runnable entity and it allows to call the appropriated ADC driver services

29 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

dled by the ECU State Manager, exclusively. For more information, refer to [\[9\]](#page-10-10).

<span id="page-28-2"></span>**[SWS\_IoHwAb\_00036]**

initialization/de-initialization.c

3. At the end of conversion, the ADC triggers the BswModuleEntry R2, within interrupt context. This is possible since the notification is allowed for this interface.

The ADC\_NotificationGroup() function is specified in the ADC driver.

4. The notification is then "sent" to the Software Component via an RTEevent.

**Figure 7.3: Example of IoHwAb runnables**

**7.5.2.5.2 Synchronous scheduling with Runnable Entities and BswSchedula-**

The following example shows a scheduling example for setting a Lamp linked to a

30 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

The sequence diagram of this example is in chapter [9.](#page-55-0)

**bleEntities**

SMART power.

The SMART power is connected to the microcontroller by SPI bus. Hence, the dedi-

The FrontLeftLamp value to be set by the RTE is in an I/O Hardware Abstraction buffer.

An output line to another SMART power is set synchronously to trigger an ADC con-

At the end of conversion, the converted result is available and the notification is set to the Analog input manager to store the value inside a buffer, available for diagnosis

**Figure 7.4: Example of IoHwAb runnable - cyclic setting of output and diagnosis**

31 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

In this example, the periodical treatment is realized by a BswSchedulableEntity.

cated piece of code uses the SPI Handler/Driver.

purpose.

version of the same electrical signal by the ADC driver.

Up to the implementer 0x01

<span id="page-31-0"></span>**7.6 Error Classification**

Up to the implementer to define error he wants to

**[SWS\_IoHwAb\_91001] Definiton of development errors in module IoHwAb** d

*Type of error Related error code Error value*

<span id="page-31-1"></span>**7.6.1 Development Errors**

<span id="page-31-2"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-31-3"></span>**7.6.3 Production Errors**

There are no production errors.

<span id="page-31-4"></span>**7.6.4 Extended Production Errors**

Short Description: Up to the implementer Long Description: Up to the implementer

Secondary Parameters: Up to the implementer Time Required: Up to the implementer Monitor Frequency Up to the implementer

<span id="page-31-5"></span>**7.7 Other requirements**

Error Name: Up to the implementer to define error he wants to report

Detection Criteria: Fail Up to the implementer

IOHWAB\_E\_<DESCRIPTIVE\_NAME>[\_<INSTANCE>]

Pass Up to the implementer

For details refer to the chapter 5.1.8 "Version Check" in CP\_SWS\_BSWGeneral [\[4\]](#page-10-5).

32 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

report

c

<span id="page-32-0"></span>**7.8 I/O Hardware Abstraction layer description**

The I/O Hardware Abstraction layer has some analogies with a Software Component, especially regarding port definition for communication through the RTE. The main difference is that the I/O Hardware Abstraction is below the RTE (in the ECU Abstraction Layer). The I/O Hardware Abstraction is a kind of interface between Basic Software

For the I/O Hardware Abstraction, but also for Services, the current methodology requires filling out two different templates. For example, in order to integrate an NVRAM Manager on an AUTOSAR ECU one would use the BSWMD to document its needs for the BSW Scheduler, OS Resources and so on. In addition, one would use the SWC to

The I/O Hardware Abstraction is a part of BSW. It could be considered as a group of modules. Although IOHWAB is integration code, each module of IOHWAB could fit to the BSWDT. Today, it is known that this point is not sufficiently documented in the

However, it is agreed that ECU signal will be mapped to a VFB Port (See chapter [7.2](#page-20-0) and chapter [7.4\)](#page-23-0). Moreover, to describe the interfaces between an I/O Hardware Abstraction implementation and applicative Software Components implementa-

The intention of this chapter is to summarize all recommendations to define Ports, Interfaces and all other Software Component like elements during configuration process.

**[SWS\_IoHwAb\_00075]** dThe I/O Hardware Abstraction specification defines only recommendations for the Port usage. The instantiation of the Ports shall be done during

The I/O Hardware Abstraction proposes to create one Port for each ECU signal identified, exception made for ECU Diagnosis signals that are connected to ECU Output

**Example**: The ECU has 10 Analog input pins, 15 PWM output pins, 15 Digital output pins. The I/O Hardware Abstraction defines at least one Port for each ECU signal. In

33 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

signals. A relationship between this ECU signal and the Port shall be created.

tions (above RTE), one shall use the Software Component Template.

the configuration process and is specific to the ECU electronic design.c

<span id="page-32-3"></span>**7.8.2.1 I/O Hardware Abstraction Ports definition**

this simple example, Ports are instantiated 40 times.

<span id="page-32-1"></span>**7.8.1 Background & Rationale**

modules and Application Software.

describe the ports towards the RTE.

current specification.

<span id="page-32-2"></span>**7.8.2 Requirements**

<span id="page-33-0"></span>**7.9 Examples**

<span id="page-33-1"></span>**7.9.1 EXAMPLE 1: Use case of on-board hardware**

**Figure 7.5: Use case of on-board hardware**

34 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

This example is derived from a power supplier ECU.

detects overcurrent.

IC

the multiplexer

I/O Hardware Abstraction

driver of the external ASIC) A cyclic task performs a reading of input via DIO service call.

makes decision to switch off the Power IC if an overcurrent is detected (in the

PWM driver: 1 line to the power IC

Power IC: Controls the power supply of

The ECU has a high number of Digital Inputs (DI). One main group is the "**slow DI's**" for mechanical switches. The second main group is the "**fast DI's**" for the diagnosis of the Power IC (this DI indicates that the output current is to high "over current", these DI's are not led out of the ECU). The MCU has not enough PIN's -> the slow DI's are connected to 8 bit multiplexers (**3 address lines and 1 data line for each multiplexer**) the maximum time between the occurrence of an "over current" and the switch of the Power IC is 1 ms. One OEM requirement is that the reaction of a switch must be not later than **100 ms**. One other OEM requirement is that each DI must be debounced by **3 of 5 voting**. However the practice shows that the kind of debouncing is not really important because the mechanical switches and the power IC do not generate

The **solution** today is that all DI (slow and fast) are read **every 0,8 ms (cyclic task)** (The scan rate for the slow DI could be lower but the overhead for an additional task is higher than the runtime savings). The debouncing for the slow DI's is **1 time in every loop** (so the worst cast delay to the debounced value is 3,2 ms). If an overcurrent is detected the pin will read again several times but in the same loop and the power IC will switched off immediately. The application runs **every 10 ms** and reads the debounced

**Application** Runnable reads the data every 10 ms Gets a notification if the power IC

port feature and Client/Server interface signal abstraction gives the debounce time (better than a debounce voting

A cyclic task performs a reading of input via DIO service call

**MCAL driver** DIO driver: address lines, 1 data line DIO driver: 1 feedback line from power

**Table 7.1: Decomposition on the AUTOSAR architecture**

In this example, a diagnostic output signal shall be defined with the diagnosis attribute

35 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

disturbing signals.

DI for the switches and the diagnosis information's.

**I/O Hardware Abstraction** 8 signal mapped on ports, definition of

**ECU hardware** Multiplexer: Mapping of 8 electrical

<span id="page-34-0"></span>**7.9.2 EXAMPLE 2: Use case of failure monitoring**

on the level of the I/O Hardware Abstraction.

rule)

signal

Therefore, an input is used to perform the diagnosis of the output.

**RTE** Handles runnables

*Layer Multiplexed I/O Power IC*

**Figure 7.6: Use case of failure monitoring managed by SPI**

When the I/O Hardware Abstraction asks for positioning one output (Dio\_WriteChannel), a read-out of the channel is done via an ECU pin configured as

Software Component can get the diagnosis value through the port using the diagnosis

36 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

The ICU driver sends a notification to the I/O Hardware Abstraction.

The protection strategy is located in the integration code.

<span id="page-35-0"></span>**7.9.3 EXAMPLE 3: Output power stage**

The ECU hardware has a power stage ASIC.

input.

operation.

Therefore, all ECU pins shall be available as "signals" at the level on the I/O Hardware

**Figure 7.7: Use case of output power stage**

A power stage driver provides the view of all outputs. It calls services of PWM, DIO drivers and SPI handler. The signal abstraction makes all these outputs "visible" from the point of view of Software Component (signals are mapped on Ports). The "Power

37 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Some outputs are controlled via the SPI driver/handler.

Some inputs are directly controlled via the DIO driver.

stage driver" can be configurable.

Some voltages, frequencies are set via the PWM driver.

Abstraction, just below the RTE.

Diagnosis: Every failure can be detected on the level of the power stage. The diagnosis data flow goes through the SPI communication to the Power stage driver. Then, the

<span id="page-37-0"></span>**7.9.4 EXAMPLE 4: Setting sensor and controlling periphery in low power state**

The ECU controls a sensor through its ADC and its DIO Peripherals. Under specific circumstances, the ECU enters an operation mode in which the sensor is shut down

**Figure 7.8: Use case low power mode setting**

38 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

diagnosis is provided to all Software Component via an S/R interface.

and the ADC is set in low power state.

The sequence of actions is as follows:

tion to the IoHwAbs anymore).

"LowPowerMode".

acquisitions.

Mode".

The Application Power Mode Manager issues a Mode Request to BswM to switch to

BswM evaluates the requests and, if the all pre-conditions are met, issues a mode

The sensor SWC stops reading the sensory data (i.e. doesn't request any Get opera-

The IoHwAbs deregisters its notifications from the ADC and eventually stop HW cyclical

The IoHwAbs commands external sensory HW into a low power mode or shut it off.

The IoHwAbs calls its Low Power Mode preparation Callouts and then its Low Power Mode setting Callouts, as defined in the configuration in order to attain the ADC (in this case) power state related to the requested Application Low Power mode "LowPower-

The process can be controlled step by step by introducing more fine granular mode

39 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

switch to the Power Mode Manager and to the Sensor SWC.

requests and reacting on the acknowledgements and/or switches.

<span id="page-39-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

Adc.h Adc\_GroupType Adc.h Adc\_StatusType

Dio.h Dio\_PortType

Gpt.h Gpt\_ChannelType Gpt.h Gpt\_ModeType

Gpt.h Gpt\_ValueType Icu.h Icu\_ActivationType Icu.h Icu\_ChannelType Icu.h Icu\_DutyCycleType Icu.h Icu\_EdgeNumberType Icu.h Icu\_IndexType Icu.h Icu\_InputStateType

Icu.h Icu\_ValueType Ocu.h Ocu\_ChannelType Ocu.h Ocu\_PinStateType Ocu.h Ocu\_ReturnType

Ocu.h Ocu\_ValueType Port.h Port\_PinDirectionType Port.h Port\_PinModeType

Port.h Port\_PinType

Spi.h Spi\_JobType

Pwm.h Pwm\_OutputStateType Spi.h Spi\_AsyncModeType Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_HWUnitType Spi.h Spi\_JobResultType

5

40 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Pwm Pwm.h Pwm\_ChannelType

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type*

**[SWS\_IoHwAb\_91005] Definition of imported datatypes of module IoHwAb** d

Adc.h Adc\_StreamNumSampleType

Adc.h Adc\_ValueGroupType Dio.h Dio\_ChannelGroupType Dio.h Dio\_ChannelType Dio.h Dio\_LevelType Dio.h Dio\_PortLevelType

<span id="page-39-1"></span>**8.1 Imported types**

Adc

Dio

Gpt

Icu

Ocu

Port

Spi

4

Spi.h Spi\_NumberOfDataType Spi.h Spi\_SeqResultType Spi.h Spi\_SequenceType Spi.h Spi\_StatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-40-3"></span>**[SWS\_IoHwAb\_00157] Definition of datatype IoHwAb{Init\_Id}\_ConfigType**

As explained in the previous chapters, no functional API will be specified for the I/O

41 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

c

d

c

*Elements*

<span id="page-40-0"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* IoHwAb.h

<span id="page-40-2"></span>**8.3 Function definitions**

Hardware Abstraction.

<span id="page-40-1"></span>**8.2.1 IoHwAb<Init\_Id>\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-18-12)

*Name* IoHwAb{Init\_Id}\_ConfigType

<span id="page-40-4"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the IoHwAb module.

This is a list of functions provided for upper layer modules.

NOTE FOR I/O HARDWARE ABSTRACTION:

<span id="page-41-1"></span>**8.3.1 IoHwAb\_Init<Init\_Id>**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IoHwAb.h

<span id="page-41-5"></span>**[SWS\_IoHwAb\_00158]**

NULL\_PTR value.

<span id="page-41-2"></span>**[SWS\_IoHwAb\_00059]**

<span id="page-41-3"></span>**[SWS\_IoHwAb\_00060]**

<span id="page-41-4"></span>**[SWS\_IoHwAb\_00061]**

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* IoHwAb\_Init<Init\_Id>

*Syntax* void IoHwAb\_Init<Init\_Id> (

Abstraction.

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-18-12)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-18-4)

part of the I/O Hardware Abstraction.c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-18-4)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-18-4)

Hardware Abstraction, can be separately initialized.c

)

**[SWS\_IoHwAb\_00119] Definition of API function IoHwAb\_Init<Init\_Id>** d

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-41-0"></span>[const IoHwAb{Init\\_Id}\\_ConfigType\\*](#page-40-4) ConfigPtr

*Description* Initializes either all the IO Hardware Abstraction software or is a part of the IO Hardware

dThe Configuration pointer ConfigPtr shall always have a NULL\_PTR value.c

The Configuration pointer ConfigPtr is currently not used and shall therefore be set

dThis kind of function initializes either all the I/O Hardware Abstraction software, or a

dThe multiplicity of I/O devices managed by the I/O Hardware Abstraction software shall be handled via several init functions. Each init function shall be tagged with an <Init\_ID>. Therefore, an external device, having its driver encapsulated inside the I/O

dThis kind of init function shall called by the ECU State Manager. The ECU integrator

42 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

is able to configure the init sequence order called by the ECU State manager.c

<span id="page-42-3"></span>**[SWS\_IoHwAb\_00102]**

*Upstream requirements:* [SRS\\_BSW\\_00441](#page-18-13)

<span id="page-42-0"></span>**8.3.2 IoHwAb\_GetVersionInfo**

*Service ID [hex]* 0x10

*Return value* None

**tion<#groupID>** d

*Service ID [hex]* 0x20

c

*Available via* IoHwAb.h

<span id="page-42-1"></span>**8.4 Callback notifications**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* IoHwAb\_GetVersionInfo

*Syntax* void IoHwAb\_GetVersionInfo (

*Description* Returns the version information of this module.

This is a list of functions provided for lower layer modules.

*Syntax* void IoHwAb\_AdcNotification<#groupID> (

<span id="page-42-2"></span>**8.4.1 IoHwAb\_AdcNotification<#groupID>**

*Service Name* IoHwAb\_AdcNotification<#groupID>

void )

)

dAfter having finished the module initialization, the I/O Hardware Abstraction state shall

be set to IOHWAB\_IDLE, the job result shall be set to IOHWAB\_JOB\_OK.c

**[SWS\_IoHwAb\_00120] Definition of API function IoHwAb\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this

**[SWS\_IoHwAb\_00121] Definition of callback function IoHwAb\_AdcNotifica-**

5

43 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

implementation of IO Hardware Abstraction.

4

*Description* Will be called by the ADC Driver when a group conversion is completed for group <#groupID>.

**[SWS\_IoHwAb\_00104]** dThe function IoHwAb\_AdcNotification<#groupID> is intended to be called by the ADC driver when a group conversion is completed for group

**[SWS\_IoHwAb\_00122] Definition of callback function IoHwAb\_PwmNotifica-**

*Description* Will be called by the PWM Driver when a signal edge occurs on channel <#channel>.

**[SWS\_IoHwAb\_00105]** dThe function IoHwAb\_PwmNotification<#channel> is intended to be called by the PWM driver when a signal edge occurs on channel <#chan-

44 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Adc.h

<span id="page-43-0"></span>**8.4.2 IoHwAb\_Pwm\_Notification<#channel>**

*Service Name* IoHwAb\_PwmNotification<#channel>

void )

*Syntax* void IoHwAb\_PwmNotification<#channel> (

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

c

nel>.c

<#groupID>.c

**tion<#channel>** d

*Service ID [hex]* 0x30

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Pwm.h

<span id="page-44-0"></span>**8.4.3 IoHwAb\_IcuNotification<#channel>**

*Service Name* IoHwAb\_IcuNotification<#channel>

<span id="page-44-1"></span>**8.4.4 IoHwAb\_GptNotification<#channel>**

*Service Name* IoHwAb\_GptNotification<#channel>

void )

*Syntax* void IoHwAb\_GptNotification<#channel> (

void )

*Syntax* void IoHwAb\_IcuNotification<#channel> (

**tion<#channel>** d

*Service ID [hex]* 0x40

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

**tion<#channel>** d

*Service ID [hex]* 0x50

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Gpt.h

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Icu.h

**[SWS\_IoHwAb\_00123] Definition of callback function IoHwAb\_IcuNotifica-**

*Description* Will be called by the ICU driver when a signal edge occurs on channel <#channel>.

**[SWS\_IoHwAb\_00106]** dThe function IoHwAb\_IcuNotification<#channel> is intended to be called by the ICU driver when a signal edge occurs on channel <#channel>.c

**[SWS\_IoHwAb\_00124] Definition of callback function IoHwAb\_GptNotifica-**

*Description* Will be called by the GPT driver when a timer value expires on channel <#channel>.

45 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

**[SWS\_IoHwAb\_00107]** dThe function IoHwAb\_GptNotification<#channel> is intended to be called by the GPT driver when a timer value expires on channel <#channel>.c

**[SWS\_IoHwAb\_00155] Definition of callback function IoHwAb\_OcuNotifica-**

*Description* Will be called by the OCU driver when the current value of the threshold matches the threshold

**[SWS\_IoHwAb\_00156]** dThe function IoHwAb\_OcuNotification<#channel> is intended to be called by the OCU driver when the current value of the counter matches

**[SWS\_IoHwAb\_91002] Definition of API function IoHwAb\_Pwm\_NotifyReadyFor**

5

46 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-45-0"></span>**8.4.5 IoHwAb\_OcuNotification<#channel>**

*Service Name* IoHwAb\_OcuNotification<#channel>

void )

*Syntax* void IoHwAb\_OcuNotification<#channel> (

on the channel<#channel>.

<span id="page-45-1"></span>**8.4.6 IoHwAb\_Pwm\_NotifyReadyForPowerState<#MODE>**

*Syntax* void IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode> (

*Service Name* IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>

void )

**tion<#channel>** d

*Service ID [hex]* 0xa0

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

**PowerState<#Mode>** d

*Service ID [hex]* 0x60

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Ocu.h

the threshold on channel <#channel>.c

4

*Description* The API shall be invoked by the PWM Driver when the requested power state preparation for

This interface provided by CDD or IoHwAbs is needed if the PWM Driver is configured

**[SWS\_IoHwAb\_00154] Definition of callback function IoHwAb\_Adc\_NotifyReady**

*Description* The API shall be invoked by the ADC Driver when the requested power state preparation for

This interface provided by CDD or IoHwAbs is needed if the ADC Driver is configured

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

47 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

mode <#Mode> is completed.

<span id="page-46-0"></span>**8.4.7 IoHwAb\_Adc\_NotifyReadyForPowerState<#MODE>**

*Service Name* IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>

void )

*Syntax* void IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode> (

mode <#Mode> is completed.

to support power state control in asynchronous mode.

to support power state control in asynchronous mode.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

c

*Available via* IoHwAb\_Pwm.h

**ForPowerState<#Mode>** d

*Service ID [hex]* 0x70

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Adc.h

<span id="page-46-1"></span>**8.5 Scheduled functions**

<span id="page-47-0"></span>**8.5.1 <Name of scheduled function>**

*Timing:* <fixed cyclic / variable cyclic / on pre condition>

<span id="page-47-1"></span>**8.6 Functional Diagnostics Interface**

<span id="page-47-2"></span>**8.6.1 IoHwAb\_Dcm\_<EcuSignalName>**

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

*Service Name* IoHwAb\_Dcm\_<EcuSignalName>

)

*Service ID [hex]* 0xB0 *Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Reentrancy* –

*Parameters (in)*

*Syntax* void IoHwAb\_Dcm\_<EcuSignalName> ( uint8 action,

<EcuSignalDataType> signal

**Name>**

d

in case of fixed cyclic timing.>

module to realize 'Functional Diagnostics of Software Components'.

*Service ID [hex]:* <Number of service ID. This ID is used as parameter for the error report API of Default Error Tracer. The ID shall not be equal to an ID within chapter [REF]> *Description:* <Set of local software requirements including ID that define the operation of this API call.>

*Configuration:* <Description of statically configurable attributes that affect this API call. For instance cycle time(s)

This chapter describes the interface the I/O Hardware Abstraction provides to the DCM

'Functional Diagnostics of Software Components' means, that by the provided interface, the DCM module is able to control and read each implemented ECU signal.

<span id="page-47-3"></span>**[SWS\_IoHwAb\_00135] Definition of API function IoHwAb\_Dcm\_<EcuSignal**

action IOHWAB\_RETURNCONTROLTOECU: Unlock the signal

value given by the DCM module

signal Value to adjust the signal to (only used for 'short term

adjustment').

5

48 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

IOHWAB\_RESETTODEFAULT: Lock the signal and set it to a configured default value IOHWAB\_FREEZECURRENTSTATE:

SHORTTERMADJUSTMENT: Lock the signal and adjust it to a

Lock the signal to the current value IOHWAB\_

*Pre condition:* <List of assumptions about the environment in which the API call must operate.>

*Service name:* <Name of API call>

4

dThis function allows controlling the associated ECU Signal, i.e. the ECU Signal can

Locking a signal means, that the certain signal is software-locked towards the SW-C, i.e. the SW-C's requests have no effect on the hardware in the locked state. In case C/S-communication is used for input signals, it might be necessary to have an

<span id="page-48-3"></span>**[SWS\_IoHwAb\_00139] Definition of API function IoHwAb\_Dcm\_Read<EcuSignal**

*Parameters (out)* signal Pointer to the variable where the current signal value shall be stored

5

49 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Signalname> is the symbolic name of an ECU Signal). The ECU signal can be locked and unlocked by this function. Locking 'freezes' the ECU signal to the current value, the configured

*Description* This function provides control access to a certain ECU Signal to the DCM module (<Ecu

default value or a value given by the parameter 'signal'.

*Return value* None

<span id="page-48-1"></span>**[SWS\_IoHwAb\_00136]**

<span id="page-48-2"></span>**[SWS\_IoHwAb\_00138]**

c

**Name>**

d

*Available via* IoHwAb\_Dcm.h

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

<span id="page-48-0"></span>**8.6.2 IoHwAb\_Dcm\_Read<EcuSignalName>**

*Service Name* IoHwAb\_Dcm\_Read<EcuSignalName>

*Syntax* void IoHwAb\_Dcm\_Read<EcuSignalName> (

<EcuSignalDataType>\* signal

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

)

*Service ID [hex]* 0xC0 *Sync/Async* Synchronous

*Return value* None

*Reentrancy* – *Parameters (in)* None *Parameters (inout)* None

be locked, unlocked, and adjusted to a certain value.c

dThis function shall be pre compile time configurable On/Off.c

IoHwAb-internal buffer, whose value can be adjusted by the DCM.

4

dThis function provides read access to a certain ECU Signal to the DCM module. The read access is independent from the ECU Signal's current state (locked/unlocked) and

**[SWS\_IoHwAb\_00146] Definition of API function IoHwAb\_PreparePower**

*Description* The API shall be invoked by the IoHwAbs in order to prepare the transition to a given power

mode, decoupling application power definition from HW power states.

**[SWS\_IoHwAb\_00149]** dThis API is a configurable callout and shall be defined per

50 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

state. The aim of this API is to incapsulate all actions to prepare the HW for a predefined power

shall always read the current physical value from the hardware.c

dThis function shall be pre compile time configurable On/Off.c

*Description* This function provides read access to a certain ECU Signal to the DCM module (<Ecu Signalname> is the symbolic name of an ECU Signal).

*Available via* IoHwAb\_Dcm.h

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

*Upstream requirements:* [SRS\\_IoHwAb\\_00002](#page-18-14)

<span id="page-49-1"></span>**8.7.1 IoHwAb\_PreparePowerState<#MODE>**

*Service Name* IoHwAb\_PreparePowerState<#Mode>

void )

configuration once per Power Mode to be managed.c

*Syntax* void IoHwAb\_PreparePowerState<#Mode> (

<span id="page-49-0"></span>**8.7 Power State Functions**

<span id="page-49-2"></span>**[SWS\_IoHwAb\_00140]**

<span id="page-49-3"></span>**[SWS\_IoHwAb\_00142]**

**State<#Mode>** d

*Service ID [hex]* 0x80

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IoHwAb.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

**[SWS\_IoHwAb\_00150]** dThis callout shall be executed in the context of the IoHwAbs

Many peripheral power state transition requests can be connected to a given Power Mode transition to be implemented by this callout, along with any other action needed to bring the peripherals in the desired power state (cross dependencies between pe-

**[SWS\_IoHwAb\_00147] Definition of API function IoHwAb\_EnterPower**

*Description* The API shall be invoked by the IoHwAbs in order to effectively enter a power state which was

mode, decoupling application power definition from HW power states.

**[SWS\_IoHwAb\_00151]** dThis API is a configurable callout and shall be defined per

**[SWS\_IoHwAb\_00152]** dThis callout shall be executed in the context of the IoHwAbs

**[SWS\_IoHwAb\_00153]** dThis API executes all power state transition prepared by the

51 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

preceding call to the correposonding IoHwAb\_PreparePowerState<#Mode>.c

prepared by the API IoHwAb\_PreparePowerState<#Mode>() . The aim of this API is to incapsulate all actions to set the HW in a power state corresponding to a predefined power

SWC, meaning that it has full access to the MCAL.c

ripherals can be solved in this context).

**State<#Mode>** d

*Service ID [hex]* 0x90

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* IoHwAb.h

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-50-0"></span>**8.7.2 IoHwAb\_ EnterPowerState <#MODE>**

*Service Name* IoHwAb\_EnterPowerState<#Mode>

*Syntax* void IoHwAb\_EnterPowerState<#Mode> ( void )

configuration once per Power Mode to be managed.c

SWC, meaning that it has full access to the MCAL.c

<span id="page-51-0"></span>**8.8 Expected interfaces**

<span id="page-51-1"></span>**8.8.1 Mandatory Interfaces**

that are defined by the SWC.

I/O Hardware Abstraction.

• Driver ADC document [\[10\]](#page-10-11)

• Driver DIO document [\[11\]](#page-10-12)

• Driver ICU document [\[12\]](#page-10-13)

• Driver PWM document [\[13\]](#page-10-14)

• Driver PORT document [\[14\]](#page-10-15)

• Driver GPT document [\[15\]](#page-10-16)

• Driver SPI document [\[16\]](#page-10-17)

• Driver OCU document [\[17\]](#page-10-18)

**HwAb** d

In this chapter, all interfaces required from other modules are listed.

Example of an I/O Hardware Abstraction using all MCAL drivers APIs :

<module\_name>\_GetVersionInfo functions are also not listed here.

This table has been built according to following documents

*API Function Header File Description*

There are no mandatory interfaces for I/O Hardware Abstraction. Which interfaces the I/O Hardware Abstraction uses depends on the expected functionality of the channels

Note that <module\_name>\_Init and <module\_name>\_DeInit functions are not listed below. The initialization sequence is called by the ECU state manager, and not by the

**[SWS\_IoHwAb\_91003] Definition of mandatory interfaces required by module Io**

Adc\_GetGroupStatus Adc.h Returns the conversion status of the requested ADC

Adc\_GetStreamLastPointer Adc.h Returns the number of valid samples per channel,

5

52 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Channel group.

account).

stored in the result buffer. Reads a pointer, pointing to a position in the group result buffer. With the pointer position, the results of all group channels of the last completed conversion round can be accessed. With the pointer and the return value, all valid group conversion results can be accessed (the user has to take the layout of the result buffer into

completed conversion round of the requested group and stores the channel values starting at the Data BufferPtr address. The group channel values are stored in ascending channel number order ( in contrast to the storage layout of the result buffer if

buffer start address where the conversion results will be stored. The application has to ensure that the application buffer, where DataBufferPtr points to, can hold all the conversion results of the specified group. The initialization with Adc\_SetupResultBuffer is required after reset, before a group conversion

source for a wakeup event and calls the ECU state manager service EcuM\_SetWakeupEvent in case of

a valid GPT channel wakeup event.

streaming access is configured).

requested ADC Channel group.

can be started.

to a specified level.

in sleep mode).

in sleep mode).

given channel.

given channel.

channel.

single ICU channel.

the given ICU channel.

period time for the given ICU Channel.

reached.

group.

port.

4

Adc\_ReadGroup Adc.h Reads the group conversion result of the last

Adc\_SetupResultBuffer Adc.h Initializes ADC driver with the group specific result

Adc\_StartGroupConversion Adc.h Starts the conversion of all channels of the

Adc\_StopGroupConversion Adc.h Stops the conversion of the requested ADC Channel

Dio\_WriteChannelGroup Dio.h Service to set a subset of the adjoining bits of a port

Gpt\_CheckWakeup Gpt.h Checks if a wakeup capable GPT channel is the

Gpt\_DisableWakeup Gpt.h Disables the wakeup interrupt of a channel (relevant

Gpt\_EnableWakeup Gpt.h Enables the wakeup interrupt of a channel (relevant

Gpt\_GetTimeRemaining Gpt.h Returns the time remaining until the target time is

Icu\_DisableEdgeCount Icu.h This function disables the counting of edges of the

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_DisableWakeup Icu.h This function disables the wakeup capability of a

Icu\_EnableEdgeCount Icu.h This function enables the counting of edges of the

Icu\_EnableNotification Icu.h This function enables the notification on the given

Icu\_EnableWakeup Icu.h This function (re-)enables the wakeup capability of

Icu\_GetDutyCycleValues Icu.h This function reads the coherent active time and

Icu\_GetEdgeNumbers Icu.h This function reads the number of counted edges. Icu\_GetInputState Icu.h This function returns the status of the ICU input. 5

53 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel. Dio\_ReadChannelGroup Dio.h This Service reads a subset of the adjoining bits of a

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

Dio\_WritePort Dio.h Service to set a value of the port.

Gpt\_GetTimeElapsed Gpt.h Returns the time already elapsed.

Gpt\_SetMode Gpt.h Sets the operation mode of the GPT.

*API Function Header File Description*

the given channel.

channel.

to zero.

channel.

the edges.

the given channel.

the given channel.

OCU channel.

OCU channel.

signal.

transmission.

the specified Job.

module status.

parameter.

the specified Sequence.

using an absolute input data.

associated to an OCU channel.

relative to the current value of the counter.

Hardware microcontroller peripheral.

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

for SPI busses handled asynchronously.

4

Icu\_GetTimeElapsed Icu.h This function reads the elapsed Signal Low Time for

Icu\_GetTimestampIndex Icu.h This function reads the timestamp index of the given

Icu\_ResetEdgeCount Icu.h This function resets the value of the counted edges

Icu\_SetActivationCondition Icu.h This function sets the activation-edge for the given

Icu\_StartSignalMeasurement Icu.h This function starts the measurement of signals. Icu\_StartTimestamp Icu.h This function starts the capturing of timer values on

Icu\_StopSignalMeasurement Icu.h This function stops the measurement of signals of

Icu\_StopTimestamp Icu.h This function stops the timestamp measurement of

Ocu\_DisableNotification Ocu.h This service is used to disable notifications from an

Ocu\_EnableNotification Ocu.h This service is used to enable notifications from an

Ocu\_GetCounter Ocu.h Service to read the current value of the counter. Ocu\_SetAbsoluteThreshold Ocu.h Service to set the value of the channel threshold

Ocu\_SetPinState Ocu.h Service to set immediately the level of the pin

Ocu\_StartChannel Ocu.h Service to start an OCU channel. Ocu\_StopChannel Ocu.h Service to stop an OCU channel.

Port\_RefreshPortDirection Port.h Refreshes port direction. Port\_SetPinDirection Port.h Sets the port pin direction Port\_SetPinMode Port.h Sets the port pin mode.

Spi\_MainFunction\_Handling SchM\_Spi.h –

Ocu\_SetRelativeThreshold Ocu.h Service to set the value of the channel threshold

Pwm\_GetOutputState Pwm.h Service to read the internal state of the PWM output

Spi\_Cancel Spi.h Service cancels the specified on-going sequence

Spi\_GetHWUnitStatus Spi.h This service returns the status of the specified SPI

Spi\_GetJobResult Spi.h This service returns the last transmission result of

Spi\_GetSequenceResult Spi.h This service returns the last transmission result of

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetAsyncMode Spi.h Service to set the asynchronous mechanism mode

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

5

54 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Spi\_AsyncTransmit Spi.h Service to transmit data on the SPI bus.

*API Function Header File Description*

Handler/Driver Channel specified by parameter.

4

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

This chapter defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_IoHwAb\_91004] Definition of optional interfaces requested by module Io**

55 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Det\_ReportError Det.h Service to report development errors.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

*API Function Header File Description*

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

c

**HwAb** d

c

None

<span id="page-54-0"></span>**8.8.2 Optional Interfaces**

of the I/O Hardware Abstraction.

<span id="page-54-1"></span>**8.8.3 Job End Notification**

«module» Adc

-

 

 

 

start conversion()

Interrupt()

«Peripheral» ADC Conversion Unit

<span id="page-55-1"></span>**9.1 ECU-signal provided by the I/O Hardware Abstraction (exam-**

In this example, the Sensor / Actuator Component is the client, the I/O Hardware Ab-

The Sensor/Actuator Component asks for a new value of the af\_pressure AUTOSAR

After Adc conversion is finished, a notification coming from MCAL driver is converted into a RTE event for the Sensor / Actuator Component. Then, it can perform a syn-

Adc\_Init(const Adc\_ConfigType\*)

Adc\_Init()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_StartGroupConversion()

Adc\_OnDemandReadChannel()

Adc\_ValueType

**Figure 9.1: Sequence diagram - ADC conversion**

56 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

IoHwAb\_Adc\_Notification\_Group1()

Adc\_OnDemandReadChannel(Adc\_ChannelType):

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Adc\_GroupType)

This sequence diagram explains the example of chapter [7.5.2.5.](#page-28-1)

signal that is an ECU signal on the level of the I/O Hardware Abstraction.

«module» IoHwAb

chronous read of the value present in the af\_pressure signal buffer.

IoHwAb\_Init<Init\_Id>(const IoHwAb<Init\_Id>\_ConfigType\*)

IoHwAb\_Init<Init\_Id>()

«module» EcuM

SetRTEEvent()

IoHwAb\_ReadVoltage(af\_pressue, &buffer))

IoHwAb\_ReadVoltage()

IoHwAb\_GetVoltage()

IoHwAb\_GetVoltage(af\_pressure)

<span id="page-55-0"></span>**9 Sequence diagrams**

**ple)**

straction is the server.

«SensorActuatorHW» Sensor / Actuator Component

**Notes**: APIs IoHwAb\_GetVoltage(af\_pressure) and IoHwAbReadVoltage(af\_pressure,

The diagram in this example is intended to show the runnables and is not intended to

57 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

&buffer) are not specified interfaces, and are given only for the example.

show the server port to runnable mapping.

«module» Adc

> - --

 &- -

 ' ##-

Pwm\_PreparePowerState(PwrSts\_3)

Pwm\_GetCurrentPowerState()

IoHwAb\_PreparePowerState\_LowPowerModeA()

)\*+ 

IoHwAb\_Pwm\_NotifyReadyForPowerStateLowPowerModeA()

IoHwAb\_Adc\_NotifyReadyForPowerStateLowPowerModeA()

# ' )\*!

"

Adc\_GetCurrentPowerState()

Adc\_PreparePowerState(PwrSts\_1)

Pwm\_SetPowerState()

<span id="page-57-1"></span>**Figure 9.2: Asynchronous power state setting**

The sequence diagram in figure [9.2](#page-57-1) refers to a power state transition, where the peripherals are configured for asynchronous power state transitions. After having received

58 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Adc\_SetPowerState()

IoHwAb\_PollForResults()

IoHwAb\_EnterPowerStateLP1()

 ' - --

IoHwAb\_PollForResults()

- " 

- - ( -- -- !

##\$%#-

-

 
!

 

 

 ' -

' -

 )## ## -

-- -

 - - 

 # '

 --

 -

 

 ! 

 

-- --

 --

> -- -

 -

<span id="page-57-0"></span>**9.2 Setting ADC and PWM in a low consumption power state as a**

«module» IoHwAb

OnEntryRunnable\_LowPowerModeA()

**ple)**

«module» BswM

RTE/SchMSwitch(char)

UpdateModePorts()

RTE/SchMSwitch(LowPowerModeA\_Transition\_End)

PeriodicTask()

PeriodicTask()

«module» Rte

**result of a request for an application low power mode (exam-**

AUTOSAR CP R24-11

«module» Pwm

«module» Adc

IoHwAb\_PreparePowerState\_LowPowerModeA()

Pwm\_GetCurrentPowerState()

- - - - 

- --

IoHwAbs\_EnterPowerStateLowPowerModeA()

Adc\_SetPowerState()

**Figure 9.3: Synchronous power state setting**

59 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

Adc\_PreparePowerState(PwrSts\_1)

Adc\_GetCurrentPowerState()

-

Pwm\_PreparePowerState(PwrSrs\_3)

Pwm\_SetPowerState()

 - --


 -

-

-

-

a request to prepare a power state, the peripheral's driver issues a notification to the caller (in this case IoHwAbs) to inform it of being ready to transition to the new power

In the following sequence diagram a synchronous transition is shown (the peripheral is

«module» IoHwAb

immediately ready to transition, as soon as the preparation APIs return):

OnEntryRunnable\_LowPowerModeA()

«module» Rte

RTE/SchMSwitch()

UpdateModePorts()

RTE/SchMSwitch(LowPowerModeA\_Transition\_End)

state.

«module» BswM

AUTOSAR CP R24-11

«module» Pwm

<span id="page-59-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-10-5).

vendor specific parameters.

<span id="page-59-1"></span>**10.1 Published Information**

The I/O Hardware Abstraction has no standardized configuration parameters and is therefore not part of the AUTOSAR ECU-C Parameter Definition. All parameters are

60 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

<span id="page-60-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00300, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_-

61 of 61 Document ID 47: AUTOSAR\_CP\_SWS\_IOHardwareAbstraction

00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_- 00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00424, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00439, SRS\_BSW\_- 00005, SRS\_BSW\_00007, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_- 00168, SRS\_BSW\_00170, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_- SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_- 12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169, SRS\_SPAL\_12263, SRS\_- SPAL\_12264, SRS\_SPAL\_12265, SRS\_SPAL\_12267, SRS\_SPAL\_- 12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_00157

**[SWS\_IoHwAb\_NA\_00999]**