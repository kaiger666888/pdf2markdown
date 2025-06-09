Added DltProtocolVersion Parameter Added Privacy flags and message tags

 Added subcontainer and definition for parameter DltLogLevelThreshold and

Changed Document Status from Final

for DltGeneralNvRAMSupport. Assigned new ID for Imported Types

because of duplicated ID Minor corrections and bugfixes

Tracing to RS LogAndTrace

Interaction DLT <> DEM removed

Added APIs regarding Rx data path

Dlt Protocol moved to PRS Dlt Protocol

Editorial changes

Editorial changes

Editorial changes

to published

Minor corrections

Editorial changes

specification

Introduced use of StbM

Removed redundant items

Major rework of the SWS Dlt

Removed interaction with DCM

No content changes

Bugfixes and corrections

**Document Title** Specification of Diagnostic Log

and Trace

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Management

Management

Management

Release

Release

Release

Release

Release

Release Management

Release Management

Management

Management

**Document Identification No** 351

1 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

SWS\_Dlt\_00515, SWS\_Dlt\_00516, SWS\_Dlt\_00332, SWS\_Dlt\_0028

**Document Change History**

Minor corrections

 Minor corrections Editorial changes

documentation

SWS\_BSWGeneral

Dcm interfaces

transmission mode

message specification

Update of interface to Dcm

(Dlt\_ReadData)

Initial Release

Changed requirements:

Changed SWS\_Dlt\_00477

Removed chapter(s) on change

Reworked according to the new

Modeling of Services: introduction of

formal descriptions of service interfaces

 Added Dlt control messages for getting values of modifiable parameters Modification and update of Dem and

Added FIBEX example for non verbose

Bug fixes and extension of Dlt control

 Update of communication with Dem (Dem\_GetEventFreezeFrameData)

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Disclaimer**

in writing from the publisher.

work.

3 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Introduction and functional overview**

communication bus (via a logging tool) at every ECU startup.

The Dlt module is located on top of the PduR and below the RTE.

Basic Software module Dlt.

information visible outside the ECU.

log/trace information on the bus.

**Please note:**

This specification describes the functionality and the configuration of the AUTOSAR

It receives log information from DET, DEM, SW-Cs, or trace information of the RTE.

In addition, the NvM module can be optionally used to store an updated filter setting of the Dlt module persistently. This enables the ECU to transmit log/trace information with the desired level without the need of an explicit setup request coming from the

The Dlt module transmits this data via communication busses to make this

For this purpose, the Dlt module defines the API to send and receive dedicated

7 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Figure 1 – Location of the Dlt module*

The Dlt Message Format, the available Dlt Commands, and the Dlt protocol (to communicate with an external logging and tracing tool) are defined in a separate document. Please refer to the Dlt Protocol Specification [1] for further information.

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

MCNT Message Counter

MSBI Message Bus Info MSCI Message Control Info MSLI Message Log Info MSTP Message Type MSTI Message Trace Info NOAR Number of Arguments

UEH Use Extended Header

VERS Version Number WEID With ECU ID WSID With Session ID WTMS With Timestamp

STMS Timestamp

VERB Verbose

Dlt Diagnostic Log and Trace

MSBF Most Significant Byte First

*Abbreviation / Acronym: Description:* APID Application ID CTID Context ID

<span id="page-7-1"></span>**2.1 Term and definition**

*Term Description:*

header and payload.

(e.g., ABS0 or COMB).

changes.

Log and trace message

8 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Application ID Application ID is an abbreviation of an application / SW-C. It identifies the

A log and trace message contains all data and options to describe a log and trace event in a software. A log and trace message consists of a

possible users are SW-Cs, RTE (for VFB traces), DEM, or DET.

application / SW-C is instantiated several times, each instance gets a globally unique session ID with respect to the application / context ID. It is possible for an application / SWC to have several simultaneous log or

Since Session ID is not specified in AUTOSAR for SW-Cs, the port defined

Dlt User A Dlt User represents the source of a generated Dlt message. The

Log Message A Log Message contains debug information like state changes or value

Trace Message A Trace messages contains information, which has passed via the VFB. ECU ID ECU IDis the name of an ECU, composed by four 8-bit ASCII characters

Session A session is a logical entity of source of log or trace messages. If an

trace sessions, if it has several ports opened to Dlt.

argument values shall be used for this number. Session ID Session ID is the identification number of a log or trace session.

application / SW-C a log and trace message originates from. The Application ID is composed by four 8-bit ASCII characters.

generated by an application / SW-C. The following rules apply:

 Each ApplicationID can own several Context IDs. Context IDs are grouped by Application IDs.

the tuple "ApplicationID" and "ContextId".

transported by the message itself. A Message ID identifies a kind of log or trace message uniquely. It can be used for identifying the source (in source code) of a message and it can be used for characterizing the payload of a message. A Message ID is statically fixed at development or

 Context IDs shall be unique within an Application ID. The source of a log and trace message is identified using

Context ID Context ID is a user defined identifier to group Log and Trace Messages

Four 8-bit ASCII characters compose the ContextId. Message ID Messaged ID is the identifier to characterize the information, which is

Log level A log level defines a classification for the severity grade of a Log

External client The external client is a tool to control, monitor, and store log / trace messages provided by ECUs using the Dlt module.

Trace status The trace status provides information, if a trace message should be send. Log Channel A physical communication bus, which is used to transmit Dlt messages.

configuration time.

Message.

9 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-9-0"></span>**3 Related documentation**

[3] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[6] AUTOSAR Specification of PDU Router

AUTOSAR\_SWS\_NVRAMManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[10] AUTOSAR Specification of GPT Driver

AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-9-2"></span>**3.2 Related standards and norms**

**3.3 Related specification**

specification for the Dlt module.

which is also valid for Dlt.

<span id="page-9-3"></span>IEC 7498-1 The Basic Model, IEC Norm, 1994

[7] AUTOSAR Specification of NVRAM Manager

[8] AUTOSAR Specification of Default Error Tracer

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[9] AUTOSAR Specification of Diagnostic Event Manager

 [5] AUTOSAR Specification of RTE AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

 [1] Log and Trace Protocol Specification with protocol version "1" PRS\_DLTProtocol.pdf from AUTOSAR Release R20-11;

[2] Log and Trace Protocol Specification with protocol version "2"

[4] AUTOSAR General Requirements on Basic Software Modules

AUTOSAR\_PRS\_LogAndTraceProtocol.pdf from AUTOSAR Release R21-11;

<span id="page-9-1"></span>**3.1 Input documents**

10 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Thus, the specification SWS BSW General shall be considered as additional required

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This basic software module can be used for all car domains.

VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of the arguments to the

The Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to the VFB Trace hook functions into Dlt data types needed for the verbose mode.

An ASAM Fibex description cannot be generated by the Dlt module as the in-memory

representation might not be compliant to the SWCD data type description of the

<span id="page-10-1"></span>**4.1 Limitations**

trace message.

<span id="page-10-2"></span>arguments.

11 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-4"></span>assignments, the NvM module can optionally be used.

The RTE (including the VFB and the BSW Scheduler) is used to interact with SW-Cs

In order to transmit Dlt messages on the communication bus, the Dlt module interacts

In order to load and store altered configurations like filter settings and/or Log Channel

<span id="page-11-6"></span>In order to get a synchronized time value (Local Time Base derived from Global Time Base) in standard/extended format., the StbM module can be used for this purpose.

<span id="page-11-5"></span>In order to derive a time stamp, the GPT module can be used for this purpose.

In order to be able to report default errors and to forward DET errors to the

communication bus, the Dlt module has to interact with the DET module. However,

In order to be able to report development errors and to transmit DEM events on the communication bus, the Dlt module has to interact with the DEM module using a CDD and/or a SW-C. No standardized interaction between DEM and DLT is

to generate Log and Trace messages and to call the Dlt module's Tx function

<span id="page-11-1"></span>**5.1 RTE**

<span id="page-11-2"></span>cyclically.

**5.3 NvM**

**5.4 GPT**

**5.5 StbM**

**5.6 DET**

**5.7 DEM**

available.

<span id="page-11-7"></span>the interaction with DET is optional.

**5.2 PDU Router**

<span id="page-11-3"></span>with the PDU Router.

12 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-12-0"></span>**6 Requirements traceability**

RTE/VFB calls.

sources of each ECU.

RTE/VFB.

function

sets

implementation

<span id="page-12-1"></span>**Requirement Description Satisfied by**

Applications shall be forwarded to the LT module.

query the trace status and log levels of log and trace

the trace status and log levels of registered Application IDs and context IDs of each Application.

variables and hardware in a separate initialization

SRS\_BSW\_00344 BSW Modules shall support link-time configuration SWS\_Dlt\_00239

SRS\_BSW\_00402 Each module shall provide version information SWS\_Dlt\_00271 SRS\_BSW\_00404 BSW Modules shall support post-build configuration SWS\_Dlt\_00239

out the version information of a dedicated module

AUTOSAR Basic Software Modules shall be void

RS\_LT\_00003 Applications shall have the possibility to send log or trace messages to the LT module.

RS\_LT\_00004 The LT shall provide the actual set of log levels and the trace status to an Application.

RS\_LT\_00006 Trace events from errors generated by BSW and

RS\_LT\_00008 RTE shall provide an interface for LT to trace

RS\_LT\_00009 The LT shall implement an interface to trace the

RS\_LT\_00032 A protocol shall be implemented to be able to set and

RS\_LT\_00033 A list of all log and trace sources of an ECU shall be accessible from the external client.

RS\_LT\_00034 LT shall support a generic API for communicating over a LT communication module.

RS\_LT\_00036 The LT shall provide a buffer for storing log and trace messages before initialization.

RS\_LT\_00038 A mechanism shall be implemented to be able to set

RS\_LT\_00039 The LT shall provide the possibility to store configuration data in a persistent way.

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00358 The return type of init() functions implemented by

SRS\_BSW\_00405 BSW Modules shall support multiple configuration

SRS\_BSW\_00407 Each BSW module shall provide a function to read

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

13 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

SWS\_Dlt\_00241, SWS\_Dlt\_00243

SWS\_Dlt\_00252, SWS\_Dlt\_00254

SWS\_Dlt\_00430, SWS\_Dlt\_00432

SWS\_Dlt\_00284

SWS\_Dlt\_00276, SWS\_Dlt\_00277, SWS\_Dlt\_00285

SWS\_Dlt\_00643

SWS\_Dlt\_00021, SWS\_Dlt\_00245, SWS\_Dlt\_00769

SWS\_Dlt\_00516

SWS\_Dlt\_00003

SWS\_Dlt\_00252, SWS\_Dlt\_00254

SWS\_Dlt\_00078, SWS\_Dlt\_00453

SWS\_Dlt\_00239

SWS\_Dlt\_00239

SWS\_Dlt\_00239

SWS\_Dlt\_00239

SWS\_Dlt\_00239, SWS\_Dlt\_00437

<span id="page-13-0"></span>**7 Functional specification**

The following chapters describe the AUTOSAR specific data and control paths the Dlt module needs for the interaction with SW-Cs, PduR, and an external client

The Dlt Protocol specifies all sorts of Dlt Commands which are identified by unique Service IDs. The Dlt Commands are used to modify the behavior of the Dlt module at runtime, e.g., fetching information about the current Dlt configuration or altering filter

**[SWS\_Dlt\_00643]** ⌈The AUTOSAR Dlt module shall support the following Dlt

Commands identified by the following Services IDs:

0x02 SetTraceStatus Enable/Disable Trace Messages

0x04 GetDefaultLogLevel Return the Log Level for wildcards

0x06 ResetToFactoryDefault Set the configuration back to default

0x24 SyncTimeStamp Reports synchronized absolute time

Messages, are defined in the Dlt Protocol Specification [1].

0x0A SetMessageFiltering Enable/Disable the Dlt filters 0x11 SetDefaultLogLevel Set the LogLevel for wildcards

0x03 GetLogInfo Return the LogLevel for registered SW-Cs

0x05 StoreConfiguration Store the current configuration non-volatile

0x12 SetDefaultTraceStatus Enable/Disable Trace Messages for wildcards 0x15 GetDefaultTraceStatus Get the current TraceLevel for wildcards 0x17 GetLogChannelNames Return the name(s) of the LogChannel(s) 0x1F GetTraceStatus Get the current trace status (on/off)

0x20 SetLogChannelAssignment Add/ Remove the given LogChannel as output path 0x21 SetLogChannelThreshold Set the filter threshold for the given LogChannel 0x22 GetLogChannelThreshold Get the filter threshold for the given LogChannel 0x23 BufferOverflowNotification Indication of a buffer overflow within the DLT module

The layouts of the defined Dlt Commands, which can be received via Dlt Control

**Service ID Dlt Command Name Description** 0x01 SetLogLevel Set the Log Level

<span id="page-13-1"></span>**7.1 Dlt specification**

**7.1.1 Dlt commands**

<span id="page-13-2"></span>(logging tool).

settings.

⌋ (RS\_LT\_00032)

**Note:**

14 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-14-0"></span>**7.1.2 Dlt interaction with software components**

filtered out later on by the Dlt module.

managed as a port-defined-argument.

the respective SW-C.

Messages.

The Dlt module offers interfaces SW-Cs can use for sending Log and Trace

Optionally, SW-Cs can provide a port for notifications on log level threshold and trace status changes, which are provided by the Dlt module separately for every tuple of ApplicationId/ContextId. These notifications can be used to avoid already the generation of Log and Trace Messages by the SW-Cs, instead of having them to be

Since the Dlt module supports multiple instances of SW-Cs, which use the same tuples of ApplicationId/ContextId, an additional SessionId parameter allows

To separate those SW-Cs technically from each other and to avoid that SW-Cs have to use unique SessionIds in calls to SendLogMessage/SendTraceMessage (details, see next chapters), the Dlt module provides a dedicated P-Port per

configured SW-C (see configuration parameter DltSwc) where the SessionId is

If a configured SW-C is marked as being interested in notifications on log level and trace state changes, the Dlt module also provides a corresponding R-Port to notify

The information, which SW-C is responsible for which ApplicationId/ContextId tuples, is configured for the SW-C and/or updated by the SW-C during runtime with a

call to RegisterContext and UnregisterContext respectively.

distinguishing log/trace messages from different instances of the same SW-C.

15 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Figure 2 - Interaction with SW-C (Port configuration)*

**[SWS\_Dlt\_00644]** ⌈The Dlt module shall provide a P-Port typed by interface

DltSwc). ⌋ ()

argument. ⌋ ()

TRUE. ⌋ ()

**Note:**

**Note:**

level to the SW-C/runnable.

DltService (see chapter 8), for each configured SW-C (see configuration container

**[SWS\_Dlt\_00645]** ⌈The P-Port typed by interface has SessionId as a port-defined

**[SWS\_Dlt\_00646]** ⌈The Dlt module shall provide an R-Port typed by interface LogTraceSessionControl (see chapter 8), for each configured SW-C (see

DltSwcSupportLogLevelAndTraceStatusChangeNotification is set to

changes shall be deduced from configuration parameter DltSwcContext. ⌋ ()

**[SWS\_Dlt\_00647]** ⌈The ApplicationId/ContextId tuples for which the SW-C is responsible for and therefore needs to be notified in case of log level or trace state

The Dlt module is able to inform SW-Cs about a log level change. For this purpose,

Because the developing of SW-C is not object of this specification, the Dlt module

**[SWS\_Dlt\_00765]** ⌈The Dlt module shall remember all tuples of ApplicationIDs

**[SWS\_Dlt\_00766]** ⌈The Dlt module shall manage a log level and a trace state for

In addition, a dynamic registration supports the possibility for the Dlt module to see which SW-C/runnable is active and which not. This is essential to know which SW-C

When a SW-C is calling the Dlt\_RegisterContext method of the DLTService interface, a port defined argument value is provided (SessionID) to the Dlt module. The value of this port defined argument corresponds to LogTraceSessionControl interface of the SW-C/runnable for providing information about the changing of a log

and ContextIds of the SW-Cs, which register to the Dlt module. ⌋ ()

configuration container DltSwc), where the configuration parameter

**7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt**

they have to register at the Dlt module, using a tuple of

every tuple of ContextId and ApplicationID. ⌋ ()

to inform in case of a log level or trace status change.

ApplicationId/ContextId at runtime.

has to collect this information at runtime.

16 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00021]** ⌈The Dlt module shall remember the relation between the

DltGeneralRegisterContextNotification is set to TRUE, every time Dlt\_RegisterContext is called, the Dlt module shall send the Dlt Control

**7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt**

Message GetLogInfo containing the provided ApplicationId/ContextId. ⌋ ()

In case a SW-C is going to be stopped, it should unregister itself. This information can be used to inform an external client (e.g. a logging device) about the current SW-

**[SWS\_Dlt\_00773]** ⌈The Dlt module shall delete all tuples of ApplicationIDs and

ContextIds of the SW-Cs which unregister to the Dlt module from the list of

For these tuples, the Dlt module will not try to notify the corresponding SWC any

DltGeneralRegisterContextNotification is set to TRUE, every time Dlt\_UnregisterContext is called, the Dlt module shall send the Dlt Control Message GetLogInfo containing the provided ApplicationId/ContextId with

**7.1.2.3 Using port defined argument values for the definition of SessionIds**

**[SWS\_Dlt\_00022]** ⌈Port defined argument values shall be used by the Dlt module as

A session is the part of a SW-C for which a log level monitor is responsible. For each log level monitor the same SessionId (port defined argument value) shall be used.

For every function call of Dlt\_SendLogMessage, Dlt\_SendTraceMessage, Dlt\_RegisterContext and Dlt\_UnregisterContext, a port defined

tuple is registered. ⌋ (RS\_LT\_00033)

**[SWS\_Dlt\_00768]** ⌈If the parameter

C status.

**Note:** 

registered applications. ⌋ ()

more about LogLevel changes.

parameter "status" set to 5. ⌋ ()

**[SWS\_Dlt\_00774]** ⌈If the parameter

argument value needs to be provided.

SessionIds. ⌋ ()

**Note:**

registered tuple of ApplicationId/ContextId, and the port interface where this

17 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00023]** ⌈The port defined argument value corresponds to the defined

