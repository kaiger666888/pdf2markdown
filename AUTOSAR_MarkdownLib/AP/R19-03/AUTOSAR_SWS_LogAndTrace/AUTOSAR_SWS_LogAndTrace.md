**Document Title** Specification of Log and Trace

**Document Change History**

• Changed APIs (Logstream, Logmanager, Logging)

• Changed initialization APIs

• Improved references • Log file definition

No content changes

Initial release

— AUTOSAR CONFIDENTIAL —

• Refactoring and editorial changes

• Refactoring and editorial changes • Log and Trace extensions added

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 853

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 57

writing from the publisher.

**Table of Contents**

3 of 57

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other Functional Clusters](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-25-0) 26

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.1 Type definitions](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.1 LogLevel](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.2 LogMode](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.3 LogHex8](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.4 LogHex16](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.5 LogHex32](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.6 LogHex64](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.7 LogBin8](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.1.8 LogBin16](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.1.9 LogBin32](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.1.10 LogBin64](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.1.11 LogRawBuffer](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[7.1 Necessary Parameters and Initialization](#page-11-1) . . . . . . . . . . . . . . . . . 12 [7.1.1 Application ID](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Application Description](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Default Log Level](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Log Mode](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4.1 Log File Path](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.5 Context ID](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.6 Context Description](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.7 Initialization of the Logging framework](#page-15-0) . . . . . . . . . . . . . 16 [7.2 Log Messages](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Conversion Functions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Log and Trace Timestamp](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Log and Trace Network Bandwith Limitation](#page-24-0) . . . . . . . . . . . . . . . 25

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[8.2.1 CreateLogger](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.2 HexFormat \(uint8\)](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.3 HexFormat \(int8\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.4 HexFormat \(uint16\)](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.5 HexFormat \(int16\)](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.6 HexFormat \(uint32\)](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.7 HexFormat \(int32\)](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.8 HexFormat \(uint64\)](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.9 HexFormat \(int64\)](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.10 BinFormat \(uint8\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.11 BinFormat \(int8\)](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.12 BinFormat \(uint16\)](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.13 BinFormat \(int16\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.14 BinFormat \(uint32\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.15 BinFormat \(int32\)](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.16 BinFormat \(uint64\)](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.17 BinFormat \(int64\)](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.18 RawBuffer](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3 Class definitions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.1 Class LogManager](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.2 Class LogStream](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.2.1 Extending the Logging API to understand custom types](#page-40-1) 41 [8.3.2.2 LogStream::Flush](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [8.3.2.3 Built-in operators for natively supported types](#page-41-1) . . . . 42 [8.3.2.4 Built-in operators for conversion types](#page-45-0) . . . . . . . . 46 [8.3.2.5 Built-in operators for extra types](#page-48-0) . . . . . . . . . . . . 49 [8.3.3 Class Logger](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.3.1 Logger::LogFatal](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 [8.3.3.2 Logger::LogError](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.3 Logger::LogWarn](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.4 Logger::LogInfo](#page-51-2) . . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.5 Logger::LogDebug](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.3.6 Logger::LogVerbose](#page-52-1) . . . . . . . . . . . . . . . . . . 53 [8.3.3.7 Logger::IsEnabled](#page-52-2) . . . . . . . . . . . . . . . . . . . 53

[A Mentioned Class Tables](#page-54-0) 55

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-4-0"></span>**1 Introduction and functional overview**

is standardized within the AUTOSAR consortium.

[AUTOSAR Adaptive Platform](#page-5-1) [Log and Trace](#page-5-2).

[Log and Trace](#page-5-2).

received logging frames.

[LT protocol](#page-5-5) refer to [\[1\]](#page-6-2).

tem.

5 of 57

This specification specifies the functionality of the [AUTOSAR Adaptive Platform](#page-5-1)

The [Log and Trace](#page-5-2) provides interfaces for [Adaptive Application](#page-5-3)s to forward logging information onto the communication bus, the console, or to the file system. Each of the provided logging information has its own severity level. For each severity level, a separate method is provided to be used by applications or [Adaptive Plat](#page-5-4)[form Service](#page-5-4)s, e.g. ara::com. In addition, utility methods are provided to convert decimal values into the hexadecimal numeral system, or into the binary numeral sys-

To pack the provided logging information into a standardized delivery and presentation format, a protocol is needed. For this purpose, the [LT protocol](#page-5-5) can be used, which

The [LT protocol](#page-5-5) can add additional information to the provided logging information. This information can be used by a [Logging client](#page-5-6) to relate, sort or filter the

Detailed information regarding the use cases and the [LT protocol](#page-5-5) itself are provided by the PRS Log and Trace protocol specification. For more information regarding the

**Figure 1.1: Architecture overview**

Furthermore, this document introduces additional specification extensions for the

— AUTOSAR CONFIDENTIAL —

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Description:**

PRS document [\[1\]](#page-6-2)

<span id="page-5-13"></span>logging context Log message Log message, including message header(s)

<span id="page-5-11"></span>Logging back-end Implementation of the [LT protocol](#page-5-5), e.g. [DLT](#page-5-8)

L&T Acronym for [Log and Trace](#page-5-2)

[work](#page-5-9)

**Term Description**

<span id="page-5-17"></span><span id="page-5-10"></span><span id="page-5-7"></span><span id="page-5-4"></span><span id="page-5-3"></span><span id="page-5-1"></span>Adaptive Application see [\[2\]](#page-6-3) AUTOSAR Glossary Application see [\[2\]](#page-6-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-6-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-6-3) AUTOSAR Glossary Manifest see [\[2\]](#page-6-3) AUTOSAR Glossary Executable see [\[2\]](#page-6-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-6-3) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-6-3) AUTOSAR Glossary Machine see [\[2\]](#page-6-3) AUTOSAR Glossary Service see [\[2\]](#page-6-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-6-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-6-3) AUTOSAR Glossary

<span id="page-5-2"></span>Log and Trace The official [Functional Cluster](#page-5-7) name that manages the logging

<span id="page-5-12"></span>Logging API The main logging interface towards user applications as a library

<span id="page-5-15"></span><span id="page-5-9"></span>Logging framework Implementation of the software solution used for logging purposes Logging instance The class that enables the logging functionality and handles a single

<span id="page-5-16"></span><span id="page-5-8"></span>Log severity level Meta information about the severity of a passed logging information DLT Diagnostics Log and Trace - a GENIVI Log and Trace daemon imple-

The following technical terms used throughout this document are defined in the official [\[2\]](#page-6-3) AUTOSAR Glossary or [\[3\]](#page-6-4) TPS Manifest Specification – they are repeated here for

**Table 2.1: Glossary-defined Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-5-14"></span>Application process An executable instance (process) that is running on a [Machine](#page-5-10)

mentation of the [LT protocol](#page-5-5)

<span id="page-5-5"></span>LT protocol Original name of the protocol itself (Log and Trace), specified in the

<span id="page-5-6"></span>Logging Client An external tool which can remotely interact with the [Logging frame-](#page-5-9)

**Abbreviation /**

**Acronym:**

tracing purposes.

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-2"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_TR\_Glossary

<span id="page-6-5"></span>[4] Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

AUTOSAR\_SWS\_TimeSync

<span id="page-6-4"></span>[3] Specification of Manifest

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-6"></span>[5] Specification of Time Synchronization for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-6-1"></span>**3.1 Input documents**

<span id="page-6-3"></span>[2] Glossary

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

8 of 57

The provided [Logging framework](#page-5-9) API is designed to be independent from the underlying [Logging back-end](#page-5-11) implementation and as such doesn't impose limitations.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-7-1"></span>**4.1 Limitations**

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR [AUTOSAR Adaptive Platform](#page-5-1) and

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

There are no dependencies to other [Functional Cluster](#page-5-7)s.

<span id="page-8-1"></span>**5.1 Platform dependencies**

therefore depends on it.

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-1"></span>**[RS\_LT\_00003]** Applications shall

<span id="page-9-7"></span>**[RS\_LT\_00017]** Each log and trace

<span id="page-9-8"></span>**[RS\_LT\_00030]** Monitoring and

<span id="page-9-5"></span>**[RS\_LT\_00044]** Provide raw buffer

<span id="page-9-4"></span>**[RS\_LT\_00045]** Check the current

<span id="page-9-2"></span>**[RS\_LT\_00047]** Initialization and

<span id="page-9-3"></span>**[RS\_LT\_00048]** Meta information

10 of 57

registration.

about Applications.

<span id="page-9-6"></span>**[RS\_LT\_00046]** Conversion functions

**Requirement Description Satisfied by**

module.

module.

content.

severity level.

have the possibility to send log or trace messages to the LT

message shall contain a timestamp, which will be added to the message during reception of the message in the LT

shaping of LT log and trace event amount .

for hexadecimal and binary values.

The following table references the requirements specified in RS Log And Trace [\[4\]](#page-6-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_LOG\\_00002\]](#page-15-1)

[\[SWS\\_LOG\\_00082\]](#page-22-1) [\[SWS\\_LOG\\_00083\]](#page-22-2) [\[SWS\\_LOG\\_00091\]](#page-22-3) [\[SWS\\_LOG\\_00092\]](#page-22-4) [\[SWS\\_LOG\\_00093\]](#page-22-5) [\[SWS\\_LOG\\_00094\]](#page-22-6)

[\[SWS\\_LOG\\_00090\]](#page-24-1) [\[SWS\\_LOG\\_00095\]](#page-24-2)

[\[SWS\\_LOG\\_00014\]](#page-19-0) [\[SWS\\_LOG\\_00038\]](#page-36-2)

[\[SWS\\_LOG\\_00007\]](#page-16-0) [\[SWS\\_LOG\\_00070\]](#page-52-3)

[\[SWS\\_LOG\\_00015\]](#page-21-1) [\[SWS\\_LOG\\_00016\]](#page-21-2) [\[SWS\\_LOG\\_00017\]](#page-21-3) [\[SWS\\_LOG\\_00022\]](#page-29-3) [\[SWS\\_LOG\\_00023\]](#page-30-3) [\[SWS\\_LOG\\_00024\]](#page-30-4) [\[SWS\\_LOG\\_00025\]](#page-30-5) [\[SWS\\_LOG\\_00026\]](#page-31-2) [\[SWS\\_LOG\\_00027\]](#page-31-3) [\[SWS\\_LOG\\_00028\]](#page-32-2) [\[SWS\\_LOG\\_00029\]](#page-32-3) [\[SWS\\_LOG\\_00030\]](#page-33-2) [\[SWS\\_LOG\\_00031\]](#page-33-3) [\[SWS\\_LOG\\_00032\]](#page-34-2) [\[SWS\\_LOG\\_00033\]](#page-34-3) [\[SWS\\_LOG\\_00034\]](#page-35-3) [\[SWS\\_LOG\\_00035\]](#page-35-4) [\[SWS\\_LOG\\_00036\]](#page-35-5) [\[SWS\\_LOG\\_00037\]](#page-36-3) [\[SWS\\_LOG\\_00051\]](#page-49-0) [\[SWS\\_LOG\\_00053\]](#page-45-1) [\[SWS\\_LOG\\_00054\]](#page-46-0) [\[SWS\\_LOG\\_00055\]](#page-46-1) [\[SWS\\_LOG\\_00056\]](#page-46-2) [\[SWS\\_LOG\\_00057\]](#page-47-0) [\[SWS\\_LOG\\_00058\]](#page-47-1) [\[SWS\\_LOG\\_00059\]](#page-47-2) [\[SWS\\_LOG\\_00060\]](#page-48-1) [\[SWS\\_LOG\\_00061\]](#page-45-2) [\[SWS\\_LOG\\_00062\]](#page-48-2) [\[SWS\\_LOG\\_00063\]](#page-49-1) [\[SWS\\_LOG\\_00108\]](#page-25-5) [\[SWS\\_LOG\\_00109\]](#page-26-3) [\[SWS\\_LOG\\_00110\]](#page-26-4) [\[SWS\\_LOG\\_00111\]](#page-26-5) [\[SWS\\_LOG\\_00112\]](#page-27-3) [\[SWS\\_LOG\\_00113\]](#page-27-4) [\[SWS\\_LOG\\_00114\]](#page-27-5) [\[SWS\\_LOG\\_00115\]](#page-28-2) [\[SWS\\_LOG\\_00116\]](#page-28-3)

[\[SWS\\_LOG\\_00120\]](#page-21-4)

[\[SWS\\_LOG\\_00004\]](#page-15-3)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_LOG\\_00003\]](#page-15-2) [\[SWS\\_LOG\\_00004\]](#page-15-3)

[\[SWS\\_LOG\\_00008\]](#page-19-1) [\[SWS\\_LOG\\_00008\]](#page-19-1) [\[SWS\\_LOG\\_00009\]](#page-19-2) [\[SWS\\_LOG\\_00010\]](#page-19-3) [\[SWS\\_LOG\\_00011\]](#page-19-4) [\[SWS\\_LOG\\_00012\]](#page-19-5) [\[SWS\\_LOG\\_00013\]](#page-19-6) [\[SWS\\_LOG\\_00018\]](#page-25-6) [\[SWS\\_LOG\\_00039\]](#page-41-2) [\[SWS\\_LOG\\_00040\]](#page-41-3) [\[SWS\\_LOG\\_00041\]](#page-41-4) [\[SWS\\_LOG\\_00042\]](#page-42-0) [\[SWS\\_LOG\\_00043\]](#page-42-1) [\[SWS\\_LOG\\_00044\]](#page-42-2) [\[SWS\\_LOG\\_00045\]](#page-43-0) [\[SWS\\_LOG\\_00046\]](#page-43-1) [\[SWS\\_LOG\\_00047\]](#page-43-2) [\[SWS\\_LOG\\_00048\]](#page-44-0) [\[SWS\\_LOG\\_00049\]](#page-44-1) [\[SWS\\_LOG\\_00050\]](#page-44-2) [\[SWS\\_LOG\\_00065\]](#page-51-3) [\[SWS\\_LOG\\_00066\]](#page-51-4) [\[SWS\\_LOG\\_00067\]](#page-51-5) [\[SWS\\_LOG\\_00068\]](#page-52-4)

[\[SWS\\_LOG\\_00005\]](#page-15-4) [\[SWS\\_LOG\\_00006\]](#page-16-1) [\[SWS\\_LOG\\_00021\]](#page-29-4) [\[SWS\\_LOG\\_00097\]](#page-38-2) [\[SWS\\_LOG\\_00098\]](#page-38-3) [\[SWS\\_LOG\\_00100\]](#page-38-4)

[\[SWS\\_LOG\\_00069\]](#page-52-5)

[\[SWS\\_LOG\\_00101\]](#page-39-0)

[\[SWS\\_LOG\\_00019\]](#page-25-7)

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

Information.

Information.

<span id="page-10-0"></span>**[RS\_LT\_00052]** Early logging. [\[SWS\\_LOG\\_00001\]](#page-15-5)

targets.

<span id="page-10-2"></span>**[RS\_LT\_00049]** Providing Logging

<span id="page-10-1"></span>**[RS\_LT\_00050]** Grouping of Logging

<span id="page-10-3"></span>**[RS\_LT\_00051]** Logging Information

<span id="page-11-0"></span>**7 Functional specification**

The following functionalities are provided:

file system.

chapter [7.3\)](#page-21-0)

This specification defines the usage of the defined C++ [Logging API](#page-5-12) for the [Log](#page-5-2) [and Trace](#page-5-2). [Adaptive Application](#page-5-3)s can use these functions to forward [Log](#page-5-13) [message](#page-5-13)s to various sinks, for example the network, a serial bus, the console or the

2) Utility methods to convert decimal values into hexadecimal or binary values (see

To be able to distinguish the logs of different application instances within a system (e.g. an ECU or even the whole vehicle), every [Application process](#page-5-14), in that system,

In order to be able to distinguish the logs from different logical groups within an [Appli](#page-5-14)[cation process](#page-5-14), for every context within an [Application process](#page-5-14) a particular ID and a description has to be assigned. Every [Application process](#page-5-14) can have an

[Machine](#page-55-0)-specific configuration settings for the Log and Trace functional cluster are collected in [LogAndTraceInstantiation](#page-54-1). The [Application process](#page-5-14)es using the [Logging framework](#page-5-9) need to supply the following configuration through the ap-

• The default log level, if not set through the manifest a default predifiend value is

• The log file path, in case of a specific log mode that indicates logging to a file

The [Application process](#page-5-14) using the [Logging framework](#page-5-9) creates a [Logging](#page-5-15) [instance](#page-5-15) per context. The context is defined at creation of the [Logging instance](#page-5-15)

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

1) Methods for initializing the [Logging framework](#page-5-9) (see chapter [7.2\)](#page-17-0)

3) Automatic timestamping of [Log message](#page-5-13)s (see chapter [7.4\)](#page-22-0)

4) Log and trace network bandwith limitation (see chapter [7.5\)](#page-24-0)

arbitrary amount of contexts, but at least one – the default context.

<span id="page-11-1"></span>**7.1 Necessary Parameters and Initialization**

The concept of identifying the user application:

has to get a particular ID and a description.

The concept of log contexts:

plication execution manifest:

• Application description

and the following information should be provided:

• Application ID

• The log mode

set

• The default log level, if not set through the manifest a default predifiend value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-5-9) actual implementation, i.e. [Logging back-end](#page-5-11), the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-5-14) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [logTraceProcessId](#page-56-0) in the [Process](#page-56-1) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-5-14), meaning if the same [Application process](#page-5-14) is started multiple times it shall have an own ID per instance.

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [logTraceProcessDesc](#page-56-2) in the [Process](#page-56-1) is an optional setting that allows to describe the [logTraceProcessId](#page-56-0) as descriptive text.

The [Log severity level](#page-5-16) represents the severity of the log messages. Severity levels are defined in chapter [7.2.](#page-17-0) [logTraceDefaultLogLevel](#page-56-3) in the [Process](#page-56-1) defines

Each initiated log message is qualified with such a severity level. The default [Log](#page-5-16) [severity level](#page-5-16) is set through the application configuration per [Application](#page-5-14) [process](#page-5-14). The [Log severity level](#page-5-16) acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the [Logging framework](#page-5-9),

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

the initial log reporting level for the application instance.

• Context ID

<span id="page-12-0"></span>**7.1.1 Application ID**

set

message.

<span id="page-12-1"></span>**7.1.2 Application Description**

<span id="page-12-2"></span>**7.1.3 Default Log Level**

while the others are ignored.

13 of 57

**Note**:

• Context description

The default [Log severity level](#page-5-16) is the initially configured log reporting level for a

The [Application process](#page-5-14) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying back-end. E.g. remotely via a [Logging client](#page-5-6) for example [DLT](#page-5-8) Viewer. The same applies for the

The design rationale for providing an initial default [Log severity level](#page-5-16) application wide against having per context default [Log severity level](#page-5-16)s is the following:

Depending on the [Logging framework](#page-5-9) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-5-13) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsbile to populate this information in the application execution manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [logTraceLogMode](#page-56-4) is equivalent to the log mode described here, for more information see [\[3\]](#page-6-4). [logTraceLogMode](#page-56-4) in the

• It simplifies the API usage. Otherwise the user will have to define a context default

certain [Application process](#page-5-14), though it can be overriden per context.

[Log severity level](#page-5-16) for each group before using the API.

• The context separation of [Log message](#page-5-13)s is possible during runtime.

[Process](#page-56-1) defines the destination to which the log messages will be forwarded.

**Figure 7.1: Log mode**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

context reporting level.

<span id="page-13-0"></span>**7.1.4 Log Mode**

As shown in the diagram, once the log mode is set to use the [Logging back-end](#page-5-11) the configuration is of that back-end is centralized in the [Machine](#page-55-0) manifest configuration. For example, the [Logging back-end](#page-5-11) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-55-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-5-13)s is configured with the [EthernetNetworkConfiguration](#page-54-2) that is aggregated by the [LogAndTra-](#page-54-1)

In case the log mode is set to log to a file, a destination directory path needs to be provided. [logTraceFilePath](#page-56-5) in the [Process](#page-56-1) defines the destination file to which the logging information is passed. This option is provided for development, integration

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-5-14). The Context ID is passed as a string value. Depending on the actual implementation of the [Logging back-end](#page-5-11), the length of the Context ID might be limited. Context ID is unique in the scope of an [Application](#page-5-14) [process](#page-5-14) and as such the developer is responsible for assigning it and this information is not modeled in the manifest. There is no need for uniqueness of Context IDs across multiple different [Application process](#page-5-14)es as the Application ID will be the

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-5-14)es and therefore are running within the [Appli](#page-5-14)[cation process](#page-5-14)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-5-14). In order to distinguish the internal library logs from the [Application process](#page-5-14) logs or from other library logs within same process, each library might need to reserve its own Context IDs system wide –

Since the length of the Context ID can be quite short, an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

at least when it shall be used by more than one [Application process](#page-5-14).

the Context description is implementation dependent.

[ceInstantiation](#page-54-1) in the role [networkConfiguration](#page-54-3).

and prototyping purposes and is not suitable for production.

<span id="page-14-0"></span>**7.1.4.1 Log File Path**

<span id="page-14-1"></span>**7.1.5 Context ID**

differentiator.

<span id="page-14-2"></span>**7.1.6 Context Description**

**Note**:

<span id="page-15-0"></span>**7.1.7 Initialization of the Logging framework**

the AUTOSAR Meta-Model as described above.

system or the communication bus.

an implementation detail. c*[\(RS\\_LT\\_00052\)](#page-10-0)*

<span id="page-15-5"></span>mation.

<span id="page-15-3"></span>*[\(RS\\_LT\\_00047\)](#page-9-2)*

- A unique application ID

c*[\(RS\\_LT\\_00047,](#page-9-2) [RS\\_LT\\_00048\)](#page-9-3)*

- The log mode

**Note:**

16 of 57

- An application description

- The default [Log severity level](#page-5-16)

<span id="page-15-4"></span>be supported, hence not all of the properties will be used.

Before the logging information can be processed, the [Logging framework](#page-5-9) needs to be initialized. In order to initialize the [Logging framework](#page-5-9), the mandatory information needs to be provided to the [Logging framework](#page-5-9). The essential information for the [Logging framework](#page-5-9) is extracted from the application execution manifest and

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

From the [Application process](#page-5-14)' perspective, the [Logging framework](#page-5-9) is intialized and a logger instance is created when an [Application process](#page-5-14) decides to register a logging context. These contexts are used to logically cluster logging infor-

**[SWS\_LOG\_00001]**{DRAFT} d All messages logged before the initialization of the [Logging framework](#page-5-9) is done shall be stored inside a FIFO-buffer with a limited size, i.e the oldest entries are discarded if the buffer is exceeded. The size of the buffer is

<span id="page-15-1"></span>**[SWS\_LOG\_00002]**{DRAFT} d In case of any errors occurring inside the [Logging](#page-5-9) [framework](#page-5-9) or underlying system, it is intended to not bother the [Application pro](#page-5-14)[cess](#page-5-14) and silently discard the function calls. For this purpose, the relevant interfaces

<span id="page-15-2"></span>**[SWS\_LOG\_00003]**{DRAFT} d Before [Log message](#page-5-13)s can be processed, the CreateLogger() function needs to be called. The first call of the function initializes the [Logging framework](#page-5-9) for the application and creates a valid logging context. c

**[SWS\_LOG\_00004]**{DRAFT} d The application execution manifest should provide the

- The directory path (only necessary if LogMode::kFile is given as log mode)

Depending on the [Logging framework](#page-5-9) implementation not all of the features might

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

neither specify return values nor throw exceptions. c*[\(RS\\_LT\\_00003\)](#page-9-1)*

following information for the [Logging framework](#page-5-9) to be initialized:

**[SWS\_LOG\_00005]**{DRAFT} d The function CreateLogger() shall create a logger context instance internally inside the [Logging framework](#page-5-9) and return it as reference to the using application. Before a [Log message](#page-5-13) can be processed, at least one logger

This strong ownership relationship of contexts to the [Logging framework](#page-5-9) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging back-end](#page-5-11), its lifetime must be ensured

<span id="page-16-1"></span>**[SWS\_LOG\_00006]**{DRAFT} d By calling CreateLogger(), the following parame-

- The [Log severity level](#page-5-16) (as an optional parameter, defaults to

<span id="page-16-0"></span>**[SWS\_LOG\_00007]**{DRAFT} d [Application process](#page-5-14)es should be able to check if a desired [Log severity level](#page-5-16) is configured through the function IsLogEnabled(). This mechanism conserves CPU and memory resources that are used during preparation of logging information, as this logging information is filtered by the

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

context shall be available. c*[\(RS\\_LT\\_00050\)](#page-10-1)*

until the end of the [Application process](#page-5-14).

[Logging framework](#page-5-9) later on. c*[\(RS\\_LT\\_00045\)](#page-9-4)*

ters need to be provided:

- The context ID

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

17 of 57

- The context description

LogLevel::kWarn)

**Note:**

The [Logging framework](#page-5-9) offers stream based API for [Log message](#page-5-13) creation that

- De-facto standard way of concatenating args in C++ or in other words, passing

C++ stream operators translates to normal function calls after compilation, it is just another syntax, there is no difference compared to functions having a variadic argument

To forward log messages to the [Logging framework](#page-5-9), C++ interfaces are provided.

- Info (Informational log messages providing high level understanding of the pro-

- Debug (Detailed debug information used during development - call stacks, line

- Verbose (Verbose information with insight into the behavior of the system without

Off is not applicable for [Log message](#page-5-13)s. This level can be used to set reporting level for the [Logging framework](#page-5-9) either initially through the configuration of the application

For having separate functions per [Log severity level](#page-5-16) vs. passing the level as

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Design rationale for having insert stream based API vs. function-like solutions:

- Enables easy way of having a multi-line message builder

For every [Log severity level](#page-5-16), a separate function call is foreseen.

- Error (Error messages with impact on correct functionality)

- Warn (Warning messages if correct behavior cannot be ensured)

numbers or raw data to perform stepwise problem localization)

- Convenient usage of the API, less to type, clearer reading

pack. Actually compilers expand them in the same way.

The following [Log severity level](#page-5-16)s are defined:

exposing any critical or sensitive data)

- Technically no difference, just a shortcut

- Off (Logging data is turned off)

- Fatal (Fatal system errors)

<span id="page-17-0"></span>**7.2 Log Messages**

data to objects

**Performance remark**:

gram flow)

or during runtime.

**Design Rationale**:

parameter to a generic function:

**Note**:

18 of 57

supports certain data types described below.

- Convenient usage for developers

Each of the [Log message](#page-5-13)s is represented as a stream object which is an instance of

By calling one of the Log\*() functions, a temporary unnamed LogStream object will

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

It is also possible to use the [Logging API](#page-5-12) in an alternative way by storing a LogStream object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the [Logging framework](#page-5-9), the Flush() method needs to be called, otherwise the buffer will be processed when the object dies, i.e. when the variable goes out of scope, at the

Due to the fact that a LogStream is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance depends on the [Logging framework](#page-5-9) implementation. However the main goal of this alternative

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

usage of the [Logging API](#page-5-12) is to get the multi-line builder functionality.

be created with a scoped life time, that lasts until the end of the statement.

- Required **destructor** semantic to express **end-of-statement**

the LogStream class.

solution (e.g. std::cout):

**Performance remark**:

detail of the Logging framework.

Log\*() function call.

end of the function block.

**Performance remark**:

19 of 57

**Store LogStream objects in a variable**:

It is highly advised NOT to hold global LogStream objects in multi-threaded [Appli](#page-5-17)[cation](#page-5-17)s, because then concurrent access protection will no longer be covered by the

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

**New line**: Because of convenience purposes the [Logging framework](#page-5-9) automatically

**[SWS\_LOG\_00008]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Fatal, the API LogFatal() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-2"></span>**[SWS\_LOG\_00009]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Error, the API LogError() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-3"></span>**[SWS\_LOG\_00010]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Warning, the API LogWarn() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c

<span id="page-19-4"></span>**[SWS\_LOG\_00011]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Info, the API LogInfo() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-5"></span>**[SWS\_LOG\_00012]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Debug, the API LogDebug() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-6"></span>**[SWS\_LOG\_00013]**{DRAFT} d To initiate a [Log message](#page-5-13) with the Log level Verbose, the API LogVerbose() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

ior. This applies for the whole [Logging API](#page-5-12).

<span id="page-19-1"></span>appends a newline to the [Log message](#page-5-13).

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

**Note**:

[Logging API](#page-5-12).

**Usage examples**:

<sup>3</sup> // the block is was created

<sup>8</sup> localLogInfo.Flush();

*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-0"></span>*[\(RS\\_LT\\_00049\)](#page-10-2)*

**[SWS\_LOG\_00014]**{DRAFT} d To log raw data by providing a buffer, the API Raw-

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Buffer() shall be called. c*[\(RS\\_LT\\_00044\)](#page-9-5)*

<span id="page-21-0"></span>**7.3 Conversion Functions**

format instead of decimal format.

tation. c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-21-3"></span>*[\(RS\\_LT\\_00046\)](#page-9-6)*

*[\(RS\\_LT\\_00046\)](#page-9-6)*

22 of 57

numbers into the hexadecimal or binary system.

Sometimes it makes sense to represent integer numbers in hexadecimal or binary

For this purpose, the following functions are defined to convert provided decimal

<span id="page-21-4"></span>**[SWS\_LOG\_00120]**{DRAFT} d Dedicated conversion functions are provided for conversion of positive decimal numbers into a string with hexadecimal or binary represen-

<span id="page-21-1"></span>**[SWS\_LOG\_00015]**{DRAFT} d Dedicated conversion functions are provided for conversion of decimal numbers into a string with hexadecimal or binary representation, where the most significant bit shall be set to '1' for negative numbers. c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-21-2"></span>**[SWS\_LOG\_00016]**{DRAFT} d Function HexFormat() shall provide functionality to convert an integer decimal number into a string with hexadecimal representation. c

**[SWS\_LOG\_00017]**{DRAFT} d Function BinFormat() shall provide functionality to convert an integer decimal number into a string with binary representation. c

— AUTOSAR CONFIDENTIAL —

<span id="page-22-0"></span>**7.4 Log and Trace Timestamp**

which is bus agnostic.

information).

*[\(RS\\_LT\\_00017\)](#page-9-7)*

<span id="page-22-6"></span>*[\(RS\\_LT\\_00017\)](#page-9-7)*

23 of 57

The [Log and Trace](#page-5-2) information is transmitted by means of the [LT protocol](#page-5-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[4\]](#page-6-5) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-5-7) [Cluster](#page-5-7). The now() method is used by the [Adaptive Application](#page-5-3)s in order to

According to the requirement [TPS\_MANI\_03162], the referece time base is derived

**[SWS\_LOG\_00082]**{DRAFT} d [Log and Trace](#page-5-2) shall have accesss to a synchronized time base. The attribute [timeBaseResource](#page-54-4) in [LogAndTraceInstantia-](#page-54-1)

<span id="page-22-2"></span>**[SWS\_LOG\_00083]**{DRAFT} d In case there is no time base resource referenced by the [Log and Trace](#page-5-2) module in the manifest configuration, no timestamp information

<span id="page-22-3"></span>**[SWS\_LOG\_00091]**{DRAFT} d When the CreateLogger() function is called for the first time in a process, [Log and Trace](#page-5-2) shall send a message indicating whether the used time base is a local time base or a globally synchronized time base. c

<span id="page-22-4"></span>**[SWS\_LOG\_00092]**{DRAFT} d If the referenced time base changes, [Log and](#page-5-2) [Trace](#page-5-2) shall provide a trace message informing about this change. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

• loses synchronicity (i.e. there is an interruption on the network communication)

[Log and Trace](#page-5-2) shall inform via a trace message of such loss of synchronicity. c

[Log and Trace](#page-5-2) shall inform via a trace message that the time base has been updated and it shall provide the delta value (i.e. the difference between the updated time base and the previous time base). A signed data type shall be used to indicate if the

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

• it is updated presenting a leap jump (either to the future or to the past)

retrieve the current time from the TS (refer to [\[5\]](#page-6-6) for more information).

<span id="page-22-1"></span>from the machine manifest [timeBaseResource](#page-54-4).

shall be transmitted. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

[tion](#page-54-1) shall be used to identify the time base. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

<span id="page-22-5"></span>**[SWS\_LOG\_00093]**{DRAFT} d If the referenced time base:

**[SWS\_LOG\_00094]**{DRAFT} d If the referenced time base:

• is a globally synchronized time base

• is a globally synchronized time base

leap jump has been done into the past (a negative value) or into the future (positive

At the moment there is no standardized format for the trace messages. Therefore, it

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

should be considered that there are implementation specific messages.

value). c*[\(RS\\_LT\\_00017\)](#page-9-7)*

**Note:**

<span id="page-24-0"></span>**7.5 Log and Trace Network Bandwith Limitation**

is lost. c*[\(RS\\_LT\\_00030\)](#page-9-8)*

25 of 57

<span id="page-24-1"></span>**[SWS\_LOG\_00090]**{DRAFT} d The bandwith consumption, effectively the speed at which the [Log message](#page-5-13)s are being sent on the network bus shall not be higher than

<span id="page-24-2"></span>**[SWS\_LOG\_00095]**{DRAFT} d When [Log and Trace](#page-5-2) receives a high load of trace information, generated at the same time, from multiple [Adaptive Application](#page-5-3)s, it shall buffer this data internally so it can be sent continuously and so that no information

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

60 percent of the total possible bandwidth of the network bus. c*[\(RS\\_LT\\_00030\)](#page-9-8)*

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-6"></span>**[SWS\_LOG\_00018]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::log::LogLevel *Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h" *Description:* List of possible severity levels .

kOff= 0x00 No logging.

kRemote= 0x01 Sent remotely. kFile= 0x02 Save to file.

*Description:* Log mode. Flags, used to configure the sink for log messages.

kConsole= 0x04 Forward to console.

*Notes:* In order to combine flags, at least the OR and AND operators needs to be provided for this type.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

kFatal= 0x01 Fatal error, not recoverable.

kError= 0x02 Error with impact to correct functionality. kWarn= 0x03 Warning if correct behavior cannot be ensured. kInfo= 0x04 Informational, providing high level understanding.

kDebug= 0x05 Detailed information for programmers.

kVerbose= 0x06 Extra-verbose debug messages (highest grade of information)

<span id="page-25-1"></span>**8.1 Type definitions**

<span id="page-25-2"></span>**8.1.1 LogLevel**

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-25-3"></span>**8.1.2 LogMode**

c*[\(RS\\_LT\\_00051\)](#page-10-3)*

<span id="page-25-4"></span>**8.1.3 LogHex8**

26 of 57

<span id="page-25-5"></span>**[SWS\_LOG\_00108]**{DRAFT} d

*Values:*

<span id="page-25-7"></span>**[SWS\_LOG\_00019]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::log::LogMode *Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h"

*Values:*

Helper struct that is utilized as custom type. Holds an integer value that will be logged with a

*Kind:* struct

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-26-0"></span>**8.1.4 LogHex16**

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-26-1"></span>**8.1.5 LogHex32**

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-26-2"></span>**8.1.6 LogHex64**

27 of 57

<span id="page-26-3"></span>**[SWS\_LOG\_00109]**{DRAFT} d

<span id="page-26-4"></span>**[SWS\_LOG\_00110]**{DRAFT} d

<span id="page-26-5"></span>**[SWS\_LOG\_00111]**{DRAFT} d

*Symbol:* ara::log::LogHex32 *Scope:* namespace ara::log

*Syntax:* struct LogHex32 {...}; *Header file:* #include "ara/log/logstream.h"

*Description:* Represents a 32 bit hexadecimal value data type .

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* struct

*Symbol:* ara::log::LogHex16 *Scope:* namespace ara::log

*Syntax:* struct LogHex16 {...}; *Header file:* #include "ara/log/logstream.h"

*Description:* Represents a 16 bit hexadecimal value data type .

*Kind:* struct

*Symbol:* ara::log::LogHex8 *Scope:* namespace ara::log

*Syntax:* struct LogHex8 {...}; *Header file:* #include "ara/log/logstream.h"

*Description:* Represents a 8 bit hexadecimal value data type .

special format.

*Kind:* struct

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-27-0"></span>**8.1.7 LogBin8**

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-27-1"></span>**8.1.8 LogBin16**

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-27-2"></span>**8.1.9 LogBin32**

28 of 57

*Symbol:* ara::log::LogHex64 *Scope:* namespace ara::log

<span id="page-27-3"></span>**[SWS\_LOG\_00112]**{DRAFT} d

*Symbol:* ara::log::LogBin8 *Scope:* namespace ara::log

<span id="page-27-4"></span>**[SWS\_LOG\_00113]**{DRAFT} d

*Symbol:* ara::log::LogBin16 *Scope:* namespace ara::log

<span id="page-27-5"></span>**[SWS\_LOG\_00114]**{DRAFT} d

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* struct LogBin16 {...}; *Header file:* #include "ara/log/logstream.h" *Description:* Represents a 16 bit binary data type .

*Kind:* struct

*Syntax:* struct LogBin8 {...}; *Header file:* #include "ara/log/logstream.h" *Description:* Represents a 8 bit binary data type .

*Kind:* struct

*Syntax:* struct LogHex64 {...}; *Header file:* #include "ara/log/logstream.h"

*Description:* Represents a 64 bit hexadecimal value data type .

*Kind:* struct

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-28-0"></span>**8.1.10 LogBin64**

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

29 of 57

<span id="page-28-1"></span>**8.1.11 LogRawBuffer**

*Kind:* struct

<span id="page-28-3"></span>**[SWS\_LOG\_00116]**{DRAFT} d

*Symbol:* ara::log::LogRawBuffer *Scope:* namespace ara::log

*Syntax:* struct LogRawBuffer {...}; *Header file:* #include "ara/log/logstream.h"

*Description:* Represents a raw data buffer of a limited size.

to be logged as raw data.

Helper struct that is utilized as custom type. Holds a pointer to some data and the size which is

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

— AUTOSAR CONFIDENTIAL —

<span id="page-28-2"></span>**[SWS\_LOG\_00115]**{DRAFT} d

*Symbol:* ara::log::LogBin64 *Scope:* namespace ara::log

*Syntax:* struct LogBin64 {...}; *Header file:* #include "ara/log/logstream.h" *Description:* Represents a 64 bit binary data type .

*Kind:* struct

*Symbol:* ara::log::LogBin32 *Scope:* namespace ara::log

*Syntax:* struct LogBin32 {...}; *Header file:* #include "ara/log/logstream.h" *Description:* Represents a 32 bit binary data type .

<span id="page-29-0"></span>**8.2 Function definitions**

<span id="page-29-4"></span>**[SWS\_LOG\_00021]**{DRAFT} d

*Scope:* namespace ara::log

noexcept;

*Symbol:* ara::log::CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription, Log

*Syntax:* Logger& CreateLogger (ara::core::StringView ctxId, ara::core::String

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework.

*Syntax:* constexpr LogHex8 HexFormat (uint8\_t value) noexcept;

the overloaded parameter type length.

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

— AUTOSAR CONFIDENTIAL —

View ctxDescription, LogLevel ctxDefLogLevel=LogLevel::kWarn)

ctxDescription The description of the provided context ID.

ctxDefLogLevel The default log level, set to Warning severity if not

framework

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Negatives are represented in 2's complement. The number of represented digits depends on

explicitly specified.

Logger object. Ownership stays within the Logging

Level ctxDefLogLevel=LogLevel::kWarn)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-29-2"></span>**8.2.2 HexFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

30 of 57

<span id="page-29-3"></span>**[SWS\_LOG\_00022]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint8 into a hexadecimal value.

*Notes:* Logs decimal numbers in hexadecimal format.

*Symbol:* ara::log::HexFormat(uint8\_t value)

*Header file:* #include "ara/log/logging.h"

<span id="page-29-1"></span>**8.2.1 CreateLogger**

*Parameters (in):*

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

<span id="page-30-0"></span>**8.2.3 HexFormat (int8)**

<span id="page-30-3"></span>**[SWS\_LOG\_00023]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* ara::log::HexFormat(int8\_t value)

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int8 into a hexadecimal value.

*Syntax:* constexpr LogHex8 HexFormat (int8\_t value) noexcept;

*Syntax:* constexpr LogHex16 HexFormat (uint16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-30-1"></span>**8.2.4 HexFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-30-2"></span>**8.2.5 HexFormat (int16)**

<span id="page-30-5"></span>**[SWS\_LOG\_00025]**{DRAFT} d

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

31 of 57

<span id="page-30-4"></span>**[SWS\_LOG\_00024]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint16 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*Symbol:* ara::log::HexFormat(uint16\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-31-0"></span>**8.2.6 HexFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-31-1"></span>**8.2.7 HexFormat (int32)**

*Kind:* function

<span id="page-31-3"></span>**[SWS\_LOG\_00027]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* ara::log::HexFormat(int32\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

32 of 57

<span id="page-31-2"></span>**[SWS\_LOG\_00026]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint32 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*Symbol:* ara::log::HexFormat(uint32\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int16 into a hexadecimal value.

*Symbol:* ara::log::HexFormat(int16\_t value)

*Syntax:* constexpr LogHex16 HexFormat (int16\_t value) noexcept;

*Syntax:* constexpr LogHex32 HexFormat (uint32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

5

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

4

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* constexpr LogHex32 HexFormat (int32\_t value) noexcept;

*Syntax:* constexpr LogHex64 HexFormat (uint64\_t value) noexcept;

*Syntax:* constexpr LogHex64 HexFormat (int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-32-0"></span>**8.2.8 HexFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-32-1"></span>**8.2.9 HexFormat (int64)**

*Kind:* function

<span id="page-32-3"></span>**[SWS\_LOG\_00029]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* ara::log::HexFormat(int64\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

33 of 57

<span id="page-32-2"></span>**[SWS\_LOG\_00028]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint64 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*Symbol:* ara::log::HexFormat(uint64\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int32 into a hexadecimal value.

4 *Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

*Syntax:* constexpr LogBin8 BinFormat (uint8\_t value) noexcept;

*Syntax:* constexpr LogBin8 BinFormat (int8\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

5

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-33-0"></span>**8.2.10 BinFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-33-1"></span>**8.2.11 BinFormat (int8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

34 of 57

<span id="page-33-3"></span>**[SWS\_LOG\_00031]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* ara::log::BinFormat(int8\_t value)

<span id="page-33-2"></span>**[SWS\_LOG\_00030]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint8 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Symbol:* ara::log::BinFormat(uint8\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int64 into a hexadecimal value.

4

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin16 BinFormat (uint16\_t value) noexcept;

*Syntax:* constexpr LogBin16 BinFormat (int16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

*Header file:* #include "ara/log/logging.h"

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-34-0"></span>**8.2.12 BinFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-34-1"></span>**8.2.13 BinFormat (int16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

35 of 57

<span id="page-34-3"></span>**[SWS\_LOG\_00033]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int16 into a binary value.

*Symbol:* ara::log::BinFormat(int16\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-34-2"></span>**[SWS\_LOG\_00032]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint16 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Description:* Conversion of a int8 into a binary value.

*Symbol:* ara::log::BinFormat(uint16\_t value)

<span id="page-35-0"></span>**8.2.14 BinFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-1"></span>**8.2.15 BinFormat (int32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-2"></span>**8.2.16 BinFormat (uint64)**

<span id="page-35-5"></span>**[SWS\_LOG\_00036]**{DRAFT} d

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

36 of 57

<span id="page-35-4"></span>**[SWS\_LOG\_00035]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int32 into a binary value.

*Symbol:* ara::log::BinFormat(int32\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-35-3"></span>**[SWS\_LOG\_00034]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint32 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Symbol:* ara::log::BinFormat(uint32\_t value)

*Syntax:* constexpr LogBin32 BinFormat (uint32\_t value) noexcept;

*Syntax:* constexpr LogBin32 BinFormat (int32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-36-0"></span>**8.2.17 BinFormat (int64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-36-1"></span>**8.2.18 RawBuffer**

37 of 57

<span id="page-36-2"></span>**[SWS\_LOG\_00038]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Kind:* function

<span id="page-36-3"></span>**[SWS\_LOG\_00037]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int64 into a binary value.

*Symbol:* ara::log::RawBuffer(const T &value)

*Symbol:* ara::log::BinFormat(int64\_t value)

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint64 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Symbol:* ara::log::BinFormat(uint64\_t value)

*Syntax:* constexpr LogBin64 BinFormat (uint64\_t value) noexcept;

*Syntax:* constexpr LogBin64 BinFormat (int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

constexpr LogRawBuffer RawBuffer (const T &value) noexcept;

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

4

*Notes:* T can take an arbitrary type, though it is not possible to specify a pointer as an argument. In this

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

handler.

case there is no way to get the size of the buffer specified by the pointer. The maximum size of the provided data that can be processed depends on the underlying back-end implementation.

*Return value:* LogRawBuffer LogRawBuffer type that has a built-in stream

*Template param:* T The type of the contents of value. *Parameters (in):* value the value to convert to raw data.

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00044\)](#page-9-5)*

38 of 57

*Header file:* #include "ara/log/logging.h"

*Description:* Logs raw binary data by providing a buffer.

<span id="page-38-0"></span>**8.3 Class definitions**

<span id="page-38-1"></span>**8.3.1 Class LogManager**

<span id="page-38-2"></span>**[SWS\_LOG\_00097]**{DRAFT} d

<span id="page-38-4"></span>**[SWS\_LOG\_00100]**{DRAFT} d

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

*Description:* Creates a logger, representing a DLT context.

reference.

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-38-3"></span>**[SWS\_LOG\_00098]**{DRAFT} d

*Symbol:* ara::log::LogManager *Scope:* namespace ara::log

*Kind:* class

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

39 of 57

is responsible for the logger context object's life time.

*Syntax:* class LogManager final {...}; *Header file:* #include "ara/log/logmanager.h"

The class holding the main logic of the [Logging API](#page-5-12). It handles the registration and deregistration of the [Application process](#page-5-14) against the [Logging back-end](#page-5-11) and

*Description:* Class holding the main logic of the logging API. It handles the de-/registration of the application

*Symbol:* ara::log::LogManager::createLogContext(ara::core::StringView ctxId, ara::core::StringView ctx

*Syntax:* static Logger& createLogContext (ara::core::StringView ctxId,

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Notes:* Does internally track all created contexts and cares for their deregistration. It also checks

— AUTOSAR CONFIDENTIAL —

Description, LogLevel ctxDefLogLevel)

against the DLT back-end and is responsible for the logger contexts object life time. .

ara::core::StringView ctxDescription, LogLevel ctxDefLogLevel)

ctxDescription The description of the provided context ID.

ctxDefLogLevel The default log level, set to Warning severity if not

weather requested ID isn't created yet, and if so it returns the already available logger as

explicitly specified.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Logger object.

*Kind:* enumeration

<span id="page-39-0"></span>**[SWS\_LOG\_00101]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

*Values:*

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

40 of 57

*Symbol:* ara::log::LogManager::ClientState *Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

*Symbol:* ara::log::LogManager::remoteClientState()

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

kUnknown= -1 – kNotConnected –

kConnected –

*Description:* Client state representing the connection state of an external client. .

*Syntax:* ClientState remoteClientState () const noexcept; *Return value:* ClientState The current client state.

*Description:* Fetches the connection state from the DLT back-end of a possibly available remote client.

— AUTOSAR CONFIDENTIAL —

The class LogStream represents a [Log message](#page-5-13), allowing stream operators to be

Normally [Application process](#page-5-14)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-5-12) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a LogStream object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the Flush() method for further information. Once this temporary object gets out of scope, its destructor takes care that the message buffer is ready to be processed by the Logging framework.

The LogStream class supports natively the formats stated in chapter [8.2,](#page-29-0) it can be easily extended for other derived types by providing a stream operator that makes use

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-40-1"></span>**8.3.2.1 Extending the Logging API to understand custom types**

<sup>6</sup> LogStream& operator<<(LogStream& out, const MyCustomType& value) {

<sup>11</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>12</sup> ctx0.LogDebug () << MyCustomType{42, " the answer is."};

<span id="page-40-0"></span>**8.3.2 Class LogStream**

used for appending data.

of already supported types.

<sup>1</sup> struct MyCustomType {

<sup>3</sup> ara::core::string bar;

<sup>7</sup> return (out << value.foo << value.bar);

<sup>10</sup> // Producing the output "42 the answer is."

Example:

<sup>4</sup> }; 5

<sup>8</sup> } 9

41 of 57

<sup>2</sup> int8\_t foo;

**Note:**

<span id="page-41-0"></span>**8.3.2.2 LogStream::Flush**

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-41-3"></span>**[SWS\_LOG\_00040]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-41-4"></span>**[SWS\_LOG\_00041]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

42 of 57

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

**Note:**

<span id="page-41-2"></span>**[SWS\_LOG\_00039]**{DRAFT} d

*Symbol:* ara::log::LogStream::Flush() *Scope:* class ara::log::LogStream *Syntax:* void Flush () noexcept;

*Header file:* #include "ara/log/logstream.h"

buffer's current contents to the [Logging framework](#page-5-9).

*Symbol:* ara::log::LogStream::operator<<(bool value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-41-1"></span>**8.3.2.3 Built-in operators for natively supported types**

*Syntax:* LogStream& operator<< (bool value) noexcept;

*Description:* Sends out the current log buffer and initiates a new message stream.

Calling Flush() is only necessary if the LogStream object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the Flush() command does not empty the buffer, but it forwards the

*Parameters (in):* value Value to be appended to the internal message

— AUTOSAR CONFIDENTIAL —

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-42-0"></span>**[SWS\_LOG\_00042]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-42-1"></span>**[SWS\_LOG\_00043]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-42-2"></span>**[SWS\_LOG\_00044]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

43 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(uint8\_t value)

*Return value:* LogStream & –

*Description:* Writes unsigned int 8 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(uint16\_t value)

*Return value:* LogStream & –

*Description:* Writes unsigned int 16 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(uint32\_t value)

*Return value:* LogStream & –

*Description:* Writes unsigned int 32 bit parameter into message.

*Syntax:* LogStream& operator<< (uint32\_t value) noexcept;

*Syntax:* LogStream& operator<< (uint16\_t value) noexcept;

*Syntax:* LogStream& operator<< (uint8\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-43-0"></span>**[SWS\_LOG\_00045]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-43-1"></span>**[SWS\_LOG\_00046]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-43-2"></span>**[SWS\_LOG\_00047]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

44 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(uint64\_t value)

*Return value:* LogStream & –

*Description:* Writes unsigned int 64 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(int8\_t value)

*Return value:* LogStream & –

*Description:* Writes signed int 8 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(int16\_t value)

*Return value:* LogStream & –

*Description:* Writes signed int 16 bit parameter into message.

*Syntax:* LogStream& operator<< (int16\_t value) noexcept;

*Syntax:* LogStream& operator<< (int8\_t value) noexcept;

*Syntax:* LogStream& operator<< (uint64\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-0"></span>**[SWS\_LOG\_00048]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-1"></span>**[SWS\_LOG\_00049]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-2"></span>**[SWS\_LOG\_00050]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

45 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(int32\_t value)

*Return value:* LogStream & –

*Description:* Writes signed int 32 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(int64\_t value)

*Return value:* LogStream & –

*Description:* Writes signed int 64 bit parameter into message.

*Symbol:* ara::log::LogStream::operator<<(float value)

*Return value:* LogStream & –

*Description:* Writes float 32 bit parameter into message.

*Syntax:* LogStream& operator<< (float value) noexcept;

*Syntax:* LogStream& operator<< (int64\_t value) noexcept;

*Syntax:* LogStream& operator<< (int32\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-45-2"></span>**[SWS\_LOG\_00061]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Description:* Writes plain binary data into message.

<span id="page-45-0"></span>**8.3.2.4 Built-in operators for conversion types**

*Return value:* LogStream & –

*Symbol:* ara::log::LogStream::operator<<(const LogHex8 &value)

*Syntax:* LogStream& operator<< (const LogHex8 &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

— AUTOSAR CONFIDENTIAL —

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-45-1"></span>**[SWS\_LOG\_00053]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

46 of 57

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(double value)

*Return value:* LogStream & –

*Description:* Writes float 64 bit parameter into message.

*Return value:* LogStream & –

*Syntax:* LogStream& operator<< (double value) noexcept;

*Symbol:* ara::log::LogStream::operator<<(const LogRawBuffer &value)

*Syntax:* LogStream& operator<< (const LogRawBuffer &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

4

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 8 digits.

*Syntax:* LogStream& operator<< (const LogHex16 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 16 digits.

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

*Symbol:* ara::log::LogStream::operator<<(const LogHex16 &value)

*Symbol:* ara::log::LogStream::operator<<(const LogHex32 &value)

*Symbol:* ara::log::LogStream::operator<<(const LogHex64 &value)

*Syntax:* LogStream& operator<< (const LogHex64 &value) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* LogStream & –

*Syntax:* LogStream& operator<< (const LogHex32 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 32 digits.

*Parameters (in):* value Value to be appended to the internal message

*Return value:* LogStream & –

*Header file:* #include "ara/log/logstream.h"

<span id="page-46-0"></span>**[SWS\_LOG\_00054]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-1"></span>**[SWS\_LOG\_00055]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-2"></span>**[SWS\_LOG\_00056]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Kind:* function

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

4 *Parameters (in):* value Value to be appended to the internal message

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 64 digits.

*Return value:* LogStream & –

*Symbol:* ara::log::LogStream::operator<<(const LogBin8 &value)

*Symbol:* ara::log::LogStream::operator<<(const LogBin16 &value)

*Return value:* LogStream & –

*Return value:* LogStream & –

*Syntax:* LogStream& operator<< (const LogBin8 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 8 digits.

*Syntax:* LogStream& operator<< (const LogBin16 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 16 digits.

*Parameters (in):* value Value to be appended to the internal message

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* value Value to be appended to the internal message

*Header file:* #include "ara/log/logstream.h"

*Exception Safety:* noexcept *Thread Safety:* reentrant

**[SWS\_LOG\_00057]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-1"></span>**[SWS\_LOG\_00058]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-2"></span>**[SWS\_LOG\_00059]**{DRAFT} d

<span id="page-47-0"></span>c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

48 of 57

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-48-1"></span>**[SWS\_LOG\_00060]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

<span id="page-48-0"></span>**8.3.2.5 Built-in operators for extra types**

*Scope:* class ara::log::LogStream

*Return value:* LogStream & –

<span id="page-48-2"></span>**[SWS\_LOG\_00062]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

49 of 57

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(const LogBin32 &value)

*Symbol:* ara::log::LogStream::operator<<(const LogBin64 &value)

*Return value:* LogStream & –

*Return value:* LogStream & –

*Syntax:* LogStream& operator<< (const LogBin32 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 32 digits.

*Syntax:* LogStream& operator<< (const LogBin64 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 64 digits.

*Symbol:* ara::log::LogStream::operator<<(const ara::core::StringView value)

*Syntax:* LogStream& operator<< (const ara::core::StringView value) noexcept; *Parameters (in):* value Value to be appended to the internal message

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

4

*Header file:* #include "ara/log/logstream.h"

<span id="page-49-0"></span>**[SWS\_LOG\_00051]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

**[SWS\_LOG\_00063]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-49-1"></span>c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_LT\\_00046\)](#page-9-6)*

50 of 57

*Description:* Writes ara::core::StringView into message.

*Return value:* LogStream & –

FUTURE!)

*Symbol:* ara::log::operator<<(LogStream &out, LogLevel value)

*Description:* Appends LogLevel enum parameter as text into message.

*Return value:* LogStream & –

*Header file:* #include "ara/log/logstream.h"

*Symbol:* ara::log::LogStream::operator<<(const char \*const value)

*Syntax:* LogStream& operator<< (const char \*const value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Description:* Writes null terminated UTF8 string into message. (NOT sPECIFIED. WILL BE REMOVED IN

*Syntax:* LogStream& operator<< (LogStream &out, LogLevel value) noexcept;

out –

*Parameters (in):* value LogLevel enum parameter as text to be appended to

— AUTOSAR CONFIDENTIAL —

buffer.

the internal message buffer.

The class Logger represents a logger context. The [Logging framework](#page-5-9) defines contexts which can be seen as logger instances within one [Application process](#page-5-14)

A context will be automatically registered against the [Logging back-end](#page-5-11) during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-5-9). This means that the [Application process](#page-5-14) are not

The user is not allowed to create a Logger object by himself. Logger context needs to be created by the provided API call CreateLogger(). This is because the internal LogManager is tracking all created log contexts and does the checking of correct ID

<span id="page-50-0"></span>**8.3.3 Class Logger**

or process scope.

1) Context ID

3) Default log level

<span id="page-50-1"></span>**8.3.3.1 Logger::LogFatal**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

51 of 57

**[SWS\_LOG\_00008]**{DRAFT} d

*Symbol:* ara::log::Logger::LogFatal() *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Creates a LogStream object.

*Syntax:* LogStream LogFatal () noexcept;

The contexts have the following properties:

supposed to call the Logger constructor themselves.

naming conventions as well as multiple instantiation attempts.

*Return value:* LogStream LogStream object of Fatal severity.

Returned object will accept arguments via the insert stream operator "@c <<".

one statement (ends with ; after last passed argument). If one wants to extend the LogStream

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

object's life time, the object might be assigned to a named variable.

— AUTOSAR CONFIDENTIAL —

2) Description of the Context ID

<span id="page-51-0"></span>**8.3.3.2 Logger::LogError**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-51-1"></span>**8.3.3.3 Logger::LogWarn**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-51-2"></span>**8.3.3.4 Logger::LogInfo**

*Kind:* function

*Exception Safety:* noexcept

52 of 57

<span id="page-51-5"></span>**[SWS\_LOG\_00067]**{DRAFT} d

*Symbol:* ara::log::Logger::LogInfo() *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

*Syntax:* LogStream LogInfo () noexcept;

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-51-4"></span>**[SWS\_LOG\_00066]**{DRAFT} d

*Symbol:* ara::log::Logger::LogWarn() *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* LogStream LogWarn () noexcept;

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-51-3"></span>**[SWS\_LOG\_00065]**{DRAFT} d

*Symbol:* ara::log::Logger::LogError() *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* LogStream LogError () noexcept;

*Return value:* LogStream LogStream object of Error severity.

*Return value:* LogStream LogStream object of Warn severity.

*Return value:* LogStream LogStream object of Info severity.

5

— AUTOSAR CONFIDENTIAL —

4

*Description:* Same as Logger::LogFatal().

*Symbol:* ara::log::Logger::LogDebug() *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* LogStream LogDebug () noexcept;

*Return value:* LogStream LogStream object of Debug severity.

*Return value:* LogStream LogStream object of Verbose severity.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-52-0"></span>**8.3.3.5 Logger::LogDebug**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-52-1"></span>**8.3.3.6 Logger::LogVerbose**

<span id="page-52-5"></span>**[SWS\_LOG\_00069]**{DRAFT} d

*Symbol:* ara::log::Logger::LogVerbose()

*Syntax:* LogStream LogVerbose () noexcept;

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Kind:* function

*Exception Safety:* noexcept

<span id="page-52-2"></span>**8.3.3.7 Logger::IsEnabled**

<span id="page-52-3"></span>**[SWS\_LOG\_00070]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

53 of 57

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-52-4"></span>**[SWS\_LOG\_00068]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00045\)](#page-9-4)*

54 of 57

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

*Symbol:* ara::log::Logger::IsEnabled(LogLevel logLevel)

*Description:* Check current configured log reporting level.

*Syntax:* bool IsEnabled (LogLevel logLevel) const noexcept; *Parameters (in):* logLevel The to be checked log level.

*Return value:* bool True if desired log level satisfies the configured

before doing log data preparation that is runtime intensive.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

reporting level.

Applications may want to check the actual configured reporting log level of certain loggers

<span id="page-54-0"></span>**A Mentioned Class Tables**

*Class* **EthernetNetworkConfiguration**

Implementation

atp.Status=draft

Connector

*Class* **LogAndTraceInstantiation**

Implementation

atp.Status=draft

*Instantiation*, *Referrable Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=MachineManifest

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

network Configuration

<span id="page-54-4"></span>timeBase Resource

55 of 57

communication on a VLAN.

*Base ARObject*, *NetworkConfiguration*, *Referrable Attribute Type Mul. Kind Note*

EthernetCommunication

meta-classes mentioned in the context of this document.

**Tags:** atp.ManifestKind=MachineManifest

For the sake of completeness, this chapter contains a set of class tables representing

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

tcpPort PositiveInteger 0..1 attr This attribute allows to configure a tcp port number. udpNmCluster UdpNmCluster 0..1 ref Reference to UdpNm cluster specific configuration

udpPort PositiveInteger 0..1 attr This attribute allows to configure a udp port number. **Table A.1: EthernetNetworkConfiguration**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* This meta-class defines the attributes for the Log&Trace configuration on a specific machine.

*Base ARObject*, *AdaptiveModuleInstantiation*, *Identifiable*, *MultilanguageReferrable*, *NonOsModule*

<span id="page-54-2"></span>0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

**Tags:** atp.Status=draft

<span id="page-54-1"></span>**Tags:** atp.Status=draft

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

settings.

<span id="page-54-3"></span>NetworkConfiguration \* aggr Network configuration for transmission of log & trace messages.

**Table A.2: LogAndTraceInstantiation**

— AUTOSAR CONFIDENTIAL —

TimeBaseResource 0..1 ref This reference is used to describe to which time base the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Log and Trace module has access. From the Time Base Resource the Log and Trace module gets the needed information to generate the time stamp.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Class* **Machine**

default Application Timeout

environment Variable

module Instantiation

perState Timeout

secure Communication Deployment

56 of 57

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.ManifestKind=MachineManifest

atp.recommendedPackage=Machines

*Attribute Type Mul. Kind Note*

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

hwElement HwElement \* ref This reference is used to describe the hardware

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

atp.Status=draft

atp.Status=draft

implementing.

atp.Status=draft

atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:** atp.Status=draft

machine.

PerStateTimeout \* aggr This aggregation represens the definition of

processor Processor 1..\* aggr This represents the collection of processors owned by the

**Table A.3: Machine**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

are running on the machine. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=perStateTimeout

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

termination of applications. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

resources of the machine. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Configuration of Adaptive Autosar module instances that

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

given Machine with respect to the launching and

variables that shall be added to the environment defined

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

<span id="page-55-0"></span>atp.Status=draft

functionGroup ModeDeclarationGroup Prototype

> AdaptiveModule Instantiation

SecureCommunication

Deployment

design-time representation for the Process that owns the

*Class* **Process**

deterministic Client

<span id="page-56-3"></span>logTraceDefault LogLevel

<span id="page-56-5"></span>logTraceFile Path

<span id="page-56-4"></span>logTraceLog Mode

logTrace ProcessDesc

<span id="page-56-0"></span>logTrace ProcessId

processState Machine

stateDependent StartupConfig

57 of 57

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-56-1"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mul. Kind Note*

atp.Status=draft

LogTraceDefaultLog LevelEnum

LogTraceLogMode

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

Enum

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable Executable 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

**Table A.4: Process**

— AUTOSAR CONFIDENTIAL —

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

<span id="page-56-2"></span>String 0..1 attr This attribute can be used to describe the logTrace

more detail.

String 0..1 attr This attribute identifies the process in the log and trace

**Tags:** atp.Status=draft

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

preloaded into the memory.

**Tags:** atp.Status=draft

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

0..1 attr This attribute defines the destination of log messages

ProcessId that is used in the log and trace message in

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).