**Document Title** Specification of Diagnostic Log

and Trace

**Document Change History**

No content changes

Final to published

Introduced use of StbM

Removed redundant items

 Major rework of the SWS Dlt Dlt Protocol moved to PRS Dlt

Removed interaction with DCM

SWS\_Dlt\_00515, SWS\_Dlt\_00516, SWS\_Dlt\_00332, SWS\_Dlt\_0028

Protocol specification

Changed requirements:

Changed SWS\_Dlt\_00477

Removed chapter(s) on change

Minor corrections

Editorial changes

Minor corrections

 Minor corrections Editorial changes

documentation

Changed Document Status from

Interaction DLT <> DEM removed

Added APIs regarding Rx data path

Tracing to RS LogAndTrace

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 R4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 351

1 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

 Modeling of Services: introduction of formal descriptions of service

Reworked according to the new

 Added Dlt control messages for getting values of modifiable

 Added FIBEX example for non verbose transmission mode

 Bug fixes and extension of Dlt control message specification Update of communication with Dem (Dem\_GetEventFreezeFrameData)

Update of interface to Dcm

(Dlt\_ReadData)

Initial Release

Modification and update of Dem and

SWS\_BSWGeneral

interfaces

parameters

Dcm interfaces

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

3 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

7 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Figure 1 – Location of the Dlt module*

The Dlt Message Format, the available Dlt Commands, and the Dlt protocol (to communicate with an external logging and tracing tool) are defined in a separate document. Please refer to the [1] Dlt Protocol Specification for further information.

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

8 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Application ID Application ID is an abbreviation of an application / SW-C. It identifies the

defined argument values shall be used for this number.

A log and trace message contains all data and options to describe a log and trace event in a software. A log and trace message consists of a

possible users are SW-Cs, RTE (for VFB traces), DEM, or DET.

application / SW-C is instantiated several times, each instance gets a globally unique session ID with respect to the application / context ID. It is possible for an application / SWC to have several simultaneous log or

Since Session ID is not specified in AUTOSAR for SW-Cs, the port

Dlt User A Dlt User represents the source of a generated Dlt message. The

Log Message A Log Message contains debug information like state changes or value

Trace Message A Trace messages contains information, which has passed via the VFB. ECU ID ECU IDis the name of an ECU, composed by four 8-bit ASCII characters

Session A session is a logical entity of source of log or trace messages. If an

trace sessions, if it has several ports opened to Dlt.

Session ID Session ID is the identification number of a log or trace session.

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

9 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[2] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] AUTOSAR Specification of PDU Router

AUTOSAR\_SWS\_NVRAMManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[9] AUTOSAR Specification of GPT Driver

AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-9-2"></span>**3.2 Related standards and norms**

**3.3 Related specification**

specification for the Dlt module.

which is also valid for Dlt.

<span id="page-9-3"></span>IEC 7498-1 The Basic Model, IEC Norm, 1994

[6] AUTOSAR Specification of NVRAM Manager

[7] AUTOSAR Specification of Default Error Tracer

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[8] AUTOSAR Specification of Diagnostic Event Manager

 [4] AUTOSAR Specification of RTE AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] AUTOSAR General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents**

 [1] DLT Protocol Specification PRS\_DLTProtocol.pdf

10 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General shall be considered as additional required

<span id="page-10-0"></span>**4 Constraints and assumptions**

the arguments to the trace message.

**4.2 Applicability to car domains**

This basic software module can be used for all car domains.

VFB Tracing: Currently, VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of

Currently, the Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to the VFB Trace hook functions into Dlt data types needed for the verbose

Also an ASAM Fibex description cannot be generated by the Dlt module as the inmemory representation might not be compliant to the SWCD data type description of

<span id="page-10-1"></span>**4.1 Limitations**

**Note:**

mode.

<span id="page-10-2"></span>the arguments.

11 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

12 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

13 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

AUTOSAR CP R19-11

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

0x05 StoreConfiguration Store the current configuration non volatile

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

14 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

15 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Figure 2 - Interaction with SW-C (Port configuration)*

**[SWS\_Dlt\_00644]** ⌈The Dlt module shall provide a P-Port typed by interface

DltSwc). ⌋ ()

argument. ⌋ ()

**Note:**

**Note:**

level to the SW-C/runnable.

DltService (see chapter 8), for each configured SW-C (see configuration container

**[SWS\_Dlt\_00645]** ⌈The P-Port typed by interface has SessionId as a port-defined

**[SWS\_Dlt\_00647]** ⌈The ApplicationId/ContextId tuples for which the SW-C is responsible for and therefore needs to be notified in case of log level or trace state

The Dlt module is able to inform SW-Cs about a log level change. For this purpose,

Because the developing of SW-C is not object of this specification, the Dlt module

**[SWS\_Dlt\_00765]** ⌈The Dlt module shall remember all tuples of ApplicationIDs

**[SWS\_Dlt\_00766]** ⌈The Dlt module shall manage a log level and a trace state for

In addition, a dynamic registration supports the possibility for the Dlt module to see which SW-C/runnable is active and which not. This is essential to know which SW-C

When a SW-C is calling the Dlt\_RegisterContext method of the DLTService interface, a port defined argument value is provided (SessionID) to the Dlt module. The value of this port defined argument corresponds to LogTraceSessionControl interface of the SW-C/runnable for providing information about the changing of a log

and ContextIds of the SW-Cs, which register to the Dlt module. ⌋ ()

**[SWS\_Dlt\_00646]** ⌈The Dlt module shall provide an R-Port typed by interface LogTraceSessionControl (see chapter 8), for each configured SW-C (see

changes shall be deduced from configuration parameter DltSwcContext. ⌋ ()

configuration container DltSwc), where the configuration parameter

**7.1.2.1 Registering ApplicationIDs and ContextIds to Dlt**

they have to register at the Dlt module, using a tuple of

every tuple of ContextId and ApplicationID. ⌋ ()

to inform in case of a log level or trace status change.

ApplicationId/ContextId at runtime.

has to collect this information at runtime.

DltSwcSupportLogLevelChangeNotification is set to TRUE. ⌋ ()

16 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00021]** ⌈The Dlt module shall remember the relation between the

DltGeneralRegisterContextNotification is set to TRUE, every time Dlt\_RegisterContext is called, the Dlt module shall send the Dlt Control

**7.1.2.2 Unregistering ApplicationIDs and ContextIds to Dlt**

Message GetLogInfo containing the provided ApplicationId/ContextId. ⌋ ()

In case a SW-C is going to be stopped, it should unregister itself. This information can be used to inform an external client (e.g. a logging device) about the current SW-

**[SWS\_Dlt\_00773]** ⌈The Dlt module shall delete all tuples of ApplicationIDs and

ContextIds of the SW-Cs which unregister to the Dlt module from the list of

For these tuples, the Dlt module will not try to notify the corresponding SWC any

DltGeneralRegisterContextNotification is set to TRUE, every time Dlt\_UnregisterContext is called, the Dlt module shall send the Dlt Control Message GetLogInfo containing the provided ApplicationId/ContextId with

**7.1.2.3 Port defined argument values and LogTraceSessionControl interface**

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

17 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

18 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00335]** ⌈The prototype of this hook function is to be taken from the

**[SWS\_Dlt\_00285]** ⌈Because the interface Dlt\_SendTraceMessage is a SW-C interface, an internal function which is equivalent to Dlt\_SendTraceMessage shall

be implemented to be called by the generated hook functions. ⌋ (RS\_LT\_00009)

Dlt\_SendTraceMessage shall be called. This call shall be in non-verbose mode. ⌋

**[SWS\_Dlt\_00278]** ⌈The payload for this hook function call shall be filled with the arguments provided by the hook function. All data transported with the arguments

**[SWS\_Dlt\_00632]** ⌈The argument data shall be written in raw format to the payload. ⌋

In some cases some events can be bundled to the same ContextId. This shall

**[SWS\_Dlt\_00484]** ⌈The Message Type (MSTP) entry in the generated trace

message shall be set to DLT\_TYPE\_NW\_TRACE, the Message Trace Info (MSTI)

**[SWS\_Dlt\_00280]** ⌈Because non-verbose mode is used, a unique Message ID as

The description for the Message ID-payload shall be generated and provided. This description can be generated from the SW-C description file, were the interface is

BswModuleEntry of the BSWModulDescription of the RTE. ⌋ ()

**[SWS\_Dlt\_00277]** ⌈In the hook function the internal representation of

**[SWS\_Dlt\_00279]** ⌈Every hook function shall get its own ContextId.

mostly be done if a very large number of signals is traced. ⌋ ()

**[SWS\_Dlt\_00337]** ⌈The ApplicationID shall be "VFBT". ⌋ ()

entry in this case shall be set to DLT\_NW\_TRACE\_IPC. ⌋ ()

defined in [SWS\_Dlt\_00031] shall be used for each call to

Dlt\_SendTraceMessage. ⌋ ()

**7.1.3.2 Generating hook functions**

(RS\_LT\_00009)

()

**Note:**

described.

checked. ⌋ ()

shall be provided. ⌋ ()

19 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00281]** ⌈In each hook function the trace status of the ContextId shall be

20 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

status. This can be done with a separate variable. ⌋ ()

if (vfb\_actual\_trace\_status\_contextXY){

<internal\_Dlt\_SendTraceMessage>(…);

Message sent for a DEM event shall have the following values:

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

21 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00649]** ⌈If the parameter DltGeneralNvRAMSupport is disabled, static

**[SWS\_Dlt\_00005]** ⌈As soon as the Dlt module is initialized by Dlt\_Init and the optional timer DltGeneralStartUpDelayTimer has expired, all the log and trace

data, which has been buffered meanwhile, shall be processed as described in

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

The Dlt module offers the possibility to store configuration data in the

function only after the NVRamManager module has been initialized.

assure that this configuration is recovered after an ECU reset or restart.

Dlt module configuration shall be used for initialization. ⌋ ()

<span id="page-21-0"></span>section "7.3.6. Sending of Log and Trace Messages". ⌋ ()

configuration values, which are modifiable during runtime.

**7.1.8 Persistent storage of configuration**

configuration persistently. ⌋ ()

first startup of the ECU.

**Note:**

**Note:**

22 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

23 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Figure 3 – Example Tx Data Path*

FrTP

PDU ID 4

SoAd

PDU ID 3

PduR

**[SWS\_Dlt\_00650]** ⌈The following steps describe the logical order, in the context of

calls to Dlt\_SendLogMessage or Dlt\_SendTraceMessage:

5. Apply the current LogChannel threshold (see 7.1.9.5)

6. Copy Dlt message to LogChannel specific buffer (see [7.1.9.6\)](#page-26-0)

Because of optimizations in an implementation, the order might be changed. For instance, a typical optimization could be, that the Dlt header, which is created by Dlt module for each Dlt message, is NOT saved to the LogChannel specific buffer per Dlt

message, but is created on-the-fly directly before sending the message to PduR.

**[SWS\_Dlt\_00651]** ⌈The following steps have to be taken deferred/decoupled from the context of calls to Dlt\_SendLogMessage or Dlt\_SendTraceMessage:

8. Create Dlt Header according to header settings (see 7.1.9.8)

Depending of the current configuration, a timestamp may be added to the Dlt

**[SWS\_Dlt\_00652]** ⌈Only if the parameter DltHeaderUseTimestamp is set to

**[SWS\_Dlt\_00653]** ⌈If the parameter DltHeaderUseTimestamp is set to TRUE, but the Dlt module cannot fetch a timestamp for any reason, the timestamp shall be set

**[SWS\_Dlt\_00654]** ⌈ If the parameter DltHeaderUseTimestamp is set to TRUE and

**[SWS\_Dlt\_00655]** ⌈ If the parameter DltHeaderUseTimestamp is set to TRUE and DltGeneralStbMTimeBaseRef is configured, the Dlt module shall call the API

DltGeneralGptChannelRef is configured, the Dlt module shall call the API

DltGeneralStbMTimeBaseRef) to fetch the current synchronized time and

