• Add missing elements in Extension

• Offset corrections in Storage Header

• Segmentation-Information refinement

• LogLevel type "Information" updated

• Context IDs for the framework reserved

• Optional fragmentation (segmentation)

• Support of long Appl-IDs and

in response parameter of

• Introduction of v2 of the protocol.

GetLogInfo().

5

1 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• Add support for specific format and precision coding (TYFM & TYPR).

• Fix RestoreToFactoryDefault() to ResetToFactoryDefault() and fixes

• Non-VerboseMessage-format-ARXML is now in TPS LogAndTrace Extract.

• Clarification of constant/variable elements in non-Verbose messages

Header table

header allowed

Context-IDs added

<span id="page-0-0"></span>**Document Title** Log and Trace Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 787

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

Specification

**Document Change History**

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

2 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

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

3 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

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

[5 Protocol specification](#page-20-0) 21

4 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Requirements Traceability](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Definition of terms](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[5.1 Message format](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1 Base Header](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1.1 Header Type](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.1.2 Message Counter](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [5.1.1.3 Message Length](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [5.1.1.4 Conditional "Message Info"](#page-25-1) . . . . . . . . . . . . . . 26 [5.1.1.5 Conditional "Number of Arguments"](#page-29-0) . . . . . . . . . 30 [5.1.1.6 Conditional "ns-Timestamp"](#page-29-1) . . . . . . . . . . . . . . 30 [5.1.1.7 Conditional "Message ID"](#page-30-0) . . . . . . . . . . . . . . . 31 [5.1.2 Extension Header](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [5.1.2.1 Optional ECU-ID](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [5.1.2.2 Optional Application ID and Context ID](#page-34-1) . . . . . . . . 35 [5.1.2.3 Optional Session ID](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [5.1.2.4 Optional Source File Name and Source Line Number](#page-36-1) 37 [5.1.2.5 Optional Tags](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [5.1.2.6 Optional Privacy Level](#page-39-0) . . . . . . . . . . . . . . . . . 40 [5.1.2.7 Optional Message Segmentation Information](#page-39-1) . . . . 40 [5.1.3 Body/Payload format](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [5.1.3.1 Payload in Non-Verbose Mode](#page-42-1) . . . . . . . . . . . . 43

> [5.1.3.1.1 Assembly of variable data](#page-45-0) . . . . . . . . . . . . 46 [5.1.3.1.2 Description Format for transmitted Data](#page-46-0) . . . . 47

[2.1 Use Case general logging with Dlt](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [2.2 Use Case tracing of VFB](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Use Case runtime configuration of Dlt](#page-11-0) . . . . . . . . . . . . . . . . . . 12 [2.4 Use Case non-verbose mode](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Protocol purpose and objectives](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Applicability of the protocol](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Safety and security considerations](#page-7-2) . . . . . . . . . . . . . . . 8 [1.2.2 Constraints and assumptions](#page-7-3) . . . . . . . . . . . . . . . . . . 8 [1.2.3 Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3.1 Dependencies to the Application Layer](#page-8-2) . . . . . . . . . . . . 9

**Contents**

[5.1.3.2 Payload in Verbose Mode](#page-46-1) . . . . . . . . . . . . . . . 47

[5.1.3.2.1 Dlt Message Format in General](#page-46-2) . . . . . . . . 47 [5.1.3.2.2 Data Payload](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [5.1.3.2.3 Type Info](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 [5.1.3.2.3.1 Bits Type Length \(TYLE\)](#page-51-0) . . . . . . . . 52 [5.1.3.2.3.2 Bit Variable Info \(VARI\)](#page-52-0) . . . . . . . . . 53 [5.1.3.2.3.3 Bit Fixed Point \(FIXP\)](#page-53-0) . . . . . . . . . . 54 [5.1.3.2.3.4 Bits Type Format \(TYFM\)](#page-53-1) . . . . . . . . 54 [5.1.3.2.3.5 Bits Type Precision \(TYPR\)](#page-56-0) . . . . . . . 57 [5.1.3.2.3.6 Type Bool \(BOOL\)](#page-59-0) . . . . . . . . . . . . 60

[5.1.3.2.3.7 Type Signed \(SINT\) and Type Unsigned](#page-59-1)

[5.1.3.2.4 Example of representation of natural data type](#page-68-0)

[5.2 Message types](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.2.1 Data Messages](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.2.2 Control Messages](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.3 Services / Commands](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.3.1 Set Log Level](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [5.3.2 Set Trace Status](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [5.3.3 Get Log Info](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [5.3.4 Get Default Log Level](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [5.3.5 Store Configuration](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [5.3.6 Reset to Factory Default](#page-81-1) . . . . . . . . . . . . . . . . . . . . 82 [5.3.7 SetMessageFiltering](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [5.3.8 Set Default LogLevel](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [5.3.9 Set Default Trace Status](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84 [5.3.10 Get ECU Software Version](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [5.3.11 Get Default Trace Status](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [5.3.12 Get LogChannel Names](#page-85-1) . . . . . . . . . . . . . . . . . . . . . 86 [5.3.13 Get Trace Status](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [5.3.14 Set LogChannel Assignment](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [5.3.15 Set LogChannel Threshold](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [5.3.16 Get LogChannel Threshold](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [5.3.17 Buffer Overflow Notification](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 [5.3.18 Call SWC Injection](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [5.3.19 DLT Commands \(deprecated\)](#page-92-0) . . . . . . . . . . . . . . . . . 93 [5.4 External Client / Tool](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [5.4.1 Extensions for storing in a database/file](#page-94-1) . . . . . . . . . . . . 95 [5.5 Sequences \(lower layer\)](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 96

5 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[5.1.3.2.3.8 Type Float \(FLOA\)](#page-61-0) . . . . . . . . . . . . 62 [5.1.3.2.3.9 Type String \(STRG\)](#page-62-0) . . . . . . . . . . . 63 [5.1.3.2.3.10 Type Array \(ARAY\)](#page-63-0) . . . . . . . . . . . . 64 [5.1.3.2.3.11 Type Struct \(STRU\)](#page-65-0) . . . . . . . . . . . 66 [5.1.3.2.3.12 Type Raw \(RAWD\)](#page-66-0) . . . . . . . . . . . . 67 [5.1.3.2.3.13 Type Trace Info \(TRAI\)](#page-67-0) . . . . . . . . . . 68

[argument](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69

[\(UINT\)](#page-59-1) . . . . . . . . . . . . . . . . . . . 60

[5.5.1 States](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [5.5.2 Control flow / Transitions](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97 [5.5.2.1 Transmission of Dlt Data Message](#page-96-1) . . . . . . . . . . 97 [5.5.2.2 Set LogLevel Filter](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [5.5.2.3 Buffer Overflow](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99

[5.6 Error Handling](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [5.6.1 Error messages](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . . . . 99 [5.6.1.1 Buffer Overflow](#page-98-3) . . . . . . . . . . . . . . . . . . . . . 99 [5.6.1.2 Answering a Command with "ERROR"](#page-99-0) . . . . . . . . 100 [5.6.1.3 Answering a Command with "NOT SUPPORTED"](#page-99-1) . 100 [5.6.2 Error resolution](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [5.6.2.1 Transmission Retry](#page-100-1) . . . . . . . . . . . . . . . . . . . 101

[6 Configuration specification](#page-101-0) 102

[7 Protocol usage and guidelines](#page-103-0) 104

[A Change History](#page-106-0) 107

[R23-11](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [A.1.1 Added Specification Items in R23-11](#page-106-2) . . . . . . . . . . . . . . 107 [A.1.2 Changed Specification Items in R23-11](#page-111-0) . . . . . . . . . . . . 112 [A.1.3 Deleted Specification Items in R23-11](#page-111-1) . . . . . . . . . . . . . 112

[R24-11](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [A.2.1 Added Specification Items in R24-11](#page-111-3) . . . . . . . . . . . . . . 112 [A.2.2 Changed Specification Items in R24-11](#page-112-0) . . . . . . . . . . . . 113 [A.2.3 Deleted Specification Items in R24-11](#page-112-1) . . . . . . . . . . . . . 113

[A.1 Change History of this document according to AUTOSAR Release](#page-106-1)

[A.2 Change History of this document according to AUTOSAR Release](#page-111-2)

6 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[7.1 Proposal for usage of Log Levels](#page-103-1) . . . . . . . . . . . . . . . . . . . . . 104 [7.1.1 Log Level FATAL \(DLT\\_LOG\\_FATAL\)](#page-103-2) . . . . . . . . . . . . . . 104 [7.1.2 Log Level ERROR \(DLT\\_LOG\\_ERROR\)](#page-103-3) . . . . . . . . . . . . 104 [7.1.3 Log level WARNING \(DLT\\_LOG\\_WARNING\)](#page-104-0) . . . . . . . . . 105 [7.1.4 Log level INFO \(DLT\\_LOG\\_INFO\)](#page-104-1) . . . . . . . . . . . . . . . 105 [7.1.5 Log level DEBUG \(DLT\\_LOG\\_DEBUG\)](#page-105-0) . . . . . . . . . . . . 106 [7.1.6 Log level VERBOSE \(DLT\\_LOG\\_VERBOSE\)](#page-105-1) . . . . . . . . . 106

[6.1 Base Header](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [6.1.1 Header Type 2 \(HTYP2\)](#page-101-2) . . . . . . . . . . . . . . . . . . . . . 102 [6.1.2 Message Info \(MSIN\)](#page-101-3) . . . . . . . . . . . . . . . . . . . . . . 102 [6.2 Extension Header](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [6.3 Published Information](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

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

7 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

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

8 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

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

9 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

eration to not influence the regular communication too much.

<span id="page-8-2"></span>**1.3.1 Dependencies to the Application Layer**

sages using the verbose or non-verbose mode.

<span id="page-8-0"></span>**1.2.3 Limitations**

<span id="page-8-1"></span>**1.3 Dependencies**

module.

This chapter describes the use cases which can be realized by an environment of an

Although the Dlt protocol is bus agnostic, it is recommended to use communications

**Figure 2.1: General logging with Dlt**

10 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(1) An application/SW-C is providing a log message to the Dlt module.

busses with higher bandwidth like Ethernet. Nonetheless it is not limited to it.

<span id="page-9-0"></span>**2 Use Cases**

ECU which implements the Dlt Protocol.

<span id="page-9-1"></span>**2.1 Use Case general logging with Dlt**

(2) The log message is either filtered or a Dlt message is created by the Dlt module

**Figure 2.2: Tracing of VFB**

(1) Middleware calls the macro provided by Dlt module which calls the Dlt API gener-

11 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

which implements the Dlt Protocol. (Depending on log level.)

(4) An external client receives and stores the Dlt message.

<span id="page-10-0"></span>**2.2 Use Case tracing of VFB**

ating the trace message.

(3) The Dlt module sends the Dlt message to the communications bus.

(2) The Dlt module which implements the Dlt Protocol sends the trace message to the

**Figure 2.3: Runtime configuration of Dlt**

(1) An external client sets the log and trace level and sends the changes to the Dlt

12 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

module which implements the Dlt protocol.

(3) The Dlt communication module forwards the trace message to the network.

implemented Dlt communication module interface.

(4) An external client receives and stores the trace messages.

<span id="page-11-0"></span>**2.3 Use Case runtime configuration of Dlt**

(2) Via a Dlt control message the change is sent to the Dlt module which implements

To reduce the amount of traffic on the bus, it can be avoided to send meta data about

Instead, an external file holds the information how the payload shall be interpreted. The external Dlt client merges and stores these meta data with the received parameter

13 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(3) The Dlt module adapts its configuration of filter settings accordingly.

(4) The Dlt module informs the application about the new log level.

<span id="page-12-0"></span>**2.4 Use Case non-verbose mode**

variables on the communications bus.

the Dlt protocol.

values.

**Figure 2.4: Logging in non-verbose mode**

14 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(1) An application/SW-C is providing non-verbose logging data to the Dlt module.

(3) The Dlt module sends the Dlt message to the communications bus.

(4) An external client fetches meta information from an external file.

(2) The Dlt module filters and generates the Dlt message.

(5) The merged information is stored by an external client.

<span id="page-14-0"></span>**3 Related documentation**

Basic Reference Model <https://www.iso.org> ISO/IEC 7498-1:1994

<span id="page-14-4"></span>[3] Log And Trace Extract Template

AUTOSAR\_FO\_TPS\_LogAndTraceExtract

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-2"></span>[1] Log and Trace Protocol Specification with protocol version "1" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R20-11

<span id="page-14-5"></span>[4] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

<span id="page-14-3"></span>[2] ISO 7498 – Information processing systems – Open Systems Interconnection –

15 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_00292\]](#page-95-2) [\[PRS\\_Dlt\\_00320\]](#page-25-2) [\[PRS\\_Dlt\\_00324\]](#page-26-1) [\[PRS\\_Dlt\\_00325\]](#page-27-0) [\[PRS\\_Dlt\\_00326\]](#page-29-3) [\[PRS\\_Dlt\\_00404\]](#page-95-3) [\[PRS\\_Dlt\\_00405\]](#page-94-2) [\[PRS\\_Dlt\\_00427\]](#page-95-4) [\[PRS\\_Dlt\\_00614\]](#page-25-3) [\[PRS\\_Dlt\\_00618\]](#page-25-4) [\[PRS\\_Dlt\\_00619\]](#page-27-1) [\[PRS\\_Dlt\\_00620\]](#page-28-0) [\[PRS\\_Dlt\\_00621\]](#page-28-1) [\[PRS\\_Dlt\\_00622\]](#page-29-4) [\[PRS\\_Dlt\\_00641\]](#page-92-1) [\[PRS\\_Dlt\\_01001\]](#page-20-3) [\[PRS\\_Dlt\\_01002\]](#page-21-0) [\[PRS\\_Dlt\\_01003\]](#page-21-1) [\[PRS\\_Dlt\\_01004\]](#page-21-2) [\[PRS\\_Dlt\\_01005\]](#page-22-1) [\[PRS\\_Dlt\\_01006\]](#page-22-2) [\[PRS\\_Dlt\\_01007\]](#page-22-3) [\[PRS\\_Dlt\\_01008\]](#page-22-4) [\[PRS\\_Dlt\\_01009\]](#page-23-0) [\[PRS\\_Dlt\\_01010\]](#page-23-1) [\[PRS\\_Dlt\\_01011\]](#page-23-2) [\[PRS\\_Dlt\\_01015\]](#page-32-0)

[\[PRS\\_Dlt\\_01000\]](#page-20-4) [\[PRS\\_Dlt\\_01001\]](#page-20-3) [\[PRS\\_Dlt\\_01002\]](#page-21-0) [\[PRS\\_Dlt\\_01003\]](#page-21-1) [\[PRS\\_Dlt\\_01004\]](#page-21-2) [\[PRS\\_Dlt\\_01005\]](#page-22-1) [\[PRS\\_Dlt\\_01043\]](#page-40-0) [\[PRS\\_Dlt\\_01044\]](#page-40-1) [\[PRS\\_Dlt\\_01045\]](#page-40-2) [\[PRS\\_Dlt\\_01046\]](#page-41-0) [\[PRS\\_Dlt\\_01048\]](#page-41-1) [\[PRS\\_Dlt\\_01049\]](#page-41-2)

[\[PRS\\_Dlt\\_00613\]](#page-24-4) [\[PRS\\_Dlt\\_01046\]](#page-41-0) [\[PRS\\_Dlt\\_01048\]](#page-41-1)

[\[PRS\\_Dlt\\_01023\]](#page-35-2) [\[PRS\\_Dlt\\_01031\]](#page-38-1) [\[PRS\\_Dlt\\_01032\]](#page-38-2) [\[PRS\\_Dlt\\_01033\]](#page-38-3) [\[PRS\\_Dlt\\_01034\]](#page-39-2) [\[PRS\\_Dlt\\_01035\]](#page-39-3)

[\[PRS\\_Dlt\\_00353\]](#page-43-0) [\[PRS\\_Dlt\\_00378\]](#page-46-3) [\[PRS\\_Dlt\\_00409\]](#page-47-3) [\[PRS\\_Dlt\\_00459\]](#page-47-4) [\[PRS\\_Dlt\\_01037\]](#page-45-1) [\[PRS\\_Dlt\\_01052\]](#page-44-1)

[\[PRS\\_Dlt\\_00410\]](#page-52-1) [\[PRS\\_Dlt\\_00420\]](#page-62-2) [\[PRS\\_Dlt\\_00782\]](#page-49-0) [\[PRS\\_Dlt\\_00783\]](#page-49-1) [\[PRS\\_Dlt\\_00786\]](#page-53-2) [\[PRS\\_Dlt\\_00787\]](#page-54-0) [\[PRS\\_Dlt\\_00790\]](#page-55-0) [\[PRS\\_Dlt\\_00791\]](#page-55-1) [\[PRS\\_Dlt\\_00793\]](#page-55-2) [\[PRS\\_Dlt\\_00794\]](#page-55-3) [\[PRS\\_Dlt\\_00803\]](#page-58-0) [\[PRS\\_Dlt\\_01038\]](#page-52-2)

[\[PRS\\_Dlt\\_01050\]](#page-41-3) [\[PRS\\_Dlt\\_01051\]](#page-42-4)

<span id="page-15-0"></span>**3.2 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-15-13"></span><span id="page-15-1"></span>**[RS\_LT\_00014]** [\[PRS\\_Dlt\\_00378\]](#page-46-3) **[RS\_LT\_00016]** [\[PRS\\_Dlt\\_01000\]](#page-20-4)

<span id="page-15-6"></span>**[RS\_LT\_00024]** [\[PRS\\_Dlt\\_00126\]](#page-29-2)

<span id="page-15-15"></span>**[RS\_LT\_00030]** [\[PRS\\_Dlt\\_00651\]](#page-100-2)

<span id="page-15-3"></span>**[RS\_LT\_00002]** [\[PRS\\_Dlt\\_00120\]](#page-26-0) [\[PRS\\_Dlt\\_00126\]](#page-29-2) [\[PRS\\_Dlt\\_00135\]](#page-47-2)

<span id="page-15-2"></span>**[RS\_LT\_00013]** [\[PRS\\_Dlt\\_00314\]](#page-42-2) [\[PRS\\_Dlt\\_00315\]](#page-42-3) [\[PRS\\_Dlt\\_00409\]](#page-47-3)

<span id="page-15-4"></span>**[RS\_LT\_00017]** [\[PRS\\_Dlt\\_01004\]](#page-21-2) [\[PRS\\_Dlt\\_01012\]](#page-30-1) [\[PRS\\_Dlt\\_01013\]](#page-30-2)

<span id="page-15-5"></span>**[RS\_LT\_00018]** [\[PRS\\_Dlt\\_00105\]](#page-24-1) [\[PRS\\_Dlt\\_00106\]](#page-24-2) [\[PRS\\_Dlt\\_00319\]](#page-24-3)

<span id="page-15-9"></span>**[RS\_LT\_00021]** [\[PRS\\_Dlt\\_01020\]](#page-34-2) [\[PRS\\_Dlt\\_01021\]](#page-35-0) [\[PRS\\_Dlt\\_01022\]](#page-35-1)

<span id="page-15-11"></span><span id="page-15-8"></span>**[RS\_LT\_00022]** [\[PRS\\_Dlt\\_01017\]](#page-34-3) [\[PRS\\_Dlt\\_01018\]](#page-34-4) [\[PRS\\_Dlt\\_01019\]](#page-34-5) **[RS\_LT\_00023]** [\[PRS\\_Dlt\\_00134\]](#page-44-0) [\[PRS\\_Dlt\\_00314\]](#page-42-2) [\[PRS\\_Dlt\\_00315\]](#page-42-3)

<span id="page-15-14"></span>**[RS\_LT\_00025]** [\[PRS\\_Dlt\\_00156\]](#page-62-1) [\[PRS\\_Dlt\\_00157\]](#page-63-1) [\[PRS\\_Dlt\\_00373\]](#page-63-2)

<span id="page-15-12"></span>**[RS\_LT\_00026]** [\[PRS\\_Dlt\\_00134\]](#page-44-0) [\[PRS\\_Dlt\\_00353\]](#page-43-0) [\[PRS\\_Dlt\\_01037\]](#page-45-1)

5

16 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-15-7"></span>**[RS\_LT\_00027]** [\[PRS\\_Dlt\\_00352\]](#page-43-1) [\[PRS\\_Dlt\\_00624\]](#page-30-4)

<span id="page-15-10"></span>**[RS\_LT\_00020]** [\[PRS\\_Dlt\\_00322\]](#page-36-2) [\[PRS\\_Dlt\\_01024\]](#page-36-3)

[\[PRS\\_Dlt\\_01016\]](#page-32-1)

[\[PRS\\_Dlt\\_01014\]](#page-30-3)

[\[PRS\\_Dlt\\_01050\]](#page-41-3)

[\[PRS\\_Dlt\\_01036\]](#page-39-4)

[\[PRS\\_Dlt\\_01039\]](#page-52-3)

[\[PRS\\_Dlt\\_01052\]](#page-44-1)

[\[PRS\\_Dlt\\_00196\]](#page-75-2) [\[PRS\\_Dlt\\_00197\]](#page-77-1) [\[PRS\\_Dlt\\_00198\]](#page-80-1) [\[PRS\\_Dlt\\_00199\]](#page-81-2) [\[PRS\\_Dlt\\_00200\]](#page-81-3) [\[PRS\\_Dlt\\_00217\]](#page-91-1) [\[PRS\\_Dlt\\_00218\]](#page-91-2) [\[PRS\\_Dlt\\_00219\]](#page-91-3) [\[PRS\\_Dlt\\_00220\]](#page-92-2) [\[PRS\\_Dlt\\_00380\]](#page-82-2) [\[PRS\\_Dlt\\_00381\]](#page-83-1) [\[PRS\\_Dlt\\_00383\]](#page-83-2) [\[PRS\\_Dlt\\_00393\]](#page-84-1) [\[PRS\\_Dlt\\_00494\]](#page-85-2) [\[PRS\\_Dlt\\_00502\]](#page-85-3) [\[PRS\\_Dlt\\_00635\]](#page-71-4) [\[PRS\\_Dlt\\_00637\]](#page-87-1) [\[PRS\\_Dlt\\_00638\]](#page-86-1) [\[PRS\\_Dlt\\_00639\]](#page-89-1) [\[PRS\\_Dlt\\_00640\]](#page-90-2) [\[PRS\\_Dlt\\_00642\]](#page-99-2) [\[PRS\\_Dlt\\_00644\]](#page-99-3) [\[PRS\\_Dlt\\_00650\]](#page-99-4) [\[PRS\\_Dlt\\_01040\]](#page-72-1) [\[PRS\\_Dlt\\_01041\]](#page-72-2) [\[PRS\\_Dlt\\_01042\]](#page-73-1) [\[PRS\\_Dlt\\_01057\]](#page-73-2) [\[PRS\\_Dlt\\_01058\]](#page-76-0) [\[PRS\\_Dlt\\_01059\]](#page-78-0) [\[PRS\\_Dlt\\_01060\]](#page-86-2)

[\[PRS\\_Dlt\\_00147\]](#page-63-3) [\[PRS\\_Dlt\\_00148\]](#page-63-4) [\[PRS\\_Dlt\\_00149\]](#page-64-0) [\[PRS\\_Dlt\\_00150\]](#page-64-1) [\[PRS\\_Dlt\\_00152\]](#page-64-2) [\[PRS\\_Dlt\\_00153\]](#page-64-3) [\[PRS\\_Dlt\\_00160\]](#page-66-1) [\[PRS\\_Dlt\\_00161\]](#page-66-2) [\[PRS\\_Dlt\\_00169\]](#page-53-3) [\[PRS\\_Dlt\\_00170\]](#page-67-1) [\[PRS\\_Dlt\\_00172\]](#page-67-2) [\[PRS\\_Dlt\\_00173\]](#page-67-3) [\[PRS\\_Dlt\\_00175\]](#page-65-1) [\[PRS\\_Dlt\\_00176\]](#page-65-2) [\[PRS\\_Dlt\\_00177\]](#page-65-3) [\[PRS\\_Dlt\\_00354\]](#page-52-4) [\[PRS\\_Dlt\\_00355\]](#page-59-3) [\[PRS\\_Dlt\\_00356\]](#page-60-0) [\[PRS\\_Dlt\\_00357\]](#page-60-1) [\[PRS\\_Dlt\\_00358\]](#page-61-1) [\[PRS\\_Dlt\\_00362\]](#page-62-4) [\[PRS\\_Dlt\\_00363\]](#page-62-5) [\[PRS\\_Dlt\\_00364\]](#page-66-3) [\[PRS\\_Dlt\\_00369\]](#page-59-4) [\[PRS\\_Dlt\\_00370\]](#page-61-2) [\[PRS\\_Dlt\\_00371\]](#page-62-6) [\[PRS\\_Dlt\\_00372\]](#page-64-4) [\[PRS\\_Dlt\\_00374\]](#page-67-4) [\[PRS\\_Dlt\\_00375\]](#page-68-1) [\[PRS\\_Dlt\\_00385\]](#page-60-2) [\[PRS\\_Dlt\\_00386\]](#page-60-3) [\[PRS\\_Dlt\\_00387\]](#page-61-3) [\[PRS\\_Dlt\\_00388\]](#page-61-4) [\[PRS\\_Dlt\\_00389\]](#page-53-4) [\[PRS\\_Dlt\\_00390\]](#page-61-5) [\[PRS\\_Dlt\\_00412\]](#page-60-4) [\[PRS\\_Dlt\\_00414\]](#page-66-4) [\[PRS\\_Dlt\\_00422\]](#page-59-5) [\[PRS\\_Dlt\\_00423\]](#page-59-6) [\[PRS\\_Dlt\\_00459\]](#page-47-4) [\[PRS\\_Dlt\\_00625\]](#page-48-0) [\[PRS\\_Dlt\\_00626\]](#page-48-1) [\[PRS\\_Dlt\\_00791\]](#page-55-1) [\[PRS\\_Dlt\\_00794\]](#page-55-3) [\[PRS\\_Dlt\\_00803\]](#page-58-0)

[\[PRS\\_Dlt\\_00785\]](#page-51-1) [\[PRS\\_Dlt\\_00786\]](#page-53-2) [\[PRS\\_Dlt\\_00787\]](#page-54-0) [\[PRS\\_Dlt\\_00788\]](#page-54-1) [\[PRS\\_Dlt\\_00789\]](#page-54-2) [\[PRS\\_Dlt\\_00790\]](#page-55-0) [\[PRS\\_Dlt\\_00791\]](#page-55-1) [\[PRS\\_Dlt\\_00792\]](#page-55-4) [\[PRS\\_Dlt\\_00793\]](#page-55-2) [\[PRS\\_Dlt\\_00794\]](#page-55-3) [\[PRS\\_Dlt\\_00795\]](#page-56-1) [\[PRS\\_Dlt\\_00796\]](#page-56-2) [\[PRS\\_Dlt\\_00797\]](#page-56-3) [\[PRS\\_Dlt\\_00798\]](#page-57-0) [\[PRS\\_Dlt\\_00799\]](#page-57-1) [\[PRS\\_Dlt\\_00800\]](#page-58-1) [\[PRS\\_Dlt\\_00801\]](#page-58-2) [\[PRS\\_Dlt\\_00802\]](#page-58-3) [\[PRS\\_Dlt\\_00803\]](#page-58-0) [\[PRS\\_Dlt\\_01025\]](#page-36-4) [\[PRS\\_Dlt\\_01026\]](#page-37-0) [\[PRS\\_Dlt\\_01027\]](#page-37-1) [\[PRS\\_Dlt\\_01028\]](#page-37-2) [\[PRS\\_Dlt\\_01029\]](#page-37-3)

4

<span id="page-16-3"></span>**[RS\_LT\_00032]** [\[PRS\\_Dlt\\_00187\]](#page-72-0) [\[PRS\\_Dlt\\_00194\]](#page-74-0) [\[PRS\\_Dlt\\_00195\]](#page-75-1)

<span id="page-16-7"></span>**[RS\_LT\_00037]** [\[PRS\\_Dlt\\_00648\]](#page-98-4) [\[PRS\\_Dlt\\_00649\]](#page-99-5) [\[PRS\\_Dlt\\_00769\]](#page-90-3)

<span id="page-16-2"></span>**[RS\_LT\_00044]** [\[PRS\\_Dlt\\_00135\]](#page-47-2) [\[PRS\\_Dlt\\_00139\]](#page-59-2) [\[PRS\\_Dlt\\_00145\]](#page-62-3)

<span id="page-16-1"></span>**[RS\_LT\_00056]** [\[PRS\\_Dlt\\_00782\]](#page-49-0) [\[PRS\\_Dlt\\_00783\]](#page-49-1) [\[PRS\\_Dlt\\_00784\]](#page-50-0)

<span id="page-16-0"></span>**[RS\_LT\_00058]** [\[PRS\\_Dlt\\_01053\]](#page-43-2) [\[PRS\\_Dlt\\_01054\]](#page-35-3) [\[PRS\\_Dlt\\_01055\]](#page-35-4)

**Table 3.1: Requirements Tracing**

17 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_01061\]](#page-88-0)

[\[PRS\\_Dlt\\_01030\]](#page-38-4)

[\[PRS\\_Dlt\\_01056\]](#page-35-5) [\[PRS\\_Dlt\\_01062\]](#page-43-3)

**Requirement Description Satisfied by**

<span id="page-16-4"></span>**[RS\_LT\_00033]** [\[PRS\\_Dlt\\_00197\]](#page-77-1)

<span id="page-16-6"></span><span id="page-16-5"></span>**[RS\_LT\_00039]** [\[PRS\\_Dlt\\_00199\]](#page-81-2) **[RS\_LT\_00040]** [\[PRS\\_Dlt\\_00205\]](#page-82-3)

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

18 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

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

Non-Verbose Mode To reduce the network load on the communication channel, the

in a Verbose Mode message. constant data Is used to describe the data of a measurement value by adding

19 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

text (static)"

format information, length and so on.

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

onto the communication channel, the sent data message contains also predefined, constant data elements like names, units,

Log and Trace data message contains as little of such metadata as possible. One of them is the Message-ID, which uniquely identifies this message and all of its content. All the above mentioned meta-data is handed over to the receiver via a separate extract file: together with the Message-ID, the receiver of a Non-Verbose Mode message can reassemble the complete content, like sent

this information about the context of the value and makes it thus more human readable. It repeats itself with every transmission of the same LT-message / Message-ID and is therefore redundant and predictable; This kind of data is already known, before the ECU is operated. In "Non-Verbose Mode", these parts of a LT-message is outsourced into the LogAndTraceExtract.arxml. AUTOSAR TPS\_ LogAndTraceExtract refers to it as "predefined

8-bit ASCII characters compose the Context ID.

not foreseeable or it can't be described by the LogAndTraceExtract.arxml; AUTOSAR TPS\_ LogAndTraceExtract refers to it as

**Term Description**

variable data It forms the essential content of a LT-message and is usually

20 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

"assembled data"

<span id="page-20-0"></span>**5 Protocol specification**

*Upstream requirements:* [RS\\_LT\\_00016,](#page-15-1) [RS\\_LT\\_00013](#page-15-2)

Note: "Network Byte Order" equals "Big Endian".

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013](#page-15-2)

• Byte 4: MCNT (Message Counter)

• Byte 0 - 3: HTYP2 (Header Type for protocol version "2")

For both, debug data and control information, the same Dlt message format is used.

Base Header Extension Header (optional) **Payload**

It consists of a "Base Header", an optional "Extension Header", and a Payload seg-

**Table 5.1: Dlt message format**

dThe "Base Header" and the "Extension Header" shall always use the network byte

**Figure 5.1: Base Header; (c): conditional**

dThe Base Header shall always consist of the following fields in the following order:

21 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-20-1"></span>**5.1 Message format**

ment.

order.c

<span id="page-20-4"></span>**[PRS\_Dlt\_01000]**

<span id="page-20-2"></span>**5.1.1 Base Header**

<span id="page-20-3"></span>**[PRS\_Dlt\_01001]**

• Byte 5 - 6: LEN (Message Length)

met. The conditions are defined later in this sub-chapter.

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013](#page-15-2)

• MSIN (Message Info) : length=1 byte

• MSID (Message ID) : length=4 bytes

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013](#page-15-2)

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00017](#page-15-4)

• NOAR (Number of arguments) : length=1 byte

• TMSP2 (Timestamp version "2") : length=9 bytes

The following fields of the Base Header are only contained if certain conditions are

dIn addition, the Base Header shall also conditionally consist of the following fields in

Each element shall be added after the last existing element in the Base Header. There

**Note:** Since the above elements are conditional, an absolute byte position can't be given here, as they may shift due to the activation/deactivation of those conditional

dIf the Log and Trace message is a Data Message in Verbose Mode or a Control Message, the MSIN (Message Info) and NOAR (Number of arguments) shall be added

Note: The information, whether the Log and Trace message is a Data Message in Verbose or Non-Verbose Mode or a Control Message, is located in the HTYP2 - field sub-element "CNTI" (Content Info); see the following sub-chapter for more details.

dIf the Log and Trace message is a Data Message (Verbose Mode or Non-Verbose Mode), the TMSP2 (Timestamp) with a nanosecond resolution shall be added to the

22 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

c

<span id="page-21-0"></span>**[PRS\_Dlt\_01002]**

the following order:

shall be no gap in between.c

fields (see above).

<span id="page-21-1"></span>**[PRS\_Dlt\_01003]**

to the Base Header.c

<span id="page-21-2"></span>**[PRS\_Dlt\_01004]**

Base Header.c

<span id="page-22-1"></span>**[PRS\_Dlt\_01005]**

<span id="page-22-0"></span>**5.1.1.1 Header Type**

In this context here,

<span id="page-22-2"></span>**[PRS\_Dlt\_01006]**

<span id="page-22-3"></span>**[PRS\_Dlt\_01007]**

<span id="page-22-4"></span>**[PRS\_Dlt\_01008]**

message.c

about the Log and Trace message.

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• Bit 2: WEID (With ECU ID)

• Bit 4: WSID (With Session ID)

• Bit 9: WTGS (With Tags)

• Bit 5-7: VERS (Version Number)

• Bit 0 - 1: CNTI (Content Information)

• Bit 3: WACID (With App- and Context ID)

• Bit 8: WSFLN (With Source File Name and Line Number)

coded in the following way:

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00013](#page-15-2)

(Message ID) shall be added to the Base Header.c

dIf the Log and Trace message is a Non-Verbose Mode Data Message, the MSID

The "Header Type"-field for protocol version '2' (HTYP2) contains general information

Except for the three bits "Version Number" information, all other flags are used to indi-

dThe Header Type - field (HTYP2) shall be the first element of any Log and Trace

dThe Header Type (HTYP2) shall contain the following information and shall be en-

23 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• **"conditional"** means, the required usage is specified in this document.

cate conditional or optional later content in this Log and Trace message.

• **"optional"** means, the usage is application specific.

dThe size of the Header Type - field (HTYP2) shall be 32 bit.c

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation)

**Header Type (HTYP2)**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• 0x2: Control Message;

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• Bit 2: WEID (With ECU ID)

• 0x3: reserved;

<span id="page-23-1"></span>**[PRS\_Dlt\_01010]**

<span id="page-23-2"></span>**[PRS\_Dlt\_01011]**

"Base Header":

c

integer and shall be encoded in the following way:

• 0x1: Non-Verbose Mode Data Message;

The version number valid for this specification release is "2".c

• 0x0: Verbose Mode Data Message;

<span id="page-23-0"></span>**[PRS\_Dlt\_01009]**

c

• Bit 12 - 31: reserved (reserved by AUTOSAR for future usage)

Byte Bit 7 6 5 4 3 2 1 0

 reserved reserved reserved reserved **WSGM WPVL WTGS WSFLN** reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved reserved **Table 5.2: Encoding of Header Type**

dThe two "CNTI"-bits (Content Info; bits 0 - 1 in HTYP2) shall be a 2-bit unsigned

dThe "VERS"-bits (Version Number; bits 5 - 7 in HTYP2) shall be a 3-bit unsigned integer and shall contain the Log and Trace protocol version as defined by AUTOSAR.

Note: The "VERS"-bits are located at the same position like in version "1" of the proto-

dIf one of the following bits are set, the "Extension Header" shall be added after the

24 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

col. Therefore the receivers can always distinguish the protocol versions.

0 **VERS WSID WACID WEID CNTI**

• Bit 3: WACID (With App- and Context ID)

• Bit 8: WSFLN (With Source File Name and Line Number)

Note: The details about the "Extension Header" and the correlation with the above

Also the bits 12 - 31 (currently "reserved by AUTOSAR for future usage") are intended

The Message Counter (MCNT) counts Dlt messages transmitted to a selected Log Channel. Each Log Channel needs to maintain its own Message Counter. On the receiver side, the Message Counter value can be evaluated to identify lost messages

dAfter initialization of the Dlt module, the Message Counter (MCNT) shall be set to '0'.c

dThe Message Counter shall be incremented by one for each Dlt message that is

dIf the Message Counter reaches 255, the counter shall wrap around and start with the

25 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• Bit 4: WSID (With Session ID)

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation))

mentioned bits are specified in a later sub-chapter.

to require the "Extension Header" in the future.

• Bit 9: WTGS (With Tags)

<span id="page-24-0"></span>**5.1.1.2 Message Counter**

*Upstream requirements:* [RS\\_LT\\_00018](#page-15-5)

*Upstream requirements:* [RS\\_LT\\_00018](#page-15-5)

*Upstream requirements:* [RS\\_LT\\_00018](#page-15-5)

transmitted to assigned LogChannel.c

*Upstream requirements:* [RS\\_LT\\_00018](#page-15-5)

dThe Message Counter is an unsigned 8-bit (0-255) integer.c

value '0' at the next Log and Trace message to be transmitted.c

to a certain level.

<span id="page-24-3"></span>**[PRS\_Dlt\_00319]**

<span id="page-24-4"></span>**[PRS\_Dlt\_00613]**

<span id="page-24-1"></span>**[PRS\_Dlt\_00105]**

<span id="page-24-2"></span>**[PRS\_Dlt\_00106]**

c

<span id="page-25-0"></span>**5.1.1.3 Message Length**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

<span id="page-25-1"></span>**5.1.1.4 Conditional "Message Info"**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• Bit 0: reserved (reserved)

• Bit 1-3: MSTP (Message Type)

• Bit 4-7: MTIN (Message Type Info)

<span id="page-25-4"></span>**[PRS\_Dlt\_00618]**

order:

c

Header shall be a 16-bit unsigned integer.c

dThe Message Length (LEN) field for the complete Log and Trace message in the Base

dThe Message Length (LEN) field in the Base Header shall be set to the overall length

This Message Length (LEN) contains the length of a single simple LogAndTraceMessage and is independent from any segmentation functionality, as specified later on (compare chapter [5.1.2.7"](#page-39-1)Optional Message Segmentation"). Therefore, the upper limit of a single simple LogAndTraceMessage is either limited by the underlying communication protocol / -medium or by the max.value of the LEN field (16bit): 65535.

Like specified above (refer [\[PRS\\_Dlt\\_01003\]](#page-21-1)), the MSIN (Message Info) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose

dThe Message Info field (MSIN) shall contain the following information in the following

26 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Mode or a Control Message, otherwise the MSIN is not part of the Base Header.

in bytes of the complete Log and Trace message, which is the sum of:

• the length in bytes of the optional Extension Header and

• the length in bytes of the Base Header itself,

• the length in bytes of the optional Payload.

<span id="page-25-2"></span>**[PRS\_Dlt\_00320]**

<span id="page-25-3"></span>**[PRS\_Dlt\_00614]**

c

Message Info (MSIN)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• 0x4 - 0x7: Reserved

• 0x0: DLT\_TYPE\_LOG (Dlt Log Message)

dThe Message Type (MSTP) shall be a 3-bit unsigned integer.c

dThe Message Type (MSTP) shall have one of the following values:

• 0x1: DLT\_TYPE\_APP\_TRACE (Dlt Trace Message)

• 0x3: DLT\_TYPE\_CONTROL (Dlt Control Message)

• 0x2: DLT\_TYPE\_NW\_TRACE (Dlt Network Message)

Byte 0

<span id="page-26-1"></span>**[PRS\_Dlt\_00324]**

<span id="page-26-0"></span>**[PRS\_Dlt\_00120]**

c

Name MTIN MSTP reserved Bit offset 7 6 5 4 3 2 1 0

**Table 5.3: Encoding of the Message Info field**

27 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Figure 5.2: Dependency between the MSTP field and the MTIN field**

dIf the MSTP field is set to 0x0 (i.e. Dlt Log Message), the Message Type Info field

28 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

dThe Message Type Info field (MTIN) shall be a 4-bit unsigned integer.c

(MTIN) shall have one of the following values with the following meaning:

• 0x3: DLT\_LOG\_WARN (Correct behavior cannot be ensured)

<span id="page-27-0"></span>**[PRS\_Dlt\_00325]**

<span id="page-27-1"></span>**[PRS\_Dlt\_00619]**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• 0x1: DLT\_LOG\_FATAL (Fatal system error)

• 0x2: DLT\_LOG\_DLT\_ERROR (Application error)

• 0x4: DLT\_LOG\_INFO (Message of LogLevel type "Information")

• 0x6: DLT\_LOG\_VERBOSE (Message of LogLevel type "Verbose")

(MTIN) shall have one of the following values with the following meaning:

• 0x1: DLT\_TRACE\_VARIABLE (Value of variable)

• 0x2: DLT\_TRACE\_FUNCTION\_IN (Call of a function)

• 0x4: DLT\_TRACE\_STATE (State of a State Machine)

• 0x5: DLT\_TRACE\_VFB (RTE events)

• 0x3: DLT\_TRACE\_FUNCTION\_OUT (Return of a function)

dIf the MSTP field is set to 0x1 (i.e. Dlt Trace Message), the Message Type Info field

dIf the MSTP field is set to 0x2 (i.e. Dlt Network Message), the Message Type Info field

(MTIN) shall have one of the following values with the following meaning:

• 0x3: DLT\_NW\_TRACE\_FLEXRAY (FlexRay Communications bus)

• 0x5: DLT\_NW\_TRACE\_ETHERNET (Ethernet Communications bus)

29 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 0x6: DLT\_NW\_TRACE\_SOMEIP (Inter-SOME/IP Communication)

• 0x1: DLT\_NW\_TRACE\_IPC (Inter-Process-Communication)

• 0x2: DLT\_NW\_TRACE\_CAN (CAN Communications bus)

• 0x4: DLT\_NW\_TRACE\_MOST (Most Communications bus)

• 0x7-0xF: User Defined (User defined settings)

• 0x5: DLT\_LOG\_DEBUG (Message of LogLevel type "Debug")

• 0x7 - 0xF: Reserved

• 0x6 - 0xF: Reserved

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

<span id="page-28-1"></span>**[PRS\_Dlt\_00621]**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

<span id="page-28-0"></span>**[PRS\_Dlt\_00620]**

c

c

c

<span id="page-29-4"></span>**[PRS\_Dlt\_00622]**

c

Header.

<span id="page-29-3"></span>**[PRS\_Dlt\_00326]**

<span id="page-29-2"></span>**[PRS\_Dlt\_00126]**

has been generated.

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00024](#page-15-6)

ments or control commands within the payload.c

<span id="page-29-1"></span>**5.1.1.6 Conditional "ns-Timestamp"**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

<span id="page-29-0"></span>**5.1.1.5 Conditional "Number of Arguments"**

• 0x3-0xF: Reserved

dIf the MSTP field is set to 0x3 (i.e. Dlt Control Message), the Message Type Info field

Like specified above (refer [\[PRS\\_Dlt\\_01003\]](#page-21-1)), the NOAR (Number of Arguments) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose Mode or a Control Message. Otherwise the NOAR is not part or the Base

Number of Arguments represents the number of consecutive parameters or the number

dThe Number of Arguments field (NOAR) shall contain the number of provided argu-

Like specified above (refer [\[PRS\\_Dlt\\_01004\]](#page-21-2)), the TMSP2 (ns-Timestamp) is added to the Base Header in case the Log and Trace message is a Data (Verbose Mode or

The conditional Timestamp is used to add timing information on when a Dlt message

30 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Non-Verbose Mode), otherwise the TMSP2 is not part of the Base Header.

of consecutive control commands in the payload segment of one Dlt message.

dThe Number of Arguments field (NOAR) shall be an 8-bit unsigned integer.c

(MTIN) shall have one of the following values with the following meaning:

• 0x2: DLT\_CONTROL\_RESPONSE (Respond Control Message)

• 0x1: DLT\_CONTROL\_REQUEST (Request Control Message)

<span id="page-30-1"></span>**[PRS\_Dlt\_01012] Format of ns-Timestamp**

dThe length for the ns-timestamp shall be 9 byte:

• The lower 4 byte / uint32 shall be the nanoseconds part of the timestamp.

The time shall start from 1970-01-01, 00:00:00,00000, i.e. this timestamp shall be

<span id="page-30-2"></span>**[PRS\_Dlt\_01013] Format of ns-Timestamp for ECUs without a synchronized time**

dIf a specific ECU can't provide an absolute time starting from 1970-01-01, 00:00:00,00000 time, the bit 31 in the nanoseconds field shall be set and the time

dThe ns-Timestamp value shall hold the time at the moment an LT User calls the LT

Like specified above (refer [\[PRS\\_Dlt\\_01005\]](#page-22-1)), the MSID (Message ID) is added to the Base Header in case the Log and Trace message is a Data Message in Non-Verbose

31 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• The upper 5 byte / 40 bits shall be the second's part of the timestamp.

derived from an absolute / global time that has a Synchronized Time Base.c

Invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF];

*Upstream requirements:* [RS\\_LT\\_00017](#page-15-4)

0 to 1.099.511.627.776s ~ 34.841 years

Bit 30 and 31 are reserved in this case.

*Upstream requirements:* [RS\\_LT\\_00017](#page-15-4)

shall start from the ECU startup.c

*Upstream requirements:* [RS\\_LT\\_00017](#page-15-4)

module and hands over its LT content.c

<span id="page-30-0"></span>**5.1.1.7 Conditional "Message ID"**

*Upstream requirements:* [RS\\_LT\\_00027](#page-15-7)

<span id="page-30-4"></span>**[PRS\_Dlt\_00624]**

<span id="page-30-3"></span>**[PRS\_Dlt\_01014] Substance of the ns-Timestamp**

Mode, otherwise the MSID is not part of the Base Header.

dThe Message ID shall be a 32-bit unsigned integer.c

0 to 999999999ns [0x3B9A C9FF];

Note:

**base**

Note: More details can be found in sub-chapter [5.1.3.1"](#page-42-1)Payload in Non-Verbose

The Extension Header contains additional data that facilitates the interpretation of the pure LT content. Thus, further properties of the LT content, such as the exact origin,

In case one of the following bits of the "HTYP2"-field in the Base Header are set to '1', additional information is transmitted which are defined in the Extension Header format:

• All of its fields are optional and therefore the complete Extension Header is op-

• Whether a specific field needs to be added to the Extension Header is indicated by the above mentioned bits ("flags") from the "HTYP2"-field in the Base Header.

• The order of the fields in the Extension Header is defined by the order of the

• A field consist of a length specifier and the value itself (there are a few exceptions

Len FLD1 = 2 Value FLD1 Len FLD2 = 6 Value FLD2 Len FLD<n> =

**Table 5.4: Schema for the Extension Header**

The length information for a specific field can also be '0'. In this case, no field value is

32 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

4

Value FLD<n>

corresponding flags in the "HTYP2"-field from the Base Header.

Name Field 1(opt.) Field 2 (optional) Field <n> (opt.) Short FLD1 FLD2 FLD<n>

Length 1 2 1 6 1 4

Mode".

<span id="page-31-0"></span>**5.1.2 Extension Header**

• Bit 2: WEID (With ECU ID)

• Bit 4: WSID (With Session ID)

• Bit 10: WPVL (With Privacy Level)

• Bit 11: WSGM (With Segmentation)

Extension Header schema

provided and the field ends after the length byte.

The basic design principles for the Extension Header are:

• Bit 9: WTGS (With Tags)

• Bit 3: WACID (With App- and Context ID)

• Bit 8: WSFLN (With Source File Name and Line Number)

are transmitted here.

tional.

to this).

Description for sub-elements

In order to allow for future expansions of the Extension Header without breaking backward compatibility, all further fields in the future must start with a 1 byte length information. In this way, an implementation according to the current specification can always move from field to field (and thus finally also to the end of the header), even if it can't

Future field elements in the Extension Header are enabled by using the reserved flags in the "HTYP2"-field from the Base Header: currently bits 11 - 31 (marked as "reserved

As a consequence for all new fields in the future / for all currently "reserved" flags: the number of flags in "HTYP2" which are set to "1" have to be equal with the number of

dIf the Extension Header gets used, it shall be directly attached after the Base Header

dThe fields are to be optionally added to the Extension Header depending on and in the sequence of the corresponding flags in the "HTYP2"-field from the Base Header.c

33 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

interpret all of the field values.

by AUTOSAR for future usage").

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

fields.c

length information added to the Extension Header.

<span id="page-32-0"></span>**[PRS\_Dlt\_01015] Locate Extension Header after Base Header**

<span id="page-32-1"></span>**[PRS\_Dlt\_01016] Sequence of the fields in the Extension Header**

The Extension Header with all of its currently defined optional fields looks as follow:

8bit length for ECU-ID; (number of bytes)

ASCII characters for ECU-ID;

8bit length for Application-ID; (number of bytes)

ASCII characters for Application-1D;

bit length for Context-1D; (number of bytes)

ASCII characters for Context-ID;

SessionID 32-bit unsigned integer

bit length for the source file name; (number of UTE-8 code units)

UTF-8 code units for the file name;

LineNumber 32-bit unsigned integer

uint& Number of Tags; 8bit length for the name ofTag\_1; (numberof bytes)

UTF-8 code units for the name of Tag\_1;

8bit length for the name ofTag\_2; (number of bytes)

UTF-8 code units for the name of Tag\_2;

Sbit length for the name of Tag\_<n>; (number ofbytes)

UTE-8 code units for the name of Tag\_<n>;

8bit length for Segmentation-Info; (number of bytes)

Extension

Header

ECU

APID

cmp

SEID

FINA

LNR

TAGS

SGMT

dyn

dyni dynl +1 dynl+2 dyni +.

dyna dyna, dyn2#2, dyna.

dyna dyna, dyn3e2, dyna+3

dyna dyna +1 dyna +2 dyna.

dyns dyn5 #1 dyn5 +2 dyn +3

dyn6 dyno +1 dyn6 +2 dyn6 +3 dyn6+ dyn7 dyn7+1 dyn7+2 dyn7+ dyns dyn +1 dyn +2 dyna +.

dynio dyni0 +4 dynt0 +2 dyni0 +3 dynio+4 dyni0+5 dyni0+6 dyni0+7 dyni0 +8 dyn0+9 NOTS

Tag\_2

Tag\_<n>

Frame Type Details (<n bits)

PRIV dyns Value of PrivacyLevel (8-bit unsigned integer)

**Figure 5.3: Extension Header**

34 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

FirstFrame

AUTOSAR FO R24-11

"Reason;

The optional ECU ID is used to identify which ECU has sent a Log and Trace message. Therefore, it is highly recommended that the ECU ID is unique within the vehicle.

dIf the bit 2 (WEID, "With ECU ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length byte and the string value for the ECU ID, added to

dThe length byte shall be the first byte in the ECU ID field and shall count the number

dThe coding of the ECU ID shall contain only ASCII characters without a special termi-

The Application ID is an abbreviation of the application which generates the Dlt mes-

The Context ID is a user defined ID to (logically) group Dlt messages generated by an

dIf the bit 3 (WACID, "With App- and Context ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length bytes and the string values for

35 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Note: The string end is only given by the Length information for the ECU-ID.

<span id="page-34-2"></span>**[PRS\_Dlt\_01020] Possibility to send the Application ID and Context ID**

the Application ID and the Context ID, added to the Extension Header.c

<span id="page-34-0"></span>**5.1.2.1 Optional ECU-ID**

the Extension Header.c

sage.

application.

<span id="page-34-3"></span>**[PRS\_Dlt\_01017] Possibility to send the ECU ID**

nating item like the NUL-character (\0) at the end.c

<span id="page-34-1"></span>**5.1.2.2 Optional Application ID and Context ID**

*Upstream requirements:* [RS\\_LT\\_00022](#page-15-8)

<span id="page-34-4"></span>**[PRS\_Dlt\_01018] Length information** *Upstream requirements:* [RS\\_LT\\_00022](#page-15-8)

of characters used for the ECU ID.c

<span id="page-34-5"></span>**[PRS\_Dlt\_01019] ECU ID format** *Upstream requirements:* [RS\\_LT\\_00022](#page-15-8)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

<span id="page-35-0"></span>**[PRS\_Dlt\_01021] Sequence of Application ID and Context ID**

<span id="page-35-2"></span>**[PRS\_Dlt\_01023] Application ID and Context ID format**

without a special terminating item like the NUL-character (\0).c

per PRS\_Dlt\_01056, followed by a vendor-defined remainder.c

dIf the Application ID and the Context ID are added to the Extension Header, the Ap-

dFor each of the two fields (Application ID and Context ID) the length byte shall be the first byte in that ID field and shall count the number of characters used for that ID.c

dThe coding of the Application ID and Context ID shall contain only ASCII characters

Note: The string ends for Application ID and Context ID are only given by the length

d"#" (U+0023) as prefix of Context IDs shall be reserved for Log and Trace messages

dContext IDs for Log and Trace messages defined by stack vendors shall have a "+" (U+002B) prefix, followed by the vendor's numerical identifier converted to a string as

d16-bit vendor-IDs are converted to a 2-char ASCII string using Base62 encoding using the string "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghi-

Note: The highest Vendor ID that can be encoded with Base62 in two characters without data loss is 3843 (0x0f03). This ID will be encoded as the string "zz". Example: Using the Vendor ID 0x07bb, the context ID starts with the string "+Vv" with "Vv" being

36 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

plication ID field shall be the first and the Context ID field shall be the second.c

<span id="page-35-1"></span>**[PRS\_Dlt\_01022] Length information of Application ID and Context ID**

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

specification which precedes each.

<span id="page-35-3"></span>**[PRS\_Dlt\_01054] Context ID Prefix** *Upstream requirements:* [RS\\_LT\\_00058](#page-16-0)

*Upstream requirements:* [RS\\_LT\\_00058](#page-16-0)

*Upstream requirements:* [RS\\_LT\\_00058](#page-16-0)

jklmnopqrstuvwxyz" as digit sequence.c

the Base62-encoded string for 0x07bb.

standardized by AUTOSAR.c

<span id="page-35-4"></span>**[PRS\_Dlt\_01055]**

<span id="page-35-5"></span>**[PRS\_Dlt\_01056]**

The optional Session ID is used to identify the source of a log or trace message within

dIf the bit 4 (WSID, "With Session ID") in the "HTYP2"-field of the Base Header is set,

Note: Since the Session ID is defined to be of 32-bit length, this Session ID field in the

To identify the source of log or trace content some information to find the location in

In a more general way, the source file name is also called "source file identifier": A "source file identifier" constitutes a means to identify the source code file in which a log message originates. That would typically be a filename or filename stem, but could also be a full (or relative) path, or even an entirely different kind, e.g. a hash sum in

<span id="page-36-4"></span>**[PRS\_Dlt\_01025] Possibility to send the source file identifier and the source line**

dIf the bit 8 (WSFLN: "With Source File Name and Line Number ") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length byte for the source file identifier string and the string value itself and additionally the source line number

37 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

where the LT message originates from, added to the Extension Header.c

the LT-message shall contain the Session ID, added to the Extension Header.c

Extension Header does NOT have an extra length byte in it.

dThe Session ID field shall be a 32-bit unsigned integer.c

<span id="page-36-1"></span>**5.1.2.4 Optional Source File Name and Source Line Number**

the source code shall be added to a Log and Trace message.

• the line number in the source file (unsigned integer)

• the name of the source file (string) and

case filenames are considered to be sensitive data.

can be added to the Extension Header.

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

<span id="page-36-0"></span>**5.1.2.3 Optional Session ID**

*Upstream requirements:* [RS\\_LT\\_00020](#page-15-10)

*Upstream requirements:* [RS\\_LT\\_00020](#page-15-10)

an ECU.

<span id="page-36-3"></span>**[PRS\_Dlt\_01024]**

<span id="page-36-2"></span>**[PRS\_Dlt\_00322]**

Therefore:

**number**

<span id="page-37-0"></span>**[PRS\_Dlt\_01026] Content in the Extension Header for the source file identifier**

dIf the source file identifier and the source line number are transmitted in the Extension

Note: since the source line number is defined to have 32 bit, no additional length byte

dThe field for the length shall count the number of bytes which the source file identifier

dThe coding of the source file identifier shall be with UTF-8 code units without BOM

dThe source file identifier shall contain the indication from where the log or trace con-

Note: This indication can be made up by the filename stem (filename without an extension) and maybe additionally the filename extension and/or the path (full or partial)

Alternatively, in case the origin of the log and trace content is considered to be sensitive data, the source file identifier can also be something else, like a hash sum or any other

38 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

consumes. This number also equals the amount of UTF-8 code units.c

**and the source line number**

• the source line number

for the source line number is contained.

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

and without termination characters.c

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

tent originates.c

to the file can be included.

encoded identification.

c

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

Header, the following sequence shall be used:

• the length byte for the source file identifier string;

<span id="page-37-1"></span>**[PRS\_Dlt\_01027] Definition of the length information**

<span id="page-37-3"></span>**[PRS\_Dlt\_01029] Substance of the source file identifier**

Note: Up to 255 bytes respectively UTF-8 code units can be used.

<span id="page-37-2"></span>**[PRS\_Dlt\_01028] Source file identifier format**

• the string value itself for the source file identifier string;

<span id="page-38-4"></span>**[PRS\_Dlt\_01030] Source Line Number format**

dThe length for the source line number shall be four bytes interpreted as a 32-bit un-

Note: The Source Line Number starts counting with '1', i.e. the value '0' is not used. Since the length for the line number is statically defined as a 32-bit unsigned integer,

For avoiding bus traffic, especially when logging with Verbose Mode and for tracing, tags could help the application or functional cluster to classify the messages more

dIf the bit 9 (WTGS: "With Tags") in the "HTYP2"-field of the Base Header is set, the

dThe field "NOTG" (Number of Tags) shall be an 8 bit unsigned integer value and shall count the tags to follow in the Extension Header. Therefore at maximum 255 tags can

dThe field for the length shall count the number of bytes which the tag name con-

39 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

no separate length byte shall be added to the Extension Header.

<span id="page-38-1"></span>**[PRS\_Dlt\_01031] Possibility to send tags for filtering purposes**

LT-message shall contain the following elements in the given sequence:

<span id="page-38-3"></span>**[PRS\_Dlt\_01033] Definition of the length information for each tag**

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

• for each attached tag:

added to the Extension Header.c

be added to a LT-message.c

sumes.c

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

• the number of attached tags (NOTG);

**–** a length byte for the tag name string

**–** the string value for the tag name

<span id="page-38-2"></span>**[PRS\_Dlt\_01032] Definition of the Number of tags**

signed integer.c

<span id="page-38-0"></span>**5.1.2.5 Optional Tags**

finely by topic.

<span id="page-39-2"></span>**[PRS\_Dlt\_01034] Tag name format** *Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

ing item like the NUL-character (\0).c

<span id="page-39-0"></span>**5.1.2.6 Optional Privacy Level**

**Trace message**

Privacy Level.

intended and allowed processing of them.

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

*Upstream requirements:* [RS\\_LT\\_00021](#page-15-9)

message, added to the Extension Header.c

the message, to meet this privacy request.

<span id="page-39-1"></span>**5.1.2.7 Optional Message Segmentation Information**

<span id="page-39-4"></span>**[PRS\_Dlt\_01036] Format of the Privacy Level**

dThe coding of the tag name shall be with ASCII characters without a special terminat-

The Privacy Level helps to identify the Log and Trace content towards the degree of privacy to it. Logging clients, no matter if in the ECU or outside of the ECU, have the possibility to consider the privacy level at the Log and Trace message to ensure

<span id="page-39-3"></span>**[PRS\_Dlt\_01035] Possibility to add a privacy level for the containing Log and**

dIf the bit 10 (WPVL: "With Privacy Level") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the value for the privacy level of the current LT-

**Note:** Since the length of the Privacy Level is defined to be one byte, no extra length

**Note:** There is no global definition for the meaning of each single value number of the

**Note:** It is up to the external viewer tool or any other instance that interpret or forward

Message Segmentation can be used to transfer a larger amount of payload data that otherwise would have not fit into a single simple LT message. Remember: the total length of a normal, single simple LT message is either limited by the underlying communication protocol / -medium or by the max.value of its "LEN" field in the BaseHeader (16-bit unsigned integer): 65535. In both cases, the available remaining size for the

40 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

payload is smaller, because the message headers need to be included as well.

dThe length for the Privacy Level shall be one byte unsigned integer.c

information is added in the Privacy Level field of the Extension Header.

Note: The string end is only given by the Length information for the tag name.

<span id="page-40-0"></span>**[PRS\_Dlt\_01043] Criteria to use Message Segmentation**

<span id="page-40-1"></span>**[PRS\_Dlt\_01044] Indication of Message Segmentation**

Segmentation-Information, added to the Extension Headerc

dBased on the knowledge of the lower layer frame length limit or the limit of the "LEN" field in the BaseHeader, the L&T module shall decide whether segmentation needs to

**Note:** Segmentation should not be used for smaller amounts of payload data, that also

dIf Message Segmentation is used, the bit 11 (WSGM, "With Segmentation") in the "HTYP2"-field of the Base Header shall be set and the LT-message shall contain the

<span id="page-40-2"></span>**[PRS\_Dlt\_01045] Content of the Segmentation-Information in the Extension**

The Segmentation-Information shall contain the following elements in the given se-

• the length byte for this Segmentation-Information (i.e. the Frame Type and the

*Upstream requirements:* [RS\\_LT\\_00013](#page-15-2)

fit into a single simple LT message.

*Upstream requirements:* [RS\\_LT\\_00013](#page-15-2)

*Upstream requirements:* [RS\\_LT\\_00013](#page-15-2)

Segmentation Details) in bytes;

**–** 0 := "FirstFrame";

**–** 2 := "LastFrame";

**–** 3 := "AbortFrame";

**–** "ConsecutiveFrame":

**–** "FirstFrame":

**–** "LastFrame":

• 8-bit FrameType, which can either be

**–** 1 := "ConsecutiveFrame";

• x-bit Segmentation details, depending on FrameType:

∗ 64-bit unsigned integer "TotalLength";

∗ 0-bit: n/a; no segmentation details;

∗ 32-bit unsigned integer "SequenceCounter;";

41 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

be used or not.c

**Header**

quence:

d

**–** "AbortFrame":

c

c

Frame".c

**sage**

∗ 0-no error/no reason

∗ 1-communication time out

∗ 3-sequence/protocol error

∗ 2-insufficient resources

*Upstream requirements:* [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00018](#page-15-5)

ular LT message. The "LastFrame" can be shorter.

*Upstream requirements:* [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00018](#page-15-5)

<span id="page-41-2"></span>**[PRS\_Dlt\_01049] Content of the "TotalLength" information**

<span id="page-41-3"></span>**[PRS\_Dlt\_01050] Usage of the segmentation "SequenceCounter"**

<span id="page-41-1"></span>**[PRS\_Dlt\_01048] Aborting the sequence**

*Upstream requirements:* [RS\\_LT\\_00013](#page-15-2)

needs to be transmitted in a segmented way.c

*Upstream requirements:* [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00018](#page-15-5)

dThe segmentation sequence shall be:

• 1 "FirstFrame";

• 1 "LastFrame";

segmented data.

∗ 8-bit unsigned integer "AbortReason";

<span id="page-41-0"></span>**[PRS\_Dlt\_01046] FrameType sequence for transmission of a Segmented Mes-**

• 0 ... 4.294.967.295 "ConsecutiveFrames": depending on the TotalLength of the

**Note:** "FirstFrame" and "ConsecutiveFrame" use the maximum available size a of reg-

dAfter the "FirstFrame" but before the "LastFrame", there can be an "AbortFrame" to stop the sequence in case a problem occurred. The already transmitted parts shall be discarded. After an "AbortFrame" was sent, the next allowed FrameType is a "First-

dThe "TotalLength" information shall contain the overall payload data size in bytes that

dThe segmentation SequenceCounter shall only be used in the "Consecutive-Frame(s)", in case there are any. After each FirstFrame, the SequenceCounter shall

42 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

start with '0' and can get at maximum '4.294.967.295' in the last "ConsecutiveFrame" before the "LastFrame". There shall be no wrap-around ('4.294.967.295' -> '0', '1' ...

dIn case FrameType equals {FirstFrame or ConsecutiveFrame or LastFrame}, the Payload-segment of the LT-messages shall be sequentially filled with data blocks as slices from the overall user-data. The sequence of the data slices must be in line with

(with: FirstFrame: FF; ConsecutiveFrame: CF; LastFrame: LF; SequenceCounter:

FF [DataSlice\_0], CF\_0[SqCntr = 0; DataSlice1], CF\_1 [, SqCntr = 1; DataSlice2],

The Payload follows the Base Header or the Extension Header if used. The Payload contains the parameters that are logged or traced, or it contains control information.

dIf the Extension Header is used, the payload shall adjoin the Extension Header.c

dIf the Extension Header is not used, the payload shall adjoin the Base Header.c

Note: Compare chapter [5.1.2](#page-31-0) Extension Header , to see whether the Extension Header

To be able to transmit parameter values only - without the need of any meta information about them -, without additional properties like parameter names or types -, the Non-

To allow the correct disassembly of the contained parameter values within a received

43 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Dlt message, a dedicated Message ID is added to the Base Header.

CF\_<n> [SqCntr = <n>; DataSlice<n+1>], LF [DataSlice<n+2>].c

<span id="page-42-4"></span>**[PRS\_Dlt\_01051] Transfer of Payload data blocks**

*Upstream requirements:* [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00023](#page-15-11)

*Upstream requirements:* [RS\\_LT\\_00013,](#page-15-2) [RS\\_LT\\_00023](#page-15-11)

<span id="page-42-1"></span>**5.1.3.1 Payload in Non-Verbose Mode**

Verbose Mode can be used.

*Upstream requirements:* [RS\\_LT\\_00013](#page-15-2)

the transmitted LT-messages:

<span id="page-42-0"></span>**5.1.3 Body/Payload format**

<span id="page-42-2"></span>**[PRS\_Dlt\_00314]**

<span id="page-42-3"></span>**[PRS\_Dlt\_00315]**

is used or not.

).c

SqCntr)

A separate, external file contains the description of the payload layout according to the

**Figure 5.4: Non-Verbose Mode message**

dThe Message ID shall be assigned unique for a single combination of constant data.c

dMessage IDs where bit #31 is set to '1' and bit #30 set to '0' shall be reserved for

Message IDs where bit #31 is set to '1' and bit #30 set to '1' shall be reserved for modelled Log and Trace messages specified by the Framework Provider / Stack Vendor.

Message ID bits #27..#12 shall then hold the vendor's numerical identifier and bits

Note: Assuming the VendorID is 0x0123, a vendor-defined Message ID could be:

Note: All content of a usual Verbose Mode message (see later chapter), which gets now outsourced to the external file according to TPS\_ LogAndTraceExtraxt (.arxml) to

dWith the combination of a Message ID and an external description, following constant

44 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

data shall be recoverable that is otherwise provided in the payload section:

#11..#0 can be used by each vendor for their specific log message identifiers.c

corresponding Message ID.

*Upstream requirements:* [RS\\_LT\\_00027](#page-15-7)

*Upstream requirements:* [RS\\_LT\\_00058](#page-16-0)

*Upstream requirements:* [RS\\_LT\\_00058](#page-16-0)

<span id="page-43-3"></span>**[PRS\_Dlt\_01062] AUTOSAR Message ID range**

<span id="page-43-2"></span>**[PRS\_Dlt\_01053] Vendor-defined Message ID range**

modelled Log and Trace messages standardized by AUTOSAR.c

become a Non-Verbose Mode message, is called constant data.

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026](#page-15-12)

<span id="page-43-1"></span>**[PRS\_Dlt\_00352]**

d

0xC012 3A98.

<span id="page-43-0"></span>**[PRS\_Dlt\_00353]**

• Type Info

• Type Length

• Data Type

Note: If verbose mode is used instead (see chapter [7.1.6](#page-105-1) Log level VERBOSE) then

dWith the combination of a Message ID and an external description, the following constant data shall be recoverable that is otherwise provided in the message headers:

In cases the Message ID is not uniquely related to Context ID and Application ID in the Log and Trace Extract, those fields have to be transmitted with Non-Verbose Messages.

Even if these constant data are already specified in that external file (see next chapters for more details) and are therefore not needed as an essential part of the message, it should be allowed in rare cases to send differing constant data values in Non-Verbose

dIn cases where the Message ID is not uniquely related to Context ID and Application ID in the Log and Trace Extract, the fields Context ID and Application ID have to be transmitted separately with Non-Verbose Messages in the Extension Header. This is

In case the uniqueness of the MessageID is still given, the Context ID and Application ID shall be recoverable from the external description and a separate transmission is

45 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

these parameters are contained directly within the Dlt message payload.

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026](#page-15-12)

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026](#page-15-12)

specifically the case with Standardized logging and tracing.

• TypeFormat

• TypePrecision

• Variable Info

• Fixed Point

<span id="page-44-0"></span>**[PRS\_Dlt\_00134]**

Mode messages.

<span id="page-44-1"></span>**[PRS\_Dlt\_01052]**

not needed.c

• Message Type (MSTP)

• Message Info (MSIN)

• Number of arguments (NOAR)

• Source File Name (FINA)

• Source Line Number (LINR)

c

c

<span id="page-45-1"></span>**[PRS\_Dlt\_01037]**

interpreted.

message:

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00026](#page-15-12)

as specified in the Log and Trace extract file.c

Mode would become contradictory.

<span id="page-45-0"></span>**5.1.3.1.1 Assembly of variable data**

• static text: "Temperature measurement"

• static text: "Temperature measurement"

ment\_point" and unit = ""

associated with the Message ID.

"Kelvin"

will be transmitted:

• 32-bit float: reading = 295.3 Kelvin

• 8-bit unsigned integer: measurement\_point = 1 (no unit)

dConstant data in Non-Verbose Mode messages shall take precedence over the data

Note: This case should remain an exception, as otherwise the entire Non-Verbose

This example will demonstrate how the variable data is assembled, transmitted and

Following information will be transmitted to an external client by the sending of a log

There is a unique Message ID that characterizes this log message call on this specific position in the source code. Following information is associated with this Message ID:

• expecting the value of a 8-bit unsigned integer with variable name = "measure-

• expecting the value of a 32-bit float with variable name = "reading" and unit =

All constant data is already associated with the Message ID and only the variable data

**Table 5.5: Assembly of variable data in Non-Verbose Mode**

Based on the Message ID, the receiver can reassemble all constant data of this Dlt message (position in source code, static text, variable names and units). The variable data will be transmitted consistently packed. The interpretation is possible by using the information associated with the Message ID. Also the ordering of the arguments is

46 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• position in source code: source file "temp\_meas.c", line number 42

**Length in bit Value Description**

32 295.3 32-bit float

8 1 8-bit unsigned integer

<span id="page-46-3"></span>**[PRS\_Dlt\_00378]**

Description shall be used.

<span id="page-46-1"></span>**5.1.3.2 Payload in Verbose Mode**

parameters next to the parameter values itself.

<span id="page-46-2"></span>**5.1.3.2.1 Dlt Message Format in General**

Number of arguments field (NOAR).

other hand, a higher amount of data is sent on the bus.

tion file.

*Upstream requirements:* [RS\\_LT\\_00014,](#page-15-13) [RS\\_LT\\_00023](#page-15-11)

<span id="page-46-0"></span>**5.1.3.1.2 Description Format for transmitted Data**

Please see [\[3,](#page-14-4) FO TPS LogAndTraceExtract] for the details.

dThe variable data shall be transmitted consistently packed and byte aligned.c

+ payload), which is 65535 bytes because the "LEN" - field is defined as uint16.

Note: In Verbose Mode the maximum number of arguments can be '255' since the field "NOAR" (NumberOfArguments) is defined to be uint8. In contrast to that, in Non-Verbose Mode the maximum number of arguments is not limited as such by itself. The limit is the overall maximum length of the complete Log and Trace message (headers

An external file holds the information how the payload shall be interpreted. For describing transmitted messages which are in non-verbose mode the ARXML System

The software supplier of an application or of the middleware shall provide this descrip-

Dlt messages which are sent in Verbose Mode contain a complete description of the

This means that on the one hand no external file is needed for disassembly; On the

The Verbose Mode can be used on ECUs where enough memory and high network bandwidth are available. Because of the self-description, the stored data on the external client is interpretable at any time and without any further external information.

In Verbose Mode, up to 255 arguments can be transmitted. The information about the payload is provided within the message itself. The payload normally adjoins the Extension Header and consists of one or more arguments. But since the Extension Header is optional, it can be omitted and then the payload adjoins the Base Header. The number of arguments in the payload is specified in the Base Header within the

Each argument consists of a "Type Info" field and the appended Data Payload. In "Type Info" field the necessary information is provided to interpret the following data structure.

47 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-47-4"></span>**[PRS\_Dlt\_00459]**

- Base Header

Base Header

<span id="page-47-3"></span>**[PRS\_Dlt\_00409]**

<span id="page-47-0"></span>**5.1.3.2.2 Data Payload**

<span id="page-47-1"></span>**5.1.3.2.3 Type Info**

<span id="page-47-2"></span>**[PRS\_Dlt\_00135]**

- Extension Header (optionally)

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00044](#page-16-2)

dThe Dlt message in Verbose Mode shall consist of

(opt.) Extension Header

*Upstream requirements:* [RS\\_LT\\_00023,](#page-15-11) [RS\\_LT\\_00013](#page-15-2)

- Payload with n Arguments, each consisting of a tuple of Type Info and Data Payloadc

**Table 5.6: Verbose Mode message**

dThe arguments and all inherited data shall be transmitted consistently packed.c

The Data Payload contains the value of the variable (i.e. the debug information of an application or middleware), which is going to be transmitted on the communications bus. In addition to the variable value itself, it is needed to provide information like size

dThe Type Info is a 32-bit field and has to be part of the Payload segment if a Dlt log or

48 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

and type of the variable. This information is contained in the Type Info field.

The Type Info field contains meta data about the Data Payload.

*Upstream requirements:* [RS\\_LT\\_00002,](#page-15-3) [RS\\_LT\\_00044](#page-16-2)

trace message shall be sent in Verbose Modec

**Payload** Argument 1 Argument n

Type Info Data Payload Type Info Data Payload

<span id="page-48-0"></span>**[PRS\_Dlt\_00625]**

d

c

Name

**Type Info (4 bytes)**

Type Length (TYLE)

<span id="page-48-1"></span>**[PRS\_Dlt\_00626]**

Type Bool (Bool)

• 0x00: not defined

• 0x01: 8 bit

• 0x02: 16 bit

Type Signed (SINT)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

Type Unsigned Type Float (FLOA) Type Array (ARAY) Type String (STRG)

Bit 0-3 4 5 6 7 8 9 10 11 12 13 14 15-

Type Raw (RAWD)

**Table 5.7: Encoding of the Type Info bit field**

dThe bits 0-3 (i.e. Type Length) of the Type Info field define the length of the adjoined

49 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Data Payload. The Type Length (TYLE) bit-field is encoded the following way:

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

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

Bit 0 - 3 Type Length (TYLE) Bit 4 Type Bool (BOOL) Bit 5 Type Signed (SINT) Bit 6 Type Unsigned (UINT) Bit 7 Type Float (FLOA) Bit 8 Type Array (ARAY) Bit 9 Type String (STRG) Bit 10 Type Raw (RAWD) Bit 11 Variable Info (VARI) Bit 12 Fixed Point (FIXP) Bit 13 Trace Info (TRAI) Bit 14 Type Struct (STRU) Bit 15 - 17 Type Format (TYFM) Bit 18 - 23 Type Precision (TYPR) Bit 24 - 31 reserved for future use

The Type Info is a 32-bit field shall be encoded the following way

• 0x03: 32 bit

• 0x04: 64 bit

• 0x05: 128 bit

<span id="page-49-0"></span>**[PRS\_Dlt\_00782]**

following four Types:

• STRG

• SINT

• UINT

• FLOA

<span id="page-49-1"></span>**[PRS\_Dlt\_00783]**

Types SINT, UINT and FLOA.

**used Type TYFM meaning**

c

d

**STRG**

**SINT or UINT**

c

• 0x06 - 0x0F: reserved

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

0x00 ASCII 0x01 UTF-8

**FLOA** 0x00 implementation-defined

all other Reserved and must not be used.

all other Reserved and must not be used.

0x01 Represent it as decimal floating point, similar to printf "%f" 5

50 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

0x00 Represent it as base10 0x01 Represent it as base8 0x02 Represent it as base16 0x03 Represent it as base2

dThe bits 15-17 (i.e. Type Format (TYFM)) of the Type Info field define the coding respectively the desired representation format of the later given Data payload. The coding of these three bits depends on the used Types and is restricted to only the

Note: The Type Format (TYFM) for the Type STRG is identical and fully compatible with the former defined String Coding (SCOD), which has been at the same position, bits 15-17. Compared to the former SCOD, TYFM now extends the usage also to the

4

0x04 Represent it in the shortest way, also known as the "general format": either decimal

0x02 Represent it in scientific notation (mantissa, exponent),

floating point or scientific notation,

In dependence of the used Type the adjoined Data field is coded respectively shall get inter-

Note: The mentioned hint "similar to printf" is intended to refer to the C-function "printf()" and its conversion specifiers 'f', 'e', 'a' and 'g' as defined by the C Standard

Note: The FLOA TYFM '0x04' ( = "general format" for floating-point numbers) is intended to be similar to what the conversion specifier 'g' for the C-function "printf()" does. The detailed description to conversion specifier 'g' is more complex than simply "use the shortest out of %e or %f", like written in the table above. For the exact details

dThe bits 18-23 (i.e. Type Precision (TYPR)) of the Type Info field define the desired precision of the later given Data payload. The coding of these six bits depends on the

51 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

similar to printf "%e" 0x03 Represent it as hexadecimal floating point, similar to printf "%a"

similar to printf "%g"

all other Reserved and must not be used.

**used Type TYFM meaning**

preted the following way

Library <stdio.h>.

<span id="page-50-0"></span>**[PRS\_Dlt\_00784]**

• SINT

• UINT

• FLOA

c

refer to the C11 standard.

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

used Type and is restricted to only the following three Types:

c

<span id="page-51-1"></span>**[PRS\_Dlt\_00785]**

d

**SINT or UINT**

**FLOA**

way

**Offset to start pos in byte**

chapter.

**Field Name**

c

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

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

52 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The entries of Type Info are specified in the following section in detail.

Type Length specifies the length of the standard data type.

numbers printed as decimal floating point

(similar to printf "%d") 1..63 minimum number of digits to appear +1

0 use implementation-defined precision;

The table below shows a simplified assembly of Type Info:

**Bit position**

<span id="page-51-0"></span>**5.1.3.2.3.1 Bits Type Length (TYLE)**

for TYFM equals '2', '3' or '4')

(printf "%.\*f") ) can't be specified.

**used Type TYPR meaning**

<span id="page-52-4"></span>**[PRS\_Dlt\_00354]**

Type Length contains

<span id="page-52-1"></span>**[PRS\_Dlt\_00410]**

<span id="page-52-2"></span>**[PRS\_Dlt\_01038]**

<span id="page-52-3"></span>**[PRS\_Dlt\_01039]**

field shall be omitted.c

(\0).c

c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

• 1 (8 bit) for bool data (BOOL)

unsigned integer data (UINT)

<span id="page-52-0"></span>**5.1.3.2.3.2 Bit Variable Info (VARI)**

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

setting the corresponding length information field to 0.

character is within the valid range of the ASCII character set.c

• 0 for strings (STRG), structs (STRU), raw data (RAWD) and Trace Info (TRAI)

• 1 (8 bit) or 2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for signed (SINT) and

If Variable Info (VARI) is set, the name and the unit of a variable can be added at the beginning of the Data payload field. Both contain a length information field and a field with the text (of name or unit). The length field contains the number of characters of the associated name or unit field. The unit information is to add only in some data types.

Independent from the data type, the name or the unit can be omitted (if not needed) by

dThe coding of all text in Variable Info (VARI) shall be with 8-bit characters where each

dThe strings in VARI shall be without a special terminating item like the NUL-character

dIf the length information field of the name or the unit is set to 0, the corresponding text

53 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for float data (FLOA)

dType Length is a bit field of 4 bit.

<span id="page-53-0"></span>**5.1.3.2.3.3 Bit Fixed Point (FIXP)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

log\_v = phy\_v \* quantization + offsetc

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

<span id="page-53-1"></span>**5.1.3.2.3.4 Bits Type Format (TYFM)**

physical value (phy\_v), offset and quantization:

<span id="page-53-4"></span>**[PRS\_Dlt\_00389]**

<span id="page-53-3"></span>**[PRS\_Dlt\_00169]**

or

<span id="page-53-2"></span>**[PRS\_Dlt\_00786]**

or Type Unsigned (UINT).c

If fixed point values are used (SINT or UNIT) for transmission at protocol level but the value should finally represent a floating point number, the Fixed Point (FIXP) bit shall be set. Then the Data field represents the physical value of a fixed-point variable. For interpreting the fixed-point variable, the logical value of this variable has to be calculated. The logical value is calculated by the physical value, the quantization and the offset of fixed-point variable. If the Fixed Point (FIXP) bit is set, the quantization

dThe following equation defines the relation between the logical value (log\_v) and the

dThe bit Fixed Point (FIXP) shall only be set in combination with Type Signed (SINT)

Type Format specifies only the coding of the data field in case it is of Type String

• strings for parameter name and unit and description are coded with 8-bit charac-

• integers and floats for length information or fixed point conversion are out of

54 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

(STRG), Type Signed (SINT), Type Unsigned (UINT) and Type Float (FLOA).

ters where each character is within valid range of ASCII character set;

All other protocol elements keep their default format, like

scope for a representation format information.

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

dType Format is a bit field of 3 bit.c

and the offset are added at the beginning of the Data payload field.

<span id="page-54-0"></span>**[PRS\_Dlt\_00787]**

character set)

String Coding (SCOD) bits.

of the adjoined Data field:

• 0x00: write it as base10

• 0x01: write it as base8

• 0x02: write it as base16

• 0x03: write it as base2

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

former String Coding (SCOD).)

i.e. as decimal floating point; e.g.: '123.45';

• 0x04 - 0x07: reserved for future use

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

<span id="page-54-1"></span>**[PRS\_Dlt\_00788]**

<span id="page-54-2"></span>**[PRS\_Dlt\_00789]**

• 0x01: UTF-8

c

c

field:

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

• 0x02 - 0x07: reserved for future use

dIn case the used Type is String (STRG) the following values for Type Format shall be

Note: For this case, the TypeFormat (TYFM) is a compatible replacement for the former

dIn case the used Type is Signed (SINT) or Unsigned (UINT) the following values for Type Format shall be used to request and interpret a requested display representation

dIn case the used Type is Float (FLOA) the following values for Type Format shall be used to request and interpret a requested display representation of the adjoined Data

• 0x00: implementation-defined; (used for backward compatibility reasons with the

• 0x01: similar to printf "%f" => display the value in the format "[-]ddd.ddd",

• 0x02: similar to printf "%e" => display the value in the format "[-]d.ddde±dd",

55 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 0x00: ASCII (8-bit characters where each character is within valid range of ASCII

used to encode and decode respectively interpret the adjoined Data field:

i.e. as scientific notation with mantissa and exponent; e.g.: '1.2345e+2';

• 0x04: similar to printf "%g" => Use the shortest representation: %e or %f,

dType Format shall be set and used for interpretation if Type String (STRG), Type

dIf Trace Info (TRAI) is set, Type Format shall be set and used for interpretation of the

dIf Type Array (ARAY) is set in combination with Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA), Type Format shall be set and used for interpretation.c

dIf Type Struct (STRU) is set, Type Format shall be set and used for interpretation in each single substructured Type Info field in case the addressed Data field is of Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA).c

• other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

• other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type Float

56 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

i.e. as hexadecimal floating point; e.g.: '0x1.edccccp+6';

also known as "general format" for floating-point numbers.

Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) is set.c

*Upstream requirements:* [RS\\_LT\\_00044,](#page-16-2) [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00044,](#page-16-2) [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

• 0x05 - 0x07: reserved for future use

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

trace data string like for Type String (STRG).c

*Upstream requirements:* [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

c

<span id="page-55-0"></span>**[PRS\_Dlt\_00790]**

<span id="page-55-1"></span>**[PRS\_Dlt\_00791]**

<span id="page-55-4"></span>**[PRS\_Dlt\_00792]**

<span id="page-55-2"></span>**[PRS\_Dlt\_00793]**

<span id="page-55-3"></span>**[PRS\_Dlt\_00794]**

dFor Data field types

(FLOA) or

Type Float (FLOA) or

• 0x03: similar to printf "%a" => display the value in the format "[-]0xh.hhhhp±d",

• other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

Type Precision applies only for Data of Type Signed (SINT), Type Unsigned (UINT) and

dIn case the used Type is Signed (SINT) or Type Unsigned (UINT) the following values for Type Precision (TYPR) shall be used to request and interpret a requested minimum number of digits to appear in the requested TYFM number base (e.g. like "base2" or

• 0: use needed number of digits for the value to be printed (similar to printf "%d"); at least one digit shall be printed; in that way, also the character '0' is written and

• 1 - 63: minimum number of digits to appear +1 (e.g. TYPR = 3 equals printf

If the converted value requires more digits, the TYPR is ignored and the complete

If the converted value requires fewer digits, the value is padded on the left.

Note: For Type Format equaling to "base16", "base8" or "base2" a padding with '0' may be used, otherwise ("base10") a space padding may be used in case the minimum

dIn case the used Type is Float (FLOA) and TYFM equals '0' ("implementationdefined") or '1' ("decimal floating point" / printf %f), the following values for Type Pre-

57 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Type Float (FLOA) as sub-elements in Struct

<span id="page-56-0"></span>**5.1.3.2.3.5 Bits Type Precision (TYPR)**

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

"base16") for the adjoined Data field:

the digit stays not empty. Padding is not used.

number of digits is longer than the value to be written.

dType Precision (TYPR) is a bit field of 6 bit.c

Type Float (FLOA).

<span id="page-56-1"></span>**[PRS\_Dlt\_00795]**

<span id="page-56-2"></span>**[PRS\_Dlt\_00796]**

"%.4d");

<span id="page-56-3"></span>**[PRS\_Dlt\_00797]**

c

number is written.

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

the Type Format should be filled with '0' and shall be ignored.c

cision (TYPR) shall be used to request and interpret a requested number of digits to

• 0: use implementation-defined number of digits to appear after the radix charac-

• 1 - 63: number of digits to appear after the radix character -1 (e.g. TYPR = 3

dIn case the used Type is Float (FLOA) and TYFM equals '2' ("scientific notation" / printf %e) or '3' ("hexadecimal floating point " / printf %a), the following values for Type Precision (TYPR) shall be used to request and interpret a requested number of digits

• 1 - 62: number of digits to appear after the radix character -1 (e.g. TYPR = 3

• 63: use precision necessary for loss-less printing of the type, e.g. "%.17e" for

Note: If TYPR equals '63' and therefore a "loss-less printing" of the float value is requested: depending on the type length of the concerned float-value, the needed preci-

Due to the nature of "decimal floating point" (compare (refer [\[PRS\\_Dlt\\_00797\]](#page-56-3)) ), the

dIn case the used Type is Float (FLOA) and TYFM equals '4' ("general format" for floats) the following values for Type Precision (TYPR) shall be used to request and

58 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

interpret a requested number of significant digits for the adjoined Data field:

Length Number of needed decimal digits for

loss-less printing:

appear after the radix point for the adjoined Data field:

to appear after the radix point for the adjoined Data field:

2 16 bit 5 3 32 bit 9 4 64 bit 17 5 128 bit 36

"loss-less printing" option is not foreseen for TYFM equals '0' or '1'.

• 0: use implementation-defined precision;

ter;

<span id="page-57-0"></span>**[PRS\_Dlt\_00798]**

Float64

sion differs:

Type Length (TYLE)

<span id="page-57-1"></span>**[PRS\_Dlt\_00799]**

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

c

c

equals printf "%.2f")

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

equals printf "%.2e")

• 0: use implementation-defined precision;

Float64

<span id="page-58-1"></span>**[PRS\_Dlt\_00800]**

<span id="page-58-2"></span>**[PRS\_Dlt\_00801]**

<span id="page-58-3"></span>**[PRS\_Dlt\_00802]**

<span id="page-58-0"></span>**[PRS\_Dlt\_00803]**

dFor Data field types

(FLOA) or

sub-elements in Struct

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

*Upstream requirements:* [RS\\_LT\\_00056](#page-16-1)

Unsigned (UINT) or Type Float (FLOA) is set.c

c

• 1 - 62: number of significant digits (e.g. TYPR = 3 equals printf "%.3g")

• 63: use precision necessary for loss-less printing of the type, e.g. "%.17g" for

dType Precision shall be set and used for interpretation if Type Signed (SINT), Type

dType Precision shall be set and used for interpretation if Type Array (ARAY) is set in combination with Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA).c

dIf Type Struct (STRU) is set, Type Precision shall be set and used for interpretation in each single sub-structured Type Info field in case the addressed Data field is of Type

• other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) or

• other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type Float

• other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) as

59 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA).c

*Upstream requirements:* [RS\\_LT\\_00044,](#page-16-2) [RS\\_LT\\_00025,](#page-15-14) [RS\\_LT\\_00056](#page-16-1)

the Type Precision should be filled with '0' and shall be ignored.c

<span id="page-59-0"></span>**5.1.3.2.3.6 Type Bool (BOOL)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

If **Variable Info (VARI)** is set in Type Info

is in interpreting the Data field.

<span id="page-59-4"></span>**[PRS\_Dlt\_00369] Data Payload of Type Bool (BOOL)**

16 Length of Name Unsigned 16-bit integer x Name String (name of variable) 8 **Data** 0x0 if value is FALSE or

<span id="page-59-1"></span>**5.1.3.2.3.7 Type Signed (SINT) and Type Unsigned (UINT)**

**Length in bit Name Description**

dType Length (TYLE) shall be 1.c

dIf the BOOL bit is set, the Data Payload shall consist of at least one 8-bit unsigned

dIf the Data field equals 0x0, it shall be interpreted as FALSE. In all other cases it shall

dIf Variable Info (VARI) is set, the Length of Name and the Name fields shall be added.c

0x1 if value is TRUE

The SINT and UINT Data Payload are assembled in the same way. The only difference

60 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

The Data Payload of Type Bool (BOOL) shall be assembled as shown in following table

<span id="page-59-5"></span>**[PRS\_Dlt\_00422]**

integer parameter.c

<span id="page-59-6"></span>**[PRS\_Dlt\_00423]**

<span id="page-59-2"></span>**[PRS\_Dlt\_00139]**

<span id="page-59-3"></span>**[PRS\_Dlt\_00355]**

d

c

be interpreted as TRUE.c

<span id="page-60-2"></span>**[PRS\_Dlt\_00385]**

field.c

d

c

<span id="page-60-0"></span>**[PRS\_Dlt\_00356]**

<span id="page-60-1"></span>**[PRS\_Dlt\_00357]**

<span id="page-60-4"></span>**[PRS\_Dlt\_00412]**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

the "Unit" fields shall be added.c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

If **Variable Info (VARI)** is set in Type Info

If **Fixed Point (FIXP)** is set in Type Info

**Length in bit Name Description**

dIf the SINT bit is set, the Data Payload consists of at least one signed integer Data

<span id="page-60-3"></span>**[PRS\_Dlt\_00386] Data Payload of Type Signed (SINT) and Type Unsigned (UINT)**

32 Quantization 32-bit float in binary representation according to

32 / 64 / 128 Offset Signed integer - with the length of at least 32 bit.

If the UINT bit is set, the Data Payload consists of at least one unsigned integer Data field.

dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit", the "Name" and

61 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[4,](#page-14-5) IEEE-754-2008]

The length shall be:

32 bit if Type Length (TYLE) equals 1,2 or 3 64 bit if Type Length (TYLE) equals 4 or 128 bit if Type Length (TYLE) equals 5

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

8/16/32 / 64 / 128 **Data** Length depends on TYLE

Variable Info (VARI) and Fixed Point (FIXP) are optional.

dType Length (TYLE) shall be set to 1, 2, 3, 4 or 5.c

dIf FIXP is set, the Quantization and Offset fields shall be added.c

<span id="page-61-4"></span>**[PRS\_Dlt\_00388]**

<span id="page-61-3"></span>**[PRS\_Dlt\_00387]**

<span id="page-61-1"></span>**[PRS\_Dlt\_00358]**

<span id="page-61-2"></span>**[PRS\_Dlt\_00370]**

d

c

to [\[4,](#page-14-5) IEEE-754-2008].c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

shall be a 128 signed integer field.c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

<span id="page-61-0"></span>**5.1.3.2.3.8 Type Float (FLOA)**

If **Variable Info (VARI)** is set in Type Info

Variable Info (VARI) is optional.

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

sembled as shown in [\[PRS\\_Dlt\\_00386\]](#page-60-3).c

dThe length of Data shall depend on Type Length (TYLE).c

<span id="page-61-5"></span>**[PRS\_Dlt\_00390] Data Payload of Type Float (FLOA)**

dThe Quantization field shall be a 32-bit float value in binary representation according

dThe Offset field is a signed integer field with at least 32 bit. If the TYLE equals 4 the Offset field shall be a 64 signed integer field and if the TYLE equals 5 the Offset field

dThe Data Payload of Type Signed (SIGN) and of Type Unsigned (UINT) shall be as-

**Length in bit Name Description**

16 Length of name Unsigned 16-bit integer 16 Length of unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

on TYLE

16 / 32 / 64 / 128 **Data** Float data length depends

If the bit Type Float (FLOA) is set, the Data Payload shall consist of at least one Data field, which shall be interpreted as a float value in binary representation according to [\[4,](#page-14-5) IEEE-754-2008].

62 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-62-3"></span>**[PRS\_Dlt\_00145] Definition of Type Length according to IEEE 754:2008**

 16 bit 16 bit 10 bit 5 32 bit (single) 32 bit 23 bit 8 64 bit (double) 64 bit 52 bit 11 128 bit 128 bit 112 bit 15

Type Length (TYLE) shall be set to 2, 3, 4 or 5 as specified in [\[4,](#page-14-5) IEEE-754-2008]

dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit", the "Name" and

dThe argument of Type Float (FLOA) shall be assembled as shown in Table 5-4.c

dIf the bit Type String (STRG) is set, the Data Payload shall consist of at least one Data

dAt the beginning of the Data Payload, a 16-bit unsigned integer specifies the length of

63 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Type Length Mantissa Exponent

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

<span id="page-62-0"></span>**5.1.3.2.3.9 Type String (STRG)**

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

the string (provided in the Data field) in byte.c

field, which shall be interpreted as a string variable.c

dThe length of Data shall depend on Type Length (TYLE).c

the "Unit" fields shall be added.c

d

c

Type Length (TYLE)

<span id="page-62-4"></span>**[PRS\_Dlt\_00362]**

<span id="page-62-5"></span>**[PRS\_Dlt\_00363]**

<span id="page-62-6"></span>**[PRS\_Dlt\_00371]**

<span id="page-62-2"></span>**[PRS\_Dlt\_00420]**

<span id="page-62-1"></span>**[PRS\_Dlt\_00156]**

Note: The string end is only defined by this length information.

**Length in bit Name Description**

16 Length of string Unsigned 16-bit integer

16 Length of name Unsigned 16-bit integer x Name String (name of variable)

x **Data** string Data string without a special terminating item like the

The Data Payload of Type String (STRG) shall be assembled as shown in following table.

dIf the bit Type Array is set, the Data Payload shall consist of an n-dimensional array of one or more data types of bool (BOOL), signed integer (SINT), unsigned integer (UINT) or float (FLOA) data types. The TYLE field and FIXP field shall be interpreted

dAt the beginning of the Data Payload a 16-bit unsigned integer shall specify the num-

64 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Note: The Data string end is only given by the "Length of string" information.

NUL-character (\0)

dIf Variable Info (VARI) is set, the "Length of Name" and the "Name" fields shall be

<span id="page-63-1"></span>**[PRS\_Dlt\_00157]**

<span id="page-63-2"></span>**[PRS\_Dlt\_00373]**

added.c

d

c

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

*Upstream requirements:* [RS\\_LT\\_00025](#page-15-14)

If **Variable Info (VARI)** is set in Type Info

<span id="page-63-0"></span>**5.1.3.2.3.10 Type Array (ARAY)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

as in the standard data types.c

ber of dimensions of the array.c

<span id="page-63-3"></span>**[PRS\_Dlt\_00147]**

<span id="page-63-4"></span>**[PRS\_Dlt\_00148]**

<span id="page-64-0"></span>**[PRS\_Dlt\_00149]**

<span id="page-64-1"></span>**[PRS\_Dlt\_00150]**

<span id="page-64-2"></span>**[PRS\_Dlt\_00152]**

<span id="page-64-3"></span>**[PRS\_Dlt\_00153]**

d

Loop End

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

16 Number of entries in current dimension

If **Variable Info (VARI)** is set in Type Info of current dimension

If **Fixed Point (FIXP)** is set in Type Info of current dimension

the "Unit" fields shall be added.c

in the array shall be added.

**Loop** over number of dimensions

the number of entries in the current dimension.c

<span id="page-64-4"></span>**[PRS\_Dlt\_00372] Data Payload of Type Array (ARAY)**

**Length in bit Name Description**

16 Number of dimensions Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer

32 Quantization 32-bit float

x Name String (name of current dimension) x Unit String (unit of current dimension)

5

65 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

dIf Variable Info (VARI) is set, the name of the array shall be described.c

dWithin the loop over the number of dimensions, a 16-bit unsigned integer shall specify

dIf Variable Info (VARI) is set, the "Length of Name", "Length of Unit", the "Name" and

dIf Fixed Point (FIXP) bit is set in the Type Info, the quantization and offset for the entry

It is only possible to use the same fixed-point calculation for all entries in the array.c

Unsigned 16-bit integer

32 bit if Type Length (TYLE) <= 3 or 64 bit if Type Length (TYLE) = 4 or 128 bit if Type Length (TYLE) = 5

4

The data shall be in the same structure/ordering as it is defined in the C90 standard.

Offset Signed integer of

The Data Payload of Type Array (ARAY) shall be assembled as shown in following table.

dAt the beginning of the Data Payload a 16-bit unsigned integer shall specify the num-

dIf Variable Info (VARI) is set, the "Length of Name" and the "Name" fields shall be

dThe list of entries contains one or more standard arguments with Type Info and Data

66 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Length in bit Name Description**

32 / 64 / 128

<span id="page-65-1"></span>**[PRS\_Dlt\_00175]**

<span id="page-65-2"></span>**[PRS\_Dlt\_00176]**

<span id="page-65-3"></span>**[PRS\_Dlt\_00177]**

added.c

c

x **Data** of whole array

<span id="page-65-0"></span>**5.1.3.2.3.11 Type Struct (STRU)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

Payload. All standard argument types are allowed.c

ber of entries of the structure or the object.c

If this bit is set, structured data are transmitted.

<span id="page-66-4"></span>**[PRS\_Dlt\_00414] Data Payload of Type Struct (STRU)**

**Length (bit) Name Description**

**List of entries** (each entry consists of a standard argument type described above)

16 Number of entries in the struct / object Unsigned 16-bit integer

16 Length of name Unsigned 16-bit integer x Name String (name of variable)

4 Type Info Essential information for interpreting the Data Payload x Data Payload Data and optional additional parameters like variable info

4 Type Info Essential information for interpreting the Data Payload x Data Payload Data and optional additional parameters like variable info

The Data Payload of Type Struct (STRU) shall be assembled as shown in following table.

If this bit is set, the Data Payload describes raw data. Variable Info (VARI) is optional.

dIf Variable Info (VARI) is set, the coding of the name shall be with 8-bit characters

dAt the beginning of the Data Payload a 16-bit unsigned integer shall specify the length

dIf Variable Info (VARI) is set, the "Length of Name" and the "Name" fields shall be

67 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

where each character is within valid range of ASCII character set.c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

Entry 1

Entry n

<span id="page-66-0"></span>**5.1.3.2.3.12 Type Raw (RAWD)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

If **Variable Info (VARI)** is set in Type Info

**End** of list of entries

<span id="page-66-3"></span>**[PRS\_Dlt\_00364]**

<span id="page-66-1"></span>**[PRS\_Dlt\_00160]**

<span id="page-66-2"></span>**[PRS\_Dlt\_00161]**

added.

of the raw data in byte.c

d

c

The interpretation of the Data field in the case of a Raw argument cannot be done.

Some tools can show this data by a user defined data type.c

Length in bit Name Description

x Data Raw data

Trace info is a separate argument in the Dlt message.

16 Length of raw data in byte Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer x Name String (description of variable)

The Data Payload of Type Raw (RAWD) shall be assembled as shown in following table.

dIf the bit Trace Info (TRAI) is set, the trace information (like module name / function)

dAt the beginning of the Data Payload, a 16-bit unsigned integer shall specify the length

dThe trace data string without a special terminating item like the NUL-character (\0)

68 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Note: Type Format (TYFM) specifies the coding of the trace data string

<span id="page-67-4"></span>**[PRS\_Dlt\_00374]**

<span id="page-67-1"></span>**[PRS\_Dlt\_00170]**

<span id="page-67-2"></span>**[PRS\_Dlt\_00172]**

<span id="page-67-3"></span>**[PRS\_Dlt\_00173]**

shall follow.c

d

c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

<span id="page-67-0"></span>**5.1.3.2.3.13 Type Trace Info (TRAI)**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

shall be transmitted in the argument.c

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

of the trace data string in byte.c

If Variable Info (VARI) is set in Type Info

<span id="page-68-1"></span>**[PRS\_Dlt\_00375] Data Payload of Trace Info (TRAI)**

16 Length of string (in byte) Unsigned 16-bit integer

x **Trace Data String** String (like name of module / function in packet)

<span id="page-68-0"></span>**5.1.3.2.4 Example of representation of natural data type argument**

The Data Payload of Trace Info (TRAI) shall be assembled as shown in following table.

The following example shows the assembly of an 8-bit unsigned integer argument with

The Type Info is a 32-bit field that describes the Data. In this example, it defines the variable type (unsigned integer), its length (8 bit) and the presence of Variable Info

Variable Info is following with two 16-bit unsigned integers describing the length of the

16 Length of name 11 Unsigned 16-bit integer 16 Length of unit 7 Unsigned 16-bit integer 88 (11\*8) Name temperature String (name of variable)

**Table 5.9: Example of the assembly of the payload in verbose mode**

The following table shows all combinations of valid settings in Type Info sorted accord-

69 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

0001 0000 0000 0000 0000 0000

Unit Celsius String (unit of variable)

**Length in bit Name Description**

Variable Info (VARI) bit set in verbose mode.

Name and the Unit of the variable.

**Variable Info (VARI)** is set in Type Info

56 (7\*8)

(VARI) that describes the name and unit of the variable.

Two strings follow that describe the Name and the Unit.

32 **Type Info** 0001 0010

8 Data 25

List of different Type Info field bit combinations

ing to the bit position in Type Info. Consider:

Finally, the variable value follows. The length of the Data field is 8 bit.

**Length in bit Name Value Description**

*Upstream requirements:* [RS\\_LT\\_00044](#page-16-2)

d

c

AUTOSAR FO R24-11

Type Length (TYLE) = 0x1 (8 bit) Type Unsigned (UINT) = 0x1 Variable Info (VARI) = 0x1

18-23 TYPR

24-31

Type Precision (TYPR)

RESERVED

• x(1) - mandatory in case array consists of type for which TYFM respectively TYPR

• x(2) - mandatory in TypeInfo for struct sub-elements in case those consists of

• (x) - mandatory: an ARAY consists of elements from one of that types;

11 VARI

x o

x x x x x o o x x x x x x x x x x x x x x o o x x x x x x x x x x x x x x o x x x x x x x x x

x x x x (x) (x) (x) (x) x o o x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1)

**Table 5.10: Assembly of valid settings in Type Info**

The following table shows the mandatory (marked with x) and optional (marked with o)

x o o x x

x o o x x

x o x x

o x

5

70 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

x o x(1)

Fixed Point (FIXP)

o

Variable Info (VARI)

12 FIXP 13 TRAI

x o x x x

14 STRU

x x x x

o x x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2)

Type Format (TYFM)

15-17 TYFM

types for which TYFM respectively TYPR is mandatory,

• x - mandatory for this type,

• empty - (not allowed for this type)

is mandatory,

• - optional,

0-3 TYLE

Valid Settings Variable Type

Type Bool (BOOL)

Type Signed Integer (SINT)

Type Unsigned Integer (UINT)

Type Float (FLOA)

Type Array (ARAY)

Type String (STRG)

4 BOOL

5 SINT 6 UINT 7 FLOA

x x x x x o

setting according to used variable type:

Type Length (TYLE)

x o

8 ARAY 9 STRG 10 RAWD

Type Format (TYFM)

4

(See table [5.10](#page-0-0) **Assembly of valid settings in Type Info**; empty - not allowed for this type)

Using the Verbose Mode helps to understand, analyze and debug the application.

71 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Fixed Point (FIXP)

o x(2)

Variable Info (VARI)

o

Trace Info (TRAI) x

**Table 5.11: o - optional, x - mandatory for this type, x(1) & x(2)**

Valid Settings Variable Type

Type Raw (RAWD)

Type Struct (STRU)

Type Length (TYLE)

AUTOSAR FO R24-11

Type Precision (TYPR)

<span id="page-71-0"></span>**5.2 Message types**

<span id="page-71-1"></span>**5.2.1 Data Messages**

<span id="page-71-2"></span>**5.2.2 Control Messages**

<span id="page-71-3"></span>**5.3 Services / Commands**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

(Service ID), the format, and the required parameters.

**Service ID Dlt Command Name Description** 0x01 SetLogLevel Set the Log Level

volatile.

d

<span id="page-71-4"></span>**[PRS\_Dlt\_00635]**

Dlt Data Messages are assembled as described in chapter [5.1"](#page-20-1)Message format".

Dlt Control Messages are mainly used to modify the behavior of the Dlt module at runtime. They allow things like changing the communications bus to send Dlt data messages, modifying the filter level, configuration can be triggered to be stored non-

The following chapters describe the defined Dlt Commands, including an unique ID

0x02 SetTraceStatus Enable/Disable Trace Messages 0x03 GetLogInfo Returns the LogLevel for applications 0x04 GetDefaultLogLevel Returns the LogLevel for wildcards 0x05 StoreConfiguration Stores the current configuration non

0x06 ResetToFactoryDefault Sets the configuration back to default 0x0A SetMessageFiltering Enable/Disable message filtering 0x11 SetDefaultLogLevel Sets the LogLevel for wildcards 0x12 SetDefaultTraceStatus Enable/Disable TraceMessages for

0x13 GetSoftwareVersion Get the ECU software version 0x15 GetDefaultTraceStatus Get the current TraceLevel for

0x17 GetLogChannelNames Returns the LogChannel's name 0x1F GetTraceStatus Returns the current TraceStatus 0x20 SetLogChannelAssignment Adds/ Removes the given LogChannel

0x21 SetLogChannelThreshold Sets the filter threshold for the given

5

72 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

volatile

wildcards

wildcards

as output path

LogChannel

given LogChannel

4

0x22 GetLogChannelThreshold Returns the current LogLevel for a

The following Dlt Commands using the following Services IDs shall be supported:

0x23 BufferOverflowNotification Report that a buffer overflow occurred

**Note:** It is recommended that the defined Dlt Commands can be triggered by the

dControl messages are normal Dlt messages with a Base Header, an optional Extension Header, and a payload. The payload consists of one or more tuples of the Service

<span id="page-72-3"></span>**Figure 5.5: Verbose Mode message**

**Note:**For most of the Commands, the Extension Header is not needed [\(5.5\)](#page-72-3). It is

dIf a Control Message is sent, the Base Header field "NOAR" (Number of arguments) shall contain the number of Service IDs / Commands sent in that Control Message.c

<span id="page-72-2"></span>**[PRS\_Dlt\_01041] Avoid overlapping requests or responses for a single Service**

dIf there exists a specified response to a certain request / Service ID, each request shall be responded before the next request for the same Service ID is allowed to be

73 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

ID, transmitted as 32-bit unsigned integer and the contained parameters.c

reception of the corresponding Dlt Control Message, and/or via separate C APIs.

**Service ID Dlt Command Name Description**

c

**ID**

sent out.c

<span id="page-72-0"></span>**[PRS\_Dlt\_00187]**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

needed e.g. for the "Call SWC Injection" command.

<span id="page-72-1"></span>**[PRS\_Dlt\_01040] Usage of NOAR in Control Messages**

<span id="page-73-1"></span>**[PRS\_Dlt\_01042] Order of request execution and response**

dIf a Control Message is sent with more than one Service IDs / Commands ("NOAR" > 1), the requests shall be executed in the same sequence as in the Control Message. The response for one request shall be generated, before the next request is processed. The responses to the commands shall be sent in the same sequence as in the request

Note: The generated responses can be sent all in one Control Message again ("NOAR"

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

> 1) or can be split into more Control Messages.

If one Control Message contains for example

• 1) Request "GetLevel\_x";

• 2) Request "SetLevel\_x";

• 3) Request "GetLevel\_x";

<span id="page-73-0"></span>**5.3.1 Set Log Level**

**Request Parameter**

d

the result in the response needs to be:

<span id="page-73-2"></span>**[PRS\_Dlt\_01057] SetLogLevelLong** *Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetLogLevelLong **Service\_ID [hex]** 0x000000025 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

• 1) Response "GetLevel\_x = old level";

• 3) Response "GetLevel\_x = new level ";

• 2) Response "SetLevel\_x = OK for new level ";

**Number Name Type Description**

**1 applIdLength** uint8 +One byte length info: number of characters for

5

74 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**2 applicationId** uint8 +Representation of the Application ID.

Application-ID;

+.

+

If this field equals 0, the command shall be ignored.

Control Message.c

If this field equals equals 0, the command shall be

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages from this Context ID are

• if set to -1 the default log level for this ECU will

"don't care") This field shall be filled with zeros.

filled with NULL all log level for all Context IDs on

• If this field is filled with NULL all Context IDs belonging to the given Application ID are set. • is only interpreted if Application ID is not NULL

4 **3 contextIdLength** uint8 +One byte length info: number of characters for

**6 contextId** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Set the pass through range for log messages for a given combination

**1 applicationId** 4\*uint8 Representation of the Application ID. If this field is

5

75 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**2 contextId** 4\*uint8 Representation of the Context ID

of Application ID/ Context ID.

**4 contextId** uint8 +Representation of the Context ID.

**5 newLogLevel** sint8 the new log level to set

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Response Parameter**

**Request Parameter**

<span id="page-74-0"></span>**[PRS\_Dlt\_00194] SetLogLevel**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetLogLevel **Service\_ID [hex]** 0x00000001 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

c

d

Context-ID;

ignored.+

range

blocked

be used

2 == ERROR

this ECU are set.

1 == NOT\_SUPPORTED

+

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages from this Context ID are

• if set to -1 the default log level for this ECU will

"don't care") This field shall be filled with zeros.

• If this field is filled with NULL all trace status for all Context IDs on this ECU are set.

4

**4 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Set the pass through range for log messages for a given combination

Update the LogLevel setting within the Dlt module and inform all registered Applications with the Application ID which has been provided by the Dlt\_SetLogLevel service.c

of Application ID/ Context ID.

range

blocked

be used

2 == ERROR

1 == NOT\_SUPPORTED

**3 newLogLevel** sint8 the new log level to set

**Number Name Type Description 1 status** uint8 0 == OK

**Response Parameter**

<span id="page-75-1"></span>**[PRS\_Dlt\_00195]**

dAction to process:

<span id="page-75-0"></span>**5.3.2 Set Trace Status**

**Request Parameter**

<span id="page-75-2"></span>**[PRS\_Dlt\_00196] SetTraceStatus** *Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetTraceStatus **Service ID [hex]** 0x00000002 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**1 applicationId** 4\*uint8 Representation of the Application ID.

5

76 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

c

d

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

If this field equals 0, the command shall be

If this field equals 0, the command shall be

• if set to -1, the default trace status for this ECU

• can be 1 - for On and 0 - for Off

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

4

**4 reserved** 4 bytes Reserved - These 4 bytes shall be ignored. (i.e.:

Description: Called to enable or disable trace messages for a given tuple of

**1 applIdLength** uint8 +One byte length info: number of characters for

**3 contextIdLength** uint8 +One byte length info: number of characters for

**6 reserved** 4 bytes Reserved - These 4 bytes shall be ignored. (i.e.:

5

77 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**2 applicationId** uint8 Representation of the Application ID.

**4 contextId** uint8 Representation of the Context ID. **5 newTraceStatus** sint8 the new trace status to set

Application ID / Context ID.

**2 contextId** 4\*uint8 Representation of the Context ID

**3 newTraceStatus** sint8 the new trace status to set

**Number Name Type Description 1 status** uint8 0 == OK

**Number Name Type Description**

**Number Name Type Description**

**Response Parameter**

<span id="page-76-0"></span>**[PRS\_Dlt\_01058]**

**Request Parameter**

**Response Parameter**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetTraceStatusLong **Service\_ID [hex]** 0x0000026 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

c

d

1 == NOT\_SUPPORTED

2 == ERROR

2 - reserved 3 - reserved 4 - reserved

requested

information

requested.

requested.

Application ID and Context ID

5 - unused - Information about unregistered Application IDs and Context IDs cannot be

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

• If this field is filled with NULL all Application IDs with all Context IDs registered with this ECU are

• If this field is filled with NULL all Context IDs belonging to the given Application ID are

• Is only interpreted if Application ID is not NULL.

"don't care") This field shall be filled with zeros.

4

Description: Set the pass through range for log messages for a given combination

of Application ID/ Context ID.

**1 status** uint8 0 == OK

*Upstream requirements:* [RS\\_LT\\_00032,](#page-16-3) [RS\\_LT\\_00033](#page-16-4)

**Number Name Type Description 1 options** uint8 1 - reserved

**2 applicationId** 4\*uint8 Representation of the Application ID.

**3 contextId** 4\*uint8 Representation of the Context ID

**Number Name Type Description**

**4 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored. (i.e.:

5

78 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Service name:** GetLogInfo **Service ID [hex]** 0x00000003 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

c

d

<span id="page-77-0"></span>**5.3.3 Get Log Info**

<span id="page-77-1"></span>**[PRS\_Dlt\_00197]**

**Request Parameter**

**Response Parameter**

5 - Information about unregistered Application IDs

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

NOTE: In this case the control message shall be in

9 - RESPONSE DATA OVERFLOW - If the generated response is too large.

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request

4

Type

**3 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

Description: Called to request information about registered Applications and their

5

79 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

SUPPORTED shall be returned.

2 - DLT\_ERROR 3 - reserved 4 - reserved

and Context IDs

Application ID and Context ID

8 - NO matching Context IDs

information

Verbose Mode

entry of "options".

appIdCount (uint16) appIdInfo[] (struct[]) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextId (uint8[4])

NULL if status == 1 or 2

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

"don't care"). This field shall be filled with zeros.

traceStatus (uint8) contextDescLen (uint8) contextDesc[] (uint8[]) appDescLen (uint8) appDesc[] (uint8[])

Contexts including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command Get LogInfo has been requested with a "reserved" options value, NOT\_

**1 status** uint8 1 - NOT\_SUPPORTED

**2 applicationIds** LogInfo-

c

d

<span id="page-78-0"></span>**[PRS\_Dlt\_01059]**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** GetLogInfoLong **Service ID [hex]** 0x00000027 **Sync/Async:** Synchronous

5 - unused - Information about unregistered Application IDs and Context IDs cannot be

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

If this field equals equals 0, the command shall be

5 - Information about unregistered Application IDs

6 - Information about registered Application IDs and Context IDs with log level and with trace status

7 - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

NOTE: In this case the control message shall be in

9 - RESPONSE DATA OVERFLOW - If the generated response is too large.

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request

If this field equals 0, the command shall be

4

**2 applicationIdLength** uint8 +One byte length info: number of characters for

**3 applicationId** uint8 +Representation of the Application ID. + **4 contextIdLength** uint8 +One byte length info: number of characters for

**5 contextId** uint8 +Representation of the Context ID. +

**Number Name Type Description**

**1 status** uint8 1 - NOT\_SUPPORTED

2 - reserved 3 - reserved 4 - reserved

requested

information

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

5

80 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Application ID and Context ID

**Reentrancy:** Non Reentrant

**Number Name Type Description 1 options** uint8 1 - reserved

**Request Parameter**

**Response Parameter**

NULL if status == 1 or 2

appIdCount (uint16) appIdInfo[] (struct[]) appIdLen(uint8) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextIdLen(uint8) contextId (uint8[4])

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

"don't care"). This field shall be filled with zeros.

traceStatus (uint8) contextDescLen (uint8) contextDesc[] (uint8[]) appDescLen (uint8) appDesc[] (uint8[])

Contexts including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command GetLogInfo has been requested with a "reserved" options value,

1 == NOT\_SUPPORTED

2 == ERROR

4

Type

**3 reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

Description: Called to request information about registered Applications and their

NOT\_SUPPORTED shall be returned.

**2 applicationIds** LogInfo-

c

d

<span id="page-80-0"></span>**5.3.4 Get Default Log Level**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** GetDefaultLogLevel **Service ID [hex]** 0x00000004 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevel** uint8 Actual log level Description: Returns the actual default log level.

81 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-80-1"></span>**[PRS\_Dlt\_00198]**

**Request Parameter**

**Response Parameter**

**none**

c

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

5

82 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

2 == ERROR

<span id="page-81-0"></span>**5.3.5 Store Configuration**

*Upstream requirements:* [RS\\_LT\\_00032,](#page-16-3) [RS\\_LT\\_00039](#page-16-5)

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

Description: Called to store the actual Dlt configuration nonvolatile.

**Service name:** StoreConfiguration **Service ID [hex]** 0x00000005 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-81-1"></span>**5.3.6 Reset to Factory Default**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service ID [hex]** 0x00000006 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** ResetToFactoryDefault

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

<span id="page-81-2"></span>**[PRS\_Dlt\_00199]**

**Request Parameter**

**Response Parameter**

<span id="page-81-3"></span>**[PRS\_Dlt\_00200]**

**Request Parameter**

**Response Parameter**

**none**

**none**

c

d

d

If not supported, NOT\_SUPPORTED shall be the response.

1 - ON

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response

2 == ERROR

4

Description: Called to set the Dlt configuration back to factory defaults.

c

d

c

d

<span id="page-82-0"></span>**5.3.7 SetMessageFiltering**

*Upstream requirements:* [RS\\_LT\\_00040](#page-16-6)

**Service name:** SetMessageFiltering **Service ID [hex]** 0x0000000A **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description 1 newstatus** uint8 0 - OFF

**Number Name Type Description 2 status** uint8 0 == OK

Description: Called to switch on/off the message filtering by the Dlt module.

5

83 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-82-3"></span>**[PRS\_Dlt\_00205]**

**Request Parameter**

**Response Parameter**

<span id="page-82-1"></span>**5.3.8 Set Default LogLevel**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetDefaultLogLevel **Service ID [hex]** 0x00000011 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-82-2"></span>**[PRS\_Dlt\_00380]**

• can be in the range of DLT\_LOG\_FATAL to DLT\_ LOG\_VERBOSE for setting the pass through

• if set to 0 all messages are blocked • if set to -1 all messages pass the filter

This field shall be filled with zeros.

• can be 1 - for On and 0 - for Off

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

4

**2 Reserved** 4\*uint8 Reserved - These 4 bytes shall be ignored (i.e.:

Description: Called to modify the pass through range for log messages for all not

dAction to process: Update the LogLevel filter for all wildcard entries according to the

explicit set Context IDs.

range

"don't care").

2 == ERROR

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**1 newLogLevel** sint8 the new log level to set

**Request Parameter**

**Response Parameter**

<span id="page-83-1"></span>**[PRS\_Dlt\_00381]**

<span id="page-83-2"></span>**[PRS\_Dlt\_00383]**

**Request Parameter**

provided newLogLevel.c

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

<span id="page-83-0"></span>**5.3.9 Set Default Trace Status**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** SetDefaultTraceStatus **Service ID [hex]** 0x00000012 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**1 newTraceStatus** sint8 the new trace status to set

**2 reserved** 4 bytes These 4 bytes shall be ignored (i.e.: "don't care")

5

84 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

c

d

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

2 == ERROR

4

Description: Called to enable or disable trace messages for all not explicit set Context IDs.

**Number Name Type Description 1 status** uint8 0 == OK

**Response Parameter**

<span id="page-84-1"></span>**[PRS\_Dlt\_00393]**

**Request Parameter**

**Response Parameter**

**none**

c

<span id="page-84-0"></span>**5.3.10 Get ECU Software Version**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** GetSoftwareVersion **Service ID [hex]** 0x00000013 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

Description: Getting the ECU's software version

**2 Length** uint32 Length of the string swVersion

**3 swVersion** char[] String containing the ECU software version

85 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

c

d

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

5

86 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

2 == ERROR

<span id="page-85-0"></span>**5.3.11 Get Default Trace Status**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service ID [hex]** 0x00000015 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-85-1"></span>**5.3.12 Get LogChannel Names**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service ID [hex]** 0x00000017 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** GetLogChannelNames

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Service name:** GetDefaultTraceStatus

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

Description: Returns the actual default trace status.

<span id="page-85-2"></span>**[PRS\_Dlt\_00494]**

**Request Parameter**

**Response Parameter**

<span id="page-85-3"></span>**[PRS\_Dlt\_00502]**

**Request Parameter**

**Response Parameter**

**none**

**none**

c

d

d

4 **2 countIf** uint8 Count of transmitted interface (i.e. LogChannel)

**3 logChannelNames** 4\*uin8[] List of Log Channel names. Array on each 4 byte.

Description: Called to get all available communication interfaces.

c

d

c

d

<span id="page-86-0"></span>**5.3.13 Get Trace Status**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** GetTraceStatus **Service\_ID [hex]** 0x0000001F **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**1 applicationId** 4\*uint8 Addressed Application ID **2 contextId** 4\*uint8 Addressed Context ID

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on Description: Returns the actual trace status for the addressed tuple of

<span id="page-86-1"></span>**[PRS\_Dlt\_00638]**

**Request Parameter**

**Response Parameter**

<span id="page-86-2"></span>**[PRS\_Dlt\_01060]**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** GetTraceStatusLong **Service ID [hex]** 0x00000028 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

names.

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

ApplicationID/ContextID.

5

87 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

4

Application-ID;

Context-ID;

2 == ERROR

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

ContextID from the addressed LogChannel 1: Add the addressed tuple of ApplicationID/ ContextID to the addressed Log Channel

1 == NOT\_SUPPORTED

2 == ERROR

**1 applicationIdLength** uint8 One byte length info: number of characters for

**3 contextIdLength** uint8 One byte length info: number of characters for

Description: Returns the actual trace status for the addressed tuple of Application ID/ContextID.

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

<span id="page-87-0"></span>**5.3.14 Set LogChannel Assignment**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service ID [hex]** 0x00000020 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** SetLogChannelAssignment

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**1 applicationId** 4\*uint8 Addressed Application ID **2 contextId** 4\*uint8 Addressed Context ID

**3 logChannelName** 4\*uint8 Name of the addressed Log Channel

**4 addRemoveOp** uint8 0: Remove the addressed tuple of ApplicationID/

5

88 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**2 applicationId** uint8 Addressed Application ID

**4 contextId** uint8 Addressed Context ID

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

**Request Parameter**

**Response Parameter**

<span id="page-87-1"></span>**[PRS\_Dlt\_00637]**

**Request Parameter**

**Response Parameter**

c

d

4 Description: Adds or removes the addressed tuple of ApplicationID/ContextID from

**1 applicationIdLength** uint8 One byte length info: number of characters for

**3 contextIdLength** uint8 +One byte length info: number of characters for

**6 addRemoveOp** uint8 0: Remove the addressed tuple of ApplicationID/

Description: Adds or removes the addressed tuple of ApplicationID/ContextID from

89 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

the addressed LogChannel.

**5 logChannelName** uint8 Name of the addressed LogChannel

c

d

<span id="page-88-0"></span>**[PRS\_Dlt\_01061]**

**Request Parameter**

**Response Parameter**

c

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service\_ID [hex]** 0x00000029 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** SetLogChannelAssignmentLong

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 applicationId** uint8 Addressed Application ID

**4 contextId** uint8 Addressed Context ID

the addressed LogChannel.

If not supported, NOT\_SUPPORTED shall be the response.

Application-ID;

Context-ID;

ContextID from the addressed LogChannel. 1: Add the addressed tuple of ApplicationID/ ContextID to the addressed LogChannel

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

1 - DLT\_LOG\_FATAL 2 - DLT\_LOG\_ERROR 3 - DLT\_LOG\_WARN 4 - DLT\_LOG\_INFO 5 - DLT\_LOG\_DEBUG 6 - DLT\_LOG\_VERBOSE

1: Trace Messages can pass

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

<span id="page-89-0"></span>**5.3.15 Set LogChannel Threshold**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service\_ID [hex]** 0x00000021 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service name:** SetLogChannelThreshold

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevelThreshold** uint8 0 - DLT\_LOG\_OFF

**3 traceStatus** uint8 0: Trace Messages blocked

**2 traceStatus** uint8 Actual Trace Status 0 - off, 1 - on

Description: Sets the LogLevel and the TraceStatus for the addressed LogChannel.

90 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**1 logChannelName** 4\*uint8 Name of the addressed LogChannel

<span id="page-89-1"></span>**[PRS\_Dlt\_00639]**

**Request Parameter**

**Response Parameter**

c

d

1 == NOT\_SUPPORTED

1 == DLT\_LOG\_FATAL 2 == DLT\_LOG\_ERROR 3 == DLT\_LOG\_WARN 4 == DLT\_LOG\_INFO 5 == DLT\_LOG\_DEBUG 6 == DLT\_LOG\_VERBOSE

1 == Trace Messages can pass

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

<span id="page-90-0"></span>**5.3.16 Get LogChannel Threshold**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service\_ID [hex]** 0x00000022 **Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

<span id="page-90-1"></span>**5.3.17 Buffer Overflow Notification**

*Upstream requirements:* [RS\\_LT\\_00037](#page-16-7)

**Service\_ID [hex]** 0x00000023 **Sync/Async:** Synchronous

**Service name:** BufferOverflowNotification

<span id="page-90-3"></span>**[PRS\_Dlt\_00769]**

**Service name:** GetLogChannelThreshold

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**2 logLevelThreshold** uint8 0 == DLT\_LOG\_OFF

**1 logChannelName** 4\*uint8 Name of the addressed LogChannel

**3 traceStatus** uint8 0 == Trace Messages are blocked

Description: Returns the LogLevel and the TraceStatus for the addressed LogChannel.

5

91 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-90-2"></span>**[PRS\_Dlt\_00640]**

**Request Parameter**

**Response Parameter**

d

c

d

1 == NOT\_SUPPORTED

If not supported, NOT\_SUPPORTED shall be the response.

last sent MessageBufferOverflow message.

2 == ERROR

4

**2 overflowCounter** unit32 Counter for the amount of lost Dlt messages since

dCallSWCInjection messages shall be forwarded to the according application. The Service ID 0xFFF to 0xFFFFFFFF are reserved for this purpose. The value is user

dIn the case of a CallSWCInjection message, the Application ID (APID), Context ID (CTID) and the Session ID (SEID) shall be filled in the header. The pair of APID and CTID together with the SEID identifies a unique client server interface of an application/ runnable which is called in respect to reception of this message with the provided data.c

dIf a unique identification is not possible (this pair does not exist, is not registered yet)

92 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Description:** The Dlt module sends this message when the dlt message buffer overflows.

**Reentrancy:** Non Reentrant

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Request Parameter**

**Response Parameter**

<span id="page-91-0"></span>**5.3.18 Call SWC Injection**

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

the response shall be NOT\_SUPPORTED.c

defined and can be freely used by an application.c

<span id="page-91-1"></span>**[PRS\_Dlt\_00217]**

<span id="page-91-2"></span>**[PRS\_Dlt\_00218]**

<span id="page-91-3"></span>**[PRS\_Dlt\_00219]**

**none**

c

1 == NOT\_SUPPORTED

If the injection is not implemented, NOT\_SUPPORTED shall be the

2 == ERROR 3 == PENDING

<span id="page-92-2"></span>**[PRS\_Dlt\_00220]**

**Request Parameter**

**Response Parameter**

<span id="page-92-1"></span>**[PRS\_Dlt\_00641]**

d

c

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

**Service name:** CallSWCInjection

<span id="page-92-0"></span>**5.3.19 DLT Commands (deprecated)**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

• 0x07 SetComInterfaceStatus

• 0x09 SetVerboseMode

• 0x0C GetLocalTime

• 0x0D SetUseECUID

• 0x0E SetUseSessionID

• 0x0F SetUseTimestamp

• 0x10 SetUseExtendedHeader

• 0x14 MessageBufferOverflow

• 0x16 GetComInterfacelStatus

• 0x08 SetComInterfaceMaxBandwidth

**Sync/Async:** Synchronous **Reentrancy:** Non Reentrant

**Service\_ID [hex]** 0x00000FFF ... 0xFFFFFFFF

**Number Name Type Description**

**Number Name Type Description 1 status** uint8 0 == OK

**Description:** Used to call a function in an application.

response.

dThe following Dlt Commands are deprecated and not supported any more:

93 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**1 dataLength** uint32 length of the provided data **2 data[]** uint8[] data to provide to the application

• 0x18 GetComInterfaceMaxBandwidth

• 0x19 GetVerboseModeStatus

• 0x1B GetUseECUID

• 0x1C GetUseSessionID

• 0x1D GetUseTimestamp

• 0x24 SyncTimeStamp

c

• 0x1E GetUseExtendedHeader

94 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• 0x1A GetMessageFilteringStatus

<span id="page-94-0"></span>**5.4 External Client / Tool**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

**Offset Length (byte) Name Description Dlt log or trace storage extension** 0 4 DLT-Pattern "DLT"+0x02

9 Timestamp

1 + n ECU ID

14 + n **Dlt log or trace message**

Verbose Mode) and to Control Messages.

d

4

13

message.

c

<span id="page-94-1"></span>**5.4.1 Extensions for storing in a database/file**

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

pattern is for some error recoveries if the byte-stream or file is broken.

<span id="page-94-2"></span>**[PRS\_Dlt\_00405] Storage Header to store in front of a Dlt message**

5 seconds Unsigned integer 40 bit

4 nanoseconds Singed integer 32 bit

Base Header Extension Header

Payload

n ECU ID <n> ASCII characters for ECU-ID

An external client shall add the Storage Header to a received Dlt message before it stores the

Note: The Storage Header is applied to Data Messages (Verbose Mode and Non-

95 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-95-4"></span>**[PRS\_Dlt\_00427]**

<span id="page-95-3"></span>**[PRS\_Dlt\_00404]**

<span id="page-95-2"></span>**[PRS\_Dlt\_00292]**

<span id="page-95-1"></span>**5.5.1 States**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-3)

<span id="page-95-0"></span>**5.5 Sequences (lower layer)**

N /A - The Dlt Protocol does not specify any states.

dThe first entry in the Storage Header shall be a pattern 0x 44 4C 54 02 ("DLT"+0x2).c

dIf an external client receives a message it shall store the time when it receives the

dIf an external client receives a message it shall store the ECU ID when it receives the

96 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

message additionally to the message in the storage header.c

message additionally to the message in the storage header.c

<span id="page-96-0"></span>**5.5.2 Control flow / Transitions**

<span id="page-96-1"></span>**5.5.2.1 Transmission of Dlt Data Message**

**Figure 5.6: Sequence 1 - Transmission of Dlt Data Message**

97 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Figure 5.7: Sequence 2 - Set LogLevel Filter**

98 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-97-0"></span>**5.5.2.2 Set LogLevel Filter**

**Figure 5.8: Sequence 3 - Buffer Overflow**

dIf a Dlt Message Buffer Overflow occurs, the Control Message with the Service ID

99 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Note: The Service BufferOverflowNotification is defined in chapter [5.3.17.](#page-90-1)

<span id="page-98-0"></span>**5.5.2.3 Buffer Overflow**

<span id="page-98-1"></span>**5.6 Error Handling**

<span id="page-98-2"></span>**5.6.1 Error messages**

<span id="page-98-3"></span>**5.6.1.1 Buffer Overflow**

*Upstream requirements:* [RS\\_LT\\_00037](#page-16-7)

0x23 (BufferOverflowNotification) shall be sent.c

<span id="page-98-4"></span>**[PRS\_Dlt\_00648]**

<span id="page-99-5"></span>**[PRS\_Dlt\_00649]**

<span id="page-99-4"></span>**[PRS\_Dlt\_00650]**

configuration

<span id="page-99-2"></span>**[PRS\_Dlt\_00642]**

<span id="page-99-3"></span>**[PRS\_Dlt\_00644]**

following Dlt Commands:

cases:

c

*Upstream requirements:* [RS\\_LT\\_00037](#page-16-7)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00032](#page-16-3)

• 0x07 SetComInterfaceStatus

• 0x09 SetVerboseMode

• 0x0A SetMessageFiltering

• 0x08 SetComInterfaceMaxBandwidth

shall answer with "ERROR".c

<span id="page-99-0"></span>**5.6.1.2 Answering a Command with "ERROR"**

• Another Dlt Command is currently in progress

<span id="page-99-1"></span>**5.6.1.3 Answering a Command with "NOT SUPPORTED"**

dThe status of the Dlt Message Buffer shall be cyclically checked.

The minimum time interval of sending the Dlt Overflow Message shall be configurable, i.e.: do not send more than one Dlt Overflow Message within the configured time span.c

dThe Dlt module shall answer a Dlt Command with "ERROR" if one of the following

dIf the Dlt module receives a Dlt command using a Service ID which is neither specified in chapter "Dlt Command" nor in chapter "Dlt Commands (deprecated)", the Dlt module

dThe Dlt module shall respond with "DLT\_NOT\_SUPPORTED" if it receives one of the

100 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• At least one of the received parameter values cannot be matched to the current

• 0x0C GetLocalTime

• 0x0D SetUseECUID

• 0x0E SetUseSessionID

• 0x0F SetUseTimestamp

• 0x10 SetUseExtendedHeader

• 0x14 MessageBufferOverflow

• 0x16 GetComInterfacelStatus

• 0x19 GetVerboseModeStatus

• 0x1B GetIseECUID

<span id="page-100-0"></span>**5.6.2 Error resolution**

<span id="page-100-2"></span>**[PRS\_Dlt\_00651]**

configurable.c

of the Dlt Module.

<span id="page-100-1"></span>**5.6.2.1 Transmission Retry**

*Upstream requirements:* [RS\\_LT\\_00030](#page-15-15)

dIn case an error occurred while trying to send a Dlt Message on the bus, the Dlt module shall re-try to send it. The maximum amount of transmission retries shall be

Note: This is not part of the Dlt Protocol itself, but recommended for the implementation

101 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

c

• 0x1C GetUseSessionID

• 0x1D GetUseTimestamp

• 0x1E GetUseExtendedHeader

• 0x1A GetMessageFilteringStatus

• 0x18 GetComInterfaceMaxBandwidth

payload

resolution

msg.

usage

type

Number fields usage

WSFLN Flag for Source File Name and Line

<span id="page-101-0"></span>**6 Configuration specification**

<span id="page-101-1"></span>**6.1 Base Header**

<span id="page-101-2"></span>**6.1.1 Header Type 2 (HTYP2)**

With Source File Name and Line

<span id="page-101-3"></span>**6.1.2 Message Info (MSIN)**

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

102 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

With Tags WTGS Flag for tags field usage

Long Name Short Name Description

ns-Timestamp (c) TMSP2 Timestamp with nanoseconds

<span id="page-102-0"></span>**6.2 Extension Header**

<span id="page-102-1"></span>**6.3 Published Information**

Long Name Short Name Description ECU ID (optional) ECU Name of ECU Application ID (optional) APID Application ID Context ID (optional) CTID Context ID Session ID (optional) SEID Session ID

environment. It thus contains version and manufacturer information.

File Name FINA LT- message origin: Source file name Line Number LINR LT- message origin: Line number in file

Published information contains data defined by the implementer of the SW module that does not change when the protocol is adapted (i.e. configured) to the actual HW/SW

103 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Additional module-specific published parameters are listed below if applicable.

Tags TAGS Tags for filtering purposes Privacy Level PRLV Privacy level of message content

<span id="page-103-0"></span>**7 Protocol usage and guidelines**

The log levels as defined in [5.1.1.4](#page-25-1) Conditional "Message Info" by [\[PRS\\_Dlt\\_00619\]](#page-27-1) bear an implied semantics. This section gives a recommendation on how to use different log levels, i.e. which kind of event should be reported by which log level. However, this section is purely informational. That is, the log message producer SHOULD comply to this section but MAY choose to imply a different semantics. Also, the log message consumer SHALL NOT derive actions from messages of certain log levels without

additional agreement (e.g. by negotiating a common profile by different means).

Fatal, unrecoverable error. Accordingly, these messages should occur on very rare occasions. The whole (sub-)system's stability might be endangered. Should be used before a (sub-)system enters a failsafe state (e.g. emergency shutdown) or if it encounters an error that will most likely cause an imminent crash. Often the last message a

• a hardware component that is vital for (sub-)system startup fails or is missing

• a critical application, service or other software component exited unexpectedly

Errors denote conditions that will cause the (sub-)system to stop working correctly but

• missing or failing non-vital services, applications or other software components

104 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

• may also be used if an application exits due to a fatal error

• hardware on which an application depends is inaccessible

• a required file is missing, inaccessible or corrupted

• a network connection that is required for correct functionality is failing

<span id="page-103-1"></span>**7.1 Proposal for usage of Log Levels**

<span id="page-103-2"></span>**7.1.1 Log Level FATAL (DLT\_LOG\_FATAL)**

• a corrupted boot environment

<span id="page-103-3"></span>**7.1.2 Log Level ERROR (DLT\_LOG\_ERROR)**

(sub-)system can log.

that might be recoverable.

Examples:

Examples:

<span id="page-104-0"></span>**7.1.3 Log level WARNING (DLT\_LOG\_WARNING)**

Examples:

Examples:

• bad login attempts

result in faulty behavior

• unexpected data during import jobs

• switching from a primary to backup server

• number of resources in a pool getting low

• not enough disk space for a core dump

<span id="page-104-1"></span>**7.1.4 Log level INFO (DLT\_LOG\_INFO)**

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

105 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-105-0"></span>**7.1.5 Log level DEBUG (DLT\_LOG\_DEBUG)**

• entry and exit points into functions

• information about received events

• debugging information of connected hardware

<span id="page-105-1"></span>**7.1.6 Log level VERBOSE (DLT\_LOG\_VERBOSE)**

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

106 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-106-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

5

107 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-106-0"></span>**A Change History**

**lease R23-11**

**Number Heading**

[\[PRS\\_Dlt\\_00194\]](#page-74-0) SetLogLevel

[\[PRS\\_Dlt\\_00105\]](#page-24-1) [\[PRS\\_Dlt\\_00106\]](#page-24-2) [\[PRS\\_Dlt\\_00120\]](#page-26-0) [\[PRS\\_Dlt\\_00126\]](#page-29-2) [\[PRS\\_Dlt\\_00134\]](#page-44-0) [\[PRS\\_Dlt\\_00135\]](#page-47-2) [\[PRS\\_Dlt\\_00139\]](#page-59-2) [\[PRS\\_Dlt\\_00145\]](#page-62-3) [\[PRS\\_Dlt\\_00147\]](#page-63-3) [\[PRS\\_Dlt\\_00148\]](#page-63-4) [\[PRS\\_Dlt\\_00149\]](#page-64-0) [\[PRS\\_Dlt\\_00150\]](#page-64-1) [\[PRS\\_Dlt\\_00152\]](#page-64-2) [\[PRS\\_Dlt\\_00153\]](#page-64-3) [\[PRS\\_Dlt\\_00156\]](#page-62-1) [\[PRS\\_Dlt\\_00157\]](#page-63-1) [\[PRS\\_Dlt\\_00160\]](#page-66-1) [\[PRS\\_Dlt\\_00161\]](#page-66-2) [\[PRS\\_Dlt\\_00169\]](#page-53-3) [\[PRS\\_Dlt\\_00170\]](#page-67-1) [\[PRS\\_Dlt\\_00172\]](#page-67-2) [\[PRS\\_Dlt\\_00173\]](#page-67-3) [\[PRS\\_Dlt\\_00175\]](#page-65-1) [\[PRS\\_Dlt\\_00176\]](#page-65-2) [\[PRS\\_Dlt\\_00177\]](#page-65-3) [\[PRS\\_Dlt\\_00187\]](#page-72-0)

appear as hyperlinks in the document.

<span id="page-106-2"></span>**A.1.1 Added Specification Items in R23-11**

4

5

108 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00196\]](#page-75-2) SetTraceStatus

[\[PRS\\_Dlt\\_00195\]](#page-75-1)

[\[PRS\\_Dlt\\_00197\]](#page-77-1) [\[PRS\\_Dlt\\_00198\]](#page-80-1) [\[PRS\\_Dlt\\_00199\]](#page-81-2) [\[PRS\\_Dlt\\_00200\]](#page-81-3) [\[PRS\\_Dlt\\_00205\]](#page-82-3) [\[PRS\\_Dlt\\_00217\]](#page-91-1) [\[PRS\\_Dlt\\_00218\]](#page-91-2) [\[PRS\\_Dlt\\_00219\]](#page-91-3) [\[PRS\\_Dlt\\_00220\]](#page-92-2) [\[PRS\\_Dlt\\_00292\]](#page-95-2) [\[PRS\\_Dlt\\_00314\]](#page-42-2) [\[PRS\\_Dlt\\_00315\]](#page-42-3) [\[PRS\\_Dlt\\_00319\]](#page-24-3) [\[PRS\\_Dlt\\_00320\]](#page-25-2) [\[PRS\\_Dlt\\_00322\]](#page-36-2) [\[PRS\\_Dlt\\_00324\]](#page-26-1) [\[PRS\\_Dlt\\_00325\]](#page-27-0) [\[PRS\\_Dlt\\_00326\]](#page-29-3) [\[PRS\\_Dlt\\_00352\]](#page-43-1) [\[PRS\\_Dlt\\_00353\]](#page-43-0) [\[PRS\\_Dlt\\_00354\]](#page-52-4) [\[PRS\\_Dlt\\_00355\]](#page-59-3) [\[PRS\\_Dlt\\_00356\]](#page-60-0) [\[PRS\\_Dlt\\_00357\]](#page-60-1) [\[PRS\\_Dlt\\_00358\]](#page-61-1) [\[PRS\\_Dlt\\_00362\]](#page-62-4) [\[PRS\\_Dlt\\_00363\]](#page-62-5) [\[PRS\\_Dlt\\_00364\]](#page-66-3) [\[PRS\\_Dlt\\_00369\]](#page-59-4) [\[PRS\\_Dlt\\_00370\]](#page-61-2) [\[PRS\\_Dlt\\_00371\]](#page-62-6) [\[PRS\\_Dlt\\_00372\]](#page-64-4) [\[PRS\\_Dlt\\_00373\]](#page-63-2) [\[PRS\\_Dlt\\_00374\]](#page-67-4) [\[PRS\\_Dlt\\_00375\]](#page-68-1) [\[PRS\\_Dlt\\_00378\]](#page-46-3) [\[PRS\\_Dlt\\_00380\]](#page-82-2)

4

5

109 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00381\]](#page-83-1) [\[PRS\\_Dlt\\_00383\]](#page-83-2) [\[PRS\\_Dlt\\_00385\]](#page-60-2) [\[PRS\\_Dlt\\_00386\]](#page-60-3) [\[PRS\\_Dlt\\_00387\]](#page-61-3) [\[PRS\\_Dlt\\_00388\]](#page-61-4) [\[PRS\\_Dlt\\_00389\]](#page-53-4) [\[PRS\\_Dlt\\_00390\]](#page-61-5) [\[PRS\\_Dlt\\_00393\]](#page-84-1) [\[PRS\\_Dlt\\_00404\]](#page-95-3) [\[PRS\\_Dlt\\_00405\]](#page-94-2) [\[PRS\\_Dlt\\_00409\]](#page-47-3) [\[PRS\\_Dlt\\_00410\]](#page-52-1) [\[PRS\\_Dlt\\_00412\]](#page-60-4) [\[PRS\\_Dlt\\_00414\]](#page-66-4) [\[PRS\\_Dlt\\_00420\]](#page-62-2) [\[PRS\\_Dlt\\_00422\]](#page-59-5) [\[PRS\\_Dlt\\_00423\]](#page-59-6) [\[PRS\\_Dlt\\_00427\]](#page-95-4) [\[PRS\\_Dlt\\_00459\]](#page-47-4) [\[PRS\\_Dlt\\_00494\]](#page-85-2) [\[PRS\\_Dlt\\_00502\]](#page-85-3) [\[PRS\\_Dlt\\_00613\]](#page-24-4) [\[PRS\\_Dlt\\_00614\]](#page-25-3) [\[PRS\\_Dlt\\_00618\]](#page-25-4) [\[PRS\\_Dlt\\_00619\]](#page-27-1) [\[PRS\\_Dlt\\_00620\]](#page-28-0) [\[PRS\\_Dlt\\_00621\]](#page-28-1) [\[PRS\\_Dlt\\_00622\]](#page-29-4) [\[PRS\\_Dlt\\_00624\]](#page-30-4) [\[PRS\\_Dlt\\_00625\]](#page-48-0) [\[PRS\\_Dlt\\_00626\]](#page-48-1) [\[PRS\\_Dlt\\_00635\]](#page-71-4) [\[PRS\\_Dlt\\_00637\]](#page-87-1) [\[PRS\\_Dlt\\_00638\]](#page-86-1) [\[PRS\\_Dlt\\_00639\]](#page-89-1) [\[PRS\\_Dlt\\_00640\]](#page-90-2) [\[PRS\\_Dlt\\_00641\]](#page-92-1) [\[PRS\\_Dlt\\_00642\]](#page-99-2)

4

5

110 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_00644\]](#page-99-3) [\[PRS\\_Dlt\\_00648\]](#page-98-4) [\[PRS\\_Dlt\\_00649\]](#page-99-5) [\[PRS\\_Dlt\\_00650\]](#page-99-4) [\[PRS\\_Dlt\\_00651\]](#page-100-2) [\[PRS\\_Dlt\\_00769\]](#page-90-3) [\[PRS\\_Dlt\\_00782\]](#page-49-0) [\[PRS\\_Dlt\\_00783\]](#page-49-1) [\[PRS\\_Dlt\\_00784\]](#page-50-0) [\[PRS\\_Dlt\\_00785\]](#page-51-1) [\[PRS\\_Dlt\\_00786\]](#page-53-2) [\[PRS\\_Dlt\\_00787\]](#page-54-0) [\[PRS\\_Dlt\\_00788\]](#page-54-1) [\[PRS\\_Dlt\\_00789\]](#page-54-2) [\[PRS\\_Dlt\\_00790\]](#page-55-0) [\[PRS\\_Dlt\\_00791\]](#page-55-1) [\[PRS\\_Dlt\\_00792\]](#page-55-4) [\[PRS\\_Dlt\\_00793\]](#page-55-2) [\[PRS\\_Dlt\\_00794\]](#page-55-3) [\[PRS\\_Dlt\\_00795\]](#page-56-1) [\[PRS\\_Dlt\\_00796\]](#page-56-2) [\[PRS\\_Dlt\\_00797\]](#page-56-3) [\[PRS\\_Dlt\\_00798\]](#page-57-0) [\[PRS\\_Dlt\\_00799\]](#page-57-1) [\[PRS\\_Dlt\\_00800\]](#page-58-1) [\[PRS\\_Dlt\\_00801\]](#page-58-2) [\[PRS\\_Dlt\\_00802\]](#page-58-3) [\[PRS\\_Dlt\\_00803\]](#page-58-0) [\[PRS\\_Dlt\\_01000\]](#page-20-4) [\[PRS\\_Dlt\\_01001\]](#page-20-3) [\[PRS\\_Dlt\\_01002\]](#page-21-0) [\[PRS\\_Dlt\\_01003\]](#page-21-1) [\[PRS\\_Dlt\\_01004\]](#page-21-2) [\[PRS\\_Dlt\\_01005\]](#page-22-1) [\[PRS\\_Dlt\\_01006\]](#page-22-2) [\[PRS\\_Dlt\\_01007\]](#page-22-3) [\[PRS\\_Dlt\\_01008\]](#page-22-4) [\[PRS\\_Dlt\\_01009\]](#page-23-0) [\[PRS\\_Dlt\\_01010\]](#page-23-1)

4

[\[PRS\\_Dlt\\_01013\]](#page-30-2) Format of ns-Timestamp for ECUs without a synchronized time base

[\[PRS\\_Dlt\\_01025\]](#page-36-4) Possibility to send the source file identifier and the source line number

[\[PRS\\_Dlt\\_01035\]](#page-39-3) Possibility to add a privacy level for the containing Log and Trace message

[\[PRS\\_Dlt\\_01041\]](#page-72-2) Avoid overlapping requests or responses for a single Service ID

[\[PRS\\_Dlt\\_01045\]](#page-40-2) Content of the Segmentation-Information in the Extension Header [\[PRS\\_Dlt\\_01046\]](#page-41-0) FrameType sequence for transmission of a Segmented Message

5

111 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

Content in the Extension Header for the source file identifier and the source

**Number Heading**

[\[PRS\\_Dlt\\_01012\]](#page-30-1) Format of ns-Timestamp

[\[PRS\\_Dlt\\_01014\]](#page-30-3) Substance of the ns-Timestamp

[\[PRS\\_Dlt\\_01017\]](#page-34-3) Possibility to send the ECU ID

[\[PRS\\_Dlt\\_01018\]](#page-34-4) Length information [\[PRS\\_Dlt\\_01019\]](#page-34-5) ECU ID format

[\[PRS\\_Dlt\\_01015\]](#page-32-0) Locate Extension Header after Base Header [\[PRS\\_Dlt\\_01016\]](#page-32-1) Sequence of the fields in the Extension Header

[\[PRS\\_Dlt\\_01021\]](#page-35-0) Sequence of Application ID and Context ID

[\[PRS\\_Dlt\\_01023\]](#page-35-2) Application ID and Context ID format

line number [\[PRS\\_Dlt\\_01027\]](#page-37-1) Definition of the length information

[\[PRS\\_Dlt\\_01029\]](#page-37-3) Substance of the source file identifier

[\[PRS\\_Dlt\\_01031\]](#page-38-1) Possibility to send tags for filtering purposes

[\[PRS\\_Dlt\\_01033\]](#page-38-3) Definition of the length information for each tag

[\[PRS\\_Dlt\\_01028\]](#page-37-2) Source file identifier format

[\[PRS\\_Dlt\\_01030\]](#page-38-4) Source Line Number format

[\[PRS\\_Dlt\\_01036\]](#page-39-4) Format of the Privacy Level

[\[PRS\\_Dlt\\_01048\]](#page-41-1) Aborting the sequence

[\[PRS\\_Dlt\\_01040\]](#page-72-1) Usage of NOAR in Control Messages

[\[PRS\\_Dlt\\_01042\]](#page-73-1) Order of request execution and response [\[PRS\\_Dlt\\_01043\]](#page-40-0) Criteria to use Message Segmentation [\[PRS\\_Dlt\\_01044\]](#page-40-1) Indication of Message Segmentation

[\[PRS\\_Dlt\\_01049\]](#page-41-2) Content of the "TotalLength" information

[\[PRS\\_Dlt\\_01034\]](#page-39-2) Tag name format

[\[PRS\\_Dlt\\_01032\]](#page-38-2) Definition of the Number of tags

[\[PRS\\_Dlt\\_01020\]](#page-34-2) Possibility to send the Application ID and Context ID

[\[PRS\\_Dlt\\_01022\]](#page-35-1) Length information of Application ID and Context ID

[\[PRS\\_Dlt\\_01011\]](#page-23-2)

[\[PRS\\_Dlt\\_01024\]](#page-36-3)

[\[PRS\\_Dlt\\_01026\]](#page-37-0)

[\[PRS\\_Dlt\\_01037\]](#page-45-1) [\[PRS\\_Dlt\\_01038\]](#page-52-2) [\[PRS\\_Dlt\\_01039\]](#page-52-3)

4

**Table A.1: Added Specification Items in R23-11**

<span id="page-111-2"></span>**A.2 Change History of this document according to AUTOSAR Re-**

112 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

[\[PRS\\_Dlt\\_01050\]](#page-41-3) Usage of the segmentation "SequenceCounter"

[\[PRS\\_Dlt\\_01051\]](#page-42-4) Transfer of Payload data blocks

[\[PRS\\_Dlt\\_01062\]](#page-43-3) AUTOSAR Message ID range

<span id="page-111-0"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-111-1"></span>**A.1.3 Deleted Specification Items in R23-11**

<span id="page-111-3"></span>**A.2.1 Added Specification Items in R24-11**

**lease R24-11**

[\[PRS\\_Dlt\\_01053\]](#page-43-2) Vendor-defined Message ID range

**Number Heading**

[\[PRS\\_Dlt\\_01057\]](#page-73-2) SetLogLevelLong

[\[PRS\\_Dlt\\_01052\]](#page-44-1)

[\[PRS\\_Dlt\\_01054\]](#page-35-3) [\[PRS\\_Dlt\\_01055\]](#page-35-4) [\[PRS\\_Dlt\\_01056\]](#page-35-5)

[\[PRS\\_Dlt\\_01058\]](#page-76-0) [\[PRS\\_Dlt\\_01059\]](#page-78-0) [\[PRS\\_Dlt\\_01060\]](#page-86-2) [\[PRS\\_Dlt\\_01061\]](#page-88-0)

none

none

none

<span id="page-112-0"></span>**A.2.2 Changed Specification Items in R24-11**

**Table A.2: Changed Specification Items in R24-11**

113 of 113 Document ID 787: AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

**Number Heading**

[\[PRS\\_Dlt\\_01054\]](#page-35-3) Context ID Prefix

<span id="page-112-1"></span>**A.2.3 Deleted Specification Items in R24-11**

[\[PRS\\_Dlt\\_00134\]](#page-44-0) [\[PRS\\_Dlt\\_00352\]](#page-43-1) [\[PRS\\_Dlt\\_00353\]](#page-43-0) [\[PRS\\_Dlt\\_00378\]](#page-46-3) [\[PRS\\_Dlt\\_01037\]](#page-45-1)

none