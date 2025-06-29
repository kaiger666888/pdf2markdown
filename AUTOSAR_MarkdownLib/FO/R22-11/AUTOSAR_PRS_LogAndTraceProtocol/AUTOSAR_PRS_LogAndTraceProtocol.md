Context IDs for the framework

Optional fragmentation (segmentation)

Support of long Appl-IDs and Context-

 Add support for specific format and precision coding (TYFM & TYPR). Fix "RestoreToFactoryDefault()" to "ResetToFactoryDefault()" and fixes in response parameter of "GetLogInfo()".

Introduction of v2 of the protocol.

Reworked Use Case diagrams

IDs of arbitrary length

non-verbose mode

arguments

requirements

Editorial changes

to published

No content changes

Editorial changes

 Non-VerboseMessage-format-ARXML is now in TPS\_LogAndTrace\_Extract.

 Restructured document for better differentiation between verbose and

Improved definition of "first" DLT

Fixed contradicting message counter

 Added Proposal Usage of LogLevels Added Recommendation to transmit

Changed Document Status from Final

LT Command SyncTimeStamp added

1 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Document Title** Log and Trace Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R22-11

**Date Release Changed by Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 787

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2019-03-29 1.5.1 AUTOSAR

2018-10-31 1.5.0 AUTOSAR

Specification

**Document Change History**

reserved

IDs added

header allowed

requirements and requirements tracing

Added requirement for the header

**Document Change History**

No content changes

No content changes

Enhanced formal quality of

format (Big-endian)

Initial Release

**Date Release Changed by Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-03-29 1.4.0 AUTOSAR

2017-12-08 1.3.0 AUTOSAR

2017-10-27 1.2.0 AUTOSAR

2017-03-31 1.1.0 AUTOSAR

2016-11-30 1.0.0 AUTOSAR

2 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

3 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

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

<span id="page-5-0"></span>**1 Introduction and overview**

the AUTOSAR Protocol Dlt.

communications bus.

communications bus.

This protocol specification defines the format, message sequences and semantics of

The protocol allows sending Diagnostic, Log and Trace information onto the

Therefore, the Dlt module collects debug information from applications or other software modules, adds metadata to the debug information, and sends it to the

In addition, the Dlt Protocol allows filtering of debug information depending on the severity level, e.g. "fatal", "error" or "information". This filter can be modified during runtime via Dlt Control Messages sent by an external Logging Tool to the Dlt module.

It is also possible to directly inform applications about the new filter level to only generate debug information especially for this selected severity level, assign messages to another communications bus at runtime, or to store the modified Dlt

Application Application Application

*Logging Information Logging Information*

Middleware

Communications Bus Communications Bus

*Figure 2 – Location of the Dlt Protocol*

While the version "1" of the protocol still keeps its validity (look up [2], Log and Trace Protocol Specification from R20-11), version "2" of the protocol, as specified in this

document, increases flexibility for the required use cases and introduces new features, which can't be anymore added to the previous protocol version in a

/ "SyncTimeStamp" is no more needed and got removed.

SW module

configuration non-volatile (if supported by hardware).

Dlt module

backward-compatible way. These are:

Tags for message filtering and Privacy Flags.

filter

6 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

 Improved Timestamp with a nanosecond resolution and a possible time span of thousands of years. In connection with that, the ServiceID / command 0x24

Long IDs for ECU, Application and Context names are now already supported

The same applies for a possible source file name and line number information.

The used "flag-length-value" approach leaves room for future extensions of the

Additionally, strings in the Log and Trace message do not need any more a null-

The Dlt protocol can be used at the ECU development phase to log and store debug

It is intended to use the Dlt Protocol at the development phase of an ECU. It is assumed to use an external logging and tracing tool to store the debug information

This logging and tracing tool is also needed to modify the filter setting at runtime if

It is highly recommended to deactivate the Dlt functionality after the development phase is over. In particular, the Injection-Feature should be deactivated in any case!

The Dlt Protocol is designed to work "connectionless". This means that no external communication or other stimulation is needed to use the Dlt protocol. See also [1];

Although there is no need to connect an external logging tool, it makes sense having one, which stores and interprets the received debug messages. This device can also be used to generate Dlt Control Messages to influence the ECU, like modifying the

filter setting (i.e. change the severity level of the debug information).

The activation and deactivation of the Dlt functionality should be done using a

<span id="page-6-2"></span>wanted, or to store the current Dlt configuration of the ECU persistently.

in the header section of the Log and Trace message.

protocol without breaking the compatibility with current features.

termination, since the length value for a string is already enough.

<span id="page-6-0"></span>**1.1 Purpose**

generated by the ECU.

<span id="page-6-3"></span>security mechanism.

information externally on a logging device.

<span id="page-6-1"></span>**1.2 Applicability of the protocol**

**1.2.1 Safety and security considerations**

**1.2.2 Constraints and assumptions**

7 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-7-0"></span>**1.2.3 Limitations**

www.iso.org

Dlt module.

8 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

The available (free) bandwidth of the communications bus should be taken into

[1] ISO/IEC 7498-1:1994 Information technology - Open Systems Interconnection -

To transmit Dlt messages, the applications need to know whether to send the Dlt

In addition, the applications may offer the possibility to get informed about a filter setting change. For this purpose, the applications should register themselves at the

<span id="page-7-1"></span>consideration to not influence the regular communication too much.

AUTOSAR\_PRS\_LogAndTraceProtocol from release R20-11

Basic Reference Model: The Basic Model - Part 1

[2] Log and Trace Protocol Specification v.1

[3] AUTOSAR Log And Trace Extract Template AUTOSAR\_TPS\_LogAndTraceExtract

<span id="page-7-2"></span>**1.4 Dependencies to the Application Layer** 

messages using the verbose or non-verbose mode.

**1.3 Dependencies to other protocol layers and documents**

<span id="page-8-0"></span>**2 Use Cases**

ECU which implements the Dlt Protocol.

**2.1.1 Usage example: General logging with Dlt**

9 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Figure 3: General logging with Dlt**

(2) The log message is either filtered or a Dlt message is created by the Dlt module

(1) An application/SW-C is providing a log message to the Dlt module.

(3) The Dlt module sends the Dlt message to the communications bus.

which implements the Dlt Protocol. (Depending on log level.)

(4) An external client receives and stores the Dlt message.

This chapter describes the use cases which can be realized by an environment of an

Although the Dlt protocol is bus agnostic, it is recommended to use communications

<span id="page-8-1"></span>busses with higher bandwidth like Ethernet. Nonetheless it is not limited to it.

<span id="page-9-0"></span>**2.1.2 Usage example: Tracing of VFB**

generating the trace message.

the implemented Dlt communication module interface.

(4) An external client receives and stores the trace messages.

10 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Figure 4: Tracing of VFB**

(1) Middleware calls the macro provided by Dlt module which calls the Dlt API

(3) The Dlt communication module forwards the trace message to the network.

(2) The Dlt module which implements the Dlt Protocol sends the trace message to

<span id="page-10-0"></span>**2.1.3 Usage example: Runtime configuration of Dlt**

11 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Figure 5: Runtime configuration of Dlt**

(1) An external client sets the log and trace level and sends the changes to the Dlt

(3) The Dlt module adapts its configuration of filter settings accordingly. (4) The Dlt module informs the application about the new log level.

(2) Via a Dlt control message the change is sent to the Dlt module which implements

module which implements the Dlt protocol.

the Dlt protocol.

<span id="page-11-0"></span>**2.1.4 Usage example: Non-verbose mode** 

variables on the communications bus.

values.

To reduce the amount of traffic on the bus, it can be avoided to send meta data about

Instead, an external file holds the information how the payload shall be interpreted. The external Dlt client merges and stores these meta data with the received parameter

12 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Figure 6: Logging in non-verbose mode**

(1) An application/SW-C is providing non-verbose logging data to the Dlt module.

(3) The Dlt module sends the Dlt message to the communications bus. (4) An external client fetches meta information from an external file.

(2) The Dlt module filters and generates the Dlt message.

(5) The merged information is stored by an external client.

PRS\_Dlt\_00120, PRS\_Dlt\_00126, PRS\_Dlt\_00135, PRS\_Dlt\_00292, PRS\_Dlt\_00320, PRS\_Dlt\_00324, PRS\_Dlt\_00325, PRS\_Dlt\_00326, PRS\_Dlt\_00404, PRS\_Dlt\_00405, PRS\_Dlt\_00427, PRS\_Dlt\_00614, PRS\_Dlt\_00618, PRS\_Dlt\_00619, PRS\_Dlt\_00620, PRS\_Dlt\_00621, PRS\_Dlt\_00622, PRS\_Dlt\_00641, PRS\_Dlt\_01001, PRS\_Dlt\_01002, PRS\_Dlt\_01003, PRS\_Dlt\_01004, PRS\_Dlt\_01005, PRS\_Dlt\_01006, PRS\_Dlt\_01007, PRS\_Dlt\_01008, PRS\_Dlt\_01009, PRS\_Dlt\_01010, PRS\_Dlt\_01011, PRS\_Dlt\_01015,

PRS\_Dlt\_00314, PRS\_Dlt\_00315, PRS\_Dlt\_00409, PRS\_Dlt\_01000, PRS\_Dlt\_01001, PRS\_Dlt\_01002, PRS\_Dlt\_01003, PRS\_Dlt\_01004, PRS\_Dlt\_01005, PRS\_Dlt\_01043, PRS\_Dlt\_01044, PRS\_Dlt\_01045, PRS\_Dlt\_01046, PRS\_Dlt\_01048, PRS\_Dlt\_01049,

PRS\_Dlt\_01004, PRS\_Dlt\_01012, PRS\_Dlt\_01013,

PRS\_Dlt\_00105, PRS\_Dlt\_00106, PRS\_Dlt\_00319, PRS\_Dlt\_00613, PRS\_Dlt\_01046, PRS\_Dlt\_01048,

PRS\_Dlt\_01020, PRS\_Dlt\_01021, PRS\_Dlt\_01022, PRS\_Dlt\_01023, PRS\_Dlt\_01031, PRS\_Dlt\_01032, PRS\_Dlt\_01033, PRS\_Dlt\_01034, PRS\_Dlt\_01035,

PRS\_Dlt\_01017, PRS\_Dlt\_01018, PRS\_Dlt\_01019

PRS\_Dlt\_00134, PRS\_Dlt\_00314, PRS\_Dlt\_00315, PRS\_Dlt\_00353, PRS\_Dlt\_00378, PRS\_Dlt\_00409, PRS\_Dlt\_00459, PRS\_Dlt\_01037, PRS\_Dlt\_01052

PRS\_Dlt\_00156, PRS\_Dlt\_00157, PRS\_Dlt\_00373, PRS\_Dlt\_00410, PRS\_Dlt\_00420, PRS\_Dlt\_00782,

PRS\_Dlt\_01050, PRS\_Dlt\_01051

PRS\_Dlt\_00322, PRS\_Dlt\_01024

<span id="page-12-0"></span>**3 Requirements traceability**

RS\_LT\_00002 All log and trace messages

storage format.

RS\_LT\_00013 The transmitted data shall be packetized.

RS\_LT\_00014 The transport format shall be binary.

RS\_LT\_00016 The format shall deal with

RS\_LT\_00018 A global message counter

RS\_LT\_00020 The log and trace message

message.

RS\_LT\_00021 There shall be a logical

RS\_LT\_00022 Each ECU shall have its unique ECU ID.

RS\_LT\_00024 It shall be possible to

RS\_LT\_00025 It shall be possible to

RS\_LT\_00023 The payload shall transport

raw format.

trace message.

RS\_LT\_00017 Each log and trace

Big and Little Endianess.

message shall contain a timestamp, which will be added to the message during reception of the message in the LT module.

shall be implemented, to detect messages loss.

shall contain a parameter, which represents the source

grouping for log messages by using different identifiers.

the parameters of a log and

transmit the parameters in a

transmit ASCII text in log or

of the log and trace

sent by an ECU shall have a standardized transmission format and a standardized

**Requirement Description Satisfied by**

PRS\_Dlt\_01016

PRS\_Dlt\_00378

PRS\_Dlt\_01000

PRS\_Dlt\_01014

PRS\_Dlt\_01050

PRS\_Dlt\_01036

PRS\_Dlt\_00126

13 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

PRS\_Dlt\_00790, PRS\_Dlt\_00791, PRS\_Dlt\_00793, PRS\_Dlt\_00794, PRS\_Dlt\_00803, PRS\_Dlt\_01038,

PRS\_Dlt\_00134, PRS\_Dlt\_00353, PRS\_Dlt\_01037,

PRS\_Dlt\_00187, PRS\_Dlt\_00194, PRS\_Dlt\_00195, PRS\_Dlt\_00196, PRS\_Dlt\_00197, PRS\_Dlt\_00198, PRS\_Dlt\_00199, PRS\_Dlt\_00200, PRS\_Dlt\_00217, PRS\_Dlt\_00218, PRS\_Dlt\_00219, PRS\_Dlt\_00220, PRS\_Dlt\_00380, PRS\_Dlt\_00381, PRS\_Dlt\_00383, PRS\_Dlt\_00393, PRS\_Dlt\_00494, PRS\_Dlt\_00502, PRS\_Dlt\_00635, PRS\_Dlt\_00637, PRS\_Dlt\_00638, PRS\_Dlt\_00639, PRS\_Dlt\_00640, PRS\_Dlt\_00642, PRS\_Dlt\_00644, PRS\_Dlt\_00650, PRS\_Dlt\_01040, PRS\_Dlt\_01041, PRS\_Dlt\_01042, PRS\_Dlt\_01057, PRS\_Dlt\_01058, PRS\_Dlt\_01059, PRS\_Dlt\_01060,

PRS\_Dlt\_00648, PRS\_Dlt\_00649, PRS\_Dlt\_00769

PRS\_Dlt\_00135, PRS\_Dlt\_00139, PRS\_Dlt\_00145, PRS\_Dlt\_00147, PRS\_Dlt\_00148, PRS\_Dlt\_00149, PRS\_Dlt\_00150, PRS\_Dlt\_00152, PRS\_Dlt\_00153, PRS\_Dlt\_00160, PRS\_Dlt\_00161, PRS\_Dlt\_00169, PRS\_Dlt\_00170, PRS\_Dlt\_00172, PRS\_Dlt\_00173, PRS\_Dlt\_00175, PRS\_Dlt\_00176, PRS\_Dlt\_00177, PRS\_Dlt\_00354, PRS\_Dlt\_00355, PRS\_Dlt\_00356, PRS\_Dlt\_00357, PRS\_Dlt\_00358, PRS\_Dlt\_00362, PRS\_Dlt\_00363, PRS\_Dlt\_00364, PRS\_Dlt\_00369, PRS\_Dlt\_00370, PRS\_Dlt\_00371, PRS\_Dlt\_00372, PRS\_Dlt\_00374, PRS\_Dlt\_00375, PRS\_Dlt\_00385, PRS\_Dlt\_00386, PRS\_Dlt\_00387, PRS\_Dlt\_00388, PRS\_Dlt\_00389, PRS\_Dlt\_00390, PRS\_Dlt\_00412,

trace messages. PRS\_Dlt\_00783, PRS\_Dlt\_00786, PRS\_Dlt\_00787,

PRS\_Dlt\_00352, PRS\_Dlt\_00624

PRS\_Dlt\_01039

PRS\_Dlt\_01052

PRS\_Dlt\_00651

PRS\_Dlt\_01061

PRS\_Dlt\_00197

PRS\_Dlt\_00199

PRS\_Dlt\_00205

RS\_LT\_00026 The data in non-verbose

RS\_LT\_00027 Each message in non-

RS\_LT\_00030 Logging shall be able to

events.

RS\_LT\_00032 A protocol shall be

ECU.

RS\_LT\_00033 A list of all log and trace

client.

locally.

RS\_LT\_00039 The LT shall provide the

possibility to store configuration data in a

persistent way.

RS\_LT\_00040 The LT component shall be

messages.

RS\_LT\_00044 Logging shall be able to

RS\_LT\_00037 There shall be a buffer to

an extra file.

mode shall be described by

verbose mode shall have a

significant for identifying the

unique Message ID

source of the tracing.

monitor and shape the amount of LT log and trace

implemented to be able to set and query the trace status and log levels of log and trace sources of each

sources of an ECU shall be accessible from the external

store log and trace message

able to filter log and trace

handle raw buffer content as

logging information.

14 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

PRS\_Dlt\_00414, PRS\_Dlt\_00422, PRS\_Dlt\_00423, PRS\_Dlt\_00459, PRS\_Dlt\_00625, PRS\_Dlt\_00626, PRS\_Dlt\_00791, PRS\_Dlt\_00794, PRS\_Dlt\_00803

