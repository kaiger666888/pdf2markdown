Support of harmonized logging Reserved Log Context IDs for the

Update "Applies to" information for

 Fix wording of some requirements to comply with common wording rules

Changed Document Status from

Requirement to provide Logging

--Migration of document to standard

Fix references to RS\_Main

some requirements

No content changes

Final to published

No content changes

Information added

Editorial changes

No content changes

No content changes

"Foundation"--

framework

1 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**Document Change History**

**Document Title** Requirements on Log and

Trace

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R22-11

**Document Identification No** 350

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2019-03-29 1.5.1 AUTOSAR

2018-10-31 1.5.0 AUTOSAR

2018-03-29 1.4.0 AUTOSAR

2017-12-08 1.3.0 AUTOSAR

2017-10-27 1.2.0 AUTOSAR

"RS\_BSWAndRTEFeatures" into

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

2 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**Document Change History**

Editorial changes

Editorial changes

"RS\_Features Editorial changes

Traceability of

Initial release

Renamed

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

3 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

4 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

1 Scope of Document [..............................................................................................5](#page-4-0)

2 [Conventions to be used........................................................................................6](#page-5-0)

3 Acronyms and abbreviations [................................................................................7](#page-6-0)

4 Functional Overview [.............................................................................................9](#page-8-0)

5 [Requirements Specification................................................................................10](#page-9-0)

5.1 [Requirements Tracing...................................................................................10](#page-9-1) 5.2 [Functional Requirements..............................................................................11](#page-10-0) 5.2.1 [Log and trace interfaces............................................................................11](#page-10-1) 5.2.2 Format of log and trace message [.............................................................18](#page-17-0) 5.2.3 Transport interfaces [..................................................................................23](#page-22-0) 5.2.4 Operational function [..................................................................................26](#page-25-0) 5.3 Non functional Requirements [.......................................................................28](#page-27-0) 5.3.1 [\[RS\\_LT\\_00041\] LT shall be a central software component for the log](#page-27-1) 

5.3.2 [\[RS\\_LT\\_00042\] The Log and trace SW component shall be part of the](#page-27-2) 

6 [References..........................................................................................................29](#page-28-0)

and trace functionality. [..............................................................................28](#page-27-1)

system during production phase. [..............................................................28](#page-27-2)

**Table of Contents**

5 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

This following specification defines the functional and non-functional requirements of

The LT component is new to AUTOSAR since Release 4.0 for Classic Platform. The existing component DET provides only a minimal interface for Error Tracing and do

The transport layer of the communication over the LT communication module

<span id="page-4-0"></span>**1 Scope of Document**

Log and Trace (LT) for AUTOSAR.

not specify how trace data is stored.

The interface to Applications

The configuration of LT

The focus is NOT to specify:

The focus of this document is to specify the requirements for:

The transmission format of the log and trace messages

 The storage format of the log and trace messages The internal interface to the LT communication module

The interface to RTE/VFB / ARA:C0M Tracing

The interface of LT to other BSW modules / Functional Clasters

6 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

<span id="page-5-0"></span>**2 Conventions to be used**

Internet Engineering Task Force IETF).

this document are to be interpreted as:

of the specification.

provides.)

prohibition of the specification.

of the specification due to legal issues.

specified in [5].

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

7 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

of LT.

ECU ID ECU ID is the name of each ECU.

Log and trace message A log and trace message contains all data and options to

User The user of LT is the programmer of the software, which uses

Log The user generates log messages on demand. Each time the

Trace Trace messages can be generated by instrumentation of the

Session ID Session ID is the identification number of a log or trace

module-number as Session ID.

Application ID Application ID is a short name of the Application/BSW

Context ID Context ID is a user defined ID to group log and trace

Message ID Messaged ID is the ID to characterize the information, which

Log and trace level A log level defines a classification for the severity grade of a

and trace message.

log message.

should be send.

value changes, he adds an API call to LT.

specify a log and trace event in a software.

the LT API to generate log and trace messages.

user wants to show some information about state changes or

code (e.g. VFB traces). The instrumented code calls the API

session. If an Application is instantiated several times the log

module. It identifies the Application/BSW module in the log

distinguish functionality. Each Application ID can own several Context IDs. Context ID's are grouped by Application ID's.

The identification of the source of a log and trace message is

is transported by the message itself. A Message ID identifies a log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used

The trace status provides information if a trace message

messages produced by an Application/BSW module to

Context IDs shall be unique within an Application ID.

done with a pair of Application ID and Context ID.

for characterizing the payload of a message.

sessions get a new Session ID. A Application can have several log or trace sessions. A BSW module uses the

**Abbreviation / Acronym: Description:**

8 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

Time Each log and trace message may contain a time attribute.

since the start of the ECU.

External client An external client is a tool, which can be run on a PC or

LT communication module.

The time attribute is a free defined time-value. It is the time

another ECU, which is connected to LT over DCM or over the

9 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

<span id="page-8-0"></span>**4 Functional Overview**

LT provides the following functionalities:

Logging

Tracing

Control

Generic

Timestamps

messages.

Application communication tracing

LT provides a generic Logging and Tracing functionality for Application's and other modules. Main focuses of this document are to specify the container, how data is

> o Logging of errors, warnings and info messages from AUTOSAR Application's, providing a standardized AUTOSAR interface

o Log messages from DET ([4]) (Classic Platform) o Log messages from DEM (Classic Platform)

o Enable/disable individual log and trace messages o Control trace levels individually by back channel

o LT available during debugging and production phase

In addition, the following functionalities are provided for the Adaptive Platform:

without any needed intervention from the application.

further interaction of the applications being necessary.

o Access over standard diagnosis or platform specific test interface o Security mechanisms to prevent misuse in production phase

o In case a timestamp is required, the Log & Trace module provides the possibility of time-stamping both the logging as well as the tracing

o Such timestamping is handled directly by the Log & Trace module,

o The Log & Trace module is capable of handling the tracing of the communication flow between multiple Adaptive Applications without

o Trace RTE/VFB ([2]) (Classic Platform)

o Gather all log and trace messages from all AUTOSAR Application's in a centralized AUTOSAR service component (LT). See [3] for an overview.

buffered locally and exported over a communication interface.

RS\_LT\_00001, RS\_LT\_00003, RS\_LT\_00004, RS\_LT\_00005, RS\_LT\_00006, RS\_LT\_00007, RS\_LT\_00008, RS\_LT\_00009, RS\_LT\_00010, RS\_LT\_00011, RS\_LT\_00012, RS\_LT\_00013, RS\_LT\_00014, RS\_LT\_00016, RS\_LT\_00017, RS\_LT\_00018, RS\_LT\_00019, RS\_LT\_00020, RS\_LT\_00021, RS\_LT\_00023, RS\_LT\_00024, RS\_LT\_00025, RS\_LT\_00026, RS\_LT\_00030, RS\_LT\_00032, RS\_LT\_00033, RS\_LT\_00034, RS\_LT\_00035, RS\_LT\_00036, RS\_LT\_00038, RS\_LT\_00039, RS\_LT\_00040, RS\_LT\_00041,

RS\_LT\_00043, RS\_LT\_00044, RS\_LT\_00045, RS\_LT\_00046, RS\_LT\_00051, RS\_LT\_00052

RS\_LT\_00001, RS\_LT\_00002, RS\_LT\_00003, RS\_LT\_00004, RS\_LT\_00005, RS\_LT\_00006, RS\_LT\_00007, RS\_LT\_00008, RS\_LT\_00009, RS\_LT\_00010, RS\_LT\_00011, RS\_LT\_00012, RS\_LT\_00013, RS\_LT\_00014, RS\_LT\_00016, RS\_LT\_00017, RS\_LT\_00018, RS\_LT\_00019, RS\_LT\_00020, RS\_LT\_00021, RS\_LT\_00023, RS\_LT\_00024, RS\_LT\_00025, RS\_LT\_00026, RS\_LT\_00028, RS\_LT\_00029, RS\_LT\_00030, RS\_LT\_00031, RS\_LT\_00032, RS\_LT\_00033, RS\_LT\_00034, RS\_LT\_00035, RS\_LT\_00036, RS\_LT\_00037, RS\_LT\_00038, RS\_LT\_00039, RS\_LT\_00040, RS\_LT\_00041, RS\_LT\_00056,

RS\_LT\_00047, RS\_LT\_00048, RS\_LT\_00049,

RS\_LT\_00002, RS\_LT\_00003, RS\_LT\_00035

RS\_LT\_00050, RS\_LT\_00057

RS\_LT\_00056, RS\_LT\_00058

RS\_LT\_00013, RS\_LT\_00014

RS\_LT\_00029

RS\_LT\_00058

RS\_LT\_00016

10 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

<span id="page-9-0"></span>**5 Requirements Specification** 

The following table references the requirements specified in [6] and links to the

**Requirement Description Satisfied by**

RS\_Main\_00010 Safety Mechanisms RS\_LT\_00013, RS\_LT\_00014

<span id="page-9-1"></span>**5.1 Requirements Tracing**

RS\_Main\_00011 Mechanisms for Reliable Systems

RS\_Main\_00060 Standardized Application

RS\_Main\_00100 AUTOSAR shall provide

RS\_Main\_00170 AUTOSAR shall provide

RS\_Main\_00260 Runtime Diagnostics Means

RS\_Main\_00400 AUTOSAR shall provide a

RS\_Main\_00420 AUTOSAR shall use

RS\_Main\_00430 AUTOSAR shall support

layered software architecture

established software standards and consolidate de-facto standards for basic software functionality

established automotive communication standards

Software

and services

Communication Interface

secure access to ECU data

standardized Basic

fulfillment of these.

11 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Use Case:* Getting internal information of an application, e.g.: Variable values, the current internal state of a state machine and other information.

RS\_Main\_00440 AUTOSAR shall

standardize access to non-

RS\_Main\_00491 Function Monitoring RS\_LT\_00042

naming conventions

RS\_LT\_00039

**5.2.1.1.1 [RS\_LT\_00047] Logging shall support initialization and registration.**

source of logging information.

additional information.

themselves.

*Description:* Logging shall support to initialize the logging framework and to register the

*Rationale:* To be able to filter and associate logging information with the origin, it is

**5.2.1.1.2 [RS\_LT\_00048] Logging shall enable applications to provide meta** 

*Rationale:* Being able to identify the origin of generated logging information.

*Use Case:* Sort, filter and associate received logging information.

*Description:* Logging shall enable applications to provide additional information about

**5.2.1.1.3 [RS\_LT\_00049] Logging shall enable applications to provide Logging** 

*Description:* Logging shall enable applications to provide logging information. The logging

going on internally of an application.

information shall include information about its severity. *Rationale:* While developing applications, it is important to get additional information what is

*Use Case:* Associate logging information with the origin, apply filter settings and provide

RS\_LT\_00022, RS\_LT\_00027

necessary that applications register themselves at the logging framework.

volatile memory

RS\_Main\_00500 AUTOSAR shall provide

<span id="page-10-0"></span>**5.2 Functional Requirements**

<span id="page-10-1"></span>**5.2.1 Log and trace interfaces**

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

**information.**

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

**Information.**

*Type:* Valid

⌋(RS\_Main\_00400)

⌋(RS\_Main\_00400)

**5.2.1.1 Generic**

⌈

⌈

⌈

12 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Description:* Logging framework shall provide early logging possibility. The API shall be able to

*Rationale:* Calling the initialization procedure at earliest is possible when the program

handle log message attempts as well as creating new log contexts instances before

the main initialization phase of the Logging back-end was accomplished.

code is executed within the main event loop. Before that, applications might create global/static objects which constructors might already log useful

**5.2.1.1.4 [RS\_LT\_00057] Logging shall enable tracing of communication between** 

*Rationale:* More and more applications are integrated on one ECU. As a consequence, the

**5.2.1.1.5 [RS\_LT\_00050] Logging shall support grouping of Logging Information.**

**5.2.1.1.6 [RS\_LT\_00051] Logging shall allow to select the destination of logging** 

*Description:* Logging shall allow to select the destination of the provided logging information. *Rationale:* There are different possibilities where the logging information can be stored. *Use Case:* Forward logging information to the console, to the file system or to send it via the

*Description:* Logging shall support to logically group logging information. *Rationale:* Cluster logging information which logically belongs together. *Use Case:* Associate or filter all logging information which belongs together.

communication bus.

**5.2.1.1.7 [RS\_LT\_00052] Logging shall provide early logging capabilities.**

communication between applications is done locally and not over an external

*Description:* It shall be possible to trace the communication between applications.

traceable bus like CAN. *Use Case:* Trace the communication between applications.

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

**applications.**

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

**information.**

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_Main\_00400)

⌋(RS\_Main\_00400)

⌋(RS\_Main\_00060)

⌋(RS\_Main\_00400)

⌈

⌈

⌈

⌈

information. Since global/static object are instantiated before the main event loop enters, the Logging framework **must** support calls to all its interfaces without crashing. Ideally it **shall** buffer log attempts (an unspecified amount) and statically created log context instances and process them ASAP after the

messages from several sources, like Applications, some BSW modules and the RTE. These messages may be transmitted over a communication

Log and trace is a debugging mechanism needed by a lot of ECU's. A log and trace module shall provide a mechanism to gather log and trace messages from several sources. The log and trace module buffers the log and trace entries if necessary and shall have a connection to an external

using some internal or external debugging interfaces. The format of the logging content also differs from ECU to ECU. When testing several ECU's, many different tools and parsers are needed to get the right information out of the logs. A standard Diagnostic Logging Component with standardized logging content may help to reduce the testing efforts and enable new automated testing mechanisms. Also the number of tools could be reduced

Advanced Diagnostic Tracing, optional over telematic services

trace. Some examples of the information stored in a log or trace message are the source, the context and the timestamp of the message to be able to

initialization phase.

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type* Valid

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00060)

⌈

⌈

*Use Case:* Create log contexts and/or initiate log messages before initialization phase of the Logging back-end was accomplished.

**5.2.1.1.8 [RS\_LT\_00001] The LT shall transmit log and trace messages from several sources over a communication interface to a receiving external client.**

*Description:* The LT module shall be a BSW module. It shall receive log and trace

*Rationale:* Each Tier1 uses its own mechanisms to provide such a logging interface,

by a standard logging content and protocol.

 Functional Testing Test Automation Test against models Driver intensive tests

interface to an external client.

client.

*Use Case:* Development support

13 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**5.2.1.1.9 [RS\_LT\_00002] All log and trace messages sent by an ECU shall have a** 

**standardized transmission format and a standardized storage format.**

*Description:* A specified format shall be defined, which covers all requirements of log and

14 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**5.2.1.2.3 [RS\_LT\_00044] Logging shall be able to handle raw buffer content as** 

filter the log and trace messages.

interpret the incoming data.

client

client

*Use Case:* Applications sends a log message

*Applies to:* FO *Dependencies:* -- *Supporting Material:* see [\[1\]](#page-28-1)

*Type:* Valid

*Applies to:* CP, AP *Dependencies:* -- *Supporting Material:* see [\[1\]](#page-28-1)

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**logging information.**

⌋(RS\_Main\_00060)

⌈

⌈

⌈

⌋(RS\_Main\_00260, RS\_Main\_00420)

**5.2.1.2 Interface for Applications**

**messages to the LT module.**

*Rationale:* Since logging and tracing is an important mechanism for testability and

**5.2.1.2.1 [RS\_LT\_00003] Applications shall have the possibility to send log or trace** 

*Description:* LT shall offer a generic interface for Applications independent from the type

Tracing or logging messages from Applications

*Rationale:* To reduce the amount of interfaces a generic and message independent

**5.2.1.2.2 [RS\_LT\_00043] Logging shall provide an interface for logging information.**

*Description:* Logging shall provide interfaces for applications to forward its logging

*Rationale:* Forward logging information to the logging framework.

information, including the associated severity level.

(e.g. store it locally or forward it to the communication bus).

*Use Case:* Forward logging information to a logging framework for further processing

of log and trace message.

*Use Case:* Interfacing Application with LT module

⌋(RS\_Main\_00260, RS\_Main\_00420, RS\_Main\_00011)

interface may be implemented.

proofing product quality, it is necessary to standardize the transmitted and stored data format. This is important for archiving, comparing and analyzing of log or trace messages. Also it may be possible to build common tools to

LT sends the message over an interface to a data storing external

The stored data of different ECU's are interpreted by the external

 Log and trace messages from different ECU's can be merged to understand relationship of behavior from distributed functionality

15 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Description:* Logging shall support to provide the content of a raw buffer as logging

*Rationale:* The original content of a buffer might be of interest for developing purpose.

**5.2.1.2.4 [RS\_LT\_00045] Logging shall enable applications to check the current** 

the underlying logging framework. *Use Case:* Avoidance of unnecessary CPU and/or memory consumption.

the hexadecimal or binary system.

*Use Case:* Providing logging information as hexadecimal value or as binary value.

decimal value.

actual configuration. *Use Case:* Control of the log levels and of the trace status

*Description:* Logging shall provide the possibility for applications to check the current active

*Rationale:* To avoid unnecessary CPU and/or memory consumption, which is needed for the

**5.2.1.2.5 [RS\_LT\_00046] Logging shall provide conversion functions for hexadecimal** 

*Description:* Logging shall provide the possibility for applications to convert decimal values into

*Rationale:* Provide some debug information as a hexadecimal or as a binary value, instead of a

**5.2.1.2.6 [RS\_LT\_00004] The LT shall provide the actual set of log levels and the trace** 

*Description:* Application shall be aware of its log levels and trace status in order not to

*Rationale:* The generation of unnecessary load on the communication interface and for

generate unnecessary log and trace messages. Log level and trace status should be checked by the Applications before sending the messages.

the system has to be avoided. The LT shall provide information about the

generation of logging information, applications shall have the possibility to first check whether or not its created logging information will be filtered out anyway by

information.

severity level.

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

**severity level.**

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Applies to:* FO

**status to an Application.**

⌋(RS\_Main\_00060)

**and binary values.**

⌋(RS\_Main\_00060)

⌋(RS\_Main\_00060)

⌈

⌈

⌈

*Use Case:* Get the exact raw data which is located in the memory.

16 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Use Case:* A Application or BSW module sets an DTC in the DEM. The DEM

efficient and gives a correct picture of a failure situation.

*Rationale:* It may be possible to get an overview of all error messages in an ECU. It

may be possible to set them in the correct context with the error events reported by DEM. This makes an analysis of the reported errors more

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

**5.2.1.3 DET trace interface**

*Type* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

**5.2.1.4 DEM trace interface**

*Type* Valid

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌈

⌈

⌈

*Use Case:*

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

**5.2.1.2.7 [RS\_LT\_00005] For each Application the interface to LT shall be configured.**

*Description:* The generation of the LT interface of each Application shall be enabled by

*Rationale:* Only the configured interfaces to the Applications, which are using log and

the configuration.

trace, shall be generated.

**5.2.1.3.1 [RS\_LT\_00006] Trace events from errors generated by BSW and Applications shall be forwarded to the LT module.**

LT module.

*Description:* The DET receives trace events from errors generated by BSW and

may be forwarded to the LT module.

**5.2.1.4.1 [RS\_LT\_00007] The DEM shall forward error events to the LT module.**

*Description:* The DEM may forward error events to the LT module.

*Rationale:* To have an overview of all log, trace and error messages and to set all of

*Use Case:* In a debugging scenario, an Application or BSW Module uses the

message and sends it to the external client

Applications during debugging time. These events may be forwarded to the

them in the correct context, it is important to have all these messages and events in one list. Also it is not practicable to use more than one mechanism to report errors, logs and traces to an external client. So all these sources

> DET interface to trace an error. This error is forwarded by the DET module to the LT module. The LT turns these events into a log

forwards this event to the LT. The LT turns these events in the LT format and sends it over a communication interface to a LT external

consequence the communication between Application is done locally and not over an external traceable bus like CAN or Flexray. It is important to trace

client.

*Description:* RTE shall provide the possibility to trace the VFB.

*Use Case:* Trace of VFB interface

calls.

is needed. *Use Case:* Turning all tracing events for LT off

**5.2.1.5.1 [RS\_LT\_00008] RTE shall provide an interface for LT to trace RTE/VFB calls.**

*Rationale:* In the future more and more Applications will be integrated in one ECU. As a

Access to VFB for advanced diagnostic services

module shall implement the handling of the RTE/VFB trace events.

trace all function calls to the Applications except the RTE system function

the internal communication over RTE/VFB.

**5.2.1.5.2 [RS\_LT\_00009] The LT shall implement an interface to trace the RTE/VFB.**

*Description:* VFB-Tracing shall be provided to the RTE generation system. The LT

*Rationale:* To understand the communication between the Applications it is important to

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋(RS\_Main\_00260, RS\_Main\_00011)

**5.2.1.5 RTE/VFB trace interface**

*Type* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Applies to:* CP *Dependencies:* -- *Supporting Material:* --

**tracing.**

*Type:* valid

*Applies to:* CP

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

17 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

Turning all tracing events for LT on

**5.2.1.5.3 [RS\_LT\_00010] A global switch shall be defined to switch on and off the RTE** 

*Description:* There shall be a global switch to turn on and off the RTE tracing of LT at

*Rationale:* To have a high level activation for all RTE tracing messages a global switch

configuration time and at run time.

18 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Rationale:* LT shall not care about the under laying transport protocol. LT shall define

*Description:* The log and trace messages shall be packet oriented. Each packet shall have one or several headers and a payload.

*Dependencies:* -- *Supporting Material:* --

**events.**

*Type:* Valid

*Use Case:* -- *Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_Main\_00260, RS\_Main\_00011)

<span id="page-17-0"></span>**5.2.2 Format of log and trace message**

*Applies to:*

⌈

⌈

⌈

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

**communication mechanism.**

exiting.

**5.2.1.5.4 [RS\_LT\_00011] The LT shall implement the handling of the RTE/VFB trace** 

*Description:* The LT may implement the handling of the RTE/VFB trace events.

trace the function calls of an Application.

**5.2.1.5.5 [RS\_LT\_00012] LT shall provide a solution to trace events linked to implicit** 

*Description:* LT may provide a solution to trace events linked to implicit communication

*Rationale:* From the point of view of an Application no extra routine for receiving or

invocation and termination.

sending/receiving is called.

*Use Case:* Tracing implicit communication of Applications

**5.2.2.1 [RS\_LT\_00013] The transmitted data shall be packetized.**

Application or BSW.

mechanism. The implicit communication may be traced at runnable

The RTE manages the copying of the data before invocation and after

The headers may be used for identifying, filtering and classifying the log and trace message. The payload shall contain the parameters given from the

sending signals (Sender Receiver Communication) with implicit

*Rationale:* To understand the communication between the Applications it is important to

individually.

The groups may be configured at configuration time and the events may be assigned to one group. At run time the log level of each group can be set

19 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

the log or trace message format.

⌋(RS\_Main\_00260, RS\_Main\_00011, RS\_Main\_00100, RS\_Main\_00010)

⌋(RS\_Main\_00260, RS\_Main\_00011, RS\_Main\_00100, RS\_Main\_00010)

**5.2.2.3 [RS\_LT\_00016] The format shall deal with Big and Little Endianess.**

*Description:* The Endian format shall be considered in the message specification. The

*Rationale:* Big and Little Endianess of data representation has mixed occurrences in

**5.2.2.4 [RS\_LT\_00017] Each log and trace message shall contain a timestamp,** 

*Description:* Each log and trace message may contain a timestamp, which shall be added

*Rationale:* For comparing and analyzing complex systems a timestamp is important. The time shall be in a defined granularity.

**which will be added to the message during reception of the message in** 

to the message during reception of the message in the LT module.

corresponding format of the ECU.

message shall signal which Endianess mode is actually used.

reduce CPU load it shall be possible to transport the data in the

automotive ECUs. The message format shall be able to deal with both. To

*Description:* The log and trace messages shall be in binary format. This is necessary for reducing the bandwidth and the CPU consumption. *Rationale:* Scope of the LT component is to log and trace events without perturbing the

reduced by using a binary format for the protocol.

ECU behavior. CPU consumption and bandwidth occupation may be

**5.2.2.2 [RS\_LT\_00014] The transport format shall be binary.**

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material* --

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

**the LT module.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

*Type:* Valid

*Use Case:* -- *Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Use Case:* Marker for format

⌋(RS\_Main\_00260, RS\_Main\_00011, RS\_Main\_00430)

⌈

⌈

⌈

20 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Description:* There shall be additional parameters describing the group of the log and

**5.2.2.8 [RS\_LT\_00021] There shall be a logical grouping for log messages by** 

**5.2.2.5 [RS\_LT\_00018] A global message counter shall be implemented, to** 

set the counter in the message.

network loss).

*Description:* Every time a message from an Application is received by the LT module or

*Rationale:* It is important to know if a message is lost. A receiving external client may

**5.2.2.6 [RS\_LT\_00019] For each log message, a log level shall be provided.**

*Description:* Log levels shall be for example error, fatal, debug, information or verbose.

**5.2.2.7 [RS\_LT\_00020] The log and trace message shall contain a parameter, which represents the source of the log and trace message.**

*Description:* The log and trace message may contain a parameter, which represents the

defined argument value) which was used to send the message from

*Rationale:* The source can be identified by the Session ID of the port interface (port

source of the log and trace message.

Application to LT.

trace message.

other software module, it shall increment its global messages counter and

then detect if messages are lost (e.g.because of a buffer overflow in LT or

**detect messages loss.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

**using different identifiers.**

*Rationale:* Standard for logging tools

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌈

21 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Rationale:* Identifying some logically groups of log and trace to define some filtering

*Description:* Each ECU may have its unique ECU ID, which may be a parameter of each

*Rationale:* An external client receives tracing from different ECU's so it's important to

**5.2.2.10 [RS\_LT\_00023] The payload shall transport the parameters of a log** 

*Description:* In the payload the parameters of each log and trace message from the

**5.2.2.11 [RS\_LT\_00024] It shall be possible to transmit the parameters in a** 

*Description:* In most cases the parameter shall be transmitted in the raw format. This

*Rationale:* The non-verbose mode is for saving memory and bandwidth, because on the

the transmitted parameters.

*Use Case:* Interpreting binary data

Application shall be transported. It may be possible to transport more than

means that a separate file shall be provided containing the information about

ECU only the ID's of the log and trace messages shall be stored.

action on the external client.

**5.2.2.9 [RS\_LT\_00022] Each ECU shall have its unique ECU ID.**

log and trace message.

know the source. *Use Case:* Distinguish tracing from different ECU's

one parameter.

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Rationale:* -- *Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00500)

⌈

⌈

⌈

⌋(RS\_Main\_00260, RS\_Main\_00011)

**and trace message.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

**raw format.**

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00260, RS\_Main\_00011)

22 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**unique Message ID significant for identifying the source of the tracing.**

**5.2.2.15 [RS\_LT\_00027] Each message in non-verbose mode shall have a** 

**5.2.2.12 [RS\_LT\_00056] There shall be the possibility to transmit the** 

**description).**

*Type:* valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00260, RS\_Main\_00011)

**trace messages.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌋(RS\_Main\_00260, RS\_Main\_00011)

**by an extra file.**

*Type:* valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

case.

*Use Case:* Interpreting binary data

⌈

⌈

⌈

⌈

**parameters with additional information about themselves (self-**

*Description:* The log and trace messages shall contain a description of the parameters in

*Rationale:* In the verbose mode all parameters of the payload contain a self-description

information (e.g. variable name, unit, etc).

**5.2.2.13 [RS\_LT\_00025] It shall be possible to transmit ASCII text in log or** 

*Description:* Because log and trace messages often consists of texts, there shall be the

*Rationale:* In small ECU strings can not be stored because of their memory usage. For

**5.2.2.14 [RS\_LT\_00026] The data in non-verbose mode shall be described** 

*Description:* The data in non-verbose mode need to be described by an extra file. This file

*Rationale:* In small ECUs memory is very limited, so temporarily buffered data shall be

this reasons these strings may be replaced by a message ID.

verbose – non-verbose mode).

may be in a XML format.

very small.

verbose mode. No additional description file needs to be provided in this

possibility to transmit text strings. It may be possible to replace the given text by an ID which may be replaced by the text in the external client (Compare

of their own type (e.g. integer/float, bit length) and some additional

23 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Description:* Each message may have a unique identifier significant for identifying the

*Rationale:* Easy identifying the right information in the log and trace message is very important. Unique message IDs helps doing this.

**5.2.3.1.1 [RS\_LT\_00028] A control message shall be implemented to permit the** 

*Description:* A control message shall be implemented to permit the external client to

*Rationale:* The log and trace time information may enable a user to understand what

*Use Case:* An external client is able to synchronize packet reception from

**5.2.3.1.2 [RS\_LT\_00029] A protection against unauthorized access in production** 

module for testing phase permanently.

avoid misuse.

*Description:* In production phase, the communication module (see RS\_LT\_00034) shall

*Rationale:* Only authorized accesses to LT shall be allowed during production phase to

be disabled by default. In production phase LT shall use the security mechanisms provided by DCM to handle the access to the log and trace messages. A mechanism shall be implemented to enable the communication

different sources

calculated

**external client to evaluate the round trip time.**

the developing phase and shall be unique for a given ECU.

source of the tracing. The ID of a specific message shall be permanent over

evaluate the round trip time. The external client shall use this message to synchronize the individual log and trace messages from the different ECUs.

happens if there is a correlation among the recorded events. It is important

For every message from several ECUs a global time line can be

to be able to refer all the events logged to an absolute time scale.

 A round trip time calculation for each ECU is done In each message the ECUs local time is transmitted

*Type:* Valid

*Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

<span id="page-22-0"></span>**5.2.3 Transport interfaces**

*Type:* valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

**phase shall be provided.**

*Use Case:* Avoid LT misuse

⌋(RS\_Main\_00170, RS\_Main\_00260)

⌋(RS\_Main\_00260)

⌋(RS\_Main\_00500)

**5.2.3.1 Generic**

⌈

⌈

24 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**5.2.3.1.6 [RS\_LT\_00033] A list of all log and trace sources of an ECU shall be** 

**5.2.3.1.3 [RS\_LT\_00030] Logging shall be able to monitor and shape the amount of LT**

*Description:* LT may shape the traffic bandwidth depending on which transport interface

Bandwidth configuration has to be permitted

*Rationale:* Since LT shall be used also in production phase, it is important that the

*Description:* LT shall be configurable at runtime. LT shall have for this propose runtime

*Rationale:* To adapt LT behavior to ECU and network resources it is important to have

**5.2.3.1.5 [RS\_LT\_00032] A protocol shall be implemented to be able to set and query the trace status and log levels of log and trace sources of each ECU.**

*Description:* LT shall support control messages to set the trace status and log level of

Set the level of the log messages generated by different sources of

*Use Case:* Enabling/disabling trace and log messages at different levels.

each source of each ECU.

each ECU.

the capability of configuring it. *Use Case:* Changing default levels with storing in NVRAM Query LT state

over with some control .mechanism triggered remotely.

configurable variables which are initialized with the corresponding configuration parameters. It shall be possible to query the LT runtime configuration. The configuration variables shall be writeable and readable

network and the ECU resources.

*Use Case:* Bandwidth occupation has to be controlled

**5.2.3.1.4 [RS\_LT\_00031] The LT shall be configurable at runtime.**

is used for communication. The traffic shaping shall be done at runtime.

traffic produced by the LT component will not cause an overload of the

**log and trace events.**

*Type:* Valid

*Applies to:* FO, AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Rationale:* --

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00260, RS\_Main\_00011)

**accessible from the external client.**

⌋(RS\_Main\_00260)

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌈

⌈

⌈

25 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

*Description:* It shall be possible to get a list of all Application IDs and context IDs with

log messages shall register to the LT module. *Rationale:* Users need to know what information can be traced or logged in order to

*Use Case:* Log messages from different ECU's can be merged to understand

**5.2.3.2.1 [RS\_LT\_00034] LT shall support a generic API for communicating over a LT**

*Description:* At debugging phase a communication interface with a high bandwidth is

**5.2.3.3.1 [RS\_LT\_00035] The DCM shall provide an interface for LT to transport log** 

*Description:* DCM shall provide an interface for LT to send and receive data over the

control messages for LT are received.

data shall be limited, see RS\_LT\_00030. *Rationale:* LT needs an interface to send log and trace message out of the ECU. DCM

communication interface.

**and trace messages over a diagnostic session.**

secured session control.

monitor ECU activity.

ECU.

corresponding trace status and log levels which are registered to the LT module.Each Application or BSW module which wants to produce trace or

relationship of behavior from distributed Applications.

needed. This communication interface is out of scope of the AUTOSAR specification. To use this communication interface with LT a generic API shall be defined. The user shall be able to implement a board specific

diagnostic service. Log and trace messages are sent over this service and

ECU is limited, these messages shall be sent when they occur.

provides a bus independent access to the ECU over standardized diagnostics. This is available during production phase and provides a

Because log and trace messages are event triggered and the storage on the

As diagnostic services can only send a small amount of data, the amount of

communication module to communicate over a board specific

Set the level of the tracing generated by different sources of each

⌈

⌈

⌈

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Rationale:* -- *Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋( RS\_Main\_00260, RS\_Main\_00011)

**5.2.3.3 DCM transport interface**

*Type:* Valid

⌋(RS\_Main\_00260, RS\_Main\_00011)

**5.2.3.2 Communication interface**

**communication module.**

As diagnostic services can only send a small amount of data, the amount of

Advanced Diagnostic Tracing, optional over telematic services

be a standard C-initialized buffer which shall be read out after init of LT.

to other BSW modules also before the complete initialization of all BSW

log and trace message is connected, log and trace messages shall be stored locally in a memory buffer. The size of the buffer shall be set at configuration

connected, the LT shall store some messages to be dumped as soon as

data shall be limited, see RS\_LT\_00030. For higher bandwidth the

communication module shall be used, see RS\_LT\_00034.

*Use Case:* Transmitting log and trace message during a diagnostic session

**5.2.4.1.1 [RS\_LT\_00036] The LT shall provide a buffer for storing log and trace** 

**5.2.4.2.1 [RS\_LT\_00037] There shall be a buffer to store log and trace message** 

*Description:* If the communication module is not enabled or no external client for dumping

*Rationale:* To prevent a lack of communication e.g. at startup or if no external client is

communication channel is available.

No communication available

*Description:* The LT may provide a buffer for storing log and trace messages. This may

*Rationale:* This requirement shall guarantee that the LT module can provide its services

*Applies to:* CP

*Supporting Material:* --

⌈

⌈

<span id="page-25-0"></span>**5.2.4 Operational function**

*Type:* Valid

*Applies to:* FO

*Supporting Material:* --

**5.2.4.2 Normal operation**

**locally.**

*Type:* Valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00260)

*Dependencies:* RS\_LT\_00052

⌋(RS\_Main\_00260, RS\_Main\_00011)

**5.2.4.1 Initialization and shutdown**

*Dependencies:* RS\_LT\_00030, RS\_LT\_00034

**messages before initialization.**

modules.

time.

*Use Case:* ECU startup

*Use Case:* Logging is available at startup phase

⌋(RS\_Main\_00260, RS\_Main\_00420, RS\_Main\_00011)

26 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

27 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**5.2.4.2.2 [RS\_LT\_00038] A mechanism shall be implemented to be able to set the** 

*Description:* LT shall permit to turn off or on traces or to set log levels for registered Application IDs and context IDs at runtime. *Rationale:* To gain efficiency in bandwidth and ECU resource usage a mechanism shall

**5.2.4.2.3 [RS\_LT\_00039] The LT shall provide the possibility to store configuration** 

*Rationale:* The LT can be configured at runtime. L&T configuration data has to be

**5.2.4.2.4 [RS\_LT\_00040] The LT component shall be able to filter log and trace** 

communication module.

*Description:* In order to adapt network traffic to bandwidth availability, the LT component

distinguish messages by different log and trace levels.

messages temporarily and communication over DCM or the LT

*Use Case:* Enabling/disabling trace status and log levels.

*Description:* Log and Trace configuration shall be stored persistent.

**each Application.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

**data in a persistent way.**

same.

⌋(RS\_Main\_00260, RS\_Main\_00011, RS\_Main\_00440)

*Type:* valid

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

**messages.**

*Type:* valid

*Rationale:* -- *Use Case:* -- *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00260, RS\_Main\_00011)

⌈

⌈

⌈

**trace status and log levels of registered Application IDs and context IDs of** 

be provided to tune the transmission from Applications to LT.

The LT module shall provide some control variables which represent the actual log levels and trace status of the Applications and contexts.

stored to guarantee that at every startup the configuration would be the

may be able to filter log and trace messages. A policy shall be defined to

The configuration of the filter level may be different for storing log and trace

28 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

**5.2.4.2.5 [RS\_LT\_00058] AUTOSAR Log and Trace shall support harmonized logging.**

*Description:* AUTOSAR shall define globally usable log messages with a unique ID that

*Use Case:* The application and e.g. UCM might both report a communication problem

<span id="page-27-1"></span>**5.3.1 [RS\_LT\_00041] LT shall be a central software component for the log and** 

*Description:* Only one SW module per ECU shall gather the log and trace messages

<span id="page-27-2"></span>**5.3.2 [RS\_LT\_00042] The Log and trace SW component shall be part of the** 

*Description:* The Log and trace SW component shall be part of the system during

Advanced remote diagnosis

production phase. It is needed for use cases like test drives and remote

*Rationale:* To ensure that similar things are logged in a similar way.

using ara::com.

can be used by all software parts (system software, AUTOSAR functional clusters and other basic software, application). This shall be enabled by using a mandatory Extension Header with pre-defined message IDs and context IDs that are reserved for each AUTOSAR functional cluster.

⌈

⌈

⌈

*Type:* valid

*Applies to:* FO, CP, AP

⌋(RS\_Main\_00260, RS\_Main\_00011)

**trace functionality.**

⌋(RS\_Main\_00260, RS\_Main\_00011)

*Type:* valid

*Rationale:* None *Use Case:* None *Applies to:* FO *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Rationale:* None

*Applies to:* FO *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00491)

*Use Case:* Test drives

<span id="page-27-0"></span>**5.3 Non functional Requirements**

centrally.

**system during production phase.**

diagnosis.

*Dependencies:* -- *Supporting Material:* --

29 of 29 Document ID 350: AUTOSAR\_RS\_LogAndTrace

<span id="page-28-0"></span>**6 References**

[2] Specification of RTE,

[6] Main Requirements,

AUTOSAR\_RS\_Main.pdf

<span id="page-28-1"></span>[1] Requirements on AUTOSAR Features

[4] Specification of Development Error Trace,

[5] Software Standardization Template,

AUTOSAR\_SWS\_DevelopmentErrorTracer.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf.pdf

AUTOSAR\_RS\_Features.pdf

AUTOSAR\_SWS\_RTE.pdf

[3] Layered Software Architecture,