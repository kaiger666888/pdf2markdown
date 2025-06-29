minor corrections / clarifications /

Updated IoHwAb\_Init function

Adapted the requirement format.

Removed chapter(s) on change

Modified GET and SET operations

Define a notification function for

Update Version Check requirement

recommended by the Task Force

Extended Production Errors

"Production Errors"

OCU driver

editorial changes; For details please refer to the ChangeDocumentation

1 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of I/O Hardware

Abstraction

prototype

Editorial changes

Editorial changes

documentation

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 047 **Document Classification** Auxiliary

**Document Status** Final

**Part of Standard Release** 4.3.0

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Names of callback notification APIs

 Exported files <ModuleName>.h of underlying modules are used,

instead of <ModuleName>\_Types.h

configuration has been removed

 Functional Diagnostics' interface has been added (DCM controls I/O

Unnecessary classes, attributes and

Auto generation of chapters 8 and

 Update of tables and some chapters of the document to stay compliant

have been corrected.

I/O Hardware Abstraction

from the EcucParamDef

Signals)

extended

template

reworked

chapter

types removed

Legal disclaimer revised

Legal disclaimer revised

10 with the Metamodel

with correlated documents Document meta information

Small layout adaptations made

PDFversion (printing problems)

Restriction for the usage of the SWC

Chapter about IOHWAB Runnable

Chapter about IOHWAB description

Adjustments in the configuration

Various images corrected in

Traceability matrix corrected

File structure updated

concept reworked

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.14 AUTOSAR

2 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Document Change History**

Initial Release

**Date Release Changed by Change Description**

Administration

2006-05-16 2.0 AUTOSAR

3 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained

This specification may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the specification may be utilized or reproduced, in any form or by any means, without

The AUTOSAR specifications have been developed for automotive applications only.

They have neither been developed, nor tested for non-automotive applications.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices,

Any such exemplary items are contained in the specifications for illustration purposes

only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR

conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

in this specification requires a license to such Intellectual Property Rights.

to it shall not be liable for any use of the specification.

same rules as applicable to the AUTOSAR Standard.

permission in writing from the publisher.

**Disclaimer**

**Advice for users**

processes or software).

4 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Table of Contents**

5 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