PRS\_Dlt\_00782, PRS\_Dlt\_00783, PRS\_Dlt\_00784, PRS\_Dlt\_00785, PRS\_Dlt\_00786, PRS\_Dlt\_00787, PRS\_Dlt\_00788, PRS\_Dlt\_00789, PRS\_Dlt\_00790, PRS\_Dlt\_00791, PRS\_Dlt\_00792, PRS\_Dlt\_00793, PRS\_Dlt\_00794, PRS\_Dlt\_00795, PRS\_Dlt\_00796, PRS\_Dlt\_00797, PRS\_Dlt\_00798, PRS\_Dlt\_00799, PRS\_Dlt\_00800, PRS\_Dlt\_00801, PRS\_Dlt\_00802, PRS\_Dlt\_00803, PRS\_Dlt\_01025, PRS\_Dlt\_01026, PRS\_Dlt\_01027, PRS\_Dlt\_01028, PRS\_Dlt\_01029,

PRS\_Dlt\_01053, PRS\_Dlt\_01054, PRS\_Dlt\_01055,

PRS\_Dlt\_01056, PRS\_Dlt\_01062

PRS\_Dlt\_01030

RS\_LT\_00056 There shall be the possibility

description).

RS\_LT\_00058 AUTOSAR Log and Trace

logging.

to transmit the parameters with additional information about themselves (self-

shall support harmonized

15 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-15-0"></span>**4 Acronyms and abbreviations**

*Abbreviation / Acronym Description* APID Application ID CNTI Content information

CTID Context ID

HTYP Header Type

TMSP Timestamp VERB Verbose

VERS Version Number

WSID With Session ID WSGM With Segmentation

WTGS With Tags

WEID With ECU ID WPVL With Privacy Level

WACID With App- and Context ID

WSFLN With Source File Name and Line Number

MCNT Message Counter MSID Message ID MSIN Message Info MSTP Message Type MTIN Message Type Info NOAR Number of Arguments

Dlt Diagnostic Log and Trace

LEN Overall Message Length

16 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

A log and trace message contains all data and options to describe a log and trace event in a software. The log and trace message consists of a

SW-C / application is instantiated several times, a session for each

application. It identifies the SW-C / application that log and trace message

 Each Application ID can own several Context IDs. Context IDs are grouped by Application IDs.

 Context IDs shall be unique within an Application ID. The source of a log and trace message is identified using

the tuple "Application ID" and "Context ID".

by the message itself. A Message ID identifies a log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used for characterizing the payload of a message. A Message ID is statically fixed at development or configuration time and is

characters. Its length is either predefined by this document here, or there is a length specifier in front of it. The string contains only the character data for the text it represents without a special terminating item like the NUL-

Possible users are Applications, RTE or other software modules

<span id="page-16-0"></span>**4.1 Term and definition**

*Term Description:*

header and payload.

changes.

originates.

character (\0).

Dlt User A Dlt User represents the source of a generated Dlt message.

(e.g. "ABS0" or "InstrumentCluster").

Log Message A Log Message contains debug information like state changes or value

Trace Message A Trace messages contains information, which has passed via the VFB. ECU ID The ECU ID is the name of an ECU, composed by 8-bit ASCII characters

Session A session is the logical entity of the source of log or trace messages. If a

Application ID Application ID is the name (or the abbreviation of it) of a SW-C /

generated by a SW-C / application. The following rules apply:

instance with a globally unique session ID is used. Session ID The Session ID is the identification number of a log or trace session

Context ID Context ID is a user defined ID to group Log and Trace Messages

8-bit ASCII characters compose the Context ID.

Message ID Messaged ID is the ID to characterize the information, which is transported

used in conjunction with the "Non-Verbose Mode" (see later).

Log level A log level defines a classification for the severity grade of a Log Message.

Trace status The trace status provides information if a trace message should be sent. Log Channel A physical Communications Bus which is used to transmit Dlt messages.

External client The external client is a tool to control, monitor and store the log/trace information provided by the ECUs using the Dlt module.

string For the Log and Trace Protocol a "string" defines a sequence of

Log and trace message

17 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Verbose Mode When the Dlt module is sending out Log and Trace information onto the

on;

its content.

a Verbose Mode message.

Non-Verbose

Mode

communication channel, the sent data message contains also predefined, static data elements like names, units, format information, length and so

To reduce the network load on the communication channel, the Log and Trace data message contains as little of such metadata as possible. One of them is the Message-ID, which uniquely identifies this message and all of

All the above mentioned meta-data is handed over to the receiver via a separate extract file: together with the Message-ID, the receiver of a Non-Verbose Mode message can reassemble the complete content, like sent in

18 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-18-0"></span>**5 Protocol specification**

<span id="page-18-1"></span>**5.1 Message format**

Base Header Extension Header

**5.1.1 Base Header**

Description:

the following order:

⌋(RS\_LT\_00002, RS\_LT\_00013)

Header Type

Byte position: **0 1 2 3** 4 5 6 (7)

segment.

19 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

The following fields of the Base Header are only contained if certain conditions are

For both, debug data and control information, the same Dlt message format is used.

It consists of a "Base Header", an optional "Extension Header", and a Payload

(optional) **Payload**

*Figure 6 - Dlt message format*

**[PRS\_Dlt\_01000]** ⌈The "Base Header" and the "Extension Header" shall always use

the network byte order.⌋ ( RS\_LT\_00016,RS\_LT\_00013)

Message Counter

 Byte 4: MCNT (Message Counter) Byte 5 – 6: LEN (Message Length)

met. The conditions are defined later in this sub-chapter.

Message Length

Message Info *(c)*

Short Name: **HTYP2** MCNT LEN MSIN NOAR TMSP2 MSID

Length in byte: **4** 1 2 1 1 4 5 4

Byte 0 – 3: HTYP2 (Header Type for protocol version "2")

Number of

arguments *(c)*

*Figure 7 - Base Header; (c): conditional*

**[PRS\_Dlt\_01001]** ⌈The Base Header shall always consist of the following fields in

*Nanoseconds* 

*part of TMSP2*

Timestamp *(c)*

*Seconds part of* 

*TMSP2*

Message ID *(c)*

<span id="page-18-2"></span>Note: "Network Byte Order" equals "Big Endian".

**[PRS\_Dlt\_01002]** ⌈In addition, the Base Header shall also conditionally consist of the

Each element shall be added after the last existing element in the Base Header.

Note: Since the above elements are conditional, an absolute byte position can't be given here, as they may shift due to the activation/deactivation of those conditional

**[PRS\_Dlt\_01003]** ⌈If the Log and Trace message is a Data Message in Verbose

arguments) shall be added to the Base Header.⌋ (RS\_LT\_00002, RS\_LT\_00013)

Note: The information, whether the Log and Trace message is a Data Message in Verbose or Non-Verbose Mode or a Control Message, is located in the HTYP2 – field sub-element "CNTI" (Content Info); see the following subchapter for more details.

**[PRS\_Dlt\_01004]** ⌈If the Log and Trace message is a Data Message (Verbose Mode

or Non-Verbose Mode), the TMSP2 (Timestamp) with a nanosecond resolution shall

The "Header Type"-field for protocol version '2' (HTYP2) contains general information

Except for the three bits "Version Number" information, all other flags are used to

"**conditional**" means, the required usage is specified in this document.

indicate conditional or optional later content in this Log and Trace message.

"**optional**" means, the usage is application specific.

be added to the Base Header.⌋ (RS\_LT\_00002, RS\_LT\_00013, RS\_LT\_00017)

**[PRS\_Dlt\_01005]** ⌈If the Log and Trace message is a Non-Verbose Mode Data

Message, the MSID (Message ID) shall be added to the Base Header.⌋

Mode or a Control Message, the MSIN (Message Info) and NOAR (Number of

 MSIN (Message Info) length; 1 byte; NOAR (Number of arguments) length; 1 byte; TMSP2 (Timestamp version "2") length; 9 bytes; MSID (Message ID) length; 4 bytes;

There shall be no gap in between.⌋ (RS\_LT\_00002, RS\_LT\_00013)

following fields in the following order:

fields (see above).

(RS\_LT\_00002, RS\_LT\_00013)

about the Log and Trace message.

Log and Trace message.⌋ (RS\_LT\_00002)

**5.1.1.1 Header Type** 

In this context here,

20 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_01006]** ⌈The Header Type - field (HTYP2) shall be the first element of any

21 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_01010]** ⌈The "VERS"-bits (Version Number; bits 5 – 7 in HTYP2) shall be

defined by AUTOSAR. The version number valid for this specification release is "2".⌋

a 3-bit unsigned integer and shall contain the Log and Trace protocol version as

Note: The "VERS"-bits are located at the same position like in version "1" of the protocol. Therefore the receivers can always distinguish the protocol versions.

**[PRS\_Dlt\_01007]** ⌈The size of the Header Type - field (HTYP2) shall be 32 bit.⌋

Bit 8: WSFLN (With Source File Name and Line Number)

Bit 12 - 31: reserved (reserved by AUTOSAR for future usage)

Byte Bit 7 6 5 4 3 2 1 0 0 **VERS WSID WACID WEID CNTI**

1 reserved reserved reserved reserved **WSGM WPVL WTGS WSFLN** 2 reserved reserved reserved reserved reserved reserved reserved reserved 3 reserved reserved reserved reserved reserved reserved reserved reserved

*Figure 8 - Encoding of Header Type*

**[PRS\_Dlt\_01009]** ⌈The two "CNTI"-bits (Content Info; bits 0 – 1 in HTYP2) shall be a

2-bit unsigned integer and shall be encoded in the following way:

 0x0: Verbose Mode Data Message; 0x1: Non-Verbose Mode Data Message;

0x2: Control Message;

0x3: reserved;

⌋(RS\_LT\_00002)

(RS\_LT\_00002)

**Header Type (HTYP2)**

**[PRS\_Dlt\_01008]** ⌈The Header Type (HTYP2) shall contain the following information

(RS\_LT\_00002)

⌋(RS\_LT\_00002)

and shall be encoded in the following way:

Bit 0 – 1: CNTI (Content Information)

Bit 3: WACID (With App- and Context ID)

Bit 2: WEID (With ECU ID)

Bit 9: WTGS (With Tags)

 Bit 4: WSID (With Session ID) Bit 5-7: VERS (Version Number)

 Bit 10: WPVL (With Privacy Level) Bit 11 WSGM (With Segmentation)

22 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_01011]** ⌈If one of the following bits are set, the "Extension Header" shall

Bit 8: WSFLN (With Source File Name and Line Number)

Note: The details about the "Extension Header" and the correlation with the above-

The Message Counter (MCNT) counts Dlt messages transmitted to a selected Log Channel. Each Log Channel needs to maintain its own Message Counter. On the receiver side, the Message Counter value can be evaluated to identify lost messages

**[PRS\_Dlt\_00319]** ⌈The Message Counter is an unsigned 8-bit (0-255) integer. ⌋

**[PRS\_Dlt\_00613]** ⌈After initialization of the Dlt module, the Message Counter

message that is transmitted to assigned LogChannel.⌋ (RS\_LT\_00018)

**[PRS\_Dlt\_00105]** ⌈The Message Counter shall be incremented by one for each Dlt

**[PRS\_Dlt\_00320]** ⌈The Message Length (LEN) field for the complete Log and Trace message in the Base Header shall be a 16-bit unsigned integer.⌋ (RS\_LT\_00002)

**[PRS\_Dlt\_00614]** ⌈The Message Length (LEN) field in the Base Header shall be set to the overall length in bytes of the complete Log and Trace message, which is the

**[PRS\_Dlt\_00106]** ⌈If the Message Counter reaches 255, the counter shall wrap around and start with the value '0' at the next Log and Trace message to be

Also, the bits 12 – 31 (currently "reserved by AUTOSAR for future usage") are

be added after the "Base Header":

⌋(RS\_LT\_00002)

to a certain level.

(RS\_LT\_00018)

**5.1.1.2 Message Counter** 

transmitted.⌋ (RS\_LT\_00018)

**5.1.1.3 Message Length**

sum of:

⌋ (RS\_LT\_00002)

Bit 2: WEID (With ECU ID)

Bit 9: WTGS (With Tags)

mentioned bits are specified in a later subchapter.

(MCNT) shall be set to '0'. ⌋ (RS\_LT\_00018)

the length in bytes of the Base Header itself,

the length in bytes of the optional Payload.

the length in bytes of the optional Extension Header and

intended to require the "Extension Header" in the future.

Bit 4: WSID (With Session ID)

 Bit 10: WPVL (With Privacy Level) Bit 11: WSGM (With Segmentation)

Bit 3: WACID (With App- and Context ID)

Note: This Message Length (LEN) contains the length of a single simple

field (16bit): 65535.

⌋ (RS\_LT\_00002)

(RS\_LT\_00002)

⌋ (RS\_LT\_00002)

0x4 – 0x7: *Reserved*

values:

<span id="page-22-0"></span>**5.1.1.4 Conditional "Message Info"**

information in the following order:

Bit 0: reserved (reserved)

 Bit 1-3: MSTP (Message Type) Bit 4-7: MTIN (Message Type Info)

Byte **0**

LogAndTraceMessage and is independent from any segmentation functionality, as specified later on (compare chapter "5.1.2.7 Optional Message Segmentation").

Therefore, the upper limit of a single simple LogAndTraceMessage is either limited by the underlying communication protocol / -medium or by the max.value of the LEN

Like specified above (refer PRS\_Dlt\_01003), the MSIN (Message Info) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose Mode or a Control Message, otherwise the MSIN is not part of the Base Header.

Message Info (MSIN)

Name MTIN MSTP reserved Bit offset 7 6 5 4 3 2 1 0

*Figure 10 - Encoding of the Message Info field*

**[PRS\_Dlt\_00324]** ⌈ The Message Type (MSTP) shall be a 3-bit unsigned integer. ⌋

**[PRS\_Dlt\_00120]** ⌈The Message Type (MSTP) shall have one of the following

 0x0: DLT\_TYPE\_LOG (Dlt Log Message) 0x1: DLT\_TYPE\_APP\_TRACE (Dlt Trace Message) 0x2: DLT\_TYPE\_NW\_TRACE (Dlt Network Message) 0x3: DLT\_TYPE\_CONTROL (Dlt Control Message)

**[PRS\_Dlt\_00618]** ⌈The Message Info field (MSIN) shall contain the following

23 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

24 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

*Figure 11 - Dependency between the MSTP field and the MTIN field*

**[PRS\_Dlt\_00325]** ⌈The Message Type Info field (MTIN) shall be a 4-bit unsigned

 0x3: DLT\_LOG\_WARN (Correct behavior cannot be ensured) 0x4: DLT\_LOGINFO (Message of LogLevel type "Information") 0x5: DLT\_LOG\_DEBUG (Message of LogLevel type "Debug") 0x6: DLT\_LOG\_VERBOSE (Message of LogLevel type "Verbose")

**[PRS\_Dlt\_00619]** ⌈If the MSTP field is set to 0x0 (i.e. Dlt Log Message), the Message Type Info field (MTIN) shall have one of the following values with the

 0x1: DLT\_LOG\_FATAL (Fatal system error) 0x2: DLT\_LOG\_DLT\_ERROR (Application error)

integer. ⌋ (RS\_LT\_00002)

0x7 – 0xF: *Reserved*

following meaning:

⌋ (RS\_LT\_00002)

**[PRS\_Dlt\_00620]** ⌈If the MSTP field is set to 0x1 (i.e. Dlt Trace Message), the Message Type Info field (MTIN) shall have one of the following values with the

**[PRS\_Dlt\_00621]** ⌈If the MSTP field is set to 0x2 (i.e. Dlt Network Message), the Message Type Info field (MTIN) shall have one of the following values with the

 0x1: DLT\_NW\_TRACE\_IPC (Inter-Process-Communication) 0x2: DLT\_NW\_TRACE\_CAN (CAN Communications bus) 0x3: DLT\_NW\_TRACE\_FLEXRAY (FlexRay Communications bus) 0x4: DLT\_NW\_TRACE\_MOST (Most Communications bus) 0x5: DLT\_NW\_TRACE\_ETHERNET (Ethernet Communications bus) 0x6: DLT\_NW\_TRACE\_SOMEIP (Inter-SOME/IP Communication)

0x7-0xF: *User Defined* (User defined settings)

**[PRS\_Dlt\_00622]** ⌈If the MSTP field is set to 0x3 (i.e. Dlt Control Message), the Message Type Info field (MTIN) shall have one of the following values with the

 0x1: DLT\_CONTROL\_REQUEST (Request Control Message) 0x2: DLT\_CONTROL\_RESPONSE (Respond Control Message)

Like specified above (refer PRS\_Dlt\_01003), the NOAR (Number of Arguments) is added to the Base Header in case the Log and Trace message is a Data Message in Verbose Mode or a Control Message. Otherwise the NOAR is not part or the Base

Number of Arguments represents the number of consecutive parameters or the number of consecutive control commands in the payload segment of one Dlt

