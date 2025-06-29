• Offset corrections in Storage Header

• Segmentation-Information refinement

• LogLevel type "Information" updated

• Context IDs for the framework reserved

• Optional fragmentation (segmentation)

• Support of long Appl-IDs and

in response parameter of

• Introduction of v2 of the protocol.

GetLogInfo().

• Add support for specific format and precision coding (TYFM & TYPR).

• Fix RestoreToFactoryDefault() to ResetToFactoryDefault() and fixes

• Non-VerboseMessage-format-ARXML is now in TPS LogAndTrace Extract.

header allowed

Context-IDs added

**Document Title** Log and Trace Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 787

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

Specification

**Document Change History**

5

1 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• Restructured document for better differentiation between verbose and

• Improved definition of "first" DLT

• Reworked Use Case diagrams

• Fixed contradicting message counter

• Added Proposal Usage of LogLevels

• Added Recommendation to transmit IDs

• Changed Document Status from Final to

• LT Command SyncTimeStamp added

• Enhanced formal quality of requirements

non-verbose mode

arguments

requirements

of arbitrary length

• No content changes

• Editorial changes

• No content changes

• No content changes

format (Big-endian)

• Initial Release

2 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

and requirements tracing

• Added requirement for the header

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

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.2

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-6-0) 7

[2 Use Cases](#page-9-0) 10

[3 Related documentation](#page-14-0) 15

[4 Definition of terms and acronyms](#page-17-0) 18

[5 Protocol specification](#page-19-0) 20

4 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . . 15 [3.2 Requirements Traceability](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Definition of terms](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[5.1 Message format](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.1 Base Header](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.1.1 Header Type](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1.2 Message Counter](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [5.1.1.3 Message Length](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [5.1.1.4 Conditional "Message Info"](#page-23-1) . . . . . . . . . . . . . . . 24 [5.1.1.5 Conditional "Number of Arguments"](#page-26-0) . . . . . . . . . . 27 [5.1.1.6 Conditional "ns-Timestamp"](#page-26-1) . . . . . . . . . . . . . . . 27 [5.1.1.7 Conditional "Message ID"](#page-27-0) . . . . . . . . . . . . . . . . 28 [5.1.2 Extension Header](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.1.2.1 Optional ECU-ID](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [5.1.2.2 Optional Application ID and Context ID](#page-30-1) . . . . . . . . . 31 [5.1.2.3 Optional Session ID](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [5.1.2.4 Optional Source File Name and Source Line Number](#page-31-1) . 32 [5.1.2.5 Optional Tags](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [5.1.2.6 Optional Privacy Level](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [5.1.2.7 Optional Message Segmentation Information](#page-34-0) . . . . . 35 [5.1.3 Body/Payload format](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [5.1.3.1 Payload in Non-Verbose Mode](#page-36-1) . . . . . . . . . . . . . 37

> [5.1.3.1.1 Assembly of Non-Static Data](#page-38-0) . . . . . . . . . . . 39 [5.1.3.1.2 Description Format for transmitted Data](#page-39-0) . . . . . 40

[2.1 Use Case general logging with Dlt](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Use Case tracing of VFB](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Use Case runtime configuration of Dlt](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [2.4 Use Case non-verbose mode](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Protocol purpose and objectives](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Applicability of the protocol](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Safety and security considerations](#page-7-2) . . . . . . . . . . . . . . . . 8 [1.2.2 Constraints and assumptions](#page-7-3) . . . . . . . . . . . . . . . . . . . 8 [1.2.3 Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3.1 Dependencies to the Application Layer](#page-8-2) . . . . . . . . . . . . . 9

**Contents**

[5.1.3.2 Payload in Verbose Mode](#page-39-1) . . . . . . . . . . . . . . . . 40

[5.1.3.2.1 Dlt Message Format in General](#page-39-2) . . . . . . . . . 40 [5.1.3.2.2 Data Payload](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [5.1.3.2.3 Type Info](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [5.1.3.2.3.1 Bits Type Length \(TYLE\)](#page-44-0) . . . . . . . . . 45 [5.1.3.2.3.2 Bit Variable Info \(VARI\)](#page-44-1) . . . . . . . . . . 45 [5.1.3.2.3.3 Bit Fixed Point \(FIXP\)](#page-44-2) . . . . . . . . . . . 45 [5.1.3.2.3.4 Bits Type Format \(TYFM\)](#page-45-0) . . . . . . . . . 46 [5.1.3.2.3.5 Bits Type Precision \(TYPR\)](#page-47-0) . . . . . . . . 48 [5.1.3.2.3.6 Type Bool \(BOOL\)](#page-49-0) . . . . . . . . . . . . . 50

[5.1.3.2.3.7 Type Signed \(SINT\) and Type Unsigned](#page-49-1)

[5.1.3.2.4 Example of representation of natural data type](#page-55-1)

[5.2 Message types](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.2.1 Data Messages](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.2.2 Control Messages](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.3 Services / Commands](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.3.1 Set Log Level](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [5.3.2 Set Trace Status](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [5.3.3 Get Log Info](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.3.4 Get Default Log Level](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [5.3.5 Store Configuration](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . 67 [5.3.6 Reset to Factory Default](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [5.3.7 SetMessageFiltering](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . 68 [5.3.8 Set Default LogLevel](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [5.3.9 Set Default Trace Status](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [5.3.10 Get ECU Software Version](#page-69-1) . . . . . . . . . . . . . . . . . . . . 70 [5.3.11 Get Default Trace Status](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [5.3.12 Get LogChannel Names](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . 71 [5.3.13 Get Trace Status](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.3.14 Set LogChannel Assignment](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [5.3.15 Set LogChannel Threshold](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [5.3.16 Get LogChannel Threshold](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [5.3.17 Buffer Overflow Notification](#page-74-1) . . . . . . . . . . . . . . . . . . . . 75 [5.3.18 Call SWC Injection](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [5.3.19 DLT Commands \(deprecated\)](#page-76-0) . . . . . . . . . . . . . . . . . . 77 [5.4 External Client / Tool](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [5.4.1 Extensions for storing in a database/file](#page-77-1) . . . . . . . . . . . . . 78 [5.5 Sequences \(lower layer\)](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79

5 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[5.1.3.2.3.8 Type Float \(FLOA\)](#page-51-0) . . . . . . . . . . . . . 52 [5.1.3.2.3.9 Type String \(STRG\)](#page-51-1) . . . . . . . . . . . . 52 [5.1.3.2.3.10 Type Array \(ARAY\)](#page-52-0) . . . . . . . . . . . . . 53 [5.1.3.2.3.11 Type Struct \(STRU\)](#page-53-0) . . . . . . . . . . . . 54 [5.1.3.2.3.12 Type Raw \(RAWD\)](#page-54-0) . . . . . . . . . . . . . 55 [5.1.3.2.3.13 Type Trace Info \(TRAI\)](#page-55-0) . . . . . . . . . . . 56

[argument](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56

[\(UINT\)](#page-49-1) . . . . . . . . . . . . . . . . . . . . 50

[5.5.1 States](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [5.5.2 Control flow / Transitions](#page-78-2) . . . . . . . . . . . . . . . . . . . . . 79 [5.5.2.1 Transmission of Dlt Data Message](#page-78-3) . . . . . . . . . . . 79 [5.5.2.2 Set LogLevel Filter](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [5.5.2.3 Buffer Overflow](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81

[5.6 Error Handling](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [5.6.1 Error messages](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [5.6.1.1 Buffer Overflow](#page-80-3) . . . . . . . . . . . . . . . . . . . . . . 81 [5.6.1.2 Answering a Command with "ERROR"](#page-81-0) . . . . . . . . . 82 [5.6.1.3 Answering a Command with "NOT SUPPORTED"](#page-81-1) . . 82 [5.6.2 Error resolution](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [5.6.2.1 Transmission Retry](#page-82-1) . . . . . . . . . . . . . . . . . . . . 83

[6 Configuration specification](#page-83-0) 84

[7 Protocol usage and guidelines](#page-85-0) 86

[A Change History](#page-88-0) 89

6 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[R23-11](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [A.1.1 Added Specification Items in R23-11](#page-88-2) . . . . . . . . . . . . . . . 89 [A.1.2 Changed Specification Items in R23-11](#page-93-0) . . . . . . . . . . . . . 94 [A.1.3 Deleted Specification Items in R23-11](#page-93-1) . . . . . . . . . . . . . . 94

[A.1 Change History of this document according to AUTOSAR Release](#page-88-1)

[7.1 Proposal for usage of Log Levels](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . 86 [7.1.1 Log Level FATAL \(DLT\\_LOG\\_FATAL\)](#page-85-2) . . . . . . . . . . . . . . . 86 [7.1.2 Log Level ERROR \(DLT\\_LOG\\_ERROR\)](#page-85-3) . . . . . . . . . . . . . 86 [7.1.3 Log level WARNING \(DLT\\_LOG\\_WARNING\)](#page-86-0) . . . . . . . . . . 87 [7.1.4 Log level INFO \(DLT\\_LOG\\_INFO\)](#page-86-1) . . . . . . . . . . . . . . . . 87 [7.1.5 Log level DEBUG \(DLT\\_LOG\\_DEBUG\)](#page-87-0) . . . . . . . . . . . . . 88 [7.1.6 Log level VERBOSE \(DLT\\_LOG\\_VERBOSE\)](#page-87-1) . . . . . . . . . . 88

[6.1 Base Header](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [6.1.1 Header Type 2 \(HTYP2\)](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . 84 [6.1.2 Message Info \(MSIN\)](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . 84 [6.2 Extension Header](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.3 Published Information](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

<span id="page-6-0"></span>**1 Introduction and overview**

non-volatile (if supported by hardware).

version in a backward-compatible way. These are:

• Tags for message filtering and Privacy Flags.

"SyncTimeStamp" is no more needed and got removed.

the AUTOSAR Protocol Dlt.

cations bus.

cations bus.

This protocol specification defines the format, message sequences and semantics of

The protocol allows sending Diagnostic, Log and Trace information onto the communi-

Therefore, the Dlt module collects debug information from applications or other software modules, adds metadata to the debug information, and sends it to the communi-

In addition, the Dlt Protocol allows filtering of debug information depending on the severity level, e.g. "fatal", "error" or "information". This filter can be modified during runtime via Dlt Control Messages sent by an external Logging Tool to the Dlt module.

It is also possible to directly inform applications about the new filter level to only generate debug information especially for this selected severity level, assign messages to another communications bus at runtime, or to store the modified Dlt configuration

**Figure 1.1: Location of the Dlt Protocol**

While the version "1" of the protocol still keeps its validity (look up [\[1,](#page-14-2) PRS LogAndTrace Protocol-R20-11], Log and Trace Protocol Specification from R20-11), version "2" of the protocol, as specified in this document, increases flexibility for the required use cases and introduces new features, which can't be anymore added to the previous protocol

• Improved Timestamp with a nanosecond resolution and a possible time span of thousands of years. In connection with that, the ServiceID / command 0x24 /

7 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• Long IDs for ECU, Application and Context names are now already supported in

• The same applies for a possible source file name and line number information.

The used "flag-length-value" approach leaves room for future extensions of the protocol

Additionally, strings in the Log and Trace message do not need any more a null-

The Dlt protocol can be used at the ECU development phase to log and store debug

It is intended to use the Dlt Protocol at the development phase of an ECU. It is assumed to use an external logging and tracing tool to store the debug information generated by

This logging and tracing tool is also needed to modify the filter setting at runtime if

It is highly recommended to deactivate the Dlt functionality after the development phase

The activation and deactivation of the Dlt functionality should be done using a security

The Dlt Protocol is designed to work "connectionless". This means that no external communication or other stimulation is needed to use the Dlt protocol. See also [\[2,](#page-14-3)

Although there is no need to connect an external logging tool, it makes sense having one, which stores and interprets the received debug messages. This device can also be used to generate Dlt Control Messages to influence the ECU, like modifying the filter

8 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

setting (i.e. change the severity level of the debug information).

is over. In particular, the Injection-Feature should be deactivated in any case!

wanted, or to store the current Dlt configuration of the ECU persistently.

the header section of the Log and Trace message.

termination, since the length value for a string is already enough.

without breaking the compatibility with current features.

<span id="page-7-0"></span>**1.1 Protocol purpose and objectives**

information externally on a logging device.

<span id="page-7-1"></span>**1.2 Applicability of the protocol**

<span id="page-7-2"></span>**1.2.1 Safety and security considerations**

<span id="page-7-3"></span>**1.2.2 Constraints and assumptions**

the ECU.

mechanism.

ISO/IEC 7498-1];

The available (free) bandwidth of the communications bus should be taken into consid-

To transmit Dlt messages, the applications need to know whether to send the Dlt mes-

In addition, the applications may offer the possibility to get informed about a filter setting change. For this purpose, the applications should register themselves at the Dlt

9 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

eration to not influence the regular communication too much.

<span id="page-8-2"></span>**1.3.1 Dependencies to the Application Layer**

sages using the verbose or non-verbose mode.

<span id="page-8-0"></span>**1.2.3 Limitations**

<span id="page-8-1"></span>**1.3 Dependencies**

module.

This chapter describes the use cases which can be realized by an environment of an

Although the Dlt protocol is bus agnostic, it is recommended to use communications

**Figure 2.1: General logging with Dlt**

10 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(1) An application/SW-C is providing a log message to the Dlt module.

busses with higher bandwidth like Ethernet. Nonetheless it is not limited to it.

<span id="page-9-0"></span>**2 Use Cases**

ECU which implements the Dlt Protocol.

<span id="page-9-1"></span>**2.1 Use Case general logging with Dlt**

(2) The log message is either filtered or a Dlt message is created by the Dlt module

**Figure 2.2: Tracing of VFB**

(1) Middleware calls the macro provided by Dlt module which calls the Dlt API gener-

11 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

which implements the Dlt Protocol. (Depending on log level.)

(4) An external client receives and stores the Dlt message.

<span id="page-10-0"></span>**2.2 Use Case tracing of VFB**

ating the trace message.

(3) The Dlt module sends the Dlt message to the communications bus.

(2) The Dlt module which implements the Dlt Protocol sends the trace message to the

**Figure 2.3: Runtime configuration of Dlt**

(1) An external client sets the log and trace level and sends the changes to the Dlt

12 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

module which implements the Dlt protocol.

(3) The Dlt communication module forwards the trace message to the network.

implemented Dlt communication module interface.

(4) An external client receives and stores the trace messages.

<span id="page-11-0"></span>**2.3 Use Case runtime configuration of Dlt**

(2) Via a Dlt control message the change is sent to the Dlt module which implements

To reduce the amount of traffic on the bus, it can be avoided to send meta data about

Instead, an external file holds the information how the payload shall be interpreted. The external Dlt client merges and stores these meta data with the received parameter

13 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(3) The Dlt module adapts its configuration of filter settings accordingly.

(4) The Dlt module informs the application about the new log level.

<span id="page-12-0"></span>**2.4 Use Case non-verbose mode**

variables on the communications bus.

the Dlt protocol.

values.

**Figure 2.4: Logging in non-verbose mode**

14 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(1) An application/SW-C is providing non-verbose logging data to the Dlt module.

(3) The Dlt module sends the Dlt message to the communications bus.

(4) An external client fetches meta information from an external file.

(2) The Dlt module filters and generates the Dlt message.

(5) The merged information is stored by an external client.

<span id="page-14-0"></span>**3 Related documentation**

ence Model

<https://www.iso.org> ISO/IEC 7498-1:1994

<span id="page-14-4"></span>[3] Log And Trace Extract Template

AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-2"></span>[1] Log and Trace Protocol Specification with protocol version "1" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R20-11

<span id="page-14-5"></span>[4] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

<span id="page-14-3"></span>[2] Information processing systems – Open Systems Interconnection – Basic Refer-

15 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_00292\]](#page-78-4) [\[PRS\\_Dlt\\_00320\]](#page-23-3) [\[PRS\\_Dlt\\_00324\]](#page-23-4) [\[PRS\\_Dlt\\_00325\]](#page-24-0) [\[PRS\\_Dlt\\_00326\]](#page-26-3) [\[PRS\\_Dlt\\_00404\]](#page-78-5) [\[PRS\\_Dlt\\_00405\]](#page-77-2) [\[PRS\\_Dlt\\_00427\]](#page-77-3) [\[PRS\\_Dlt\\_00614\]](#page-23-5) [\[PRS\\_Dlt\\_00618\]](#page-23-6) [\[PRS\\_Dlt\\_00619\]](#page-24-1) [\[PRS\\_Dlt\\_00620\]](#page-25-0) [\[PRS\\_Dlt\\_00621\]](#page-25-1) [\[PRS\\_Dlt\\_00622\]](#page-25-2) [\[PRS\\_Dlt\\_00641\]](#page-76-1) [\[PRS\\_Dlt\\_01001\]](#page-19-3) [\[PRS\\_Dlt\\_01002\]](#page-20-1) [\[PRS\\_Dlt\\_01003\]](#page-20-2) [\[PRS\\_Dlt\\_01004\]](#page-20-3) [\[PRS\\_Dlt\\_01005\]](#page-20-4) [\[PRS\\_Dlt\\_01006\]](#page-20-5) [\[PRS\\_Dlt\\_01007\]](#page-21-0) [\[PRS\\_Dlt\\_01008\]](#page-21-1) [\[PRS\\_Dlt\\_01009\]](#page-21-2) [\[PRS\\_Dlt\\_01010\]](#page-21-3) [\[PRS\\_Dlt\\_01011\]](#page-22-1) [\[PRS\\_Dlt\\_01015\]](#page-28-0)

[\[PRS\\_Dlt\\_01000\]](#page-19-4) [\[PRS\\_Dlt\\_01001\]](#page-19-3) [\[PRS\\_Dlt\\_01002\]](#page-20-1) [\[PRS\\_Dlt\\_01003\]](#page-20-2) [\[PRS\\_Dlt\\_01004\]](#page-20-3) [\[PRS\\_Dlt\\_01005\]](#page-20-4) [\[PRS\\_Dlt\\_01043\]](#page-34-1) [\[PRS\\_Dlt\\_01044\]](#page-34-2) [\[PRS\\_Dlt\\_01045\]](#page-34-3) [\[PRS\\_Dlt\\_01046\]](#page-35-0) [\[PRS\\_Dlt\\_01048\]](#page-35-1) [\[PRS\\_Dlt\\_01049\]](#page-35-2)

[\[PRS\\_Dlt\\_00613\]](#page-22-5) [\[PRS\\_Dlt\\_01046\]](#page-35-0) [\[PRS\\_Dlt\\_01048\]](#page-35-1)

[\[PRS\\_Dlt\\_01023\]](#page-30-5) [\[PRS\\_Dlt\\_01031\]](#page-33-2) [\[PRS\\_Dlt\\_01032\]](#page-33-3) [\[PRS\\_Dlt\\_01033\]](#page-33-4) [\[PRS\\_Dlt\\_01034\]](#page-33-5) [\[PRS\\_Dlt\\_01035\]](#page-33-6)

[\[PRS\\_Dlt\\_00353\]](#page-37-1) [\[PRS\\_Dlt\\_00378\]](#page-39-3) [\[PRS\\_Dlt\\_00409\]](#page-40-3) [\[PRS\\_Dlt\\_00459\]](#page-40-4) [\[PRS\\_Dlt\\_01037\]](#page-38-1) [\[PRS\\_Dlt\\_01052\]](#page-37-2)

[\[PRS\\_Dlt\\_00410\]](#page-44-3) [\[PRS\\_Dlt\\_00420\]](#page-51-3) [\[PRS\\_Dlt\\_00782\]](#page-41-0) [\[PRS\\_Dlt\\_00783\]](#page-42-0) [\[PRS\\_Dlt\\_00786\]](#page-45-1) [\[PRS\\_Dlt\\_00787\]](#page-45-2) [\[PRS\\_Dlt\\_00790\]](#page-46-0) [\[PRS\\_Dlt\\_00791\]](#page-46-1) [\[PRS\\_Dlt\\_00793\]](#page-46-2) [\[PRS\\_Dlt\\_00794\]](#page-46-3) [\[PRS\\_Dlt\\_00803\]](#page-49-2) [\[PRS\\_Dlt\\_01038\]](#page-44-4)

[\[PRS\\_Dlt\\_01050\]](#page-35-3) [\[PRS\\_Dlt\\_01051\]](#page-35-4)

<span id="page-15-0"></span>**3.2 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-15-13"></span><span id="page-15-1"></span>**[RS\_LT\_00014]** [\[PRS\\_Dlt\\_00378\]](#page-39-3) **[RS\_LT\_00016]** [\[PRS\\_Dlt\\_01000\]](#page-19-4)

<span id="page-15-6"></span>**[RS\_LT\_00024]** [\[PRS\\_Dlt\\_00126\]](#page-26-2)

<span id="page-15-15"></span>**[RS\_LT\_00030]** [\[PRS\\_Dlt\\_00651\]](#page-82-2)

<span id="page-15-3"></span>**[RS\_LT\_00002]** [\[PRS\\_Dlt\\_00120\]](#page-23-2) [\[PRS\\_Dlt\\_00126\]](#page-26-2) [\[PRS\\_Dlt\\_00135\]](#page-40-2)

<span id="page-15-2"></span>**[RS\_LT\_00013]** [\[PRS\\_Dlt\\_00314\]](#page-36-2) [\[PRS\\_Dlt\\_00315\]](#page-36-3) [\[PRS\\_Dlt\\_00409\]](#page-40-3)

<span id="page-15-4"></span>**[RS\_LT\_00017]** [\[PRS\\_Dlt\\_01004\]](#page-20-3) [\[PRS\\_Dlt\\_01012\]](#page-26-4) [\[PRS\\_Dlt\\_01013\]](#page-27-2)

<span id="page-15-5"></span>**[RS\_LT\_00018]** [\[PRS\\_Dlt\\_00105\]](#page-22-2) [\[PRS\\_Dlt\\_00106\]](#page-22-3) [\[PRS\\_Dlt\\_00319\]](#page-22-4)

<span id="page-15-9"></span>**[RS\_LT\_00021]** [\[PRS\\_Dlt\\_01020\]](#page-30-2) [\[PRS\\_Dlt\\_01021\]](#page-30-3) [\[PRS\\_Dlt\\_01022\]](#page-30-4)

<span id="page-15-11"></span><span id="page-15-8"></span>**[RS\_LT\_00022]** [\[PRS\\_Dlt\\_01017\]](#page-30-6) [\[PRS\\_Dlt\\_01018\]](#page-30-7) [\[PRS\\_Dlt\\_01019\]](#page-30-8) **[RS\_LT\_00023]** [\[PRS\\_Dlt\\_00134\]](#page-37-0) [\[PRS\\_Dlt\\_00314\]](#page-36-2) [\[PRS\\_Dlt\\_00315\]](#page-36-3)

<span id="page-15-14"></span>**[RS\_LT\_00025]** [\[PRS\\_Dlt\\_00156\]](#page-51-2) [\[PRS\\_Dlt\\_00157\]](#page-52-1) [\[PRS\\_Dlt\\_00373\]](#page-52-2)

<span id="page-15-12"></span>**[RS\_LT\_00026]** [\[PRS\\_Dlt\\_00134\]](#page-37-0) [\[PRS\\_Dlt\\_00353\]](#page-37-1) [\[PRS\\_Dlt\\_01037\]](#page-38-1)

5

16 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-15-7"></span>**[RS\_LT\_00027]** [\[PRS\\_Dlt\\_00352\]](#page-36-4) [\[PRS\\_Dlt\\_00624\]](#page-27-4)

<span id="page-15-10"></span>**[RS\_LT\_00020]** [\[PRS\\_Dlt\\_00322\]](#page-31-2) [\[PRS\\_Dlt\\_01024\]](#page-31-3)

[\[PRS\\_Dlt\\_01016\]](#page-28-1)

[\[PRS\\_Dlt\\_01014\]](#page-27-3)

[\[PRS\\_Dlt\\_01050\]](#page-35-3)

[\[PRS\\_Dlt\\_01036\]](#page-33-7)

[\[PRS\\_Dlt\\_01039\]](#page-44-5)

[\[PRS\\_Dlt\\_01052\]](#page-37-2)

[\[PRS\\_Dlt\\_00196\]](#page-61-2) [\[PRS\\_Dlt\\_00197\]](#page-63-1) [\[PRS\\_Dlt\\_00198\]](#page-66-2) [\[PRS\\_Dlt\\_00199\]](#page-66-3) [\[PRS\\_Dlt\\_00200\]](#page-67-2) [\[PRS\\_Dlt\\_00217\]](#page-75-1) [\[PRS\\_Dlt\\_00218\]](#page-75-2) [\[PRS\\_Dlt\\_00219\]](#page-75-3) [\[PRS\\_Dlt\\_00220\]](#page-75-4) [\[PRS\\_Dlt\\_00380\]](#page-68-1) [\[PRS\\_Dlt\\_00381\]](#page-68-2) [\[PRS\\_Dlt\\_00383\]](#page-69-2) [\[PRS\\_Dlt\\_00393\]](#page-69-3) [\[PRS\\_Dlt\\_00494\]](#page-70-2) [\[PRS\\_Dlt\\_00502\]](#page-70-3) [\[PRS\\_Dlt\\_00635\]](#page-58-4) [\[PRS\\_Dlt\\_00637\]](#page-72-1) [\[PRS\\_Dlt\\_00638\]](#page-71-1) [\[PRS\\_Dlt\\_00639\]](#page-73-1) [\[PRS\\_Dlt\\_00640\]](#page-74-2) [\[PRS\\_Dlt\\_00642\]](#page-81-2) [\[PRS\\_Dlt\\_00644\]](#page-81-3) [\[PRS\\_Dlt\\_00650\]](#page-81-4) [\[PRS\\_Dlt\\_01040\]](#page-59-1) [\[PRS\\_Dlt\\_01041\]](#page-59-2) [\[PRS\\_Dlt\\_01042\]](#page-59-3) [\[PRS\\_Dlt\\_01057\]](#page-60-2) [\[PRS\\_Dlt\\_01058\]](#page-62-0) [\[PRS\\_Dlt\\_01059\]](#page-64-0) [\[PRS\\_Dlt\\_01060\]](#page-71-2)

[\[PRS\\_Dlt\\_00147\]](#page-52-3) [\[PRS\\_Dlt\\_00148\]](#page-52-4) [\[PRS\\_Dlt\\_00149\]](#page-52-5) [\[PRS\\_Dlt\\_00150\]](#page-52-6) [\[PRS\\_Dlt\\_00152\]](#page-52-7) [\[PRS\\_Dlt\\_00153\]](#page-52-8) [\[PRS\\_Dlt\\_00160\]](#page-54-1) [\[PRS\\_Dlt\\_00161\]](#page-54-2) [\[PRS\\_Dlt\\_00169\]](#page-45-3) [\[PRS\\_Dlt\\_00170\]](#page-55-2) [\[PRS\\_Dlt\\_00172\]](#page-55-3) [\[PRS\\_Dlt\\_00173\]](#page-55-4) [\[PRS\\_Dlt\\_00175\]](#page-53-1) [\[PRS\\_Dlt\\_00176\]](#page-53-2) [\[PRS\\_Dlt\\_00177\]](#page-53-3) [\[PRS\\_Dlt\\_00354\]](#page-44-6) [\[PRS\\_Dlt\\_00355\]](#page-49-4) [\[PRS\\_Dlt\\_00356\]](#page-50-0) [\[PRS\\_Dlt\\_00357\]](#page-50-1) [\[PRS\\_Dlt\\_00358\]](#page-50-2) [\[PRS\\_Dlt\\_00362\]](#page-51-5) [\[PRS\\_Dlt\\_00363\]](#page-51-6) [\[PRS\\_Dlt\\_00364\]](#page-54-3) [\[PRS\\_Dlt\\_00369\]](#page-49-5) [\[PRS\\_Dlt\\_00370\]](#page-50-3) [\[PRS\\_Dlt\\_00371\]](#page-51-7) [\[PRS\\_Dlt\\_00372\]](#page-53-4) [\[PRS\\_Dlt\\_00374\]](#page-54-4) [\[PRS\\_Dlt\\_00375\]](#page-55-5) [\[PRS\\_Dlt\\_00385\]](#page-49-6) [\[PRS\\_Dlt\\_00386\]](#page-50-4) [\[PRS\\_Dlt\\_00387\]](#page-50-5) [\[PRS\\_Dlt\\_00388\]](#page-50-6) [\[PRS\\_Dlt\\_00389\]](#page-45-4) [\[PRS\\_Dlt\\_00390\]](#page-51-8) [\[PRS\\_Dlt\\_00412\]](#page-50-7) [\[PRS\\_Dlt\\_00414\]](#page-53-5) [\[PRS\\_Dlt\\_00422\]](#page-49-7) [\[PRS\\_Dlt\\_00423\]](#page-49-8) [\[PRS\\_Dlt\\_00459\]](#page-40-4) [\[PRS\\_Dlt\\_00625\]](#page-40-5) [\[PRS\\_Dlt\\_00626\]](#page-41-1) [\[PRS\\_Dlt\\_00791\]](#page-46-1) [\[PRS\\_Dlt\\_00794\]](#page-46-3) [\[PRS\\_Dlt\\_00803\]](#page-49-2)

[\[PRS\\_Dlt\\_00785\]](#page-43-1) [\[PRS\\_Dlt\\_00786\]](#page-45-1) [\[PRS\\_Dlt\\_00787\]](#page-45-2) [\[PRS\\_Dlt\\_00788\]](#page-45-5) [\[PRS\\_Dlt\\_00789\]](#page-46-4) [\[PRS\\_Dlt\\_00790\]](#page-46-0) [\[PRS\\_Dlt\\_00791\]](#page-46-1) [\[PRS\\_Dlt\\_00792\]](#page-46-5) [\[PRS\\_Dlt\\_00793\]](#page-46-2) [\[PRS\\_Dlt\\_00794\]](#page-46-3) [\[PRS\\_Dlt\\_00795\]](#page-47-1) [\[PRS\\_Dlt\\_00796\]](#page-47-2) [\[PRS\\_Dlt\\_00797\]](#page-47-3) [\[PRS\\_Dlt\\_00798\]](#page-47-4) [\[PRS\\_Dlt\\_00799\]](#page-48-0) [\[PRS\\_Dlt\\_00800\]](#page-48-1) [\[PRS\\_Dlt\\_00801\]](#page-48-2) [\[PRS\\_Dlt\\_00802\]](#page-48-3) [\[PRS\\_Dlt\\_00803\]](#page-49-2) [\[PRS\\_Dlt\\_01025\]](#page-32-0) [\[PRS\\_Dlt\\_01026\]](#page-32-1) [\[PRS\\_Dlt\\_01027\]](#page-32-2) [\[PRS\\_Dlt\\_01028\]](#page-32-3) [\[PRS\\_Dlt\\_01029\]](#page-32-4)

4

<span id="page-16-3"></span>**[RS\_LT\_00032]** [\[PRS\\_Dlt\\_00187\]](#page-59-0) [\[PRS\\_Dlt\\_00194\]](#page-60-1) [\[PRS\\_Dlt\\_00195\]](#page-61-1)

<span id="page-16-7"></span>**[RS\_LT\_00037]** [\[PRS\\_Dlt\\_00648\]](#page-80-4) [\[PRS\\_Dlt\\_00649\]](#page-80-5) [\[PRS\\_Dlt\\_00769\]](#page-74-3)

<span id="page-16-2"></span>**[RS\_LT\_00044]** [\[PRS\\_Dlt\\_00135\]](#page-40-2) [\[PRS\\_Dlt\\_00139\]](#page-49-3) [\[PRS\\_Dlt\\_00145\]](#page-51-4)

<span id="page-16-1"></span>**[RS\_LT\_00056]** [\[PRS\\_Dlt\\_00782\]](#page-41-0) [\[PRS\\_Dlt\\_00783\]](#page-42-0) [\[PRS\\_Dlt\\_00784\]](#page-43-0)

<span id="page-16-0"></span>**[RS\_LT\_00058]** [\[PRS\\_Dlt\\_01053\]](#page-36-5) [\[PRS\\_Dlt\\_01054\]](#page-30-9) [\[PRS\\_Dlt\\_01055\]](#page-31-4)

**Table 3.1: RequirementsTracing**

17 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_01061\]](#page-72-2)

[\[PRS\\_Dlt\\_01030\]](#page-32-5)

[\[PRS\\_Dlt\\_01056\]](#page-31-5) [\[PRS\\_Dlt\\_01062\]](#page-36-6)

**Requirement Description Satisfied by**

<span id="page-16-4"></span>**[RS\_LT\_00033]** [\[PRS\\_Dlt\\_00197\]](#page-63-1)

<span id="page-16-6"></span><span id="page-16-5"></span>**[RS\_LT\_00039]** [\[PRS\\_Dlt\\_00199\]](#page-66-3) **[RS\_LT\_00040]** [\[PRS\\_Dlt\\_00205\]](#page-67-3)

<span id="page-17-0"></span>**4 Definition of terms and acronyms**

Dlt Diagnostic Log and Trace

LEN Overall Message Length MCNT Message Counter MSID Message ID MSIN Message Info MSTP Message Type MTIN Message Type Info NOAR Number of Arguments

**Abbreviation / Acronym Description** APID Application ID CNTI Content information

CTID Context ID

HTYP Header Type

TMSP Timestamp VERB Verbose

VERS Version Number

WSID With Session ID WSGM With Segmentation

WTGS With Tags

**Term Description**

<span id="page-17-1"></span>**4.1 Definition of terms**

WEID With ECU ID WPVL With Privacy Level

WACID With App- and Context ID

WSFLN With Source File Name and Line Number

Log and trace message A log and trace message contains all data and options to de-

Dlt User A Dlt User represents the source of a generated Dlt message.

Log Message A Log Message contains debug information like state changes or

Trace Message A Trace messages contains information, which has passed via

ECU ID The ECU ID is the name of an ECU, composed by 8-bit ASCII

Session A session is the logical entity of the source of log or trace mes-

Session ID The Session ID is the identification number of a log or trace ses-

Application ID Application ID is the name (or the abbreviation of it) of a SW-

18 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

message originates.

value changes.

the VFB.

sion.

message consists of a header and payload.

characters (e.g. "ABS0" or "InstrumentCluster").

scribe a log and trace event in a software. The log and trace

Possible users are Applications, RTE or other software modules.

sages. If a SW-C/application is instantiated several times, a session for each instance with a globally unique session ID is used.

C/application. It identifies the SW-C/application that log and trace

**Term Description**

Context ID Context ID is a user defined ID to group Log and Trace Messages

Message ID Messaged ID is the ID to characterize the information, which is

Log level A log level defines a classification for the severity grade of a Log

Trace status The trace status provides information if a trace message should

Log Channel A physical Communications Bus which is used to transmit Dlt

External client The external client is a tool to control, monitor and store the log/-

string For the Log and Trace Protocol a "string" defines a sequence of

Verbose Mode When the Dlt module is sending out Log and Trace information

in a Verbose Mode message.

19 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

mat information, length and so on. Non-Verbose Mode To reduce the network load on the communication channel, the

terminating item like the NUL-character (/0).

Message.

be sent.

messages.

generated by a SW-C/application. The following rules apply: • Each Application ID can own several Context IDs.

• Context IDs shall be unique within an Application ID.

transported by the message itself. A Message ID identifies a log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used for characterizing the payload of a message. A Message ID is statically fixed at development or configuration time and is used in

• The source of a log and trace message is identified using

• Context IDs are grouped by Application IDs.

the tuple "Application ID" and "Context ID".

conjunction with the "Non-Verbose Mode" (see later).

trace information provided by the ECUs using the Dlt module.

characters. Its length is either predefined by this document here, or there is a length specifier in front of it. The string contains only the character data for the text it represents without a special

onto the communication channel, the sent data message contains also predefined, static data elements like names, units, for-

Log and Trace data message contains as little of such metadata as possible. One of them is the Message-ID, which uniquely identifies this message and all of its content. All the above mentioned meta-data is handed over to the receiver via a separate extract file: together with the Message-ID, the receiver of a Non-Verbose Mode message can reassemble the complete content, like sent

8-bit ASCII characters compose the Context ID.

<span id="page-19-0"></span>**5 Protocol specification**

For both, debug data and control information, the same Dlt message format is used.

Base Header Extension Header (optional) **Payload**

the network byte order.c*[\(RS\\_LT\\_00016,](#page-15-1) [RS\\_LT\\_00013\)](#page-15-2)*

Note: "Network Byte Order" equals "Big Endian".

It consists of a "Base Header", an optional "Extension Header", and a Payload seg-

**Table 5.1: Dlt message format**

<span id="page-19-4"></span>**[PRS\_Dlt\_01000]** dThe "Base Header" and the "Extension Header" shall always use

**Figure 5.1: Base Header; (c): conditional**

<span id="page-19-3"></span>**[PRS\_Dlt\_01001]** dThe Base Header shall always consist of the following fields in the

The following fields of the Base Header are only contained if certain conditions are

20 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• Byte 0 - 3: HTYP2 (Header Type for protocol version "2")

met. The conditions are defined later in this sub-chapter.

• Byte 4: MCNT (Message Counter)

• Byte 5 - 6: LEN (Message Length)

c*[\(RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013\)](#page-15-2)*

<span id="page-19-1"></span>**5.1 Message format**

<span id="page-19-2"></span>**5.1.1 Base Header**

following order:

ment.

<span id="page-20-1"></span>**[PRS\_Dlt\_01002]** dIn addition, the Base Header shall also conditionally consist of the

Each element shall be added after the last existing element in the Base Header. There

**Note:** Since the above elements are conditional, an absolute byte position can't be given here, as they may shift due to the activation/deactivation of those conditional

<span id="page-20-2"></span>**[PRS\_Dlt\_01003]** dIf the Log and Trace message is a Data Message in Verbose Mode or a Control Message, the MSIN (Message Info) and NOAR (Number of arguments)

Note: The information, whether the Log and Trace message is a Data Message in Verbose or Non-Verbose Mode or a Control Message, is located in the HTYP2 - field sub-element "CNTI" (Content Info); see the following sub-chapter for more details.

<span id="page-20-3"></span>**[PRS\_Dlt\_01004]** dIf the Log and Trace message is a Data Message (Verbose Mode or Non-Verbose Mode), the TMSP2 (Timestamp) with a nanosecond resolution shall

<span id="page-20-4"></span>**[PRS\_Dlt\_01005]** dIf the Log and Trace message is a Non-Verbose Mode Data Message, the MSID (Message ID) shall be added to the Base Header.c*[\(RS\\_LT\\_00002,](#page-15-3)*

The "Header Type"-field for protocol version '2' (HTYP2) contains general information

Except for the three bits "Version Number" information, all other flags are used to indi-

<span id="page-20-5"></span>**[PRS\_Dlt\_01006]** dThe Header Type - field (HTYP2) shall be the first element of any

21 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• **"conditional"** means, the required usage is specified in this document.

cate conditional or optional later content in this Log and Trace message.

• **"optional"** means, the usage is application specific.

be added to the Base Header.c*[\(RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00017\)](#page-15-4)*

following fields in the following order:

fields (see above).

*[RS\\_LT\\_00013\)](#page-15-2)*

<span id="page-20-0"></span>**5.1.1.1 Header Type**

In this context here,

about the Log and Trace message.

Log and Trace message.c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• MSIN (Message Info) : length=1 byte

• MSID (Message ID) : length=4 bytes

• NOAR (Number of arguments) : length=1 byte

• TMSP2 (Timestamp version "2") : length=9 bytes

shall be no gap in between.c*[\(RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013\)](#page-15-2)*

shall be added to the Base Header.c*[\(RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013\)](#page-15-2)*

<span id="page-21-0"></span>**[PRS\_Dlt\_01007]** dThe size of the Header Type - field (HTYP2) shall be 32 bit.c*[\(RS\\_-](#page-15-3)*

<span id="page-21-1"></span>**[PRS\_Dlt\_01008]** dThe Header Type (HTYP2) shall contain the following information

*[LT\\_00002\)](#page-15-3)*

and shall be encoded in the following way:

• Bit 2: WEID (With ECU ID)

• Bit 4: WSID (With Session ID)

• Bit 9: WTGS (With Tags)

**Header Type (HTYP2)**

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• Bit 5-7: VERS (Version Number)

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation)

• 0x0: Verbose Mode Data Message;

• 0x2: Control Message;

• 0x3: reserved;

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

*[00002\)](#page-15-3)*

• 0x1: Non-Verbose Mode Data Message;

• Bit 0 - 1: CNTI (Content Information)

• Bit 3: WACID (With App- and Context ID)

• Bit 8: WSFLN (With Source File Name and Line Number)

• Bit 12 - 31: reserved (reserved by AUTOSAR for future usage)

0 **VERS WSID WACID WEID CNTI**

2-bit unsigned integer and shall be encoded in the following way:

Byte Bit 7 6 5 4 3 2 1 0

 reserved reserved reserved reserved **WSGM WPVL WTGS WSFLN** reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved **Table 5.2: Encoding of Header Type**

<span id="page-21-2"></span>**[PRS\_Dlt\_01009]** dThe two "CNTI"-bits (Content Info; bits 0 - 1 in HTYP2) shall be a

<span id="page-21-3"></span>**[PRS\_Dlt\_01010]** dThe "VERS"-bits (Version Number; bits 5 - 7 in HTYP2) shall be a 3-bit unsigned integer and shall contain the Log and Trace protocol version as defined by AUTOSAR. The version number valid for this specification release is "2".c*[\(RS\\_LT\\_-](#page-15-3)*

22 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Note: The "VERS"-bits are located at the same position like in version "1" of the proto-

<span id="page-22-1"></span>**[PRS\_Dlt\_01011]** dIf one of the following bits are set, the "Extension Header" shall be

Note: The details about the "Extension Header" and the correlation with the above

Also the bits 12 - 31 (currently "reserved by AUTOSAR for future usage") are intended

The Message Counter (MCNT) counts Dlt messages transmitted to a selected Log Channel. Each Log Channel needs to maintain its own Message Counter. On the receiver side, the Message Counter value can be evaluated to identify lost messages

<span id="page-22-4"></span>**[PRS\_Dlt\_00319]** dThe Message Counter is an unsigned 8-bit (0-255) integer.c*[\(RS\\_-](#page-15-5)*

<span id="page-22-5"></span>**[PRS\_Dlt\_00613]** dAfter initialization of the Dlt module, the Message Counter (MCNT)

<span id="page-22-2"></span>**[PRS\_Dlt\_00105]** dThe Message Counter shall be incremented by one for each Dlt

<span id="page-22-3"></span>**[PRS\_Dlt\_00106]** dIf the Message Counter reaches 255, the counter shall wrap around and start with the value '0' at the next Log and Trace message to be transmitted.c*[\(RS\\_-](#page-15-5)*

23 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

message that is transmitted to assigned LogChannel.c*[\(RS\\_LT\\_00018\)](#page-15-5)*

col. Therefore the receivers can always distinguish the protocol versions.

• Bit 8: WSFLN (With Source File Name and Line Number)

added after the "Base Header":

• Bit 2: WEID (With ECU ID)

• Bit 4: WSID (With Session ID)

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation))

mentioned bits are specified in a later sub-chapter.

to require the "Extension Header" in the future.

• Bit 9: WTGS (With Tags)

<span id="page-22-0"></span>**5.1.1.2 Message Counter**

shall be set to '0'.c*[\(RS\\_LT\\_00018\)](#page-15-5)*

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

to a certain level.

*[LT\\_00018\)](#page-15-5)*

*[LT\\_00018\)](#page-15-5)*

• Bit 3: WACID (With App- and Context ID)

<span id="page-23-3"></span>**[PRS\_Dlt\_00320]** dThe Message Length (LEN) field for the complete Log and Trace

<span id="page-23-5"></span>**[PRS\_Dlt\_00614]** dThe Message Length (LEN) field in the Base Header shall be set to the overall length in bytes of the complete Log and Trace message, which is the sum

This Message Length (LEN) contains the length of a single simple LogAndTraceMessage and is independent from any segmentation functionality, as specified later on (compare chapter [5.1.2.7"](#page-34-0)Optional Message Segmentation"). Therefore, the upper limit of a single simple LogAndTraceMessage is either limited by the underlying communication protocol / -medium or by the max.value of the LEN field (16bit): 65535.

Like specified above (refer [\[PRS\\_Dlt\\_01003\]](#page-20-2)), the MSIN (Message Info) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose

<span id="page-23-6"></span>**[PRS\_Dlt\_00618]** dThe Message Info field (MSIN) shall contain the following informa-

Name MTIN MSTP reserved Bit offset 7 6 5 4 3 2 1 0

**Table 5.3: Encoding of the Message Info field**

<span id="page-23-4"></span>**[PRS\_Dlt\_00324]** dThe Message Type (MSTP) shall be a 3-bit unsigned integer.c*[\(RS\\_-](#page-15-3)*

<span id="page-23-2"></span>**[PRS\_Dlt\_00120]** dThe Message Type (MSTP) shall have one of the following values:

24 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Mode or a Control Message, otherwise the MSIN is not part of the Base Header.

message in the Base Header shall be a 16-bit unsigned integer.c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• the length in bytes of the Base Header itself,

• the length in bytes of the optional Payload.

<span id="page-23-1"></span>**5.1.1.4 Conditional "Message Info"**

tion in the following order:

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

Byte 0

*[LT\\_00002\)](#page-15-3)*

• Bit 0: reserved (reserved)

Message Info (MSIN)

• Bit 1-3: MSTP (Message Type)

• Bit 4-7: MTIN (Message Type Info)

• the length in bytes of the optional Extension Header and

<span id="page-23-0"></span>**5.1.1.3 Message Length**

of:

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• 0x0: DLT\_TYPE\_LOG (Dlt Log Message)

• 0x4 - 0x7: Reserved

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

ger.c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• 0x1: DLT\_TYPE\_APP\_TRACE (Dlt Trace Message)

• 0x3: DLT\_TYPE\_CONTROL (Dlt Control Message)

• 0x2: DLT\_TYPE\_NW\_TRACE (Dlt Network Message)

**Figure 5.2: Dependency between the MSTP field and the MTIN field**

<span id="page-24-0"></span>**[PRS\_Dlt\_00325]** dThe Message Type Info field (MTIN) shall be a 4-bit unsigned inte-

<span id="page-24-1"></span>**[PRS\_Dlt\_00619]** dIf the MSTP field is set to 0x0 (i.e. Dlt Log Message), the Message Type Info field (MTIN) shall have one of the following values with the following meaning:

25 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 0x1: DLT\_LOG\_FATAL (Fatal system error)

• 0x7 - 0xF: Reserved

• 0x6 - 0xF: Reserved

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

meaning:

meaning:

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

meaning:

• 0x2: DLT\_LOG\_DLT\_ERROR (Application error)

• 0x1: DLT\_TRACE\_VARIABLE (Value of variable)

• 0x2: DLT\_TRACE\_FUNCTION\_IN (Call of a function)

• 0x4: DLT\_TRACE\_STATE (State of a State Machine)

• 0x5: DLT\_TRACE\_VFB (RTE events)

• 0x3: DLT\_TRACE\_FUNCTION\_OUT (Return of a function)

• 0x1: DLT\_NW\_TRACE\_IPC (Inter-Process-Communication)

• 0x3: DLT\_NW\_TRACE\_FLEXRAY (FlexRay Communications bus)

• 0x5: DLT\_NW\_TRACE\_ETHERNET (Ethernet Communications bus)

<span id="page-25-2"></span>**[PRS\_Dlt\_00622]** dIf the MSTP field is set to 0x3 (i.e. Dlt Control Message), the Message Type Info field (MTIN) shall have one of the following values with the following

26 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 0x6: DLT\_NW\_TRACE\_SOMEIP (Inter-SOME/IP Communication)

• 0x2: DLT\_NW\_TRACE\_CAN (CAN Communications bus)

• 0x4: DLT\_NW\_TRACE\_MOST (Most Communications bus)

• 0x7-0xF: User Defined (User defined settings)

• 0x3: DLT\_LOG\_WARN (Correct behavior cannot be ensured)

• 0x5: DLT\_LOG\_DEBUG (Message of LogLevel type "Debug")

• 0x4: DLT\_LOG\_INFO (Message of LogLevel type "Information")

• 0x6: DLT\_LOG\_VERBOSE (Message of LogLevel type "Verbose")

<span id="page-25-0"></span>**[PRS\_Dlt\_00620]** dIf the MSTP field is set to 0x1 (i.e. Dlt Trace Message), the Message Type Info field (MTIN) shall have one of the following values with the following

<span id="page-25-1"></span>**[PRS\_Dlt\_00621]** dIf the MSTP field is set to 0x2 (i.e. Dlt Network Message), the Message Type Info field (MTIN) shall have one of the following values with the following

• 0x1: DLT\_CONTROL\_REQUEST (Request Control Message)

• 0x3-0xF: Reserved

integer.c*[\(RS\\_LT\\_00002\)](#page-15-3)*

has been generated.

be 9 byte:

*[00017\)](#page-15-4)*

Note:

<span id="page-26-1"></span>**5.1.1.6 Conditional "ns-Timestamp"**

0 to 1.099.511.627.776s ~ 34.841 years

0 to 999999999ns [0x3B9A C9FF];

<span id="page-26-0"></span>**5.1.1.5 Conditional "Number of Arguments"**

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

Header.

*[LT\\_00024\)](#page-15-6)*

• 0x2: DLT\_CONTROL\_RESPONSE (Respond Control Message)

Like specified above (refer [\[PRS\\_Dlt\\_01003\]](#page-20-2)), the NOAR (Number of Arguments) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose Mode or a Control Message. Otherwise the NOAR is not part or the Base

Number of Arguments represents the number of consecutive parameters or the number

<span id="page-26-3"></span>**[PRS\_Dlt\_00326]** dThe Number of Arguments field (NOAR) shall be an 8-bit unsigned

<span id="page-26-2"></span>**[PRS\_Dlt\_00126]** dThe Number of Arguments field (NOAR) shall contain the number of provided arguments or control commands within the payload.c*[\(RS\\_LT\\_00002,](#page-15-3) [RS\\_-](#page-15-6)*

Like specified above (refer [\[PRS\\_Dlt\\_01004\]](#page-20-3)), the TMSP2 (ns-Timestamp) is added to the Base Header in case the Log and Trace message is a Data (Verbose Mode or

The conditional Timestamp is used to add timing information on when a Dlt message

<span id="page-26-4"></span>**[PRS\_Dlt\_01012] Format of ns-Timestamp** dThe length for the ns-timestamp shall

The time shall start from 1970-01-01, 00:00:00,00000, i.e. this timestamp shall be derived from an absolute / global time that has a Synchronized Time Base.c*[\(RS\\_LT\\_-](#page-15-4)*

27 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• The lower 4 byte / uint32 shall be the nanoseconds part of the timestamp.

• The upper 5 byte / 40 bits shall be the second's part of the timestamp.

Non-Verbose Mode), otherwise the TMSP2 is not part of the Base Header.

of consecutive control commands in the payload segment of one Dlt message.

Invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF];

<span id="page-27-2"></span>**[PRS\_Dlt\_01013] Format of ns-Timestamp for ECUs without a synchronized time base** dIf a specific ECU can't provide an absolute time starting from 1970-01-01, 00:00:00,00000 time, the bit 31 in the nanoseconds field shall be set and the time

<span id="page-27-3"></span>**[PRS\_Dlt\_01014] Substance of the ns-Timestamp** dThe ns-Timestamp value shall hold the time at the moment an LT User calls the LT module and hands over its LT

Like specified above (refer [\[PRS\\_Dlt\\_01005\]](#page-20-4)), the MSID (Message ID) is added to the Base Header in case the Log and Trace message is a Data Message in Non-Verbose

<span id="page-27-4"></span>**[PRS\_Dlt\_00624]** dThe Message ID shall be a 32-bit unsigned integer.c*[\(RS\\_LT\\_-](#page-15-7)*

Note: More details can be found in sub-chapter [5.1.3.1"](#page-36-1)Payload in Non-Verbose

The Extension Header contains additional data that facilitates the interpretation of the pure LT content. Thus, further properties of the LT content, such as the exact origin,

In case one of the following bits of the "HTYP2"-field in the Base Header are set to '1', additional information is transmitted which are defined in the Extension Header format:

28 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Bit 30 and 31 are reserved in this case.

<span id="page-27-0"></span>**5.1.1.7 Conditional "Message ID"**

content.c*[\(RS\\_LT\\_00017\)](#page-15-4)*

<span id="page-27-1"></span>**5.1.2 Extension Header**

• Bit 2: WEID (With ECU ID)

• Bit 4: WSID (With Session ID)

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation)

The basic design principles for the Extension Header are:

• Bit 9: WTGS (With Tags)

• Bit 3: WACID (With App- and Context ID)

• Bit 8: WSFLN (With Source File Name and Line Number)

are transmitted here.

*[00027\)](#page-15-7)*

Mode".

shall start from the ECU startup.c*[\(RS\\_LT\\_00017\)](#page-15-4)*

Mode, otherwise the MSID is not part of the Base Header.

4

• All of its fields are optional and therefore the complete Extension Header is op-

• Whether a specific field needs to be added to the Extension Header is indicated by the above mentioned bits ("flags") from the "HTYP2"-field in the Base Header.

• The order of the fields in the Extension Header is defined by the order of the

• A field consist of a length specifier and the value itself (there are a few exceptions

Len FLD1 = 2 Value FLD1 Len FLD2 = 6 Value FLD2 Len FLD<n> =

**Table 5.4: Schema for the Extension Header**

The length information for a specific field can also be '0'. In this case, no field value is

In order to allow for future expansions of the Extension Header without breaking backward compatibility, all further fields in the future must start with a 1 byte length information. In this way, an implementation according to the current specification can always move from field to field (and thus finally also to the end of the header), even if it can't

Future field elements in the Extension Header are enabled by using the reserved flags in the "HTYP2"-field from the Base Header: currently bits 11 - 31 (marked as "reserved

As a consequence for all new fields in the future / for all currently "reserved" flags: the number of flags in "HTYP2" which are set to "1" have to be equal with the number of

<span id="page-28-0"></span>**[PRS\_Dlt\_01015] Locate Extension Header after Base Header** dIf the Extension Header gets used, it shall be directly attached after the Base Header fields.c*[\(RS\\_LT\\_-](#page-15-3)*

<span id="page-28-1"></span>**[PRS\_Dlt\_01016] Sequence of the fields in the Extension Header** dThe fields are to be optionally added to the Extension Header depending on and in the sequence of the corresponding flags in the "HTYP2"-field from the Base Header.c*[\(RS\\_LT\\_00002\)](#page-15-3)*

29 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

corresponding flags in the "HTYP2"-field from the Base Header.

Name Field 1(opt.) Field 2 (optional) Field <n> (opt.) Short FLD1 FLD2 FLD<n>

Length 1 2 1 6 1 4

tional.

to this).

Description for sub-elements

*[00002\)](#page-15-3)*

Extension Header schema

provided and the field ends after the length byte.

length information added to the Extension Header.

interpret all of the field values.

by AUTOSAR for future usage").

AUTOSAR FO R23-11

Value FLD<n>

The Extension Header with all of its currently defined optional fields looks as follow:

**Figure 5.3: Extension Header** 30 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The optional ECU ID is used to identify which ECU has sent a Log and Trace message. Therefore, it is highly recommended that the ECU ID is unique within the vehicle.

<span id="page-30-6"></span>**[PRS\_Dlt\_01017] Possibility to send the ECU ID** dIf the bit 2 (WEID, "With ECU ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length byte and the string value for the ECU ID, added to the Extension Header.c*[\(RS\\_LT\\_-](#page-15-8)*

<span id="page-30-7"></span>**[PRS\_Dlt\_01018] Length information** dThe length byte shall be the first byte in the ECU ID field and shall count the number of characters used for the ECU ID.c*[\(RS\\_LT\\_-](#page-15-8)*

<span id="page-30-8"></span>**[PRS\_Dlt\_01019] ECU ID format** dThe coding of the ECU ID shall contain only ASCII characters without a special terminating item like the NUL-character (\0) at the end.c

The Application ID is an abbreviation of the application which generates the Dlt mes-

The Context ID is a user defined ID to (logically) group Dlt messages generated by an

<span id="page-30-2"></span>**[PRS\_Dlt\_01020] Possibility to send the Application ID and Context ID** dIf the bit 3 (WACID, "With App- and Context ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length bytes and the string values for the Application

<span id="page-30-3"></span>**[PRS\_Dlt\_01021] Sequence of Application ID and Context ID** dIf the Application ID and the Context ID are added to the Extension Header, the Application ID field shall be

<span id="page-30-4"></span>**[PRS\_Dlt\_01022] Length information of Application ID and Context ID** dFor each of the two fields (Application ID and Context ID) the length byte shall be the first byte in that ID field and shall count the number of characters used for that ID.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

<span id="page-30-5"></span>**[PRS\_Dlt\_01023] Application ID and Context ID format** dThe coding of the Application ID and Context ID shall contain only ASCII characters without a special terminating

Note: The string ends for Application ID and Context ID are only given by the length

<span id="page-30-9"></span>**[PRS\_Dlt\_01054]** d"#" (U+0023) as prefix of Context IDs shall be reserved for modelled

31 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

ID and the Context ID, added to the Extension Header.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

the first and the Context ID field shall be the second.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

Log and Trace messages standardized by AUTOSAR.c*[\(RS\\_LT\\_00058\)](#page-16-0)*

Note: The string end is only given by the Length information for the ECU-ID.

<span id="page-30-1"></span>**5.1.2.2 Optional Application ID and Context ID**

item like the NUL-character (\0).c*[\(RS\\_LT\\_00021\)](#page-15-9)*

specification which precedes each.

<span id="page-30-0"></span>**5.1.2.1 Optional ECU-ID**

*[00022\)](#page-15-8)*

*[00022\)](#page-15-8)*

sage.

application.

*[\(RS\\_LT\\_00022\)](#page-15-8)*

<span id="page-31-4"></span>**[PRS\_Dlt\_01055]** dContext IDs for Log and Trace messages defined by stack vendors shall have a "+" (U+002B) prefix, followed by the vendor's numerical identifier converted to a string as per PRS\_Dlt\_01056, followed by a vendor-defined remainder.c*[\(RS\\_LT\\_-](#page-16-0)*

<span id="page-31-5"></span>**[PRS\_Dlt\_01056]** d16-bit vendor-IDs are converted to a 2-char ASCII string using Base62 encoding using the string "0123456789ABCDEFGHIJKLMNOPQRSTU-

Note: The highest Vendor ID that can be encoded with Base62 in two characters without data loss is 3843 (0x0f03). This ID will be encoded as the string "zz". Example: Using the Vendor ID 0x07bb, the context ID starts with the string "+Vv" with "Vv" being

The optional Session ID is used to identify the source of a log or trace message within

<span id="page-31-3"></span>**[PRS\_Dlt\_01024]** dIf the bit 4 (WSID, "With Session ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the Session ID, added to the Exten-

Note: Since the Session ID is defined to be of 32-bit length, this Session ID field in the

<span id="page-31-2"></span>**[PRS\_Dlt\_00322]** dThe Session ID field shall be a 32-bit unsigned integer.c*[\(RS\\_LT\\_-](#page-15-10)*

To identify the source of log or trace content some information to find the location in

In a more general way, the source file name is also called "source file identifier": A "source file identifier" constitutes a means to identify the source code file in which a log message originates. That would typically be a filename or filename stem, but could also be a full (or relative) path, or even an entirely different kind, e.g. a hash sum in

32 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Extension Header does NOT have an extra length byte in it.

<span id="page-31-1"></span>**5.1.2.4 Optional Source File Name and Source Line Number**

the source code shall be added to a Log and Trace message.

• the line number in the source file (unsigned integer)

• the name of the source file (string) and

case filenames are considered to be sensitive data.

can be added to the Extension Header.

VWXYZabcdefghijklmnopqrstuvwxyz" as digit sequence.c*[\(RS\\_LT\\_00058\)](#page-16-0)*

the Base62-encoded string for 0x07bb.

<span id="page-31-0"></span>**5.1.2.3 Optional Session ID**

sion Header.c*[\(RS\\_LT\\_00020\)](#page-15-10)*

*[00058\)](#page-16-0)*

an ECU.

*[00020\)](#page-15-10)*

Therefore:

<span id="page-32-0"></span>**[PRS\_Dlt\_01025] Possibility to send the source file identifier and the source line number** dIf the bit 8 (WSFLN: "With Source File Name and Line Number ") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length byte for the source file identifier string and the string value itself and additionally the source line number where the LT message originates from, added to the Extension Header.c

<span id="page-32-1"></span>**[PRS\_Dlt\_01026] Content in the Extension Header for the source file identifier and the source line number** dIf the source file identifier and the source line number

Note: since the source line number is defined to have 32 bit, no additional length byte

<span id="page-32-2"></span>**[PRS\_Dlt\_01027] Definition of the length information** dThe field for the length shall count the number of bytes which the source file identifier consumes. This number also

<span id="page-32-3"></span>**[PRS\_Dlt\_01028] Source file identifier format** dThe coding of the source file identifier shall be with UTF-8 code units without BOM and without termination characters.c*[\(RS\\_-](#page-16-1)*

<span id="page-32-4"></span>**[PRS\_Dlt\_01029] Substance of the source file identifier** dThe source file identifier shall contain the indication from where the log or trace content originates.c*[\(RS\\_LT\\_-](#page-16-1)*

Note: This indication can be made up by the filename stem (filename without an extension) and maybe additionally the filename extension and/or the path (full or partial)

Alternatively, in case the origin of the log and trace content is considered to be sensitive data, the source file identifier can also be something else, like a hash sum or any other

<span id="page-32-5"></span>**[PRS\_Dlt\_01030] Source Line Number format** dThe length for the source line number

Note: The Source Line Number starts counting with '1', i.e. the value '0' is not used. Since the length for the line number is statically defined as a 32-bit unsigned integer,

33 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

shall be four bytes interpreted as a 32-bit unsigned integer.c*[\(RS\\_LT\\_00056\)](#page-16-1)*

Note: Up to 255 bytes respectively UTF-8 code units can be used.

no separate length byte shall be added to the Extension Header.

are transmitted in the Extension Header, the following sequence shall be used:

• the length byte for the source file identifier string;

equals the amount of UTF-8 code units.c*[\(RS\\_LT\\_00056\)](#page-16-1)*

• the string value itself for the source file identifier string;

*[\(RS\\_LT\\_00056\)](#page-16-1)*

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

*[LT\\_00056\)](#page-16-1)*

*[00056\)](#page-16-1)*

to the file can be included.

encoded identification.

• the source line number

for the source line number is contained.

For avoiding bus traffic, especially when logging with Verbose Mode and for tracing, tags could help the application or functional cluster to classify the messages more

<span id="page-33-2"></span>**[PRS\_Dlt\_01031] Possibility to send tags for filtering purposes** dIf the bit 9 (WTGS: "With Tags") in the "HTYP2"-field of the Base Header is set, the LT-message shall

<span id="page-33-3"></span>**[PRS\_Dlt\_01032] Definition of the Number of tags** dThe field "NOTG" (Number of Tags) shall be an 8 bit unsigned integer value and shall count the tags to follow in the Extension Header. Therefore at maximum 255 tags can be added to a LT-message.c

<span id="page-33-4"></span>**[PRS\_Dlt\_01033] Definition of the length information for each tag** dThe field for the length shall count the number of bytes which the tag name consumes.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

<span id="page-33-5"></span>**[PRS\_Dlt\_01034] Tag name format** dThe coding of the tag name shall be with ASCII characters without a special terminating item like the NUL-character (\0).c*[\(RS\\_LT\\_-](#page-15-9)*

The Privacy Level helps to identify the Log and Trace content towards the degree of privacy to it. Logging clients, no matter if in the ECU or outside of the ECU, have the possibility to consider the privacy level at the Log and Trace message to ensure

<span id="page-33-6"></span>**[PRS\_Dlt\_01035] Possibility to add a privacy level for the containing Log and Trace message** dIf the bit 10 (WPVL: "With Privacy Level") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the value for the privacy level of the

<span id="page-33-7"></span>**[PRS\_Dlt\_01036] Format of the Privacy Level** dThe length for the Privacy Level shall

**Note:** Since the length of the Privacy Level is defined to be one byte, no extra length

34 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

current LT-message, added to the Extension Header.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

information is added in the Privacy Level field of the Extension Header.

Note: The string end is only given by the Length information for the tag name.

contain the following elements in the given sequence:

**–** a length byte for the tag name string

**–** the string value for the tag name

added to the Extension Header.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

• the number of attached tags (NOTG);

• for each attached tag:

<span id="page-33-1"></span>**5.1.2.6 Optional Privacy Level**

intended and allowed processing of them.

be one byte unsigned integer.c*[\(RS\\_LT\\_00021\)](#page-15-9)*

<span id="page-33-0"></span>**5.1.2.5 Optional Tags**

finely by topic.

*[\(RS\\_LT\\_00021\)](#page-15-9)*

*[00021\)](#page-15-9)*

**Note:** There is no global definition for the meaning of each single value number of the

**Note:** It is up to the external viewer tool or any other instance that interpret or forward

Message Segmentation can be used to transfer a larger amount of payload data that otherwise would have not fit into a single simple LT message. Remember: the total length of a normal, single simple LT message is either limited by the underlying communication protocol / -medium or by the max.value of its "LEN" field in the BaseHeader (16-bit unsigned integer): 65535. In both cases, the available remaining size for the

<span id="page-34-1"></span>**[PRS\_Dlt\_01043] Criteria to use Message Segmentation** dBased on the knowledge of the lower layer frame length limit or the limit of the "LEN" field in the BaseHeader, the L&T module shall decide whether segmentation needs to be used or not.c*[\(RS\\_-](#page-15-2)*

**Note:** Segmentation should not be used for smaller amounts of payload data, that also

<span id="page-34-2"></span>**[PRS\_Dlt\_01044] Indication of Message Segmentation** dIf Message Segmentation is used, the bit 11 (WSGM, "With Segmentation") in the "HTYP2"-field of the Base Header shall be set and the LT-message shall contain the Segmentation-Information,

<span id="page-34-3"></span>**[PRS\_Dlt\_01045] Content of the Segmentation-Information in the Extension**

The Segmentation-Information shall contain the following elements in the given se-

35 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• the length byte for this Segmentation-Information (i.e. the Frame Type and the

payload is smaller, because the message headers need to be included as well.

Privacy Level.

*[LT\\_00013\)](#page-15-2)*

**Header** d

quence:

the message, to meet this privacy request.

fit into a single simple LT message.

added to the Extension Headerc*[\(RS\\_LT\\_00013\)](#page-15-2)*

Segmentation Details) in bytes;

**–** 0 := "FirstFrame";

**–** 2 := "LastFrame";

**–** 3 := "AbortFrame";

**–** "FirstFrame":

• 8-bit FrameType, which can either be

**–** 1 := "ConsecutiveFrame";

• x-bit Segmentation details, depending on FrameType:

∗ 64-bit unsigned integer "TotalLength";

<span id="page-34-0"></span>**5.1.2.7 Optional Message Segmentation Information**

**–** "ConsecutiveFrame":

∗ 0-no error/no reason

∗ 1-communication time out

∗ 3-sequence/protocol error

∗ 2-insufficient resources

**sage** dThe segmentation sequence shall be:

ular LT message. The "LastFrame" can be shorter.

ted in a segmented way.c*[\(RS\\_LT\\_00013\)](#page-15-2)*

**–** "LastFrame":

**–** "AbortFrame":

c*[\(RS\\_LT\\_00013\)](#page-15-2)*

• 1 "FirstFrame";

• 1 "LastFrame";

*[LT\\_00018\)](#page-15-5)*

segmented data.

c*[\(RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00018\)](#page-15-5)*

∗ 32-bit unsigned integer "SequenceCounter;";

<span id="page-35-0"></span>**[PRS\_Dlt\_01046] FrameType sequence for transmission of a Segmented Mes-**

• 0 ... 4.294.967.295 "ConsecutiveFrames": depending on the TotalLength of the

**Note:** "FirstFrame" and "ConsecutiveFrame" use the maximum available size a of reg-

<span id="page-35-1"></span>**[PRS\_Dlt\_01048] Aborting the sequence** dAfter the "FirstFrame" but before the "Last-Frame", there can be an "AbortFrame" to stop the sequence in case a problem occurred. The already transmitted parts shall be discarded. After an "AbortFrame" was sent, the next allowed FrameType is a "FirstFrame".c*[\(RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00018\)](#page-15-5)*

<span id="page-35-2"></span>**[PRS\_Dlt\_01049] Content of the "TotalLength" information** dThe "TotalLength" information shall contain the overall payload data size in bytes that needs to be transmit-

<span id="page-35-3"></span>**[PRS\_Dlt\_01050] Usage of the segmentation "SequenceCounter"** dThe segmentation SequenceCounter shall only be used in the "ConsecutiveFrame(s)", in case there are any. After each FirstFrame, the SequenceCounter shall start with '0' and can get at maximum '4.294.967.295' in the last "ConsecutiveFrame" before the "LastFrame". There shall be no wrap-around ('4.294.967.295' -> '0', '1' ... ).c*[\(RS\\_LT\\_00013,](#page-15-2) [RS\\_-](#page-15-5)*

<span id="page-35-4"></span>**[PRS\_Dlt\_01051] Transfer of Payload data blocks** dIn case FrameType equals {First-Frame or ConsecutiveFrame or LastFrame}, the Payload-segment of the LT-messages

36 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

∗ 0-bit: n/a; no segmentation details;

∗ 8-bit unsigned integer "AbortReason";

shall be sequentially filled with data blocks as slices from the overall user-data. The

(with: FirstFrame: FF; ConsecutiveFrame: CF; LastFrame: LF; SequenceCounter:

FF [DataSlice\_0], CF\_0[SqCntr = 0; DataSlice1], CF\_1 [, SqCntr = 1; DataSlice2],

The Payload follows the Base Header or the Extension Header if used. The Payload contains the parameters that are logged or traced, or it contains control information.

<span id="page-36-2"></span>**[PRS\_Dlt\_00314]** dIf the Extension Header is used, the payload shall adjoin the Ex-

<span id="page-36-3"></span>**[PRS\_Dlt\_00315]** dIf the Extension Header is not used, the payload shall adjoin the

Note: Compare chapter [5.1.2](#page-27-1) Extension Header , to see whether the Extension Header

To be able to transmit parameter values only - without the need of any meta information about them -, without additional properties like parameter names or types -, the Non-

To allow the correct disassembly of the contained parameter values within a received

A separate, external file contains the description of the payload layout according to the

**Figure 5.4: Non-Verbose Mode message**

<span id="page-36-4"></span>**[PRS\_Dlt\_00352]** dThe Message ID shall be assigned unique for a single combination

<span id="page-36-6"></span>**[PRS\_Dlt\_01062] AUTOSAR Message ID range** dMessage IDs where bit #31 is set to '1' and bit #30 set to '0' shall be reserved for modelled Log and Trace messages

37 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Dlt message, a dedicated Message ID is added to the Base Header.

CF\_<n> [SqCntr = <n>; DataSlice<n+1>], LF [DataSlice<n+2>].c*[\(RS\\_LT\\_00013\)](#page-15-2)*

sequence of the data slices must be in line with the transmitted LT-messages:

SqCntr)

is used or not.

<span id="page-36-0"></span>**5.1.3 Body/Payload format**

tension Header.c*[\(RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00023\)](#page-15-11)*

Base Header.c*[\(RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00023\)](#page-15-11)*

<span id="page-36-1"></span>**5.1.3.1 Payload in Non-Verbose Mode**

Verbose Mode can be used.

corresponding Message ID.

of static data.c*[\(RS\\_LT\\_00027\)](#page-15-7)*

standardized by AUTOSAR.c*[\(RS\\_LT\\_00058\)](#page-16-0)*

<span id="page-36-5"></span>**[PRS\_Dlt\_01053] Vendor-defined Message ID range** d

Message IDs where bit #31 is set to '1' and bit #30 set to '1' shall be reserved for modelled Log and Trace messages specified by the Framework Provider / Stack Vendor.

Message ID bits #27..#12 shall then hold the vendor's numerical identifier and bits #11..#0 can be used by each vendor for their specific log message identifiers.c*[\(RS\\_-](#page-16-0)*

Note: Assuming the VendorID is 0x0123, a vendor-defined Message ID could be:

<span id="page-37-1"></span>**[PRS\_Dlt\_00353]** dWith the combination of a Message ID and an external description,

Note: If verbose mode is used instead (see chapter [7.1.6](#page-87-1) Log level VERBOSE) then

<span id="page-37-0"></span>**[PRS\_Dlt\_00134]** dWith the combination of a Message ID and an external description, following information shall be recoverable that is otherwise provided in the message

In cases the Message ID is not uniquely related to Context ID and Application ID in the Log and Trace Extract, those fields have to be transmitted with Non-Verbose Messages.

Even if these static data are already specified in that external file (see next chapters for more details) and are therefore not needed as an essential part of the message, it should be allowed in rare cases to send differing static data values in Non-Verbose

<span id="page-37-2"></span>**[PRS\_Dlt\_01052]** dIn cases where the Message ID is not uniquely related to Context ID and Application ID in the Log and Trace Extract, the fields Context ID and Application

38 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

these parameters are contained directly within the Dlt message payload.

*[LT\\_00058\)](#page-16-0)*

0xC012 3A98.

• Type Info

• Type Length

• Data Type

• TypeFormat

• TypePrecision

• Variable Info

• Fixed Point

headers:

Mode messages.

c*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026\)](#page-15-12)*

• Message Type (MSTP)

• Message Info (MSIN)

c*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026\)](#page-15-12)*

• Number of arguments (NOAR)

following information shall be recoverable:

ID have to be transmitted separately with Non-Verbose Messages in the Extension

In case the uniqueness of the MessageID is still given, the Context ID and Application ID shall be recoverable from the external description and a separate transmission is

<span id="page-38-1"></span>**[PRS\_Dlt\_01037]** dStatic Data in Non-Verbose Mode messages shall take precedence over the data as specified in the Log and Trace extract file.c*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_-](#page-15-12)*

Note: This case should remain an exception, as otherwise the entire Non-Verbose

This example will demonstrate how the non-static data is assembled, transmitted and

Following information will be transmitted to an external client by the sending of a log

There is a unique Message ID that characterizes this log message call on this specific position in the source code. Following information is associated with this Message ID:

• expecting the value of a 8-bit unsigned integer with variable name = "measure-

• expecting the value of a 32-bit float with variable name = "reading" and unit =

All static data is already associated with the Message ID and only the non-static data

**Table 5.5: Assembly of non-static data in Non-Verbose Mode**

Based on the Message ID, the receiver can reassemble all static data of this Dlt message (position in source code, static text, variable names and units). The non-static

39 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• position in source code: source file "temp\_meas.c", line number 42

**Length in bit Value Description**

32 295.3 32-bit float

8 1 8-bit unsigned integer

Header. This is specifically the case with Standardized logging and tracing.

not needed.c*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026\)](#page-15-12)*

Mode would become contradictory.

<span id="page-38-0"></span>**5.1.3.1.1 Assembly of Non-Static Data**

• static text: "Temperature measurement"

• static text: "Temperature measurement"

ment\_point" and unit = ""

"Kelvin"

will be transmitted:

• 32-bit float: reading = 295.3 Kelvin

• 8-bit unsigned integer: measurement\_point = 1 (no unit)

*[00026\)](#page-15-12)*

interpreted.

message:

data will be transmitted consistently packed. The interpretation is possible by using the information associated with the Message ID. Also the ordering of the arguments is

<span id="page-39-3"></span>**[PRS\_Dlt\_00378]** dThe non-static data shall be transmitted consistently packed and

Note: In Verbose Mode the maximum number of arguments can be '255' since the field "NOAR" (NumberOfArguments) is defined to be uint8. In contrast to that, in Non-Verbose Mode the maximum number of arguments is not limited as such by itself. The limit is the overall maximum length of the complete Log and Trace message (headers

An external file holds the information how the payload shall be interpreted. For describing transmitted messages which are in non-verbose mode the ARXML System

The software supplier of an application or of the middleware shall provide this descrip-

Dlt messages which are sent in Verbose Mode contain a complete description of the

This means that on the one hand no external file is needed for disassembly; On the

The Verbose Mode can be used on ECUs where enough memory and high network bandwidth are available. Because of the self-description, the stored data on the external client is interpretable at any time and without any further external information.

In Verbose Mode, up to 255 arguments can be transmitted. The information about the payload is provided within the message itself. The payload normally adjoins the Extension Header and consists of one or more arguments. But since the Extension Header is optional, it can be omitted and then the payload adjoins the Base Header. The number of arguments in the payload is specified in the Base Header within the

40 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

+ payload), which is 65535 bytes because the "LEN" - field is defined as uint16.

associated with the Message ID.

Description shall be used.

<span id="page-39-1"></span>**5.1.3.2 Payload in Verbose Mode**

parameters next to the parameter values itself.

<span id="page-39-2"></span>**5.1.3.2.1 Dlt Message Format in General**

Number of arguments field (NOAR).

other hand, a higher amount of data is sent on the bus.

tion file.

byte aligned.c*[\(RS\\_LT\\_00014,](#page-15-13) [RS\\_LT\\_00023\)](#page-15-11)*

<span id="page-39-0"></span>**5.1.3.1.2 Description Format for transmitted Data**

Please see [\[3,](#page-14-4) FO TPS LogAndTraceExtract] for the details.

Each argument consists of a "Type Info" field and the appended Data Payload. In "Type Info" field the necessary information is provided to interpret the following data structure.

- Payload with n Arguments, each consisting of a tuple of Type Info and Data Payloadc

**Table 5.6: Verbose Mode message**

<span id="page-40-3"></span>**[PRS\_Dlt\_00409]** dThe arguments and all inherited data shall be transmitted consis-

The Data Payload contains the value of the variable (i.e. the debug information of an application or middleware), which is going to be transmitted on the communications bus. In addition to the variable value itself, it is needed to provide information like size

<span id="page-40-2"></span>**[PRS\_Dlt\_00135]** dThe Type Info is a 32-bit field and has to be part of the Payload segment if a Dlt log or trace message shall be sent in Verbose Modec*[\(RS\\_LT\\_00002,](#page-15-3)*

5

41 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

and type of the variable. This information is contained in the Type Info field.

The Type Info field contains meta data about the Data Payload.

**Payload** Argument 1 Argument n

Type Info Data Payload Type Info Data Payload

<span id="page-40-4"></span>**[PRS\_Dlt\_00459]** dThe Dlt message in Verbose Mode shall consist of

- Base Header

Base Header

- Extension Header (optionally)

*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-40-0"></span>**5.1.3.2.2 Data Payload**

<span id="page-40-1"></span>**5.1.3.2.3 Type Info**

*[RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-40-5"></span>**[PRS\_Dlt\_00625]** d

Bit 0 - 3 Type Length (TYLE) Bit 4 Type Bool (BOOL) Bit 5 Type Signed (SINT) Bit 6 Type Unsigned (UINT) Bit 7 Type Float (FLOA) Bit 8 Type Array (ARAY) Bit 9 Type String (STRG)

(opt.) Extension Header

tently packed.c*[\(RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00013\)](#page-15-2)*

4

The Type Info is a 32-bit field shall be encoded the following way

Bit 10 Type Raw (RAWD) Bit 11 Variable Info (VARI) Bit 12 Fixed Point (FIXP) Bit 13 Trace Info (TRAI) Bit 14 Type Struct (STRU) Bit 15 - 17 Type Format (TYFM) Bit 18 - 23 Type Precision (TYPR) Bit 24 - 31 reserved for future use

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

**Type Info (4 bytes)**

Type Length (TYLE)

following way:

Type Bool (Bool)

• 0x00: not defined

• 0x01: 8 bit

• 0x02: 16 bit

• 0x03: 32 bit

• 0x04: 64 bit

• 0x05: 128 bit

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

• STRG

• 0x06 - 0x0F: reserved

only the following four Types:

Type Signed (SINT)

Type Unsigned Type Float (FLOA) Type Array (ARAY) Type String (STRG)

Bit 0-3 4 5 6 7 8 9 10 11 12 13 14 15-

Type Raw (RAWD)

**Table 5.7: Encoding of the Type Info bit field**

<span id="page-41-1"></span>**[PRS\_Dlt\_00626]** dThe bits 0-3 (i.e. Type Length) of the Type Info field define the length of the adjoined Data Payload. The Type Length (TYLE) bit-field is encoded the

<span id="page-41-0"></span>**[PRS\_Dlt\_00782]** dThe bits 15-17 (i.e. Type Format (TYFM)) of the Type Info field define the coding respectively the desired representation format of the later given Data payload. The coding of these three bits depends on the used Types and is restricted to

42 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Variable Info (VARI)

Fixed Point (FIXP)

Trace Info (TRAI) Type Struct (STRU) Type Format (TYFM)

17

Type Precision

18- 23

 (TYPR)

reserved

24- 31

 (UINT)

Name

• SINT

• UINT

• FLOA

c*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

Types SINT, UINT and FLOA.

**used Type TYFM meaning**

0x00 ASCII 0x01 UTF-8

all other Reserved and must not be used.

all other Reserved and must not be used.

similar to printf "%e" 0x03 Represent it as hexadecimal floating point, similar to printf "%a"

similar to printf "%g"

all other Reserved and must not be used.

0x01 Represent it as decimal floating point, similar to printf "%f" 0x02 Represent it in scientific notation (mantissa, exponent),

floating point or scientific notation,

In dependence of the used Type the adjoined Data field is coded respectively shall get inter-

Note: The mentioned hint "similar to printf" is intended to refer to the C-function "printf()" and its conversion specifiers 'f', 'e', 'a' and 'g' as defined by the C Standard

Note: The FLOA TYFM '0x04' ( = "general format" for floating-point numbers) is intended to be similar to what the conversion specifier 'g' for the C-function "printf()" does. The detailed description to conversion specifier 'g' is more complex than simply "use the shortest out of %e or %f", like written in the table above. For the exact details

43 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

0x04 Represent it in the shortest way, also known as the "general format": either decimal

0x00 Represent it as base10 0x01 Represent it as base8 0x02 Represent it as base16 0x03 Represent it as base2

0x00 implementation-defined

<span id="page-42-0"></span>**[PRS\_Dlt\_00783]** d

preted the following way

Library <stdio.h>.

refer to the C11 standard.

c*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

**STRG**

**SINT or UINT**

**FLOA**

Note: The Type Format (TYFM) for the Type STRG is identical and fully compatible with the former defined String Coding (SCOD), which has been at the same position, bits 15-17. Compared to the former SCOD, TYFM now extends the usage also to the

<span id="page-43-0"></span>**[PRS\_Dlt\_00784]** dThe bits 18-23 (i.e. Type Precision (TYPR)) of the Type Info field define the desired precision of the later given Data payload. The coding of these six bits depends on the used Type and is restricted to only the following three Types:

0 use needed number of digits for the value to be written

(e.g. TYPR = 3 equals printf "%.4d")

Larger minimum numbers of digits to appear can't be specified. (e.g. like potentially needed for 128 bit integers in BIN-format)

63 use precision necessary for loss-less printing of the type, e.g. "%.17e" for Float64 (only

**7 6 5 4 3 2 1 0**

Larger numbers of digits for precision (e.g. like potentially needed for very small float

1..62 number of digits for precision -1 (e.g. TYPR = 3 equals printf "%.2f");

In dependence of the used Type the adjoined Data field shall get a precision in the following

 Type Info FLOA UINT SINT BOOL TYLE TYLE TYLE TYLE Type Info TYFM STRU TRAI FIXP VARI RAWD STRG ARAY Type Info TYPR TYPR TYPR TYPR TYPR TYPR TYFM TYFM Type Info - - - - - - - -

**Table 5.8: Simplified Assembly of Type Info**

Details regarding the Data Types of the Type Info field are described in the following

44 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The entries of Type Info are specified in the following section in detail.

numbers printed as decimal floating point

(similar to printf "%d") 1..63 minimum number of digits to appear +1

0 use implementation-defined precision;

The table below shows a simplified assembly of Type Info:

**Bit position**

for TYFM equals '2', '3' or '4')

(printf "%.\*f") ) can't be specified.

• SINT

• UINT

• FLOA

**SINT or UINT**

**FLOA**

way

**Offset to start pos in byte**

chapter.

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

**Field Name**

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

<span id="page-43-1"></span>**[PRS\_Dlt\_00785]** d

**used Type TYPR meaning**

<span id="page-44-0"></span>**5.1.3.2.3.1 Bits Type Length (TYLE)**

• 1 (8 bit) for bool data (BOOL)

unsigned integer data (UINT)

<span id="page-44-1"></span>**5.1.3.2.3.2 Bit Variable Info (VARI)**

the NUL-character (\0).c*[\(RS\\_LT\\_00025\)](#page-15-14)*

<span id="page-44-2"></span>**5.1.3.2.3.3 Bit Fixed Point (FIXP)**

setting the corresponding length information field to 0.

corresponding text field shall be omitted.c*[\(RS\\_LT\\_00025\)](#page-15-14)*

and the offset are added at the beginning of the Data payload field.

Type Length contains

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[\(RS\\_LT\\_00025\)](#page-15-14)*

Type Length specifies the length of the standard data type.

• 0 for strings (STRG), structs (STRU), raw data (RAWD) and Trace Info (TRAI)

• 1 (8 bit) or 2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for signed (SINT) and

If Variable Info (VARI) is set, the name and the unit of a variable can be added at the beginning of the Data payload field. Both contain a length information field and a field with the text (of name or unit). The length field contains the number of characters of the associated name or unit field. The unit information is to add only in some data types.

Independent from the data type, the name or the unit can be omitted (if not needed) by

<span id="page-44-3"></span>**[PRS\_Dlt\_00410]** dThe coding of all text in Variable Info (VARI) shall be with 8-bit characters where each character is within the valid range of the ASCII character set.c

<span id="page-44-4"></span>**[PRS\_Dlt\_01038]** dThe strings in VARI shall be without a special terminating item like

<span id="page-44-5"></span>**[PRS\_Dlt\_01039]** dIf the length information field of the name or the unit is set to 0, the

If fixed point values are used (SINT or UNIT) for transmission at protocol level but the value should finally represent a floating point number, the Fixed Point (FIXP) bit shall be set. Then the Data field represents the physical value of a fixed-point variable. For interpreting the fixed-point variable, the logical value of this variable has to be calculated. The logical value is calculated by the physical value, the quantization and the offset of fixed-point variable. If the Fixed Point (FIXP) bit is set, the quantization

45 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for float data (FLOA)

<span id="page-44-6"></span>**[PRS\_Dlt\_00354]** dType Length is a bit field of 4 bit.

<span id="page-45-4"></span>**[PRS\_Dlt\_00389]** dThe following equation defines the relation between the logical

<span id="page-45-3"></span>**[PRS\_Dlt\_00169]** dThe bit Fixed Point (FIXP) shall only be set in combination with

Type Format specifies only the coding of the data field in case it is of Type String

• strings for parameter name and unit and description are coded with 8-bit charac-

• integers and floats for length information or fixed point conversion are out of

<span id="page-45-1"></span>**[PRS\_Dlt\_00786]** dType Format is a bit field of 3 bit.c*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

<span id="page-45-2"></span>**[PRS\_Dlt\_00787]** dIn case the used Type is String (STRG) the following values for Type Format shall be used to encode and decode respectively interpret the adjoined

• 0x00: ASCII (8-bit characters where each character is within valid range of ASCII

Note: For this case, the TypeFormat (TYFM) is a compatible replacement for the former

<span id="page-45-5"></span>**[PRS\_Dlt\_00788]** dIn case the used Type is Signed (SINT) or Unsigned (UINT) the following values for Type Format shall be used to request and interpret a requested

46 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(STRG), Type Signed (SINT), Type Unsigned (UINT) and Type Float (FLOA).

ters where each character is within valid range of ASCII character set;

value (log\_v) and the physical value (phy\_v), offset and quantization:

Type Signed (SINT) or Type Unsigned (UINT).c*[\(RS\\_LT\\_00044\)](#page-16-2)*

log\_v = phy\_v \* quantization + offsetc*[\(RS\\_LT\\_00044\)](#page-16-2)*

All other protocol elements keep their default format, like

scope for a representation format information.

<span id="page-45-0"></span>**5.1.3.2.3.4 Bits Type Format (TYFM)**

or

Data field:

character set)

c*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

• 0x00: write it as base10

• 0x01: write it as base8

• 0x02: write it as base16

• 0x03: write it as base2

String Coding (SCOD) bits.

• 0x02 - 0x07: reserved for future use

display representation of the adjoined Data field:

• 0x04 - 0x07: reserved for future use

• 0x01: UTF-8

<span id="page-46-4"></span>**[PRS\_Dlt\_00789]** dIn case the used Type is Float (FLOA) the following values for Type Format shall be used to request and interpret a requested display representation of the

• 0x00: implementation-defined; (used for backward compatibility reasons with the

• 0x01: similar to printf "%f" => display the value in the format "[-]ddd.ddd",

• 0x02: similar to printf "%e" => display the value in the format "[-]d.ddde±dd",

• 0x03: similar to printf "%a" => display the value in the format "[-]0xh.hhhhp±d",

i.e. as scientific notation with mantissa and exponent; e.g.: '1.2345e+2';

• 0x04: similar to printf "%g" => Use the shortest representation: %e or %f,

<span id="page-46-0"></span>**[PRS\_Dlt\_00790]** dType Format shall be set and used for interpretation if Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) is set.c

<span id="page-46-1"></span>**[PRS\_Dlt\_00791]** dIf Trace Info (TRAI) is set, Type Format shall be set and used for interpretation of the trace data string like for Type String (STRG).c*[\(RS\\_LT\\_00044,](#page-16-2) [RS\\_-](#page-15-14)*

<span id="page-46-5"></span>**[PRS\_Dlt\_00792]** dIf Type Array (ARAY) is set in combination with Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA), Type Format shall be set and used for

<span id="page-46-2"></span>**[PRS\_Dlt\_00793]** dIf Type Struct (STRU) is set, Type Format shall be set and used for interpretation in each single substructured Type Info field in case the addressed Data field is of Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or Type

• other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

• other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type Float

47 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

i.e. as hexadecimal floating point; e.g.: '0x1.edccccp+6';

also known as "general format" for floating-point numbers.

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

adjoined Data field:

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

*[LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

interpretation.c*[\(RS\\_LT\\_00056\)](#page-16-1)*

former String Coding (SCOD).)

• 0x05 - 0x07: reserved for future use

Float (FLOA).c*[\(RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

<span id="page-46-3"></span>**[PRS\_Dlt\_00794]** dFor Data field types

Type Float (FLOA) or

(FLOA) or

i.e. as decimal floating point; e.g.: '123.45';

• other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

the Type Format should be filled with '0' and shall be ignored.c*[\(RS\\_LT\\_00044,](#page-16-2) [RS\\_-](#page-15-14)*

Type Precision applies only for Data of Type Signed (SINT), Type Unsigned (UINT) and

<span id="page-47-2"></span>**[PRS\_Dlt\_00796]** dIn case the used Type is Signed (SINT) or Type Unsigned (UINT) the following values for Type Precision (TYPR) shall be used to request and interpret a requested minimum number of digits to appear in the requested TYFM number base

• 0: use needed number of digits for the value to be printed (similar to printf "%d"); at least one digit shall be printed; in that way, also the character '0' is written and

• 1 - 63: minimum number of digits to appear +1 (e.g. TYPR = 3 equals printf

If the converted value requires more digits, the TYPR is ignored and the complete

If the converted value requires fewer digits, the value is padded on the left.

Note: For Type Format equaling to "base16", "base8" or "base2" a padding with '0' may be used, otherwise ("base10") a space padding may be used in case the minimum

<span id="page-47-3"></span>**[PRS\_Dlt\_00797]** dIn case the used Type is Float (FLOA) and TYFM equals '0' ("implementation-defined") or '1' ("decimal floating point" / printf %f), the following values for Type Precision (TYPR) shall be used to request and interpret a requested

• 0: use implementation-defined number of digits to appear after the radix charac-

• 1 - 63: number of digits to appear after the radix character -1 (e.g. TYPR = 3

<span id="page-47-4"></span>**[PRS\_Dlt\_00798]** dIn case the used Type is Float (FLOA) and TYFM equals '2' ("scientific notation" / printf %e) or '3' ("hexadecimal floating point " / printf %a), the following

48 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

number of digits to appear after the radix point for the adjoined Data field:

<span id="page-47-1"></span>**[PRS\_Dlt\_00795]** dType Precision (TYPR) is a bit field of 6 bit.c*[\(RS\\_LT\\_00056\)](#page-16-1)*

Type Float (FLOA) as sub-elements in Struct

(e.g. like "base2" or "base16") for the adjoined Data field:

the digit stays not empty. Padding is not used.

number of digits is longer than the value to be written.

*[LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

Type Float (FLOA).

"%.4d");

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

ter;

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

equals printf "%.2f")

number is written.

<span id="page-47-0"></span>**5.1.3.2.3.5 Bits Type Precision (TYPR)**

values for Type Precision (TYPR) shall be used to request and interpret a requested

• 1 - 62: number of digits to appear after the radix character -1 (e.g. TYPR = 3

• 63: use precision necessary for loss-less printing of the type, e.g. "%.17e" for

Note: If TYPR equals '63' and therefore a "loss-less printing" of the float value is requested: depending on the type length of the concerned float-value, the needed preci-

Due to the nature of "decimal floating point" (compare (refer [\[PRS\\_Dlt\\_00797\]](#page-47-3)) ), the

<span id="page-48-0"></span>**[PRS\_Dlt\_00799]** dIn case the used Type is Float (FLOA) and TYFM equals '4' ("general format" for floats) the following values for Type Precision (TYPR) shall be used to request and interpret a requested number of significant digits for the adjoined Data

• 1 - 62: number of significant digits (e.g. TYPR = 3 equals printf "%.3g")

• 63: use precision necessary for loss-less printing of the type, e.g. "%.17g" for

<span id="page-48-1"></span>**[PRS\_Dlt\_00800]** dType Precision shall be set and used for interpretation if Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) is set.c*[\(RS\\_LT\\_00056\)](#page-16-1)*

<span id="page-48-2"></span>**[PRS\_Dlt\_00801]** dType Precision shall be set and used for interpretation if Type Array (ARAY) is set in combination with Type Signed (SINT), Type Unsigned (UINT) or Type

<span id="page-48-3"></span>**[PRS\_Dlt\_00802]** dIf Type Struct (STRU) is set, Type Precision shall be set and used for interpretation in each single sub-structured Type Info field in case the addressed Data field is of Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA).c

49 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Length Number of needed decimal digits for

loss-less printing:

number of digits to appear after the radix point for the adjoined Data field:

• 0: use implementation-defined precision;

2 16 bit 5 3 32 bit 9 4 64 bit 17 5 128 bit 36

• 0: use implementation-defined precision;

"loss-less printing" option is not foreseen for TYFM equals '0' or '1'.

equals printf "%.2e")

Float64

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

sion differs:

Type Length (TYLE)

field:

Float64

Float (FLOA).c*[\(RS\\_LT\\_00056\)](#page-16-1)*

c*[\(RS\\_LT\\_00056\)](#page-16-1)*

*[\(RS\\_LT\\_00056\)](#page-16-1)*

<span id="page-49-2"></span>**[PRS\_Dlt\_00803]** dFor Data field types

sub-elements in Struct

<span id="page-49-0"></span>**5.1.3.2.3.6 Type Bool (BOOL)**

fields shall be added.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

**Length in bit Name Description**

**Table 5.9: Data Payload of Type Bool (BOOL)**

16 Length of Name Unsigned 16-bit integer x Name String (name of variable) 8 **Data** 0x0 if value is FALSE or

<span id="page-49-1"></span>**5.1.3.2.3.7 Type Signed (SINT) and Type Unsigned (UINT)**

<span id="page-49-5"></span>**[PRS\_Dlt\_00369]** d

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

If **Variable Info (VARI)** is set in Type Info

is in interpreting the Data field.

signed integer Data field.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

8-bit unsigned integer parameter.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

other cases it shall be interpreted as TRUE.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-49-3"></span>**[PRS\_Dlt\_00139]** dType Length (TYLE) shall be 1.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[LT\\_00025,](#page-15-14) [RS\\_LT\\_00056\)](#page-16-1)*

(FLOA) or

• other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) or

• other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type Float

• other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) as

the Type Precision should be filled with '0' and shall be ignored.c*[\(RS\\_LT\\_00044,](#page-16-2) [RS\\_-](#page-15-14)*

<span id="page-49-7"></span>**[PRS\_Dlt\_00422]** dIf the BOOL bit is set, the Data Payload shall consist of at least one

<span id="page-49-8"></span>**[PRS\_Dlt\_00423]** dIf the Data field equals 0x0, it shall be interpreted as FALSE. In all

<span id="page-49-4"></span>**[PRS\_Dlt\_00355]** dIf Variable Info (VARI) is set, the Length of Name and the Name

0x1 if value is TRUE

The SINT and UINT Data Payload are assembled in the same way. The only difference

<span id="page-49-6"></span>**[PRS\_Dlt\_00385]** dIf the SINT bit is set, the Data Payload consists of at least one

50 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The Data Payload of Type Bool (BOOL) shall be assembled as shown in following table

<span id="page-50-4"></span>**[PRS\_Dlt\_00386]** d

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[00044\)](#page-16-2)*

If **Variable Info (VARI)** is set in Type Info

If **Fixed Point (FIXP)** is set in Type Info

**Length in bit Name Description**

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

8/16/32 / 64 / 128 **Data** Length depends on TYLE **Table 5.10: Data Payload of Type Signed (SINT) and Type Unsigned (UINT)**

the "Name" and the "Unit" fields shall be added.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

sentation according to [\[4,](#page-14-5) IEEE-754-2008].c*[\(RS\\_LT\\_00044\)](#page-16-2)*

5 the Offset field shall be a 128 signed integer field.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

Variable Info (VARI) and Fixed Point (FIXP) are optional.

32 Quantization 32-bit float in binary representation according to

32 / 64 / 128 Offset Signed integer - with the length of at least 32 bit.

If the UINT bit is set, the Data Payload consists of at least one unsigned integer Data field.

<span id="page-50-0"></span>**[PRS\_Dlt\_00356]** dType Length (TYLE) shall be set to 1, 2, 3, 4 or 5.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-50-1"></span>**[PRS\_Dlt\_00357]** dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit",

<span id="page-50-7"></span>**[PRS\_Dlt\_00412]** dIf FIXP is set, the Quantization and Offset fields shall be added.c

<span id="page-50-6"></span>**[PRS\_Dlt\_00388]** dThe Quantization field shall be a 32-bit float value in binary repre-

<span id="page-50-5"></span>**[PRS\_Dlt\_00387]** dThe Offset field is a signed integer field with at least 32 bit. If the TYLE equals 4 the Offset field shall be a 64 signed integer field and if the TYLE equals

<span id="page-50-2"></span>**[PRS\_Dlt\_00358]** dThe length of Data shall depend on Type Length (TYLE).c*[\(RS\\_LT\\_-](#page-16-2)*

<span id="page-50-3"></span>**[PRS\_Dlt\_00370]** dThe Data Payload of Type Signed (SIGN) and of Type Unsigned

51 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(UINT) shall be assembled as shown in [\[PRS\\_Dlt\\_00386\]](#page-50-4).c*[\(RS\\_LT\\_00044\)](#page-16-2)*

[\[4,](#page-14-5) IEEE-754-2008]

The length shall be:

32 bit if Type Length (TYLE) equals 1,2 or 3 64 bit if Type Length (TYLE) equals 4 or 128 bit if Type Length (TYLE) equals 5

on TYLE

<span id="page-51-0"></span>**5.1.3.2.3.8 Type Float (FLOA)**

If **Variable Info (VARI)** is set in Type Info

Variable Info (VARI) is optional.

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

in Table 5-4.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-51-1"></span>**5.1.3.2.3.9 Type String (STRG)**

*[00044\)](#page-16-2)*

*[00025\)](#page-15-14)*

Type Length (TYLE)

<span id="page-51-4"></span>**[PRS\_Dlt\_00145]** d

**Table 5.11: Data Payload of Type Float (FLOA)**

**Length in bit Name Description**

 16 bit 16 bit 10 bit 5 32 bit (single) 32 bit 23 bit 8 64 bit (double) 64 bit 52 bit 11 128 bit 128 bit 112 bit 15 **Table 5.12: Definition of Type Length according to IEEE 754:2008**

the "Name" and the "Unit" fields shall be added.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

Type Length (TYLE) shall be set to 2, 3, 4 or 5 as specified in [\[4,](#page-14-5) IEEE-754-2008]

<span id="page-51-5"></span>**[PRS\_Dlt\_00362]** dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit",

<span id="page-51-6"></span>**[PRS\_Dlt\_00363]** dThe length of Data shall depend on Type Length (TYLE).c*[\(RS\\_LT\\_-](#page-16-2)*

<span id="page-51-7"></span>**[PRS\_Dlt\_00371]** dThe argument of Type Float (FLOA) shall be assembled as shown

<span id="page-51-3"></span>**[PRS\_Dlt\_00420]** dIf the bit Type String (STRG) is set, the Data Payload shall consist of at least one Data field, which shall be interpreted as a string variable.c*[\(RS\\_LT\\_-](#page-15-14)*

<span id="page-51-2"></span>**[PRS\_Dlt\_00156]** dAt the beginning of the Data Payload, a 16-bit unsigned integer specifies the length of the string (provided in the Data field) in byte.c*[\(RS\\_LT\\_00025\)](#page-15-14)*

52 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

16 Length of name Unsigned 16-bit integer 16 Length of unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

Type Length Mantissa Exponent

16 / 32 / 64 / 128 **Data** Float data length depends

If the bit Type Float (FLOA) is set, the Data Payload shall consist of at least one Data field, which shall be interpreted as a float value in binary representation according to [\[4,](#page-14-5) IEEE-754-2008].

<span id="page-51-8"></span>**[PRS\_Dlt\_00390]** d

Note: The string end is only defined by this length information.

**Length in bit Name Description**

16 Length of string Unsigned 16-bit integer

be interpreted as in the standard data types.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

specify the number of dimensions of the array.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

the "Name" and the "Unit" fields shall be added.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

offset for the entry in the array shall be added.

16 Length of name Unsigned 16-bit integer x Name String (name of variable)

fields shall be added.c*[\(RS\\_LT\\_00025\)](#page-15-14)*

<span id="page-52-2"></span>**[PRS\_Dlt\_00373]** d

information.

If **Variable Info (VARI)** is set in Type Info

<span id="page-52-0"></span>**5.1.3.2.3.10 Type Array (ARAY)**

scribed.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-52-1"></span>**[PRS\_Dlt\_00157]** dIf Variable Info (VARI) is set, the "Length of Name" and the "Name"

x **Data** string Data string without a special terminating item like the

The Data Payload of Type String (STRG) shall be assembled as shown in following table.

c*[\(RS\\_LT\\_00025\)](#page-15-14)* Note: The Data string end is only given by the "Length of string"

<span id="page-52-3"></span>**[PRS\_Dlt\_00147]** dIf the bit Type Array is set, the Data Payload shall consist of an n-dimensional array of one or more data types of bool (BOOL), signed integer (SINT), unsigned integer (UINT) or float (FLOA) data types. The TYLE field and FIXP field shall

<span id="page-52-4"></span>**[PRS\_Dlt\_00148]** dAt the beginning of the Data Payload a 16-bit unsigned integer shall

<span id="page-52-5"></span>**[PRS\_Dlt\_00149]** dIf Variable Info (VARI) is set, the name of the array shall be de-

<span id="page-52-6"></span>**[PRS\_Dlt\_00150]** dWithin the loop over the number of dimensions, a 16-bit unsigned integer shall specify the number of entries in the current dimension.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-52-7"></span>**[PRS\_Dlt\_00152]** dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit",

<span id="page-52-8"></span>**[PRS\_Dlt\_00153]** dIf Fixed Point (FIXP) bit is set in the Type Info, the quantization and

It is only possible to use the same fixed-point calculation for all entries in the array.c

53 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

NUL-character (\0)

Unsigned 16-bit integer

32 bit if Type Length (TYLE) <= 3 or 64 bit if Type Length (TYLE) = 4 or 128 bit if Type Length (TYLE) = 5

<span id="page-53-4"></span>**[PRS\_Dlt\_00372]** d

32 / 64 / 128

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-53-5"></span>**[PRS\_Dlt\_00414]** d

If **Variable Info (VARI)** is set in Type Info

Loop End

**Loop** over number of dimensions

**Length in bit Name Description**

16 Number of entries in current dimension

If **Variable Info (VARI)** is set in Type Info of current dimension

If **Fixed Point (FIXP)** is set in Type Info of current dimension

**Table 5.13: Data Payload of Type Array (ARAY)**

If this bit is set, structured data are transmitted.

**Length (bit) Name Description**

16 Number of entries in the struct / object Unsigned 16-bit integer

16 Length of name Unsigned 16-bit integer x Name String (name of variable)

x **Data** of whole array

<span id="page-53-0"></span>**5.1.3.2.3.11 Type Struct (STRU)**

fields shall be added.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

16 Number of dimensions Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer

32 Quantization 32-bit float

x Name String (name of current dimension) x Unit String (unit of current dimension)

Offset Signed integer of

The Data Payload of Type Array (ARAY) shall be assembled as shown in following table.

<span id="page-53-1"></span>**[PRS\_Dlt\_00175]** dAt the beginning of the Data Payload a 16-bit unsigned integer shall

<span id="page-53-2"></span>**[PRS\_Dlt\_00176]** dIf Variable Info (VARI) is set, the "Length of Name" and the "Name"

<span id="page-53-3"></span>**[PRS\_Dlt\_00177]** dThe list of entries contains one or more standard arguments with Type Info and Data Payload. All standard argument types are allowed.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

5

54 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

specify the number of entries of the structure or the object.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

The data shall be in the same structure/ordering as it is defined in the C90 standard.

4

4 Type Info Essential information for interpreting the Data Payload x Data Payload Data and optional additional parameters like variable info

4 Type Info Essential information for interpreting the Data Payload x Data Payload Data and optional additional parameters like variable info

The Data Payload of Type Struct (STRU) shall be assembled as shown in following table.

If this bit is set, the Data Payload describes raw data. Variable Info (VARI) is optional.

<span id="page-54-3"></span>**[PRS\_Dlt\_00364]** dIf Variable Info (VARI) is set, the coding of the name shall be with 8-bit characters where each character is within valid range of ASCII character set.c

<span id="page-54-1"></span>**[PRS\_Dlt\_00160]** dAt the beginning of the Data Payload a 16-bit unsigned integer shall

<span id="page-54-2"></span>**[PRS\_Dlt\_00161]** dIf Variable Info (VARI) is set, the "Length of Name" and the "Name"

The interpretation of the Data field in the case of a Raw argument cannot be done.

Some tools can show this data by a user defined data type.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

The Data Payload of Type Raw (RAWD) shall be assembled as shown in following table.

55 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Length (bit) Name Description List of entries** (each entry consists of a standard argument type described above)

specify the length of the raw data in byte.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

Length in bit Name Description

x Data Raw data

**Table 5.15: Data Payload of Type Raw (RAWD)**

16 Length of raw data in byte Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer x Name String (description of variable)

Entry 1

Entry n

**Table 5.14: Data Payload of Type Struct (STRU)**

<span id="page-54-0"></span>**5.1.3.2.3.12 Type Raw (RAWD)**

**End** of list of entries

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

*[\(RS\\_LT\\_00044\)](#page-16-2)*

fields shall be added.

<span id="page-54-4"></span>**[PRS\_Dlt\_00374]** d

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

If Variable Info (VARI) is set in Type Info

<span id="page-55-0"></span>**5.1.3.2.3.13 Type Trace Info (TRAI)**

Trace info is a separate argument in the Dlt message.

NUL-character (\0) shall follow.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

**Length in bit Name Description**

**Table 5.16: Data Payload of Trace Info (TRAI)**

Variable Info (VARI) bit set in verbose mode.

Name and the Unit of the variable.

**Variable Info (VARI)** is set in Type Info

(VARI) that describes the name and unit of the variable.

Two strings follow that describe the Name and the Unit.

32 **Type Info** 0001 0010

Finally, the variable value follows. The length of the Data field is 8 bit.

**Length in bit Name Value Description**

16 Length of string (in byte) Unsigned 16-bit integer

<span id="page-55-5"></span>**[PRS\_Dlt\_00375]** d

c*[\(RS\\_LT\\_00044\)](#page-16-2)*

<span id="page-55-2"></span>**[PRS\_Dlt\_00170]** dIf the bit Trace Info (TRAI) is set, the trace information (like module

<span id="page-55-3"></span>**[PRS\_Dlt\_00172]** dAt the beginning of the Data Payload, a 16-bit unsigned integer

<span id="page-55-4"></span>**[PRS\_Dlt\_00173]** dThe trace data string without a special terminating item like the

name / function) shall be transmitted in the argument.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

shall specify the length of the trace data string in byte.c*[\(RS\\_LT\\_00044\)](#page-16-2)*

Note: Type Format (TYFM) specifies the coding of the trace data string

x **Trace Data String** String (like name of module / function in packet)

<span id="page-55-1"></span>**5.1.3.2.4 Example of representation of natural data type argument**

The Data Payload of Trace Info (TRAI) shall be assembled as shown in following table.

The following example shows the assembly of an 8-bit unsigned integer argument with

The Type Info is a 32-bit field that describes the Data. In this example, it defines the variable type (unsigned integer), its length (8 bit) and the presence of Variable Info

Variable Info is following with two 16-bit unsigned integers describing the length of the

16 Length of name 11 Unsigned 16-bit integer 5

56 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

0001 0000 0000 0000 0000 0000 AUTOSAR FO R23-11

Type Length (TYLE) = 0x1 (8 bit) Type Unsigned (UINT) = 0x1 Variable Info (VARI) = 0x1

4

16 Length of unit 7 Unsigned 16-bit integer 88 (11\*8) Name temperature String (name of variable)

**Table 5.17: Example of the assembly of the payload in verbose mode**

The following table shows all combinations of valid settings in Type Info sorted accord-

• x(1) - mandatory in case array consists of type for which TYFM respectively TYPR

• x(2) - mandatory in TypeInfo for struct sub-elements in case those consists of

• (x) - mandatory: an ARAY consists of elements from one of that types;

11 VARI

x o

x x x x x o o x x x x x x x x x x x x x x o o x x x x x x x x x x x x x x o x x x x x x x x x

x x x x (x) (x) (x) (x) x o o x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1)

**Table 5.18: Assembly of valid settings in Type Info**

The following table shows the mandatory (marked with x) and optional (marked with o)

57 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

o

12 FIXP 13 TRAI

x o x x x

14 STRU

x x x x

o x x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2)

15-17 TYFM 18-23 TYPR

24-31

RESERVED

types for which TYFM respectively TYPR is mandatory,

Unit Celsius String (unit of variable)

**Length in bit Name Value Description**

8 Data 25

List of different Type Info field bit combinations

ing to the bit position in Type Info. Consider:

<span id="page-56-0"></span>• empty - (not allowed for this type)

• x - mandatory for this type,

is mandatory,

• - optional,

0-3 TYLE

4 BOOL

5 SINT 6 UINT 7 FLOA

x x x x x o

setting according to used variable type:

8 ARAY 9 STRG 10 RAWD

56 (7\*8)

Type Format (TYFM)

Valid Settings Variable Type

Type Bool (BOOL)

Type Signed Integer (SINT)

Type Unsigned Integer (UINT)

Type Float (FLOA)

Type Array (ARAY)

Type String (STRG)

Type Raw (RAWD)

Type Struct (STRU)

Type Length (TYLE)

x o

Variable Info (VARI)

o

Trace Info (TRAI) x

**Table 5.19: o - optional, x - mandatory for this type, x(1) & x(2)**

Fixed Point (FIXP)

x o o x x

x o o x x

x o x x

o x

(See table [5.18](#page-56-0) **Assembly of valid settings in Type Info**; empty - not allowed for this type)

Using the Verbose Mode helps to understand, analyze and debug the application.

58 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

x o x(1)

o x(2)

AUTOSAR FO R23-11

Type Precision (TYPR)

<span id="page-58-0"></span>**5.2 Message types**

<span id="page-58-1"></span>**5.2.1 Data Messages**

<span id="page-58-2"></span>**5.2.2 Control Messages**

<span id="page-58-3"></span>**5.3 Services / Commands**

<span id="page-58-4"></span>**[PRS\_Dlt\_00635]** d

(Service ID), the format, and the required parameters.

**Service ID Dlt Command Name Description** 0x01 SetLogLevel Set the Log Level

volatile.

Dlt Data Messages are assembled as described in chapter [5.1"](#page-19-1)Message format".

Dlt Control Messages are mainly used to modify the behavior of the Dlt module at runtime. They allow things like changing the communications bus to send Dlt data messages, modifying the filter level, configuration can be triggered to be stored non-

The following chapters describe the defined Dlt Commands, including an unique ID

0x02 SetTraceStatus Enable/Disable Trace Messages 0x03 GetLogInfo Returns the LogLevel for applications 0x04 GetDefaultLogLevel Returns the LogLevel for wildcards 0x05 StoreConfiguration Stores the current configuration non

0x06 ResetToFactoryDefault Sets the configuration back to default 0x0A SetMessageFiltering Enable/Disable message filtering 0x11 SetDefaultLogLevel Sets the LogLevel for wildcards 0x12 SetDefaultTraceStatus Enable/Disable TraceMessages for

0x13 GetSoftwareVersion Get the ECU software version 0x15 GetDefaultTraceStatus Get the current TraceLevel for

0x17 GetLogChannelNames Returns the LogChannel's name 0x1F GetTraceStatus Returns the current TraceStatus 0x20 SetLogChannelAssignment Adds/ Removes the given LogChannel

0x21 SetLogChannelThreshold Sets the filter threshold for the given

0x22 GetLogChannelThreshold Returns the current LogLevel for a

The following Dlt Commands using the following Services IDs shall be supported:

0x23 BufferOverflowNotification Report that a buffer overflow occurred

59 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

volatile

wildcards

wildcards

as output path

LogChannel

given LogChannel

**Note:** It is recommended that the defined Dlt Commands can be triggered by the

<span id="page-59-0"></span>**[PRS\_Dlt\_00187]** dControl messages are normal Dlt messages with a Base Header, an optional Extension Header, and a payload. The payload consists of one or more tuples of the Service ID, transmitted as 32-bit unsigned integer and the contained parameters.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-59-4"></span>**Figure 5.5: Verbose Mode message**

**Note:**For most of the Commands, the Extension Header is not needed [\(5.5\)](#page-59-4). It is

<span id="page-59-1"></span>**[PRS\_Dlt\_01040] Usage of NOAR in Control Messages** dIf a Control Message is sent, the Base Header field "NOAR" (Number of arguments) shall contain the number

<span id="page-59-2"></span>**[PRS\_Dlt\_01041] Avoid overlapping requests or responses for a single Service ID** dIf there exists a specified response to a certain request / Service ID, each request shall be responded before the next request for the same Service ID is allowed to be

<span id="page-59-3"></span>**[PRS\_Dlt\_01042] Order of request execution and response** dIf a Control Message is sent with more than one Service IDs / Commands ("NOAR" > 1), the requests shall be executed in the same sequence as in the Control Message. The response for one request shall be generated, before the next request is processed. The responses to the commands shall be sent in the same sequence as in the request Control Message.c

Note: The generated responses can be sent all in one Control Message again ("NOAR"

60 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

of Service IDs / Commands sent in that Control Message.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

needed e.g. for the "Call SWC Injection" command.

> 1) or can be split into more Control Messages.

If one Control Message contains for example

• 1) Request "GetLevel\_x";

• 2) Request "SetLevel\_x";

• 3) Request "GetLevel\_x";

the result in the response needs to be:

• 1) Response "GetLevel\_x = old level";

• 3) Response "GetLevel\_x = new level ";

• 2) Response "SetLevel\_x = OK for new level ";

reception of the corresponding Dlt Control Message, and/or via separate C APIs.

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

sent out.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

*[\(RS\\_LT\\_00032\)](#page-16-3)*

If this field equals 0, the command shall be ignored.

If this field equals equals 0, the command shall be

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages from this Context ID are

• if set to -1 the default log level for this ECU will

"don't care") This field shall be filled with zeros.

<span id="page-60-0"></span>**5.3.1 Set Log Level**

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Request Parameter**

<span id="page-60-1"></span>**[PRS\_Dlt\_00194] SetLogLevel** d

**Service name:** SetLogLevel **Service\_ID [hex]** 0x00000001 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-60-2"></span>**[PRS\_Dlt\_01057] SetLogLevelLong** d

**Service name:** SetLogLevelLong **Service\_ID [hex]** 0x000000025 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**1 applIdLength** uint8 +One byte length info: number of characters for

**3 contextIdLength** uint8 +One byte length info: number of characters for

**6 contextId** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Set the pass through range for log messages for a given combination

5

61 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

of Application ID/ Context ID.

**2 applicationId** uint8 +Representation of the Application ID.

**4 contextId** uint8 +Representation of the Context ID.

**5 newLogLevel** sint8 the new log level to set

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

Application-ID;

Context-ID;

ignored.+

range

blocked

be used

2 == ERROR

1 == NOT\_SUPPORTED

+.

+

+

filled with NULL all log level for all Context IDs on

• If this field is filled with NULL all Context IDs belonging to the given Application ID are set. • is only interpreted if Application ID is not NULL

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages from this Context ID are

• if set to -1 the default log level for this ECU will

"don't care") This field shall be filled with zeros.

• If this field is filled with NULL all trace status for all Context IDs on this ECU are set.

this ECU are set.

range

blocked

be used

2 == ERROR

1 == NOT\_SUPPORTED

4 **1 applicationId** 4\*uint8 Representation of the Application ID. If this field is

**4 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Set the pass through range for log messages for a given combination

Update the LogLevel setting within the Dlt module and inform all registered Applications with the Application ID which has been provided by the Dlt\_SetLogLevel service.c*[\(RS\\_-](#page-16-3)*

of Application ID/ Context ID.

**2 contextId** 4\*uint8 Representation of the Context ID

**3 newLogLevel** sint8 the new log level to set

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**1 applicationId** 4\*uint8 Representation of the Application ID.

5

62 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-61-0"></span>**5.3.2 Set Trace Status**

**Request Parameter**

*[LT\\_00032\)](#page-16-3)*

<span id="page-61-1"></span>**[PRS\_Dlt\_00195]** dAction to process:

<span id="page-61-2"></span>**[PRS\_Dlt\_00196] SetTraceStatus** d

**Service name:** SetTraceStatus **Service ID [hex]** 0x00000002 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

• If this field is filled with NULL all Context IDs belonging to the given Application ID are set. • is only interpreted if Application ID is not NULL

• if set to -1 the default trace status for this ECU

"don't care") This field shall be filled with zeros.

• can be 1 - for On and 0 - for Off

will be used

2 == ERROR

Application-ID;

ignored.+

Context-ID;

ignored.+

will be used

"don't care")

2 == ERROR

If this field equals 0, the command shall be

If this field equals 0, the command shall be

• if set to -1, the default trace status for this ECU

• can be 1 - for On and 0 - for Off

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

1 == NOT\_SUPPORTED

4

**4 reserved** 4 bytes Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Called to enable or disable trace messages for a given tuple of

**1 applIdLength** uint8 +One byte length info: number of characters for

**3 contextIdLength** uint8 +One byte length info: number of characters for

**6 reserved** 4 bytes Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Set the pass through range for log messages for a given combination

63 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

of Application ID/ Context ID.

**2 applicationId** uint8 Representation of the Application ID.

**4 contextId** uint8 Representation of the Context ID. **5 newTraceStatus** sint8 the new trace status to set

Application ID / Context ID.

**2 contextId** 4\*uint8 Representation of the Context ID

**3 newTraceStatus** sint8 the new trace status to set

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Request Parameter**

**Response Parameter**

<span id="page-62-0"></span>**[PRS\_Dlt\_01058]** d

**Service name:** SetTraceStatusLong **Service\_ID [hex]** 0x0000026 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

2 - reserved 3 - reserved 4 - reserved

requested

information

requested.

requested.

2 - DLT\_ERROR 3 - reserved 4 - reserved

and Context IDs

Application ID and Context ID

information

Verbose Mode

Application ID and Context ID

5 - unused - Information about unregistered Application IDs and Context IDs cannot be

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

• If this field is filled with NULL all Application IDs with all Context IDs registered with this ECU are

• If this field is filled with NULL all Context IDs belonging to the given Application ID are

• Is only interpreted if Application ID is not NULL.

"don't care") This field shall be filled with zeros.

5 - Information about unregistered Application IDs

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

NOTE: In this case the control message shall be in

5

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-63-0"></span>**5.3.3 Get Log Info**

<span id="page-63-1"></span>**[PRS\_Dlt\_00197]** d

**Request Parameter**

**Response Parameter**

**Service name:** GetLogInfo **Service ID [hex]** 0x00000003 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description 1 options** uint8 1 - reserved

**2 applicationId** 4\*uint8 Representation of the Application ID.

**3 contextId** 4\*uint8 Representation of the Context ID

**Number Name Type Description**

**1 status** uint8 1 - NOT\_SUPPORTED

**4 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

5

64 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

4

9 - RESPONSE DATA OVERFLOW - If the generated response is too large.

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request

8 - NO matching Context IDs

entry of "options".

appIdCount (uint16) appIdInfo[] (struct[]) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextId (uint8[4])

NULL if status == 1 or 2

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

"don't care"). This field shall be filled with zeros.

5 - unused - Information about unregistered Application IDs and Context IDs cannot be

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

traceStatus (uint8) contextDescLen (uint8) contextDesc[] (uint8[]) appDescLen (uint8) appDesc[] (uint8[])

Contexts including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command Get LogInfo has been requested with a "reserved" options value, NOT\_

4

Type

**3 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

Description: Called to request information about registered Applications and their

SUPPORTED shall be returned.

2 - reserved 3 - reserved 4 - reserved

requested

information

5

65 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Application ID and Context ID

**2 applicationIds** LogInfo-

c*[\(RS\\_LT\\_00032,](#page-16-3) [RS\\_LT\\_00033\)](#page-16-4)*

**Service name:** GetLogInfoLong **Service ID [hex]** 0x00000027 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description 1 options** uint8 1 - reserved

<span id="page-64-0"></span>**[PRS\_Dlt\_01059]** d

**Request Parameter**

If this field equals equals 0, the command shall be

5 - Information about unregistered Application IDs

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

NOTE: In this case the control message shall be in

9 - RESPONSE DATA OVERFLOW - If the generated response is too large.

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request

If this field equals 0, the command shall be

4 **2 applicationIdLength** uint8 +One byte length info: number of characters for

**3 applicationId** uint8 +Representation of the Application ID. + **4 contextIdLength** uint8 +One byte length info: number of characters for

**5 contextId** uint8 +Representation of the Context ID. +

Type

**3 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

5

66 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Name Type Description**

**2 applicationIds** LogInfo-

**1 status** uint8 1 - NOT\_SUPPORTED

**Response Parameter**

Application-ID;

ignored.+

Context-ID;

ignored.+

2 - DLT\_ERROR 3 - reserved 4 - reserved

and Context IDs

Application ID and Context ID

8 - NO matching Context IDs

information

Verbose Mode

entry of "options".

appIdCount (uint16) appIdInfo[] (struct[]) appIdLen(uint8) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextIdLen(uint8) contextId (uint8[4])

NULL if status == 1 or 2

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

"don't care"). This field shall be filled with zeros.

traceStatus (uint8) contextDescLen (uint8) contextDesc[] (uint8[]) appDescLen (uint8) appDesc[] (uint8[])

Contexts including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command GetLogInfo has been requested with a "reserved" options value,

1 == NOT\_SUPPORTED

2 == ERROR

4 Description: Called to request information about registered Applications and their

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-66-2"></span>**[PRS\_Dlt\_00198]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-66-3"></span>**[PRS\_Dlt\_00199]** d

**Request Parameter**

**Response Parameter**

**none**

<span id="page-66-1"></span>**5.3.5 Store Configuration**

**Service name:** StoreConfiguration **Service ID [hex]** 0x00000005 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**none**

<span id="page-66-0"></span>**5.3.4 Get Default Log Level**

**Service name:** GetDefaultLogLevel **Service ID [hex]** 0x00000004 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevel** uint8 Actual log level Description: Returns the actual default log level.

**Number Name Type Description**

**Number Name Type Description**

5

67 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

NOT\_SUPPORTED shall be returned.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

1 - ON

5

68 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

2 == ERROR

4

Description: Called to store the actual Dlt configuration nonvolatile.

**1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description 1 newstatus** uint8 0 - OFF

**Number Name Type Description**

Description: Called to set the Dlt configuration back to factory defaults.

c*[\(RS\\_LT\\_00032,](#page-16-3) [RS\\_LT\\_00039\)](#page-16-5)*

<span id="page-67-0"></span>**5.3.6 Reset to Factory Default**

**Service name:** ResetToFactoryDefault

**Service ID [hex]** 0x00000006 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-67-2"></span>**[PRS\_Dlt\_00200]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-67-3"></span>**[PRS\_Dlt\_00205]** d

**Request Parameter**

**Response Parameter**

<span id="page-67-1"></span>**5.3.7 SetMessageFiltering**

**Service name:** SetMessageFiltering **Service ID [hex]** 0x0000000A **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**none**

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages are blocked • if set to -1 all messages pass the filter

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response

2 == ERROR

range

"don't care").

2 == ERROR

4

Description: Called to switch on/off the message filtering by the Dlt module.

**2 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

according to the provided newLogLevel.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**1 newLogLevel** sint8 the new log level to set

**2 Reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

Description: Called to modify the pass through range for log messages for all not

<span id="page-68-2"></span>**[PRS\_Dlt\_00381]** dAction to process: Update the LogLevel filter for all wildcard entries

69 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

explicit set Context IDs.

c*[\(RS\\_LT\\_00040\)](#page-16-6)*

<span id="page-68-1"></span>**[PRS\_Dlt\_00380]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-68-0"></span>**5.3.8 Set Default LogLevel**

**Service name:** SetDefaultLogLevel **Service ID [hex]** 0x00000011 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

• can be 1 - for On and 0 - for Off

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

2 == ERROR

<span id="page-69-0"></span>**5.3.9 Set Default Trace Status**

**Service name:** SetDefaultTraceStatus **Service ID [hex]** 0x00000012 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

Description: Getting the ECU's software version

**2 Length** uint32 Length of the string swVersion

**3 swVersion** char[] String containing the ECU software version

70 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**1 newTraceStatus** sint8 the new trace status to set

**2 reserved** 4 bytes These 4 bytes shall be ignored (i.e.: "don't care")

Description: Called to enable or disable trace messages for all not explicit set Context IDs.

<span id="page-69-2"></span>**[PRS\_Dlt\_00383]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-69-3"></span>**[PRS\_Dlt\_00393]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**none**

<span id="page-69-1"></span>**5.3.10 Get ECU Software Version**

**Service name:** GetSoftwareVersion **Service ID [hex]** 0x00000013 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

names.

**2 countIf** uint8 Count of transmitted interface (i.e. LogChannel)

**3 logChannelNames** 4\*uin8[] List of Log Channel names. Array on each 4 byte.

71 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Description: Called to get all available communication interfaces.

2 == ERROR

<span id="page-70-0"></span>**5.3.11 Get Default Trace Status**

**Service ID [hex]** 0x00000015 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-70-1"></span>**5.3.12 Get LogChannel Names**

**Service ID [hex]** 0x00000017 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** GetLogChannelNames

**Service name:** GetDefaultTraceStatus

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

Description: Returns the actual default trace status.

<span id="page-70-2"></span>**[PRS\_Dlt\_00494]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-70-3"></span>**[PRS\_Dlt\_00502]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**none**

**none**

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

Application-ID;

Context-ID;

2 == ERROR

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

ApplicationID/ContextID.

**1 applicationIdLength** uint8 One byte length info: number of characters for

**3 contextIdLength** uint8 One byte length info: number of characters for

Description: Returns the actual trace status for the addressed tuple of Application ID/ContextID.

72 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-71-0"></span>**5.3.13 Get Trace Status**

**Service name:** GetTraceStatus **Service\_ID [hex]** 0x0000001F **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 applicationId** uint8 Addressed Application ID

**4 contextId** uint8 Addressed Context ID

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

**1 applicationId** 4\*uint8 Addressed Application ID **2 contextId** 4\*uint8 Addressed Context ID

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on Description: Returns the actual trace status for the addressed tuple of

<span id="page-71-1"></span>**[PRS\_Dlt\_00638]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-71-2"></span>**[PRS\_Dlt\_01060]** d

**Service name:** GetTraceStatusLong **Service ID [hex]** 0x00000028 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

ContextID from the addressed LogChannel 1: Add the addressed tuple of ApplicationID/ ContextID to the addressed Log Channel

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

Application-ID;

Context-ID;

ContextID from the addressed LogChannel. 1: Add the addressed tuple of ApplicationID/ ContextID to the addressed LogChannel

<span id="page-72-0"></span>**5.3.14 Set LogChannel Assignment**

**Service ID [hex]** 0x00000020 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** SetLogChannelAssignment

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Service name:** SetLogChannelAssignmentLong

**Number Name Type Description**

**Number Name Type Description**

**2 applicationId** uint8 Addressed Application ID

**4 contextId** uint8 Addressed Context ID

**Service\_ID [hex]** 0x00000029 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**1 applicationId** 4\*uint8 Addressed Application ID **2 contextId** 4\*uint8 Addressed Context ID

**3 logChannelName** 4\*uint8 Name of the addressed Log Channel

**4 addRemoveOp** uint8 0: Remove the addressed tuple of ApplicationID/

Description: Adds or removes the addressed tuple of ApplicationID/ContextID from

**1 applicationIdLength** uint8 One byte length info: number of characters for

**3 contextIdLength** uint8 +One byte length info: number of characters for

**6 addRemoveOp** uint8 0: Remove the addressed tuple of ApplicationID/

5

73 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**5 logChannelName** uint8 Name of the addressed LogChannel

the addressed LogChannel.

<span id="page-72-1"></span>**[PRS\_Dlt\_00637]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Request Parameter**

**Response Parameter**

<span id="page-72-2"></span>**[PRS\_Dlt\_01061]** d

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 - DLT\_LOG\_FATAL 2 - DLT\_LOG\_ERROR 3 - DLT\_LOG\_WARN 4 - DLT\_LOG\_INFO 5 - DLT\_LOG\_DEBUG 6 - DLT\_LOG\_VERBOSE

1: Trace Messages can pass

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

2 == ERROR

4

Description: Adds or removes the addressed tuple of ApplicationID/ContextID from

the addressed LogChannel.

**1 status** uint8 0 == OK

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-73-1"></span>**[PRS\_Dlt\_00639]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-73-0"></span>**5.3.15 Set LogChannel Threshold**

**Service\_ID [hex]** 0x00000021 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** SetLogChannelThreshold

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevelThreshold** uint8 0 - DLT\_LOG\_OFF

**3 traceStatus** uint8 0: Trace Messages blocked

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

Description: Sets the LogLevel and the TraceStatus for the addressed LogChannel.

74 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**1 logChannelName** 4\*uint8 Name of the addressed LogChannel

1 == NOT\_SUPPORTED

1 == DLT\_LOG\_FATAL 2 == DLT\_LOG\_ERROR 3 == DLT\_LOG\_WARN 4 == DLT\_LOG\_INFO 5 == DLT\_LOG\_DEBUG 6 == DLT\_LOG\_VERBOSE

1 == Trace Messages can pass

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

5

75 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

2 == ERROR

<span id="page-74-0"></span>**5.3.16 Get LogChannel Threshold**

**Service\_ID [hex]** 0x00000022 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** GetLogChannelThreshold

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevelThreshold** uint8 0 == DLT\_LOG\_OFF

**1 logChannelName** 4\*uint8 Name of the addressed LogChannel

**3 traceStatus** uint8 0 == Trace Messages are blocked

Description: Returns the LogLevel and the TraceStatus for the addressed LogChannel.

<span id="page-74-2"></span>**[PRS\_Dlt\_00640]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-74-3"></span>**[PRS\_Dlt\_00769]** d

**Request Parameter**

**Response Parameter**

**none**

<span id="page-74-1"></span>**5.3.17 Buffer Overflow Notification**

**Service\_ID [hex]** 0x00000023 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** BufferOverflowNotification

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

last sent MessageBufferOverflow message.

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

If the injection is not implemented, NOT\_SUPPORTED shall be the

2 == ERROR 3 == PENDING

4 **2 overflowCounter** unit32 Counter for the amount of lost Dlt messages since

<span id="page-75-1"></span>**[PRS\_Dlt\_00217]** dCallSWCInjection messages shall be forwarded to the according application. The Service ID 0xFFF to 0xFFFFFFFF are reserved for this purpose. The

<span id="page-75-2"></span>**[PRS\_Dlt\_00218]** dIn the case of a CallSWCInjection message, the Application ID (APID), Context ID (CTID) and the Session ID (SEID) shall be filled in the header. The pair of APID and CTID together with the SEID identifies a unique client server interface of an application/runnable which is called in respect to reception of this message with

<span id="page-75-3"></span>**[PRS\_Dlt\_00219]** dIf a unique identification is not possible (this pair does not exist, is

not registered yet) the response shall be NOT\_SUPPORTED.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

value is user defined and can be freely used by an application.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Description:** The Dlt module sends this message when the dlt message buffer overflows.

c*[\(RS\\_LT\\_00037\)](#page-16-7)*

<span id="page-75-0"></span>**5.3.18 Call SWC Injection**

the provided data.c*[\(RS\\_LT\\_00032\)](#page-16-3)*

**Service name:** CallSWCInjection

**Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service\_ID [hex]** 0x00000FFF ... 0xFFFFFFFF

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Description:** Used to call a function in an application.

response.

76 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**1 dataLength** uint32 length of the provided data **2 data[]** uint8[] data to provide to the application

<span id="page-75-4"></span>**[PRS\_Dlt\_00220]** d

**Request Parameter**

**Response Parameter**

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-76-0"></span>**5.3.19 DLT Commands (deprecated)**

• 0x07 SetComInterfaceStatus

• 0x09 SetVerboseMode

• 0x0C GetLocalTime

• 0x0D SetUseECUID

• 0x0E SetUseSessionID

• 0x0F SetUseTimestamp

• 0x10 SetUseExtendedHeader

• 0x14 MessageBufferOverflow

• 0x16 GetComInterfacelStatus

• 0x19 GetVerboseModeStatus

• 0x1B GetUseECUID

• 0x1C GetUseSessionID

• 0x1D GetUseTimestamp

• 0x24 SyncTimeStamp

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

• 0x1E GetUseExtendedHeader

• 0x1A GetMessageFilteringStatus

• 0x18 GetComInterfaceMaxBandwidth

• 0x08 SetComInterfaceMaxBandwidth

any more:

<span id="page-76-1"></span>**[PRS\_Dlt\_00641]** dThe following Dlt Commands are deprecated and not supported

77 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-77-0"></span>**5.4 External Client / Tool**

<span id="page-77-2"></span>**[PRS\_Dlt\_00405]** d

4

13

message.

c*[\(RS\\_LT\\_00002\)](#page-15-3)*

<span id="page-77-1"></span>**5.4.1 Extensions for storing in a database/file**

**Offset Length (byte) Name Description Dlt log or trace storage extension** 0 4 DLT-Pattern "DLT"+0x02

9 Timestamp

1 + n ECU ID

14 + n **Dlt log or trace message**

Verbose Mode) and to Control Messages.

54 02 ("DLT"+0x2).c*[\(RS\\_LT\\_00002\)](#page-15-3)*

The Dlt module can leave out some information in the header like the ECU ID. Therefore, it is important to store some additional information by the receiving external client.

For additionally storing useful information like the timestamp of the receiver and the

Because the ECU ID can be omitted by the sending Dlt side, the receiver shall add this information at receiving time. The Timestamp is also for a better calculation of

Additionally at the beginning of the Storage header a pattern shall be attached. This

in Hex 0x 44 4C 54 02

nanoseconds of the second (between 0 - 999.999.999)

(if contained in the message)

1 Length of ECU ID 1 byte length info: number of characters for ECU-ID;

seconds since 01.01.1970 (Unix time)

ECU ID a Storage Header shall be added in front of every received Dlt message.

sequences and timely dependencies by a diagnostic and visualization tool.

5 seconds Unsigned integer 40 bit

4 nanoseconds Singed integer 32 bit

Base Header Extension Header

Payload

**Table 5.20: Storage Header to store in front of a Dlt message**

n ECU ID <n> ASCII characters for ECU-ID

An external client shall add the Storage Header to a received Dlt message before it stores the

Note: The Storage Header is applied to Data Messages (Verbose Mode and Non-

<span id="page-77-3"></span>**[PRS\_Dlt\_00427]** dThe first entry in the Storage Header shall be a pattern 0x 44 4C

78 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

pattern is for some error recoveries if the byte-stream or file is broken.

<span id="page-78-5"></span>**[PRS\_Dlt\_00404]** dIf an external client receives a message it shall store the time when it receives the message additionally to the message in the storage header.c*[\(RS\\_LT\\_-](#page-15-3)*

<span id="page-78-4"></span>**[PRS\_Dlt\_00292]** dIf an external client receives a message it shall store the ECU ID when it receives the message additionally to the message in the storage header.c*[\(RS\\_-](#page-15-3)*

**Figure 5.6: Sequence 1 - Transmission of Dlt Data Message**

79 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

*[00002\)](#page-15-3)*

*[LT\\_00002\)](#page-15-3)*

<span id="page-78-1"></span>**5.5.1 States**

<span id="page-78-0"></span>**5.5 Sequences (lower layer)**

<span id="page-78-2"></span>**5.5.2 Control flow / Transitions**

N /A - The Dlt Protocol does not specify any states.

<span id="page-78-3"></span>**5.5.2.1 Transmission of Dlt Data Message**

**Figure 5.7: Sequence 2 - Set LogLevel Filter**

80 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-79-0"></span>**5.5.2.2 Set LogLevel Filter**

**Figure 5.8: Sequence 3 - Buffer Overflow**

<span id="page-80-4"></span>**[PRS\_Dlt\_00648]** dIf a Dlt Message Buffer Overflow occurs, the Control Message with

<span id="page-80-5"></span>**[PRS\_Dlt\_00649]** dThe status of the Dlt Message Buffer shall be cyclically checked.

The minimum time interval of sending the Dlt Overflow Message shall be configurable, i.e.: do not send more than one Dlt Overflow Message within the configured time span.c

81 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

the Service ID 0x23 (BufferOverflowNotification) shall be sent.c*[\(RS\\_LT\\_00037\)](#page-16-7)*

Note: The Service BufferOverflowNotification is defined in chapter [5.3.17.](#page-74-1)

<span id="page-80-0"></span>**5.5.2.3 Buffer Overflow**

<span id="page-80-1"></span>**5.6 Error Handling**

<span id="page-80-2"></span>**5.6.1 Error messages**

<span id="page-80-3"></span>**5.6.1.1 Buffer Overflow**

*[\(RS\\_LT\\_00037\)](#page-16-7)*

<span id="page-81-0"></span>**5.6.1.2 Answering a Command with "ERROR"**

• Another Dlt Command is currently in progress

of the following cases:

configuration

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-81-4"></span>**[PRS\_Dlt\_00650]** dThe Dlt module shall answer a Dlt Command with "ERROR" if one

<span id="page-81-2"></span>**[PRS\_Dlt\_00642]** dIf the Dlt module receives a Dlt command using a Service ID which is neither specified in chapter "Dlt Command" nor in chapter "Dlt Commands (depre-

<span id="page-81-3"></span>**[PRS\_Dlt\_00644]** dThe Dlt module shall respond with "DLT\_NOT\_SUPPORTED" if it

82 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

cated)", the Dlt module shall answer with "ERROR".c*[\(RS\\_LT\\_00032\)](#page-16-3)*

<span id="page-81-1"></span>**5.6.1.3 Answering a Command with "NOT SUPPORTED"**

receives one of the following Dlt Commands:

• 0x08 SetComInterfaceMaxBandwidth

• 0x07 SetComInterfaceStatus

• 0x09 SetVerboseMode

• 0x0C GetLocalTime

• 0x0D SetUseECUID

• 0x0E SetUseSessionID

• 0x0F SetUseTimestamp

• 0x10 SetUseExtendedHeader

• 0x14 MessageBufferOverflow

• 0x16 GetComInterfacelStatus

• 0x19 GetVerboseModeStatus

• 0x1B GetIseECUID

• 0x1C GetUseSessionID

• 0x1D GetUseTimestamp

• 0x1A GetMessageFilteringStatus

• 0x18 GetComInterfaceMaxBandwidth

• 0x0A SetMessageFiltering

• At least one of the received parameter values cannot be matched to the current

• 0x1E GetUseExtendedHeader

retries shall be configurable.c*[\(RS\\_LT\\_00030\)](#page-15-15)*

<span id="page-82-2"></span>**[PRS\_Dlt\_00651]** dIn case an error occurred while trying to send a Dlt Message on the bus, the Dlt module shall re-try to send it. The maximum amount of transmission

Note: This is not part of the Dlt Protocol itself, but recommended for the implementation

83 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

c*[\(RS\\_LT\\_00032\)](#page-16-3)*

of the Dlt Module.

<span id="page-82-0"></span>**5.6.2 Error resolution**

<span id="page-82-1"></span>**5.6.2.1 Transmission Retry**

payload

resolution

msg.

usage

type

Number fields usage

WSFLN Flag for Source File Name and Line

<span id="page-83-0"></span>**6 Configuration specification**

<span id="page-83-1"></span>**6.1 Base Header**

<span id="page-83-2"></span>**6.1.1 Header Type 2 (HTYP2)**

With Source File Name and Line

<span id="page-83-3"></span>**6.1.2 Message Info (MSIN)**

Number

This chapter lists all parameter the Dlt Protocol uses.

Long Name Short Name Description

Length LEN Length of Dlt Message

Message ID (c) MSID Unique message ID for

Long Name Short Name Description

Header Type 2 HTYP2 Meta information about the Headers Message Counter MCNT Message counter of Dlt messages

Message Info (c) MSIN Meta information about the payload Number of Arguments (c) NOAR Number of arguments contained in

Content Information CNTI Verb/Non-Verb Data msg or Control

With ECU ID WEID Flag for ECU ID field usage With App- and Context ID WACID Flag for App- and Context ID fields

With Session ID WSID Flag for Session ID field usage Version number VERS Contains the used Dlt Protocol Version

With Privacy Level WPVL Flag for Privacy Level field usage

Message Type MSTP Identification of the type of Dlt message Message Type Info MTIN Additional information of the message

84 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

With Tags WTGS Flag for tags field usage

Long Name Short Name Description

ns-Timestamp (c) TMSP2 Timestamp with nanoseconds

<span id="page-84-0"></span>**6.2 Extension Header**

<span id="page-84-1"></span>**6.3 Published Information**

Long Name Short Name Description ECU ID (optional) ECU Name of ECU Application ID (optional) APID Application ID Context ID (optional) CTID Context ID Session ID (optional) SEID Session ID

environment. It thus contains version and manufacturer information.

File Name FINA LT- message origin: Source file name Line Number LINR LT- message origin: Line number in file

Published information contains data defined by the implementer of the SW module that does not change when the protocol is adapted (i.e. configured) to the actual HW/SW

85 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Additional module-specific published parameters are listed below if applicable.

Tags TAGS Tags for filtering purposes Privacy Level PRLV Privacy level of message content

<span id="page-85-0"></span>**7 Protocol usage and guidelines**

The log levels as defined in [5.1.1.4](#page-23-1) Conditional "Message Info" by [\[PRS\\_Dlt\\_00619\]](#page-24-1) bear an implied semantics. This section gives a recommendation on how to use different log levels, i.e. which kind of event should be reported by which log level. However, this section is purely informational. That is, the log message producer SHOULD comply to this section but MAY choose to imply a different semantics. Also, the log message consumer SHALL NOT derive actions from messages of certain log levels without

additional agreement (e.g. by negotiating a common profile by different means).

Fatal, unrecoverable error. Accordingly, these messages should occur on very rare occasions. The whole (sub-)system's stability might be endangered. Should be used before a (sub-)system enters a failsafe state (e.g. emergency shutdown) or if it encounters an error that will most likely cause an imminent crash. Often the last message a

• a hardware component that is vital for (sub-)system startup fails or is missing

• a critical application, service or other software component exited unexpectedly

Errors denote conditions that will cause the (sub-)system to stop working correctly but

• missing or failing non-vital services, applications or other software components

86 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• may also be used if an application exits due to a fatal error

• hardware on which an application depends is inaccessible

• a required file is missing, inaccessible or corrupted

• a network connection that is required for correct functionality is failing

<span id="page-85-1"></span>**7.1 Proposal for usage of Log Levels**

<span id="page-85-2"></span>**7.1.1 Log Level FATAL (DLT\_LOG\_FATAL)**

• a corrupted boot environment

<span id="page-85-3"></span>**7.1.2 Log Level ERROR (DLT\_LOG\_ERROR)**

(sub-)system can log.

that might be recoverable.

Examples:

Examples:

<span id="page-86-0"></span>**7.1.3 Log level WARNING (DLT\_LOG\_WARNING)**

Examples:

Examples:

• bad login attempts

result in faulty behavior

• unexpected data during import jobs

• switching from a primary to backup server

• number of resources in a pool getting low

• not enough disk space for a core dump

<span id="page-86-1"></span>**7.1.4 Log level INFO (DLT\_LOG\_INFO)**

• startup / shutdown of an application

• a long running job is starting and ending

• successful completion of significant transactions

• entries and exits from key areas of an application

• external devices connected / detached (e.g. USB drives)

stability (e.g. mobile phones, multimedia devices, ...)

• information vital for determining key performance indicators (KPI)

are normal but somehow important.

• successful initialization

• an unusual-but-expected timeout in an operation

Used if correct behavior cannot be ensured. Something that's concerning but not causing the operation to abort. The condition might become a problem in the future resulting in an error, or might not. Runtime situations that are undesirable, unexpected and potentially lead to an error or cause application oddities, but everything still under control. Automatic recovery from the situation exists (e.g. a handled exception) and the application can continue. Warnings may give hints at the root cause of subsequent errors.

• short loss of network or database connectivity as long as it does not inevitably

• processes exceed their maximum execution time as per specification

• key system and hardware information on startup / shutdown

Should give an overview of major state changes providing high level context for understanding any warnings or errors that also occur. It can be used on runtime events that

• errors or connection loss of connected devices that do not affect the system's

87 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-87-0"></span>**7.1.5 Log level DEBUG (DLT\_LOG\_DEBUG)**

• entry and exit points into functions

• information about received events

• debugging information of connected hardware

<span id="page-87-1"></span>**7.1.6 Log level VERBOSE (DLT\_LOG\_VERBOSE)**

• dump of buffers, arrays or memory segments

• information about loops and iterations

• detailed hardware state information

• detailed network information

• network connection information

• function parameters passed

array dumps though

• return values

systems.

Examples:

information.

Examples:

Fine-grained debug-level messages. Detailed, diagnostically helpful, information for programmers, normally of use only when debugging a program. This and below log levels should only be used for development and testing and disabled for production

• values, value changes or state changes of key variables, usually not complete

• other significant information to reconstruct the flow through the system

Even more fine-grained information than DEBUG. Should be used for in-depth debug

88 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-88-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

5

89 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-88-0"></span>**A Change History**

**lease R23-11**

**Number Heading**

[\[PRS\\_Dlt\\_00194\]](#page-60-1) SetLogLevel

[\[PRS\\_Dlt\\_00105\]](#page-22-2) [\[PRS\\_Dlt\\_00106\]](#page-22-3) [\[PRS\\_Dlt\\_00120\]](#page-23-2) [\[PRS\\_Dlt\\_00126\]](#page-26-2) [\[PRS\\_Dlt\\_00134\]](#page-37-0) [\[PRS\\_Dlt\\_00135\]](#page-40-2) [\[PRS\\_Dlt\\_00139\]](#page-49-3) [\[PRS\\_Dlt\\_00145\]](#page-51-4) [\[PRS\\_Dlt\\_00147\]](#page-52-3) [\[PRS\\_Dlt\\_00148\]](#page-52-4) [\[PRS\\_Dlt\\_00149\]](#page-52-5) [\[PRS\\_Dlt\\_00150\]](#page-52-6) [\[PRS\\_Dlt\\_00152\]](#page-52-7) [\[PRS\\_Dlt\\_00153\]](#page-52-8) [\[PRS\\_Dlt\\_00156\]](#page-51-2) [\[PRS\\_Dlt\\_00157\]](#page-52-1) [\[PRS\\_Dlt\\_00160\]](#page-54-1) [\[PRS\\_Dlt\\_00161\]](#page-54-2) [\[PRS\\_Dlt\\_00169\]](#page-45-3) [\[PRS\\_Dlt\\_00170\]](#page-55-2) [\[PRS\\_Dlt\\_00172\]](#page-55-3) [\[PRS\\_Dlt\\_00173\]](#page-55-4) [\[PRS\\_Dlt\\_00175\]](#page-53-1) [\[PRS\\_Dlt\\_00176\]](#page-53-2) [\[PRS\\_Dlt\\_00177\]](#page-53-3) [\[PRS\\_Dlt\\_00187\]](#page-59-0)

appear as hyperlinks in the document.

<span id="page-88-2"></span>**A.1.1 Added Specification Items in R23-11**

4

5

90 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00196\]](#page-61-2) SetTraceStatus

[\[PRS\\_Dlt\\_00195\]](#page-61-1)

[\[PRS\\_Dlt\\_00197\]](#page-63-1) [\[PRS\\_Dlt\\_00198\]](#page-66-2) [\[PRS\\_Dlt\\_00199\]](#page-66-3) [\[PRS\\_Dlt\\_00200\]](#page-67-2) [\[PRS\\_Dlt\\_00205\]](#page-67-3) [\[PRS\\_Dlt\\_00217\]](#page-75-1) [\[PRS\\_Dlt\\_00218\]](#page-75-2) [\[PRS\\_Dlt\\_00219\]](#page-75-3) [\[PRS\\_Dlt\\_00220\]](#page-75-4) [\[PRS\\_Dlt\\_00292\]](#page-78-4) [\[PRS\\_Dlt\\_00314\]](#page-36-2) [\[PRS\\_Dlt\\_00315\]](#page-36-3) [\[PRS\\_Dlt\\_00319\]](#page-22-4) [\[PRS\\_Dlt\\_00320\]](#page-23-3) [\[PRS\\_Dlt\\_00322\]](#page-31-2) [\[PRS\\_Dlt\\_00324\]](#page-23-4) [\[PRS\\_Dlt\\_00325\]](#page-24-0) [\[PRS\\_Dlt\\_00326\]](#page-26-3) [\[PRS\\_Dlt\\_00352\]](#page-36-4) [\[PRS\\_Dlt\\_00353\]](#page-37-1) [\[PRS\\_Dlt\\_00354\]](#page-44-6) [\[PRS\\_Dlt\\_00355\]](#page-49-4) [\[PRS\\_Dlt\\_00356\]](#page-50-0) [\[PRS\\_Dlt\\_00357\]](#page-50-1) [\[PRS\\_Dlt\\_00358\]](#page-50-2) [\[PRS\\_Dlt\\_00362\]](#page-51-5) [\[PRS\\_Dlt\\_00363\]](#page-51-6) [\[PRS\\_Dlt\\_00364\]](#page-54-3) [\[PRS\\_Dlt\\_00369\]](#page-49-5) [\[PRS\\_Dlt\\_00370\]](#page-50-3) [\[PRS\\_Dlt\\_00371\]](#page-51-7) [\[PRS\\_Dlt\\_00372\]](#page-53-4) [\[PRS\\_Dlt\\_00373\]](#page-52-2) [\[PRS\\_Dlt\\_00374\]](#page-54-4) [\[PRS\\_Dlt\\_00375\]](#page-55-5) [\[PRS\\_Dlt\\_00378\]](#page-39-3) [\[PRS\\_Dlt\\_00380\]](#page-68-1)

4

5

91 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00381\]](#page-68-2) [\[PRS\\_Dlt\\_00383\]](#page-69-2) [\[PRS\\_Dlt\\_00385\]](#page-49-6) [\[PRS\\_Dlt\\_00386\]](#page-50-4) [\[PRS\\_Dlt\\_00387\]](#page-50-5) [\[PRS\\_Dlt\\_00388\]](#page-50-6) [\[PRS\\_Dlt\\_00389\]](#page-45-4) [\[PRS\\_Dlt\\_00390\]](#page-51-8) [\[PRS\\_Dlt\\_00393\]](#page-69-3) [\[PRS\\_Dlt\\_00404\]](#page-78-5) [\[PRS\\_Dlt\\_00405\]](#page-77-2) [\[PRS\\_Dlt\\_00409\]](#page-40-3) [\[PRS\\_Dlt\\_00410\]](#page-44-3) [\[PRS\\_Dlt\\_00412\]](#page-50-7) [\[PRS\\_Dlt\\_00414\]](#page-53-5) [\[PRS\\_Dlt\\_00420\]](#page-51-3) [\[PRS\\_Dlt\\_00422\]](#page-49-7) [\[PRS\\_Dlt\\_00423\]](#page-49-8) [\[PRS\\_Dlt\\_00427\]](#page-77-3) [\[PRS\\_Dlt\\_00459\]](#page-40-4) [\[PRS\\_Dlt\\_00494\]](#page-70-2) [\[PRS\\_Dlt\\_00502\]](#page-70-3) [\[PRS\\_Dlt\\_00613\]](#page-22-5) [\[PRS\\_Dlt\\_00614\]](#page-23-5) [\[PRS\\_Dlt\\_00618\]](#page-23-6) [\[PRS\\_Dlt\\_00619\]](#page-24-1) [\[PRS\\_Dlt\\_00620\]](#page-25-0) [\[PRS\\_Dlt\\_00621\]](#page-25-1) [\[PRS\\_Dlt\\_00622\]](#page-25-2) [\[PRS\\_Dlt\\_00624\]](#page-27-4) [\[PRS\\_Dlt\\_00625\]](#page-40-5) [\[PRS\\_Dlt\\_00626\]](#page-41-1) [\[PRS\\_Dlt\\_00635\]](#page-58-4) [\[PRS\\_Dlt\\_00637\]](#page-72-1) [\[PRS\\_Dlt\\_00638\]](#page-71-1) [\[PRS\\_Dlt\\_00639\]](#page-73-1) [\[PRS\\_Dlt\\_00640\]](#page-74-2) [\[PRS\\_Dlt\\_00641\]](#page-76-1) [\[PRS\\_Dlt\\_00642\]](#page-81-2)

4

5

92 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00644\]](#page-81-3) [\[PRS\\_Dlt\\_00648\]](#page-80-4) [\[PRS\\_Dlt\\_00649\]](#page-80-5) [\[PRS\\_Dlt\\_00650\]](#page-81-4) [\[PRS\\_Dlt\\_00651\]](#page-82-2) [\[PRS\\_Dlt\\_00769\]](#page-74-3) [\[PRS\\_Dlt\\_00782\]](#page-41-0) [\[PRS\\_Dlt\\_00783\]](#page-42-0) [\[PRS\\_Dlt\\_00784\]](#page-43-0) [\[PRS\\_Dlt\\_00785\]](#page-43-1) [\[PRS\\_Dlt\\_00786\]](#page-45-1) [\[PRS\\_Dlt\\_00787\]](#page-45-2) [\[PRS\\_Dlt\\_00788\]](#page-45-5) [\[PRS\\_Dlt\\_00789\]](#page-46-4) [\[PRS\\_Dlt\\_00790\]](#page-46-0) [\[PRS\\_Dlt\\_00791\]](#page-46-1) [\[PRS\\_Dlt\\_00792\]](#page-46-5) [\[PRS\\_Dlt\\_00793\]](#page-46-2) [\[PRS\\_Dlt\\_00794\]](#page-46-3) [\[PRS\\_Dlt\\_00795\]](#page-47-1) [\[PRS\\_Dlt\\_00796\]](#page-47-2) [\[PRS\\_Dlt\\_00797\]](#page-47-3) [\[PRS\\_Dlt\\_00798\]](#page-47-4) [\[PRS\\_Dlt\\_00799\]](#page-48-0) [\[PRS\\_Dlt\\_00800\]](#page-48-1) [\[PRS\\_Dlt\\_00801\]](#page-48-2) [\[PRS\\_Dlt\\_00802\]](#page-48-3) [\[PRS\\_Dlt\\_00803\]](#page-49-2) [\[PRS\\_Dlt\\_01000\]](#page-19-4) [\[PRS\\_Dlt\\_01001\]](#page-19-3) [\[PRS\\_Dlt\\_01002\]](#page-20-1) [\[PRS\\_Dlt\\_01003\]](#page-20-2) [\[PRS\\_Dlt\\_01004\]](#page-20-3) [\[PRS\\_Dlt\\_01005\]](#page-20-4) [\[PRS\\_Dlt\\_01006\]](#page-20-5) [\[PRS\\_Dlt\\_01007\]](#page-21-0) [\[PRS\\_Dlt\\_01008\]](#page-21-1) [\[PRS\\_Dlt\\_01009\]](#page-21-2) [\[PRS\\_Dlt\\_01010\]](#page-21-3)

4

[\[PRS\\_Dlt\\_01013\]](#page-27-2) Format of ns-Timestamp for ECUs without a synchronized time base

[\[PRS\\_Dlt\\_01025\]](#page-32-0) Possibility to send the source file identifier and the source line number

[\[PRS\\_Dlt\\_01035\]](#page-33-6) Possibility to add a privacy level for the containing Log and Trace message

[\[PRS\\_Dlt\\_01041\]](#page-59-2) Avoid overlapping requests or responses for a single Service ID

[\[PRS\\_Dlt\\_01045\]](#page-34-3) Content of the Segmentation-Information in the Extension Header [\[PRS\\_Dlt\\_01046\]](#page-35-0) FrameType sequence for transmission of a Segmented Message

5

93 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Content in the Extension Header for the source file identifier and the source

**Number Heading**

[\[PRS\\_Dlt\\_01012\]](#page-26-4) Format of ns-Timestamp

[\[PRS\\_Dlt\\_01014\]](#page-27-3) Substance of the ns-Timestamp

[\[PRS\\_Dlt\\_01017\]](#page-30-6) Possibility to send the ECU ID

[\[PRS\\_Dlt\\_01018\]](#page-30-7) Length information [\[PRS\\_Dlt\\_01019\]](#page-30-8) ECU ID format

[\[PRS\\_Dlt\\_01015\]](#page-28-0) Locate Extension Header after Base Header [\[PRS\\_Dlt\\_01016\]](#page-28-1) Sequence of the fields in the Extension Header

[\[PRS\\_Dlt\\_01021\]](#page-30-3) Sequence of Application ID and Context ID

[\[PRS\\_Dlt\\_01023\]](#page-30-5) Application ID and Context ID format

line number [\[PRS\\_Dlt\\_01027\]](#page-32-2) Definition of the length information

[\[PRS\\_Dlt\\_01029\]](#page-32-4) Substance of the source file identifier

[\[PRS\\_Dlt\\_01031\]](#page-33-2) Possibility to send tags for filtering purposes

[\[PRS\\_Dlt\\_01033\]](#page-33-4) Definition of the length information for each tag

[\[PRS\\_Dlt\\_01028\]](#page-32-3) Source file identifier format

[\[PRS\\_Dlt\\_01030\]](#page-32-5) Source Line Number format

[\[PRS\\_Dlt\\_01036\]](#page-33-7) Format of the Privacy Level

[\[PRS\\_Dlt\\_01048\]](#page-35-1) Aborting the sequence

[\[PRS\\_Dlt\\_01040\]](#page-59-1) Usage of NOAR in Control Messages

[\[PRS\\_Dlt\\_01042\]](#page-59-3) Order of request execution and response [\[PRS\\_Dlt\\_01043\]](#page-34-1) Criteria to use Message Segmentation [\[PRS\\_Dlt\\_01044\]](#page-34-2) Indication of Message Segmentation

[\[PRS\\_Dlt\\_01049\]](#page-35-2) Content of the "TotalLength" information

[\[PRS\\_Dlt\\_01034\]](#page-33-5) Tag name format

[\[PRS\\_Dlt\\_01032\]](#page-33-3) Definition of the Number of tags

[\[PRS\\_Dlt\\_01020\]](#page-30-2) Possibility to send the Application ID and Context ID

[\[PRS\\_Dlt\\_01022\]](#page-30-4) Length information of Application ID and Context ID

[\[PRS\\_Dlt\\_01011\]](#page-22-1)

[\[PRS\\_Dlt\\_01024\]](#page-31-3)

[\[PRS\\_Dlt\\_01026\]](#page-32-1)

[\[PRS\\_Dlt\\_01037\]](#page-38-1) [\[PRS\\_Dlt\\_01038\]](#page-44-4) [\[PRS\\_Dlt\\_01039\]](#page-44-5)

4

**Table A.1: Added Specification Items in R23-11**

94 of 94 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_01050\]](#page-35-3) Usage of the segmentation "SequenceCounter"

[\[PRS\\_Dlt\\_01051\]](#page-35-4) Transfer of Payload data blocks

[\[PRS\\_Dlt\\_01062\]](#page-36-6) AUTOSAR Message ID range

<span id="page-93-0"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-93-1"></span>**A.1.3 Deleted Specification Items in R23-11**

[\[PRS\\_Dlt\\_01053\]](#page-36-5) Vendor-defined Message ID range

**Number Heading**

[\[PRS\\_Dlt\\_01057\]](#page-60-2) SetLogLevelLong

[\[PRS\\_Dlt\\_01052\]](#page-37-2)

[\[PRS\\_Dlt\\_01054\]](#page-30-9) [\[PRS\\_Dlt\\_01055\]](#page-31-4) [\[PRS\\_Dlt\\_01056\]](#page-31-5)

[\[PRS\\_Dlt\\_01058\]](#page-62-0) [\[PRS\\_Dlt\\_01059\]](#page-64-0) [\[PRS\\_Dlt\\_01060\]](#page-71-2) [\[PRS\\_Dlt\\_01061\]](#page-72-2)

none

none