SessionID. The value shall start at 0x1000 (for BSW modules the module ID is

**[SWS\_Dlt\_00332]** ⌈Each port of a SW-C connected to the Dlt module shall have a unique SessionId as port defined argument. The range of SessionIds shall be

The VFB trace is specified in the RTE. The meaning of VFB trace is an implicit (system inherent) forwarding of SW-C communication data (which flows over the RTE) to the Dlt module. Trace means in this case that no explicit call by the SW-C is made to forward this data to Dlt. This section describes the interaction of the RTE with the Dlt module to record a VFB trace and the internal control of the trace data.

In case the Dlt module is used as a VFB trace client, the RTE has to be configured

The configuration, whether VFB tracing is enabled at all and which traceable events

From its configuration, the RTE generator then updates in Generation Phase the RTEs Basic Software Module Description with BswModuleEntries for each configured VFB trace hook function. Those BswModuleEntries exactly describe

- The rest of the expected signature is defined by the contained arguments.

The Dlt module has to provide the implementation for all BswModuleEntries, which

**[SWS\_Dlt\_00284]** ⌈The Dlt module shall be compliant to the VFB trace described in

**[SWS\_Dlt\_00276]** ⌈The Dlt module shall provide the possibility to trace all kinds of

**[SWS\_Dlt\_00027]** ⌈The Dlt module shall provide the implementation of the hook functions for every configured event given by an BswModuleEntry, which owns a shortname starting with "Rte\_Dlt" provided by the BswModuleDefinition of the

the expected function prototype the configured trace clients have to provide:

BswModuleDescription of the RTE, whose shortname start with "Rte\_Dlt".

- The expected function name is defined by the shortname.

are referenced by the attribute outgoingCallback of the

trace events described in the SWS RTE. ⌋ (RS\_LT\_00009)

the AUTOSAR\_RTE\_SWS. ⌋ (RS\_LT\_00008)

RTE. ⌋ ()

**7.1.3.1 Interfaces provided by Dlt for VFB traces**

accordingly. This means that the RTE configuration parameter

are supported/activated, is solely configured in the RTE module.

RteVfbTraceClientPrefix has to be configured with value "Dlt".

taken). ⌋ ()

<span id="page-17-0"></span>continuous. ⌋ ()

**7.1.3 VFB trace**

18 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00335]** ⌈The prototype of this hook function is to be taken from the

**[SWS\_Dlt\_00285]** ⌈Because the interface Dlt\_SendTraceMessage is a SW-C interface, an internal function which is equivalent to Dlt\_SendTraceMessage shall

be implemented to be called by the generated hook functions. ⌋ (RS\_LT\_00009)

Dlt\_SendTraceMessage shall be called. This call shall be in non-verbose mode. ⌋

**[SWS\_Dlt\_00278]** ⌈The payload for this hook function call shall be filled with the arguments provided by the hook function. All data transported with the arguments

**[SWS\_Dlt\_00632]** ⌈The argument data shall be written in raw format to the payload. ⌋

In some cases some events can be bundled to the same ContextId. This shall

**[SWS\_Dlt\_00484]** ⌈The Message Type (MSTP) entry in the generated trace

message shall be set to DLT\_TYPE\_APP\_TRACE, the Message Trace Info (MSTI)

**[SWS\_Dlt\_00280]** ⌈Because non-verbose mode is used, a unique Message ID as

The description for the Message ID-payload shall be generated and provided. This description can be generated from the SW-C description file, were the interface is

BswModuleEntry of the BSWModulDescription of the RTE. ⌋ ()

**[SWS\_Dlt\_00277]** ⌈In the hook function the internal representation of

**[SWS\_Dlt\_00279]** ⌈Every hook function shall get its own ContextId.

mostly be done if a very large number of signals is traced. ⌋ ()

**[SWS\_Dlt\_00337]** ⌈The ApplicationID shall be "VFBT". ⌋ ()

entry in this case shall be set to DLT\_TRACE\_VFB. ⌋ ()

defined in [SWS\_Dlt\_00031] shall be used for each call to

Dlt\_SendTraceMessage. ⌋ ()

**7.1.3.2 Generating hook functions**

(RS\_LT\_00009)

()

**Note:**

described.

checked. ⌋ ()

shall be provided. ⌋ ()

19 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00281]** ⌈In each hook function the trace status of the ContextId shall be

20 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00376]** ⌈The ApplicationID, ContextId and MessageID of the Log

**[SWS\_Dlt\_00282]** ⌈Dlt shall use for every VFB trace hook function an own ContextId and thus handle for every VFB trace ContextId a separate trace

**[SWS\_Dlt\_00283]** ⌈A separate function shall be implemented to modify the trace status of VFB trace hook functions. This function shall be harmonized with the SW-C

**Figure 3 Requirement for hook function to check the trace status of the ContextId before call of Dlt\_SendTraceMessage (vfb\_actual\_trace\_status\_contextXY is a freely named variable to hold the actual trace status for a specific ContextId)**

**[SWS\_Dlt\_00377]** ⌈The ApplicationID, ContextId and Message ID of a Log

SW-Cs and BSW modules can report errors to the DET module. Such errors can be

All parameters from the DET function Det\_ReportError are forwarded to the Dlt

forwarded to the Dlt module as messages with a suitable content using the

function Dlt\_DetForwardErrorTrace by the DET fan-out capability.

Dlt\_DetForwardErrorTrace function for the fan-out capability of DET. ⌋

**[SWS\_Dlt\_00430]** ⌈The Dlt module shall provide the

Message send by DET shall have the following values:

ApplicationID = "DET" ContextId = "STD"

Message sent for a DEM event shall have the following values:

status. This can be done with a separate variable. ⌋ ()

if (vfb\_actual\_trace\_status\_contextXY){

<internal\_Dlt\_SendTraceMessage>(…);

<span id="page-19-0"></span>LogTraceSessionControl interface. ⌋ ()

**7.1.4 Log messages from DEM**

ApplicationID = "DEM" ContextId = "STD0" MessageID = 0x00000001

**7.1.5 Log messages from DET**

Dlt\_DetForwardErrorTrace.

<span id="page-19-1"></span>⌋ ()

}

**Note:**

(RS\_LT\_00006)

MessageID = 0x00000002

**7.1.6 Recommendation for generation of Message IDs**

tool that is responsible for the uniqueness of the Message IDs.

process, so uniqueness for the ECU can be guaranteed.

The payload of non-verbose messages contains the Message ID. The Message ID shall be unique for an ECU. The problem is that Message IDs are provided by a SW-C (the user of Dlt) and at the point in time when coding of the log and trace message calls are done there is no instance to guarantee the uniqueness of used Message

A possible solution is to map all Log Messages in a virtual memory segment and then use the memory address as Message ID. Another solution is to have an authoring

In addition, it could be possible to fix Message ID values during the post build

It is important to provide for every Message ID a description for the associated

(0x00000002), and Trace Messages (0x00000003) are reserved and therefore not

This means, that those configuration parameters respectively data structures, which are based on them, have to be loaded into runtime variables during the startup of the

In addition, it might happen that SW-Cs and/or BSW modules are already generating log and trace data even though the Dlt module itself has not been initialized yet. For this scenario, the Dlt module offers the possibility to buffer even this data until the Dlt

**[SWS\_Dlt\_00003]** ⌈The Dlt module shall be able to buffer data coming from calls to Dlt\_SendLogMessage and/or Dlt\_SendTraceMessage even if the Dlt module

**[SWS\_Dlt\_00031]** ⌈MessageIds used for DEM (0x00000001) and DET

The Dlt module specifies several configuration parameters, which can be reconfigured during runtime via API calls or via Dlt control messages.

The described functionalities result in the requirements below:

**[SWS\_Dlt\_00648]** ⌈When the Dlt\_Init is called, the optional timer DltGeneralStartUpDelayTimer shall be started if configured. ⌋ ()

has not been initialized yet. ⌋ (RS\_LT\_00036)

LogLevel = "Error"

<span id="page-20-0"></span>⌋ ()

IDs.

message.

Dlt module.

module is initialized.

<span id="page-20-1"></span>usable for SW-Cs. ⌋ ()

**7.1.7 Startup behavior**

21 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00649]** ⌈If the parameter DltGeneralNvRAMSupport is disabled, static

**[SWS\_Dlt\_00005]** ⌈As soon as the Dlt module is initialized by Dlt\_Init and the

which has been buffered meanwhile, shall be processed according to

The Dlt module offers the possibility to store configuration data in the

function only after the NVRamManager module has been initialized.

assure that this configuration is recovered after an ECU reset or restart.

NVRamManager module. Therefore, it is recommended to call the Dlt\_Init

The persistency functionality of the Dlt module supports the non-volatile saving of

The idea is to allow to customize the logging configuration during runtime and to

**[SWS\_Dlt\_00451]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE, non-volatile memory blocks shall be used by the Dlt module to store the current Dlt

**[SWS\_Dlt\_00449]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE,

**[SWS\_Dlt\_00350]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE,

Initial values in this case are the initial values for the persistent stored values for the

**[SWS\_Dlt\_00078]** ⌈Storing the current configuration to NvRAM shall only be done if the parameter DltGeneralNvRAMSupport is enabled and the storing has been explicitly requested by the Dlt Command "StoreConfiguration". ⌋ (RS\_LT\_00039)

To store the current configuration to NvRAM, the API NvM\_WriteBlock is used.

the Dlt module has to verify the validity of the non-volatile blocks used. ⌋ ()

the stored Dlt configuration shall be used as initial values. ⌋ ()

optional timer DltGeneralStartUpDelayTimer has expired, all the log and trace data,

Dlt module configuration shall be used for initialization. ⌋ ()

<span id="page-21-0"></span>SWS\_Dlt\_00651, using the configured filter settings. ⌋ ()

configuration values, which are modifiable during runtime.

**7.1.8 Persistent storage of configuration**

configuration persistently. ⌋ ()

first startup of the ECU.

**Note:**

**Note:**

22 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-22-0"></span>**7.1.9 Sending of Log and Trace Messages**

DLT

RTE

PDU Router is representing the sink.

message on the communication bus:

The Dlt data path describes the flow a Dlt Log and Trace Message takes from the source to the sink. The source can be either a SW-C or a BSW module, whereas the

SWC ID 2

SWC logLevel

Application ID / Context ID

Select

Check Msg Length Check Msg Length

LogChannelThreshold

Timestamp

+

LogChannel LogLevelFilter

TraceStatus

Buffer Buffer

Traffic shaping Traffic shaping

Create Header Create Header

The following figure provides an overview of the separate steps to send a Dlt

23 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Figure 3 – Example Tx Data Path*

Sending of Log and Trace messages is done with the dedicated functions

FrTP

PDU ID 4

SoAd

Dlt\_SendLogMessage and Dlt\_SendTraceMessage.

PDU ID 3

PduR

Two additional functions exist that allow to give additional attributes to Log and Trace messages. These functions are named Dlt\_SendLogMessageWithAttributes and Dlt\_SendTraceMessageWithAttributes respectively. These two are pure supersets of the previously mentioned ones, which remain in the Standard for backwards-compatibility and convenience purposes, for the common case where no

Please note that throughout this document, whenever the functions Dlt\_Send-LogMessage or Dlt\_SendTraceMessage are being mentioned, these need to be understood as a shorthand notation a for "Dlt\_SendLogMessage or Dlt\_Send-LogMessageWithAttributes" and "Dlt\_SendTraceMessage or Dlt\_Send-

**[SWS\_Dlt\_00787]** ⌈Calling the function Dlt\_SendLogMessageWithAttributes with the parameter attributes set to NULL shall be equivalent to calling the function

**[SWS\_Dlt\_00782]** ⌈Calling the function Dlt\_SendTraceMessageWith-Attributes with the parameter attributes set to NULL shall be equivalent to

**[SWS\_Dlt\_00783]** ⌈If the configuration parameter DltProtocolVersion is set to 1, a call to Dlt\_SendLogMessageWithAttributes or Dlt\_SendTraceMessage-WithAttributes where the attributes argument is non-NULL, shall return with

calling the function Dlt\_SendTraceMessage with the remaining parameters.⌋()

TraceMessageWithAttributes" respectively, unless otherwise noted.

Dlt\_SendLogMessage with the remaining parameters.⌋()

additional attributes are needed.

DLT\_NOT\_SUPPORTED.⌋()

24 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00650]** ⌈The following steps describe the logical order, in the context of