**[PRS\_Dlt\_00326]** ⌈ The Number of Arguments field (NOAR) shall be an 8-bit

 0x1: DLT\_TRACE\_VARIABLE (Value of variable) 0x2: DLT\_TRACE\_FUNCTION\_IN (Call of a function) 0x3: DLT\_TRACE\_FUNCTION\_OUT (Return of a function) 0x4: DLT\_TRACE\_STATE (State of a State Machine)

0x5: DLT\_TRACE\_VFB (RTE events)

following meaning:

⌋ (RS\_LT\_00002)

following meaning:

⌋ (RS\_LT\_00002)

following meaning:

⌋ (RS\_LT\_00002)

Header.

message.

0x3-0xF: *Reserved*

unsigned integer. ⌋ (RS\_LT\_00002)

**5.1.1.5 Conditional "Number of Arguments"**

0x6 – 0xF: *Reserved*

25 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00126]** ⌈ The Number of Arguments field (NOAR) shall contain the number of provided arguments or control commands within the payload. ⌋ (RS\_LT\_00002,

Like specified above (refer PRS\_Dlt\_01004), the TMSP2 (ns-Timestamp) is added to the Base Header in case the Log and Trace message is a Data (Verbose Mode or

The conditional Timestamp is used to add timing information on when a Dlt message

**[PRS\_Dlt\_01012] Format of ns-Timestamp** ⌈The length for the ns-timestamp shall

The lower 4 byte / uint32 shall be the nanoseconds part of the timestamp.

The upper 5 byte / 40 bits shall be the second's part of the timestamp.

derived from an absolute / global time that has a Synchronized Time Base.⌋

Invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF];

The time shall start from 1970-01-01, 00:00:00,00000, i.e. this timestamp shall be

**[PRS\_Dlt\_01013] Format of ns-Timestamp for ECUs without a synchronized** 

00:00:00,00000 time, the bit 31 in the nanoseconds field shall be set and the time

**time base** ⌈If a specific ECU can't provide an absolute time starting from 1970-01-01,

**[PRS\_Dlt\_01014] Substance of the ns-Timestamp** ⌈The ns-Timestamp value shall

hold the time at the moment an LT User calls the LT module and hands over its LT

Non-Verbose Mode), otherwise the TMSP2 is not part of the Base Header.

RS\_LT\_00024)

has been generated.

be 9 byte:

(RS\_LT\_00017)

Note:

**5.1.1.6 Conditional "ns-Timestamp"**

0 to 1.099.511.627.776s ~ 34.841 years 0 to 999999999ns [0x3B9A C9FF];

Bit 30 and 31 are reserved in this case.

content.⌋ (RS\_LT\_00017)

**5.1.1.7 Conditional "Message ID"**

shall start from the ECU startup.⌋ (RS\_LT\_00017)

26 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Like specified above (refer PRS\_Dlt\_01005), the MSID (Message ID) is added to the

Base Header in case the Log and Trace message is a Data Message in Non-

Verbose Mode, otherwise the MSID is not part of the Base Header.

**[PRS\_Dlt\_00624]** ⌈The Message ID shall be a 32-bit unsigned integer. ⌋

