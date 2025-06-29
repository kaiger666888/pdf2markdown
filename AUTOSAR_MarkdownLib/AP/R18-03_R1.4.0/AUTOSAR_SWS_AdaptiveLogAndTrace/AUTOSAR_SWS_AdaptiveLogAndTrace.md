• Refactoring and editorial changes • Log and Trace extensions added

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

No content changes

Initial release

**Document Title** Specification of Log and Trace for

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 853

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 48

Adaptive Platform

AUTOSAR AP Release 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 48

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other Functional Clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-24-0) 25

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

[8.1 Type definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.1 LogLevel](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.2 LogMode](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.3 LogHex8](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.4 LogHex16](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.5 LogHex32](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.6 LogHex64](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.7 LogBin8](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.8 LogBin16](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.9 LogBin32](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.10 LogBin64](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2 Function definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[7.1 Necessary Parameters and Initialization](#page-11-1) . . . . . . . . . . . . . . . . . 12 [7.1.1 Application ID](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Application Description](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Default Log Level](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Log Mode](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.5 Log File Path](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.6 Context ID](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.7 Context Description](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.8 Initialization of the Logging framework](#page-13-4) . . . . . . . . . . . . . 14 [7.2 Log Messages](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Conversion functions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Log and Trace timestamp](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5 Application Communication tracing](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.6 Log and Trace message network load balancing](#page-23-0) . . . . . . . . . . . . . 24

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 48

AUTOSAR AP Release 18-03

[8.2.1 InitLogging](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.2 CreateLogger](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.3 HexFormat \(uint8\)](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.4 HexFormat \(int8\)](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.5 HexFormat \(uint16\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.6 HexFormat \(int16\)](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.7 HexFormat \(uint32\)](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.8 HexFormat \(int32\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.9 HexFormat \(uint64\)](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.10 HexFormat \(int64\)](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.11 BinFormat \(uint8\)](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.12 BinFormat \(int8\)](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.13 BinFormat \(uint16\)](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.14 BinFormat \(int16\)](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.15 BinFormat \(uint32\)](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.16 BinFormat \(int32\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.17 BinFormat \(uint64\)](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.18 BinFormat \(int64\)](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.19 RawBuffer](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3 Class definitions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1 Class LogStream](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1.1 Extending the Logging API to understand custom types](#page-35-2) 36 [8.3.1.2 LogStream::Flush](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [8.3.1.3 Built-in operators for natively supported types:](#page-36-1) . . . . 37 [8.3.1.4 Built-in operators for conversion types:](#page-40-0) . . . . . . . . 41 [8.3.1.5 Built-in operators for extra types:](#page-42-0) . . . . . . . . . . . 43 [8.3.2 Class Logger](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.2.1 Logger::LogFatal](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [8.3.2.2 Logger::LogError](#page-44-2) . . . . . . . . . . . . . . . . . . . . 45 [8.3.2.3 Logger::LogWarn](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [8.3.2.4 Logger::LogInfo](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2.5 Logger::LogDebug](#page-45-2) . . . . . . . . . . . . . . . . . . . 46 [8.3.2.6 Logger::LogVerbose](#page-46-0) . . . . . . . . . . . . . . . . . . 47 [8.3.2.7 Logger::IsLogEnabled](#page-46-1) . . . . . . . . . . . . . . . . . 47

[9 Configuration specification](#page-47-0) 48

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

4 of 48

AUTOSAR AP Release 18-03

<span id="page-4-0"></span>**1 Introduction and functional overview**

Each of the provided logging information has its own severity level.

Adaptive Platform services, e.g. ara::com.

numeral system, or into the binary numeral system.

standardized within the AUTOSAR consortium.

or filter the received logging frames.

of several requirements:

5 of 48

across time and between multiple ECUs. c*()*

by the PRS DLT protocol specification[\[1\]](#page-7-2).

Log and Trace functional cluster.

This specification specifies the functionality of the AUTOSAR Adaptive Platform

The Log and Trace functional cluster provides interfaces for applications to forward logging information onto the communication bus, the console, or to the file system.

For each severity level, a separate method is provided to be used by applications or

In addition, utility methods are provided to convert decimal values into the hexadecimal

To pack the provided logging information into a standardized delivery and presentation format, a protocol is needed. For this purpose, the DLT protocol can be used which is

The DLT protocol can add additional information, like an ECU ID, to the provided logging information. This information can be used by a DLT Logging Client to relate, sort

Detailed information regarding the use cases and the DLT protocol itself are provided

**Figure 1.1: Architecture overview**

Furthermore, this document introduces additional specification extensions for the Adaptive Platform Log and Trace functional cluster. Such extensions consist

• **[SWS\_LOG\_00080]** d Log and Trace information shall be able to be correlated

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

• **[SWS\_LOG\_00081]** d Communication flow between differentAdaptive Applications shall be traceable, regardless of the scope of the communication

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

(i.e. internal or external communication). c*()*

6 of 48

AUTOSAR AP Release 18-03

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Description:**

Log message Log message, including header(s)

floats, chars, etc.

DLT protocol Original name of the protocol itself (Diagnostic Log and Trace) Logging API The main logging interface towards user applications as a library

Logging Client An external tool which can remotely interact with the Logging framework Logging framework Implementation of the software solution used for Logging purposes

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

Log severity level Meta information about the severity of a passed logging information PoD Plain old data type supported natively by most platforms. Integers,

Logging back-end Implementation of the Logging Protocol, e.g. DLT

**Abbreviation /**

L&T Log and Trace

**Acronym:**

7 of 48

AUTOSAR AP Release 18-03

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-2"></span>[1] Log and Trace Protocol Specification

<span id="page-7-3"></span>[2] Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

AUTOSAR\_SWS\_TimeSync

<span id="page-7-5"></span>[4] Specification of Manifest

8 of 48

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-4"></span>[3] Specification of Time Synchronization for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-7-1"></span>**3.1 Input documents**

AUTOSAR AP Release 18-03

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

9 of 48

The provided Logging framework API is designed to be independent from the underlying logging protocol back-end implementation and as such doesn't impose limitations.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-8-1"></span>**4.1 Limitations**

AUTOSAR AP Release 18-03

<span id="page-9-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR Adaptive Platform and therefore depends

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

There are no dependencies to other functional clusters.

<span id="page-9-1"></span>**5.1 Platform dependencies**

on it.

10 of 48

AUTOSAR AP Release 18-03

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-2"></span>**[RS\_LT\_00003]** Applications shall

<span id="page-10-8"></span>**[RS\_LT\_00044]** Provide raw buffer

<span id="page-10-6"></span>**[RS\_LT\_00045]** Check the current

<span id="page-10-3"></span>**[RS\_LT\_00047]** Initialization and

<span id="page-10-4"></span>**[RS\_LT\_00048]** Meta information

<span id="page-10-7"></span>**[RS\_LT\_00049]** Providing Logging

<span id="page-10-5"></span>**[RS\_LT\_00050]** Grouping of Logging

<span id="page-10-10"></span>**[RS\_LT\_00051]** Logging Information

11 of 48

<span id="page-10-9"></span>**[RS\_LT\_00046]** Conversion functions

**Requirement Description Satisfied by**

module.

content.

severity level.

registration.

Information.

Information.

<span id="page-10-1"></span>**[RS\_LT\_00052]** Early logging. [\[SWS\\_LOG\\_00001\]](#page-14-5)

targets.

about Applications.

for hexadecimal and binary values.

have the possibility to send log or trace messages to the LT

The following table references the requirements specified in RS Log And Trace [\[2\]](#page-7-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_LOG\\_00002\]](#page-14-0)

[\[SWS\\_LOG\\_00061\]](#page-42-1)

[\[SWS\\_LOG\\_00060\]](#page-42-2)

[\[SWS\\_LOG\\_00020\]](#page-27-3)

[\[SWS\\_LOG\\_00021\]](#page-27-4)

[\[SWS\\_LOG\\_00019\]](#page-24-5)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_LOG\\_00014\]](#page-18-0) [\[SWS\\_LOG\\_00038\]](#page-34-1)

[\[SWS\\_LOG\\_00007\]](#page-15-0) [\[SWS\\_LOG\\_00070\]](#page-46-2)

[\[SWS\\_LOG\\_00015\]](#page-19-1) [\[SWS\\_LOG\\_00016\]](#page-19-2) [\[SWS\\_LOG\\_00017\]](#page-19-3) [\[SWS\\_LOG\\_00022\]](#page-28-2) [\[SWS\\_LOG\\_00023\]](#page-28-3) [\[SWS\\_LOG\\_00024\]](#page-29-3) [\[SWS\\_LOG\\_00025\]](#page-29-4) [\[SWS\\_LOG\\_00026\]](#page-29-5) [\[SWS\\_LOG\\_00027\]](#page-30-3) [\[SWS\\_LOG\\_00028\]](#page-30-4) [\[SWS\\_LOG\\_00029\]](#page-30-5) [\[SWS\\_LOG\\_00030\]](#page-31-2) [\[SWS\\_LOG\\_00031\]](#page-31-3) [\[SWS\\_LOG\\_00032\]](#page-32-3) [\[SWS\\_LOG\\_00033\]](#page-32-4) [\[SWS\\_LOG\\_00034\]](#page-32-5) [\[SWS\\_LOG\\_00035\]](#page-33-3) [\[SWS\\_LOG\\_00036\]](#page-33-4) [\[SWS\\_LOG\\_00037\]](#page-33-5) [\[SWS\\_LOG\\_00053\]](#page-40-1) [\[SWS\\_LOG\\_00054\]](#page-40-2) [\[SWS\\_LOG\\_00055\]](#page-40-3) [\[SWS\\_LOG\\_00056\]](#page-40-4) [\[SWS\\_LOG\\_00057\]](#page-41-0) [\[SWS\\_LOG\\_00058\]](#page-41-1) [\[SWS\\_LOG\\_00059\]](#page-41-2)

[\[SWS\\_LOG\\_00003\]](#page-14-1) [\[SWS\\_LOG\\_00004\]](#page-14-2)

[\[SWS\\_LOG\\_00004\]](#page-14-2) [\[SWS\\_LOG\\_00020\]](#page-27-3)

[\[SWS\\_LOG\\_00008\]](#page-18-1) [\[SWS\\_LOG\\_00009\]](#page-18-2) [\[SWS\\_LOG\\_00010\]](#page-18-3) [\[SWS\\_LOG\\_00011\]](#page-18-4) [\[SWS\\_LOG\\_00012\]](#page-18-5) [\[SWS\\_LOG\\_00013\]](#page-18-6) [\[SWS\\_LOG\\_00018\]](#page-24-4) [\[SWS\\_LOG\\_00039\]](#page-36-2) [\[SWS\\_LOG\\_00040\]](#page-36-3) [\[SWS\\_LOG\\_00041\]](#page-36-4) [\[SWS\\_LOG\\_00042\]](#page-37-0) [\[SWS\\_LOG\\_00043\]](#page-37-1) [\[SWS\\_LOG\\_00044\]](#page-37-2) [\[SWS\\_LOG\\_00045\]](#page-37-3) [\[SWS\\_LOG\\_00046\]](#page-38-0) [\[SWS\\_LOG\\_00047\]](#page-38-1) [\[SWS\\_LOG\\_00048\]](#page-38-2) [\[SWS\\_LOG\\_00049\]](#page-39-0) [\[SWS\\_LOG\\_00050\]](#page-39-1) [\[SWS\\_LOG\\_00051\]](#page-39-2) [\[SWS\\_LOG\\_00062\]](#page-42-3) [\[SWS\\_LOG\\_00063\]](#page-42-4) [\[SWS\\_LOG\\_00064\]](#page-44-3) [\[SWS\\_LOG\\_00065\]](#page-44-4) [\[SWS\\_LOG\\_00066\]](#page-45-3) [\[SWS\\_LOG\\_00067\]](#page-45-4) [\[SWS\\_LOG\\_00068\]](#page-45-5) [\[SWS\\_LOG\\_00069\]](#page-46-3)

[\[SWS\\_LOG\\_00005\]](#page-14-3) [\[SWS\\_LOG\\_00006\]](#page-14-4)

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

<span id="page-11-0"></span>**7 Functional specification**

the bus, the console or the file system.

chapter [7.3\)](#page-19-0)

The following functionalities are provided:

5) Network load balancing (see chapter [7.6\)](#page-23-0)

The concept of identifying the user application:

particular ID and a description.

startup with the following information:

• Application description

• The default log level

The concept of log contexts:

be assigned.

default context.

• Application ID

• The log mode

• The log file path

the following information:

• Context ID

12 of 48

<span id="page-11-1"></span>**7.1 Necessary Parameters and Initialization**

This specification defines the usage of the defined C++ 11 APIs for the functional cluster Log & Trace. Applications can use these functions to forward logging information to

2) Utility methods to convert decimal values into hexadecimal or binary values (see

To be able to distinguish the logs from different applications with in a system (e.g. an ECU or even the whole vehicle), every application, in that system, has to get a

In order to be able to distinguish the logs from different logical groups within an application, for every context within an application a particular ID and a description has to

Every application can have an arbitrary amount of contexts, but at least one – the

The application using the Log & Trace framework needs to configure it once at early

The application using the Logging framework can request contexts from it by providing

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

1) Methods for initializing the Logging framework (see chapter [7.2\)](#page-16-0)

4) Tracing of communication between applications (see chapter [7.5\)](#page-22-0)

3) Automatic timestamping of log messages (see chapter [7.4\)](#page-20-0)

AUTOSAR AP Release 18-03

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the Logging framework actual implementation, the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within the vehicle or at

It is also recommended to assign unique IDs per application process, meaning if the

Since the length of the Application ID can be quite short and an additional descriptive text needs to be provided. This Application description is passed as a string. The

The Log Level represents the severity of the log messages. Severity levels are defined

The application log level acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the Logging framework, the rest is ignored.

The Default Log Level is the initial configured log reporting level for a certain applica-

The application wide log reporting level shall be adjustable during runtime. The realization is implementation detail of the underlying back-end. E.g. remotely, via a client

Design rationale of providing a initial default log reporting level only application wide

• The context separation of log messages will be still possible during runtime.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

• Simplifies the API usage. Otherwise the user will have to define a context level

Each initiated log message is qualified with such a severity level. The default Log Level is set at initialization per Application ID.

same application is started multiple times it shall have an own ID per instance.

• Context description

<span id="page-12-0"></span>**7.1.1 Application ID**

least within one ECU.

<span id="page-12-1"></span>**7.1.2 Application Description**

<span id="page-12-2"></span>**7.1.3 Default Log Level**

in chapter [7.2.](#page-16-0)

tion.

13 of 48

maximum length is implementation dependent.

(DLT). Same applies for the context reporting level.

for each group before using the API.

vs. having them per context level:

**Note**:

AUTOSAR AP Release 18-03

Depending on the Logging framework implementation, the passed logging information can be processed in different ways. The destination (the log message sink) can be the console output, saved into a file on the file system, or sent over the communication

In case the file system mode is set as a destination directory path needs to be provided.

The Context ID is an identifier that is used to logically group logging information within the scope of a user application. The Context ID is passed as a string value. Depending on the actual implementation of the Logging framework, the length of the Context ID might be limited. To be able to unambiguously associate the received logging informa-

Special attention should be paid to library components, that are meant to be used by applications and therefore are running within the application's process scope. Logs done out of those libraries will end-up inside the scope of the parent application. In order to distinguish the internal library logs from the application logs or from other library logs within same process, each library might need to reserve its own Context

Since the length of the Context ID can be quite short an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

Before the logging information can be processed, the Logging framework needs to be initialized. In order to initialize the Logging framework, the application needs to provide

The Application ID is used to identify and to associate the provided logging information, whereas the log mode defines where the logging information is routed. Possible

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

tion, it is recommended to assign unique Context IDs within each Application.

IDs system wide – at least when it shall be used by more than one application.

The actual file name will be generated by the Logging framework.

bus. Any combination of these destinations can also be simultaneously selected.

<span id="page-13-0"></span>**7.1.4 Log Mode**

<span id="page-13-1"></span>**7.1.5 Log File Path**

<span id="page-13-2"></span>**7.1.6 Context ID**

<span id="page-13-3"></span>**7.1.7 Context Description**

the Context description is implementation dependent.

the mandatory information to the Logging framework.

<span id="page-13-4"></span>**7.1.8 Initialization of the Logging framework**

**Note**:

14 of 48

AUTOSAR AP Release 18-03

destinations are the console, the file system, or the communication bus. These three

Next to the registration of the applications at the Logging framework, contexts need to be registered as well. These contexts are used to logically cluster logging information.

In addition to registration of the applications and the contexts, applications can query

**[SWS\_LOG\_00001]** d All messages logged before the initialization of the Logging framework is done shall be stored inside a FIFO-buffer with a limited size. That means, oldest entries are lost if the buffer exceeds. The size of the buffer is implementation

<span id="page-14-0"></span>**[SWS\_LOG\_00002]** d In case of any errors occurring inside the Logging framework or underlying system, it is intended to not bother the applications and silently discard the function calls. For this purpose, the relevant interfaces (see chapter [8\)](#page-24-0) neither specify

**[SWS\_LOG\_00003]** d Before log messages can be processed, the InitLogging() function needs to be called. This function initializes the Logging framework for the

<span id="page-14-2"></span>**[SWS\_LOG\_00004]** d By calling InitLogging(), the following parameters need to

- The directory path (only necessary if LogMode::kFile is given as log mode)

Depending on the Logging framework implementation not all of the features might be

<span id="page-14-3"></span>**[SWS\_LOG\_00005]** d Before log message can be processed, at least one logger context has to be available. Calling function CreateLogger() will create a logger context instance internally inside the Logging framework and returned as reference to the using application. This strong ownership relationship of contexts to the Logging framework ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the protocol back-end, its lifetime must be ensured until

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

destinations can also be used simultaneously combined.

<span id="page-14-1"></span>return values nor throw exceptions. c*[\(RS\\_LT\\_00003\)](#page-10-2)*

application with the given properties. c*[\(RS\\_LT\\_00047\)](#page-10-3)*

supported, hence not all of the properties will be used.

<span id="page-14-4"></span>the end of the application's process. c*[\(RS\\_LT\\_00050\)](#page-10-5)*

<span id="page-14-5"></span>the current active severity.

detail. c*[\(RS\\_LT\\_00052\)](#page-10-1)*

be provided:

**Note:**

15 of 48

- Application ID

- The log mode

- Application description

c*[\(RS\\_LT\\_00047,](#page-10-3) [RS\\_LT\\_00048\)](#page-10-4)*

- The default log level

AUTOSAR AP Release 18-03

**[SWS\_LOG\_00006]** d By calling CreateLogger(), the following parameters need to

**[SWS\_LOG\_00007]** d Applications should be able to check if a desired log level is configured through the function IsLogEnabled(). This mechanism conserves CPU and memory resources that are used during preparation of logging information, as this logging information is filtered by the Logging framework later on. c*[\(RS\\_LT\\_00045\)](#page-10-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

be provided:

<span id="page-15-0"></span>c*[\(RS\\_LT\\_00050\)](#page-10-5)*

16 of 48

- The context ID

- The context description

AUTOSAR AP Release 18-03

The Adaptive Logging framework offers stream based API for message creation that

- De-facto standard way of concatenating args in C++ or in other words, passing

C++ stream operators translates to normal function calls after compilation, it is just another syntax, there is no difference compared to functions having a variadic argument

To forward log messages to the Logging framework, C++ interfaces are provided. For

- Info (Informational log messages providing high level understanding of the pro-

Off is not applicable for log message. This level can be used to set reporting level for

For having separate functions per log level vs. passing log level as parameter to a

Each of the log message is represented as a stream object which is an instance of the

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

every severity (also known as log level), a separate function call is foreseen.

- Error (Error messages with impact on correct functionality)

- Debug (Detailed debug used during development)

- Warn (Warning messages if correct behavior cannot be ensured)

- Verbose (Verbose debug information used during development)

the Logging framework either initially in InitLogging() or during runtime.

- Convenient usage of the API, less to type, clearer reading

- Technically no difference, just a shortcut

Design rationale for having insert stream based API vs. function-like solutions:

- Enables easy way of having a multi-line message builder

pack. Actually compilers expand them in the same way.

<span id="page-16-0"></span>**7.2 Log Messages**

data to objects

**Performance remark**:

gram flow)

**Design Rationale**:

generic function:

LogStream class.

17 of 48

**Note**:

supports certain data types described below.

- Convenient usage for developers

The following severity levels are defined:

- Off (Logging data is turned off)

- Fatal (Fatal system errors)

AUTOSAR AP Release 18-03

By calling one of the Log\*() functions, a temporary unnamed LogStream object will be

Design rationale for having temporary stream objects vs. some global-buffer-based log

- End-of-statement expression is required to gain **scoped** resource **access**

log out messages concurrently and have them processed in one piece

resource-life-cycle (the stream object goes automatically out-of-scope)

instantiating an object in C++ equals to instantiating a struct in C.

- Guaranteed scoped access if required to ensure **thread safety** which enables to

- Convenient usage for developer due to the fact that he does not need to care for

- Costs of constructor/destructor depends on their content and is implementation

- Costs of trivial constructor and destructor (e.g. empty ones) is cheap, actually

- Logger class API is designed to create a stack object of LogStream and passes them back via RVO (return-value-optimization is C++11 ISO standard), which results in a no-cost operation for the transition of a LogStream object after a

It is also possible to use the API in an alternative way by storing a LogStream object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the Logging framework, the Flush() method needs to be called, otherwise the buffer will be processed when the object

Due to the fact that a LogStream is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance depends on the Logging framework implementation. However the main goal of this alternative usage

It is highly advised NOT to hold global LogStream objects in multi-threaded applications,because then concurrent access protection will no longer be covered by the Logging API." that is simply the fact, who needs to do what because of that fact is not our

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

dies, i.e. when the variable goes out of scope, at the end of the function block.

created with a scoped life time, that lasts until the end of the statement.

- Required **destructor** semantic to express **end-of-statement**

solution (e.g. std::cout):

**Performance remark**:

Log\*() function call.

**Performance remark**:

**Note**:

concern.

18 of 48

**Usage examples**:

detail of the Logging framework.

**Store LogStream objects in a variable**:

of the API is to get the multi-line builder functionality.

AUTOSAR AP Release 18-03

// unnamed temporary LogStream object will process

// locally stored LogStream object will process the arguments // until either Flush() is called or it goes out of scope from

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behavior.

<span id="page-18-1"></span>**[SWS\_LOG\_00008]** d To initiate a log message with the Log level Fatal, the API LogFatal() shall be called. This API returns LogStream object that has to be used

**[SWS\_LOG\_00009]** d To initiate a log message with the Log level Error, the API LogError() shall be called. This API returns LogStream object that has to be used

<span id="page-18-3"></span>**[SWS\_LOG\_00010]** d To initiate a log message with the Log level Warning, the API LogWarn() shall be called. This API returns LogStream object that has to be used by

<span id="page-18-4"></span>**[SWS\_LOG\_00011]** d To initiate a log message with the Log level Info, the API LogInfo() shall be called. This API returns LogStream object that has to be used by

<span id="page-18-5"></span>**[SWS\_LOG\_00012]** d To initiate a log message with the Log level Debug, the API LogDebug() shall be called. This API returns LogStream object that has to be used

<span id="page-18-6"></span>**[SWS\_LOG\_00013]** d To initiate a log message with the Log level Verbose, the API LogVerbose() shall be called. This API returns LogStream object that has to be used

<span id="page-18-0"></span>**[SWS\_LOG\_00014]** d To log raw data by providing a buffer, the API RawBuffer()

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-18-2"></span>by passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

by passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

by passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

by passing arguments via the insert stream operator "". c*[\(RS\\_LT\\_00049\)](#page-10-7)*

// the arguments and dies after ";"

// the block is was created LogStream logInfo = LogInfo();

shall be called. c*[\(RS\\_LT\\_00044\)](#page-10-8)*

19 of 48

logInfo.Flush();

LogInfo() "some log information" 123;

logInfo "some log information" 123;

logInfo "some other information";

logInfo "a new message..." 456;

Actually this applies for the whole Logging API.

AUTOSAR AP Release 18-03

Sometimes it makes sense to represent integer numbers in hexadecimal or binary

For this purpose, the following functions are defined to convert provided decimal

<span id="page-19-1"></span>**[SWS\_LOG\_00015]** d In case a decimal number is converted into a string with hexadecimal or binary representation, the most significant bit shall be set to '1' for negative

<span id="page-19-2"></span>**[SWS\_LOG\_00016]** d Function HexFormat() shall provide functionality to convert an integer decimal number into a string with hexadecimal representation. c

<span id="page-19-3"></span>**[SWS\_LOG\_00017]** d Function BinFormat() shall provide functionality to convert an integer decimal number into a string with binary representation. c*[\(RS\\_LT\\_00046\)](#page-10-9)*

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-19-0"></span>**7.3 Conversion functions**

format instead of decimal format.

*[\(RS\\_LT\\_00046\)](#page-10-9)*

20 of 48

numbers into the hexadecimal or binary system.

numbers and to '0' for positive numbers. c*[\(RS\\_LT\\_00046\)](#page-10-9)*

AUTOSAR AP Release 18-03

<span id="page-20-0"></span>**7.4 Log and Trace timestamp**

functional cluster (refer to [\[3\]](#page-7-4) for more information).

a trace message informing about this change. c*()*

**[SWS\_LOG\_00093]** d If the referenced time base:

**[SWS\_LOG\_00094]** d If the referenced time base:

• is a globally synchronized time base

• is a globally synchronized time base

which is bus agnostic.

on the manifest configuration.

synchronized time base. c*()*

c*()*

c*()*

**Note:**

21 of 48

**Note:**

transmitted. c*()*

The Log and Trace information is transmitted by means of the Log and Trace Protocol

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[2\]](#page-7-3) for more information). The synchronized time base is supplied by the Time Synchronization

**[SWS\_LOG\_00082]** d Log and Trace shall have accesss to a synchronized time base.

Which time base resource is going to be used, to access the time information, depends

**[SWS\_LOG\_00083]** d In case there is no time base resource referenced by the Log and Trace module in the manifest configuration, no timestamp information shall be

**[SWS\_LOG\_00091]** d Each time the trace feature is enabled , Log and Trace shall send a message indicating whether the used time base is a local time base or a globally

**[SWS\_LOG\_00092]** d If the referenced time base changes, Log and Trace shall provide

• loses synchronicity (i.e. there is an interruption on the network communication)

Log and Trace shall inform via a trace message of such loss of synchronicity. c*()*

• it is updated presenting a leap jump (either to the future or to the past)

Log and Trace shall inform via a trace message that the time base has been updated and it shall provide the delta value (i.e. the difference between the updated time base and the previous time base). A signed data type shall be used to indicate if the leap jump has been done into the past (a negative value) or into the future (positive value).

At the moment there is no standardized format for the trace messages. Therefore, it

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

should be considered that there are implementation specific messages.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

22 of 48

AUTOSAR AP Release 18-03

<span id="page-22-0"></span>**7.5 Application Communication tracing**

be configurable by means of the manifest configuration. c*()*

Adaptive Application shall be assigned. c*()*

during runtime. c*()*

Application. c*()*

describing format (i.e. JSON). c*()*

plications. c*()*

23 of 48

Tracing of the Communication between Adaptive Applications has paramount advantage when analyzing information flow for different reasons, from debugging to

**[SWS\_LOG\_00084]** d Communication tracing of an Adaptive Application shall

**[SWS\_LOG\_00085]** d If application communication tracing is enabled, it shall be possible to start or to stop the trace of a specific port of an Adaptive Application

**[SWS\_LOG\_00096]** d If the communication tracing of an Adaptive Application is enabled (in the manifest configuration), the Context Identification of each port of such

**[SWS\_LOG\_00086]** d The application communication tracing of an Adaptive Application shall be done without any interaction and independent from the Adaptive

**[SWS\_LOG\_00087]** d The application communication tracing of an Adaptive Applications shall be done within the scope of the Communication Ports of such ap-

**[SWS\_LOG\_00088]** d The trace (and log) information must be serialized using a self-

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

measuring communication latencies to profiling different communication events.

AUTOSAR AP Release 18-03

<span id="page-23-0"></span>**7.6 Log and Trace message network load balancing**

percent of the total possible bandwidth of the network bus. c*()*

24 of 48

**[SWS\_LOG\_00090]** d The bandwith consumption, effectively the speed at which the Log and Trace information is being sent on the network bus shall not be higher than 60

**[SWS\_LOG\_00095]** d When Log and Trace receives a high load of trace information (generated at the same time) from multiple Adaptive Applications, it shall buffer this data internally so it can be sent continuously and so that no information is lost. c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

<span id="page-24-4"></span>**[SWS\_LOG\_00018]** d Type LogLevel shall be defined as described in table [8.1.](#page-24-6) c

kFatal 1 Fatal error.

kError 2 Error with impact to

kInfo 4 Informational, high level

kDebug 5 Detailed information for

kVerbose 6 Extra-verbose debug

**Table 8.1: Type definition - LogLevel**

<span id="page-24-5"></span>**[SWS\_LOG\_00019]** d Type LogMode shall be defined as described in table [8.2.](#page-24-7) c

kFile 0x02 Save to file.

— AUTOSAR CONFIDENTIAL —

**Range:** kRemote 0x01 Sent remotely.

kWarn 3 Warning if correct

**Range:** kOff 0 No logging.

**Syntax:** enum class LogLevel : uint8\_t {

kOff, kFatal, kError, kWarn, kInfo, kDebug, kVerbose

}; **Header file:** ara/log/common.h

<span id="page-24-3"></span>**8.1.2 LogMode**

*[\(RS\\_LT\\_00051\)](#page-10-10)*

25 of 48

<span id="page-24-7"></span>**Name:** LogMode **Type:** uint8\_ t

**Description:** List of possible severity levels.

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-1"></span>**8.1 Type definitions**

<span id="page-24-2"></span>**8.1.1 LogLevel**

*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-24-6"></span>**Name:** LogLevel **Type:** uint8\_ t

AUTOSAR AP Release 18-03

correct functionality.

behavior cannot be

understanding.

programmers.

messages.

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

ensured.

kConsole 0x04 Forward to console.

Note: In order to combine flags, at least the OR and AND operators needs

**Table 8.2: Type definition - LogMode**

**Table 8.3: Definition of LogHex8**

**Table 8.4: Definition of LogHex16**

**Table 8.5: Definition of LogHex32**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** enum class LogMode : uint8\_t { kRemote, kFile, kConsole

to be provided for this type.

**Description:** Log mode. Flags, used to configure the sink for log messages.

*Description* Represents a 8 bit hexadecimal value data type

*Description* Represents a 16 bit hexadecimal value data type

*Description* Represents a 32 bit hexadecimal value data type

}; **Header file:** ara/log/common.h

*Name* LogHex8 *Kind* Type *Derived from* uint8\_t

*Name* LogHex16

*Name* LogHex32

*Name* LogHex64

*Kind* Type

*Kind* Type *Derived from* uint32\_ t

*Kind* Type *Derived from* uint16\_ t

<span id="page-25-0"></span>**8.1.3 LogHex8**

<span id="page-25-1"></span>**8.1.4 LogHex16**

<span id="page-25-2"></span>**8.1.5 LogHex32**

<span id="page-25-3"></span>**8.1.6 LogHex64**

26 of 48

AUTOSAR AP Release 18-03

*Derived from* uint64\_ t

*Name* LogBin8 *Kind* Type *Derived from* uint8\_ t

*Name* LogBin16

*Name* LogBin32

*Name* LogBin64

*Kind* Type *Derived from* uint64\_ t

*Kind* Type *Derived from* uint32\_ t

*Kind* Type *Derived from* uint16\_ t

<span id="page-26-0"></span>**8.1.7 LogBin8**

<span id="page-26-1"></span>**8.1.8 LogBin16**

<span id="page-26-2"></span>**8.1.9 LogBin32**

<span id="page-26-3"></span>**8.1.10 LogBin64**

27 of 48

*Description* Represents a 64 bit hexadecimal value data type

*Description* Represents a 8 bit binary data type

*Description* Represents a 16 bit binary data type

*Description* Represents a 32 bit binary data type

*Description* Represents a 64 bit binary data type

**Table 8.6: Definition of LogHex64**

**Table 8.7: Definition of LogBin8**

**Table 8.8: Definition of LogBin16**

**Table 8.9: Definition of LogBin32**

**Table 8.10: Definition of LogBin64**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

<span id="page-27-3"></span>**[SWS\_LOG\_00020]** d Method InitLogging shall be defined as described in table

appDescription Description of the Application appDefLogLevel The application's default log level logMode The log mode(s) to be used

**Description:** Initializes the logging framework for the application with given properties.

directoryPath The directory path for the file log mode

In case the kFile flag is set in logMode, the directory path needs to be provided. The actual file name will be generated by the Logging

Note: The call to InitLogging shall be done as early as possible inside the program runnable (e.g. the main() function or some init

InitLogging("ABCD", "This is the application known as ABCD",

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-27-0"></span>**8.2 Function definitions**

[8.11.](#page-27-5) c*[\(RS\\_LT\\_00047,](#page-10-3) [RS\\_LT\\_00048\)](#page-10-4)*

**Syntax:** void InitLogging(

std::string appId,

LogMode logMode,

**Parameters (in):** appld The ID of the Application

) noexcept;

framework.

function).

Usage:

{

}

<span id="page-27-2"></span>**8.2.2 CreateLogger**

[8.12.](#page-27-6) c*[\(RS\\_LT\\_00050\)](#page-10-5)*

28 of 48

<span id="page-27-6"></span>**Service name:** CreateLogger

int main(int argc, char\* argv[])

LogLevel::kVerbose, LogMode::kRemote);

**Table 8.11: Method definition - InitLogging**

<span id="page-27-4"></span>**[SWS\_LOG\_00021]** d Method CreateLogger shall be defined as described in table

**Syntax:** Logger& CreateLogger( std::string ctxId, std::string

— AUTOSAR CONFIDENTIAL —

ctxDescription) noexcept;

**Parameters (in):** ctxId The context ID

std::string appDescription, LogLevel appDefLogLevel,

std::string directoryPath

<span id="page-27-5"></span>**Service name:** InitLogging

**Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

**Header file:** ara/log/logging.h

<span id="page-27-1"></span>**8.2.1 InitLogging**

AUTOSAR AP Release 18-03

ctxDescription The description of the provided context ID

**Return value:** Reference to the internal managed instance of a Logger object.

Logging framework.

Ownership stays within the Logging framework.

**Description:** Creates a Logger object, holding the context which is registered in the

**Table 8.12: Method definition - CreateLogger**

<span id="page-28-2"></span>**[SWS\_LOG\_00022] conversion of a uint8 into a hexadecimal value** d Method Hex-Format (uint8) shall be defined as described in table [8.13.](#page-28-4) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Table 8.13: Method definition - HexFormat (uint8)**

<span id="page-28-3"></span>**[SWS\_LOG\_00023] conversion of an int8 into a hexadecimal value** d Method Hex-

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Description:** Logs decimal numbers in hexadecimal format. Negatives are repre-

**Table 8.14: Method definition - HexFormat (int8)**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

number system

Format (int8) shall be defined as described in table [8.14.](#page-28-5) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogHex8 HexFormat(int8\_t value) noexcept;

**Return value:** LogHex8 type that has a built-in stream handler.

sented in 2's complement.

number system

**Syntax:** LogHex8 HexFormat(uint8\_t value) noexcept;

**Return value:** LogHex8 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-28-0"></span>**8.2.3 HexFormat (uint8)**

<span id="page-28-4"></span>**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-28-1"></span>**8.2.4 HexFormat (int8)**

<span id="page-28-5"></span>**Service name:** HexFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

29 of 48

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

AUTOSAR AP Release 18-03

<span id="page-29-3"></span>**[SWS\_LOG\_00024] conversion of a uint16 into a hexadecimal value** d Method HexFormat (uint16) shall be defined as described in table [8.15.](#page-29-6) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Table 8.15: Method definition - HexFormat (uint16)**

<span id="page-29-4"></span>**[SWS\_LOG\_00025] conversion of an int16 into a hexadecimal value** d Method HexFormat (int16) shall be defined as described in table [8.16.](#page-29-7) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Description:** Logs decimal numbers in hexadecimal format. Negatives are repre-

**Table 8.16: Method definition - HexFormat (int16)**

<span id="page-29-5"></span>**[SWS\_LOG\_00026] conversion of a uint32 into a hexadecimal value** d Method HexFormat (uint32) shall be defined as described in table [8.17.](#page-29-8) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

— AUTOSAR CONFIDENTIAL —

number system

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** LogHex32 HexFormat(uint32\_t value) noexcept;

**Return value:** LogHex32 type that has a built-in stream handler.

number system

**Syntax:** LogHex16 HexFormat(int16\_t value) noexcept;

**Return value:** LogHex16 type that has a built-in stream handler.

sented in 2's complement.

number system

**Syntax:** LogHex16 HexFormat(uint16\_t value) noexcept;

**Return value:** LogHex16 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

<span id="page-29-0"></span>**8.2.5 HexFormat (uint16)**

<span id="page-29-6"></span>**Service name:** HexFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-29-1"></span>**8.2.6 HexFormat (int16)**

<span id="page-29-7"></span>**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-29-2"></span>**8.2.7 HexFormat (uint32)**

<span id="page-29-8"></span>**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

30 of 48

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

AUTOSAR AP Release 18-03

**Header file:** ara/log/logging.h

<span id="page-30-0"></span>**8.2.8 HexFormat (int32)**

<span id="page-30-6"></span>**Service name:** HexFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-30-1"></span>**8.2.9 HexFormat (uint64)**

<span id="page-30-7"></span>**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-30-2"></span>**8.2.10 HexFormat (int64)**

31 of 48

<span id="page-30-8"></span>**Service name:** HexFormat

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Description:** Logs decimal numbers in hexadecimal format.

**Table 8.17: Method definition - HexFormat (uint32)**

<span id="page-30-3"></span>**[SWS\_LOG\_00027] conversion of an int32 into a hexadecimal value** d Method HexFormat (int32) shall be defined as described in table [8.18.](#page-30-6) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Description:** Logs decimal numbers in hexadecimal format. Negatives are repre-

**Table 8.18: Method definition - HexFormat (int32)**

<span id="page-30-4"></span>**[SWS\_LOG\_00028] conversion of a uint64 into a hexadecimal value** d Method HexFormat (uint64) shall be defined as described in table [8.19.](#page-30-7) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Table 8.19: Method definition - HexFormat (uint64)**

<span id="page-30-5"></span>**[SWS\_LOG\_00029] conversion of an int64 into a hexadecimal value** d Method HexFormat (int64) shall be defined as described in table [8.20.](#page-30-8) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

number system

**Syntax:** LogHex64 HexFormat(uint64\_t value) noexcept;

**Return value:** LogHex64 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

number system

**Syntax:** LogHex32 HexFormat(int32\_t value) noexcept;

**Return value:** LogHex32 type that has a built-in stream handler.

sented in 2's complement.

AUTOSAR AP Release 18-03

**Syntax:** LogHex64 HexFormat(int64\_t value) noexcept;

**Return value:** LogHex64 type that has a built-in stream handler.

sented in 2's complement.

(uint8) shall be defined as described in table [8.21.](#page-31-4) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin8 BinFormat(uint8\_t value) noexcept;

(int8) shall be defined as described in table [8.22.](#page-31-5) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin8 BinFormat(int8\_t value) noexcept;

**Return value:** LogBin8 type that has a built-in stream handler.

complement.

**Return value:** LogBin8 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-31-0"></span>**8.2.11 BinFormat (uint8)**

<span id="page-31-4"></span>**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-31-1"></span>**8.2.12 BinFormat (int8)**

<span id="page-31-5"></span>**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

32 of 48

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Parameters (in):** value Decimal number to be converted into hexadecimal

**Description:** Logs decimal numbers in hexadecimal format. Negatives are repre-

**Table 8.20: Method definition - HexFormat (int64)**

<span id="page-31-2"></span>**[SWS\_LOG\_00030] conversion of a uint8 into a binary value** d Method BinFormat

**Parameters (in):** value Decimal number to be converted into a binary value

**Table 8.21: Method definition - BinFormat (uint8)**

<span id="page-31-3"></span>**[SWS\_LOG\_00031] conversion of an int8 into a binary value** d Method BinFormat

**Parameters (in):** value Decimal number to be converted into a binary value

**Description:** Logs decimal numbers in binary format. Negatives are represented in 2's

**Table 8.22: Method definition - BinFormat (int8)**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

number system

AUTOSAR AP Release 18-03

<span id="page-32-3"></span>**[SWS\_LOG\_00032] conversion of a uint16 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Table 8.23: Method definition - BinFormat (uint16)**

<span id="page-32-4"></span>**[SWS\_LOG\_00033] conversion of an int16 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Description:** Logs decimal numbers in binary format. Negatives are represented in 2's

**Table 8.24: Method definition - BinFormat (int16)**

<span id="page-32-5"></span>**[SWS\_LOG\_00034] conversion of a uint32 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Table 8.25: Method definition - BinFormat (uint32)**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

mat (uint32) shall be defined as described in table [8.25.](#page-32-8) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin32 BinFormat(uint32\_t value) noexcept;

**Return value:** LogBin32 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

mat (int16) shall be defined as described in table [8.24.](#page-32-7) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin16 BinFormat(int16\_t value) noexcept;

**Return value:** LogBin16 type that has a built-in stream handler.

complement.

mat (uint16) shall be defined as described in table [8.23.](#page-32-6) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin16 BinFormat(uint16\_t value) noexcept;

**Return value:** LogBin16 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

<span id="page-32-0"></span>**8.2.13 BinFormat (uint16)**

<span id="page-32-6"></span>**Service name:** BinFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-32-1"></span>**8.2.14 BinFormat (int16)**

<span id="page-32-7"></span>**Service name:** BinFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-32-2"></span>**8.2.15 BinFormat (uint32)**

<span id="page-32-8"></span>**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

33 of 48

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

AUTOSAR AP Release 18-03

<span id="page-33-3"></span>**[SWS\_LOG\_00035] conversion of an int32 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Description:** Logs decimal numbers in binary format. Negatives are represented in 2's

**Table 8.26: Method definition - BinFormat (int32)**

<span id="page-33-4"></span>**[SWS\_LOG\_00036] conversion of a uint64 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Table 8.27: Method definition - BinFormat (uint64)**

<span id="page-33-5"></span>**[SWS\_LOG\_00037] conversion of an int64 into a binary value** d Method BinFor-

**Parameters (in):** value Decimal number to be converted into a binary value

**Description:** Logs decimal numbers in binary format. Negatives are represented in 2's

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

mat (int64) shall be defined as described in table [8.28.](#page-33-8) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin64 BinFormat(int64\_t value) noexcept;

**Return value:** LogBin64 type that has a built-in stream handler

complement.

mat (uint64) shall be defined as described in table [8.27.](#page-33-7) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin64 BinFormat(uint64\_t value) noexcept;

**Return value:** LogBin64 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

mat (int32) shall be defined as described in table [8.26.](#page-33-6) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Syntax:** LogBin32 BinFormat(int32\_t value) noexcept;

**Return value:** LogBin32 type that has a built-in stream handler.

complement.

<span id="page-33-0"></span>**8.2.16 BinFormat (int32)**

<span id="page-33-6"></span>**Service name:** BinFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-33-1"></span>**8.2.17 BinFormat (uint64)**

<span id="page-33-7"></span>**Service name:** BinFormat

*Parameters (inout):* None **Parameters (out):** None

**Exceptions:** None

<span id="page-33-2"></span>**8.2.18 BinFormat (int64)**

<span id="page-33-8"></span>**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

34 of 48

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

**Header file:** ara/log/logging.h

AUTOSAR AP Release 18-03

**Table 8.28: Method definition - BinFormat (int64)**

<span id="page-34-1"></span>**[SWS\_LOG\_00038]** d Method RawBuffer shall be defined as described in table [8.29.](#page-34-2)

**Syntax:** template <typename T> LogRawBuffer RawBuffer(const T&

**Table 8.29: Method definition - RawBuffer**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

value) noexcept;

**Description:** Logs raw binary data by providing a buffer

**Return value:** LogRawBuffer type that has a built-in stream handler

<span id="page-34-0"></span>**8.2.19 RawBuffer**

c*[\(RS\\_LT\\_00044\)](#page-10-8)*

35 of 48

<span id="page-34-2"></span>**Service name:** RawBuffer

**Parameters (in):** value **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Header file:** ara/log/logging.h

AUTOSAR AP Release 18-03

The Class LogStream represents a log message, allowing stream operators to be used

Normally applications would not use this class directly. Instead one of the log methods provided in the main logging API shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a LogStream object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the Flush() method for further information.

Once this temporary object gets out of scope, its destructor takes care that the mes-

The LogStream class supports natively the formats stated in chapter [8.2,](#page-27-0) it can be easily extended for other derived types by providing a stream operator that makes use

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

sage buffer is ready to be processed by the Logging framework.

<span id="page-35-2"></span>**8.3.1.1 Extending the Logging API to understand custom types**

<sup>6</sup> LogStream& operator<<(LogStream& out, const MyCustomType& value) {

<span id="page-35-0"></span>**8.3 Class definitions**

<span id="page-35-1"></span>**8.3.1 Class LogStream**

of already supported types.

<sup>7</sup> return (out << value.foo << value.bar);

<sup>10</sup> LogDebug () << MyCustomType{42, "The answer is"};

<sup>1</sup> struct MyCustomType {

Example:

<sup>4</sup> }; 5

<sup>8</sup> } 9

36 of 48

<sup>2</sup> int8\_t foo; <sup>3</sup> std::string bar;

for appending data.

**Note:**

AUTOSAR AP Release 18-03

<span id="page-36-2"></span>**[SWS\_LOG\_00039]** d Method LogStream::Flush shall be defined as described in

**Description:** Sends out the current log buffer and initiates a new message stream.

**Table 8.30: Method definition - LogStream::Flush**

Calling Flush() is only necessary if the LogStream object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block), than flush operation will be anyway done internally by the destructor. It is important to note that the Flush() command does not empty the buffer, but it forwards its current

<span id="page-36-3"></span>**[SWS\_LOG\_00040]** d Operator bool handler shall be defined as described in table

**Table 8.31: Operator definition - bool handler**

<span id="page-36-4"></span>**[SWS\_LOG\_00041]** d Operator uint8\_t handler shall be defined as described in

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** LogStream& operator(uint8\_t value) noexcept

**Syntax:** LogStream& operator(bool value) noexcept

**Description:** Appends given value to the internal message buffer.

<span id="page-36-0"></span>**8.3.1.2 LogStream::Flush**

table [8.30.](#page-36-5) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

**Note:**

<span id="page-36-5"></span>**Service name:** LogStream::Flush

**Header file:** ara/log/logstream.h

contents to the logging framework.

<span id="page-36-6"></span>**Service name:** bool handler

**Parameters (in):** bool value **Parameters (inout):** None **Parameters (out):** None

**Header file:** ara/log/logstream.h

<span id="page-36-7"></span>**Service name:** uint8\_t handler

**Parameters (in):** uint8\_t value

**Exceptions:** None

table [8.32.](#page-36-7) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

37 of 48

[8.31.](#page-36-6) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-36-1"></span>**8.3.1.3 Built-in operators for natively supported types:**

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Syntax:** void Flush() noexcept

AUTOSAR AP Release 18-03

**Exceptions:** None

table [8.33.](#page-37-4) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.34.](#page-37-5) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.35.](#page-37-6) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-37-3"></span>38 of 48

**Header file:** ara/log/logstream.h

<span id="page-37-4"></span>**Service name:** uint16\_t handler

**Parameters (in):** uint16\_t value

**Header file:** ara/log/logstream.h

<span id="page-37-5"></span>**Service name:** uint32\_t handler

**Parameters (in):** uint32\_t value

**Header file:** ara/log/logstream.h

<span id="page-37-6"></span>**Service name:** uint64\_t handler

**Parameters (in):** uint64\_t value

**Header file:** ara/log/logstream.h

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Table 8.32: Operator definition - uint8\_t handler**

<span id="page-37-0"></span>**[SWS\_LOG\_00042]** d Operator uint16\_t handler shall be defined as described in

**Table 8.33: Operator definition - uint16\_t handler**

<span id="page-37-1"></span>**[SWS\_LOG\_00043]** d Operator uint32\_t handler shall be defined as described in

**Table 8.34: Operator definition - uint32\_t handler**

<span id="page-37-2"></span>**[SWS\_LOG\_00044]** d Operator uint64\_t handler shall be defined as described in

**Table 8.35: Operator definition - uint64\_t handler**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** LogStream& operator(uint64\_t value) noexcept

**Syntax:** LogStream& operator(uint32\_t value) noexcept

**Syntax:** LogStream& operator(uint16\_t value) noexcept

AUTOSAR AP Release 18-03

**[SWS\_LOG\_00045]** d Operator int8\_t handler shall be defined as described in

**Table 8.36: Operator definition - int8\_t handler**

<span id="page-38-0"></span>**[SWS\_LOG\_00046]** d Operator int16\_t handler shall be defined as described in

**Table 8.37: Operator definition - int16\_t handler**

<span id="page-38-1"></span>**[SWS\_LOG\_00047]** d Operator int32\_t handler shall be defined as described in

**Table 8.38: Operator definition - int32\_t handler**

<span id="page-38-2"></span>**[SWS\_LOG\_00048]** d Operator int64\_t handler shall be defined as described in

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** LogStream& operator(int64\_t value) noexcept

**Syntax:** LogStream& operator(int32\_t value) noexcept

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator(int16\_t value) noexcept

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator(int8\_t value) noexcept

**Description:** Appends given value to the internal message buffer.

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

table [8.36.](#page-38-3) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-38-3"></span>**Service name:** int8\_t handler

**Parameters (in):** int8\_t value **Parameters (inout):** None **Parameters (out):** None

**Header file:** ara/log/logstream.h

<span id="page-38-4"></span>**Service name:** int16\_t handler

**Parameters (in):** int16\_t value

**Header file:** ara/log/logstream.h

<span id="page-38-5"></span>**Service name:** int32\_t handler

**Parameters (in):** int32\_t value

**Header file:** ara/log/logstream.h

<span id="page-38-6"></span>**Service name:** int64\_t handler

**Parameters (in):** int64\_t value

**Exceptions:** None

table [8.37.](#page-38-4) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.38.](#page-38-5) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.39.](#page-38-6) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

39 of 48

AUTOSAR AP Release 18-03

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

be defined as described in table [8.42.](#page-39-5) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-39-5"></span>**Service name:** null-terminated char string handler

**Return value:** Reference to a LogStream object

**Description:** Appends given value to the internal message buffer.

cept

**Parameters (in):** char\* value **Parameters (inout):** None **Parameters (out):** None

**Header file:** ara/log/logstream.h

**Exceptions:** None

40 of 48

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator(float value) noexcept

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator(double value) noexcept

**Description:** Appends given value to the internal message buffer.

**Table 8.39: Operator definition - int64\_t handler**

<span id="page-39-0"></span>**[SWS\_LOG\_00049]** d Operator float handler shall be defined as described in ta-

**Table 8.40: Operator definition - float handler**

<span id="page-39-1"></span>**[SWS\_LOG\_00050]** d Operator double handler shall be defined as described in

**Table 8.41: Operator definition - double handler**

<span id="page-39-2"></span>**[SWS\_LOG\_00051]** d Operator null-terminated char string handler shall

**Syntax:** LogStream& operator(const char\* const value) noex-

**Table 8.42: Operator definition - null-terminated char string handler**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Exceptions:** None

ble [8.40.](#page-39-3) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-39-3"></span>**Service name:** float handler

**Parameters (in):** float value **Parameters (inout):** None **Parameters (out):** None

**Header file:** ara/log/logstream.h

<span id="page-39-4"></span>**Service name:** double handler

**Parameters (in):** double value

**Header file:** ara/log/logstream.h

**Exceptions:** None

table [8.41.](#page-39-4) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Header file:** ara/log/logstream.h

AUTOSAR AP Release 18-03

<span id="page-40-0"></span>**8.3.1.4 Built-in operators for conversion types:**

**Parameters (in):** Reference to a LogHex8 value

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogHex16 value

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogHex32 value

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogHex64 value

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

table [8.43.](#page-40-5) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.44.](#page-40-6) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.45.](#page-40-7) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.46.](#page-40-8) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

41 of 48

<span id="page-40-5"></span>**Service name:** LogHex handler

**Header file:** ara/log/logstream.h

<span id="page-40-6"></span>**Service name:** LogHex16 handler

**Header file:** ara/log/logstream.h

<span id="page-40-7"></span>**Service name:** LogHex32 handler

**Header file:** ara/log/logstream.h

<span id="page-40-8"></span>**Service name:** LogHex64 handler

<span id="page-40-1"></span>**[SWS\_LOG\_00053]** d Operator LogHex8 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogHex8& value) noexcept

**Table 8.43: Operator definition - LogHex handler**

<span id="page-40-2"></span>**[SWS\_LOG\_00054]** d Operator LogHex16 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogHex16& value) noexcept

**Table 8.44: Operator definition - LogHex16 handler**

<span id="page-40-3"></span>**[SWS\_LOG\_00055]** d Operator LogHex32 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogHex32& value) noexcept

**Table 8.45: Operator definition - LogHex32 handler**

<span id="page-40-4"></span>**[SWS\_LOG\_00056]** d Operator LogHex64 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogHex64& value) noexcept

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.47.](#page-41-3) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.48.](#page-41-4) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.49.](#page-41-5) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

42 of 48

**Header file:** ara/log/logstream.h

<span id="page-41-3"></span>**Service name:** LogBin8 handler

**Header file:** ara/log/logstream.h

<span id="page-41-4"></span>**Service name:** LogBin16 handler

**Header file:** ara/log/logstream.h

<span id="page-41-5"></span>**Service name:** LogBin32 handler

**Header file:** ara/log/logstream.h

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogBin8 value

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogBin16 value

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to a LogBin32 value

**Return value:** Reference to a LogStream object

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Table 8.46: Operator definition - LogHex64 handler**

<span id="page-41-0"></span>**[SWS\_LOG\_00057]** d Operator LogBin8 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogBin8& value) noexcept

**Table 8.47: Operator definition - LogBin8 handler**

<span id="page-41-1"></span>**[SWS\_LOG\_00058]** d Operator LogBin16 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogBin16& value) noexcept

**Table 8.48: Operator definition - LogBin16 handler**

<span id="page-41-2"></span>**[SWS\_LOG\_00059]** d Operator LogBin32 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogBin32& value) noexcept

**Table 8.49: Operator definition - LogBin32 handler**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

<span id="page-42-2"></span>**[SWS\_LOG\_00060]** d Operator LogBin64 handler shall be defined as described in

**Syntax:** LogStream& operator(const LogBin64& value) noexcept

**Table 8.50: Operator definition - LogBin64 handler**

<span id="page-42-1"></span>**[SWS\_LOG\_00061]** d Operator LogRawBuffer handler shall be defined as de-

**Table 8.51: Operator definition - LogRawBuffer handler**

<span id="page-42-3"></span>**[SWS\_LOG\_00062]** d Operator std::string handler shall be defined as de-

**Syntax:** LogStream& operator(const std::string& value) noex-

**Table 8.52: Operator definition - std::string handler**

<span id="page-42-4"></span>**[SWS\_LOG\_00063]** d Operator LogLevel handler shall be defined as described in

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

**Syntax:** LogStream& operator(const LogRawBuffer& value)

table [8.50.](#page-42-5) c*[\(RS\\_LT\\_00046\)](#page-10-9)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-42-5"></span>**Service name:** LogBin64 handler

**Header file:** ara/log/logstream.h

<span id="page-42-0"></span>**8.3.1.5 Built-in operators for extra types:**

<span id="page-42-6"></span>**Service name:** LogRawBuffer handler

**Header file:** ara/log/logstream.h

scribed in table [8.52.](#page-42-7) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-42-7"></span>**Service name:** std::string handler

**Header file:** ara/log/logstream.h

cept

**Parameters (in):** Reference to a std::string value

**Return value:** Reference to a LogStream object

**Description:** Appends STL string to message buffer.

noexcept **Parameters (in):** Reference to a LogRawBuffer value

**Return value:** Reference to a LogStream object

**Description:** Appends plain binary data into message buffer.

scribed in table [8.51.](#page-42-6) c*[\(RS\\_LT\\_00044\)](#page-10-8)*

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

table [8.52.](#page-42-7) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

43 of 48

**Parameters (in):** Reference to a LogBin64 value

**Return value:** Reference to a LogStream object

**Description:** Appends given value to the internal message buffer.

AUTOSAR AP Release 18-03

**Service name:** LogLevel handler

**Header file:** ara/log/logstream.h

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

44 of 48

**Parameters (in):** Reference to a LogLevel value

**Return value:** Reference to a LogStream object

**Syntax:** LogStream& operator(LogLevel value) noexcept

**Description:** Appends LogLevel enum parameter as text into message.

**Table 8.53: Operator definition - LogLevel handler**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

AUTOSAR AP Release 18-03

The Class Logger represents a DLT logger context. DLT defines contexts which can

A context will be automatically registered against the DLT back-end during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the Logging framework. This means that the applications are not supposed to call the

<span id="page-44-3"></span>**[SWS\_LOG\_00064]** d LogStream LogFatal shall be defined as described in table

**Description:** Creates a LogStream object of Fatal severity that has to be used by passing arguments via the input stream operator "" .

**Table 8.54: LogStream definition - LogFatal**

<span id="page-44-4"></span>**[SWS\_LOG\_00065]** d LogStream LogError shall be defined as described in table

**Description:** Creates a LogStream object of Error severity that has to be used by passing arguments via the input stream operator "".

**Table 8.55: LogStream definition - LogError**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

be seen as logger instances within one application or process scope.

<span id="page-44-0"></span>**8.3.2 Class Logger**

Logger constructor themselves.

<span id="page-44-5"></span>**Service name:** Logger::LogFatal

**Header file:** ara/log/logger.h

<span id="page-44-6"></span>**Service name:** Logger::LogError

**Header file:** ara/log/logger.h

**Syntax:** LogStream LogFatal () noexcept;

**Syntax:** LogStream LogError () noexcept;

**Return value:** LogStream object of log level Error

**Return value:** LogStream object of log level Fatal

<span id="page-44-1"></span>**8.3.2.1 Logger::LogFatal**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-44-2"></span>**8.3.2.2 Logger::LogError**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

[8.55.](#page-44-6) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

45 of 48

[8.54.](#page-44-5) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

AUTOSAR AP Release 18-03

<span id="page-45-3"></span>**[SWS\_LOG\_00066]** d LogStream LogWarn shall be defined as described in table

**Description:** Creates a LogStream object of Warn severity that has to be used by passing arguments via the input stream operator "" .

**Table 8.56: LogStream definition - LogWarn**

<span id="page-45-4"></span>**[SWS\_LOG\_00067]** d LogStream LogInfo shall be defined as described in table [8.57.](#page-45-7)

**Description:** Creates a LogStream object of Info severity that has to be used by passing arguments via the input stream operator "" .

**Table 8.57: LogStream definition - LogInfo**

<span id="page-45-5"></span>**[SWS\_LOG\_00068]** d LogStream LogDebug shall be defined as described in table

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-45-0"></span>**8.3.2.3 Logger::LogWarn**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-45-1"></span>**8.3.2.4 Logger::LogInfo**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-45-2"></span>**8.3.2.5 Logger::LogDebug**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

[8.58.](#page-45-8) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

46 of 48

c*[\(RS\\_LT\\_00049\)](#page-10-7)*

<span id="page-45-6"></span>**Service name:** Logger::LogWarn

**Header file:** ara/log/logger.h

<span id="page-45-7"></span>**Service name:** Logger::LogInfo

**Header file:** ara/log/logger.h

<span id="page-45-8"></span>**Service name:** Logger::LogDebug

**Header file:** ara/log/logger.h

**Syntax:** LogStream LogDebug() noexcept;

**Return value:** LogStream object of log level Debug

**Syntax:** LogStream LogWarn() noexcept;

**Return value:** LogStream object of log level Warn

**Syntax:** LogStream LogInfo() noexcept;

**Return value:** LogStream object of log level Info

[8.56.](#page-45-6) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

AUTOSAR AP Release 18-03

**Description:** Creates a LogStream object of Debug severity that has to be used by passing arguments via the input stream operator "" .

**Table 8.58: LogStream definition - LogDebug**

<span id="page-46-3"></span>**[SWS\_LOG\_00069]** d LogStream LogVerbose shall be defined as described in table

**Description:** Creates a LogStream object of Verbose severity that has to be used by passing arguments via the input stream operator "" .

**Table 8.59: LogStream definition - LogVerbose**

<span id="page-46-2"></span>**[SWS\_LOG\_00070]** d Method Logger::IsLogEnabled shall be defined as de-

**Syntax:** bool IsLogEnabled(LogLevel logLevel) const noexcept;

**Return value:** True if desired log level satisfies the configured reporting level, otherwise

**Description:** The Application can check if the current configured log will pass desired

**Table 8.60: Method definition - Logger::IsLogEnabled**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-46-0"></span>**8.3.2.6 Logger::LogVerbose**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

<span id="page-46-1"></span>**8.3.2.7 Logger::IsLogEnabled**

**Parameters (in):** logLevel **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

47 of 48

**Header file:** ara/log/logger.h

scribed in table [8.60.](#page-46-5) c*[\(RS\\_LT\\_00045\)](#page-10-6)*

<span id="page-46-5"></span>**Service name:** Logger::IsLogEnabled

False.

log level..

**Header file:** ara/log/logger.h

<span id="page-46-4"></span>**Service name:** Logger::LogVerbose

**Syntax:** LogStream LogVerbose() noexcept;

**Return value:** LogStream object of log level Verbose

[8.59.](#page-46-4) c*[\(RS\\_LT\\_00049\)](#page-10-7)*

AUTOSAR AP Release 18-03

<span id="page-47-0"></span>**9 Configuration specification**

Specification [\[4\]](#page-7-5).

48 of 48

In general, this chapter defines configuration parameters and their clustering into con-

The Log and Trace configuration can be found in chapter 7.5 of AUTOSAR Manifest

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace

tainers, as well as Constraints (if it applies) and Published Information.

AUTOSAR AP Release 18-03