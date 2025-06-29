**Document Title** Specification of Log and Trace

**Document Change History**

• Introduced Non-modeled messages and Modeled messages to Chapter 7.3 Log

• Introduced Logger::WithLevel() API, to log messages and pass the LogLevel as an API parameter • Refactoring and editorial changes

• Removed Class LogManager. Moved remoteClientState() to Chapter 8.2 Function definitions (logging.h) • Added Functional Cluster shutdown behavior. Added Funtional Cluster

ara::core::Initialize() • Removed TSYNC related spec items

• Refactoring and editorial changes • Changed Document Status from

• Refactoring and editorial changes

Messages

initialization via

from Chapter 7.4

Final to published

• Changed APIs (Logstream, Logmanager, Logging)

• Changed initialization APIs

• Improved references • Log file definition

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Document Identification No** 853

• Refactoring and editorial changes • Log and Trace extensions added

No content changes

Initial release

2 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

[7 Functional specification](#page-13-0) 14

[7.1 Functional Cluster Lifecyle](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Startup](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Shutdown](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Necessary Parameters and Initialization](#page-14-0) . . . . . . . . . . . . . . . . . 15 [7.2.1 Application ID](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1.1 Application Description](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.2.2 Default Log Level](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.3 Log Mode](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.3.1 Log File Path](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.4 Context ID](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.5 Context Description](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.6 Initialization of the Logging framework](#page-17-3) . . . . . . . . . . . . . 18 [7.3 Log Messages](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Non-modeled messages](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Modeled messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2.1 API principles](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2.2 Log message model](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [7.3.2.3 Usage](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.4 Conversion Functions](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5 Log and Trace Timestamp](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.6 Log and Trace data loss prevention](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28

[8 API specification](#page-28-0) 29

4 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.1 API Common Data Types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.1.1 LogLevel](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.1.2 LogMode](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.1.3 LogHex8](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Further applicable specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[8.1.4 LogHex16](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.1.5 LogHex32](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.1.6 LogHex64](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.7 LogBin8](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.8 LogBin16](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.9 LogBin32](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.10 LogBin64](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.11 ClientState](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2 Function definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.1 CreateLogger](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.2 HexFormat \(uint8\)](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.3 HexFormat \(int8\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.4 HexFormat \(uint16\)](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.5 HexFormat \(int16\)](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.6 HexFormat \(uint32\)](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.7 HexFormat \(int32\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.8 HexFormat \(uint64\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.9 HexFormat \(int64\)](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.10 BinFormat \(uint8\)](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.11 BinFormat \(int8\)](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.12 BinFormat \(uint16\)](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.13 BinFormat \(int16\)](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.14 BinFormat \(uint32\)](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.15 BinFormat \(int32\)](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.16 BinFormat \(uint64\)](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.17 BinFormat \(int64\)](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.18 remoteClientState](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.19 Wrapper object creator](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [8.2.20 Logger of an argument with attributes](#page-40-2) . . . . . . . . . . . . . 41 [8.2.21 Logger of modeled message](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [8.3 Class definitions](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.1 Class LogStream](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.1.1 Extending the Logging API to understand custom types](#page-42-2) 43 [8.3.1.2 LogStream::Flush](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [8.3.1.3 Built-in operators for natively supported types](#page-44-1) . . . . 45 [8.3.1.4 Built-in operators for conversion types](#page-48-0) . . . . . . . . 49 [8.3.1.5 Built-in operators for extra types](#page-51-0) . . . . . . . . . . . . 52 [8.3.2 Class Logger](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.1 Logger::LogFatal](#page-55-1) . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.2 Logger::LogError](#page-55-2) . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.3 Logger::LogWarn](#page-56-0) . . . . . . . . . . . . . . . . . . . . 57 [8.3.2.4 Logger::LogInfo](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.2.5 Logger::LogDebug](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.3.2.6 Logger::LogVerbose](#page-57-1) . . . . . . . . . . . . . . . . . . 58 [8.3.2.7 Logger::IsEnabled](#page-57-2) . . . . . . . . . . . . . . . . . . . 58 [8.3.2.8 Logger::WithLevel](#page-58-0) . . . . . . . . . . . . . . . . . . . 59

5 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[A Mentioned Manifest Elements](#page-59-0) 60

[B History of Constraints and Specification Items](#page-73-0) 74

6 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[to AUTOSAR Release yy-mm](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74

[B.1 Constraint and Specification Item History of this document according](#page-73-1)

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

7 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

8 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-7-14"></span>Application process An executable instance (process) that is running on a [Machine](#page-7-10)

mentation of the [LT protocol](#page-7-5)

<span id="page-7-5"></span>LT protocol Original name of the protocol itself (Log and Trace), specified in the

<span id="page-7-6"></span>Logging Client An external tool which can remotely interact with the [Logging frame-](#page-7-9)

<span id="page-8-0"></span>**3 Input documents & related standards and norms**

<span id="page-8-1"></span>**3.1 Input documents**

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_TR\_Glossary

<span id="page-8-6"></span>[4] Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

<span id="page-8-7"></span>[5] Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

AUTOSAR\_SWS\_TimeSync

for implementation of [Log and Trace](#page-7-2).

<span id="page-8-2"></span>**3.2 Further applicable specification**

<span id="page-8-5"></span>[3] Specification of Manifest

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-8"></span>[6] Specification of Time Synchronization for Adaptive Platform

AUTOSAR provides a core specification [\[4,](#page-8-6) SWS AdaptiveCore] which is also applicable for [Log and Trace](#page-7-2). The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required specification

9 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The provided [Logging framework](#page-7-9) API is designed to be independent from the underlying [Logging back-end](#page-7-11) implementation and as such doesn't impose limitations.

10 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-9-1"></span>**4.1 Known limitations**

No restrictions to applicability.

<span id="page-10-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR [AUTOSAR Adaptive Platform](#page-7-1) and

11 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

There are no dependencies to other [Functional Cluster](#page-7-7)s.

<span id="page-10-1"></span>**5.1 Platform dependencies**

therefore depends on it.

[\[SWS\\_LOG\\_00001\]](#page-13-4) [\[SWS\\_LOG\\_00002\]](#page-18-0) [\[SWS\\_LOG\\_00004\]](#page-18-1) [\[SWS\\_LOG\\_00005\]](#page-18-2) [\[SWS\\_LOG\\_00006\]](#page-18-3) [\[SWS\\_LOG\\_00007\]](#page-18-4) [\[SWS\\_LOG\\_00008\]](#page-24-0) [\[SWS\\_LOG\\_00009\]](#page-24-1) [\[SWS\\_LOG\\_00010\]](#page-24-2) [\[SWS\\_LOG\\_00011\]](#page-24-3) [\[SWS\\_LOG\\_00012\]](#page-24-4) [\[SWS\\_LOG\\_00013\]](#page-24-5) [\[SWS\\_LOG\\_00015\]](#page-25-1) [\[SWS\\_LOG\\_00016\]](#page-25-2) [\[SWS\\_LOG\\_00017\]](#page-25-3) [\[SWS\\_LOG\\_00018\]](#page-28-4) [\[SWS\\_LOG\\_00019\]](#page-28-5) [\[SWS\\_LOG\\_00021\]](#page-32-3) [\[SWS\\_LOG\\_00022\]](#page-32-4) [\[SWS\\_LOG\\_00023\]](#page-33-3) [\[SWS\\_LOG\\_00024\]](#page-33-4) [\[SWS\\_LOG\\_00025\]](#page-33-5) [\[SWS\\_LOG\\_00026\]](#page-34-2) [\[SWS\\_LOG\\_00027\]](#page-34-3) [\[SWS\\_LOG\\_00028\]](#page-35-2) [\[SWS\\_LOG\\_00029\]](#page-35-3) [\[SWS\\_LOG\\_00030\]](#page-36-2) [\[SWS\\_LOG\\_00031\]](#page-36-3) [\[SWS\\_LOG\\_00032\]](#page-37-2) [\[SWS\\_LOG\\_00033\]](#page-37-3) [\[SWS\\_LOG\\_00034\]](#page-38-2) [\[SWS\\_LOG\\_00035\]](#page-38-3) [\[SWS\\_LOG\\_00036\]](#page-39-2) [\[SWS\\_LOG\\_00037\]](#page-39-3) [\[SWS\\_LOG\\_00039\]](#page-44-2) [\[SWS\\_LOG\\_00040\]](#page-44-3) [\[SWS\\_LOG\\_00041\]](#page-44-4) [\[SWS\\_LOG\\_00042\]](#page-45-0) [\[SWS\\_LOG\\_00043\]](#page-45-1) [\[SWS\\_LOG\\_00044\]](#page-45-2) [\[SWS\\_LOG\\_00045\]](#page-46-0) [\[SWS\\_LOG\\_00046\]](#page-46-1) [\[SWS\\_LOG\\_00047\]](#page-46-2) [\[SWS\\_LOG\\_00048\]](#page-47-0) [\[SWS\\_LOG\\_00049\]](#page-47-1) [\[SWS\\_LOG\\_00050\]](#page-47-2) [\[SWS\\_LOG\\_00051\]](#page-51-1) [\[SWS\\_LOG\\_00053\]](#page-48-1) [\[SWS\\_LOG\\_00054\]](#page-48-2) [\[SWS\\_LOG\\_00055\]](#page-49-0) [\[SWS\\_LOG\\_00056\]](#page-49-1) [\[SWS\\_LOG\\_00057\]](#page-49-2) [\[SWS\\_LOG\\_00058\]](#page-50-0) [\[SWS\\_LOG\\_00059\]](#page-50-1) [\[SWS\\_LOG\\_00060\]](#page-50-2) [\[SWS\\_LOG\\_00062\]](#page-51-2) [\[SWS\\_LOG\\_00063\]](#page-52-0) [\[SWS\\_LOG\\_00064\]](#page-55-3) [\[SWS\\_LOG\\_00065\]](#page-55-4) [\[SWS\\_LOG\\_00066\]](#page-56-2) [\[SWS\\_LOG\\_00067\]](#page-56-3) [\[SWS\\_LOG\\_00068\]](#page-57-3) [\[SWS\\_LOG\\_00069\]](#page-57-4) [\[SWS\\_LOG\\_00070\]](#page-57-5) [\[SWS\\_LOG\\_00082\]](#page-26-1) [\[SWS\\_LOG\\_00083\]](#page-26-2) [\[SWS\\_LOG\\_00091\]](#page-26-3) [\[SWS\\_LOG\\_00095\]](#page-27-1) [\[SWS\\_LOG\\_00098\]](#page-31-2) [\[SWS\\_LOG\\_00101\]](#page-40-3) [\[SWS\\_LOG\\_00108\]](#page-29-3) [\[SWS\\_LOG\\_00109\]](#page-29-4) [\[SWS\\_LOG\\_00110\]](#page-29-5) [\[SWS\\_LOG\\_00111\]](#page-30-4) [\[SWS\\_LOG\\_00112\]](#page-30-5) [\[SWS\\_LOG\\_00113\]](#page-30-6) [\[SWS\\_LOG\\_00114\]](#page-30-7) [\[SWS\\_LOG\\_00115\]](#page-31-3) [\[SWS\\_LOG\\_00120\]](#page-25-4) [\[SWS\\_LOG\\_00122\]](#page-13-5) [\[SWS\\_LOG\\_00123\]](#page-14-2) [\[SWS\\_LOG\\_00124\]](#page-52-1) [\[SWS\\_LOG\\_00128\]](#page-53-0) [\[SWS\\_LOG\\_00129\]](#page-54-0) [\[SWS\\_LOG\\_00130\]](#page-24-6) [\[SWS\\_LOG\\_00131\]](#page-58-1) [\[SWS\\_LOG\\_00201\]](#page-40-4) [\[SWS\\_LOG\\_00203\]](#page-40-5)

[\[SWS\\_LOG\\_00204\]](#page-41-1)

12 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-1"></span>**[RS\_LT\_00003]** Applications shall

**Requirement Description Satisfied by**

module.

have the possibility to send log or trace messages to the LT

The following table references the requirements specified in RS Log And Trace [\[5\]](#page-8-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_LOG\\_00082\]](#page-26-1) [\[SWS\\_LOG\\_00083\]](#page-26-2)

[\[SWS\\_LOG\\_00015\]](#page-25-1) [\[SWS\\_LOG\\_00016\]](#page-25-2) [\[SWS\\_LOG\\_00017\]](#page-25-3) [\[SWS\\_LOG\\_00120\]](#page-25-4)

[\[SWS\\_LOG\\_00008\]](#page-24-0) [\[SWS\\_LOG\\_00009\]](#page-24-1) [\[SWS\\_LOG\\_00010\]](#page-24-2) [\[SWS\\_LOG\\_00011\]](#page-24-3) [\[SWS\\_LOG\\_00012\]](#page-24-4) [\[SWS\\_LOG\\_00013\]](#page-24-5) [\[SWS\\_LOG\\_00125\]](#page-52-2) [\[SWS\\_LOG\\_00126\]](#page-53-1)

[\[SWS\\_LOG\\_00005\]](#page-18-2) [\[SWS\\_LOG\\_00006\]](#page-18-3)

[\[SWS\\_LOG\\_00091\]](#page-26-3)

[\[SWS\\_LOG\\_00095\]](#page-27-1)

[\[SWS\\_LOG\\_00007\]](#page-18-4)

[\[SWS\\_LOG\\_00004\]](#page-18-1)

[\[SWS\\_LOG\\_00004\]](#page-18-1)

[\[SWS\\_LOG\\_00130\]](#page-24-6)

[\[SWS\\_LOG\\_00001\]](#page-13-4)

13 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

module.

level.

message shall contain a timestamp, which will be added to the message during reception of the message in the LT

to monitor and shape the amount of LT log and trace events.

applications to check the current severity

conversion functions for hexadecimal and binary values.

applications to provide meta information.

applications to provide Logging Information.

grouping of Logging

Information.

early logging capabilities.

initialization and registration.

<span id="page-12-7"></span>**[RS\_LT\_00017]** Each log and trace

<span id="page-12-8"></span>**[RS\_LT\_00030]** Logging shall be able

<span id="page-12-4"></span>**[RS\_LT\_00045]** Logging shall enable

<span id="page-12-6"></span>**[RS\_LT\_00046]** Logging shall provide

<span id="page-12-1"></span>**[RS\_LT\_00047]** Logging shall support

<span id="page-12-2"></span>**[RS\_LT\_00048]** Logging shall enable

<span id="page-12-5"></span>**[RS\_LT\_00049]** Logging shall enable

<span id="page-12-3"></span>**[RS\_LT\_00050]** Logging shall support

<span id="page-12-0"></span>**[RS\_LT\_00052]** Logging shall provide

<span id="page-13-0"></span>**7 Functional specification**

The following functionalities are provided:

ara::core::Deinitialize().

<span id="page-13-1"></span>**7.1 Functional Cluster Lifecyle**

file system.

[7.4\)](#page-25-0)

<span id="page-13-2"></span>**7.1.1 Startup**

fined behavior.

<span id="page-13-3"></span>**7.1.2 Shutdown**

*[LT\\_00003\)](#page-11-1)*

This specification defines the usage of the defined C++ [Logging API](#page-7-12) for the [Log](#page-7-2) [and Trace](#page-7-2). [Adaptive Application](#page-7-3)s can use these functions to forward [Log](#page-7-13) [message](#page-7-13)s to various sinks, for example the network, a serial bus, the console or the

2) Utility methods to convert decimal values into hexadecimal or binary values (see

[Adaptive Application](#page-7-3)s and Functional Clusters can startup (see [7.1.1\)](#page-13-2) and shutdown (see [7.1.2\)](#page-13-3) all Functional Clusters with direct ARA interfaces (e.g. the [Logging framework](#page-7-9)), by calling ara::core::Initialize() or

In order to initialize the Logging framework, mandatory information needs to be provided to the [Logging framework](#page-7-9). These information are extracted from the application execution manifest and the AUTOSAR Meta-Model. The execution manifest parameter Executable.loggingBehavior defines if the logging functionality should be initialized. Initialization of the Logging framework (via ara::core::Initialize) is mandatory before usage of any ara::log API. Failure to do so will result in unde-

<span id="page-13-4"></span>**[SWS\_LOG\_00001]** dLog message logged before the [Logging framework](#page-7-9) is able to process them (e.g. daemon communication is not established) shall be queued. The queue size is defined by [LogAndTraceInstantiation](#page-62-0).queueSize. If this size is exceeded the oldest entries shall be discarded.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00052\)](#page-12-0)*

<span id="page-13-5"></span>**[SWS\_LOG\_00122]**{DRAFT} dWhen ara::core::Deinitialize() is called, the [Logging](#page-7-9) [framework](#page-7-9) shall make sure, that no new client connections can be established.c*[\(RS\\_-](#page-11-1)*

14 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

1) Methods for initializing the [Logging framework](#page-7-9) (see [7.3\)](#page-20-0)

4) Log and trace network bandwith limitation (see chapter [7.6\)](#page-27-0)

3) Automatic timestamping of [Log message](#page-7-13)s (see [7.5\)](#page-26-0)

<span id="page-14-2"></span>**[SWS\_LOG\_00123]**{DRAFT} dWhen ara::core::Deinitialize() is called, the [Logging](#page-7-9) [framework](#page-7-9) shall take care that all remaining messages in the buffer can be collected,

To be able to distinguish the logs of different application instances within a system (e.g. an ECU or even the whole vehicle), every [Application process](#page-7-14), in that system,

In order to be able to distinguish the logs from different logical groups within an [Appli](#page-7-14)[cation process](#page-7-14), for every context within an [Application process](#page-7-14) a particular ID and a description has to be assigned. Every [Application process](#page-7-14) can have an

[Machine](#page-63-0)-specific configuration settings for the Log and Trace functional cluster are collected in [LogAndTraceInstantiation](#page-62-0). The [Application process](#page-7-14)es using the [Logging framework](#page-7-9) need to supply the following configuration through the ap-

• The default log level, if not set through the manifest a default predefined value is

• The log file path, in case of a specific log mode that indicates logging to a file

The [Application process](#page-7-14) using the [Logging framework](#page-7-9) creates a [Logging](#page-7-15) [instance](#page-7-15) per context. The context is defined at creation of the [Logging instance](#page-7-15)

• The default log level, if not set through the manifest a default predefined value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-7-9) actual implementation, i.e. [Logging back-end](#page-7-11),

15 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

if a client is connected.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

The concept of identifying the user application:

has to get a particular ID and a description.

The concept of log contexts:

plication execution manifest:

• Application description

and the following information should be provided:

• Application ID

• The log mode

• Context ID

<span id="page-14-1"></span>**7.2.1 Application ID**

set

• Context description

set

<span id="page-14-0"></span>**7.2 Necessary Parameters and Initialization**

arbitrary amount of contexts, but at least one – the default context.

the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-7-14) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [applicationId](#page-59-1) in the [DltLogChannel](#page-59-2) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-7-14), meaning if the same [Application process](#page-7-14) is started multiple times it shall have an own ID per instance.

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [applicationDescription](#page-59-3) in the [DltLogChannel](#page-59-2) is an optional setting that allows to describe the [applicationId](#page-59-1) as descriptive text.

The [Log severity level](#page-7-16) represents the severity of the log messages. Severity levels are defined in chapter [7.3.](#page-20-0) [logTraceDefaultLogLevel](#page-59-4) in the [DltLogChannel](#page-59-2)

Each initiated log message is qualified with such a severity level. The default [Log](#page-7-16) [severity level](#page-7-16) is set through the application configuration per [Application](#page-7-14) [process](#page-7-14). The [Log severity level](#page-7-16) acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the [Logging framework](#page-7-9),

The default [Log severity level](#page-7-16) is the initially configured log reporting level for a

The [Application process](#page-7-14) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying back-end. E.g. remotely via a [Logging client](#page-7-6) for example [DLT](#page-7-8) Viewer. The same applies for the

The design rationale for providing an initial default [Log severity level](#page-7-16) application wide against having per context default [Log severity level](#page-7-16)s is the following:

16 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

• It simplifies the API usage. Otherwise the user will have to define a context default

certain [Application process](#page-7-14), though it can be overriden per context.

[Log severity level](#page-7-16) for each group before using the API.

defines the initial log reporting level for the application instance.

message.

<span id="page-15-0"></span>**7.2.1.1 Application Description**

<span id="page-15-1"></span>**7.2.2 Default Log Level**

while the others are ignored.

context reporting level.

**Note**:

• The context separation of [Log message](#page-7-13)s is possible during runtime.

Depending on the [Logging framework](#page-7-9) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-7-13) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsible to populate this information in the machine manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [logTraceLogMode](#page-59-5) is equivalent to the log mode described here, for more information see [\[3\]](#page-8-5). [logTraceLogMode](#page-59-5) in the [DltLogChan](#page-59-2)[nel](#page-59-2) of the [LogAndTraceInstantiation](#page-62-0) defines the destination to which the log

**Figure 7.1: Log mode**

As shown in the diagram, once the log mode is set to use the [Logging back-end](#page-7-11) the configuration is of that back-end is centralized in the [Machine](#page-63-0) manifest configuration. For example, the [Logging back-end](#page-7-11) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-63-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-7-13)s is configured with the [PlatformModuleEthernetEndpointConfiguration](#page-64-0) that is aggregated by the [LogAndTraceInstantiation](#page-62-0) via [DltLogChannel](#page-59-2) in the role [endpoint-](#page-59-6)

17 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-16-0"></span>**7.2.3 Log Mode**

messages will be forwarded.

[Configuration](#page-59-6).

In case the log mode is set to log to a file, a destination directory path needs to be provided. [logTraceFilePath](#page-59-7) in the [DltLogChannel](#page-59-2) defines the destination file to which the logging information is passed. This option is provided for development,

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-7-14). The Context ID is passed as a string value. Depending on the actual implementation of the [Logging back-end](#page-7-11), the length of the Context ID might be limited. Context ID is unique in the scope of an [Application](#page-7-14) [process](#page-7-14) and as such the developer is responsible for assigning it and this information is not modeled in the manifest. There is no need for uniqueness of Context IDs across multiple different [Application process](#page-7-14)es as the Application ID will be the

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-7-14)es and therefore are running within the [Appli](#page-7-14)[cation process](#page-7-14)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-7-14). In order to distinguish the internal library logs from the [Application process](#page-7-14) logs or from other library logs within same process, each library might need to reserve its own Context IDs system wide –

Since the length of the Context ID can be quite short, an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

From the [Application process](#page-7-14)' perspective, the [Logging framework](#page-7-9) is intialized and a logger instance is created when an [Application process](#page-7-14) decides to register a logging context. These contexts are used to logically cluster logging infor-

18 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

at least when it shall be used by more than one [Application process](#page-7-14).

the Context description is implementation dependent.

<span id="page-17-3"></span>**7.2.6 Initialization of the Logging framework**

integration and prototyping purposes and is not suitable for production.

<span id="page-17-0"></span>**7.2.3.1 Log File Path**

<span id="page-17-1"></span>**7.2.4 Context ID**

differentiator.

<span id="page-17-2"></span>**7.2.5 Context Description**

system or the communication bus.

**Note**:

mation.

<span id="page-18-0"></span>**[SWS\_LOG\_00002]**{DRAFT} dIn case of any errors occurring inside the [Logging](#page-7-9) [framework](#page-7-9) or underlying system, it is intended to not bother the [Application pro](#page-7-14)[cess](#page-7-14) and silently discard the function calls. For this purpose, the relevant interfaces

<span id="page-18-1"></span>**[SWS\_LOG\_00004]**{DRAFT} dThe application execution manifest should provide the

- The directory path (only necessary if LogMode::kFile is given as log mode)

Depending on the [Logging framework](#page-7-9) implementation not all of the features might

<span id="page-18-2"></span>**[SWS\_LOG\_00005]** dThe function CreateLogger() shall create a logger context instance internally inside the [Logging framework](#page-7-9) and return it as reference to the using application. Before a [Log message](#page-7-13) can be processed, at least one logger con-

This strong ownership relationship of contexts to the [Logging framework](#page-7-9) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging back-end](#page-7-11), its lifetime must be ensured

<span id="page-18-3"></span>**[SWS\_LOG\_00006]** dBy calling CreateLogger(), the following parameters need to

- The [Log severity level](#page-7-16) (as an optional parameter, defaults to

<span id="page-18-4"></span>**[SWS\_LOG\_00007]** d[Application process](#page-7-14)es should be able to check if a desired [Log severity level](#page-7-16) is configured through the function IsLogEnabled(). This mechanism conserves CPU and memory resources that are used during preparation of

19 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

neither specify return values nor throw exceptions.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

following information for the [Logging framework](#page-7-9) to be initialized:

- A unique application ID

- The log mode

**Note:**

**Note:**

be provided:

- The context ID

- The context description

LogLevel::kWarn)

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-3)*

- An application description

- The default [Log severity level](#page-7-16)

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00047,](#page-12-1) [RS\\_LT\\_00048\)](#page-12-2)*

be supported, hence not all of the properties will be used.

text shall be available.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-3)*

until the end of the [Application process](#page-7-14).

logging information, as this logging information is filtered by the [Logging framework](#page-7-9)

20 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

later on.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00045\)](#page-12-4)*

Log messages can generally be output to different targets. The Log and Trace Func-

Most of the discussion in this section assumes that messages are being output to a network, as this use case requires the additional consideration of minimizing network

The Log And Trace Functional Cluster offers two principal "classes" of log messages: *Modeled* and *Non-Modeled* messages. Both these support adding one or more "arguments" to a log message. A log message without any arguments serves no purpose

*Non-Modeled* messages are the traditional way of composing log messages: All arguments of the message are added to an internal message buffer and then eventually serialized for output, either to a console/file, or via network. All parts of the messages will be sent via network. In the DLT protocol, these messages are called "verbose"

*Modeled* messages are designed to reduce traffic on the network, by omitting certain static (i.e. unchanging) parts of a message from the network. As the name suggests, these parts are instead added to the application ARXML model. In the DLT protocol, these messages are called "non-verbose" messages. A log message viewer application is able to display the full message by combining the static parts from the model

Non-modeled messages are mainly used during development, as the information required for the modeled messages may not be available at that time. However, nonmodeled messages can impose a high load on the network, making modeled mes-

The ara::log Functional Cluster supports defining and using both modeled and non-

The ara::log Functional Cluster defines a "Builder"-pattern inspired set of APIs for constructing non-modeled messages. The [ara::log::Logger::WithLevel](#page-58-2) member function is used for creating a [ara::log::LogStream](#page-42-3) object which is then subsequently filled with message content (i.e. message arguments). Alternatively to [ara::log::Logger::WithLevel](#page-58-2), there are also separate member functions for

21 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

creating a [ara::log::LogStream](#page-42-3) object, one per supported log level.

<span id="page-20-0"></span>**7.3 Log Messages**

- the console

- a network

and is discarded.

messages.

load.

tional Cluster supports these logging targets:

with the dynamic parts from the received message.

<span id="page-20-1"></span>**7.3.1 Non-modeled messages**

sages usually the preferred choice in production systems.

modeled messages in a single application at the same time.

- a file on a local file system

Arguments are added to a verbose message by calling an appropriate operator<<

The ara::log Functional Cluster defines such operator<< overloads for all C++ arithmetic types, for bool, for string types, and for a number of ara::core types. Application-defined data types can be logged as well, by providing suitable opera-

As the application model allows "annotating" arguments with attributes, the ara::log API for non-modeled messages also supports this. Arguments of certain types can be

The string argument "text" is annotated with a "name" attribute called "identifier". The double argument 4.2 is annotated with a "name" attribute "velocity" and a "unit" of "m/s". These attributes can only be set for some of the built-in types that the ara::log API

Non-modeled messages can also contain information about the location of the log message call in source code. For this purpose, the member function [ara::log::-](#page-54-1) [LogStream::WithLocation](#page-54-1) is called with the filename and line number of the call site. These should usually come from the compiler-defined \_\_FILE\_\_ and \_\_LINE\_\_

These are easiest set via a macro-based frontend for ara::log, but no such macro

The ara::log Functional Cluster defines a single member function [ara::log::-](#page-41-2) [Logger::Log](#page-41-2) for sending modeled messages. Unlike the non-modeled message APIs, it represents a single-call interface, i.e. a single function call passes all arguments to the Logger instance and performs all necessary actions to generate and

This has the advantage that the runtime cost for a modeled message that is eventually not being output (because the message's log level does not reach the configured log level threshold) can be made very small: after parameter passing and function call, a single if clause checks the log level threshold and immediately returns if the threshold

22 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

logger.WithLevel(LogLevel::kInfo) << "text" << 4.2;

annotated with a "name" and possibly also a "unit" attribute. For instance:

supports, i.e. all arithmetic types, bool, strings, and raw data blobs.

overload for the desired argument:

<sup>1</sup> logger.WithLevel(LogLevel::kInfo) <sup>2</sup> << Arg("text", "identifier") <sup>3</sup> << Arg(4.2, "velocity", "m/s");

<sup>2</sup> .WithLevel(LogLevel::kInfo)

<span id="page-21-0"></span>**7.3.2 Modeled messages**

<span id="page-21-1"></span>**7.3.2.1 API principles**

send the message.

<sup>3</sup> .WithLocation(\_\_FILE\_\_, \_\_LINE\_\_) << ...;

has yet been defined in the Adaptive Platform.

tor<< overloads for them.

symbols:

<sup>1</sup> logger

is not reached. This contrasts with the non-modeled message APIs, where multiple function calls are performed for constructing a message object, even if that is then

All modeled messages are defined as [DltMessage](#page-61-0)s, which are aggregated by a [DltMessageCollectionSet](#page-62-1) that is referenced by the [System](#page-71-0). Each [DltMes](#page-61-0)[sage](#page-61-0) contains a [messageId](#page-61-1), which needs to be unique within an ECU, and the [messageTypeInfo](#page-61-2) denoting the log level, and optionally the [messageSourceFile](#page-61-3) and [messageLineNumber](#page-61-4). The [DltMessage](#page-61-0) aggregates an ordered list of [DltAr](#page-59-8)[gument](#page-59-8)s, which in turn refer to an [SwDataDefProps](#page-67-0) in the role [networkRepresen](#page-59-9)[tation](#page-59-9). The name of a log message argument is taken from the [shortName](#page-66-0) of the

[DltArgument](#page-59-8), while the type and unit are taken from the [SwDataDefProps](#page-67-0).

[Mapping](#page-60-1) to a [ProcessDesign](#page-66-1), which in turn refers to the [Executable](#page-62-2).

At design time, the [DltMessage](#page-61-0)s are allocated to a [DltLogChannelDesign](#page-60-0), which is mapped to the application using a [DltLogChannelDesignToProcessDesign-](#page-60-1)

At deployment time, the [DltLogChannelDesign](#page-60-0) is referenced by a [DltLogChan](#page-59-2)[nel](#page-59-2), which inherits the [DltMessage](#page-61-0)s from the design phase. The [DltLogChannel](#page-59-2) is mapped to the application using a [DltLogChannelToProcessMapping](#page-61-5) referencing a [Process](#page-65-0) of the [Executable](#page-62-2). All [DltLogChannel](#page-59-2)s are aggregated by the [LogAndTraceInstantiation](#page-62-0) of the ECU, that carries the [dltEcuId](#page-63-1) and [queue-](#page-63-2)[Size](#page-63-2), and with [sessionIdSupport](#page-63-3) the information whether session IDs are used. A [DltLogChannel](#page-59-2) contains the [applicationId](#page-59-1) and [contextId](#page-59-10) and the corresponding [applicationDescription](#page-59-3) and [contextDescription](#page-59-11). It may refer to a [ServiceInstanceToPortPrototypeMapping](#page-66-2), in which case the log messages from this port will use the [contextId](#page-59-10) of the [DltLogChannel](#page-59-2). A [DltLogChannel](#page-59-2) also contains the [sessionId](#page-60-2), and with [nonVerboseMode](#page-60-3) the information whether modeled messages will be sent as verbose messages as if they were non-modeled messages. And finally, a [DltLogChannel](#page-59-2) contains a [logTraceDefaultLogLevel](#page-59-4) giving the initial threshold for log messages, [logTraceLogMode](#page-59-5) configuring the destination of log messages, and the [logTraceFilePath](#page-59-7) when the destination is [file](#page-63-4).

The C++ API assumes the existence of a tool that scans source code for modeled log message call sites and generates the expected symbols with unique IDs on-demand.

The framework is required to scan all source code for invocations of the [ara::log:-](#page-41-2) [:Logger::Log](#page-41-2) member function, and generate a symbol that matches the first argu-

23 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

For instance, if the ARXML representation of the manifest contains the following:

eventually discarded.

<span id="page-22-1"></span>**7.3.2.3 Usage**

ment of that member function call.

**<DLT-MESSAGE-COLLECTION-SET>**

<span id="page-22-0"></span>**7.3.2.2 Log message model**

**<SHORT-NAME>**DltMessages**</SHORT-NAME>**

**<SHORT-NAME>**SpeedMsg**</SHORT-NAME>**

and the source code contains this code sequence:

**Store LogStream objects in a variable**:

[Logger::Log](#page-41-2) matches the model of the particular message.

variable goes out of scope, at the end of the function block.

then the framework will define a global constexpr variable called SpeedMsg of an implementation-defined type. This variable contains knowledge about the message's modeled aspects, such as parameter types and log level, allowing the ara::log implementation to verify that the number of types of parameters given to [ara::log::-](#page-41-2)

The message variable definitions will be made available via ara/log/logger.h.

It is also possible to use the [Logging API](#page-7-12) in an alternative way by storing a [ara::](#page-42-3) [log::LogStream](#page-42-3) object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the [Logging framework](#page-7-9), the [ara::log::LogStream::Flush](#page-44-5) method needs to be called, otherwise the buffer will be processed when the object dies, i.e. when the

Due to the fact that a [ara::log::LogStream](#page-42-3) is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance depends on the [Logging framework](#page-7-9) implementation. However the main goal of this alternative usage of the [Logging API](#page-7-12) is to get the multi-line builder functionality.

It is highly advised NOT to hold global [ara::log::LogStream](#page-42-3) objects in multithreaded [Application](#page-7-17)s, because then concurrent access protection will no longer

24 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

**<DLT-MESSAGES> <DLT-MESSAGE>**

**</DLT-MESSAGE> </DLT-MESSAGES>**

<sup>1</sup> Logger& logger = ...

**Performance remark**:

**Usage examples**:

be covered by the [Logging API](#page-7-12).

<sup>3</sup> // the block is was created

**Note**:

<sup>2</sup> logger.Log(SpeedMsg, 4.2);

**</DLT-MESSAGE-COLLECTION-SET>**

...

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

ior. This applies for the whole [Logging API](#page-7-12).

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

*[LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

insert stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

insert stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-5)*

appends a newline to the [Log message](#page-7-13).

<sup>8</sup> localLogInfo.Flush();

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

**New line**: Because of convenience purposes the [Logging framework](#page-7-9) automatically

**Multiple payload arguments**: When one message consists of more than one payload argument, payload arguments a separated by single whitespaces for console output.

<span id="page-24-0"></span>**[SWS\_LOG\_00008]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Fatal, the API [ara::log::Logger::LogFatal](#page-55-5) shall be called. This API returns a [ara:-](#page-42-3) [:log::LogStream](#page-42-3) object that has to be used by passing arguments via the insert

<span id="page-24-1"></span>**[SWS\_LOG\_00009]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Error, the API [ara::log::Logger::LogError](#page-56-4) shall be called. This API returns a [ara:-](#page-42-3) [:log::LogStream](#page-42-3) object that has to be used by passing arguments via the insert

<span id="page-24-2"></span>**[SWS\_LOG\_00010]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Warning, the API [ara::log::Logger::LogWarn](#page-56-5) shall be called. This API returns a [ara::log::LogStream](#page-42-3) object that has to be used by passing arguments via the

<span id="page-24-3"></span>**[SWS\_LOG\_00011]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Info, the API [ara::log::Logger::LogInfo](#page-56-6) shall be called. This API returns a [ara:-](#page-42-3) [:log::LogStream](#page-42-3) object that has to be used by passing arguments via the insert

<span id="page-24-4"></span>**[SWS\_LOG\_00012]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Debug, the API [ara::log::Logger::LogDebug](#page-57-6) shall be called. This API returns a [ara:-](#page-42-3) [:log::LogStream](#page-42-3) object that has to be used by passing arguments via the insert

<span id="page-24-5"></span>**[SWS\_LOG\_00013]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Verbose, the API [ara::log::Logger::LogVerbose](#page-57-7) shall be called. This API returns a [ara::log::LogStream](#page-42-3) object that has to be used by passing arguments via the

<span id="page-24-6"></span>**[SWS\_LOG\_00130]**{DRAFT} dTo write a Log message with a programmatically determined log level, the API Logger::WithLevel(LogLevel logLevel) shall be called.c*[\(RS\\_-](#page-11-1)*

25 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-25-0"></span>**7.4 Conversion Functions**

format instead of decimal format.

tation.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-6)*

*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-6)*

*[00003,](#page-11-1) [RS\\_LT\\_00046\)](#page-12-6)*

*[RS\\_LT\\_00046\)](#page-12-6)*

numbers into the hexadecimal or binary system.

Sometimes it makes sense to represent integer numbers in hexadecimal or binary

For this purpose, the following functions are defined to convert provided decimal

<span id="page-25-4"></span>**[SWS\_LOG\_00120]**{DRAFT} dDedicated conversion functions are provided for conversion of positive decimal numbers into a string with hexadecimal or binary represen-

<span id="page-25-1"></span>**[SWS\_LOG\_00015]**{DRAFT} dDedicated conversion functions are provided for conversion of decimal numbers into a string with hexadecimal or binary representation, where the most significant bit shall be set to '1' for negative numbers.c*[\(RS\\_LT\\_00003,](#page-11-1)*

<span id="page-25-2"></span>**[SWS\_LOG\_00016]**{DRAFT} dFunction HexFormat() shall provide functionality to convert an integer decimal number into a string with hexadecimal representation.c

<span id="page-25-3"></span>**[SWS\_LOG\_00017]**{DRAFT} dFunction BinFormat() shall provide functionality to convert an integer decimal number into a string with binary representation.c*[\(RS\\_LT\\_-](#page-11-1)*

26 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-26-0"></span>**7.5 Log and Trace Timestamp**

which is bus agnostic.

information).

The [Log and Trace](#page-7-2) information is transmitted by means of the [LT protocol](#page-7-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[5\]](#page-8-7) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-7-7) [Cluster](#page-7-7). The now() method is used by the [Adaptive Application](#page-7-3)s in order to

According to the requirement [TPS\_MANI\_03162], the reference time base is derived

<span id="page-26-1"></span>**[SWS\_LOG\_00082]** d[Log and Trace](#page-7-2) should have accesss to a synchronized time base. The attribute [timeBaseResource](#page-63-5) in [LogAndTraceInstantiation](#page-62-0) shall be

<span id="page-26-2"></span>**[SWS\_LOG\_00083]** dIn case there is no time base resource referenced by the [Log](#page-7-2) [and Trace](#page-7-2) module in the manifest configuration, no timestamp information shall be

<span id="page-26-3"></span>**[SWS\_LOG\_00091]**{DRAFT} dWhen the CreateLogger() function is called, [Log](#page-7-2) [and Trace](#page-7-2) shall send a message, "local time base used" in case the used time base is a local time base or "global time base used" in case the used time base is a globally

27 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

retrieve the current time from the TS (refer to [\[6\]](#page-8-8) for more information).

used to identify the time base.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00017\)](#page-12-7)*

from the machine manifest [timeBaseResource](#page-63-5).

transmitted.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00017\)](#page-12-7)*

synchronized time base.

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00017\)](#page-12-7)*

<span id="page-27-0"></span>**7.6 Log and Trace data loss prevention**

sion.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00030\)](#page-12-8)*

<span id="page-27-1"></span>**[SWS\_LOG\_00095]**{DRAFT} dWhen [Log and Trace](#page-7-2) receives simultaneously a high load of trace information generated by multiple [Adaptive Application](#page-7-3)s, it shall buffer this data internally to prevent the data loss during its continuous transmis-

28 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-28-0"></span>**8 API specification**

<span id="page-28-4"></span>**[SWS\_LOG\_00018]**{DRAFT} d

*Kind:* enumeration *Symbol:* LogLevel

*Underlying type:* uint8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h" *Description:* List of possible severity levels .

*Syntax:* enum class LogLevel : uint8\_t {...};

kOff= 0x00 No logging.

kFatal= 0x01 Fatal error, not recoverable.

kError= 0x02 Error with impact to correct functionality. kWarn= 0x03 Warning if correct behavior cannot be ensured. kInfo= 0x04 Informational, providing high level understanding.

kDebug= 0x05 Detailed information for programmers.

kVerbose= 0x06 Extra-verbose debug messages (highest grade of information)

<span id="page-28-2"></span>**8.1.1 LogLevel**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-28-3"></span>**8.1.2 LogMode**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-28-5"></span>**[SWS\_LOG\_00019]**{DRAFT} d

*Kind:* enumeration *Symbol:* LogMode

*Underlying type:* uint8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h"

*Syntax:* enum class LogMode : uint8\_t {...};

*Description:* Log mode. Flags, used to configure the sink for log messages.

kRemote= 0x01 Sent remotely. kFile= 0x02 Save to file.

kConsole= 0x04 Forward to console.

*Notes:* In order to combine flags, at least the OR and AND operators needs to be provided for this type.

29 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-28-1"></span>**8.1 API Common Data Types**

<span id="page-29-0"></span>**8.1.3 LogHex8**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-29-1"></span>**8.1.4 LogHex16**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-29-2"></span>**8.1.5 LogHex32**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-29-4"></span>**[SWS\_LOG\_00109]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-29-5"></span>**[SWS\_LOG\_00110]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogHex32 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 32 bit hexadecimal value data type .

30 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* struct *Symbol:* LogHex32

*Syntax:* struct LogHex16 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 16 bit hexadecimal value data type .

*Kind:* struct *Symbol:* LogHex16

<span id="page-29-3"></span>**[SWS\_LOG\_00108]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogHex8 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 8 bit hexadecimal value data type .

special format.

Helper struct that is utilized as custom type. Holds an integer value that will be logged with a

*Kind:* struct *Symbol:* LogHex8

<span id="page-30-0"></span>**8.1.6 LogHex64**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-30-1"></span>**8.1.7 LogBin8**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-30-2"></span>**8.1.8 LogBin16**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-30-3"></span>**8.1.9 LogBin32**

<span id="page-30-4"></span>**[SWS\_LOG\_00111]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-30-5"></span>**[SWS\_LOG\_00112]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-30-6"></span>**[SWS\_LOG\_00113]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-30-7"></span>**[SWS\_LOG\_00114]**{DRAFT} d

31 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* struct LogBin16 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 16 bit binary data type .

*Kind:* struct *Symbol:* LogBin16

*Syntax:* struct LogBin8 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 8 bit binary data type .

*Kind:* struct *Symbol:* LogBin8

*Syntax:* struct LogHex64 {...}; *Header file:* #include "ara/log/log\_stream.h"

*Description:* Represents a 64 bit hexadecimal value data type .

*Kind:* struct *Symbol:* LogHex64

*Kind:* struct *Symbol:* LogBin32

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-31-0"></span>**8.1.10 LogBin64**

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-31-1"></span>**8.1.11 ClientState**

<span id="page-31-2"></span>**[SWS\_LOG\_00098]**{DRAFT} d

*Kind:* enumeration *Symbol:* ClientState

*Underlying type:* int8\_t

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h"

*Syntax:* enum class ClientState : int8\_t {...};

kUnknown= -1 – kNotConnected –

kConnected –

32 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Description:* Client state representing the connection state of an external client. .

<span id="page-31-3"></span>**[SWS\_LOG\_00115]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* struct LogBin64 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 64 bit binary data type .

*Kind:* struct *Symbol:* LogBin64

*Scope:* namespace ara::log

*Syntax:* struct LogBin32 {...}; *Header file:* #include "ara/log/log\_stream.h" *Description:* Represents a 32 bit binary data type .

<span id="page-32-0"></span>**8.2 Function definitions**

<span id="page-32-3"></span>**[SWS\_LOG\_00021]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription, LogLevel ctxDef

*Syntax:* Logger& CreateLogger (ara::core::StringView ctxId, ara::core::String

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework.

*Syntax:* constexpr LogHex8 HexFormat (uint8\_t value) noexcept;

the overloaded parameter type length.

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

33 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

View ctxDescription, LogLevel ctxDefLogLevel=LogLevel::kWarn)

ctxDescription The description of the provided context ID.

ctxDefLogLevel The default log level, set to Warning severity if not

framework

number system.

Negatives are represented in 2's complement. The number of represented digits depends on

explicitly specified.

Logger object. Ownership stays within the Logging

LogLevel=LogLevel::kWarn)

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-32-2"></span>**8.2.2 HexFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-32-4"></span>**[SWS\_LOG\_00022]**{DRAFT} d

*Symbol:* HexFormat(uint8\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint8 into a hexadecimal value.

*Notes:* Logs decimal numbers in hexadecimal format.

*Header file:* #include "ara/log/logger.h"

<span id="page-32-1"></span>**8.2.1 CreateLogger**

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-33-0"></span>**8.2.3 HexFormat (int8)**

<span id="page-33-3"></span>**[SWS\_LOG\_00023]**{DRAFT} d

*Symbol:* HexFormat(int8\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int8 into a hexadecimal value.

*Syntax:* constexpr LogHex8 HexFormat (int8\_t value) noexcept;

*Syntax:* constexpr LogHex16 HexFormat (uint16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

34 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-33-1"></span>**8.2.4 HexFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-33-2"></span>**8.2.5 HexFormat (int16)**

<span id="page-33-5"></span>**[SWS\_LOG\_00025]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-33-4"></span>**[SWS\_LOG\_00024]**{DRAFT} d

*Symbol:* HexFormat(uint16\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint16 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-34-0"></span>**8.2.6 HexFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-34-1"></span>**8.2.7 HexFormat (int32)**

<span id="page-34-3"></span>**[SWS\_LOG\_00027]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-34-2"></span>**[SWS\_LOG\_00026]**{DRAFT} d

*Symbol:* HexFormat(uint32\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint32 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* HexFormat(int16\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int16 into a hexadecimal value.

*Syntax:* constexpr LogHex16 HexFormat (int16\_t value) noexcept;

*Syntax:* constexpr LogHex32 HexFormat (uint32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

35 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-0"></span>**8.2.8 HexFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-1"></span>**8.2.9 HexFormat (int64)**

<span id="page-35-3"></span>**[SWS\_LOG\_00029]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-35-2"></span>**[SWS\_LOG\_00028]**{DRAFT} d

*Symbol:* HexFormat(uint64\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint64 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* HexFormat(int32\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int32 into a hexadecimal value.

*Syntax:* constexpr LogHex32 HexFormat (int32\_t value) noexcept;

*Syntax:* constexpr LogHex64 HexFormat (uint64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

36 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

number system.

number system.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-36-0"></span>**8.2.10 BinFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-36-1"></span>**8.2.11 BinFormat (int8)**

*Kind:* function

<span id="page-36-3"></span>**[SWS\_LOG\_00031]**{DRAFT} d

*Symbol:* BinFormat(int8\_t value) *Scope:* namespace ara::log

<span id="page-36-2"></span>**[SWS\_LOG\_00030]**{DRAFT} d

*Symbol:* BinFormat(uint8\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint8 into a binary value. *Notes:* Logs decimal numbers in binary format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* HexFormat(int64\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int64 into a hexadecimal value.

*Syntax:* constexpr LogHex64 HexFormat (int64\_t value) noexcept;

*Syntax:* constexpr LogBin8 BinFormat (uint8\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

5

37 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

number system.

4

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin16 BinFormat (uint16\_t value) noexcept;

*Syntax:* constexpr LogBin16 BinFormat (int16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler. 5

38 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

*Syntax:* constexpr LogBin8 BinFormat (int8\_t value) noexcept;

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-37-0"></span>**8.2.12 BinFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-37-1"></span>**8.2.13 BinFormat (int16)**

*Kind:* function

<span id="page-37-3"></span>**[SWS\_LOG\_00033]**{DRAFT} d

*Symbol:* BinFormat(int16\_t value) *Scope:* namespace ara::log

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-37-2"></span>**[SWS\_LOG\_00032]**{DRAFT} d

*Symbol:* BinFormat(uint16\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint16 into a binary value. *Notes:* Logs decimal numbers in binary format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int8 into a binary value.

4

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin32 BinFormat (uint32\_t value) noexcept;

*Syntax:* constexpr LogBin32 BinFormat (int32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

5

39 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-38-0"></span>**8.2.14 BinFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-38-1"></span>**8.2.15 BinFormat (int32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-38-3"></span>**[SWS\_LOG\_00035]**{DRAFT} d

*Symbol:* BinFormat(int32\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-38-2"></span>**[SWS\_LOG\_00034]**{DRAFT} d

*Symbol:* BinFormat(uint32\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint32 into a binary value. *Notes:* Logs decimal numbers in binary format.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int16 into a binary value.

4

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

*Syntax:* constexpr LogBin64 BinFormat (uint64\_t value) noexcept;

*Syntax:* constexpr LogBin64 BinFormat (int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

40 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

*Description:* Conversion of a int32 into a binary value.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-0"></span>**8.2.16 BinFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-39-1"></span>**8.2.17 BinFormat (int64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-3"></span>**[SWS\_LOG\_00037]**{DRAFT} d

*Symbol:* BinFormat(int64\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a int64 into a binary value.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-39-2"></span>**[SWS\_LOG\_00036]**{DRAFT} d

*Symbol:* BinFormat(uint64\_t value) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Description:* Conversion of a uint64 into a binary value. *Notes:* Logs decimal numbers in binary format.

<span id="page-40-0"></span>**8.2.18 remoteClientState**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-40-3"></span>**[SWS\_LOG\_00101]**{DRAFT} d

*Symbol:* remoteClientState() *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-40-1"></span>**8.2.19 Wrapper object creator**

<span id="page-40-4"></span>**[SWS\_LOG\_00201]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Header file:* #include "ara/log/logger.h"

*Description:* Create a wrapper object for the given arguments.

<span id="page-40-2"></span>**8.2.20 Logger of an argument with attributes**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-40-5"></span>**[SWS\_LOG\_00203]**{DRAFT} d

*Syntax:* ClientState remoteClientState () noexcept;

*Return value:* ClientState The current client state.

*Symbol:* Arg(T &&arg, const char \*name=nullptr, const char \*unit=nullptr)

\*unit=nullptr) noexcept;

*Description:* Fetches the connection state from the DLT back-end of a possibly available remote client.

Argument<T> Arg (T &&arg, const char \*name=nullptr, const char

Calling this function shall be ill-formed if any of these conditions are met: T is not an arithmetic type and not "bool" and not convertible to "ara::core::StringView" and not convertible to "ara::core::Span<const ara::core::Byte>" T is convertible to "ara::core::StringView" or convertible to "ara::core::Span<const ara::core::Byte>" or "bool", and "unit" is not "nullptr"

arg an argument payload object name an optional "name" attribute for arg

*Return value:* Argument< T > a wrapper object holding the supplied arguments

41 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

unit an optional "unit" attribute for arg

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Header file:* #include "ara/log/log\_stream.h" *Description:* Log an argument with attributes.

<span id="page-41-0"></span>**8.2.21 Logger of modeled message**

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Log a modeled message.

<span id="page-41-1"></span>**[SWS\_LOG\_00204]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Symbol:* operator<<(const Argument< T > &arg)

*Return value:* LogStream & \*this

*Symbol:* Log(const MsgId &id, const Params &... args)

program is ill-formed.

*Syntax:* template <typename MsgId, typename... Params>

*Template param:* MsgId the type of the id parameter

*Template param:* T the argument payload type *Parameters (in):* arg the argument wrapper object

LogStream& operator<< (const Argument< T > &arg) noexcept;

When output to the console, the value and all its attributes shall be shown as a single argument.

void Log (const MsgId &id, const Params &... args) noexcept;

id an implementation-defined type identifying the

If this function is called with an argument list that does not match the modeled message, the

<span id="page-41-2"></span>message object

Args the types of the args parameters

42 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

args the arguments to add to the message

<span id="page-42-0"></span>**8.3 Class definitions**

erators to be used for appending data.

*Scope:* namespace ara::log

*Syntax:* class LogStream final {...}; *Header file:* #include "ara/log/log\_stream.h"

to be processed by the Logging framework.

that makes use of already supported types.

<sup>7</sup> return (out << value.foo << value.bar);

<sup>10</sup> // Producing the output "42 the answer is."

The class [ara::log::LogStream](#page-42-3) represents a [Log message](#page-7-13), allowing stream op-

Normally [Application process](#page-7-14)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-7-12) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a [ara::log:-](#page-42-3) [:LogStream](#page-42-3) object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the [ara::log::LogStream::Flush](#page-44-5) method for further information. Once this temporary object gets out of scope, its destructor takes care that the message buffer is ready

The [ara::log::LogStream](#page-42-3) class supports natively the formats stated in chapter [8.2,](#page-32-0) it can be easily extended for other derived types by providing a stream operator

<span id="page-42-2"></span>**8.3.1.1 Extending the Logging API to understand custom types**

<sup>6</sup> LogStream& operator<<(LogStream& out, const MyCustomType& value) {

<sup>11</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

43 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-42-1"></span>**8.3.1 Class LogStream**

**[ID\_NOT\_DEFINED]** d

*Description:* –

c*()*

**Note:**

Example:

<sup>4</sup> }; 5

<sup>8</sup> } 9

<sup>2</sup> int8\_t foo;

<sup>1</sup> struct MyCustomType {

<sup>3</sup> ara::core::String bar;

<span id="page-42-3"></span>*Kind:* class *Symbol:* LogStream

<sup>12</sup> ctx0.LogDebug () << MyCustomType{42, " the answer is."};

44 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-44-0"></span>**8.3.1.2 LogStream::Flush**

<span id="page-44-5"></span>*Kind:* function *Symbol:* Flush()

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

**Note:**

<span id="page-44-2"></span>**[SWS\_LOG\_00039]**{DRAFT} d

*Scope:* class ara::log::LogStream *Syntax:* void Flush () noexcept;

*Header file:* #include "ara/log/log\_stream.h"

current contents to the [Logging framework](#page-7-9).

<span id="page-44-3"></span>**[SWS\_LOG\_00040]**{DRAFT} d

*Symbol:* operator<<(bool value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-44-4"></span>**[SWS\_LOG\_00041]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-44-1"></span>**8.3.1.3 Built-in operators for natively supported types**

*Syntax:* LogStream& operator<< (bool value) noexcept;

*Return value:* LogStream & \*this

*Description:* Appends given value to the internal message buffer.

*Parameters (in):* value Value to be appended to the internal message

45 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

*Description:* Sends out the current log buffer and initiates a new message stream.

Calling [ara::log::LogStream::Flush](#page-44-5) is only necessary if the [ara::log::-](#page-42-3) [LogStream](#page-42-3) object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the [ara::log::-](#page-44-5) [LogStream::Flush](#page-44-5) command does not empty the buffer, but it forwards the buffer's

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-45-0"></span>**[SWS\_LOG\_00042]**{DRAFT} d

*Symbol:* operator<<(uint16\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-45-1"></span>**[SWS\_LOG\_00043]**{DRAFT} d

*Symbol:* operator<<(uint32\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-45-2"></span>**[SWS\_LOG\_00044]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(uint8\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* LogStream& operator<< (uint8\_t value) noexcept;

*Syntax:* LogStream& operator<< (uint16\_t value) noexcept;

*Syntax:* LogStream& operator<< (uint32\_t value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 32 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 8 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 16 bit parameter into message.

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

46 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-0"></span>**[SWS\_LOG\_00045]**{DRAFT} d

*Symbol:* operator<<(int8\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-1"></span>**[SWS\_LOG\_00046]**{DRAFT} d

*Symbol:* operator<<(int16\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-2"></span>**[SWS\_LOG\_00047]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(uint64\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* LogStream& operator<< (uint64\_t value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 64 bit parameter into message.

*Syntax:* LogStream& operator<< (int8\_t value) noexcept;

*Syntax:* LogStream& operator<< (int16\_t value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 8 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes signed int 16 bit parameter into message.

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

47 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-0"></span>**[SWS\_LOG\_00048]**{DRAFT} d

*Symbol:* operator<<(int64\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-1"></span>**[SWS\_LOG\_00049]**{DRAFT} d

*Symbol:* operator<<(float value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-47-2"></span>**[SWS\_LOG\_00050]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(int32\_t value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* LogStream& operator<< (int32\_t value) noexcept;

*Syntax:* LogStream& operator<< (int64\_t value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 32 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes signed int 64 bit parameter into message.

*Syntax:* LogStream& operator<< (float value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes float 32 bit parameter into message.

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

48 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-48-1"></span>**[SWS\_LOG\_00053]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-48-2"></span>**[SWS\_LOG\_00054]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(double value) *Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* LogStream& operator<< (double value) noexcept;

*Return value:* LogStream & \*this

*Description:* Writes float 64 bit parameter into message.

<span id="page-48-0"></span>**8.3.1.4 Built-in operators for conversion types**

*Return value:* LogStream & \*this

*Syntax:* LogStream& operator<< (const LogHex8 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 8 digits.

*Syntax:* LogStream& operator<< (const LogHex16 &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

49 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Symbol:* operator<<(const LogHex8 &value)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogHex16 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Scope:* class ara::log::LogStream

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

4

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 16 digits.

*Syntax:* LogStream& operator<< (const LogHex32 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 32 digits.

*Syntax:* LogStream& operator<< (const LogHex64 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as hexadecimal 64 digits.

*Syntax:* LogStream& operator<< (const LogBin8 &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

50 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogHex32 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogHex64 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin8 &value)

*Scope:* class ara::log::LogStream

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-49-0"></span>**[SWS\_LOG\_00055]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-49-1"></span>**[SWS\_LOG\_00056]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-49-2"></span>**[SWS\_LOG\_00057]**{DRAFT} d

*Kind:* function

4

*Description:* Writes unsigned int parameter into message, formatted as binary 8 digits.

*Syntax:* LogStream& operator<< (const LogBin16 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 16 digits.

*Syntax:* LogStream& operator<< (const LogBin32 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 32 digits.

*Parameters (in):* value Value to be appended to the internal message

51 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

*Return value:* LogStream & \*this

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin16 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const LogBin32 &value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-50-0"></span>**[SWS\_LOG\_00058]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-50-1"></span>**[SWS\_LOG\_00059]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-50-2"></span>**[SWS\_LOG\_00060]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Symbol:* operator<<(const LogBin64 &value)

*Return value:* LogStream & \*this

*Syntax:* LogStream& operator<< (const LogBin64 &value) noexcept;

*Description:* Writes unsigned int parameter into message, formatted as binary 64 digits.

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* LogStream& operator<< (const ara::core::StringView value) noexcept; *Parameters (in):* value Value to be appended to the internal message

*Syntax:* LogStream& operator<< (const char \*const value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

5

52 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

<span id="page-51-0"></span>**8.3.1.5 Built-in operators for extra types**

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const char \*const value)

*Return value:* LogStream & \*this

*Scope:* class ara::log::LogStream

*Symbol:* operator<<(const ara::core::StringView value)

*Return value:* LogStream & \*this

*Description:* Writes ara::core::StringView into message.

<span id="page-51-2"></span>**[SWS\_LOG\_00062]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-51-1"></span>**[SWS\_LOG\_00051]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

4

*Description:* Writes null terminated UTF8 string into message. (NOT sPECIFIED. WILL BE REMOVED IN

*Syntax:* LogStream& operator<< (LogStream &out, LogLevel value) noexcept;

*Syntax:* LogStream& operator<< (LogStream &out, const core::ErrorCode &ec)

Shortname), and the integral error code number.

*Parameters (in):* out the LogStream object into which to add the value

53 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

ec the ErrorCode instance to log

When output to the console, the ErrorCode shall be shown in an implementation-defined way as a String holding the result of ErrorCode:Domain().Name() (i.e. the ErrorDomain's

out LogStream Object which is used to append the

value LogLevel enum parameter as text to be appended to

logged LogLevel (value) to

the internal message buffer.

*Header file:* #include "ara/log/log\_stream.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-52-0"></span>**[SWS\_LOG\_00063]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-52-1"></span>**[SWS\_LOG\_00124]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-52-2"></span>**[SWS\_LOG\_00125]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

FUTURE!)

*Symbol:* operator<<(LogStream &out, LogLevel value)

*Return value:* LogStream & \*this

*Description:* Appends LogLevel enum parameter as text into message.

*Symbol:* operator<<(LogStream &out, const core::ErrorCode &ec)

noexcept;

*Return value:* LogStream & out

*Description:* Write a core::ErrorCode instance into the message.

*Header file:* #include "ara/log/log\_stream.h"

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-1"></span>**[SWS\_LOG\_00126]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-0"></span>**[SWS\_LOG\_00128]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Kind:* function

c*[\(RS\\_LT\\_00049\)](#page-12-5)*

*Template param:*

c*[\(RS\\_LT\\_00049\)](#page-12-5)*

*Scope:* namespace ara::log

*Symbol:* operator<<(LogStream &out, const std::chrono::duration< Rep, Period > &value)

*Parameters (in):* out the LogStream object into which to add the value

value the duration instance to log

Rep, Period > &value) noexcept;

LogStream& operator<< (LogStream &out, const std::chrono::duration<

Rep arithmetic type representing the number of ticks in this duration

Period a std::ratio type representing the tick period of the

When output to the console, the duration shall be shown as a decimal integer value, together with the duration's unit in SI notation, for at least all units in [std::nano, std::micro, std::milli,

clock, in seconds

*Syntax:* template <typename Rep, typename Period>

*Return value:* LogStream & out

*Description:* Write a std::chrono::duration instance into the message.

std::centi, std::deci, std::ratio<1>].

*Symbol:* operator<<(LogStream &out, const ara::core::InstanceSpecifier &value)

Specifier &value) noexcept;

*Return value:* LogStream & out

*Description:* Write a core::InstanceSpecifier into the message.

*Symbol:* operator<<(core::Span< const core::Byte > data)

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* LogStream& operator<< (LogStream &out, const ara::core::Instance

*Parameters (in):* out the LogStream object into which to add the value

*Syntax:* LogStream& operator<< (core::Span< const core::Byte > data) noexcept; *Parameters (in):* data a Span<const Byte> covering the range to be logged 5

54 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

value the InstanceSpecifier to log

The InstanceSpecifier shall be shown as the result of calling InstanceSpecifier::ToString.

*Header file:* #include "ara/log/log\_stream.h"

4

*Syntax:* LogStream& WithLocation (core::StringView file, int line) noexcept;

<span id="page-54-1"></span>line the source file line number

55 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

This function has no effect if another member function that adds content to the current

*Parameters (in):* file the source file identifier

message has already been called.

This call shall copy the sequence of core::Byte objects as-is into the message. When output to the console, this byte sequence shall be shown as a sequence of apostrophe-separated list of hexadecimal octet-pairs, for instance: "48'65'6c'6c'6f"

*Return value:* LogStream & \*this

*Symbol:* WithLocation(core::StringView file, int line)

*Return value:* LogStream & \*this

*Description:* Add source file location into the message.

*Header file:* #include "ara/log/log\_stream.h" *Description:* Write a byte sequence into message.

*Exception Safety:* noexcept

<span id="page-54-0"></span>**[SWS\_LOG\_00129]**{DRAFT} d

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

The class Logger represents a logger context. The [Logging framework](#page-7-9) defines contexts which can be seen as logger instances within one [Application process](#page-7-14)

A context will be automatically registered against the [Logging back-end](#page-7-11) during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-7-9). This means that the [Application process](#page-7-14) are not

The user is not allowed to create a Logger object by himself. Logger context needs to

<span id="page-55-0"></span>**8.3.2 Class Logger**

or process scope.

1) Context ID

3) Default log level

<span id="page-55-1"></span>**8.3.2.1 Logger::LogFatal**

*Kind:* function *Symbol:* LogFatal()

*Exception Safety:* noexcept

<span id="page-55-2"></span>**8.3.2.2 Logger::LogError**

<span id="page-55-4"></span>**[SWS\_LOG\_00065]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-55-3"></span>**[SWS\_LOG\_00064]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Creates a LogStream object.

The contexts have the following properties:

supposed to call the Logger constructor themselves.

be created by the provided API call CreateLogger().

*Syntax:* LogStream LogFatal () const noexcept;

*Return value:* LogStream LogStream object of Fatal severity.

<span id="page-55-5"></span>Returned object will accept arguments via the insert stream operator "@c <<".

one statement (ends with ; after last passed argument). If one wants to extend the LogStream

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

object's life time, the object might be assigned to a named variable.

56 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

2) Description of the Context ID

<span id="page-56-4"></span>*Kind:* function *Symbol:* LogError()

*Exception Safety:* noexcept

<span id="page-56-0"></span>**8.3.2.3 Logger::LogWarn**

<span id="page-56-5"></span>*Kind:* function *Symbol:* LogWarn()

*Exception Safety:* noexcept

<span id="page-56-1"></span>**8.3.2.4 Logger::LogInfo**

<span id="page-56-6"></span>*Kind:* function *Symbol:* LogInfo()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-56-3"></span>**[SWS\_LOG\_00067]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-56-2"></span>**[SWS\_LOG\_00066]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* LogStream LogError () const noexcept;

*Syntax:* LogStream LogWarn () const noexcept;

*Syntax:* LogStream LogInfo () const noexcept;

*Return value:* LogStream LogStream object of Error severity.

*Return value:* LogStream LogStream object of Warn severity.

*Return value:* LogStream LogStream object of Info severity.

57 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-57-0"></span>**8.3.2.5 Logger::LogDebug**

<span id="page-57-6"></span>*Kind:* function *Symbol:* LogDebug()

*Exception Safety:* noexcept

<span id="page-57-1"></span>**8.3.2.6 Logger::LogVerbose**

<span id="page-57-4"></span>**[SWS\_LOG\_00069]**{DRAFT} d

<span id="page-57-7"></span>*Kind:* function *Symbol:* LogVerbose() *Scope:* class ara::log::Logger

*Exception Safety:* noexcept

<span id="page-57-2"></span>**8.3.2.7 Logger::IsEnabled**

*Kind:* function

<span id="page-57-5"></span>**[SWS\_LOG\_00070]**{DRAFT} d

*Symbol:* IsEnabled(LogLevel logLevel) *Scope:* class ara::log::Logger

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-57-3"></span>**[SWS\_LOG\_00068]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* LogStream LogDebug () const noexcept;

*Syntax:* LogStream LogVerbose () const noexcept;

*Return value:* LogStream LogStream object of Debug severity.

*Return value:* LogStream LogStream object of Verbose severity.

*Syntax:* bool IsEnabled (LogLevel logLevel) const noexcept; *Parameters (in):* logLevel The to be checked log level.

*Return value:* bool True if desired log level satisfies the configured

5

58 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

reporting level.

4

<span id="page-58-2"></span>before doing log data preparation that is runtime intensive.

*Syntax:* LogStream WithLevel (LogLevel logLevel) const noexcept;

*Description:* Log message with a programmatically determined log level can be written.

*Parameters (in):* logLevel the log level to use for this LogStream instance *Return value:* LogStream a new LogStream instance with the given log level

59 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Applications may want to check the actual configured reporting log level of certain loggers

*Exception Safety:* noexcept

<span id="page-58-0"></span>**8.3.2.8 Logger::WithLevel**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-58-1"></span>**[SWS\_LOG\_00131]**{DRAFT} d

*Symbol:* WithLevel(LogLevel logLevel) *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Description:* Check current configured log reporting level.

<span id="page-59-0"></span>**A Mentioned Manifest Elements**

*Package* M2::AUTOSARTemplates::SystemTemplate::Dlt *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-3) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Dlt

<span id="page-59-6"></span>[PlatformModule](#page-64-0) [EthernetEndpoint](#page-64-0) [Configuration](#page-64-0)

LogTraceDefaultLog LevelEnum

[LogTraceLogMode](#page-63-6)

[Enum](#page-63-6)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-3) Attribute Type Mult. Kind Note*

*Class* **DltArgument**

*Class* **DltLogChannel**

network Representation

application Description

context Description

dltLogChannel Design

endpoint Configuration

<span id="page-59-4"></span>logTraceDefault LogLevel

<span id="page-59-7"></span>logTraceFile Path

<span id="page-59-5"></span>logTraceLog Mode

meta-classes mentioned in the context of this document.

For the sake of completeness, this chapter contains a set of class tables representing

<span id="page-59-9"></span><span id="page-59-8"></span>[SwDataDefProps](#page-67-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

<span id="page-59-3"></span><span id="page-59-1"></span>String 0..1 attr This attribute can be used to describe the applicationId

<span id="page-59-11"></span>String 0..1 attr This attribute can be used to describe the contextId that is

[DltLogChannelDesign](#page-60-0) 0..1 ref This reference represents the identification of the

and trace message.

owns the reference. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

provided by the process. **Tags:**atp.Status=draft

logging information is passed.

\* attr This attribute defines the destination of log messages

UriString 0..1 attr This attribute defines the destination file to which the

that is used in the log and trace message in more detail.

used in the log and trace message in more detail.

produced by a SW-C/BSW modules to distinguish functionality (representing e.g. a library of the adaptive

design-time representation for the DltLogChannel that

transmission of dlt messages on a specific VLAN.

foundation linked into the application).

the DltLogChannel in the DltPdu.

0..1 ref Network configuration (Protocol, Port, IP Address) for

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

<span id="page-59-2"></span>**Table A.1: DltArgument**

*Note* This element contains the settings for the log/trace message output for a tuple of ApplicationId and

applicationId String 1 attr This attribute identifies the SW-C/BSW module in the log

<span id="page-59-10"></span>contextId String 1 attr This attribute is used to group log and trace messages

dltMessage [DltMessage](#page-61-0) \* ref Reference to DltMessages that can be transported over

5

60 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

ContextId (verbose mode) or a SessionId (non-verbose mode).

non-Verbose Dlt messages. If disabled only verbose

Application in case that the communication over this port

from different instances of the same SW-C. It is required if sessionIdSupport of the aggregating DltConfig is True.

mode messages shall be used.

0..1 ref Optional reference to a PortPrototype of the monitored

is monitored and defines the ContextId.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

4

<span id="page-60-2"></span>sessionId PositiveInteger 0..1 attr This attribute allows distinguishing log/trace messages

<span id="page-60-0"></span>**Table A.2: DltLogChannel**

*Note* This meta-class has the ability to stand in for a DltLogChannel at the time when the DltLogChannel does

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dltMessage [DltMessage](#page-61-0) \* ref Reference to DltMessages that can be transported over

**Table A.3: DltLogChannelDesign**

*Note* This meta-class represents the ability to assign a Log&Trace Channel in the Design to a ProcessDesign.

5

61 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[DltLogChannelDesign](#page-60-0) 1 ref Reference to the Log&Trace channel that contains the

log/trace message output. **Tags:**atp.Status=draft

atp.recommendedPackage=DltLogChannelDesignToProcessDesignMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

not yet exist. But its future existence already needs to be considered during design phase and for that a

the DltLogChannel. **Tags:**atp.Status=draft

<span id="page-60-1"></span>**Tags:**atp.Status=draft

0..1 ref Network configuration (Protocol, Port, IP Address) for

transmission of dlt messages on a specific VLAN.

Boolean 0..1 attr This attribute defines whether this channel supports

*Class* **DltLogChannel**

*Class* **DltLogChannelDesign**

**Tags:**

atp.Status=draft

[PlatformModule](#page-64-0) [EthernetEndpoint](#page-64-0) [Configuration](#page-64-0)

**Tags:**

atp.Status=draft

*Element*, *[Referrable](#page-66-3)*

*Element*, *[Referrable](#page-66-3)*

[ServiceInstanceToPort](#page-66-2) [PrototypeMapping](#page-66-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

dedicated model element is required.

*Attribute Type Mult. Kind Note*

*Class* **DltLogChannelDesignToProcessDesignMapping** *Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=DltLogChannelDesigns

<span id="page-60-3"></span>nonVerbose Mode

serviceInstance ToPortPrototype Mapping

endpoint Configuration

dltLogChannel Design

settings for the log/trace message output for a tuple of ApplicationId and ContextId (verbose mode) or a Session

4

processDesign [ProcessDesign](#page-66-1) 0..1 ref Reference to the ProcessDesign that is monitored by the

**Table A.4: DltLogChannelDesignToProcessDesignMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class represents the ability to assign a Log&Trace Channel to a Process.

atp.recommendedPackage=DltLogChannelToProcessMappings

*Element*, *[Referrable](#page-66-3)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Dlt

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-3) Attribute Type Mult. Kind Note*

*Note* This element defines a DltMessage.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dltLogChannel [DltLogChannel](#page-59-2) 0..1 ref Reference to the Log&Trace channel that contains the

process [Process](#page-65-0) 0..1 ref Reference to the Process that is monitored by the DltLog

<span id="page-61-0"></span>**Table A.5: DltLogChannelToProcessMapping**

messageId PositiveInteger 1 attr This attribute defines the unique Id for the DltMessage.

String 1 attr This attribute describes the message Type

**Table A.6: DltMessage**

62 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-61-5"></span>DltLogChannel. **Tags:**atp.Status=draft

Id (non-verbose mode). **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Channel.

<span id="page-61-1"></span>[DltArgument](#page-59-8) \* aggr Ordered collection of DltArguments in the DltMessage.

PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

which this log message was called.

*Class* **DltLogChannelDesignToProcessDesignMapping**

*Class* **DltLogChannelToProcessMapping**

atp.Status=draft

**Tags:**

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-61-4"></span>messageLine Number

<span id="page-61-3"></span>File

<span id="page-61-2"></span>Info

messageSource

messageType

*Class* **DltMessageCollectionSet**

*Note* Collection of DltMessages

*Class* **Executable**

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

**Tags:**

atp.Status=draft

ExecutionState ReportingBehavior

RootSwComponent Prototype

Enum

version StrongRevisionLabel String

*Class* **LogAndTraceInstantiation**

**Tags:**atp.Status=draft

*Instantiation*, *[Referrable](#page-66-3) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Dlt

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-66-3) Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Element*, *[Referrable](#page-66-3)*

<span id="page-62-1"></span>**Tags:**atp.recommendedPackage=DltMessageCollectionSets

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

<span id="page-62-0"></span>**Table A.8: Executable**

5

63 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class defines the attributes for the Log&Trace configuration on a specific machine.

*Base ARObject*, *AdaptiveModuleInstantiation*, *Identifiable*, *MultilanguageReferrable*, *NonOsModule*

platform implementation.

the enclosing Executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

dltMessage [DltMessage](#page-61-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-62-2"></span>**Table A.7: DltMessageCollectionSet**

Set.

4

<span id="page-63-1"></span>dltEcuId String 0..1 attr This attribute defines the name of the ECU for use within

dltLogChannel [DltLogChannel](#page-59-2) \* aggr DltLogChannels that are configured for the log/trace

<span id="page-63-2"></span>queueSize PositiveInteger 0..1 attr Length of the queue (in which messages can be stored

<span id="page-63-6"></span>**Table A.9: LogAndTraceInstantiation**

<span id="page-63-0"></span>**Table A.10: LogTraceLogModeEnum**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-3)*

5

64 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

termination of applications. **Tags:**atp.Status=draft

given Machine with respect to the launching and

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace

*Note* This enum defines the possible destinations of a log&trace message.

the Dlt protocol.

message output **Tags:**atp.Status=draft

Boolean 0..1 attr This attribute defines whether the sessionId is used or not.

TimeBaseResource 0..1 ref This reference is used to describe to which time base the

**Tags:**atp.Status=draft

before processing) in the unit "Log message".

information to generate the time stamp.

Log and Trace module has access. From the Time Base Resource the Log and Trace module gets the needed

*Class* **LogAndTraceInstantiation**

*Enumeration* **LogTraceLogModeEnum**

*Literal Description*

*Class* **Machine**

default Application Timeout

**Tags:**

atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-63-4"></span>console Destination of log message will be the console output. **Tags:**atp.EnumerationLiteralIndex=0 file Destination of log message will be a file on the file system. **Tags:**atp.EnumerationLiteralIndex=1 network Log message will be transmitted over the communication bus. **Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

*Attribute Type Mult. Kind Note*

<span id="page-63-3"></span>sessionId Support

<span id="page-63-5"></span>timeBase Resource

variables that shall be added to the environment defined

on the level of the enclosing Machine.

Variable.variationPoint.shortLabel

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

**Tags:**atp.Status=draft

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

5

65 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

atp.Splitkey=secureCommunicationDeployment.short

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

atp.Splitkey=environmentVariable, environment

**Stereotypes:** atpSplitable

4

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

**Tags:**

Name atp.Status=draft

processor Processor 1..\* aggr This represents the collection of processors owned by the

<span id="page-64-0"></span>**Table A.11: Machine**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

atp.recommendedPackage=PlatformModuleEndpointConfigurations

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-66-3)*

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

atp.Status=draft

implementing. **Tags:**atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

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

environment Variable

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

4

tcpPort PositiveInteger 0..1 attr This attribute allows to configure a tcp port number. udpPort PositiveInteger 0..1 attr This attribute allows to configure a udp port number. **Table A.12: PlatformModuleEthernetEndpointConfiguration**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design [ProcessDesign](#page-66-1) 0..1 ref This reference represents the identification of the

executable [Executable](#page-62-2) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.13: Process**

66 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-3)*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

*Class* **PlatformModuleEthernetEndpointConfiguration**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

*Class* **Process**

deterministic Client

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

<span id="page-65-0"></span>**Tags:**

atp.Status=draft

*Class* **ProcessDesign**

deterministic ClientResource Needs

shortName Fragment

**Tags:**

*Class Referrable* (abstract)

*Base ARObject*

atp.Status=draft

*Element*, *[Referrable](#page-66-3)*

DeterministicClient ResourceNeeds

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

model element is required..

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **ServiceInstanceToPortPrototypeMapping**

atp.recommendedPackage=ProcessDesigns

*Note* This meta-class has the ability to stand in for a Process at the time when the Process does not yet exist.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executable [Executable](#page-62-2) 0..1 ref Reference to executable that is executed in the process.

<span id="page-66-3"></span>**Table A.14: ProcessDesign**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-66-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, PduActivationRoutingGroup, PncMapping Ident, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, SomeipRequired

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.15: Referrable**

<span id="page-66-2"></span>5

67 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

EventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-66-1"></span>But its future existence already needs to be considered during design phase and for that a dedicated

\* aggr This aggregation represents the collection of applicable

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

resource needs for the design of deterministic clients.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

communication on the referenced Port of the referenced process. True: Log&Trace is enabled. False: Log&Trace

**InstanceRef implemented by:**PortPrototypeIn

InstanceToPortPrototypeMapping is executed.

that contains the SoftwareComponent and the referenced

4

With this mapping it is possible to define how specific PortPrototypes are represented in the middleware

Boolean 0..1 attr This attribute enables/disables Log&Trace for the

portPrototype PortPrototype 0..1 iref Reference to a specific PortPrototype that represents the

process [Process](#page-65-0) 0..1 ref Reference to the Process in which the enclosing Service

processDesign [ProcessDesign](#page-66-1) 0..1 ref Reference to the ProcessDesign in which the Executable

**Table A.16: ServiceInstanceToPortPrototypeMapping**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

is disabled.

**Tags:**

Prototypes.

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

5

5

68 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-67-0"></span>**Tags:**atp.Status=draft

ServiceInstance. **Tags:**atp.Status=draft

ExecutableInstanceRef

**Stereotypes:** atpSplitable

PortPrototype is executed. **Stereotypes:** atpUriDef **Tags:**atp.Status=draft

0..1 ref Reference to a ServiceInstance that is represented in the

Software Component by the mapped group of Port

atp.Splitkey=process atp.Status=draft

*Note* This meta-class represents the ability to assign a transport layer dependent ServiceInstance to a Port

atp.recommendedPackage=ServiceInstanceToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Element*, *[Referrable](#page-66-3)*, *UploadablePackageElement*

*Class* **ServiceInstanceToPortPrototypeMapping**

in terms of service configuration.

*Attribute Type Mult. Kind Note*

Prototype.

atp.Status=draft

**Tags:**

serviceInstance AdaptivePlatform

ServiceInstance

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

SwDataDefProps covers various aspects:

enablesLog Trace

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

4 • Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

69 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly 5

...) related to the current data object.

*Class* <<atpVariation>> **SwDataDefProps**

*Base ARObject*

additionalNative TypeQualifier

display Presentation

implementation DataType

TypeQualifier

invalidValue

*Attribute Type Mult. Kind Note*

DisplayPresentation

AbstractImplementation

Enum

DataType

4 • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

a base type directly

**Tags:**xml.sequenceOffset=215

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

4

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

element.

section itself.

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

5

70 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the 5

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

another data object.

swIntendedResolution.

4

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

71 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Tags:**

Numerical \* attr This attribute is used to specify the dimensions of a value

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

4 second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.17: SwDataDefProps**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-3)*

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

72 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

on.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

System.

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

System Description.

Point.shortLabel

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

\* ref This reference identifies the InterpolationRoutineMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=mapping.shortName, mapping.variation

partial networking request release information vector that

is defined in bytes as an index starting with 0.

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

> InterpolationRoutine MappingSet

<span id="page-71-0"></span>**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

DataType

valueAxisData Type

interpolation Routine MappingSet

pncVector Length

*Class* **System**

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

4

systemVersion RevisionLabelString 1 attr Version number of the System Description.

**Table A.18: System**

73 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Tags:**

*Class* **System**

RootSwComposition

Prototype

rootSoftware Composition

<span id="page-73-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release yy-mm**

...

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-73-1"></span>**B.1 Constraint and Specification Item History of this document**

74 of 74 Document ID 853: AUTOSAR\_SWS\_LogAndTrace