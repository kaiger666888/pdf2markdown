• Removed useless exceptionalsafety

• Provided a logmode to logchannel mapping configuration possibility • Header files, c++ syntax errors

• Validation sets, typos and up-traces

• Introduced Logger::WithLevel() API, to log messages and pass the LogLevel as an API parameter • Refactoring and editorial changes

• Introduced Non-modeled messages and Modeled messages to Chapter 7.3 Log

**Document Title** Specification of Log and Trace

**Document Change History**

1 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

elements

clean-up

updates

Messages

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 853

• Removed Class LogManager. Moved remoteClientState() to Chapter 8.2 Function definitions (logging.h) • Added Functional Cluster shutdown behavior. Added Funtional Cluster

ara::core::Initialize() • Removed TSYNC related spec items

• Refactoring and editorial changes • Changed Document Status from

• Refactoring and editorial changes

• Refactoring and editorial changes • Log and Trace extensions added

initialization via

from Chapter 7.4

Final to published

• Changed APIs (Logstream, Logmanager, Logging)

• Changed initialization APIs

• Improved references • Log file definition

No content changes

Initial release

2 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Input documents & related standards and norms](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other Functional Clusters](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-14-0) 15

[7.1 Functional Cluster Lifecyle](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Startup](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Shutdown](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Necessary Parameters and Initialization](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.2.1 Application ID](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1.1 Application Description](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.2.2 Default Log Level](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.3 Log Mode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3.1 Log File Path](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Context ID](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5 Context Description](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.6 Initialization of the Logging framework](#page-18-3) . . . . . . . . . . . . . 19 [7.3 Log Messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 Non-modeled messages](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.3.2 Modeled messages](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2.1 API principles](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2.2 Log message model](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [7.3.2.3 Usage](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.4 Conversion Functions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5 Log and Trace Timestamp](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6 Log and Trace data loss prevention](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30

[8 API specification](#page-30-0) 31

4 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.1 API Common Data Types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.1 LogLevel](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.2 LogMode](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.3 Format specifier](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Further applicable specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[8.1.4 LogHex8](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.5 LogHex16](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.6 LogHex32](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.7 LogHex64](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.8 LogBin8](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.9 LogBin16](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.1.10 LogBin32](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.1.11 LogBin64](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.1.12 ClientState](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2 Function definitions](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.1 CreateLogger](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.2 HexFormat \(uint8\)](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.3 HexFormat \(int8\)](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.4 HexFormat \(uint16\)](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.5 HexFormat \(int16\)](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.6 HexFormat \(uint32\)](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.7 HexFormat \(int32\)](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.8 HexFormat \(uint64\)](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.9 HexFormat \(int64\)](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.10 BinFormat \(uint8\)](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.11 BinFormat \(int8\)](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.12 BinFormat \(uint16\)](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.13 BinFormat \(int16\)](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.14 BinFormat \(uint32\)](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.15 BinFormat \(int32\)](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.16 BinFormat \(uint64\)](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.17 BinFormat \(int64\)](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.18 RegisterConnectionStateHandler](#page-48-1) . . . . . . . . . . . . . . . . 49 [8.2.19 Wrapper object creator](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.2.20 Logger of an argument with attributes](#page-49-1) . . . . . . . . . . . . . 50 [8.2.21 Logger of modeled message](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [8.3 Class definitions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.1 Class LogStream](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.1.1 Extending the Logging API to understand custom types](#page-51-2) 52 [8.3.1.2 LogStream::Flush](#page-53-0) . . . . . . . . . . . . . . . . . . . . 54 [8.3.1.3 Built-in operators for natively supported types](#page-53-1) . . . . 54 [8.3.1.4 Built-in operators for conversion types](#page-57-0) . . . . . . . . 58 [8.3.1.5 Built-in operators for extra types](#page-60-0) . . . . . . . . . . . . 61 [8.3.2 Class Logger](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.2.1 Logger::LogFatal](#page-64-1) . . . . . . . . . . . . . . . . . . . . 65 [8.3.2.2 Logger::LogError](#page-64-2) . . . . . . . . . . . . . . . . . . . . 65 [8.3.2.3 Logger::LogWarn](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [8.3.2.4 Logger::LogInfo](#page-65-1) . . . . . . . . . . . . . . . . . . . . . 66 [8.3.2.5 Logger::LogDebug](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [8.3.2.6 Logger::LogVerbose](#page-66-1) . . . . . . . . . . . . . . . . . . 67 [8.3.2.7 Logger::IsEnabled](#page-66-2) . . . . . . . . . . . . . . . . . . . 67

5 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.3.2.8 Logger::WithLevel](#page-67-0) . . . . . . . . . . . . . . . . . . . 68

[A Mentioned Manifest Elements](#page-68-0) 69

6 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-6-0"></span>**1 Introduction and functional overview**

is standardized within the AUTOSAR consortium.

[Log and Trace](#page-7-2).

received logging frames.

[LT protocol](#page-7-5) refer to [\[1\]](#page-8-3).

tem.

This specification specifies the functionality of the [AUTOSAR Adaptive Platform](#page-7-1)

The [Log and Trace](#page-7-2) provides interfaces for [Adaptive Application](#page-7-3)s to forward logging information onto the communication bus, the console, or to the file system. Each of the provided logging information has its own severity level. For each severity level, a separate method is provided to be used by applications or [Adaptive Plat](#page-7-4)[form Service](#page-7-4)s, e.g. ara::com. In addition, utility methods are provided to convert decimal values into the hexadecimal numeral system, or into the binary numeral sys-

To pack the provided logging information into a standardized delivery and presentation format, a protocol is needed. For this purpose, the [LT protocol](#page-7-5) can be used, which

The [LT protocol](#page-7-5) can add additional information to the provided logging information. This information can be used by a [Logging client](#page-7-6) to relate, sort or filter the

Detailed information regarding the use cases and the [LT protocol](#page-7-5) itself are provided by the PRS Log and Trace protocol specification. For more information regarding the

**Figure 1.1: Architecture overview**

Furthermore, this document introduces additional specification extensions for the

7 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[AUTOSAR Adaptive Platform](#page-7-1) [Log and Trace](#page-7-2).

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation /**

**Acronym:**

tracing purposes.

module that are not included in the [\[2,](#page-8-4) AUTOSAR glossary].

PRS document [\[1\]](#page-8-3)

<span id="page-7-13"></span>logging context Log message Log message, including message header(s)

<span id="page-7-11"></span>Logging back-end Implementation of the [LT protocol](#page-7-5), e.g. [DLT](#page-7-8)

**Description:**

L&T Acronym for [Log and Trace](#page-7-2)

[work](#page-7-9)

**Term Description**

<span id="page-7-17"></span><span id="page-7-10"></span><span id="page-7-7"></span><span id="page-7-4"></span><span id="page-7-3"></span><span id="page-7-1"></span>Adaptive Application see [\[2\]](#page-8-4) AUTOSAR Glossary Application see [\[2\]](#page-8-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-8-4) AUTOSAR Glossary Manifest see [\[2\]](#page-8-4) AUTOSAR Glossary Executable see [\[2\]](#page-8-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-8-4) AUTOSAR Glossary Machine see [\[2\]](#page-8-4) AUTOSAR Glossary Service see [\[2\]](#page-8-4) AUTOSAR Glossary Service Interface see [\[2\]](#page-8-4) AUTOSAR Glossary Service Discovery see [\[2\]](#page-8-4) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to the Log and Trace

<span id="page-7-2"></span>Log and Trace The official [Functional Cluster](#page-7-7) name that manages the logging

<span id="page-7-12"></span>Logging API The main logging interface towards user applications as a library

<span id="page-7-15"></span><span id="page-7-9"></span>Logging framework Implementation of the software solution used for logging purposes Logging instance The class that enables the logging functionality and handles a single

<span id="page-7-16"></span><span id="page-7-8"></span>Log severity level Meta information about the severity of a passed logging information DLT Diagnostics Log and Trace - a GENIVI Log and Trace daemon imple-

The following technical terms used throughout this document are defined in the official [\[2\]](#page-8-4) AUTOSAR Glossary or [\[3\]](#page-8-5) TPS Manifest Specification – they are repeated here for

**Table 2.1: Glossary-defined Technical Terms**

8 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-7-14"></span>Application process An executable instance (process) that is running on a [Machine](#page-7-10)

mentation of the [LT protocol](#page-7-5)

<span id="page-7-5"></span>LT protocol Original name of the protocol itself (Log and Trace), specified in the

<span id="page-7-6"></span>Logging Client An external tool which can remotely interact with the [Logging frame-](#page-7-9)

<span id="page-8-0"></span>**3 Input documents & related standards and norms**

<span id="page-8-1"></span>**3.1 Input documents**

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-8-10"></span>[8] Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

<span id="page-8-11"></span>[9] Specification of Time Synchronization

AUTOSAR\_SWS\_TimeSynchronization

<span id="page-8-2"></span>**3.2 Further applicable specification**

fication for implementation of [Log and Trace](#page-7-2).

tation of [Log and Trace](#page-7-2).

<span id="page-8-5"></span>[3] Specification of Manifest

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-7"></span>[5] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-8-6"></span>[4] General Requirements specific to Adaptive Platform

<span id="page-8-8"></span>[6] Log and Trace Protocol Specification with protocol version "2" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R21-11

<span id="page-8-9"></span>[7] Log and Trace Protocol Specification with protocol version "1" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R20-11

includes only non-functional requirements the tracing is not necessary.

NOTE: [\[4,](#page-8-6) RS-RSGeneral] is listed here as an input document because it applies to SWS LogAndTrace as well as to all SWS documents of the Adaptive Platform. Since it

AUTOSAR provides a core specification [\[5,](#page-8-7) SWS AdaptivePlatformCore] which is also applicable for [Log and Trace](#page-7-2). The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required speci-

AUTOSAR provides a core specification [\[5\]](#page-8-7) which is also applicable for [Log and](#page-7-2) [Trace](#page-7-2). The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required specification for implemen-

9 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The provided [Logging framework](#page-7-9) API is designed to be independent from the underlying [Logging back-end](#page-7-11) implementation and as such doesn't impose limitations.

Although Log and Trace Protocol version "2" (compare [\[6\]](#page-8-8)) is already available, Log

10 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

and Trace currently only supports version "1" of the Log and Trace Protocol [\[7\]](#page-8-9).

<span id="page-9-1"></span>**4.1 Known limitations**

No restrictions to applicability.

<span id="page-10-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR [AUTOSAR Adaptive Platform](#page-7-1) and

11 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

There are no dependencies to other [Functional Cluster](#page-7-7)s.

<span id="page-10-1"></span>**5.1 Platform dependencies**

therefore depends on it.

[\[SWS\\_LOG\\_00122\]](#page-14-4) [\[SWS\\_LOG\\_00123\]](#page-15-2)

[\[SWS\\_LOG\\_00001\]](#page-14-5) [\[SWS\\_LOG\\_00002\]](#page-19-0) [\[SWS\\_LOG\\_00004\]](#page-19-1) [\[SWS\\_LOG\\_00005\]](#page-19-2) [\[SWS\\_LOG\\_00006\]](#page-19-3) [\[SWS\\_LOG\\_00007\]](#page-19-4) [\[SWS\\_LOG\\_00008\]](#page-25-0) [\[SWS\\_LOG\\_00009\]](#page-25-1) [\[SWS\\_LOG\\_00010\]](#page-25-2) [\[SWS\\_LOG\\_00011\]](#page-25-3) [\[SWS\\_LOG\\_00012\]](#page-26-0) [\[SWS\\_LOG\\_00013\]](#page-26-1) [\[SWS\\_LOG\\_00015\]](#page-27-1) [\[SWS\\_LOG\\_00016\]](#page-27-2) [\[SWS\\_LOG\\_00017\]](#page-27-3) [\[SWS\\_LOG\\_00018\]](#page-30-4) [\[SWS\\_LOG\\_00019\]](#page-30-5) [\[SWS\\_LOG\\_00021\]](#page-41-3) [\[SWS\\_LOG\\_00022\]](#page-41-4) [\[SWS\\_LOG\\_00023\]](#page-42-3) [\[SWS\\_LOG\\_00024\]](#page-42-4) [\[SWS\\_LOG\\_00025\]](#page-42-5) [\[SWS\\_LOG\\_00026\]](#page-43-2) [\[SWS\\_LOG\\_00027\]](#page-43-3) [\[SWS\\_LOG\\_00028\]](#page-44-2) [\[SWS\\_LOG\\_00029\]](#page-44-3) [\[SWS\\_LOG\\_00030\]](#page-45-2) [\[SWS\\_LOG\\_00031\]](#page-45-3) [\[SWS\\_LOG\\_00032\]](#page-46-3) [\[SWS\\_LOG\\_00033\]](#page-46-4) [\[SWS\\_LOG\\_00034\]](#page-46-5) [\[SWS\\_LOG\\_00035\]](#page-47-2) [\[SWS\\_LOG\\_00036\]](#page-47-3) [\[SWS\\_LOG\\_00037\]](#page-48-2) [\[SWS\\_LOG\\_00039\]](#page-53-2) [\[SWS\\_LOG\\_00040\]](#page-53-3) [\[SWS\\_LOG\\_00041\]](#page-53-4) [\[SWS\\_LOG\\_00042\]](#page-54-0) [\[SWS\\_LOG\\_00043\]](#page-54-1) [\[SWS\\_LOG\\_00044\]](#page-54-2) [\[SWS\\_LOG\\_00045\]](#page-55-0) [\[SWS\\_LOG\\_00046\]](#page-55-1) [\[SWS\\_LOG\\_00047\]](#page-55-2) [\[SWS\\_LOG\\_00048\]](#page-56-0) [\[SWS\\_LOG\\_00049\]](#page-56-1) [\[SWS\\_LOG\\_00050\]](#page-56-2) [\[SWS\\_LOG\\_00051\]](#page-60-1) [\[SWS\\_LOG\\_00053\]](#page-57-1) [\[SWS\\_LOG\\_00054\]](#page-57-2) [\[SWS\\_LOG\\_00055\]](#page-58-0) [\[SWS\\_LOG\\_00056\]](#page-58-1) [\[SWS\\_LOG\\_00057\]](#page-58-2) [\[SWS\\_LOG\\_00058\]](#page-59-0) [\[SWS\\_LOG\\_00059\]](#page-59-1) [\[SWS\\_LOG\\_00060\]](#page-59-2) [\[SWS\\_LOG\\_00062\]](#page-60-2) [\[SWS\\_LOG\\_00063\]](#page-60-3) [\[SWS\\_LOG\\_00064\]](#page-64-3) [\[SWS\\_LOG\\_00065\]](#page-64-4) [\[SWS\\_LOG\\_00066\]](#page-65-2) [\[SWS\\_LOG\\_00067\]](#page-65-3) [\[SWS\\_LOG\\_00068\]](#page-66-3) [\[SWS\\_LOG\\_00069\]](#page-66-4) [\[SWS\\_LOG\\_00070\]](#page-66-5) [\[SWS\\_LOG\\_00082\]](#page-28-1) [\[SWS\\_LOG\\_00083\]](#page-28-2) [\[SWS\\_LOG\\_00091\]](#page-28-3) [\[SWS\\_LOG\\_00095\]](#page-29-1) [\[SWS\\_LOG\\_00098\]](#page-40-1) [\[SWS\\_LOG\\_00108\]](#page-37-2) [\[SWS\\_LOG\\_00109\]](#page-37-3) [\[SWS\\_LOG\\_00110\]](#page-38-3)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-2"></span>**[RS\_AP\_00155]** Avoidance of

<span id="page-11-1"></span>**[RS\_LT\_00003]** Applications shall

**Requirement Description Satisfied by**

module.

cluster-specific initialization functions.

have the possibility to send log or trace messages to the LT

The following table references the requirements specified in RS Log And Trace [\[8\]](#page-8-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

12 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00111\]](#page-38-4) [\[SWS\\_LOG\\_00112\]](#page-38-5) [\[SWS\\_LOG\\_00113\]](#page-39-3) [\[SWS\\_LOG\\_00114\]](#page-39-4) [\[SWS\\_LOG\\_00115\]](#page-39-5) [\[SWS\\_LOG\\_00120\]](#page-27-4) [\[SWS\\_LOG\\_00122\]](#page-14-4) [\[SWS\\_LOG\\_00123\]](#page-15-2) [\[SWS\\_LOG\\_00124\]](#page-61-0) [\[SWS\\_LOG\\_00128\]](#page-62-0) [\[SWS\\_LOG\\_00129\]](#page-63-0) [\[SWS\\_LOG\\_00130\]](#page-26-2) [\[SWS\\_LOG\\_00131\]](#page-67-1) [\[SWS\\_LOG\\_00173\]](#page-51-3) [\[SWS\\_LOG\\_00201\]](#page-49-2) [\[SWS\\_LOG\\_00203\]](#page-49-3) [\[SWS\\_LOG\\_00204\]](#page-50-1) [\[SWS\\_LOG\\_00205\]](#page-48-3)

[\[SWS\\_LOG\\_00083\]](#page-28-2)

[\[SWS\\_LOG\\_00095\]](#page-29-1)

[\[SWS\\_LOG\\_00007\]](#page-19-4)

[\[SWS\\_LOG\\_00226\]](#page-32-2)

[\[SWS\\_LOG\\_00004\]](#page-19-1)

[\[SWS\\_LOG\\_00004\]](#page-19-1)

[\[SWS\\_LOG\\_00015\]](#page-27-1) [\[SWS\\_LOG\\_00016\]](#page-27-2) [\[SWS\\_LOG\\_00017\]](#page-27-3) [\[SWS\\_LOG\\_00120\]](#page-27-4) [\[SWS\\_LOG\\_00206\]](#page-31-1) [\[SWS\\_LOG\\_00207\]](#page-31-2) [\[SWS\\_LOG\\_00208\]](#page-32-0) [\[SWS\\_LOG\\_00209\]](#page-33-0) [\[SWS\\_LOG\\_00210\]](#page-34-0) [\[SWS\\_LOG\\_00211\]](#page-32-1) [\[SWS\\_LOG\\_00212\]](#page-33-1) [\[SWS\\_LOG\\_00213\]](#page-33-2) [\[SWS\\_LOG\\_00214\]](#page-33-3) [\[SWS\\_LOG\\_00215\]](#page-34-1) [\[SWS\\_LOG\\_00216\]](#page-34-2) [\[SWS\\_LOG\\_00217\]](#page-35-0) [\[SWS\\_LOG\\_00218\]](#page-35-1) [\[SWS\\_LOG\\_00219\]](#page-35-2) [\[SWS\\_LOG\\_00220\]](#page-36-0) [\[SWS\\_LOG\\_00221\]](#page-36-1) [\[SWS\\_LOG\\_00222\]](#page-36-2) [\[SWS\\_LOG\\_00223\]](#page-36-3) [\[SWS\\_LOG\\_00224\]](#page-37-4) [\[SWS\\_LOG\\_00225\]](#page-31-3)

[\[SWS\\_LOG\\_00008\]](#page-25-0) [\[SWS\\_LOG\\_00009\]](#page-25-1) [\[SWS\\_LOG\\_00010\]](#page-25-2) [\[SWS\\_LOG\\_00011\]](#page-25-3) [\[SWS\\_LOG\\_00012\]](#page-26-0) [\[SWS\\_LOG\\_00013\]](#page-26-1) [\[SWS\\_LOG\\_00125\]](#page-61-1) [\[SWS\\_LOG\\_00126\]](#page-62-1) [\[SWS\\_LOG\\_00127\]](#page-62-2) [\[SWS\\_LOG\\_00130\]](#page-26-2)

[\[SWS\\_LOG\\_00005\]](#page-19-2) [\[SWS\\_LOG\\_00006\]](#page-19-3)

**Requirement Description Satisfied by**

message shall contain a timestamp, which will be added to the message during reception of the message in the LT

to monitor and shape the amount of LT log and trace events.

applications to check the current severity

conversion functions for hexadecimal and binary values.

initialization and registration.

applications to provide meta information.

applications to provide Logging Information.

grouping of Logging

13 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Information.

module.

level.

<span id="page-12-6"></span>**[RS\_LT\_00017]** Each log and trace

<span id="page-12-7"></span>**[RS\_LT\_00030]** Logging shall be able

<span id="page-12-3"></span>**[RS\_LT\_00045]** Logging shall enable

<span id="page-12-5"></span>**[RS\_LT\_00046]** Logging shall provide

<span id="page-12-0"></span>**[RS\_LT\_00047]** Logging shall support

<span id="page-12-1"></span>**[RS\_LT\_00048]** Logging shall enable

<span id="page-12-4"></span>**[RS\_LT\_00049]** Logging shall enable

<span id="page-12-2"></span>**[RS\_LT\_00050]** Logging shall support

[\[SWS\\_LOG\\_00001\]](#page-14-5)

14 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

early logging capabilities.

<span id="page-13-0"></span>**[RS\_LT\_00052]** Logging shall provide

<span id="page-14-0"></span>**7 Functional specification**

The following functionalities are provided:

ara::core::Deinitialize().

<span id="page-14-1"></span>**7.1 Functional Cluster Lifecyle**

file system.

[7.4\)](#page-27-0)

<span id="page-14-2"></span>**7.1.1 Startup**

fined behavior.

<span id="page-14-3"></span>**7.1.2 Shutdown**

*[LT\\_00003,](#page-11-1) [RS\\_AP\\_00155\)](#page-11-2)*

This specification defines the usage of the defined C++ [Logging API](#page-7-12) for the [Log](#page-7-2) [and Trace](#page-7-2). [Adaptive Application](#page-7-3)s can use these functions to forward [Log](#page-7-13) [message](#page-7-13)s to various sinks, for example the network, a serial bus, the console or the

2) Utility methods to convert decimal values into hexadecimal or binary values (see

[Adaptive Application](#page-7-3)s and Functional Clusters can startup (see [7.1.1\)](#page-14-2) and shutdown (see [7.1.2\)](#page-14-3) all Functional Clusters with direct ARA interfaces (e.g. the [Logging framework](#page-7-9)), by calling ara::core::Initialize() or

In order to initialize the Logging framework, mandatory information needs to be provided to the [Logging framework](#page-7-9). These information are extracted from the application execution manifest and the AUTOSAR Meta-Model. The execution manifest parameter Executable.loggingBehavior defines if the logging functionality should be initialized. Initialization of the Logging framework (via ara::core::Initialize) is mandatory before usage of any ara::log API. Failure to do so will result in unde-

<span id="page-14-5"></span>**[SWS\_LOG\_00001]** dLog message logged before the [Logging framework](#page-7-9) is able to process them (e.g. daemon communication is not established) shall be queued. The queue size is defined by [LogAndTraceInstantiation](#page-74-0).queueSize. If this size is exceeded the oldest entries shall be discarded.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00052\)](#page-13-0)*

<span id="page-14-4"></span>**[SWS\_LOG\_00122]**{DRAFT} dWhen ara::core::Deinitialize() is called, the [Logging](#page-7-9) [framework](#page-7-9) shall make sure, that no new client connections can be established.c*[\(RS\\_-](#page-11-1)*

15 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

1) Methods for initializing the [Logging framework](#page-7-9) (see [7.3\)](#page-21-0)

4) Log and trace network bandwith limitation (see chapter [7.6\)](#page-29-0)

3) Automatic timestamping of [Log message](#page-7-13)s (see [7.5\)](#page-28-0)

<span id="page-15-2"></span>**[SWS\_LOG\_00123]**{DRAFT} dWhen ara::core::Deinitialize() is called, the [Logging](#page-7-9) [framework](#page-7-9) shall take care that all remaining messages in the buffer can be collected,

To be able to distinguish the logs of different application instances within a system (e.g. an ECU or even the whole vehicle), every [Application process](#page-7-14), in that system,

In order to be able to distinguish the logs from different logical groups within an [Appli](#page-7-14)[cation process](#page-7-14), for every context within an [Application process](#page-7-14) a particular ID and a description has to be assigned. Every [Application process](#page-7-14) can have an

[Machine](#page-75-0)-specific configuration settings for the Log and Trace functional cluster are collected in [LogAndTraceInstantiation](#page-74-0). The [Application process](#page-7-14)es using the [Logging framework](#page-7-9) need to supply the following configuration through the ap-

• The default log level, if not set through the manifest a default predefined value is

• The log file path, in case of a specific log mode that indicates logging to a file

The [Application process](#page-7-14) using the [Logging framework](#page-7-9) creates a [Logging](#page-7-15) [instance](#page-7-15) per context. The context is defined at creation of the [Logging instance](#page-7-15)

• The default log level, if not set through the manifest a default predefined value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-7-9) actual implementation, i.e. [Logging back-end](#page-7-11),

16 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

if a client is connected.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_AP\\_00155\)](#page-11-2)*

<span id="page-15-0"></span>**7.2 Necessary Parameters and Initialization**

arbitrary amount of contexts, but at least one – the default context.

The concept of identifying the user application:

has to get a particular ID and a description.

The concept of log contexts:

plication execution manifest:

• Application description

and the following information should be provided:

• Application ID

• The log mode

• Context ID

<span id="page-15-1"></span>**7.2.1 Application ID**

set

• Context description

set

the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-7-14) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [applicationId](#page-68-1) in the [DltApplication](#page-68-2) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-7-14), meaning if the same [Application process](#page-7-14) is started multiple times it shall have an own ID per instance.

The length limits of the Application ID apply only to version-1 of the PRS LogAndTra-

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [applicationDescription](#page-68-3) in the [DltApplication](#page-68-2) is an optional setting that allows to describe the [applicationId](#page-68-1) as descriptive text.

The [Log severity level](#page-7-16) represents the severity of the log messages. Severity levels are defined in chapter [7.3.](#page-21-0) [defaultLogThreshold](#page-69-0) in the [DltLogSink](#page-69-1) defines

Each initiated log message is qualified with such a severity level. The default [Log](#page-7-16) [severity level](#page-7-16) is set through the application configuration per [Application](#page-7-14) [process](#page-7-14). The [Log severity level](#page-7-16) acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the [Logging framework](#page-7-9),

The default [Log severity level](#page-7-16) is the initially configured log reporting level for a

The [Application process](#page-7-14) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying back-end. E.g. remotely via a [Logging client](#page-7-6) for example [DLT](#page-7-8) Viewer. The same applies for the

The design rationale for providing an initial default [Log severity level](#page-7-16) application wide against having per context default [Log severity level](#page-7-16)s is the following:

17 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

certain [Application process](#page-7-14), though it can be overriden per context.

the initial log reporting level for the application instance.

message.

ceProtocol.

<span id="page-16-0"></span>**7.2.1.1 Application Description**

<span id="page-16-1"></span>**7.2.2 Default Log Level**

while the others are ignored.

context reporting level.

**Note**:

• It simplifies the API usage. Otherwise the user will have to define a context default

Depending on the [Logging framework](#page-7-9) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-7-13) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsible to populate this information in the machine manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [category](#page-73-0) of [DltLogSink](#page-69-1) is equivalent to the log mode described here, for more information see [\[3\]](#page-8-5). The [category](#page-73-0) of [DltLogSink](#page-69-1)

**Figure 7.1: Log mode**

As shown in the diagram, once the log mode is set to use the [Logging back-end](#page-7-11) the configuration is of that back-end is centralized in the [Machine](#page-75-0) manifest configuration. For example, the [Logging back-end](#page-7-11) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-75-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-7-13)s is configured with the [PlatformModuleEthernetEndpointConfiguration](#page-76-0) that is referenced

18 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

by [DltLogSink](#page-69-1) in the role [endpointConfiguration](#page-70-0).

[Log severity level](#page-7-16) for each group before using the API.

defines the destination to which the log messages will be forwarded.

<span id="page-17-0"></span>**7.2.3 Log Mode**

• The context separation of [Log message](#page-7-13)s is possible during runtime.

In case the log mode is set to log to a file, a destination directory path needs to be provided. [path](#page-70-1) in the [DltLogSink](#page-69-1) defines the destination file to which the logging information is passed. This option is provided for development, integration and proto-

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-7-14). The Context ID is passed as a string value. Depending on the actual implementation of the [Logging back-end](#page-7-11), the length of the Context ID might be limited. Context ID is unique in the scope of an [Application](#page-7-14) [process](#page-7-14) and as such the developer is responsible for assigning it and this information is not modeled in the manifest. There is no need for uniqueness of Context IDs across multiple different [Application process](#page-7-14)es as the Application ID will be the

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-7-14)es and therefore are running within the [Appli](#page-7-14)[cation process](#page-7-14)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-7-14). In order to distinguish the internal library logs from the [Application process](#page-7-14) logs or from other library logs within same process, each library might need to reserve its own Context IDs system wide –

The length limits of the Cotext ID apply only to version-1 of the PRS LogAndTracePro-

Since the length of the Context ID can be quite short, an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

19 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

at least when it shall be used by more than one [Application process](#page-7-14).

<span id="page-18-0"></span>**7.2.3.1 Log File Path**

<span id="page-18-1"></span>**7.2.4 Context ID**

differentiator.

**Note**:

tocol.

<span id="page-18-2"></span>**7.2.5 Context Description**

system or the communication bus.

the Context description is implementation dependent.

<span id="page-18-3"></span>**7.2.6 Initialization of the Logging framework**

typing purposes and is not suitable for production.

From the [Application process](#page-7-14)' perspective, the [Logging framework](#page-7-9) is intialized and a logger instance is created when an [Application process](#page-7-14) decides to register a logging context. These contexts are used to logically cluster logging infor-

<span id="page-19-0"></span>**[SWS\_LOG\_00002]**{DRAFT} dIn case of any errors occurring inside the [Logging](#page-7-9) [framework](#page-7-9) or underlying system, it is intended to not bother the [Application pro](#page-7-14)[cess](#page-7-14) and silently discard the function calls. For this purpose, the relevant interfaces

<span id="page-19-1"></span>**[SWS\_LOG\_00004]**{DRAFT} dLogging framework shall be initialized if the execution

- An application description (if missing, it can be filled with string with no characters

- The directory path (only necessary if LogMode::kFile is given as log mode)

<span id="page-19-2"></span>**[SWS\_LOG\_00005]** dThe function [ara::log::CreateLogger](#page-41-5) shall create a logger context instance internally inside the [Logging framework](#page-7-9) and return it as reference to the using application. Before a [Log message](#page-7-13) can be processed, at least one logger

This strong ownership relationship of contexts to the [Logging framework](#page-7-9) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging back-end](#page-7-11), its lifetime must be ensured

<span id="page-19-3"></span>**[SWS\_LOG\_00006]** dBy calling CreateLogger(), the following parameters need to

- The [Log severity level](#page-7-16) (as an optional parameter, defaults to

<span id="page-19-4"></span>**[SWS\_LOG\_00007]** d[Application process](#page-7-14)es should be able to check if a desired [Log severity level](#page-7-16) is configured through the function [ara::log::Logger::-](#page-66-6) [IsEnabled](#page-66-6). This mechanism conserves CPU and memory resources that are used

20 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

neither specify return values nor throw exceptions.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

- The default [Log severity level](#page-7-16) (default value: kWarn)

- The log mode (default value: kConsole)

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00047,](#page-12-0) [RS\\_LT\\_00048\)](#page-12-1)*

until the end of the [Application process](#page-7-14).

context shall be available.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-2)*

manifest provides the following information for the [Logging framework](#page-7-9) :

- An application ID (Mandatory; if missing, a *Violation* shall be issued)

mation.

**Note:**

be provided:

- The context ID

- The context description

LogLevel::kWarn)

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-2)*

or default values)

during preparation of logging information, as this logging information is filtered by the

21 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[Logging framework](#page-7-9) later on.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00045\)](#page-12-3)*

Log messages can generally be output to different targets. The Log and Trace Func-

Most of the discussion in this section assumes that messages are being output to a network, as this use case requires the additional consideration of minimizing network

The Log And Trace Functional Cluster offers two principal "classes" of log messages: *Modeled* and *Non-Modeled* messages. Both these support adding one or more "arguments" to a log message. A log message without any arguments serves no purpose

*Non-Modeled* messages are the traditional way of composing log messages: All arguments of the message are added to an internal message buffer and then eventually serialized for output, either to a console/file, or via network. All parts of the messages will be sent via network. In the DLT protocol, these messages are called "verbose"

*Modeled* messages are designed to reduce traffic on the network, by omitting certain static (i.e. unchanging) parts of a message from the network. As the name suggests, these parts are instead added to the application ARXML model. In the DLT protocol, these messages are called "non-verbose" messages. A log message viewer application is able to display the full message by combining the static parts from the model

Non-modeled messages are mainly used during development, as the information required for the modeled messages may not be available at that time. However, nonmodeled messages can impose a high load on the network, making modeled mes-

The ara::log Functional Cluster supports defining and using both modeled and non-

The ara::log Functional Cluster defines a "Builder"-pattern inspired set of APIs for constructing non-modeled messages. The [ara::log::Logger::WithLevel](#page-67-2) member function is used for creating a [ara::log::LogStream](#page-51-4) object which is then subsequently filled with message content (i.e. message arguments). Alternatively to [ara::log::Logger::WithLevel](#page-67-2), there are also separate member functions for

22 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

creating a [ara::log::LogStream](#page-51-4) object, one per supported log level.

<span id="page-21-0"></span>**7.3 Log Messages**

- the console

- a network

and is discarded.

messages.

load.

tional Cluster supports these logging targets:

with the dynamic parts from the received message.

<span id="page-21-1"></span>**7.3.1 Non-modeled messages**

sages usually the preferred choice in production systems.

modeled messages in a single application at the same time.

- a file on a local file system

Arguments are added to a verbose message by calling an appropriate operator<<

The ara::log Functional Cluster defines such operator<< overloads for all C++ arithmetic types, for bool, for string types, and for a number of ara::core types. Application-defined data types can be logged as well, by providing suitable opera-

As the application model allows "annotating" arguments with attributes, the ara::log API for non-modeled messages also supports this. Arguments of certain types can be

The string argument "text" is annotated with a "name" attribute called "identifier". The double argument 4.2 is annotated with a "name" attribute "velocity" and a "unit" of "m/s". These attributes can only be set for some of the built-in types that the ara::log API

Non-modeled messages can also contain information about the location of the log message call in source code. For this purpose, the member function [ara::log::-](#page-63-1) [LogStream::WithLocation](#page-63-1) is called with the filename and line number of the call site. These should usually come from the compiler-defined \_\_FILE\_\_ and \_\_LINE\_\_

These are easiest set via a macro-based frontend for ara::log, but no such macro

The ara::log Functional Cluster defines a single member function [ara::log::-](#page-50-2) [Logger::Log](#page-50-2) for sending modeled messages. Unlike the non-modeled message APIs, it represents a single-call interface, i.e. a single function call passes all arguments to the Logger instance and performs all necessary actions to generate and

This has the advantage that the runtime cost for a modeled message that is eventually not being output (because the message's log level does not reach the configured log level threshold) can be made very small: after parameter passing and function call, a single if clause checks the log level threshold and immediately returns if the threshold

23 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

logger.WithLevel(LogLevel::kInfo) << "text" << 4.2;

annotated with a "name" and possibly also a "unit" attribute. For instance:

supports, i.e. all arithmetic types, bool, strings, and raw data blobs.

overload for the desired argument:

<sup>1</sup> logger.WithLevel(LogLevel::kInfo) <sup>2</sup> << Arg("text", "identifier") <sup>3</sup> << Arg(4.2, "velocity", "m/s");

<sup>2</sup> .WithLevel(LogLevel::kInfo)

<span id="page-22-0"></span>**7.3.2 Modeled messages**

<span id="page-22-1"></span>**7.3.2.1 API principles**

send the message.

<sup>3</sup> .WithLocation(\_\_FILE\_\_, \_\_LINE\_\_) << ...;

has yet been defined in the Adaptive Platform.

tor<< overloads for them.

symbols:

<sup>1</sup> logger

is not reached. This contrasts with the non-modeled message APIs, where multiple function calls are performed for constructing a message object, even if that is then

All modeled messages are defined as [DltMessage](#page-71-0)s, which are aggregated by a [Lo](#page-75-1)[gAndTraceMessageCollectionSet](#page-75-1). Each [DltMessage](#page-71-0) contains a [messageId](#page-71-1), which needs to be unique within an ECU, and the [messageTypeInfo](#page-71-2) denoting the log level, and optionally the [messageSourceFile](#page-71-3) and [messageLineNumber](#page-71-4). The [DltMessage](#page-71-0) aggregates an ordered list of [DltArgument](#page-68-4)s, which in turn aggregate [SwDataDefProps](#page-79-0) in the role [networkRepresentation](#page-68-5). The name of a log message argument is taken from the [shortName](#page-79-1) of the [DltArgument](#page-68-4), while the type and

At design time it is possible to define an [Executable](#page-71-5) with a [SwComponentProto](#page-79-2)[type](#page-79-2) that has a [PortPrototype](#page-77-0) typed by an [LogAndTraceInterface](#page-75-2). Such a [PortPrototype](#page-77-0) is used to describe that the [SwComponentPrototype](#page-79-2) is able to forward logging information onto the external Dlt Log Viewer. The [DltMessage](#page-71-0)s that are used by the [SwComponentPrototype](#page-79-2) are collected in the [LogAndTraceMes-](#page-75-1)

At deployment time a mapping of the [PortPrototype](#page-77-0) typed by a [LogAndTra](#page-75-2)[ceInterface](#page-75-2) to a [DltLogSink](#page-69-1) is described with the [DltLogSinkToPortProto](#page-70-2)[typeMapping](#page-70-2) that takes a [Process](#page-78-0) of the [Executable](#page-71-5) as context into account.

The [DltLogSink](#page-69-1) is referenced by the [LogAndTraceInstantiation](#page-74-0) that in turn is associated with the [DltEcu](#page-69-2) that carries the [ecuId](#page-69-3). The [LogAndTraceInstan](#page-74-0)[tiation](#page-74-0) itself defines with [sessionIdSupport](#page-74-1) whether session IDs are used or not. The [DltLogSinkToPortPrototypeMapping](#page-70-2) defines the [dltSessionId](#page-70-3) and contains a reference to [DltContext](#page-68-6) that defines the [contextId](#page-69-4) and the corresponding [contextDescription](#page-69-5). The [Process](#page-78-0) in which the [Executable](#page-71-5) is executed is assigned with the [DltApplication](#page-68-2) that defines the [applicationId](#page-68-1) and the corre-

The [DltLogSink](#page-69-1) defines with the [category](#page-73-0) the type of the output sink: Dlt-LogSinkRemote, DltLogSinkDlt, DltLogSinkFile, DltLogSinkConsole.

In case the [DltLogSink](#page-69-1) has the category DltLogSinkRemote to provide means to forward logging information to a Dlt log channel the [logChannelId](#page-70-4) is defined. In case the [DltLogSink](#page-69-1) has the category DltLogSinkDlt to provide means to forward logging information onto on a specific VLAN the [endpointConfiguration](#page-70-0) is defined in addition to [logChannelId](#page-70-4). The [nonVerboseMode](#page-70-5) describes whether the modeled messages will be sent as verbose messages as if they were non-modeled messages. In case the [DltLogSink](#page-69-1) has the category DltLogSinkFile to provide means to forward logging information to a file in path of a file system a [path](#page-70-1) is defined. In case the [DltLogSink](#page-69-1) has the category DltLogSinkConsole to provide means to forward

24 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[sageCollectionSet](#page-75-1) that is referenced from the [PortPrototype](#page-77-0).

eventually discarded.

<span id="page-23-0"></span>**7.3.2.2 Log message model**

unit are taken from the [SwDataDefProps](#page-79-0).

sponding [applicationDescription](#page-68-3).

logging information the console the [bufferOutput](#page-69-6) attribute defines whether a buffer

The C++ API assumes the existence of a tool that scans source code for modeled log message call sites and generates the expected symbols with unique IDs on-demand.

The framework is required to scan all source code for invocations of the [ara::log:-](#page-50-2) [:Logger::Log](#page-50-2) member function, and generate a symbol that matches the first argu-

then the framework will define a global constexpr variable called SpeedMsg of an implementation-defined type. This variable contains knowledge about the message's modeled aspects, such as parameter types and log level, allowing the ara::log implementation to verify that the number of types of parameters given to [ara::log::-](#page-50-2)

The message variable definitions will be made available via ara/log/logger.h.

It is also possible to use the [Logging API](#page-7-12) in an alternative way by storing a [ara::](#page-51-4) [log::LogStream](#page-51-4) object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the [Logging framework](#page-7-9), the [ara::log::LogStream::Flush](#page-53-5) method needs to be called, otherwise the buffer will be processed when the object dies, i.e. when the

Due to the fact that a [ara::log::LogStream](#page-51-4) is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance

25 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

For instance, if the ARXML representation of the manifest contains the following:

is used or not.

<span id="page-24-0"></span>**7.3.2.3 Usage**

ment of that member function call.

**<LOG-AND-TRACE-COLLECTION-SET>**

**</LOG-AND-TRACE-COLLECTION-SET>**

**Store LogStream objects in a variable**:

**<DLT-MESSAGES> <DLT-MESSAGE>**

**</DLT-MESSAGE> </DLT-MESSAGES>**

<sup>1</sup> Logger& logger = ...

**Performance remark**:

<sup>2</sup> logger.Log(SpeedMsg, 4.2);

...

**<SHORT-NAME>**DltMessages**</SHORT-NAME>**

**<SHORT-NAME>**SpeedMsg**</SHORT-NAME>**

and the source code contains this code sequence:

[Logger::Log](#page-50-2) matches the model of the particular message.

variable goes out of scope, at the end of the function block.

depends on the [Logging framework](#page-7-9) implementation. However the main goal of this alternative usage of the [Logging API](#page-7-12) is to get the multi-line builder functionality.

It is highly advised NOT to hold global [ara::log::LogStream](#page-51-4) objects in multithreaded [Application](#page-7-17)s, because then concurrent access protection will no longer

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

**New line**: Because of convenience purposes the [Logging framework](#page-7-9) automatically

**Multiple payload arguments**: When one message consists of more than one payload argument, payload arguments are separated by single whitespaces for console output.

<span id="page-25-0"></span>**[SWS\_LOG\_00008]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Fatal, the API [ara::log::Logger::LogFatal](#page-64-5) shall be called. This API returns a [ara:-](#page-51-4) [:log::LogStream](#page-51-4) object that has to be used by passing arguments via the insert

<span id="page-25-1"></span>**[SWS\_LOG\_00009]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Error, the API [ara::log::Logger::LogError](#page-65-4) shall be called. This API returns a [ara:-](#page-51-4) [:log::LogStream](#page-51-4) object that has to be used by passing arguments via the insert

<span id="page-25-2"></span>**[SWS\_LOG\_00010]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Warning, the API [ara::log::Logger::LogWarn](#page-65-5) shall be called. This API returns a [ara::log::LogStream](#page-51-4) object that has to be used by passing arguments via the

<span id="page-25-3"></span>**[SWS\_LOG\_00011]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Info, the API [ara::log::Logger::LogInfo](#page-65-6) shall be called. This API returns a [ara:-](#page-51-4) [:log::LogStream](#page-51-4) object that has to be used by passing arguments via the insert

26 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

ior. This applies for the whole [Logging API](#page-7-12).

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

insert stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

appends a newline to the [Log message](#page-7-13).

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

**Note**:

be covered by the [Logging API](#page-7-12).

<sup>3</sup> // the block is was created

<sup>8</sup> localLogInfo.Flush();

**Usage examples**:

<span id="page-26-0"></span>**[SWS\_LOG\_00012]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Debug, the API [ara::log::Logger::LogDebug](#page-66-7) shall be called. This API returns a [ara:-](#page-51-4) [:log::LogStream](#page-51-4) object that has to be used by passing arguments via the insert

<span id="page-26-1"></span>**[SWS\_LOG\_00013]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Verbose, the API [ara::log::Logger::LogVerbose](#page-66-8) shall be called. This API returns a [ara::log::LogStream](#page-51-4) object that has to be used by passing arguments via the

<span id="page-26-2"></span>**[SWS\_LOG\_00130]**{DRAFT} dTo write a Log message with a programmatically determined log level, the API [ara::log::Logger::WithLevel](#page-67-2) shall be called.c*[\(RS\\_-](#page-11-1)*

27 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

*[LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

insert stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

<span id="page-27-0"></span>**7.4 Conversion Functions**

format instead of decimal format.

tation.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-5)*

tation.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-5)*

*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-5)*

*[RS\\_LT\\_00046\)](#page-12-5)*

numbers into the hexadecimal or binary system.

Sometimes it makes sense to represent integer numbers in hexadecimal or binary

For this purpose, the following functions are defined to convert provided decimal

<span id="page-27-4"></span>**[SWS\_LOG\_00120]**{DRAFT} dDedicated conversion functions are provided for conversion of positive decimal numbers into a string with hexadecimal or binary represen-

<span id="page-27-1"></span>**[SWS\_LOG\_00015]**{DRAFT} dDedicated conversion functions are provided for conversion of decimal numbers into a string with hexadecimal or binary representation, where the most significant bit shall be set to '1' for negative numbers.c*[\(RS\\_LT\\_00003,](#page-11-1)*

<span id="page-27-2"></span>**[SWS\_LOG\_00016]**{DRAFT} dFunction [ara::log::HexFormat](#page-43-4) shall provide functionality to convert an integer decimal number into a string with hexadecimal represen-

<span id="page-27-3"></span>**[SWS\_LOG\_00017]**{DRAFT} dFunction [ara::log::BinFormat](#page-47-4) shall provide functionality to convert an integer decimal number into a string with binary representation.c

28 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-28-0"></span>**7.5 Log and Trace Timestamp**

which is bus agnostic.

information).

The [Log and Trace](#page-7-2) information is transmitted by means of the [LT protocol](#page-7-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[8\]](#page-8-10) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-7-7) [Cluster](#page-7-7). The now() method is used by the [Adaptive Application](#page-7-3)s in order to

According to the requirement [TPS\_MANI\_03162], the reference time base is derived

<span id="page-28-1"></span>**[SWS\_LOG\_00082]** d[Log and Trace](#page-7-2) should have accesss to a synchronized time base. The attribute [timeBaseResource](#page-75-3) in [LogAndTraceInstantiation](#page-74-0) shall be

<span id="page-28-2"></span>**[SWS\_LOG\_00083]** dIf the time base resource is referenced by the Log and Trace module in the manifest configuration [LogAndTraceInstantiation](#page-74-0).[timeBaseRe](#page-75-3)[source](#page-75-3), the current timestamp information shall be included in each DLT message, otherwise not In case there is no time base resource referenced by the [Log and](#page-7-2) [Trace](#page-7-2) module in the manifest configuration, no timestamp information shall be trans-

<span id="page-28-3"></span>**[SWS\_LOG\_00091]**{DRAFT} dWhen the CreateLogger() function is called, [Log](#page-7-2) [and Trace](#page-7-2) shall send a message, "local time base used" in case the used time base is a local time base or "global time base used" in case the used time base is a globally

29 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

retrieve the current time from the TS (refer to [\[9\]](#page-8-11) for more information).

from the machine manifest [timeBaseResource](#page-75-3).

used to identify the time base.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

mitted.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00017\)](#page-12-6)*

synchronized time base.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-29-0"></span>**7.6 Log and Trace data loss prevention**

sion.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00030\)](#page-12-7)*

<span id="page-29-1"></span>**[SWS\_LOG\_00095]**{DRAFT} dWhen [Log and Trace](#page-7-2) receives simultaneously a high load of trace information generated by multiple [Adaptive Application](#page-7-3)s, it shall buffer this data internally to prevent the data loss during its continuous transmis-

30 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-30-0"></span>**8 API specification**

<span id="page-30-4"></span>**[SWS\_LOG\_00018]**{DRAFT} d

*Kind:* enumeration *Symbol:* LogLevel

*Underlying type:* std::uint8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h" *Description:* List of possible severity levels .

*Syntax:* enum class LogLevel : std::uint8\_t {...};

*Syntax:* enum class LogMode : std::uint8\_t {...};

*Description:* Log mode. Flags, used to configure the sink for log messages.

kRemote= 0x01 Send remotely. kFile= 0x02 Save to file.

kConsole= 0x04 Forward to console.

*Notes:* In order to combine flags, at least the OR and AND operators needs to be provided for this type.

31 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-30-6"></span>kOff= 0x00 No logging.

kFatal= 0x01 Fatal error, not recoverable.

kError= 0x02 Error with impact to correct functionality. kWarn= 0x03 Warning if correct behavior cannot be ensured. kInfo= 0x04 Informational, providing high level understanding.

kDebug= 0x05 Detailed information for programmers.

kVerbose= 0x06 Extra-verbose debug messages (highest grade of information)

<span id="page-30-2"></span>**8.1.1 LogLevel**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-30-3"></span>**8.1.2 LogMode**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-30-5"></span>**[SWS\_LOG\_00019]**{DRAFT} d

*Kind:* enumeration *Symbol:* LogMode

*Underlying type:* std::uint8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h"

<span id="page-30-1"></span>**8.1 API Common Data Types**

<span id="page-31-0"></span>**8.1.3 Format specifier**

*Values:*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

<span id="page-31-3"></span>**[SWS\_LOG\_00225]**{DRAFT} d

*Scope:* struct ara::log::Format

*Kind:* variable *Symbol:* fmt

*Type:* Fmt

<span id="page-31-1"></span>**[SWS\_LOG\_00206]**{DRAFT} d

*Kind:* enumeration *Symbol:* Fmt

*Scope:* namespace ara::log *Underlying type:* std::uint16\_t

*Header file:* #include "ara/log/logger.h"

<span id="page-31-2"></span>**[SWS\_LOG\_00207]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h" *Description:* A type holding a formatting hint.

*Syntax:* struct Format final {...};

*Kind:* struct *Symbol:* Format

*Description:* Format specifiers for log message arguments .

*Syntax:* enum class Fmt : std::uint16\_t {...};

kDefault= 0 implementation-defined formatting

kDec= 1 decimal (signed/unsigned)

kDecFloat= 5 decimal float (like printf "%f") kEngFloat= 6 engineering float (like printf "%e")

kAutoFloat= 8 automatic "shortest" float (like printf "%g")

<span id="page-31-4"></span>The interpretation of precision depends on fmt: For integral types (i.e. Fmt::kDec, Fmt::kOct, Fmt::kHex, Fmt::kBin), precision is interpreted as the minimum number of digits to output, similar to e.g. std::printf("%.7d"). For the floating-point specifiers Fmt::kDecFloat, Fmt::kEng Float and Fmt::kHexFloat, precision denotes the exact number of digits to be shown after the decimal point; for Fmt::kAutoFloat, precision denotes the number of significant digits to be shown according to the rules of the std::printf "%g" specifier. If fmt is Fmt::kDefault, the precision field is ignored, and an implementation-defined formatting is applied. For integral

kHexFloat= 7 hex float (like printf "%a")

types, if @precision is 0, it is interpreted the same as if it was 1.

5

32 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

kOct= 2 octal kHex= 3 hexadecimal kBin= 4 binary

4

For convenience, there are helper functions to create specific instances of struct Format; these should generally be used instead of creating Format instances manu-

*Syntax:* Fmt fmt;

<span id="page-32-2"></span>**[SWS\_LOG\_00226]**{DRAFT} d

*Scope:* struct ara::log::Format

*Syntax:* std::uint16\_t precision; *Header file:* #include "ara/log/logger.h" *Description:* the precision to use

*Kind:* variable *Symbol:* precision

*Type:* std::uint16\_t

<span id="page-32-0"></span>**[SWS\_LOG\_00208]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr Format Dflt () noexcept;

*Syntax:* constexpr Format Dec () noexcept;

*Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kDefault formatting hint.

*Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kDec formatting hint and default precision.

33 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function *Symbol:* Dflt()

*Exception Safety:* noexcept

<span id="page-32-1"></span>**[SWS\_LOG\_00211]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Kind:* function *Symbol:* Dec()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

ally.

*Header file:* #include "ara/log/logger.h" *Description:* the format specifier

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

<span id="page-33-1"></span>**[SWS\_LOG\_00212]**{DRAFT} d

*Symbol:* Dec(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr Format Dec (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kDec formatting hint and given precision.

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* noexcept

<span id="page-33-2"></span>**[SWS\_LOG\_00213]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* Oct(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr Format Oct () noexcept;

*Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kOct formatting hint and default precision.

*Syntax:* constexpr Format Oct (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kOct formatting hint and given precision.

34 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Kind:* function *Symbol:* Oct()

*Exception Safety:* noexcept

<span id="page-33-3"></span>**[SWS\_LOG\_00214]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-33-0"></span>**[SWS\_LOG\_00209]**{DRAFT} d

*Kind:* function *Symbol:* Hex()

*Exception Safety:* noexcept

<span id="page-34-0"></span>**[SWS\_LOG\_00210]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-34-1"></span>**[SWS\_LOG\_00215]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* Bin(std::uint16\_t precision) *Scope:* namespace ara::log

*Syntax:* constexpr Format Bin () noexcept;

*Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kBin formatting hint and default precision.

*Syntax:* constexpr Format Bin (std::uint16\_t precision) noexcept;

5

35 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* precision the precision to use

*Kind:* function *Symbol:* Bin()

*Exception Safety:* noexcept

<span id="page-34-2"></span>**[SWS\_LOG\_00216]**{DRAFT} d

*Kind:* function

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* Hex(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr Format Hex () noexcept;

*Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kHex formatting hint and default precision.

*Syntax:* constexpr Format Hex (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kHex formatting hint and given precision.

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

4

*Return value:* Format a Format instance

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr Format DecFloatMax () noexcept; *Return value:* Format a Format instance

for full round-trip safety.

*Description:* Create a Format instance with Fmt::kBin formatting hint and given precision.

*Syntax:* constexpr Format DecFloat (std::uint16\_t precision=6) noexcept;

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr Format EngFloat (std::uint16\_t precision=6) noexcept;

5

36 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Exception Safety:* noexcept

<span id="page-35-0"></span>**[SWS\_LOG\_00217]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-35-1"></span>**[SWS\_LOG\_00218]**{DRAFT} d

*Kind:* function *Symbol:* DecFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

<span id="page-35-2"></span>**[SWS\_LOG\_00219]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/log/logger.h"

*Symbol:* EngFloat(std::uint16\_t precision=6)

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

*Header file:* #include "ara/log/logger.h"

*Symbol:* DecFloat(std::uint16\_t precision=6)

4

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr Format HexFloat (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and a precision that is sufficient

37 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr Format HexFloatMax () noexcept; *Return value:* Format a Format instance

for full round-trip safety.

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and given precision.

*Syntax:* constexpr Format EngFloatMax () noexcept; *Return value:* Format a Format instance

for full round-trip safety.

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

<span id="page-36-0"></span>**[SWS\_LOG\_00220]**{DRAFT} d

*Kind:* function *Symbol:* EngFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

<span id="page-36-1"></span>**[SWS\_LOG\_00221]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-36-2"></span>**[SWS\_LOG\_00222]**{DRAFT} d

*Kind:* function *Symbol:* HexFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

<span id="page-36-3"></span>**[SWS\_LOG\_00223]**{DRAFT} d

*Header file:* #include "ara/log/logger.h"

*Header file:* #include "ara/log/logger.h"

*Symbol:* HexFloat(std::uint16\_t precision)

*Kind:* function

*Exception Safety:* noexcept

<span id="page-37-4"></span>**[SWS\_LOG\_00224]**{DRAFT} d

*Kind:* function *Symbol:* AutoFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

<span id="page-37-2"></span>**[SWS\_LOG\_00108]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogHex8 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 8 bit hexadecimal value data type .

special format.

*Kind:* struct *Symbol:* LogHex8

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

c*[\(RS\\_LT\\_00046\)](#page-12-5)*

<span id="page-37-0"></span>**8.1.4 LogHex8**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-37-1"></span>**8.1.5 LogHex16**

<span id="page-37-3"></span>**[SWS\_LOG\_00109]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* AutoFloat(std::uint16\_t precision=6)

*Syntax:* constexpr Format AutoFloat (std::uint16\_t precision=6) noexcept;

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and a precision that is sufficient

<span id="page-37-5"></span>Helper struct that is utilized as custom type. Holds an integer value that will be logged with a

38 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr Format AutoFloatMax () noexcept; *Return value:* Format a Format instance

for full round-trip safety.

<span id="page-38-6"></span>*Kind:* struct *Symbol:* LogHex16

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-38-0"></span>**8.1.6 LogHex32**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-38-1"></span>**8.1.7 LogHex64**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-38-2"></span>**8.1.8 LogBin8**

*Scope:* namespace ara::log

<span id="page-38-3"></span>**[SWS\_LOG\_00110]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-38-4"></span>**[SWS\_LOG\_00111]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-38-5"></span>**[SWS\_LOG\_00112]**{DRAFT} d

*Syntax:* struct LogHex64 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 64 bit hexadecimal value data type .

39 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-38-8"></span>*Kind:* struct *Symbol:* LogHex64

*Syntax:* struct LogHex32 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 32 bit hexadecimal value data type .

<span id="page-38-7"></span>*Kind:* struct *Symbol:* LogHex32

*Syntax:* struct LogHex16 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 16 bit hexadecimal value data type .

<span id="page-39-6"></span>*Kind:* struct *Symbol:* LogBin8

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-0"></span>**8.1.9 LogBin16**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-1"></span>**8.1.10 LogBin32**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-2"></span>**8.1.11 LogBin64**

<span id="page-39-5"></span>**[SWS\_LOG\_00115]**{DRAFT} d

40 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-39-4"></span>**[SWS\_LOG\_00114]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogBin32 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 32 bit binary data type .

<span id="page-39-8"></span>*Kind:* struct *Symbol:* LogBin32

*Scope:* namespace ara::log

<span id="page-39-3"></span>**[SWS\_LOG\_00113]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogBin16 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 16 bit binary data type .

<span id="page-39-7"></span>*Kind:* struct *Symbol:* LogBin16

*Syntax:* struct LogBin8 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 8 bit binary data type .

<span id="page-40-3"></span>*Kind:* struct *Symbol:* LogBin64

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-40-0"></span>**8.1.12 ClientState**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-40-1"></span>**[SWS\_LOG\_00098]**{DRAFT} d

*Kind:* enumeration *Symbol:* ClientState

*Underlying type:* std::int8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h"

*Syntax:* enum class ClientState : std::int8\_t {...};

<span id="page-40-2"></span>kUnknown= -1 – kNotConnected –

kConnected –

41 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Description:* Client state representing the connection state of an external client. .

*Scope:* namespace ara::log

*Syntax:* struct LogBin64 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 64 bit binary data type .

<span id="page-41-0"></span>**8.2 Function definitions**

<span id="page-41-3"></span>**[SWS\_LOG\_00021]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription, LogLevel ctxDef

*Syntax:* Logger& CreateLogger (ara::core::StringView ctxId, ara::core::String

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework.

*Syntax:* constexpr LogHex8 HexFormat (std::uint8\_t value) noexcept;

the overloaded parameter type length.

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

42 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

View ctxDescription, [LogLevel](#page-30-6) ctxDefLogLevel=LogLevel::kWarn)

ctxDescription The description of the provided context ID.

ctxDefLogLevel The default log level, set to Warning severity if not

framework

number system.

Negatives are represented in 2's complement. The number of represented digits depends on

explicitly specified.

Logger object. Ownership stays within the Logging

<span id="page-41-5"></span>LogLevel=LogLevel::kWarn)

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-41-2"></span>**8.2.2 HexFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-41-4"></span>**[SWS\_LOG\_00022]**{DRAFT} d

*Symbol:* HexFormat(std::uint8\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint8 into a hexadecimal value.

*Notes:* Logs decimal numbers in hexadecimal format.

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-41-1"></span>**8.2.1 CreateLogger**

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-42-0"></span>**8.2.3 HexFormat (int8)**

<span id="page-42-3"></span>**[SWS\_LOG\_00023]**{DRAFT} d

*Symbol:* HexFormat(std::int8\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int8 into a hexadecimal value.

*Syntax:* constexpr LogHex8 HexFormat (std::int8\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogHex16 HexFormat (std::uint16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

43 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

number system.

number system.

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-42-1"></span>**8.2.4 HexFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-42-2"></span>**8.2.5 HexFormat (int16)**

<span id="page-42-5"></span>**[SWS\_LOG\_00025]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-42-4"></span>**[SWS\_LOG\_00024]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* HexFormat(std::uint16\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint16 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-43-0"></span>**8.2.6 HexFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-43-1"></span>**8.2.7 HexFormat (int32)**

*Kind:* function

<span id="page-43-3"></span>**[SWS\_LOG\_00027]**{DRAFT} d

*Symbol:* HexFormat(std::int32\_t value)

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-43-2"></span>**[SWS\_LOG\_00026]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* HexFormat(std::uint32\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint32 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* HexFormat(std::int16\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int16 into a hexadecimal value.

*Syntax:* constexpr LogHex16 HexFormat (std::int16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogHex32 HexFormat (std::uint32\_t value) noexcept;

*Syntax:* constexpr LogHex32 HexFormat (std::int32\_t value) noexcept;

5

44 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

<span id="page-43-4"></span>number system.

number system.

*Scope:* namespace ara::log

4 *Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogHex64 HexFormat (std::uint64\_t value) noexcept;

*Syntax:* constexpr LogHex64 HexFormat (std::int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

5

45 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-0"></span>**8.2.8 HexFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-1"></span>**8.2.9 HexFormat (int64)**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-44-3"></span>**[SWS\_LOG\_00029]**{DRAFT} d

*Symbol:* HexFormat(std::int64\_t value)

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-44-2"></span>**[SWS\_LOG\_00028]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* HexFormat(std::uint64\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint64 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int32 into a hexadecimal value.

number system.

number system.

number system.

4

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin8 BinFormat (std::uint8\_t value) noexcept;

*Syntax:* constexpr LogBin8 BinFormat (std::int8\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

46 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

*Thread Safety:* reentrant

<span id="page-45-0"></span>**8.2.10 BinFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-45-1"></span>**8.2.11 BinFormat (int8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-45-3"></span>**[SWS\_LOG\_00031]**{DRAFT} d

*Symbol:* BinFormat(std::int8\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int8 into a binary value.

<span id="page-45-2"></span>**[SWS\_LOG\_00030]**{DRAFT} d

*Symbol:* BinFormat(std::uint8\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint8 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int64 into a hexadecimal value.

<span id="page-46-0"></span>**8.2.12 BinFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-1"></span>**8.2.13 BinFormat (int16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-2"></span>**8.2.14 BinFormat (uint32)**

*Kind:* function

<span id="page-46-5"></span>**[SWS\_LOG\_00034]**{DRAFT} d

*Symbol:* BinFormat(std::uint32\_t value)

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-46-4"></span>**[SWS\_LOG\_00033]**{DRAFT} d

*Symbol:* BinFormat(std::int16\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int16 into a binary value.

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-46-3"></span>**[SWS\_LOG\_00032]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* BinFormat(std::uint16\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint16 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Syntax:* constexpr LogBin16 BinFormat (std::uint16\_t value) noexcept;

*Syntax:* constexpr LogBin16 BinFormat (std::int16\_t value) noexcept;

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

5

47 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

4

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Syntax:* constexpr LogBin32 BinFormat (std::uint32\_t value) noexcept;

*Syntax:* constexpr LogBin32 BinFormat (std::int32\_t value) noexcept;

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin64 BinFormat (std::uint64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

5

48 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint32 into a binary value. *Notes:* Logs decimal numbers in binary format.

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-0"></span>**8.2.15 BinFormat (int32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-1"></span>**8.2.16 BinFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-3"></span>**[SWS\_LOG\_00036]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* BinFormat(std::uint64\_t value)

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-47-2"></span>**[SWS\_LOG\_00035]**{DRAFT} d

<span id="page-47-4"></span>*Symbol:* BinFormat(std::int32\_t value)

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int32 into a binary value.

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

4

*Syntax:* constexpr LogBin64 BinFormat (std::int64\_t value) noexcept;

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Symbol:* RegisterConnectionStateHandler(std::function< void(ClientState)> callback)

*Description:* Register a callback to be invoked whenever the connection state changes.

the newly registered one is used henceforth.

callback) noexcept;

*Syntax:* void RegisterConnectionStateHandler (std::function< void[\(ClientState\)](#page-40-2)>

*Parameters (in):* callback a callback that is invoked whenever the connection

49 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

state has changed

Only a single function can be installed this way; if a callback was already registered before, only

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

*Thread Safety:* reentrant

<span id="page-48-0"></span>**8.2.17 BinFormat (int64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-48-2"></span>**[SWS\_LOG\_00037]**{DRAFT} d

*Symbol:* BinFormat(std::int64\_t value)

*Header file:* #include "ara/log/logger.h"

<span id="page-48-1"></span>**8.2.18 RegisterConnectionStateHandler**

<span id="page-48-3"></span>**[SWS\_LOG\_00205]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Description:* Conversion of a int64 into a binary value.

*Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint64 into a binary value. *Notes:* Logs decimal numbers in binary format.

floating-point arguments; the default is to use the

implementation's standard formatting

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-49-0"></span>**8.2.19 Wrapper object creator**

<span id="page-49-2"></span>**[SWS\_LOG\_00201]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Header file:* #include "ara/log/logger.h"

*Description:* Create a wrapper object for the given arguments.

<span id="page-49-1"></span>**8.2.20 Logger of an argument with attributes**

*Symbol:* operator<<(const Argument< T > &arg)

*Return value:* LogStream & \*this

*Template param:* T the argument payload type *Parameters (in):* arg the argument wrapper object

*Scope:* class ara::log::LogStream *Syntax:* template <typename T>

*Header file:* #include "ara/log/log\_stream.h" *Description:* Log an argument with attributes.

*Symbol:* Arg(T &&arg, const char \*name=nullptr, const char \*unit=nullptr, Format format=Dflt())

\*unit=nullptr, [Format](#page-31-4) format=Dflt()) noexcept; arg an argument payload object name an optional "name" attribute for arg unit an optional "unit" attribute for arg

*Return value:* Argument< T > a wrapper object holding the supplied arguments

Argument<T> Arg (T &&arg, const char \*name=nullptr, const char

format an optional formatting hint for integral or

[LogStream&](#page-51-4) operator<< (const Argument< T > &arg) noexcept;

50 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

When output to the console, the value and all its attributes shall be shown as a single argument.

Calling this function shall be ill-formed if any of these conditions are met: T is not an arithmetic type and not "bool" and not convertible to "ara::core::StringView" and not convertible to "ara::core::Span<const ara::core::Byte>" T is convertible to "ara::core::StringView" or convertible to "ara::core::Span<const ara::core::Byte>" or "bool", and "unit" is not "nullptr"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-49-3"></span>**[SWS\_LOG\_00203]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-50-0"></span>**8.2.21 Logger of modeled message**

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Log a modeled message.

*Symbol:* Log(const MsgId &id, const Params &... args)

program is ill-formed.

*Syntax:* template <typename MsgId, typename... Params>

*Template param:* MsgId the type of the id parameter

void Log (const MsgId &id, const Params &... args) noexcept;

id an implementation-defined type identifying the

If this function is called with an argument list that does not match the modeled message, the

<span id="page-50-2"></span>message object

Args the types of the args parameters

51 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

args the arguments to add to the message

<span id="page-50-1"></span>**[SWS\_LOG\_00204]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-51-0"></span>**8.3 Class definitions**

erators to be used for appending data.

<span id="page-51-3"></span>**[SWS\_LOG\_00173]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* class LogStream final {...}; *Header file:* #include "ara/log/log\_stream.h"

to be processed by the Logging framework.

that makes use of already supported types.

<sup>7</sup> return (out << value.foo << value.bar);

<sup>10</sup> // Producing the output "42 the answer is."

The class [ara::log::LogStream](#page-51-4) represents a [Log message](#page-7-13), allowing stream op-

Normally [Application process](#page-7-14)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-7-12) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a [ara::log:-](#page-51-4) [:LogStream](#page-51-4) object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the [ara::log::LogStream::Flush](#page-53-5) method for further information. Once this temporary object gets out of scope, its destructor takes care that the message buffer is ready

The [ara::log::LogStream](#page-51-4) class supports natively the formats stated in chapter [8.2,](#page-41-0) it can be easily extended for other derived types by providing a stream operator

*Description:* Class LogStream Initiates it with the given log level directly on the back-end. .

<span id="page-51-2"></span>**8.3.1.1 Extending the Logging API to understand custom types**

<sup>6</sup> LogStream& operator<<(LogStream& out, const MyCustomType& value) {

<sup>11</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

52 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-51-1"></span>**8.3.1 Class LogStream**

<span id="page-51-4"></span>*Kind:* class *Symbol:* LogStream

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

**Note:**

Example:

<sup>4</sup> }; 5

<sup>8</sup> } 9

<sup>2</sup> int8\_t foo;

<sup>1</sup> struct MyCustomType {

<sup>3</sup> ara::core::String bar;

<sup>12</sup> ctx0.LogDebug () << MyCustomType{42, " the answer is."};

53 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-53-0"></span>**8.3.1.2 LogStream::Flush**

<span id="page-53-5"></span>*Kind:* function *Symbol:* Flush()

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

**Note:**

<span id="page-53-2"></span>**[SWS\_LOG\_00039]**{DRAFT} d

*Scope:* class ara::log::LogStream *Syntax:* void Flush () noexcept;

*Header file:* #include "ara/log/log\_stream.h"

current contents to the [Logging framework](#page-7-9).

<span id="page-53-3"></span>**[SWS\_LOG\_00040]**{DRAFT} d

*Symbol:* operator<<(bool value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-53-4"></span>**[SWS\_LOG\_00041]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-53-1"></span>**8.3.1.3 Built-in operators for natively supported types**

*Syntax:* [LogStream&](#page-51-4) operator<< (bool value) noexcept;

*Return value:* LogStream & \*this

*Description:* Appends given value to the internal message buffer.

*Parameters (in):* value Value to be appended to the internal message

54 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

*Description:* Sends out the current log buffer and initiates a new message stream.

Calling [ara::log::LogStream::Flush](#page-53-5) is only necessary if the [ara::log::-](#page-51-4) [LogStream](#page-51-4) object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the [ara::log::-](#page-53-5) [LogStream::Flush](#page-53-5) command does not empty the buffer, but it forwards the buffer's

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-54-0"></span>**[SWS\_LOG\_00042]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-54-1"></span>**[SWS\_LOG\_00043]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-54-2"></span>**[SWS\_LOG\_00044]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(std::uint8\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::uint16\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::uint32\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 8 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 16 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 32 bit parameter into message.

*Syntax:* [LogStream&](#page-51-4) operator<< (std::uint8\_t value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< (std::uint16\_t value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< (std::uint32\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

55 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-55-0"></span>**[SWS\_LOG\_00045]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-55-1"></span>**[SWS\_LOG\_00046]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-55-2"></span>**[SWS\_LOG\_00047]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(std::uint64\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int8\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int16\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 64 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes signed int 8 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes signed int 16 bit parameter into message.

*Syntax:* [LogStream&](#page-51-4) operator<< (std::uint64\_t value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< (std::int8\_t value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< (std::int16\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

56 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-56-0"></span>**[SWS\_LOG\_00048]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-56-1"></span>**[SWS\_LOG\_00049]**{DRAFT} d

*Symbol:* operator<<(float value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-56-2"></span>**[SWS\_LOG\_00050]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(std::int32\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int64\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Return value:* LogStream & \*this

*Description:* Writes signed int 32 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes signed int 64 bit parameter into message.

*Syntax:* [LogStream&](#page-51-4) operator<< (float value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes float 32 bit parameter into message.

*Syntax:* [LogStream&](#page-51-4) operator<< (std::int32\_t value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< (std::int64\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

57 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-57-1"></span>**[SWS\_LOG\_00053]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-57-2"></span>**[SWS\_LOG\_00054]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(double value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* [LogStream&](#page-51-4) operator<< (double value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes float 64 bit parameter into message.

<span id="page-57-0"></span>**8.3.1.4 Built-in operators for conversion types**

*Return value:* LogStream & \*this

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogHex8](#page-37-5) &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 8 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogHex16](#page-38-6) &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

58 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Symbol:* operator<<(const LogHex8 &value)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogHex16 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Scope:* class ara::log::LogStream

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

4

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 16 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogHex32](#page-38-7) &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 32 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogHex64](#page-38-8) &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 64 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogBin8](#page-39-6) &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

59 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-58-0"></span>**[SWS\_LOG\_00055]**{DRAFT} d

*Symbol:* operator<<(const LogHex32 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogHex64 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin8 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-58-1"></span>**[SWS\_LOG\_00056]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-58-2"></span>**[SWS\_LOG\_00057]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

4

*Description:* Writes unsigned int parameter into message, formatted as binary 8 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogBin16](#page-39-7) &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 16 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogBin32](#page-39-8) &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 32 digits.

*Syntax:* [LogStream&](#page-51-4) operator<< (const [LogBin64](#page-40-3) &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

60 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Thread Safety:* reentrant

<span id="page-59-0"></span>**[SWS\_LOG\_00058]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-59-1"></span>**[SWS\_LOG\_00059]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-59-2"></span>**[SWS\_LOG\_00060]**{DRAFT} d

*Kind:* function

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin16 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin32 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin64 &value)

*Scope:* class ara::log::LogStream

4

*Syntax:* [LogStream&](#page-51-4) operator<< (const ara::core::StringView value) noexcept; *Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-51-4) operator<< (const char \*const value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

*Description:* Writes null terminated UTF8 string into message. (NOT sPECIFIED. WILL BE REMOVED IN

61 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

*Description:* Writes unsigned int parameter into message, formatted as binary 64 digits.

*Return value:* LogStream & \*this

*Header file:* #include "ara/log/log\_stream.h"

<span id="page-60-0"></span>**8.3.1.5 Built-in operators for extra types**

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const char \*const value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

FUTURE!)

*Symbol:* operator<<(const ara::core::StringView value)

*Return value:* LogStream & \*this

*Description:* Writes ara::core::StringView into message.

<span id="page-60-2"></span>**[SWS\_LOG\_00062]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-60-1"></span>**[SWS\_LOG\_00051]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-60-3"></span>**[SWS\_LOG\_00063]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-61-0"></span>**[SWS\_LOG\_00124]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-61-1"></span>**[SWS\_LOG\_00125]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Template param:*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* namespace ara::log

*Symbol:* operator<<(LogStream &out, LogLevel value)

*Return value:* LogStream & \*this

*Description:* Appends LogLevel enum parameter as text into message.

*Symbol:* operator<<(LogStream &out, const core::ErrorCode &ec)

noexcept;

*Return value:* LogStream & out

*Description:* Write a core::ErrorCode instance into the message.

*Syntax:* template <typename Rep, typename Period>

*Header file:* #include "ara/log/log\_stream.h"

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* [LogStream&](#page-51-4) operator<< [\(LogStream](#page-51-4) &out, [LogLevel](#page-30-6) value) noexcept;

*Syntax:* [LogStream&](#page-51-4) operator<< [\(LogStream](#page-51-4) &out, const core::ErrorCode &ec)

Shortname), and the integral error code number.

*Symbol:* operator<<(LogStream &out, const std::chrono::duration< Rep, Period > &value)

*Parameters (in):* out the LogStream object into which to add the value 5

62 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Rep, Period > &value) noexcept;

*Parameters (in):* out the LogStream object into which to add the value

ec the ErrorCode instance to log

When output to the console, the ErrorCode shall be shown in an implementation-defined way as a String holding the result of ErrorCode:Domain().Name() (i.e. the ErrorDomain's

[LogStream&](#page-51-4) operator<< [\(LogStream](#page-51-4) &out, const std::chrono::duration<

Rep arithmetic type representing the number of ticks in this duration

Period a std::ratio type representing the tick period of the

clock, in seconds

out LogStream Object which is used to append the

value LogLevel enum parameter as text to be appended to

logged LogLevel (value) to

the internal message buffer.

4 value the duration instance to log

When output to the console, the duration shall be shown as a decimal integer value, together with the duration's unit in SI notation, for at least all units in [std::nano, std::micro, std::milli,

*Return value:* LogStream & out

*Description:* Write a std::chrono::duration instance into the message.

std::centi, std::deci, std::ratio<1>].

*Symbol:* operator<<(LogStream &out, const ara::core::InstanceSpecifier &value)

Specifier &value) noexcept;

*Return value:* LogStream & out

*Description:* Write a core::InstanceSpecifier into the message.

*Symbol:* operator<<(LogStream &out, const void \*const value)

noexcept;

*Return value:* LogStream & out

*Header file:* #include "ara/log/log\_stream.h"

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* [LogStream&](#page-51-4) operator<< [\(LogStream](#page-51-4) &out, const ara::core::Instance

*Syntax:* [LogStream](#page-51-4) & operator<< [\(LogStream](#page-51-4) &out, const void \*const value)

value to log

*Description:* Writes pointer address into message, formatted as hexadecimal.

*Parameters (in):* out the LogStream object into which to add the value

63 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* out the LogStream object into which to add the value

value the InstanceSpecifier to log

The InstanceSpecifier shall be shown as the result of calling InstanceSpecifier::ToString.

*Header file:* #include "ara/log/log\_stream.h"

*Exception Safety:* noexcept

<span id="page-62-1"></span>**[SWS\_LOG\_00126]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-62-2"></span>**[SWS\_LOG\_00127]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-62-0"></span>**[SWS\_LOG\_00128]**{DRAFT} d

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-63-0"></span>**[SWS\_LOG\_00129]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h" *Description:* Write a byte sequence into message.

*Symbol:* operator<<(core::Span< const core::Byte > data)

*Return value:* LogStream & \*this

*Symbol:* WithLocation(core::StringView file, int line)

*Return value:* LogStream & \*this

*Description:* Add source file location into the message.

*Syntax:* [LogStream&](#page-51-4) operator<< (core::Span< const core::Byte > data) noexcept; *Parameters (in):* data a Span<const Byte> covering the range to be logged

*Syntax:* [LogStream&](#page-51-4) WithLocation (core::StringView file, int line) noexcept;

<span id="page-63-1"></span>line the source file line number

64 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

This function has no effect if another member function that adds content to the current

*Parameters (in):* file the source file identifier

message has already been called.

This call shall copy the sequence of core::Byte objects as-is into the message. When output to the console, this byte sequence shall be shown as a sequence of apostrophe-separated list of hexadecimal octet-pairs, for instance: "48'65'6c'6c'6f"

The class Logger represents a logger context. The [Logging framework](#page-7-9) defines contexts which can be seen as logger instances within one [Application process](#page-7-14)

A context will be automatically registered against the [Logging back-end](#page-7-11) during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-7-9). This means that the [Application process](#page-7-14) are not

The user is not allowed to create a Logger object by himself. Logger context needs to

<span id="page-64-0"></span>**8.3.2 Class Logger**

or process scope.

1) Context ID

3) Default log level

<span id="page-64-1"></span>**8.3.2.1 Logger::LogFatal**

*Kind:* function *Symbol:* LogFatal()

*Exception Safety:* noexcept

<span id="page-64-2"></span>**8.3.2.2 Logger::LogError**

<span id="page-64-4"></span>**[SWS\_LOG\_00065]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-64-3"></span>**[SWS\_LOG\_00064]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Creates a LogStream object.

The contexts have the following properties:

supposed to call the Logger constructor themselves.

be created by the provided API call CreateLogger().

*Syntax:* [LogStream](#page-51-4) LogFatal () const noexcept;

*Return value:* LogStream LogStream object of Fatal severity.

<span id="page-64-5"></span>Returned object will accept arguments via the insert stream operator "@c <<".

one statement (ends with ; after last passed argument). If one wants to extend the LogStream

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

object's life time, the object might be assigned to a named variable.

65 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

2) Description of the Context ID

<span id="page-65-4"></span>*Kind:* function *Symbol:* LogError()

*Exception Safety:* noexcept

<span id="page-65-0"></span>**8.3.2.3 Logger::LogWarn**

<span id="page-65-5"></span>*Kind:* function *Symbol:* LogWarn()

*Exception Safety:* noexcept

<span id="page-65-1"></span>**8.3.2.4 Logger::LogInfo**

<span id="page-65-6"></span>*Kind:* function *Symbol:* LogInfo()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-65-3"></span>**[SWS\_LOG\_00067]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-65-2"></span>**[SWS\_LOG\_00066]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* [LogStream](#page-51-4) LogError () const noexcept;

*Syntax:* [LogStream](#page-51-4) LogWarn () const noexcept;

*Syntax:* [LogStream](#page-51-4) LogInfo () const noexcept;

*Return value:* LogStream LogStream object of Error severity.

*Return value:* LogStream LogStream object of Warn severity.

*Return value:* LogStream LogStream object of Info severity.

66 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-66-0"></span>**8.3.2.5 Logger::LogDebug**

<span id="page-66-7"></span>*Kind:* function *Symbol:* LogDebug()

*Exception Safety:* noexcept

<span id="page-66-1"></span>**8.3.2.6 Logger::LogVerbose**

<span id="page-66-4"></span>**[SWS\_LOG\_00069]**{DRAFT} d

<span id="page-66-8"></span>*Kind:* function *Symbol:* LogVerbose() *Scope:* class ara::log::Logger

*Exception Safety:* noexcept

<span id="page-66-2"></span>**8.3.2.7 Logger::IsEnabled**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-66-5"></span>**[SWS\_LOG\_00070]**{DRAFT} d

*Symbol:* IsEnabled(LogLevel logLevel) *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-66-3"></span>**[SWS\_LOG\_00068]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* [LogStream](#page-51-4) LogDebug () const noexcept;

*Syntax:* [LogStream](#page-51-4) LogVerbose () const noexcept;

*Return value:* LogStream LogStream object of Debug severity.

*Return value:* LogStream LogStream object of Verbose severity.

*Syntax:* bool IsEnabled [\(LogLevel](#page-30-6) logLevel) const noexcept; *Parameters (in):* logLevel The to be checked log level.

*Return value:* bool True if desired log level satisfies the configured

5

67 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-66-6"></span>reporting level.

4

<span id="page-67-2"></span>before doing log data preparation that is runtime intensive.

*Syntax:* [LogStream](#page-51-4) WithLevel [\(LogLevel](#page-30-6) logLevel) const noexcept;

*Description:* Log message with a programmatically determined log level can be written.

*Parameters (in):* logLevel the log level to use for this LogStream instance *Return value:* LogStream a new LogStream instance with the given log level

68 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Applications may want to check the actual configured reporting log level of certain loggers

*Description:* Check current configured log reporting level.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-67-0"></span>**8.3.2.8 Logger::WithLevel**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-67-1"></span>**[SWS\_LOG\_00131]**{DRAFT} d

*Symbol:* WithLevel(LogLevel logLevel) *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

that is used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Argument that defines a Structure.

Strings in number of BaseTypes.

payload of a DLT message.

predefinedText (Static Data).

not. If set to True, the argument can be omitted from the

Argument is variable (determined at runtime) or not.

atp.Splitkey=context.dltContext, context.variation

<span id="page-68-0"></span>**A Mentioned Manifest Elements**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Package* M2::AUTOSARTemplates::LogAndTraceExtract *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *[Referrable](#page-78-1) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

**Tags:**atp.recommendedPackage=DltContexts

<span id="page-68-6"></span>application.

*Class* **DltApplication**

*Class* **DltArgument**

*Class* **DltContext**

application Description

dltArgument Entry

network Representation

meta-classes mentioned in the context of this document.

*Base ARObject*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *[Referrable](#page-78-1) Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

applicationId String 0..1 attr This attribute identifies the SW-C/BSW module in the log

<span id="page-68-4"></span>**Table A.1: DltApplication**

length PositiveInteger 0..1 attr Describes the DltArgument length in case of Arrays and

optional Boolean 0..1 attr This attribute defines whether the argument is optional or

**Table A.2: DltArgument**

*Note* This meta-class represents the Context that groups Log and Trace Messages that are generated by an

5

69 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

predefinedText Boolean 0..1 attr This attribute defines whether the DltArgument is a

variableLength Boolean 0..1 attr This attribute defines whether the length of the Dlt

<span id="page-68-3"></span><span id="page-68-2"></span><span id="page-68-1"></span>String 0..1 attr This attribute can be used to describe the applicationId

**Tags:**

and trace message.

Point.shortLabel

[DltArgument](#page-68-4) \* aggr This aggregation is used to describe subElements of a Dlt

<span id="page-68-5"></span>[SwDataDefProps](#page-79-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

*Note* This meta-class represents the application from which the log and trace message originates.

context [DltContext](#page-68-6) \* ref Definition of ContextIds for the Application.

used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.dltMessage, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=application.shortName, application.variation

produced by an application to distinguish functionality.

4

<span id="page-69-5"></span>String 0..1 attr This attribute can be used to describe the contextId that is

Context

**Tags:**

**Tags:**

Point.shortLabel

the Dlt protocol.

the output sink is the console.

0..1 attr This attribute allows to set a log level Threshold for Log

**Tags:**atp.Status=draft

Level filtering. **Tags:**atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-69-4"></span>contextId String 0..1 attr This attribute is used to group log and trace messages

dltMessage [DltMessage](#page-71-0) \* ref Group of Log and Trace Messages assigned to the Dlt

**Table A.3: DltContext**

*Note* This element represents an Ecu or Machine that produces logging and tracing information.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

application [DltApplication](#page-68-2) \* aggr Application on DltEcu that provides log or trace data.

<span id="page-69-3"></span>ecuId String 0..1 attr This attribute defines the name of the ECU for use within

**Table A.4: DltEcu**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

bufferOutput Boolean 0..1 attr This attribute defines whether a buffer is used in case that

5

70 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Class* **DltContext**

*Class* **DltEcu**

*Class* **DltLogSink**

<span id="page-69-0"></span>defaultLog Threshold

<span id="page-69-1"></span>**Tags:**

atp.Status=draft

LogTraceDefaultLog LevelEnum

context Description *Element*, *[Referrable](#page-78-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-78-1)*

<span id="page-69-2"></span>**Tags:**atp.recommendedPackage=DltEcus

*Note* The meta-class defines the output sink for DltLogMessages

atp.recommendedPackage=DltLogSinks

*Attribute Type Mult. Kind Note*

<span id="page-69-6"></span>*Element*, *[Referrable](#page-78-1)*, *UploadablePackageElement*

4

logChannelId String 0..1 attr This attribute identifies the LogChannel for usage within

<span id="page-70-1"></span>path UriString 0..1 attr This attribute defines the path to the file that is used as

queueSize PositiveInteger 0..1 attr Length of the queue (in which messages can be stored

<span id="page-70-2"></span>**Table A.5: DltLogSink**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class maps a PortPrototype to an output sink of a log and trace message.

atp.recommendedPackage=DltLogSinkToPortPrototypeMappings

*Element*, *[Referrable](#page-78-1)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

dltContext [DltContext](#page-68-6) 0..1 ref Assignement of the DltContext that groups log and trace

dltLogSink [DltLogSink](#page-69-1) \* ref Reference to the output sink to which the log or trace

<span id="page-70-3"></span>dltSessionId PositiveInteger 0..1 attr This attribute allows distinguishing log/trace messages

pPortPrototype PPortPrototype 0..1 iref Reference to PPortPrototype that is mapped to the DltLog

process [Process](#page-78-0) 0..1 ref This reference represents the process required as context

5

71 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Sink.

Boolean 0..1 attr This attributes defines the default trace status.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

ExecutableInstanceRef

for the mapping. **Tags:**atp.Status=draft

message will be transmitted, **Tags:**atp.Status=draft

Boolean 0..1 attr This attribute defines whether this DltLogSink supports

output sink.

the Log And Trace protocol. **Tags:**atp.Status=draft

mode messages shall be used.

0..1 ref Network configuration (Protocol, Port, IP Address) for

transmission of dlt messages on a specific VLAN.

non-Verbose Dlt messages. If disabled only verbose

before processing) in the unit "Log message".

messages that will be transmitted to the DltLogSink.

from different instances of the same SW-C.

**InstanceRef implemented by:**PPortPrototypeIn

*Class* **DltLogSink**

<span id="page-70-4"></span><span id="page-70-0"></span>[PlatformModule](#page-76-0) [EthernetEndpoint](#page-76-0) [Configuration](#page-76-0)

*Class* **DltLogSinkToPortPrototypeMapping**

atp.Status=draft

**Tags:**

defaultTrace State

endpoint Configuration

<span id="page-70-5"></span>nonVerbose Mode

4

rPortPrototype RPortPrototype 0..1 iref Reference to RPortPrototype that is mapped to a DltLog

<span id="page-71-0"></span>**Table A.6: DltLogSinkToPortPrototypeMapping**

messageId PositiveInteger 0..1 attr This attribute defines the unique Id for the DltMessage.

String 0..1 attr This attribute describes the message Type

<span id="page-71-5"></span>**Table A.7: DltMessage**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

5

72 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

TimeValue 0..1 attr This attribute describes the minimum timer resolution

Sink

[DltArgument](#page-68-4) \* aggr Ordered collection of DltArguments in the DltMessage.

<span id="page-71-1"></span>PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

platform implementation. **Tags:**atp.Status=draft

the enclosing Executable. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

(TimeValue of one tick) that is required by the Executable.

which this log message was called.

**Tags:**atp.Status=draft

ExecutableInstanceRef

**InstanceRef implemented by:**RPortPrototypeIn

*Class* **DltLogSinkToPortPrototypeMapping**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-78-1) Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Base ARObject*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *[Referrable](#page-78-1) Attribute Type Mult. Kind Note*

*Note* This element defines a DltMessage.

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-71-4"></span>messageLine Number

File

<span id="page-71-2"></span>Info

<span id="page-71-3"></span>messageSource

messageType

minimumTimer Granularity

reporting Behavior

*Class* **Executable**

**Tags:**

atp.Status=draft

ExecutionState ReportingBehavior

Enum

0..1 aggr This represents the root SwCompositionPrototype of the

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

**Table A.8: Executable**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

73 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-72-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

context.

0..1 attr Version of the executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **Executable**

version StrongRevisionLabel String

*Class Identifiable* (abstract)

RootSwComponent Prototype

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-78-1)*

rootSw Component Prototype

4

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-73-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

74 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

*Attribute Type Mult. Kind Note*

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, *DiagnosticRoutineSubfunction*, [DltApplication,](#page-68-2) [DltArgument,](#page-68-4) [DltMessage,](#page-71-0) DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, Event Handler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlexrayArTpNode, FlexrayTp PduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTime Master*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRouting Group, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, RecoveryNotification, ResourceConsumption, ResourceGroup, RootSwClusterDesign ComponentPrototype, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *ServiceMethodDeployment*, *ServiceNeeds*, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, Someip EventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, SystemMemoryUsage, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Tls JobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy,

*Class Identifiable* (abstract)

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-74-0"></span>**Table A.9: Identifiable**

dltEcu [DltEcu](#page-69-2) 0..1 ref Reference to the Ecu representation in the Log And Trace

logSink [DltLogSink](#page-69-1) \* ref Reference to output sinks for log or trace messages that

5

75 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Extract.

Boolean 0..1 attr This attribute defines whether the sessionId is used or not.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

are produced on the Machine.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class defines the attributes for the Log&Trace configuration on a specific machine.

*Base ARObject*, *AdaptiveModuleInstantiation*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *NonOsModule*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class* **LogAndTraceInstantiation**

<span id="page-74-1"></span>sessionId Support

**Tags:**atp.Status=draft

*Instantiation*, *[Referrable](#page-78-1) Attribute Type Mult. Kind Note*

Log and Trace module has access. From the Time Base Resource the Log and Trace module gets the needed

information to generate the time stamp.

4

<span id="page-75-2"></span>**Table A.10: LogAndTraceInstantiation**

*Note* This meta-class provides the ability to implement a PortInterface for support of Logging or Tracing.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-78-1)*

<span id="page-75-1"></span>**Table A.11: LogAndTraceInterface**

**Tags:**atp.recommendedPackage=LogAndTraceMessageCollectionSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

dltMessage [DltMessage](#page-71-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-75-0"></span>**Table A.12: LogAndTraceMessageCollectionSet**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-78-1)*

5

76 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Set.

**Tags:**

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.shortName, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note* – – – – –

TimeBaseResource 0..1 ref This reference is used to describe to which time base the

**Tags:**atp.Status=draft

*Class* **LogAndTraceInstantiation**

*Class* **LogAndTraceInterface**

**Tags:**

atp.Status=draft

*Class* **LogAndTraceMessageCollectionSet**

*Element*, *[Referrable](#page-78-1)*

*Note* Collection of DltMessages

*Class* **Machine**

**Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

*Attribute Type Mult. Kind Note*

<span id="page-75-3"></span>timeBase Resource

given Machine with respect to the launching and

atp.Splitkey=environmentVariable, environment

variables that shall be added to the environment defined

4

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

**Tags:**

Name atp.Status=draft

processor Processor 1..\* aggr This represents the collection of processors owned by the

**Table A.13: Machine**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

5

77 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

atp.recommendedPackage=PlatformModuleEndpointConfigurations

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-78-1)*

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *Packageable*

atp.Status=draft

implementing. **Tags:**atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

on the level of the enclosing Machine.

Variable.variationPoint.shortLabel

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

**Tags:**atp.Status=draft

atp.Splitkey=secureCommunicationDeployment.short

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

<span id="page-76-0"></span>**Tags:**atp.Status=draft

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

Implementation

atp.Status=draft

Connector

**Tags:**

*Class* **PlatformModuleEthernetEndpointConfiguration**

communication on a VLAN.

*Attribute Type Mult. Kind Note*

EthernetCommunication

default Application Timeout

environment Variable

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

communication Connector

4

tcpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a tcp port number.

udpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a udp port number.

<span id="page-77-0"></span>**Table A.14: PlatformModuleEthernetEndpointConfiguration**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *[Referrable](#page-78-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table A.15: PortPrototype**

78 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **PlatformModuleEthernetEndpointConfiguration**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

ipv4MulticastIp Address

ipv6MulticastIp Address

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

[LogAndTraceMessage](#page-75-1) [CollectionSet](#page-75-1)

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

*Class* **Process**

deterministic Client

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

<span id="page-78-0"></span>**Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

<span id="page-78-1"></span>Config

*Class Referrable* (abstract)

*Base ARObject*

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-72-0)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-71-5) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.16: Process**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

79 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-78-1)*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

preloaded into the memory. **Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

**Stereotypes:** isOfType

4

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-79-2"></span>**Table A.17: Referrable**

**Table A.18: SwComponentPrototype**

<span id="page-79-0"></span>5

80 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-79-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Class Referrable* (abstract)

*Class* **SwComponentPrototype**

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

shortName Fragment

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type SwComponentType 0..1 tref Type of the instance.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-72-0)*, *MultilanguageReferrable*, *[Referrable](#page-78-1)*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

4

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

81 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

dataConstr DataConstr 0..1 ref Data constraint for this data object.

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

*Class* <<atpVariation>> **SwDataDefProps**

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mult. Kind Note*

DisplayPresentation

Enum

*Base ARObject*

additionalNative TypeQualifier

display Presentation SwDataDefProps covers various aspects:

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

4

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

5

82 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

MCD system).

*Class* <<atpVariation>> **SwDataDefProps**

DataType

AbstractImplementation

implementation DataType

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency SwCalibrationAccess

Enum

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

5

83 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Tags:**

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

another data object.

swIntendedResolution.

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.19: SwDataDefProps**

84 of 84 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

more than one dimension.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

DataType

swValueBlock SizeMult (ordered)

valueAxisData Type