7. Apply the message attributes, if any are present and supported (see [7.1.9.7\)](#page-28-0)

Because of optimizations in an implementation, the order might be changed. For instance, a typical optimization could be, that the Dlt header, which is created by Dlt module for each Dlt message, is NOT saved to the LogChannel specific buffer per Dlt

message, but is created on-the-fly directly before sending the message to PduR.

**[SWS\_Dlt\_00651]** ⌈The following steps have to be taken deferred/decoupled from the context of calls to Dlt\_SendLogMessage or Dlt\_SendTraceMessage:

9. Create Dlt Header according to header settings (see 7.1.9.8)

Depending of the current configuration, a timestamp may be added to the Dlt

**[SWS\_Dlt\_00652]** ⌈Only if the parameter DltHeaderUseTimestamp is set to

**[SWS\_Dlt\_00653]** ⌈If the parameter DltHeaderUseTimestamp is set to TRUE, but the Dlt module cannot fetch a timestamp for any reason, the timestamp shall be set

**[SWS\_Dlt\_00654]** ⌈ If the parameter DltHeaderUseTimestamp is set to TRUE and

DltGeneralGptChannelRef is configured, the Dlt module shall call the API

Gpt\_GetTimeElapsed() with the configured channel reference (see

StbM\_GetCurrentTime() with the configured time base reference (see

DltGeneralGptChannelRef) to fetch the elapsed time. ⌋ ()

8. Send Dlt message to PduR according to TrafficShaping settings. (see [7.1.9.8\)](#page-29-0)

10.Remove the Dlt message from the LogChannel specific buffer (see [7.1.9.10\)](#page-31-1)

calls to Dlt\_SendLogMessage or Dlt\_SendTraceMessage:

5. Apply the current LogChannel threshold (see 7.1.9.5)

6. Copy Dlt message to LogChannel specific buffer (see [7.1.9.6\)](#page-27-0)

1. Generate timestamp (see [7.1.9.1\)](#page-24-0)

3. Select target LogChannel(s) (see 7.1.9.3) 4. Check Message length (see [7.1.9.4\)](#page-26-0)

2. Filter message (see [7.1.9.2\)](#page-25-0)

**7.1.9.1 Generating the timestamp**

TRUE, the Dlt module shall fetch a timestamp. ⌋ ()

⌋ ()

**Note**:

<span id="page-24-0"></span>⌋ ()

message.

to 0x00000000. ⌋ ()

25 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00655]** ⌈ If the parameter DltHeaderUseTimestamp is set to TRUE and DltGeneralStbMTimeBaseRef is configured, the Dlt module shall call the API

DltGeneralStbMTimeBaseRef) to fetch the current synchronized time and

Message filtering means to accept or discard an incoming log or trace message based on the ApplicationId/ContextId tuple, which is assigned to that

Filtering differs slightly between Log Messages (Dlt\_SendLogMessage) and trace

**[SWS\_Dlt\_00656]** ⌈For Dlt Log Messages, the highest LogLevel Threshold shall be

**[SWS\_Dlt\_00657]** ⌈ For Dlt Log Messages, the lowest LogLevel Threshold shall be

The Dlt\_MessageLogLevelType defines all possible Log Message filter levels.

**[SWS\_Dlt\_00658]** ⌈For Log Message filtering the Dlt internally manages LogLevel threshold to ApplicationId/ContextId tuple mappings (see configuration

**[SWS\_Dlt\_00659]** ⌈For trace message filtering the Dlt internally manages trace activation state to ApplicationId/ContextId tuple mappings (see configuration

The matching algorithm for finding the proper mapping element (containing a threshold log level value in the Log Message case respectively containing a trace activation state in the trace message case) is identical for Log Messages and trace

**[SWS\_Dlt\_00661]** ⌈The Dlt module shall find a matching mapping element (log level threshold respectively trace activation state) for the ApplicationId/ContextId tuple contained in a Dlt\_SendLogMessage or Dlt\_SendTraceMessage call. To

ApplicationId/ContextId tuple of mapping element equals to the ApplicationId/ContextId tuple of the log/trace message. If such a

2. In case no match has been found in step 1, check whether a mapping element exists, where the ApplicationID equals the ApplicationID of the

log/trace message and the ContextId of mapping element equals wildcard

mapping element exists, the matching mapping element is found.

<span id="page-25-0"></span>calculate the elapsed time. ⌋ ()

**7.1.9.2 Message filtering**

defined as "Verbose". ⌋ ()

defined as "Filter off". ⌋ ()

messages (Dlt\_SendTraceMessage).

parameter DltLogLevelThreshold). ⌋ ()

parameter DltTraceStatusAssignment). ⌋ ()

do so, the following steps shall be performed:

1. Check whether a mapping element exists, where

message.

**Note:**

**Note:**

messages.

26 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

(value 0x00000000). If such a mapping element exists, the matching mapping

3. In case no match has been found in step 1 and 2, the matching mapping element is the current DefaultLogLevelThreshold respectively the

**[SWS\_Dlt\_00662]** ⌈In the Dlt\_SendLogMessage case, the found mapping element is a log level threshold. If the log level value of the Log Message is numerically higher than this log level threshold, the Log Message is not further processed and E\_OK is

**[SWS\_Dlt\_00663]** ⌈In the Dlt\_SendTraceMessage case, the found mapping

In this step, the Dlt module identifies on which LogChannel(s) the log or tarce

the message is not further processed and E\_OK is returned. ⌋ ()

DltLogChannelAssignmentSwcContextRef). ⌋ ()

There can be several LogChannels configured for a given

**[SWS\_Dlt\_00665]** ⌈To find the matching LogChannels for the

shall be added to the list of output LogChannels.

shall be added to the list of output LogChannels.

element is a trace activation state. If the value of the trace activation state is FALSE,

**[SWS\_Dlt\_00664]** ⌈For LogChannel selection the Dlt module manages LogChannel to ApplicationId/ContextId tuple mappings. (see configuration parameter

ApplicationId/ContextId tuple contained in a Dlt\_SendLogMessage or

ApplicationId/ContextId tuple contained in a Dlt\_SendLogMessage or Dlt\_SendTraceMessage call, the Dlt module shall do the following steps:

1. From all mapping elements, where ApplicationId/ContextId tuple of mapping element equals to the ApplicationId/ContextId tuple of the log/trace message, the LogChannel shall be added to the list of output

2. From all mapping elements, where ApplicationID of mapping element

3. If the list of output LogChannels is still empty after step 1 and 2. The default LogChannel (see configuration parameter DltDefaultLogChannelRef)

equals to the ApplicationID of the log/trace message AND the ContextId of mapping element equals wildcard (value 0x00000000), the LogChannel

element is found.

**7.1.9.3 Select target LogChannel**

message will be transmitted.

Dlt\_SendTraceMessage call.

LogChannels.

⌋ ()

returned. ⌋ ()

**Note:**

<span id="page-26-0"></span>⌋ ()

current DefaultTraceStatus.

27 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**7.1.9.4 Check message length**

DLT\_E\_MSG\_TOO\_LARGE. ⌋ ()

**Note:** 

()

**[SWS\_Dlt\_00666]** ⌈If the Dlt message length including the required Dlt headers exceeds the configured value given by DltLogChannelMaxMessageLength for all

If the message is short enough for at least one assigned LogChannel, continue to process this message for all LogChannels where the message is short enough.

In this step, the Dlt module decides, individually for each identified log and trace

**[SWS\_Dlt\_00667]** ⌈Log messages with a log level numerically higher than the configured value of LogChannel threshold for the identified LogChannel shall be discarded and E\_OK shall be returned. This shall be done on each LogChannel from the list of output LogChannels for the Log Message, considering [SWS\_Dlt\_00665]. ⌋

**[SWS\_Dlt\_00668]** ⌈Trace messages shall be filtered out, when the config parameter DltTraceStatus is FALSE for the identified LogChannel. That means they do not

In this step the Dlt module copies the Dlt message to all buffers of the LogChannels,

**[SWS\_Dlt\_00670]** ⌈If there was not enough space to copy the complete message to any of the assigned LogChannel's buffer, DLT\_E\_NO\_BUFFER shall be returned

In addition, check each assigned buffer whether it was already full before, i.e., check

o Set the buffer overflow flag to indicate the occurrence of a buffer overflow

**[SWS\_Dlt\_00669]** ⌈The Dlt module shall copy the log/trace message which has passed the message filters to all assigned target LogChannel buffers where the Dlt message length is not larger than DltLogChannelMaxMessageLength of the

channel, whether the current log or trace message may pass or not.

<span id="page-27-0"></span>proceed to the next processing step and E\_OK is returned. ⌋ ()

**7.1.9.6 Copying Dlt message to the LogChannel buffer**

and the Dlt log and trace message shall be discarded.

If the buffer overflow flag is currently not set for this buffer:

o The Dlt log and trace message shall be discarded

o The Dlt log and trace message shall be discarded

Dlt internal flags to store a buffer overflow event:

which the Dlt message is assigned to.

respective LogChannel. ⌋ ()

assigned LogChannels, discard this Dlt message and return

**7.1.9.5 Apply LogChannel LogLevelThreshold**

28 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

If the buffer overflow flag for this buffer was already set for this buffer:

Send Dlt Control Message(s) "BufferOverflowNotification" according to the

The cyclicly called Dlt\_TxFunction checks the status of the buffer overflow flag and the debounce time for sending buffer overflow notifications. This function also

**[SWS\_Dlt\_00671]** ⌈If a new massage has been copied successfully to the assigned LogChannel's buffer, the message counter shall be increased by 1. This message

When the Dlt message is going to be transmitted, this message counter value will be

**[SWS\_Dlt\_00672]** ⌈If a new massage has been copied successfully to at least one

[Dlt\\_SendLogMessageWithAttributes](#page-58-0) or [Dlt\\_SendTraceMessageWithAttributes,](#page-59-0) and if

The [Dlt\\_MessageAttributesType](#page-40-1) structure has been designed to be extensible; any future extension of this structure will be provided as new fields, either with an in-band

Therefore, prior to calling a function defined in this standard which reads values from

[Dlt\\_SendLogMessageWithAttributes\)](#page-58-0), the application shall ensure that all members of the structure, including any additional non-standardized members, are initialized

**7.1.9.7 Apply the message attributes, if any are present and supported**

Optional attributes can be added to a message when using the APIs

the configuration parameter DltProtocolVersion is set to 2 or higher.

The attributes are given as an additional function argument of type pointer to

"invalid" state (e.g. a null pointer), or with a separate bool flag denoting the

sets back the flag cyclically according to a buffer overflow notification.

configuration. Please refer to chapter 7.1.11.1.

counter value shall be stored for the Dlt message. ⌋ ()

written into the Message Counter Field (MCNT).

<span id="page-28-0"></span>LogChannel buffer, DLT\_OK shall be returned. ⌋ ()

existence of a meaningful value for the subsequent field.

Dlt\_MessageAttributesType attributes = { 0 };

a [Dlt\\_MessageAttributesType](#page-40-1) structure (such as

[Dlt\\_MessageAttributesType.](#page-40-1)

with default initialization.

This can be done, for instance, with:

⌋ ()

**Note:**

**Note:**

29 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-29-0"></span>**7.1.9.8 Sending messages from LogChannel Buffer**

The decoupling is done because of the following reasons:

send the Dlt message with the configured TxPduId. ⌋ ()

messages, to reduce blocking time.

retries, is needed anyway.

PduR\_DltTransmit is called. ⌋ ()

**7.1.9.9 Create Dlt message header**

*Assembling the Dlt Header*

the UEH bit shall be set to '0'.⌋ ()

BIGENDIAN. ⌋ ()

LITTLEENDIAN. ⌋ ()

call. ⌋ ()

**Note:**

**Note:**

next section.

**[SWS\_Dlt\_00780]** ⌈The sending of Dlt messages via the PduR API shall be

processed by an asynchronous cyclic BSW entity anyway.

**[SWS\_Dlt\_00674]** ⌈The Dlt Message Header shall be assembled before

decoupled from the Dlt\_SendLogMessage and Dlt\_SendTraceMessage API

1. Shortening runtime of calls from the SW-Cs/BSWs which trigger log/trace

3. In case retry feature is enabled a decoupled BSW entity, which cares for

**[SWS\_Dlt\_00673]** ⌈The Dlt module shall transmit Dlt messages collected in the LogChannel specific buffer from the context of the Dlt\_TxFunction function. ⌋ ()

For details regarding the assembling of the Dlt Message Header, please refer to the

**[SWS\_Dlt\_00675]** ⌈The Dlt module shall use the PduR\_DltTransmit function to

**[SWS\_Dlt\_00677]** ⌈The Dlt module shall monitor a transmit counter for each Dlt message in a LogChannel specific buffer. Each time it calls PduR\_DltTransmit for

**[SWS\_Dlt\_00678]** ⌈The UEH bit shall be set to '1' if at least one of the parameters DltUseVerboseMode or DltUseExtHeaderInNonVerbMode is set to TRUE. Otherwise,

**[SWS\_Dlt\_00679]** ⌈The MSBF bit shall be set to '1' if the current platform is

**[SWS\_Dlt\_00680]** ⌈The MSBF bit shall be set to '0' if the current platform is

DltHeaderUseEcuId is set to TRUE. Else, the WEID bit shall be set to '0'. ⌋ ()

**[SWS\_Dlt\_00681]** ⌈The WEID bit shall be set to '1' if the parameter

a Dlt message in the buffer, it shall increment the transmit counter. ⌋ ()

2. In case traffic shaping functionality is enabled, the transmissions have to be

30 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00682]** ⌈The WSID bit shall be set to '1' if the parameter

**[SWS\_Dlt\_00683]** ⌈The WTMS bit shall be set to '1' if the parameter

**[SWS\_Dlt\_00684]** ⌈The VERS bits shall always be set to "001". ⌋ ()

message when it is copied to the LogChannel's buffer. ⌋ ()

DltHeaderUseTimestamp is set to TRUE. ⌋ ()

Otherwise, the WPVL bit shall be set to false.⌋()

*Assembling the Dlt Extended Header*

passed to the API [Dlt\\_SendLogMessageWithAttributes](#page-58-0) or

is set to TRUE. ⌋ ()

TRUE. ⌋ ()

⌋ ()

bytes shall be set to 0x00. ⌋ ()

DltHeaderUseSessionID is set to TRUE. Else, the WSID bit shall be set to '0'. ⌋ ()

DltHeaderUseTimestamp is set to TRUE. Else, the WSID bit shall be set to '0'. ⌋ ()

**[SWS\_Dlt\_00686]** ⌈ The optional ECU field shall only exist if DltHeaderUseEcuId

**[SWS\_Dlt\_00687]** ⌈The optional ECU field shall be set to the value configured in DltEcuIdValue. If the configured ECU IDis shorter than 4 byte, the remaining

**[SWS\_Dlt\_00688]** ⌈The optional SEID field shall be set to the value configured via DltSwcSessionId and shall only exist if DltHeaderUseSessionID is set to

**[SWS\_Dlt\_00689]** ⌈The optional TMSP field shall contain the derived timestamp if

**[SWS\_Dlt\_00690]** ⌈The LEN field shall be set to the overall length of the finally assembled Dlt Data Message, which shall be the sum of the length of the Header, the length of the optional Extended Header, and the length of the Payload. ⌋ ()

**[SWS\_Dlt\_00784]** ⌈If the parameter DltProtocolVersion is set to 2 or higher, then the WPVL bit shall be set to the value of the withPrivacyLevel field of the

[Dlt\\_SendLogMessageWithAttributes](#page-58-0) or [Dlt\\_SendTraceMessageWithAttributes.](#page-59-0)

**[SWS\_Dlt\_00785]** ⌈If the parameter DltProtocolVersion is set to 2 or higher, and the WPVL bit has been set to true, then the PRLV field shall be set to the value of the privacyLevel field of the [Dlt\\_MessageAttributesType](#page-40-1) value that has been

[Dlt\\_SendTraceMessageWithAttributes.](#page-59-0) Otherwise, the PRLV field shall be omitted.⌋()

[Dlt\\_MessageAttributesType](#page-40-1) value that has been passed to the API

**[SWS\_Dlt\_00685]** ⌈The MCNT field shall be set to the stored value of this Dlt

31 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00691]** ⌈If the parameter DltUseExtHeaderInNonVerbMode is set to

TRUE, the Dlt Extended Header has to be generated for Dlt Data Messages:

**[SWS\_Dlt\_00692]** ⌈The VERB bit shall be set to '1 'if the parameter

assembled due to the API call Dlt\_SendLogMessage.⌋()

assembled due to the API call Dlt\_SendTraceMessage.⌋()

Dlt\_SendLogMessage. ⌋()

<span id="page-31-1"></span>Dlt\_SendTraceMessage. ⌋()

<span id="page-31-0"></span>⌋ ()

module.

FALSE. ⌋ ()

**Note:**

**[SWS\_Dlt\_00695]** ⌈The MTIN field shall be set accordingly to the Dlt\_MessageLogInfoTyp value, which has been passed by the API

**[SWS\_Dlt\_00696]** ⌈The MTIN field shall be set accordingly to the Dlt\_MessageTraceInfoType value, which has been passed by the API

**7.1.9.10 Removing messages from LogChannel buffer**

DltLogChannelMaxNumOfRetries.

module shall process received Dlt control messages. ⌋ ()

**7.1.10 Receiving of Dlt commands**

control APIs defined in chapter 8.

shall be returned. ⌋ ()

PduR\_DltTransmit has returned with E\_NOT\_OK,

DltUseVerboseMode is set to TRUE. Else, the VERB bit shall be set to '0'. ⌋()

**[SWS\_Dlt\_00693]** ⌈The MSTP field shall be set to 0x0 if the Dlt message has to be

**[SWS\_Dlt\_00694]** ⌈The MSTP field shall be set to 0x1 if the Dlt message has to be

**[SWS\_Dlt\_00697]** ⌈A Dlt message, for which PduR\_DltTransmit has been called,

shall be removed from the LogChannel specific buffer in the following cases:

A positive TX confirmation for this TxPduId has been received, or

 A negative TX confirmation for this TxPduId has been received and the transmit counter of the Dlt message is greater than the configured

The Dlt module can receive Dlt commands via the Rx Data Path and/or via dedicated

**[SWS\_Dlt\_00698]** ⌈The Dlt module shall ignore all received Dlt control messages via the Rx Data Path in case the parameter DltGeneralRxDataPathSupport is set to

In case the Rx Data Path is disabled, the Dlt client can be controlled via the optional

**[SWS\_Dlt\_00699]** ⌈If DltGeneralRxDataPathSupport is set to TRUE, the Dlt

API calls (see chapter 8). These Dlt commands can be used to control the Dlt

32 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00700]** ⌈If a received Dlt command has been executed successfully, "OK"

**[SWS\_Dlt\_00701]** ⌈If the Dlt command "SetLogLevel" is requested, the new LogLevel

**[SWS\_Dlt\_00702]** ⌈If the Dlt command "SetLogLevel" is requested, but the received

**[SWS\_Dlt\_00703]** ⌈If the Dlt command "SetTraceStatus" is requested, the new trace status shall be stored for the received tuple of ApplicationId/ContextId. ⌋ ()

shall be stored for the received tuple of ApplicationId/ContextId. ⌋ ()

tuple of ApplicationId/ContextId is unknown, the Dlt command shall be

**[SWS\_Dlt\_00704]** ⌈If the Dlt command "SetTraceStatus" is requested, but the addressed tuple of ApplicationId/ContextId is unknown, the Dlt command

**[SWS\_Dlt\_00705]** ⌈If the Dlt command "GetLogInfo" is requested, the requested

tuple of ApplicationId/ContextId is unknown, the Dlt command shall be

**[SWS\_Dlt\_00708]** ⌈If the Dlt command "GetDefaultLogLevel" is requested, the current value of the parameter DltDefaultLogLevel shall be returned. ⌋ ()

**[SWS\_Dlt\_00709]** ⌈If the Dlt command "StoreConfiguration" is requested and the configuration parameter DltGeneralNvRAMSupport is set to TRUE, the following

LogChannelAssignment, LogChannelThreshold, and the LogLevelFilter. o If NvM\_WriteBlock returned with E\_OK, the Dlt command

o If NvM\_WriteBlock returned with something else than E\_OK, the Dlt

Call NvM\_WriteBlock to store the current configuration of the

"StoreConfiguration" shall return with "OK".

**[SWS\_Dlt\_00706]** ⌈If the Dlt command "GetLogInfo" is requested, but the addressed

**7.1.10.1 SetLogLevel**

answered with "ERROR". ⌋ ()

shall be answered with "ERROR". ⌋ ()

**7.1.10.2 SetTraceStatus**

**7.1.10.3 GetLogInfo**

LogInfo shall be returned. ⌋ ( )

answered with "ERROR". ⌋ ()

**7.1.10.4 GetDefaultLogLevel**

**7.1.10.5 StoreConfiguration**

steps shall be performed:

⌋ ( )

33 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

command "StoreConfiguration" shall return with "ERROR".

**[SWS\_Dlt\_00710]** ⌈If the Dlt command "StoreConfiguration" is requested and the configuration parameter DltGeneralNvRAMSupport is set to FALSE, the Dlt

**[SWS\_Dlt\_00711]** ⌈If the Dlt command "ResetToFactoryDefault" is requested and if the parameter DltGeneralNvRAMSupport is set to FALSE, reset the following runtime parameters to the values stored in the Dlt module's static configuration:

**[SWS\_Dlt\_00712]** ⌈If the Dlt command "ResetToFactoryDefault" is requested and if

**[SWS\_Dlt\_00713]** ⌈If the Dlt command "ResetToFactoryDefault" is requested and if the parameter DltGeneralNvRAMSupport is set to FALSE, "OK" shall be returned if the Dlt module reset the current configuration values to the default configuration

**[SWS\_Dlt\_00714]** ⌈If the Dlt command "ResetToFactoryDefault" is requested and the parameter DltGeneralNvRAMSupport is set to TRUE, response with "ERROR" if the Dlt module could not reset the current configuration to the static default

if the stored configuration of the NvM could not be deleted. ⌋ ()

the parameter DltGeneralNvRAMSupport is set to TRUE, delete the stored configuration of the NvM by calling NvM\_EraseNvBlock and reset the following runtime parameters to the values stored in the Dlt module's static configuration:

command "StoreConfiguration" shall return "NOT\_SUPPORTED". ⌋ ()

**7.1.10.6 ResetToFactoryDefault**

DltDefaultLogLevel

DltDefaultLogLevel

configuration or

**7.1.10.7 SetMessageFiltering**

 DltDefaultTraceStatus DltLogChannelThreshold DltDefaultLogChannelRef

DltThreshold

successfully. ⌋ ()

 DltDefaultTraceStatus DltLogChannelThreshold DltDefaultLogChannelRef

DltThreshold

⌋ ()

⌋ ()

34 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00775]** ⌈If the Dlt command "SetMessageFiltering" is requested, all the Dlt

filters shall be enabled/disabled as requested, and the Dlt command shall be answered with "OK". Disabled filters will allow all messages to pass. ⌋ ( )

**7.1.10.8 SetDefaultLogLevel**

**7.1.10.9 SetDefaultTraceStatus**

**7.1.10.10 GetDefaultTraceStatus**

**7.1.10.11 GetLogChannelNames**

ApplicationId/ContextId. ⌋ ()

**7.1.10.13 SetLogChannelAssignment**

**7.1.10.12 GetTraceStatus**

**Note:**

TraceStatus. ⌋ ()

()

**[SWS\_Dlt\_00715]** ⌈If the Dlt command "SetDefaultLogLevel" is requested, the

parameter DltDefaultLogLevel shall be updated to the received new LogLevel. ⌋

**[SWS\_Dlt\_00716]** ⌈If the Dlt command "SetDefaultTraceStatus" is requested, the parameter DltDefaultTraceStatus shall be updated to the received new

**[SWS\_Dlt\_00717]** ⌈If the Dlt command "GetDefaultTraceStatus" is requested, the current value of the parameter DltDefaultTraceStatus shall be returned. ⌋ ()

**[SWS\_Dlt\_00718]** ⌈If the Dlt command "GetLogChannelNames" is requested, the number of configured LogChannels and requested number of LogChannel names

**[SWS\_Dlt\_00719]** ⌈If the Dlt Command "GetTraceStatus" is requested, the

**[SWS\_Dlt\_00720]** ⌈If the Dlt command "SetLogChannelAssignment" is requested

ApplicationId/ContextId to the LogChannel with the name provided by the parameter logChannelName. The Dlt command shall return "OK" even if the tuple

**[SWS\_Dlt\_00721]** ⌈If the Dlt command "SetLogChannelAssignment" is requested with parameter addRemoveOp set to DLT\_ASSIGN\_REMOVE, remove the tuple of ApplicationId/ContextId from the LogChannel with the name provided by the parameter logChannelName. The Dlt command shall return "OK" even if the tuple

with parameter addRemoveOp set to DLT\_ASSIGN\_ADD, add the tuple of

was already assigned to the requested LogChannel before. ⌋ ()

was not assigned to the requested LogChannel before. ⌋ ()

given by the parameter DltLogChannelName shall be returned.⌋ ()

TraceStatus shall be returned for the received tuple of

35 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

If a tuple of ApplicationId/ContextId is not assigned explicitly to any specific

**[SWS\_Dlt\_00722]** ⌈If the Dlt command "SetLogChannelAssignment" is requested with an unknown tuple of ApplicationId/ContextId or an unknown LogChannel

**[SWS\_Dlt\_00723]** ⌈If the Dlt command "SetLogChannelThreshold" is requested, the

**[SWS\_Dlt\_00724]** ⌈If the Dlt command "SetLogChannelThreshold" is requested and the logChannelName and/or the newThreshold is unknown, the Dlt command

**[SWS\_Dlt\_00725]** ⌈If the Dlt command "GetLogChannelThreshold" is requested, the

**[SWS\_Dlt\_00726]** ⌈If the Dlt command "GetLogChannelThreshold" is requested and the logChannelName or the newThreshold is unknown, the Dlt command shall

Typically, the Dlt module receives Dlt commands generated by a Dlt logging tool, which are answered by the Dlt module. Only two Dlt commands are triggered for

BufferOverflowNotification (in case of a buffer overflow)

GetLogInfo (only in case one or more SW-Cs register/unregister themselves)

The buffer overflow notification is used to inform the Dlt Logging tool about the loss of

Dlt messages. The amount of BufferOverflowNotifications on the bus can be limited/debounced by configuration. This notification contains a counter which indicates the amount of lost Dlt messages since the last BufferOverflowNotification.

**[SWS\_Dlt\_00776]** ⌈If the Dlt module detects a buffer overflow, it shall send a Dlt

DltLogChannelBufferOverflowTimer) as long as the buffer is still full. ⌋ ()

LogChannelThreshold of the addressed LogChannel shall be returned. ⌋ ()

LogChannelThreshold of the addressed LogChannel shall be set to the value

LogChannel (any more), the mandatory default LogChannel (see DltDefaultLogChannelRef) will be used for transmission.

name, the Dlt command shall return "ERROR". ⌋ ()

received by the parameter newThreshold. ⌋ ()

**7.1.10.14 SetLogChannelThreshold**

**7.1.10.15 GetLogChannelThreshold**

**7.1.11 Sending of Dlt commands**

**7.1.11.1 BufferOverflowNotification**

command "BufferOverflowNotification" cyclically (see

sending by the Dlt module itself:

shall return "ERROR". ⌋ ()

<span id="page-35-0"></span>return "ERROR". ⌋ ()

36 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00777]** ⌈The parameter overflowCounter of the Dlt control message

<span id="page-36-0"></span>last transmission of the "BufferOverflowNotification". ⌋ ()

<span id="page-36-1"></span>**7.2 Error classification**

**7.2.2 Runtime errors**

Dlt command has been received

**7.2.3 Transient faults**

<span id="page-36-4"></span>There are no transient faults.

**7.2.4 Production errors**

There are no production errors.

**[SWS\_Dlt\_00728]**⌈

**[SWS\_Dlt\_00727]**⌈

<span id="page-36-2"></span>⌋()

<span id="page-36-3"></span>⌋()

**7.2.1 Development errors**

"BufferOverflowNotification" shall be set to the number of lost Dlt messages since the

*Type of error Related error code Error value*

API service called with wrong parameter DLT\_E\_PARAM 0x01

Null pointer has been passed as an argument DLT\_E\_PARAM\_POINTER 0x02

Initialization failed DLT\_E\_INIT\_FAILED 0x03

Registration failed DLT\_E\_REGISTRATION 0x04

*Type of error Related error code Error* 

Message could not be sent DLT\_E\_SKIPPED\_

Multiple Control Requests at the same time DLT\_E\_MULTIPLE\_

A deprecated parameter with a value different to 0 for a

37 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

*value*

TRANSMISSION 0x05

PARAMETER 0x06

REQUESTS 0x07

DLT\_E\_DEPRECATED\_

<span id="page-37-0"></span>**7.2.5 Extended production errors**

There are no extended production errors.

38 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-38-0"></span>**8 API specification**

In this section all types imported from the following modules are listed:

The following types are imported from the specified modules:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Gpt.h Gpt\_ChannelType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType (obsolete)

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_TimeTupleType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

StbM.h StbM\_VirtualLocalTimeType

Gpt.h Gpt\_ValueType

*Module Header File Imported Type*

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

<span id="page-38-1"></span>**8.1 Imported types**

**[SWS\_Dlt\_91009]**⌈

ComStack\_Types

Gpt

StbM

Std

⌋()

39 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Comment* The content of the initialization data structure is implementation specific

TRACE 0x02 A message forwarded from a communication bus (like

CONTROL 0x03 A message for internal use/control sent between Dlt module and external client.

CAN, FlexRay)

*Description* This is the type of the data structure containing the initialization data for Dlt.

DLT\_TYPE\_LOG 0x00 A log message

TRACE 0x01 A trace message

<span id="page-39-1"></span><span id="page-39-0"></span>**8.2 Type definitions**

**8.2.1 Dlt\_ConfigType**

*Name* Dlt\_ConfigType

implementation specific

*Type* --

**[SWS\_Dlt\_00437]**⌈

*Available via* Dlt.h

<span id="page-39-2"></span>⌋(SRS\_BSW\_00414)

**[SWS\_Dlt\_00224]**⌈

*Range*

*Available* 

<span id="page-39-3"></span>⌋()

*via* Dlt.h

**8.2.2 Dlt\_MessageType**

*Name* Dlt\_MessageType

DLT\_TYPE\_APP\_

DLT\_TYPE\_NW\_

*Description* This type describes the type of the message.

DLT\_TYPE\_

**8.2.3 Dlt\_MessageIDType**

**[SWS\_Dlt\_00228]**{OBSOLETE} ⌈

*Name* Dlt\_MessageIDType (OBSOLETE)

*Kind* Enumeration

*Elements*

*Kind* Structure

40 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Kind* Array *Element type* uint8

Contains the unique MessageId for a message. This is only relevant in non-verbose

DLT\_NW\_TRACE\_IPC 0x01 Inter process communication

DLT\_NW\_TRACE\_CAN 0x02 CAN communication

DLT\_NW\_TRACE\_FLEXRAY 0x03 Flexray communication

DLT\_NW\_TRACE\_MOST 0x04 MOST communication

DLT\_NW\_TRACE\_ETHERNET 0x05 Ethernet communication

DLT\_NW\_TRACE\_SOMEIP 0x06 SOME/IP communication

*Description* This type describes transported type of a Dlt BUSMESSAGE.

The Dlt\_MessageAttributesType has *at least* the following members:

withPrivacyLevel

*Size* 4 Elements

mode.

**Tags:** atp.Status=OBSOLETE

**8.2.4 Dlt\_MessageNetworkTraceInfoType**

*Name* Dlt\_MessageNetworkTraceInfoType

*Description*

*Available* 

<span id="page-40-0"></span>⌋()

*Range*

<span id="page-40-1"></span>⌋()

*via* Dlt.h

**[SWS\_Dlt\_00233]**⌈

*Available via* Dlt.h

**[SWS\_Dlt\_91010]**⌈

*Elements*

**8.2.5 Dlt\_MessageAttributesType**

*Kind* Structure

*Name* Dlt\_MessageAttributesType

*Kind* Enumeration

41 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* boolean

*Comment* --

privacyLevel

*Description* --

**8.3 Function definitions**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.1 Dlt\_Init**

**[SWS\_Dlt\_00239]**⌈ *Service Name* Dlt\_Init

*Syntax*

*Service ID [hex]* 0x01

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

initialized.

<span id="page-41-0"></span>⌋()

*Available via* Rte\_Dlt\_Type.h

<span id="page-41-1"></span>This is a list of functions provided for upper layer modules.

const Dlt\_ConfigType\* config

*(in)* config Pointer to a DLT configuration structure

SRS\_BSW\_00407, SRS\_BSW\_00358, SRS\_BSW\_00414)

void Dlt\_Init (

*Type* uint8

*Comment* --

42 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

⌋(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

Dlt is using the NVRamManager and is to be initialized very late in the ECU startup phase. The Dlt\_Init() function should be called after the NVRamManager is

**[SWS\_Dlt\_00453]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE,

the Dlt module shall use the API NvM\_ReadBlock of the NVRAM module for restoring the values from persistent storage for the variables required by

<span id="page-42-0"></span>[SWS\_Dlt\_00239] in the Dlt\_Init function. ⌋ (RS\_LT\_00039)

void Dlt\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**8.3.2 Dlt\_GetVersionInfo**

*Service Name* Dlt\_GetVersionInfo

)

**[SWS\_Dlt\_00271]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Dlt.h

**8.3.3 Dlt\_SendTraceMessage**

*Service Name* Dlt\_SendTraceMessage

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-42-1"></span>⌋(SRS\_BSW\_00402)

**[SWS\_Dlt\_00243]**⌈

*Syntax*

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

43 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Parameters* sessionId Number of the module (Module ID within BSW, Port defined

Std\_ReturnType Dlt\_SendTraceMessage ( Dlt\_SessionIDType sessionId,

const uint8\* traceData, uint16 traceDataLength

const Dlt\_MessageTraceInfoType\* traceInfo,

traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of this

pointer represents the payload of the Trace Message to be sent.

E\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels. DLT\_E\_NO\_BUFFER: Not enough buffer available, the Dlt message cannot be buffered for at least one LogChannel. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*(in)* argument value within SW-C)

traceData

ReturnType

**8.3.4 Dlt\_SendLogMessage**

*Service Name* Dlt\_SendLogMessage

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Dlt.h

<span id="page-43-0"></span>⌋(RS\_LT\_00003)⌋

**[SWS\_Dlt\_00241]**⌈

*Syntax*

*Service ID [hex]* 0x03

*Parameters* 

*(in)*

message.

unknown.

software components to trace parameters.

Std\_ReturnType Dlt\_SendLogMessage ( Dlt\_SessionIDType sessionId,

const uint8\* logData, uint16 logDataLength

message.

const Dlt\_MessageLogInfoType\* logInfo,

*Description* The service represents the interface to be used by basic software modules or by

Length Length of the data buffer traceData

44 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

modules it is the module number

sessionId For SW-C this is not visible (Port defined argument value), for BSW-

logInfo Structure containing the relevant information for filtering the

logData Buffer containing the parameters to be logged. The contents of this pointer represents the payload of the Log Message to be sent.

> DLT\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at any assigned LogChannel DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

Length Length of the data buffer logData.

unknown.

software component to send Log Messages.

Std\_ReturnType Dlt\_RegisterContext ( Dlt\_SessionIDType sessionId, Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId, const uint8\* appDescription,

const uint8\* contextDescription,

uint8 appDescLen,

uint8 contextDescLen

appId the ApplicationId

contextId the ContextId

*Description* The service represents the interface to be used by basic software modules or by

logData

ReturnType

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Dlt.h

**8.3.5 Dlt\_RegisterContext**

*Name* Dlt\_RegisterContext

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-44-0"></span>⌋(RS\_LT\_00003)

**[SWS\_Dlt\_00245]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x05

*Parameters* 

*(in)*

45 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

argument value within SW-C)

sessionId number of the module (Module ID within BSW, Port defined

appDescription Points to description string for the provided ApplicationId. At maximum 255 characters are interpreted.

appDescLen The length of the description for the ApplicationId string (number of characters of description string).

contextDescription Points to description string for the provided context. At maximum 255 characters are interpreted.

contextDescLen The length of the description string (number of characters of

The service has to be called when a software module wants to use services offered by DLT software component for a specific context. If a ContextId is being registered for an already registered ApplicationId then appDescription can be NULL and len\_

E\_OK: The required operation succeeded. DLT\_E\_CONTEXT\_ALREADY\_REG: The software module context has already registered. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

description string).

unknown.

Std\_ReturnType Dlt\_UnregisterContext (

Dlt\_SessionIDType sessionId, Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId

appId the ApplicationId

contextId the ContextId

*Parameters* 

*Parameters* 

*Description*

*Available via* Dlt.h

<span id="page-45-0"></span>⌋(RS\_LT\_00033)

**[SWS\_Dlt\_00769]**⌈

*Service ID [hex]* 0x16

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

appDescription zero.

**8.3.6 Dlt\_UnregisterContext**

*Service Name* Dlt\_UnregisterContext

)

46 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

argument value within SW-C)

sessionId number of the module (Module ID within BSW, Port defined

E\_OK: The required operation succeeded. DLT\_E\_CONTEXT\_NOT\_YET\_REG: The software module context has not registered before. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

The identifier of the index based instance of a module, starting from 0. If the module is a single instance module it shall pass 0 as the instanceId.

apiId ID of API service in which error is detected (defined in SWS of calling

errorId ID of detected development error (defined in SWS of calling module).

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Dlt.h

<span id="page-46-0"></span>⌋(RS\_LT\_00033)

**[SWS\_Dlt\_00432]**⌈

*Syntax*

*Service ID [hex]* 0x07

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*(in)*

*Return value* Std\_Return-

Type

**8.3.7 Dlt\_DetForwardErrorTrace**

*Service Name* Dlt\_DetForwardErrorTrace

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

module

instance Id

unknown.

void Dlt\_DetForwardErrorTrace (

Id Module ID of calling module.

module)

uint16 moduleId, uint8 instanceId, uint8 apiId, uint8 errorId

*Description* The service has to be called when a software module is going to be stopped.

47 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Description* Service to forward error reports from Det to Dlt.

Std\_ReturnType Dlt\_SetLogLevel ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

appId ID of the SW-C

contextId ID of the context

newLogLevel new log level to set

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* This service is used to change the LogLevel for the given tuple of ApplicationID/

E\_NOT\_OK: LogLevel could not be changed

Dlt\_MessageLogLevelType newLogLevel

*Available via* Dlt\_Det.h

**8.3.8 Dlt\_SetLogLevel**

*Service Name* Dlt\_SetLogLevel

)

<span id="page-47-0"></span>⌋(RS\_LT\_00006)

**[SWS\_Dlt\_00252]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00254]**⌈

⌋(RS\_LT\_00004, RS\_LT\_00038)

<span id="page-47-1"></span>**8.3.9 Dlt\_SetTraceStatus**

ContextID.

*Syntax*

48 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Service Name* Dlt\_SetTraceStatus

)

*Service ID [hex]* 0x09

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00732]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-48-0"></span>⌋(RS\_LT\_00004, RS\_LT\_00038)

**8.3.10 Dlt\_GetLogInfo**

*Service Name* Dlt\_GetLogInfo

)

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType Dlt\_SetTraceStatus ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

boolean newTraceStatus

appId ID of the SW-C

contextId ID of the context

newTraceStatus New trace status

Std\_ReturnType Dlt\_GetLogInfo (

Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

Dlt\_LogInfoType\* logInfo

uint8 options,

uint8\* status,

ApplicationID and ContextID.

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* The service Dlt\_SetTraceStatus sets the trace status for a specific tuple of

E\_NOT\_OK: Trace status could not be changed

*Syntax*

49 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Parameters (in)* options Used to filter the response in respect to the ApplicationId, Context

E\_OK: No error occurred

Id and Trace Status information

appId Representation of the ApplicationId

logInfo Details about the returned Application IDs

Std\_ReturnType Dlt\_GetDefaultLogLevel ( Dlt\_MessageLogLevelType\* defaultLogLevel

*(out)* defaultLogLevel Returns the stored LogLevel setting

*Description* Called to request information about registered ApplicationIds, their ContextIds and

E\_NOT\_OK: LogInfo could not be returned

contextId Representation of the ContextId

*Parameters* 

*Parameters* 

*(out)*

<span id="page-49-0"></span>⌋()

*Syntax*

*(inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00733]**⌈

*Service ID [hex]* 0x18

*Parameters* 

*Parameters* 

*Parameters* 

*(in)* None

*(inout)* None

*Available via* Dlt.h

*Return value* Std\_Return-

Type

**8.3.11 Dlt\_GetDefaultLogLevel**

*Service Name* Dlt\_GetDefaultLogLevel

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

status --

the corresponding log level.

50 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Returns the Default Log Level currently used by the Dlt module. The returned Log Level might differ from the one which is stored non volatile.

E\_NOT\_OK: The default LogLevel could not be returned

E\_OK: No error occurred E\_NOT\_OK: The configuration could not be stored DLT\_E\_NOT\_SUPPORTED: Service is not supported

⌋()

⌋ ()

<span id="page-50-0"></span>DltDefaultLogLevel. ⌋ ()

**[SWS\_Dlt\_00736]**⌈

*Service ID [hex]* 0x1a

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Dlt.h

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Syntax*

**8.3.12 Dlt\_StoreConfiguration**

*Service Name* Dlt\_StoreConfiguration

)

void

51 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00737]** ⌈If the parameter DltGeneralNvRAMSupport is set to FALSE, a call to Dlt\_StoreConfiguration shall return with DLT\_NOT\_SUPPORTED. ⌋ ()

**[SWS\_Dlt\_00729]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE, a call to Dlt\_StoreConfiguration shall return with DLT\_E\_ERROR in case the

call to NvM\_WriteBlock returned with E\_NOT\_OK. ⌋ ()

*Description* Copies the current Dlt configuration to NvRAM by calling NvM\_WriteBlock().

**[SWS\_Dlt\_00734]** ⌈A call to Dlt\_GetDefaultLogLevel shall return with E\_OK if the Dlt module provided the current value of the parameter DltDefaultLogLevel.

Std\_ReturnType Dlt\_StoreConfiguration (

**[SWS\_Dlt\_00735]** ⌈A call to Dlt\_GetDefaultLogLevel shall return with E\_NOT\_OK if the Dlt module cannot provide the current value of the parameter

**[SWS\_Dlt\_00738]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE, a call to Dlt\_StoreConfiguration shall return with DLT\_OK in case the call to

Std\_ReturnType Dlt\_ResetToFactoryDefault (

<span id="page-51-0"></span>NvM\_WriteBlock returned with E\_OK. ⌋ ()

**8.3.13 Dlt\_ResetToFactoryDefault**

*Service Name* Dlt\_ResetToFactoryDefault

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Dlt\_00739]**⌈

*Syntax*

*Service ID [hex]* 0x06

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(in)* None

*(inout)* None

*(out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00770]**⌈

*Syntax*

<span id="page-51-1"></span>**8.3.14 Dlt\_SetMessageFiltering**

*Service Name* Dlt\_SetMessageFiltering

)

boolean status

52 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Std\_ReturnType Dlt\_SetMessageFiltering (

*Return value* Std\_ReturnType E\_OK: Configuration has been reset successfully

stored Dlt values in the NvM are deleted.

E\_NOT\_OK: Configuration has not been reset

The service Dlt\_ResetToFactoryDefault sets the LogLevel and TraceStatus back to the persistently stored default values. If the feature NvMRAM support is enabled, all

*Service ID [hex]* 0x1b

*(inout)* None

*(out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00740]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

<span id="page-52-0"></span>**8.3.15 Dlt\_SetDefaultLogLevel**

*Service Name* Dlt\_SetDefaultLogLevel

)

*Parameters (in)* newLogLevel sets the new filter value

ContextIds.

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

53 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Called to modify the pass through range for Log Messages for all not explicit set

E\_NOT\_OK: Default LogLevel could not be set

*Parameters (in)* status TRUE: enable message filtering FALSE: disable message

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Switches on/off the message filtering functionality of the Dlt module. If disabled,

Std\_ReturnType Dlt\_SetDefaultLogLevel ( Dlt\_MessageLogLevelType newLogLevel

E\_NOT\_OK: Setting of message filtering failed

filtering

all the messages will pass the filter.

⌋()

54 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00741]** ⌈If a call to Dlt\_SetDefaultLogLevel successfully set the

**[SWS\_Dlt\_00742]** ⌈If a call to Dlt\_SetDefaultLogLevel could not set the

Std\_ReturnType Dlt\_SetDefaultTraceStatus (

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Called to enable or disable trace messages for all not explicitly set ContextIds.

**[SWS\_Dlt\_00744]** ⌈If a call to Dlt\_SetDefaultTraceStatus successfully set the

**[SWS\_Dlt\_00745]** ⌈If a call to Dlt\_SetDefaultTraceStatus could not set the

E\_NOT\_OK: Default Trace Status could not be set

requested DefaultLogLevel, it shall return with E\_OK. ⌋ ()

**8.3.16 Dlt\_SetDefaultTraceStatus**

*Service Name* Dlt\_SetDefaultTraceStatus

)

**[SWS\_Dlt\_00743]**⌈

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00746]**⌈

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

<span id="page-53-0"></span>requested DefaultLogLevel, it shall return with E\_NOT\_OK. ⌋ ()

boolean newTraceStatus

*Parameters (in)* newTraceStatus enabling/disabling of Trace messages

requested new DefaultTraceStatus, it shall return with E\_OK. ⌋ ()

<span id="page-53-1"></span>requested DefaultTraceStatus, it shall return with E\_NOT\_OK. ⌋ ()

**8.3.17 Dlt\_GetDefaultTraceStatus**

E\_NOT\_OK: Default Trace Status could not be returned

*Service Name* Dlt\_GetDefaultTraceStatus

)

DefaultTraceStatus, it shall return with E\_OK. ⌋ ()

**8.3.18 Dlt\_GetLogChannelNames**

*Name* Dlt\_GetLogChannelNames

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-54-0"></span>the DefaultTraceStatus, it shall return with E\_NOT\_OK. ⌋ ()

*Service ID [hex]* 0x19

*Parameters (in)* None

*Parameters (inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00749]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x17

*Parameters* 

*(in)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType Dlt\_GetDefaultTraceStatus (

*Return value* Std\_ReturnType E\_OK: No error occurred

**[SWS\_Dlt\_00747]** ⌈If a call to Dlt\_GetDefaultTraceStatus provided the current

**[SWS\_Dlt\_00748]** ⌈If a call to Dlt\_GetDefaultTraceStatus could not provide

Std\_ReturnType Dlt\_GetLogChannelNames (

Dlt\_LogChannelNameType\* logChannelNames

uint8\* numberOfLogChannels,

boolean\* traceStatus

*Parameters (out)* traceStatus current trace status (enabled/disabled)

*Description* Returns the current Trace Status of the addressed LogChannel.

*Syntax*

⌋()

55 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Contains the number of requested LogChannels names. On

Return it holds the number of configured LogChannels

E\_NOT\_OK: LogChannelNames could not be returned

The caller provides the number of logChannelNames to be returned. The function returns the requested amount of LogChannelNames and updates numberOfLog Channels as the outgoing information on how many LogChannels are actually

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Available via* Dlt.h

**[SWS\_Dlt\_00750]**⌈

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* Dlt.h

⌋()

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

numberOfLog Channels

configured.

<span id="page-55-0"></span>**8.3.19 Dlt\_GetTraceStatus**

*Service Name* Dlt\_GetTraceStatus

)

*(out)* logChannelNames Returns a list of configured LogChannel names

*Return value* Std\_ReturnType E\_OK: No error occurred

Std\_ReturnType Dlt\_GetTraceStatus ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

boolean\* traceStatus

appId ApplicationId

contextId ContextId

56 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Parameters (out)* traceStatus current Trace Status of the tuple ApplicationId/ContextId

*Description* Returns the current Trace Status for a given tuple ApplicationId/ContextId.

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: TraceStatus could not be returned

57 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-56-0"></span>**8.3.20 Dlt\_SetLogChannelAssignment**

*Service Name* Dlt\_SetLogChannelAssignment

logChannel

addRemove

Op

Type

LogChannel.

**8.3.21 Dlt\_SetLogChannelThreshold**

*Service Name* Dlt\_SetLogChannelThreshold

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType Dlt\_SetLogChannelAssignment (

Dlt\_LogChannelNameType logChannelName, Dlt\_AssignmentOperation addRemoveOp

appId ID of the addressed application / SW-C

Name Name of the addressed LogChannel

Operation to add/remove the addressed tuple ApplicationId/

E\_OK: No error occurred

ContextId to/from the addressed LogChannel

E\_NOT\_OK: LogChannel assignment failed

*Description* Adds/removes the addressed tuple ApplicationId/ContextId to/from the addressed

contextId ID of the addressed context

Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

**[SWS\_Dlt\_00751]**⌈

*Syntax*

*Service ID [hex]* 0x20

*Parameters (in)*

*Parameters* 

*Parameters* 

<span id="page-56-1"></span>⌋()

*(inout)* None

*(out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00752]**⌈

*Return value* Std\_Return-

Std\_ReturnType Dlt\_SetLogChannelThreshold ( Dlt\_LogChannelNameType logChannelName, Dlt\_MessageLogLevelType newThreshold,

Name Name of the addressed LogChannel

*Return value* Std\_ReturnType E\_OK: No error occurred

newTraceStatus TRUE: enable TraceMessages FALSE: disable Trace

E\_NOT\_OK: Setting of LogChannelThreshold failed

newThreshold Threshold for LogMessages

Messages

boolean newTraceStatus

*Reentrancy* Reentrant for different LogChannelNames

*Description* Sets the filter threshold for the given LogChannel.

boolean\* traceStatus

*Reentrancy* Reentrant for different LogChannelNames

*Parameters (in)* logChannelName Addressed LogChannel name

logChannel

<span id="page-57-0"></span>**8.3.22 Dlt\_GetLogChannelThreshold**

*Service Name* Dlt\_GetLogChannelThreshold

)

)

*Service ID [hex]* 0x21

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00753]**⌈

*Service ID [hex]* 0x22

*Sync/Async* Synchronous

*Syntax*

*Sync/Async* Synchronous

*Syntax*

58 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Std\_ReturnType Dlt\_GetLogChannelThreshold ( Dlt\_LogChannelNameType logChannelName,

Dlt\_MessageLogLevelType\* logChannelThreshold,

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_91011]**⌈

*Syntax*

*Service ID [hex]* 0x81

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

logChannel

<span id="page-58-0"></span>**8.3.23 Dlt\_SendLogMessageWithAttributes**

*Service Name* Dlt\_SendLogMessageWithAttributes

)

logData

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Threshold Current LogChannelThreshold

*Description* Returns the filter threshold for the given LogChannel.

traceStatus Current TraceStatus. TRUE: TraceMessages enabled.

E\_NOT\_OK: LogChannelThreshold could not be returned

FALSE: TraceMessages disabled.

*Return value* Std\_ReturnType E\_OK: No error occurred

Std\_ReturnType Dlt\_SendLogMessageWithAttributes (

const Dlt\_MessageAttributesType\* attributes

modules it is the module number

sessionId For SW-C this is not visible (Port defined argument value), for BSW-

logInfo Structure containing the relevant information for filtering the

logData Buffer containing the parameters to be logged. The contents of this

pointer represents the payload of the Log Message to be sent.

const Dlt\_MessageLogInfoType\* logInfo,

Dlt\_SessionIDType sessionId,

const uint8\* logData, uint16 logDataLength,

message.

Length Length of the data buffer logData.

59 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

attributes Structure containing optional message attributes

DLT\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at any assigned LogChannel DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

For SW-C this is not visible (Port defined argument value), for BSW-

traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of this

pointer represents the payload of the Trace Message to be sent.

*Parameters* 

*(out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_91012]**⌈

)

sessionId

traceData

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-59-0"></span>⌋()

*Syntax*

*Service ID [hex]* 0x82

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

*Return value* Std\_Return-

Type

**8.3.24 Dlt\_SendTraceMessageWithAttributes**

*Service Name* Dlt\_SendTraceMessageWithAttributes

unknown.

Dlt\_SessionIDType sessionId,

const uint8\* traceData, uint16 traceDataLength,

message.

Length Length of the data buffer traceData.

*Description* The service represents the interface to be used by basic software modules or by software component to send Log Messages with attributes.

Std\_ReturnType Dlt\_SendTraceMessageWithAttributes (

const Dlt\_MessageTraceInfoType\* traceInfo,

const Dlt\_MessageAttributesType\* attributes

modules it is the module number

60 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

attributes Structure containing optional message attributes

DLT\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at any assigned LogChannel DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*(out)*

<span id="page-60-0"></span>⌋()

*Return value* Std\_Return-

*Available via* Dlt.h

Type

**8.4 Call-back notifications**

**8.4.1 Dlt\_RxIndication**

*Service Name* Dlt\_RxIndication

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

**[SWS\_Dlt\_00272]**⌈

*Syntax*

*Service ID [hex]* 0x42

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*(in)*

unknown.

<span id="page-60-1"></span>callback functions shall be provided in the file Dlt\_Cbk.h.

void Dlt\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* The service represents the interface to be used by basic software modules or by

software components to trace parameters, with attributes.

This is a list of functions provided for other modules. The function prototypes of the

61 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

Std\_ReturnType Dlt\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

NOT\_OK without changing PduInfoPtr.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of copied bytes. E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be

used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Available via* Dlt.h

**[SWS\_Dlt\_00754]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x41

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* Dlt.h

<span id="page-61-0"></span>**8.4.2 Dlt\_TriggerTransmit**

*Name* Dlt\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

⌋()

62 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**[SWS\_Dlt\_00755]** ⌈If development error detection is enabled for this module, the module shall check all parameters for being valid. If the check fails, the function shall

<span id="page-62-0"></span>raise a development error and return. ⌋ ()

**8.4.3 Dlt\_TxConfirmation**

*Service Name* Dlt\_TxConfirmation

)

void Dlt\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

PDU failed.

PDU, or the failure to transmit a PDU.

void Dlt\_TpTxConfirmation (

Std\_ReturnType result

PduIdType id,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

**[SWS\_Dlt\_00273]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**[SWS\_Dlt\_00756]**⌈

*Service ID* 0x48

**8.4.4 Dlt\_TpTxConfirmation**

*Service Name* Dlt\_TpTxConfirmation

)

*Parameters (in)*

*Parameters* 

*Parameters* 

<span id="page-62-1"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Syntax*

63 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*[hex]*

*(in)*

<span id="page-63-0"></span>⌋()

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**[SWS\_Dlt\_00516]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x43

*Parameters* 

*(in)*

**8.4.5 Dlt\_CopyTxData**

*Name* Dlt\_CopyTxData

)

*Sync/Async* Synchronous

info

*Reentrancy* Reentrant

*Sync/Async* Synchronous

id Identification of the transmitted I-PDU.

PDU failed.

BufReq\_ReturnType Dlt\_CopyTxData (

id Identification of the transmitted I-PDU.

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

PduIdType id,

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

*Reentrancy* Reentrant

64 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

the SduDataPtr may be a NULL\_PTR.

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely as requested. BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

data after transmission problems.

bytes from the current data copy position.

size of the following CFs.

element.

65 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

BufReq\_ReturnType Dlt\_StartOfReception (

retry

available DataPtr

BufReq\_- Return-Type

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

*via* Dlt.h

<span id="page-64-0"></span>⌋(RS\_LT\_00034)

**[SWS\_Dlt\_91006]**⌈

*Service ID* 0x46

*Service* 

*Syntax*

**8.4.6 Dlt\_StartOfReception**

*Name* Dlt\_StartOfReception

)

PduIdType id,

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*(inout)* None

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated by bufferSizePtr. BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

reception is aborted. bufferSizePtr remains unchanged.

maximum buffer size when invoked with TpSduLength equal to 0.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

<span id="page-65-0"></span>⌋()

*Syntax*

*Available via* Dlt.h

**[SWS\_Dlt\_91007]**⌈

*Service ID [hex]* 0x45

**8.4.7 Dlt\_TpRxIndication**

*Service Name* Dlt\_TpRxIndication

)

*Sync/Async* Synchronous

void Dlt\_TpRxIndication (

Std\_ReturnType result

PduIdType id,

*(out)*

*(inout)* None

*(in)*

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

id Identification of the I-PDU.

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

*Reentrancy* Reentrant

66 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**8.4.8 Dlt\_CopyRxData**

*Name* Dlt\_CopyRxData

)

*Sync/Async* Synchronous

info

bufferSize

*Reentrancy* Reentrant

**[SWS\_Dlt\_91008]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x44

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

id Identification of the received I-PDU.

failed.

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the PDU

*Description* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

BufReq\_ReturnType Dlt\_CopyRxData (

id Identification of the received I-PDU.

const PduInfoType\* info, PduLengthType\* bufferSizePtr

PduIdType id,

*Parameters (in)*

*Parameters* 

*Parameters* 

<span id="page-66-0"></span>⌋()

67 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Return value* BufReq\_- BUFREQ\_OK: Data copied successfully

Ptr Available receive buffer after data has been copied.

case, the SduDataPtr may be a NULL\_PTR.

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

Return-Type

*Description*

⌋()

*Available via* Dlt.h

occurred.

68 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

69 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Dlt\_TxFunction is called, it shall retry to send this message one time. This shall be done for every message separately and taking care to not exceed the amount of

<span id="page-68-1"></span><span id="page-68-0"></span>**8.5 Scheduled functions**

**8.5.1 Dlt\_TxFunction**

*Service Name* Dlt\_TxFunction

*Service ID [hex]* 0x80

*Available via* SchM\_Dlt.h

**[SWS\_Dlt\_00758]** ⌈If the configuration parameter

**[SWS\_Dlt\_00759]** ⌈If the configuration parameter

After a time interval given by the parameter

retries given by DltLogChannelMaxNumOfRetries. ⌋ ()

*Description* --

shall be transmitted at once. ⌋ ()

cleared.

indicates that a BufferOverflow occurred:

void Dlt\_TxFunction (

DltGeneralTrafficShapingSupport is set to TRUE, the Dlt messages shall be transmitted with the maximum bandwidth per LogChannel as configured using the

DltGeneralTrafficShapingSupport is set to FALSE, all buffered Dlt messages

**[SWS\_Dlt\_00760]** ⌈The Dlt\_TxFunction shall check the status of the flag, which

If a buffer overflow occurred, the Dlt command "BufferOverflowNotification"

DltLogChannelBufferOverflowTimer, the buffer overflow flag shall be

shall be sent only once, until the overflow flag is cleared again.

This shall be done for every configured LogChannel separately. ⌋ ()

**[SWS\_Dlt\_00761]** ⌈If a Dlt message could not be sent, every time the

void

)

parameter DltLogChannelTrafficShapingBandwidth. ⌋ ()

**[SWS\_Dlt\_91005]**⌈

*Syntax*

⌋()

70 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-69-0"></span>**8.6 Expected interfaces**

**8.6.1 Mandatory interfaces**

The module relies on the following interfaces:

*API Function Header File Description*

functionality of the module.

**[SWS\_Dlt\_00762]**⌈

⌋()

<span id="page-69-1"></span>In this section all external interfaces required from other modules are listed.

This section defines all external interfaces which are required to fulfill the core

PduR\_DltTransmit PduR\_Dlt.h Requests transmission of a PDU.

<span id="page-70-0"></span>**8.6.2 Optional interfaces**

The module relies on the following optional interfaces:

Gpt\_StartTimer Gpt.h Starts a timer channel.

StbM.h

**8.6.3 Configurable interfaces**

*Service Name* Dlt\_InjectCall\_<SESSION>

This section defines all configurable external interfaces.

uint32 serviceId,

void Dlt\_InjectCall\_<SESSION> ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

NvM\_EraseNvBlock NvM.h Service to erase a NV block.

*File Description*

Det\_ReportError Det.h Service to report development errors.

mode).

block.

block.

functionality of the module.

*API Function Header* 

**[SWS\_Dlt\_00763]**⌈

Gpt\_Enable-

StbM\_GetCurrent-

StbM\_GetCurrent-TimeExtended (obsolete)

**[SWS\_Dlt\_00259]**⌈

*Syntax*

<span id="page-70-1"></span>⌋()

Time StbM.h

This section defines all external interfaces which are required to fulfill an optional

Notification Gpt.h Enables the interrupt notification for a channel (relevant in normal

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its corresponding RAM

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its corresponding NV

stamp is outdated on return of the function call).

stamp is outdated on return of the function call).

Base) in standard format.

Base) in extended format.

**Tags:** atp.Status=obsolete

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

71 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

uint32 dataLength, const uint8\* data

appId the Application ID

serviceId the service ID for the injection (user defined)

The contents of the data is user defined

data pointer to data puffer with data belonging to the injection (service ID).

Callback is called by Dlt to inject a function call in the SW-C. The behaviour trigged by this function should depend on the service\_id also the interpretation of the user

dataLength length of the data puffer provided

data. Both are specific to the application.

contextId the Context ID

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

*(in)*

72 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-72-0"></span>**8.7 Client-Server-Interfaces**

<span id="page-72-1"></span>**8.7.1 DltControlService**

*Name* DltControlService

*Operation* GetDefaultLogLevel

*Mapped to API* Dlt\_GetDefaultLogLevel

**[SWS\_Dlt\_00772]**⌈

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

*IsService* true

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Parameters* traceStatus

73 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

0 E\_OK Operation successful

*Type* Dlt\_MessageLogLevelType

9 DLT\_E\_ERROR --

defaultLoglevel

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

*Operation* GetDefaultTraceStatus

*Mapped to API* Dlt\_GetDefaultTraceStatus

7 DLT\_E\_NOT\_SUPPORTED Service is not supported

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

numberOfLogChannels

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

logChannelName

*Direction* IN

*Comment* --

*Variation* --

logChannelNames

*Type* uint8

*Direction* INOUT

*Type* Dlt\_LogChannelNameType\*

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Parameters*

*Operation* GetLogChannelThreshold

*Mapped to API* Dlt\_GetLogChannelThreshold

*Parameters*

*Operation* GetLogChannelNames

*Mapped to API* Dlt\_GetLogChannelNames

74 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* Dlt\_LogChannelNameType

logChannelThreshold

*Direction* OUT

*Comment* --

*Variation* --

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

options

appId

contextId

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

traceStatusPtr

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Parameters*

*Operation* GetLogInfo

*Mapped to API* Dlt\_GetLogInfo

*Type* Dlt\_MessageLogLevelType

75 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

status

logInfo

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Parameters*

*Operation* GetTraceStatus

*Mapped to API* Dlt\_GetTraceStatus

*Type* uint8

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_ERROR

appId

contextId

traceStatus

*Type* Dlt\_LogInfoType

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

76 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Parameters*

*Possible Errors* E\_OK

*Operation* SetDefaultLogLevel

*Mapped to API* Dlt\_SetDefaultLogLevel

DLT\_E\_ERROR

DLT\_E\_ERROR

*Type* Dlt\_MessageLogLevelType

newDefaultLogLevel

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_ERROR

*Operation* SetDefaultTraceStatus

*Mapped to API* Dlt\_SetDefaultTraceStatus

*Operation* ResetToFactoryDefault

*Mapped to API* Dlt\_ResetToFactoryDefault

77 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

DLT\_E\_ERROR

newTraceStatus

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

*Operation* SetLogChannelAssignment

*Mapped to API* Dlt\_SetLogChannelAssignment

appId

contextId

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Type* Dlt\_LogChannelNameType

*Type* Dlt\_AssignmentOperation

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_ERROR

addRemoveOp

logChannelName

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Operation* SetLogChannelThreshold

*Mapped to API* Dlt\_SetLogChannelThreshold

*Parameters* logChannelName

*Parameters*

78 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* Dlt\_LogChannelNameType

*Type* Dlt\_MessageLogLevelType

*Direction* IN

*Comment* --

*Variation* --

newLogLevelThreshold

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

newLogLevel

DLT\_E\_ERROR

appId

contextId

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Parameters*

*Operation* SetLogLevel

*Mapped to API* Dlt\_SetLogLevel

*Type* boolean

newTraceStatus

79 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Type* Dlt\_MessageLogLevelType

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

status

DLT\_E\_ERROR

DLT\_E\_ERROR

*Operation* SetMessageFiltering

*Mapped to API* Dlt\_SetMessageFiltering

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Operation* SetTraceStatus

*Mapped to API* Dlt\_SetTraceStatus

appId

contextId

*Comment* --

*Variation* --

*Parameters*

*Parameters*

80 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

newTraceStatus

DLT\_E\_ERROR

E\_OK

DLT\_E\_ERROR

DLT\_E\_NOT\_SUPPORTED

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors*

⌋()

*Operation* StoreConfiguration

*Mapped to API* Dlt\_StoreConfiguration

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

81 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint32

*Direction* IN

*Comment* --

*Variation* --

<span id="page-81-0"></span>**8.7.2 InjectionCallback**

*Comment* --

*Variation* --

*IsService* true

*Operation* InjectCall

*Mapped to API* Dlt\_InjectCall\_<SESSION>

appId

contextId

serviceId

dataLength

*Comment* --

*Variation* --

*Name* InjectionCallback

**[SWS\_Dlt\_00498]**⌈

*Possible Errors*

*Parameters*

82 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* uint32

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8\*

*Direction* IN

*Comment* --

*Variation* --

E\_NOT\_OK

data

*Possible Errors* E\_OK

⌋()

83 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Type* Dlt\_MessageLogLevelType

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

<span id="page-83-0"></span>**8.7.3 LogTraceSessionControl**

*Comment* --

*Variation* --

*Comment* --

*Mapped to API* --

*Variation* --

*Possible Errors* E\_OK

*IsService* true

*Name* LogTraceSessionControl

*Operation* LogLevelChangedNotification

appId

contextId

logLevel

**[SWS\_Dlt\_00496]**⌈

*Possible Errors*

*Parameters*

84 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Operation* TraceStatusChangedNotification

appId

contextId

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* boolean

newTraceStatus

*Comment* --

*Mapped to API* --

*Variation* --

*Possible Errors* E\_OK

*Parameters*

⌋()

85 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

The software module context has already

The software module context has not

<span id="page-85-0"></span>**8.7.4 DltSwcMessageService**

3

4

6

*Comment* --

*Variation* --

REG

*Operation* RegisterContext

*Mapped to API* Dlt\_RegisterContext

DLT\_E\_CONTEXT\_ ALREADY\_REG

DLT\_E\_UNKNOWN\_

DLT\_E\_CONTEXT\_NOT\_YET\_

9 DLT\_E\_ERROR --

appId

contextId

*Name* DltSwcMessageService

**[SWS\_Dlt\_00495]**⌈

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

*IsService* true

86 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

0 E\_OK Operation successful

5 DLT\_E\_NO\_BUFFER Buffer overflow.

<sup>2</sup> DLT\_E\_MSG\_TOO\_LARGE The message is too big for the internal Dlt buffer.

registered.

registered before.

SESSION\_ID The provided session id is unknown.

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

appDescription

appDescLen

*Type* uint8[]

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8[]

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_CONTEXT\_ALREADY\_REG DLT\_E\_UNKNOWN\_SESSION\_ID

contextDescLen

E\_OK

logInfo

*Operation* SendLogMessage

*Mapped to API* Dlt\_SendLogMessage

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

contextDescription

87 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Direction* IN

*Comment* --

*Type* Dlt\_MessageLogInfoType

*Variation* --

*Type* uint8[]

*Direction* IN

*Comment* --

*Variation* --

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_NO\_BUFFER

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8[]

*Direction* IN

*Comment* --

*Variation* --

*Type* uint16

*Direction* IN

traceDataLength

DLT\_E\_MSG\_TOO\_LARGE DLT\_E\_UNKNOWN\_SESSION\_ID

*Type* Dlt\_MessageTraceInfoType

logDataLength

E\_OK

traceInfo

traceData

*Operation* SendTraceMessage

*Mapped to API* Dlt\_SendTraceMessage

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

logData

88 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Comment* --

*Variation* --

DLT\_E\_NO\_BUFFER

DLT\_E\_MSG\_TOO\_LARGE DLT\_E\_UNKNOWN\_SESSION\_ID

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_UNKNOWN\_SESSION\_ID DLT\_E\_CONTEXT\_NOT\_YET\_REG

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

E\_OK

appId

contextId

E\_OK

*Operation* UnregisterContext

*Mapped to API* Dlt\_UnregisterContext

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

*Possible Errors*

⌋()

89 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-89-0"></span>**8.8 Implementation Data Types**

<span id="page-89-1"></span>**8.8.1 Dlt\_ApplicationIDType**

*Name* Dlt\_ApplicationIDType

**[SWS\_Dlt\_00226]**⌈

*Kind* Type

*Derived from* uint32

*Variation* --

**[SWS\_Dlt\_00227]**⌈

*Kind* Type

*Derived from* uint32

*Variation* --

**[SWS\_Dlt\_00225]**⌈

<span id="page-89-2"></span>⌋()

<span id="page-89-3"></span>⌋()

*Available via* Rte\_Dlt\_Type.h

**8.8.2 Dlt\_ContextIDType**

*Name* Dlt\_ContextIDType

*Available via* Rte\_Dlt\_Type.h

**8.8.3 Dlt\_SessionIDType**

*Kind* Type

*Derived from* uint32

*Name* Dlt\_SessionIDType

90 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Range* 0x00000000-0xFFFFFFFF -- --

*Description* This type describes the ApplicationId. 0x00000000 means the so-called wildcard.

*Range* 0x00000000-0xFFFFFFFF -- --

*Description* This type describes the ContextId. 0x00000000 means the so-called wildcard.

*Description* This type identifies the session.

appIdCount

appIdInfo

*Size*

*Type* uint16

*Comment* Number of AppIds

*Comment* Details of Application

*Type* Array of Dlt\_ApplicationIdInfoType

*Variation* --

**8.8.4 Dlt\_LogInfoType**

*Kind* Structure

*Description* --

*Variation* --

**[SWS\_Dlt\_91003]**⌈

*Elements*

*Available via* Rte\_Dlt\_Type.h

**8.8.5 Dlt\_ContextIdInfoType**

*Kind* Structure

*Name* Dlt\_ContextIdInfoType

contextId

logLevel

*Name* Dlt\_LogInfoType

**[SWS\_Dlt\_91002]**⌈

*Elements*

<span id="page-90-1"></span>⌋()

<span id="page-90-0"></span>⌋()

*Available via* Rte\_Dlt\_Type.h

91 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* Dlt\_ContextIDType

*Comment* the ContextId

*Type* Dlt\_MessageLogLevelType

*Comment* the log message filter level

*Comment* Length of Context Description

traceStatus

contextDescLen

contextDesc

*Size*

*Description* Context Information

*Available via* Rte\_Dlt\_Type.h

**8.8.6 Dlt\_ApplicationIdInfoType**

*Name* Dlt\_ApplicationIdInfoType

appId

contextIdCount

contextInfoList

*Size*

*Variation* --

**[SWS\_Dlt\_91004]**⌈

*Elements*

*Kind* Structure

<span id="page-91-0"></span>⌋()

*Type* uint8

*Type* uint8

*Comment* 0: off 1: on

*Type* Array of uint8

*Comment* Context Description

92 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Type* Array of Dlt\_ContextIdInfoType

*Type* Dlt\_ApplicationIDType

*Comment* Length of contextInfoList

*Comment* Application ID

*Type* uint16

*Comment* List of Context information

*Comment* Length of Application Description

appDescLen

appDesc

*Size*

*Description* Information about Applications

*Variation* --

**[SWS\_Dlt\_00229]**⌈

*Kind* Type

*from* uint8

*Description* Bitfield

**[SWS\_Dlt\_00236]**⌈

*Available via* Rte\_Dlt\_Type.h

*Variation* --

*Derived* 

*Range*

<span id="page-92-1"></span>⌋()

<span id="page-92-0"></span>⌋()

*Available via* Rte\_Dlt\_Type.h

**8.8.7 Dlt\_MessageOptionsType**

*Name* Dlt\_MessageOptionsType

verbose\_

message\_ type --

**8.8.8 Dlt\_MessageLogInfoType**

*Kind* Structure

*Name* Dlt\_MessageLogInfoType

*Type* uint8

*Type* Array of uint8

*Comment* Application Description

93 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

mode -- Bit 0: If set Verbose mode is used (yet not relevant)

(log,trace,...)

Bit 1-3 Dlt\_MessageTypeType: determines type of msg

94 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

functionality

ERROR 0x02 Errors occurring in a SW-C with impact to correct

DLT\_LOG\_ 0x03 Log messages where a incorrect behavior can not be

*Elements*

⌋()

*Range*

*Description* --

*Variation* --

**[SWS\_Dlt\_00230]**⌈

*Kind* Enumeration

*Available via* Rte\_Dlt\_Type.h

<span id="page-93-0"></span>**8.8.9 Dlt\_MessageLogLevelType**

*Name* Dlt\_MessageLogLevelType

DLT\_LOG\_

DLT\_LOG\_

DLT\_LOG\_

OFF 0x00 Turn off logging

FATAL 0x01 Fatal system error

argCount

logLevel

options

contextId

appId

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* Dlt\_MessageArgumentCount

*Type* Dlt\_MessageLogLevelType

*Type* Dlt\_MessageOptionsType

*Type* Dlt\_ContextIDType

*Type* Dlt\_ApplicationIDType

Log messages with the highest communicative level, here all possible states, information and everything else can be

INFO 0x04 Log messages providing information for better understanding of the internal behavior of a software

DEBUG 0x05 Log messages, which are usable only for debugging of a

DLT\_TRACE\_VARIABLE 0x01 For tracing the value of a variable

DLT\_TRACE\_FUNCTION\_IN 0x02 For tracing the calling of a function

DLT\_TRACE\_FUNCTION\_OUT 0x03 For tracing the returning of a function

DLT\_TRACE\_STATE 0x04 For tracing a state of a state machine

DLT\_TRACE\_VFB 0x05 For tracing RTE Events

software

logged

WARN ensured

*Description* This type describes the log level for each log message.

*Description* This type describes labels for trace messages.

**8.8.11 Dlt\_MessageArgumentCount**

*Name* Dlt\_MessageArgumentCount

DLT\_LOG\_

DLT\_LOG\_

DLT\_LOG\_

**8.8.10 Dlt\_MessageTraceType**

*Name* Dlt\_MessageTraceType

*Variation* --

**[SWS\_Dlt\_00231]**⌈

*Kind* Enumeration

*via* Rte\_Dlt\_Type.h

*Available* 

<span id="page-94-0"></span>⌋()

*Range*

<span id="page-94-1"></span>⌋()

*Variation* --

**[SWS\_Dlt\_00235]**⌈

*Kind* Type

*Derived from* uint16

*Available via* Rte\_Dlt\_Type.h

VERBOSE 0x06

95 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Description* This type describes the count of arguments provided to a message.

*Variation* --

⌋()

*Available via* Rte\_Dlt\_Type.h

96 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-96-0"></span>**8.8.12 Dlt\_MessageTraceInfoType**

*Kind* Structure

*Name* Dlt\_MessageTraceInfoType

traceInfo

options

contextId

appId

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* Dlt\_MessageTraceType

*Type* Dlt\_MessageOptionsType

*Type* Dlt\_ContextIDType

*Type* Dlt\_ApplicationIDType

**[SWS\_Dlt\_00237]**⌈

*Elements*

<span id="page-96-1"></span>⌋()

⌋()

*Description* --

*Variation* --

**[SWS\_Dlt\_00232]**⌈

*Available via* Rte\_Dlt\_Type.h

**8.8.13 Dlt\_LogChannelNameType**

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

*Variation* --

*Name* Dlt\_LogChannelNameType

*Description* This type describes the LogChannel name.

97 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

*Kind* Array *Element type* uint8

DLT\_ASSIGN\_REMOVE 0x00 Removing a LogChannel assignment

DLT\_ASSIGN\_ADD 0x01 Adding a LogChannel assignment

*Description* Adding or removing a LogChannel assignment for the given tuple of ApplicationId/

<span id="page-97-0"></span>**8.8.14 Dlt\_AssignmentOperation**

*Name* Dlt\_AssignmentOperation

ContextId.

**[SWS\_Dlt\_00730]**⌈

*Range*

*Variation* --

*Available* 

⌋()

*Kind* Enumeration

*via* Rte\_Dlt\_Type.h

98 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-98-0"></span>**8.9 Ports**

<span id="page-98-1"></span>**8.9.1 Dlt\_ControlService**

*Name* ControlService

<span id="page-98-2"></span>**8.9.2 Dlt\_InjectCallback\_{SW-C}**

*Name* InjectCallback\_{SW-C}

*Kind* ProvidedPort *Interface* DltControlService

*Kind* RequiredPort *Interface* InjectionCallback

*Description* Callback Port to registered Application, which processes Injection.

*Kind* RequiredPort *Interface* LogTraceSessionControl

*Description* Port used by Dlt to notify registered SW-C about LogLevel/TraceLevel Changes.

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

**8.9.3 Dlt\_SessionControlCallback\_{SW-C}**

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Name* SessionControlCallback\_{SW-C}

*Description* Through this port SW-Cs can control log settings and other configurationitems of DLT.

**[SWS\_Dlt\_00499]**⌈

*Variation* --

**[SWS\_Dlt\_00778]**⌈

**[SWS\_Dlt\_00779]**⌈

⌋()

<span id="page-98-3"></span>⌋()

⌋()

99 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-99-0"></span>**8.9.4 Dlt\_SwcMessageService\_{SW-C}**

*Name* SwcMessageService\_{SW-C}

*Kind* ProvidedPort *Interface* DltSwcMessageService

out log and trace messages.

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Description* Through this port SW-Cs can register/unregister their contexts and send

*Value* {ecuc(Dlt/DltSwc/DltSwcSessionId.value)}

*Type* Dlt\_SessionIDType

**[SWS\_Dlt\_91001]**⌈

*Port Defined Argument* 

*Value(s)*

⌋()

100 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

«module» NvM

Gpt\_StartTimer(Channel, Value)

StartDelayTimer()

Load local configuration()

NvM\_ReadBlock(return, BlockId, NvM\_DstPtr)

Load configuration()

<span id="page-100-0"></span>**9 Sequence diagrams**

<span id="page-100-1"></span>**9.1 Dlt initialization**

«module» EcuM

101 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Figure 9-1: Dlt initialization**

«module» Dlt

opt DltGeneralTimeStampSource == UPTIME

alt Dlt configuration

Dlt\_Init(config)

[DltGeneralNvRAMSupport == TRUE]

[DltGeneralNvRAMSupport == FALSE]

opt DltGeneralStartUpDelayTimer

AUTOSAR CP R22-11

«module» Gpt

«module» Gpt

Apply Message filtering()

Select target LogChannel()

Check Message Length()

Gpt\_GetPredefTimerValue(return, PredefTimer, TimeValuePtr)

Apply current LogChannel threshold()

Add Message to LogChannelBuffer()

Increase Dlt Message Counter()

Remove Message from Buffer()

PduR\_DltTransmit(PduId)

PduR\_DltTransmit(PduId)

Compose Dlt Header()

<span id="page-101-0"></span>**9.2 Overview of Dlt message transmission on one LogChannel**

Dlt User «module»

alt Dlt User [Det]

[Rte]

[SWC]

SchM

Dlt\_DetForwardErrorTrace(moduleId, instanceId, apiId, errorId)

Dlt\_SendTraceMessage(return, sessionId, traceInfo, traceData, traceDataLength)

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

loop according to traffic shaping setting

«module» Dlt

102 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

opt retry

Dlt\_TxFunction()

AUTOSAR CP R22-11

«module» PduR

Dlt Command "SetLogLevelFilter"

Dlt\_RxIndication(PduId)

Update LogLevelFilter()

Lookup registered SWC()

Store registered SWC()

Dlt Command "SetLogLevelFilter" response

PduR\_DltTransmit(PduId)

**Figure 9-2: Overview of Dlt message transmission on one LogChannel**

«module» Dlt

<span id="page-102-0"></span>**9.3 SetLogLevelFilter**

opt LogLevelChange notification

LogLevelChangedNotification(appId, contextId)

Dlt\_RegisterContext(return, sessionId, appId, contextId, appDescription,

appDescLen, contextDescription, contextDescLen)

SWC

opt loop SWC registration

103 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Figure 9-3: SetLogLevelFilter**

AUTOSAR CP R22-11

«module» PduR

«module» Dlt

! Not enough Buffer available !

Discard Message()

Select target LogChannel()

CheckMessage length()

Apply LogChannel threshold()

Try to add Message to LogChannelBuffer()

Apply Message filtering()

Start BufferOverflowTimer()

Set BufferOverflowFlag()

Send Message "BufferOverflow"

PduR\_DltTransmit(PduId)

Timer DltLogChannelBufferOverflowCheck(start)

If DltLogChannelBufferOverflowTimer expired: Reset BufferOverflowFlag AND Message Sent = FALSE()

MessageSent == TRUE()

SWC «module»

<span id="page-103-0"></span>**9.4 Buffer overflow indication**

loop

alt BufferOverflow Flag [BufferOverflowFlag == 1]

Dlt\_TxFunction()

alt OverFlow Message sent

[Buffer Overflow Message sent == FALSE]

[Buffer Overflow Message sent == TRUE]

[BufferOverflowFlag == 0]

«module» Gpt

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

104 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

PduR

**Figure 9-4: Buffer overflow indication**

105 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-105-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

meanings of the parameters describe chapters [0](#page-12-1) and chapter [8.](#page-38-0)

Dlt.

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-105-1"></span>Chapter 10.2 specifies additionally published information of the module Dlt.

The following chapters summarize all configuration parameters. The detailed

106 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource consumption.

> DltGeneral: EcucParamConfContainerDef

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> DltConfigSet: EcucParamConfContainerDef

DltSwc 0..\* Contains necessary configuration parameters of the AUTOSAR Dlt

module to interact with SWCs.

+container

+container

+container

<span id="page-106-0"></span>**10.1.1 Dlt**

**SWS Item** [ECUC\_Dlt\_00800]

**Name Multiplicity Scope / Dependency**

COMPILE

**Module Name** Dlt

**Description** --

**Post-Build Variant Support** true

**Supported Config** 

**Included Containers**

**Variants**

**Container** 

DltConfigSet 1

DltGeneral 1

Dlt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

107 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-107-0"></span>**10.1.2 DltGeneral**

**Name** DltGeneral

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00847]

**Parent Container** DltGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Parameter Name** DltGeneralInjectionSupport

**Type** EcucBooleanParamDef

**Class**

**SWS Item** [ECUC\_Dlt\_00840]

**Parent Container** DltGeneral

**Parameter Name** DltGeneralDevErrorDetect

**Type** EcucBooleanParamDef

**Container** Dlt

**Container** 

**Parent** 

**SWS Item** [ECUC\_Dlt\_00809]

108 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Value Configuration Class Pre-compile time** X All Variants

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled

**Description** If the Default Error Tracer (Det) shall be used, this parameter shall be set to

**Pre-compile time** X All Variants

TRUE. Otherwise, it shall be set to FALSE.

**Link time** --

**Post-build time** --

**Description** Enables or disables the Dlt Injection feature.

at pre-compile time to optimize resource consumption.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

If this parameter is set to TRUE, a Dlt Control Message is sent every time a SWC registeres and/or de-registers at/from the Dlt Module. Else, this

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Parent Container** DltGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DltGeneralRegisterContextNotification

notification is not sent.

**SWS Item** [ECUC\_Dlt\_00846]

**Type** EcucBooleanParamDef

**Parent Container** DltGeneral

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Value** 

**Class**

**Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_Dlt\_00915]

**Parameter Name** DltGeneralNvRAMSupport

**Type** EcucBooleanParamDef

**Description** Enables or disables the Dlt NvRAM Support feature.

109 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_Dlt\_00848]

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_Dlt\_00897]