Note: More details can be found in subchapter *[5.1.3.1](#page-35-1)* [Payload in Non-Verbose](#page-35-1) 

The Extension Header contains additional data that facilitates the interpretation of the pure LT content. Thus, further properties of the LT content, such as the exact origin,

In case one of the following bits of the "HTYP2"-field in the Base Header are set to '1', additional information is transmitted which are defined in the Extension Header

All of its fields are optional and therefore the complete Extension Header is

 Whether a specific field needs to be added to the Extension Header is indicated by the above mentioned bits ("flags") from the "HTYP2"-field in the

The order of the fields in the Extension Header is defined by the order of the

A field consist of a length specifier and the value itself (there are a few

corresponding flags in the "HTYP2"-field from the Base Header.

Name Field 1(opt.) Field 2 (optional) Field <n> (opt.)

Short **FLD1 FLD2 FLD<n>**

Length **1 2 1 6 1 4**

**Extension Header schema**

Value FLD2

Len FLD<n> = 4

Value FLD<n>

Bit 8: WSFLN (With Source File Name and Line Number)

(RS\_LT\_00027)

**5.1.2 Extension Header** 

Bit 2: WEID (With ECU ID)

Bit 9: WTGS (With Tags)

Bit 4: WSID (With Session ID)

 Bit 10:WPVL (With Privacy Level) Bit 11:WSGM (With Segmentation)

Bit 3: WACID (With App- and Context ID)

The basic design principles for the Extension Header are:

are transmitted here.

optional.

Description for sub-elements

Base Header.

Len FLD1 = 2

Value FLD1

Len FLD2 = 6

exceptions to this).

<span id="page-26-0"></span>[Mode.](#page-35-1)

format:

27 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

*Figure 9 – Schema for the Extension Header*

The length information for a specific field can also be '0'. In this case, no field value is

In order to allow for future expansions of the Extension Header without breaking backward compatibility, all further fields in the future must start with a 1 byte length information. In this way, an implementation according to the current specification can always move from field to field (and thus finally also to the end of the header), even if

Future field elements in the Extension Header are enabled by using the reserved flags in the "HTYP2"-field from the Base Header: currently bits 12 – 31 (marked as

As a consequence for all new fields in the future / for all currently "reserved" flags: the number of flags in "HTYP2" which are set to "1" have to be equal with the number

**[PRS\_Dlt\_01015] Locate Extension Header after Base Header** ⌈If the Extension

**[PRS\_Dlt\_01016] Sequence of the fields in the Extension Header** ⌈The fields are

to be optionally added to the Extension Header depending on and in the sequence of

the corresponding flags in the "HTYP2"-field from the Base Header.⌋ (RS\_LT\_00002)

The Extension Header with all of its currently defined optional fields looks as follow:

2 ASCII characters for ECU-ID;

dyn1 + 2 ASCII characters for Application-ID;

dyn2 + 2 ASCII characters for Context-ID;

0 8bit length for ECU-ID; (number of bytes)

dyn1 8bit length for Application-ID; (number of bytes)

dyn2 8bit length for Context-ID; (number of bytes)

Session ID 32-bit unsigned integer

Line Number 32-bit unsigned integer

Header gets used, it shall be directly attached after the Base Header fields.⌋

provided and the field ends after the length byte.

it can't interpret all of the field values.

(RS\_LT\_00002)

ECU

APID

CTID

SEID

FINA

LINR

1

…dyn

dyn1 + 1

dyn1 + …

dyn2 + 1

dyn2 + …

dyn3

dyn3 + 1 dyn3 + 2 dyn3 + 3

dyn4 + 1

dyn4 + …

dyn5

dyn5 + 1 dyn5 + 2 dyn5 + 3

Extension Header

"reserved by AUTOSAR for future usage").

of length information added to the Extension Header.

28 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

dyn4 + 2 UTF-8 code units for the source file name;

dyn4 8bit length for the source file name; (number of UTF-8 code units)

8bit length for the name of Tag\_1; (number of bytes)

8bit length for the name of Tag\_2; (number of bytes)

8bit length for the name of Tag\_<n>; (number of bytes)

LastFrame: 0bit

32bit Con-Secutive Frame

dyn6 NOTG uint8 Number of Tags;

dyn6 + 3 ASCII characters for the name of Tag\_1;

dyn7 + 2 ASCII characters for the name of Tag\_2;

dyn8 + 2 ASCII characters for the name of Tag\_<n>;

dyn10 8bit length for Segmentation-Info; (number of bytes)

64bit Total Length;

dyn11 Length of <future\_field> dyn11 + 1 Value of <future\_field> ((Template for future extensions)) dyn11 + 2

The optional ECU ID is used to identify which ECU has sent a Log and Trace

message. Therefore, it is highly recommended that the ECU ID is unique within the

**[PRS\_Dlt\_01017] Possibility to send the ECU ID** ⌈If the bit 2 (WEID, "With ECU

length byte and the string value for the ECU ID, added to the Extension Header.⌋

ECU ID field and shall count the number of characters used for the ECU ID.⌋

ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the

**[PRS\_Dlt\_01018] Length information** ⌈The length byte shall be the first byte in the

*Figure 9 - Extended Header*

dyn10+1 8bit Frame Type :={FirstFrame, ConsecutiveFrame, Last Frame, AbortFrame}

Consecutive Frame

dyn10+3 -Reason

29 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

TAGS

SGMT

dyn6 + 1

dyn6 + 2

dyn6 + … dyn7

dyn7 + 1

dyn7 + … dyn8

dyn8 + 1

dyn8 + …

dyn10+2

dyn10+4 dyn10+5 dyn10+6 dyn10+7 dyn10+8 dyn10+9

dyn11 + …

**5.1.2.1 Optional ECU-ID**

vehicle.

(RS\_LT\_00022)

(RS\_LT\_00022)

Tag\_1

Tag\_2

Tag\_<n>

Frame Type Details (<n>bits)

PRLV Value of PrivacyLevel

First Frame AUTOSAR FO R22-11

AbortFrame 8bit Abort

30 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

identifier converted to a string as per PRS\_Dlt\_01056, followed by a vendor-defined

**[PRS\_Dlt\_01056]** ⌈16-bit vendor-IDs are converted to a 2-char ASCII string using

**[PRS\_Dlt\_01019] ECU ID format** ⌈The coding of the ECU ID shall contain only

Note: The string end is only given by the Length information for the ECU-ID.

The Application ID is an abbreviation of the application which generates the Dlt

The Context ID is a user defined ID to (logically) group Dlt messages generated by

**[PRS\_Dlt\_01020] Possibility to send the Application ID and Context ID** ⌈If the bit 3 (WACID, "With App- and Context ID") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the length bytes and the string values for the Application ID and the Context ID, added to the Extension Header.⌋ (RS\_LT\_00021)

**[PRS\_Dlt\_01021] Sequence of Application ID and Context ID** ⌈If the Application ID and the Context ID are added to the Extension Header, the Application ID field shall be the first and the Context ID field shall be the second.⌋ (RS\_LT\_00021)

**[PRS\_Dlt\_01022] Length information of Application ID and Context ID** ⌈For each of the two fields (Application ID and Context ID) the length byte shall be the first byte

in that ID field and shall count the number of characters used for that ID.⌋

terminating item like the NUL-character (\0).⌋ (RS\_LT\_00021)

**[PRS\_Dlt\_01023] Application ID and Context ID format** ⌈The coding of the

Application ID and Context ID shall contain only ASCII characters without a special

Note: The string ends for Application ID and Context ID are only given by the length

**[PRS\_Dlt\_01054]** ⌈ "#" (U+0023) as prefix of Context IDs shall be reserved for modelled Log and Trace messages standardized by AUTOSAR.⌋ (RS\_LT\_00058)

**[PRS\_Dlt\_01055]** ⌈ Context IDs for Log and Trace messages defined by stack vendors shall have a "+" (U+002B) prefix, followed by the vendor's numerical

**5.1.2.2 Optional Application ID and Context ID**

end.⌋ (RS\_LT\_00022)

message.

an application.

(RS\_LT\_00021)

specification which precedes each.

remainder.⌋ (RS\_LT\_00058)

Base62 encoding using the string

ASCII characters without a special terminating item like the NUL-character (\0) at the

"0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

Example: Using the Vendor ID 0x07bb, the context ID starts with the string "+Vv" with

Note: The highest Vendor ID that can be encoded with Base62 in two characters without data loss is 3843 (0x0f03). This ID will be encoded as the string "zz".

The optional Session ID is used to identify the source of a log or trace message

Base Header is set, the LT-message shall contain the Session ID, added to the

**[PRS\_Dlt\_01024]** ⌈If the bit 4 (WSID, "With Session ID") in the "HTYP2"-field of the

Note: Since the Session ID is defined to be of 32-bit length, this Session ID field in

To identify the source of log or trace content some information to find the location in

In a more general way, the source file name is also called "source file identifier": A "source file identifier" constitutes a means to identify the source code file in which a log message originates. That would typically be a filename or filename stem, but could also be a full (or relative) path, or even an entirely different kind, e.g. a hash

**[PRS\_Dlt\_01025] Possibility to send the source file identifier and the source** 

"HTYP2"-field of the Base Header is set, the LT-message shall contain the length

byte for the source file identifier string and the string value itself and additionally the

source line number where the LT message originates from, added to the Extension

**line number** ⌈If the bit 8 (WSFLN: "With Source File Name and Line Number ") in the

**[PRS\_Dlt\_00322]** ⌈The Session ID field shall be a 32-bit unsigned integer.⌋

the Extension Header does NOT have an extra length byte in it.

**5.1.2.4 Optional Source File Name and Source Line Number**

the source code shall be added to a Log and Trace message.

- the line number in the source file (unsigned integer)

sum in case filenames are considered to be sensitive data.

- the name of the source file (string) and

can be added to the Extension Header.

Header.⌋ (RS\_LT\_00056)

as digit sequence.⌋ (RS\_LT\_00058)

**5.1.2.3 Optional Session ID**

Extension Header.⌋(RS\_LT\_00020)

within an ECU.

(RS\_LT\_00020)

Therefore:

"Vv" being the Base62-encoded string for 0x07bb.

31 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_01026] Content in the Extension Header for the source file identifier and the source line number** ⌈If the source file identifier and the source line number

Note: since the source line number is defined to have 32 bit, no additional length byte

**[PRS\_Dlt\_01027] Definition of the length information** ⌈The field for the length

shall count the number of bytes which the source file identifier consumes. This

**[PRS\_Dlt\_01028] Source file identifier format** ⌈The coding of the source file

identifier shall be with UTF-8 code units without BOM and without termination

shall contain the indication from where the log or trace content originates.⌋

Note: This indication can be made up by the filename stem (filename without an extension) and maybe additionally the filename extension and/or the path (full or

Alternatively, in case the origin of the log and trace content is considered to be sensitive data, the source file identifier can also be something else, like a hash sum

**[PRS\_Dlt\_01030] Source Line Number format** ⌈The length for the source line

number shall be four bytes interpreted as a 32-bit unsigned integer.⌋ (RS\_LT\_00056)

Note: The Source Line Number starts counting with '1', i.e. the value '0' is not used. Since the length for the line number is statically defined as a 32-bit unsigned integer,

Note: Up to 255 bytes respectively UTF-8 code units can be used.

no separate length byte shall be added to the Extension Header.

**[PRS\_Dlt\_01029] Substance of the source file identifier** ⌈The source file identifier

number also equals the amount of UTF-8 code units.⌋ (RS\_LT\_00056)

are transmitted in the Extension Header, the following sequence shall be used:

the length byte for the source file identifier string;

the source line number

characters.⌋ (RS\_LT\_00056)

partial) to the file can be included.

or any other encoded identification.

(RS\_LT\_00056)

for the source line number is contained.

⌋(RS\_LT\_00056)

the string value itself for the source file identifier string;

32 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**5.1.2.5 Optional Tags**

finely by topic.

(RS\_LT\_00021)

(RS\_LT\_00021)

(RS\_LT\_00021)

**5.1.2.6 Optional Privacy Level**

intended and allowed processing of them.

shall be one byte unsigned integer.⌋ (RS\_LT\_00021)

33 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_01036] Format of the Privacy Level** ⌈The length for the Privacy Level

For avoiding bus traffic, especially when logging with Verbose Mode and for tracing, tags could help the application or functional cluster to classify the messages more

**[PRS\_Dlt\_01032] Definition of the Number of tags** ⌈The field "NOTG" (Number of Tags) shall be an 8 bit unsigned integer value and shall count the tags to follow in the Extension Header. Therefore at maximum 255 tags can be added to a LT-message.⌋

**[PRS\_Dlt\_01033] Definition of the length information for each tag** ⌈The field for

the length shall count the number of bytes which the tag name consumes.⌋

**[PRS\_Dlt\_01034] Tag name format** ⌈The coding of the tag name shall be with

ASCII characters without a special terminating item like the NUL-character (\0).⌋

Note: The string end is only given by the Length information for the tag name.

The Privacy Level helps to identify the Log and Trace content towards the degree of privacy to it. Logging clients, no matter if in the ECU or outside of the ECU, have the possibility to consider the privacy level at the Log and Trace message to ensure

**[PRS\_Dlt\_01035] Possibility to add a privacy level for the containing Log and Trace message** ⌈If the bit 10 (WPVL: "With Privacy Level") in the "HTYP2"-field of the Base Header is set, the LT-message shall contain the value for the privacy level

of the current LT-message, added to the Extension Header.⌋ (RS\_LT\_00021)

**[PRS\_Dlt\_01031] Possibility to send tags for filtering purposes** ⌈If the bit 9 (WTGS: "With Tags") in the "HTYP2"-field of the Base Header is set, the LT-

message shall contain the following elements in the given sequence:

o a length byte for the tag name string o the string value for the tag name

the number of attached tags (NOTG);

added to the Extension Header.⌋(RS\_LT\_00021)

for each attached tag:

Note: Since the length of the Privacy Level is defined to be one byte, no extra length

Note: There is no global definition for the meaning of each single value number of the

Note: It is up to the external viewer tool or any other instance that interpret or forward

Message Segmentation can be used to transfer a larger amount of payload data that otherwise would have not fit into a single simple LT message. Remember: the total length of a normal, single simple LT message is either limited by the underlying communication protocol / -medium or by the max.value of its "LEN" field in the

BaseHeader (16-bit unsigned integer): 65535. In both cases, the available remaining size for the payload is smaller, because the message headers need to be included as

**[PRS\_Dlt\_01043] Criteria to use Message Segmentation** ⌈ Based on the

is used, the bit 11 (WSGM, "With Segmentation") in the "HTYP2"-field of the Base Header shall be set and the LT-message shall contain the Segmentation-

Information, added to the Extension Header.⌋ (RS\_LT\_00013)

knowledge of the lower layer frame length limit or the limit of the "LEN" field in the BaseHeader, the L&T module shall decide whether segmentation needs to be used

Note: Segmentation should not be used for smaller amounts of payload data, that

**[PRS\_Dlt\_01044] Indication of Message Segmentation** ⌈ If Message Segmentation

**[PRS\_Dlt\_01045] Content of the Segmentation-Information in the Extension Header** ⌈

The Segmentation-Information shall contain the following elements in the given

the length byte for this Segmentation-Information in bytes;

x-bit Segmentation details, depending on FrameType:

64-bit unsigned integer "TotalLength";

8-bit FrameType, which can either be

o 1 := "ConsecutiveFrame";

o 0 := "FirstFrame";

o 2 := "LastFrame"; o 3 := "AbortFrame";

o "ConsecutiveFrame":

o "FirstFrame":

information is added in the Privacy Level field of the Extension Header.

Privacy Level.

well.

sequence:

or not.⌋ (RS\_LT\_00013)

also fit into a single simple LT message.

the message, to meet this privacy request.

**5.1.2.7 Optional Message Segmentation Information**

34 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

32-bit unsigned integer "SequenceCounter;";

o "LastFrame":

o "AbortFrame":

The segmentation sequence shall be:

the segmented data.

⌋ (RS\_LT\_00013, RS\_LT\_00018)

⌋ (RS\_LT\_00013, RS\_LT\_00018)

regular LT message. The "LastFrame" can be shorter.

**[PRS\_Dlt\_01049] Content of the "TotalLength" information** ⌈

needs to be transmitted in a segmented way. ⌋ (RS\_LT\_00013)

The segmentation SequenceCounter shall only be used in the

('4.294.967.295' -> '0', '1' ... ). ⌋ (RS\_LT\_00013, RS\_LT\_00018)

**[PRS\_Dlt\_01051] Transfer of Payload data blocks** ⌈

**[PRS\_Dlt\_01050] Usage of the segmentation "SequenceCounter"**⌈

"ConsecutiveFrame(s)", in case there are any. After each FirstFrame, the

**[PRS\_Dlt\_01048] Aborting the sequence** ⌈

1 "FirstFrame";

1 "LastFrame";

⌋ (RS\_LT\_00013)

**Message** ⌈

"FirstFrame".

0-bit: n/a; no segmentation details;

 0 - no error/no reason communication time out 2 - insufficient resources 3 - sequence/protocol error

8-bit unsigned integer "AbortReason";

**[PRS\_Dlt\_01046] FrameType sequence for transmission of a Segmented** 

0 ... 4.294.967.295 "ConsecutiveFrames": depending on the TotalLength of

Note: "FirstFrame" and "ConsecutiveFrame" use the maximum available size a of

After the "FirstFrame" but before the "LastFrame", there can be an "AbortFrame" to stop the sequence in case a problem occurred. The already transmitted parts shall be discarded. After an "AbortFrame" was sent, the next allowed FrameType is a

The "TotalLength" information shall contain the overall payload data size in bytes that

SequenceCounter shall start with '0' and can get at maximum '4.294.967.295' in the last "ConsecutiveFrame" before the "LastFrame". There shall be no wrap-around

35 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

In case FrameType equals {FirstFrame or ConsecutiveFrame or LastFrame}, the Payload-segment of the LT-messages shall be sequentially filled with data blocks as

slices from the overall user-data. The sequence of the data slices must be in line with

(with: FirstFrame: FF; ConsecutiveFrame: CF; LastFrame: LF; SequenceCounter:

FF [DataSlice\_0], CF\_0 [SqCntr = 0; DataSlice1], CF\_1 [, SqCntr = 1; DataSlice2], CF\_<n> [SqCntr = <n>; DataSlice<n+1>], LF [DataSlice<n+2>]. ⌋ (RS\_LT\_00013)

The Payload follows the Base Header or the Extension Header if used. The Payload contains the parameters that are logged or traced, or it contains control information.

**[PRS\_Dlt\_00314]** ⌈If the Extension Header is used, the payload shall adjoin the

Note: Compare chapter [5.1.2](#page-26-0) [Extension](#page-26-0) Header, to see whether the Extension

To be able to transmit parameter values only - without the need of any meta

Dlt message, a dedicated Message ID is added to the Base Header.

HTYP2 MCNT LEN TMSP2 **Message ID** Non-Static Data

**[PRS\_Dlt\_00315]** ⌈If the Extension Header is not used, the payload shall adjoin the

information about them -, without additional properties like parameter names or types

To allow the correct disassembly of the contained parameter values within a received

A separate, external file contains the description of the payload layout according to

*Figure 12 – Non-Verbose Mode message*

Base Header Payload

**[PRS\_Dlt\_00352]** ⌈The Message ID shall be assigned unique for a single

Extension Header. ⌋ (RS\_LT\_00013, RS\_LT\_00023)

Base Header. ⌋ (RS\_LT\_00013, RS\_LT\_00023)

<span id="page-35-1"></span>**5.1.3.1 Payload in Non-Verbose Mode**

-, the Non-Verbose Mode can be used.

combination of static data. ⌋ (RS\_LT\_00027)

**[PRS\_Dlt\_01062] AUTOSAR Message ID range** ⌈

the corresponding Message ID.

the transmitted LT-messages:

<span id="page-35-0"></span>**5.1.3 Body/Payload format**

Header is used or not.

SqCntr)

36 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Message IDs where bit #31 is set to '1' and bit #30 set to '0' shall be reserved for modelled Log and Trace messages standardized by AUTOSAR.⌋ (RS\_LT\_00058)

**[PRS\_Dlt\_01053] Vendor-defined Message ID range**⌈

description, following information shall be recoverable:

contained directly within the Dlt message payload.

⌋ (RS\_LT\_00023, RS\_LT\_00026)

 Number of arguments (NOAR) ⌋ (RS\_LT\_00023, RS\_LT\_00026)

the message headers: Message Type (MSTP) Message Info (MSIN)

Mode messages.

tracing.

Vendor.

(RS\_LT\_00058)

0xC012 3A98.

 Type Info Type Length Data Type TypeFormat TypePrecision Variable Info Fixed Point

Message IDs where bit #31 is set to '1' and bit #30 set to '1' shall be reserved for modelled Log and Trace messages specified by the Framework Provider / Stack

Message ID bits #27..#12 shall then hold the vendor's numerical identifier and bits #11..#0 can be used by each vendor for their specific log message identifiers.⌋

Note: Assuming the VendorID is 0x0123, a vendor-defined Message ID could be:

**Note:** If verbose mode is used instead (see chapter 7.2.5) then these parameters are

description, following information shall be recoverable that is otherwise provided in

Even if these static data are already specified in that external file (see next chapters for more details) and are therefore not needed as an essential part of the message, it should be allowed in rare cases to send differing static data values in Non-Verbose

**[PRS\_Dlt\_01052]** ⌈ In cases where the Message ID is not uniquely related to Context ID and Application ID in the Log and Trace Extract, the fields Context ID and Application ID have to be transmitted separately with Non-Verbose Messages in the Extension Header. This is specifically the case with Standardized logging and

**[PRS\_Dlt\_00134]** ⌈With the combination of a Message ID and an external

**[PRS\_Dlt\_00353]** ⌈With the combination of a Message ID and an external

37 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

In case the uniqueness of the MessageID is still given, the Context ID and Application ID shall be recoverable from the external description and a separate

Note: This case should remain an exception, as otherwise the entire Non-Verbose

This example will demonstrate how the non-static data is assembled, transmitted and

Following information will be transmitted to an external client by the sending of a log

There is a unique Message ID that characterizes this log message call on this specific position in the source code. Following information is associated with this

position in source code: source file "temp\_meas.c", line number 42

**Length in bit Value Description**

32 295.3 32-bit float

8 1 8-bit unsigned integer

expecting the value of a 8-bit unsigned integer with variable name =

expecting the value of a 32-bit float with variable name = "reading" and unit =

All static data is already associated with the Message ID and only the non-static data

**[PRS\_Dlt\_01037]** ⌈Static Data in Non-Verbose Mode messages shall take

precedence over the data as specified in the Log and Trace extract file.⌋

transmission is not needed.⌋ (RS\_LT\_00023, RS\_LT\_00026)

(RS\_LT\_00023, RS\_LT\_00026)

Mode would become contradictory.

**5.1.3.1.1 Assembly of Non-Static Data**

static text: "Temperature measurement"

static text: "Temperature measurement"

"measurement\_point" and unit = ""

32-bit float: reading = 295.3 Kelvin

8-bit unsigned integer: measurement\_point = 1 (no unit)

interpreted.

message:

Message ID:

"Kelvin"

will be transmitted:

38 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

*Table 1 - Assembly of non-static data in Non-Verbose Mode*

Based on the Message ID, the receiver can reassemble all static data of this Dlt message (position in source code, static text, variable names and units). The nonstatic data will be transmitted consistently packed. The interpretation is possible by

using the information associated with the Message ID. Also the ordering of the

**[PRS\_Dlt\_00378]** ⌈The non-static data shall be transmitted consistently packed and

Note: In Verbose Mode the maximum number of arguments can be '255' since the field "NOAR" (NumberOfArguments) is defined to be uint8. In contrast to that, in Non-Verbose Mode the maximum number of arguments is not limited as such by itself. The limit is the overall maximum length of the complete Log and Trace message (headers + payload), which is 65535 bytes because the "LEN" – field is defined as

An external file holds the information how the payload shall be interpreted. For describing transmitted messages which are in non-verbose mode the ARXML

The software supplier of an application or of the middleware shall provide this

Dlt messages which are sent in Verbose Mode contain a complete description of the

This means that on the one hand no external file is needed for disassembly; On the

The Verbose Mode can be used on ECUs where enough memory and high network bandwidth are available. Because of the self-description, the stored data on the

In Verbose Mode, up to 255 arguments can be transmitted. The information about the payload is provided within the message itself. The payload normally adjoins the Extension Header and consists of one or more arguments. But since the Extension Header is optional, it can be omitted and then the payload adjoins the Base Header. The number of arguments in the payload is specified in the Base Header within the

Each argument consists of a "Type Info" field and the appended Data Payload. In "Type Info" field the necessary information is provided to interpret the following data

**[PRS\_Dlt\_00459]** ⌈The Dlt message in Verbose Mode shall consist of

external client is interpretable at any time and without any further external

Please see the AUTOSAR\_TPS\_LogAndTraceExtract [3] for the details.

arguments is associated with the Message ID.

byte aligned. ⌋ (RS\_LT\_00014, RS\_LT\_00023)

**5.1.3.1.2 Description Format for transmitted Data**

System Description shall be used.

**5.1.3.2 Payload in Verbose Mode**

**5.1.3.2.1 Dlt Message Format in General**

Number of arguments field (NOAR).

parameters next to the parameter values itself.

other hand, a higher amount of data is sent on the bus.

uint16.

description file.

information.

structure.

39 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

- Base Header

⌋ (RS\_LT\_00023, RS\_LT\_00044)

(opt.) Extension Header

consistently packed. ⌋ (RS\_LT\_00023, RS\_LT\_00013)

Payload

Base Header

**5.1.3.2.2 Data Payload**

**5.1.3.2.3 Type Info**

⌋ (RS\_LT\_00044)

(RS\_LT\_00002, RS\_LT\_00044)

- Extension Header (optionally)

- Payload with n Arguments, each consisting of a tuple of Type Info and Data

*Figure 13 –Verbose Mode message*

The Data Payload contains the value of the variable (i.e. the debug information of an application or middleware), which is going to be transmitted on the communications bus. In addition to the variable value itself, it is needed to provide information like size

**[PRS\_Dlt\_00135]** ⌈The Type Info is a 32-bit field and has to be part of the Payload

**[PRS\_Dlt\_00625]** ⌈The Type Info is a 32-bit field shall be encoded the following way:

**[PRS\_Dlt\_00409]** ⌈The arguments and all inherited data shall be transmitted

and type of the variable. This information is contained in the Type Info field.

The Type Info field contains meta data about the Data Payload.

 Bit 0 - 3 Type Length (TYLE) Bit 4 Type Bool (BOOL) Bit 5 Type Signed (SINT) Bit 6 Type Unsigned (UINT) Bit 7 Type Float (FLOA) Bit 8 Type Array (ARAY) Bit 9 Type String (STRG) Bit 10 Type Raw (RAWD) Bit 11 Variable Info (VARI) Bit 12 Fixed Point (FIXP) Bit 13 Trace Info (TRAI) Bit 14 Type Struct (STRU) Bit 15 – 17 Type Format (TYFM) Bit 18 – 23 Type Precision (TYPR) *Bit 24 – 31 reserved for future use*

segment if a Dlt log or trace message shall be sent in Verbose Mode ⌋

**Payload** Argument 1 Argument n **Type Info** Data Payload **Type Info** Data Payload

40 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Type Info (4 bytes)**

Name

Type Length (TYLE)

following way:

⌋ (RS\_LT\_00044)

 STRG SINT UINT FLOA

Type Bool (Bool)

Type Signed (SINT)

0x00: not defined

restricted to only the following four Types:

⌋(RS\_LT\_00025, RS\_LT\_00056)

Types SINT, UINT and FLOA.

 0x01: 8 bit 0x02: 16 bit 0x03: 32 bit 0x04: 64 bit 0x05: 128 bit *0x06 – 0x0F: reserved*

Type Unsigned (UINT)

Type Float (FLOA)

Type Array (ARAY)

Type String (STRG)

Type Raw (RAWD)

Variable Info (VARI)

Bit 0-3 4 5 6 7 8 9 10 11 12 13 14 15-17 18-23 24-31

*Figure 14– Encoding of the Type Info bit field*

**[PRS\_Dlt\_00626]** ⌈The bits 0-3 (i.e. Type Length) of the Type Info field define the length of the adjoined Data Payload. The Type Length (TYLE) bit-field is encoded the

**[PRS\_Dlt\_00782]**⌈The bits 15-17 (i.e. Type Format (TYFM)) of the Type Info field

define the coding respectively the desired representation format of the later given

Data payload. The coding of these three bits depends on the used Types and is

Fixed Point (FIXP)

Trace Info (TRAI)

Type Struct (STRU)

Type Format (TYFM)

41 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Note: The Type Format (TYFM) for the Type STRG is identical and fully compatible with the former defined String Coding (SCOD), which has been at the same position, bits 15-17. Compared to the former SCOD, TYFM now extends the usage also to the

AUTOSAR FO R22-11

Type Precision (TYPR)

*reserved*

42 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00783]**⌈In dependence of the used Type the adjoined Data field is coded

0x01 Represent it as decimal floating point, similar to printf "%f" 0x02 Represent it in scientific notation (mantissa, exponent),

0x04 Represent it in the shortest way, also known as the "general

format": either decimal floating point or scientific notation,

respectively shall get interpreted the following way:

all other Reserved and must not be used.

all other Reserved and must not be used.

similar to printf "%e"

similar to printf "%a"

similar to printf "%g" all other Reserved and must not be used.

0x03 Represent it as hexadecimal floating point,

Note: The mentioned hint "similar to printf" is intended to refer to the C-function "printf()" and its conversion specifiers 'f', 'e', 'a' and 'g' as defined by the C Standard

Note: The FLOA TYFM '0x04' ( = "general format" for floating-point numbers) is intended to be similar to what the conversion specifier 'g' for the C-function "printf()" does. The detailed description to conversion specifier 'g' is more complex than simply

"use the shortest out of %e or %f", like written in the table above. For the exact

**[PRS\_Dlt\_00784]**⌈ The bits 18-23 (i.e. Type Precision (TYPR)) of the Type Info field

define the desired precision of the later given Data payload. The coding of these six

bits depends on the used Type and is restricted to only the following three Types:

0x00 Represent it as base10 0x01 Represent it as base8 0x02 Represent it as base16 0x03 Represent it as base2

**used Type TYFM meaning STRG** 0x00 ASCII

⌋(RS\_LT\_00025, RS\_LT\_00056)

details refer to the C11 standard.

Library <stdio.h>.

 SINT UINT FLOA ⌋(RS\_LT\_00056)

**SINT or UINT**

0x01 UTF-8

**FLOA** 0x00 implementation-defined

43 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00785]**⌈ In dependence of the used Type the adjoined Data field shall get

