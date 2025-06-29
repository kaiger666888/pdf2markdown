**Document Title** Requirements on Log and Trace

**Document Change History**

• Removed 'draft' state for

[\[RS\\_LT\\_00059\]](#page-41-0), [\[RS\\_LT\\_00060\]](#page-42-0), [\[RS\\_LT\\_00061\]](#page-42-1) and [\[RS\\_LT\\_00062\]](#page-43-0)

• Fix "AppliesTo: (FO) -> (CP,AP)"

• Support of harmonized logging

• Fix references to RS\_Main

framework

requirements

published

• No content changes

• No content changes

Information added

• Editorial changes

5

1 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

• Reserved Log Context IDs for the

• Update "Applies to" information for some

• Changed Document Status from Final to

• Requirement to provide Logging

• Fix wording of some requirements to comply with common wording rules

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 350

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-25 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

4

2 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

• No content changes

• No content changes

Foundation

• Migration of document to standard

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-7-0) 8

[2 Conventions to be used](#page-8-0) 9

[3 Acronyms and Abbreviations](#page-9-0) 10

[4 Requirements Specification](#page-10-0) 11

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Log and trace interfaces](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 Generic](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1.1 Logging shall support initialization and regis-](#page-11-3)

[tration.](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[meta information.](#page-11-4) . . . . . . . . . . . . . . . . . 12

[Logging Information.](#page-12-0) . . . . . . . . . . . . . . . 13

[between applications.](#page-12-1) . . . . . . . . . . . . . . . 13

[formation.](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14

[logging information.](#page-13-1) . . . . . . . . . . . . . . . . 14

[terface to a receiving external client.](#page-15-0) . . . . . . . 16

[and a standardized storage format.](#page-16-0) . . . . . . . 17

[log or trace messages to the LT module.](#page-16-2) . . . . 17

[information.](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18

[tent as logging information.](#page-18-0) . . . . . . . . . . . . 19

[current severity level.](#page-18-1) . . . . . . . . . . . . . . . 19

[hexadecimal and binary values.](#page-19-0) . . . . . . . . . 20

[and the trace status to an Application.](#page-19-1) . . . . . . 20

[4.2.1.1.2 Logging shall enable applications to provide](#page-11-4)

[4.2.1.1.3 Logging shall enable applications to provide](#page-12-0)

[4.2.1.1.4 Logging shall enable tracing of communication](#page-12-1)

[4.2.1.1.5 Logging shall support grouping of Logging In-](#page-13-0)

[4.2.1.1.6 Logging shall allow to select the destination of](#page-13-1)

[4.2.1.1.8 The LT shall transmit log and trace messages](#page-15-0)

[4.2.1.1.9 All log and trace messages sent by an ECU](#page-16-0)

[4.2.1.2 Interface for Applications](#page-16-1) . . . . . . . . . . . . . . . . . 17 [4.2.1.2.1 Applications shall have the possibility to send](#page-16-2)

[4.2.1.2.2 Logging shall provide an interface for logging](#page-17-0)

[4.2.1.2.3 Logging shall be able to handle raw buffer con-](#page-18-0)

[4.2.1.2.4 Logging shall enable applications to check the](#page-18-1)

[4.2.1.2.5 Logging shall provide conversion functions for](#page-19-0)

[4.2.1.2.6 The LT shall provide the actual set of log levels](#page-19-1)

4 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

[4.2.1.1.7 Logging shall provide early logging capabilities.](#page-14-0) 15

[from several sources over a communication in-](#page-15-0)

[shall have a standardized transmission format](#page-16-0)

**Contents**

[4.2.1.2.7 For each Application the interface to LT shall](#page-20-0)

[4.2.1.3 DET trace interface](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [4.2.1.3.1 Trace events from errors generated by BSW](#page-20-2)

[4.2.1.4 DEM trace interface](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [4.2.1.4.1 The DEM shall forward error events to the LT](#page-21-1)

[4.2.1.5 RTE/VFB trace interface](#page-21-2) . . . . . . . . . . . . . . . . . 22 [4.2.1.5.1 RTE shall provide an interface for LT to trace](#page-21-3)

[4.2.1.5.2 The LT shall implement an interface to trace](#page-22-0)

[4.2.1.5.3 A global switch shall be defined to switch on](#page-22-1)

[4.2.1.5.4 The LT shall implement the handling of the](#page-23-0)

[4.2.1.5.5 LT shall provide a solution to trace events](#page-23-1)

[tamp, which will be added to the message during re-](#page-26-0)

[ter, which represents the source of the log and trace](#page-27-1)

[ception of the message in the LT module.](#page-26-0) . . . . . . . 27

[detect messages loss.](#page-26-1) . . . . . . . . . . . . . . . . . . 27

[message.](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[by using different identifiers.](#page-28-0) . . . . . . . . . . . . . . . 29

[and trace message.](#page-29-0) . . . . . . . . . . . . . . . . . . . 30

[raw format.](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30

[\(self-description\).](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31

[trace messages.](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31

[eters with additional information about themselves](#page-30-0)

[4.2.2 Format of log and trace message](#page-24-0) . . . . . . . . . . . . . . . . 25 [4.2.2.1 The transmitted data shall be packetized.](#page-24-1) . . . . . . . 25 [4.2.2.2 The transport format shall be binary.](#page-25-0) . . . . . . . . . . 26 [4.2.2.3 The format shall deal with Big and Little Endianess.](#page-25-1) . . 26

[4.2.2.4 Each log and trace message shall contain a times-](#page-26-0)

[4.2.2.5 A global message counter shall be implemented, to](#page-26-1)

[4.2.2.7 The log and trace message shall contain a parame-](#page-27-1)

[4.2.2.8 There shall be a logical grouping for log messages](#page-28-0)

[4.2.2.10 The payload shall transport the parameters of a log](#page-29-0)

[4.2.2.11 It shall be possible to transmit the parameters in a](#page-29-1)

[4.2.2.12 There shall be the possibility to transmit the param-](#page-30-0)

[4.2.2.13 It shall be possible to transmit ASCII text in log or](#page-30-1)

5 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

[4.2.2.6 For each log message, a log level shall be provided.](#page-27-0) . 28

[4.2.2.9 Each ECU shall have its unique ECU ID.](#page-28-1) . . . . . . . . 29

[be configured.](#page-20-0) . . . . . . . . . . . . . . . . . . . 21

[module.](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . 21

[module.](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22

[RTE/VFB calls.](#page-21-3) . . . . . . . . . . . . . . . . . . . 22

[the RTE/VFB.](#page-22-0) . . . . . . . . . . . . . . . . . . . 23

[and off the RTE tracing.](#page-22-1) . . . . . . . . . . . . . . 23

[RTE/VFB trace events.](#page-23-0) . . . . . . . . . . . . . . 24

[linked to implicit communication mechanism.](#page-23-1) . . 24

[and Applications shall be forwarded to the LT](#page-20-2)

[4.2.2.14 The data in non-verbose mode shall be described by](#page-31-0)

[4.2.2.15 Each message in non-verbose mode shall have a](#page-31-1)

[4.2.3 Transport interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.2.3.1 Generic](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.2.3.1.1 A control message shall be implemented to](#page-32-2)

[an extra file](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32

[source of the tracing.](#page-31-1) . . . . . . . . . . . . . . . . . . . 32

[permit the external client to evaluate the round](#page-32-2)

[trip time.](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . 33

[production phase shall be provided.](#page-32-3) . . . . . . . 33

[amount of LT log and trace events.](#page-33-0) . . . . . . . . 34

[log and trace sources of each ECU.](#page-34-1) . . . . . . . 35

[shall be accessible from the external client.](#page-35-0) . . . 36

[cating over a LT communication module.](#page-35-2) . . . . 36

[nostic session.](#page-36-1) . . . . . . . . . . . . . . . . . . . 37

[trace messages before initialization](#page-37-2) . . . . . . . 38

[message locally.](#page-37-4) . . . . . . . . . . . . . . . . . . 38

[Application.](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39

[configuration data in a persistent way.](#page-39-0) . . . . . . 40

[and trace messages.](#page-39-1) . . . . . . . . . . . . . . . 40

[monized logging.](#page-40-0) . . . . . . . . . . . . . . . . . . 41

[to set the trace status and log levels of regis](#page-38-0)[tered Application IDs and context IDs of each](#page-38-0)

[transport log and trace messages over a diag-](#page-36-1)

[unique Message ID significant for identifying the](#page-31-1)

[4.2.3.1.2 A protection against unauthorized access in](#page-32-3)

[4.2.3.1.3 Logging shall be able to monitor and shape the](#page-33-0)

[4.2.3.1.5 A protocol shall be implemented to be able to](#page-34-1)

[4.2.3.1.6 A list of all log and trace sources of an ECU](#page-35-0)

[4.2.3.2 Communication interface](#page-35-1) . . . . . . . . . . . . . . . . 36 [4.2.3.2.1 LT shall support a generic API for communi-](#page-35-2)

[4.2.3.3 DCM transport interface](#page-36-0) . . . . . . . . . . . . . . . . . 37 [4.2.3.3.1 The DCM shall provide an interface for LT to](#page-36-1)

[4.2.4.2 Normal operation](#page-37-3) . . . . . . . . . . . . . . . . . . . . . 38 [4.2.4.2.1 There shall be a buffer to store log and trace](#page-37-4)

[4.2.4.2.2 A mechanism shall be implemented to be able](#page-38-0)

[4.2.4.2.3 The LT shall provide the possibility to store](#page-39-0)

[4.2.4.2.4 The LT component shall be able to filter log](#page-39-1)

[4.2.4.2.5 AUTOSAR Log and Trace shall support har-](#page-40-0)

[4.3 Non-Functional Requirements](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41

6 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

[4.2.4 Operational function](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.4.1 Initialization and shutdown](#page-37-1) . . . . . . . . . . . . . . . . 38 [4.2.4.1.1 The LT shall provide a buffer for storing log and](#page-37-2)

[4.2.3.1.4 The LT shall be configurable at runtime.](#page-34-0) . . . . . 35

[set and query the trace status and log levels of](#page-34-1)

[4.3.1 \[RS\\_LT\\_00041\] LT shall be a central software component for](#page-40-2)

[4.3.2 \[RS\\_LT\\_00042\] The Log and trace SW component shall be](#page-41-1)

[4.3.6 \[RS\\_LT\\_00062\] LT shall be configurable to use ARTI to pro-](#page-43-1)

[5 Requirements Tracing](#page-44-0) 45

[6 References](#page-45-0) 46

[A Change History](#page-46-0) 47

[R23-11](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.1.1 Added Requirements in R23-11](#page-46-2) . . . . . . . . . . . . . . . . . 47 [A.1.2 Changed Requirements in R23-11](#page-47-0) . . . . . . . . . . . . . . . . 48 [A.1.3 Deleted Requirements in R23-11](#page-48-0) . . . . . . . . . . . . . . . . . 49

[R24-11](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [A.2.1 Added Requirements in R24-11](#page-48-2) . . . . . . . . . . . . . . . . . 49 [A.2.2 Changed Requirements in R24-11](#page-48-3) . . . . . . . . . . . . . . . . 49 [A.2.3 Deleted Requirements in R24-11](#page-48-4) . . . . . . . . . . . . . . . . . 49

[A.1 Change History of this document according to AUTOSAR Release](#page-46-1)

[A.2 Change History of this document according to AUTOSAR Release](#page-48-1)

7 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

[4.3.3 \[RS\\_LT\\_00059\] LT shall provide an interface for trace points.](#page-41-2) . 42 [4.3.4 \[RS\\_LT\\_00060\] LT shall send modeled trace messages](#page-42-2) . . . . 43 [4.3.5 \[RS\\_LT\\_00061\] Tracing shall be configurable at compile time](#page-42-3) . 43

[the log and trace functionality.](#page-40-2) . . . . . . . . . . . . . . . . . . 41

[part of the system during production phase.](#page-41-1) . . . . . . . . . . . 42

[cess the tracing information](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44

<span id="page-7-0"></span>**1 Scope of Document**

Log and Trace (LT) for AUTOSAR.

• The general configuration of LT

This following specification defines the functional and non-functional requirements of

• The interface of LT to other CP:BSW modules / AP:Functional Clusters

• The transmission and storage format of the log and trace messages

• The transport layer of the communication over the LT communication module

8 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

The focus of this document is to specify the requirements for:

• The internal interface to the LT communication module

• The interface to CP:RTE/VFB / AP:ARA Tracing

• The interface to CP:SWCs / AP:Applications

The document does NOT specify the requirements for:

<span id="page-8-0"></span>**2 Conventions to be used**

([\[1\]](#page-45-1)).

Traceability ([\[1\]](#page-45-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

9 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-9-0"></span>**3 Acronyms and Abbreviations**

Abbreviation / Acronym: Description:

Diagnostic Log and Trace module that are not included in [\[2\]](#page-45-2).

ECU ID ECU ID is the name of each ECU.

The glossary below includes acronyms, abbreviations and definitions relevant to the

Log and trace message A log and trace message contains all data and options to

User The user of LT is the programmer of the software, which

Log The user generates log messages on demand. Each time

Trace Trace messages can be generated by instrumentation of the

Session ID Session ID is the identification number of a log or trace

Application ID Application ID is a short name of the Application/BSW

Context ID Context ID is a user defined ID to group log and trace

Message ID Messaged ID is the ID to characterize the information, which

Log and trace level A log level defines a classification for the severity grade of a

Time Each log and trace message may contain a time attribute.

External client An external client is a tool, which can be run on a PC or

10 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

log message.

should be send.

since the start of the ECU.

LT communication module.

of LT.

specify a log and trace event in a software.

module-number as Session ID.

and trace message.

uses the LT API to generate log and trace messages.

the user wants to show some information about state changes or value changes, he adds an API call to LT.

code (e.g. VFB traces). The instrumented code calls the API

session. If an Application is instantiated several times the log sessions get a new Session ID. A Application can have several log or trace sessions. A BSW module uses the

module. It identifies the Application/BSW module in the log

messages produced by an Application/BSW module to distinguish functionality. Each Application ID can own several Context IDs. Context ID's are grouped by Application ID's. Context IDs shall be unique within an Application ID. The identification of the source of a log and trace message is

done with a pair of Application ID and Context ID.

a log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used for characterizing the payload of a message.

is transported by the message itself. A Message ID identifies

The trace status provides information if a trace message

The time attribute is a free defined time-value. It is the time

another ECU, which is connected to LT over DCM or over the

<span id="page-10-0"></span>**4 Requirements Specification**

Generally, LT provides the following functionalities:

**–** Trace RTE/VFB ([\[5\]](#page-45-5)) (Classic Platform)

**–** Enable/Disable individual LT messages

intervention from the application.

• Application communication tracing

**–** Control trace levels individually by back channel

**–** LT available during debugging and production phase

**–** Access over standard diagnosis or platform specific test interface

time-stamping both the logging as well as the tracing messages.

11 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

**–** In case a timestamp is required, the LT module provides the possibility of

**–** Such timestamping is handled directly by the LT module, without any needed

**–** Security mechanisms to prevent misuse in production phase

In addition, the following functionalities are provided for the Adaptive Platform:

<span id="page-10-1"></span>**4.1 Functional Overview**

AUTOSAR.

ules.

• Logging

• Tracing

• Control

• Generic

• Timestamps

This chapter describes all requirements driving the work to define Log and Trace in

LT provides a generic Logging and Tracing functionality for Applications and other mod-

tions, providing a standardized AUTOSAR interface

**–** Log messages from DET[\[3\]](#page-45-3), DEM[\[4\]](#page-45-4) (Classic Platform)

**–** Logging of errors, warnings and info messages from AUTOSAR Applica-

**–** Gather all LT messages from all AUTOSAR Applications Level and Middle-

ware Level software in a centralized AUTOSAR module (DLT).

**–** The LT module is capable of handling the tracing of the communication flow between multiple Adaptive Applications without further interaction of the ap-

Logging shall support to initialize the logging framework and to register the

To be able to filter and associate logging information with the origin, it is necessary that applications register themselves at the logging framework.

Logging shall enable applications to provide additional information about

*Use Case:* Associate logging information with the origin, apply filter settings and provide

<span id="page-11-4"></span>**4.2.1.1.2 Logging shall enable applications to provide meta information.**

*Rationale:* Being able to identify the origin of generated logging information.

5

12 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

plications being necessary.

<span id="page-11-3"></span>**4.2.1.1.1 Logging shall support initialization and registration.**

source of logging information.

additional information.

<span id="page-11-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00400](#page-44-1)

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-44-1)

themselves.

<span id="page-11-1"></span>**4.2.1 Log and trace interfaces**

<span id="page-11-2"></span>**4.2.1.1 Generic**

<span id="page-11-5"></span>**[RS\_LT\_00047]**

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-11-6"></span>**[RS\_LT\_00048]**

*Description:*

c

d

*AppliesTo:* CP,AP

*Dependencies:* –

d

4

<span id="page-12-0"></span>**4.2.1.1.3 Logging shall enable applications to provide Logging Information.**

information shall include information about its severity.

is going on internally of an application.

*Rationale:* While developing applications, it is important to get additional information what

*Use Case:* Getting internal information of an application, e.g.: Variable values, the current internal state of a state machine and other information.

<span id="page-12-1"></span>**4.2.1.1.4 Logging shall enable tracing of communication between applications.**

5

13 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

More and more applications are integrated on one ECU. As a consequence, the communication between applications is done locally and not over an external

*Description:* It shall be possible to trace the communication between applications.

Logging shall enable applications to provide logging information. The logging

*Use Case:* Sort, filter and associate received logging information.

*AppliesTo:* CP,AP

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-44-1)

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-44-1)

traceable bus like CAN.

*Dependencies:* –

*Supporting Material:*

<span id="page-12-2"></span>**[RS\_LT\_00049]**

*Description:*

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

<span id="page-12-3"></span>**[RS\_LT\_00057]**

*Rationale:*

c

d

c

d

4

*Use Case:* Trace the communication between applications.

<span id="page-13-0"></span>**4.2.1.1.5 Logging shall support grouping of Logging Information.**

*Description:* Logging shall support to logically group logging information. *Rationale:* Cluster logging information which logically belongs together.

*Use Case:* Associate or filter all logging information which belongs together.

<span id="page-13-1"></span>**4.2.1.1.6 Logging shall allow to select the destination of logging information.**

*Description:* Logging shall allow to select the destination of the provided logging information. *Rationale:* There are different possibilities where the logging information can be stored.

*Use Case:* Forward logging information to the console, to the file system or to send it via

5

14 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*AppliesTo:* CP,AP

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-44-1)

–

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

the communication bus.

*Dependencies:* –

*Supporting Material:*

<span id="page-13-3"></span>**[RS\_LT\_00050]**

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

<span id="page-13-2"></span>**[RS\_LT\_00051]**

*AppliesTo:* CP,AP

*Dependencies:* –

c

d

c

d

4

Logging framework shall provide early logging possibility. The API shall be able to handle log message attempts as well as creating new log contexts instances before the main initialization phase of the Logging back-end was accomplished.

Calling the initialization procedure at earliest is possible when the program code is executed within the main event loop. Before that, applications might create global/static objects which constructors might already log useful information. Since global/static object are instantiated before the main event loop enters, the Logging framework must support calls to all its interfaces without crashing. Ideally it shall buffer log attempts (an unspecified amount) and statically created log context instances and process them ASAP after the initialization phase.

Create log contexts and/or initiate log messages before initialization phase of

<span id="page-14-0"></span>**4.2.1.1.7 Logging shall provide early logging capabilities.**

the Logging back-end was accomplished.

15 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Supporting Material:*

<span id="page-14-1"></span>**[RS\_LT\_00052]**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP,AP

–

*Dependencies:* –

c

d

–

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

<span id="page-15-0"></span>**4.2.1.1.8 The LT shall transmit log and trace messages from several sources over a communication interface to a receiving external client.**

> The LT module shall be a BSW module. It shall receive log and trace messages from several sources, like Applications, some BSW modules and the RTE. These messages may be transmitted over a communication interface to an

Log and trace is a debugging mechanism needed by a lot of ECU's. A log and trace module shall provide a mechanism to gather log and trace messages from several sources. The log and trace module buffers the log and trace entries if necessary and shall have a connection to an external client.

Each Tier1 uses its own mechanisms to provide such a logging interface, using some internal or external debugging interfaces. The format of the logging content also differs from ECU to ECU. When testing several ECU's, many different tools and parsers are needed to get the right information out of the logs. A standard Diagnostic Logging Component with standardized logging content may help to reduce the testing efforts and enable new automated testing mechanisms. Also the number of tools could be reduced by a standard

• Advanced Diagnostic Tracing, optional over telematic services

16 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

external client.

logging content and protocol.

• Development support • Functional Testing • Test Automation • Test against models • Driver intensive tests

<span id="page-15-1"></span>**[RS\_LT\_00001]**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*AppliesTo:* CP,AP

d

<span id="page-16-0"></span>**4.2.1.1.9 All log and trace messages sent by an ECU shall have a standardized transmission format and a standardized storage format.**

> A specified format shall be defined, which covers all requirements of log and trace. Some examples of the information stored in a log or trace message are the source, the context and the timestamp of the message to be able to filter

Since logging and tracing is an important mechanism for testability and proofing product quality, it is necessary to standardize the transmitted and stored data format. This is important for archiving, comparing and analyzing of log or trace messages. Also it may be possible to build common tools to

• LT sends the message over an interface to a data storing external client • The stored data of different ECU's are interpreted by the external client

relationship of behavior from distributed functionality

<span id="page-16-2"></span>**4.2.1.2.1 Applications shall have the possibility to send log or trace messages**

*Description:* LT shall offer a generic interface for Applications independent from the type of

5

17 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Rationale:* To reduce the amount of interfaces a generic and message independent

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00420,](#page-44-5) [RS\\_Main\\_00011](#page-44-4)

log and trace message.

interface may be implemented.

• Log and trace messages from different ECU's can be merged to understand

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00420](#page-44-5)

the log and trace messages.

interpret the incoming data.

• Applications sends a log message

<span id="page-16-4"></span>**[RS\_LT\_00002]**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-16-3"></span>**[RS\_LT\_00003]**

c

d

*AppliesTo:* CP,AP

*Dependencies:* –

<span id="page-16-1"></span>**4.2.1.2 Interface for Applications**

**to the LT module.**

d

4

• Interfacing Application with LT module

• Tracing or logging messages from Applications

<span id="page-17-0"></span>**4.2.1.2.2 Logging shall provide an interface for logging information.**

information, including the associated severity level.

*Use Case:* Forward logging information to a logging framework for further processing (e.g. store it locally or forward it to the communication bus).

18 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Rationale:* Forward logging information to the logging framework.

Logging shall provide interfaces for applications to forward its logging

*AppliesTo:* AP, CP

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-17-1"></span>**[RS\_LT\_00043]**

*Description:*

*Supporting Material:*

*AppliesTo:* CP,AP

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

–

c

d

c

<span id="page-18-0"></span>**4.2.1.2.3 Logging shall be able to handle raw buffer content as logging informa-**

Logging shall support to provide the content of a raw buffer as logging

*Rationale:* The original content of a buffer might be of interest for developing purpose.

<span id="page-18-1"></span>**4.2.1.2.4 Logging shall enable applications to check the current severity level.**

*Description:* Logging shall provide the possibility for applications to check the current active

19 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

anyway by the underlying logging framework.

*Use Case:* Avoidance of unnecessary CPU and/or memory consumption.

To avoid unnecessary CPU and/or memory consumption, which is needed for the generation of logging information, applications shall have the possibility to first check whether or not its created logging information will be filtered out

*Use Case:* Get the exact raw data which is located in the memory.

**tion.**

*AppliesTo:* CP,AP

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

–

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

–

severity level.

information.

<span id="page-18-2"></span>**[RS\_LT\_00044]**

*Description:*

*Supporting Material:*

<span id="page-18-3"></span>**[RS\_LT\_00045]**

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* CP,AP

*Dependencies:* –

d

c

d

<span id="page-19-0"></span>**4.2.1.2.5 Logging shall provide conversion functions for hexadecimal and bi-**

*Description:* Logging shall provide the possibility for applications to convert decimal values

*Rationale:* Provide some debug information as a hexadecimal or as a binary value, instead

<span id="page-19-1"></span>**4.2.1.2.6 The LT shall provide the actual set of log levels and the trace status to**

20 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

Application shall be aware of its log levels and trace status in order not to generate unnecessary log and trace messages. Log level and trace status should be checked by the Applications before sending the messages.

The generation of unnecessary load on the communication interface and for the system has to be avoided. The LT shall provide information about the actual

*Use Case:* Providing logging information as hexadecimal value or as binary value.

into the hexadecimal or binary system.

of a decimal value.

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

configuration.

–

*Use Case:* • Control of the log levels and of the trace status

**nary values.**

*Upstream requirements:* [RS\\_Main\\_00060](#page-44-2)

–

**an Application.**

<span id="page-19-3"></span>**[RS\_LT\_00046]**

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

<span id="page-19-2"></span>**[RS\_LT\_00004]**

*Description:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* CP,AP

*Dependencies:* –

d

c

d

<span id="page-20-0"></span>**4.2.1.2.7 For each Application the interface to LT shall be configured.**

*Description:* The generation of the LT interface of each Application shall be enabled by the

<span id="page-20-2"></span>**4.2.1.3.1 Trace events from errors generated by BSW and Applications shall be**

*Description:* The DET receives trace events from errors generated by BSW and Applications

21 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

during debugging time. These events may be forwarded to the LT module.

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list. Also it is not practicable to use more than one mechanism to report errors, logs and traces to an external client. So all these sources may be

In a debugging scenario, an Application or BSW Module uses the DET interface to trace an error. This error is forwarded by the DET module to the LT module. The LT turns these events into a log message and sends it to the external client.

*Rationale:* Only the configured interfaces to the Applications, which are using log and

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

trace, shall be generated.

**forwarded to the LT module.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

forwarded to the LT module.

configuration.

<span id="page-20-3"></span>**[RS\_LT\_00005]**

*AppliesTo:* CP,AP *Dependencies:* –

<span id="page-20-1"></span>**4.2.1.3 DET trace interface**

–

*Supporting Material:*

<span id="page-20-4"></span>**[RS\_LT\_00006]**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

*Dependencies:* –

–

d

c

d

<span id="page-21-0"></span>**4.2.1.4 DEM trace interface**

<span id="page-21-4"></span>**[RS\_LT\_00007]**

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-21-5"></span>**[RS\_LT\_00008]**

*Rationale:*

*Use Case:*

*AppliesTo:* CP

*Dependencies:* –

c

d

*AppliesTo:* CP

*Dependencies:* –

–

<span id="page-21-2"></span>**4.2.1.5 RTE/VFB trace interface**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Description:* RTE shall provide the possibility to trace the VFB.

• Trace of VFB interface

internal communication over RTE/VFB.

• Access to VFB for advanced diagnostic services

5

22 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

d

<span id="page-21-1"></span>**4.2.1.4.1 The DEM shall forward error events to the LT module.**

*Description:* The DEM may forward error events to the LT module.

correct picture of a failure situation.

communication interface to a LT external client.

<span id="page-21-3"></span>**4.2.1.5.1 RTE shall provide an interface for LT to trace RTE/VFB calls.**

It may be possible to get an overview of all error messages in an ECU. It may be possible to set them in the correct context with the error events reported by DEM. This makes an analysis of the reported errors more efficient and gives a

A Application or BSW module sets an DTC in the DEM. The DEM forwards this event to the LT. The LT turns these events in the LT format and sends it over a

In the future more and more Applications will be integrated in one ECU. As a consequence the communication between Application is done locally and not over an external traceable bus like CAN or Flexray. It is important to trace the

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

4

<span id="page-22-0"></span>**4.2.1.5.2 The LT shall implement an interface to trace the RTE/VFB.**

*Description:* VFB-Tracing shall be provided to the RTE generation system. The LT module shall implement the handling of the RTE/VFB trace events. *Rationale:* To understand the communication between the Applications it is important to

<span id="page-22-1"></span>**4.2.1.5.3 A global switch shall be defined to switch on and off the RTE tracing.**

*Description:* There shall be a global switch to turn on and off the RTE tracing of LT at

*Rationale:* To have a high level activation for all RTE tracing messages a global switch is

5

23 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

trace all function calls to the Applications except the RTE system function calls.

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

needed.

*Use Case:* Turning all tracing events for LT on/off

configuration time and at run time.

*Supporting Material:*

<span id="page-22-2"></span>**[RS\_LT\_00009]**

*AppliesTo:* CP *Use Case:* – *Dependencies:* –

–

*Supporting Material:*

<span id="page-22-3"></span>**[RS\_LT\_00010]**

*AppliesTo:* CP

*Dependencies:* –

c

d

c

d

–

4

<span id="page-23-0"></span>**4.2.1.5.4 The LT shall implement the handling of the RTE/VFB trace events.**

The LT may implement the handling of the RTE/VFB trace events.

*Rationale:* To understand the communication between the Applications it is important to

<span id="page-23-1"></span>**4.2.1.5.5 LT shall provide a solution to trace events linked to implicit communi-**

5

24 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

LT may provide a solution to trace events linked to implicit communication mechanism. The implicit communication may be traced at runnable invocation

trace the function calls of an Application.

The groups may be configured at configuration time and the events may be assigned to one group. At run time the log level of each group can be set

*Supporting Material:*

<span id="page-23-2"></span>**[RS\_LT\_00011]**

*Description:*

*Supporting Material:*

<span id="page-23-3"></span>**[RS\_LT\_00012]**

*Description:*

c

d

*AppliesTo:* CP *Use Case:* – *Dependencies:* –

c

d

–

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

individually.

–

**cation mechanism.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

and termination.

4

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011,](#page-44-4) [RS\\_Main\\_00100,](#page-44-6) [RS\\_Main\\_00010](#page-44-7)

*Rationale:* LT shall not care about the under laying transport protocol. LT shall define the

25 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

one or several headers and a payload.

The log and trace messages shall be packet oriented. Each packet shall have

The headers may be used for identifying, filtering and classifying the log and trace message. The payload shall contain the parameters given from the

receiving is called.

*Use Case:* Tracing implicit communication of Applications

From the point of view of an Application no extra routine for receiving or sending signals (Sender Receiver Communication) with implicit sending/

The RTE manages the copying of the data before invocation and after exiting.

*Rationale:*

*Supporting Material:*

<span id="page-24-2"></span>**[RS\_LT\_00013]**

*Description:*

*Supporting Material:*

c

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

–

c

d

*AppliesTo:* CP

*Dependencies:* –

–

<span id="page-24-0"></span>**4.2.2 Format of log and trace message**

<span id="page-24-1"></span>**4.2.2.1 The transmitted data shall be packetized.**

Application or BSW.

log or trace message format.

<span id="page-25-0"></span>**4.2.2.2 The transport format shall be binary.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011,](#page-44-4) [RS\\_Main\\_00100,](#page-44-6) [RS\\_Main\\_00010](#page-44-7)

*Description:* The log and trace messages shall be in binary format. This is necessary for reducing the bandwidth and the CPU consumption.

by using a binary format for the protocol.

<span id="page-25-1"></span>**4.2.2.3 The format shall deal with Big and Little Endianess.**

format of the ECU.

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011,](#page-44-4) [RS\\_Main\\_00430](#page-44-8)

*Description:* The Endian format shall be considered in the message specification. The

message shall signal which Endianess mode is actually used.

26 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

Big and Little Endianess of data representation has mixed occurrences in automotive ECUs. The message format shall be able to deal with both. To reduce CPU load it shall be possible to transport the data in the corresponding

Scope of the LT component is to log and trace events without perturbing the ECU behavior. CPU consumption and bandwidth occupation may be reduced

<span id="page-25-2"></span>**[RS\_LT\_00014]**

*Rationale:*

*Supporting Material:*

<span id="page-25-3"></span>**[RS\_LT\_00016]**

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP,AP

*Dependencies:* –

*Use Case:* Marker for format

–

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

–

d

c

d

c

<span id="page-26-0"></span>**4.2.2.4 Each log and trace message shall contain a timestamp, which will be**

*Description:* Each log and trace message may contain a timestamp, which shall be added to the message during reception of the message in the LT module.

*Rationale:* For comparing and analyzing complex systems a timestamp is important. The

<span id="page-26-1"></span>**4.2.2.5 A global message counter shall be implemented, to detect messages**

27 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

Every time a message from an Application is received by the LT module or other software module, it shall increment its global messages counter and set

It is important to know if a message is lost. A receiving external client may then detect if messages are lost (e.g.because of a buffer overflow in LT or network

time shall be in a defined granularity.

**ule.**

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

**loss.**

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

<span id="page-26-3"></span>**[RS\_LT\_00018]**

*Description:*

*Rationale:*

*Supporting Material:*

c

–

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

loss).

–

the counter in the message.

<span id="page-26-2"></span>**[RS\_LT\_00017]**

d

c

d

**added to the message during reception of the message in the LT mod-**

<span id="page-27-0"></span>**4.2.2.6 For each log message, a log level shall be provided.**

**the source of the log and trace message.**

source of the log and trace message.

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

to LT.

–

*Description:* Log levels shall be for example error, fatal, debug, information or verbose.

<span id="page-27-1"></span>**4.2.2.7 The log and trace message shall contain a parameter, which represents**

*Description:* The log and trace message may contain a parameter, which represents the

28 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

The source can be identified by the Session ID of the port interface (port defined argument value) which was used to send the message from Application

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Rationale:* Standard for logging tools

–

<span id="page-27-2"></span>**[RS\_LT\_00019]**

*Supporting Material:*

<span id="page-27-3"></span>**[RS\_LT\_00020]**

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-28-0"></span>**4.2.2.8 There shall be a logical grouping for log messages by using different**

*Description:* There shall be additional parameters describing the group of the log and trace

*Rationale:* Identifying some logically groups of log and trace to define some filtering action

*Description:* Each ECU may have its unique ECU ID, which may be a parameter of each log

*Rationale:* An external client receives tracing from different ECU's so it's important to know

29 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

**identifiers.**

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-28-3"></span>**[RS\_LT\_00022]**

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

on the external client.

<span id="page-28-1"></span>**4.2.2.9 Each ECU shall have its unique ECU ID.**

and trace message.

*Use Case:* Distinguish tracing from different ECU's

the source.

message.

–

*Upstream requirements:* [RS\\_Main\\_00500](#page-44-9)

–

<span id="page-28-2"></span>**[RS\_LT\_00021]**

d

c

d

c

<span id="page-29-0"></span>**4.2.2.10 The payload shall transport the parameters of a log and trace message.**

<span id="page-29-1"></span>**4.2.2.11 It shall be possible to transmit the parameters in a raw format.**

*Rationale:* The non-verbose mode is for saving memory and bandwidth, because on the ECU only the ID's of the log and trace messages shall be stored.

30 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

In the payload the parameters of each log and trace message from the

Application shall be transported. It may be possible to transport more than one

In most cases the parameter shall be transmitted in the raw format. This means that a separate file shall be provided containing the information about the

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

transmitted parameters.

parameter.

–

<span id="page-29-2"></span>**[RS\_LT\_00023]**

*Description:*

*Supporting Material:*

<span id="page-29-3"></span>**[RS\_LT\_00024]**

*Description:*

*Supporting Material:*

*AppliesTo:* CP,AP

*Dependencies:* –

*Use Case:* Interpreting binary data

–

*Rationale:* – *AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-30-0"></span>**4.2.2.12 There shall be the possibility to transmit the parameters with additional**

*Description:* The log and trace messages shall contain a description of the parameters in

<span id="page-30-1"></span>**4.2.2.13 It shall be possible to transmit ASCII text in log or trace messages.**

*Rationale:* In small ECU strings can not be stored because of their memory usage. For this reasons these strings may be replaced by a message ID.

31 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

Because log and trace messages often consists of texts, there shall be the possibility to transmit text strings. It may be possible to replace the given text by

an ID which may be replaced by the text in the external client (Compare

verbose mode. No additional description file needs to be provided in this case.

In the verbose mode all parameters of the payload contain a self-description of their own type (e.g. integer/float, bit length) and some additional information

**information about themselves (self-description).**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

(e.g. variable name, unit, etc).

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

verbose - non-verbose mode).

<span id="page-30-3"></span>**[RS\_LT\_00056]**

*Rationale:*

*Supporting Material:*

<span id="page-30-2"></span>**[RS\_LT\_00025]**

*Description:*

*Supporting Material:*

c

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

–

*AppliesTo:* CP,AP

*Dependencies:* –

*Use Case:* Interpreting binary data

–

d

c

d

<span id="page-31-0"></span>**4.2.2.14 The data in non-verbose mode shall be described by an extra file**

*Description:* The data in non-verbose mode need to be described by an extra file. This file

*Rationale:* In small ECUs memory is very limited, so temporarily buffered data shall be

<span id="page-31-1"></span>**4.2.2.15 Each message in non-verbose mode shall have a unique Message ID**

the developing phase and shall be unique for a given ECU.

32 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Rationale:* Easy identifying the right information in the log and trace message is very important. Unique message IDs helps doing this.

Each message may have a unique identifier significant for identifying the source of the tracing. The ID of a specific message shall be permanent over

**significant for identifying the source of the tracing.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

very small.

–

*Upstream requirements:* [RS\\_Main\\_00500](#page-44-9)

–

may be in a ARXML format.

<span id="page-31-2"></span>**[RS\_LT\_00026]**

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-31-3"></span>**[RS\_LT\_00027]**

*Description:*

*Supporting Material:*

*AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-32-0"></span>**4.2.3 Transport interfaces**

*Upstream requirements:* [RS\\_Main\\_00260](#page-44-3)

sources

–

**be provided.**

*Upstream requirements:* [RS\\_Main\\_00170,](#page-44-10) [RS\\_Main\\_00260](#page-44-3)

testing phase permanently.

**to evaluate the round trip time.**

<span id="page-32-2"></span>**4.2.3.1.1 A control message shall be implemented to permit the external client**

A control message shall be implemented to permit the external client to evaluate the round trip time. The external client shall use this message to synchronize the individual log and trace messages from the different ECUs.

The log and trace time information may enable a user to understand what happens if there is a correlation among the recorded events. It is important to

• An external client is able to synchronize packet reception from different

• For every message from several ECUs a global time line can be calculated

In production phase, the communication module (see RS\_LT\_00034) shall be disabled by default. In production phase LT shall use the security mechanisms provided by DCM to handle the access to the log and trace messages. A mechanism shall be implemented to enable the communication module for

be able to refer all the events logged to an absolute time scale.

• A round trip time calculation for each ECU is done • In each message the ECUs local time is transmitted

<span id="page-32-3"></span>**4.2.3.1.2 A protection against unauthorized access in production phase shall**

5

33 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-32-1"></span>**4.2.3.1 Generic**

<span id="page-32-5"></span>**[RS\_LT\_00028]**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-32-4"></span>**[RS\_LT\_00029]**

*Description:*

c

d

*AppliesTo:* CP,AP

*Dependencies:* –

d

4

<span id="page-33-0"></span>**4.2.3.1.3 Logging shall be able to monitor and shape the amount of LT log and**

*Description:* LT may shape the traffic bandwidth depending on which transport interface is

34 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

• Bandwidth occupation has to be controlled • Bandwidth configuration has to be permitted

used for communication. The traffic shaping shall be done at runtime.

Since LT shall be used also in production phase, it is important that the traffic produced by the LT component will not cause an overload of the network and

*Rationale:* Only authorized accesses to LT shall be allowed during production phase to

avoid misuse.

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

<span id="page-33-1"></span>**[RS\_LT\_00030]**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP,AP

–

*Dependencies:* –

c

d

*Use Case:* Avoid LT misuse

–

**trace events.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

the ECU resources.

<span id="page-34-0"></span>**4.2.3.1.4 The LT shall be configurable at runtime.**

.mechanism triggered remotely.

capability of configuring it.

• Query LT state

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

source of each ECU.

ECU.

–

–

LT shall be configurable at runtime. LT shall have for this propose runtime configurable variables which are initialized with the corresponding configuration parameters. It shall be possible to query the LT runtime configuration. The configuration variables shall be writeable and readable over with some control

*Rationale:* To adapt LT behavior to ECU and network resources it is important to have the

<span id="page-34-1"></span>**4.2.3.1.5 A protocol shall be implemented to be able to set and query the trace status and log levels of log and trace sources of each ECU.**

*Description:* LT shall support control messages to set the trace status and log level of each

• Enabling/disabling trace and log messages at different levels.

35 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

• Set the level of the log messages generated by different sources of each

• Changing default levels with storing in NVRAM

*Upstream requirements:* [RS\\_Main\\_00260](#page-44-3)

<span id="page-34-3"></span>**[RS\_LT\_00031]**

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-34-2"></span>**[RS\_LT\_00032]**

*Rationale:* – *AppliesTo:* CP,AP

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

d

c

*AppliesTo:* CP,AP

*Dependencies:* –

d

<span id="page-35-0"></span>**4.2.3.1.6 A list of all log and trace sources of an ECU shall be accessible from**

It shall be possible to get a list of all Application IDs and context IDs with corresponding trace status and log levels which are registered to the LT module.Each Application or BSW module which wants to produce trace or log

• Log messages from different ECU's can be merged to understand

• Set the level of the tracing generated by different sources of each ECU.

**the external client.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

monitor ECU activity.

messages shall register to the LT module.

*Rationale:* Users need to know what information can be traced or logged in order to

relationship of behavior from distributed Applications.

<span id="page-35-2"></span>**4.2.3.2.1 LT shall support a generic API for communicating over a LT communi-**

At debugging phase a communication interface with a high bandwidth is needed. This communication interface is out of scope of the AUTOSAR specification. To use this communication interface with LT a generic API shall

communication module to communicate over a board specific communication

be defined. The user shall be able to implement a board specific

5

36 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-35-3"></span>**[RS\_LT\_00033]**

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-35-4"></span>**[RS\_LT\_00034]**

*Description:*

*Rationale:* – *AppliesTo:* CP,AP *Use Case:* –

c

d

*AppliesTo:* CP,AP

*Dependencies:* –

–

<span id="page-35-1"></span>**4.2.3.2 Communication interface**

**cation module.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

interface.

d

4

<span id="page-36-1"></span>**4.2.3.3.1 The DCM shall provide an interface for LT to transport log and trace**

DCM shall provide an interface for LT to send and receive data over the diagnostic service. Log and trace messages are sent over this service and

ECU is limited, these messages shall be sent when they occur.

Because log and trace messages are event triggered and the storage on the

As diagnostic services can only send a small amount of data, the amount of

LT needs an interface to send log and trace message out of the ECU. DCM provides a bus independent access to the ECU over standardized diagnostics. This is available during production phase and provides a secured session

As diagnostic services can only send a small amount of data, the amount of

data shall be limited, see RS\_LT\_00030. For higher bandwidth the

• Transmitting log and trace message during a diagnostic session • Advanced Diagnostic Tracing, optional over telematic services

communication module shall be used, see RS\_LT\_00034.

37 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

**messages over a diagnostic session.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00420,](#page-44-5) [RS\\_Main\\_00011](#page-44-4)

control messages for LT are received.

data shall be limited, see RS\_LT\_00030.

*Dependencies:* –

–

<span id="page-36-0"></span>**4.2.3.3 DCM transport interface**

control.

*Dependencies:* RS\_LT\_00030, RS\_LT\_00034

–

*Supporting Material:*

<span id="page-36-2"></span>**[RS\_LT\_00035]**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

c

d

<span id="page-37-0"></span>**4.2.4 Operational function**

<span id="page-37-5"></span>**[RS\_LT\_00036]**

*AppliesTo:* CP,AP

*Supporting Material:*

<span id="page-37-6"></span>**[RS\_LT\_00037]**

*Description:*

*Rationale:*

*Use Case:*

*AppliesTo:* CP,AP

*Dependencies:* [\[RS\\_LT\\_00052\]](#page-14-1)

<span id="page-37-3"></span>**4.2.4.2 Normal operation**

–

*Upstream requirements:* [RS\\_Main\\_00260](#page-44-3)

time.

• ECU startup

d

c

d

<span id="page-37-1"></span>**4.2.4.1 Initialization and shutdown**

**initialization**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Use Case:* Logging is available at startup phase

<span id="page-37-2"></span>**4.2.4.1.1 The LT shall provide a buffer for storing log and trace messages before**

*Description:* The LT may provide a buffer for storing log and trace messages. This may be a standard C-initialized buffer which shall be read out after init of LT.

*Rationale:* This requirement shall guarantee that the LT module can provide its services to

<span id="page-37-4"></span>**4.2.4.2.1 There shall be a buffer to store log and trace message locally.**

communication channel is available.

• No communication available

other BSW modules also before the complete initialization of all BSW modules.

If the communication module is not enabled or no external client for dumping log and trace message is connected, log and trace messages shall be stored locally in a memory buffer. The size of the buffer shall be set at configuration

To prevent a lack of communication e.g. at startup or if no external client is connected, the LT shall store some messages to be dumped as soon as

5

38 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

4

<span id="page-38-0"></span>**4.2.4.2.2 A mechanism shall be implemented to be able to set the trace status**

*Description:* LT shall permit to turn off or on traces or to set log levels for registered Application IDs and context IDs at runtime.

provided to tune the transmission from Applications to LT.

log levels and trace status of the Applications and contexts.

39 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

**and log levels of registered Application IDs and context IDs of each**

To gain efficiency in bandwidth and ECU resource usage a mechanism shall be

The LT module shall provide some control variables which represent the actual

*Dependencies:* –

–

**Application.**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

*Use Case:* Enabling/disabling trace status and log levels.

*Supporting Material:*

<span id="page-38-1"></span>**[RS\_LT\_00038]**

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* CP,AP

–

*Dependencies:* –

c

d

<span id="page-39-0"></span>**4.2.4.2.3 The LT shall provide the possibility to store configuration data in a**

*Rationale:* The LT can be configured at runtime. L&T configuration data has to be stored

<span id="page-39-1"></span>**4.2.4.2.4 The LT component shall be able to filter log and trace messages.**

messages by different log and trace levels.

to guarantee that at every startup the configuration would be the same.

In order to adapt network traffic to bandwidth availability, the LT component may be able to filter log and trace messages. A policy shall be defined to distinguish

The configuration of the filter level may be different for storing log and trace messages temporarily and communication over DCM or the LT communication

40 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011,](#page-44-4) [RS\\_Main\\_00440](#page-44-11)

*Description:* Log and Trace configuration shall be stored persistent.

**persistent way.**

–

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

module.

–

<span id="page-39-2"></span>**[RS\_LT\_00039]**

*Supporting Material:*

<span id="page-39-3"></span>**[RS\_LT\_00040]**

*Description:*

*Supporting Material:*

c

*Rationale:* – *AppliesTo:* CP,AP *Use Case:* – *Dependencies:* –

*AppliesTo:* CP,AP *Use Case:* — *Dependencies:* –

d

c

d

<span id="page-40-0"></span>**4.2.4.2.5 AUTOSAR Log and Trace shall support harmonized logging.**

that are reserved for each AUTOSAR functional cluster.

*Use Case:* The application and e.g. UCM might both report a communication problem

<span id="page-40-2"></span>**4.3.1 [RS\_LT\_00041] LT shall be a central software component for the log and**

<span id="page-40-3"></span>**[RS\_LT\_00041] LT shall be a central software component for the log and trace**

41 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

*Description:* Only one SW module per ECU shall gather the log and trace messages

*Rationale:* To ensure that similar things are logged in a similar way.

AUTOSAR shall define globally usable log messages with a unique ID that can be used by all software parts (system software, AUTOSAR functional clusters and other basic software, application). This shall be enabled by using a mandatory Extension Header with pre-defined message IDs and context IDs

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

using ara::com.

<span id="page-40-1"></span>**4.3 Non-Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-44-3) [RS\\_Main\\_00011](#page-44-4)

centrally.

–

–

**trace functionality.**

<span id="page-40-4"></span>**[RS\_LT\_00058]**

*Description:*

*AppliesTo:* CP,AP

*Dependencies:* –

*Supporting Material:*

**functionality.**

*Rationale:* - *AppliesTo:* CP,AP *Use Case:* - *Dependencies:* –

*Supporting Material:*

c

d

c

d

<span id="page-41-1"></span>**4.3.2 [RS\_LT\_00042] The Log and trace SW component shall be part of the sys-**

<span id="page-41-3"></span>**[RS\_LT\_00042] The Log and trace SW component shall be part of the system**

*Description:* The Log and trace SW component shall be part of the system during production

phase. It is needed for use cases like test drives and remote diagnosis.

**tem during production phase.**

• Test drives

• Advanced remote diagnosis

<span id="page-41-2"></span>**4.3.3 [RS\_LT\_00059] LT shall provide an interface for trace points.**

*Description:* Logging shall provide an interface for trace points in the source code on application software and system software level.

• Have API calls for trace points in source code

points is an essential feature to determine this timing behaviour.

42 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

In SW development and integration it is a necessary and important to know the timing behaviour. The possibility to define and collect events emitted by trace

• Trace the dynamic status of System-Level Software and of Application-Level

<span id="page-41-0"></span>**[RS\_LT\_00059] LT shall provide an interface for trace points**

*Upstream requirements:* [RS\\_Main\\_00491](#page-44-12)

–

*Upstream requirements:* [RS\\_Main\\_01026](#page-44-13)

Software

-

**during production phase.**

*Rationale:* - *AppliesTo:* CP,AP

*Dependencies:* –

*Use Case:*

*Supporting Material:*

d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* AP

*Dependencies:* -

<span id="page-42-2"></span>**4.3.4 [RS\_LT\_00060] LT shall send modeled trace messages**

*Description:* Trace messages shall be sent via modeled messages.

a distributed function over several ECUs.

<span id="page-42-3"></span>**4.3.5 [RS\_LT\_00061] Tracing shall be configurable at compile time**

*Description:* It shall be possible to enable and disable tracing for the whole system and for

43 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

Tracing is usually only needed during development and integration. So it is necessary to enable the disabling of it. During development, only several

<span id="page-42-1"></span>**[RS\_LT\_00061] Tracing shall be configurable at compile time**

selected applications per configuration.

applications might be interesting.

*Use Case:* Select which System Level and Application to trace

In distributed systems it is often necessary to determine the timing behaviour of

Additionally it is important to be able to compare different implementations.

information can be sent with less overhead (no static, descriptive information).

With modeled messages, a comparable format can be used and trace

<span id="page-42-0"></span>**[RS\_LT\_00060] LT shall send modeled trace messages**

*Use Case:* Efficient and standardized tracing format

*Upstream requirements:* [RS\\_Main\\_01026](#page-44-13)

d

*Rationale:*

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

*AppliesTo:* AP

*Dependencies:* RS\_LT\_00002

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-44-13)

*Dependencies:* RS\_LT\_00010, RS\_LT\_00005

-

<span id="page-43-1"></span>**4.3.6 [RS\_LT\_00062] LT shall be configurable to use ARTI to process the tracing**

<span id="page-43-0"></span>**[RS\_LT\_00062] LT shall be configurable to use ARTI to process the tracing infor-**

44 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

By using the ARTI Trace API, the overhead of the tracing can be minimized. Since OS is using ARTI as well for tracing, it is possible to trace OS, System

*Description:* For modeled tracing messages, it shall be configurable to define ARTI to

process the tracing information.

*Use Case:* Rely on the timing of the whole platform

and Application Levels at the same time.

**information**

*Upstream requirements:* [RS\\_Main\\_01026](#page-44-13)

**mation**

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

*Dependencies:* RS\_LT\_00051

-

d

c

[\[RS\\_LT\\_00005\]](#page-20-3) [\[RS\\_LT\\_00006\]](#page-20-4) [\[RS\\_LT\\_00007\]](#page-21-4) [\[RS\\_LT\\_00008\]](#page-21-5) [\[RS\\_LT\\_00009\]](#page-22-2) [\[RS\\_LT\\_00010\]](#page-22-3) [\[RS\\_LT\\_00011\]](#page-23-2) [\[RS\\_LT\\_00012\]](#page-23-3) [\[RS\\_LT\\_00013\]](#page-24-2) [\[RS\\_LT\\_00014\]](#page-25-2) [\[RS\\_LT\\_00016\]](#page-25-3) [\[RS\\_LT\\_00017\]](#page-26-2) [\[RS\\_LT\\_00018\]](#page-26-3) [\[RS\\_LT\\_00019\]](#page-27-2) [\[RS\\_LT\\_00020\]](#page-27-3) [\[RS\\_LT\\_00021\]](#page-28-2) [\[RS\\_LT\\_00023\]](#page-29-2) [\[RS\\_LT\\_00024\]](#page-29-3) [\[RS\\_LT\\_00025\]](#page-30-2) [\[RS\\_LT\\_00026\]](#page-31-2) [\[RS\\_LT\\_00030\]](#page-33-1) [\[RS\\_LT\\_00032\]](#page-34-2) [\[RS\\_LT\\_00033\]](#page-35-3) [\[RS\\_LT\\_00034\]](#page-35-4) [\[RS\\_LT\\_00035\]](#page-36-2) [\[RS\\_LT\\_00036\]](#page-37-5) [\[RS\\_LT\\_00038\]](#page-38-1) [\[RS\\_LT\\_00039\]](#page-39-2) [\[RS\\_LT\\_00040\]](#page-39-3) [\[RS\\_LT\\_00041\]](#page-40-3)

[\[RS\\_LT\\_00043\]](#page-17-1) [\[RS\\_LT\\_00044\]](#page-18-2) [\[RS\\_LT\\_00045\]](#page-18-3) [\[RS\\_LT\\_00046\]](#page-19-3) [\[RS\\_LT\\_00051\]](#page-13-2) [\[RS\\_LT\\_00052\]](#page-14-1)

[\[RS\\_LT\\_00004\]](#page-19-2) [\[RS\\_LT\\_00005\]](#page-20-3) [\[RS\\_LT\\_00006\]](#page-20-4) [\[RS\\_LT\\_00007\]](#page-21-4) [\[RS\\_LT\\_00008\]](#page-21-5) [\[RS\\_LT\\_00009\]](#page-22-2) [\[RS\\_LT\\_00010\]](#page-22-3) [\[RS\\_LT\\_00011\]](#page-23-2) [\[RS\\_LT\\_00012\]](#page-23-3) [\[RS\\_LT\\_00013\]](#page-24-2) [\[RS\\_LT\\_00014\]](#page-25-2) [\[RS\\_LT\\_00016\]](#page-25-3) [\[RS\\_LT\\_00017\]](#page-26-2) [\[RS\\_LT\\_00018\]](#page-26-3) [\[RS\\_LT\\_00019\]](#page-27-2) [\[RS\\_LT\\_00020\]](#page-27-3) [\[RS\\_LT\\_00021\]](#page-28-2) [\[RS\\_LT\\_00023\]](#page-29-2) [\[RS\\_LT\\_00024\]](#page-29-3) [\[RS\\_LT\\_00025\]](#page-30-2) [\[RS\\_LT\\_00026\]](#page-31-2) [\[RS\\_LT\\_00028\]](#page-32-5) [\[RS\\_LT\\_00029\]](#page-32-4) [\[RS\\_LT\\_00030\]](#page-33-1) [\[RS\\_LT\\_00031\]](#page-34-3) [\[RS\\_LT\\_00032\]](#page-34-2) [\[RS\\_LT\\_00033\]](#page-35-3) [\[RS\\_LT\\_00034\]](#page-35-4) [\[RS\\_LT\\_00035\]](#page-36-2) [\[RS\\_LT\\_00036\]](#page-37-5) [\[RS\\_LT\\_00037\]](#page-37-6) [\[RS\\_LT\\_00038\]](#page-38-1) [\[RS\\_LT\\_00039\]](#page-39-2) [\[RS\\_LT\\_00040\]](#page-39-3) [\[RS\\_LT\\_00041\]](#page-40-3) [\[RS\\_LT\\_00056\]](#page-30-3)

[\[RS\\_LT\\_00047\]](#page-11-5) [\[RS\\_LT\\_00048\]](#page-11-6) [\[RS\\_LT\\_00049\]](#page-12-2)

[\[RS\\_LT\\_00002\]](#page-16-4) [\[RS\\_LT\\_00003\]](#page-16-3) [\[RS\\_LT\\_00035\]](#page-36-2)

[\[RS\\_LT\\_00059\]](#page-41-0) [\[RS\\_LT\\_00060\]](#page-42-0) [\[RS\\_LT\\_00061\]](#page-42-1)

[\[RS\\_LT\\_00050\]](#page-13-3) [\[RS\\_LT\\_00057\]](#page-12-3)

[\[RS\\_LT\\_00022\]](#page-28-3) [\[RS\\_LT\\_00027\]](#page-31-3)

[\[RS\\_LT\\_00056\]](#page-30-3) [\[RS\\_LT\\_00058\]](#page-40-4)

[\[RS\\_LT\\_00013\]](#page-24-2) [\[RS\\_LT\\_00014\]](#page-25-2)

[\[RS\\_LT\\_00029\]](#page-32-4)

[\[RS\\_LT\\_00058\]](#page-40-4)

[\[RS\\_LT\\_00016\]](#page-25-3)

[\[RS\\_LT\\_00039\]](#page-39-2)

[\[RS\\_LT\\_00062\]](#page-43-0)

**Table 5.1: Requirements Tracing**

45 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-44-0"></span>**5 Requirements Tracing**

<span id="page-44-2"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-44-6"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

<span id="page-44-10"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-44-1"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered

<span id="page-44-5"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-44-8"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-44-11"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access

<span id="page-44-9"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-44-13"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

software architecture

to non-volatile memory

<span id="page-44-12"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_LT\\_00042\]](#page-41-3)

profiling on the target and onboard

software standards and consolidate de-facto standards for basic software

automotive communication standards

**Requirement Description Satisfied by**

Communication Interface

access to ECU data and services

<span id="page-44-7"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_LT\\_00013\]](#page-24-2) [\[RS\\_LT\\_00014\]](#page-25-2)

of these.

The following table references the features specified in [\[6\]](#page-45-6) and links to the fulfillments

<span id="page-44-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_LT\\_00001\]](#page-15-1) [\[RS\\_LT\\_00003\]](#page-16-3) [\[RS\\_LT\\_00004\]](#page-19-2)

<span id="page-44-3"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_LT\\_00001\]](#page-15-1) [\[RS\\_LT\\_00002\]](#page-16-4) [\[RS\\_LT\\_00003\]](#page-16-3)

<span id="page-45-0"></span>**6 References**

<span id="page-45-2"></span>[2] Glossary

<span id="page-45-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-45-5"></span>[5] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

AUTOSAR\_FO\_RS\_Main

<span id="page-45-6"></span>[6] Main Requirements

<span id="page-45-3"></span>[3] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-45-4"></span>[4] Specification of Diagnostic Event Manager

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

46 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-46-0"></span>**A Change History**

**lease R23-11**

**Number Heading**

[\[RS\\_LT\\_00001\]](#page-15-1) [\[RS\\_LT\\_00002\]](#page-16-4) [\[RS\\_LT\\_00003\]](#page-16-3) [\[RS\\_LT\\_00004\]](#page-19-2) [\[RS\\_LT\\_00005\]](#page-20-3) [\[RS\\_LT\\_00006\]](#page-20-4) [\[RS\\_LT\\_00007\]](#page-21-4) [\[RS\\_LT\\_00008\]](#page-21-5) [\[RS\\_LT\\_00009\]](#page-22-2) [\[RS\\_LT\\_00010\]](#page-22-3) [\[RS\\_LT\\_00011\]](#page-23-2) [\[RS\\_LT\\_00012\]](#page-23-3) [\[RS\\_LT\\_00013\]](#page-24-2) [\[RS\\_LT\\_00014\]](#page-25-2) [\[RS\\_LT\\_00016\]](#page-25-3) [\[RS\\_LT\\_00017\]](#page-26-2) [\[RS\\_LT\\_00018\]](#page-26-3) [\[RS\\_LT\\_00019\]](#page-27-2) [\[RS\\_LT\\_00020\]](#page-27-3) [\[RS\\_LT\\_00021\]](#page-28-2) [\[RS\\_LT\\_00022\]](#page-28-3) [\[RS\\_LT\\_00023\]](#page-29-2) [\[RS\\_LT\\_00024\]](#page-29-3) [\[RS\\_LT\\_00025\]](#page-30-2) [\[RS\\_LT\\_00026\]](#page-31-2) [\[RS\\_LT\\_00027\]](#page-31-3) [\[RS\\_LT\\_00028\]](#page-32-5)

<span id="page-46-2"></span>**A.1.1 Added Requirements in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-46-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

5

47 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

specification items do not appear as hyperlinks in the document.

4

[\[RS\\_LT\\_00041\]](#page-40-3) LT shall be a central software component for the log and trace functionality.

production phase.

[\[RS\\_LT\\_00059\]](#page-41-0) LT shall provide an interface for trace points [\[RS\\_LT\\_00060\]](#page-42-0) LT shall send modeled trace messages [\[RS\\_LT\\_00061\]](#page-42-1) Tracing shall be configurable at compile time

<span id="page-47-0"></span>**A.1.2 Changed Requirements in R23-11**

[\[RS\\_LT\\_00062\]](#page-43-0) LT shall be configurable to use ARTI to process the tracing information

**Table A.1: Added Requirements in R23-11**

48 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

The Log and trace SW component shall be part of the system during

**Number Heading**

[\[RS\\_LT\\_00029\]](#page-32-4) [\[RS\\_LT\\_00030\]](#page-33-1) [\[RS\\_LT\\_00031\]](#page-34-3) [\[RS\\_LT\\_00032\]](#page-34-2) [\[RS\\_LT\\_00033\]](#page-35-3) [\[RS\\_LT\\_00034\]](#page-35-4) [\[RS\\_LT\\_00035\]](#page-36-2) [\[RS\\_LT\\_00036\]](#page-37-5) [\[RS\\_LT\\_00037\]](#page-37-6) [\[RS\\_LT\\_00038\]](#page-38-1) [\[RS\\_LT\\_00039\]](#page-39-2) [\[RS\\_LT\\_00040\]](#page-39-3)

[\[RS\\_LT\\_00042\]](#page-41-3)

[\[RS\\_LT\\_00043\]](#page-17-1) [\[RS\\_LT\\_00044\]](#page-18-2) [\[RS\\_LT\\_00045\]](#page-18-3) [\[RS\\_LT\\_00046\]](#page-19-3) [\[RS\\_LT\\_00047\]](#page-11-5) [\[RS\\_LT\\_00048\]](#page-11-6) [\[RS\\_LT\\_00049\]](#page-12-2) [\[RS\\_LT\\_00050\]](#page-13-3) [\[RS\\_LT\\_00051\]](#page-13-2) [\[RS\\_LT\\_00052\]](#page-14-1) [\[RS\\_LT\\_00056\]](#page-30-3) [\[RS\\_LT\\_00057\]](#page-12-3) [\[RS\\_LT\\_00058\]](#page-40-4)

none

<span id="page-48-0"></span>**A.1.3 Deleted Requirements in R23-11**

<span id="page-48-2"></span>**A.2.1 Added Requirements in R24-11**

<span id="page-48-3"></span>**A.2.2 Changed Requirements in R24-11**

<span id="page-48-4"></span>**A.2.3 Deleted Requirements in R24-11**

[\[RS\\_LT\\_00059\]](#page-41-0) LT shall provide an interface for trace points [\[RS\\_LT\\_00060\]](#page-42-0) LT shall send modeled trace messages [\[RS\\_LT\\_00061\]](#page-42-1) Tracing shall be configurable at compile time

**lease R24-11**

**Number Heading**

<span id="page-48-1"></span>**A.2 Change History of this document according to AUTOSAR Re-**

[\[RS\\_LT\\_00062\]](#page-43-0) LT shall be configurable to use ARTI to process the tracing information

**Table A.2: Changed Requirements in R24-11**

49 of 49 Document ID 350: AUTOSAR\_FO\_RS\_LogAndTrace

none

none

none