**Type** EcucFloatParamDef

**Parent Container** DltGeneral

**Range** [0.001 .. 10]

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Parameter Name** DltGeneralStartUpDelayTimer

scope: local

DataPathSupport = TRUE

**Parent Container** DltGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency**

**Class**

**Parameter Name** DltGeneralRxDataPathSupport

**Description** Enables or disables the Rx Data Path to control the Dlt module.

**Link time** --

**Post-build time** --

**Description** Configurable delay in s of starting the transmission of Log and Trace messages after the Dlt module has been initialized.

**Pre-compile time** X All Variants

dependency: At least one RxPdu needs to be configured if DltGeneralRx

110 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** --

**Description** If a Time Stamp shall be added to the Dlt messages, this configuration

parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

**Pre-compile time** X All Variants

Enables or disables the TrafficShaping feature to limit the maximum bandwidth for Dlt messages. If enabled, the maximum bandwidth can be configured per

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Parent Container** DltGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Parent Container** DltGeneral

**SWS Item** [ECUC\_Dlt\_00849]

**Parameter Name** DltGeneralTrafficShapingSupport

LogChannel.

**Type** EcucBooleanParamDef

**Value** 

**Class**

**Configuration** 

**Description**

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Value** 

**Class**

**Configuration** 

**SWS Item** [ECUC\_Dlt\_00850]