1 Introduction and functional overview [..................................................................](#page-7-0) 8 2 [Acronyms and abbreviations..............................................................................](#page-8-0) 9 3 Related documentation [....................................................................................](#page-10-0) 11

3.1 [Input documents.........................................................................................](#page-10-1) 11 3.2 Related standards and norms [....................................................................](#page-11-0) 12 3.3 Related specification [..................................................................................](#page-11-1) 12

4 [Constraints and assumptions...........................................................................](#page-12-0) 13

5 [Dependencies to other modules.......................................................................](#page-13-0) 14

6 [Requirements traceability.................................................................................](#page-20-0) 21 7 [Functional specification....................................................................................](#page-25-0) 26

7.1 [Integration code..........................................................................................](#page-25-1) 26 7.1.1 Background & Rationale [.........................................................................](#page-25-2) 26 7.1.2 [Requirements for integration code implementation.................................](#page-25-3) 26 7.2 [ECU Signals Concept.................................................................................](#page-26-0) 27 7.2.1 Background & Rationale [.........................................................................](#page-26-1) 27 7.2.2 [Requirements about ECU signals...........................................................](#page-27-0) 28 7.3 Attributes [....................................................................................................](#page-28-0) 29 7.3.1 Background & Rationale [.........................................................................](#page-28-1) 29 7.3.2 [Requirements about ECU signal attributes](#page-28-2) ............................................. 29 7.4 [I/O Hardware Abstraction and Software Component Template..................](#page-28-3) 29 7.4.1 Background & Rationale [.........................................................................](#page-29-0) 30 7.4.2 [Requirements about the usage of Software Component template..........](#page-29-1) 30 7.5 [Scheduling concept for I/O Hardware Abstraction......................................](#page-30-0) 31 7.5.1 Background & Rationale [.........................................................................](#page-30-1) 31 7.5.2 Requirements about [I/O Hardware Abstraction Scheduling concept](#page-31-0) ...... 32 7.6 Error Classification [.....................................................................................](#page-34-0) 35 7.6.1 Development Errors[.................................................................................](#page-34-1) 35 7.6.2 Runtime Errors [........................................................................................](#page-35-0) 36 7.6.3 Transient Faults[.......................................................................................](#page-35-1) 36 7.6.4 Production Errors [....................................................................................](#page-35-2) 36 7.6.5 Extended Production Errors[.....................................................................](#page-35-3) 36 7.7 [Other requirements.....................................................................................](#page-35-4) 36

5.1 Interface with MCAL drivers [.......................................................................](#page-13-1) 14 5.1.1 [Overview.................................................................................................](#page-13-2) 14 5.1.2 [Summary of interfaces with MCAL drivers](#page-14-0) .............................................. 15 5.2 [Interface with the communication drivers](#page-14-1) ................................................... 15 5.3 Interface with System Services [..................................................................](#page-15-0) 16 5.4 [Interface with DCM.....................................................................................](#page-16-0) 17 5.5 [File structure...............................................................................................](#page-17-0) 18 5.5.1 [Code file structure...................................................................................](#page-17-1) 18 5.5.2 [Header file structure................................................................................](#page-17-2) 18

4.1 Limitations [..................................................................................................](#page-12-1) 13 4.2 Applicability to car domains [........................................................................](#page-12-2) 13

7.8 Error Detection [...........................................................................................](#page-35-5) 36 7.9 Error notification [.........................................................................................](#page-35-6) 36 7.10 [I/O Hardware Abstraction layer description](#page-36-0) ................................................ 37 7.10.1 Background & Rationale [.........................................................................](#page-36-1) 37 7.10.2 Requirements [.........................................................................................](#page-36-2) 37 7.11 [Debugging Concept....................................................................................](#page-37-0) 38 7.11.1 Background & Rationale [.........................................................................](#page-37-1) 38 7.11.2 Requirements [.........................................................................................](#page-37-2) 38 7.12 [Examples....................................................................................................](#page-37-3) 38 7.12.1 [EXAMPLE 1: Use case of on-board hardware........................................](#page-37-4) 38 7.12.2 [EXAMPLE 2: Use case of failure monitoring...........................................](#page-39-0) 40 7.12.3 [EXAMPLE 3: Output power stage...........................................................](#page-40-0) 41 7.12.4 [EXAMPLE 4: Setting sensor and controlling periphery in low power state](#page-42-0)

8 [API specification...............................................................................................](#page-44-0) 45

8.1 [Imported types............................................................................................](#page-44-1) 45 8.2 Type definitions [..........................................................................................](#page-45-0) 46 8.2.1 IoHwAb<Init\_Id>\_ConfigType [.................................................................](#page-45-1) 46 8.3 [Function definitions.....................................................................................](#page-45-2) 46 8.3.1 [IoHwAb\\_Init<Init\\_Id>...............................................................................](#page-45-3) 46 8.3.2 IoHwAb\_GetVersionInfo [.........................................................................](#page-46-0) 47 8.4 [Call-back notifications.................................................................................](#page-46-1) 47 8.4.1 [IoHwAb\\_AdcNotification<#groupID>.......................................................](#page-46-2) 47 8.4.2 [IoHwAb\\_Pwm\\_Notification<#channel>...................................................](#page-47-0) 48 8.4.3 IoHwAb\_IcuNotification<#channel> [........................................................](#page-47-1) 48 8.4.4 [IoHwAb\\_GptNotification<#channel>](#page-48-0) ....................................................... 49 8.4.5 [IoHwAb\\_OcuNotification<#channel>](#page-48-1) ...................................................... 49 8.4.6 [IoHwAb\\_Pwm\\_NotifyReadyForPowerState<#MODE>](#page-49-0) ........................... 50 8.4.7 [IoHwAb\\_Adc\\_NotifyReadyForPowerState<#MODE>.............................](#page-49-1) 50 8.5 Scheduled functions [...................................................................................](#page-50-0) 51 8.5.1 <Name of scheduled function> [...............................................................](#page-50-1) 51 8.6 Functional Diagnostics Interface [................................................................](#page-50-2) 51 8.6.1 IoHwAb\_Dcm\_<EcuSignalName> [..........................................................](#page-50-3) 51 8.6.2 [IoHwAb\\_Dcm\\_Read<EcuSignalName>..................................................](#page-51-0) 52 8.7 Power State Functions [...............................................................................](#page-52-0) 53 8.7.1 [IoHwAb\\_PreparePowerState<#MODE>](#page-52-1) ................................................. 53 8.7.2 [IoHwAb\\_ EnterPowerState <#MODE>](#page-52-2) ................................................... 53 8.8 [Expected Interfaces....................................................................................](#page-53-0) 54 8.8.1 Mandatory Interfaces [..............................................................................](#page-53-1) 54 8.8.2 [Optional Interfaces..................................................................................](#page-56-0) 57 8.8.3 [Job End Notification................................................................................](#page-56-1) 57

[43](#page-42-0)

6 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

10 Configuration specification [...............................................................................](#page-61-0) 62

10.1 [Published Information.................................................................................](#page-61-1) 62

9 Sequence diagrams [.........................................................................................](#page-57-0) 58

9.1 [ECU-signal provided by the I/O Hardware Abstraction \(example\)..............](#page-57-1) 58 9.2 [Setting ADC and PWM in a low consumption power state as a result of a](#page-59-0) 

[request for an application low power mode \(example\)](#page-59-0) ............................... 60

11 [Not applicable requirements.............................................................................](#page-62-0) 63

7 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

to the features of a certain MCAL implementation.

when defining an I/O Hardware Abstraction.

ECU Abstraction Layer.

other modules.

Hardware Abstraction.

The intention of this document is:

The intention of this document is not:

to provide C-APIs

This specification specifies the functionality and the configuration of the AUTOSAR Basic Software I/O Hardware Abstraction. The I/O Hardware Abstraction is part of the

The I/O Hardware Abstraction shall not be considered as a single module, as it can be implemented as more than one module. This specification for the I/O Hardware Abstraction is not intended to standardize this module or group of modules. Instead, it is intended to be a guideline for the implementation of its functional interfaces with

Aim of the I/O Hardware Abstraction is to provide access to MCAL drivers by mapping I/O Hardware Abstraction ports to ECU signals. The data provided to the software component is completely abstracted from the physical layer values. Therefore, the software component designer does not need detailed knowledge about the MCAL driver's API and the units of the physical layer values anymore.

The I/O Hardware Abstraction is always an ECU specific implementation, because the requirements of the software components to the basic software have to be fitted

The I/O Hardware Abstraction shall provide the service for initializing the whole I/O

to determine which part of the Software Component template shall be used

to explain the way to define generic ports, where ECU signals are mapped.

 to provide a specific formalization for every ECU signal, like it is done via the standardization of functional data (body domain, powertrain, chassis domain)

8 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

BSWMD Basic SoftWare Module Description

IoHwAb Input/Output Hardware Abstraction

MCAL MicroController Abstraction Layer

XML eXtensible Markup Language

other BSW modules.

electrical characteristics.

client which is the

the ECU.

symbolic name

provides the service.

**Expressions used in this document**

SWC SoftWare Component (see [\[8\]](#page-10-2) for further information)

*Expression Description Example*

Within this document, the term 'callback' is used for API services, which are intended for notifications to

Callouts are function stubs, which can be filled at configuration time, with the purpose to add

functionality to the module that provides the callout.

Client-server communication involves two entities, the

The client initiates the communication, requesting that the server performs a service, transferring a parameter set if necessary. The server, in the form of the RTE, waits for incoming communication requests from a client, performs the requested service and dispatches a response to the client's request. So, the direction of initiation is used to categorize whether an AUTOSAR

An electrical signal is the physical signal on the pin of

An ECU pin is an electrical hardware connection of the

An ECU Signal is the **software representation** of an electrical signal. An ECU signal has attributes and a

requirer (or user) of a service and the server that

Software Component is a client or a server.

ECU with the rest of the electronic system.

**ECU Signal** An ECU Signal Group is the **software representation** 

**Class** A class represents a set of signals that has similar

This definition is an extract from [\[9\]:](#page-10-3)

ISR Interrupt Service Routine

OS Operating System RTE RunTime Environment S/R Sender/Receiver

AUTOSAR AUTomotive Open System ARchitecture API Application Programming Interface

*Abbreviation / Acronym:*

BSW Basic SoftWare

C/S Client/Server DET Default Error Tracer ECU Electronic Control Unit

HW HardWare

SW SoftWare

**Callback**

**Callout**

**Client / Server communication**

> **Electrical Signal**

**ECU pin**

**ECU Signal**

9 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

Analogue class, Discrete class, …

Physical input voltage at

Input voltage ,Discrete Output, PWM Input

an ECU-Pin

Range,

Lifetime / delay

[-12Volts...+12Volts] (voltage)

(Duty Cycle based timing signal)

[0,1]

(discrete signals)

[0…upperLimit] (period timing signal) [-100…100%]

[-12 Volts…+12Volts] Data Type : 16 bits Resolution => 24 / 65535

ADC converter could be a 8/10/12/16 bits converter

Physical HighState

(signal=False) Physical LowState

(signal=True)

windows (burst)

**Group** of a group of electrical signals.

Hardware Abstraction.

elements.

detections

(2datatypelength

defined.

Characteristics that can be Software (SW) and Hardware (HW) for each kind of ECU signals existing in an ECU. Some of the Attributes are fixed by the port

definitions, others can be configured in the I/O

Sender-receiver communication involves the transmission and reception of signals consisting of atomic data elements that are sent by one component and received by one or more components. A senderreceiver interface can contain multiple data elements. Sender-receiver communication is one-way - any reply sent by the receiver is sent as a separate senderreceiver communication. A port of a component that requires an AUTOSAR sender-receiver interface can read the data elements described in the interface and a port that provides the interface can write the data

This definition is an extract from [\[9\]:](#page-10-3)

**Symbolic name** The symbolic name of a ECU signal is used by the I/O

*Expression Description Example*

This is a functional range and not an electrical range. All the range is used either

for functional needs or for diagnosis

[lowerLimit...upperLimit] (Voltage, current). For the particular case of a resistance signal and a timing signal (period), the lowerLimit value can not be negative.

This attribute is for many Classes dependent

Inversion between the physical value and the logical value. This attribute is not visible but done by I/O Hardware Abstraction to deliver

**Sampling rate** Time period required to get a signal value. Sampling rate for a sampling

For analogue ECU signals

on the range and the Data Type. Example: (upperLimit - lowerLimit) /

For the others classes, it is known and

-1)

**Accuracy** It depends of hardware peripheral used for acquisition and/or generation.

expected values to users.

Hardware Abstraction to make a link (function, pin)

**Attributes**

**Sender-receiver communication**

**ECU signal attributes**

**Range**

**Resolution**

**Inversion**

10 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-10-4"></span>[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TR\_Glossary.pdf

[6] General Requirements on SPA AUTOSAR\_SRS\_SPALGeneral.pdf

<span id="page-10-2"></span>[8] Software Component Template

<span id="page-10-3"></span>[9] Specification of RTE Software

<span id="page-10-7"></span>[12] Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver.pdf

<span id="page-10-8"></span>[13] Specification of DIO Driver AUTOSAR\_SWS\_DIODriver.pdf

<span id="page-10-9"></span>[14] Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver.pdf

<span id="page-10-10"></span>[15] Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver.pdf

AUTOSAR\_SWS\_RTE.pdf

[7] Requirements on I/O Hardware Abstraction

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_SRS\_IOHWAbstraction.pdf

<span id="page-10-6"></span>[10] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[11] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate.pdf

<span id="page-10-5"></span>[5] Glossary

[4] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

11 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-11-3"></span>[16] Specification of PORT Driver AUTOSAR\_SWS\_PORTDriver.pdf

<span id="page-11-4"></span>[17] Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-11-5"></span>[18] Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver.pdf

[20] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[22] Specification of OCU Driver

<span id="page-11-1"></span>**3.3 Related specification**

None

<span id="page-11-6"></span>AUTOSAR\_SWS\_OCUDriver.doc

<span id="page-11-0"></span>**3.2 Related standards and norms**

[19] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-11-2"></span>[21] General Specification of Basic Software Modules

12 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[21\]](#page-11-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for IO Hardware Abstraction.

required specification for IO Hardware Abstraction.

<span id="page-12-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-12-1"></span>**4.1 Limitations**

<span id="page-12-2"></span>No limitations

No restrictions

13 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

and are handled within the I/O Hardware Abstraction.

The following picture shows the I/O Hardware Abstraction. It is located above MCAL

(rising edge, falling edge). The system designer has to configure the MCAL drivers to allow notifications for a given signal. Notifications are generated by MCAL drivers

drivers. That means the I/O Hardware Abstraction will call the driver's APIs for managing on chip devices. The configuration of the MCAL drivers depends on the quality of the ECU signals that is required by the SWCs. For instance, it could be necessary to have notifications when a relevant change occurs on the pin level

Please notice that I/O Hardware Abstraction is not intended to abstract GPT functionalities, but rather to use them to perform its own functionalities. The

interfacing with GPT driver is shown because it is part of the MCAL.

The following picture shows all interfaces with MCAL drivers:

<span id="page-13-1"></span>**5.1 Interface with MCAL drivers**

<span id="page-13-2"></span>**5.1.1 Overview**

14 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 5-1: Interfaces with MCAL drivers**

**MCAL drivers**

**DIO driver**

**ICU driver**

**X X X X - - X**

<span id="page-14-0"></span>**5.1.2 Summary of interfaces with MCAL drivers** 

**OCU driver**

**IoHwAb ADC** 

driver.

**Receives notifications** 

**from**

**driver**

The table above must be read as following:

from / are set via the SPI handler / driver.

<span id="page-14-1"></span>A complete list of all APIs is given in chapter [8.7.1](#page-53-1)

**5.2 Interface with the communication drivers**

A driver for external ADC driver, connected via SPI.

**[SWS\_IoHwAb\_00078]** ⌈ The I/O Hardware Abstraction implementation shall

**PWM driver**

The I/O Hardware Abstraction calls API of the ADC driver

on-board devices are managed. ⌋ (SRS\_BSW\_00384, SRS\_IoHwAb\_12242)

provide Software Components with access to all MCAL drivers.⌋ (SRS\_BSW\_00384)

**Calls API of X X X X X X X**

 The I/O Hardware Abstraction receives notifications from the ADC driver. The I/O Hardware Abstraction does not receive notifications from the DIO

**[SWS\_IoHwAb\_00079]** ⌈The I/O Hardware Abstraction implementation shall provide Software Components with access to communication drivers (for instance by SPI), if

The following picture shows the I/O Hardware Abstraction, where some signals come

According to the Layered Software Architecture [\[2\]](#page-10-4) (*ID03-16*), the I/O Hardware Abstraction contains dedicated drivers to manage external devices for instance:

A driver for external I/O realized on an ASIC device, connected via SPI.

15 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

**PORT driver**

**GPT driver**

16 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 5-2: Interfaces with communication drivers**

**[SWS\_IoHwAb\_00044]** ⌈The I/O Hardware Abstraction implementation shall

BSW Scheduler⌋ (SRS\_BSW\_00336, SRS\_BSW\_00384, SRS\_BSW\_00101)

<span id="page-15-0"></span>**5.3 Interface with System Services**

interface with the following system services: ECU State Manager (init function)

DET: Default Error Tracer

17 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 5-3: Interfaces with system services**

The I/O Hardware Abstraction shall provide interfaces to DCM, for functional diagnostics of the software components. DCM will use functional diagnostics for

The prototypes of the interfaces provided to DCM shall be within a header file IoHwAb\_<ServiceComponentName\_>Dcm.h, for each ServiceComponent.

reading and controlling the implemented ECU signals.

For details of the interfaces, refer Section [8.6.](#page-50-2)

<span id="page-16-0"></span>**5.4 Interface with DCM**

<span id="page-17-0"></span>**5.5 File structure**

<span id="page-17-1"></span>**5.5.1 Code file structure**

<span id="page-17-2"></span>specification. ⌋ (SRS\_BSW\_00158)

the file structure cannot be specified.

**5.5.2 Header file structure**

implementation-specific):

18 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**[SWS\_IoHwAb\_00097]** ⌈The code file structure shall not be defined within this

As there can be multiple, project-specific instances of the I/O Hardware Abstraction,

**[Figure 5-4](#page-18-0)** gives an example of an I/O Hardware Abstraction that has its ECU signals categorized in three modules (the partitioning of the signals into separate modules is

«source» Pwm.c

«source» Rte\_<ComponentName>.h

include

19 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

'IoHwAb\_<ComponentName>\_<reference>' (where the field <reference> can be an

**Figure 5-4: File structure**

**IoHwAbstraction**

«source» IoHwAb\_<ComponentName>.h

include

«source» IoHwAb\_<ComponentName>\_Discrete.c

include include include

«source» Dio.h

include include include

«source» IoHwAb\_<ComponentName>\_Cfg.h

include

«source» IoHwAb\_<ComponentName>\_Types.h

include

«sourc... Std\_Types.h

The I/O Hardware Abstraction should be considered as a set of modules. It could be designed as more than one module-source and header file. This document does not

<span id="page-18-0"></span>**[SWS\_IoHwAb\_00095]** ⌈The pre-compile time parameters shall be placed in a

separate header file IoHwAb\_<ComponentName>\_Cfg.h⌋ (SRS\_BSW\_00345,

**[SWS\_IoHwAb\_00112]** ⌈File names should be prefixed with

SRS\_BSW\_00412)

specify a standard naming scheme.

«source» IoHwAb\_<ComponentName>\_Analog.c

> «source» Adc.h

«source» SchM\_IoHwAb\_<ComponentName>.h

include

include

«source» SchM.c

AUTOSAR CP Release 4.3.0

«source» Adc.c

> «source» Ocu.c

«source» IoHwAb\_<ComponentName>\_Cbk.h

include

include

include

include

«source» IoHwAb\_<ComponentName>\_Pwm.c

> «source» Pwm.h

implementation-specific category and the field <ComponentName> is the name of the atomic software component, i.e. the instance of the I/O Hardware Abstraction) in

order to avoid name clashes. ⌋ ( )

20 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00036, SWS\_IoHwAb\_00044, SWS\_IoHwAb\_00059, SWS\_IoHwAb\_00060, SWS\_IoHwAb\_00061

SWS\_IoHwAb\_00097

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

<span id="page-20-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00158 All modules of the AUTOSAR

implementation

software layers

abstraction layer

drivers or modules

Modules shall provide

API in the Basis-SW

unambiguous name

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00321 The version numbers of

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

language shall conform to the MISRA C 2012 Standard.

be able to initialize variables and

hardware in a separate initialization function

Basic Software shall strictly separate configuration from

Basic SW module shall be readable for human beings

shall provide a hardware

service routines shall be done by the Operating System, complex

configuration rules and constraints to enable plausibility checks

by a function defined in a common

shall provide information about their dependency from faults, signal qualities, driver demands

Modules shall be identified by an

AUTOSAR Basic Software Modules shall be enumerated according specific rules

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

21 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00033

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00036, SWS\_IoHwAb\_00044

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00095

SWS\_IoHwAb\_00044, SWS\_IoHwAb\_00078, SWS\_IoHwAb\_00079

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00095

SWS\_IoHwAb\_00157, SWS\_IoHwAb\_00158

SWS\_IoHwAb\_00145

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

even mixed

physical time unit

compile configuration

modules they require

loaded after the code

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00345 BSW Modules shall support pre-

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located in

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support post-

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00412 References to c-configuration

separate h-file

single parameter

SRS\_BSW\_00414 Init functions shall have a pointer

SRS\_BSW\_00416 The sequence of modules to be

build configuration

multiple configuration sets

routines and functions that are running in interrupt context shall

be specified if it is called from

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

and configuration of Basic SW modules shall be preferably in

specifications shall specify at least in the description which other

achieved on object code basis in the stage after compiling and

a separate segment and shall be

multiple sets of parameters after code has been loaded and started

parameters shall be placed into a

to a configuration structure as

initialized shall be configurable

interrupt context or not

22 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00001

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00143

SWS\_IoHwAb\_00102

SWS\_IoHwAb\_00035

SWS\_IoHwAb\_00135, SWS\_IoHwAb\_00136, SWS\_IoHwAb\_00137, SWS\_IoHwAb\_00138, SWS\_IoHwAb\_00139, SWS\_IoHwAb\_00140, SWS\_IoHwAb\_00141, SWS\_IoHwAb\_00142

SWS\_IoHwAb\_00079

SWS\_IoHwAb\_00038

SWS\_IoHwAb\_00039

SWS\_IoHwAb\_00145

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00428 A BSW module shall state if its

sequence

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function invocation

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00450 A Main function of a un-initialized

SRS\_IoHwAb\_00002 The I/O Hardware Abstraction

SRS\_IoHwAb\_12242 The IO Hardware Abstraction

SRS\_IoHwAb\_12248 The IO Hardware Abstraction

SRS\_IoHwAb\_12451 The IO Hardware Abstraction

SRS\_SPAL\_00157 All drivers and handlers of the

hardware safe

macro and function

enter a wait state

SW-C shall report error events only after the DEM is fully

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

main processing function(s) has to be executed in a specific order or

main processing functions for read/receive and write/transmit

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

module shall return immediately

shall provide an interface to the DCM that allows to control and read the configured signals

shall hide any communication over ECU internal onboard peripherals to access Signals

module shall keep the ECU

module shall not decide on its own to switch an output on again that has been switched off for hardware protection reasons

AUTOSAR Basic Software shall

implement notification mechanisms of drivers and

23 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

SWS\_IoHwAb\_00032, SWS\_IoHwAb\_00033, SWS\_IoHwAb\_00034

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

handlers SRS\_SPAL\_12056 All driver modules shall allow the

mechanism

SRS\_SPAL\_12057 All driver modules shall implement

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall

sequence

SRS\_SPAL\_12069 All drivers of the SPAL that wake

SRS\_SPAL\_12075 All drivers with random streaming

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in a

manager

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

function

SRS\_SPAL\_12169 All driver modules that provide

selection

SRS\_SPAL\_12263 The implementation of all driver

SRS\_SPAL\_12264 Specification of configuration

SRS\_SPAL\_12125 All driver modules shall only

SRS\_SPAL\_12092 The driver's API shall be

static configuration of notification

an interface for initialization

support raw value mode

error if the change of the operation mode leads to

be initialized in a defined

blocking implementation

accessed by its handler or

degradation of running operations

wake-up conditions depending on the selected operation mode

up from a wake-up interrupt shall report the wake-up reason

capabilities shall use application

way that is most efficient in terms of memory and runtime resources

initialize the configured resources

resetting the interrupt flags and calling the according notification

an interface for de-initialization

different operation modes shall provide a service for mode

configuration of specific module parameter types at link time

modules shall allow the

items shall be provided

24 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SWS\_IoHwAb\_00145

SRS\_SPAL\_12265 Configuration data shall be kept constant

the MCU driver

SRS\_SPAL\_12462 The register initialization settings

SRS\_SPAL\_12463 The register initialization settings

shall be published

shall apply to all driver implementations

initialized by MCAL drivers and/or

initialization of controller registers

shall be combined and forwarded

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

25 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-25-0"></span>**7 Functional specification**

<span id="page-25-1"></span>**7.1 Integration code**

<span id="page-25-2"></span>**7.1.1 Background & Rationale**

protection.

(SRS\_IoHwAb\_12248)

**integration code.**

26 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

Hardware protection means, that the I/O Hardware Abstraction is able to cut off an output signal, when a failure (short circuit to ground/power supply, over temperature,

The I/O Hardware Abstraction, as a part of the ECU abstraction, has been defined as

**Figure 7-1: AUTOSAR architecture**

The following requirements for the I/O Hardware Abstraction are related to hardware

**[SWS\_IoHwAb\_00038]** ⌈Integration code usually means that this software is designed to suite a specific ECU hardware layout. All strategies to protect the hardware shall be included in this software. This document does not intend to

standardize or give a recommendation for such hardware protection. ⌋

According to the AUTOSAR glossary [\[5\],](#page-10-5) integration code is ECU schematic

<span id="page-25-3"></span>dependent software located below the AUTOSAR RTE.

overload ...) is detected on the certain output.

**7.1.2 Requirements for integration code implementation**

**[SWS\_IoHwAb\_00039]** ⌈The I/O Hardware Abstraction shall not contain strategies for failure recovery. Failure recovery actions can only be decided by the responsible

The internal behavior of the I/O Hardware Abstraction is project-specific and cannot

There is no I/O Hardware Abstraction scalability. The SWC specifies what is needed

The I/O Hardware Abstraction cannot provide Standardized AUTOSAR Interfaces to AUTOSAR SW-Cs, as its interfaces to the upper layer strongly depend on the chain of signal acquisition. Instead, the I/O Hardware Abstraction provides AUTOSAR

These AUTOSAR Interfaces represent an abstraction of electrical signals coming

Ports are entry points of AUTOSAR components. They are typified by an AUTOSAR

Alternatively, these electrical signals may also come from other ECUs or be

The concept of ECU signals comes from the necessity to guarantee the

<span id="page-26-0"></span>(quality of signal) and the I/O Hardware Abstraction has to provide it.

SWC. ⌋ (SRS\_IoHwAb\_12451)

**7.2 ECU Signals Concept**

<span id="page-26-1"></span>**7.2.1 Background & Rationale**

from the ECU inputs / addressed to ECU outputs.

addressed to other ECUs (e.g. via a CAN network).

interchangeability of hardware platforms.

interface. These interfaces correspond to "ECU signals".

be standardized.

Interfaces.

27 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

28 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 7-2: ECU signals**

The I/O Hardware Abstraction handles all inputs and outputs directly connected to the ECU (except those that have a dedicated driver, like CAN, see requirement

It includes all inputs and outputs, directly mapped to microcontroller ports, or to an

An ECU is connected to the rest of the system through networks and inputs and

<span id="page-27-1"></span>**[SWS\_IoHwAb\_00063]** ⌈An ECU signal represents one electrical signal, which

The software in this layer shall abstract the ECU pins. Looking from this place (for example using an oscilloscope) inputs and outputs are only electrical signals. Hence, all that is defined in this document is related to this concept of electrical signals. One extension of this concept is diagnosis (electrical failure status). Diagnosis is not visible from ECU connectors but is provided by the I/O Hardware Abstraction.

Electrical signals with similar behavior may form a class. Therefore, ECU signals,

which denote the software representation of electrical signals may have an

output pins. Networks are out of scope of this document.

means at least one input or output ECU pin. ⌋ ( )

association to an implementation-specific class.

onboard peripheral. All communication between the microcontroller and the peripherals (except sensors and actuators and peripherals managed by complex drivers) are hidden by the I/O Hardware Abstraction, while considering the provided

<span id="page-27-0"></span>**7.2.2 Requirements about ECU signals**

[\[SWS\\_IoHwAb\\_00063\]](#page-27-1)).

interfaces.

<span id="page-28-0"></span>**7.3 Attributes**

<span id="page-28-2"></span>SWC expects.

**7.3.2.2 Age Attribute**

specified time.

<span id="page-28-1"></span>**7.3.1 Background & Rationale**

**7.3.2 Requirements about ECU signal attributes**

configurable characteristics of ECU signals. **7.3.2.1 Filtering/Debouncing Attribute**

29 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

Even though most of the characteristics of each ECU Signal are defined by the SWC, some properties have to be added to each signal to provide the signal quality the

**[SWS\_IoHwAb\_00019]** ⌈All ECU Signals shall have a Filtering/Debounce Attribute, so that the captured 'raw'- values can be filtered or debounced before passing them to the upper layer. This attribute is only reasonable for input signals. It influences the

All ECU signals handled by I/O Hardware Abstraction depend on the ECU hardware design. This means that the time to set ECU Output signals and the time to get ECU Input signals could be different from one to other ECU signal. So to guarantee a

template behavior for all kind of ECU signals (Input / Output) a common Age Attribute

**[SWS\_IoHwAb\_00021]** ⌈All ECU signals shall have an Age Attribute. The Age Attribute has two specific names according to the direction of ECU signal (Input / Output). Anyway, it always contains a maximum time value. Following descriptions

ECU Input signals: the specific functionality of this attribute is to limit the

 ECU Output signals: the specific functionality of this attribute is to limit the signal output to a maximum delay. The value defines the maximum allowed time until this signal is actually set. If delay is 0, then the signal has to be set to the physical register, immediately. If the delay is greater than 0, the signal

<span id="page-28-3"></span>**7.4 I/O Hardware Abstraction and Software Component Template**

signals lifetime. The value defines the maximum allowed age for data of this signal. If the lifetime is 0, the signal has to be retrieved from the physical register, immediately. If the lifetime is greater than 0, the signal is valid for the

To detail the chain of signal-acquisition, a list of Attributes is defined to identify

implementation of acquisition and access to the signal values. ⌋ ( )

explain the meaning of this Attribute for each kind of ECU signals.

can be set until the configured time has elapsed. ⌋ ( )

Changes inside this document may influence the content of this chapter.

Note about this chapter: This chapter refers to document [\[\[8\]\]](#page-10-2).

is defined and it shall be configured for each ECU signal.

<span id="page-29-0"></span>**7.4.1 Background & Rationale**

This approach allows defining the standardization deepness. As explained previously, the implementation is integration code. Therefore, this chapter only summarizes how to define the I/O Hardware Abstraction as a Software Component (SWC), and gives a short overview of the internal behavior. The internal behavior

**7.4.2 Requirements about the usage of Software Component template**

In the same manner as in any other Software Component, the I/O Hardware Abstraction might be sub-structured, depending on the complexity of an ECU.

**[SWS\_IoHwAb\_00001]** ⌈The I/O Hardware Abstraction shall be based upon the Software Component Template as specified in document [\[\[8\]\]](#page-10-2). ⌋ (SRS\_BSW\_00423)

Indeed, the I/O Hardware Abstraction is a classical Component Prototype, that can be atomic or composed and that provides and requires interfaces. Moreover, I/O Hardware Abstraction may only interact by means of their PortPrototypes with other Software Components above the RTE. Hidden dependencies that are not expressed

However, the I/O Hardware Abstraction interfaces on one side the MCAL drivers via

**[SWS\_IoHwAb\_00025]** ⌈The I/O Hardware Abstraction shall be implemented as one

Standardized Interfaces and on the other side the RTE. Hence, I/O Hardware

See [\[\[8\]\]](#page-10-2) for further information about the EcuAbstractionComponentType.

An instantiation of EcuAbstractionComponentType provides a set of ports. During RTE Generation, only those that are connected with Software Components

This chapter gives an overview of the virtual ports concept and runnable entities applied to the I/O Hardware Abstraction needs. The following chapters of this

This is an overview of recommendations for defining Ports of I/O Hardware

Further chapters in this document go deeper in usage of ports for I/O Hardware Abstraction. Nevertheless, it is advised to read the Software Component Template

or more instances of the EcuAbstractionComponentType. ⌋ ( )

document describe the points set out here in more detail. **7.4.2.1 Ports concept and I/O Hardware Abstraction**

document [\[\[8\]\]](#page-10-2) to be aware of all terms and all concepts used.

Abstraction using the Software Component template.

<span id="page-29-1"></span>description mainly covers BSW scheduling mechanisms.

by means of PortPrototypes are not allowed.

are taken into account.

(see [\[\[8\]\]](#page-10-2)).

Abstraction shall respect the virtual ports concept.

30 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

The attributes described in chapter 7.3 shall be defined by annotating the ports of the I/O Hardware Abstraction components with an IoHwAbstractionServerAnnotation

**7.4.2.2 Software Component and Runnable concept**

subject for scheduling by the underlying operating system.

to the specification [\[\[8\]\]](#page-10-2).

or operation invocation on a server.

<span id="page-30-1"></span>**7.5.1 Background & Rationale**

Atomic Software-Component".

depends on RTE events.

device driver).

member of an OS task) in one of these states.

<span id="page-30-0"></span>Software Component, please refer to specification [\[\[8\]\]](#page-10-2).

BswModuleEntity in the RTE Specification (see [\[9\]\)](#page-10-3).

**7.5 Scheduling concept for I/O Hardware Abstraction**

Software Components have functions to realize their strategies and internal behaviors. These are partly described using runnable entities. The former is

are provided by the Atomic Software Component and are (at least indirectly) a

The runnable entities are the smallest code-fragments, which can be activated independently. They are provided by the Atomic Software Component and are

contained in runnables and the latter depends of runnables design. Runnable entities

An implementation of an atomic Software Component has to provide an entry-point to code for each Runnable in its "InternalBehavior". For more information, please refer

activated by the RTE. Runnables are for instance set up to respond to data exchange

The runnable entities have three possible states: Suspended, Enabled and Running. During run-time, each runnable of an atomic Software Component is (by being a

For a sight of available choices and attributes to define each runnables of the Atomic

The I/O Hardware Abstraction may consist of several BSW modules (e.g. onboard

To make a parallel, a BswModuleEntity is the equivalent of SWC runnable entities, for which the AUTOSAR glossary [\[5\]](#page-10-5) gives the following definition: ""A Runnable Entity is a part of an Atomic Software-Component ( definition) which can be executed and scheduled independently from the other Runnable Entities of this

This means that the I/O Hardware Abstraction can use Runnable Scheduling and BSW Scheduling simultaneously. The Runnable Scheduling handles the Runnable Entities and is mandatory. Unlike the Runnable Scheduling, the BSW Scheduling is

In case of SWC runnable entities, these are called in AUTOSAR OS Tasks bodies. Runnables are given in the SWC description. Activation of SWC runnables strongly

optional and the interfacing with the BSW Scheduler has to be done manually.

Each of these BSW modules can provide BSW runnable entities (also called

31 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

In the same way than SWCs are most often activated by RTEEvents, the

<span id="page-31-0"></span>two sub-classes: BswSchedulableEntity and BswInterruptEntity.

**7.5.2.1 Operations for interfaces provided by Ports**

port) required by the SW-C.

**7.5.2.1.1 Get operation**

**7.5.2.1.2 Set operation**

(SRS\_SPAL\_12056)

SRS\_SPAL\_12056)

**7.5.2.2 Notification and/or Callback**

schedulables BswModuleEntities can be activated by BswEvents. There is also a kind of BswModuleEntity which can be activated in interrupt context. This leads to

**7.5.2 Requirements about I/O Hardware Abstraction Scheduling concept**

implements the counterpart of the PortInterfaces defined by the SW-C, i.e. it provides Runnable Entities that implement the Provide Ports (Server port, Sender/Receiver

**[SWS\_IoHwAb\_00068]** ⌈The implementation behind the service of the I/O Hardware Abstraction's Provide Ports is ECU specific and the mapping to the corresponding "PortInterface" shall be documented in the Software Component description. ⌋ ( )

The I/O Hardware Abstraction, described from the interfaces point of view,

**[SWS\_IoHwAb\_00069]** ⌈For an ECU Signal associated with a PortInterface configured as an input signal, the I/O Hardware Abstraction shall provide a GET

**[SWS\_IoHwAb\_00070]** ⌈For an ECU Signal associated with a PortInterface

BswInterruptEntities (a sub-class class of BswModuleEntity by opposition to

configured as an output signal, the I/O Hardware Abstraction shall provide an SET

BswSchedulableEntity) to fulfill notification and/or callback mechanisms to exchange

The I/O Hardware Abstraction may contain one or several callback functions. The available callback functions need to be hooked up to the notification interfaces of the MCAL drivers. Therefore, they have to respect the prototype definition of the MCAL

**[SWS\_IoHwAb\_00033]** ⌈The implementation has to take into consideration, that the

Components outside of the I/O Hardware Abstraction. These notifications need to be

callback functions will be executed in interrupt context. ⌋ (SRS\_BSW\_00333,

Callback functions can additionally provide the capability to trigger Software

operation, and the operation short name can be freely choose. ⌋ ( )

operation, and the operation shortname can be freely choose. ⌋ ( )

**[SWS\_IoHwAb\_00032]** ⌈The I/O Hardware Abstraction shall define

data with other modules below the RTE within an interrupt context. ⌋

drivers (no passing parameter, no return parameter).

handled through the RTE (sender port).

32 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**[SWS\_IoHwAb\_00034]** ⌈The number of available callback functions and the order of execution will be implementation dependent and must be documented in the I/O

**[SWS\_IoHwAb\_00143]** ⌈The function prototype for the callback function functions of

The callback functions have to be to be compatible to Rte\_Call\_<p>\_<o> API of the RTE to enable a type safe configuration and implementation of AUTOSAR

**[SWS\_IoHwAb\_00035]** ⌈The I/O Hardware Abstraction may contain one or several

They will be time-triggered by the BSW Scheduler. They could be synchronized to

BswModuleEntries to exchange data with other software below the RTE outside

These BswModuleEntries are linked to a dedicated BswModuleEntity, which will be

The I/O Hardware Abstraction may contain one or several initialization and deinitialization functions (e.g. one for each device driver). Similar to the MCAL drivers the initialization functions shall contain a parameter to be able to pass different configurations to the device drivers. This function shall initialize all local and global

variables used by the I/O Hardware Abstraction driver to an initial state.

<span id="page-32-0"></span>**7.5.2.5 I/O Hardware Abstraction scheduling examples**

The I/O Hardware Abstraction shall provide two P-ports.

**7.5.2.5.1 Interface provided by ADC and I/O Hardware Abstraction** 

**[SWS\_IoHwAb\_00037]** ⌈The initialization/de-initialization functions shall be

The following example shows a scheduling example for an ADC conversion.

used/handled by the ECU State Manager, exclusively. For more information, refer to

dependent and must be documented in the I/O Hardware Abstraction description. ⌋ (

The number of available functions and the order of execution are implementation-

interrupt context, for example in case of BSW initialization/de-initialization. ⌋

implementation dependent and must be documented in the I/O Hardware Abstraction

job processing functions that are BswSchedulableEntities (a sub-class of BswModuleEntity by opposition to BswInterruptEntity, e.g. one for each device

The number of BswSchedulableEntities and their order of execution will be

**[SWS\_IoHwAb\_00036]** ⌈The I/O Hardware Abstraction shall define

the I/O Hardware Abstraction which are routed via RTE shall be implemented

Hardware Abstraction BSWMD. ⌋ (SRS\_SPAL\_12056)

according to the following rule: StdReturnType

**7.5.2.3 Main function / job processing function**

driver). They shall be activated according to their use.

**7.5.2.4 Initialization, De-initialization and/or Callout**

called to perform the service / exchange the data.

the execution of the other runnable entities.

description. ⌋ (SRS\_BSW\_00450)

(SRS\_BSW\_00336, SRS\_BSW\_00101)

[\[10\].](#page-10-6)

)

Services and IO Hardware Abstraction.

Rte\_Call\_<p>\_<o>(<parameters>)⌋ (SRS\_BSW\_00440)

33 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

The Software Component interface in this example is af\_pressure.

ADC driver (Call of Adc\_Init() with the Adc\_ConfigType structure).

Use Case: The software component needs the af\_pressure value. 1 – RTE triggers the OP\_GET operation of the dedicated P-Port.

The ADC\_NotificationGroup() function is specified in the ADC driver

ADC\_EnableNotification ADC\_StartGroupConversion

The ECU state manager is able to trigger a BswModuleEntry for initialization of the

2 – R1 is a runnable entity and it allows to call the appropriated ADC driver services

3 – At the end of conversion, the ADC triggers the BswModuleEntry R2, within interrupt context. This is possible since the notification is allowed for this interface.

4 – The notification is then "sent" to the Software Component via an RTEevent.

34 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

The sequence diagram of this example is in chapter [9](#page-57-0)

**Figure 7-3: Example of IoHwAb runnables**

**7.5.2.5.2 Synchronous scheduling with Runnable Entities and** 

dedicated piece of code uses the SPI Handler/Driver.

conversion of the same electrical signal by the ADC driver.

The following example shows a scheduling example for setting a Lamp linked to a

The SMART power is connected to the microcontroller by SPI bus. Hence, the

The FrontLeftLamp value to be set by the RTE is in an I/O Hardware Abstraction

An output line to another SMART power is set synchronously to trigger an ADC

In this example, the periodical treatment is realized by a BswSchedulableEntity.

At the end of conversion, the converted result is available and the notification is set to the Analog input manager to store the value inside a buffer, available for diagnosis

**BswSchedulableEntities**

SMART power.

buffer.

purpose.

<span id="page-34-0"></span>**7.6 Error Classification**

<span id="page-34-1"></span>**7.6.1 Development Errors**

35 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

*Type or error Relevance Related error code Value [hex]*

Up to the implementer to Development Up to the 0x01

**Figure 7-4: Example of IoHwAb runnable – cyclic setting of output and diagnosis**

implementer

define error he wants to

**7.6.2 Runtime Errors**

**7.6.3 Transient Faults**

**7.6.4 Production Errors**

<span id="page-35-3"></span>**7.6.5 Extended Production Errors**

*Short Description:* Up to the implementer *Long Description:* Up to the implementer

*Secondary Parameters:* Up to the implementer *Time Required:* Up to the implementer *Monitor Frequency* Up to the implementer

<span id="page-35-4"></span>**7.7 Other requirements**

**7.8 Error Detection**

**7.9 Error notification**

<span id="page-35-6"></span>*SWS\_BSWGeneral.*

*Detection Criteria:* Fail Up to the implementer

<span id="page-35-1"></span>There exist no Runtime Errors for IOHardwareAbstraction layer.

<span id="page-35-2"></span>There exist no Transient Faults for IOHardwareAbstraction layer.

There exist no Production Errors for IOHardwareAbstraction layer.

*Error Name:* Up to the implementer to define error he wants to report

Pass Up to the implementer

<span id="page-35-5"></span>For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

For details refer to the chapters 7.2 "Error classification" & 7.3 "Error Detection" in

For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

IOHWAB\_E\_<DESCRIPTIVE\_NAME>[\_<INSTANCE>]

<span id="page-35-0"></span>report

36 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-36-0"></span>**7.10I/O Hardware Abstraction layer description**

Basic Software modules and Application Software.

the SWC to describe the ports towards the RTE.

The I/O Hardware Abstraction layer has some analogies with a Software Component, especially regarding port definition for communication through the RTE. The main difference is that the I/O Hardware Abstraction is below the RTE (in the ECU Abstraction Layer). The I/O Hardware Abstraction is a kind of interface between

For the I/O Hardware Abstraction, but also for Services, the current methodology requires filling out two different templates. For example, in order to integrate an

NVRAM Manager on an AUTOSAR ECU one would use the BSWMD to document its needs for the BSW Scheduler, OS Resources and so on. In addition, one would use

The I/O Hardware Abstraction is a part of BSW. It could be considered as a group of modules. Although IOHWAB is integration code, each module of IOHWAB could fit to the BSWDT. Today, it is known that this point is not sufficiently documented in the

However, it is agreed that ECU signal will be mapped to a VFB Port (See chapter [7.2](#page-26-0) and chapter [7.4\)](#page-28-3). Moreover, to describe the interfaces between an I/O Hardware Abstraction implementation and applicative Software Components implementations

The intention of this chapter is to summarize all recommendations to define Ports, Interfaces and all other Software Component like elements during configuration

**[SWS\_IoHwAb\_00075]** ⌈The I/O Hardware Abstraction specification defines only recommendations for the Port usage. The instantiation of the Ports shall be done

The I/O Hardware Abstraction proposes to create one Port for each ECU signal identified, exception made for ECU Diagnosis signals that are connected to ECU Output signals. A relationship between this ECU signal and the Port shall be created.

during the configuration process and is specific to the ECU electronic design. ⌋ ( )

The ECU has 10 Analog input pins, 15 PWM output pins, 15 Digital output pins. The I/O Hardware Abstraction defines at least one Port for each ECU signal. In this

(above RTE), one shall use the Software Component Template.

**7.10.2.1 I/O Hardware Abstraction Ports definition**

simple example, Ports are instantiated 40 times.

<span id="page-36-1"></span>**7.10.1 Background & Rationale**

current specification.

**7.10.2 Requirements**

<span id="page-36-2"></span>process.

Example:

37 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-37-0"></span>**7.11Debugging Concept**

<span id="page-37-1"></span>**7.11.1 Background & Rationale**

**7.11.2 Requirements**

**7.12Examples**

38 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

The goal of the debugging module is to offer as much information as possible about the runtime behavior of the systems, making it easier to spot the source of a problem

<span id="page-37-3"></span>For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

<span id="page-37-2"></span>when the integrated software does not behave as expected.

<span id="page-37-4"></span>**7.12.1 EXAMPLE 1: Use case of on-board hardware**

This example is derived from a power supplier ECU.

39 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 7-5: Use case of on-board hardware**

The second main group is the "**fast DI's**" for the diagnosis of the Power IC (this DI indicates that the output current is to high "over current", these DI's are not led out of

The MCU has not enough PIN's -> the slow DI's are connected to 8 bit multiplexers

The ECU has a high number of Digital Inputs (DI).

the ECU)

One main group is the "**slow DI's**" for mechanical switches

(**3 address lines and 1 data line** for each multiplexer)

the maximum time between the occurrence of an "over current" and the switch of the

One OEM requirement is that the reaction of a switch must be not later than **100 ms** One other OEM requirement is that each DI must be debounced by **3 of 5 voting.** However the practice shows that the kind of debouncing is not really important because the mechanical switches and the power IC do not generate disturbing

The **solution** today is that all DI (slow and fast) are read **every 0,8 ms (cyclic task)** (The scan rate for the slow DI could be lower but the overhead for an additional task

The debouncing for the slow DI's is **1 time in every loop** (so the worst cast delay to

The application runs **every 10 ms** and reads the debounced DI for the switches and

If an overcurrent is detected the pin will read again several times but in the same

definition of port feature and Client/Server interface signal abstraction gives the debounce time (better than a

A cyclic task performs a reading of input via DIO service call

debounce voting rule)

Power IC is 1 ms

is higher than the runtime savings)

loop and the power IC will switched off immediately

**Application** Runnable reads the data every

**I/O Hardware Abstraction** 8 signal mapped on ports,

**MCAL driver** *DIO driver*: address lines, 1

**ECU hardware** *Multiplexer*: Mapping of 8

<span id="page-39-0"></span>**7.12.2 EXAMPLE 2: Use case of failure monitoring**

attribute on the level of the I/O Hardware Abstraction.

*Layer Multiplexed I/O Power IC*

10 ms

data line

Therefore, an input is used to perform the diagnosis of the output.

electrical signal

In this example, a diagnostic output signal shall be defined with the diagnosis

Decomposition on the AUTOSAR architecture:

**RTE** Handles runnables

the debounced value is 3,2 ms)

the diagnosis information's

signals

40 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

AUTOSAR CP Release 4.3.0

Gets a notification if the power

IC detects overcurrent.

external ASIC)

call.

IC

power IC

I/O Hardware Abstraction makes decision to switch off the Power IC if an overcurrent is detected (in the driver of the

A cyclic task performs a reading of input via DIO service

*DIO driver*: 1 feedback line from

*PWM driver*: 1 line to the power

*Power IC*: Controls the power supply of the multiplexer

41 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 7-6: Use case of failure monitoring managed by SPI**

(Dio\_WriteChannel), a read-out of the channel is done via an ECU pin configured as

When the I/O Hardware Abstraction asks for positioning one output

The ICU driver sends a notification to the I/O Hardware Abstraction.

Software Component can get the diagnosis value through the port using the

Therefore, all ECU pins shall be available as "signals" at the level on the I/O

The protection strategy is located in the integration code.

**7.12.3 EXAMPLE 3: Output power stage**

The ECU hardware has a power stage ASIC.

Hardware Abstraction, just below the RTE.

input.

<span id="page-40-0"></span>diagnosis operation.

42 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

Every failure can be detected on the level of the power stage. The diagnosis data

**Figure 7-7: Use case of output power stage**

A **power stage driver** provides the view of all outputs. It calls services of PWM, DIO drivers and SPI handler. The signal abstraction makes all these outputs "visible" from

the point of view of Software Component (signals are mapped on Ports).

flow goes through the SPI communication to the Power stage driver

Some outputs are controlled via the SPI driver/handler. Some inputs are directly controlled via the DIO driver. Some voltages, frequencies are set via the PWM driver.

The "Power stage driver" can be configurable.

**Diagnosis**:

Sensor SWC

<span id="page-42-0"></span>Then, the diagnosis is provided to all Software Component via an S/R interface.

**7.12.4 EXAMPLE 4: Setting sensor and controlling periphery in low power state**

The ECU controls a sensor through its ADC and its DIO Peripherals. Under specific circumstances, the ECU enters an operation mode in which the sensor is shut down

RTE

Signal Abstraction and Mode Management

DIO Driver ADC Driver

I/O Drivers

DIO ADC

External Sensor

BswM

Service Layer

and the ADC is set in low power state.

Application Power Mode Manager

I/O Abstraction

The sequence of actions is as follows:

43 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 7.8: Use case low power mode setting**

Sensor Driver

μC

The Application Power Mode Manager issues a Mode Request to BswM to switch to

BswM evaluates the requests and, if the all pre-conditions are met, issues a mode

The sensor SWC stops reading the sensory data (i.e. doesn´t request any Get

The IoHwAbs deregisters its notifications from the ADC and eventually stop HW

this case) power state related to the requested Application Low Power mode

requests and reacting on the acknowledgements and/or switches.

The IoHwAbs commands external sensory HW into a low power mode or shut it off. The IoHwAbs calls its Low Power Mode preparation Callouts and then its Low Power Mode setting Callouts, as defined in the configuration in order to attain the ADC (in

The process can be controlled step by step by introducing more fine granular mode

switch to the Power Mode Manager and to the Sensor SWC.

"LowPowerMode".

cyclical acquisitions.

"LowPowerMode"

operation to the IoHwAbs anymore)

44 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-44-0"></span>**8 API specification**

*Module Imported Type* Adc Adc\_GroupType

Dio Dio\_ChannelGroupType

EcuM EcuM\_WakeupSourceType GENERIC TYPES <EcuSignalDataType> Gpt Gpt\_ChannelType

Icu Icu\_ActivationType

Ocu Ocu\_ChannelType

Port Port\_PinDirectionType

Pwm Pwm\_ChannelType

Spi Spi\_AsyncModeType

Std\_Types Std\_ReturnType

Adc\_StatusType

Dio\_ChannelType Dio\_LevelType Dio\_PortLevelType Dio\_PortType

Gpt\_ModeType Gpt\_ValueType

Icu\_ChannelType Icu\_DutyCycleType Icu\_EdgeNumberType

Icu\_IndexType Icu\_InputStateType Icu\_ValueType

Ocu\_PinStateType Ocu\_ReturnType Ocu\_ValueType

Port\_PinModeType Port\_PinType

Spi\_ChannelType Spi\_DataBufferType Spi\_HWUnitType Spi\_JobResultType Spi\_JobType

Spi\_NumberOfDataType Spi\_SeqResultType Spi\_SequenceType Spi\_StatusType

Std\_VersionInfoType

Pwm\_EdgeNotificationType Pwm\_OutputStateType Pwm\_PeriodType

Adc\_ValueGroupType

In this chapter, all types included from the following files are listed:

Adc\_StreamNumSampleType

<span id="page-44-1"></span>**8.1 Imported types** 

45 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

46 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

*Description:* Initializes either all the IO Hardware Abstraction software or is a part of the IO

**[SWS\_IoHwAb\_00158]** ⌈The Configuration pointer ConfigPtr shall always have a

The Configuration pointer ConfigPtr is currently not used and shall therefore be set

<span id="page-45-0"></span>**8.2 Type definitions**

<span id="page-45-4"></span>**[SWS\_IoHwAb\_00157]** ⌈

<span id="page-45-2"></span>⌋ (SRS\_BSW\_00414)

*Type:* Structure

**8.3 Function definitions**

<span id="page-45-3"></span>**the I/O Hardware Abstraction.**

**8.3.1 IoHwAb\_Init<Init\_Id>**

*Service name:* IoHwAb\_Init<Init\_Id>

)

None

NULL\_PTR value ⌋ (SRS\_BSW\_00414)

**[SWS\_IoHwAb\_00119]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

NULL\_PTR value.

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-45-1"></span>**8.2.1 IoHwAb<Init\_Id>\_ConfigType**

*Range:* implementation

*Name:* IoHwAb<Init\_Id>\_ConfigType

--

**As explained in the previous chapters, no functional API will be specified for** 

const IoHwAb<Init\_Id>\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to the selected configuration set.

*Description:* Configuration data structure of the IoHwAb module.

This is a list of functions provided for upper layer modules.

specific

NOTE FOR I/O HARDWARE ABSTRACTION:

*Syntax:* void IoHwAb\_Init<Init\_Id>(

Hardware Abstraction.

**[SWS\_IoHwAb\_00059]** ⌈This kind of function initializes either all the I/O Hardware Abstraction software, or a part of the I/O Hardware Abstraction. ⌋ (SRS\_BSW\_00101)

Hardware Abstraction software shall be handled via several init functions. Each init function shall be tagged with an <Init\_ID>. Therefore, an external device, having its

**[SWS\_IoHwAb\_00060]** ⌈The multiplicity of I/O devices managed by the I/O

driver encapsulated inside the I/O Hardware Abstraction, can be separately

**[SWS\_IoHwAb\_00061]** ⌈This kind of init function shall called by the ECU State Manager. The ECU integrator is able to configure the init sequence order called by

**[SWS\_IoHwAb\_00102]** ⌈After having finished the module initialization, the I/O

Std\_VersionInfoType\* versioninfo

of IO Hardware Abstraction.

*Parameters (out):* versioninfoPointer to where to store the version information of this implementation

Hardware Abstraction state shall be set to IOHWAB\_IDLE, the job result shall be set

initialized. ⌋ (SRS\_BSW\_00101)

the ECU State manager. ⌋ (SRS\_BSW\_00101)

<span id="page-46-0"></span>to IOHWAB\_JOB\_OK. ⌋ (SRS\_BSW\_00441)

*Service name:* IoHwAb\_GetVersionInfo

)

None

*Syntax:* void IoHwAb\_GetVersionInfo(

*Description:* Returns the version information of this module.

<span id="page-46-2"></span>the callback functions shall be provided in the file IoHwAb\_Cbk.h

**8.3.2 IoHwAb\_GetVersionInfo**

**[SWS\_IoHwAb\_00120]** ⌈

*Service ID[hex]:* 0x10

*Return value:* None

<span id="page-46-1"></span>**8.4 Call-back notifications**

**[SWS\_IoHwAb\_00121]** ⌈

**8.4.1 IoHwAb\_AdcNotification<#groupID>**

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

47 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

This is a list of functions provided for lower layer modules. The function prototypes of

*Service name:* IoHwAb\_AdcNotification<#groupID>

void

)

None

<#groupID>.

**8.4.2 IoHwAb\_Pwm\_Notification<#channel>**

*Service name:* IoHwAb\_PwmNotification<#channel>

void

)

None

<#channel>.

**8.4.3 IoHwAb\_IcuNotification<#channel>**

*Service name:* IoHwAb\_IcuNotification<#channel>

void

)

*Syntax:* void IoHwAb\_IcuNotification<#channel>(

*Syntax:* void IoHwAb\_PwmNotification<#channel>(

*Service ID[hex]:* 0x20

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

<span id="page-47-0"></span>group <#groupID>.⌋ ( )

**[SWS\_IoHwAb\_00122]** ⌈

*Service ID[hex]:* 0x30

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-47-1"></span><#channel>.⌋ ( )

**[SWS\_IoHwAb\_00123]** ⌈

*Service ID[hex]:* 0x40

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void IoHwAb\_AdcNotification<#groupID>(

*Description:* Will be called by the ADC Driver when a group conversion is completed for group

**[SWS\_IoHwAb\_00104]** ⌈The function IoHwAb\_AdcNotification<#groupID> is intended to be called by the ADC driver when a group conversion is completed for

*Description:* Will be called by the PWM Driver when a signal edge occurs on channel

**[SWS\_IoHwAb\_00105]** ⌈The function IoHwAb\_PwmNotification<#channel> is intended to be called by the PWM driver when a signal edge occurs on channel

48 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

None

<#channel>.

**8.4.4 IoHwAb\_GptNotification<#channel>**

void

)

None

<#channel>.

**8.4.5 IoHwAb\_OcuNotification<#channel>**

void

)

None

*Service name:* IoHwAb\_OcuNotification<#channel>

*Syntax:* void IoHwAb\_OcuNotification<#channel>(

*Service name:* IoHwAb\_GptNotification<#channel>

*Syntax:* void IoHwAb\_GptNotification<#channel>(

*Description:* Will be called by the ICU driver when a signal edge occurs on channel

**[SWS\_IoHwAb\_00106]** ⌈The function IoHwAb\_IcuNotification<#channel> is intended to be called by the ICU driver when a signal edge occurs on channel

*Description:* Will be called by the GPT driver when a timer value expires on channel

**[SWS\_IoHwAb\_00107]** ⌈The function IoHwAb\_GptNotification<#channel> is intended to be called by the GPT driver when a timer value expires on channel

*Parameters (inout):*

<span id="page-48-0"></span><#channel>.⌋ ( )

**[SWS\_IoHwAb\_00124]** ⌈

*Service ID[hex]:* 0x50

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-48-1"></span><#channel>.⌋ ( )

**[SWS\_IoHwAb\_00155]** ⌈

*Service ID[hex]:* 0xa0

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

49 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

the threshold on the channel<#channel>.

*Description:* Will be called by the OCU driver when the current value of the threshold matches

**[SWS\_IoHwAb\_00156]** ⌈ The function IoHwAb\_OcuNotification<#channel> is intended to be called by the OCU driver when the current value of the counter

<span id="page-49-0"></span>matches the threshold on channel <#channel>.⌋ ( )

void

)

None

**8.4.6 IoHwAb\_Pwm\_NotifyReadyForPowerState<#MODE>**

*Service name:* IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>

*Syntax:* void IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>(

*Description:* The API shall be invoked by the PWM Driver when the requested power state

preparation for mode <#Mode> is completed.

This interface provided by CDD or IoHwAbs is needed if the PWM Driver is

*Syntax:* void IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>(

configured to support power state control in asynchronous mode.

<span id="page-49-1"></span>**8.4.7 IoHwAb\_Adc\_NotifyReadyForPowerState<#MODE>**

*Service name:* IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>

void

)

None

to support power state control in asynchronous mode.

⌋ ()

**[SWS\_Pwm\_00198]** ⌈

*Service ID[hex]:* 0x60

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_IoHwAb\_00154]** ⌈

*Service ID[hex]:* 0x70

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

50 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

This interface provided by CDD or IoHwAbs is needed if the ADC Driver is configured

*Description:* The API shall be invoked by the ADC Driver when the requested power state

preparation for mode <#Mode> is completed.

<span id="page-50-0"></span>**8.5 Scheduled functions**

**8.5.1 <Name of scheduled function>**

API call.>

<span id="page-50-2"></span>**8.6 Functional Diagnostics Interface**

**8.6.1 IoHwAb\_Dcm\_<EcuSignalName>**

)

None

*Service name:* IoHwAb\_Dcm\_<EcuSignalName>

*Syntax:* void IoHwAb\_Dcm\_<EcuSignalName>( uint8 action,

default value

**[SWS\_IoHwAb\_00135]** ⌈

*Service ID[hex]:* -- *Sync/Async:* -- *Reentrancy:* --

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

*Timing:* <fixed cyclic / variable cyclic / on pre condition>

*Service name:* <Name of API call>

<span id="page-50-1"></span>reentrant.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

*Service ID [hex]:* <Number of service ID. This ID is used as parameter for the error report API of

*Description:* <Set of local software requirements including ID that define the operation of this

*Pre condition:* <List of assumptions about the environment in which the API call must operate.> *Configuration:* <Description of statically configurable attributes that affect this API call. For instance cycle time(s) in case of fixed cyclic timing.>

This chapter describes the interface the I/O Hardware Abstraction provides to the

<span id="page-50-3"></span>interface, the DCM module is able to control and read each implemented ECU signal.

'Functional Diagnostics of Software Components' means, that by the provided

DCM module to realize 'Functional Diagnostics of Software Components'.

<EcuSignalDataType> signal

value given by the DCM module

Default Error Tracer. The ID shall not be equal to an ID within chapter [0>](#page-45-4)

51 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

*Description:* This function provides control access to a certain ECU Signal to the DCM module

action IOHWAB\_RETURNCONTROLTOECU: Unlock the signal

signal Value to adjust the signal to (only used for 'short term adjustment').

IOHWAB\_RESETTODEFAULT: Lock the signal and set it to a configured

IOHWAB\_FREEZECURRENTSTATE: Lock the signal to the current value IOHWAB\_SHORTTERMADJUSTMENT: Lock the signal and adjust it to a

(<EcuSignalname> is the symbolic name of an ECU Signal). The ECU signal can be locked and unlocked by this function. Locking 'freezes' the ECU signal to the current value, the configured default value or a value given by the parameter

**[SWS\_IoHwAb\_00136]** ⌈This function allows controlling the associated ECU Signal,

**[SWS\_IoHwAb\_00137]** ⌈This function is intended to be called by the DCM module.

Locking a signal means, that the certain signal is software-locked towards the SW-C, i.e. the SW-C's requests have no effect on the hardware in the locked state. In case

i.e. the ECU Signal can be locked, unlocked, and adjusted to a certain value. ⌋

**[SWS\_IoHwAb\_00138]** ⌈This function shall be pre compile time configurable

C/S-communication is used for input signals, it might be necessary to have an

'signal'.

The prototypes shall be provided in a separate header file

'IoHwAb\_<ServiceComponentName\_>Dcm.h'. ⌋ (SRS\_IoHwAb\_00002)

<span id="page-51-0"></span>IoHwAb-internal buffer, whose value can be adjusted by the DCM.

**8.6.2 IoHwAb\_Dcm\_Read<EcuSignalName>**

*Service name:* IoHwAb\_Dcm\_Read<EcuSignalName>

*Syntax:* void IoHwAb\_Dcm\_Read<EcuSignalName>(

The prototypes shall be provided in a separate header file

'IoHwAb\_<ServiceComponentName\_>Dcm.h'. ⌋ (SRS\_IoHwAb\_00002)

<EcuSignalDataType>\* signal

⌋ (SRS\_IoHwAb\_00002)

On/Off. ⌋ (SRS\_IoHwAb\_00002)

**[SWS\_IoHwAb\_00139]** ⌈

*Service ID[hex]:* -- *Sync/Async:* -- *Reentrancy:* -- *Parameters (in):* None

*Return value:* None

⌋ (SRS\_IoHwAb\_00002)

hardware. ⌋ (SRS\_IoHwAb\_00002)

*Parameters (inout):*

)

None

(SRS\_IoHwAb\_00002)

52 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**[SWS\_IoHwAb\_00141]** ⌈This function is intended to be called by the DCM module.

*Parameters (out):* signal Pointer to the variable where the current signal value shall be stored

*Description:* This function provides read access to a certain ECU Signal to the DCM module (<EcuSignalname> is the symbolic name of an ECU Signal).

**[SWS\_IoHwAb\_00140]** ⌈This function provides read access to a certain ECU Signal to the DCM module. The read access is independent from the ECU Signal's current state (locked/unlocked) and shall always read the current physical value from the

**[SWS\_IoHwAb\_00142]** ⌈This function shall be pre compile time configurable On/Off.

*Description:* The API shall be invoked by the IoHwAbs in order to prepare the transition to a

This API is a configurable callout and shall be defined per configuration once per

This callout shall be executed in the context of the IoHwAbs SWC, meaning that it

Many peripheral power state transition requests can be connected to a given Power Mode transition to be implemented by this callout, along with any other action needed to bring the peripherals in the desired power state (cross dependencies between

given power state. The aim of this API is to incapsulate all actions to prepare the HW for a predefined power mode, decoupling application power definition from

<span id="page-52-0"></span>⌋ (SRS\_IoHwAb\_00002)

**[SWS\_IoHwAb\_00146]** ⌈

*Service ID[hex]:* 0x80

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_IoHwAb\_00149]** ⌈

**[SWS\_IoHwAb\_00150]** ⌈

**[SWS\_IoHwAb\_00147]** ⌈

*Service ID[hex]:* 0x90

Power Mode to be managed. ⌋ ()

has full access to the MCAL. ⌋ ()

<span id="page-52-2"></span>peripherals can be solved in this context).

**8.7.2 IoHwAb\_ EnterPowerState <#MODE>**

*Service name:* IoHwAb\_EnterPowerState<#Mode>

void

)

*Syntax:* void IoHwAb\_EnterPowerState<#Mode>(

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.7 Power State Functions**

<span id="page-52-1"></span>**8.7.1 IoHwAb\_PreparePowerState<#MODE>**

*Service name:* IoHwAb\_PreparePowerState<#Mode>

HW power states.

void

)

None

*Syntax:* void IoHwAb\_PreparePowerState<#Mode>(

53 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

None

*Description:* The API shall be invoked by the IoHwAbs in order to effectively enter a power

⌈ This API is a configurable callout and shall be defined per configuration once per

⌈ This callout shall be executed in the context of the IoHwAbs SWC, meaning that it

⌈ This API executes all power state transition prepared by the preceding call to the

There are no mandatory interfaces for I/O Hardware Abstraction. Which interfaces the I/O Hardware Abstraction uses depends on the expected functionality of the

Note that <module\_name>\_Init and <module\_name>\_DeInit functions are not listed below. The initialization sequence is called by the ECU state manager, and not by

definition from HW power states.

correposonding IoHwAb\_PreparePowerState<#Mode>.⌋ ()

<span id="page-53-1"></span>In this chapter, all interfaces required from other modules are listed.

Example of an I/O Hardware Abstraction using all MCAL drivers APIs :

< module\_name>\_GetVersionInfo functions are also not listed here.

This table has been built according to following documents

state which was prepared by the API IoHwAb\_PreparePowerState<#Mode>() . The aim of this API is to incapsulate all actions to set the HW in a power state corresponding to a predefined power mode, decoupling application power

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_IoHwAb\_00151]** 

**[SWS\_IoHwAb\_00152]**

**[SWS\_IoHwAb\_00153]**

Power Mode to be managed.⌋ ()

has full access to the MCAL.⌋ ()

<span id="page-53-0"></span>**8.8 Expected Interfaces**

**8.8.1 Mandatory Interfaces**

the I/O Hardware Abstraction.

channels that are defined by the SWC.

 Driver ADC document [\[12\]](#page-10-7) Driver DIO document [\[13\]](#page-10-8) Driver ICU document [\[14\]](#page-10-9) Driver PWM document [\[15\]](#page-10-10) Driver PORT document [\[16\]](#page-11-3)

*Parameters (inout):*

⌋ ()

54 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

 Driver GPT document [\[17\]](#page-11-4) Driver SPI document [\[18\]](#page-11-5) Driver OCU document [0](#page-11-6)

group.

group.

buffer.

account).

group.

Dio\_WriteChannel Service to set a level of a channel.

Dio\_WritePort Service to set a value of the port.

Gpt\_GetTimeElapsed Returns the time already elapsed.

Gpt\_SetMode Sets the operation mode of the GPT.

Dio\_ReadChannel Returns the value of the specified DIO channel.

Dio\_ReadPort Returns the level of all channels of that port.

*API function Description*

**[]** ⌈

55 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

Adc\_DisableGroupNotification Disables the notification mechanism for the requested ADC Channel

Adc\_DisableHardwareTrigger Disables the hardware trigger for the requested ADC Channel group. Adc\_EnableGroupNotification Enables the notification mechanism for the requested ADC Channel

Adc\_EnableHardwareTrigger Enables the hardware trigger for the requested ADC Channel group. Adc\_GetGroupStatus Returns the conversion status of the requested ADC Channel group. Adc\_GetStreamLastPointer Returns the number of valid samples per channel, stored in the result

Adc\_ReadGroup Reads the group conversion result of the last completed conversion

Adc\_SetupResultBuffer Initializes ADC driver with the group specific result buffer start address

Adc\_StartGroupConversion Starts the conversion of all channels of the requested ADC Channel

Dio\_WriteChannelGroup Service to set a subset of the adjoining bits of a port to a specified level.

Gpt\_CheckWakeup Checks if a wakeup capable GPT channel is the source for a wakeup

Gpt\_DisableWakeup Disables the wakeup interrupt of a channel (relevant in sleep mode). Gpt\_EnableWakeup Enables the wakeup interrupt of a channel (relevant in sleep mode).

Icu\_DisableEdgeCount This function disables the counting of edges of the given channel.

Icu\_DisableWakeup This function disables the wakeup capability of a single ICU channel. Icu\_EnableEdgeCount This function enables the counting of edges of the given channel. Icu\_EnableNotification This function enables the notification on the given channel. Icu\_EnableWakeup This function (re-)enables the wakeup capability of the given ICU

Gpt\_GetTimeRemaining Returns the time remaining until the target time is reached.

Icu\_DisableNotification This function disables the notification of a channel.

in case of a valid GPT channel wakeup event.

conversion can be started.

Adc\_StopGroupConversion Stops the conversion of the requested ADC Channel group.

Dio\_ReadChannelGroup This Service reads a subset of the adjoining bits of a port.

completed conversion round can be accessed.

the result buffer if streaming access is configured).

Reads a pointer, pointing to a position in the group result buffer. With the pointer position, the results of all group channels of the last

With the pointer and the return value, all valid group conversion results can be accessed (the user has to take the layout of the result buffer into

round of the requested group and stores the channel values starting at the DataBufferPtr address. The group channel values are stored in ascending channel number order ( in contrast to the storage layout of

where the conversion results will be stored. The application has to ensure that the application buffer, where DataBufferPtr points to, can hold all the conversion results of the specified group. The initialization with Adc\_SetupResultBuffer is required after reset, before a group

event and calls the ECU state manager service EcuM\_SetWakeupEvent

channel.

given ICU Channel. Icu\_GetEdgeNumbers This function reads the number of counted edges. Icu\_GetInputState This function returns the status of the ICU input.

Icu\_StartSignalMeasurement This function starts the measurement of signals.

Ocu\_GetCounter Service to read the current value of the counter.

value of the counter.

Pwm\_DisableNotification Service to disable the PWM signal edge notification.

notification parameter. Pwm\_GetOutputState Service to read the internal state of the PWM output signal.

Pwm\_SetOutputToIdle Service sets the PWM output to the configured Idle state. Pwm\_SetPeriodAndDuty Service sets the period and the duty cycle of a PWM channel

Spi\_Cancel Service cancels the specified on-going sequence transmission. Spi\_GetHWUnitStatus This service returns the status of the specified SPI Hardware microcontroller peripheral.

Spi\_GetStatus Service returns the SPI Handler/Driver software module status.

Spi\_GetJobResult This service returns the last transmission result of the specified Job. Spi\_GetSequenceResult This service returns the last transmission result of the specified

Spi\_ReadIB Service for reading synchronously one or more data from an IB SPI

Spi\_SetAsyncMode Service to set the asynchronous mechanism mode for SPI busses

Spi\_SetupEB Service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.

Spi\_WriteIB Service for writing one or more data to an IB SPI Handler/Driver Channel specified by parameter.

handled asynchronously.

Handler/Driver Channel specified by parameter.

Pwm\_SetDutyCycle Service sets the duty cycle of the PWM channel.

Spi\_AsyncTransmit Service to transmit data on the SPI bus.

Sequence.

Spi\_SyncTransmit Service to transmit data on the SPI bus

Spi\_MainFunction\_Handling --

⌋ ()

Pwm\_EnableNotification Service to enable the PWM signal edge notification according to

data.

Ocu\_StartChannel Service to start an OCU channel. Ocu\_StopChannel Service to stop an OCU channel.

Port\_RefreshPortDirection Refreshes port direction. Port\_SetPinDirection Sets the port pin direction Port\_SetPinMode Sets the port pin mode.

channel.

Icu\_GetDutyCycleValues This function reads the coherent active time and period time for the

Icu\_GetTimeElapsed This function reads the elapsed Signal Low Time for the given channel.

Ocu\_SetAbsoluteThreshold Service to set the value of the channel threshold using an absolute input

Ocu\_SetPinState Service to set immediately the level of the pin associated to an OCU

Ocu\_SetRelativeThreshold Service to set the value of the channel threshold relative to the current

Icu\_GetTimestampIndex This function reads the timestamp index of the given channel. Icu\_ResetEdgeCount This function resets the value of the counted edges to zero. Icu\_SetActivationCondition This function sets the activation-edge for the given channel.

Icu\_StartTimestamp This function starts the capturing of timer values on the edges. Icu\_StopSignalMeasurement This function stops the measurement of signals of the given channel. Icu\_StopTimestamp This function stops the timestamp measurement of the given channel. Ocu\_DisableNotification This service is used to disable notifications from an OCU channel. Ocu\_EnableNotification This service is used to enable notifications from an OCU channel.

56 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-56-0"></span>**8.8.2 Optional Interfaces**

<span id="page-56-1"></span>**8.8.3 Job End Notification**

None

functionality of the I/O Hardware Abstraction.

EcuM\_SetWakeupEvent Sets the wakeup event.

Det\_ReportError Service to report development errors.

*API function Description*

This chapter defines all interfaces, which are required to fulfill an optional

57 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

«module» Adc

start conversion()

Interrupt()

Group 1: - Channel 1 - Channel 2

- Notification mechanism is activated

«Peripheral» ADC Conversion Unit

<span id="page-57-0"></span>**9 Sequence diagrams**

«module» EcuM

IoHwAb\_Init<Init\_Id>(const IoHwAb<Init\_Id>\_ConfigType\*)

IoHwAb\_GetVoltage(af\_pressure)

IoHwAb\_GetVoltage()

SetRTEEvent() IoHwAb\_ReadVoltage(af\_pressue, &buffer)) IoHwAb\_ReadVoltage()

IoHwAb\_Init<Init\_Id>()

Abstraction is the server.

«SensorActuatorHW» Sensor / Actuator Component

58 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 9-1: Sequence diagram - ADC conversion**

<span id="page-57-1"></span>**9.1 ECU-signal provided by the I/O Hardware Abstraction (example)**

The Sensor/Actuator Component asks for a new value of the af\_pressure AUTOSAR

After Adc conversion is finished, a notification coming from MCAL driver is converted

into a RTE event for the Sensor / Actuator Component. Then, it can perform a

«module» IoHwAb

> Adc\_Init(const Adc\_ConfigType\*)

> > Adc\_Init()

Adc\_ValueType

Adc\_EnableGroupNotification(Adc\_GroupType) Adc\_EnableGroupNotification()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_StartGroupConversion()

IoHwAb\_Adc\_Notification\_Group1()

Adc\_OnDemandReadChannel()

Adc\_OnDemandReadChannel(Adc\_ChannelType) :

In this example, the Sensor / Actuator Component is the client, the I/O Hardware

signal that is an ECU signal on the level of the I/O Hardware Abstraction.

synchronous read of the value present in the af\_pressure signal buffer.

This sequence diagram explains the example of chapter [7.5.2.5.](#page-32-0)

Notes:

APIs IoHwAb\_GetVoltage(af\_pressure) and

show the server port to runnable mapping.

are given only for the example.

IoHwAbReadVoltage(af\_pressure, &buffer) are not specified interfaces, and

The diagram in this example is intended to show the runnables and is not intended to

59 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

«module» Adc

Pwm\_GetCurrentPowerState()

Pwm\_PreparePowerState(PwrSts\_3)

IoHwAb\_Pwm\_NotifyReadyForPowerStateLowPowerModeA()

Pwm\_SetPowerState()

IoHwAbs\_PollForResults just indicates a periodic runnable of the IoHwAbs which checks if all notifications have been sent and, if so, activates the second phase of the power state transition: power state setting.

IoHwAb\_Adc\_NotifyReadyForPowerStateLowPowerModeA()

IoHwAb\_PollForResults()

IoHwAb\_PollForResults() IoHwAb\_EnterPowerStateLP1() Adc\_SetPowerState()

Adc\_PreparePowerState(PwrSts\_1)

IoHwAb\_PreparePowerState\_LowPowerModeA()

Adc\_GetCurrentPowerState()

<span id="page-59-0"></span>**9.2 Setting ADC and PWM in a low consumption power state as a** 

**result of a request for an application low power mode** 

«module» IoHwAb

**(example)**

RTE/SchMSwitch(char)

«module» Rte

OnEntryRunnable\_LowPowerModeA()

PeriodicTask()

PeriodicTask()

RTE/SchMSwitch(LowPowerModeA\_Transition\_End)

UpdateModePorts()

to the new power state.

«module» BswM

60 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

notification to the caller (in this case IoHwAbs) to inform it of being ready to transition

**Figure 9-2.1: asynchronous power state setting.**

The sequence diagram in Figure 9-2 refers to a power state transition, where the peripherals are configured for asynchronous power state transitions. After having received a request to prepare a power state, the peripheral´s driver issues a

AUTOSAR CP Release 4.3.0

«module» Pwm

At the moment in witch the API <MSN>\_PreparePowerState returns, the preparation process is started and runs in background, driven by the <MSN>\_Main\_PowerStateTransitionManager API.

This Callback is called by the MCAL\_B\_Main\_PowerStateTransitionManager.

The same is valid for MCAL\_A.

«module» Adc

Pwm\_GetCurrentPowerState()

Pwm\_PreparePowerState(PwrSrs\_3)

Pwm\_SetPowerState()

IoHwAb\_PreparePowerState\_LowPowerModeA() Adc\_GetCurrentPowerState()

Adc\_PreparePowerState(PwrSts\_1)

IoHwAbs\_EnterPowerStateLowPowerModeA() Adc\_SetPowerState()

In the following sequence diagram a synchronous transition is shown (the peripheral

«module» IoHwAb

is immediately ready to transition, as soon as the preparation APIs return):

OnEntryRunnable\_LowPowerModeA()

RTE/SchMSwitch(LowPowerModeA\_Transition\_End)

«module» Rte

«module» BswM

RTE/SchMSwitch()

UpdateModePorts()

61 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

**Figure 9-3.2: synchronous power state setting.**

AUTOSAR CP Release 4.3.0

«module» Pwm

At the moment the <MSN>\_PreparePowerTransition APIs return, the preparation is completed and the peripherals are ready to be set in the new power state.

<span id="page-61-0"></span>**10 Configuration specification**

<span id="page-61-1"></span>vendor specific parameters.

**10.1Published Information**

The I/O Hardware Abstraction has no standardized configuration parameters and is therefore not part of the AUTOSAR ECU-C Parameter Definition. All parameters are

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

62 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -

<span id="page-62-0"></span>**11 Not applicable requirements**

**[SWS\_IoHwAb\_00145]** ⌈These requirements are not applicable to this

specification.⌋ (SRS\_BSW\_00300, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00424, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00439, SRS\_BSW\_00005, SRS\_BSW\_00007, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169, SRS\_SPAL\_12263, SRS\_SPAL\_12264, SRS\_SPAL\_12265, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_00157)

63 of 63 Document ID 047: AUTOSAR\_SWS\_IOHardwareAbstraction - AUTOSAR confidential -