Gpt\_GetTimeElapsed() with the configured channel reference (see

StbM\_GetCurrentTime() with the configured time base reference (see

DltGeneralGptChannelRef) to fetch the elapsed time. ⌋ ()

7. Send Dlt message to PduR according to TrafficShaping settings. (see [7.1.9.7\)](#page-27-0)

9. Remove the Dlt message from the LogChannel specific buffer (see [7.1.9.9\)](#page-29-1)

1. Generate timestamp (see [7.1.9.1\)](#page-23-0)

3. Select target LogChannel(s) (see 7.1.9.3) 4. Check Message length (see [7.1.9.4\)](#page-25-0)

2. Filter message (see [7.1.9.2\)](#page-24-0)

**7.1.9.1 Generating the timestamp**

TRUE, the Dlt module shall fetch a timestamp. ⌋ ()

⌋ ()

**Note**:

<span id="page-23-0"></span>⌋ ()

message.

to 0x00000000. ⌋ ()

calculate the elapsed time. ⌋ ()

24 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

25 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

log/trace message and the ContextId of mapping element equals wildcard (value 0x00000000). If such a mapping element exists, the matching mapping

mapping element exists, the matching mapping element is found.

<span id="page-24-0"></span>**7.1.9.2 Message filtering**

defined as "Verbose". ⌋ ()

defined as "Filter off". ⌋ ()

messages (Dlt\_SendTraceMessage).

parameter DltLogLevelThreshold). ⌋ ()

parameter DltTraceStatusAssignment). ⌋ ()

do so, the following steps shall be performed:

element is found.

1. Check whether a mapping element exists, where

message.

**Note:**

**Note:**

messages.

3. In case no match has been found in step 1 and 2, the matching mapping element is the current DefaultLogLevelThreshold respectively the

**[SWS\_Dlt\_00662]** ⌈In the Dlt\_SendLogMessage case, the found mapping element is a log level threshold. If the value of the log level threshold is higher than the log level of the Log Message, the message is not further processed and E\_OK is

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

current DefaultTraceStatus.

**7.1.9.3 Select target LogChannel**

message will be transmitted.

Dlt\_SendTraceMessage call.

LogChannels.

⌋ ()

returned. ⌋ ()

**Note:**

<span id="page-25-0"></span>⌋ ()

26 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**7.1.9.4 Check message length**

DLT\_E\_MSG\_TOO\_LARGE. ⌋ ()

LogMessage is assigned to. ⌋ ()

which the Dlt message is assigned to.

respective LogChannel. ⌋ ()

**Note:** 

**[SWS\_Dlt\_00666]** ⌈If the Dlt message length including the required Dlt headers exceeds the configured value given by DltLogChannelMaxMessageLength for all

If the message is short enough for at least one assigned LogChannel, continue to process this message for all LogChannels where the message is short enough.

In this step, the Dlt module decides for each identified target LogChannel, whether the Log Message or trace message might pass according to the LogChannel specific

**[SWS\_Dlt\_00667]** ⌈Log messages with a LogLevel lower than the configured value of LogChannel threshold for the identified LogChannel shall be discarded and E\_OK shall be returned. This shall only be done if this holds true for every LogChannel the

**[SWS\_Dlt\_00668]** ⌈Trace messages shall be filtered out, when the config parameter TraceStatusFlag is FALSE for the identified LogChannel. That means they do not

In this step the Dlt module copies the Dlt message to all buffers of the LogChannels,

**[SWS\_Dlt\_00670]** ⌈If there was not enough space to copy the complete message to any of the assigned LogChannel's buffer, DLT\_E\_NO\_BUFFER shall be returned

In addition, check each assigned buffer whether it was already full before, i.e., check

o Set the buffer overflow flag to indicate the occurrence of a buffer overflow

**[SWS\_Dlt\_00669]** ⌈The Dlt module shall copy the log/trace message which has passed the message filters to all assigned target LogChannel buffers where the Dlt message length is not larger than DltLogChannelMaxMessageLength of the

assigned LogChannels, discard this Dlt message and return

**7.1.9.5 Apply LogChannel LogLevelThreshold**

LogLevel threshold respectively TraceStatusFlag.

<span id="page-26-0"></span>proceed to the next processing step and E\_OK is returned. ⌋ ()

**7.1.9.6 Copying Dlt message to the LogChannel buffer**

and the Dlt log and trace message shall be discarded.

If the buffer overflow flag is currently not set for this buffer:

o The Dlt log and trace message shall be discarded

o The Dlt log and trace message shall be discarded

Dlt internal flags to store a buffer overflow event:

27 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

If the buffer overflow flag for this buffer was already set for this buffer:

Send Dlt Control Message(s) "BufferOverflowNotification" according to the

The cyclicly called Dlt\_TxFunction checks the status of the buffer overflow flag and the debounce time for sending buffer overflow notifications. This function also

**[SWS\_Dlt\_00671]** ⌈If a new massage has been copied successfully to the assigned LogChannel's buffer, the message counter shall be increased by 1. This message

When the Dlt message is going to be transmitted, this message counter value will be

**[SWS\_Dlt\_00672]** ⌈If a new massage has been copied successfully to at least one

**[SWS\_Dlt\_00780]** ⌈The sending of Dlt messages via the PduR API shall be

processed by an asynchronous cyclic BSW entity anyway.

**[SWS\_Dlt\_00674]** ⌈The Dlt Message Header shall be assembled before

decoupled from the Dlt\_SendLogMessage and Dlt\_SendTraceMessage API

1. Shortening runtime of calls from the SW-Cs/BSWs which trigger log/trace

3. In case retry feature is enabled a decoupled BSW entity, which cares for

**[SWS\_Dlt\_00673]** ⌈The Dlt module shall transmit Dlt messages collected in the LogChannel specific buffer from the context of the Dlt\_TxFunction function. ⌋ ()

2. In case traffic shaping functionality is enabled, the transmissions have to be

sets back the flag cyclically according to a buffer overflow notification.

configuration. Please refer to chapter 7.1.11.1.

counter value shall be stored for the Dlt message. ⌋ ()

written into the Message Counter Field (MCNT).

<span id="page-27-0"></span>LogChannel buffer, DLT\_OK shall be returned. ⌋ ()

**7.1.9.7 Sending messages from LogChannel Buffer**

The decoupling is done because of the following reasons:

send the Dlt message with the configured TxPduId. ⌋ ()

messages, to reduce blocking time.

retries, is needed anyway.

PduR\_DltTransmit is called. ⌋ ()

⌋ ()

**Note:**

**Note:**

call. ⌋ ()

**Note:**

**Note:**

next section.

28 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

For details regarding the assembling of the Dlt Message Header, please refer to the

**[SWS\_Dlt\_00675]** ⌈The Dlt module shall use the PduR\_DltTransmit function to

**[SWS\_Dlt\_00677]** ⌈The Dlt module shall monitor a transmit counter for each Dlt message in a LogChannel specific buffer. Each time it calls PduR\_DltTransmit for

a Dlt message in the buffer, it shall increment the transmit counter. ⌋ ()

**[SWS\_Dlt\_00678]** ⌈The UEH bit shall be set to '1' if the parameters

**[SWS\_Dlt\_00681]** ⌈The WEID bit shall be set to '1' if the parameter

**[SWS\_Dlt\_00682]** ⌈The WSID bit shall be set to '1' if the parameter

**[SWS\_Dlt\_00683]** ⌈The WTMS bit shall be set to '1' if the parameter

**[SWS\_Dlt\_00684]** ⌈The VERS bits shall always be set to "001". ⌋ ()

message when it is copied to the LogChannel's buffer. ⌋ ()

DltHeaderContainsTimeStamp is set to TRUE. ⌋ ()

remaining bytes shall be set to 0x00. ⌋ ()

**[SWS\_Dlt\_00679]** ⌈The MSBF bit shall be set to '1' if the current platform is

**[SWS\_Dlt\_00680]** ⌈The MSBF bit shall be set to '0' if the current platform is

DltHeaderUseEcuId is set to TRUE. Else, the WEID bit shall be set to '0'. ⌋ ()

DltHeaderUseSessionID is set to TRUE. Else, the WSID bit shall be set to '0'. ⌋ ()

DltHeaderUseTimestamp is set to TRUE. Else, the WSID bit shall be set to '0'. ⌋ ()

**[SWS\_Dlt\_00686]** ⌈ The optional ECU field shall only exist if DltHeaderUseEcuId

**[SWS\_Dlt\_00687]** ⌈The optional ECU field shall be set to the value configured in DltProtocolEcuIdValue. If the configured ECU IDis shorter than 4 byte, the

**[SWS\_Dlt\_00688]** ⌈The optional SEID field shall be set to the value configured via DltSwcSessionId and shall only exist if DltHeaderUseSessionID is set to

**[SWS\_Dlt\_00689]** ⌈The optional TMSP field shall contain the derived timestamp if

**[SWS\_Dlt\_00685]** ⌈The MCNT field shall be set to the stored value of this Dlt

DltUseExtHeaderInNonVerbMode is set to TRUE.

Otherwise, the UEH bit shall be set to '0'. ⌋ ()

**7.1.9.8 Create Dlt message header**

*Assembling the Dlt Header*

BIGENDIAN. ⌋ ()

LITTLEENDIAN. ⌋ ()

is set to TRUE. ⌋ ()

TRUE. ⌋ ()

29 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00690]** ⌈The LEN field shall be set to the overall length of the finally assembled Dlt Data Message, which shall be the sum of the length of the Header, the length of the optional Extended Header, and the length of the Payload. ⌋ ()

**[SWS\_Dlt\_00691]** ⌈If the parameters DltUseExtHeaderInNonVerbMode is set to

TRUE, the Dlt Extended Header has to be generated for Dlt Data Messages:

DltUseVerboseMode is set to TRUE. Else, the VERB bit shall be set to '0'. ⌋()

**[SWS\_Dlt\_00693]** ⌈The MSTP field shall be set to 0x0 if the Dlt message has to be

**[SWS\_Dlt\_00694]** ⌈The MSTP field shall be set to 0x1 if the Dlt message has to be

**[SWS\_Dlt\_00697]** ⌈A Dlt message, for which PduR\_DltTransmit has been called,

shall be removed from the LogChannel specific buffer in the following cases:

A positive TX confirmation for this TxPduId has been received, or

 A negative TX confirmation for this TxPduId has been received and the transmit counter of the Dlt message is greater than the configured

**[SWS\_Dlt\_00692]** ⌈The VERB bit shall be set to '1 'if the parameter

assembled due to the API call Dlt\_SendLogMessage.⌋()

assembled due to the API call Dlt\_SendTraceMessage.⌋()

**[SWS\_Dlt\_00695]** ⌈The MTIN field shall be set accordingly to the Dlt\_MessageTraceInfoType value, which has been passed by the API

**[SWS\_Dlt\_00696]** ⌈The MTIN field shall be set accordingly to the Dlt\_MessageTraceInfoType value, which has been passed by the API

**7.1.9.9 Removing messages from LogChannel buffer**

DltLogChannelMaxNumOfRetries.

**7.1.10 Receiving of Dlt commands**

PduR\_DltTransmit has returned with E\_NOT\_OK,

*Assembling the Dlt Extended Header*

Dlt\_SendLogMessage. ⌋()

<span id="page-29-1"></span>Dlt\_SendTraceMessage. ⌋()

⌋ ()

<span id="page-29-0"></span>⌋ ()

module.

FALSE. ⌋ ()

30 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

The Dlt module can receive Dlt commands via the Rx Data Path and/or via dedicated

**[SWS\_Dlt\_00698]** ⌈The Dlt module shall ignore all received Dlt control messages via the Rx Data Path in case the parameter DltGeneralRxDataPathSupport is set to

API calls (see chapter 8). These Dlt commands can be used to control the Dlt

In case the Rx Data Path is disabled, the Dlt client can be controlled via the optional

**[SWS\_Dlt\_00699]** ⌈If DltGeneralRxDataPathSupport is set to TRUE, the Dlt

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

**[SWS\_Dlt\_00706]** ⌈If the Dlt command "GetLogInfo" is requested, but the addressed

**Note:**

control APIs defined in chapter 8.

shall be returned. ⌋ ()

**7.1.10.1 SetLogLevel**

answered with "ERROR". ⌋ ()

shall be answered with "ERROR". ⌋ ()

**7.1.10.2 SetTraceStatus**

**7.1.10.3 GetLogInfo**

LogInfo shall be returned. ⌋ ( )

answered with "ERROR". ⌋ ()

**7.1.10.4 GetDefaultLogLevel**

module shall process received Dlt control messages. ⌋ ()

31 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**7.1.10.5 StoreConfiguration**

**7.1.10.6 RestoreToFactoryDefault**

DltDefaultLogLevel

DltDefaultLogLevel

 DltDefaultTraceStatus DltLogChannelThreshold DltDefaultLogChannelRef

DltThreshold

successfully. ⌋ ()

"ERROR"

 DltDefaultTraceStatus DltLogChannelThreshold DltDefaultLogChannelRef

DltThreshold

steps shall be performed:

⌋ ( )

⌋ ()

⌋ ()

**[SWS\_Dlt\_00709]** ⌈If the Dlt command "StoreConfiguration" is requested and the configuration parameter DltGeneralNvRAMSupport is set to TRUE, the following

LogChannelAssignment, LogChannelThreshold, and the LogLevelFilter. o If NvM\_WriteBlock returned with E\_OK, the Dlt command

command "StoreConfiguration" shall return with "ERROR".

**[SWS\_Dlt\_00711]** ⌈If the Dlt command "RestoreToFactoryDefault" is requested and if the parameter DltGeneralNvRAMSupport is set to FALSE, reset the following runtime parameters to the values stored in the Dlt module's static configuration:

**[SWS\_Dlt\_00712]** ⌈If the Dlt command "RestoreToFactoryDefault" is requested and if

the parameter DltGeneralNvRAMSupport is set to TRUE, delete the stored configuration of the NvM by calling NvM\_EraseNvBlock and reset the following runtime parameters to the values stored in the Dlt module's static configuration:

**[SWS\_Dlt\_00710]** ⌈If the Dlt command "StoreConfiguration" is requested and the configuration parameter DltGeneralNvRAMSupport is set to FALSE, the Dlt

o If NvM\_WriteBlock returned with something else than E\_OK, the Dlt

Call NvM\_WriteBlock to store the current configuration of the

"StoreConfiguration" shall return with "OK".

command "StoreConfiguration" shall return "NOT\_SUPPORTED". ⌋ ()

32 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00714]** ⌈If the Dlt command "RestoreToFactoryDefault" is requested and

the parameter DltGeneralNvRAMSupport is set to TRUE, response with

**[SWS\_Dlt\_00713]** ⌈If the Dlt command "RestoreToFactoryDefault" is requested and if the parameter DltGeneralNvRAMSupport is set to FALSE, "OK" shall be returned if the Dlt module reset the current configuration values to the default configuration

if the Dlt module could not reset the current configuration to the static default

**[SWS\_Dlt\_00775]** ⌈If the Dlt command "SetMessageFiltering" is requested, all the Dlt

filters shall be enabled/disabled as requested, and the Dlt command shall be

**[SWS\_Dlt\_00715]** ⌈If the Dlt command "SetDefaultLogLevel" is requested, the

parameter DltDefaultLogLevel shall be updated to the received new LogLevel. ⌋

**[SWS\_Dlt\_00716]** ⌈If the Dlt command "SetDefaultTraceStatus" is requested, the parameter DltDefaultTraceStatus shall be updated to the received new

**[SWS\_Dlt\_00717]** ⌈If the Dlt command "GetDefaultTraceStatus" is requested, the current value of the parameter DltDefaultTraceStatus shall be returned. ⌋ ()

**[SWS\_Dlt\_00718]** ⌈If the Dlt command "GetLogChannelNames" is requested, the number of configured LogChannels and requested number of LogChannel names

**[SWS\_Dlt\_00719]** ⌈If the Dlt Command "GetTraceStauts" is requested, the

given by the parameter DltLogChannelName shall be returned.⌋ ()

TraceStatus shall be returned for the received tuple of

if the stored configuration of the NvM could not be deleted. ⌋ ()

configuration or

**7.1.10.7 SetMessageFiltering**

**7.1.10.8 SetDefaultLogLevel**

**7.1.10.9 SetDefaultTraceStatus**

**7.1.10.10 GetDefaultTraceStatus**

**7.1.10.11 GetLogChannelNames**

ApplicationId/ContextId. ⌋ ()

**7.1.10.13 SetLogChannelAssignment**

**7.1.10.12 GetTraceStatus**

TraceStatus. ⌋ ()

answered with "OK". ⌋ ( )

()

33 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00720]** ⌈If the Dlt command "SetLogChannelAssignment" is requested

ApplicationId/ContextId to the LogChannel with the name provided by the

with parameter addRemoveOp set to DLT\_ASSIGN\_ADD, add the tuple of

parameter logChannelName. The Dlt command shall return "OK" even if the tuple

**[SWS\_Dlt\_00721]** ⌈If the Dlt command "SetLogChannelAssignment" is requested with parameter addRemoveOp set to DLT\_ASSIGN\_REMOVE, remove the tuple of ApplicationId/ContextId from the LogChannel with the name provided by the parameter logChannelName. The Dlt command shall return "OK" even if the tuple

If a tuple of ApplicationId/ContextId is not assigned explicitly to any specific

**[SWS\_Dlt\_00722]** ⌈If the Dlt command "SetLogChannelAssignment" is requested with an unknown tuple of ApplicationId/ContextId or an unknown LogChannel

**[SWS\_Dlt\_00723]** ⌈If the Dlt command "SetLogChannelThreshold" is requested, the

**[SWS\_Dlt\_00724]** ⌈If the Dlt command "SetLogChannelThreshold" is requested and the logChannelName and/or the newThreshold is unknown, the Dlt command

**[SWS\_Dlt\_00725]** ⌈If the Dlt command "GetLogChannelThreshold" is requested, the

**[SWS\_Dlt\_00726]** ⌈If the Dlt command "GetLogChannelThreshold" is requested and the logChannelName or the newThreshold is unknown, the Dlt command shall

Typically, the Dlt module receives Dlt commands generated by a Dlt logging tool, which are answered by the Dlt module. Only two Dlt commands are triggered for

BufferOverflowNotification (in case of a buffer overflow)

LogChannelThreshold of the addressed LogChannel shall be returned. ⌋ ()

LogChannelThreshold of the addressed LogChannel shall be set to the value

was already assigned to the requested LogChannel before. ⌋ ()

was not assigned to the requested LogChannel before. ⌋ ()

name, the Dlt command shall return "ERROR". ⌋ ()

received by the parameter newThreshold. ⌋ ()

**7.1.10.14 SetLogChannelThreshold**

**7.1.10.15 GetLogChannelThreshold**

**7.1.11 Sending of Dlt commands**

sending by the Dlt module itself:

shall return "ERROR". ⌋ ()

<span id="page-33-0"></span>return "ERROR". ⌋ ()

LogChannel (any more), the mandatory default LogChannel (see DltDefaultLogChannelRef) will be used for transmission.

**Note:**

34 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

GetLogInfo (only in case one or more SW-Cs register/unregister themselves)

**7.1.11.1 BufferOverflowNotification**

<span id="page-34-1"></span>**7.2 Error classification**

**7.2.1 Development errors**

API service called with wrong

**7.2.2 Runtime errors**

A deprecated parameter with a value different to 0 for a Dlt command has been received

Multiple Control Requests at the

Null pointer has been passed as an

parameter

argument

same time

⌋ ()

<span id="page-34-2"></span>⌋ ()

command "BufferOverflowNotification" cyclically (see

<span id="page-34-0"></span>last transmission of the "BufferOverflowNotification". ⌋ ()

The buffer overflow notification is used to inform the Dlt Logging tool about the loss of

Dlt messages. The amount of BufferOverflowNotifications on the bus can be limited/debounced by configuration. This notification contains a counter which indicates the amount of lost Dlt messages since the last BufferOverflowNotification.

**[SWS\_Dlt\_00776]** ⌈If the Dlt module detects a buffer overflow, it shall send a Dlt

**[SWS\_Dlt\_00777]** ⌈The parameter overflowCounter of the Dlt control message

**[SWS\_Dlt\_00727]** ⌈The following development error types shall be supported: *Type of error Related error code Value [hex]*

Initialization failed DLT\_E\_INIT\_FAILED 0x03 Registration failed DLT\_E\_REGISTRATION 0x04

**[SWS\_Dlt\_00728]** ⌈The folowing runtime error types shall be supported:

Message could not be sent DLT\_E\_SKIPPED\_TRANSMISSION 0x05

*Type of error Related error code Value [hex]*

DLT\_E\_PARAM 0x01

DLT\_E\_PARAM\_POINTER 0x02

DLT\_E\_DEPRECATED\_PARAMETER 0x06

DLT\_E\_MULTIPLE\_REQUESTS 0x07

"BufferOverflowNotification" shall be set to the number of lost Dlt messages since the

DltLogChannelBufferOverflowTimer) as long as the buffer is still full. ⌋ ()

35 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-35-0"></span>**7.2.3 Transient faults**

<span id="page-35-1"></span>There are no transient faults.

**7.2.4 Production errors**

There are no production errors.

<span id="page-35-2"></span>**7.2.5 Extended production errors**

There are no extended production errors.

36 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-36-0"></span>**8 API specification**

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

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType

Gpt.h Gpt\_ValueType

*Module Header File Imported Type*

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

<span id="page-36-1"></span>**8.1 Imported types**

**[SWS\_Dlt\_00729]**⌈

ComStack\_Types

Gpt

StbM

Std

<span id="page-36-2"></span>⌋()

<span id="page-36-3"></span>**8.2 Type definitions**

**8.2.1 Dlt\_ConfigType**

**[SWS\_Dlt\_00437]**⌈

37 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Comment* The content of the initialization data structure is implementation specific

TRACE 0x02 A message forwarded from a communication bus (like

CONTROL 0x03 A message for internal use/control sent between Dlt module and external client.

CAN, FlexRay)

*Description* This is the type of the data structure containing the initialization data for Dlt.

DLT\_TYPE\_LOG 0x00 A log message

TRACE 0x01 A trace message

*Name* Dlt\_ConfigType

implementation specific

*Type* --

*Kind* Structure

*Available via* Dlt.h

<span id="page-37-0"></span>⌋(SRS\_BSW\_00414)

**[SWS\_Dlt\_00224]**⌈

*Range*

*Available* 

*Available* 

*via* Dlt.h

<span id="page-37-1"></span>⌋()

*via* Dlt.h

**[SWS\_Dlt\_00228]**⌈

*Size* 4 Elements

**8.2.2 Dlt\_MessageType**

*Name* Dlt\_MessageType

DLT\_TYPE\_APP\_

DLT\_TYPE\_NW\_

*Description* This type describes the type of the message.

DLT\_TYPE\_

**8.2.3 Dlt\_MessageIDType**

*Name* Dlt\_MessageIDType

mode.

*Kind* Enumeration

*Elements*

38 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* Contains the unique MessageId for a message. This is only relevant in non-verbose

*Kind* Array *Element type* uint8

DLT\_NW\_TRACE\_IPC 0x01 Inter process communication

DLT\_NW\_TRACE\_CAN 0x02 CAN communication

DLT\_NW\_TRACE\_FLEXRAY 0x03 Flexray communication

DLT\_NW\_TRACE\_MOST 0x04 MOST communication

DLT\_NW\_TRACE\_ETHERNET 0x05 Ethernet communication

DLT\_NW\_TRACE\_SOMEIP 0x06 SOME/IP communication

*Description* This type describes transported type of a Dlt BUSMESSAGE.

<span id="page-38-2"></span>This is a list of functions provided for upper layer modules.

const Dlt\_ConfigType\* config

*(in)* config Pointer to a DLT configuration structure

void Dlt\_Init (

<span id="page-38-0"></span>⌋()

*Range*

⌋()

**[SWS\_Dlt\_00233]**⌈

*Available via* Dlt.h

**8.3.1 Dlt\_Init**

**[SWS\_Dlt\_00239]**⌈ *Service Name* Dlt\_Init

*Syntax*

*Service ID [hex]* 0x01

*Parameters* 

<span id="page-38-1"></span>**8.3 Function definitions**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Kind* Enumeration

**8.2.4 Dlt\_MessageNetworkTraceInfoType**

*Name* Dlt\_MessageNetworkTraceInfoType

39 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Dlt is using the NVRamManager and is to be initialized very late in the ECU startup phase. The Dlt\_Init() function should be called after the NVRamManager is

⌋(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

**[SWS\_Dlt\_00453]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE,

the Dlt module shall use the API NvM\_ReadBlock of the NVRAM module for restoring the values from persistent storage for the variables required by

SRS\_BSW\_00407, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-39-0"></span>[SWS\_Dlt\_00077] in the Dlt\_Init function. ⌋ (RS\_LT\_00039)

void Dlt\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

initialized.

**8.3.2 Dlt\_GetVersionInfo**

*Service Name* Dlt\_GetVersionInfo

)

**[SWS\_Dlt\_00271]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Dlt.h

⌋(SRS\_BSW\_00402)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

40 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-40-0"></span>**8.3.3 Dlt\_SendTraceMessage**

*Service Name* Dlt\_SendTraceMessage

)

traceData

ReturnType

**8.3.4 Dlt\_SendLogMessage**

*Service Name* Dlt\_SendLogMessage

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType Dlt\_SendTraceMessage ( Dlt\_SessionIDType sessionId,

const uint8\* traceData, uint16 traceDataLength

message.

unknown.

software components to trace parameters.

Length Length of the data buffer traceData

const Dlt\_MessageTraceInfoType\* traceInfo,

argument value within SW-C)

sessionId Number of the module (Module ID within BSW, Port defined

traceInfo Structure containing the relevant information for filtering the

traceData Buffer containing the parameters to be traced. The contents of this

pointer represents the payload of the Trace Message to be sent.

E\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels. DLT\_E\_NO\_BUFFER: Not enough buffer available, the Dlt message cannot be buffered for at least one LogChannel. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

**[SWS\_Dlt\_00243]**⌈

*Syntax*

*Service ID [hex]* 0x04

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Dlt.h

<span id="page-40-1"></span>⌋(RS\_LT\_00003)⌋

**[SWS\_Dlt\_00241]**⌈

*(in)*

41 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* The service represents the interface to be used by basic software modules or by

Std\_ReturnType Dlt\_SendLogMessage ( Dlt\_SessionIDType sessionId,

const uint8\* logData, uint16 logDataLength

message.

unknown.

software component to send Log Messages.

Std\_ReturnType Dlt\_RegisterContext ( Dlt\_SessionIDType sessionId, Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

Length Length of the data buffer logData.

const Dlt\_MessageLogInfoType\* logInfo,

modules it is the module number

sessionId For SW-C this is not visible (Port defined argument value), for BSW-

logInfo Structure containing the relevant information for filtering the

logData Buffer containing the parameters to be logged. The contents of this pointer represents the payload of the Log Message to be sent.

> DLT\_OK: The required operation succeeded. DLT\_E\_MSG\_TOO\_LARGE: The message is too large for all assigned LogChannels DLT\_E\_NO\_BUFFER: The LogMessage could not be buffered at any assigned LogChannel DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

*Syntax*

*Service ID [hex]* 0x03

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Dlt.h

**8.3.5 Dlt\_RegisterContext**

*Name* Dlt\_RegisterContext

<span id="page-41-0"></span>⌋(RS\_LT\_00003)

**[SWS\_Dlt\_00245]**⌈

*Service* 

*Syntax*

*(in)*

)

logData

ReturnType

*Sync/Async* Synchronous

*Reentrancy* Reentrant

42 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* The service represents the interface to be used by basic software modules or by

const uint8\* appDescription, uint8 lenAppDescription,

appId the ApplicationId

contextId the ContextId

)

*Sync/Async* Synchronous

lenContext Description

*Reentrancy* Reentrant

*Service ID [hex]* 0x05

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Dlt.h

<span id="page-42-0"></span>⌋(RS\_LT\_00033)

**[SWS\_Dlt\_00769]**⌈

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

appDescription zero.

**8.3.6 Dlt\_UnregisterContext**

*(in)*

const uint8\* contextDescription, uint8 lenContextDescription

sessionId number of the module (Module ID within BSW, Port defined

appDescription Points to description string for the provided ApplicationId. At maximum 255 characters are interpreted.

lenAppDescription The length of the description for the ApplicationId string (number of characters of description string).

contextDescription Points to description string for the provided context. At maximum 255 characters are interpreted.

The service has to be called when a software module wants to use services offered by DLT software component for a specific context. If a ContextId is being registered for an already registered ApplicationId then appDescription can be NULL and len\_

description string).

unknown.

The length of the description string (number of characters of

E\_OK: The required operation succeeded. DLT\_E\_CONTEXT\_ALREADY\_REG: The software module context has already registered. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

argument value within SW-C)

43 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Service Name* Dlt\_UnregisterContext

)

*Service ID [hex]* 0x16

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Dlt.h

<span id="page-43-0"></span>⌋(RS\_LT\_00033)

**[SWS\_Dlt\_00432]**⌈

*Syntax*

*Service ID [hex]* 0x07

*Return value* Std\_Return-

Type

**8.3.7 Dlt\_DetForwardErrorTrace**

*Service Name* Dlt\_DetForwardErrorTrace

)

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType Dlt\_UnregisterContext (

sessionId number of the module (Module ID within BSW, Port defined

E\_OK: The required operation succeeded. DLT\_E\_CONTEXT\_NOT\_YET\_REG: The software module context has not registered before. DLT\_E\_UNKNOWN\_SESSION\_ID: The provided session id is

argument value within SW-C)

Dlt\_SessionIDType sessionId, Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId

appId the ApplicationId

unknown.

void Dlt\_DetForwardErrorTrace (

uint16 moduleId, uint8 instanceId, uint8 apiId, uint8 errorId

*Description* The service has to be called when a software module is going to be stopped.

contextId the ContextId

*Syntax*

44 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

The identifier of the index based instance of a module, starting from 0. If the module is a single instance module it shall pass 0 as the instanceId.

apiId ID of API service in which error is detected (defined in SWS of calling

errorId ID of detected development error (defined in SWS of calling module).

*Reentrancy* Non Reentrant

module

instance Id

Id Module ID of calling module.

module)

*Description* Service to forward error reports from Det to Dlt.

Std\_ReturnType Dlt\_SetLogLevel ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

appId ID of the SW-C

contextId ID of the context

newLogLevel new log level to set

Dlt\_MessageLogLevelType newLogLevel

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt\_Det.h

**8.3.8 Dlt\_SetLogLevel**

*Service Name* Dlt\_SetLogLevel

)

<span id="page-44-0"></span>⌋(RS\_LT\_00006)

**[SWS\_Dlt\_00252]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Syntax*

*(in)*

45 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: LogLevel could not be changed

*Description* This service is used to change the LogLevel for the given tuple of ApplicationID/

Std\_ReturnType Dlt\_SetTraceStatus ( Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

boolean newTraceStatus

appId ID of the SW-C

contextId ID of the context

newTraceStatus New trace status

ApplicationID and ContextID.

ContextID.

*Available via* Dlt.h

**[SWS\_Dlt\_00254]**⌈

*Service ID [hex]* 0x09

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

<span id="page-45-1"></span>⌋(RS\_LT\_00004, RS\_LT\_00038)

**8.3.10 Dlt\_GetLogInfo**

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋(RS\_LT\_00004, RS\_LT\_00038)

<span id="page-45-0"></span>**8.3.9 Dlt\_SetTraceStatus**

*Service Name* Dlt\_SetTraceStatus

)

46 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* The service Dlt\_SetTraceStatus sets the trace status for a specific tuple of

E\_NOT\_OK: Trace status could not be changed

**[SWS\_Dlt\_00732]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

<span id="page-46-0"></span>⌋()

*Syntax*

*(inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00733]**⌈

*Service ID [hex]* 0x18

*Return value* Std\_Return-

Type

**8.3.11 Dlt\_GetDefaultLogLevel**

*Service Name* Dlt\_GetDefaultLogLevel

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* Dlt\_GetLogInfo

)