Larger minimum numbers of digits to appear can't be specified. (e.g. like potentially needed for 128 bit integers in BIN-format)

Larger numbers of digits for precision (e.g. like potentially needed for very

**7 6 5 4 3 2 1 0**

1..62 number of digits for precision -1 (e.g. TYPR = 3 equals printf "%.2f"); 63 use precision necessary for loss-less printing of the type, e.g. "%.17e" for

small float numbers printed as decimal floating point

0 Type Info FLOA UINT SINT BOOL TYLE TYLE TYLE TYLE 1 Type Info TYFM STRU TRAI FIXP VARI RAWD STRG ARAY 2 Type Info TYPR TYPR TYPR TYPR TYPR TYPR TYFM TYFM

3 Type Info - - - - - - - -

Details regarding the Data Types of the Type Info field are described in the following

The entries of Type Info are specified in the following section in detail.

0 use needed number of digits for the value to be written

Float64 (only for TYFM equals '2', '3' or '4')

(printf "%.\*f") ) can't be specified.

The table below shows a simplified assembly of Type Info

**Bit position**

(similar to printf "%d")

**FLOA** 0 use implementation-defined precision;

1..63 minimum number of digits to appear +1 (e.g. TYPR = 3 equals printf "%.4d")

a precision in the following way: **used Type TYPR meaning**

**SINT or UINT**

⌋(RS\_LT\_00056)

**Field Name**

**Table 5-1 Simplified Assembly of Type Info**

**Offset to start pos in byte**

chapter.

*5.1.3.2.3.1 Bits Type Length (TYLE)*

Type Length contains

⌋ (RS\_LT\_00044)

(RS\_LT\_00025)

types.

(TRAI)

*5.1.3.2.3.2 Bit Variable Info (VARI)*

Type Length specifies the length of the standard data type.

(SINT) and unsigned integer data (UINT)

by setting the corresponding length information field to 0.

the corresponding text field shall be omitted.⌋ (RS\_LT\_00025)

like the NUL-character (\0).⌋ (RS\_LT\_00025)

*5.1.3.2.3.3 Bit Fixed Point (FIXP)*

0 for strings (STRG), structs (STRU), raw data (RAWD) and Trace Info

1 (8 bit) or 2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for signed

2 (16 bit) or 3 (32 bit) or 4 (64 bit) or 5 (128 bit) for float data (FLOA)

If Variable Info (VARI) is set, the name and the unit of a variable can be added at the beginning of the Data payload field. Both contain a length information field and a field with the text (of name or unit). The length field contains the number of characters of the associated name or unit field. The unit information is to add only in some data

Independent from the data type, the name or the unit can be omitted (if not needed)

**[PRS\_Dlt\_00410]** ⌈The coding of all text in Variable Info (VARI) shall be with 8-bit characters where each character is within the valid range of the ASCII character set.⌋

**[PRS\_Dlt\_01038]** ⌈The strings in VARI shall be without a special terminating item

**[PRS\_Dlt\_01039]** ⌈If the length information field of the name or the unit is set to 0,

If fixed point values are used (SINT or UNIT) for transmission at protocol level but the value should finally represent a floating point number, the Fixed Point (FIXP) bit shall be set. Then the Data field represents the physical value of a fixed-point variable. For

calculated. The logical value is calculated by the physical value, the quantization and the offset of fixed-point variable. If the Fixed Point (FIXP) bit is set, the quantization

interpreting the fixed-point variable, the logical value of this variable has to be

and the offset are added at the beginning of the Data payload field.

**[PRS\_Dlt\_00354]** ⌈Type Length is a bit field of 4 bit.

1 (8 bit) for bool data (BOOL)

44 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

45 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00389]** ⌈The following equation defines the relation between the logical

**[PRS\_Dlt\_00169]** ⌈The bit Fixed Point (FIXP) shall only be set in combination with

String (STRG), Type Signed (SINT), Type Unsigned (UINT) and Type Float (FLOA).

**[PRS\_Dlt\_00787]** ⌈In case the used Type is String (STRG) the following values for

Type Format shall be used to encode and decode respectively interpret the adjoined

Note: For this case, the TypeFormat (TYFM) is a compatible replacement for the

**[PRS\_Dlt\_00788]** ⌈In case the used Type is Signed (SINT) or Unsigned (UINT) the

following values for Type Format shall be used to request and interpret a requested

0x00: ASCII (8-bit characters where each character is within valid range of

 strings for parameter name and unit and description are coded with 8-bit characters where each character is within valid range of ASCII character set;

integers and floats for length information or fixed point conversion are out of

value (log\_v) and the physical value (phy\_v), offset and quantization:

Type Signed (SINT) or Type Unsigned (UINT). ⌋ (RS\_LT\_00044)

Type Format specifies only the coding of the data field in case it is of Type

log\_v = phy\_v \* quantization + offset ⌋ (RS\_LT\_00044)

All other protocol elements keep their default format, like

scope for a representation format information.

**[PRS\_Dlt\_00786]** ⌈Type Format is a bit field of 3 bit.⌋ (RS\_LT\_00025,

*5.1.3.2.3.4 Bits Type Format (TYFM)*

ASCII character set)

⌋(RS\_LT\_00025, RS\_LT\_00056)

former String Coding (SCOD) bits.

 0x00: write it as base10 0x01: write it as base8 0x02: write it as base16 0x03: write it as base2

⌋(RS\_LT\_00056)

0x02 - 0x07: reserved for future use

display representation of the adjoined Data field:

0x04 – 0x07: reserved for future use

0x01: UTF-8

or

RS\_LT\_00056)

Data field:

46 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type

**[PRS\_Dlt\_00789]** ⌈In case the used Type is Float (FLOA) the following values for

0x01: similar to printf "%f" => display the value in the format "[-]ddd.ddd",

 0x04: similar to printf "%g" => Use the shortest representation: %e or %f, also known as "general format" for floating-point numbers.

**[PRS\_Dlt\_00790]** ⌈Type Format shall be set and used for interpretation if Type

String (STRG), Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) is

**[PRS\_Dlt\_00791]** ⌈If Trace Info (TRAI) is set, Type Format shall be set and used for

interpretation of the trace data string like for Type String (STRG).⌋ (RS\_LT\_00044,

Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA), Type Format shall be

**[PRS\_Dlt\_00793]** ⌈If Type Struct (STRU) is set, Type Format shall be set and used

for interpretation in each single substructured Type Info field in case the addressed

Data field is of Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

**[PRS\_Dlt\_00792]** ⌈If Type Array (ARAY) is set in combination with Type

i.e. as hexadecimal floating point; e.g.: '0x1.edccccp+6';

0x00: implementation-defined; (used for backward compatibility reasons with

 0x02: similar to printf "%e" => display the value in the format "[-]d.ddd**e**±dd", i.e. as scientific notation with mantissa and exponent; e.g.: '1.2345e+2'; 0x03: similar to printf "%a" => display the value in the format "[-]**0x**h.hhhh**p**±d",

Type Format shall be used to request and interpret a requested display

i.e. as decimal floating point; e.g.: '123.45';

representation of the adjoined Data field:

the former String Coding (SCOD).)

0x05 – 0x07: reserved for future use

set and used for interpretation.⌋ (RS\_LT\_00056)

Type Float (FLOA).⌋ (RS\_LT\_00025, RS\_LT\_00056)

**[PRS\_Dlt\_00794]** ⌈For Data field types

Type Float (FLOA) or

Float (FLOA) or

set.⌋ ( RS\_LT\_00025, RS\_LT\_00056)

RS\_LT\_00025, RS\_LT\_00056)

⌋(RS\_LT\_00056)

other than Type String (STRG), Type Signed (SINT), Type Unsigned (UINT) or

the Type Format should be filled with '0' and shall be ignored.⌋ (RS\_LT\_00044,

Type Precision applies only for Data of Type Signed (SINT), Type Unsigned (UINT)

**[PRS\_Dlt\_00795]** ⌈Type Precision (TYPR) is a bit field of 6 bit.⌋ (RS\_LT\_00056)

**[PRS\_Dlt\_00796]** ⌈In case the used Type is Signed (SINT) or Type Unsigned (UINT)

the following values for Type Precision (TYPR) shall be used to request and interpret

 0: use needed number of digits for the value to be printed (similar to printf "%d"); at least one digit shall be printed; in that way, also the character '0' is

1 - 63: minimum number of digits to appear +1 (e.g. TYPR = 3 equals printf

If the converted value requires fewer digits, the value is padded on the left.

Note: For Type Format equaling to "base16", "base8" or "base2" a padding with '0' may be used, otherwise ("base10") a space padding may be used in case the

<span id="page-46-0"></span>**[PRS\_Dlt\_00797]** ⌈In case the used Type is Float (FLOA) and TYFM equals '0'

number of digits to appear after the radix point for the adjoined Data field:

("implementation-defined") or '1' ("decimal floating point" / printf %f), the following

values for Type Precision (TYPR) shall be used to request and interpret a requested

0: use implementation-defined number of digits to appear after the radix

1 - 63: number of digits to appear after the radix character -1 (e.g. TYPR = 3

If the converted value requires more digits, the TYPR is ignored and the

a requested minimum number of digits to appear in the requested TYFM number

base (e.g. like "base2" or "base16") for the adjoined Data field:

minimum number of digits is longer than the value to be written.

written and the digit stays not empty. Padding is not used.

Type Float (FLOA) as sub-elements in Struct

RS\_LT\_00025, RS\_LT\_00056)

and Type Float (FLOA).

"%.4d");

character;

⌋( RS\_LT\_00056)

equals printf "%.2f")

⌋(RS\_LT\_00056)

complete number is written.

*5.1.3.2.3.5 Bits Type Precision (TYPR)*

47 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

48 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00798]** ⌈In case the used Type is Float (FLOA) and TYFM equals '2'

0: use implementation-defined precision;

2 16 bit 5 3 32 bit 9 4 64 bit 17 5 128 bit 36

equals printf "%.2e")

for Float64

⌋(RS\_LT\_00056)

precision differs:

Type Length (TYLE)

Data field:

for Float64

⌋(RS\_LT\_00056)

("scientific notation" / printf %e) or '3' ("hexadecimal floating point " / printf %a), the

following values for Type Precision (TYPR) shall be used to request and interpret a

requested number of digits to appear after the radix point for the adjoined Data field:

Note: If TYPR equals '63' and therefore a "loss-less printing" of the float value is requested: depending on the type length of the concerned float-value, the needed

Length Number of needed decimal digits for

Due to the nature of "decimal floating point" (compare **[\[PRS\\_Dlt\\_00797\]](#page-46-0)**), the "loss-

("general format" for floats) the following values for Type Precision (TYPR) shall be

used to request and interpret a requested number of significant digits for the adjoined

63: use precision necessary for loss-less printing of the type, e.g. "%.17g"

**[PRS\_Dlt\_00799]** ⌈In case the used Type is Float (FLOA) and TYFM equals '4'

1 - 62: number of significant digits (e.g. TYPR = 3 equals printf "%.3g")

**[PRS\_Dlt\_00800]** ⌈Type Precision shall be set and used for interpretation if Type

Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA) is set.⌋ (RS\_LT\_00056)

loss-less printing:

less printing" option is not foreseen for TYFM equals '0' or '1'.

0: use implementation-defined precision;

1 - 62: number of digits to appear after the radix character -1 (e.g. TYPR = 3

63: use precision necessary for loss-less printing of the type, e.g. "%.17e"

49 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00801]** ⌈Type Precision shall be set and used for interpretation if Type

**[PRS\_Dlt\_00802]** ⌈If Type Struct (STRU) is set, Type Precision shall be set and

used for interpretation in each single sub-structured Type Info field in case the

addressed Data field is of Type Signed (SINT), Type Unsigned (UINT) or Type

other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA)

other than Arrays of Type Signed (SINT), Type Unsigned (UINT) or Type

other than Type Signed (SINT), Type Unsigned (UINT) or Type Float (FLOA)

the Type Precision should be filled with '0' and shall be ignored.⌋ (RS\_LT\_00044,

**[PRS\_Dlt\_00422]** ⌈If the BOOL bit is set, the Data Payload shall consist of at least

**[PRS\_Dlt\_00423]** ⌈If the Data field equals 0x0, it shall be interpreted as FALSE. In

**[PRS\_Dlt\_00355]** ⌈If Variable Info (VARI) is set, the Length of Name and the Name

or Type Float (FLOA).⌋ (RS\_LT\_00056)

Float (FLOA).⌋ (RS\_LT\_00056)

Float (FLOA) or

RS\_LT\_00025, RS\_LT\_00056)

*5.1.3.2.3.6 Type Bool (BOOL)*

or

**[PRS\_Dlt\_00803]** ⌈For Data field types

as sub-elements in Struct

fields shall be added. ⌋ (RS\_LT\_00044)

one 8-bit unsigned integer parameter. ⌋ (RS\_LT\_00044)

all other cases it shall be interpreted as TRUE. ⌋ (RS\_LT\_00044)

**[PRS\_Dlt\_00139]** ⌈Type Length (TYLE) shall be 1. ⌋ (RS\_LT\_00044)

Array (ARAY) is set in combination with Type Signed (SINT), Type Unsigned (UINT)

50 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00369]** ⌈The Data Payload of Type Bool (BOOL) shall be assembled as

0x1 if value is TRUE

**Name Description**

8 **Data** 0x0 if value is FALSE or

*5.1.3.2.3.7 Type Signed (SINT) and Type Unsigned (UINT)*

Variable Info (VARI) and Fixed Point (FIXP) are optional.

**Name Description**

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

32 Quantization 32-bit float in binary representation

or 3

**Data** Length depends on TYLE

<span id="page-49-0"></span>**Table 5-3 Data Payload of Type Signed (SINT) and Type Unsigned (UINT)**

Offset Signed integer - with the length of at

according to IEEE 754-2008

least 32 bit. The length shall be:

32 bit if Type Length (TYLE) equals 1,2

64 bit if Type Length (TYLE) equals 4 or 128 bit if Type Length (TYLE) equals 5

16 Length of Name Unsigned 16-bit integer x Name String (name of variable)

The SINT and UINT Data Payload are assembled in the same way. The only

**[PRS\_Dlt\_00385]** ⌈If the SINT bit is set, the Data Payload consists of at least one

**[PRS\_Dlt\_00386]** ⌈If the UINT bit is set, the Data Payload consists of at least one

shown in following table.

*If* **Variable Info (VARI)** is set in Type Info

**Table 5-2 Data Payload of Type Bool (BOOL)**

difference is in interpreting the Data field.

signed integer Data field. ⌋ (RS\_LT\_00044)

*If* **Variable Info (VARI)** is set in Type Info

*If* **Fixed Point (FIXP)** is set in Type Info

unsigned integer Data field.

**Length in** 

32 / 64 / 128

⌋ (RS\_LT\_00044)

8/16/32 / 64 / 128

**bit**

**Length in** 

⌋ (RS\_LT\_00044)

**bit**

51 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Data** Float data length depends on TYLE

**[PRS\_Dlt\_00356]** ⌈Type Length (TYLE) shall be set to 1, 2, 3, 4 or 5. ⌋

Unit", the "Name" and the "Unit" fields shall be added. ⌋ (RS\_LT\_00044)

representation according to IEEE 754-2008. ⌋ (RS\_LT\_00044)

**[PRS\_Dlt\_00357]** ⌈If Variable Info (VARI) is set, the "Length of Name", "Length of

**[PRS\_Dlt\_00412]** ⌈If FIXP is set, the Quantization and Offset fields shall be added. ⌋

**[PRS\_Dlt\_00387]** ⌈The Offset field is a signed integer field with at least 32 bit. If the TYLE equals 4 the Offset field shall be a 64 signed integer field and if the TYLE

**[PRS\_Dlt\_00370]** ⌈The Data Payload of Type Signed (SIGN) and of Type Unsigned

**[PRS\_Dlt\_00390]** ⌈If the bit Type Float (FLOA) is set, the Data Payload shall consist

of at least one Data field, which shall be interpreted as a float value in binary

**[PRS\_Dlt\_00388]** ⌈The Quantization field shall be a 32-bit float value in binary

equals 5 the Offset field shall be a 128 signed integer field. ⌋ (RS\_LT\_00044)

**[PRS\_Dlt\_00358]** ⌈The length of Data shall depend on Type Length (TYLE). ⌋

(UINT) shall be assembled as shown in [Table 5-3.](#page-49-0) ⌋ (RS\_LT\_00044)

**Name Description**

16 Length of name Unsigned 16-bit integer 16 Length of unit Unsigned 16-bit integer x Name String (name of variable) x Unit String (unit of variable)

(RS\_LT\_00044)

(RS\_LT\_00044)

(RS\_LT\_00044)

**Length in** 

16 / 32 / 64 / 128

⌋ (RS\_LT\_00044)

**bit**

*5.1.3.2.3.8 Type Float (FLOA)*

Variable Info (VARI) is optional.

representation according to IEEE 754-2008.

*If* **Variable Info (VARI)** is set in Type Info

<span id="page-50-0"></span>**Table 5-4 Data Payload of Type Float (FLOA)**

52 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00145]** ⌈Type Length (TYLE) shall be set to 2, 3, 4 or 5 as specified in

Type Length Mantissa Exponent

**[PRS\_Dlt\_00362]** ⌈If Variable Info (VARI) is set, the "Length of Name", "Length of

**[PRS\_Dlt\_00363]** ⌈The length of Data shall depend on Type Length (TYLE). ⌋

**[PRS\_Dlt\_00371]** ⌈The argument of Type Float (FLOA) shall be assembled as

**[PRS\_Dlt\_00420]** ⌈If the bit Type String (STRG) is set, the Data Payload shall consist of at least one Data field, which shall be interpreted as a string variable.⌋

**[PRS\_Dlt\_00156]** ⌈At the beginning of the Data Payload, a 16-bit unsigned integer specifies the length of the string (provided in the Data field) in byte. ⌋ (RS\_LT\_00025)

**[PRS\_Dlt\_00157]** ⌈If Variable Info (VARI) is set, the "Length of Name" and the

Note: The string end is only defined by this length information.

"Name" fields shall be added. ⌋ (RS\_LT\_00025)

Unit", the "Name" and the "Unit" fields shall be added. ⌋ (RS\_LT\_00044)

 16 bit 16 bit 10 bit 5 32 bit (single) 32 bit 23 bit 8 64 bit (double) 64 bit 52 bit 11 128 bit 128 bit 112 bit 15

**Table 5-5 Definition of Type Length according to IEEE 754:2008**

IEEE 754:2008:

⌋ (RS\_LT\_00044)

(RS\_LT\_00044)

(RS\_LT\_00025)

shown in [Table 5-4.](#page-50-0) ⌋ (RS\_LT\_00044)

*5.1.3.2.3.9 Type String (STRG)*

Type Length (TYLE)

terminating item like the NUL-

character (\0)

53 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00373]** ⌈The Data Payload of Type String (STRG) shall be assembled as

**Length in bit Name Description**

*If* **Variable Info (VARI)** is set in Type Info

**Table 5-6 Data Payload of Type String (STRG)**

*5.1.3.2.3.10 Type Array (ARAY)*

described. ⌋ (RS\_LT\_00044)

(RS\_LT\_00044)

(RS\_LT\_00044)

16 Length of string Unsigned 16-bit integer

16 Length of name Unsigned 16-bit integer x Name String (name of variable) x **Data** string Data string without a special

Note: The Data string end is only given by the "Length of string" information.

shall be interpreted as in the standard data types. ⌋ (RS\_LT\_00044)

shall specify the number of dimensions of the array. ⌋ (RS\_LT\_00044)

integer shall specify the number of entries in the current dimension. ⌋

Unit", the "Name" and the "Unit" fields shall be added. ⌋ (RS\_LT\_00044)

and offset for the entry in the array shall be added.

**[PRS\_Dlt\_00147]** ⌈If the bit Type Array is set, the Data Payload shall consist of an ndimensional array of one or more data types of bool (BOOL), signed integer (SINT), unsigned integer (UINT) or float (FLOA) data types. The TYLE field and FIXP field

**[PRS\_Dlt\_00148]** ⌈At the beginning of the Data Payload a 16-bit unsigned integer

**[PRS\_Dlt\_00150]** ⌈Within the loop over the number of dimensions, a 16-bit unsigned

**[PRS\_Dlt\_00152]** ⌈If Variable Info (VARI) is set, the "Length of Name", "Length of

**[PRS\_Dlt\_00153]** ⌈If Fixed Point (FIXP) bit is set in the Type Info, the quantization

It is only possible to use the same fixed-point calculation for all entries in the array. ⌋

**[PRS\_Dlt\_00149]** ⌈If Variable Info (VARI) is set, the name of the array shall be

shown in following table.

⌋ (RS\_LT\_00025)

32 bit if Type Length (TYLE) <= 3 or 64 bit if Type Length (TYLE) = 4 or 128 bit if Type Length (TYLE) = 5

Unsigned 16-bit integer

54 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00372]** ⌈The Data Payload of Type Array (ARAY) shall be assembled as

**Length in bit Name Description**

*If* **Variable Info (VARI)** is set in Type Info of current dimension

*If* **Fixed Point (FIXP)** is set in Type Info of current dimension

the C90 standard.

32 Quantization 32-bit float

16 Number of entries in current

dimension

16 Number of dimensions Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer 16 Length of Unit Unsigned 16-bit integer

x Name String (name of current dimension) x Unit String (unit of current dimension)

The data shall be in the same structure/ordering as it is defined in

Offset Signed integer of

**[PRS\_Dlt\_00175]** ⌈At the beginning of the Data Payload a 16-bit unsigned integer shall specify the number of entries of the structure or the object. ⌋ (RS\_LT\_00044)

**[PRS\_Dlt\_00177]** ⌈The list of entries contains one or more standard arguments with

**[PRS\_Dlt\_00176]** ⌈If Variable Info (VARI) is set, the "Length of Name" and the

Type Info and Data Payload. All standard argument types are allowed. ⌋

shown in following table.

32 / 64 / 128

⌋ (RS\_LT\_00044)

(RS\_LT\_00044)

*Loop End*

*Loop* over number of dimensions

x **Data** of whole array

**Table 5-7 Data Payload of Type Array (ARAY)**

If this bit is set, structured data are transmitted.

"Name" fields shall be added. ⌋ (RS\_LT\_00044)

*5.1.3.2.3.11 Type Struct (STRU)*

Unsigned 16-bit integer

interpreting the Data Payload

parameters like variable info

interpreting the Data Payload

parameters like variable info

55 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00414]** ⌈The Data Payload of Type Struct (STRU) shall be assembled as

16 Length of name Unsigned 16-bit integer x Name String (name of variable) *List of entries* (each entry consists of a standard argument type described

4 Type Info Essential information for

4 Type Info Essential information for

x Data Payload Data and optional additional

x Data Payload Data and optional additional

If this bit is set, the Data Payload describes raw data. Variable Info (VARI) is optional.

**[PRS\_Dlt\_00364]** ⌈If Variable Info (VARI) is set, the coding of the name shall be with 8-bit characters where each character is within valid range of ASCII character set. ⌋

**[PRS\_Dlt\_00160]** ⌈At the beginning of the Data Payload a 16-bit unsigned integer

**[PRS\_Dlt\_00161]** ⌈If Variable Info (VARI) is set, the "Length of Name" and the

Some tools can show this data by a user defined data type. ⌋ (RS\_LT\_00044)

The interpretation of the Data field in the case of a Raw argument cannot be done.

shall specify the length of the raw data in byte. ⌋ (RS\_LT\_00044)

**Length (bit) Name Description**

16 Number of entries in the struct /

object

Entry 1

Entry n

**Table 5-8 Data Payload of Type Struct (STRU)**

*5.1.3.2.3.12 Type Raw (RAWD)*

"Name" fields shall be added.

*End* of list of entries

⌋ (RS\_LT\_00044)

(RS\_LT\_00044)

*If* **Variable Info (VARI)** is set in Type Info

shown in following table.

above)

56 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

The Type Info is a 32-bit field that describes the Data. In this example, it defines the variable type (unsigned integer), its length (8 bit) and the presence of Variable Info

The following example shows the assembly of an 8-bit unsigned integer argument

**[PRS\_Dlt\_00374]** ⌈The Data Payload of Type Raw (RAWD) shall be assembled as

**Length in bit Name Description**

x **Data** Raw data

Trace info is a separate argument in the Dlt message.

NUL-character (\0) shall follow. ⌋ (RS\_LT\_00044)

*If* **Variable Info (VARI)** is set in Type Info

**Table 5-9 Data Payload of Type Raw (RAWD)**

*5.1.3.2.3.13 Type Trace Info (TRAI)*

16 Length of raw data in byte Unsigned 16-bit integer

16 Length of Name Unsigned 16-bit integer

**[PRS\_Dlt\_00170]** ⌈If the bit Trace Info (TRAI) is set, the trace information (like module name / function) shall be transmitted in the argument. ⌋ (RS\_LT\_00044)

shall specify the length of the trace data string in byte. ⌋ (RS\_LT\_00044)

Note: Type Format (TYFM) specifies the coding of the trace data string

16 Length of string (in byte) Unsigned 16-bit integer

**5.1.3.2.4 Example of representation of natural data type argument**

with Variable Info (VARI) bit set in verbose mode.

(VARI) that describes the name and unit of the variable.

**Length in bit Name Description**

**[PRS\_Dlt\_00172]** ⌈At the beginning of the Data Payload, a 16-bit unsigned integer

**[PRS\_Dlt\_00173]** ⌈The trace data string without a special terminating item like the

**[PRS\_Dlt\_00375]** ⌈The Data Payload of Trace Info (TRAI) shall be assembled as

x **Trace Data String** String (like name of module / function

in packet)

x Name String (description of variable)

shown in following table.

⌋ (RS\_LT\_00044)

shown in following table.

⌋ (RS\_LT\_00044)

**Table 5-10 Data Payload of Trace Info (TRAI)**

Type Length (TYLE) = 0x1 (8

Type Unsigned (UINT) = 0x1 Variable Info (VARI) = 0x1

bit)

Variable Info is following with two 16-bit unsigned integers describing the length of

the Name and the Unit of the variable.

32 **Type Info** 0001 0010

**Variable Info (VARI)** is set in Type Info

8 **Data** 25

**Length in** 

88 (11\*8)

56 (7\*8)

**bit**

Two strings follow that describe the Name and the Unit.

**Table 5-11 Example of the assembly of the payload in verbose mode**

Finally, the variable value follows. The length of the Data field is 8 bit.

**Name Value Description**

0001 0000 0000 0000 0000 0000

16 Length of name 11 Unsigned 16-bit integer 16 Length of unit 7 Unsigned 16-bit integer

Name temperature String (name of variable)

Unit Celsius String (unit of variable)

57 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

18-23 TYPR

24-31

Type Precision (TYPR)

RESERVED

**List of different Type Info field bit combinations**

according to the bit position in Type Info. Consider:

x – mandatory for this type,

empty – (not allowed for this type)

6 UINT

**Table 5-12 Assembly of valid settings in Type Info**

o) setting according to used variable type:

Type Bool (BOOL) x o

Type Raw (RAWD) o

**x(1) & x(2): see Table 5 12; empty – not allowed for this type)**

Valid Settings

Variable Type

7 FLOA

8 ARAY

9 STRG

10 RAWD

x o

11 VARI

x x x x x o o x x x x x x x x x x x x x x o o x x x x x x x x x x x x x x o x x x x x x x x x

x x x x (x) (x) (x) (x) x o o x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1) x(1)

The following table shows the mandatory (marked with x) and optional (marked with

Type Signed Integer (SINT) x o o x x Type Unsigned Integer (UINT) x o o x x Type Float (FLOA) x o x x Type Array (ARAY) x o x(1)

Type Struct (STRU) o x(2) **Table 5-13 Assembly of valid settings in Type Info (o – optional, x – mandatory for this type,** 

Using the Verbose Mode helps to understand, analyze and debug the application.

Variable Info (VARI)

o

Type Length (TYLE)

Type String (STRG) o x

Trace Info (TRAI) x

12 FIXP

13 TRAI

x o x x x

14 STRU

x x x x

o x x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2) x(2)

Fixed Point (FIXP) Type Format (TYFM)

15-17 TYFM

TYPR is mandatory,

4 BOOL

5 SINT

x x x x x o

– optional,

0-3 TYLE

The following table shows all combinations of valid settings in Type Info sorted

(x) – mandatory: an ARAY consists of elements from one of that types;

types for which TYFM respectively TYPR is mandatory,

x(1) – mandatory in case array consists of type for which TYFM respectively

x(2) – mandatory in TypeInfo for struct sub-elements in case those consists of

58 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-58-0"></span>**5.2 Message types**

<span id="page-58-1"></span>**5.2.1 Data Messages**

**5.2.2 Control Messages**

**5.3 Services / Commands**

(Service ID), the format, and the required parameters.

**Service ID Dlt Command Name Description** 0x01 SetLogLevel Set the Log Level

0x02 SetTraceStatus Enable/Disable Trace Messages 0x03 GetLogInfo Returns the LogLevel for applications 0x04 GetDefaultLogLevel Returns the LogLevel for wildcards

0x05 StoreConfiguration Stores the current configuration non volatile

0x12 SetDefaultTraceStatus Enable/Disable TraceMessages for wildcards

0x15 GetDefaultTraceStatus Get the current TraceLevel for wildcards

0x06 ResetToFactoryDefault Sets the configuration back to default 0x0A SetMessageFiltering Enable/Disable message filtering 0x11 SetDefaultLogLevel Sets the LogLevel for wildcards

0x13 GetSoftwareVersion Get the ECU software version

0x17 GetLogChannelNames Returns the LogChannel's name 0x1F GetTraceStatus Returns the current TraceStatus

<span id="page-58-3"></span>nonvolatile.

shall be supported:

⌋ (RS\_LT\_00032)

**Note:**

59 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

It is recommended that the defined Dlt Commands can be triggered by the reception

0x20 SetLogChannelAssignment Adds/ Removes the given LogChannel as output path 0x21 SetLogChannelThreshold Sets the filter threshold for the given LogChannel 0x22 GetLogChannelThreshold Returns the current LogLevel for a given LogChannel

of the corresponding Dlt Control Message, and/or via separate C APIs.

0x23 BufferOverflowNotification Report that a buffer overflow occurred

<span id="page-58-2"></span>Dlt Data Messages are assembled as described in chapter 5.1 "Message format".

Dlt Control Messages are mainly used to modify the behavior of the Dlt module at runtime. They allow things like changing the communications bus to send Dlt data messages, modifying the filter level, configuration can be triggered to be stored

The following chapters describe the defined Dlt Commands, including an unique ID

**[PRS\_Dlt\_00635]** ⌈The following Dlt Commands using the following Services IDs

Command 1 opt.: Command <2…n>

60 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00187]** ⌈Control messages are normal Dlt messages with a Base Header, an optional Extension Header, and a payload. The payload consists of one or more tuples of the Service ID, transmitted as 32-bit unsigned integer and the contained

HTYP2 MCNT LEN MSIN **NOAR Service ID** Parameters **Service ID** Parameters

*Figure 15 –Verbose Mode message*

Note: For most of the Commands, the Extension Header is not needed (Fig. 15). It is

**[PRS\_Dlt\_01040] Usage of NOAR in Control Messages** ⌈If a Control Message is

of Service IDs / Commands sent in that Control Message.⌋ (RS\_LT\_00032)

sent, the Base Header field "NOAR" (Number of arguments) shall contain the number

**[PRS\_Dlt\_01041] Avoid overlapping requests or responses for a single Service ID** ⌈If there exists a specified response to a certain request / Service ID, each request

shall be responded before the next request for the same Service ID is allowed to be

**[PRS\_Dlt\_01042] Order of request execution and response** ⌈If a Control Message

is sent with more than one Service IDs / Commands ("NOAR" > 1), the requests shall

be executed in the same sequence as in the Control Message. The response for one

request shall be generated, before the next request is processed. The responses to

the commands shall be sent in the same sequence as in the request Control

Note: The generated responses can be sent all in one Control Message again

("NOAR" > 1) or can be split into more Control Messages.

If one Control Message contains for example

1) Response "GetLevel\_x = old level";

3) Response "GetLevel\_x = new level ";

2) Response "SetLevel\_x = OK for new level ";

 1) Request "GetLevel\_x"; 2) Request "SetLevel\_x"; 3) Request "GetLevel\_x";

the result in the response needs to be:

**Base Header Payload**

needed e.g. for the "Call SWC Injection" command.

parameters. ⌋ (RS\_LT\_00032)

sent out.⌋ (RS\_LT\_00032)

Message.⌋ (RS\_LT\_00032)

<span id="page-60-0"></span>**5.3.1 Set Log Level**

**[PRS\_Dlt\_01057]** ⌈

**Request Parameter**

**3 contextIdLeng th**

**Response Parameter**

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00194]** ⌈

**Request Parameter**

*Service name:* SetLogLevel *Service\_ID [hex]* 0x00000001 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* SetLogLevelLong *Service\_ID [hex]* 0x000000025 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description**

**1 applIdLength** uint8 +One byte length info: number of characters for Application-

range

blocked

1 == NOT\_SUPPORTED

2 == ERROR *Description:* Set the pass through range for log messages for a given combination of

This field shall be filled with zeros.

used *6 reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't care")

If this field equals 0, the command shall be ignored. +

If this field equals equals 0, the command shall be ignored.+

can be in the range of DLT\_LOG\_FATAL to

if set to 0 all messages from this Context ID are

If this field is filled with NULL all log level for all Context IDs

If this field is filled with NULL all Context IDs belonging to

is only interpreted if **Application ID** is not NULL