**Type** EcucBooleanParamDef

**Parameter Name** DltGeneralTimeStampSupport

111 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Pre-processor switch for enabling Version Info API support.

True: version information API activated

False: version information API deactivated

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_Dlt\_00844]

**Parent Container** DltGeneral

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00917]

**Parameter Name** DltProtocolVersion

**Type** EcucIntegerParamDef

**Parent Container** DltGeneral

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** 1

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Parameter Name** DltGeneralVersionInfoApi

**Type** EcucBooleanParamDef

112 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Multiplicity Pre-compile time** X All Variants

**Description** Selects the DLT protocol version to be used by Dlt module. Currently the

versions 1 and 2 are supported.

**Configuration Class Link time** --

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00905]

**Container** DltGeneral

**Parameter Name** DltGeneralGptChannelRef

false

scope: local

**SWS Item** [ECUC\_Dlt\_00845]

**Parameter Name** DltGeneralNvRamRef

**Class**

**Parent** 

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Variant Value** false

**Post-build time** --

**Link time** --

**Post-build time** --

microsecond resolution timestamp output in the Dlt message.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneralStb

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

MTimeBaseRef is not configured.

the PRS Dlt Protocol Specification.

**Type** Symbolic name reference to GptChannelConfiguration

**Pre-compile time** X All Variants