Std\_ReturnType Dlt\_GetLogInfo (

Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

options Used to filter the response in respect to the ApplicationId, Context

E\_OK: No error occurred

Id and Trace Status information

appId Representation of the ApplicationId

logInfo Details about the returned Application IDs

*Description* Called to request information about registered ApplicationIds, their ContextIds and

E\_NOT\_OK: LogInfo could not be returned

contextId Representation of the ContextId

Dlt\_LogInfoType\* logInfo

uint8 options,

uint8\* status,

status --

the corresponding log level.

47 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Std\_ReturnType Dlt\_GetDefaultLogLevel ( Dlt\_MessageLogLevelType\* defaultLogLevel

E\_NOT\_OK: The default LogLevel could not be returned

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(in)* None

*(inout)* None

*Available via* Dlt.h

DltDefaultLogLevel. ⌋ ()

<span id="page-47-0"></span>DltDefaultLogLevel. ⌋ ()

**[SWS\_Dlt\_00736]**⌈

*Service ID [hex]* 0x1a

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Syntax*

**8.3.12 Dlt\_StoreConfiguration**

*Service Name* Dlt\_StoreConfiguration

)

void

*(out)* defaultLogLevel Returns the stored LogLevel setting

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Returns the Default Log Level currently used by the Dlt module. The returned Log Level might differ from the one which is stored non volatile.

**[SWS\_Dlt\_00734]** ⌈A call to Dlt\_GetDefaultLogLevel shall return with E\_NOT\_OK if the Dlt module cannot return the current value of the parameter

**[SWS\_Dlt\_00735]** ⌈A call to Dlt\_GetDefaultLogLevel shall return with E\_NOT\_OK if the Dlt module cannot return the current value of the parameter

48 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

E\_OK: No error occurred E\_NOT\_OK: The configuration could not be stored DLT\_E\_NOT\_SUPPORTED: Service is not supported

Std\_ReturnType Dlt\_StoreConfiguration (

*Description* Copies the current Dlt configuration to NvRAM by calling NvM\_WriteBlock().

**[SWS\_Dlt\_00737]** ⌈If the parameter DltGeneralNvRAMSupport is set to FALSE, a call to Dlt\_StoreConfiguration shall return with DLT\_NOT\_SUPPORTED. ⌋ ()

**[SWS\_Dlt\_00729]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE, a call to Dlt\_StoreConfiguration shall return with DLT\_E\_ERROR in case the

**[SWS\_Dlt\_00738]** ⌈If the parameter DltGeneralNvRAMSupport is set to TRUE, a call to Dlt\_StoreConfiguration shall return with DLT\_OK in case the call to

Std\_ReturnType Dlt\_ResetToFactoryDefault (

call to NvM\_WriteBlock returned with E\_NOT\_OK. ⌋ ()

<span id="page-48-0"></span>NvM\_WriteBlock returned with E\_OK. ⌋ ()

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

*(in)* None

*(inout)* None

*(out)* None

*Available via* Dlt.h

*Available via* Dlt.h

⌋()

49 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: Configuration has been reset successfully

stored Dlt values in the NvM are deleted.

E\_NOT\_OK: Configuration has not been reset

The service Dlt\_ResetToFactoryDefault sets the LogLevel and TraceStatus back to the persistently stored default values. If the feature NvMRAM support is enabled, all

⌋()

<span id="page-49-0"></span>**8.3.14 Dlt\_SetMessageFiltering**

*Service Name* Dlt\_SetMessageFiltering

)

boolean status

**[SWS\_Dlt\_00770]**⌈

*Service ID [hex]* 0x1b

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00740]**⌈

*Service ID [hex]* 0x11

*Syntax*

*Return value* Std\_Return-

Type

<span id="page-49-1"></span>**8.3.15 Dlt\_SetDefaultLogLevel**

*Service Name* Dlt\_SetDefaultLogLevel

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

50 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Std\_ReturnType Dlt\_SetDefaultLogLevel ( Dlt\_MessageLogLevelType newLogLevel

Std\_ReturnType Dlt\_SetMessageFiltering (

*Parameters (in)* status TRUE: enable message filtering FALSE: disable message

E\_OK: No error occurred

E\_NOT\_OK: Setting of message filtering failed

filtering

*Description* Switches on/off the message filtering functionality of the Dlt module.

E\_NOT\_OK: Default LogLevel could not be set

*Sync/Async* Synchronous

*Parameters (in)* newLogLevel sets the new filter value

ContextIds.

**8.3.16 Dlt\_SetDefaultTraceStatus**

*Service Name* Dlt\_SetDefaultTraceStatus

)

*Return value* Std\_ReturnType E\_OK: No error occurred

*Description* Called to modify the pass through range for Log Messages for all not explicit set

**[SWS\_Dlt\_00741]** ⌈If a call to Dlt\_SetDefaultLogLevel successfully set the addressed LogChannel to the requested LogLevel, it shall return with E\_OK. ⌋ ()

**[SWS\_Dlt\_00742]** ⌈If a call to Dlt\_SetDefaultLogLevel could not set the

addressed LogChannel to the requested LogLevel, it shall return with E\_NOT\_OK. ⌋

Std\_ReturnType Dlt\_SetDefaultTraceStatus (

Dlt\_LogChannelNameType logChannelName

newTraceStatus enabling/disabling of Trace messages

logChannelName Name of the addressed LogChannel

boolean newTraceStatus,

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00743]**⌈

*Service ID [hex]* 0x12

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Syntax*

*Parameters* 

⌋()

<span id="page-50-0"></span>()

51 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: Default Trace Status could not be set

*Description* Called to enable or disable trace messages for all not explicitly set ContextIds.

**[SWS\_Dlt\_00744]** ⌈If a call to Dlt\_SetDefaultTraceStatus successfully set the addressed LogChannel to the requested new TraceStatus, it shall return with E\_OK.

**[SWS\_Dlt\_00745]** ⌈If a call to Dlt\_SetDefaultTraceStatus could not set the addressed LogChannel to the requested TraceStatus, it shall return with E\_NOT\_OK.

> Std\_ReturnType Dlt\_GetDefaultTraceStatus ( Dlt\_LogChannelNameType logChannelName,

boolean\* traceStatus

*Parameters (in)* logChannelName Name of the addressed LogChannel

*Parameters (out)* traceStatus current trace status (enabled/disabled)

*Description* Returns the current Trace Status of the addressed LogChannel.

Trace Status of the requested LogChannel, it shall return with E\_OK. ⌋ ()

*Available via* Dlt.h

**[SWS\_Dlt\_00746]**⌈

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* Dlt.h

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.3.17 Dlt\_GetDefaultTraceStatus**

*Service Name* Dlt\_GetDefaultTraceStatus

)

⌋()

⌋ ()

<span id="page-51-0"></span>⌋ ()

*Syntax*

52 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**[SWS\_Dlt\_00747]** ⌈If a call to Dlt\_GetDefaultTraceStatus returned the current

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: Default Trace Status could not be returned

Contains the number of requested LogChannels names. On

Return it holds the number of configured LogChannels

E\_NOT\_OK: LogChannelNames could not be returned

The caller provides the number of logChannelNames to be returned. The function returns the requested amount of LogChannelNames and updates numberOfLog Channels as the outgoing information on how many LogChannels are actually

**[SWS\_Dlt\_00748]** ⌈If a call to Dlt\_GetDefaultTraceStatus could not return the

addressed TraceStatus of the addressed LogChannel, it shall return with

Std\_ReturnType Dlt\_GetLogChannelNames (

*(out)* logChannelNames Returns a list of configured LogChannel names

*Return value* Std\_ReturnType E\_OK: No error occurred

Dlt\_LogChannelNameType\* logChannelNames

uint8\* numberOfLogChannels,

<span id="page-52-0"></span>E\_NOT\_OK. ⌋ ()

**[SWS\_Dlt\_00749]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x17

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Available via* Dlt.h

**[SWS\_Dlt\_00750]**⌈

*(in)* None

**8.3.18 Dlt\_GetLogChannelNames**

*Name* Dlt\_GetLogChannelNames

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

numberOfLog Channels

configured.

<span id="page-52-1"></span>**8.3.19 Dlt\_GetTraceStatus**

*Service Name* Dlt\_GetTraceStatus

*Syntax* Std\_ReturnType Dlt\_GetTraceStatus (

53 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

boolean\* traceStatus

appId ApplicationId

*Parameters (out)* traceStatus current Trace Status of the tuple ApplicationId/ContextId

*Description* Returns the current Trace Status for a given tuple ApplicationId/ContextId.

Std\_ReturnType Dlt\_SetLogChannelAssignment (

Dlt\_LogChannelNameType logChannelName, Dlt\_AssignmentOperation addRemoveOp

appId ID of the addressed application / SW-C

Name Name of the addressed LogChannel

contextId ID of the addressed context

Dlt\_ApplicationIDType appId, Dlt\_ContextIDType contextId,

*Return value* Std\_ReturnType E\_OK: No error occurred

E\_NOT\_OK: TraceStatus could not be returned

contextId ContextId

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00751]**⌈

*Syntax*

*Service ID [hex]* 0x20

*Parameters (in)*

<span id="page-53-0"></span>**8.3.20 Dlt\_SetLogChannelAssignment**

*Service Name* Dlt\_SetLogChannelAssignment

logChannel

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋()

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

54 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Operation to add/remove the addressed tuple ApplicationId/

E\_OK: No error occurred

ContextId to/from the addressed LogChannel

E\_NOT\_OK: LogChannel assignment failed

*Description* Adds/removes the addressed tuple ApplicationId/ContextId to/from the addressed

Std\_ReturnType Dlt\_SetLogChannelThreshold ( Dlt\_LogChannelNameType logChannelName, Dlt\_MessageLogLevelType newThreshold,

Name Name of the addressed LogChannel

newTraceStatus TRUE: enable TraceMessages FALSE: disable Trace

E\_NOT\_OK: Setting of LogChannelThreshold failed

newThreshold Threshold for LogMessages

Messages

boolean newTraceStatus

*Reentrancy* Reentrant for different LogChannelNames

*Description* Sets the filter threshold for the given LogChannel.

logChannel

addRemove

Op

Type

LogChannel.

**8.3.21 Dlt\_SetLogChannelThreshold**

*Service Name* Dlt\_SetLogChannelThreshold

)

*Parameters* 

*Parameters* 

<span id="page-54-0"></span>⌋()

*(inout)* None

*(out)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00752]**⌈

*Service ID [hex]* 0x21

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Dlt.h

*Sync/Async* Synchronous

*Syntax*

*Return value* Std\_Return-

55 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: No error occurred

⌋()

**[SWS\_Dlt\_00753]**⌈

*Service ID [hex]* 0x22

*(inout)* None

*Available via* Dlt.h

**[SWS\_Dlt\_00259]**⌈

<span id="page-55-1"></span>**8.3.23 Dlt\_InjectCall\_<SESSION>**

*Service Name* Dlt\_InjectCall\_<SESSION>

*Syntax* void Dlt\_InjectCall\_<SESSION> (

Dlt\_ApplicationIDType appId,

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

<span id="page-55-0"></span>**8.3.22 Dlt\_GetLogChannelThreshold**

*Service Name* Dlt\_GetLogChannelThreshold

)

boolean\* traceStatus

*Reentrancy* Reentrant for different LogChannelNames

logChannel

*Parameters (in)* logChannelName Addressed LogChannel name

*Description* Returns the filter threshold for the given LogChannel.

Threshold Current LogChannelThreshold

Std\_ReturnType Dlt\_GetLogChannelThreshold ( Dlt\_LogChannelNameType logChannelName,

Dlt\_MessageLogLevelType\* logChannelThreshold,

traceStatus Current TraceStatus. TRUE: TraceMessages enabled.

E\_NOT\_OK: LogChannelThreshold could not be returned

FALSE: TraceMessages disabled.

*Return value* Std\_ReturnType E\_OK: No error occurred

56 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Dlt\_ContextIDType contextId,

uint32 serviceId, uint32 dataLength, const uint8\* data

appId the Application ID

serviceId the service ID for the injection (user defined)

The contents of the data is user defined

data pointer to data puffer with data belonging to the injection (service ID).

Callback is called by Dlt to inject a function call in the SW-C. The behaviour trigged by this function should depend on the service\_id also the interpretation of the user

dataLength length of the data puffer provided

data. Both are specific to the application.

<span id="page-56-1"></span>callback functions shall be provided in the file Dlt\_Cbk.h.

PduIdType RxPduId,

contextId the Context ID

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x14

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

<span id="page-56-0"></span>**8.4 Call-back notifications**

**8.4.1 Dlt\_RxIndication**

*Service Name* Dlt\_RxIndication

*Syntax* void Dlt\_RxIndication (

**[SWS\_Dlt\_00272]**⌈

*(in)*

57 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

This is a list of functions provided for other modules. The function prototypes of the

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from a lower layer communication interface module.

Id ID of the received PDU.

PDU.

)

RxPdu

Pdu InfoPtr

<span id="page-57-0"></span>**8.4.2 Dlt\_TriggerTransmit**

*Name* Dlt\_TriggerTransmit

)

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Service ID [hex]* 0x42

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**[SWS\_Dlt\_00754]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x41

*Parameters* 

*(in)*

⌋()

58 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Parameters* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall

Std\_ReturnType Dlt\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*(inout)* be copied, and the available buffer size in SduLengh. On return, the

**[SWS\_Dlt\_00755]** ⌈If development error detection is enabled for this module, the module shall check all parameters for being valid. If the check fails, the function shall

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* Dlt.h

**[SWS\_Dlt\_00273]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

*(out)* None

Std\_- Return-Type

<span id="page-58-0"></span>raise a development error and return. ⌋ ()

**8.4.3 Dlt\_TxConfirmation**

*Service Name* Dlt\_TxConfirmation

)

NOT\_OK without changing PduInfoPtr.

void Dlt\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

PDU failed.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

TxPduId ID of the PDU that has been transmitted.

service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of copied bytes. E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be

used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

59 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Description* The lower layer communication interface module confirms the transmission of a

PDU, or the failure to transmit a PDU.

void Dlt\_TpTxConfirmation (

id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

Std\_ReturnType result

PduIdType id,

*Return value* None

*Available via* Dlt.h

**[SWS\_Dlt\_00756]**⌈

**8.4.4 Dlt\_TpTxConfirmation**

*Service Name* Dlt\_TpTxConfirmation

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**[SWS\_Dlt\_00516]**⌈

*Service* 

**8.4.5 Dlt\_CopyTxData**

*Name* Dlt\_CopyTxData

*Syntax* BufReq\_ReturnType Dlt\_CopyTxData (

<span id="page-59-0"></span>⌋()

*Syntax*

*Service ID [hex]* 0x48

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

<span id="page-59-1"></span>⌋()

60 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely as requested. BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

PduIdType id,

)

*Sync/Async* Synchronous

info

retry

available DataPtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

*Service ID [hex]* 0x43

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* Dlt.h

*(inout)* None

*(in)*

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

bytes from the current data copy position.

size of the following CFs.

data after transmission problems.

element.

61 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated by bufferSizePtr. BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

*via*

<span id="page-61-0"></span>⌋(RS\_LT\_00034)

**[SWS\_Dlt\_91006]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x46

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(out)*

*(inout)* None

*(in)*

**8.4.6 Dlt\_StartOfReception**

*Name* Dlt\_StartOfReception

)

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

PduIdType id,

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

BufReq\_ReturnType Dlt\_StartOfReception (

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

62 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

maximum buffer size when invoked with TpSduLength equal to 0.

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

*Available via* Dlt.h

**[SWS\_Dlt\_91007]**⌈

*Service ID [hex]* 0x45

*Parameters (in)*

*Parameters* 

*Parameters* 

<span id="page-62-1"></span>⌋()

**8.4.7 Dlt\_TpRxIndication**

*Service Name* Dlt\_TpRxIndication

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Dlt.h

**8.4.8 Dlt\_CopyRxData**

*Name* Dlt\_CopyRxData

)

**[SWS\_Dlt\_91008]**⌈

*Service* 

*Syntax*

void Dlt\_TpRxIndication (

Std\_ReturnType result

id Identification of the received I-PDU.

*Description* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

BufReq\_ReturnType Dlt\_CopyRxData (

const PduInfoType\* info, PduLengthType\* bufferSizePtr

PduIdType id,

result Result of the reception.

PduIdType id,

<span id="page-62-0"></span>⌋()

*Syntax*

63 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_OK: Data copied successfully BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

*Service ID [hex]* 0x44

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Dlt.h

*(out)*

⌋()

*(inout)* None

*(in)*

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

occurred.

id Identification of the received I-PDU.

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

*Reentrancy* Reentrant

64 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

65 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

Dlt\_TxFunction is called, it shall retry to send this message one time. This shall be done for every message separately and taking care to not exceed the amount of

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

<span id="page-64-1"></span><span id="page-64-0"></span>**8.5 Scheduled functions**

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

**[SWS\_Dlt\_91005]**⌈

*Syntax*

⌋()

66 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-65-0"></span>**8.6 Expected interfaces**

**8.6.1 Mandatory interfaces**

The module relies on the following interfaces:

*API Function Header File Description*

functionality of the module.

**[SWS\_Dlt\_00762]**⌈

⌋()

<span id="page-65-1"></span>In this section all external interfaces required from other modules are listed.

This section defines all external interfaces which are required to fulfill the core

PduR\_DltTransmit PduR\_Dlt.h Requests transmission of a PDU.

<span id="page-66-0"></span>**8.6.2 Optional interfaces**

The module relies on the following optional interfaces:

*File Description*

Gpt\_StartTimer Gpt.h Starts a timer channel.

StbM.h

Block NvM.h Service to erase a NV block.

Det\_ReportError Det.h Service to report development errors.

mode).

block.

block.

functionality of the module.

*API Function Header* 

**[SWS\_Dlt\_00763]**⌈

Gpt\_Enable-

NvM\_EraseNv-

StbM\_Get-

StbM\_Get-CurrentTime-Extended

⌋()

CurrentTime StbM.h

This section defines all external interfaces which are required to fulfill an optional

Notification Gpt.h Enables the interrupt notification for a channel (relevant in normal

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its corresponding RAM

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its corresponding NV

stamp is outdated on return of the function call).

stamp is outdated on return of the function call).

Base) in standard format.

Base) in extended format.

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