if set to -1 the default log level for this ECU will be

DLT\_LOG\_VERBOSE for setting the pass through

uint8 +One byte length info: number of characters for Context-ID;

ID;

**2 applicationId** uint8 +Representation of the Application ID. +

**4 contextId** uint8 +Representation of the Context ID. +

**5 newLogLevel** sint8 the new log level to set

*Number Name* **Type Description 1 status** uint8 0 == OK

*Number Name* **Type Description**

Application ID/ Context ID.

**1 applicationId** 4\*uint8 Representation of the Application ID.

**2 contextId** 4\*uint8 Representation of the Context ID

61 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

the given Application ID are set.

on this ECU are set.

can be in the range of DLT\_LOG\_FATAL to

*4 reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't care")

1 == NOT\_SUPPORTED

2 == ERROR *Description:* Set the pass through range for log messages for a given combination of

Update the LogLevel setting within the Dlt module and inform all registered

Applications with the Application ID which has been provided by the Dlt\_SetLogLevel

This field shall be filled with zeros.

DLT\_LOG\_VERBOSE for setting the pass through range if set to 0 all messages from this Context ID are blocked if set to -1 the default log level for this ECU will be used

**3 newLogLevel** sint8 the new log level to set

Application ID/ Context ID.

*Number Name* **Type Description 1 status** uint8 0 == OK

**[PRS\_Dlt\_00195]** ⌈Action to process:

**Response Parameter**

⌋ (RS\_LT\_00032)

service.⌋ (RS\_LT\_00032)

62 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

If this field is filled with NULL all trace status for all

if set to -1 the default trace status for this ECU will

If this field equals 0, the command shall be ignored.+

 If this field is filled with NULL all Context IDs belonging to the given Application ID are set. is only interpreted if **Application ID** is not NULL

Context IDs on this ECU are set.

can be 1 – for On and 0 – for Off

be used

1 == NOT\_SUPPORTED

This field shall be filled with zeros.

*4 reserved* 4 bytes Reserved - These 4 bytes shall be ignored (i.e.: "don't care").

2 == ERROR *Description:* Called to enable or disable trace messages for a given tuple of Application ID /

63 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Application-ID;

**1 applIdLength** uint8 +One byte length info: number of characters for

**2 applicationId** uint8 +Representation of the Application ID. +

<span id="page-62-0"></span>**5.3.2 Set Trace Status**

*Service name:* SetTraceStatus *Service ID [hex]* 0x00000002

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description**

*Number Name* **Type Description 1 status** uint8 0 == OK

Context ID.

*Number Name* **Type Description**

*Service name:* SetTraceStatusLong

*Service ID [hex]* 0x0000026

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**1 applicationId** 4\*uint8 Representation of the Application ID.

**2 contextId** 4\*uint8 Representation of the Context ID

**3 newTraceStatus** sint8 the new trace status to set

**[PRS\_Dlt\_00196]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_01058]** ⌈

**Request Parameter**

*:*

*:*

If this field equals 0, the command shall be ignored.+

if set to -1 the default trace status for this ECU will

can be 1 – for On and 0 – for Off

**3 contextIdLength** uint8 +One byte length info: number of characters for Context-

**6 reserved** 4 bytes Reserved – These 4 bytes shall be ignored (i.e.: "don't care")

2 == ERROR

*Description:* Set the pass though range for log messages for a given combination of

be used

1 == NOT\_SUPPORTED

This field shall be filled with zeros.

ID;

+

**4 contextId** uint8 +Representation of the Context ID.

**5 newTraceStatus** Sint8 the new trace status to set

*Number Name* **Type Description 1 status** uint8 0 == OK

Application ID/ Context ID

**Response Parameter**

⌋ (RS\_LT\_00032)

64 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-64-0"></span>**5.3.3 Get Log Info**

**[PRS\_Dlt\_00197]** ⌈

**Request Parameter**

**Response Parameter**

*Service name:* GetLogInfo *Service ID [hex]* 0x00000003 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description 1 options** uint8 1 - reserved

*Number Name* **Type Description**

 2 - reserved 3 - reserved 4 - reserved

**2 applicationId** 4\*uint8 Representation of the Application ID.

**3 contextId** 4\*uint8 Representation of the Context ID

requested

information

requested

requested

*4 reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't

5 - unused – Information about unregistered

Application ID and Context ID

care") This field shall be filled with zeros.

Application IDs and Context IDs cannot be

 **6** - Information about registered Application IDs and Context IDs with log level and with trace status

 **7** - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

 If this field is filled with NULL all Application IDs with all Context IDs registered with this ECU are

 If this field is filled with NULL all Context IDs belonging to the given Application ID are

is only interpreted if **Application ID** is not NULL

65 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**5** - Information about unregistered Application IDs

**6** - Information about registered Application IDs and Context IDs with log level and with trace status

**7** - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

In this case the control message shall be in Verbose Mode

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request entry of

**9** – RESPONSE DATA OVERFLOW – If the

**1 status** uint8 **1** - NOT\_SUPPORTED

*2 applicationIds* LogInfoType NULL if status == 1 or 2

**2** - DLT\_ERROR 3 - reserved 4 - reserved

and Context IDs

Application ID and Context ID

**8** – NO matching Context IDs

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

care"). This field shall be filled with zeros.

generated response is too large.

information

**NOTE:**

"options".

appIdCount (uint16) appIdInfo[] (struct[]) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextId (uint8[4])

 traceStatus (uint8) ' contextDescLen (uint8) ' contextDesc[] (uint8[]) ' appDescLen (uint8) ' appDesc[] (uint8[])

including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command GetLogInfo has been requested with a "reserved"

*3 reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't

*Description:* Called to request information about registered Applications and their Contexts

options value, NOT\_SUPPORTED shall be returned.

⌋ (RS\_LT\_00032, RS\_LT\_00033)

*Service name:* GetLogInfoLong *Service ID [hex]* 0x00000027 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description**

**[PRS\_Dlt\_01059]** ⌈

**Request Parameter**

66 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

5 - unused – Information about unregistered

Application ID and Context ID

uint8 +One byte length info: number of characters for

uint8 +One byte length info: number of characters for

Application IDs and Context IDs cannot be

 **6** - Information about registered Application IDs and Context IDs with log level and with trace status

 **7** - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

If this field equals equals 0, the command shall be

If this field equals 0, the command shall be ignored.+

**5** - Information about unregistered Application IDs

**6** - Information about registered Application IDs and Context IDs with log level and with trace status

**7** - Information about registered Application IDs and Context IDs with log level and with trace status information and all textual descriptions of each

In this case the control message shall be in Verbose Mode

If the response is not of the status 1, 2, 8 or 9 it should be the same that is used in the request entry of

**9** – RESPONSE DATA OVERFLOW – If the

**1 options** uint8 1 - reserved

**2 applicationIdLe ngth**

**4 contextIdLengt h**

**Response Parameter**

 2 - reserved 3 - reserved 4 - reserved

requested

information

Application-ID;

ignored.+

Context-ID;

**2** - DLT\_ERROR 3 - reserved 4 - reserved

and Context IDs

Application ID and Context ID

**8** – NO matching Context IDs

generated response is too large.

information

**NOTE:**

**3 applicationId** uint8 +Representation of the Application ID.

**5 contextId** uint8 +Representation of the Context ID.

*Number Name* **Type Description**

**1 status** uint8 **1** - NOT\_SUPPORTED

+

+

67 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

"options".

For status 6 or 7 (7 prefixed with '):

logLevel (enum 0x00 .. 0x06)

care"). This field shall be filled with zeros.

 traceStatus (uint8) contextDescLen (uint8) contextDesc[] (uint8[]) appDescLen (uint8) appDesc[] (uint8[])

including the corresponding IDs, log levels, trace statuses and descriptions if requested. Also used to report added or deleted registrations of Application IDs and Context IDs. If the command GetLogInfo has been requested with a "reserved"

*3 reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't

*Description:* Called to request information about registered Applications and their Contexts

options value, NOT\_SUPPORTED shall be returned

⌋ (RS\_LT\_00032)

appIdCount (uint16) appIdInfo[] (struct[]) appIdLen(uint8) appID (uint8[4]) contextIdCount (uint16) contextIdInfoList[] (struct[]) contextIdLen(uint8) contextId (uint8[4])

*2 applicationIds* LogInfoType NULL if status == 1 or 2

68 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-68-0"></span>**5.3.4 Get Default Log Level**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* GetDefaultLogLevel *Service ID [hex]* 0x00000004

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*2 logLevel* uint8 Actual log level *Description:* Returns the actual default log level.

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*Description:* Called to store the actual Dlt configuration nonvolatile.

**[PRS\_Dlt\_00198]** ⌈

**Request Parameter**

**Response Parameter**

<span id="page-68-1"></span>⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00199]** ⌈

**Request Parameter**

**Response Parameter**

**5.3.5 Store Configuration**

*Service name:* StoreConfiguration *Service ID [hex]* 0x00000005

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (RS\_LT\_00032, RS\_LT\_00039)

*:*

*none*

*:*

*none*

69 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

1 == NOT\_SUPPORTED

1 == NOT\_SUPPORTED

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

<span id="page-69-0"></span>**5.3.6 Reset to Factory Default**

*Service ID [hex]* 0x00000006

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* ResetToFactoryDefault

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*Number Name* **Type Description** *1* **newstatus** Uint8 0 – OFF

*Number Name* **Type Description** *2 status* uint8 0 == OK

**[PRS\_Dlt\_00200]** ⌈

**Request Parameter**

**Response Parameter**

<span id="page-69-1"></span>⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00205]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00040)

**5.3.7 SetMessageFiltering**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* SetMessageFiltering *Service ID [hex]* 0x0000000A

*:*

*none*

*:*

70 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

1 == NOT\_SUPPORTED

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response.

1 – ON

*Description:* Called to switch on/off the message filtering by the Dlt module.

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response

1 == NOT\_SUPPORTED

*Description:* Called to set the Dlt configuration back to factory defaults.

can be in the range of DLT\_LOG\_FATAL to

 if set to 0 all messages are blocked if set to -1 all messages pass the filter

This field shall be filled with zeros.

Context IDs. If not supported, NOT\_SUPPORTED shall be the response.

can be 1 – for On and 0 – for Off

This field shall be filled with zeros.

1 == NOT\_SUPPORTED

*4 Reserved* 4\*uint8 Reserved – These 4 bytes shall be ignored (i.e.: "don't care").

1 == NOT\_SUPPORTED

*Description:* Called to modify the pass through range for log messages for all not explicit set

2 == ERROR

**[PRS\_Dlt\_00381]** ⌈Action to process: Update the LogLevel filter for all wildcard

*2 reserved* 4 bytes These 4 bytes shall be ignored (i.e.: "don't care")

<span id="page-70-1"></span>entries according to the provided newLogLevel.⌋ (RS\_LT\_00032)

DLT\_LOG\_VERBOSE for setting the pass through range

<span id="page-70-0"></span>**5.3.8 Set Default LogLevel**

*Service name:* SetDefaultLogLevel *Service\_ID [hex]* 0x00000011 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*1 newLogLevel* sint8 the new log level to set

**[PRS\_Dlt\_00380]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00383]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

**5.3.9 Set Default Trace Status**

*Service\_ID [hex]* 0x00000012 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* SetDefaultTraceStatus

*Number Name* **Type Description**

*Number Name* **Type Description** *1 Status* uint8 0 == OK

*1 newTraceStatus* sint8 the new trace status to set

71 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

2 == ERROR

*Description:* Called to enable or disable trace messages for all not explicit set Context IDs. If not supported, NOT\_SUPPORTED shall be the response.

<span id="page-71-0"></span>**5.3.10 Get ECU Software Version**

*Service name:* GetSoftwareVersion

*Number Name* **Type Description**

*Number Name* **Type Description** *1 Status* uint8 0 == OK

*Description:* Getting the ECU's software version

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*Description:* Returns the actual default trace status.

*2 traceStatus* uint8 Actual Trace Status 0 - off, 1 - on

*2 Length* uint32 Length of the string swVersion

*3 swVersion* char[] String containing the ECU software version

*Service\_ID [hex]* 0x00000013 *Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[PRS\_Dlt\_00393]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00494]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

*:*

*none*

<span id="page-71-1"></span>**5.3.11 Get Default Trace Status**

*Service ID [hex]* 0x00000015

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* GetDefaultTraceStatus

*none*

72 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

1 == NOT\_SUPPORTED

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

2 == ERROR

73 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

If not supported, NOT\_SUPPORTED shall be the response.

2 == ERROR

1 == NOT\_SUPPORTED

1 == NOT\_SUPPORTED

2 == ERROR

names. *3 logChannelNames* 4\*uin8[] List of Log Channel names. Array on each 4 byte

If not supported, NOT\_SUPPORTED shall be the response.

*2 countIf* uin8 Count of transmitted interface (i.e. LogChannel)

<span id="page-72-0"></span>**5.3.12 Get LogChannel Names**

*Service ID [hex]* 0x00000017

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* GetLogChannelNames

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*Description:* Called to get all available communication interfaces.

**[PRS\_Dlt\_00502]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

<span id="page-72-1"></span>**5.3.13 Get Trace Status**

*Service name:* GetTraceStatus *Service ID [hex]* 0x0000001F

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*1 applicationId* 4\*uint8 Addressed Application ID *2 contextId* 4\*uint8 Addressed Context ID

*2 traceStatus* uint8 Actual Trace Status 0 - off, 1 - on *Description:* Returns the actual trace status for the addressed tuple of

ApplicationID/ContextID.

**[PRS\_Dlt\_00638]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

*:*

*:*

*none*

uint8 One byte length info: number of characters for

1 == NOT\_SUPPORTED

uint8 One byte length info: number of characters for Context-

Application-ID;

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response.

ID;

74 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

2 == ERROR *Description:* Adds or removes the addressed tuple of ApplicationID/ContextID from the

*4 addRemoveOp* uint8 **0:** Remove the addressed tuple of ApplicationID/Context

ID from the addressed LogChannel

the addressed LogChannel

1 == NOT\_SUPPORTED

1: Add the addressed tuple of ApplicationID/ContextID to

**[PRS\_Dlt\_01060]** ⌈

**Request Parameter**

*1 applicationIdLe ngth*

*3 contextIdLengt h*

**Response Parameter**

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00637]** ⌈

**Request Parameter**

**Response Parameter**

*:*

*Service ID [hex]* 0x00000020

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*:*

*Service name:* GetTraceStatusLong

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

<span id="page-73-0"></span>**5.3.14 Set LogChannel Assignment**

*Service name:* SetLogChannelAssignment

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*1 applicationId* 4\*uint8 Addressed Application ID *2 contextId* 4\*uint8 Addressed Context ID

*3 logChannelName* 4\*uint8 Name of the addressed LogChannel

*2 applicationId* uint8 Addressed Application ID

*4 contextId* uint8 Addressed Context ID

ApplicationID/ContextID.

*2 traceStatus* uint8 Actual Trace Status 0 - off, 1 - on *Description:* Returns the actual trace status for the addressed tuple of

*Service ID [hex]* 0x00000028

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

addressed LogChannel.

*Service name:* SetLogChannelAssignmentLong

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

addressed LogChannel.

*2 applicationId* uint8 Addressed Application ID

*4 contextId* uint8 Addressed Context ID

⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_01061]** ⌈

**Request Parameter**

*h*

**Response Parameter**

⌋ (RS\_LT\_00032)

*:*

*Service ID [hex]* 0x00000029

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*1 applicationIdLengt*

If not supported, NOT\_SUPPORTED shall be the response.

Application-ID;

*3 contextIdLength* uint8 One byte length info: number of characters for Context-

*6 addRemoveOp* uint8 **0:** Remove the addressed tuple of ApplicationID/Context

2 == ERROR *Description:* Adds or removes the addressed tuple of ApplicationID/ContextID from the

If not supported, NOT\_SUPPORTED shall be the response.

ID;

*5 logChannelName* uint8 Name of the addressed LogChannel

uint8 One byte length info: number of characters for

ID from the addressed LogChannel

the addressed LogChannel

1 == NOT\_SUPPORTED

1: Add the addressed tuple of ApplicationID/ContextID to

75 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

76 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-75-0"></span>**5.3.15 Set LogChannel Threshold**

*Service ID [hex]* 0x00000021

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* SetLogChannelThreshold

*Number Name* **Type Description**

*Number Name* **Type Description** *1 Status* uint8 0 == OK

*2 logLevelThreshold* uint8 **0** - DLT\_LOG\_OFF

*3 traceStatus* uint8 0: Trace Messages blocked

*2 traceStatus* uint8 Actual Trace Status 0 - off, 1 - on

*1 logChannelName* 4\*uint8 Name of the addressed LogChannel

 - DLT\_LOG\_FATAL - DLT\_LOG\_ERROR - DLT\_LOG\_WARN - DLT\_LOG\_INFO - DLT\_LOG\_DEBUG - DLT\_LOG\_VERBOSE

