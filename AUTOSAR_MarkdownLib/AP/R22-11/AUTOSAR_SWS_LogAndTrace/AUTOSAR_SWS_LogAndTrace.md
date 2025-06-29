• Specification of modeled messages

• InstanceSpecifier introduced • Introduced optional fragmentation

• Privacy flags and message tags

• Removed useless exceptionalsafety

• Provided a logmode to logchannel mapping configuration possibility • Header files, c++ syntax errors

• Introduced Logger::WithLevel() API, to log messages and pass the LogLevel as an API parameter • Refactoring and editorial changes

(segmentation) header

• Introduced Non-modeled messages and Modeled messages to Chapter 7.3 Log

**Document Title** Specification of Log and Trace

**Document Change History**

finished

added

elements

clean-up

Messages

1 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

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

2 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

3 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Input documents & related standards and norms](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other Functional Clusters](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-14-0) 15

[7.1 Functional Cluster Lifecyle](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Startup](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Shutdown](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Necessary Parameters and Initialization](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.2.1 Application ID](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1.1 Application Description](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.2.2 Default Log Level](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.3 Log Mode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3.1 Log File Path](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Context ID](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5 Context Description](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.6 Initialization of the Logging framework](#page-18-3) . . . . . . . . . . . . . 19 [7.3 Log Messages](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Non-modeled messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.3.1.1 Message Tags](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1.2 Conversion Functions](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.3.2 Modelled messages](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2.1 Log message model](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [7.3.2.2 ara::log Modeled Message Generation Principle](#page-26-0) . . . 27

> [7.3.2.2.1 Header file directory structure](#page-27-0) . . . . . . . . . 28 [7.3.2.2.2 Modeled message header file](#page-28-0) . . . . . . . . . 29 [7.3.2.2.3 Contents in the modeled message header file](#page-28-1) 29

[7.3.2.3 Usage](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.2.4 Customizing message properties](#page-31-0) . . . . . . . . . . . 32

[7.4 Segmentation](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5 Log and Trace Timestamp](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6 Log and Trace data loss prevention](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35

4 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Further applicable specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.7 Output Bindings](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.1 Overview](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.2 Console binding](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.2.1 General](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.2.2 Message arguments](#page-34-5) . . . . . . . . . . . . . . . . . . 35

[7.7.3 File binding](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4 DLT binding](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4.1 General](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4.2 Log level](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4.3 Message arguments](#page-36-4) . . . . . . . . . . . . . . . . . . 37

[8 API specification](#page-38-0) 39

5 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.1 API Common Data Types](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.1 LogLevel](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.2 Format specifier](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.3 ClientState](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2 Function definitions](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.1 CreateLogger](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.2 RegisterConnectionStateHandler](#page-47-0) . . . . . . . . . . . . . . . . 48 [8.2.3 Wrapper object creator](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 [8.3 Class definitions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1 Class LogStream](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1.1 Extending the Logging API to understand custom types](#page-49-2) 50 [8.3.1.2 LogStream::Flush](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51 [8.3.1.3 Built-in operators for natively supported types](#page-50-1) . . . . 51 [8.3.1.4 Built-in operators for extra types](#page-54-0) . . . . . . . . . . . . 55 [8.3.1.5 Attribute handling](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [8.3.1.6 Modifiers](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.2 Class Logger](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.2.1 Logger::LogFatal](#page-59-1) . . . . . . . . . . . . . . . . . . . . 60 [8.3.2.2 Logger::LogError](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.3.2.3 Logger::LogWarn](#page-60-1) . . . . . . . . . . . . . . . . . . . . 61 [8.3.2.4 Logger::LogInfo](#page-60-2) . . . . . . . . . . . . . . . . . . . . . 61 [8.3.2.5 Logger::LogDebug](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [8.3.2.6 Logger::LogVerbose](#page-61-1) . . . . . . . . . . . . . . . . . . 62 [8.3.2.7 Logger::IsEnabled](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [8.3.2.8 Logger::WithLevel](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.3.2.9 Logger::Log](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63

[7.7.2.2.1 bool](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7.2.2.2 ara::core::Span<const ara::core::Byte>](#page-35-1) . . . . 36 [7.7.2.2.3 InstanceSpecifier](#page-35-2) . . . . . . . . . . . . . . . . 36 [7.7.2.2.4 std::chrono::duration](#page-35-3) . . . . . . . . . . . . . . . 36

[7.7.4.3.1 bool](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4.3.2 string types](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.7.4.3.3 ara::core::Span<const ara::core::Byte>](#page-37-1) . . . . 38 [7.7.4.3.4 InstanceSpecifier](#page-37-2) . . . . . . . . . . . . . . . . 38

[8.3.2.10 Logger::LogWith](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [8.3.2.11 Logger::SetThreshold](#page-63-1) . . . . . . . . . . . . . . . . . 64 [8.3.2.12 Wrapper type](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65

[A Mentioned Manifest Elements](#page-65-0) 66

6 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

7 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[AUTOSAR Adaptive Platform](#page-7-1) [Log and Trace](#page-7-2).

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

spelled-out meaning of each of the abbreviations.

**Description:**

PRS document [\[1\]](#page-8-3)

<span id="page-7-13"></span>logging context Log message Log message, including message header(s)

<span id="page-7-11"></span>Logging back-end Implementation of the [LT protocol](#page-7-5), e.g. [DLT](#page-7-8)

L&T Acronym for [Log and Trace](#page-7-2)

[work](#page-7-9)

**Term Description**

<span id="page-7-17"></span><span id="page-7-10"></span><span id="page-7-7"></span><span id="page-7-4"></span><span id="page-7-3"></span><span id="page-7-1"></span>Adaptive Application see [\[2\]](#page-8-4) AUTOSAR Glossary Application see [\[2\]](#page-8-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-8-4) AUTOSAR Glossary Manifest see [\[2\]](#page-8-4) AUTOSAR Glossary Executable see [\[2\]](#page-8-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-8-4) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-8-4) AUTOSAR Glossary Machine see [\[2\]](#page-8-4) AUTOSAR Glossary Service see [\[2\]](#page-8-4) AUTOSAR Glossary Service Interface see [\[2\]](#page-8-4) AUTOSAR Glossary Service Discovery see [\[2\]](#page-8-4) AUTOSAR Glossary

**Abbreviation /**

ara::log Modeled Message Generator

tracing purposes.

**Acronym:**

The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[2,](#page-8-4) AUTOSAR glossary]. along with the

<span id="page-7-2"></span>Log and Trace The official [Functional Cluster](#page-7-7) name that manages the logging

<span id="page-7-12"></span>Logging API The main logging interface towards user applications as a library

<span id="page-7-15"></span><span id="page-7-9"></span>Logging framework Implementation of the software solution used for logging purposes Logging instance The class that enables the logging functionality and handles a single

<span id="page-7-16"></span><span id="page-7-8"></span>Log severity level Meta information about the severity of a passed logging information DLT Diagnostics Log and Trace - a GENIVI Log and Trace daemon imple-

The following technical terms used throughout this document are defined in the official [\[2\]](#page-8-4) AUTOSAR Glossary or [\[3\]](#page-8-5) TPS Manifest Specification – they are repeated here for

**Table 2.1: Glossary-defined Technical Terms**

8 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

A workflow tool (e.g. a script) with the purpose to read-parse an ARXML model of data types in an Adaptive Platform Interface and generate a corresponding modeled message specific representation thereof.

<span id="page-7-14"></span>Application process An executable instance (process) that is running on a [Machine](#page-7-10)

mentation of the [LT protocol](#page-7-5)

<span id="page-7-5"></span>LT protocol Original name of the protocol itself (Log and Trace), specified in the

<span id="page-7-6"></span>Logging Client An external tool which can remotely interact with the [Logging frame-](#page-7-9)

<span id="page-8-0"></span>**3 Input documents & related standards and norms**

NOTE: [\[4,](#page-8-6) RS-RSGeneral] is listed here as an input document because it applies to SWS LogAndTrace as well as to all SWS documents of the Adaptive Platform. Since it

AUTOSAR provides a core specification [\[5,](#page-8-7) SWS AdaptivePlatformCore] which is also applicable for [Log and Trace](#page-7-2). The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required speci-

AUTOSAR provides a core specification [\[5\]](#page-8-7) which is also applicable for [Log and](#page-7-2) [Trace](#page-7-2). The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required specification for implemen-

9 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

includes only non-functional requirements the tracing is not necessary.

<span id="page-8-1"></span>**3.1 Input documents**

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-8-8"></span>[6] Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

<span id="page-8-5"></span>[3] Specification of Manifest

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-7"></span>[5] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-8-9"></span>[7] Specification of Time Synchronization

AUTOSAR\_SWS\_TimeSynchronization

<span id="page-8-2"></span>**3.2 Further applicable specification**

fication for implementation of [Log and Trace](#page-7-2).

tation of [Log and Trace](#page-7-2).

<span id="page-8-6"></span>[4] General Requirements specific to Adaptive Platform

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The provided [Logging framework](#page-7-9) API is designed to be independent from the underlying [Logging back-end](#page-7-11) implementation and as such doesn't impose limitations.

10 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-9-1"></span>**4.1 Known limitations**

No restrictions to applicability.

<span id="page-10-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR [AUTOSAR Adaptive Platform](#page-7-1) and

11 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

There are no dependencies to other [Functional Cluster](#page-7-7)s.

<span id="page-10-1"></span>**5.1 Platform dependencies**

therefore depends on it.

[\[SWS\\_LOG\\_00227\]](#page-34-6) [\[SWS\\_LOG\\_00228\]](#page-34-7) [\[SWS\\_LOG\\_00229\]](#page-35-4) [\[SWS\\_LOG\\_00230\]](#page-35-5) [\[SWS\\_LOG\\_00231\]](#page-35-6) [\[SWS\\_LOG\\_00232\]](#page-35-7) [\[SWS\\_LOG\\_00233\]](#page-35-8) [\[SWS\\_LOG\\_00234\]](#page-36-6) [\[SWS\\_LOG\\_00235\]](#page-36-7) [\[SWS\\_LOG\\_00236\]](#page-37-3) [\[SWS\\_LOG\\_00237\]](#page-37-4) [\[SWS\\_LOG\\_00238\]](#page-37-5)

[\[SWS\\_LOG\\_00001\]](#page-14-4) [\[SWS\\_LOG\\_00002\]](#page-19-0) [\[SWS\\_LOG\\_00004\]](#page-19-1) [\[SWS\\_LOG\\_00005\]](#page-19-2) [\[SWS\\_LOG\\_00006\]](#page-19-3) [\[SWS\\_LOG\\_00007\]](#page-19-4) [\[SWS\\_LOG\\_00008\]](#page-22-0) [\[SWS\\_LOG\\_00009\]](#page-22-1) [\[SWS\\_LOG\\_00010\]](#page-22-2) [\[SWS\\_LOG\\_00011\]](#page-22-3) [\[SWS\\_LOG\\_00012\]](#page-22-4) [\[SWS\\_LOG\\_00013\]](#page-22-5) [\[SWS\\_LOG\\_00018\]](#page-38-4) [\[SWS\\_LOG\\_00021\]](#page-46-2) [\[SWS\\_LOG\\_00039\]](#page-50-2) [\[SWS\\_LOG\\_00040\]](#page-50-3) [\[SWS\\_LOG\\_00041\]](#page-51-0) [\[SWS\\_LOG\\_00042\]](#page-51-1) [\[SWS\\_LOG\\_00043\]](#page-51-2) [\[SWS\\_LOG\\_00044\]](#page-52-0) [\[SWS\\_LOG\\_00045\]](#page-52-1) [\[SWS\\_LOG\\_00046\]](#page-52-2) [\[SWS\\_LOG\\_00047\]](#page-53-0) [\[SWS\\_LOG\\_00048\]](#page-53-1) [\[SWS\\_LOG\\_00049\]](#page-53-2) [\[SWS\\_LOG\\_00050\]](#page-54-1) [\[SWS\\_LOG\\_00051\]](#page-54-2) [\[SWS\\_LOG\\_00062\]](#page-54-3) [\[SWS\\_LOG\\_00063\]](#page-55-0) [\[SWS\\_LOG\\_00064\]](#page-59-2) [\[SWS\\_LOG\\_00065\]](#page-60-3) [\[SWS\\_LOG\\_00066\]](#page-60-4) [\[SWS\\_LOG\\_00067\]](#page-60-5) [\[SWS\\_LOG\\_00068\]](#page-61-3) [\[SWS\\_LOG\\_00069\]](#page-61-4) [\[SWS\\_LOG\\_00070\]](#page-61-5) [\[SWS\\_LOG\\_00082\]](#page-33-1) [\[SWS\\_LOG\\_00083\]](#page-33-2) [\[SWS\\_LOG\\_00091\]](#page-33-3) [\[SWS\\_LOG\\_00095\]](#page-34-8) [\[SWS\\_LOG\\_00098\]](#page-44-1) [\[SWS\\_LOG\\_00123\]](#page-15-2) [\[SWS\\_LOG\\_00124\]](#page-55-1) [\[SWS\\_LOG\\_00128\]](#page-56-0) [\[SWS\\_LOG\\_00129\]](#page-58-0) [\[SWS\\_LOG\\_00130\]](#page-22-6) [\[SWS\\_LOG\\_00131\]](#page-62-2) [\[SWS\\_LOG\\_00132\]](#page-58-1) [\[SWS\\_LOG\\_00133\]](#page-63-2) [\[SWS\\_LOG\\_00173\]](#page-49-3) [\[SWS\\_LOG\\_00201\]](#page-47-2) [\[SWS\\_LOG\\_00203\]](#page-57-2) [\[SWS\\_LOG\\_00204\]](#page-62-3) [\[SWS\\_LOG\\_00205\]](#page-47-3) [\[SWS\\_LOG\\_00240\]](#page-24-2) [\[SWS\\_LOG\\_00241\]](#page-24-3) [\[SWS\\_LOG\\_00242\]](#page-24-4) [\[SWS\\_LOG\\_00244\]](#page-27-1) [\[SWS\\_LOG\\_00245\]](#page-28-2) [\[SWS\\_LOG\\_00246\]](#page-28-3) [\[SWS\\_LOG\\_00247\]](#page-28-4) [\[SWS\\_LOG\\_00248\]](#page-28-5) [\[SWS\\_LOG\\_00249\]](#page-29-1) [\[SWS\\_LOG\\_00250\]](#page-29-2) [\[SWS\\_LOG\\_00251\]](#page-26-1) [\[SWS\\_LOG\\_00253\]](#page-19-5) [\[SWS\\_LOG\\_00254\]](#page-19-6) [\[SWS\\_LOG\\_00256\]](#page-47-4) [\[SWS\\_LOG\\_00257\]](#page-26-2) [\[SWS\\_LOG\\_00258\]](#page-57-3) [\[SWS\\_LOG\\_00261\]](#page-64-1) [\[SWS\\_LOG\\_00263\]](#page-46-3)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-2"></span>**[RS\_LT\_00002]** All log and trace

<span id="page-11-1"></span>**[RS\_LT\_00003]** Applications shall

**Requirement Description Satisfied by**

messages sent by an ECU shall have a standardized transmission format and a standardized storage format.

have the possibility to send log or trace messages to the LT

module.

The following table references the requirements specified in RS Log And Trace [\[6\]](#page-8-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

12 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

module.

log or trace messages.

message shall contain a timestamp, which will be added to the message during reception of the message in the LT

transmit ASCII text in

to monitor and shape the amount of LT log and trace events.

applications to check the current severity

conversion functions for hexadecimal and binary values.

initialization and registration.

applications to provide meta information.

applications to provide Logging Information.

grouping of Logging

Information.

[\[SWS\\_LOG\\_00083\]](#page-33-2)

[\[SWS\\_LOG\\_00236\]](#page-37-3)

[\[SWS\\_LOG\\_00095\]](#page-34-8)

[\[SWS\\_LOG\\_00007\]](#page-19-4)

[\[SWS\\_LOG\\_00226\]](#page-39-2)

[\[SWS\\_LOG\\_00004\]](#page-19-1)

[\[SWS\\_LOG\\_00004\]](#page-19-1)

[\[SWS\\_LOG\\_00257\]](#page-26-2)

13 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00206\]](#page-38-5) [\[SWS\\_LOG\\_00207\]](#page-39-0) [\[SWS\\_LOG\\_00208\]](#page-40-0) [\[SWS\\_LOG\\_00209\]](#page-41-0) [\[SWS\\_LOG\\_00210\]](#page-41-1) [\[SWS\\_LOG\\_00211\]](#page-40-1) [\[SWS\\_LOG\\_00212\]](#page-40-2) [\[SWS\\_LOG\\_00213\]](#page-40-3) [\[SWS\\_LOG\\_00214\]](#page-41-2) [\[SWS\\_LOG\\_00215\]](#page-41-3) [\[SWS\\_LOG\\_00216\]](#page-42-0) [\[SWS\\_LOG\\_00217\]](#page-42-1) [\[SWS\\_LOG\\_00218\]](#page-42-2) [\[SWS\\_LOG\\_00219\]](#page-43-0) [\[SWS\\_LOG\\_00220\]](#page-43-1) [\[SWS\\_LOG\\_00221\]](#page-43-2) [\[SWS\\_LOG\\_00222\]](#page-43-3) [\[SWS\\_LOG\\_00223\]](#page-44-2) [\[SWS\\_LOG\\_00224\]](#page-44-3) [\[SWS\\_LOG\\_00225\]](#page-39-1)

[\[SWS\\_LOG\\_00008\]](#page-22-0) [\[SWS\\_LOG\\_00009\]](#page-22-1) [\[SWS\\_LOG\\_00010\]](#page-22-2) [\[SWS\\_LOG\\_00011\]](#page-22-3) [\[SWS\\_LOG\\_00012\]](#page-22-4) [\[SWS\\_LOG\\_00013\]](#page-22-5) [\[SWS\\_LOG\\_00125\]](#page-55-2) [\[SWS\\_LOG\\_00126\]](#page-56-1) [\[SWS\\_LOG\\_00127\]](#page-56-2) [\[SWS\\_LOG\\_00130\]](#page-22-6) [\[SWS\\_LOG\\_00240\]](#page-24-2) [\[SWS\\_LOG\\_00241\]](#page-24-3) [\[SWS\\_LOG\\_00242\]](#page-24-4) [\[SWS\\_LOG\\_00244\]](#page-27-1) [\[SWS\\_LOG\\_00245\]](#page-28-2) [\[SWS\\_LOG\\_00246\]](#page-28-3) [\[SWS\\_LOG\\_00247\]](#page-28-4) [\[SWS\\_LOG\\_00248\]](#page-28-5) [\[SWS\\_LOG\\_00249\]](#page-29-1) [\[SWS\\_LOG\\_00250\]](#page-29-2) [\[SWS\\_LOG\\_00251\]](#page-26-1) [\[SWS\\_LOG\\_00255\]](#page-63-3)

[\[SWS\\_LOG\\_00005\]](#page-19-2) [\[SWS\\_LOG\\_00006\]](#page-19-3) [\[SWS\\_LOG\\_00253\]](#page-19-5) [\[SWS\\_LOG\\_00254\]](#page-19-6)

<span id="page-12-5"></span>**[RS\_LT\_00017]** Each log and trace

<span id="page-12-7"></span>**[RS\_LT\_00025]** It shall be possible to

<span id="page-12-6"></span>**[RS\_LT\_00030]** Logging shall be able

<span id="page-12-3"></span>**[RS\_LT\_00045]** Logging shall enable

<span id="page-12-8"></span>**[RS\_LT\_00046]** Logging shall provide

<span id="page-12-0"></span>**[RS\_LT\_00047]** Logging shall support

<span id="page-12-1"></span>**[RS\_LT\_00048]** Logging shall enable

<span id="page-12-4"></span>**[RS\_LT\_00049]** Logging shall enable

<span id="page-12-2"></span>**[RS\_LT\_00050]** Logging shall support

level.

[\[SWS\\_LOG\\_00001\]](#page-14-4)

[\[SWS\\_LOG\\_00229\]](#page-35-4)

14 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

early logging capabilities.

possibility to transmit the parameters with additional information about themselves (self-description).

<span id="page-13-0"></span>**[RS\_LT\_00052]** Logging shall provide

<span id="page-13-1"></span>**[RS\_LT\_00056]** There shall be the

<span id="page-14-0"></span>**7 Functional specification**

The following functionalities are provided:

ara::core::Deinitialize().

<span id="page-14-1"></span>**7.1 Functional Cluster Lifecyle**

file system.

[7.3.1.2\)](#page-23-1)

<span id="page-14-2"></span>**7.1.1 Startup**

fined behavior.

<span id="page-14-3"></span>**7.1.2 Shutdown**

This specification defines the usage of the defined C++ [Logging API](#page-7-12) for the [Log](#page-7-2) [and Trace](#page-7-2). [Adaptive Application](#page-7-3)s can use these functions to forward [Log](#page-7-13) [message](#page-7-13)s to various sinks, for example the network, a serial bus, the console or the

2) Utility methods to convert decimal values into hexadecimal or binary values (see

[Adaptive Application](#page-7-3)s and Functional Clusters can startup (see [7.1.1\)](#page-14-2) and shutdown (see [7.1.2\)](#page-14-3) all Functional Clusters with direct ARA interfaces (e.g. the [Logging framework](#page-7-9)), by calling ara::core::Initialize() or

In order to initialize the Logging framework, mandatory information needs to be provided to the [Logging framework](#page-7-9). These information are extracted from the application execution manifest and the AUTOSAR Meta-Model. The execution manifest parameter Executable.loggingBehavior defines if the logging functionality should be initialized. Initialization of the Logging framework (via ara::core::Initialize) is mandatory before usage of any ara::log API. Failure to do so will result in unde-

<span id="page-14-4"></span>**[SWS\_LOG\_00001]** dLog message logged before the [Logging framework](#page-7-9) is able to process them (e.g. daemon communication is not established) shall be queued. The queue size is defined by [LogAndTraceInstantiation](#page-70-0).queueSize. If this size is exceeded the oldest entries shall be discarded.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00052\)](#page-13-0)*

**Note**: after ara::core::Deinitialize() is called, the application has to stop using the logging api. It also means that no futher messages can be logged anymore.

15 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

1) Methods for initializing the [Logging framework](#page-7-9) (see [7.2.6\)](#page-18-3)

4) Log and trace network bandwith limitation (see chapter [7.6\)](#page-34-0)

3) Automatic timestamping of [Log message](#page-7-13)s (see [7.5\)](#page-33-0)

<span id="page-15-2"></span>**[SWS\_LOG\_00123]**{DRAFT} dWhen ara::core::Deinitialize() is called, the [Logging framework](#page-7-9) shall pass all queued messages to configured log sinks.c*[\(RS\\_-](#page-11-1)*

To be able to distinguish the logs of different application instances within a system (e.g. an ECU or even the whole vehicle), every [Application process](#page-7-14), in that system,

In order to be able to distinguish the logs from different logical groups within an [Appli](#page-7-14)[cation process](#page-7-14), for every context within an [Application process](#page-7-14) a particular ID and a description has to be assigned. Every [Application process](#page-7-14) can have an

[Machine](#page-71-0)-specific configuration settings for the Log and Trace functional cluster are collected in [LogAndTraceInstantiation](#page-70-0). The [Application process](#page-7-14)es using the [Logging framework](#page-7-9) need to supply the following configuration through the ap-

• The default log level, if not set through the manifest a default predefined value is

• The log file path, in case of a specific log mode that indicates logging to a file

The [Application process](#page-7-14) using the [Logging framework](#page-7-9) creates a [Logging](#page-7-15) [instance](#page-7-15) per context. The context is defined at creation of the [Logging instance](#page-7-15)

• The default log level, if not set through the manifest a default predefined value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-7-9) actual implementation, i.e. [Logging back-end](#page-7-11),

16 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-15-0"></span>**7.2 Necessary Parameters and Initialization**

The concept of identifying the user application:

has to get a particular ID and a description.

The concept of log contexts:

arbitrary number of contexts.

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

*[LT\\_00003\)](#page-11-1)*

the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-7-14) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [applicationId](#page-65-1) in the [DltApplication](#page-65-2) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-7-14), meaning if the same [Application process](#page-7-14) is started multiple times it shall have an own ID per instance.

The length limits of the Application ID apply only to version-1 of the PRS LogAndTra-

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [applicationDescription](#page-65-3) in the [DltApplication](#page-65-2) is an optional setting that allows to describe the [applicationId](#page-65-1) as descriptive text.

The [Log severity level](#page-7-16) represents the severity of the log messages. Severity levels are defined in chapter [7.3.](#page-20-0) [defaultLogThreshold](#page-67-0) in the [DltLogSink](#page-66-0) defines

Each initiated log message is qualified with such a severity level. The default [Log](#page-7-16) [severity level](#page-7-16) is set through the application configuration per [Application](#page-7-14) [process](#page-7-14). The [Log severity level](#page-7-16) acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the [Logging framework](#page-7-9),

The default [Log severity level](#page-7-16) is the initially configured log reporting level for a

The [Application process](#page-7-14) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying back-end. E.g. remotely via a [Logging client](#page-7-6) for example [DLT](#page-7-8) Viewer. The same applies for the

The design rationale for providing an initial default [Log severity level](#page-7-16) application wide against having per context default [Log severity level](#page-7-16)s is the following:

17 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

Depending on the [Logging framework](#page-7-9) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-7-13) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsible to populate this information in the machine manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [category](#page-70-1) of [DltLogSink](#page-66-0) is equivalent to the log mode described here, for more information see [\[3\]](#page-8-5). The [category](#page-70-1) of [DltLogSink](#page-66-0)

**Figure 7.1: Log mode**

As shown in the diagram, once the log mode is set to use the [Logging back-end](#page-7-11) the configuration is of that back-end is centralized in the [Machine](#page-71-0) manifest configuration. For example, the [Logging back-end](#page-7-11) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-71-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-7-13)s is configured with the [PlatformModuleEthernetEndpointConfiguration](#page-72-0) that is referenced

18 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

by [DltLogSink](#page-66-0) in the role [endpointConfiguration](#page-67-1).

[Log severity level](#page-7-16) for each group before using the API.

defines the destination to which the log messages will be forwarded.

<span id="page-17-0"></span>**7.2.3 Log Mode**

• The context separation of [Log message](#page-7-13)s is possible during runtime.

In case the log mode is set to log to a file, a destination directory path needs to be provided. [path](#page-67-2) in the [DltLogSink](#page-66-0) defines the destination file to which the logging information is passed. This option is provided for development, integration and proto-

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-7-14). The Context ID is passed as a string value. Depending on the actual implementation of the [Logging back-end](#page-7-11), the length of the Context ID might be limited. Context ID is unique in the scope of an [Application](#page-7-14) [process](#page-7-14) and as such the developer is responsible for assigning it and this information is not modeled in the manifest. There is no need for uniqueness of Context IDs across multiple different [Application process](#page-7-14)es as the Application ID will be the

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-7-14)es and therefore are running within the [Appli](#page-7-14)[cation process](#page-7-14)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-7-14). In order to distinguish the internal library logs from the [Application process](#page-7-14) logs or from other library logs within same process, each library might need to reserve its own Context IDs system wide –

The length limits of the Cotext ID apply only to version-1 of the PRS LogAndTracePro-

Since the length of the Context ID can be quite short, an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

19 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

<span id="page-19-1"></span>**[SWS\_LOG\_00004]**{DRAFT} dThe [Logging framework](#page-7-9) shall be initialized if the Executable has a [PortPrototype](#page-73-0) that is typed by a [LogAndTraceInterface](#page-71-1).c*[\(RS\\_-](#page-11-1)*

<span id="page-19-2"></span>**[SWS\_LOG\_00005]** dThe function [ara::log::CreateLogger](#page-46-4) shall create a logger context instance internally inside the [Logging framework](#page-7-9) and return it as reference to the using application. Before a [Log message](#page-7-13) can be processed, at least one logger

This strong ownership relationship of contexts to the [Logging framework](#page-7-9) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging back-end](#page-7-11), its lifetime must be ensured

<span id="page-19-3"></span>**[SWS\_LOG\_00006]** dThe call to [ara::log::CreateLogger](#page-46-4) shall create a ara:- :log::Logger instance with the given context ID, context description, and log level

<span id="page-19-5"></span>**[SWS\_LOG\_00253]** dThe call to CreateLogger(StringView, StringView) shall create a ara::log::Logger instance with the given context ID and context description, and a log level threshold that is taken. The call to [ara::log:-](#page-46-4) [:CreateLogger](#page-46-4) shall create a ara::log::Logger instance with the given context ID and context description, and a log level threshold that is taken from [Dlt-](#page-66-0)[LogSink.](#page-66-0)defaultLogThreshold in the Manifest for the [DltLogSink](#page-66-0) that corresponds to the given context ID. If no such entry exists in the Manifest, then

<span id="page-19-6"></span>**[SWS\_LOG\_00254]** dThe call to [ara::log::Logger::SetThreshold](#page-63-4) shall set the loglevel threshold for the Logger instance to the given level.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_-](#page-12-2)*

<span id="page-19-4"></span>**[SWS\_LOG\_00007]** d[Application process](#page-7-14)es should be able to check if a desired [Log severity level](#page-7-16) is configured through the function [ara::log::Logger::-](#page-61-6) [IsEnabled](#page-61-6). This mechanism conserves CPU and memory resources that are used during preparation of logging information, as this logging information is filtered by the

20 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

LogLevel::kWarn shall be used.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-2)*

[Logging framework](#page-7-9) later on.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00045\)](#page-12-3)*

neither specify return values nor throw exceptions.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

context shall be available.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-2)*

*[LT\\_00003,](#page-11-1) [RS\\_LT\\_00047,](#page-12-0) [RS\\_LT\\_00048\)](#page-12-1)*

until the end of the [Application process](#page-7-14).

threshold.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00050\)](#page-12-2)*

mation.

**Note:**

*[00050\)](#page-12-2)*

Log messages can generally be output to different targets. The Log and Trace Func-

Most of the discussion in this section assumes that messages are being output to a network, as this use case requires the additional consideration of minimizing network

The Log And Trace Functional Cluster offers two principal "classes" of log messages: *Modeled* and *Non-Modeled* messages. Both these support adding one or more "arguments" to a log message. A log message without any arguments serves no purpose

*Non-Modeled* messages are the traditional way of composing log messages: All arguments of the message are added to an internal message buffer and then eventually serialized for output, either to a console/file, or via network. All parts of the messages will be sent via network. In the DLT protocol, these messages are called "verbose"

*Modeled* messages are designed to reduce traffic on the network, by omitting certain static (i.e. unchanging) parts of a message from the network. As the name suggests, these parts are instead added to the application ARXML model. In the DLT protocol, these messages are called "non-verbose" messages. A log message viewer application is able to display the full message by combining the static parts from the model

Non-modeled messages are mainly used during development, as the information required for the modeled messages may not be available at that time. However, nonmodeled messages can impose a high load on the network, making modeled mes-

The ara::log Functional Cluster supports defining and using both modeled and non-

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

21 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-20-0"></span>**7.3 Log Messages**

- the console

- a network

and is discarded.

messages.

load.

tional Cluster supports these logging targets:

with the dynamic parts from the received message.

ior. This applies for the whole [Logging API](#page-7-12).

sages usually the preferred choice in production systems.

modeled messages in a single application at the same time.

- a file on a local file system

<span id="page-21-0"></span>**7.3.1 Non-modeled messages**

overload for the desired argument:

ordinal value of the char as an integral value.

used in order to log a single-char string.

<sup>1</sup> logger.WithLevel(LogLevel::kInfo) <sup>2</sup> << Arg("text", "identifier") <sup>3</sup> << Arg(4.2, "velocity", "m/s");

<sup>2</sup> .WithLevel(LogLevel::kInfo)

<sup>3</sup> .WithLocation(\_\_FILE\_\_, \_\_LINE\_\_) << ...;

has yet been defined in the Adaptive Platform.

symbols:

<sup>1</sup> logger

tor<< overloads for them.

The ara::log Functional Cluster defines a "Builder"-pattern inspired set of APIs for constructing non-modeled messages. The [ara::log::Logger::WithLevel](#page-62-4) member function is used for creating a [ara::log::LogStream](#page-49-4) object which is then subsequently filled with message content (i.e. message arguments). Alternatively to [ara::log::Logger::WithLevel](#page-62-4), there are also separate member functions for

Arguments are added to a verbose message by calling an appropriate operator<<

The ara::log Functional Cluster defines such operator<< overloads for all C++ arithmetic types, for bool, for string types, and for a number of ara::core types. Application-defined data types can be logged as well, by providing suitable opera-

Please note that there is no operator<< overload for char, as it might conflict with the overloads for std::uint8\_t or std::int8\_t. The behavior of logging a single char is therefore implementation-defined and will often, but not necessarily, output the

As a workaround, the operator<< overload for ara::core::StringView can be

As the application model allows "annotating" arguments with attributes, the ara::log API for non-modeled messages also supports this. Arguments of certain types can be

The string argument "text" is annotated with a "name" attribute called "identifier". The double argument 4.2 is annotated with a "name" attribute "velocity" and a "unit" of "m/s". These attributes can only be set for some of the built-in types that the ara::log API

Non-modeled messages can also contain information about the location of the log message call in source code. For this purpose, the member function [ara::log::-](#page-58-2) [LogStream::WithLocation](#page-58-2) is called with the filename and line number of the call site. These should usually come from the compiler-defined \_\_FILE\_\_ and \_\_LINE\_\_

These are easiest set via a macro-based frontend for ara::log, but no such macro

22 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

annotated with a "name" and possibly also a "unit" attribute. For instance:

supports, i.e. all arithmetic types, bool, strings, and raw data blobs.

creating a [ara::log::LogStream](#page-49-4) object, one per supported log level.

logger.WithLevel(LogLevel::kInfo) << "text" << 4.2;

<span id="page-22-0"></span>**[SWS\_LOG\_00008]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Fatal, the API [ara::log::Logger::LogFatal](#page-59-3) shall be called. This API returns a [ara:-](#page-49-4) [:log::LogStream](#page-49-4) object that has to be used by passing arguments via the insert

<span id="page-22-1"></span>**[SWS\_LOG\_00009]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Error, the API [ara::log::Logger::LogError](#page-60-6) shall be called. This API returns a [ara:-](#page-49-4) [:log::LogStream](#page-49-4) object that has to be used by passing arguments via the insert

<span id="page-22-2"></span>**[SWS\_LOG\_00010]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Warning, the API [ara::log::Logger::LogWarn](#page-60-7) shall be called. This API returns a [ara:-](#page-49-4) [:log::LogStream](#page-49-4) object that has to be used by passing arguments via the insert

<span id="page-22-3"></span>**[SWS\_LOG\_00011]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Info, the API [ara::log::Logger::LogInfo](#page-60-8) shall be called. This API returns a [ara::log:-](#page-49-4) [:LogStream](#page-49-4) object that has to be used by passing arguments via the insert stream

<span id="page-22-4"></span>**[SWS\_LOG\_00012]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Debug, the API [ara::log::Logger::LogDebug](#page-61-7) shall be called. This API returns a [ara:-](#page-49-4) [:log::LogStream](#page-49-4) object that has to be used by passing arguments via the insert

<span id="page-22-5"></span>**[SWS\_LOG\_00013]**{DRAFT} dTo initiate a [Log message](#page-7-13) with the Log level Verbose, the API [ara::log::Logger::LogVerbose](#page-61-8) shall be called. This API returns a [ara::log::LogStream](#page-49-4) object that has to be used by passing arguments via the

<span id="page-22-6"></span>**[SWS\_LOG\_00130]**{DRAFT} dTo write a Log message with a programmatically determined log level, the API [ara::log::Logger::WithLevel](#page-62-4) shall be called.c*[\(RS\\_-](#page-11-1)*

It is also possible to use the [Logging API](#page-7-12) in an alternative way by storing a [ara::](#page-49-4) [log::LogStream](#page-49-4) object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the [Logging framework](#page-7-9), the [ara::log::LogStream::Flush](#page-50-4) method needs to be called, otherwise the buffer will be processed when the object dies, i.e. when the

Due to the fact that a [ara::log::LogStream](#page-49-4) is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance depends on the [Logging framework](#page-7-9) implementation. However the main goal of this alternative usage of the [Logging API](#page-7-12) is to get the multi-line builder functionality.

23 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

insert stream operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

variable goes out of scope, at the end of the function block.

operator<<.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

*[LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

**Performance remark**:

**Store LogStream objects in a variable**:

It is highly advised NOT to hold global [ara::log::LogStream](#page-49-4) objects in multithreaded [Application](#page-7-17)s, because then concurrent access protection will no longer

Arbitrary "message tags" can be set by calling the member function [ara:-](#page-58-3) [:log::LogStream::WithTag](#page-58-3) with an argument that is convertible to

Multiple such tags can be added to a message; these tags will then be added to the

The length of a tag shall not exceed 255 characters. Only characters from the ASCII

Sometimes it makes sense to represent integer numbers in hexadecimal or binary format instead of decimal format. Similarly, floating-point numbers often should appear

For this purpose, it is possible to "annotate" numerical arguments with formatting hints. Viewer applications can use these hints in order to influence the appearance of the

24 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

**Note**:

be covered by the [Logging API](#page-7-12).

<sup>3</sup> // the block is was created

<sup>8</sup> localLogInfo.Flush();

<span id="page-23-0"></span>**7.3.1.1 Message Tags**

Example:

<sup>4</sup> << ...;

ara::core::StringView.

<sup>2</sup> .WithTag("filter1") <sup>3</sup> .WithTag("filter2")

character set are allowed.

with a certain precision.

received numbers.

<span id="page-23-1"></span>**7.3.1.2 Conversion Functions**

message in the order of addition.

<sup>1</sup> logger.WithLevel(LogLevel::kInfo)

**Usage examples**:

Formatting hints can be added with the generic [ara::log::Arg](#page-47-5) decorator function,

uses [ara::log::Hex](#page-41-4) to add the "hint" to the message that this argument is supposed to be displayed as a hexadecimal value. The second line additionally adds the hint that

Other functions exist that allow to format as binary, decimal, or octal values, and to

The ara::log Functional Cluster defines a single member function [ara::log::-](#page-62-5) [Logger::Log](#page-62-5) for sending modeled messages. Unlike the non-modeled message APIs, it represents a single-call interface, i.e. a single function call passes all arguments to the Logger instance and performs all necessary actions to generate and

This has the advantage that the runtime cost for a modeled message that is eventually not being output (because the message's log level does not reach the configured log level threshold) can be made very small: after parameter passing and function call, a single if clause checks the log level threshold and immediately returns if the threshold is not reached. This contrasts with the non-modeled message APIs, where multiple function calls are performed for constructing a message object, even if that is then

<span id="page-24-2"></span>**[SWS\_LOG\_00240]**{DRAFT} dIf the API [ara::log::Logger::Log](#page-62-5) is called, the implementation shall use the [DltMessage](#page-68-0) that corresponds to the parameter MsgId.c

<span id="page-24-3"></span>**[SWS\_LOG\_00241]**{DRAFT} dThe given argument types shall be verified during compile time and a compile error shall be raised if they do not match to the modeled mes-

<span id="page-24-4"></span>**[SWS\_LOG\_00242]**{DRAFT} dIf the configuration item [Dlt-](#page-66-0)[LogSink.](#page-66-0)nonVerboseMode is false, all (modeled) [DltMessage](#page-68-0)s sent to this [DltLogSink](#page-66-0) shall be composed as verbose messages. Otherwise, non-verbose

All modeled messages are defined as [DltMessage](#page-68-0)s, which are aggregated by a [Lo](#page-71-2)[gAndTraceMessageCollectionSet](#page-71-2). Each [DltMessage](#page-68-0) contains a [messageId](#page-68-1),

25 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

format floating-point values in different ways and with specific precisions.

It is the decision of the viewer application whether to heed these hints.

the hexadecimal number should be displayed with four digits.

for instance:

<sup>1</sup> mLog.LogInfo() << Arg(42, Hex()); <sup>2</sup> mLog.LogInfo() << Arg(43, Hex(4));

<span id="page-24-0"></span>**7.3.2 Modelled messages**

send the message.

eventually discarded.

*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

<span id="page-24-1"></span>**7.3.2.1 Log message model**

sage argument types .c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

messages shall be composed.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

which needs to be unique within an ECU, and the [messageTypeInfo](#page-68-2) denoting the log level, and optionally the [messageSourceFile](#page-68-3) and [messageLineNumber](#page-68-4). The [DltMessage](#page-68-0) aggregates an ordered list of [DltArgument](#page-65-4)s, which in turn aggregate [SwDataDefProps](#page-76-0) in the role [networkRepresentation](#page-65-5). The name of a log message argument is taken from the [shortName](#page-74-0) of the [DltArgument](#page-65-4), while the type and

At design time it is possible to define an [Executable](#page-68-5) with a [SwComponentProto](#page-75-0)[type](#page-75-0) that has a [PortPrototype](#page-73-0) typed by an [LogAndTraceInterface](#page-71-1). Such a [PortPrototype](#page-73-0) is used to describe that the [SwComponentPrototype](#page-75-0) is able to forward logging information onto the external Dlt Log Viewer. The [DltMessage](#page-68-0)s that are used by the [SwComponentPrototype](#page-75-0) are collected in the [LogAndTraceMes-](#page-71-2)

At deployment time a mapping of the [PortPrototype](#page-73-0) typed by a [LogAndTra](#page-71-1)[ceInterface](#page-71-1) to a [DltLogSink](#page-66-0) is described with the [DltLogSinkToPortProto](#page-67-3)[typeMapping](#page-67-3) that takes a [Process](#page-73-1) of the [Executable](#page-68-5) as context into account.

The [DltLogSink](#page-66-0) is referenced by the [LogAndTraceInstantiation](#page-70-0) that in turn is associated with the [DltEcu](#page-66-1) that carries the [ecuId](#page-66-2). The [LogAndTraceInstan](#page-70-0)[tiation](#page-70-0) itself defines with [sessionIdSupport](#page-71-3) whether session IDs are used or not. The [DltLogSinkToPortPrototypeMapping](#page-67-3) defines the [dltSessionId](#page-67-4) and contains a reference to [DltContext](#page-66-3) that defines the [contextId](#page-66-4) and the corresponding [contextDescription](#page-66-5). The [Process](#page-73-1) in which the [Executable](#page-68-5) is executed is assigned with the [DltApplication](#page-65-2) that defines the [applicationId](#page-65-1) and the corre-

The [DltLogSink](#page-66-0) defines with the [category](#page-70-1) the type of the output sink: Dlt-LogSinkRemote, DltLogSinkDlt, DltLogSinkFile, DltLogSinkConsole.

In case the [DltLogSink](#page-66-0) has the category DltLogSinkRemote to provide means to forward logging information to a Dlt log channel the [logChannelId](#page-67-5) is defined. In case the [DltLogSink](#page-66-0) has the category DltLogSinkDlt to provide means to forward logging information onto on a specific VLAN the [endpointConfiguration](#page-67-1) is defined in addition to [logChannelId](#page-67-5). The [nonVerboseMode](#page-67-6) describes whether the modeled messages will be sent as verbose messages as if they were non-modeled messages. In case the [DltLogSink](#page-66-0) has the category DltLogSinkFile to provide means to forward logging information to a file in path of a file system a [path](#page-67-2) is defined. In case the [DltLogSink](#page-66-0) has the category DltLogSinkConsole to provide means to forward logging information the console the [bufferOutput](#page-66-6) attribute defines whether a buffer

In case [DltLogSink.](#page-66-0)segmentationSupported is enabled, the messages shall use the segmentation information to segment the log messages when they are larger

To create a logger the application has to call [ara::log::CreateLogger](#page-47-6) with the ara::core::InstanceSpecifier derived from the manifest (a shortName path

26 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[sageCollectionSet](#page-71-2) that is referenced from the [PortPrototype](#page-73-0).

unit are taken from the [SwDataDefProps](#page-76-0).

sponding [applicationDescription](#page-65-3).

then the MTU of the Ethernet connection.

is used or not.

from the Executable to a [PortPrototype](#page-73-0) or a mapping derived from Functional-

<span id="page-26-1"></span>**[SWS\_LOG\_00251]**{DRAFT} dWhen [ara::log::CreateLogger](#page-47-6) is called with ara::core::InstanceSpecifier as a parameter, the CtxID, AppID, Ecu ID and session ID shall be taken from the model and connections to logging sinks shall be created for the returned Logger object. The InstanceSpecifier presents a [PortPrototype](#page-73-0) typed by [LogAndTraceInterface](#page-71-1) or [ServiceInterface](#page-74-1) ac-

<span id="page-26-2"></span>**[SWS\_LOG\_00257]**{DRAFT} dIf the [ara::log::Logger::Log](#page-62-5) function is called on an instance of ara::log::Logger that has no connection to the model, the call shall

**Note:** Such an unconnected Logger instance can be obtained, for example, from a call

This chapter specifies those C++ header files used directly for modeled messages in an Adaptive Application. As part of the Adaptive Platform Methodology, these C++ header files are generated by a workflow tool (ara::log Modeled Message Generator) directly from the [LogAndTraceMessageCollectionSet](#page-71-2) and [DltLogSink](#page-66-0) ARXML configuration as the implementation of type and variable definitions representing mod-

27 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

cording to constr\_5286, constr\_5287.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

ClusterInteractsWithFunctionalClusterMapping).

<span id="page-26-0"></span>**7.3.2.2 ara::log Modeled Message Generation Principle**

be ignored.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

to [ara::log::CreateLogger](#page-46-5)

eled messages.

**Figure 7.2: ara::log Modeled Message Generator**

<span id="page-27-1"></span>**[SWS\_LOG\_00244]**{DRAFT} **Modeled message header files directory structure** dThe modeled message header files defined by [\[SWS\\_LOG\\_00245\]](#page-28-2) shall be located

are the namespace names as defined in [LogAndTraceInterface](#page-71-1), converted to lower case, and <name> is [LogAndTraceMessageCollectionSet](#page-71-2).shortName,

28 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-27-0"></span>**7.3.2.2.1 Header file directory structure**

<sup>1</sup> <namespace[0]> ... <namespace[n]>

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

converted to lower case.

<sup>1</sup> <namespace[0]>/<namespace[1]>/.../<namespace[n]>/<name>/

within the folder

where:

<span id="page-28-0"></span>**7.3.2.2.2 Modeled message header file**

header file.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

reasonably short names.

type name collision.

<sup>3</sup> namespace <...> {

<sup>9</sup> } // namespace <...>

<sup>6</sup> ...

*[00049\)](#page-12-4)*

**Note:**

[\[SWS\\_LOG\\_00246\]](#page-28-3)c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

<span id="page-28-1"></span>**7.3.2.2.3 Contents in the modeled message header file**

<sup>1</sup> namespace <LogAndTraceInterface.namespace[0].symbol> { <sup>2</sup> namespace <LogAndTraceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <LogAndTraceInterface.namespace[n].symbol>{ <sup>5</sup> namespace <LogAndTraceMessageCollectionSet.shortName>{

<sup>7</sup> } // namespace <LogAndTraceMessageCollectionSet.shortName> <sup>8</sup> } // namespace <LogAndTraceInterface.namespace[n].symbol>

<sup>10</sup> } // namespace <LogAndTraceInterface.namespace[1].symbol> <sup>11</sup> } // namespace <LogAndTraceInterface.namespace[0].symbol>

*[00049\)](#page-12-4)*

<span id="page-28-2"></span>**[SWS\_LOG\_00245]**{DRAFT} **Modeled Message header file name** dThe modeled message header file shall use the file name messages.h.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_-](#page-12-4)*

<span id="page-28-3"></span>**[SWS\_LOG\_00246]**{DRAFT} **Modeled Message header file existence** dOne [Lo](#page-71-2)[gAndTraceMessageCollectionSet](#page-71-2) shall correspond with one modeled message

<span id="page-28-4"></span>**[SWS\_LOG\_00247]**{DRAFT} **Inclusion of modeled messages** dThe symbols defining the modeled messages of one [LogAndTraceMessageCollectionSet](#page-71-2) shall be made exclusively available in the header file defined in [\[SWS\\_LOG\\_00245\]](#page-28-2),

Namespaces are used to separate the symbols defined based on [LogAndTraceMes](#page-71-2)[sageCollectionSet](#page-71-2) from each other to prevent name conflicts and they allow to use

The modeled message header file contains constexpr variable definition and corresponding type definition for the parameters of the API ara::log::Logger::Log, and those definitions are defined inside user-defined namespaces to avoid variable or

<span id="page-28-5"></span>**[SWS\_LOG\_00248]**{DRAFT} **Namespaces in the modeled message header files** dBased on the symbol attributes of the ordered [SymbolProps](#page-79-0) aggregated by [Lo](#page-71-1)[gAndTraceInterface](#page-71-1) and [LogAndTraceMessageCollectionSet.](#page-71-2)shortName in role namespace, the C++ namespace of the modeled message header file shall be:

with all namespace names converted to lower-case letters.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_-](#page-12-4)*

In order to avoid name collisions between types and variables of different [LogAnd-](#page-71-2)[TraceMessageCollectionSet](#page-71-2) in situation where the different [LogAndTraceMes](#page-71-2)[sageCollectionSet](#page-71-2) carry the same shortName, it is highly recommened to place

29 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

different [LogAndTraceMessageCollectionSet](#page-71-2) into dedicated unique C++ namespaces. This is achieved by attaching corresponding ordered [SymbolProps](#page-79-0) to the [LogAndTraceMessageCollectionSet](#page-71-2) where the ordered [SymbolProps](#page-79-0) differ in

<span id="page-29-1"></span>**[SWS\_LOG\_00249]**{DRAFT} **Modeled message header files multiple inclusion guard** dThe ara::log Modeled Message Generator shall generate a multiple inclusion guard around the whole header file in each modeled message header file accord-

where <path> is the relative path of the header file according to [\[SWS\\_LOG\\_00244\]](#page-27-1) up to but omitting the file extension, with all path components separated by an under-

<span id="page-29-2"></span>**[SWS\_LOG\_00250]**{DRAFT} **Implementation of DltMessage** dFor each [DltMes](#page-68-0)[sage](#page-68-0), the modeled message header file shall contain the following [DltMessage](#page-68-0) vari-

<DltMessageName>Type is an implementation-defined data type for [DltMessage](#page-68-0).c

To use modeled messages, an ARXML file can be used for generating header files

30 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

For instance, if the ARXML representation of the manifest contains the following:

constexpr static <DltMessageName>Type <DltMessageName>;

which include constexpr variables within corresponding namespaces.

**<SHORT-NAME>**LogAndTraceInterface**</SHORT-NAME>**

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**myapp**</SHORT-NAME>**

**<SYMBOL>**apd**</SYMBOL>**

**<SYMBOL>**myapp**</SYMBOL>**

at least one of their symbol attributes.

score ("\_"), converted to upper-case letters.

<DltMessageName> is DltMessage.shortName.

c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00049\)](#page-12-4)*

able definition in the same namespace:

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<LOG-AND-TRACE-INTERFACE>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**<NAMESPACES>**

ing to the format: <sup>1</sup> #ifndef <path>\_H\_ <sup>2</sup> #define <path>\_H\_

<sup>4</sup> #endif // <path>\_H\_

<sup>3</sup> ...

where:

<span id="page-29-0"></span>**7.3.2.3 Usage**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</SYMBOL-PROPS>**

**</LOG-AND-TRACE-INTERFACE>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**COLLECTION-SET-REF>**

**<DLT-ARGUMENTS> <DLT-ARGUMENT>**

**<ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**DltMessage\_SWC**</SHORT-NAME>**

**</ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE>**

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET> <SHORT-NAME>**DltMessages**</SHORT-NAME>**

**<LENGTH>**1**</LENGTH>**

**<SHORT-NAME>**SpeedMsg**</SHORT-NAME>**

**<NETWORK-REPRESENTATION>**

**</NETWORK-REPRESENTATION>**

**</LOG-AND-TRACE-MESSAGE-COLLECTION-SET>**

and the source code contains this code sequence:

<sup>2</sup> #include "apd/myapp/dltmessages/messages.h"

**</DLT-ARGUMENT> </DLT-ARGUMENTS>**

**</DLT-MESSAGE> </DLT-MESSAGES>**

<sup>1</sup> #include "ara/log/logger.h"

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**<LT-MESSAGE-COLLECTION-TO-PORT-PROTOTYPE-MAPPING> <SHORT-NAME>**DltMessages\_Mapping**</SHORT-NAME>**

/DltMessages\_RPort**</R-PORT-PROTOTYPE-REF> </LT-MESSAGE-COLLECTION-TO-PORT-PROTOTYPE-MAPPING>**

**<SHORT-NAME>**Velocity**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<MESSAGE-LINE-NUMBER>**0**</MESSAGE-LINE-NUMBER>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

double**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**DltMessages\_RPort**</SHORT-NAME>**

LogAndTraceInterface**</REQUIRED-INTERFACE-TREF>**

**<REQUIRED-INTERFACE-TREF DEST=**"LOG-AND-TRACE-INTERFACE"**>**/AUTOSAR/

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET-REF DEST=**"LOG-AND-TRACE-MESSAGE -COLLECTION-SET"**>**/AUTOSAR/DltMessages**</LOG-AND-TRACE-MESSAGE-**

**<R-PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/DltMessage\_SWC

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/StdTypes/

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/PhysicalUnits/ Units\_Blueprint/NoUnit**</UNIT-REF>**

**<MESSAGE-SOURCE-FILE>**source\_file\_path**</MESSAGE-SOURCE-FILE> <MESSAGE-TYPE-INFO>**DLT\_TRACE\_STATE**</MESSAGE-TYPE-INFO>**

31 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**</NAMESPACES>**

**<PORTS>**

**</PORTS>**

**<DLT-MESSAGES> <DLT-MESSAGE>**

3

<sup>4</sup> double value= 2.3; <sup>5</sup> Logger& logger = ...

apd/myapp/dltmessages/messages.h.

modeled message. For instance:

Supported attributes are:

<span id="page-31-1"></span>**7.4 Segmentation**

<span id="page-31-0"></span>**7.3.2.4 Customizing message properties**

<sup>6</sup> logger.Log(apd::myapp::dltmessages::SpeedMsg, value);

The [DltMessage](#page-68-0) definition will be generated in a given namespace, apd::myapp:- :dltmessages. For each [LogAndTraceMessageCollectionSet](#page-71-2), an own header file will be generated, like apd/myapp/dltmessages/messages.h. The framework will define a global constexpr variable called SpeedMsg within the namespace apd:- :myapp::dltmessages in the header file. This variable contains knowledge about the message's modeled aspects, such as parameter types and log level, allowing the ara::log implementation to verify that the number and types of parameters given to

For using modeled messages, it is necessary to explicitly include the header file for the corresponding [LogAndTraceMessageCollectionSet](#page-71-2). In the example above, it is

Certain properties can be customized for an individual modeled message, by using the separate API [ara::log::Logger::LogWith](#page-63-5) that allows to add attributes to a

Location: file identifier and line number of the location where the log message is being

L&T module decides based on the knowledge of the lower layer frame length, whether segmentation needs to be used. (case: usage of segmentation for shorter frames needs not to be considered). Overall length of segmented messages is limited to < 2

- FrameType (8bit): FirstFrame, ConsecutiveFrame, LastFrame, AbortFrame;

32 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>1</sup> logger.LogWith(std::make\_tuple(Location(FILE, LINE)), SpeedMsg, 4.2);

Tag: Arbitrary message tag, similar to [ara::log::LogStream::WithTag](#page-58-3)

sent, similar to [ara::log::LogStream::WithLocation](#page-58-2)

Proposal for the segementation header: (no handshake needed)

- SequenceCounter (32bit), only with ConsecutiveFrame;

bytes (i.e. 16bit header length \* 32bit sequence).

- TotalLength (64bit), only with FirstFrame;

- - AbortReason (8bit), only with AbortFrame;

ara::log::Logger::Log matches the model of the particular message.

AUTOSAR AP R22-11

48

LastFrame indicates successful transmission of the whole message. Successful reception can be assumed if the accumulated length of the data contained in the segmented frames equals the TotalLength of the FirstFrame. In the BaseHeader the HeaderType (HTYP2).Bit 11 shall be reservered for the SegmentationHeader (WS = WithSegmentation). In the ExtensionHeader the length field of the SegmentationHeader will depend

33 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

on the FrameType;

<span id="page-33-0"></span>**7.5 Log and Trace Timestamp**

which is bus agnostic.

information).

The [Log and Trace](#page-7-2) information is transmitted by means of the [LT protocol](#page-7-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[6\]](#page-8-8) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-7-7) [Cluster](#page-7-7). The now() method is used by the [Adaptive Application](#page-7-3)s in order to

According to the requirement [TPS\_MANI\_03162], the reference time base is derived

<span id="page-33-1"></span>**[SWS\_LOG\_00082]** d[Log and Trace](#page-7-2) should have accesss to a synchronized time base. The attribute [timeBaseResource](#page-71-4) in [LogAndTraceInstantiation](#page-70-0) shall be

<span id="page-33-2"></span>**[SWS\_LOG\_00083]** dIf the time base resource is referenced by the Log and Trace module in the manifest configuration [LogAndTraceInstantiation](#page-70-0).[timeBaseRe](#page-71-4)[source](#page-71-4), the current timestamp information shall be included in each DLT message,

<span id="page-33-3"></span>**[SWS\_LOG\_00091]**{DRAFT} dWhen the CreateLogger() function is called, [Log](#page-7-2) [and Trace](#page-7-2) shall send a message, "local time base used" in case the used time base is a local time base or "global time base used" in case the used time base is a globally

34 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

retrieve the current time from the TS (refer to [\[7\]](#page-8-9) for more information).

from the machine manifest [timeBaseResource](#page-71-4).

used to identify the time base.c*[\(RS\\_LT\\_00003\)](#page-11-1)*

otherwise not.c*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00017\)](#page-12-5)*

synchronized time base.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-34-0"></span>**7.6 Log and Trace data loss prevention**

*[\(RS\\_LT\\_00003,](#page-11-1) [RS\\_LT\\_00030\)](#page-12-6)*

<span id="page-34-1"></span>**7.7 Output Bindings**

be supported by vendors.

<span id="page-34-3"></span>**7.7.2 Console binding**

<span id="page-34-5"></span>**7.7.2.2 Message arguments**

Example: A log call such as:

will result in this output:

<span id="page-34-4"></span>**7.7.2.1 General**

all.

*[00002\)](#page-11-2)*

<span id="page-34-2"></span>**7.7.1 Overview**

<span id="page-34-8"></span>**[SWS\_LOG\_00095]**{DRAFT} dWhen [Log and Trace](#page-7-2) receives simultaneously a high load of trace information generated by multiple [Adaptive Application](#page-7-3)s, it shall buffer this data internally to prevent the data loss during its continuous transmission.c

[Log and Trace](#page-7-2) has built-in support for console output and file output. In addition to that, it supports a "remote" backend, which represents a network-based sink. A typical choice on an AUTOSAR Machine is the [LT protocol](#page-7-5), but other backends can also

This section defines the mapping of the abstract ara::log API to such backends.

The console output binding is set by using the value DLT\_LOGSINK\_CONSOLE for a

Please note that many aspects of the console output are currently implementationdefined. This includes, for instance, the general layout of messages, the format of timestamps, and which elements from the DLT message header are being output at

<span id="page-34-6"></span>**[SWS\_LOG\_00227] Newline addition in console output** dThe [Logging frame](#page-7-9)[work](#page-7-9) shall append an EOL sequence to each message in console output.c*[\(RS\\_LT\\_-](#page-11-2)*

<span id="page-34-7"></span>**[SWS\_LOG\_00228] Argument separation in console output** dWhen a message contains more than one payload argument, any two payload arguments shall be sepa-

35 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

rated by a single space character (U+0020) in console output.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

[DltLogSink](#page-66-0) referenced by [LogAndTraceInstantiation](#page-70-0).

mLog.LogInfo() << "speed" << 4.1 << "m/s";

... speed 4.1 m/s

<span id="page-35-0"></span>**7.7.2.2.1 bool**

*[\(RS\\_LT\\_00002\)](#page-11-2)*

Example: 48'65'6c'6f

<span id="page-35-2"></span>**7.7.2.2.3 InstanceSpecifier**

<span id="page-35-3"></span>**7.7.2.2.4 std::chrono::duration**

where each " " represents a single space character.

as well.c*[\(RS\\_LT\\_00056,](#page-13-1) [RS\\_LT\\_00002\)](#page-11-2)*

"km/h" is the value of the "unit" attribute

(U+0031) for true.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

API are being represented in console output.

<span id="page-35-1"></span>**7.7.2.2.2 ara::core::Span<const ara::core::Byte>**

<span id="page-35-4"></span>**[SWS\_LOG\_00229] Display of argument attributes in console output** dIf a payload argument contains a "name" attribute, then the "name" attribute shall be prepended to the argument value, and separated from the value with a colon character (U+003a). If a payload argument contains a "unit" attribute, then the "unit" attribute shall be appended to the argument value, and separated from the value with a colon character (U+003a)

Example: speed:42.1:km/h, where "speed" is the value of the "name" attribute, and

The following subsections details how the data types that are supported by the ara::log

<span id="page-35-5"></span>**[SWS\_LOG\_00230] Console output of bool values** dA message argument value of bool type shall be output to console as the string "0" (U+0030) for false, or "1"

<span id="page-35-6"></span>**[SWS\_LOG\_00231] Console output of raw binary data** dA message argument value of type ara::core::Span<const ara::core::Byte> shall be output to console as a sequence of hexadecimal octets separated by apostrophe characters (U+0027).c

<span id="page-35-7"></span>**[SWS\_LOG\_00232] Console output of InstanceSpecifier values** dA message argument value of type ara::core::InstanceSpecifier shall be output to console as

<span id="page-35-8"></span>**[SWS\_LOG\_00233] Console output of std::chrono::duration values** dA message argument value of type std::chrono::duration shall be output to console as a decimal integer value, followed by the duration's unit in SI notation,

36 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

the result of calling InstanceSpecifier::ToString.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

for at least these unit dimensions: std::nano, std::micro, std::milli, std::centi, std::deci, std::ratio<1>, std::deca, std::hecto,

The file output binding is set by using the value DLT\_LOGSINK\_FILE for a [Dlt-](#page-66-0)

An output binding for the DLT protocol is set by using the value DLT\_LOGSINK\_NETWORK or DLT\_LOGSINK\_DLT for a [DltLogSink](#page-66-0) referenced

The [LT protocol](#page-7-5) supports the exact same log levels as ara::log does. There is

<span id="page-36-6"></span>**[SWS\_LOG\_00234] Translation of log levels** dA log level attribute of a [DltMessage](#page-68-0) shall be translated into the [LT protocol](#page-7-5) log level with the same name.c*[\(RS\\_LT\\_-](#page-11-2)*

The following subsections details how the data types that are supported by the ara::log

<span id="page-36-7"></span>**[SWS\_LOG\_00235] DLT output of bool values** dA message argument of bool type shall be output as a DLT message payload argument of type BOOL.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

37 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

therefore a 1:1 mapping of ara::log log levels to [LT protocol](#page-7-5) log levels.

std::kilo, std::mega, std::giga.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

[LogSink](#page-66-0) referenced by [LogAndTraceInstantiation](#page-70-0).

The appearance of the "file" output is currently implementation-defined.

Example: 42ns

<span id="page-36-0"></span>**7.7.3 File binding**

<span id="page-36-1"></span>**7.7.4 DLT binding**

by [LogAndTraceInstantiation](#page-70-0).

<span id="page-36-4"></span>**7.7.4.3 Message arguments**

API are being represented in the [LT protocol](#page-7-5).

<span id="page-36-2"></span>**7.7.4.1 General**

<span id="page-36-3"></span>**7.7.4.2 Log level**

*[00002\)](#page-11-2)*

<span id="page-36-5"></span>**7.7.4.3.1 bool**

*Note: The SI metric prefix for "micro" may be "*µ*" or simply "u".*

<span id="page-37-3"></span>**[SWS\_LOG\_00236] DLT output of string values** dA message argument of type const char\* or ara::core::StringView shall be output as a DLT message payload argument of type STRG, with TYFM set to UTF-8 encoding.c*[\(RS\\_LT\\_00025,](#page-12-7)*

<span id="page-37-4"></span>**[SWS\_LOG\_00237] DLT output of raw binary data** dA message argument of type ara::core::Span<const ara::core::Byte> shall be output as a DLT message

<span id="page-37-5"></span>**[SWS\_LOG\_00238] DLT output of InstanceSpecifier values** dA message argument of type InstanceSpecifier shall be output as a DLT message payload argument of type STRG, with TYFM set to UTF-8 encoding, consisting of the result of calling

38 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-37-0"></span>**7.7.4.3.2 string types**

<span id="page-37-2"></span>**7.7.4.3.4 InstanceSpecifier**

<span id="page-37-1"></span>**7.7.4.3.3 ara::core::Span<const ara::core::Byte>**

payload argument of type RAWD.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

InstanceSpecifier::ToString.c*[\(RS\\_LT\\_00002\)](#page-11-2)*

*[RS\\_LT\\_00002\)](#page-11-2)*

<span id="page-38-0"></span>**8 API specification**

<span id="page-38-4"></span>**[SWS\_LOG\_00018]**{DRAFT} d

*Kind:* enumeration *Symbol:* LogLevel

*Underlying type:* std::uint8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h" *Description:* List of possible severity levels .

*Syntax:* enum class LogLevel : std::uint8\_t {...};

<span id="page-38-7"></span>kOff= 0x00 No logging.

kFatal= 0x01 Fatal error, not recoverable.

kError= 0x02 Error with impact to correct functionality. kWarn= 0x03 Warning if correct behavior cannot be ensured. kInfo= 0x04 Informational, providing high level understanding.

kDebug= 0x05 Detailed information for programmers.

<span id="page-38-6"></span>kDefault= 0 implementation-defined formatting

kDec= 1 decimal (signed/unsigned)

kDecFloat= 5 decimal float (like printf "%f") kEngFloat= 6 engineering float (like printf "%e")

kAutoFloat= 8 automatic "shortest" float (like printf "%g")

kHexFloat= 7 hex float (like printf "%a")

5

39 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

kOct= 2 octal kHex= 3 hexadecimal kBin= 4 binary

kVerbose= 0x06 Extra-verbose debug messages (highest grade of information)

<span id="page-38-2"></span>**8.1.1 LogLevel**

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-38-3"></span>**8.1.2 Format specifier**

*Kind:* enumeration *Symbol:* Fmt

*Scope:* namespace ara::log *Underlying type:* std::uint16\_t

*Syntax:* enum class Fmt : std::uint16\_t {...};

<span id="page-38-5"></span>**[SWS\_LOG\_00206]** d

*Values:*

<span id="page-38-1"></span>**8.1 API Common Data Types**

4

types, if precision is 0, it is interpreted the same as if it was 1.

For convenience, there are helper functions to create specific instances of struct Format; these should generally be used instead of creating Format instances manu-

40 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-39-3"></span>The interpretation of precision depends on fmt: For integral types (i.e. Fmt::kDec, Fmt::kOct, Fmt::kHex, Fmt::kBin), precision is interpreted as the minimum number of digits to output, similar to e.g. std::printf("%.7d"). For the floating-point specifiers Fmt::kDecFloat, Fmt::kEng Float and Fmt::kHexFloat, precision denotes the exact number of digits to be shown after the decimal point; for Fmt::kAutoFloat, precision denotes the number of significant digits to be shown according to the rules of the std::printf "%g" specifier. If fmt is Fmt::kDefault, the precision field is ignored, and an implementation-defined formatting is applied. For integral

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

ally.

<span id="page-39-2"></span>**[SWS\_LOG\_00226]** d

*Kind:* variable *Symbol:* precision

*Type:* std::uint16\_t

<span id="page-39-1"></span>**[SWS\_LOG\_00225]** d

*Kind:* variable *Symbol:* fmt

*Type:* [Fmt](#page-38-6)

*Scope:* [struct ara::log::Format](#page-39-3)

*Header file:* #include "ara/log/logger.h" *Description:* the format specifier

*Scope:* [struct ara::log::Format](#page-39-3)

*Header file:* #include "ara/log/logger.h" *Description:* the precision to use

*Syntax:* std::uint16\_t ara::log::Format::precision;

*Syntax:* Fmt ara::log::Format::fmt;

<span id="page-39-0"></span>**[SWS\_LOG\_00207]** d

*Kind:* struct *Symbol:* Format

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h" *Description:* A type holding a formatting hint.

*Description:* Format specifiers for log message arguments .

*Syntax:* struct ara::log::Format final {...};

<span id="page-40-0"></span>**[SWS\_LOG\_00208]** d

*Kind:* function *Symbol:* Dflt()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

<span id="page-40-3"></span>**[SWS\_LOG\_00213]** d

*Kind:* function *Symbol:* Oct()

*Exception Safety:* noexcept

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-40-2"></span>**[SWS\_LOG\_00212]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-40-1"></span>**[SWS\_LOG\_00211]** d

*Kind:* function *Symbol:* Dec()

*Exception Safety:* noexcept

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* Dec(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr [Format](#page-39-3) ara::log::Dflt () noexcept; *Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kDefault formatting hint.

*Syntax:* constexpr [Format](#page-39-3) ara::log::Dec () noexcept; *Return value:* Format a Format instance

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-39-3) ara::log::Oct () noexcept; *Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kDec formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kOct formatting hint and default precision.

41 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Description:* Create a Format instance with Fmt::kDec formatting hint and default precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::Dec (std::uint16\_t precision) noexcept;

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

<span id="page-41-3"></span>**[SWS\_LOG\_00215]** d

*Kind:* function *Symbol:* Bin()

*Scope:* namespace ara::log

<span id="page-41-1"></span>**[SWS\_LOG\_00210]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-41-0"></span>**[SWS\_LOG\_00209]** d

<span id="page-41-4"></span>*Kind:* function *Symbol:* Hex()

*Exception Safety:* noexcept

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* Hex(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-41-2"></span>**[SWS\_LOG\_00214]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* Oct(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Syntax:* constexpr [Format](#page-39-3) ara::log::Oct (std::uint16\_t precision) noexcept;

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-39-3) ara::log::Hex () noexcept; *Return value:* Format a Format instance

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-39-3) ara::log::Bin () noexcept;

*Description:* Create a Format instance with Fmt::kHex formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kOct formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kHex formatting hint and default precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::Hex (std::uint16\_t precision) noexcept;

5

42 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

4

*Return value:* Format a Format instance

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Description:* Create a Format instance with Fmt::kBin formatting hint and given precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::DecFloat (std::uint16\_t precision=6)

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and given precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::DecFloatMax () noexcept;

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and a precision that is sufficient

43 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* Format a Format instance

for full round-trip safety.

*Description:* Create a Format instance with Fmt::kBin formatting hint and default precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::Bin (std::uint16\_t precision) noexcept;

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

<span id="page-42-2"></span>**[SWS\_LOG\_00218]** d

*Kind:* function *Symbol:* DecFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

*Header file:* #include "ara/log/logger.h"

<span id="page-42-1"></span>**[SWS\_LOG\_00217]** d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-42-0"></span>**[SWS\_LOG\_00216]** d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/log/logger.h"

*Symbol:* Bin(std::uint16\_t precision) *Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* DecFloat(std::uint16\_t precision=6)

noexcept;

<span id="page-43-0"></span>**[SWS\_LOG\_00219]** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

<span id="page-43-3"></span>**[SWS\_LOG\_00222]** d

*Kind:* function *Symbol:* HexFloatMax() *Scope:* namespace ara::log

<span id="page-43-2"></span>**[SWS\_LOG\_00221]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-43-1"></span>**[SWS\_LOG\_00220]** d

*Kind:* function *Symbol:* EngFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

*Header file:* #include "ara/log/logger.h"

*Symbol:* HexFloat(std::uint16\_t precision)

noexcept;

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Symbol:* EngFloat(std::uint16\_t precision=6)

noexcept;

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-39-3) ara::log::EngFloat (std::uint16\_t precision=6)

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and given precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::EngFloatMax () noexcept;

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr [Format](#page-39-3) ara::log::HexFloat (std::uint16\_t precision)

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and given precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::HexFloatMax () noexcept;

5

44 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* Format a Format instance

for full round-trip safety.

4

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr [Format](#page-39-3) ara::log::AutoFloat (std::uint16\_t precision=6)

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and given precision.

*Syntax:* constexpr [Format](#page-39-3) ara::log::AutoFloatMax () noexcept;

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and a precision that is sufficient

<span id="page-44-4"></span>5

45 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* Format a Format instance

for full round-trip safety.

*Syntax:* enum class ClientState : std::int8\_t {...};

*Return value:* Format a Format instance

for full round-trip safety.

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

c*[\(RS\\_LT\\_00046\)](#page-12-8)*

<span id="page-44-0"></span>**8.1.3 ClientState**

<span id="page-44-3"></span>**[SWS\_LOG\_00224]** d

*Kind:* function *Symbol:* AutoFloatMax() *Scope:* namespace ara::log

*Exception Safety:* noexcept

<span id="page-44-1"></span>**[SWS\_LOG\_00098]**{DRAFT} d

*Kind:* enumeration *Symbol:* ClientState

*Underlying type:* std::int8\_t

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-44-2"></span>**[SWS\_LOG\_00223]** d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

*Header file:* #include "ara/log/logger.h"

*Symbol:* AutoFloat(std::uint16\_t precision=6)

noexcept;

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

4

*Values:*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/common.h"

kNotConnected No remote client detected.

kConnected Remote client is connected.

46 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Description:* Client state representing the connection state of an external client. .

kUnknown= -1 DLT back-end not up and running yet, state cannot be determined.

<span id="page-46-0"></span>**8.2 Function definitions**

<span id="page-46-2"></span>**[SWS\_LOG\_00021]**{DRAFT} d

*Scope:* namespace ara::log

<span id="page-46-4"></span>LogLevel)

noexcept;

*Symbol:* CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription, LogLevel ctxDef

ara::core::StringView ctxDescription, [LogLevel](#page-38-7) ctxDefLogLevel)

ctxDescription The description of the provided context ID.

ctxDefLogLevel The default log level, set to Warning severity if not

framework

explicitly specified.

Logger object. Ownership stays within the Logging

<span id="page-46-5"></span>Logger object Ownership stays within the Logging

*Syntax:* Logger& ara::log::CreateLogger (ara::core::StringView ctxId,

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework. If no model is available the sink shall be the console per default.

*Symbol:* CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription)

*Syntax:* Logger& ara::log::CreateLogger (ara::core::StringView ctxId,

*Parameters (in):* ctxId The context ID

ara::core::StringView ctxDescription) noexcept;

*Return value:* Logger & reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework. If no model is available the sink shall be the console per default.

47 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

ctxDescription The description of the provided context ID

framework

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-46-3"></span>**[SWS\_LOG\_00263]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h"

*Header file:* #include "ara/log/logger.h"

<span id="page-46-1"></span>**8.2.1 CreateLogger**

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-47-4"></span>**[SWS\_LOG\_00256]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-47-0"></span>**8.2.2 RegisterConnectionStateHandler**

*Symbol:* CreateLogger(const ara::core::InstanceSpecifier &is)

&is) noexcept;

*Description:* Creates a Logger object derived from the manifest.

*Parameters (in):* is an InstanceSpecifier

*Symbol:* RegisterConnectionStateHandler(std::function< void(ClientState)> callback)

[ClientState\)](#page-44-4)> callback) noexcept;

*Description:* Register a callback to be invoked whenever the connection state changes.

the newly registered one is used henceforth.

*Symbol:* Arg(T &&arg, const char \*name=nullptr, const char \*unit=nullptr, Format format=Dflt())

char \*unit=nullptr, [Format](#page-39-3) format=Dflt()) noexcept; 5

48 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* void ara::log::RegisterConnectionStateHandler (std::function< void[\(](#page-44-4)

*Parameters (in):* callback a callback that is invoked whenever the connection

*Syntax:* Logger& ara::log::CreateLogger (const ara::core::InstanceSpecifier

*Return value:* Logger & reference to the internal managcifiered instance of a

<span id="page-47-6"></span>Logger object

<span id="page-47-5"></span>state has changed

Only a single function can be installed this way; if a callback was already registered before, only

[Argument<](#page-64-2)T> ara::log::Arg (T &&arg, const char \*name=nullptr, const

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-3"></span>**[SWS\_LOG\_00205]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logger.h"

<span id="page-47-1"></span>**8.2.3 Wrapper object creator**

<span id="page-47-2"></span>**[SWS\_LOG\_00201]**{DRAFT} d

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Kind:* function

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

floating-point arguments; the default is to use the

implementation's standard formatting

4 arg an argument payload object name an optional "name" attribute for arg unit an optional "unit" attribute for arg

*Return value:* Argument< T > a wrapper object holding the supplied arguments

49 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

format an optional formatting hint for integral or

Calling this function shall be ill-formed if any of these conditions are met: T is not an arithmetic type and not "bool" and not convertible to "ara::core::StringView" and not convertible to "ara::core::Span<const ara::core::Byte>" T is convertible to "ara::core::StringView" or convertible to "ara::core::Span<const ara::core::Byte>" or "bool", and "unit" is not "nullptr"

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Exception Safety:* noexcept

*Header file:* #include "ara/log/logger.h"

*Description:* Create a wrapper object for the given arguments.

<span id="page-49-0"></span>**8.3 Class definitions**

erators to be used for appending data.

<span id="page-49-3"></span>**[SWS\_LOG\_00173]**{DRAFT} d

*Scope:* namespace ara::log

*Header file:* #include "ara/log/log\_stream.h"

to be processed by the Logging framework.

that makes use of already supported types.

<sup>7</sup> return (out << value.foo << value.bar);

<sup>10</sup> // Producing the output "42 the answer is."

*Syntax:* class ara::log::LogStream final {...};

*Description:* Class LogStream Initiates it with the given log level directly on the back-end. .

<span id="page-49-2"></span>**8.3.1.1 Extending the Logging API to understand custom types**

<sup>6</sup> LogStream& operator<<(LogStream& out, const MyCustomType& value) {

<sup>11</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

50 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<sup>12</sup> ctx0.LogDebug () << MyCustomType{42, " the answer is."};

The class [ara::log::LogStream](#page-49-4) represents a [Log message](#page-7-13), allowing stream op-

Normally [Application process](#page-7-14)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-7-12) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a [ara::log:-](#page-49-4) [:LogStream](#page-49-4) object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the [ara::log::LogStream::Flush](#page-50-4) method for further information. Once this temporary object gets out of scope, its destructor takes care that the message buffer is ready

The [ara::log::LogStream](#page-49-4) class supports natively the formats stated in chapter [8.2,](#page-46-0) it can be easily extended for other derived types by providing a stream operator

<span id="page-49-1"></span>**8.3.1 Class LogStream**

<span id="page-49-4"></span>*Kind:* class *Symbol:* LogStream

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

**Note:**

Example:

<sup>4</sup> }; 5

<sup>8</sup> } 9

<sup>2</sup> int8\_t foo;

<sup>1</sup> struct MyCustomType {

<sup>3</sup> ara::core::String bar;

<span id="page-50-0"></span>**8.3.1.2 LogStream::Flush**

<span id="page-50-4"></span>*Kind:* function *Symbol:* Flush()

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

**Note:**

<span id="page-50-2"></span>**[SWS\_LOG\_00039]**{DRAFT} d

*Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

current contents to the [Logging framework](#page-7-9).

<span id="page-50-3"></span>**[SWS\_LOG\_00040]**{DRAFT} d

*Symbol:* operator<<(bool value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-50-1"></span>**8.3.1.3 Built-in operators for natively supported types**

*Return value:* LogStream & \*this

*Description:* Appends given value to the internal message buffer.

*Syntax:* void ara::log::LogStream::Flush () noexcept;

*Description:* Sends out the current log buffer and initiates a new message stream. .

Calling [ara::log::LogStream::Flush](#page-50-4) is only necessary if the [ara::log::-](#page-49-4) [LogStream](#page-49-4) object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the [ara::log::-](#page-50-4) [LogStream::Flush](#page-50-4) command does not empty the buffer, but it forwards the buffer's

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (bool value) noexcept; *Parameters (in):* value Value to be appended to the internal message

51 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

<span id="page-51-0"></span>**[SWS\_LOG\_00041]**{DRAFT} d

*Symbol:* operator<<(std::uint8\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::uint16\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::uint32\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 32 bit parameter into message.

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 16 bit parameter into message.

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 8 bit parameter into message.

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::uint8\_t value)

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::uint16\_t value)

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::uint32\_t value)

*Parameters (in):* value Value to be appended to the internal message

52 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-51-1"></span>**[SWS\_LOG\_00042]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-51-2"></span>**[SWS\_LOG\_00043]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-52-0"></span>**[SWS\_LOG\_00044]**{DRAFT} d

*Symbol:* operator<<(std::uint64\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int8\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int16\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 16 bit parameter into message.

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 8 bit parameter into message.

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 64 bit parameter into message.

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::uint64\_t value)

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::int8\_t value)

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::int16\_t value)

*Parameters (in):* value Value to be appended to the internal message

53 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-52-1"></span>**[SWS\_LOG\_00045]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-52-2"></span>**[SWS\_LOG\_00046]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-53-0"></span>**[SWS\_LOG\_00047]**{DRAFT} d

*Symbol:* operator<<(std::int32\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(std::int64\_t value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 64 bit parameter into message.

*Return value:* LogStream & \*this

*Description:* Writes float 32 bit parameter into message.

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes signed int 32 bit parameter into message.

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::int32\_t value)

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (std::int64\_t value)

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (float value) noexcept; *Parameters (in):* value Value to be appended to the internal message

54 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-53-1"></span>**[SWS\_LOG\_00048]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-53-2"></span>**[SWS\_LOG\_00049]**{DRAFT} d

*Symbol:* operator<<(float value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-54-1"></span>**[SWS\_LOG\_00050]**{DRAFT} d

*Symbol:* operator<<(double value) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

<span id="page-54-0"></span>**8.3.1.4 Built-in operators for extra types**

*Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* operator<<(const char \*const value)

noexcept;

*Return value:* LogStream & \*this

*Description:* Writes null terminated UTF8 string into message.

*Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Return value:* LogStream & \*this

*Description:* Writes float 64 bit parameter into message.

*Symbol:* operator<<(const ara::core::StringView value)

*Return value:* LogStream & \*this

*Description:* Writes ara::core::StringView into message.

View value) noexcept;

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (double value) noexcept; *Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (const ara::core::String

*Parameters (in):* value Value to be appended to the internal message

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (const char \*const value)

55 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message

buffer.

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-54-3"></span>**[SWS\_LOG\_00062]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-54-2"></span>**[SWS\_LOG\_00051]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-55-0"></span>**[SWS\_LOG\_00063]**{DRAFT} d

*Scope:* namespace ara::log

*Symbol:* operator<<(LogStream &out, LogLevel value)

noexcept;

*Return value:* LogStream & \*this

*Description:* Appends LogLevel enum parameter as text into message.

*Symbol:* operator<<(LogStream &out, const core::ErrorCode &ec)

&ec) noexcept;

*Return value:* LogStream & out

*Description:* Write a core::ErrorCode instance into the message.

*Syntax:* template <typename Rep, typename Period>

*Header file:* #include "ara/log/log\_stream.h"

*Header file:* #include "ara/log/log\_stream.h"

*Syntax:* [LogStream&](#page-49-4) ara::log::operator<< [\(LogStream](#page-49-4) &out, [LogLevel](#page-38-7) value)

*Syntax:* [LogStream&](#page-49-4) ara::log::operator<< [\(LogStream](#page-49-4) &out, const core::ErrorCode

ec the ErrorCode instance to log

[LogStream&](#page-49-4) ara::log::operator<< [\(LogStream](#page-49-4) &out, const std::chrono::duration< Rep, Period > &value) noexcept;

*Template param:* Rep arithmetic type representing the number of ticks in

5

56 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

When output to the console, the ErrorCode shall be shown in an implementation-defined way as a String holding the result of ErrorCode:Domain().Name() (i.e. the ErrorDomain's

this duration

*Parameters (in):* out the LogStream object into which to add the value

Shortname), and the integral error code number.

*Symbol:* operator<<(LogStream &out, const std::chrono::duration< Rep, Period > &value)

out LogStream Object which is used to append the

value LogLevel enum parameter as text to be appended to

logged LogLevel (value) to

the internal message buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-55-1"></span>**[SWS\_LOG\_00124]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-55-2"></span>**[SWS\_LOG\_00125]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

4

*Parameters (in):* out the LogStream object into which to add the value

*Return value:* LogStream & out

*Return value:* LogStream & out

*Description:* Write a core::InstanceSpecifier into the message.

*Symbol:* operator<<(LogStream &out, const void \*value)

noexcept;

*Return value:* LogStream & out

*Symbol:* operator<<(core::Span< const core::Byte > data)

*Header file:* #include "ara/log/log\_stream.h"

*Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Description:* Write a std::chrono::duration instance into the message.

*Symbol:* operator<<(LogStream &out, const ara::core::InstanceSpecifier &value)

*Syntax:* [LogStream&](#page-49-4) ara::log::operator<< [\(LogStream](#page-49-4) &out, const

ara::core::InstanceSpecifier &value) noexcept; *Parameters (in):* out the LogStream object into which to add the value

*Syntax:* [LogStream&](#page-49-4) ara::log::operator<< [\(LogStream](#page-49-4) &out, const void \*value)

*Parameters (in):* out the LogStream object into which to add the value

5

57 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

value to log

value the InstanceSpecifier to log

*Header file:* #include "ara/log/log\_stream.h"

*Exception Safety:* noexcept

<span id="page-56-1"></span>**[SWS\_LOG\_00126]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-2"></span>**[SWS\_LOG\_00127]**{DRAFT} d

*Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* noexcept

<span id="page-56-0"></span>**[SWS\_LOG\_00128]**{DRAFT} d

*Kind:* function

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

value the duration instance to log

Period a std::ratio type representing the tick period of the

clock, in seconds

4

*Parameters (in):* data a Span<const Byte> covering the range to be logged

This call shall copy the sequence of core::Byte objects as-is into the message.

[LogStream&](#page-49-4) ara::log::LogStream::operator<< (const [Argument<](#page-64-2) T > &arg)

When output to the console, the value and all its attributes shall be shown as a single argument.

[LogStream&](#page-49-4) ara::log::LogStream::WithPrivacy (T value) noexcept;

the message template

*Parameters (in):* value a (project-specific) value to add as privacy level of

5

58 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::operator<< (core::Span< const

core::Byte > data) noexcept;

*Return value:* LogStream & \*this

*Header file:* #include "ara/log/log\_stream.h" *Description:* Write a byte sequence into message.

*Symbol:* operator<<(const Argument< T > &arg)

noexcept;

*Return value:* LogStream & \*this

*Return value:* LogStream & \*this

*Template param:* T the argument payload type *Parameters (in):* arg the argument wrapper object

*Scope:* [class ara::log::LogStream](#page-49-4) *Syntax:* template <typename T>

*Header file:* #include "ara/log/log\_stream.h" *Description:* Log an argument with attributes.

*Exception Safety:* noexcept

<span id="page-57-0"></span>**8.3.1.5 Attribute handling**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-57-3"></span>**[SWS\_LOG\_00258]**{DRAFT} d

*Symbol:* WithPrivacy(T value) *Scope:* [class ara::log::LogStream](#page-49-4) *Syntax:* template <typename T>

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-57-1"></span>**8.3.1.6 Modifiers**

<span id="page-57-2"></span>**[SWS\_LOG\_00203]**{DRAFT} d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-58-2"></span>4

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::WithLocation (core::StringView file,

*Syntax:* [LogStream&](#page-49-4) ara::log::LogStream::WithTag (core::StringView tag)

*Parameters (in):* tag the tag text to attach to the current message

59 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

line the source file line number

A program that calls this function with a T that is neither an integral nor an enum type is ill-formed. Only the lower 8 bits of value are used, any higher-level bits are ignored.

*Header file:* #include "ara/log/log\_stream.h" *Description:* Set the message's privacy level.

*Symbol:* WithLocation(core::StringView file, int line)

int line) noexcept;

*Return value:* LogStream & \*this

*Description:* Add source file location into the message.

<span id="page-58-3"></span>noexcept;

*Return value:* LogStream & \*this

*Description:* Add the given single tag to the current message.

*Parameters (in):* file the source file identifier

*Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

*Symbol:* WithTag(core::StringView tag) *Scope:* [class ara::log::LogStream](#page-49-4)

*Header file:* #include "ara/log/log\_stream.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-58-0"></span>**[SWS\_LOG\_00129]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-58-1"></span>**[SWS\_LOG\_00132]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

The class Logger represents a logger context. The [Logging framework](#page-7-9) defines contexts which can be seen as logger instances within one [Application process](#page-7-14)

A context will be automatically registered against the [Logging back-end](#page-7-11) during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-7-9). This means that the [Application process](#page-7-14) are not

The user is not allowed to create a Logger object by himself. Logger context needs to

<span id="page-59-3"></span>Returned object will accept arguments via the insert stream operator "@c <<".

one statement (ends with ; after last passed argument). If one wants to extend the LogStream

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

object's life time, the object might be assigned to a named variable.

60 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogFatal () const noexcept; *Return value:* LogStream LogStream object of Fatal severity.

<span id="page-59-0"></span>**8.3.2 Class Logger**

or process scope.

1) Context ID

3) Default log level

<span id="page-59-1"></span>**8.3.2.1 Logger::LogFatal**

*Kind:* function *Symbol:* LogFatal()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-59-2"></span>**[SWS\_LOG\_00064]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Creates a LogStream object.

The contexts have the following properties:

supposed to call the Logger constructor themselves.

be created by the provided API call CreateLogger().

2) Description of the Context ID

<span id="page-60-0"></span>**8.3.2.2 Logger::LogError**

<span id="page-60-6"></span>*Kind:* function *Symbol:* LogError()

*Exception Safety:* noexcept

<span id="page-60-1"></span>**8.3.2.3 Logger::LogWarn**

<span id="page-60-7"></span>*Kind:* function *Symbol:* LogWarn()

*Exception Safety:* noexcept

<span id="page-60-2"></span>**8.3.2.4 Logger::LogInfo**

<span id="page-60-8"></span>*Kind:* function *Symbol:* LogInfo()

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-60-5"></span>**[SWS\_LOG\_00067]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-60-4"></span>**[SWS\_LOG\_00066]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-60-3"></span>**[SWS\_LOG\_00065]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogError () const noexcept; *Return value:* LogStream LogStream object of Error severity.

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogWarn () const noexcept; *Return value:* LogStream LogStream object of Warn severity.

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogInfo () const noexcept; *Return value:* LogStream LogStream object of Info severity.

61 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-61-0"></span>**8.3.2.5 Logger::LogDebug**

<span id="page-61-3"></span>**[SWS\_LOG\_00068]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogDebug () const noexcept; *Return value:* LogStream LogStream object of Debug severity.

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::LogVerbose () const noexcept; *Return value:* LogStream LogStream object of Verbose severity.

*Syntax:* bool ara::log::Logger::IsEnabled [\(LogLevel](#page-38-7) logLevel) const noexcept;

*Return value:* bool True if desired log level satisfies the configured

5

62 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-61-6"></span>reporting level.

*Parameters (in):* logLevel The to be checked log level.

<span id="page-61-7"></span>*Kind:* function *Symbol:* LogDebug()

*Exception Safety:* noexcept

<span id="page-61-1"></span>**8.3.2.6 Logger::LogVerbose**

<span id="page-61-4"></span>**[SWS\_LOG\_00069]**{DRAFT} d

<span id="page-61-8"></span>*Kind:* function *Symbol:* LogVerbose() *Scope:* class ara::log::Logger

*Exception Safety:* noexcept

<span id="page-61-2"></span>**8.3.2.7 Logger::IsEnabled**

<span id="page-61-5"></span>**[SWS\_LOG\_00070]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Header file:* #include "ara/log/logger.h" *Description:* Same as Logger::LogFatal().

*Symbol:* IsEnabled(LogLevel logLevel) *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

4

before doing log data preparation that is runtime intensive.

*Syntax:* [LogStream](#page-49-4) ara::log::Logger::WithLevel [\(LogLevel](#page-38-7) logLevel) const

*Description:* Log message with a programmatically determined log level can be written.

*Parameters (in):* logLevel the log level to use for this LogStream instance *Return value:* LogStream a new LogStream instance with the given log level

Applications may want to check the actual configured reporting log level of certain loggers

void ara::log::Logger::Log (const MsgId &id, const Params &... args)

id an implementation-defined type identifying the

If this function is called with an argument list that does not match the modeled message, the

<span id="page-62-5"></span>message object

Args the types of the args parameters

63 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

args the arguments to add to the message

*Description:* Check current configured log reporting level.

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-62-0"></span>**8.3.2.8 Logger::WithLevel**

<span id="page-62-2"></span>**[SWS\_LOG\_00131]**{DRAFT} d

*Symbol:* WithLevel(LogLevel logLevel) *Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

<span id="page-62-4"></span>noexcept;

*Symbol:* Log(const MsgId &id, const Params &... args)

noexcept;

program is ill-formed.

*Syntax:* template <typename MsgId, typename... Params>

*Template param:* MsgId the type of the id parameter

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-62-1"></span>**8.3.2.9 Logger::Log**

<span id="page-62-3"></span>**[SWS\_LOG\_00204]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h" *Description:* Log a modeled message.

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-63-0"></span>**8.3.2.10 Logger::LogWith**

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Template param:*

*Parameters (in):*

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

<span id="page-63-2"></span>**[SWS\_LOG\_00133]**{DRAFT} d

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

<span id="page-63-1"></span>**8.3.2.11 Logger::SetThreshold**

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

*Symbol:* SetThreshold(LogLevel threshold)

<span id="page-63-3"></span>**[SWS\_LOG\_00255]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_LT\\_00049\)](#page-12-4)*

*Symbol:* LogWith(const std::tuple< Attrs... > &attrs, const MsgId &msgId, const Params &... params)

*Syntax:* template <typename... Attrs, typename MsgId, typename... Params>

Attrs the types of attrs MsgId the type of msgId

Params the types of the params

*Description:* This function does not participate in overload resolution if any of Attrs... is not an "Attr" (TBD).

*Syntax:* void ara::log::Logger::SetThreshold [\(LogLevel](#page-38-7) threshold) noexcept;

64 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Parameters (in):* threshold the new threshold

*Description:* Set log level threshold for this Logger instance.

const MsgId &msgId, const Params &... params) noexcept;

void ara::log::Logger::LogWith (const std::tuple< Attrs... > &attrs,

attrs a std::tuple containing attributes of the message msgId an implementation-defined instance of type MsgId

params the arguments to add to the message

<span id="page-63-5"></span><span id="page-63-4"></span>identifying the message object

<span id="page-64-0"></span>**8.3.2.12 Wrapper type**

*Kind:* class *Symbol:* Argument

*Scope:* namespace ara::log

*Syntax:* template <typename T>

*Header file:* #include "ara/log/log\_stream.h"

<span id="page-64-2"></span>class ara::log::Argument final {...};

The setup of this class is implementation-defined.

65 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Template param:* typename T the argument payload type

*Description:* Wrapper type for holding a payload argument with its attributes.

<span id="page-64-1"></span>**[SWS\_LOG\_00261]** d

c*[\(RS\\_LT\\_00003\)](#page-11-1)*

that is used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Argument that defines a Structure.

Strings in number of BaseTypes.

**Tags:**atp.Splitkey=networkRepresentation

not. If set to true, the argument can be omitted from the

Argument is variable (determined at runtime) or not.

**Stereotypes:** atpSplitable

payload of a DLT message.

predefinedText (Static Data).

atp.Splitkey=context.dltContext, context.variation

<span id="page-65-0"></span>**A Mentioned Manifest Elements**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Class* **DltApplication**

*Aggregated by* [DltEcu](#page-66-1)[.application](#page-66-7)

*Class* **DltArgument**

application Description

<span id="page-65-6"></span>dltArgument Entry

network Representation

meta-classes mentioned in the context of this document.

*Base ARObject*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *[Referrable](#page-74-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *[Referrable](#page-74-2) Aggregated by* [DltArgument](#page-65-4)[.dltArgumentEntry,](#page-65-6) [DltMessage](#page-68-0)[.dltArgument](#page-68-6) *Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

applicationId String 0..1 attr This attribute identifies the SW-C/BSW module in the log

<span id="page-65-4"></span>**Table A.1: DltApplication**

length PositiveInteger 0..1 attr Describes the DltArgument length in case of Arrays and

optional Boolean 0..1 attr This attribute defines whether the argument is optional or

**Table A.2: DltArgument**

66 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

predefinedText Boolean 0..1 attr This attribute defines whether the DltArgument is a

variableLength Boolean 0..1 attr This attribute defines whether the length of the Dlt

<span id="page-65-3"></span><span id="page-65-2"></span><span id="page-65-1"></span>String 0..1 attr This attribute can be used to describe the applicationId

**Tags:**

and trace message.

Point.shortLabel

[DltArgument](#page-65-4) \* aggr This aggregation is used to describe subElements of a Dlt

<span id="page-65-5"></span>[SwDataDefProps](#page-76-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

*Note* This meta-class represents the application from which the log and trace message originates.

context [DltContext](#page-66-3) \* ref Definition of ContextIds for the Application.

*Class* **DltContext**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

**Tags:**atp.recommendedPackage=DltContexts

<span id="page-66-3"></span>application.

*Aggregated by* ARPackage.element

*Class* **DltEcu**

context Description *Element*, *[Referrable](#page-74-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Note* The meta-class defines the output sink for DltLogMessages **Tags:**atp.recommendedPackage=DltLogSinks

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-74-2)*, *UploadablePackageElement*

*Element*, *[Referrable](#page-74-2)*

*Aggregated by* ARPackage.element

*Class* **DltLogSink**

*Aggregated by* ARPackage.element

<span id="page-66-1"></span>**Tags:**atp.recommendedPackage=DltEcus

*Note* This meta-class represents the Context that groups Log and Trace Messages that are generated by an

<span id="page-66-4"></span>contextId String 0..1 attr This attribute is used to group log and trace messages

dltMessage [DltMessage](#page-68-0) \* ref Group of Log and Trace Messages assigned to the Dlt

**Table A.3: DltContext**

*Note* This element represents an Ecu or Machine that produces logging and tracing information.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-66-7"></span>application [DltApplication](#page-65-2) \* aggr Application on DltEcu that provides log or trace data.

<span id="page-66-2"></span>ecuId String 0..1 attr This attribute defines the name of the ECU for use within

<span id="page-66-0"></span>**Table A.4: DltEcu**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-66-6"></span>bufferOutput Boolean 0..1 attr This attribute defines whether a buffer is used in case that

5

67 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Tags:**

Point.shortLabel

the Dlt protocol.

the output sink is the console.

<span id="page-66-5"></span>String 0..1 attr This attribute can be used to describe the contextId that is

Context

**Tags:**

used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.dltMessage, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=application.shortName, application.variation

produced by an application to distinguish functionality.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

0..1 attr This attribute allows to set a log level Threshold for Log

0..1 ref Network configuration (Protocol, Port, IP Address) for

the Log And Trace protocol.

mode messages shall be used.

LogSink.endpointConfiguration.

message will be transmitted,

ExecutableInstanceRef

ExecutableInstanceRef

for the mapping.

transmission of dlt messages on a specific VLAN.

non-Verbose Dlt messages. If disabled only verbose

before processing) in the unit "Log message".

that are larger than EthernetCommunication

Connector.maximumTransmissionUnit referenced via Dlt

messages that will be transmitted to the DltLogSink.

from different instances of the same SW-C.

**InstanceRef implemented by:**PPortPrototypeIn

**InstanceRef implemented by:**RPortPrototypeIn

Level filtering.

<span id="page-67-5"></span>Boolean 0..1 attr This attribute defines whether this DltLogSink supports

output sink.

Boolean 0..1 attr If enabled, segmentation will be used for DLT messages

4

logChannelId String 0..1 attr This attribute identifies the LogChannel for usage within

<span id="page-67-2"></span>path UriString 0..1 attr This attribute defines the path to the file that is used as

queueSize PositiveInteger 0..1 attr Length of the queue (in which messages can be stored

<span id="page-67-3"></span>**Table A.5: DltLogSink**

dltContext [DltContext](#page-66-3) 0..1 ref Assignement of the DltContext that groups log and trace

dltLogSink [DltLogSink](#page-66-0) \* ref Reference to the output sink to which the log or trace

<span id="page-67-4"></span>dltSessionId PositiveInteger 0..1 attr This attribute allows distinguishing log/trace messages

pPortPrototype PPortPrototype 0..1 iref Reference to PPortPrototype that is mapped to the DltLog

process [Process](#page-73-1) 0..1 ref This reference represents the process required as context

rPortPrototype RPortPrototype 0..1 iref Reference to RPortPrototype that is mapped to a DltLog

**Table A.6: DltLogSinkToPortPrototypeMapping**

68 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Sink.

Sink

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class maps a PortPrototype to an output sink of a log and trace message. **Tags:**atp.recommendedPackage=DltLogSinkToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

*Element*, *[Referrable](#page-74-2)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

Boolean 0..1 attr This attributes defines the default trace status.

*Class* **DltLogSink**

LogTraceDefaultLog LevelEnum

<span id="page-67-1"></span>[PlatformModule](#page-72-0) [EthernetEndpoint](#page-72-0) [Configuration](#page-72-0)

*Class* **DltLogSinkToPortPrototypeMapping**

*Aggregated by* ARPackage.element

<span id="page-67-0"></span>defaultLog Threshold

defaultTrace State

<span id="page-67-6"></span>nonVerbose Mode

segmentation Supported

endpoint Configuration

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-68-4"></span>messageLine Number

<span id="page-68-3"></span>File

<span id="page-68-2"></span>Info

messageSource

messageType

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

RootSwComponent Prototype

Enum

version StrongRevisionLabel String

ImplementationProps

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Aggregated by* [LogAndTraceMessageCollectionSet.](#page-71-2)[dltMessage](#page-71-5) *Attribute Type Mult. Kind Note*

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-74-2)*

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=Executables

*Base ARObject*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *[Referrable](#page-74-2)*

<span id="page-68-6"></span><span id="page-68-1"></span><span id="page-68-0"></span>[DltArgument](#page-65-4) \* aggr Ordered collection of DltArguments in the DltMessage.

PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

which this log message was called.

content towards the degree of privacy to it.

messageId PositiveInteger 0..1 attr This attribute defines the unique Id for the DltMessage.

privacyLevel PrivacyLevel 0..1 aggr The Privacy Level helps to identify the Log and Trace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.8: Executable**

69 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-68-5"></span>**Table A.7: DltMessage**

String 0..1 attr This attribute describes the message Type

*Note* This element defines a DltMessage.

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-74-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

70 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

<span id="page-69-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, [DltApplication,](#page-65-2) [DltArgument,](#page-65-4) [DltMessage,](#page-68-0) DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2 EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeup SleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeature Relation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticast Group, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-70-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-70-0"></span>**Table A.9: Identifiable**

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-69-0)*,

dltEcu [DltEcu](#page-66-1) 0..1 ref Reference to the Ecu representation in the Log And Trace

5

71 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Extract.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class defines the attributes for the Log&Trace configuration on a specific machine.

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-74-2)*

*Aggregated by AtpClassifier*.atpFeature, [Machine.](#page-71-0)[moduleInstantiation](#page-72-1) *Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class* **LogAndTraceInstantiation**

4

logSink [DltLogSink](#page-66-0) \* ref Reference to output sinks for log or trace messages that

<span id="page-71-1"></span>**Table A.10: LogAndTraceInstantiation**

*Note* This meta-class provides the ability to implement a PortInterface for support of Logging or Tracing.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-74-2)*

<span id="page-71-2"></span>**Table A.11: LogAndTraceInterface**

**Tags:**atp.recommendedPackage=LogAndTraceMessageCollectionSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-71-5"></span>dltMessage [DltMessage](#page-68-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-71-0"></span>**Table A.12: LogAndTraceMessageCollectionSet**

5

72 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-74-2)*

Set.

**Tags:**

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.shortName, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note* – – – – –

*Class* **LogAndTraceMessageCollectionSet**

*Element*, *[Referrable](#page-74-2)*

*Note* Collection of DltMessages

*Aggregated by* ARPackage.element

*Class* **Machine**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:**atp.recommendedPackage=Machines

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature

Boolean 0..1 attr This attribute defines whether the sessionId is used or not.

TimeBaseResource \* ref This reference is used to describe to which time base the

are produced on the Machine.

information to generate the time stamp.

Log and Trace module has access. From the Time Base Resource the Log and Trace module gets the needed

*Class* **LogAndTraceInstantiation**

*Class* **LogAndTraceInterface**

*Aggregated by* ARPackage.element

<span id="page-71-3"></span>sessionId Support

<span id="page-71-4"></span>timeBase Resource

given Machine with respect to the launching and

variables that shall be added to the environment defined

4

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

**Table A.13: Machine**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

tcpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a tcp port number. udpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a udp port number. **Table A.14: PlatformModuleEthernetEndpointConfiguration**

73 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:**atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-74-2)*

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

termination of applications.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

<span id="page-72-0"></span>Deployment.shortName

on the level of the enclosing Machine.

**Tags:**atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

**Tags:**atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

**Tags:**atp.Splitkey=secureCommunication

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

*Class* **Machine**

default Application Timeout

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

environment Variable

*Attribute Type Mult. Kind Note*

<span id="page-72-1"></span>AdaptiveModule Instantiation

SecureCommunication

*Class* **PlatformModuleEthernetEndpointConfiguration**

communication on a VLAN.

*Attribute Type Mult. Kind Note*

EthernetCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

Implementation

*Aggregated by* ARPackage.element

Connector

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

functionCluster Affiliation

numberOf RestartAttempts

*Class* **Process**

*Aggregated by* ARPackage.element

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-73-1"></span>**Tags:**atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

<span id="page-73-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *[Referrable](#page-74-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-69-0)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-68-5) \* ref Reference to executable that is executed in the process.

5

74 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-74-2)*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

**Table A.15: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

4

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.16: Process**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-74-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

**Tags:**

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-74-1"></span>**Table A.17: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-74-2)*

5

75 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:**atp.recommendedPackage=ServiceInterfaces

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

that can be reported by the enclosing SoftwareCluster.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

preMapping Boolean 0..1 attr This attribute describes whether the executable is

*Class* **Process**

ModeDeclarationGroup

StateDependentStartup

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

Prototype

<span id="page-74-2"></span>Config

*Class Referrable* (abstract)

*Base ARObject*

processState Machine

stateDependent StartupConfig

shortName Fragment

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

4

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

**Stereotypes:** isOfType

Point.shortLabel

xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-75-0"></span>**Table A.18: ServiceInterface**

**Table A.19: SwComponentPrototype**

76 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-69-0)*, *MultilanguageReferrable*, *[Referrable](#page-74-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type SwComponentType 0..1 tref Type of the instance.

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Class* **ServiceInterface**

*Class* **SwComponentPrototype**

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mult. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

SwDataDefProps covers various aspects:

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, *Data*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

5

77 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

dataConstr DataConstr 0..1 ref Data constraint for this data object.

**Tags:**vh.latestBindingTime=codeGenerationTime

<span id="page-76-0"></span>consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, [Dlt](#page-65-4) [Argument](#page-65-4)[.networkRepresentation,](#page-65-5) FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, SystemSignal.physicalProps

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

4

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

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

5

78 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

system.

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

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

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

*Class* <<atpVariation>> **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

SwCalibrationAccess

Enum

implementation DataType

calculated from the value of another data object (by the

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

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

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

5

79 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

MCD system).

**Tags:**xml.sequenceOffset=200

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

another data object.

swIntendedResolution.

*Class* <<atpVariation>> **SwDataDefProps**

swData Dependency

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

4

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-79-0"></span>**Table A.20: SwDataDefProps**

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table A.21: SymbolProps**

80 of 80 Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *PortInterface*.

Numerical \* attr This attribute is used to specify the dimensions of a value

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-74-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This meta-class represents the ability to contribute a part of a namespace.

namespace, SecurityEventDefinition.eventSymbolName

DataType

*Class* **SymbolProps**

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type