67 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-67-0"></span>**8.7 Client-Server-Interfaces**

<span id="page-67-1"></span>**8.7.1 DltControlService**

*Name* DltControlService

*Operation* GetDefaultLogLevel

**[SWS\_Dlt\_00772]**⌈

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

*Parameters*

*IsService* true

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Operation* GetDefaultTraceStatus

68 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* Dlt\_LogChannelNameType

0 E\_OK Operation successful

*Type* Dlt\_MessageLogLevelType

9 DLT\_E\_ERROR --

defaultLoglevel

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

logChannelName

*Direction* IN

7 DLT\_E\_NOT\_SUPPORTED Service is not supported

*Comment* --

*Variation* --

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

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

logChannelNames

*Type* uint8

*Direction* INOUT

*Type* Dlt\_LogChannelNameType\*

DLT\_E\_ERROR

traceStatus

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Operation* GetLogChannelThreshold

*Parameters*

*Parameters*

*Operation* GetLogChannelNames

69 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* Dlt\_LogChannelNameType

*Variation* --

logChannelThreshold

*Direction* IN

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

*Type* Dlt\_MessageLogLevelType

70 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

status

logInfo

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Operation* GetTraceStatus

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

71 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

DLT\_E\_ERROR

newDefaultLogLevel

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_ERROR

