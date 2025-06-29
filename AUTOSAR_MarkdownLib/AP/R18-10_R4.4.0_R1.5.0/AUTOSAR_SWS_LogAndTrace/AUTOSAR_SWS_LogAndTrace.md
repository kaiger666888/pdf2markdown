**Document Title** Specification of Log and Trace

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Changed initialization APIs

• Refactoring and editorial changes • Log and Trace extensions added

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

• Improved references • Log file definition

No content changes

Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 853

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 57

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

[8 API specification](#page-24-0) 25

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[8.1 Type definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.1 LogLevel](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.2 LogMode](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.3 LogHex8](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.4 LogHex16](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.5 LogHex32](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.6 LogHex64](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.7 LogBin8](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.8 LogBin16](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.9 LogBin32](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.10 LogBin64](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.1.11 LogRawBuffer](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Function definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[7.1 Necessary Parameters and Initialization](#page-11-1) . . . . . . . . . . . . . . . . . 12 [7.1.1 Application ID](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Application Description](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Default Log Level](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Log Mode](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4.1 Log File Path](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.5 Context ID](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.6 Context Description](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.7 Initialization of the Logging framework](#page-15-1) . . . . . . . . . . . . . 16 [7.2 Log Messages](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Conversion Functions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Log and Trace Timestamp](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Log and Trace Network Bandwith Limitation](#page-23-0) . . . . . . . . . . . . . . . 24

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[8.2.1 CreateLogger](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.2 HexFormat \(uint8\)](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.3 HexFormat \(int8\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.4 HexFormat \(uint16\)](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.5 HexFormat \(int16\)](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.6 HexFormat \(uint32\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.7 HexFormat \(int32\)](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.8 HexFormat \(uint64\)](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.9 HexFormat \(int64\)](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.10 BinFormat \(uint8\)](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.11 BinFormat \(int8\)](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.12 BinFormat \(uint16\)](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.13 BinFormat \(int16\)](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.14 BinFormat \(uint32\)](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.15 BinFormat \(int32\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.16 BinFormat \(uint64\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.17 BinFormat \(int64\)](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.18 RawBuffer](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3 Class definitions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.1 Class LogManager](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.2 Class LogStream](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.2.1 Extending the Logging API to understand custom types](#page-40-1) 41 [8.3.2.2 LogStream::Flush](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [8.3.2.3 Built-in operators for natively supported types](#page-41-1) . . . . 42 [8.3.2.4 Built-in operators for conversion types](#page-45-0) . . . . . . . . 46 [8.3.2.5 Built-in operators for extra types](#page-48-0) . . . . . . . . . . . . 49 [8.3.3 Class Logger](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.3.1 Logger::LogFatal](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 [8.3.3.2 Logger::LogError](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.3 Logger::LogWarn](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.4 Logger::LogInfo](#page-51-2) . . . . . . . . . . . . . . . . . . . . . 52 [8.3.3.5 Logger::LogDebug](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.3.6 Logger::LogVerbose](#page-52-1) . . . . . . . . . . . . . . . . . . 53 [8.3.3.7 Logger::IsEnabled](#page-53-0) . . . . . . . . . . . . . . . . . . . 54

[A Mentioned Class Tables](#page-54-0) 55

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

4 of 57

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

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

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

6 of 57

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

7 of 57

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

9 of 57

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

[\[SWS\\_LOG\\_00002\]](#page-15-2)

[\[SWS\\_LOG\\_00082\]](#page-21-1) [\[SWS\\_LOG\\_00083\]](#page-21-2) [\[SWS\\_LOG\\_00091\]](#page-21-3) [\[SWS\\_LOG\\_00092\]](#page-21-4) [\[SWS\\_LOG\\_00093\]](#page-21-5) [\[SWS\\_LOG\\_00094\]](#page-21-6)

[\[SWS\\_LOG\\_00090\]](#page-23-1) [\[SWS\\_LOG\\_00095\]](#page-23-2)

[\[SWS\\_LOG\\_00014\]](#page-19-0) [\[SWS\\_LOG\\_00038\]](#page-36-1)

[\[SWS\\_LOG\\_00007\]](#page-16-0) [\[SWS\\_LOG\\_00070\]](#page-53-1)

[\[SWS\\_LOG\\_00015\]](#page-20-1) [\[SWS\\_LOG\\_00016\]](#page-20-2) [\[SWS\\_LOG\\_00017\]](#page-20-3) [\[SWS\\_LOG\\_00022\]](#page-28-3) [\[SWS\\_LOG\\_00023\]](#page-29-3) [\[SWS\\_LOG\\_00024\]](#page-29-4) [\[SWS\\_LOG\\_00025\]](#page-29-5) [\[SWS\\_LOG\\_00026\]](#page-30-2) [\[SWS\\_LOG\\_00027\]](#page-30-3) [\[SWS\\_LOG\\_00028\]](#page-31-2) [\[SWS\\_LOG\\_00029\]](#page-31-3) [\[SWS\\_LOG\\_00030\]](#page-32-2) [\[SWS\\_LOG\\_00031\]](#page-32-3) [\[SWS\\_LOG\\_00032\]](#page-33-2) [\[SWS\\_LOG\\_00033\]](#page-33-3) [\[SWS\\_LOG\\_00034\]](#page-34-2) [\[SWS\\_LOG\\_00035\]](#page-34-3) [\[SWS\\_LOG\\_00036\]](#page-35-2) [\[SWS\\_LOG\\_00037\]](#page-35-3) [\[SWS\\_LOG\\_00053\]](#page-45-1) [\[SWS\\_LOG\\_00054\]](#page-45-2) [\[SWS\\_LOG\\_00055\]](#page-46-0) [\[SWS\\_LOG\\_00056\]](#page-46-1) [\[SWS\\_LOG\\_00057\]](#page-46-2) [\[SWS\\_LOG\\_00058\]](#page-47-0) [\[SWS\\_LOG\\_00059\]](#page-47-1) [\[SWS\\_LOG\\_00060\]](#page-47-2) [\[SWS\\_LOG\\_00061\]](#page-48-1) [\[SWS\\_LOG\\_00062\]](#page-48-2) [\[SWS\\_LOG\\_00063\]](#page-49-0) [\[SWS\\_LOG\\_00108\]](#page-24-5) [\[SWS\\_LOG\\_00109\]](#page-25-3) [\[SWS\\_LOG\\_00110\]](#page-25-4) [\[SWS\\_LOG\\_00111\]](#page-25-5) [\[SWS\\_LOG\\_00112\]](#page-26-3) [\[SWS\\_LOG\\_00113\]](#page-26-4) [\[SWS\\_LOG\\_00114\]](#page-26-5) [\[SWS\\_LOG\\_00115\]](#page-27-2) [\[SWS\\_LOG\\_00116\]](#page-27-3) [\[SWS\\_LOG\\_00120\]](#page-20-4)

[\[SWS\\_LOG\\_00003\]](#page-15-3) [\[SWS\\_LOG\\_00004\]](#page-16-1)

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00004\]](#page-16-1)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_LOG\\_00008\]](#page-19-1) [\[SWS\\_LOG\\_00009\]](#page-19-2) [\[SWS\\_LOG\\_00010\]](#page-19-3) [\[SWS\\_LOG\\_00011\]](#page-19-4) [\[SWS\\_LOG\\_00012\]](#page-19-5) [\[SWS\\_LOG\\_00013\]](#page-19-6) [\[SWS\\_LOG\\_00018\]](#page-24-6) [\[SWS\\_LOG\\_00039\]](#page-41-2) [\[SWS\\_LOG\\_00040\]](#page-41-3) [\[SWS\\_LOG\\_00041\]](#page-41-4) [\[SWS\\_LOG\\_00042\]](#page-42-0) [\[SWS\\_LOG\\_00043\]](#page-42-1) [\[SWS\\_LOG\\_00044\]](#page-42-2) [\[SWS\\_LOG\\_00045\]](#page-43-0) [\[SWS\\_LOG\\_00046\]](#page-43-1) [\[SWS\\_LOG\\_00047\]](#page-43-2) [\[SWS\\_LOG\\_00048\]](#page-44-0) [\[SWS\\_LOG\\_00049\]](#page-44-1) [\[SWS\\_LOG\\_00050\]](#page-44-2) [\[SWS\\_LOG\\_00064\]](#page-50-2) [\[SWS\\_LOG\\_00065\]](#page-51-3) [\[SWS\\_LOG\\_00066\]](#page-51-4) [\[SWS\\_LOG\\_00067\]](#page-51-5) [\[SWS\\_LOG\\_00068\]](#page-52-2)

[\[SWS\\_LOG\\_00005\]](#page-16-2) [\[SWS\\_LOG\\_00006\]](#page-16-3) [\[SWS\\_LOG\\_00021\]](#page-28-4) [\[SWS\\_LOG\\_00097\]](#page-37-2) [\[SWS\\_LOG\\_00098\]](#page-39-0) [\[SWS\\_LOG\\_00100\]](#page-37-3) [\[SWS\\_LOG\\_00101\]](#page-39-1) [\[SWS\\_LOG\\_00103\]](#page-37-4) [\[SWS\\_LOG\\_00104\]](#page-38-0) [\[SWS\\_LOG\\_00105\]](#page-38-1) [\[SWS\\_LOG\\_00106\]](#page-38-2) [\[SWS\\_LOG\\_00107\]](#page-39-2)

[\[SWS\\_LOG\\_00069\]](#page-52-3)

[\[SWS\\_LOG\\_00019\]](#page-24-7)

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

**Requirement Description Satisfied by**

Information.

Information.

targets.

<span id="page-10-0"></span>**[RS\_LT\_00052]** Early logging. [\[SWS\\_LOG\\_00001\]](#page-15-4)

<span id="page-10-2"></span>**[RS\_LT\_00049]** Providing Logging

<span id="page-10-1"></span>**[RS\_LT\_00050]** Grouping of Logging

<span id="page-10-3"></span>**[RS\_LT\_00051]** Logging Information

11 of 57

<span id="page-11-0"></span>**7 Functional specification**

The following functionalities are provided:

file system.

chapter [7.3\)](#page-20-0)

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

3) Automatic timestamping of [Log message](#page-5-13)s (see chapter [7.4\)](#page-21-0)

4) Log and trace network bandwith limitation (see chapter [7.5\)](#page-23-0)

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

12 of 57

• The default log level, if not set through the manifest a default predifiend value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-5-9) actual implementation, i.e. [Logging back-end](#page-5-11), the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-5-14) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [logTraceProcessId](#page-56-0) in the [Process](#page-56-1) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-5-14) process, meaning if the same [Application process](#page-5-14) is started multiple times it shall have an own ID

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [logTraceProcessDesc](#page-56-2) in the [Process](#page-56-1) is an optional setting that allows to describe the [logTraceProcessId](#page-56-0) as descriptive text.

The [Log severity level](#page-5-16) represents the severity of the log messages. Severity levels are defined in chapter [7.2.](#page-17-0) [logTraceDefaultLogLevel](#page-56-3) in the [Process](#page-56-1) defines

Each initiated log message is qualified with such a severity level. The default [Log](#page-5-16) [severity level](#page-5-16) is set through the application configuration per [Application](#page-5-14) [process](#page-5-14). The [Log severity level](#page-5-16) acts as a reporting filter. Only log messages

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

the initial log reporting level for the application instance.

• Context ID

<span id="page-12-0"></span>**7.1.1 Application ID**

set

message.

per instance.

<span id="page-12-1"></span>**7.1.2 Application Description**

<span id="page-12-2"></span>**7.1.3 Default Log Level**

**Note**:

13 of 57

• Context description

having a higher or the same severity will be processed by the [Logging framework](#page-5-9),

The default [Log severity level](#page-5-16) is the initially configured log reporting level for a

The [Application process](#page-5-14) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying back-end. E.g. remotely via a [Logging client](#page-5-6) for example [DLT](#page-5-8) Viewer. The same applies for the

The design rationale for providing a initial default [Log severity level](#page-5-16) application wide against having per context default [Log severity level](#page-5-16)s is the following:

Depending on the [Logging framework](#page-5-9) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-5-13) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsbile to populate this information in the application execution manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [logTraceLogMode](#page-56-4) is equivalent to the log mode described here, for more information see [\[3\]](#page-6-4). [logTraceLogMode](#page-56-4) in the

• It simplifies the API usage. Otherwise the user will have to define a context default

certain [Application process](#page-5-14), though it can be overriden per context.

[Log severity level](#page-5-16) for each group before using the API.

• The context separation of [Log message](#page-5-13)s is possible during runtime.

[Process](#page-56-1) defines the destination to which the log messages will be forwarded.

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

while the others are ignored.

context reporting level.

<span id="page-13-0"></span>**7.1.4 Log Mode**

14 of 57

**Figure 7.1: Log mode**

As shown in the diagram, once the log mode is set to use the [Logging back-end](#page-5-11) the configuration is of that back-end is centralized in the [Machine](#page-55-0) manifest configuration. For example, the [Logging back-end](#page-5-11) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-55-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-5-13)s is configured with the [EthernetNetworkConfiguration](#page-54-2) that is aggregated by the [LogAndTra-](#page-54-1)

In case the log mode is set to log to a file, a destination directory path needs to be provided. [logTraceFilePath](#page-56-5) in the [Process](#page-56-1) defines the destination file to which the logging information is passed. This option is provided for development, integration

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-5-14). The Context ID is passed as a string value. Depending on the actual implementation of the [Logging back-end](#page-5-11), the length of the Context ID might be limited. Context ID is unique in the scope of an [Application](#page-5-14) [process](#page-5-14) and as such the developer is responsible for assigning it and this information is not modeled in the manifest. There is no need for uniqueness of Context IDs

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

[ceInstantiation](#page-54-1) in the role [networkConfiguration](#page-54-3).

and prototyping purposes and is not suitable for production.

<span id="page-14-0"></span>**7.1.4.1 Log File Path**

<span id="page-14-1"></span>**7.1.5 Context ID**

15 of 57

across multiple different [Application process](#page-5-14)es as the Application ID will be the

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-5-14)es and therefore are running within the [Appli](#page-5-14)[cation process](#page-5-14)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-5-14). In order to distinguish the internal library logs from the [Application process](#page-5-14) logs or from other library logs within same process, each library might need to reserve its own Context IDs system wide –

Since the length of the Context ID can be quite short an additional descriptive text must be provided. This Context description is passed as a string. The maximum length of

Before the logging information can be processed, the [Logging framework](#page-5-9) needs to be initialized. In order to initialize the [Logging framework](#page-5-9), the mandatory information needs to be provided to the [Logging framework](#page-5-9). The essential information for the [Logging framework](#page-5-9) is extracted from the application execution manifest and

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

From the [Application process](#page-5-14)' perspective, the [Logging framework](#page-5-9) is intialized and a logger instance is created when an [Application process](#page-5-14) decides to register a logging context. These contexts are used to logically cluster logging infor-

**[SWS\_LOG\_00001]** d All messages logged before the initialization of the [Logging](#page-5-9) [framework](#page-5-9) is done shall be stored inside a FIFO-buffer with a limited size, i.e the oldest entries are discarded if the buffer is exceeded. The size of the buffer is an

<span id="page-15-2"></span>**[SWS\_LOG\_00002]** d In case of any errors occurring inside the [Logging framework](#page-5-9) or underlying system, it is intended to not bother the [Application process](#page-5-14) and silently discard the function calls. For this purpose, the relevant interfaces neither

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

at least when it shall be used by more than one [Application process](#page-5-14).

the Context description is implementation dependent.

<span id="page-15-1"></span>**7.1.7 Initialization of the Logging framework**

the AUTOSAR Meta-Model as described above.

system or the communication bus.

implementation detail. c*[\(RS\\_LT\\_00052\)](#page-10-0)*

<span id="page-15-3"></span>specify return values nor throw exceptions. c*[\(RS\\_LT\\_00003\)](#page-9-1)*

<span id="page-15-4"></span>mation.

16 of 57

differentiator.

<span id="page-15-0"></span>**7.1.6 Context Description**

**Note**:

**[SWS\_LOG\_00003]** d Before [Log message](#page-5-13)s can be processed, the CreateLogger() function needs to be called. The first call of the function initializes the [Logging](#page-5-9) [framework](#page-5-9) for the application and creates a valid logging context. c*[\(RS\\_LT\\_00047\)](#page-9-2)*

<span id="page-16-1"></span>**[SWS\_LOG\_00004]** d The application execution manifest should provide the following

- The directory path (only necessary if LogMode::kFile is given as log mode)

Depending on the [Logging framework](#page-5-9) implementation not all of the features might

<span id="page-16-2"></span>**[SWS\_LOG\_00005]** d The function CreateLogger() shall create a logger context instance internally inside the [Logging framework](#page-5-9) and return it as reference to the using application. Before a [Log message](#page-5-13) can be processed, at least one logger con-

This strong ownership relationship of contexts to the [Logging framework](#page-5-9) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging back-end](#page-5-11), its lifetime must be ensured

<span id="page-16-3"></span>**[SWS\_LOG\_00006]** d By calling CreateLogger(), the following parameters need to

- The [Log severity level](#page-5-16) (as an optional parameter, defaults to

<span id="page-16-0"></span>**[SWS\_LOG\_00007]** d [Application process](#page-5-14)es should be able to check if a desired [Log severity level](#page-5-16) is configured through the function IsLogEnabled(). This mechanism conserves CPU and memory resources that are used during preparation of logging information, as this logging information is filtered by the [Logging framework](#page-5-9)

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

information for the [Logging framework](#page-5-9) to be initialized:

be supported, hence not all of the properties will be used.

- A unique application ID

c*[\(RS\\_LT\\_00047,](#page-9-2) [RS\\_LT\\_00048\)](#page-9-3)*

text shall be available. c*[\(RS\\_LT\\_00050\)](#page-10-1)*

until the end of the [Application process](#page-5-14).

- The log mode

**Note:**

**Note:**

be provided:

c*[\(RS\\_LT\\_00050\)](#page-10-1)*

17 of 57

- The context ID

- The context description

LogLevel::kWarn)

later on. c*[\(RS\\_LT\\_00045\)](#page-9-4)*

- An application description

- The default [Log severity level](#page-5-16)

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

[I](#page-5-17)t is highly advised NOT to hold global LogStream objects in multi-threaded [Appli-](#page-5-17)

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

**Note**:

19 of 57

**Store LogStream objects in a variable**:

[cation](#page-5-17)s, because then concurrent access protection will no longer be covered by the

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

**New line**: Because of convenience purposes the [Logging framework](#page-5-9) automatically

**[SWS\_LOG\_00008]** d To initiate a [Log message](#page-5-13) with the Log level Fatal, the API LogFatal() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-2"></span>**[SWS\_LOG\_00009]** d To initiate a [Log message](#page-5-13) with the Log level Error, the API LogError() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-3"></span>**[SWS\_LOG\_00010]** d To initiate a [Log message](#page-5-13) with the Log level Warning, the API LogWarn() shall be called. This API returns a LogStream object that has to be used

**[SWS\_LOG\_00011]** d To initiate a [Log message](#page-5-13) with the Log level Info, the API LogInfo() shall be called. This API returns a LogStream object that has to be used

<span id="page-19-5"></span>**[SWS\_LOG\_00012]** d To initiate a [Log message](#page-5-13) with the Log level Debug, the API LogDebug() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-6"></span>**[SWS\_LOG\_00013]** d To initiate a [Log message](#page-5-13) with the Log level Verbose, the API LogVerbose() shall be called. This API returns a LogStream object that has to be used by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-19-0"></span>**[SWS\_LOG\_00014]** d To log raw data by providing a buffer, the API RawBuffer()

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-19-4"></span>by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

by passing arguments via the insert stream operator "<<". c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

ior. This applies for the whole [Logging API](#page-5-12).

<span id="page-19-1"></span>appends a newline to the [Log message](#page-5-13).

shall be called. c*[\(RS\\_LT\\_00044\)](#page-9-5)*

20 of 57

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

[Logging API](#page-5-12).

**Usage examples**:

<sup>3</sup> // the block is was created

<sup>8</sup> localLogInfo.Flush();

<span id="page-20-0"></span>**7.3 Conversion Functions**

format instead of decimal format.

<span id="page-20-1"></span>*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-20-3"></span>*[\(RS\\_LT\\_00046\)](#page-9-6)*

21 of 57

numbers into the hexadecimal or binary system.

Sometimes it makes sense to represent integer numbers in hexadecimal or binary

For this purpose, the following functions are defined to convert provided decimal

<span id="page-20-4"></span>**[SWS\_LOG\_00120]** d Dedicated conversion functions are provided for conversion of positive decimal numbers into a string with hexadecimal or binary representation. c

**[SWS\_LOG\_00015]** d Dedicated conversion functions are provided for conversion of decimal numbers into a string with hexadecimal or binary representation, where the

<span id="page-20-2"></span>**[SWS\_LOG\_00016]** d Function HexFormat() shall provide functionality to convert an integer decimal number into a string with hexadecimal representation. c

**[SWS\_LOG\_00017]** d Function BinFormat() shall provide functionality to convert an integer decimal number into a string with binary representation. c*[\(RS\\_LT\\_00046\)](#page-9-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

most significant bit shall be set to '1' for negative numbers. c*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-21-0"></span>**7.4 Log and Trace Timestamp**

which is bus agnostic.

information).

The [Log and Trace](#page-5-2) information is transmitted by means of the [LT protocol](#page-5-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[4\]](#page-6-5) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-5-7) [Cluster](#page-5-7). The now() method is used by the [Adaptive Application](#page-5-3)s in order to

According to the requirement [TPS\_MANI\_03162], the referece time base is derived

**[SWS\_LOG\_00082]** d [Log and Trace](#page-5-2) shall have accesss to a synchronized time base. The attribute [timeBaseResource](#page-54-4) in [LogAndTraceInstantiation](#page-54-1) shall be

<span id="page-21-2"></span>**[SWS\_LOG\_00083]** d In case there is no time base resource referenced by the [Log](#page-5-2) [and Trace](#page-5-2) module in the manifest configuration, no timestamp information shall be

<span id="page-21-3"></span>**[SWS\_LOG\_00091]** d When the CreateLogger() function is called for the first time in a process, [Log and Trace](#page-5-2) shall send a message indicating whether the used time

<span id="page-21-4"></span>**[SWS\_LOG\_00092]** d If the referenced time base changes, [Log and Trace](#page-5-2) shall

• loses synchronicity (i.e. there is an interruption on the network communication)

[Log and Trace](#page-5-2) shall inform via a trace message of such loss of synchronicity. c

[Log and Trace](#page-5-2) shall inform via a trace message that the time base has been updated and it shall provide the delta value (i.e. the difference between the updated time base and the previous time base). A signed data type shall be used to indicate if the leap jump has been done into the past (a negative value) or into the future (positive

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

• it is updated presenting a leap jump (either to the future or to the past)

base is a local time base or a globally synchronized time base. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

<span id="page-21-5"></span>provide a trace message informing about this change. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

retrieve the current time from the TS (refer to [\[5\]](#page-6-6) for more information).

<span id="page-21-1"></span>from the machine manifest [timeBaseResource](#page-54-4).

used to identify the time base. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

**[SWS\_LOG\_00093]** d If the referenced time base:

**[SWS\_LOG\_00094]** d If the referenced time base:

• is a globally synchronized time base

• is a globally synchronized time base

transmitted. c*[\(RS\\_LT\\_00017\)](#page-9-7)*

<span id="page-21-6"></span>*[\(RS\\_LT\\_00017\)](#page-9-7)*

value). c*[\(RS\\_LT\\_00017\)](#page-9-7)*

22 of 57

At the moment there is no standardized format for the trace messages. Therefore, it

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

should be considered that there are implementation specific messages.

**Note:**

23 of 57

<span id="page-23-0"></span>**7.5 Log and Trace Network Bandwith Limitation**

lost. c*[\(RS\\_LT\\_00030\)](#page-9-8)*

24 of 57

of the total possible bandwidth of the network bus. c*[\(RS\\_LT\\_00030\)](#page-9-8)*

<span id="page-23-1"></span>**[SWS\_LOG\_00090]** d The bandwith consumption, effectively the speed at which the [Log message](#page-5-13)s are being sent on the network bus shall not be higher than 60 percent

<span id="page-23-2"></span>**[SWS\_LOG\_00095]** d When [Log and Trace](#page-5-2) receives a high load of trace information, generated at the same time, from multiple [Adaptive Application](#page-5-3)s, it shall buffer this data internally so it can be sent continuously and so that no information is

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-6"></span>**[SWS\_LOG\_00018]** d The enum ara::log::LogLevel is defined in Table [8.1.](#page-24-8) c

kError= 2 Error with impact to correct functionality. kWarn= 3 Warning if correct behavior cannot be ensured. kInfo= 4 Informational, high level understanding. kDebug= 5 Detailed information for programmers.

kVerbose= 6 Extra-verbose debug messages.

**Table 8.1: enum ara::log::LogLevel**

<span id="page-24-7"></span>**[SWS\_LOG\_00019]** d The enum ara::log::LogMode is defined in Table [8.2.](#page-24-9) c

kConsole= 0x04 Forward to console output.

*Notes:* In order to combine flags, at least the OR and AND operators needs to be provided for this type. **Table 8.2: enum ara::log::LogMode**

<span id="page-24-5"></span>**[SWS\_LOG\_00108]** d The struct ara::log::LogHex8 is defined in Table [8.3.](#page-25-6) c

— AUTOSAR CONFIDENTIAL —

In order to combine flags, at least the OR and AND operators needs to be provided for this type.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

kRemote= 0x01 Send remotely. kFile= 0x02 Save to file.

*Description:* Log mode. Flags, used to configure the sink for log messages.

kOff= 0 No logging. kFatal= 1 Fatal error.

<span id="page-24-1"></span>**8.1 Type definitions**

<span id="page-24-8"></span>*Kind:* enum

*Header file:* #include "ara/log/common.h" *Description:* List of possible severity levels .

*Header file:* #include "ara/log/common.h"

<span id="page-24-2"></span>**8.1.1 LogLevel**

*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-24-3"></span>**8.1.2 LogMode**

*[\(RS\\_LT\\_00051\)](#page-10-3)*

<span id="page-24-4"></span>**8.1.3 LogHex8**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

25 of 57

*Values:*

<span id="page-24-9"></span>*Kind:* enum

*Values:*

<span id="page-25-6"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

<span id="page-25-0"></span>**8.1.4 LogHex16**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-25-1"></span>**8.1.5 LogHex32**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-25-2"></span>**8.1.6 LogHex64**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

26 of 57

<span id="page-25-8"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

*Location:* ara/log/logging.h

<span id="page-25-7"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

*Location:* ara/log/logging.h

*Location:* ara/log/logging.h

*Public fields:* uint8\_t value –

*Description:* Represents a 8 bit hexadecimal value data type .

*Public fields:* uint16\_t value –

*Description:* Represents a 16 bit hexadecimal value data type .

*Public fields:* uint32\_t value –

*Description:* Represents a 32 bit hexadecimal value data type .

**Table 8.3: struct ara::log::LogHex8**

<span id="page-25-3"></span>**[SWS\_LOG\_00109]** d The struct ara::log::LogHex16 is defined in Table [8.4.](#page-25-7) c

**Table 8.4: struct ara::log::LogHex16**

<span id="page-25-4"></span>**[SWS\_LOG\_00110]** d The struct ara::log::LogHex32 is defined in Table [8.5.](#page-25-8) c

**Table 8.5: struct ara::log::LogHex32**

<span id="page-25-5"></span>**[SWS\_LOG\_00111]** d The struct ara::log::LogHex64 is defined in Table [8.6.](#page-26-6) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-26-6"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

<span id="page-26-0"></span>**8.1.7 LogBin8**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-26-1"></span>**8.1.8 LogBin16**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-26-2"></span>**8.1.9 LogBin32**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

27 of 57

<span id="page-26-8"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

*Location:* ara/log/logging.h

<span id="page-26-7"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

*Location:* ara/log/logging.h

*Location:* ara/log/logging.h

*Public fields:* uint64\_t value –

*Description:* Represents a 64 bit hexadecimal value data type .

*Public fields:* uint8\_t value –

*Public fields:* uint16\_t value –

*Description:* Represents a 16 bit binary data type .

*Description:* Represents a 8 bit binary data type .

**Table 8.6: struct ara::log::LogHex64**

<span id="page-26-3"></span>**[SWS\_LOG\_00112]** d The struct ara::log::LogBin8 is defined in Table [8.7.](#page-26-7) c

**Table 8.7: struct ara::log::LogBin8**

<span id="page-26-4"></span>**[SWS\_LOG\_00113]** d The struct ara::log::LogBin16 is defined in Table [8.8.](#page-26-8) c

**Table 8.8: struct ara::log::LogBin16**

<span id="page-26-5"></span>**[SWS\_LOG\_00114]** d The struct ara::log::LogBin32 is defined in Table [8.9.](#page-27-4) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-27-4"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

<span id="page-27-0"></span>**8.1.10 LogBin64**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-27-5"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

<span id="page-27-1"></span>**8.1.11 LogRawBuffer**

<span id="page-27-6"></span>*Kind:* struct *Protection:* Public

*Protected fields:* None *Private fields:* None

*Location:* ara/log/logging.h

*[\(RS\\_LT\\_00046\)](#page-9-6)*

28 of 57

*Location:* ara/log/logging.h

*Location:* ara/log/logging.h

*Public fields:* uint32\_t value –

*Public fields:* uint64\_t value –

void const \* buffer – *Public fields:*

*Description:* Represents a raw data buffer of a limited size.

*Description:* Represents a 64 bit binary data type .

**Table 8.9: struct ara::log::LogBin32**

<span id="page-27-2"></span>**[SWS\_LOG\_00115]** d The struct ara::log::LogBin64 is defined in Table [8.10.](#page-27-5) c

**Table 8.10: struct ara::log::LogBin64**

<span id="page-27-3"></span>**[SWS\_LOG\_00116]** d The struct ara::log::LogRawBuffer is defined in Table [8.11.](#page-27-6) c

**Table 8.11: struct ara::log::LogRawBuffer**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

uint16\_t size –

*Description:* Represents a 32 bit binary data type .

<span id="page-28-0"></span>**8.2 Function definitions**

<span id="page-28-4"></span>**[SWS\_LOG\_00021]** d The function ara::log::CreateLogger is defined in Table [8.12.](#page-28-5) c

<span id="page-28-5"></span>*Symbol:* ara::log::CreateLogger(ara::core::StringView ctxId, ara::core::StringView ctxDescription, Log

*Syntax:* Logger& CreateLogger (ara::core::StringView ctxId, ara::core::String View ctxDescription, LogLevel appDefLogLevel=kWarn);

ctxDescription The description of the provided context ID.

appDefLogLevel The default log level, set to Warning severity if not

framework

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

explicitly specified.

Logger object. Ownership stays within the Logging

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework. **Table 8.12: function ara::log::CreateLogger**

<span id="page-28-3"></span>**[SWS\_LOG\_00022]** d The function ara::log::HexFormat is defined in Table [8.13.](#page-28-6) c

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

**Table 8.13: function ara::log::HexFormat**

— AUTOSAR CONFIDENTIAL —

Level appDefLogLevel=kWarn)

<span id="page-28-1"></span>**8.2.1 CreateLogger**

*Kind:* function

*Thread Safety:* reentrant

<span id="page-28-2"></span>**8.2.2 HexFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint8 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

29 of 57

*Header file:* #include "ara/log/logging.h"

<span id="page-28-6"></span>*Symbol:* ara::log::HexFormat(uint8\_t value)

*Syntax:* LogHex8 HexFormat (uint8\_t value) noexcept;

*Scope:* namespace ara::log

*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Parameters (in):*

<span id="page-29-3"></span>**[SWS\_LOG\_00023]** d The function ara::log::HexFormat is defined in Table [8.14.](#page-29-6) c

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex8 LogHex8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement. **Table 8.14: function ara::log::HexFormat**

<span id="page-29-4"></span>**[SWS\_LOG\_00024]** d The function ara::log::HexFormat is defined in Table [8.15.](#page-29-7) c

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

**Table 8.15: function ara::log::HexFormat**

<span id="page-29-5"></span>**[SWS\_LOG\_00025]** d The function ara::log::HexFormat is defined in Table [8.16.](#page-30-4) c

— AUTOSAR CONFIDENTIAL —

number system.

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-29-0"></span>**8.2.3 HexFormat (int8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-29-1"></span>**8.2.4 HexFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-29-2"></span>**8.2.5 HexFormat (int16)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

30 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint16 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

<span id="page-29-7"></span>*Symbol:* ara::log::HexFormat(uint16\_t value)

*Syntax:* LogHex16 HexFormat (uint16\_t value) noexcept;

*Description:* Conversion of a int8 into a hexadecimal value.

<span id="page-29-6"></span>*Symbol:* ara::log::HexFormat(int8\_t value)

*Syntax:* LogHex8 HexFormat (int8\_t value) noexcept;

*[\(RS\\_LT\\_00046\)](#page-9-6)*

<span id="page-30-4"></span>*Symbol:* ara::log::HexFormat(int16\_t value)

*Syntax:* LogHex16 HexFormat (int16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex16 LogHex16 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement. **Table 8.16: function ara::log::HexFormat**

<span id="page-30-2"></span>**[SWS\_LOG\_00026]** d The function ara::log::HexFormat is defined in Table [8.17.](#page-30-5) c

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

**Table 8.17: function ara::log::HexFormat**

<span id="page-30-3"></span>**[SWS\_LOG\_00027]** d The function ara::log::HexFormat is defined in Table [8.18.](#page-31-4) c

— AUTOSAR CONFIDENTIAL —

number system.

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-30-0"></span>**8.2.6 HexFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-30-1"></span>**8.2.7 HexFormat (int32)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

31 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint32 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

<span id="page-30-5"></span>*Symbol:* ara::log::HexFormat(uint32\_t value)

*Syntax:* LogHex32 HexFormat (uint32\_t value) noexcept;

*Description:* Conversion of a int16 into a hexadecimal value.

<span id="page-31-4"></span>*Symbol:* ara::log::HexFormat(int32\_t value)

*Syntax:* LogHex32 HexFormat (int32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex32 LogHex32 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement. **Table 8.18: function ara::log::HexFormat**

<span id="page-31-2"></span>**[SWS\_LOG\_00028]** d The function ara::log::HexFormat is defined in Table [8.19.](#page-31-5) c

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

**Table 8.19: function ara::log::HexFormat**

<span id="page-31-3"></span>**[SWS\_LOG\_00029]** d The function ara::log::HexFormat is defined in Table [8.20.](#page-32-4) c

— AUTOSAR CONFIDENTIAL —

number system.

number system.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-31-0"></span>**8.2.8 HexFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-31-1"></span>**8.2.9 HexFormat (int64)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

32 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint64 into a hexadecimal value. *Notes:* Logs decimal numbers in hexadecimal format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

<span id="page-31-5"></span>*Symbol:* ara::log::HexFormat(uint64\_t value)

*Syntax:* LogHex64 HexFormat (uint64\_t value) noexcept;

*Description:* Conversion of a int32 into a hexadecimal value.

<span id="page-32-4"></span>*Symbol:* ara::log::HexFormat(int64\_t value)

*Syntax:* LogHex64 HexFormat (int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into hexadecimal

*Return value:* LogHex64 LogHex64 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement. **Table 8.20: function ara::log::HexFormat**

<span id="page-32-2"></span>**[SWS\_LOG\_00030]** d The function ara::log::BinFormat is defined in Table [8.21.](#page-32-5) c

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

**Table 8.21: function ara::log::BinFormat**

<span id="page-32-3"></span>**[SWS\_LOG\_00031]** d The function ara::log::BinFormat is defined in Table [8.22.](#page-33-4) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

number system.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-32-0"></span>**8.2.10 BinFormat (uint8)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-32-1"></span>**8.2.11 BinFormat (int8)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

33 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint8 into a binary value. *Notes:* Logs decimal numbers in binary format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

<span id="page-32-5"></span>*Symbol:* ara::log::BinFormat(uint8\_t value)

*Syntax:* LogBin8 BinFormat (uint8\_t value) noexcept;

*Description:* Conversion of a int64 into a hexadecimal value.

<span id="page-33-4"></span>*Symbol:* ara::log::BinFormat(int8\_t value)

*Syntax:* LogBin8 BinFormat (int8\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin8 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

**Table 8.22: function ara::log::BinFormat**

<span id="page-33-2"></span>**[SWS\_LOG\_00032]** d The function ara::log::BinFormat is defined in Table [8.23.](#page-33-5) c

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

**Table 8.23: function ara::log::BinFormat**

<span id="page-33-3"></span>**[SWS\_LOG\_00033]** d The function ara::log::BinFormat is defined in Table [8.24.](#page-34-4) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-33-0"></span>**8.2.12 BinFormat (uint16)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-33-1"></span>**8.2.13 BinFormat (int16)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

34 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint16 into a binary value. *Notes:* Logs decimal numbers in binary format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int8 into a binary value.

<span id="page-33-5"></span>*Symbol:* ara::log::BinFormat(uint16\_t value)

*Syntax:* LogBin16 BinFormat (uint16\_t value) noexcept;

<span id="page-34-4"></span>*Symbol:* ara::log::BinFormat(int16\_t value)

*Syntax:* LogBin16 BinFormat (int16\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin16 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

**Table 8.24: function ara::log::BinFormat**

<span id="page-34-2"></span>**[SWS\_LOG\_00034]** d The function ara::log::BinFormat is defined in Table [8.25.](#page-34-5) c

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

**Table 8.25: function ara::log::BinFormat**

<span id="page-34-3"></span>**[SWS\_LOG\_00035]** d The function ara::log::BinFormat is defined in Table [8.26.](#page-35-4) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-34-0"></span>**8.2.14 BinFormat (uint32)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-34-1"></span>**8.2.15 BinFormat (int32)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

35 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint32 into a binary value. *Notes:* Logs decimal numbers in binary format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int16 into a binary value.

<span id="page-34-5"></span>*Symbol:* ara::log::BinFormat(uint32\_t value)

*Syntax:* LogBin32 BinFormat (uint32\_t value) noexcept;

<span id="page-35-4"></span>*Symbol:* ara::log::BinFormat(int32\_t value)

*Syntax:* LogBin32 BinFormat (int32\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin32 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

**Table 8.26: function ara::log::BinFormat**

<span id="page-35-2"></span>**[SWS\_LOG\_00036]** d The function ara::log::BinFormat is defined in Table [8.27.](#page-35-5) c

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

**Table 8.27: function ara::log::BinFormat**

<span id="page-35-3"></span>**[SWS\_LOG\_00037]** d The function ara::log::BinFormat is defined in Table [8.28.](#page-36-2) c

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-0"></span>**8.2.16 BinFormat (uint64)**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-35-1"></span>**8.2.17 BinFormat (int64)**

*[\(RS\\_LT\\_00046\)](#page-9-6)*

36 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a uint64 into a binary value. *Notes:* Logs decimal numbers in binary format.

*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int32 into a binary value.

<span id="page-35-5"></span>*Symbol:* ara::log::BinFormat(uint64\_t value)

*Syntax:* LogBin64 BinFormat (uint64\_t value) noexcept;

<span id="page-36-2"></span>*Symbol:* ara::log::BinFormat(int64\_t value)

*Syntax:* LogBin64 BinFormat (int64\_t value) noexcept;

*Parameters (in):* value Decimal number to be converted into a binary value. *Return value:* LogBin64 LogBin8 type that has a built-in stream handler.

*Notes:* Logs decimal numbers in binary format. Negatives are represented in 2's complement.

**Table 8.28: function ara::log::BinFormat**

<span id="page-36-1"></span>**[SWS\_LOG\_00038]** d The function ara::log::RawBuffer is defined in Table [8.29.](#page-36-3) c

*Syntax:* template <typename T, typename std::enable\_if<!std::is\_pointer< T

*Return value:* LogRawBuffer LogRawBuffer type that has a built-in stream

*Notes:* T can take an arbitrary type, though it is not possible to specify a pointer as an argument. In this

**Table 8.29: function ara::log::RawBuffer**

— AUTOSAR CONFIDENTIAL —

constexpr LogRawBuffer RawBuffer (const T &value) noexcept;

handler.

case there is no way to get the size of the buffer specified by the pointer. The maximum size of the provided data that can be processed depends on the underlying back-end implementation.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

>::value, std::nullptr\_t >::type>

*Template param:* T The type of the contents of value. *Parameters (in):* value the value to convert to raw data.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-36-0"></span>**8.2.18 RawBuffer**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

*Header file:* #include "ara/log/logging.h"

*Description:* Logs raw binary data by providing a buffer.

*Scope:* namespace ara::log

*[\(RS\\_LT\\_00044\)](#page-9-5)*

37 of 57

*Scope:* namespace ara::log

*Header file:* #include "ara/log/logging.h"

*Description:* Conversion of a int64 into a binary value.

<span id="page-36-3"></span>*Symbol:* ara::log::RawBuffer(const T &value)

<span id="page-37-0"></span>**8.3 Class definitions**

<span id="page-37-1"></span>**8.3.1 Class LogManager**

<span id="page-37-5"></span>*Kind:* class *Base class:* None

*Syntax:* class LogManager

fined in Table [8.31.](#page-37-6) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

*Description:* Creates a logger, representing a DLT context.

reference.

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

Table [8.32.](#page-38-3) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

38 of 57

*Parameters (in):*

*Header file:* #include "ara/log/logmanager.h"

*[\(RS\\_LT\\_00050\)](#page-10-1)*

is responsible for the logger context object's life time.

The class holding the main logic of the [Logging API](#page-5-12). It handles the registration and deregistration of the [Application process](#page-5-14) against the [Logging back-end](#page-5-11) and

<span id="page-37-2"></span>**[SWS\_LOG\_00097]** d The class ara::log::LogManager is defined in Table [8.30.](#page-37-5) c

*Description:* Class holding the main logic of the logging API. It handles the de-/registration of the application

**Table 8.30: class ara::log::LogManager**

<span id="page-37-3"></span>**[SWS\_LOG\_00100]** d The function ara::log::LogManager::CreateLogContext is de-

<span id="page-37-6"></span>*Symbol:* ara::log::LogManager::CreateLogContext(ara::core::StringView ctxId, ara::core::StringView ctx

*Syntax:* static Logger& CreateLogContext (ara::core::StringView ctxId,

ctxId The context ID.

*Return value:* Logger & Reference to the internal managed instance of a

*Notes:* Does internally track all created contexts and cares for their deregistration. It also checks

**Table 8.31: function ara::log::LogManager::CreateLogContext**

<span id="page-37-4"></span>**[SWS\_LOG\_00103]** d The function ara::log::LogManager::~LogManager is defined in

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

<span id="page-38-3"></span>*Symbol:* ara::log::LogManager::~LogManager()

*Scope:* class ara::log::LogManager *Syntax:* ~LogManager ();

*Header file:* #include "ara/log/logmanager.h"

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

deleting them.

<span id="page-38-4"></span>*Symbol:* ara::log::LogManager::LogManager(const LogManager &)

*Syntax:* LogManager (const LogManager &)=delete;

<span id="page-38-5"></span>*Symbol:* ara::log::LogManager::LogManager(LogManager &&)

*Syntax:* LogManager (LogManager &&)=delete;

deleting them.

<span id="page-38-6"></span>*Symbol:* ara::log::LogManager::operator=(const LogManager &)

*Syntax:* LogManager& operator= (const LogManager &)=delete;

*Description:* The destructor unregisters remaining log contexts and the application before shutting down. **Table 8.32: function ara::log::LogManager::~LogManager**

<span id="page-38-0"></span>**[SWS\_LOG\_00104]** d The function ara::log::LogManager::LogManager is defined in

*Description:* Due to this object's singleton nature the copy/move operators have to be removed by explicitly

**Table 8.33: function ara::log::LogManager::LogManager**

<span id="page-38-1"></span>**[SWS\_LOG\_00105]** d The function ara::log::LogManager::LogManager is defined in

*Description:* Due to this object's singleton nature the copy/move operators have to be removed by explicitly

**Table 8.34: function ara::log::LogManager::LogManager**

<span id="page-38-2"></span>**[SWS\_LOG\_00106]** d The function ara::log::LogManager::operator= is defined in Table

5

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Thread Safety:* reentrant

Table [8.33.](#page-38-4) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Kind:* function

*Thread Safety:* reentrant

Table [8.34.](#page-38-5) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Kind:* function

*Thread Safety:* reentrant

[8.35.](#page-38-6) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Kind:* function

*Thread Safety:* reentrant

39 of 57

*Scope:* class ara::log::LogManager

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

4

*Description:* Due to this object's singleton nature the copy/move operators have to be removed by explicitly

**Table 8.35: function ara::log::LogManager::operator=**

<span id="page-39-2"></span>**[SWS\_LOG\_00107]** d The function ara::log::LogManager::operator= is defined in Table

*Description:* Due to this object's singleton nature the copy/move operators have to be removed by explicitly

**Table 8.36: function ara::log::LogManager::operator=**

<span id="page-39-0"></span>**[SWS\_LOG\_00098]** d The enum ara::log::LogManager::ClientState is defined in Table

**Table 8.37: enum ara::log::LogManager::ClientState**

<span id="page-39-1"></span>**[SWS\_LOG\_00101]** d The function ara::log::LogManager::RemoteClientState is de-

*Description:* Fetches the connection state from the DLT back-end of a possibly available remote client.

**Table 8.38: function ara::log::LogManager::RemoteClientState**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

kUnknown= -1 – kNotConnected –

kConnected –

*Description:* Client state representing the connection state of an external client. .

*Syntax:* ClientState RemoteClientState () const noexcept; *Return value:* ClientState The current client state.

The current client state.

*Header file:* #include "ara/log/logmanager.h"

[8.36.](#page-39-3) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Kind:* function

*Thread Safety:* reentrant

[8.37.](#page-39-4) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Values:*

40 of 57

<span id="page-39-4"></span>*Kind:* enum

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

*Header file:* #include "ara/log/logmanager.h"

<span id="page-39-5"></span>*Symbol:* ara::log::LogManager::RemoteClientState()

fined in Table [8.38.](#page-39-5) c*[\(RS\\_LT\\_00050\)](#page-10-1)*

*Scope:* class ara::log::LogManager

*Header file:* #include "ara/log/logmanager.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

deleting them.

deleting them.

<span id="page-39-3"></span>*Symbol:* ara::log::LogManager::operator=(LogManager &&)

*Syntax:* LogManager& operator= (LogManager &&)=delete;

The class LogStream represents a [Log message](#page-5-13), allowing stream operators to be

Normally [Application process](#page-5-14)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-5-12) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a LogStream object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the Flush() method for further information. Once this temporary object gets out of scope, its destructor takes care that the message buffer is ready to be processed by the Logging framework.

The LogStream class supports natively the formats stated in chapter [8.2,](#page-28-0) it can be easily extended for other derived types by providing a stream operator that makes use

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

[8.40.](#page-41-6) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.41.](#page-42-3) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

42 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

<span id="page-41-5"></span>*Symbol:* ara::log::LogStream::Flush()

*Scope:* class ara::log::LogStream *Syntax:* void Flush () noexcept;

*Header file:* #include "ara/log/logstream.h"

buffer's current contents to the [Logging framework](#page-5-9).

<span id="page-41-6"></span>*Symbol:* ara::log::LogStream::operator«(bool value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-41-1"></span>**8.3.2.3 Built-in operators for natively supported types**

*Syntax:* LogStream& operator« (bool value) noexcept;

*Description:* Sends out the current log buffer and initiates a new message stream.

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

**Note:**

<span id="page-41-2"></span>**[SWS\_LOG\_00039]** d The function ara::log::LogStream::Flush is defined in Table [8.39.](#page-41-5)

**Table 8.39: function ara::log::LogStream::Flush**

Calling Flush() is only necessary if the LogStream object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the Flush() command does not empty the buffer, but it forwards the

<span id="page-41-3"></span>**[SWS\_LOG\_00040]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.40: function ara::log::LogStream::operator«**

<span id="page-41-4"></span>**[SWS\_LOG\_00041]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-42-3"></span>*Symbol:* ara::log::LogStream::operator«(uint8\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-42-4"></span>*Symbol:* ara::log::LogStream::operator«(uint16\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-42-5"></span>*Symbol:* ara::log::LogStream::operator«(uint32\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (uint32\_t value) noexcept;

*Syntax:* LogStream& operator« (uint16\_t value) noexcept;

*Syntax:* LogStream& operator« (uint8\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.41: function ara::log::LogStream::operator«**

<span id="page-42-0"></span>**[SWS\_LOG\_00042]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.42: function ara::log::LogStream::operator«**

<span id="page-42-1"></span>**[SWS\_LOG\_00043]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.43: function ara::log::LogStream::operator«**

<span id="page-42-2"></span>**[SWS\_LOG\_00044]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.42.](#page-42-4) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.43.](#page-42-5) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.44.](#page-43-3) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

43 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

<span id="page-43-3"></span>*Symbol:* ara::log::LogStream::operator«(uint64\_t value)

*Return value:* LogStream & –

<span id="page-43-4"></span>*Symbol:* ara::log::LogStream::operator«(int8\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-43-5"></span>*Symbol:* ara::log::LogStream::operator«(int16\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (int16\_t value) noexcept;

value –

*Syntax:* LogStream& operator« (int8\_t value) noexcept;

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (uint64\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.44: function ara::log::LogStream::operator«**

<span id="page-43-0"></span>**[SWS\_LOG\_00045]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.45: function ara::log::LogStream::operator«**

<span id="page-43-1"></span>**[SWS\_LOG\_00046]** d The function ara::log::LogStream::operator« is defined in Table

**Table 8.46: function ara::log::LogStream::operator«**

<span id="page-43-2"></span>**[SWS\_LOG\_00047]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.45.](#page-43-4) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.46.](#page-43-5) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*DIRECTION NOT DEFINED*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.47.](#page-44-3) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

44 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

<span id="page-44-3"></span>*Symbol:* ara::log::LogStream::operator«(int32\_t value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-44-4"></span>*Symbol:* ara::log::LogStream::operator«(int64\_t value)

*Return value:* LogStream & –

<span id="page-44-5"></span>*Symbol:* ara::log::LogStream::operator«(float value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (float value) noexcept;

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (int64\_t value) noexcept;

*Syntax:* LogStream& operator« (int32\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.47: function ara::log::LogStream::operator«**

<span id="page-44-0"></span>**[SWS\_LOG\_00048]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.48: function ara::log::LogStream::operator«**

<span id="page-44-1"></span>**[SWS\_LOG\_00049]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.49: function ara::log::LogStream::operator«**

<span id="page-44-2"></span>**[SWS\_LOG\_00050]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.48.](#page-44-4) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.49.](#page-44-5) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.50.](#page-45-3) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

45 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

<span id="page-45-3"></span>*Symbol:* ara::log::LogStream::operator«(double value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-45-4"></span>*Symbol:* ara::log::LogStream::operator«(const LogHex8 &value)

*Return value:* LogStream & –

<span id="page-45-0"></span>**8.3.2.4 Built-in operators for conversion types**

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-45-5"></span>*Symbol:* ara::log::LogStream::operator«(const LogHex16 &value)

*Syntax:* LogStream& operator« (const LogHex16 &value) noexcept;

*Syntax:* LogStream& operator« (const LogHex8 &value) noexcept;

*Syntax:* LogStream& operator« (double value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.50: function ara::log::LogStream::operator«**

<span id="page-45-1"></span>**[SWS\_LOG\_00053]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.51: function ara::log::LogStream::operator«**

<span id="page-45-2"></span>**[SWS\_LOG\_00054]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

5

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.51.](#page-45-4) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.52.](#page-45-5) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept

46 of 57

*Scope:* class ara::log::LogStream

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

4

**Table 8.52: function ara::log::LogStream::operator«**

<span id="page-46-0"></span>**[SWS\_LOG\_00055]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.53: function ara::log::LogStream::operator«**

<span id="page-46-1"></span>**[SWS\_LOG\_00056]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.54: function ara::log::LogStream::operator«**

<span id="page-46-2"></span>**[SWS\_LOG\_00057]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

buffer.

buffer.

*Thread Safety:* reentrant

[8.53.](#page-46-3) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.54.](#page-46-4) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.55.](#page-47-3) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

47 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Header file:* #include "ara/log/logstream.h"

*Description:* Appends given value to the internal message buffer.

<span id="page-46-3"></span>*Symbol:* ara::log::LogStream::operator«(const LogHex32 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-46-4"></span>*Symbol:* ara::log::LogStream::operator«(const LogHex64 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (const LogHex64 &value) noexcept;

*Syntax:* LogStream& operator« (const LogHex32 &value) noexcept;

<span id="page-47-3"></span>*Symbol:* ara::log::LogStream::operator«(const LogBin8 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-47-4"></span>*Symbol:* ara::log::LogStream::operator«(const LogBin16 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-47-5"></span>*Symbol:* ara::log::LogStream::operator«(const LogBin32 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

*Syntax:* LogStream& operator« (const LogBin32 &value) noexcept;

*Syntax:* LogStream& operator« (const LogBin16 &value) noexcept;

*Syntax:* LogStream& operator« (const LogBin8 &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.55: function ara::log::LogStream::operator«**

<span id="page-47-0"></span>**[SWS\_LOG\_00058]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.56: function ara::log::LogStream::operator«**

<span id="page-47-1"></span>**[SWS\_LOG\_00059]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value Value to be appended to the internal message

**Table 8.57: function ara::log::LogStream::operator«**

<span id="page-47-2"></span>**[SWS\_LOG\_00060]** d The function ara::log::LogStream::operator« is defined in Table

— AUTOSAR CONFIDENTIAL —

buffer.

buffer.

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.56.](#page-47-4) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.57.](#page-47-5) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.58.](#page-48-3) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

48 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Scope:* class ara::log::LogStream

<span id="page-48-3"></span>*Symbol:* ara::log::LogStream::operator«(const LogBin64 &value)

*Return value:* LogStream & –

*Description:* Appends given value to the internal message buffer.

<span id="page-48-4"></span>*Symbol:* ara::log::LogStream::operator«(const LogRawBuffer &value)

*Syntax:* LogStream& operator« (const LogRawBuffer &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.59: function ara::log::LogStream::operator«**

<span id="page-48-2"></span>**[SWS\_LOG\_00062]** d The function ara::log::LogStream::operator« is defined in Table

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* LogStream& operator« (ara::core::StringView value) noexcept; *Parameters (in):* value Value to be appended to the internal message

*Syntax:* LogStream& operator« (const LogBin64 &value) noexcept;

*Parameters (in):* value Value to be appended to the internal message

**Table 8.58: function ara::log::LogStream::operator«**

<span id="page-48-1"></span>**[SWS\_LOG\_00061]** d The function ara::log::LogStream::operator« is defined in Table

buffer.

buffer.

buffer.

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.59.](#page-48-4) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

[8.60.](#page-48-5) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept

49 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

<span id="page-48-0"></span>**8.3.2.5 Built-in operators for extra types**

*Scope:* class ara::log::LogStream

*Return value:* LogStream & –

*Description:* Appends plain binary data into message buffer.

<span id="page-48-5"></span>*Symbol:* ara::log::LogStream::operator«(ara::core::StringView value)

*Return value:* LogStream & –

*Scope:* class ara::log::LogStream

4

**Table 8.60: function ara::log::LogStream::operator«**

<span id="page-49-0"></span>**[SWS\_LOG\_00063]** d The function ara::log::LogStream::operator« is defined in Table

*Parameters (in):* value LogLevel enum parameter as text to be appended to

**Table 8.61: function ara::log::LogStream::operator«**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

the internal message buffer.

*Thread Safety:* reentrant

[8.61.](#page-49-1) c*[\(RS\\_LT\\_00046\)](#page-9-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

50 of 57

*Scope:* class ara::log::LogStream

*Header file:* #include "ara/log/logstream.h"

*Header file:* #include "ara/log/logstream.h" *Description:* Appends string into message buffer.

<span id="page-49-1"></span>*Symbol:* ara::log::LogStream::operator«(LogLevel value)

*Return value:* LogStream & –

*Syntax:* LogStream& operator« (LogLevel value) noexcept;

*Description:* Appends LogLevel enum parameter as text into message.

The class Logger represents a logger context. The [Logging framework](#page-5-9) defines contexts which can be seen as logger instances within one [Application process](#page-5-14)

A context will be automatically registered against the [Logging back-end](#page-5-11) during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-5-9). This means that the [Application process](#page-5-14) are not

The user is not allowed to create a Logger object by himself. Logger context needs to be created by the provided API call CreateLogger(). This is because the internal LogManager is tracking all created log contexts and does the checking of correct ID

<span id="page-50-2"></span>**[SWS\_LOG\_00064]** d The function ara::log::Logger::LogFatal is defined in Table [8.62.](#page-50-3)

*Description:* Create a LogStream object for FATAL messages. The returned object will accept arguments via

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

object's life time, the object might be assigned to a named variable. **Table 8.62: function ara::log::Logger::LogFatal**

— AUTOSAR CONFIDENTIAL —

class documentation for further details. LogStream object of FATAL severity.

In the normal usage scenario, the object's life time of the created LogStream is scoped within one statement (ends with ; after last passed argument). If one wants to extend the LogStream object's life time, the object might be assigned to a named variable. Refer to the LogStream

one statement (ends with ; after last passed argument). If one wants to extend the LogStream

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* LogStream LogStream object of FATAL severity.

the insert stream operator "«".

<span id="page-50-0"></span>**8.3.3 Class Logger**

or process scope.

1) Context ID

3) Default log level

<span id="page-50-1"></span>**8.3.3.1 Logger::LogFatal**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-50-3"></span>*Symbol:* ara::log::Logger::LogFatal()

*Header file:* #include "ara/log/logger.h"

*Syntax:* LogStream LogFatal () noexcept;

*Scope:* class ara::log::Logger

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

51 of 57

The contexts have the following properties:

supposed to call the Logger constructor themselves.

naming conventions as well as multiple instantiation attempts.

2) Description of the Context ID

<span id="page-51-0"></span>**8.3.3.2 Logger::LogError**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-51-1"></span>**8.3.3.3 Logger::LogWarn**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-51-2"></span>**8.3.3.4 Logger::LogInfo**

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

52 of 57

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-51-6"></span>*Symbol:* ara::log::Logger::LogError()

*Header file:* #include "ara/log/logger.h"

<span id="page-51-7"></span>*Symbol:* ara::log::Logger::LogWarn()

*Header file:* #include "ara/log/logger.h"

*Syntax:* LogStream LogWarn () noexcept;

*Description:* Create a LogStream object for WARN messages.

*Scope:* class ara::log::Logger

*Syntax:* LogStream LogError () noexcept;

*Description:* Create a LogStream object for ERROR messages.

*Scope:* class ara::log::Logger

c*[\(RS\\_LT\\_00049\)](#page-10-2)*

<span id="page-51-3"></span>**[SWS\_LOG\_00065]** d The function ara::log::Logger::LogError is defined in Table [8.63.](#page-51-6)

*Return value:* LogStream LogStream object of ERROR severity

LogStream object of ERROR severity LogFatal()

*Return value:* LogStream LogStream object of WARN severity

LogStream object of WARN severity LogFatal()

**Table 8.63: function ara::log::Logger::LogError**

<span id="page-51-4"></span>**[SWS\_LOG\_00066]** d The function ara::log::Logger::LogWarn is defined in Table [8.64.](#page-51-7)

**Table 8.64: function ara::log::Logger::LogWarn**

<span id="page-51-5"></span>**[SWS\_LOG\_00067]** d The function ara::log::Logger::LogInfo is defined in Table [8.65.](#page-52-4)

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

<span id="page-52-4"></span>*Symbol:* ara::log::Logger::LogInfo()

*Header file:* #include "ara/log/logger.h"

<span id="page-52-5"></span>*Symbol:* ara::log::Logger::LogDebug()

*Syntax:* LogStream LogDebug () noexcept;

*Description:* Create a LogStream object for DEBUG messages.

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

<span id="page-52-6"></span>*Symbol:* ara::log::Logger::LogVerbose()

*Syntax:* LogStream LogVerbose () noexcept;

*Scope:* class ara::log::Logger

*Syntax:* LogStream LogInfo () noexcept;

*Description:* Create a LogStream object for INFO messages.

*Return value:* LogStream LogStream object of INFO severity

LogStream object of INFO severity LogFatal()

**Table 8.65: function ara::log::Logger::LogInfo**

<span id="page-52-2"></span>**[SWS\_LOG\_00068]** d The function ara::log::Logger::LogDebug is defined in Table

*Return value:* LogStream LogStream object of DEBUG severity

LogStream object of DEBUG severity LogFatal()

**Table 8.66: function ara::log::Logger::LogDebug**

<span id="page-52-3"></span>**[SWS\_LOG\_00069]** d The function ara::log::Logger::LogVerbose is defined in Table

5

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

*Return value:* LogStream LogStream object of VERBOSE severity

*Scope:* class ara::log::Logger

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-52-0"></span>**8.3.3.5 Logger::LogDebug**

[8.66.](#page-52-5) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-52-1"></span>**8.3.3.6 Logger::LogVerbose**

[8.67.](#page-52-6) c*[\(RS\\_LT\\_00049\)](#page-10-2)*

53 of 57

*Kind:* function

4

**Table 8.67: function ara::log::Logger::LogVerbose**

<span id="page-53-1"></span>**[SWS\_LOG\_00070]** d The function ara::log::Logger::IsEnabled is defined in Table

*Return value:* bool true if a message of level logLevel would be output,

**Table 8.68: function ara::log::Logger::IsEnabled**

— AUTOSAR CONFIDENTIAL —

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

false otherwise

LogStream object of VERBOSE severity LogFatal()

*Exception Safety:* noexcept *Thread Safety:* reentrant

<span id="page-53-0"></span>**8.3.3.7 Logger::IsEnabled**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* reentrant

54 of 57

*Scope:* class ara::log::Logger

*Header file:* #include "ara/log/logger.h"

[8.68.](#page-53-2) c*[\(RS\\_LT\\_00045\)](#page-9-4)*

*Header file:* #include "ara/log/logger.h"

*Description:* Create a LogStream object for VERBOSE messages.

<span id="page-53-2"></span>*Symbol:* ara::log::Logger::IsEnabled(LogLevel logLevel)

*Syntax:* bool IsEnabled (LogLevel logLevel) const noexcept; *Parameters (in):* logLevel the log level to check

*Description:* Return whether this Logger will output messages for the specified log level.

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

machineMode Machine

module Instantiation

perState Timeout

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

machine.

machine.

atp.Status=draft

enclosing machine. **Tags:** atp.Status=draft

PerStateTimeout \* aggr This aggregation represens the definition of

processor Processor 1..\* aggr This represents the collection of processors owned by the

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

termination of applications. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

resources of the machine. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr Set of MachineStates (Modes) that are defined for the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Configuration of Adaptive Autosar module instances that

per-state-timeouts in the context of the enclosing

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

are running on the machine. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=perStateTimeout

given Machine with respect to the launching and

variables that shall be added to the environment defined

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

<span id="page-55-0"></span>atp.Status=draft

functionGroup ModeDeclarationGroup Prototype

ModeDeclarationGroup

Prototype

AdaptiveModule Instantiation

4

**Table A.3: Machine**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable Executable 0..1 ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

<span id="page-56-2"></span>String 0..1 attr This attribute can be used to describe the logTrace

more detail.

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

String 0..1 attr This attribute identifies the process in the log and trace

process.

**Table A.4: Process**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

**Tags:** atp.Status=draft

0..1 attr This attribute defines the destination of log messages

0..1 aggr Set of Process States (Modes) that are defined for the

ProcessId that is used in the log and trace message in

Document ID 853: AUTOSAR\_SWS\_LogAndTrace

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

atp.Status=draft

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

design-time representation for the Process that owns the

*Class* **Machine**

*Class* **Process**

deterministic Client

<span id="page-56-3"></span>logTraceDefault LogLevel

<span id="page-56-5"></span>logTraceFile Path

<span id="page-56-4"></span>logTraceLog Mode

logTrace ProcessDesc

<span id="page-56-0"></span>logTrace ProcessId

processMode Machine

mode Dependent StartupConfig

57 of 57

SecureCommunication

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-56-1"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mul. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

Deployment

atp.Status=draft

LogTraceDefaultLog LevelEnum

LogTraceLogMode

ModeDependentStartup

ModeDeclarationGroup

Enum

Config

Prototype

secure Communication Deployment