1: Trace Messages can pass

1 == NOT\_SUPPORTED

2 == ERROR

If not supported, NOT\_SUPPORTED shall be the response.

*Description:* Sets the LogLevel and the TraceStatus for the addressed LogChannel.

**[PRS\_Dlt\_00639]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

*:*

<span id="page-76-0"></span>**5.3.16 Get LogChannel Threshold**

*Service ID [hex]* 0x00000022

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* GetLogChannelThreshold

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*2 logLevelThreshold* uint8 0 == DLT\_LOG\_OFF

*1 logChannelName* 4\*uint8 Name of the addressed LogChannel

*3 traceStatus* uint8 0 == Trace Messages are blocked

1 == NOT\_SUPPORTED

1 == DLT\_LOG\_FATAL 2 == DLT\_LOG\_ERROR 3 == DLT\_LOG\_WARN 4 == DLT\_LOG\_INFO 5 == DLT\_LOG\_DEBUG 6 == DLT\_LOG\_VERBOSE

1 == Trace Messages can pass

2 == ERROR

*Description:* Returns the LogLevel and the TraceStatus for the addressed LogChannel. If not supported, NOT\_SUPPORTED shall be the response.

**[PRS\_Dlt\_00640]** ⌈

**Request Parameter**

**Response Parameter**

<span id="page-76-1"></span>⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00769]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00037)

*:*

**5.3.17 BufferOverflowNotification**

*Service ID [hex]* 0x00000023

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* BufferOverflowNotification

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*:*

77 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

2 == ERROR *3 overflowCounter* unit32 Counter for the amount of lost Dlt messages since last

*Description:* The Dlt module sends this message when the dlt message buffer overflows. If not supported, NOT\_SUPPORTED shall be the response.

1 == NOT\_SUPPORTED

sent MessageBufferOverflow message

<span id="page-77-0"></span>**5.3.18 Call SWC Injection**

**[PRS\_Dlt\_00220]** ⌈

**Request Parameter**

**Response Parameter**

⌋ (RS\_LT\_00032)

*:*

*Service name:* CallSWCInjection

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

message with the provided data. ⌋ (RS\_LT\_00032)

*Service ID [hex]* 0x00000FFF ... 0xFFFFFFFF

*Number Name* **Type Description**

*Number Name* **Type Description** *1 status* uint8 0 == OK

*1 dataLength* uint32 length of the provided data *2 data[]* uint8[] data to provide to the application

78 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00217]** ⌈CallSWCInjection messages shall be forwarded to the according application. The Service ID 0xFFF to 0xFFFFFFFF are reserved for this purpose. The

value is user defined and can be freely used by an application. ⌋ (RS\_LT\_00032)

**[PRS\_Dlt\_00218]** ⌈In the case of a CallSWCInjection message, the Application ID (APID), Context ID (CTID) and the Session ID (SEID) shall be filled in the header. The pair of APID and CTID together with the SEID identifies a unique client server interface of an application/runnable which is called in respect to reception of this

**[PRS\_Dlt\_00219]** ⌈If a unique identification is not possible (this pair does not exist, is

1 == NOT\_SUPPORTED

2 == ERROR 3 == PENDING *Description:* Used to call a function in an application. If the Injection feature is disabled and/or not implemented, NOT\_SUPPORTED shall be the response.

not registered yet) the response shall be NOT\_SUPPORTED. ⌋ (RS\_LT\_00032)

79 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-78-0"></span>**5.3.19 DLT Commands (deprecated)**

0x07 SetComInterfaceStatus

 0x10 SetUseExtendedHeader 0x14 MessageBufferOverflow 0x16 GetComInterfacelStatus

 0x19 GetVerboseModeStatus 0x1A GetMessageFilteringStatus

0x1E GetUseExtendedHeader

 0x1B GetUseECUID 0x1C GetUseSessionID 0x1D GetUseTimestamp

0x24 SyncTimeStamp

⌋ (RS\_LT\_00002)

 0x09 SetVerboseMode 0x0C GetLocalTime 0x0D SetUseECUID 0x0E SetUseSessionID 0x0F SetUseTimestamp

0x08 SetComInterfaceMaxBandwidth

0x18 GetComInterfaceMaxBandwidth

any more:

**[PRS\_Dlt\_00641]** ⌈ The following Dlt Commands are deprecated and not supported

<span id="page-79-0"></span>**5.4 External Client / Tool**

external client.

**Offset Length** 

**(byte)**

4 9 Timestamp

12 1 + n ECU ID

⌋ (RS\_LT\_00002)

13 + n **Dlt log or trace message**

Verbose Mode) and to Control Messages.

54 02 ("DLT"+0x2). ⌋ (RS\_LT\_00002)

<span id="page-79-1"></span>**5.4.1 Extensions for storing in a database/file**

message before it stores the message.

**Dlt log or trace storage extension** 0 4 DLT-Pattern "DLT"+0x02

Base Header

Payload

**Table 5-14 Storage Header to store in front of a Dlt message.** 

The Dlt module can leave out some information in the header like the ECU ID. Therefore, it is important to store some additional information by the receiving

sequences and timely dependencies by a diagnostic and visualization tool.

**Name Description**

5 seconds Unsigned integer 32 bit

4 nanoseconds Singed integer 32 bit

pattern is for some error recoveries if the byte-stream or file is broken.

For additionally storing useful information like the timestamp of the receiver and the ECU ID a Storage Header shall be added in front of every received Dlt message. Because the ECU ID can be omitted by the sending Dlt side, the receiver shall add this information at receiving time. The Timestamp is also for a better calculation of

Additionally at the beginning of the Storage header a pattern shall be attached. This

**[PRS\_Dlt\_00405]** ⌈An external client shall add the Storage Header to a received Dlt

in Hex 0x 44 4C 54 02

1 Length of ECU ID 1 byte length info: number of characters for ECU-ID;

n ECU ID <n> ASCII characters for ECU-ID

Extension Header (if contained in the message)

nanoseconds of the second (between 0 – 999.999.999)

seconds since 01.01.1970 (Unix time)

80 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00427]** ⌈The first entry in the Storage Header shall be a pattern 0x 44 4C

Note: The Storage Header is applied to Data Messages (Verbose Mode and Non-

81 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00404]** ⌈If an external client receives a message it shall store the time when it receives the message additionally to the message in the storage header. ⌋

**[PRS\_Dlt\_00292]** ⌈If an external client receives a message it shall store the ECU ID when it receives the message additionally to the message in the storage header. ⌋

(RS\_LT\_00002)

<span id="page-80-0"></span>(RS\_LT\_00002)

**5.5.1 States** 

<span id="page-80-1"></span>**5.5 Sequences (lower layer)**

N /A – The Dlt Protocol does not specify any states.

82 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Sequence 1 – Transmission of Dlt Data Message**

Dlt User DLT DLT Logging Tool

Apply Message filtering() Select target LogChannel() Check Message Length()

Send DLT LogMessage()

Apply current LogChannel threshold() Increase Dlt Message Counter() Add Message to LogChannel Buffer()

<span id="page-81-0"></span>**5.5.2 Control flow / Transitions**

**sd Tx Dlt Message**

**5.5.2.1 Transmission of Dlt Data Message**

Send LogMessage()

OK (Message has been added)

Dlt Command "SetMessageFiltering" to DISABLED; I.e.: All Dlt Messages (Log- AND Trace) shall be sent

DLT ControlMessage()

Disable Dlt Message filtering()

Set all registered Application to "verbose"

Set all registered Appications to TraceStauts == TRUE

Confirmation of new filter setting()

Dlt Command "SetMessageFiltering" response

**5.5.2.2 Set LogLevel Filter**

**loop Update the Message filter settings of all registered Applications**

Inform Application about new Logfilter setting()

Inform Application about Trace Status setting()

**sd SetMessageFiltering**

83 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Sequence 2 - Set LogLevel Filter**

Application DLT DLT Logging Tool

**5.5.2.3 Buffer Overflow**

Send LogMessage()

**sd BufferOv erflow**

**loop** 

84 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**Sequence 3- Buffer Overflow**

Application DLT DLT Logging Tool

**! Not enough Buffer av ailable !**

Discard Message() Set BufferOverflowFlag()

Start

BufferOverflowTimer() :Error: NO BUFFER

**loop Send and update Loss Counter as long as Buffer is full**

Send Message "BufferOverflow"

<span id="page-84-0"></span>**5.6 Error Handling**

<span id="page-84-1"></span>**5.6.1 Error messages**

**5.6.1.1 Buffer Overflow**

configured time span. ⌋ (RS\_LT\_00037)

one of the following cases:

⌋ (RS\_LT\_00032)

current configuration

**5.6.1.2 Answering a Command with "ERROR"**

Another Dlt Command is currently in progress

85 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00648]** ⌈If a Dlt Message Buffer Overflow occurs, the Control Message with the Service ID 0x23 (BufferOverflowNotification) shall be sent.⌋ (RS\_LT\_00037)

**[PRS\_Dlt\_00649]** ⌈The status of the Dlt Message Buffer shall be cyclically checked.

**[PRS\_Dlt\_00650]** ⌈The Dlt module shall answer a Dlt Command with "ERROR" if

**[PRS\_Dlt\_00642]** ⌈If the Dlt module receives a Dlt command using a Service ID which is neither specified in chapter "Dlt Command" nor in chapter "Dlt Commands

(deprecated)", the Dlt module shall answer with "ERROR". ⌋ (RS\_LT\_00032)

At least one of the received parameter values cannot be matched to the

**Note:** The Service BufferOverflowNotification is defined in chapter 5..3.

The minimum time interval of sending the Dlt Overflow Message shall be configurable, i.e.: do not send more than one Dlt Overflow Message within the

**5.6.1.3 Answering a Command with "NOT SUPPORTED"**

receives one of the following Dlt Commands:

0x08 SetComInterfaceMaxBandwidth

0x07 SetComInterfaceStatus

 0x10 SetUseExtendedHeader 0x14 MessageBufferOverflow 0x16 GetComInterfacelStatus

 0x19 GetVerboseModeStatus 0x1A GetMessageFilteringStatus

0x1E GetUseExtendedHeader

retries shall be configurable. ⌋ (RS\_LT\_00030)

0x18 GetComInterfaceMaxBandwidth

 0x09 SetVerboseMode 0x0A SetMessageFiltering

 0x0C GetLocalTime 0x0D SetUseECUID 0x0E SetUseSessionID 0x0F SetUseTimestamp

 0x1B GetIseECUID 0x1C GetUseSessionID 0x1D GetUseTimestamp

<span id="page-85-0"></span>⌋ (RS\_LT\_00032)

**5.6.2 Error resolution**

**5.6.2.1 Transmission Retry** 

implementation of the Dlt Module.

**[PRS\_Dlt\_00644]** ⌈The Dlt module shall respond with "DLT\_NOT\_SUPPORTED" if it

86 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

**[PRS\_Dlt\_00651]** ⌈In case an error occurred while trying to send a Dlt Message on the bus, the Dlt module shall re-try to send it. The maximum amount of transmission

**Note:** This is not part of the Dlt Protocol itself, but recommended for the

<span id="page-86-0"></span>**6 Protocol usage and guidelines**

<span id="page-86-1"></span>**6.1 Proposal for usage of Log Levels**

**6.1.1 Log Level FATAL (DLT\_LOG\_FATAL)**

message a (sub-)system can log.

but that might be recoverable.

root cause of subsequent errors.

components

a corrupted boot environment

**6.1.2 Log Level ERROR (DLT\_LOG\_ERROR)**

<span id="page-86-2"></span>means).

Examples:

Examples:

The log levels as defined in *[5.1.1.4](#page-22-0)* [Conditional "Message](#page-22-0) Info" by PRS\_Dlt\_00619 bear an implied semantics. This section gives a recommendation on how to use different log levels, i.e. which kind of event should be reported by which log level. However, this section is purely informational. That is, the log message producer

SHOULD comply to this section but MAY choose to imply a different semantics. Also, the log message consumer SHALL NOT derive actions from messages of certain log levels without additional agreement (e.g. by negotiating a common profile by different

Fatal, unrecoverable error. Accordingly, these messages should occur on very rare occasions. The whole (sub-)system's stability might be endangered. Should be used

 a hardware component that is vital for (sub-)system startup fails or is missing a critical application, service or other software component exited unexpectedly

Errors denote conditions that will cause the (sub-)system to stop working correctly

a network connection that is required for correct functionality is failing

Used if correct behavior cannot be ensured. Something that's concerning but not causing the operation to abort. The condition might become a problem in the future

resulting in an error, or might not. Runtime situations that are undesirable, unexpected and potentially lead to an error or cause application oddities, but everything still under control. Automatic recovery from the situation exists (e.g. a handled exception) and the application can continue. Warnings may give hints at the

missing or failing non-vital services, applications or other software

before a (sub-)system enters a failsafe state (e.g. emergency shutdown) or if it encounters an error that will most likely cause an imminent crash. Often the last

<span id="page-86-3"></span>may also be used if an application exits due to a fatal error

hardware on which an application depends is inaccessible

<span id="page-86-4"></span>a required file is missing, inaccessible or corrupted

**6.1.3 Log level WARNING (DLT\_LOG\_WARNING)**

87 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

Examples:

Examples:

systems. Examples:

bad login attempts

unexpected data during import jobs

result in faulty behavior

switching from a primary to backup server

number of resources in a pool getting low

not enough disk space for a core dump

**6.1.4 Log level INFO (DLT\_LOG\_INFO)**

events that are normal but somehow important.

startup / shutdown of an application

a long running job is starting and ending

**6.1.5 Log level DEBUG (DLT\_LOG\_DEBUG)**

entry and exit points into functions

 information about received events network connection information

debugging information of connected hardware

function parameters passed

array dumps though

return values

 successful completion of significant transactions entries and exits from key areas of an application

successful initialization

an unusual-but-expected timeout in an operation

short loss of network or database connectivity as long as it does not inevitably

<span id="page-87-0"></span>processes exceed their maximum execution time as per specification

Should give an overview of major state changes providing high level context for understanding any warnings or errors that also occur. It can be used on runtime

errors or connection loss of connected devices that do not affect the system's

Fine-grained debug-level messages. Detailed, diagnostically helpful, information for programmers, normally of use only when debugging a program. This and below log levels should only be used for development and testing and disabled for production

values, value changes or state changes of key variables, usually not complete

key system and hardware information on startup / shutdown

external devices connected / detached (e.g. USB drives)

stability (e.g. mobile phones, multimedia devices, ...)

<span id="page-87-1"></span>information vital for determining key performance indicators (KPI)

88 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

other significant information to reconstruct the flow through the system

<span id="page-88-0"></span>**6.1.6 Log level VERBOSE (DLT\_LOG\_VERBOSE)**

dump of buffers, arrays or memory segments

information about loops and iterations

detailed hardware state information

detailed network information

information. Examples:

Even more fine-grained information than DEBUG. Should be used for in-depth debug

89 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-89-0"></span>**7 Configuration specification** 

**7.1 Base Header**

**7.1.1 Header Type 2 (HTYP2)**

With Source File Name

**7.1.2 Message Info (MSIN)**

**7.2 Extension Header**

and Line Number

<span id="page-89-1"></span>This chapter lists all parameter the Dlt Protocol uses.

Long Name Short Name Description

Long Name Short Name Description

Long Name Short Name Description

Long Name Short Name Description ECU ID (optional) ECU Name of ECU Application ID (optional) APID Application ID Context ID (optional) CTID Context ID Session ID (optional) SEID Session ID

Length LEN Length of Dlt Message

<span id="page-89-2"></span>Message ID (c) MSID Unique message ID for

With ECU ID WEID Flag for ECU ID field usage

With Tags WTGS Flag for tags field usage

With Session ID WSID Flag for Session ID field usage

<span id="page-89-3"></span>With Privacy Level WPVL Flag for Privacy Level field usage

Header Type 2 HTYP2 Meta information about the Headers Message Counter MCNT Message counter of Dlt messages

Message Info (c) MSIN Meta information about the payload

Number of Arguments (c) NOAR Number of arguments contained in payload ns-Timestamp (c) TMSP2 Timestamp with nanoseconds resolution

Content Information CNTI Verb/Non-Verb Data msg or Control msg.

With App- and Context ID WACID Flag for App- and Context ID fields usage

<span id="page-89-4"></span>Message Type MSTP Identification of the type of Dlt message Message Type Info MTIN Additional information of the message type

File Name FINA LT- message origin: Source file name Line Number LINR LT- message origin: Line number in file

Privacy Level PRLV Privacy level of message content

Tags TAGS Tags for filtering purposes

WSFLN Flag for Source File Name and Line Number

fields usage

Version number VERS Contains the used Dlt Protocol Version

90 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol

<span id="page-90-0"></span>**7.3 Published Information**

Published information contains data defined by the implementer of the SW module that does not change when the protocol is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

91 of 91 Document ID 787: AUTOSAR\_PRS\_LogAndTraceProtocol