*Operation* SetDefaultTraceStatus

DLT\_E\_ERROR

*Type* Dlt\_MessageLogLevelType

newTraceStatus

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

*Operation* ResetToFactoryDefault

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Operation* SetDefaultLogLevel

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Parameters*

72 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

logChannel

DLT\_E\_ERROR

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

*Operation* SetLogChannelAssignment

appId

contextId

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*Operation* SetLogChannelThreshold

*Parameters* logChannelName

*Parameters*

73 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

*Type* boolean

newTraceStatus

74 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* Dlt\_MessageLogLevelType

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

status

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

DLT\_E\_ERROR

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

newTraceStatus

DLT\_E\_ERROR

*Operation* SetMessageFiltering

*Possible Errors* E\_OK

*Parameters*

*Parameters*

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Operation* SetTraceStatus

appId

contextId

*Comment* --

*Variation* --

75 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* boolean

*Comment* --

*Variation* --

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

76 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

<span id="page-76-0"></span>**8.7.2 InjectionCallback**

*Comment* --

*Variation* --

*IsService* true

*Operation* InjectCall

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

77 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

78 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Type* Dlt\_ApplicationIDType

*Type* Dlt\_ContextIDType

*Type* Dlt\_MessageLogLevelType

<span id="page-78-0"></span>**8.7.3 LogTraceSessionControl**

*Comment* --

*Variation* --

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*IsService* true

*Name* LogTraceSessionControl

*Operation* LogLevelChangedNotification

appId

contextId

logLevel

*Operation* TraceStatusChangedNotification

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

**[SWS\_Dlt\_00496]**⌈

*Possible Errors*

*Parameters*

79 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Comment* --

*Variation* --

*Possible Errors* E\_OK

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

*Parameters*

⌋()

80 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

The software module context has already

The software module context has not

<span id="page-80-0"></span>**8.7.4 DltSwcMessageService**

3

4

6

*Comment* --

*Variation* --

REG

*Operation* RegisterContext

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

81 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

*Type* Dlt\_MessageLogInfoType

E\_OK

logInfo

logData

*Operation* SendLogMessage

*Comment* --

*Variation* --

*Possible Errors*

*Parameters*

lenContextDescription

contextDescription

lenAppDescription

82 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Direction* IN

*Comment* --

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

*Comment* --

*Variation* --

traceDataLength

DLT\_E\_MSG\_TOO\_LARGE DLT\_E\_UNKNOWN\_SESSION\_ID

*Type* Dlt\_MessageTraceInfoType

logDataLength

E\_OK

traceInfo

traceData

*Operation* SendTraceMessage

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Possible Errors*

*Parameters*

83 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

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

DLT\_E\_NO\_BUFFER

appId

contextId

E\_OK

*Operation* UnregisterContext

*Comment* --

*Variation* --

*Parameters*

*Possible Errors*

⌋()

84 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-84-0"></span>**8.8 Implementation Data Types**

<span id="page-84-1"></span>**8.8.1 Dlt\_ApplicationIDType**

*Name* Dlt\_ApplicationIDType

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* This type describes the ContextId. 0x00000000 means the so-called wildcard.

*Description* This type describes the ApplicationId. 0x00000000 means the so-called wildcard.

**[SWS\_Dlt\_00226]**⌈

*Variation* --

**[SWS\_Dlt\_00227]**⌈

*Variation* --

**[SWS\_Dlt\_00225]**⌈

<span id="page-84-2"></span>⌋()

<span id="page-84-3"></span>⌋()

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

**8.8.2 Dlt\_ContextIDType**

*Name* Dlt\_ContextIDType

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

**8.8.3 Dlt\_SessionIDType**

*Kind* Type

*Derived from* uint32

*Variation* --

*Name* Dlt\_SessionIDType

*Description* This type identifies the session.

85 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Available via* Rte\_Dlt\_Type.h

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

appIdCount

appIdInfo

*Size*

*Type* uint16

*Comment* Number of AppIds

*Comment* Details of Application

*Type* Array of Dlt\_ApplicationIdInfoType

**[SWS\_Dlt\_91002]**⌈

*Elements*

<span id="page-85-1"></span>⌋()

<span id="page-85-0"></span>⌋()

86 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* Dlt\_MessageLogLevelType

*Comment* the log message filter level

*Type* Dlt\_ContextIDType

*Comment* the ContextId

traceStatus

contextDesc

*Size*

*Description* Context Information

*Available via* Rte\_Dlt\_Type.h

**8.8.6 Dlt\_ApplicationIdInfoType**

*Name* Dlt\_ApplicationIdInfoType

appId

contextIdCount

contextInfoList

appDescLen

*Size*

*Variation* --

**[SWS\_Dlt\_91004]**⌈

*Elements*

*Kind* Structure

<span id="page-86-0"></span>⌋()

*Type* uint8

*Type* uint16

lenContextDescription

*Comment* 0: off 1: on

*Type* Array of uint8

*Comment* Context Description

*Type* Dlt\_ApplicationIDType

*Comment* Length of contextInfoList

*Type* Array of Dlt\_ContextIdInfoType

*Comment* Application ID

*Type* uint16

*Comment* Length of Context Description

87 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Comment* List of Context information

*Type* uint16

*Type* Array of uint8

*Comment* Application Description

appDesc

*Size*

*Description* Information about Applications

*Variation* --

**[SWS\_Dlt\_00229]**⌈

*Kind* Type

*from* uint8

*Description* Bitfield

**[SWS\_Dlt\_00236]**⌈

*Elements*

*Available via* Rte\_Dlt\_Type.h

*Variation* --

*Derived* 

*Range*

<span id="page-87-1"></span>⌋()

<span id="page-87-0"></span>⌋()

*Available via* Rte\_Dlt\_Type.h

**8.8.7 Dlt\_MessageOptionsType**

*Name* Dlt\_MessageOptionsType

verbose\_

message\_ type --

**8.8.8 Dlt\_MessageLogInfoType**

*Kind* Structure

*Name* Dlt\_MessageLogInfoType

argCount

*Comment* Length of Application Description

88 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Type* Dlt\_MessageArgumentCount

mode -- Bit 0: If set Verbose mode is used (yet not relevant)

(log,trace,...)

Bit 1-3 Dlt\_MessageTypeType: determines type of msg

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* Dlt\_MessageLogLevelType

*Type* Dlt\_MessageOptionsType

*Type* Dlt\_ContextIDType

*Type* Dlt\_ApplicationIDType

logLevel

options

contextId

appId

*Description* --

*Variation* --

**[SWS\_Dlt\_00230]**⌈

*Kind* Enumeration

⌋()

*Range*

*Available via* Rte\_Dlt\_Type.h

<span id="page-88-0"></span>**8.8.9 Dlt\_MessageLogLevelType**

*Name* Dlt\_MessageLogLevelType

DLT\_LOG\_

DLT\_LOG\_

DLT\_LOG\_

DLT\_LOG\_

DLT\_LOG\_

OFF 0x00 Turn off logging

FATAL 0x01 Fatal system error

89 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

functionality

ensured

ERROR 0x02 Errors occurring in a SW-C with impact to correct

WARN 0x03 Log messages where a incorrect behavior can not be

INFO 0x04 Log messages providing information for better understanding of the internal behavior of a software

Log messages with the highest communicative level, here all possible states, information and everything else can be

DEBUG 0x05 Log messages, which are usable only for debugging of a

DLT\_TRACE\_VARIABLE 0x01 For tracing the value of a variable

DLT\_TRACE\_FUNCTION\_IN 0x02 For tracing the calling of a function

DLT\_TRACE\_FUNCTION\_OUT 0x03 For tracing the returning of a function

DLT\_TRACE\_STATE 0x04 For tracing a state of a state machine

DLT\_TRACE\_VFB 0x05 For tracing RTE Events

software

logged

*Description* This type describes the log level for each log message.

*Description* This type describes labels for trace messages.

**8.8.11 Dlt\_MessageArgumentCount**

*Name* Dlt\_MessageArgumentCount

DLT\_LOG\_

DLT\_LOG\_

**8.8.10 Dlt\_MessageTraceType**

*Name* Dlt\_MessageTraceType

*Variation* --

**[SWS\_Dlt\_00231]**⌈

*Kind* Enumeration

*via* Rte\_Dlt\_Type.h

*Available* 

<span id="page-89-0"></span>⌋()

*Range*

<span id="page-89-1"></span>⌋()

*Variation* --

**[SWS\_Dlt\_00235]**⌈

*Kind* Type

*Derived from* uint16

*Available via* Rte\_Dlt\_Type.h

*Variation* --

*Available via* Rte\_Dlt\_Type.h

VERBOSE 0x06

90 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* This type describes the count of arguments provided to a message.

⌋()

91 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-91-0"></span>**8.8.12 Dlt\_MessageTraceInfoType**

*Kind* Structure

*Name* Dlt\_MessageTraceInfoType

traceInfo

options

context

appId

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* Dlt\_MessageTraceType

*Type* Dlt\_MessageOptionsType

*Type* Dlt\_ContextIDType

*Type* Dlt\_ApplicationIDType

⌈**[SWS\_Dlt\_00237]**⌈

*Elements*

<span id="page-91-1"></span>⌋()

*Description* --

*Variation* --

**[SWS\_Dlt\_00232]**⌈

*Available via* Rte\_Dlt\_Type.h

**8.8.13 Dlt\_MessageLogChannelNameType**

*Name* Dlt\_LogChannelNameType

*Description* This type describes the LogChannel name.

*Size* 4 Elements

*Available via* Rte\_Dlt\_Type.h

*Variation* --

92 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Kind* Array *Element type* uint8

⌋()

93 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-93-0"></span>**8.8.14 Dlt\_AssignmentOperation**

*Name* Dlt\_AssignmentOperation

ContextId.

**[SWS\_Dlt\_00730]**⌈

*Range*

*Variation* --

*Available* 

⌋()

*Kind* Enumeration

*via* Rte\_Dlt\_Type.h

94 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

DLT\_ASSIGN\_ADD 0x01 Adding a LogChannel assignment

*Description* Adding or removing a LogChannel assignment for the given tuple of ApplicationId/

DLT\_ASSIGN\_REMOVE 0x02 Removing a LogChannel assignment

<span id="page-94-0"></span>**8.9 Ports**

⌋()

<span id="page-94-3"></span>⌋()

⌋()

**[SWS\_Dlt\_00499]**⌈

**[SWS\_Dlt\_00778]**⌈

**[SWS\_Dlt\_00779]**⌈

<span id="page-94-1"></span>**8.9.1 Dlt\_ControlService\_{SW-C}**

*Name* ControlService\_{SW-C}

<span id="page-94-2"></span>**8.9.2 Dlt\_InjectCallback\_{SW-C}**

*Name* InjectCallback\_{SW-C}

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

**8.9.3 Dlt\_SessionControlCallback\_{SW-C}**

*Variation* SW-C = {ecuc(Dlt/DltSwc.SHORT-NAME)}

*Name* SessionControlCallback\_{SW-C}

*Kind* ProvidedPort *Interface* DltControlService

*Kind* RequiredPort *Interface* InjectionCallback

*Description* Callback Port to registered Application, which processes Injection.

*Kind* RequiredPort *Interface* LogTraceSessionControl

*Description* Port used by Dlt to notify registered SW-C about LogLevel/TraceLevel Changes.

*Description* Through this port SW-Cs can control log settings and other configurationitems of DLT.

95 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-95-0"></span>**8.9.4 Dlt\_SwcMessageService\_{SW-C}**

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

96 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

«module» NvM

Gpt\_StartTimer(Channel, Value)

Load configuration()

StartDelayTimer()

Load local configuration()

NvM\_ReadBlock(return, BlockId, NvM\_DstPtr)

<span id="page-96-0"></span>**9 Sequence diagrams**

<span id="page-96-1"></span>**9.1 Dlt initialization**

«module» EcuM

97 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**Figure 9-1: Dlt initialization**

«module» Dlt

opt DltGeneralTimeStampSource == UPTIME

alt Dlt configuration

Dlt\_Init(config)

[DltGeneralNvRAMSupport == TRUE]

[DltGeneralNvRAMSupport == FALSE]

opt DltGeneralStartUpDelayTimer

AUTOSAR CP R19-11

«module» Gpt

<span id="page-97-0"></span>**9.2 Overview of Dlt message transmission on one LogChannel**

98 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

«module» Gpt

Apply Message filtering()

Select target LogChannel()

Check Message Length()

Compose Dlt Header()

Apply current LogChannel threshold()

Add Message to LogChannelBuffer()

Increase Dlt Message Counter()

Remove Message from Buffer()

PduR\_DltTransmit(PduId)

PduR\_DltTransmit(PduId)

Gpt\_GetPredefTimerValue(return, PredefTimer, TimeValuePtr)

«module» Dlt

Dlt User «module»

alt Dlt User [Det]

[Rte]

[SWC]

SchM

Dlt\_DetForwardErrorTrace(moduleId, instanceId, apiId, errorId)

Dlt\_SendTraceMessage(return, sessionId, traceInfo, traceData, traceDataLength)

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

loop according to traffic shaping setting

99 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**Figure 9-2: Overview of Dlt message transmission on one LogChannel**

opt retry

Dlt\_TxFunction()

AUTOSAR CP R19-11

«module» PduR

Dlt Command "SetLogLevelFilter"

Dlt\_RxIndication(PduId)

Store registered SWC()

Update LogLevelFilter()

Lookup registered SWC()

Dlt Command "SetLogLevelFilter" response

PduR\_DltTransmit(PduId)

«module» Dlt

<span id="page-99-0"></span>**9.3 SetLogLevelFilter**

opt LogLevelChange notification

LogLevelChangedNotification(appId, contextId)

Dlt\_RegisterContext(return, sessionId, appId, contextId, appDescription, lenAppDescription, contextDescription, lenContextDescription)

SWC

opt loop SWC registration

100 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**Figure 9-3: SetLogLevelFilter**

AUTOSAR CP R19-11

«module» PduR

<span id="page-100-0"></span>**9.4 Buffer overflow indication**

101 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

«module» Dlt

! Not enough Buffer available !

CheckMessage length()

Apply LogChannel threshold()

Try to add Message to LogChannelBuffer()

Apply Message filtering()

Select target LogChannel()

Discard Message()

Start BufferOverflowTimer()

Set BufferOverflowFlag()

Send Message "BufferOverflow"

MessageSent == TRUE()

PduR\_DltTransmit(PduId)

Timer DltLogChannelBufferOverflowCheck(start)

If DltLogChannelBufferOverflowTimer expired: Reset BufferOverflowFlag AND Message Sent = FALSE()

SWC «module»

«module» Gpt

Dlt\_SendLogMessage(return, sessionId, logInfo, logData, logDataLength)

loop

alt BufferOverflow Flag [BufferOverflowFlag == 1]

Dlt\_TxFunction()

alt OverFlow Message sent

[Buffer Overflow Message sent == FALSE]

[Buffer Overflow Message sent == TRUE]

[BufferOverflowFlag == 0]

102 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

**Figure 9-4: Buffer overflow indication**

AUTOSAR CP R19-11

PduR

<span id="page-102-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

meanings of the parameters describe chapters [0](#page-12-1) and chapter [8.](#page-36-0)

Dlt.

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-102-1"></span>Chapter 10.2 specifies additionally published information of the module Dlt.

The following chapters summarize all configuration parameters. The detailed

103 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource

This container lists all the global Dlt functionalities that can be enabled or disabled at pre-compile time to optimize resource

AUTOSAR Dlt module to interact with SWCs.

DltGeneral: EcucParamConfContainerDef

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> DltConfigSet: EcucParamConfContainerDef

<span id="page-103-0"></span>**10.1.1 Dlt**

*SWS Item* **ECUC\_Dlt\_00800 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name Dlt Module Description* -- *Post-Build Variant Support* true

DltConfigSet 1

DltGeneral 1

Dlt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-103-1"></span>**10.1.2 DltGeneral**

*SWS Item* **ECUC\_Dlt\_00809 :** 

*Container Name* DltGeneral

*Parent Container* Dlt

*Configuration Parameters* 

*Included Containers* 

104 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* This container lists all the global Dlt functionalities that can be enabled or

disabled at pre-compile time to optimize resource consumption.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

consumption.

consumption. DltSwc 0..\* Contains necessary configuration parameters of the

+container

+container

+container

*SWS Item* **ECUC\_Dlt\_00840 :**  *Name* DltGeneralDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables or disables the Dlt Injection feature.

*Value Configuration Class Pre-compile time* X All Variants

notification is not sent.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables or disables the Rx Data Path to control the Dlt module.

*Link time* -- *Post-build time* --

*Name* DltGeneralRegisterContextNotification

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* If this parameter is set to TRUE, a Dlt Control Message is sent every time

a SWC registeres and/or de-registers at/from the Dlt Module. Else, this

*Description* If the Default Error Tracer (Det) shall be used, this parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

*Parent Container* DltGeneral

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dlt\_00848 :** 

*Type* EcucBooleanParamDef

*Name* DltGeneralRxDataPathSupport

*SWS Item* **ECUC\_Dlt\_00846 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dlt\_00847 :**  *Name* DltGeneralInjectionSupport

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

105 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

dependency: At least one RxPdu needs to be configured if

DltGeneralRxDataPathSupport = TRUE

*Description* Configurable delay in s of starting the transmission of Log and Trace

messages after the Dlt module has been initialized.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

parameter shall be set to TRUE. Otherwise, it shall be set to FALSE.

*Link time* -- *Post-build time* --

*Description* Enables or disables the TrafficShaping feature to limit the maximum

configured per LogChannel.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling Version Info API support.

*Value Configuration Class Pre-compile time* X All Variants

bandwidth for Dlt messages. If enabled, the maximum bandwidth can be

*Description* If a Time Stamp shall be added to the Dlt messages, this configuration

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Dlt\_00897 :** 

*Type* EcucFloatParamDef

*Parent Container* DltGeneral

*Range* [0.001 .. 10]

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*SWS Item* **ECUC\_Dlt\_00844 :**  *Name* DltGeneralVersionInfoApi

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dlt\_00849 :** 

*Type* EcucBooleanParamDef

*Name* DltGeneralTrafficShapingSupport

*SWS Item* **ECUC\_Dlt\_00850 :** 

*Type* EcucBooleanParamDef

*Name* DltGeneralTimeStampSupport

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Name* DltGeneralStartUpDelayTimer

106 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

True: version information API activated

*Pre-compile time* X All Variants

*Description* If TimeStampSupport is used the Dlt module shall fetch the time from the

according to the PRS Dlt Protocol Specification.

*Pre-compile time* X All Variants

DltGeneralStbMTimeBaseRef is not configured.

*Description* If the Dlt module shall be able to store modified parameters during runtime

timestamp output in the Dlt message.

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

Gpt module by calling Gpt\_GetTimeElapsed with the here referenced

GptChannelTickFrequency parameter of the GptChannelConfiguration container. This is necessary to calculate the microsecond resolution

A GPT timer shall be used which starts with value 0 at ECU start-up

dependency: DltGeneralTimeStampSupport is set to TRUE and

persistently, this reference shall be set and shall point to the NvmBlock.

GptChannel. The tick duration can be deduced from the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Dlt\_00845 :**  *Name* DltGeneralNvRamRef

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Dlt\_00905 :**  *Name* DltGeneralGptChannelRef

*Class* 

*Class* 

*Class* 

*Type* EcucBooleanParamDef

False: version information API deactivated

107 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* DltGeneral

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Dlt\_00914 :** 

*Name* DltGeneralStbMTimeBaseRef

*Link time* -- *Post-build time* --

StbMSynchronizedTimeBase.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* If TimeStampSupport is used the Dlt module shall fetch the time from the

*Pre-compile time* X All Variants

DltGeneralGptChannelRef is not configured

StbM module by calling StbM\_GetCurrentTime with the here referenced

dependency: DltGeneralTimeStampSupport is set to TRUE and

108 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

DltGeneralInjectionSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTrafficShapingSupport: EcucBooleanParamDef defaultValue = true

> DltGeneralVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +destination

+parameter

DltGeneralDevErrorDetect: EcucBooleanParamDef

DltGeneralRegisterContextNotification: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

DltGeneralRxDataPathSupport: EcucBooleanParamDef defaultValue = false

DltGeneralTimeStampSupport: EcucBooleanParamDef defaultValue = false

DltGeneralStartUpDelayTimer: EcucFloatParamDef min = 0.001 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+reference

*SWS Item* **ECUC\_Dlt\_00856 :** 

*Container Name* DltSwc

<span id="page-108-0"></span>**10.1.3 DltSwc**

+reference

DltGeneralNvRamRef: EcucReferenceDef

requiresSymbolicNameValue = true

+destination +reference

DltGeneralGptChannelRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

DltGeneralStbMTimeBaseRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DltGeneral: EcucParamConfContainerDef

109 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

AUTOSAR CP R19-11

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

*Description* Contains necessary configuration parameters of the AUTOSAR Dlt module

*Description* An ECU wide unique ID to identify the port a SWC (instance) uses.

18446744073709551615

*Name* DltSwcSupportLogLevelChangeNotification

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Flag indicating, whether Dlt has to provide a R-Port for the notification of

the SWC about LogLevel changes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the maximum allowed length (unit16) for LogMessages.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

to interact with SWCs.

*Parent Container* Dlt

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Parent Container* DltSwc

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Parent Container* DltSwc

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DltSwc

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dlt\_00909 :** 

*Type* EcucIntegerParamDef

*Name* MaxSwcLogMessageLength

*SWS Item* **ECUC\_Dlt\_00853 :** 

*Type* EcucBooleanParamDef

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dlt\_00852 :**  *Name* DltSwcSessionId

*Type* EcucIntegerParamDef

*Class* 

110 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ContextId pairs which are supported by this SWC.

DltSwcSupportLogLevelChangeNotification: EcucBooleanParamDef

+parameter

+parameter

DltSwcApplicationId: EcucStringParamDef

DltSwcContextId: EcucStringParamDef

defaultValue = false

*SWS Item* **ECUC\_Dlt\_00910 :** 

*Type* EcucIntegerParamDef

*Parent Container* DltSwc

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

DltSwc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Name* MaxSwcTraceMessageLength

*Container Name Multiplicity Scope / Dependency* 

*Description* Defines the maximum allowed length (unit16) for TraceMessages.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

DltSwcContext 0..\* This container contains the configuration of ApplicationId /

DltSwcSessionId: EcucIntegerParamDef

+parameter

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MaxSwcLogMessageLength: EcucIntegerParamDef

max = 18446744073709551615

MaxSwcTraceMessageLength: EcucIntegerParamDef

max = 18446744073709551615

min = 0

+subContainer

+parameter

+parameter

+parameter

min = 0

111 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-111-0"></span>**10.1.4 DltSwcContext**

*Parent Container* DltSwc

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Dlt\_00854 :**  *Container Name* DltSwcContext

*SWS Item* **ECUC\_Dlt\_00858 :**  *Name* DltSwcApplicationId *Parent Container* DltSwcContext

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dlt\_00859 :**  *Name* DltSwcContextId *Parent Container* DltSwcContext

*Type* EcucStringParamDef

*Description* Abbreviation for the SWC (4 characters)

*Description* Abbreviation for the ContextId (4 characters)

*Description* This container contains the configuration of ApplicationId / ContextId pairs

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

which are supported by this SWC.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

112 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-112-0"></span>**10.1.5 DltConfigSet**

*Parent Container* Dlt

*Configuration Parameters* 

*Included Containers* 

DltConfigSet: EcucParamConfContainerDef

<span id="page-112-1"></span>**10.1.6 DltProtocol**

*SWS Item* **ECUC\_Dlt\_00842 :**  *Container Name* DltConfigSet

*Container Name Multiplicity Scope / Dependency* 

DltLogLevelSetting 1 Contains settings for thresholds.

DltTraceStatusSetting 1 Contains settings for trace status

DltLogOutput 1 Contains settings for log/trace message output

DltProtocol: EcucParamConfContainerDef

DltLogLevelSetting: EcucParamConfContainerDef

DltTraceStatusSetting: EcucParamConfContainerDef

DltLogOutput: EcucParamConfContainerDef

DltRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*SWS Item* **ECUC\_Dlt\_00832 :** 

*Container Name* DltProtocol *Parent Container* DltConfigSet

+subContainer

+subContainer

+subContainer

+subContainer

variants.

*Description* This container lists all the global Dlt functionalities that can be enabled or

DltProtocol 1 Configuration parameters for handling the specific protocol

DltRxPdu 0..\* Contains the Pdu IDs to be used for Dlt control messages reception.

disabled at pre-compile time to optimize resource consumption.

DltRxPduIdRef: EcucReferenceDef

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+reference

+parameter

DltIRxPduUsesTp: EcucBooleanParamDef

DltIRxPduHandleId: EcucIntegerParamDef

+destination

113 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* Configuration parameters for handling the specific protocol variants.

the header, else not.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

placed in the header, else not.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

shall be used.

shall be used.

shall be used.

*Description* Corresponds to field WEID (With ECU ID). If set ECU ID shall be placed in

If the parameter DltGeneralNvRamRef is used this parameter defines the

If the parameter DltGeneralNvRamRef is used this parameter defines the

If the parameter DltGeneralNvRamRef is used this parameter defines the

initial value for the corresponding NVRam entry. If the parameter DltGeneralNvRamRef is not set, Link-Time or Post-Build configuration

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: Can only be true if DltImplementTimestamp is true.

initial value for the corresponding NVRam entry. If the parameter DltGeneralNvRamRef is not set, Link-Time or Post-Build configuration

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

initial value for the corresponding NVRam entry. If the parameter DltGeneralNvRamRef is not set, Link-Time or Post-Build configuration

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Corresponds to field WSID (with Session ID). If set the Session ID shall be

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Parent Container* DltProtocol

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Parent Container* DltProtocol

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Dlt\_00814 :**  *Name* DltHeaderUseTimestamp

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Dlt\_00813 :**  *Name* DltHeaderUseSessionID

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Dlt\_00811 :**  *Name* DltHeaderUseEcuId

*Type* EcucBooleanParamDef

*Parent Container* DltProtocol

114 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* Corresponds to field WTMS (With Timestamp). If set the timestamp shall

be placed in the header, else not.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_Dlt\_00812 :** 

*Type* EcucBooleanParamDef

*Parent Container* DltProtocol

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Parent Container* DltProtocol

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*SWS Item* **ECUC\_Dlt\_00911 :**  *Name* DltUseVerboseMode

*Type* EcucBooleanParamDef

*Container Name Multiplicity Scope / Dependency* 

*Name* DltUseExtHeaderInNonVerbMode

*Description* Non Verbose messages (opposed to verbose messages) do not need an

set, Link-Time or Post-Build configuration shall be used.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DltEcuId 1 This is a choice container to choose between a EcuId value or a callout to get the EcuId.

mode, else the payload shall be transmitted in none-verbose mode.

be used for non verbose messages.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* If this flag is set to TRUE, the payload shall be transmitted in verbose

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

extended header. If this flag is set to true the extended header shall also

If DltGeneralNvRAMSupport is enabled this parameter is the initial value for the corresponding NVRam entry. If DltGeneralNvRAMSupport is not

115 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

DltEcuIdValueChoice: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 DltEcuIdCalloutChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

DltProtocol: EcucParamConfContainerDef

<span id="page-115-0"></span>**10.1.7 DltEcuId**

*Container Choices* 

116 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* This is a choice container to choose between a EcuId value or a callout to

DltEcuId: EcucChoiceContainerDef

DltUseVerboseMode: EcucBooleanParamDef

DltHeaderUseEcuId: EcucBooleanParamDef

DltHeaderUseSessionID: EcucBooleanParamDef

DltUseExtHeaderInNonVerbMode: EcucBooleanParamDef

> DltHeaderUseTimestamp: EcucBooleanParamDef

+parameter

+parameter

+subContainer

*SWS Item* **ECUC\_Dlt\_00860 :** 

get the EcuId.

*Container Name Multiplicity Scope / Dependency* 

DltEcuIdCalloutChoice 0..1 EcuId via user defined callout. DltEcuIdValueChoice 0..1 EcuId value configuration

*Choice container Name* DltEcuId *Parent Container* DltProtocol

<span id="page-115-1"></span>**10.1.8 DltEcuIdCalloutChoice**

*Parent Container* DltEcuId

*Post-Build Variant Multiplicity* false

*Configuration Parameters* 

*SWS Item* **ECUC\_Dlt\_00902 :**  *Container Name* DltEcuIdCalloutChoice

*SWS Item* **ECUC\_Dlt\_00862 :**  *Name* DltEcuIdCallout *Parent Container* DltEcuIdCalloutChoice

*Description* EcuId via user defined callout.

+parameter

+parameter

+parameter

AUTOSAR CP R19-11

DltEcuIdValue: EcucStringParamDef

+parameter

+parameter

DltEcuIdCallout: EcucFunctionNameDef

*Description* If this choice is used the EcuId shall be fetched by calling the here

configured callout function.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: ECU

<span id="page-116-0"></span>**10.1.9 DltEcuIdValueChoice**

*Parent Container* DltEcuId

*Post-Build Variant Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Dlt\_00901 :**  *Container Name* DltEcuIdValueChoice

*SWS Item* **ECUC\_Dlt\_00861 :**  *Name* DltEcuIdValue *Parent Container* DltEcuIdValueChoice

*Type* EcucStringParamDef

*Scope / Dependency* scope: ECU

<span id="page-116-1"></span>**10.1.10 DltLogLevelSetting**

*SWS Item* **ECUC\_Dlt\_00863 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* EcuId value configuration

*Type* EcucFunctionNameDef

117 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* If this choice is used the EcuId shall be taken from the configured string.

use a number representation type this as character.

This is the name of the ECU for use within the Dlt protocol. If you want to

*Container Name* DltLogLevelSetting *Parent Container* DltConfigSet

*Type* EcucEnumerationParamDef

scope: ECU

DltDefaultLogLevel: EcucEnumerationParamDef

DltLogLevelThreshold: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

*SWS Item* **ECUC\_Dlt\_00864 :**  *Name* DltDefaultLogLevel *Parent Container* DltLogLevelSetting

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

DltLogLevelSetting: EcucParamConfContainerDef

*No Included Containers* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Description* Contains settings for thresholds.

*Range* DLT\_LOG\_DEBUG --

*Description* This is the effective log level used in case no filter matches the given AppicationId

DLT\_LOG\_ERROR -- DLT\_LOG\_FATAL -- DLT\_LOG\_INFO -- DLT\_LOG\_OFF -- DLT\_LOG\_VERBOSE -- DLT\_LOG\_WARN --

and ContextId. This can be seen as a fall-through filter definition with wildcard for AppicationId and ContextId, which will be used, when no other filter matches.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> DLT\_LOG\_OFF: EcucEnumerationLiteralDef

+literal +literal

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef +literal

+destination

+literal

+literal

+literal

+literal

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

+literal +literal

DltLogLevelThresholdSwcContextRef: EcucReferenceDef

118 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

+reference

AUTOSAR CP R19-11

DltThreshold: EcucEnumerationParamDef

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

119 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-118-0"></span>**10.1.11 DltLogChannelAssignment**

*SWS Item* **ECUC\_Dlt\_00887 :** 

*SWS Item* **ECUC\_Dlt\_00896 :** 

*SWS Item* **ECUC\_Dlt\_00888 :**  *Name* DltLogChannelRef

*Parent Container* DltLogChannelAssignment

*Type* Reference to [ DltLogChannel ]

*Parent Container* DltLogChannelAssignment

*Type* Reference to [ DltSwcContext ]

*Name* DltLogChannelAssignmentSwcContextRef

DltLogChannel.

ContextId pair.

*Parent Container* DltLogOutput

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

<span id="page-118-1"></span>**10.1.12 DltTraceStatusSetting**

*Parent Container* DltConfigSet

*SWS Item* **ECUC\_Dlt\_00869 :**  *Container Name* DltTraceStatusSetting

*Description* Contains settings for trace status

*Scope / Dependency* 

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

*Class* 

*Container Name* DltLogChannelAssignment

*Description* This container contains a preconfiguration of ApplicationId / ContextId pairs and their assigned log channel.

*Description* Reference to an ApplicationId/ContextId pair that is assigned to a

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a DltLogChannel that is assigned to an ApplicationId /

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

DltTraceStatusSetting:

*Scope / Dependency* scope: ECU

EcucParamConfContainerDef DltDefaultTraceStatus:

+parameter

+subContainer

<span id="page-119-0"></span>**10.1.13 DltTraceStatusAssignment**

*SWS Item* **ECUC\_Dlt\_00871 :** 

*SWS Item* **ECUC\_Dlt\_00874 :** 

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Container Name* DltTraceStatusAssignment *Parent Container* DltTraceStatusSetting

*SWS Item* **ECUC\_Dlt\_00870 :**  *Name* DltDefaultTraceStatus *Parent Container* DltTraceStatusSetting

*Type* EcucBooleanParamDef

*Container Name Multiplicity Scope / Dependency* 

EcucBooleanParamDef

DltTraceStatusAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* This is the effective trace status used in case no filter matches the given

DltTraceStatusAssignment 0..\* This container contains a preconfiguration of ApplicationId /

+reference

+parameter

when no other filter matches.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

ApplicationId and ContextId. This can be seen as a fall-through filter definition with wildcard for ApplicationId and ContextId, which will be used,

ContextId pairs and their assigned trace status.

DltTraceStatus: EcucBooleanParamDef

DltTraceStatusAssignmentSwcContextRef: EcucReferenceDef

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

120 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* This container contains a preconfiguration of ApplicationId / ContextId pairs and their assigned trace status.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR CP R19-11

DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

*Name* DltTraceStatus

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Dlt\_00895 :** 

*Parent Container* DltTraceStatusAssignment

*Type* Reference to [ DltSwcContext ]

*Name* DltTraceStatusAssignmentSwcContextRef

assigned.

*Description* Contains settings for log/trace message output

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-120-0"></span>**10.1.14 DltLogOutput**

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_Dlt\_00875 :**  *Container Name* DltLogOutput *Parent Container* DltConfigSet

*SWS Item* **ECUC\_Dlt\_00889 :**  *Name* DltDefaultLogChannelRef

*Type* Reference to [ DltLogChannel ]

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* DltLogOutput

*Parent Container* DltTraceStatusAssignment

*Type* EcucBooleanParamDef

*Description* Trace status for the given ApplicationId/ContextId tuple.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to an ApplicationId/ContextId pair to which a DltTraceStatus is

121 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

DltLogChannelAssignment 0..\* This container contains a preconfiguration of ApplicationId /

*Description* Reference to the default log channel, which has to be used for a log/trace output, if no other match has been found.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> > ContextId pairs and their assigned log channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

DltLogChannel 1..\* Contains settings for log/trace message output

DltLogChannel: EcucParamConfContainerDef

+destination +destination

DltLogChannelAssignmentSwcContextRef: EcucReferenceDef

> DltSwcContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > +reference

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelRef: EcucReferenceDef

+reference

+reference

+subContainer

DltLogChannelAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

122 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Specifies the cycle time in seconds for resetting the buffer overflow flag in

case a buffer overflow occurred.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

DltLogOutput: EcucParamConfContainerDef

<span id="page-121-0"></span>**10.1.15 DltLogChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Dlt\_00876 :**  *Container Name* DltLogChannel *Parent Container* DltLogOutput

*SWS Item* **ECUC\_Dlt\_00886 :** 

*Type* EcucFloatParamDef

*Parent Container* DltLogChannel

*Range* [0.001 .. 1]

*Scope / Dependency* scope: ECU

*Description* Contains settings for log/trace message output

*Name* DltLogChannelBufferOverflowTimer

AUTOSAR CP R19-11

DltDefaultLogChannelRef: EcucReferenceDef

*SWS Item* **ECUC\_Dlt\_00881 :**  *Name* DltLogChannelBufferSize

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Buffer size in bytes for the LogChannel specific message buffer.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This is the 4 ASCII character long name of the log channel as used in the

Dlt control messages as parameter name Dlt\_interface

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* DltLogChannel

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Parent Container* DltLogChannel

*Range* 8 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* DltLogChannel

*SWS Item* **ECUC\_Dlt\_00884 :** 

*Type* EcucIntegerParamDef

*Name* DltLogChannelMaxNumOfRetries

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* true

*SWS Item* **ECUC\_Dlt\_00882 :** 

*Type* EcucIntegerParamDef

*Name* DltLogChannelMaxMessageLength

*Description* The maximum length of a Dlt log or trace message.

*Description* The maximum length of a Dlt log or trace message.

*SWS Item* **ECUC\_Dlt\_00877 :**  *Name* DltLogChannelId *Parent Container* DltLogChannel

*Type* EcucStringParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

123 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: DltGeneralTrafficShapingSupport enabled

POST-BUILD

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Dlt\_00878 :**  *Name* DltLogChannelThreshold

*Type* EcucEnumerationParamDef

scope: ECU

*Name* DltLogChannelTrafficShapingBandwidth

*Description* Set the maximum possible bandwith in bit/s.

18446744073709551615

*SWS Item* **ECUC\_Dlt\_00883 :** 

*Type* EcucIntegerParamDef

*Parent Container* DltLogChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dlt\_00885 :** 

*Type* EcucFloatParamDef

*Parent Container* DltLogChannel

*Range* [0.001 .. 1]

*Multiplicity* 1

*Default value* --

*Name* DltLogChannelTransmitCycle

channel.

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* DLT\_LOG\_DEBUG --

DLT\_LOG\_ERROR -- DLT\_LOG\_FATAL -- DLT\_LOG\_INFO -- DLT\_LOG\_OFF -- DLT\_LOG\_VERBOSE -- DLT\_LOG\_WARN --

*Parent Container* DltLogChannel *Description* LogLevel Threshold

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Class* 

124 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* Specifies the cycle time in seconds of the transmit functionality of this log

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* 

*Included Containers* 

*Scope / Dependency* scope: ECU

*Parent Container* DltLogChannel

*SWS Item* **ECUC\_Dlt\_00879 :**  *Name* DltLogTraceStatusFlag

*Type* EcucBooleanParamDef

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Parameter to turn on/off on this LogChannel completely.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

DltTxPdu 1 Contains the configuration parameters of the AUTOSAR Dlt module's Tx Pdus.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

125 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

DLT\_LOG\_OFF: EcucEnumerationLiteralDef

DLT\_LOG\_FATAL: EcucEnumerationLiteralDef

DLT\_LOG\_ERROR: EcucEnumerationLiteralDef

DLT\_LOG\_WARN: EcucEnumerationLiteralDef

DLT\_LOG\_INFO: EcucEnumerationLiteralDef

DLT\_LOG\_DEBUG: EcucEnumerationLiteralDef

DLT\_LOG\_VERBOSE: EcucEnumerationLiteralDef

EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

DltLogChannelBufferOverflowTimer: EcucFloatParamDef min = 0.001 max = 1

+reference

+parameter

+parameter

DltTxPduIdRef: EcucReferenceDef

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

DltITxPduUsesTp: EcucBooleanParamDef

DltITxPduHandleId: EcucIntegerParamDef

+destination

DltLogChannelTransmitCycle: EcucFloatParamDef min = 0.001 max = 1

DltLogChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DltLogChannelId: EcucStringParamDef

+parameter

DltLogChannelThreshold: EcucEnumerationParamDef

+parameter +literal

DltLogTraceStatusFlag: EcucBooleanParamDef

DltLogChannelBufferSize: EcucIntegerParamDef min = 0 max = 4294967295

min = 8

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 defaultValue = 0

+subContainer

<span id="page-125-0"></span>**10.1.16 DltTxPdu**

*SWS Item* **ECUC\_Dlt\_00907 :** 

*Container Name* DltTxPdu

DltLogChannelMaxMessageLength: EcucIntegerParamDef

DltLogChannelMaxNumOfRetries: EcucIntegerParamDef

> DltTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

max = 65535 DltLogChannelTrafficShapingBandwidth:

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

126 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* Contains the configuration parameters of the AUTOSAR Dlt module's Tx

Dlt\_TriggerTransmit, Dlt\_TriggerIPDUSend or

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

This handle Id is used for the APIs calls Dlt\_TxConfirmation,

Dlt\_TriggerIPDUSendWithMetaData, Dlt\_CopyTxData and

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* If set to TRUE, the PDU is transmitted using the TP API. If FALSE, the IF

DltIPduCallout and/or DltIPduTriggerTransmitCallout.

Dlt\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout configured with

*Parent Container* DltLogChannel

*SWS Item* **ECUC\_Dlt\_00893 :**  *Name* DltITxPduHandleId

*Parent Container* DltTxPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* DltTxPdu

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dlt\_00892 :**  *Name* DltTxPduIdRef *Parent Container* DltTxPdu

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dlt\_00913 :**  *Name* DltITxPduUsesTp

*Type* EcucBooleanParamDef

API is used.

*Configuration Parameters* 

Pdus.

*Description* The numerical value used as the ID of this I-PDU.

127 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*No Included Containers* 

<span id="page-127-0"></span>**10.1.17 DltRxPdu**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Dlt\_00900 :** 

*SWS Item* **ECUC\_Dlt\_00899 :**  *Name* DltIRxPduHandleId

PDU-callout.

*Parent Container* DltRxPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* DltRxPdu

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Dlt\_00912 :**  *Name* DltIRxPduUsesTp

*Type* EcucBooleanParamDef

is used.

*Description* Contains the Pdu IDs to be used for Dlt control messages reception.

*Description* The numerical value used as the ID of this I-PDU. The DltRxPduHandleId

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

is required by the API calls Dlt\_RxIndication, Dlt\_TpRxIndication, Dlt\_StartOfReception and Dlt\_CopyRxData to receive I-PDUs from the PduR (DltIPduDirection: Receive), as well as the PduId passed to an Rx-I-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name* DltRxPdu *Parent Container* DltConfigSet

128 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

*Description* If set to TRUE, the PDU is received using the TP API. If FALSE, the IF API

*SWS Item* **ECUC\_Dlt\_00898 :**  *Name* DltRxPduIdRef *Parent Container* DltRxPdu

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

129 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -

<span id="page-129-0"></span>**10.2 Published Information**

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

130 of 130 Document ID 351: AUTOSAR\_SWS\_DiagnosticLogAndTrace - AUTOSAR confidential -