If TimeStampSupport is used the Dlt module shall fetch the time from the Gpt module by calling Gpt\_GetTimeElapsed with the here referenced GptChannel. The tick duration can be deduced from the GptChannelTickFrequency parameter of the GptChannelConfiguration container. This is necessary to calculate the

A GPT timer shall be used which starts with value 0 at ECU start-up according to

113 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** If the Dlt module shall be able to store modified parameters during runtime

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

If TimeStampSupport is used the Dlt module shall fetch the time from the Stb M module by calling StbM\_GetCurrentTime with the here referenced Stb

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Type** Symbolic name reference to NvMBlockDescriptor

persistently, this reference shall be set and shall point to the NvmBlock.

**Parent Container** DltGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** DltGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_Dlt\_00914]

**Parameter Name** DltGeneralStbMTimeBaseRef

MSynchronizedTimeBase.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 

**Class**

**Description**

114 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: DltGeneralTimeStampSupport is set to TRUE and DltGeneral

**Scope /** 

**No Included Containers**

scope: local

GptChannelRef is not configured

**Dependency**

115 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

DltGeneralInjectionSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTrafficShapingSupport: EcucBooleanParamDef defaultValue = true

> DltGeneralVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +destination

+destination

+parameter

DltGeneralDevErrorDetect: EcucBooleanParamDef

DltGeneralRegisterContextNotification: EcucBooleanParamDef defaultValue = false

DltGeneralRxDataPathSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

DltGeneralTimeStampSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

DltGeneralStartUpDelayTimer: EcucFloatParamDef min = 0.001 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

> DltGeneralNvRamRef: EcucReferenceDef

DltGeneralNvRAMSupport: EcucBooleanParamDef defaultValue = false

requiresSymbolicNameValue = true

DltGeneralGptChannelRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

DltGeneralStbMTimeBaseRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+parameter

+reference

+reference

+reference

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DltProtocolVersion: EcucIntegerParamDef min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

DltGeneral: EcucParamConfContainerDef

116 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelId: EcucIntegerParamDef

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

min = 0 max = 65535

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

+parameter

<span id="page-116-0"></span>**10.1.3 DltSwc**

**SWS Item** [ECUC\_Dlt\_00856]

**Container Name** DltSwc

**Parent Container** Dlt

**Post-Build Variant Multiplicity** true

**Configuration Parameters**

**SWS Item** [ECUC\_Dlt\_00852]

**Type** EcucIntegerParamDef

**Range** 0 ..

**Parameter Name** DltSwcSessionId

**Parent Container** DltSwc

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** DltSwc

**SWS Item** [ECUC\_Dlt\_00853]

**Class**

**Multiplicity** 

**Configuration Class**

117 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Flag indicating, whether Dlt has to provide a R-Port for the notification of the

**Description** Contains necessary configuration parameters of the AUTOSAR Dlt

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE

POST-BUILD

VARIANT-LINK-TIME, VARIANT-

**Post-build time** X VARIANT-POST-BUILD

module to interact with SWCs.

**Description** An ECU wide unique ID to identify the port a SWC (instance) uses.

18446744073709551615

**Link time** X

**Post-build time** --

**Parameter Name** DltSwcSupportLogLevelAndTraceStatusChangeNotification

SWC about LogLevel or TraceStatus changes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

trace messages are configured.

**Post-build time** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Defines the maximum allowed length (uint16) for LogMessages. The upper limit for the range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Value Configuration** 

**Scope /** 

**Container** DltSwc

**Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00909]

**Type** EcucIntegerParamDef

**Name** MaxSwcLogMessageLength

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Post-Build** 

**Configuration** 

**Scope /** 

**Parameter** 

**Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00910]

**Name** MaxSwcTraceMessageLength

**Value** 

**Class**

**Range** 8 .. 65535

**Parent** 

**Type** EcucBooleanParamDef

118 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE

Defines the maximum allowed length (uint16) for TraceMessages. The upper limit for the range of this parameter is currently defined by the range of the data type. The actual upper limit for the range of this parameter is identical to the maximum length of all configured Dlt log or trace messages, which is known when all log or

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Parent** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Post-Build** 

**Configuration** 

**Scope /** 

**Included Containers**

**Container** 

DltSwc-

**Dependency** scope: local

**Value** 

**Class**

**Range** 8 .. 65535

**Type** EcucIntegerParamDef

**Container** DltSwc

trace messages are configured.

**Post-build time** --

**Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE

Context 0..\* This container contains the configuration of ApplicationId / ContextId pairs which are supported by this SWC.

119 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

DltSwcSupportLogLevelAndTraceStatusChangeNotification: EcucBooleanParamDef

+parameter

+parameter

defaultValue = false

DltSwcSessionId: EcucIntegerParamDef

+parameter

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MaxSwcLogMessageLength: EcucIntegerParamDef

MaxSwcTraceMessageLength: EcucIntegerParamDef

min = 8 max = 65535

+subContainer

+parameter

+parameter

+parameter

min = 8 max = 65535

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-119-0"></span>**10.1.4 DltSwcContext**

**Parent Container** DltSwc

**Post-Build Variant Multiplicity** true

**Multiplicity** 

**Configuration Class**

**Configuration Parameters**

**SWS Item** [ECUC\_Dlt\_00854]

**SWS Item** [ECUC\_Dlt\_00858]

**Container Name** DltSwcContext

120 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** This container contains the configuration of ApplicationId / ContextId pairs which are supported by this SWC.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUTOSAR CP R22-11

DltSwcApplicationId: EcucStringParamDef

DltSwcContextId: EcucStringParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** DltSwcApplicationId

**Type** EcucStringParamDef

**Description** Abbreviation for the SWC (4 characters)

**Parent Container** DltSwcContext

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00859]

**Type** EcucStringParamDef

**Description** Abbreviation for the ContextId (4 characters)

**Parameter Name** DltSwcContextId

**Parent Container** DltSwcContext

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

121 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Configuration parameters for handling the specific protocol

<span id="page-121-0"></span>**10.1.5 DltConfigSet**

**Name** DltConfigSet

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

DltLogLevelSetting 1 Contains settings for thresholds.

Setting <sup>1</sup> Contains settings for trace status

DltLogOutput 1 Contains settings for log/trace message output

variants.

reception.

**Included Containers**

DltProtocol 1

DltTraceStatus-

**Container** Dlt

**Container** 

**Parent** 

**SWS Item** [ECUC\_Dlt\_00842]

122 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** This container lists all the global Dlt functionalities that can be enabled or disabled

DltRxPdu 0..\* Contains the Pdu IDs to be used for Dlt control messages

at pre-compile time to optimize resource consumption.

DltProtocol: EcucParamConfContainerDef

DltLogLevelSetting: EcucParamConfContainerDef

DltTraceStatusSetting: EcucParamConfContainerDef

DltLogOutput: EcucParamConfContainerDef

DltRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

DltConfigSet: EcucParamConfContainerDef

<span id="page-122-0"></span>**10.1.6 DltProtocol**

**Configuration Parameters**

**Parameter** 

**Description**

**Parent** 

**SWS Item** [ECUC\_Dlt\_00832]

**Container Name** DltProtocol

**Parent Container** DltConfigSet

**SWS Item** [ECUC\_Dlt\_00811]

**Name** DltHeaderUseEcuId

**Container** DltProtocol

123 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Corresponds to field WEID (With ECU ID). If set ECU ID shall be placed in the header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam

**Description** Configuration parameters for handling the specific protocol variants.

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DltRxPduId: EcucIntegerParamDef

DltRxPduRef: EcucReferenceDef

+destination

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+reference

DltRxPduUsesTp: EcucBooleanParamDef

entry. If DltGeneralNvRAMSupport is not set, Link-Time or Post-Build

Corresponds to field WSID (with Session ID). If set the Session ID shall be placed in the header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNvRAMSupport is not set, Link-Time or Post-Build

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

configuration shall be used.

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Post-Build** 

**Configuration** 

**Scope /** 

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Parameter** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00814]

**Name** DltHeaderUseTimestamp

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Parent** 

**Dependency** scope: ECU

**Container** DltProtocol

**SWS Item** [ECUC\_Dlt\_00813]

**Name** DltHeaderUseSessionID

**Type** EcucBooleanParamDef

configuration shall be used.

**Value** 

**Class**

**Type** EcucBooleanParamDef

124 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Corresponds to field WTMS (With Timestamp). If set the timestamp shall be placed in the header, else not. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding Nv Ram entry. If DltGeneralNvRAMSupport is not set, Link-Time or Post-Build

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Can only be true if DltGeneralTimeStampSupport is true.

Non Verbose messages (opposed to verbose messages) do not need an extended header. If this flag is set to true the extended header shall also be used for non verbose messages. If DltGeneralNvRAMSupport is enabled the value of the parameter defined here is also the initial value for the corresponding NvRam entry. If DltGeneralNvRAMSupport is not set, Link-Time or Post-Build

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Post-Build** 

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**Value** 

**Class**

**Parent** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Container** DltProtocol

**Type** EcucBooleanParamDef

scope: ECU

**Name** DltUseExtHeaderInNonVerbMode

configuration shall be used.

**SWS Item** [ECUC\_Dlt\_00812]

**Type** EcucBooleanParamDef

**Container** DltProtocol

configuration shall be used.

125 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_Dlt\_00911]

**Parameter Name** DltUseVerboseMode

**Type** EcucBooleanParamDef

**Parent Container** DltProtocol

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Scope /** 

**Included Containers**

DltEcuId 1

**Container** 

**Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

**Value** 

**Class**

**Configuration** 

126 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** If this flag is set to TRUE, the payload shall be transmitted in verbose mode, else the payload shall be transmitted in none-verbose mode.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

callout to get the EcuId.

**Post-build time** X VARIANT-POST-BUILD

This is a choice container to choose between a EcuId value or a

DltProtocol: EcucParamConfContainerDef

<span id="page-126-0"></span>**10.1.7 DltEcuId**

**Choice Container** 

**Container Choices**

**Name** DltEcuId

**Parent Container** DltProtocol

**SWS Item** [ECUC\_Dlt\_00860]

get the EcuId.

**Container Name Multiplicity Scope / Dependency**

DltEcuIdCalloutChoice 0..1 EcuId via user defined callout.

127 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** This is a choice container to choose between a EcuId value or a callout to

DltEcuId: EcucChoiceContainerDef

DltUseVerboseMode: EcucBooleanParamDef

DltHeaderUseEcuId: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

DltHeaderUseSessionID: EcucBooleanParamDef

DltUseExtHeaderInNonVerbMode: EcucBooleanParamDef

> DltHeaderUseTimestamp: EcucBooleanParamDef

AUTOSAR CP R22-11

DltEcuIdValue: EcucStringParamDef

+parameter

DltEcuIdValueChoice: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 DltEcuIdCalloutChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> DltEcuIdCallout: EcucFunctionNameDef

+parameter

+choice

+choice

DltEcuIdValueChoice 0..1 EcuId value configuration

**SWS Item** [ECUC\_Dlt\_00902]

**Parent Container** DltEcuId

**Post-Build Variant Multiplicity** false

**SWS Item** [ECUC\_Dlt\_00862]

**Parent Container** DltEcuIdCalloutChoice

**Type** EcucFunctionNameDef

**Parameter Name** DltEcuIdCallout

**Container Name** DltEcuIdCalloutChoice

**Description** EcuId via user defined callout.

configured callout function.

**Description** If this choice is used the EcuId shall be fetched by calling the here

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

<span id="page-127-0"></span>**10.1.8 DltEcuIdCalloutChoice**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Post-Build Variant Value** false

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: ECU

**Class**

128 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-128-0"></span>**10.1.9 DltEcuIdValueChoice**

**Configuration Parameters**

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Scope /** 

**No Included Containers**

**Dependency** scope: ECU

<span id="page-128-1"></span>**10.1.10 DltLogLevelSetting**

**SWS Item** [ECUC\_Dlt\_00863]

**Container Name** DltLogLevelSetting

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Expression** --

**Variant Value** false

**SWS Item** [ECUC\_Dlt\_00861]

**Parent Container** DltEcuIdValueChoice

**Type** EcucStringParamDef

**Parameter Name** DltEcuIdValue

**SWS Item** [ECUC\_Dlt\_00901]

**Parent Container** DltEcuId

**Post-Build Variant Multiplicity** false

**Container Name** DltEcuIdValueChoice

**Description** EcuId value configuration

representation type this as character.

If this choice is used the EcuId shall be taken from the configured string. This is the name of the ECU for use within the Dlt protocol. If you want to use a number

129 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

This is the effective log level used in case no filter matches the given Appication Id and ContextId. This can be seen as a fall-through filter definition with wildcard for AppicationId and ContextId, which will be used, when no other filter matches.

**Parent Container** DltConfigSet

**Configuration Parameters**

**Parent** 

**Range**

**Post-Build** 

**Configuration** 

**Scope /** 

**Included Containers**

**Container** 

DltLogLevel-

**Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

**Value** 

**Class**

**Variant Value** true

**Description**

**Multiplicity** 1

**SWS Item** [ECUC\_Dlt\_00864]

**Parameter Name** DltDefaultLogLevel

**Container** DltLogLevelSetting

**Type** EcucEnumerationParamDef

**Description** Contains settings for thresholds.

DLT\_LOG\_DEBUG --

DLT\_LOG\_ERROR --

DLT\_LOG\_FATAL --

DLT\_LOG\_INFO --

DLT\_LOG\_OFF --

DLT\_LOG\_VERBOSE --

DLT\_LOG\_WARN --

130 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Threshold 0..\* This container contains a preconfiguration of ApplicationId / Context

Id pairs and their assigned LogLevel threshold.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+literal

+literal

+literal

+literal

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+reference

**Description** This container contains a preconfiguration of ApplicationId / ContextId pairs and their assigned LogLevel threshold.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+literal

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

+literal +literal

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

+literal +literal

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef +literal

+destination

DltLogLevelThresholdSwcContextRef: EcucReferenceDef

DltLogLevelSetting:

EcucParamConfContainerDef DltDefaultLogLevel:

+parameter

+subContainer

<span id="page-130-0"></span>**10.1.11 DltLogLevelThreshold**

**SWS Item** [ECUC\_Dlt\_00865]

**Parent Container** DltLogLevelSetting

**Post-Build Variant Multiplicity** true

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 

**Container Name** DltLogLevelThreshold

**SWS Item** [ECUC\_Dlt\_00866]

EcucEnumerationParamDef

DltLogLevelThreshold: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

131 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

DltThreshold: EcucEnumerationParamDef

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

**Parameter Name** DltThreshold

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00894]

**Parent Container** DltLogLevelThreshold

**Type** Reference to DltSwcContext

**Parameter Name** DltLogLevelThresholdSwcContextRef

threshold is assigned.

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

**Range**

**Parent Container** DltLogLevelThreshold

**Type** EcucEnumerationParamDef

DLT\_LOG\_DEBUG --

DLT\_LOG\_ERROR --

DLT\_LOG\_FATAL --

DLT\_LOG\_INFO --

DLT\_LOG\_OFF --

DLT\_LOG\_VERBOSE --

DLT\_LOG\_WARN --

**Description** Reference to an ApplicationId/ContextId pair to which a LogLevel

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** LogLevel Threshold

132 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

133 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Reference to a DltLogChannel that is assigned to an ApplicationId /

**Description** This container contains a preconfiguration of ApplicationId / ContextId

**Description** Reference to an ApplicationId/ContextId pair that is assigned to a DltLog

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

pairs and their assigned log channel.

<span id="page-132-0"></span>**10.1.12 DltLogChannelAssignment**

**SWS Item** [ECUC\_Dlt\_00887]

**SWS Item** [ECUC\_Dlt\_00896]

**Parent Container** DltLogChannelAssignment

**Type** Reference to DltSwcContext

**SWS Item** [ECUC\_Dlt\_00888]

**Parameter Name** DltLogChannelRef

**Parent Container** DltLogChannelAssignment

**Parameter Name** DltLogChannelAssignmentSwcContextRef

Channel.

**Parent Container** DltLogOutput

**Post-Build Variant Multiplicity** true

**Multiplicity** 

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**Class**

**Container Name** DltLogChannelAssignment

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ContextId pair.

**Type** Reference to DltLogChannel

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Parent** 

**Description**

**Post-Build** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**SWS Item** [ECUC\_Dlt\_00870]

**Parameter Name** DltDefaultTraceStatus

**Container** DltTraceStatusSetting

**Type** EcucBooleanParamDef

filter matches.

<span id="page-133-0"></span>**10.1.13 DltTraceStatusSetting**

**SWS Item** [ECUC\_Dlt\_00869]

**Parent Container** DltConfigSet

**Container Name** DltTraceStatusSetting

**Description** Contains settings for trace status

**Class**

134 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Value Pre-compile time** X VARIANT-PRE-COMPILE

This is the effective trace status used in case no filter matches the given ApplicationId and ContextId. This can be seen as a fall-through filter definition with wildcard for ApplicationId and ContextId, which will be used, when no other

**Link time** X VARIANT-LINK-TIME

Assignment 0..\* This container contains a preconfiguration of ApplicationId /

DltDefaultTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ContextId pairs and their assigned trace status.

+reference

+parameter

**Post-build time** X VARIANT-POST-BUILD

**Configuration** 

**Scope /** 

**Included Containers**

DltTraceStatusSetting: EcucParamConfContainerDef

DltTraceStatus-

**Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

+parameter

+subContainer

<span id="page-134-0"></span>**10.1.14 DltTraceStatusAssignment**

**SWS Item** [ECUC\_Dlt\_00871]

**Container Name** DltTraceStatusAssignment

**Parent Container** DltTraceStatusSetting

**Post-Build Variant Multiplicity** true

**Configuration Class**

**Multiplicity** 

**Class**

135 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** This container contains a preconfiguration of ApplicationId / ContextId

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

pairs and their assigned trace status.

AUTOSAR CP R22-11

DltTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignmentSwcContextRef: EcucReferenceDef

DltSwcContext: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Configuration Parameters**

**SWS Item** [ECUC\_Dlt\_00874]

**Parent Container** DltTraceStatusAssignment

**Type** EcucBooleanParamDef

**Description** Trace status for the given ApplicationId/ContextId tuple.

**Parameter Name** DltTraceStatus

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00895]

**Parent Container** DltTraceStatusAssignment

**Type** Reference to DltSwcContext

**Parameter Name** DltTraceStatusAssignmentSwcContextRef

assigned.

136 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Reference to an ApplicationId/ContextId pair to which a DltTraceStatus is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-0"></span>**10.1.15 DltLogOutput**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**Included Containers**

DltLogChannel-

**Class**

**SWS Item** [ECUC\_Dlt\_00875]

**Description** Contains settings for log/trace message output

**Description** Reference to the default log channel, which has to be used for a log/trace

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

output, if no other match has been found.

**Container Name** DltLogOutput

**Parent Container** DltConfigSet

**SWS Item** [ECUC\_Dlt\_00889]

**Parent Container** DltLogOutput

**Parameter Name** DltDefaultLogChannelRef

**Type** Reference to DltLogChannel

**Container Name Multiplicity Scope / Dependency**

DltLogChannel 1..\* Contains settings for log/trace message output

137 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

Assignment 0..\* This container contains a preconfiguration of ApplicationId /

ContextId pairs and their assigned log channel.

DltLogChannel: EcucParamConfContainerDef

+destination +destination

DltLogChannelAssignmentSwcContextRef: EcucReferenceDef

> DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > +reference

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelRef: EcucReferenceDef

+reference

+subContainer

+reference

DltLogChannelAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DltLogOutput: EcucParamConfContainerDef

<span id="page-137-0"></span>**10.1.16 DltLogChannel**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**SWS Item** [ECUC\_Dlt\_00876]

**Description** Contains settings for log/trace message output

case a buffer overflow occurred.

**Container Name** DltLogChannel

**Parent Container** DltLogOutput

**SWS Item** [ECUC\_Dlt\_00886]

**Type** EcucFloatParamDef

**Range** [0.001 .. 1]

**Parent Container** DltLogChannel

**Parameter Name** DltLogChannelBufferOverflowTimer

138 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Specifies the cycle time in seconds for resetting the buffer overflow flag in

AUTOSAR CP R22-11

DltDefaultLogChannelRef: EcucReferenceDef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Buffer size in bytes for the LogChannel specific message buffer.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This is the 4 ASCII character long name of the log channel as used in the Dlt control messages as parameter name Dlt\_interface

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00877]

**Type** EcucStringParamDef

**Parameter Name** DltLogChannelId

**Parent Container** DltLogChannel

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Post-Build Variant Value** true

**SWS Item** [ECUC\_Dlt\_00881]

**Parent Container** DltLogChannel

**Parameter Name** DltLogChannelBufferSize

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Class**

139 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-PRE-COMPILE, VARIANT-POST-

**Class Link time** X VARIANT-LINK-TIME

**Description** The maximum length of a Dlt log or trace message.

**Pre-compile time** <sup>X</sup>

**Post-build time** --

**Scope /** 

**Dependency** scope: ECU

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** true

**Range** 8 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00884]

**Type** EcucIntegerParamDef

**Parent Container** DltLogChannel

**Multiplicity** 1

**Default value** 0

**Value Configuration** 

**Class**

**Post-Build Variant Value** true

**Range** 0 .. 255

**Parameter Name** DltLogChannelMaxNumOfRetries

message.

**SWS Item** [ECUC\_Dlt\_00882]

**Type** EcucIntegerParamDef

**Parent Container** DltLogChannel

**Parameter Name** DltLogChannelMaxMessageLength

**Post-build time** X VARIANT-POST-BUILD

BUILD

**Link time** X VARIANT-LINK-TIME

**Description** The maximum amount of retries for sending a Dlt log or trace

140 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00916]

**Type** EcucBooleanParamDef

**Parent Container** DltLogChannel

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range**

**SWS Item** [ECUC\_Dlt\_00878]

**Description** LogLevel Threshold

**Parent Container** DltLogChannel

**Parameter Name** DltLogChannelThreshold

**Type** EcucEnumerationParamDef

**Parameter Name** DltLogChannelSegmentationSupported

**Description** Segmentation will be used if a DLT message is larger than Pdu length.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

141 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

DLT\_LOG\_DEBUG --

DLT\_LOG\_ERROR --

DLT\_LOG\_FATAL --

DLT\_LOG\_INFO --

DLT\_LOG\_OFF --

DLT\_LOG\_VERBOSE --

DLT\_LOG\_WARN --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00883]

**Type** EcucIntegerParamDef

**Range** 0 ..

**Parent Container** DltLogChannel

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration** 

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00885]

**Type** EcucFloatParamDef

**Range** [0.001 .. 1]

**Parent Container** DltLogChannel

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Parameter Name** DltLogChannelTransmitCycle

channel.

**Class**

**Class**

**Parameter Name** DltLogChannelTrafficShapingBandwidth

**Description** Set the maximum possible bandwith in bit/s.

18446744073709551615

**Pre-compile time** X

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

dependency: DltGeneralTrafficShapingSupport enabled

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

142 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Specifies the cycle time in seconds of the transmit functionality of this log

AUTOSAR CP R22-11

VARIANT-PRE-COMPILE, VARIANT-

POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Parameter to turn on/off tracing on this LogChannel completely.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Contains the configuration parameters of the AUTOSAR Dlt

**Value Configuration** 

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00879]

**Parent Container** DltLogChannel

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

DltTxPdu 1

**Container** 

**Post-Build Variant Value** true

**Parameter Name** DltLogTraceStatusFlag

**Type** EcucBooleanParamDef

**Name Multiplicity Scope / Dependency**

module's Tx Pdus.

**Class**

143 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

DltLogChannelBufferOverflowTimer: EcucFloatParamDef

DltLogChannelSegmentationSupported: EcucBooleanParamDef

min = 0.001 max = 1

DltLogChannelThreshold: EcucEnumerationParamDef

DltTxPduRef: EcucReferenceDef

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+reference

+parameter

+parameter

DltTxPduUsesTp: EcucBooleanParamDef

+parameter

+parameter

DltTxPduId: EcucIntegerParamDef

+destination

DltLogChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelId: EcucStringParamDef

DltLogTraceStatusFlag: EcucBooleanParamDef

DltLogChannelBufferSize: EcucIntegerParamDef

DltLogChannelMaxMessageLength: EcucIntegerParamDef

DltTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DltLogChannelTrafficShapingBandwidth: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> DltLogChannelTransmitCycle: EcucFloatParamDef

min = 0.001 max = 1

+parameter

<span id="page-143-0"></span>**10.1.17 DltTxPdu**

**SWS Item** [ECUC\_Dlt\_00907]

+parameter

+parameter

DltLogChannelMaxNumOfRetries: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+subContainer

min = 8 max = 65535

144 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR CP R22-11

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** DltTxPdu

**Configuration Parameters**

**Parameter Name** DltTxPduId

**Parent Container** DltTxPdu

**Multiplicity** 0..1

**Default value** --

**Variant Value** true

**Range** 0 .. 65535

true

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00913]

API is used.

**Parameter Name** DltTxPduUsesTp

**Parent Container** DltTxPdu

**Parent Container** DltLogChannel

**SWS Item** [ECUC\_Dlt\_00893]

145 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** If set to TRUE, the PDU is transmitted using the TP API. If FALSE, the IF

**Description** Contains the configuration parameters of the AUTOSAR Dlt module's Tx Pdus.

The numerical value used as the ID of this I-PDU. This handle Id is used for the APIs calls Dlt\_TxConfirmation, Dlt\_TriggerTransmit, Dlt\_TriggerIPDUSend or Dlt\_TriggerIPDUSendWithMetaData, Dlt\_CopyTxData and Dlt\_TpTx

Confirmation to transmit respectively confirm transmissions of I-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the "global" Pdu structure to allow harmonization of handle

IDs in the COM-Stack.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** DltTxPduRef

**Parent Container** DltTxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**No Included Containers**

<span id="page-145-0"></span>**10.1.18 DltRxPdu**

**Class**

**SWS Item** [ECUC\_Dlt\_00892]

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Dlt\_00900]

**Container Name** DltRxPdu

**Parent Container** DltConfigSet

**Class**

**Type** EcucBooleanParamDef

146 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** Contains the Pdu IDs to be used for Dlt control messages

reception.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

The numerical value used as the ID of this I-PDU. The DltRxPduId is required by the API calls Dlt\_RxIndication, Dlt\_TpRxIndication, Dlt\_StartOfReception

and Dlt\_CopyRxData to receive I-PDUs from the PduR.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Post-Build Variant Multiplicity** true

**SWS Item** [ECUC\_Dlt\_00899]

**Parameter Name** DltRxPduId

**Parent Container** DltRxPdu

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Dlt\_00912]

**Parameter Name** DltRxPduUsesTp

API is used.

**Parent Container** DltRxPdu

**Multiplicity** 1

**Range** 0 .. 65535

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

**Description**

147 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

**Description** If set to TRUE, the PDU is received using the TP API. If FALSE, the IF

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the "global" Pdu structure to allow harmonization of handle

IDs in the COM-Stack.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucBooleanParamDef

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** DltRxPduRef

**Parent Container** DltRxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_Dlt\_00898]

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Class**

148 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-148-0"></span>**10.2 Published Information**

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

149 of 149 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace