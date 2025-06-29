• Application term and references deleted and replaced by Adaptive Application

• Refactoring and editorial changes

• Dependencies to other Functional

• Interface for sending log messages

• Specification of modeled messages

• Introduced optional fragmentation

• Privacy flags and message tags added

• Header files, c++ syntax errors clean-up

• Removed useless exceptionalsafety

• Provided a logmode to logchannel mapping configuration possibility

• InstanceSpecifier introduced

(segmentation) header

incorporated

Clusters

added

finished

elements

5

1 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

• AP Tracing with modeled Messages

<span id="page-0-0"></span>**Document Title** Specification of Log and Trace

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 853

• Introduced Non-modeled messages and Modeled messages to Chapter

• Introduced Logger::WithLevel() API, to log messages and pass the LogLevel as an API parameter

• Refactoring and editorial changes

Function definitions (logging.h)

ara::core::Initialize()

• Refactoring and editorial changes

• Refactoring and editorial changes

• Refactoring and editorial changes

• Log and Trace extensions added

• Changed APIs (Logstream, Logmanager, Logging)

• Changed initialization APIs

• Improved references

• No content changes

• Initial release

2 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

• Log file definition

• Removed TSYNC related spec items

• Changed Document Status from Final to

• Added Functional Cluster shutdown behavior. Added Funtional Cluster

• Removed Class LogManager. Moved remoteClientState() to Chapter 8.2

7.3 Log Messages

initialization via

from Chapter 7.4

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other Functional Clusters](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[7.1 Necessary Parameters and Initialization](#page-17-1) . . . . . . . . . . . . . . . . . 18 [7.1.1 Application ID](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1.1 Application Description](#page-18-1) . . . . . . . . . . . . . . . . . 19 [7.1.2 Default Log Level](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3 Log Mode](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.3.1 Log File Path](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.4 Context ID](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.5 Context Description](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.6 Initialization of the Logging framework](#page-21-1) . . . . . . . . . . . . . 22 [7.2 Log Messages](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Non-modeled messages](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25 [7.2.1.1 Message Tags](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1.2 Conversion Functions](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.2.2 Modelled messages](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.2.1 Log message model](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [7.2.2.2 ara::log Modeled Message Generation Principle](#page-31-0) . . . 32

> [7.2.2.2.1 Header file directory structure](#page-31-1) . . . . . . . . . 32 [7.2.2.2.2 Modeled message header file](#page-32-0) . . . . . . . . . 33 [7.2.2.2.3 Contents in the modeled message header file](#page-32-1) 33

[7.2.2.3 Usage](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.2.4 Customizing message properties](#page-35-0) . . . . . . . . . . . 36

[7.3 Segmentation](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.4 Log and Trace Timestamp](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5 Log and Trace data loss prevention](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39 [7.6 Tracing](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.6.1 OS/ara::log Adapter](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [7.6.2 Precompile configuration of ara::log/Trace](#page-39-1) . . . . . . . . . . . 40

4 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Provided Interfaces](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Required Interfaces](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.6.3 Static configuration of ara::log/Trace](#page-44-0) . . . . . . . . . . . . . . 45 [7.7 Output Bindings](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7.1 Overview](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7.2 Console binding](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7.2.1 General](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7.2.2 Message arguments](#page-45-0) . . . . . . . . . . . . . . . . . . 46

[7.7.3 File binding](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7.4 DLT binding](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7.4.1 General](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7.4.2 Log level](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7.4.3 Message arguments](#page-47-4) . . . . . . . . . . . . . . . . . . 48

[7.8 Functional Cluster Lifecyle](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.8.1 Startup](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.8.2 Shutdown](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.8.3 Daemon crash](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.9 Reporting](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.9.1 Security Events](#page-49-4) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.9.2 Log Messages](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.9.3 Violation Messages](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.9.4 Production Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . 51

[8 API specification](#page-51-0) 52

[8.1 Header: ara/log/common.h](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.1 Non-Member Types](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.1.1 Enumeration: ClientState](#page-52-2) . . . . . . . . . . . . . . . 53 [8.1.1.2 Enumeration: LogLevel](#page-52-3) . . . . . . . . . . . . . . . . 53

[8.2 Header: ara/log/log\\_stream.h](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1 Non-Member Functions](#page-53-1) . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1.1 Other](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[8.2.2 Class: Argument](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.3 Class: LogStream](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.3.1 Public Member Functions](#page-57-0) . . . . . . . . . . . . . . . 58

5 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[8.2.1.1.1 operator<<](#page-53-3) . . . . . . . . . . . . . . . . . . . . 54 [8.2.1.1.2 operator<<](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.2.1.1.3 operator<<](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.2.1.1.4 operator<<](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [8.2.1.1.5 operator<<](#page-55-1) . . . . . . . . . . . . . . . . . . . . 56

[8.2.3.1.1 Special Member Functions](#page-57-1) . . . . . . . . . . . 58

[7.7.2.2.1 bool](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.7.2.2.2 ara::core::Span<const ara::core::Byte>](#page-46-1) . . . . 47 [7.7.2.2.3 InstanceSpecifier](#page-46-2) . . . . . . . . . . . . . . . . 47 [7.7.2.2.4 std::chrono::duration](#page-46-3) . . . . . . . . . . . . . . . 47

[7.7.4.3.1 bool](#page-47-5) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7.4.3.2 string types](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [7.7.4.3.3 ara::core::Span<const ara::core::Byte>](#page-48-1) . . . . 49 [7.7.4.3.4 InstanceSpecifier](#page-48-2) . . . . . . . . . . . . . . . . 49

[8.2.3.1.1.1 Copy Constructor](#page-57-2) . . . . . . . . . . . . 58 [8.2.3.1.1.2 Move Constructor](#page-58-0) . . . . . . . . . . . . 59 [8.2.3.1.1.3 Copy Assignment Operator](#page-58-1) . . . . . . . 59 [8.2.3.1.1.4 Move Assignment Operator](#page-59-0) . . . . . . . 60 [8.2.3.1.1.5 Destructor](#page-59-1) . . . . . . . . . . . . . . . . 60 [8.2.3.1.2 Member Functions](#page-60-0) . . . . . . . . . . . . . . . . 61 [8.2.3.1.2.1 Flush](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 [8.2.3.1.2.2 WithLocation](#page-60-2) . . . . . . . . . . . . . . . 61 [8.2.3.1.2.3 WithPrivacy](#page-61-0) . . . . . . . . . . . . . . . . 62 [8.2.3.1.2.4 WithTag](#page-61-1) . . . . . . . . . . . . . . . . . . 62 [8.2.3.1.2.5 operator<<](#page-62-0) . . . . . . . . . . . . . . . . 63 [8.2.3.1.2.6 operator<<](#page-62-1) . . . . . . . . . . . . . . . . 63 [8.2.3.1.2.7 operator<<](#page-63-0) . . . . . . . . . . . . . . . . 64 [8.2.3.1.2.8 operator<<](#page-63-1) . . . . . . . . . . . . . . . . 64 [8.2.3.1.2.9 operator<<](#page-64-0) . . . . . . . . . . . . . . . . 65 [8.2.3.1.2.10 operator<<](#page-64-1) . . . . . . . . . . . . . . . . 65 [8.2.3.1.2.11 operator<<](#page-65-0) . . . . . . . . . . . . . . . . 66 [8.2.3.1.2.12 operator<<](#page-65-1) . . . . . . . . . . . . . . . . 66 [8.2.3.1.2.13 operator<<](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.2.3.1.2.14 operator<<](#page-66-1) . . . . . . . . . . . . . . . . 67 [8.2.3.1.2.15 operator<<](#page-67-0) . . . . . . . . . . . . . . . . 68 [8.2.3.1.2.16 operator<<](#page-67-1) . . . . . . . . . . . . . . . . 68 [8.2.3.1.2.17 operator<<](#page-68-0) . . . . . . . . . . . . . . . . 69 [8.2.3.1.2.18 operator<<](#page-68-1) . . . . . . . . . . . . . . . . 69 [8.2.3.1.2.19 operator<<](#page-69-0) . . . . . . . . . . . . . . . . 70

[8.3 Header: ara/log/logger.h](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.1 Non-Member Types](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.1.1 Type Alias: ConnectionStateHandler](#page-69-3) . . . . . . . . . 70 [8.3.1.2 Enumeration: Fmt](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [8.3.2 Non-Member Functions](#page-70-1) . . . . . . . . . . . . . . . . . . . . . 71 [8.3.2.1 Other](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 71

6 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[8.3.2.1.1 Arg](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.2.1.2 AutoFloat](#page-71-0) . . . . . . . . . . . . . . . . . . . . . 72 [8.3.2.1.3 AutoFloatMax](#page-72-0) . . . . . . . . . . . . . . . . . . 73 [8.3.2.1.4 Bin](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.2.1.5 Bin](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.2.1.6 CreateLogger](#page-73-1) . . . . . . . . . . . . . . . . . . 74 [8.3.2.1.7 CreateLogger](#page-74-0) . . . . . . . . . . . . . . . . . . 75 [8.3.2.1.8 CreateLogger](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.3.2.1.9 Dec](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.2.1.10 Dec](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.2.1.11 DecFloat](#page-76-1) . . . . . . . . . . . . . . . . . . . . . 77 [8.3.2.1.12 DecFloatMax](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [8.3.2.1.13 Dflt](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.2.1.14 EngFloat](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [8.3.2.1.15 EngFloatMax](#page-78-1) . . . . . . . . . . . . . . . . . . . 79

[8.3.2.1.16 Hex](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.2.1.17 Hex](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.2.1.18 HexFloat](#page-80-0) . . . . . . . . . . . . . . . . . . . . . 81 [8.3.2.1.19 HexFloatMax](#page-80-1) . . . . . . . . . . . . . . . . . . . 81 [8.3.2.1.20 Oct](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.2.1.21 Oct](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.2.1.22 RegisterConnectionStateHandler](#page-82-0) . . . . . . . 83

[8.3.3.1.1 fmt](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.3.1.2 precision](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85

[8.3.4.1.1 Special Member Functions](#page-85-1) . . . . . . . . . . . 86 [8.3.4.1.1.1 Default Constructor](#page-85-2) . . . . . . . . . . . 86 [8.3.4.1.1.2 Destructor](#page-85-3) . . . . . . . . . . . . . . . . 86 [8.3.4.1.2 Member Functions](#page-86-0) . . . . . . . . . . . . . . . . 87 [8.3.4.1.2.1 IsEnabled](#page-86-1) . . . . . . . . . . . . . . . . . 87 [8.3.4.1.2.2 Log](#page-86-2) . . . . . . . . . . . . . . . . . . . . 87 [8.3.4.1.2.3 LogDebug](#page-87-0) . . . . . . . . . . . . . . . . 88 [8.3.4.1.2.4 LogError](#page-87-1) . . . . . . . . . . . . . . . . . 88 [8.3.4.1.2.5 LogFatal](#page-88-0) . . . . . . . . . . . . . . . . . 89 [8.3.4.1.2.6 LogInfo](#page-88-1) . . . . . . . . . . . . . . . . . . 89 [8.3.4.1.2.7 LogVerbose](#page-89-0) . . . . . . . . . . . . . . . . 90 [8.3.4.1.2.8 LogWarn](#page-89-1) . . . . . . . . . . . . . . . . . 90 [8.3.4.1.2.9 LogWith](#page-90-0) . . . . . . . . . . . . . . . . . . 91 [8.3.4.1.2.10 SetThreshold](#page-90-1) . . . . . . . . . . . . . . . 91 [8.3.4.1.2.11 WithLevel](#page-91-0) . . . . . . . . . . . . . . . . . 92

[8.3.3 Struct: Format](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.3.1 Public Member Variables](#page-83-0) . . . . . . . . . . . . . . . . 84

[8.3.4 Class: Logger](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.3.4.1 Public Member Functions](#page-85-0) . . . . . . . . . . . . . . . 86

[9 Service Interfaces](#page-92-0) 93

[10 Configuration](#page-93-0) 94

[A Mentioned Manifest Elements](#page-94-0) 95

[B Demands and constraints on Base Software \(normative\)](#page-112-0) 113

[C Platform Extension API \(normative\)](#page-113-0) 114

[D Not implemented requirements](#page-114-0) 115

[E History of Constraints and Specification Items](#page-115-0) 116

7 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[C.1 Header: apext/log/trace\\_arti.h](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . 114 [C.1.1 Non-Member Functions](#page-113-2) . . . . . . . . . . . . . . . . . . . . . 114 [C.1.1.1 Other](#page-113-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 114

[C.1.1.1.1 TraceArti](#page-113-4) . . . . . . . . . . . . . . . . . . . . . 114

[10.1 Default Values](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.2 Semantic Constraints](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94

[E.1 Constraint and Specification Item Changes between AUTOSAR Re-](#page-115-1)

[E.2 Constraint and Specification Item Changes between AUTOSAR Re-](#page-118-1)

[E.3 Constraint and Specification Item Changes between AUTOSAR Re-](#page-118-2)

[E.4 Constraint and Specification Item Changes between AUTOSAR Re-](#page-119-0)

[E.5 Constraint and Specification Item Changes between AUTOSAR Re-](#page-119-7)

[E.6 Constraint and Specification Item Changes between AUTOSAR Re-](#page-120-1)

8 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[lease R23-11 and R24-11](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [E.1.1 Added Specification Items in R24-11](#page-115-2) . . . . . . . . . . . . . . 116 [E.1.2 Changed Specification Items in R24-11](#page-115-3) . . . . . . . . . . . . 116 [E.1.3 Deleted Specification Items in R24-11](#page-117-0) . . . . . . . . . . . . . 118 [E.1.4 Added Constraints in R24-11](#page-117-1) . . . . . . . . . . . . . . . . . . 118 [E.1.5 Changed Constraints in R24-11](#page-117-2) . . . . . . . . . . . . . . . . 118 [E.1.6 Deleted Constraints in R24-11](#page-118-0) . . . . . . . . . . . . . . . . . 119

[lease R22-11 and R23-11](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . 119

[lease R21-11 and R22-11](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . 119 [E.3.1 Added Advisories in R22-11](#page-118-3) . . . . . . . . . . . . . . . . . . 119 [E.3.2 Changed Advisories in R22-11](#page-118-4) . . . . . . . . . . . . . . . . . 119 [E.3.3 Deleted Advisories in R22-11](#page-118-5) . . . . . . . . . . . . . . . . . . 119 [E.3.4 Added Constraints in R22-11](#page-118-6) . . . . . . . . . . . . . . . . . . 119 [E.3.5 Changed Constraints in R22-11](#page-118-7) . . . . . . . . . . . . . . . . 119 [E.3.6 Deleted Constraints in R22-11](#page-118-8) . . . . . . . . . . . . . . . . . 119

[lease R20-11 and R21-11](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . 120 [E.4.1 Added Advisories "in R21-11"](#page-119-1) . . . . . . . . . . . . . . . . . 120 [E.4.2 Changed Advisories "in R21-11"](#page-119-2) . . . . . . . . . . . . . . . . 120 [E.4.3 Deleted Advisories "in R21-11"](#page-119-3) . . . . . . . . . . . . . . . . . 120 [E.4.4 Added Constraints "in R21-11"](#page-119-4) . . . . . . . . . . . . . . . . . 120 [E.4.5 Changed Constraints "in R21-11"](#page-119-5) . . . . . . . . . . . . . . . 120 [E.4.6 Deleted Constraints "in R21-11"](#page-119-6) . . . . . . . . . . . . . . . . 120

[lease 18-03 and 18-10](#page-119-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [E.5.1 Added Constraints in 18-10](#page-119-8) . . . . . . . . . . . . . . . . . . . 120 [E.5.2 Changed Constraints in 18-10](#page-119-9) . . . . . . . . . . . . . . . . . 120 [E.5.3 Deleted Constraints in 18-10](#page-120-0) . . . . . . . . . . . . . . . . . . 121

[lease 17-10 and 18-03](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [E.6.1 Added Constraints in 18-03](#page-120-2) . . . . . . . . . . . . . . . . . . . 121 [E.6.2 Changed Constraints in 18-03](#page-120-3) . . . . . . . . . . . . . . . . . 121 [E.6.3 Deleted Constraints in 18-03](#page-120-4) . . . . . . . . . . . . . . . . . . 121

<span id="page-8-0"></span>**1 Introduction and functional overview**

is standardized within the AUTOSAR consortium.

handled by adapters (i.e. ["OS/ara::log Adapter"](#page-39-0)).

[AUTOSAR Adaptive Platform](#page-9-1) [Log and Trace](#page-9-2).

[Log and Trace](#page-9-2).

meral system.

received logging frames.

[LT protocol](#page-9-5) refer to [\[1\]](#page-10-3).

This specification specifies the functionality of the [AUTOSAR Adaptive Platform](#page-9-1)

The [Log and Trace](#page-9-2) provides interfaces for [Adaptive Applications](#page-9-3) to forward logging information onto the communication bus, the console, to the file system or to ARTI-trace. Each of the provided logging information has its own severity level. For each severity level, a separate method is provided to be used by applications or [Adap](#page-9-4)[tive Platform Service](#page-9-4)s, e.g. ara::com. In addition, utility methods are provided to convert decimal values into the hexadecimal numeral system, or into the binary nu-

To pack the provided logging information into a standardized delivery and presentation format, a protocol is needed. For this purpose, the [LT protocol](#page-9-5) can be used, which

The [LT protocol](#page-9-5) can add additional information to the provided logging information. This information can be used by a [Logging client](#page-9-6) to relate, sort or filter the

Detailed information regarding the use cases and the [LT protocol](#page-9-5) itself are provided by the PRS Log and Trace protocol specification. For more information regarding the

**Figure 1.1: Architecture overview**

The [ARTI-trace](#page-9-7) methods are integrated in the ara::log Functional Cluster. The support of [ARTI-trace](#page-9-7) functionality of non [Adaptive Applications](#page-9-3) or services is

Furthermore, this document introduces additional specification extensions for the

9 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

L&T Acronym for [Log and Trace](#page-9-2)

**Abbreviation / Acronym: Description:**

tracing purposes.

**Term: Description:**

<span id="page-9-12"></span><span id="page-9-11"></span><span id="page-9-8"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-1"></span>Adaptive Application see [\[2\]](#page-10-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-10-4) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-10-4) AUTOSAR Glossary ARTI see [\[2\]](#page-10-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-10-4) AUTOSAR Glossary Executable see [\[2\]](#page-10-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-10-4) AUTOSAR Glossary Machine see [\[2\]](#page-10-4) AUTOSAR Glossary Manifest see [\[2\]](#page-10-4) AUTOSAR Glossary Service see [\[2\]](#page-10-4) AUTOSAR Glossary Service Discovery see [\[2\]](#page-10-4) AUTOSAR Glossary Service Interface see [\[2\]](#page-10-4) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations that are only relevant within

this specification. A general list of acronyms and abbreviations is available in [\[2\]](#page-10-4).

<span id="page-9-2"></span>Log and Trace The official [Functional Cluster](#page-9-8) name that manages the logging

<span id="page-9-13"></span>document [\[1\]](#page-10-3) Logging API The main logging interface towards user applications as a library

<span id="page-9-17"></span>Logging backend Implementation of the [LT protocol](#page-9-5), e.g. [DLT](#page-9-9)

<span id="page-9-14"></span>context Log message Log message, including message header(s)

<span id="page-9-5"></span>LT protocol Original name of the protocol itself (Log and Trace), specified in the PRS

<span id="page-9-6"></span>Logging Client An external tool which can remotely interact with the [Logging framework](#page-9-10)

<span id="page-9-16"></span>Logging instance The class that enables the logging functionality and handles a single logging

<span id="page-9-9"></span>DLT Diagnostics Log and Trace - a GENIVI Log and Trace daemon implementation of

ara::log Modeled Message Generator A workflow tool (e.g. a script) with the purpose to read-parse an ARXML model

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-10-4) AUTOSAR Glossary or [\[3\]](#page-10-5) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

10 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-9-7"></span>ARTI-trace Trace capabilities that are provided by the system, i.e. LTTNG (Linux Trace

modeled message specific representation thereof.

Toolkit Next Generation) or hardware tracer, see also [ARTI](#page-9-12)

of data types in an Adaptive Platform Interface and generate a corresponding

<span id="page-9-10"></span>Logging framework Implementation of the software solution used for logging purposes

<span id="page-9-18"></span>Log severity level Meta information about the severity of a passed logging information

<span id="page-9-15"></span>the [LT protocol](#page-9-5) Application process An executable instance (process) that is running on a [Machine](#page-9-11)

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Log and Trace Protocol Specification

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

<span id="page-10-8"></span>[6] Requirements on Log and Trace

<span id="page-10-9"></span>[7] Log And Trace Extract Template

<span id="page-10-5"></span>[3] Specification of Manifest

<span id="page-10-4"></span>[2] Glossary

cluster.

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-10-7"></span>[5] Explanation of Adaptive Platform Software Architecture

<span id="page-10-6"></span>[4] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_TPS\_LogAndTraceExtract

AUTOSAR\_AP\_SWS\_TimeSynchronization

AUTOSAR\_AP\_SWS\_OperatingSystemInterface

AUTOSAR provides a core specification [\[4\]](#page-10-6) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[4\]](#page-10-6) shall be considered an additional and required specification for implementing this functional

11 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-10-11"></span>[9] Specification of Operating System Interface

AUTOSAR\_FO\_RS\_LogAndTrace

<span id="page-10-10"></span>[8] Specification of Time Synchronization

<span id="page-10-12"></span>[10] Specification of Execution Management

<span id="page-10-2"></span>**3.2 Further applicable specification**

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

There are no known limitations for this specification.

12 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-11-1"></span>**4.1 Known limitations**

«aapFunctionalCluster» Communication Management daemon-based

«aapFunctionalClust... Persistency

«aapFunctionalCluster» Update and Configuration Management

«use»

daemon-based

<span id="page-12-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[5\]](#page-10-7).

«aapFunctionalClust... Platform Health Management daemon-based

<span id="page-12-1"></span>**5.1 Provided Interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... Log and Trace

nale.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Execution Management daemon-based

cluster towards other functional clusters.

«aapFunctionalClust... State Management daemon-based

«use» «use» «use»

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

This section provides an overview of the public interfaces provided by this functional

«aapFunctionalClust... Time Synchronization daemon-based

«aapAPI,aapNativeInterface» Logger

«use» «use» «use»

«aapFunctionalCluster» Intrusion Detection System Manager daemon-based

«aapFunctionalCluster» Vehicle Update and Configuration Management

«use»

daemon-based

<span id="page-12-2"></span>**Figure 5.1: Interfaces provided by Log and Trace to other Functional Clusters**

[Figure](#page-12-2) [5.1](#page-12-2) shows the interfaces provided by Log and Trace to other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.1](#page-0-0) lists the interfaces provided to other functional clusters within the AUTOSAR Adaptive Platform and provides a ratio-

13 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

«aapFunctionalClust... Network Management

«use» «use» «use»

Adaptive Intrusion Detection System Manager shall use this interface to log standardized messages.

Update and Configuration Management shall use

Vehicle Update and Configuration Management shall use this interface to log standardized messages.

this interface to log standardized messages.

Automotive API Gateway The Automotive API Gateway shall use this interface to log messages. Communication Management Communication Management shall use this interface to log standardized messages.

Diagnostic Management Diagnostic Management shall use this interface to log standardized messages. Execution Management Execution Management shall use this interface to log standardized messages.

Network Management Network Management shall use this interface to log standardized messages.

Persistency Used to provide information about errors and internal

Platform Health Management Platform Health Management shall use this interface

Raw Data Stream Raw Data Stream uses this interface to log standardized messages. State Management State Management shall use this interface to log

standardized messages. Time Synchronization Time Synchronization shall use this interface to log standardized messages.

states and actions of Persistency.

to log standardized messages.

*Interface Functional Cluster Purpose*

Intrusion Detection System

Update and Configuration

Vehicle Update and Configuration

**Table 5.1: Interfaces provided to other Functional Clusters**

This section provides an overview of the public interfaces required by this functional

14 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Management

Management

<span id="page-13-0"></span>**5.2 Required Interfaces**

cluster from other functional clusters.

Manager

[Logger](#page-84-2)

«aapFunctionalCluster» Log and Trace

«use» «use»

**Figure 5.2: Interfaces required by Log and Trace from other Functional Clusters**

[Figure](#page-14-0) [5.2](#page-14-0) shows the interfaces required by Log and Trace from other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) lists the interfaces required from other functional clusters within the AUTOSAR Adaptive Platform and provides a

Time Synchronization SynchronizedTimeBaseConsumer Log and Trace shall use this interface to determine the

**Table 5.2: Interfaces required from other Functional Clusters**

15 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

«aapInternal» TCP/IP Stack

Operating System

timestamps that are associated with log messages.

«aapInternal» Non-volatile Storage

«use»

«aapFunctionalCluster»

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseConsumer

«aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

<span id="page-14-0"></span>Time Synchronization daemon-based

*Functional Cluster Interface Purpose*

rationale.

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

[\[SWS\\_LOG\\_00229\]](#page-45-3) [\[SWS\\_LOG\\_00230\]](#page-46-4) [\[SWS\\_LOG\\_00231\]](#page-46-5) [\[SWS\\_LOG\\_00232\]](#page-46-6) [\[SWS\\_LOG\\_00233\]](#page-46-7) [\[SWS\\_LOG\\_00234\]](#page-47-6) [\[SWS\\_LOG\\_00235\]](#page-47-7) [\[SWS\\_LOG\\_00236\]](#page-48-4) [\[SWS\\_LOG\\_00237\]](#page-48-5) [\[SWS\\_LOG\\_00238\]](#page-48-6)

[\[SWS\\_LOG\\_00004\]](#page-22-0) [\[SWS\\_LOG\\_00005\]](#page-22-1) [\[SWS\\_LOG\\_00006\]](#page-22-2) [\[SWS\\_LOG\\_00007\]](#page-22-3) [\[SWS\\_LOG\\_00008\]](#page-26-0) [\[SWS\\_LOG\\_00009\]](#page-26-1) [\[SWS\\_LOG\\_00010\]](#page-26-2) [\[SWS\\_LOG\\_00011\]](#page-26-3) [\[SWS\\_LOG\\_00012\]](#page-26-4) [\[SWS\\_LOG\\_00013\]](#page-26-5) [\[SWS\\_LOG\\_00018\]](#page-52-4) [\[SWS\\_LOG\\_00021\]](#page-75-2) [\[SWS\\_LOG\\_00039\]](#page-60-3) [\[SWS\\_LOG\\_00040\]](#page-64-2) [\[SWS\\_LOG\\_00041\]](#page-62-2) [\[SWS\\_LOG\\_00042\]](#page-62-3) [\[SWS\\_LOG\\_00043\]](#page-63-2) [\[SWS\\_LOG\\_00044\]](#page-63-3) [\[SWS\\_LOG\\_00045\]](#page-64-3) [\[SWS\\_LOG\\_00046\]](#page-66-2) [\[SWS\\_LOG\\_00047\]](#page-65-2) [\[SWS\\_LOG\\_00048\]](#page-65-3) [\[SWS\\_LOG\\_00049\]](#page-66-3) [\[SWS\\_LOG\\_00050\]](#page-67-2) [\[SWS\\_LOG\\_00051\]](#page-68-2) [\[SWS\\_LOG\\_00062\]](#page-67-3) [\[SWS\\_LOG\\_00063\]](#page-55-2) [\[SWS\\_LOG\\_00064\]](#page-88-2) [\[SWS\\_LOG\\_00065\]](#page-87-2) [\[SWS\\_LOG\\_00066\]](#page-89-2) [\[SWS\\_LOG\\_00067\]](#page-88-3) [\[SWS\\_LOG\\_00068\]](#page-87-3) [\[SWS\\_LOG\\_00069\]](#page-89-3) [\[SWS\\_LOG\\_00070\]](#page-86-3) [\[SWS\\_LOG\\_00082\]](#page-37-1) [\[SWS\\_LOG\\_00083\]](#page-37-2) [\[SWS\\_LOG\\_00091\]](#page-37-3) [\[SWS\\_LOG\\_00095\]](#page-38-2) [\[SWS\\_LOG\\_00098\]](#page-52-5) [\[SWS\\_LOG\\_00123\]](#page-49-6) [\[SWS\\_LOG\\_00124\]](#page-55-3) [\[SWS\\_LOG\\_00128\]](#page-68-3) [\[SWS\\_LOG\\_00129\]](#page-60-4) [\[SWS\\_LOG\\_00130\]](#page-26-6) [\[SWS\\_LOG\\_00131\]](#page-91-1) [\[SWS\\_LOG\\_00132\]](#page-61-2) [\[SWS\\_LOG\\_00133\]](#page-90-2) [\[SWS\\_LOG\\_00172\]](#page-84-3) [\[SWS\\_LOG\\_00173\]](#page-56-2) [\[SWS\\_LOG\\_00174\]](#page-57-3) [\[SWS\\_LOG\\_00175\]](#page-58-2) [\[SWS\\_LOG\\_00176\]](#page-58-3) [\[SWS\\_LOG\\_00177\]](#page-59-2) [\[SWS\\_LOG\\_00201\]](#page-70-4) [\[SWS\\_LOG\\_00203\]](#page-69-4) [\[SWS\\_LOG\\_00204\]](#page-86-4) [\[SWS\\_LOG\\_00205\]](#page-82-2) [\[SWS\\_LOG\\_00240\]](#page-29-1) [\[SWS\\_LOG\\_00241\]](#page-29-2) [\[SWS\\_LOG\\_00242\]](#page-29-3) [\[SWS\\_LOG\\_00244\]](#page-31-2) [\[SWS\\_LOG\\_00245\]](#page-32-2) [\[SWS\\_LOG\\_00246\]](#page-32-3) [\[SWS\\_LOG\\_00247\]](#page-32-4) [\[SWS\\_LOG\\_00248\]](#page-32-5) [\[SWS\\_LOG\\_00249\]](#page-33-1) [\[SWS\\_LOG\\_00250\]](#page-33-2) [\[SWS\\_LOG\\_00251\]](#page-30-0) [\[SWS\\_LOG\\_00253\]](#page-22-4) [\[SWS\\_LOG\\_00254\]](#page-22-5) [\[SWS\\_LOG\\_00256\]](#page-73-2) [\[SWS\\_LOG\\_00257\]](#page-30-1) [\[SWS\\_LOG\\_00258\]](#page-61-3) [\[SWS\\_LOG\\_00259\]](#page-85-4) [\[SWS\\_LOG\\_00260\]](#page-85-5) [\[SWS\\_LOG\\_00261\]](#page-56-3) [\[SWS\\_LOG\\_00262\]](#page-59-3) [\[SWS\\_LOG\\_00263\]](#page-74-1) [\[SWS\\_LOG\\_00265\]](#page-69-5) [\[SWS\\_LOG\\_20000\]](#page-113-5)

<span id="page-15-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-15-6"></span><span id="page-15-3"></span>**[RS\_LT\_00017]** [\[SWS\\_LOG\\_00083\]](#page-37-2) **[RS\_LT\_00025]** [\[SWS\\_LOG\\_00236\]](#page-48-4) **[RS\_LT\_00030]** [\[SWS\\_LOG\\_00095\]](#page-38-2)

<span id="page-15-4"></span><span id="page-15-2"></span>**[RS\_LT\_00045]** [\[SWS\\_LOG\\_00007\]](#page-22-3) [\[SWS\\_LOG\\_00070\]](#page-86-3)

5

16 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

The following table references the requirements specified in RS Log And Trace [\[6\]](#page-10-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-15-5"></span>**[RS\_LT\_00002]** [\[SWS\\_LOG\\_00227\]](#page-45-1) [\[SWS\\_LOG\\_00228\]](#page-45-2)

<span id="page-15-1"></span>**[RS\_LT\_00003]** [\[SWS\\_LOG\\_00001\]](#page-49-5) [\[SWS\\_LOG\\_00002\]](#page-21-2)

[\[SWS\\_LOG\\_00063\]](#page-55-2) [\[SWS\\_LOG\\_00124\]](#page-55-3) [\[SWS\\_LOG\\_00128\]](#page-68-3) [\[SWS\\_LOG\\_00129\]](#page-60-4) [\[SWS\\_LOG\\_00172\]](#page-84-3) [\[SWS\\_LOG\\_00173\]](#page-56-2) [\[SWS\\_LOG\\_00201\]](#page-70-4) [\[SWS\\_LOG\\_00206\]](#page-70-5) [\[SWS\\_LOG\\_00207\]](#page-82-3) [\[SWS\\_LOG\\_00208\]](#page-77-2) [\[SWS\\_LOG\\_00209\]](#page-79-2) [\[SWS\\_LOG\\_00210\]](#page-79-3) [\[SWS\\_LOG\\_00211\]](#page-76-2) [\[SWS\\_LOG\\_00212\]](#page-75-3) [\[SWS\\_LOG\\_00213\]](#page-81-2) [\[SWS\\_LOG\\_00214\]](#page-81-3) [\[SWS\\_LOG\\_00215\]](#page-72-2) [\[SWS\\_LOG\\_00216\]](#page-73-3) [\[SWS\\_LOG\\_00217\]](#page-76-3) [\[SWS\\_LOG\\_00218\]](#page-77-3) [\[SWS\\_LOG\\_00219\]](#page-78-2) [\[SWS\\_LOG\\_00220\]](#page-78-3) [\[SWS\\_LOG\\_00221\]](#page-80-2) [\[SWS\\_LOG\\_00222\]](#page-80-3) [\[SWS\\_LOG\\_00223\]](#page-71-1) [\[SWS\\_LOG\\_00224\]](#page-72-3) [\[SWS\\_LOG\\_00225\]](#page-83-2) [\[SWS\\_LOG\\_00226\]](#page-84-4) [\[SWS\\_LOG\\_00259\]](#page-85-4) [\[SWS\\_LOG\\_00260\]](#page-85-5)

[\[SWS\\_LOG\\_00010\]](#page-26-2) [\[SWS\\_LOG\\_00011\]](#page-26-3) [\[SWS\\_LOG\\_00012\]](#page-26-4) [\[SWS\\_LOG\\_00013\]](#page-26-5) [\[SWS\\_LOG\\_00018\]](#page-52-4) [\[SWS\\_LOG\\_00039\]](#page-60-3) [\[SWS\\_LOG\\_00040\]](#page-64-2) [\[SWS\\_LOG\\_00041\]](#page-62-2) [\[SWS\\_LOG\\_00042\]](#page-62-3) [\[SWS\\_LOG\\_00043\]](#page-63-2) [\[SWS\\_LOG\\_00044\]](#page-63-3) [\[SWS\\_LOG\\_00045\]](#page-64-3) [\[SWS\\_LOG\\_00046\]](#page-66-2) [\[SWS\\_LOG\\_00047\]](#page-65-2) [\[SWS\\_LOG\\_00048\]](#page-65-3) [\[SWS\\_LOG\\_00049\]](#page-66-3) [\[SWS\\_LOG\\_00050\]](#page-67-2) [\[SWS\\_LOG\\_00064\]](#page-88-2) [\[SWS\\_LOG\\_00065\]](#page-87-2) [\[SWS\\_LOG\\_00066\]](#page-89-2) [\[SWS\\_LOG\\_00067\]](#page-88-3) [\[SWS\\_LOG\\_00068\]](#page-87-3) [\[SWS\\_LOG\\_00069\]](#page-89-3) [\[SWS\\_LOG\\_00125\]](#page-53-4) [\[SWS\\_LOG\\_00126\]](#page-54-2) [\[SWS\\_LOG\\_00127\]](#page-54-3) [\[SWS\\_LOG\\_00130\]](#page-26-6) [\[SWS\\_LOG\\_00131\]](#page-91-1) [\[SWS\\_LOG\\_00240\]](#page-29-1) [\[SWS\\_LOG\\_00241\]](#page-29-2) [\[SWS\\_LOG\\_00242\]](#page-29-3) [\[SWS\\_LOG\\_00244\]](#page-31-2) [\[SWS\\_LOG\\_00245\]](#page-32-2) [\[SWS\\_LOG\\_00246\]](#page-32-3) [\[SWS\\_LOG\\_00247\]](#page-32-4) [\[SWS\\_LOG\\_00248\]](#page-32-5) [\[SWS\\_LOG\\_00249\]](#page-33-1) [\[SWS\\_LOG\\_00250\]](#page-33-2) [\[SWS\\_LOG\\_00251\]](#page-30-0) [\[SWS\\_LOG\\_00255\]](#page-90-3)

[\[SWS\\_LOG\\_00257\]](#page-30-1)

[\[SWS\\_LOG\\_00021\]](#page-75-2) [\[SWS\\_LOG\\_00098\]](#page-52-5) [\[SWS\\_LOG\\_00205\]](#page-82-2) [\[SWS\\_LOG\\_00253\]](#page-22-4) [\[SWS\\_LOG\\_00254\]](#page-22-5) [\[SWS\\_LOG\\_00256\]](#page-73-2) [\[SWS\\_LOG\\_00263\]](#page-74-1) [\[SWS\\_LOG\\_00265\]](#page-69-5)

[\[SWS\\_LOG\\_20001\]](#page-40-0) [\[SWS\\_LOG\\_20002\]](#page-40-1) [\[SWS\\_LOG\\_20003\]](#page-40-2) [\[SWS\\_LOG\\_20004\]](#page-40-3)

[\[SWS\\_LOG\\_20001\]](#page-40-0) [\[SWS\\_LOG\\_20002\]](#page-40-1) [\[SWS\\_LOG\\_20003\]](#page-40-2) [\[SWS\\_LOG\\_20004\]](#page-40-3)

[\[SWS\\_LOG\\_20001\]](#page-40-0) [\[SWS\\_LOG\\_20002\]](#page-40-1) [\[SWS\\_LOG\\_20003\]](#page-40-2) [\[SWS\\_LOG\\_20004\]](#page-40-3)

[\[SWS\\_LOG\\_20001\]](#page-40-0) [\[SWS\\_LOG\\_20002\]](#page-40-1) [\[SWS\\_LOG\\_20003\]](#page-40-2) [\[SWS\\_LOG\\_20004\]](#page-40-3)

4

<span id="page-16-10"></span>**[RS\_LT\_00046]** [\[SWS\\_LOG\\_00051\]](#page-68-2) [\[SWS\\_LOG\\_00062\]](#page-67-3)

<span id="page-16-3"></span>**[RS\_LT\_00049]** [\[SWS\\_LOG\\_00008\]](#page-26-0) [\[SWS\\_LOG\\_00009\]](#page-26-1)

<span id="page-16-2"></span>**[RS\_LT\_00050]** [\[SWS\\_LOG\\_00005\]](#page-22-1) [\[SWS\\_LOG\\_00006\]](#page-22-2)

**Table 6.1: Requirements Tracing**

17 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-16-9"></span><span id="page-16-8"></span>**[RS\_LT\_00052]** [\[SWS\\_LOG\\_00001\]](#page-49-5) **[RS\_LT\_00056]** [\[SWS\\_LOG\\_00229\]](#page-45-3)

to process the tracing information

<span id="page-16-4"></span>**[RS\_LT\_00059]** LT shall provide an interface for trace points

messages

compile time

<span id="page-16-7"></span>**[RS\_LT\_00062]** LT shall be configurable to use ARTI

<span id="page-16-5"></span>**[RS\_LT\_00060]** LT shall send modeled trace

<span id="page-16-6"></span>**[RS\_LT\_00061]** Tracing shall be configurable at

**Requirement Description Satisfied by**

<span id="page-16-1"></span><span id="page-16-0"></span>**[RS\_LT\_00047]** [\[SWS\\_LOG\\_00004\]](#page-22-0) **[RS\_LT\_00048]** [\[SWS\\_LOG\\_00004\]](#page-22-0)

<span id="page-17-0"></span>**7 Functional specification**

The following functionalities are provided:

ara::core::Deinitialize().

file system.

[7.2.1.2\)](#page-28-0)

This specification defines the usage of the defined C++ [Logging API](#page-9-13) for the [Log](#page-9-2) [and Trace](#page-9-2). [Adaptive Applications](#page-9-3) can use these functions to forward [Log](#page-9-14) [message](#page-9-14)s to various sinks, for example the network, a serial bus, the console or the

2. Utility methods to convert decimal values into hexadecimal or binary values (see

[Adaptive Applications](#page-9-3) and Functional Clusters can startup (see [7.8.1\)](#page-49-0) and shutdown (see [7.8.2\)](#page-49-1) all Functional Clusters with direct ARA interfaces (e.g. the [Logging framework](#page-9-10)), by calling ara::core::Initialize() or

To be able to distinguish the logs of different application instances within a system (e.g. an ECU or even the whole vehicle), every [Application process](#page-9-15), in that system,

In order to be able to distinguish the logs from different logical groups within an [Appli](#page-9-15)[cation process](#page-9-15), for every context within an [Application process](#page-9-15) a particular ID and a description has to be assigned. Every [Application process](#page-9-15) can have an

[Machine](#page-101-0)-specific configuration settings for the Log and Trace functional cluster are collected in [LogAndTraceInstantiation](#page-100-0). The [Application process](#page-9-15)es using the [Logging framework](#page-9-10) need to supply the following configuration through the ap-

• The default log level, if not set through the manifest a default predefined value is

18 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

1. Methods for initializing the [Logging framework](#page-9-10) (see [7.1.6\)](#page-21-1)

4. Log and trace network bandwith limitation (see chapter [7.5\)](#page-38-0)

3. Automatic timestamping of [Log message](#page-9-14)s (see [7.4\)](#page-37-0)

<span id="page-17-1"></span>**7.1 Necessary Parameters and Initialization**

The concept of identifying the user application:

has to get a particular ID and a description.

The concept of log contexts:

arbitrary number of contexts.

plication execution manifest:

• Application description

• Application ID

• The log mode

set

• The log file path, in case of a specific log mode that indicates logging to a file

The [Application process](#page-9-15) using the [Logging framework](#page-9-10) creates a [Logging](#page-9-16) [instance](#page-9-16) per context. The context is defined at creation of the [Logging instance](#page-9-16)

• The default log level, if not set through the manifest a default predefined value is

The Application ID is an identifier that allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the [Logging framework](#page-9-10) actual implementation, i.e. [Logging back](#page-9-17)[end](#page-9-17), the length of the Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs within one ECU. There is no need for uniqueness of Application IDs across ECUs as the ECU ID will be the differentiator. The system integrator has the overall responsibility to ensure that each [Application process](#page-9-15) instance has a unique Application ID. By having this value defined in the manifest the integrator is able to perform consistency checks. The [applicationId](#page-94-1) in the [DltApplication](#page-94-2) identifies the application instance and is put as ApplicationId into the log and trace

The Application IDs are unique IDs per [Application process](#page-9-15), meaning if the same [Application process](#page-9-15) is started multiple times it shall have an own ID per instance.

The length limits of the Application ID apply only to version-1 of the PRS LogAndTra-

Since the length of the Application ID can be quite short, an additional descriptive text can be provided. This description is passed as a string and the maximum length is implementation dependent. The [applicationDescription](#page-94-3) in the [DltApplication](#page-94-2) is an optional setting that allows to describe the [applicationId](#page-94-1) as descriptive text.

19 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

and the following information should be provided:

• Context ID

<span id="page-18-0"></span>**7.1.1 Application ID**

set

message.

ceProtocol.

<span id="page-18-1"></span>**7.1.1.1 Application Description**

**Note**:

• Context description

The [Log severity level](#page-9-18) represents the severity of the log messages. Severity levels are defined in chapter [7.2.](#page-24-0) [defaultLogThreshold](#page-96-0) in the [DltLogSink](#page-95-0) defines

Each initiated log message is qualified with such a severity level. The default [Log](#page-9-18) [severity level](#page-9-18) is set through the application configuration per [Application](#page-9-15) [process](#page-9-15). The [Log severity level](#page-9-18) acts as a reporting filter. Only log messages having a higher or the same severity will be processed by the [Logging framework](#page-9-10),

The default [Log severity level](#page-9-18) is the initially configured log reporting level for a

The [Application process](#page-9-15) wide log reporting level shall be adjustable during runtime. The realization is an implementation detail of the underlying backend. E.g. remotely via a [Logging client](#page-9-6) for example [DLT](#page-9-9) Viewer. The same applies for the

The design rationale for providing an initial default [Log severity level](#page-9-18) application wide against having per context default [Log severity level](#page-9-18)s is the following:

Depending on the [Logging framework](#page-9-10) implementation, the passed logging information can be processed in different ways. The destination (the [Log message](#page-9-14) sink) can be the console output, a file on the file system or the communication bus. The system integrator is responsible to populate this information in the machine manifest. A direct API for dynamically changing this value for development purposes is provided. In the AUTOSAR Meta-Model the [category](#page-99-0) of [DltLogSink](#page-95-0) is equivalent to the log mode described here, for more information see [\[3\]](#page-10-5). The [category](#page-99-0) of [DltLogSink](#page-95-0)

20 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

• It simplifies the API usage. Otherwise the user will have to define a context default

certain [Application process](#page-9-15), though it can be overriden per context.

[Log severity level](#page-9-18) for each group before using the API.

defines the destination to which the log messages will be forwarded.

• The context separation of [Log message](#page-9-14)s is possible during runtime.

the initial log reporting level for the application instance.

<span id="page-19-0"></span>**7.1.2 Default Log Level**

while the others are ignored.

context reporting level.

<span id="page-19-1"></span>**7.1.3 Log Mode**

**Figure 7.1: Log mode**

As shown in the diagram, once the log mode is set to use the [Logging backend](#page-9-17) the configuration is of that backend is centralized in the [Machine](#page-101-0) manifest configuration. For example, the [Logging backend](#page-9-17) can be configured to store the logging information locally and that configuration would be kept in the [Machine](#page-101-0)-specific manifest. Furthermore, the output channel on Ethernet for [Log message](#page-9-14)s is configured with the [PlatformModuleEthernetEndpointConfiguration](#page-102-0) that is referenced

In case the log mode is set to log to a file, a destination directory path needs to be provided. [path](#page-96-2) in the [DltLogSink](#page-95-0) defines the destination file to which the logging information is passed. This option is provided for development, integration and proto-

The Context ID is an identifier that is used to logically group logging information within the scope of an [Application process](#page-9-15). The Context ID is a string value. Depending on the actual implementation of the [Logging backend](#page-9-17), the length of the Context ID might be limited (i.e. version-1 of the PRS LogAndTraceProtocol is used). Context ID is unique in the scope of an [Application process](#page-9-15) and as such the developer is responsible for assigning it. This information is not modeled in the manifest. There is

21 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

by [DltLogSink](#page-95-0) in the role [endpointConfiguration](#page-96-1).

typing purposes and is not suitable for production.

<span id="page-20-0"></span>**7.1.3.1 Log File Path**

<span id="page-20-1"></span>**7.1.4 Context ID**

no need for uniqueness of Context IDs across multiple different [Application pro-](#page-9-15)

Special attention should be paid to library components. The libraries are meant to be used by [Application process](#page-9-15)es and therefore are running within the [Applica](#page-9-15)[tion process](#page-9-15)' scope. Logging executed from those libraries will end up inside the scope of the parent [Application process](#page-9-15). In order to distinguish the internal library logs from the [Application process](#page-9-15) logs or from other library logs within the same process, each library should have its own Context ID. A system-wide reservation is recommended when the library is used by more than one [Application process](#page-9-15).

AUTOSAR has reserved a range ("#" (U+0023) as prefix according to [PRS\_Dlt\_- 01054]) and for all functional clusters a Context ID defined, see the corresponding

For stack vendors, an additional range is reserved (see [PRS\_Dlt\_01055]). The required prefix is "+" (U+002B), followed by the vendor's numerical identifier converted to

Since the length of the Context ID can be quite short, additional descriptive text has to be provided in the LogAndTraceExtract (see [\[7\]](#page-10-9)). This Context description is passed as a string. The maximum length of the Context description is implementation

The Application ID and description are used to identify and to associate the provided logging information with the exact process. The log mode and sink information defines where the logging information is routed. Possible destinations are the console, the file

From the [Application process](#page-9-15)' perspective, the [Logging framework](#page-9-10) is intialized and a logger instance is created when an [Application process](#page-9-15) decides to register a logging context. These contexts are used to logically cluster logging infor-

dIn case of any errors occurring inside the [Logging framework](#page-9-10) or underlying system, it is intended to not bother the [Application process](#page-9-15) and silently discard the function calls. For this purpose, the relevant interfaces neither specify return values

22 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

a string as per [PRS\_Dlt\_01056], followed by a vendor-defined remainder.

[cess](#page-9-15)es as the Application ID will be the differentiator.

"Log&Trace Context Identifier" in [SWS\_CORE\_90024].

<span id="page-21-1"></span>**7.1.6 Initialization of the Logging framework**

<span id="page-21-0"></span>**7.1.5 Context Description**

system or the communication bus.

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

dependent.

mation.

<span id="page-21-2"></span>**[SWS\_LOG\_00002]**

nor throw exceptions.c

**Note**:

<span id="page-22-0"></span>**[SWS\_LOG\_00004]**

<span id="page-22-1"></span>**[SWS\_LOG\_00005]**

**Note:**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00047,](#page-16-0) [RS\\_LT\\_00048](#page-16-1)

[type](#page-102-1) that is typed by a [LogAndTraceInterface](#page-100-1).c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

[log::Logger](#page-84-2) shall be available.c

the end of the [Application process](#page-9-15).

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

fest, then LogLevel::kWarn shall be used.c

<span id="page-22-5"></span>**[SWS\_LOG\_00254] Set Log Level Threshold** *Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-22-3"></span>**[SWS\_LOG\_00007] Check Logging Enabled** *Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00045](#page-15-2)

for the [ara::log::Logger](#page-84-2) instance to the given level.c

<span id="page-22-2"></span>**[SWS\_LOG\_00006] Create Logger**

dThe [Logging framework](#page-9-10) shall be initialized if the Executable has a [PortProto-](#page-102-1)

dThe function [ara::log::CreateLogger](#page-75-4) shall create a [ara::log::Logger](#page-84-2) instance internally inside the [Logging framework](#page-9-10) and return it as reference to the using application. Before a [Log message](#page-9-14) can be processed, at least one [ara::](#page-84-2)

This strong ownership relationship of contexts to the [Logging framework](#page-9-10) ensure correct housekeeping of the involved resources. The design rationale is, once a context is registered against the [Logging backend](#page-9-17), its lifetime must be ensured until

dThe call to [ara::log::CreateLogger](#page-75-4) shall create a [ara::log::Logger](#page-84-2) in-

dThe call to [ara::log::CreateLogger](#page-75-4) shall create a [ara::log::Logger](#page-84-2) instance with the given context ID and context description, and a log level threshold that is taken from [DltLogSink](#page-95-0).[defaultLogThreshold](#page-96-0) in the Manifest for the [Dlt-](#page-95-0)[LogSink](#page-95-0) that corresponds to the given context ID. If no such entry exists in the Mani-

dThe call to [ara::log::Logger::SetThreshold](#page-90-4) shall set the loglevel threshold

d[Application process](#page-9-15)es should be able to check if a desired [Log severity](#page-9-18) [level](#page-9-18) is configured through the function [ara::log::Logger::IsEnabled](#page-86-5). This

23 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

stance with the given context ID, context description, and log level threshold.c

<span id="page-22-4"></span>**[SWS\_LOG\_00253] Create Logger with Default Log Level Threshold**

mechanism conserves CPU and memory resources that are used during preparation of logging information, as this logging information is filtered by the [Logging frame-](#page-9-10)

24 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[work](#page-9-10) later on.c

Log messages can generally be output to different targets. The Log and Trace Func-

Most of the discussion in this section assumes that messages are being output to a network, as this use case requires the additional consideration of minimizing network

The Log And Trace Functional Cluster offers two principal "classes" of log messages: *Modeled* and *Non-Modeled* messages. Both these support adding one or more "arguments" to a log message. A log message without any arguments serves no purpose

*Non-Modeled* messages are the traditional way of composing log messages: All arguments of the message are added to an internal message buffer and then eventually serialized for output, either to a console/file, or via network. All parts of the messages will be sent via network. In the DLT protocol, these messages are called "verbose"

*Modeled* messages are designed to reduce traffic on the network, by omitting certain static (i.e. unchanging) parts of a message from the network. As the name suggests, these parts are instead added to the application ARXML model. In the DLT protocol, these messages are called "non-verbose" messages. A log message viewer application is able to display the full message by combining the static parts from the model

Non-modeled messages are mainly used during development, as the information required for the modeled messages may not be available at that time. However, nonmodeled messages can impose a high load on the network, making modeled mes-

The ara::log Functional Cluster supports defining and using both modeled and non-

**Exception safety**: All Log\*() interfaces are designed to guarantee no-throw behav-

The ara::log Functional Cluster defines a "Builder"-pattern inspired set of APIs for constructing non-modeled messages. The [ara::log::Logger::WithLevel](#page-91-2) member function is used for creating a [ara::log::LogStream](#page-56-4) object which is then sub-

25 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-24-0"></span>**7.2 Log Messages**

• the console

• a network

and is discarded.

messages.

load.

tional Cluster supports these logging targets:

with the dynamic parts from the received message.

ior. This applies for the whole [Logging API](#page-9-13).

<span id="page-24-1"></span>**7.2.1 Non-modeled messages**

sages usually the preferred choice in production systems.

modeled messages in a single application at the same time.

• a file on a local file system

sequently filled with message content (i.e. message arguments). Alternatively to [ara::log::Logger::WithLevel](#page-91-2), there are also separate member functions for

Arguments are added to a verbose message by calling an appropriate operator<<

The ara::log Functional Cluster defines such operator<< overloads for all C++ arithmetic types, for bool, for string types, and for a number of ara::core types. Application-defined data types can be logged as well, by providing suitable opera-

Please note that there is no operator<< overload for char, as it might conflict with the overloads for std::uint8\_t or std::int8\_t. The behavior of logging a single char is therefore implementation-defined and will often, but not necessarily, output the

As a workaround, the operator<< overload for ara::core::StringView can be

As the application model allows "annotating" arguments with attributes, the ara::log API for non-modeled messages also supports this. Arguments of certain types can be

The string argument "text" is annotated with a "name" attribute called "identifier". The double argument 4.2 is annotated with a "name" attribute "velocity" and a "unit" of "m/s". These attributes can only be set for some of the built-in types that the ara::log API

Non-modeled messages can also contain information about the location of the log message call in source code. For this purpose, the member function [ara::log::](#page-60-5) [LogStream::WithLocation](#page-60-5) is called with the filename and line number of the call site. These should usually come from the compiler-defined \_\_FILE\_\_ and \_\_LINE\_\_

These are easiest set via a macro-based frontend for ara::log, but no such macro

26 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

annotated with a "name" and possibly also a "unit" attribute. For instance:

supports, i.e. all arithmetic types, bool, strings, and raw data blobs.

creating a [ara::log::LogStream](#page-56-4) object, one per supported log level.

logger.WithLevel(LogLevel::kInfo) << "text" << 4.2;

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

<span id="page-26-0"></span>**[SWS\_LOG\_00008]**

<span id="page-26-1"></span>**[SWS\_LOG\_00009]**

<span id="page-26-2"></span>**[SWS\_LOG\_00010]**

<span id="page-26-3"></span>**[SWS\_LOG\_00011]**

<span id="page-26-4"></span>**[SWS\_LOG\_00012]**

<span id="page-26-5"></span>**[SWS\_LOG\_00013]**

<span id="page-26-6"></span>**[SWS\_LOG\_00130]**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

[log::Logger::WithLevel](#page-91-2) shall be called.c

dTo initiate a [Log message](#page-9-14) with the Log level Fatal, the API [ara::log::Logger::](#page-88-4) [LogFatal](#page-88-4) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object that has

dTo initiate a [Log message](#page-9-14) with the Log level Error, the API [ara::log::Logger::](#page-87-4) [LogError](#page-87-4) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object that has

dTo initiate a [Log message](#page-9-14) with the Log level Warning, the API [ara::log::Log](#page-89-4)[ger::LogWarn](#page-89-4) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object

dTo initiate a [Log message](#page-9-14) with the Log level Info, the API [ara::log::Logger::](#page-88-5) [LogInfo](#page-88-5) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object that has

dTo initiate a [Log message](#page-9-14) with the Log level Debug, the API [ara::log::Logger::](#page-87-5) [LogDebug](#page-87-5) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object that has

dTo initiate a [Log message](#page-9-14) with the Log level Verbose, the API [ara::log::Log](#page-89-5)[ger::LogVerbose](#page-89-5) shall be called. This API returns a [ara::log::LogStream](#page-56-4) object that has to be used by passing arguments via the insert stream operator<<.c

dTo write a Log message with a programmatically determined log level, the API [ara::](#page-91-2)

27 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

that has to be used by passing arguments via the insert stream operator<<.c

to be used by passing arguments via the insert stream operator<<.c

to be used by passing arguments via the insert stream operator<<.c

to be used by passing arguments via the insert stream operator<<.c

to be used by passing arguments via the insert stream operator<<.c

**Store LogStream objects in a variable**:

**Performance remark**:

**Usage examples**:

be covered by the [Logging API](#page-9-13).

<sup>3</sup> // the block is was created

<sup>8</sup> localLogInfo.Flush();

<span id="page-27-0"></span>**7.2.1.1 Message Tags**

Example:

ara::core::StringView.

<sup>2</sup> .WithTag("filter1") <sup>3</sup> .WithTag("filter2")

message in the order of addition.

<sup>1</sup> logger.WithLevel(LogLevel::kInfo)

**Note**:

variable goes out of scope, at the end of the function block.

It is also possible to use the [Logging API](#page-9-13) in an alternative way by storing a [ara::](#page-56-4) [log::LogStream](#page-56-4) object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be fed with data distributed over multiple lines of code. To get the message buffer processed by the [Logging framework](#page-9-10), the [ara::log::LogStream::Flush](#page-60-6) method needs to be called, otherwise the buffer will be processed when the object dies, i.e. when the

Due to the fact that a [ara::log::LogStream](#page-56-4) is no longer created per message but rather could be re-used for multiple messages, the costs for this object creation is paid only once – per log level. How much this really influences the actual performance depends on the [Logging framework](#page-9-10) implementation. However the main goal of this alternative usage of the [Logging API](#page-9-13) is to get the multi-line builder functionality.

It is highly advised NOT to hold global [ara::log::LogStream](#page-56-4) objects in multithreaded Applications, because then concurrent access protection will no longer

<sup>1</sup> Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

<sup>4</sup> Logger& ctx1 = CreateLogger("CTX1", "Context Description CTX1");

Arbitrary "message tags" can be set by calling the member function [ara::log::LogStream::WithTag](#page-61-4) with an argument that is convertible to

Multiple such tags can be added to a message; these tags will then be added to the

28 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<sup>1</sup> // Locally stored LogStream object will process the arguments <sup>2</sup> // until either Flush() is called or it goes out of scope from

<sup>2</sup> ctx0.LogInfo() << "Some log information" << 123;

<sup>5</sup> LogStream localLogInfo = ctx1.LogInfo();

<sup>9</sup> localLogInfo << "a new message..." << 456;

<sup>6</sup> localLogInfo << "Some log information" << 123; <sup>7</sup> localLogInfo << "Some other information";

The length of a tag shall not exceed 255 characters. Only characters from the ASCII

Sometimes it makes sense to represent integer numbers in hexadecimal or binary format instead of decimal format. Similarly, floating-point numbers often should appear

For this purpose, it is possible to "annotate" numerical arguments with formatting hints. Viewer applications can use these hints in order to influence the appearance of the

Formatting hints can be added with the generic [ara::log::Arg](#page-71-2) decorator function,

uses [ara::log::Hex](#page-79-4) to add the "hint" to the message that this argument is supposed to be displayed as a hexadecimal value. The second line additionally adds the hint that

Other functions exist that allow to format as binary, decimal, or octal values, and to

The ara::log Functional Cluster defines a single member function [ara::log::](#page-86-6) [Logger::Log](#page-86-6) for sending modeled messages. Unlike the non-modeled message APIs, it represents a single-call interface, i.e. a single function call passes all arguments to the [ara::log::Logger](#page-84-2) instance and performs all necessary actions to

This has the advantage that the runtime cost for a modeled message that is eventually not being output (because the message's log level does not reach the configured log level threshold) can be made very small: after parameter passing and function call, a single if clause checks the log level threshold and immediately returns if the threshold is not reached. This contrasts with the non-modeled message APIs, where multiple function calls are performed for constructing a message object, even if that is then

29 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

format floating-point values in different ways and with specific precisions.

It is the decision of the viewer application whether to heed these hints.

the hexadecimal number should be displayed with four digits.

<sup>4</sup> << ...;

character set are allowed.

with a certain precision.

received numbers.

for instance:

<span id="page-28-0"></span>**7.2.1.2 Conversion Functions**

<sup>1</sup> mLog.LogInfo() << Arg(42, Hex()); <sup>2</sup> mLog.LogInfo() << Arg(43, Hex(4));

<span id="page-28-1"></span>**7.2.2 Modelled messages**

generate and send the message.

eventually discarded.

<span id="page-29-1"></span>**[SWS\_LOG\_00240]**

<span id="page-29-2"></span>**[SWS\_LOG\_00241]**

<span id="page-29-3"></span>**[SWS\_LOG\_00242]**

<span id="page-29-0"></span>**7.2.2.1 Log message model**

unit are taken from the [SwDataDefProps](#page-106-0).

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

Otherwise, non-verbose messages shall be composed.c

[DltMessage](#page-97-0) that corresponds to the parameter MsgId.c

dIf the API [ara::log::Logger::Log](#page-86-6) is called, the implementation shall use the

dThe given argument types shall be verified during compile time and a compile error

dIf the configuration item [DltLogSink.](#page-95-0)nonVerboseMode is false, all (modeled) [DltMessage](#page-97-0)s sent to this [DltLogSink](#page-95-0) shall be composed as verbose messages.

All modeled messages are defined as [DltMessage](#page-97-0)s, which are aggregated by a [Lo](#page-101-1)[gAndTraceMessageCollectionSet](#page-101-1). Each [DltMessage](#page-97-0) contains a [messageId](#page-97-1), which needs to be unique within an ECU, and the [messageTypeInfo](#page-97-2) denoting the log level, and optionally the [messageSourceFile](#page-97-3) and [messageLineNumber](#page-97-4). The [DltMessage](#page-97-0) aggregates an ordered list of [DltArgument](#page-94-4)s, which in turn aggregate [SwDataDefProps](#page-106-0) in the role [networkRepresentation](#page-94-5). The name of a log message argument is taken from the [shortName](#page-104-0) of the [DltArgument](#page-94-4), while the type and

At design time it is possible to define an [Executable](#page-97-5) with a [SwComponentProto](#page-106-1)[type](#page-106-1) that has a [PortPrototype](#page-102-1) typed by an [LogAndTraceInterface](#page-100-1). Such a [PortPrototype](#page-102-1) is used to describe that the [SwComponentPrototype](#page-106-1) is able to forward logging information onto the external Dlt Log Viewer. The [DltMessage](#page-97-0)s that are used by the [SwComponentPrototype](#page-106-1) are collected in the [LogAndTraceMes-](#page-101-1)

At deployment time a mapping of the [PortPrototype](#page-102-1) typed by a [LogAndTra](#page-100-1)[ceInterface](#page-100-1) to a [DltLogSink](#page-95-0) is described with the [DltLogSinkToPortProto](#page-96-3)[typeMapping](#page-96-3) that takes a [Process](#page-103-0) of the [Executable](#page-97-5) as context into account.

The [DltLogSink](#page-95-0) is referenced by the [LogAndTraceInstantiation](#page-100-0) that in turn is associated with the [DltEcu](#page-95-1) that carries the [ecuId](#page-95-2). The [LogAndTraceInstan](#page-100-0)[tiation](#page-100-0) itself defines with [sessionIdSupport](#page-100-2) whether session IDs are used or not. The [DltLogSinkToPortPrototypeMapping](#page-96-3) defines the [dltSessionId](#page-96-4) and contains a reference to [DltContext](#page-95-3) that defines the [contextId](#page-95-4) and the correspond-

30 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[sageCollectionSet](#page-101-1) that is referenced from the [PortPrototype](#page-102-1).

shall be raised if they do not match to the modeled message argument types .c

ing [contextDescription](#page-95-5). The [Process](#page-103-0) in which the [Executable](#page-97-5) is executed is assigned with the [DltApplication](#page-94-2) that defines the [applicationId](#page-94-1) and the corre-

The [DltLogSink](#page-95-0) defines with the [category](#page-99-0) the type of the output sink: Dlt-LogSinkRemote, DltLogSinkDlt, DltLogSinkFile, DltLogSinkConsole.

In case the [DltLogSink](#page-95-0) has the category DltLogSinkRemote to provide means to forward logging information to a Dlt log channel the [logChannelId](#page-96-5) is defined. In case the [DltLogSink](#page-95-0) has the category DltLogSinkDlt to provide means to forward logging information onto on a specific VLAN the [endpointConfiguration](#page-96-1) is defined in addition to [logChannelId](#page-96-5). The [nonVerboseMode](#page-96-6) describes whether the modeled messages will be sent as verbose messages as if they were non-modeled messages. In case the [DltLogSink](#page-95-0) has the category DltLogSinkFile to provide means to forward logging information to a file in path of a file system a [path](#page-96-2) is defined. In case the [DltLogSink](#page-95-0) has the category DltLogSinkConsole to provide means to forward logging information the console the [bufferOutput](#page-95-6) attribute defines whether a buffer

In case [DltLogSink.](#page-95-0)segmentationSupported is enabled, the messages shall use the segmentation information to segment the log messages when they are larger

To create a [ara::log::Logger](#page-84-2), the application has to call [ara::log::CreateL](#page-73-4)[ogger](#page-73-4) with the ara::core::InstanceSpecifier derived from the manifest (a shortName path from the Executable to a [PortPrototype](#page-102-1) or a mapping derived from

dWhen [ara::log::CreateLogger](#page-73-4) is called with ara::core::InstanceSpecifier as a parameter, the CtxID, AppID, Ecu ID and session ID shall be taken from the model and connections to logging sinks shall be created for the returned [ara::log::Logger](#page-84-2) object. The InstanceSpecifier presents a [PortProto](#page-102-1)[type](#page-102-1) typed by [LogAndTraceInterface](#page-100-1) or [ServiceInterface](#page-105-0) according to con-

dIf the [ara::log::Logger::Log](#page-86-6) function is called on an instance of [ara::log::](#page-84-2)

**Note:** Such an unconnected [ara::log::Logger](#page-84-2) instance can be obtained, for ex-

31 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[Logger](#page-84-2) that has no connection to the model, the call shall be ignored.c

[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-98-0)).

sponding [applicationDescription](#page-94-3).

then the MTU of the Ethernet connection.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

ample, from a call to [ara::log::CreateLogger](#page-74-2)

is used or not.

<span id="page-30-0"></span>**[SWS\_LOG\_00251]**

<span id="page-30-1"></span>**[SWS\_LOG\_00257]**

str\_5286, constr\_5287.c

<span id="page-31-0"></span>**7.2.2.2 ara::log Modeled Message Generation Principle**

ing modeled messages.

<span id="page-31-1"></span>**7.2.2.2.1 Header file directory structure**

<sup>1</sup> <namespace[0]> ... <namespace[n]>

converted to lower case.

within the folder

where:

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<sup>1</sup> <namespace[0]>/<namespace[1]>/.../<namespace[n]>/<name>/

This chapter specifies those C++ header files used directly for modeled messages in an [Adaptive Application](#page-9-3). As part of the Adaptive Platform Methodology, these C++ header files are generated by a workflow tool (ara::log Modeled Message Generator) directly from the [LogAndTraceMessageCollectionSet](#page-101-1) and [DltLogSink](#page-95-0) ARXML configuration as the implementation of type and variable definitions represent-

**Figure 7.2: ara::log Modeled Message Generator**

dThe modeled message header files defined by [\[SWS\\_LOG\\_00245\]](#page-32-2) shall be located

are the namespace names as defined in [LogAndTraceInterface](#page-100-1), converted to lower case, and <name> is [LogAndTraceMessageCollectionSet](#page-101-1).shortName,

32 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-31-2"></span>**[SWS\_LOG\_00244] Modeled message header files directory structure**

<span id="page-32-0"></span>**7.2.2.2.2 Modeled message header file**

<span id="page-32-2"></span>**[SWS\_LOG\_00245] Modeled Message header file name**

<span id="page-32-3"></span>**[SWS\_LOG\_00246] Modeled Message header file existence**

dThe modeled message header file shall use the file name messages.h.c

dOne [LogAndTraceMessageCollectionSet](#page-101-1) shall correspond with one modeled

dThe symbols defining the modeled messages of one [LogAndTraceMessageCol](#page-101-1)[lectionSet](#page-101-1) shall be made exclusively available in the header file defined in

Namespaces are used to separate the symbols defined based on [LogAndTraceMes](#page-101-1)[sageCollectionSet](#page-101-1) from each other to prevent name conflicts and they allow to use

The modeled message header file contains constexpr variable definition and corresponding type definition for the parameters of the API [ara::log::Logger::Log](#page-86-6), and those definitions are defined inside user-defined namespaces to avoid variable or

dBased on the symbol attributes of the ordered [SymbolProps](#page-110-0) aggregated by [Lo](#page-100-1)[gAndTraceInterface](#page-100-1) and [LogAndTraceMessageCollectionSet.](#page-101-1)shortName in role namespace, the C++ namespace of the modeled message header file shall be:

33 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-32-5"></span>**[SWS\_LOG\_00248] Namespaces in the modeled message header files**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

[\[SWS\\_LOG\\_00245\]](#page-32-2), [\[SWS\\_LOG\\_00246\]](#page-32-3)c

<span id="page-32-4"></span>**[SWS\_LOG\_00247] Inclusion of modeled messages**

<span id="page-32-1"></span>**7.2.2.2.3 Contents in the modeled message header file**

<sup>1</sup> namespace <LogAndTraceInterface.namespace[0].symbol> { <sup>2</sup> namespace <LogAndTraceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <LogAndTraceInterface.namespace[n].symbol>{ <sup>5</sup> namespace <LogAndTraceMessageCollectionSet.shortName>{

<sup>7</sup> } // namespace <LogAndTraceMessageCollectionSet.shortName> <sup>8</sup> } // namespace <LogAndTraceInterface.namespace[n].symbol>

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

message header file.c

reasonably short names.

type name collision.

<sup>3</sup> namespace <...> {

<sup>9</sup> } // namespace <...>

<sup>6</sup> ...

<sup>10</sup> } // namespace <LogAndTraceInterface.namespace[1].symbol> <sup>11</sup> } // namespace <LogAndTraceInterface.namespace[0].symbol>

In order to avoid name collisions between types and variables of different [LogAnd-](#page-101-1)[TraceMessageCollectionSet](#page-101-1) in situation where the different [LogAndTraceMes](#page-101-1)[sageCollectionSet](#page-101-1) carry the same shortName, it is highly recommended to place different [LogAndTraceMessageCollectionSet](#page-101-1) into dedicated unique C++ namespaces. This is achieved by attaching corresponding ordered [SymbolProps](#page-110-0) to the [LogAndTraceMessageCollectionSet](#page-101-1) where the ordered [SymbolProps](#page-110-0) differ in

<span id="page-33-1"></span>**[SWS\_LOG\_00249] Modeled message header files multiple inclusion guard**

dThe ara::log Modeled Message Generator shall generate a multiple inclusion guard around the whole header file in each modeled message header file according to

where <path> is the relative path of the header file according to [\[SWS\\_LOG\\_00244\]](#page-31-2) up to but omitting the file extension, with all path components separated by an under-

dFor each [DltMessage](#page-97-0), the modeled message header file shall contain the following

<DltMessageName>Type is an implementation-defined data type for [DltMessage](#page-97-0).c

To use modeled messages, an ARXML file can be used for generating header files

34 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

constexpr static <DltMessageName>Type <DltMessageName>;

which include constexpr variables within corresponding namespaces.

with all namespace names converted to lower-case letters.c

at least one of their symbol attributes.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

score ("\_"), converted to upper-case letters.

<span id="page-33-2"></span>**[SWS\_LOG\_00250] Implementation of DltMessage** *Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

[DltMessage](#page-97-0) variable definition in the same namespace:

<DltMessageName> is [DltMessage](#page-97-0).[shortName](#page-104-0).

**Note:**

the format:

<sup>3</sup> ...

c

where:

<span id="page-33-0"></span>**7.2.2.3 Usage**

<sup>1</sup> #ifndef <path>\_H\_ <sup>2</sup> #define <path>\_H\_

<sup>4</sup> #endif // <path>\_H\_

For instance, if the ARXML representation of the manifest contains the following:

**<SHORT-NAME>**LogAndTraceInterface**</SHORT-NAME>**

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**myapp**</SHORT-NAME>**

**<ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**DltMessage\_SWC**</SHORT-NAME>**

**</ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE>**

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET> <SHORT-NAME>**DltMessages**</SHORT-NAME>**

**<LENGTH>**1**</LENGTH>**

**<SHORT-NAME>**SpeedMsg**</SHORT-NAME>**

**<NETWORK-REPRESENTATION>**

**</NETWORK-REPRESENTATION>**

**<LT-MESSAGE-COLLECTION-TO-PORT-PROTOTYPE-MAPPING> <SHORT-NAME>**DltMessages\_Mapping**</SHORT-NAME>**

/DltMessages\_RPort**</R-PORT-PROTOTYPE-REF> </LT-MESSAGE-COLLECTION-TO-PORT-PROTOTYPE-MAPPING>**

**<SHORT-NAME>**Velocity**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

double**</BASE-TYPE-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

35 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

**<SHORT-NAME>**DltMessages\_RPort**</SHORT-NAME>**

LogAndTraceInterface**</REQUIRED-INTERFACE-TREF>**

**<REQUIRED-INTERFACE-TREF DEST=**"LOG-AND-TRACE-INTERFACE"**>**/AUTOSAR/

**<LOG-AND-TRACE-MESSAGE-COLLECTION-SET-REF DEST=**"LOG-AND-TRACE-MESSAGE -COLLECTION-SET"**>**/AUTOSAR/DltMessages**</LOG-AND-TRACE-MESSAGE-**

**<R-PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/DltMessage\_SWC

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/StdTypes/

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/PhysicalUnits/ Units\_Blueprint/NoUnit**</UNIT-REF>**

**<SYMBOL>**apd**</SYMBOL>**

**<SYMBOL>**myapp**</SYMBOL>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<LOG-AND-TRACE-INTERFACE>**

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS> <SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

**</LOG-AND-TRACE-INTERFACE>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**COLLECTION-SET-REF>**

**<DLT-ARGUMENTS> <DLT-ARGUMENT>**

**</NAMESPACES>**

**<PORTS>**

**</PORTS>**

**<DLT-MESSAGES> <DLT-MESSAGE>**

**<NAMESPACES>**

**</DLT-ARGUMENT> </DLT-ARGUMENTS>**

**</LOG-AND-TRACE-MESSAGE-COLLECTION-SET>**

and the source code contains this code sequence:

<sup>2</sup> #include "apd/myapp/dltmessages/messages.h"

<sup>6</sup> logger.Log(apd::myapp::dltmessages::SpeedMsg, value);

**</DLT-MESSAGE> </DLT-MESSAGES>**

<sup>1</sup> #include "ara/log/logger.h"

apd/myapp/dltmessages/messages.h.

modeled message. For instance:

Supported attributes are:

<span id="page-35-0"></span>**7.2.2.4 Customizing message properties**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

<sup>4</sup> double value= 2.3; <sup>5</sup> Logger& logger = ...

3

sage.

**<MESSAGE-LINE-NUMBER>**0**</MESSAGE-LINE-NUMBER>**

**<MESSAGE-SOURCE-FILE>**source\_file\_path**</MESSAGE-SOURCE-FILE> <MESSAGE-TYPE-INFO>**DLT\_TRACE\_STATE**</MESSAGE-TYPE-INFO>**

then the [DltMessage](#page-97-0) definition will be generated in a given namespace, apd::myapp::dltmessages. For each [LogAndTraceMessageCollectionSet](#page-101-1), an own header file will be generated, like apd/myapp/dltmessages/messages.h. The framework will define a global constexpr variable called SpeedMsg within the namespace apd::myapp::dltmessages in the header file. This variable contains knowledge about the message's modeled aspects, such as parameter types and log level, allowing the ara::log implementation to verify that the number and types of parameters given to [ara::log::Logger::Log](#page-86-6) matches the model of the particular mes-

For using modeled messages, it is necessary to explicitly include the header file for the corresponding [LogAndTraceMessageCollectionSet](#page-101-1). In the example above, it is

Certain properties can be customized for an individual modeled message, by using the separate API [ara::log::Logger::LogWith](#page-90-5) that allows to add attributes to a

Location: file identifier and line number of the location where the log message is being

36 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<sup>1</sup> logger.LogWith(std::make\_tuple(Location(FILE, LINE)), SpeedMsg, 4.2);

Tag: Arbitrary message tag, similar to [ara::log::LogStream::WithTag](#page-61-4)

sent, similar to [ara::log::LogStream::WithLocation](#page-60-5)

L&T module decides based on the knowledge of the lower layer frame length, whether segmentation needs to be used. (case: usage of segmentation for shorter frames needs not to be considered). Overall length of segmented messages is limited to < 2

• FrameType (8bit): FirstFrame, ConsecutiveFrame, LastFrame, AbortFrame;

LastFrame indicates successful transmission of the whole message. Successful reception can be assumed if the accumulated length of the data contained in the segmented frames equals the TotalLength of the FirstFrame. In the BaseHeader the HeaderType (HTYP2).Bit 11 shall be reservered for the SegmentationHeader (WS = WithSegmentation). In the ExtensionHeader the length field of the SegmentationHeader will depend

37 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-36-0"></span>**7.3 Segmentation**

on the FrameType;

bytes (i.e. 16bit header length \* 32bit sequence).

• TotalLength (64bit), only with FirstFrame;

• AbortReason (8bit), only with AbortFrame;

Proposal for the segementation header: (no handshake needed)

• SequenceCounter (32bit), only with ConsecutiveFrame;

AUTOSAR AP R24-11

48

<span id="page-37-0"></span>**7.4 Log and Trace Timestamp**

which is bus agnostic.

information).

time base.c

<span id="page-37-3"></span>**[SWS\_LOG\_00091]**

c

The [Log and Trace](#page-9-2) information is transmitted by means of the [LT protocol](#page-9-5)

This protocol offers the possibility to include a timestamp in each sent message, as long as such messages are sent with an extended header (refer to [\[6\]](#page-10-8) for more

The synchronized time base is supplied by the Time Synchronization [Functional](#page-9-8) [Cluster](#page-9-8). The now() method is used by the [Adaptive Applications](#page-9-3) in order to

According to the requirement [TPS\_MANI\_03162], the reference time base is derived

d[Log and Trace](#page-9-2) should have accesss to a synchronized time base. The attribute [timeBaseResource](#page-100-3) in [LogAndTraceInstantiation](#page-100-0) shall be used to identify the

dIf the time base resource is referenced by the Log and Trace module in the manifest configuration [LogAndTraceInstantiation](#page-100-0).[timeBaseResource](#page-100-3), the current

dWhen the CreateLogger() function is called, [Log and Trace](#page-9-2) shall send a message, "local time base used" in case the used time base is a local time base or "global time base used" in case the used time base is a globally synchronized time base.

38 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

timestamp information shall be included in each DLT message, otherwise not.c

retrieve the current time from the TS (refer to [\[8\]](#page-10-10) for more information).

from the machine manifest [timeBaseResource](#page-100-3).

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

<span id="page-37-1"></span>**[SWS\_LOG\_00082] Access Synchronized Time Base**

<span id="page-37-2"></span>**[SWS\_LOG\_00083] Use Timestamps in Log Messages**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00017](#page-15-3)

<span id="page-38-0"></span>**7.5 Log and Trace data loss prevention**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00030](#page-15-4)

prevent the data loss during its continuous transmission.c

dWhen [Log and Trace](#page-9-2) receives simultaneously a high load of trace information generated by multiple [Adaptive Applications](#page-9-3), it shall buffer this data internally to

Tracing is crucial for a successful and effective application development and is needed, for determination of the timing behavior of their Applications. Tracing of the behavior of the Adaptive Platform and of [Adaptive Applications](#page-9-3) has paramount advantage when analyzing information flow for numerous reasons, from debugging to measuring

Log & Trace introduces an overhead in the application. This overhead may influence the behavior of the application and uses resources as memory, execution time etc. On the other hand there are different uses cases during development of an application and running the application in the field. Thus sometimes it is necessary to log as many data as possible while the resources don't matter and sometimes the used resources have to be as little as possible. To achieve different goals, the different configurations of the

The precompile configuration configures the Log & Trace that none or minimal runtime overhead does exist in the application. Dedicated trace points can be enabled or disabled before the building of the application. Even so it is possible to configure trace points to use special trace capabilities of the environment. This guarantees minimal runtime overhead during the tweaking performance of the system. The static configuration is part of the deployed application. Certain configuration items i.e. the Log & Trace sinks that are not changeable when the application is running. Checks or initialization is done once when the application is started. The dynamic configuration introduces the most overhead because the checks or initialization has to be done each

The trace methods are integrated in the ara::log Functional Cluster. For [Adaptive](#page-9-3) [Application](#page-9-3) the trace is identical to the use of the API for modeled messages. This chapter specifies internal handling of the trace to provide a clear interface between the

39 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

communication latencies to profiling different communication events.

Log & Trace should be considered. These configurations include:

• Precompile configuration,

• Static configuration,

time a Log & Trace is called.

• Dynamic configuration.

<span id="page-38-2"></span>**[SWS\_LOG\_00095]**

<span id="page-38-1"></span>**7.6 Tracing**

DLT

Console

File

ARTI (light weight C API)

OS/ARTI API

ara::log/ARTI API

AUTOSAR stack vendor and the trace tool vendor. It further shows special adaptions

ara::log

**Figure 7.3: Overview of Tracing**

The OS/ara::log Adapter adapts the trace functionality of the operating system to ara::log. Typically this adapter may be implemented as an additional daemon that maps kernel trace events to ara::log messages. This consumes runtime resources but provides the full flexibility of ara::log. The OS/ara::log Adapter is specified in [\[9,](#page-10-11) SWS

The ara::log/Trace is configured with precompile configuration to allow only minimal or no overhead in the running application. Tracing with ara::log/Trace uses modeled

From application side the tracing is identical to logging modeled messages. The mod-

Based on the [TraceSwitchConfiguration](#page-110-1) aggregated by [Executable](#page-97-5)[.](#page-97-6) [traceSwitchConfiguration](#page-97-6) and the MsgId the messages are further provided to

40 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

eled messages and its parameters are arguments of the modeled logging API:

<sup>2</sup> Log(const MsgId& msg\_id, const Params& ...params) noexcept;

ara::log/trace API (enhancement of ara::log)

and specifies the configuration of the [ARTI-trace](#page-9-7).

Application Level (AA)

System Level (FC)

OS/ara::log Adapter

OS/ARTI Adapter

OperatingSystemInterface] chapter OS/ara::log Adapter.

<span id="page-39-1"></span>**7.6.2 Precompile configuration of ara::log/Trace**

<sup>1</sup> template< typename MsgId, typename ... Params >

<span id="page-39-0"></span>**7.6.1 OS/ara::log Adapter**

messages to signal events.

POSIX/OS Level

AUTOSAR AP R24-11

Specification Sample Implementation

the logger or/and to [apext::log::TraceArti](#page-113-6). If only [apext::log::TraceArti](#page-113-6) is configured, then this message can be used for performance measurement without the overhead of log. If only log is configured, or if a message is not configured for

dModeled messages shall be routed to the logger if [Executable](#page-97-5).[traceSwitchCon](#page-97-6)[figuration](#page-97-6) is configured to [traceSwitchLog](#page-111-0) for that message or if there is no entry in [Executable](#page-97-5).[traceSwitchConfiguration](#page-97-6) for that message. The evalua-

dModeled messages shall be routed to [apext::log::TraceArti](#page-113-6) if [Executable](#page-97-5)[.](#page-97-6) [traceSwitchConfiguration](#page-97-6) is configured to [traceSwitchArti](#page-110-2) for that mes-

dModeled messages shall be routed to [apext::log::TraceArti](#page-113-6) and to the logger if [Executable](#page-97-5).[traceSwitchConfiguration](#page-97-6) is configured to [traceSwitchAr](#page-110-3)[tiAndLog](#page-110-3) for that message. The evaluation of routing shall be done at compile time.c

dModeled messages shall be discarded if [Executable](#page-97-5).[traceSwitchConfigura](#page-97-6)[tion](#page-97-6) is configured to [traceSwitchNone](#page-111-1) for that message. The evaluation of routing

If any message has to be routed the [apext::log::TraceArti](#page-113-6), then the header file trace\_arti\_spec.h has to be included there. trace\_arti\_spec.h contains he generated specialization of [apext::log::TraceArti](#page-113-6). trace\_arti\_spec.h is

<sup>2</sup> void TraceArti( const MsgId& msg\_id, const Params& ...params ) noexcept

41 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Upstream requirements:* [RS\\_LT\\_00059,](#page-16-4) [RS\\_LT\\_00060,](#page-16-5) [RS\\_LT\\_00061,](#page-16-6) [RS\\_LT\\_00062](#page-16-7)

*Upstream requirements:* [RS\\_LT\\_00059,](#page-16-4) [RS\\_LT\\_00060,](#page-16-5) [RS\\_LT\\_00061,](#page-16-6) [RS\\_LT\\_00062](#page-16-7)

*Upstream requirements:* [RS\\_LT\\_00059,](#page-16-4) [RS\\_LT\\_00060,](#page-16-5) [RS\\_LT\\_00061,](#page-16-6) [RS\\_LT\\_00062](#page-16-7)

*Upstream requirements:* [RS\\_LT\\_00059,](#page-16-4) [RS\\_LT\\_00060,](#page-16-5) [RS\\_LT\\_00061,](#page-16-6) [RS\\_LT\\_00062](#page-16-7)

sage. The evaluation of routing shall be done at compile time.c

located in the directory of the generated modeled messages.

<sup>1</sup> template< typename MsgId, typename ... Params >

is declared in apext/log/trace\_arti.h.

<span id="page-40-2"></span>**[SWS\_LOG\_20003] Route Trace to ARTI and Logger**

tracing, then the message is provided directly to the logger.

<span id="page-40-0"></span>**[SWS\_LOG\_20001] Route Trace to Logger**

tion of routing shall be done at compile time.c

<span id="page-40-1"></span>**[SWS\_LOG\_20002] Route Trace to ARTI**

<span id="page-40-3"></span>**[SWS\_LOG\_20004] Discard Trace**

shall be done at compile time.c

The base template function

<sup>3</sup> { <sup>4</sup> }

The spezializations of the function [apext::log::TraceArti](#page-113-6) are generated by the code generator of the trace tool vendor. These generated functions are based on the configuration of the trace tool. The generated header file is named trace\_arti\_spec.h and is located where the header files of the modeled messeges are located. Specializations of [apext::log::TraceArti](#page-113-6) are used to adapt the API to the capabilities of the used trace tool. For example, the basic trace features of the

Example message routing for minimal overhead can be achieved with the decorator pattern and template specialization. Hereby the ara::log::Logger decorates the

42 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

system like LTTNG can also serve as "trace tool".

LoggerImpl:

Note: separate path before filtering, because filtering is done in TraceArti, based on msg\_id

**Figure 7.4: Example program flow of ara::log/Trace**

The program flow is as follows: The application or functional cluster calls logger.Log(). This forwards the message to TraceSwitch(), which is a MsgId based, compile-time filter that forwards the call to the trace implementation of the trace tool [\(](#page-113-6) [apext::log::TraceArti](#page-113-6)) and/or to the log implementation (LoggerImpl.Log()),

43 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Yes

TraceArti

buildDltMessage()

sendDltMessageToSink()

No

Note: separate switch because this is static configuration at compile time based on template specialization

logger.Log( msg\_id, params)

TraceSwitch

loggerimpl.Log( msg\_id, params)

DLT\_LOGSINK\_ARTI == DltLogSink.category?

Filter: ( 0 == msg\_id.mstp\_mtin & logmask ) ?

Yes

end

Yes

depending on the configuration. The entire switching is based on template specializa-

The following example of the ara::log::Logger implementation for modeled messages uses [apext::log::TraceArti](#page-113-6) to trace to ARTI, and LoggerImpl to log to

void Log(const MsgId& msg\_id, const Params& ... params) noexcept

tion and is done at compile time. It does not cost any runtime.

template< typename MsgId, typename ... Params >

template< typename MsgId, typename ... Params >

LoggerImpl m\_impl; // the decoreated class

template< typename MsgId, typename ... Params >

const Params& ...params ) noexcept;

logger.Log( msg\_id, params ... );

void TraceSwitch( LoggerImpl& logger,

TraceArti( msg\_id, params... );

calls the specified [apext::log::TraceArti](#page-113-6).

template< typename ... Params >

TraceSwitch( m\_impl, msg\_id, params ... );

class LoggerImpl // the decorated logger

// .... do the dlt logging here

class Logger // the decoration

{

{

 } }; 

{

};

{

}

{

}

msg\_id,

public:

public:

{

 } private:

the standard log path. MsgId is generated out of the message model.

// all other functions are forwarded to the decorated m\_impl

void Log(const MsgId& msg\_id, const Params& ...params) noexcept

The decorated logger.Log() calls the calls TraceSwitch function template.

// by default (no specialization) the decorated logger is called

const ExecutionManagerProcessStateChangeMsgType&

In case of ExecutionManagerProcessStateChangeMsgType the TraceSwitch

TraceSwitch is used to configure the routing of the message at compile time, based on its type. This allows to configure the routing for each message separately, which gives the possibility to route messages based on use case, e.g. performance measurement.

44 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

void TraceSwitch( LoggerImpl& logger, const MsgId& msg\_id,

// specialized with ExecutionManagerProcessStateChangeMsgType

const Params& ...params ) noexcept

The TraceSwitch is generated by the code generator of the AUTOSAR-Stack vendor. The generated header file should be located in the same directory where the modeled

Modeled ara::log messages can be routed to ARTI trace as additional log sink beside console, file and network. This allows the trace to be configured statically. The ARTI

The ARTI output binding is set by using the value DLT\_LOGSINK\_ARTI for a [Dlt-](#page-95-0)[LogSink](#page-95-0) referenced by [LogAndTraceInstantiation](#page-100-0). In this case all modeled messages are forwarded to [apext::log::TraceArti](#page-113-6) with all variadic parameters.

The call of [apext::log::TraceArti](#page-113-6) should be done before the message is being formated or filtered by the verbosity because the filtering for ARTI is done by the

[Log and Trace](#page-9-2) has built-in support for console output and file output. In addition to that, it supports a "remote" backend, which represents a network-based sink. A typical choice on an AUTOSAR Machine is the [LT protocol](#page-9-5), but other backends can also

This section defines the mapping of the abstract ara::log API to such backends.

The console output binding is set by using the value DLT\_LOGSINK\_CONSOLE for a

Please note that many aspects of the console output are currently implementationdefined. This includes, for instance, the general layout of messages, the format of timestamps, and which elements from the DLT message header are being output at

45 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[DltLogSink](#page-95-0) referenced by [LogAndTraceInstantiation](#page-100-0).

trace can be switched on and off without recompiling the application.

generated [apext::log::TraceArti](#page-113-6) or by the trace tool itself.

messages are located.

<span id="page-44-1"></span>**7.7 Output Bindings**

be supported by vendors.

<span id="page-44-3"></span>**7.7.2 Console binding**

<span id="page-44-4"></span>**7.7.2.1 General**

all.

<span id="page-44-2"></span>**7.7.1 Overview**

<span id="page-44-0"></span>**7.6.3 Static configuration of ara::log/Trace**

<span id="page-45-1"></span>**[SWS\_LOG\_00227] Newline addition in console output**

<span id="page-45-2"></span>**[SWS\_LOG\_00228] Argument separation in console output**

mLog.LogInfo() << "speed" << 4.1 << "m/s";

<span id="page-45-3"></span>**[SWS\_LOG\_00229] Display of argument attributes in console output**

where each " " represents a single space character.

*Upstream requirements:* [RS\\_LT\\_00056,](#page-16-8) [RS\\_LT\\_00002](#page-15-5)

dThe [Logging framework](#page-9-10) shall append an EOL sequence to each message in con-

dWhen a message contains more than one payload argument, any two payload arguments shall be separated by a single space character (U+0020) in console output.c

dIf a payload argument contains a "name" attribute, then the "name" attribute shall be prepended to the argument value, and separated from the value with a colon character (U+003a). If a payload argument contains a "unit" attribute, then the "unit" attribute shall be appended to the argument value, and separated from the value with a colon

Example: speed:42.1:km/h, where "speed" is the value of the "name" attribute, and

The following subsections details how the data types that are supported by the ara::log

46 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

<span id="page-45-0"></span>**7.7.2.2 Message arguments**

Example: A log call such as:

character (U+003a) as well.c

"km/h" is the value of the "unit" attribute

API are being represented in console output.

will result in this output: ... speed 4.1 m/s

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

sole output.c

<span id="page-46-0"></span>**7.7.2.2.1 bool**

<span id="page-46-4"></span>**[SWS\_LOG\_00230] Console output of bool values**

<span id="page-46-1"></span>**7.7.2.2.2 ara::core::Span<const ara::core::Byte>**

<span id="page-46-5"></span>**[SWS\_LOG\_00231] Console output of raw binary data**

<span id="page-46-6"></span>**[SWS\_LOG\_00232] Console output of InstanceSpecifier values**

(U+0030) for false, or "1" (U+0031) for true.c

dA message argument value of bool type shall be output to console as the string "0"

dA message argument value of type ara::core::Span<const ara::core:: Byte> shall be output to console as a sequence of hexadecimal octets separated

dA message argument value of type ara::core::InstanceSpecifier shall be

dA message argument value of type std::chrono::duration shall be output to console as a decimal integer value, followed by the duration's unit in SI notation, for at least these unit dimensions: std::nano, std::micro, std::milli, std::centi, std::deci, std::ratio<1>, std::deca, std::hecto,

47 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

output to console as the result of calling InstanceSpecifier::ToString.c

<span id="page-46-7"></span>**[SWS\_LOG\_00233] Console output of std::chrono::duration values**

*Note: The SI metric prefix for "micro" may be "µ" or simply "u".*

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

by apostrophe characters (U+0027).c

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

<span id="page-46-3"></span>**7.7.2.2.4 std::chrono::duration**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

std::kilo, std::mega, std::giga.c

Example: 48'65'6c'6f

<span id="page-46-2"></span>**7.7.2.2.3 InstanceSpecifier**

The file output binding is set by using the value DLT\_LOGSINK\_FILE for a [Dlt-](#page-95-0)

An output binding for the DLT protocol is set by using the value DLT\_LOGSINK\_- NETWORK or DLT\_LOGSINK\_DLT for a [DltLogSink](#page-95-0) referenced by [LogAndTrace-](#page-100-0)

The [LT protocol](#page-9-5) supports the exact same log levels as ara::log does. There is

dA log level attribute of a [DltMessage](#page-97-0) shall be translated into the [LT protocol](#page-9-5) log

The following subsections details how the data types that are supported by the ara::log

dA message argument of bool type shall be output as a DLT message payload argu-

48 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

therefore a 1:1 mapping of ara::log log levels to [LT protocol](#page-9-5) log levels.

[LogSink](#page-95-0) referenced by [LogAndTraceInstantiation](#page-100-0).

<span id="page-47-6"></span>**[SWS\_LOG\_00234] Translation of log levels**

API are being represented in the [LT protocol](#page-9-5).

<span id="page-47-7"></span>**[SWS\_LOG\_00235] DLT output of bool values**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

level with the same name.c

<span id="page-47-4"></span>**7.7.4.3 Message arguments**

<span id="page-47-5"></span>**7.7.4.3.1 bool**

ment of type BOOL.c

The appearance of the "file" output is currently implementation-defined.

Example: 42ns

<span id="page-47-0"></span>**7.7.3 File binding**

<span id="page-47-1"></span>**7.7.4 DLT binding**

<span id="page-47-2"></span>**7.7.4.1 General**

[Instantiation](#page-100-0).

<span id="page-47-3"></span>**7.7.4.2 Log level**

<span id="page-48-0"></span>**7.7.4.3.2 string types**

encoding.c

<span id="page-48-4"></span>**[SWS\_LOG\_00236] DLT output of string values** *Upstream requirements:* [RS\\_LT\\_00025,](#page-15-6) [RS\\_LT\\_00002](#page-15-5)

<span id="page-48-1"></span>**7.7.4.3.3 ara::core::Span<const ara::core::Byte>**

<span id="page-48-5"></span>**[SWS\_LOG\_00237] DLT output of raw binary data**

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

*Upstream requirements:* [RS\\_LT\\_00002](#page-15-5)

<span id="page-48-3"></span>**7.8 Functional Cluster Lifecyle**

<span id="page-48-2"></span>**7.7.4.3.4 InstanceSpecifier**

dA message argument of type const char\* or ara::core::StringView shall be output as a DLT message payload argument of type STRG, with TYFM set to UTF-8

dA message argument of type ara::core::Span<const ara::core::Byte>

dA message argument of type InstanceSpecifier shall be output as a DLT message payload argument of type STRG, with TYFM set to UTF-8 encoding, consisting

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

49 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

shall be output as a DLT message payload argument of type RAWD.c

<span id="page-48-6"></span>**[SWS\_LOG\_00238] DLT output of InstanceSpecifier values**

of the result of calling InstanceSpecifier::ToString.c

defined in [\[4\]](#page-10-6) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

In order to initialize the Logging framework, mandatory information needs to be provided to the [Logging framework](#page-9-10). These information are extracted from the application execution manifest and the AUTOSAR Meta-Model. Initialization of the Logging framework (via ara::core::Initialize) is mandatory before usage of any

dLog messages that are logged while the [Logging framework](#page-9-10) is not able to process them (e.g. daemon communication is not established, [Logging framework](#page-9-10) not yet fully initialized) shall be queued. The queue size is defined by [logSink](#page-100-4).[queueSize](#page-96-7).

**Note**: after ara::core::Deinitialize() is called, the application has to stop using the logging api. It also means that no further messages can be logged anymore.

dWhen ara::core::Deinitialize() is called, the [Logging framework](#page-9-10) shall

50 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00001\]](#page-49-5) also applies in case of a crash of the log daemon.

This functional cluster does not define any security events.

<span id="page-49-0"></span>**7.8.1 Startup**

ara::log API.

<span id="page-49-1"></span>**7.8.2 Shutdown**

<span id="page-49-6"></span>**[SWS\_LOG\_00123]**

<span id="page-49-2"></span>**7.8.3 Daemon crash**

<span id="page-49-3"></span>**7.9 Reporting**

<span id="page-49-4"></span>**7.9.1 Security Events**

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

pass all queued messages to configured log sinks.c

<span id="page-49-5"></span>**[SWS\_LOG\_00001] Queue Log Messages**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00052](#page-16-9)

If this size is exceeded the oldest entries shall be discarded.c

This functional cluster does not define any non-verbose log messages (i.e., modelled

This functional cluster does not define any violation messages (i.e., DLT messages

This functional cluster does not define any production errors (i.e., Diagnostic Events).

51 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

logged for Violations according to [SWS\_CORE\_00021]).

<span id="page-50-0"></span>**7.9.2 Log Messages**

<span id="page-50-1"></span>**7.9.3 Violation Messages**

<span id="page-50-2"></span>**7.9.4 Production Errors**

DLT messages).

<span id="page-51-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

52 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-52-0"></span>**8.1 Header: ara/log/common.h**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-52-5"></span>**[SWS\_LOG\_00098] Definition of API enum ara::log::ClientState**

*Syntax:* enum class ClientState : std::int8\_t {...};

*Description:* Client state representing the connection state of an external client. .

<span id="page-52-4"></span>**[SWS\_LOG\_00018] Definition of API enum ara::log::LogLevel**

*Syntax:* enum class LogLevel : std::uint8\_t {...};

<span id="page-52-6"></span>kOff= 0x00 No logging.

kFatal= 0x01 Fatal error, not recoverable.

kError= 0x02 Error with impact to correct functionality.

53 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

kWarn= 0x03 Warning if correct behavior cannot be ensured. 5

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

kNotConnected No remote client detected.

kConnected Remote client is connected.

kUnknown= -1 DLT back-end not up and running yet, state cannot be determined.

<span id="page-52-2"></span>**8.1.1.1 Enumeration: ClientState**

<span id="page-52-1"></span>**8.1.1 Non-Member Types**

*Kind:* enumeration

*Symbol:* ClientState *Underlying type:* std::int8\_t

<span id="page-52-3"></span>**8.1.1.2 Enumeration: LogLevel**

*Kind:* enumeration

*Symbol:* LogLevel *Underlying type:* std::uint8\_t

*Header file:* #include "ara/log/common.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

*Header file:* #include "ara/log/common.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

d

*Values:*

c

d

*Values:*

4

kDebug= 0x05 Detailed information for programmers.

<span id="page-53-4"></span>**[SWS\_LOG\_00125] Definition of API function ara::log::operator<<**

Rep, Period > &value) noexcept;

*Parameters (inout):* out the LogStream object into which to add the value

*Template param:* Rep arithmetic type representing the number of ticks in this duration

54 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Description:* List of possible severity levels .

<span id="page-53-0"></span>**8.2 Header: ara/log/log\_stream.h**

<span id="page-53-1"></span>**8.2.1 Non-Member Functions**

*Upstream requirements:* [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* namespace ara::log

*Return value:* LogStream & out

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Syntax:* template <typename Rep, typename Period>

*Parameters (in):* value the duration instance to log

*Description:* Write a std::chrono::duration instance into the message.

<span id="page-53-2"></span>**8.2.1.1 Other**

<span id="page-53-3"></span>**8.2.1.1.1 operator<<**

*Kind:* function

c

d

c

kInfo= 0x04 Informational, providing high level understanding.

kVerbose= 0x06 Extra-verbose debug messages (highest grade of information)

[LogStream](#page-56-4) & operator<< [\(LogStream](#page-56-4) &out, const std::chrono::duration<

Period a std::ratio type representing the tick period of the clock, in seconds

<span id="page-54-0"></span>**8.2.1.1.2 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-54-1"></span>**8.2.1.1.3 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* namespace ara::log

*Parameters (in):* value to log

*Return value:* LogStream & out

*Description:* Write a raw pointer into the message.

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* namespace ara::log

*Return value:* LogStream & out

<span id="page-54-2"></span>**[SWS\_LOG\_00126] Definition of API function ara::log::operator<<**

Specifier &value) noexcept;

*Parameters (in):* value the InstanceSpecifier to log

*Description:* Write a core::InstanceSpecifier into the message.

*Syntax:* [LogStream](#page-56-4) & operator<< [\(LogStream](#page-56-4) &out, const ara::core::Instance

*Parameters (inout):* out the LogStream object into which to add the value

<span id="page-54-3"></span>**[SWS\_LOG\_00127] Definition of API function ara::log::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< [\(LogStream](#page-56-4) &out, const void \*value) noexcept;

55 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Parameters (inout):* out the LogStream object into which to add the value

<span id="page-55-0"></span>**8.2.1.1.4 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-55-1"></span>**8.2.1.1.5 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-55-2"></span>**[SWS\_LOG\_00063] Definition of API function ara::log::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< [\(LogStream](#page-56-4) &out, [LogLevel](#page-52-6) value) noexcept; *Parameters (in):* value LogLevel enum parameter as text to be appended to the internal message buffer.

*Parameters (inout):* out LogStream Object which is used to append the logged LogLevel (value) to

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* namespace ara::log

*Return value:* LogStream & \*this

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

noexcept;

*Parameters (in):* ec the ErrorCode instance to log

*Description:* Write a core::ErrorCode instance into the message.

and the integral error code number.

*Header file:* #include "ara/log/log\_stream.h" *Scope:* namespace ara::log

*Return value:* LogStream & out

*Description:* Appends LogLevel enum parameter as text into message.

<span id="page-55-3"></span>**[SWS\_LOG\_00124] Definition of API function ara::log::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< [\(LogStream](#page-56-4) &out, const core::ErrorCode &ec)

56 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

When output to the console, the ErrorCode shall be shown in an implementation-defined way as a String holding the result of ErrorCode:Domain().Name() (i.e. the ErrorDomain's Shortname),

*Parameters (inout):* out the LogStream object into which to add the value

<span id="page-56-0"></span>**8.2.2 Class: Argument**

*Kind:* class

*Symbol:* Argument

<span id="page-56-1"></span>**8.2.3 Class: LogStream**

*Kind:* class

*Symbol:* LogStream

d

c

d

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

*Syntax:* template <typename T>

<span id="page-56-3"></span>**[SWS\_LOG\_00261] Definition of API class ara::log::Argument**

<span id="page-56-5"></span>class Argument final {...};

<span id="page-56-2"></span>**[SWS\_LOG\_00173] Definition of API class ara::log::LogStream**

makes use of already supported types.

*Description:* Represents a [Log message](#page-9-14), allowing stream operators to be used for appending data.

message buffer is ready to be processed by the Logging framework.

5

57 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Normally [Application process](#page-9-15)es would not use this class directly. Instead one of the log methods provided in the main [Logging API](#page-9-13) shall be used. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to use this class directly is, if the user wants to hold a [ara::log::LogStream](#page-56-4) object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See the [ara::log::LogStream::Flush](#page-60-6) method for further information. Once this temporary object gets out of scope, its destructor takes care that the

The [ara::log::LogStream](#page-56-4) class supports natively the formats stated in sections [8.2.1](#page-53-1) and [8.2.3.1.2,](#page-60-0) it can be easily extended for other derived types by providing a stream operator that

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/log\_stream.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

*Syntax:* class LogStream final {...};

<span id="page-56-4"></span>**Note:**

The setup of this class is implementation-defined.

*Template param:* typename T the argument payload type *Description:* Wrapper type for holding a payload argument with its attributes.

4

return (out << value.foo << value.bar);

// Producing the output "42 the answer is."

<span id="page-57-3"></span>**[SWS\_LOG\_00174] Definition of API function ara::log::LogStream::LogStream**

58 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

LogStream& operator<<(LogStream& out, const MyCustomType& value) {

Logger& ctx0 = CreateLogger("CTX0", "Context Description CTX0");

ctx0.LogDebug () << MyCustomType{42, " the answer is."};

struct MyCustomType { int8\_t foo;

};

}

<span id="page-57-0"></span>**8.2.3.1 Public Member Functions**

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Description:* The copy constructor is deleted.

*Syntax:* LogStream (const LogStream &)=delete;

<span id="page-57-2"></span>**8.2.3.1.1.1 Copy Constructor**

*Kind:* function

<span id="page-57-1"></span>**8.2.3.1.1 Special Member Functions**

ara::core::String bar;

*Example:*

c

d

c

<span id="page-58-0"></span>**8.2.3.1.1.2 Move Constructor**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

function.

<span id="page-58-1"></span>**8.2.3.1.1.3 Copy Assignment Operator**

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Description:* The copy assignment operator is deleted.

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Kind:* function

*DIRECTION NOT DEFINED*

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Syntax:* LogStream (LogStream &&) noexcept;

LogStream && --

<span id="page-58-3"></span>**[SWS\_LOG\_00176] Definition of API function ara::log::LogStream::LogStream**

*Description:* The move constructor is treated in a way that allows returning an instance from a function.

<span id="page-58-2"></span>**[SWS\_LOG\_00175] Definition of API function ara::log::LogStream::operator=**

59 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* [LogStream](#page-56-4) & operator= (const [LogStream](#page-56-4) &)=delete;

Typically, the move constructor is only declared, but not defined. This allows a C++14-compliant compiler to use RVO (Return Value Optimization) to return an instance from a factory-like

<span id="page-59-0"></span>**8.2.3.1.1.4 Move Assignment Operator**

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Description:* The move assignment operator is deleted.

*Syntax:* [LogStream](#page-56-4) & operator= [\(LogStream](#page-56-4) &&)=delete;

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Kind:* function

<span id="page-59-1"></span>**8.2.3.1.1.5 Destructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe *Description:* Destructor.

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4) *Syntax:* ~LogStream () noexcept;

d

c

d

c

<span id="page-59-2"></span>**[SWS\_LOG\_00177] Definition of API function ara::log::LogStream::operator=**

<span id="page-59-3"></span>**[SWS\_LOG\_00262] Definition of API function ara::log::LogStream::~LogStream**

60 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-60-0"></span>**8.2.3.1.2 Member Functions**

*Kind:* function

*Return value:* None

<span id="page-60-2"></span>**8.2.3.1.2.2 WithLocation**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4) *Syntax:* void Flush () noexcept;

<span id="page-60-6"></span>**Note:**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Parameters (in):* file the source file identifier

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Add source file location into the message.

<span id="page-60-3"></span>**[SWS\_LOG\_00039] Definition of API function ara::log::LogStream::Flush**

*Description:* Sends out the current log buffer and initiates a new message stream.

Calling [ara::log::LogStream::Flush](#page-60-6) is only necessary if the [ara::log::LogStream](#page-56-4) object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of function block) then the flushing operation will be done internally by the destructor. It is important to note that the [ara::log::LogStream::Flush](#page-60-6) command does not empty the

buffer, but it forwards the buffer's current contents to the [Logging framework](#page-9-10).

<span id="page-60-4"></span>**[SWS\_LOG\_00129] Definition of API function ara::log::LogStream::WithLocation**

*Syntax:* [LogStream](#page-56-4) & WithLocation (core::StringView file, int line) noexcept;

61 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-60-5"></span>line the source file line number

<span id="page-60-1"></span>**8.2.3.1.2.1 Flush**

d

c

d

c

<span id="page-61-0"></span>**8.2.3.1.2.3 WithPrivacy**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-61-1"></span>**8.2.3.1.2.4 WithTag**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4) *Syntax:* template <typename T>

*Return value:* LogStream & \*this

*Description:* Set the message's privacy level.

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Add the given single tag to the current message.

<span id="page-61-3"></span>**[SWS\_LOG\_00258] Definition of API function ara::log::LogStream::WithPrivacy**

[LogStream](#page-56-4) & WithPrivacy (T value) noexcept; *Parameters (in):* value a (project-specific) value to add as privacy level of the message template

<span id="page-61-2"></span>**[SWS\_LOG\_00132] Definition of API function ara::log::LogStream::WithTag**

62 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* [LogStream](#page-56-4) & WithTag (core::StringView tag) noexcept; *Parameters (in):* tag the tag text to attach to the current message

<span id="page-61-4"></span>A program that calls this function with a T that is neither an integral nor an enum type is ill-formed. Only the lower 8 bits of value are used, any higher-level bits are ignored.

<span id="page-62-0"></span>**8.2.3.1.2.5 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-62-1"></span>**8.2.3.1.2.6 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 8 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 16 bit parameter into message.

<span id="page-62-2"></span>**[SWS\_LOG\_00041] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::uint8\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-62-3"></span>**[SWS\_LOG\_00042] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::uint16\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

63 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-63-0"></span>**8.2.3.1.2.7 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-63-1"></span>**8.2.3.1.2.8 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 32 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes unsigned int 64 bit parameter into message.

<span id="page-63-2"></span>**[SWS\_LOG\_00043] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::uint32\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-63-3"></span>**[SWS\_LOG\_00044] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::uint64\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

64 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-64-0"></span>**8.2.3.1.2.9 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-64-1"></span>**8.2.3.1.2.10 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes signed int 8 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Syntax:* [LogStream](#page-56-4) & operator<< (bool value) noexcept;

*Description:* Appends given value to the internal message buffer.

*Parameters (in):* value Value to be appended to the internal message buffer.

65 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

<span id="page-64-3"></span>**[SWS\_LOG\_00045] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::int8\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-64-2"></span>**[SWS\_LOG\_00040] Definition of API function ara::log::LogStream::operator<<**

<span id="page-65-0"></span>**8.2.3.1.2.11 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-65-1"></span>**8.2.3.1.2.12 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes signed int 64 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes signed int 32 bit parameter into message.

<span id="page-65-3"></span>**[SWS\_LOG\_00048] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::int64\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-65-2"></span>**[SWS\_LOG\_00047] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::int32\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

66 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-66-0"></span>**8.2.3.1.2.13 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-66-1"></span>**8.2.3.1.2.14 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes signed int 16 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Syntax:* [LogStream](#page-56-4) & operator<< (float value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

67 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes float 32 bit parameter into message.

<span id="page-66-2"></span>**[SWS\_LOG\_00046] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (std::int16\_t value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-66-3"></span>**[SWS\_LOG\_00049] Definition of API function ara::log::LogStream::operator<<**

<span id="page-67-0"></span>**8.2.3.1.2.15 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-67-1"></span>**8.2.3.1.2.16 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Syntax:* [LogStream](#page-56-4) & operator<< (double value) noexcept;

*Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-67-3"></span>**[SWS\_LOG\_00062] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (const ara::core::StringView value) noexcept;

68 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Parameters (in):* value Value to be appended to the internal message buffer.

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes float 64 bit parameter into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes ara::core::StringView into message.

<span id="page-67-2"></span>**[SWS\_LOG\_00050] Definition of API function ara::log::LogStream::operator<<**

<span id="page-68-0"></span>**8.2.3.1.2.17 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-68-1"></span>**8.2.3.1.2.18 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Writes null terminated UTF8 string into message.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4)

*Return value:* LogStream & \*this

*Description:* Write a byte sequence into message.

<span id="page-68-2"></span>**[SWS\_LOG\_00051] Definition of API function ara::log::LogStream::operator<<**

<span id="page-68-3"></span>**[SWS\_LOG\_00128] Definition of API function ara::log::LogStream::operator<<**

*Syntax:* [LogStream](#page-56-4) & operator<< (core::Span< const core::Byte > data) noexcept;

This call shall copy the sequence of core::Byte objects as-is into the message.

69 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Parameters (in):* data a Span<const Byte> covering the range to be logged

*Syntax:* [LogStream](#page-56-4) & operator<< (const char \*const value) noexcept; *Parameters (in):* value Value to be appended to the internal message buffer.

<span id="page-69-0"></span>**8.2.3.1.2.19 operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/log\_stream.h" *Scope:* [class ara::log::LogStream](#page-56-4) *Syntax:* template <typename T>

*Return value:* LogStream & \*this

*Description:* Log an argument with attributes.

<span id="page-69-1"></span>**8.3 Header: ara/log/logger.h**

<span id="page-69-3"></span>**8.3.1.1 Type Alias: ConnectionStateHandler**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-69-2"></span>**8.3.1 Non-Member Types**

*Kind:* type alias

*Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log *Symbol:* ConnectionStateHandler

*Template param:* T the argument payload type *Parameters (in):* arg the argument wrapper object

<span id="page-69-4"></span>**[SWS\_LOG\_00203] Definition of API function ara::log::LogStream::operator<<**

<span id="page-69-5"></span>**[SWS\_LOG\_00265] Definition of API type ara::log::ConnectionStateHandler**

<span id="page-69-6"></span>*Syntax:* using ConnectionStateHandler = std::function<void(ClientState)>;

*Description:* Callback function type to be registered in [ara::log::RegisterConnectionStateHandler](#page-82-4).

70 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[LogStream](#page-56-4) & operator<< (const [Argument<](#page-56-5) T > &arg) noexcept;

When output to the console, the value and all its attributes shall be shown as a single argument.

<span id="page-70-0"></span>**8.3.1.2 Enumeration: Fmt**

*Kind:* enumeration

*Underlying type:* std::uint16\_t

<span id="page-70-1"></span>**8.3.2 Non-Member Functions**

*Kind:* function

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

<span id="page-70-2"></span>**8.3.2.1 Other**

<span id="page-70-3"></span>**8.3.2.1.1 Arg**

*Symbol:* Fmt

d

*Values:*

c

d

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

<span id="page-70-5"></span>**[SWS\_LOG\_00206] Definition of API enum ara::log::Fmt**

*Syntax:* enum class Fmt : std::uint16\_t {...};

*Description:* Format specifiers for log message arguments .

kOct= 2 octal kHex= 3 hexadecimal kBin= 4 binary

<span id="page-70-4"></span>**[SWS\_LOG\_00201] Definition of API function ara::log::Arg**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

<span id="page-70-6"></span>kDefault= 0 implementation-defined formatting

kDec= 1 decimal (signed/unsigned)

kDecFloat= 5 decimal float (like printf "%f") kEngFloat= 6 engineering float (like printf "%e")

kAutoFloat= 8 automatic "shortest" float (like printf "%g")

5

71 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

kHexFloat= 7 hex float (like printf "%a")

<span id="page-71-2"></span>4

Calling this function shall be ill-formed if any of these conditions are met:

not convertible to "ara::core::Span<const ara::core::Byte>"

ara::core::Byte>" or "bool", and "unit" is not "nullptr"

<span id="page-71-1"></span>**[SWS\_LOG\_00223] Definition of API function ara::log::AutoFloat**

*Syntax:* constexpr [Format](#page-82-5) AutoFloat (std::uint16\_t precision=6) noexcept;

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and given precision.

72 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

\*unit=nullptr, [Format](#page-82-5) format=Dflt()) noexcept;

arg an argument payload object name an optional "name" attribute for arg unit an optional "unit" attribute for arg

*Return value:* Argument< T > a wrapper object holding the supplied arguments

[Argument<](#page-56-5) T > Arg (T &&arg, const char \*name=nullptr, const char

format an optional formatting hint for integral or floating-point arguments;

• T is not an arithmetic type and not "bool" and not convertible to "ara::core::StringView" and

• T is convertible to "ara::core::StringView" or convertible to "ara::core::Span<const

the default is to use the implementation's standard formatting

*Syntax:* template <typename T>

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-71-0"></span>**8.3.2.1.2 AutoFloat**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Parameters (in):*

c

d

c

*Template param:* T the type of arg

*Description:* Create a wrapper object for the given arguments.

<span id="page-72-0"></span>**8.3.2.1.3 AutoFloatMax**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Syntax:* constexpr [Format](#page-82-5) Bin () noexcept; *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-72-1"></span>**8.3.2.1.4 Bin**

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

<span id="page-72-3"></span>**[SWS\_LOG\_00224] Definition of API function ara::log::AutoFloatMax**

*Description:* Create a Format instance with Fmt::kAutoFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr [Format](#page-82-5) AutoFloatMax () noexcept;

for full round-trip safety. .

<span id="page-72-2"></span>**[SWS\_LOG\_00215] Definition of API function ara::log::Bin**

*Description:* Create a Format instance with Fmt::kBin formatting hint and default precision. .

73 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Return value:* Format a Format instance

<span id="page-73-0"></span>**8.3.2.1.5 Bin**

d

c

d

*Violations:*

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-73-1"></span>**8.3.2.1.6 CreateLogger**

*Status:* DRAFT

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-73-4"></span>noexcept;

*Parameters (in):* is an InstanceSpecifier

InstanceSpecifierMappingIntegrityViolation

PortInterfaceMappingViolation

<span id="page-73-3"></span>**[SWS\_LOG\_00216] Definition of API function ara::log::Bin**

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-82-5) Bin (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kBin formatting hint and given precision.

<span id="page-73-2"></span>**[SWS\_LOG\_00256] Definition of API function ara::log::CreateLogger**

*Syntax:* [Logger](#page-84-2) & CreateLogger (const ara::core::InstanceSpecifier &is)

*Return value:* Logger & reference to the internal managed instance of a Logger object

Interface. 5

74 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to a model element other than a PortPrototype. String format: "Violation detected in {process Identifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier}

The type of mapping does not match the expected type of Port

in a constructor of class: {className}"

Matching InstanceRef exists, but no matching (modelled) Process found that matches the (runtime) process. String format: "Violation detected in {processIdentifier} at {location}: Invalid Instance Specifer {instanceSpecifier} in a constructor of class: {className}"

Violation message that is sent in case a constructor in the ara framework was called with an InstanceSpecifier already in use in this process. String format: "Violation detected in {process Identifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this process"

4

ProcessMappingVio-

InstanceSpecifier-AlreadyInUseViola-

*Description:* Creates a Logger object derived from the manifest.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

*Parameters (in):* ctxId The context ID

<span id="page-74-1"></span>**[SWS\_LOG\_00263] Definition of API function ara::log::CreateLogger**

View ctxDescription) noexcept;

*Syntax:* [Logger](#page-84-2) & CreateLogger (ara::core::StringView ctxId, ara::core::String

*Return value:* Logger & reference to the internal managed instance of a Logger object

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework. If no model is available the sink shall be the console per default.

75 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

ctxDescription The description of the provided context ID

<span id="page-74-2"></span>Ownership stays within the Logging framework

lation

tion

<span id="page-74-0"></span>**8.3.2.1.7 CreateLogger**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

c

d

c

<span id="page-75-0"></span>**8.3.2.1.8 CreateLogger**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Parameters (in):*

<span id="page-75-1"></span>**8.3.2.1.9 Dec**

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

d

c

d

c

<span id="page-75-2"></span>**[SWS\_LOG\_00021] Definition of API function ara::log::CreateLogger**

ctxId The context ID.

<span id="page-75-3"></span>**[SWS\_LOG\_00212] Definition of API function ara::log::Dec**

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-82-5) Dec (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kDec formatting hint and given precision.

76 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* [Logger](#page-84-2) & CreateLogger (ara::core::StringView ctxId, ara::core::String View ctxDescription, [LogLevel](#page-52-6) ctxDefLogLevel) noexcept;

ctxDescription The description of the provided context ID.

specified. *Return value:* Logger & Reference to the internal managed instance of a Logger object.

*Description:* Creates a Logger object, holding the context which is registered in the Logging framework. If no model is available the sink shall be the console per default.

ctxDefLogLevel The default log level, set to Warning severity if not explicitly

<span id="page-75-4"></span>Ownership stays within the Logging framework

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-76-0"></span>**8.3.2.1.10 Dec**

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Syntax:* constexpr [Format](#page-82-5) Dec () noexcept; *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

<span id="page-76-1"></span>**8.3.2.1.11 DecFloat**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-76-2"></span>**[SWS\_LOG\_00211] Definition of API function ara::log::Dec**

*Description:* Create a Format instance with Fmt::kDec formatting hint and default precision. .

<span id="page-76-3"></span>**[SWS\_LOG\_00217] Definition of API function ara::log::DecFloat**

*Syntax:* constexpr [Format](#page-82-5) DecFloat (std::uint16\_t precision=6) noexcept;

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and given precision.

77 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-77-0"></span>**8.3.2.1.12 DecFloatMax**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Syntax:* constexpr [Format](#page-82-5) Dflt () noexcept; *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-77-1"></span>**8.3.2.1.13 Dflt**

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

<span id="page-77-3"></span>**[SWS\_LOG\_00218] Definition of API function ara::log::DecFloatMax**

*Description:* Create a Format instance with Fmt::kDecFloat formatting hint and a precision that is sufficient

*Syntax:* constexpr [Format](#page-82-5) DecFloatMax () noexcept;

for full round-trip safety. .

<span id="page-77-2"></span>**[SWS\_LOG\_00208] Definition of API function ara::log::Dflt**

*Description:* Create a Format instance with Fmt::kDefault formatting hint. .

78 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Return value:* Format a Format instance

<span id="page-78-0"></span>**8.3.2.1.14 EngFloat**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-78-1"></span>**8.3.2.1.15 EngFloatMax**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

<span id="page-78-2"></span>**[SWS\_LOG\_00219] Definition of API function ara::log::EngFloat**

*Syntax:* constexpr [Format](#page-82-5) EngFloat (std::uint16\_t precision=6) noexcept;

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and given precision.

<span id="page-78-3"></span>**[SWS\_LOG\_00220] Definition of API function ara::log::EngFloatMax**

*Description:* Create a Format instance with Fmt::kEngFloat formatting hint and a precision that is sufficient

79 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* constexpr [Format](#page-82-5) EngFloatMax () noexcept;

for full round-trip safety. .

*Return value:* Format a Format instance

<span id="page-79-0"></span>**8.3.2.1.16 Hex**

d

c

d

c

<span id="page-79-1"></span>**8.3.2.1.17 Hex**

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

<span id="page-79-4"></span>*Syntax:* constexpr [Format](#page-82-5) Hex () noexcept; *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-79-2"></span>**[SWS\_LOG\_00209] Definition of API function ara::log::Hex**

<span id="page-79-3"></span>**[SWS\_LOG\_00210] Definition of API function ara::log::Hex**

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-82-5) Hex (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kHex formatting hint and given precision.

80 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Description:* Create a Format instance with Fmt::kHex formatting hint and default precision. .

<span id="page-80-0"></span>**8.3.2.1.18 HexFloat**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-80-1"></span>**8.3.2.1.19 HexFloatMax**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

<span id="page-80-2"></span>**[SWS\_LOG\_00221] Definition of API function ara::log::HexFloat**

*Syntax:* constexpr [Format](#page-82-5) HexFloat (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and given precision.

<span id="page-80-3"></span>**[SWS\_LOG\_00222] Definition of API function ara::log::HexFloatMax**

*Description:* Create a Format instance with Fmt::kHexFloat formatting hint and a precision that is sufficient for

81 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* constexpr [Format](#page-82-5) HexFloatMax () noexcept;

*Return value:* Format a Format instance

full round-trip safety. .

<span id="page-81-0"></span>**8.3.2.1.20 Oct**

d

c

d

c

<span id="page-81-1"></span>**8.3.2.1.21 Oct**

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

*Syntax:* constexpr [Format](#page-82-5) Oct () noexcept; *Return value:* Format a Format instance

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-81-3"></span>**[SWS\_LOG\_00214] Definition of API function ara::log::Oct**

*Parameters (in):* precision the precision to use *Return value:* Format a Format instance

*Syntax:* constexpr [Format](#page-82-5) Oct (std::uint16\_t precision) noexcept;

*Description:* Create a Format instance with Fmt::kOct formatting hint and given precision.

*Description:* Create a Format instance with Fmt::kOct formatting hint and default precision. .

82 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-81-2"></span>**[SWS\_LOG\_00213] Definition of API function ara::log::Oct**

<span id="page-82-0"></span>**8.3.2.1.22 RegisterConnectionStateHandler**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00050](#page-16-2)

<span id="page-82-4"></span>noexcept;

**Handler**

*Kind:* function

*Return value:* None

<span id="page-82-1"></span>**8.3.3 Struct: Format**

*Kind:* struct

*Symbol:* Format

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

*Syntax:* struct Format final {...};

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* namespace ara::log

d

c

d

<span id="page-82-2"></span>**[SWS\_LOG\_00205] Definition of API function ara::log::RegisterConnectionState**

*Syntax:* void RegisterConnectionStateHandler [\(ConnectionStateHandler](#page-69-6) callback)

<span id="page-82-5"></span>5

83 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Only a single function can be installed this way; if a callback was already registered before, only

*Parameters (in):* callback a callback that is invoked whenever the connection state has changed

*Description:* Register a callback to be invoked whenever the connection state changes.

the newly registered one is used henceforth.

<span id="page-82-3"></span>**[SWS\_LOG\_00207] Definition of API class ara::log::Format**

4

functions should be used instead of creating instances manually.

84 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

it is interpreted the same as if it was 1.

<span id="page-83-2"></span>**[SWS\_LOG\_00225] Definition of API variable ara::log::Format::fmt**

The interpretation of precision depends on fmt: For integral types (i.e. Fmt::kDec, Fmt::kOct, Fmt::kHex, Fmt::kBin), precision is interpreted as the minimum number of digits to output, similar to e.g. std::printf("%.7d"). For the floating-point specifiers Fmt::kDecFloat, Fmt::kEngFloat and Fmt::kHexFloat, precision denotes the exact number of digits to be shown after the decimal point; for Fmt::kAutoFloat, precision denotes the number of significant digits to be shown according to the rules of the std::printf "%g" specifier. If fmt is Fmt::kDefault, the precision field is ignored, and an implementation-defined formatting is applied. For integral types, if precision is 0,

For convenience, there are helper functions to create specific instances of this struct. The helper

*Description:* A type holding a formatting hint.

<span id="page-83-0"></span>**8.3.3.1 Public Member Variables**

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* [struct ara::log::Format](#page-82-5)

*Description:* the format specifier

*Kind:* variable

*Symbol:* fmt *Type:* [Fmt](#page-70-6) *Syntax:* Fmt fmt;

c

d

c

<span id="page-83-1"></span>**8.3.3.1.1 fmt**

<span id="page-84-0"></span>**8.3.3.1.2 precision**

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00046](#page-16-10)

*Header file:* #include "ara/log/logger.h" *Scope:* [struct ara::log::Format](#page-82-5)

*Syntax:* std::uint16\_t precision;

<span id="page-84-3"></span>**[SWS\_LOG\_00172] Definition of API class ara::log::Logger**

*Description:* Represents a logger context. The [Logging framework](#page-9-10) defines contexts which can be seen

created by one of the ara::log::CreateLogger functions.

85 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

The contexts have the following properties:

• Description of the Context ID

<span id="page-84-2"></span>as logger instances within one [Application process](#page-9-15) or process scope.

A context will be automatically registered against the Logging back-end during creation phase, as well as automatically deregistered during process shutdown phase. So the end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured towards the [Logging framework](#page-9-10). This means that the [Application process](#page-9-15) are not supposed to call the Logger constructor

The user is not allowed to create a Logger object by himself. Logger context needs to be

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Kind:* variable

*Symbol:* precision

<span id="page-84-1"></span>**8.3.4 Class: Logger**

*Kind:* class

*Symbol:* Logger

*Header file:* #include "ara/log/logger.h" *Forwarding header file:* #include "ara/log/log\_fwd.h" *Scope:* namespace ara::log

*Syntax:* class Logger final {...};

• Context ID

themselves.

• Default log level

*Type:* std::uint16\_t

*Description:* the precision to use

<span id="page-84-4"></span>**[SWS\_LOG\_00226] Definition of API variable ara::log::Format::precision**

<span id="page-85-0"></span>**8.3.4.1 Public Member Functions**

<span id="page-85-2"></span>**8.3.4.1.1.1 Default Constructor**

*Kind:* function

<span id="page-85-3"></span>**8.3.4.1.1.2 Destructor**

*Kind:* function

*Syntax:* ~Logger (); *Exception Safety:* not exception safe *Thread Safety:* thread-safe *Description:* Destructor .

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

d

c

d

c

<span id="page-85-1"></span>**8.3.4.1.1 Special Member Functions**

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2) *Syntax:* Logger ()=delete; *Description:* Default destructor is deleted.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00046](#page-16-10)

<span id="page-85-4"></span>**[SWS\_LOG\_00259] Definition of API function ara::log::Logger::Logger**

<span id="page-85-5"></span>**[SWS\_LOG\_00260] Definition of API function ara::log::Logger::~Logger**

86 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-86-0"></span>**8.3.4.1.2 Member Functions**

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00045](#page-15-2)

<span id="page-86-3"></span>**[SWS\_LOG\_00070] Definition of API function ara::log::Logger::IsEnabled**

*Return value:* bool True if desired log level satisfies the configured reporting level.

before doing log data preparation that is runtime intensive.

<span id="page-86-4"></span>**[SWS\_LOG\_00204] Definition of API function ara::log::Logger::Log**

*Syntax:* template <typename MsgId, typename... Params>

*Template param:* MsgId the type of the id parameter

<span id="page-86-5"></span>Applications may want to check the actual configured reporting log level of certain loggers

void Log (const MsgId &id, const Params &... args) noexcept;

Args the types of the args parameters *Parameters (in):* id an implementation-defined type identifying the message object args the arguments to add to the message

<span id="page-86-6"></span>5

87 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* bool IsEnabled [\(LogLevel](#page-52-6) logLevel) const noexcept;

*Parameters (in):* logLevel The to be checked log level.

*Description:* Check current configured log reporting level.

<span id="page-86-1"></span>**8.3.4.1.2.1 IsEnabled**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

d

c

d

<span id="page-86-2"></span>**8.3.4.1.2.2 Log**

<span id="page-87-5"></span>4

<span id="page-87-3"></span>**[SWS\_LOG\_00068] Definition of API function ara::log::Logger::LogDebug**

<span id="page-87-2"></span>**[SWS\_LOG\_00065] Definition of API function ara::log::Logger::LogError**

88 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

If this function is called with an argument list that does not match the modeled message, the

*Description:* Log a modeled message.

<span id="page-87-0"></span>**8.3.4.1.2.3 LogDebug**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-87-1"></span>**8.3.4.1.2.4 LogError**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Description:* Same as Logger::LogFatal(). .

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Description:* Same as Logger::LogFatal(). .

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<span id="page-87-4"></span>*Syntax:* [LogStream](#page-56-4) LogError () const noexcept;

*Return value:* LogStream LogStream object of Error severity.

c

d

c

d

c

program is ill-formed.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Syntax:* [LogStream](#page-56-4) LogDebug () const noexcept;

*Return value:* LogStream LogStream object of Debug severity.

<span id="page-88-0"></span>**8.3.4.1.2.5 LogFatal**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-88-1"></span>**8.3.4.1.2.6 LogInfo**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Description:* Creates a LogStream object.

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<span id="page-88-5"></span>*Syntax:* [LogStream](#page-56-4) LogInfo () const noexcept;

*Description:* Same as Logger::LogFatal(). .

*Return value:* LogStream LogStream object of Info severity.

d

c

d

c

<span id="page-88-2"></span>**[SWS\_LOG\_00064] Definition of API function ara::log::Logger::LogFatal**

<span id="page-88-4"></span>Returned object will accept arguments via the insert stream operator "@c <<".

one statement (ends with ; after last passed argument). If one wants to extend the LogStream object's life time, the object might be assigned to a named variable. Refer to the LogStream

*Notes:* In the normal usage scenario, the object's life time of the created LogStream is scoped within

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

*Syntax:* [LogStream](#page-56-4) LogFatal () const noexcept;

*Return value:* LogStream LogStream object of Fatal severity.

class documentation for further details.

<span id="page-88-3"></span>**[SWS\_LOG\_00067] Definition of API function ara::log::Logger::LogInfo**

89 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-89-0"></span>**8.3.4.1.2.7 LogVerbose**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-89-1"></span>**8.3.4.1.2.8 LogWarn**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Description:* Same as Logger::LogFatal(). .

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<span id="page-89-4"></span>*Syntax:* [LogStream](#page-56-4) LogWarn () const noexcept;

*Description:* Same as Logger::LogFatal(). .

*Return value:* LogStream LogStream object of Warn severity.

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<span id="page-89-5"></span>*Syntax:* [LogStream](#page-56-4) LogVerbose () const noexcept;

*Return value:* LogStream LogStream object of Verbose severity.

<span id="page-89-2"></span>**[SWS\_LOG\_00066] Definition of API function ara::log::Logger::LogWarn**

90 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-89-3"></span>**[SWS\_LOG\_00069] Definition of API function ara::log::Logger::LogVerbose**

<span id="page-90-0"></span>**8.3.4.1.2.9 LogWith**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-90-1"></span>**8.3.4.1.2.10 SetThreshold**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_LT\\_00049](#page-16-3)

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

*Template param:*

*Parameters (in):*

d

c

d

c

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

<span id="page-90-2"></span>**[SWS\_LOG\_00133] Definition of API function ara::log::Logger::LogWith**

*Syntax:* template <typename... Attrs, typename MsgId, typename... Params>

Id, const Params &... params) noexcept;

Params the types of the params

Attrs the types of attrs MsgId the type of msgId

void LogWith (const std::tuple< Attrs... > &attrs, const MsgId &msg

msgId an implementation-defined instance of type MsgId identifying the

attrs a std::tuple containing attributes of the message

<span id="page-90-5"></span><span id="page-90-4"></span>message object

params the arguments to add to the message

*Description:* This function does not participate in overload resolution if any of Attrs... is not an "Attr" (TBD).

<span id="page-90-3"></span>**[SWS\_LOG\_00255] Definition of API function ara::log::Logger::SetThreshold**

91 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Syntax:* void SetThreshold [\(LogLevel](#page-52-6) threshold) noexcept;

*Parameters (in):* threshold the new threshold

*Description:* Set log level threshold for this Logger instance.

<span id="page-91-0"></span>**8.3.4.1.2.11 WithLevel**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/log/logger.h" *Scope:* [class ara::log::Logger](#page-84-2)

d

c

*Upstream requirements:* [RS\\_LT\\_00003,](#page-15-1) [RS\\_LT\\_00049](#page-16-3)

<span id="page-91-1"></span>**[SWS\_LOG\_00131] Definition of API function ara::log::Logger::WithLevel**

<span id="page-91-2"></span>*Syntax:* [LogStream](#page-56-4) WithLevel [\(LogLevel](#page-52-6) logLevel) const noexcept; *Parameters (in):* logLevel the log level to use for this LogStream instance *Return value:* LogStream a new LogStream instance with the given log level

*Description:* Log message with a programmatically determined log level can be written.

92 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-92-0"></span>**9 Service Interfaces**

This functional cluster does not define any provided or required service interfaces.

93 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-93-0"></span>**10 Configuration**

<span id="page-93-1"></span>**10.1 Default Values**

<span id="page-93-2"></span>**10.2 Semantic Constraints**

the configuration model of this functional cluster.

The configuration model of this functional cluster is defined in [\[3\]](#page-10-5). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[3\]](#page-10-5)

The interaction of application-layer software with Log and Trace is configured using

This functional cluster does not define any default values for attributes specified in [\[3\]](#page-10-5).

This section defines semantic constraints for elements specified in [\[3\]](#page-10-5) that are part of

<span id="page-93-3"></span>**[SWS\_LOG\_CONSTR\_00001] Configurable Namespace for Log and Trace** d[Lo](#page-100-1)[gAndTraceInterface](#page-100-1).[namespace](#page-102-2) shall exist for [LogAndTraceInterface](#page-100-1).c

94 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

that are part of the configuration model of this functional cluster.

[RPortPrototype](#page-104-1)s typed by a [LogAndTraceInterface](#page-100-1).

Log messages can be modeled using [DltMessage](#page-97-0)s.

that is used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Argument that defines a Structure.

Strings in number of BaseTypes.

payload of a DLT message.

predefinedText (Static Data).

not. If set to true, the argument can be omitted from the

Argument is variable (determined at runtime) or not.

atp.Splitkey=context.dltContext, context.variation

<span id="page-94-0"></span>**A Mentioned Manifest Elements**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Base ARObject*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *[Referrable](#page-104-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract *Note* This element defines an Argument in a DltMessage. *Base ARObject*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *[Referrable](#page-104-2) Aggregated by* [DltArgument](#page-94-4)[.dltArgumentEntry,](#page-94-6) [DltMessage](#page-97-0)[.dltArgument](#page-97-7) *Attribute Type Mult. Kind Note*

This chapter is generated.

*Class* **DltApplication**

*Aggregated by* [DltEcu](#page-95-1)[.application](#page-95-7)

*Class* **DltArgument**

application Description

<span id="page-94-6"></span>dltArgument Entry

network Representation

directly in the scope of describing specific meta-model semantics.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-94-3"></span><span id="page-94-2"></span><span id="page-94-1"></span>String 0..1 attr This attribute can be used to describe the applicationId

**Tags:**

and trace message.

Point.shortLabel

[DltArgument](#page-94-4) \* aggr This aggregation is used to describe subElements of a Dlt

<span id="page-94-5"></span>[SwDataDefProps](#page-106-0) 0..1 aggr Definition of the networkRepresentation of the Dlt Argument.

*Note* This meta-class represents the application from which the log and trace message originates.

context [DltContext](#page-95-3) \* ref Definition of ContextIds for the Application.

applicationId String 0..1 attr This attribute identifies the SW-C/BSW module in the log

<span id="page-94-4"></span>**Table A.1: DltApplication**

length PositiveInteger 0..1 attr Describes the DltArgument length in case of Arrays and

optional Boolean 0..1 attr This attribute defines whether the argument is optional or

**Table A.2: DltArgument**

95 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

predefinedText Boolean 0..1 attr This attribute defines whether the DltArgument is a

variableLength Boolean 0..1 attr This attribute defines whether the length of the Dlt

*Class* **DltContext**

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

*Note* The meta-class defines the output sink for DltLogMessages **Tags:** atp.recommendedPackage=DltLogSinks

*Attribute Type Mult. Kind Note*

<span id="page-95-1"></span>**Tags:** atp.recommendedPackage=DltEcus

**Tags:** atp.recommendedPackage=DltContexts

<span id="page-95-3"></span>application.

*Aggregated by* ARPackage.element

*Class* **DltEcu**

*Aggregated by* ARPackage.element

*Class* **DltLogSink**

*Aggregated by* ARPackage.element

context Description

*Note* This meta-class represents the Context that groups Log and Trace Messages that are generated by an

<span id="page-95-4"></span>contextId String 0..1 attr This attribute is used to group log and trace messages

dltMessage [DltMessage](#page-97-0) \* ref Group of Log and Trace Messages assigned to the Dlt

**Table A.3: DltContext**

*Note* This element represents an Ecu or Machine that produces logging and tracing information.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-95-7"></span>application [DltApplication](#page-94-2) \* aggr Application on DltEcu that provides log or trace data.

<span id="page-95-2"></span>ecuId String 0..1 attr This attribute defines the name of the ECU for use within

<span id="page-95-0"></span>**Table A.4: DltEcu**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-95-6"></span>bufferOutput Boolean 0..1 attr This attribute defines whether a buffer is used in case that

5

96 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

**Tags:**

Point.shortLabel

the Dlt protocol.

the output sink is the console.

<span id="page-95-5"></span>String 0..1 attr This attribute can be used to describe the contextId that is

Context

**Tags:**

used in the log and trace message in more detail.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.dltMessage, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=application.shortName, application.variation

produced by an application to distinguish functionality.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDesignElement*, *UploadablePackageElement*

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

**InstanceRef implemented by:** PPortPrototypeIn

**InstanceRef implemented by:** RPortPrototypeIn

Level filtering.

<span id="page-96-5"></span>Boolean 0..1 attr This attribute defines whether this DltLogSink supports

output sink.

Boolean 0..1 attr If enabled, segmentation will be used for DLT messages

4

logChannelId String 0..1 attr This attribute identifies the LogChannel for usage within

<span id="page-96-2"></span>path UriString 0..1 attr This attribute defines the path to the file that is used as

<span id="page-96-7"></span>queueSize PositiveInteger 0..1 attr Length of the queue (in which messages can be stored

<span id="page-96-3"></span>**Table A.5: DltLogSink**

dltContext [DltContext](#page-95-3) 0..1 ref Assignement of the DltContext that groups log and trace

dltLogSink [DltLogSink](#page-95-0) \* ref Reference to the output sink to which the log or trace

<span id="page-96-4"></span>dltSessionId PositiveInteger 0..1 attr This attribute allows distinguishing log/trace messages

pPortPrototype PPortPrototype 0..1 iref Reference to PPortPrototype that is mapped to the DltLog

process [Process](#page-103-0) 0..1 ref This reference represents the process required as context

rPortPrototype [RPortPrototype](#page-104-1) 0..1 iref Reference to RPortPrototype that is mapped to a DltLog

**Table A.6: DltLogSinkToPortPrototypeMapping**

97 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Sink.

Sink

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class maps a PortPrototype to an output sink of a log and trace message. **Tags:** atp.recommendedPackage=DltLogSinkToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

Boolean 0..1 attr This attributes defines the default trace status.

*Class* **DltLogSink**

LogTraceDefaultLog LevelEnum

<span id="page-96-1"></span>[PlatformModule](#page-102-0) [EthernetEndpoint](#page-102-0) [Configuration](#page-102-0)

*Class* **DltLogSinkToPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-96-0"></span>defaultLog Threshold

defaultTrace State

<span id="page-96-6"></span>nonVerbose Mode

segmentation Supported

endpoint Configuration

*Class* **DltMessage**

dltArgument (ordered)

<span id="page-97-4"></span>messageLine Number

<span id="page-97-3"></span>File

<span id="page-97-2"></span>Info

messageSource

messageType

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

traceSwitch Configuration

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

<span id="page-97-6"></span>[TraceSwitch](#page-110-1) [Configuration](#page-110-1)

version StrongRevisionLabel String

RootSwComponent Prototype

Enum

ImplementationProps

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Aggregated by* [LogAndTraceMessageCollectionSet.](#page-101-1)[dltMessage](#page-101-2) *Attribute Type Mult. Kind Note*

*Note* This meta-class represents an executable program.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Executables

*Base ARObject*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *[Referrable](#page-104-2)*

<span id="page-97-7"></span><span id="page-97-1"></span><span id="page-97-0"></span>[DltArgument](#page-94-4) \* aggr Ordered collection of DltArguments in the DltMessage.

PositiveInteger 0..1 attr This attribute describes the position in the source file in

String 0..1 attr This attribute describes the source file in which this log

message was called.

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

\* aggr Configuration of the MsgId based trace switch **Tags:** atp.Status=draft

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

which this log message was called.

content towards the degree of privacy to it.

messageId PositiveInteger 0..1 attr This attribute defines the unique Id for the DltMessage.

privacyLevel PrivacyLevel 0..1 aggr The Privacy Level helps to identify the Log and Trace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*,

*PackageableElement*, *[Referrable](#page-104-2)*, *UploadableDesignElement*, *UploadablePackageElement*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.8: Executable**

98 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

<span id="page-97-5"></span>**Table A.7: DltMessage**

String 0..1 attr This attribute describes the message Type

*Note* This element defines a DltMessage.

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

ResourceMapping

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-104-2)*

*Aggregated by* ARPackage.element

*Class Identifiable* (abstract)

<span id="page-98-0"></span>functional cluster can call APIs of the other functional cluster.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::FunctionalClusterInteractsWithFunctionalClusterMapping *Note* This meta-class identifies a relation between functional clusters on the adaptive platform such one

**Table A.9: FunctionalClusterInteractsWithFunctionalClusterMapping**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-98-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, [DltApplication,](#page-94-2) [DltArgument,](#page-94-4) [DltMessage,](#page-97-0) DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, 5

5

99 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

CryptoKeySlotMapping, ComSecOcToCryptoKeySlotMapping, FunctionalClusterInteractsWithDiagnostic EventMapping, FunctionalClusterInteractsWithPersistencyDeploymentMapping, FunctionalClusterTo SecurityEventDefinitionMapping, NmInteractsWithSmMapping, PersistencyDeploymentElementToCrypto KeySlotMapping, PersistencyDeploymentToCryptoKeySlotMapping, PersistencyDeploymentToDltLogSink Mapping, SmInteractsWithNmMapping, TimeBaseProviderToPersistencyMapping, UcmToTimeBase

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDeploymentElement*, *UploadablePackageElement Subclasses* ArtifactChecksumToCryptoProviderMapping, ComCertificateToCryptoCertificateMapping, ComKeyTo

4

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-99-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

100 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

*Attribute Type Mult. Kind Note*

4 RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

<span id="page-100-0"></span>**Table A.10: Identifiable**

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-98-1)*,

dltEcu [DltEcu](#page-95-1) 0..1 ref Reference to the Ecu representation in the Log And Trace

<span id="page-100-4"></span>logSink [DltLogSink](#page-95-0) \* ref Reference to output sinks for log or trace messages that

<span id="page-100-1"></span>**Table A.11: LogAndTraceInstantiation**

*Note* This meta-class provides the ability to implement a PortInterface for support of Logging or Tracing.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-102-3)*, *[Referrable](#page-104-2)*

**Table A.12: LogAndTraceInterface**

101 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Extract.

Boolean 0..1 attr This attribute defines whether the sessionId is used or not.

TimeBaseResource \* ref This reference is used to describe to which time base the

are produced on the Machine.

information to generate the time stamp.

Log and Trace module has access. From the Time Base Resource the Log and Trace module gets the needed

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::LogAndTrace *Note* This meta-class defines the attributes for the Log&Trace configuration on a specific machine.

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-104-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by AtpClassifier*.atpFeature, [Machine.](#page-101-0)[moduleInstantiation](#page-101-3) *Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **LogAndTraceInstantiation**

*Class* **LogAndTraceInterface**

*Aggregated by* ARPackage.element

<span id="page-100-2"></span>sessionId Support

<span id="page-100-3"></span>timeBase Resource

*Class* **LogAndTraceMessageCollectionSet**

*Note* Collection of DltMessages

*Aggregated by* ARPackage.element

*Class* **Machine**

default Application Timeout

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

environment Variable

*Package* M2::AUTOSARTemplates::LogAndTraceExtract

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=LogAndTraceMessageCollectionSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-104-2)*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-101-2"></span>dltMessage [DltMessage](#page-97-0) \* aggr Collection of DltMessages in the DltMessageCollection

<span id="page-101-0"></span>**Table A.13: LogAndTraceMessageCollectionSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

**Table A.14: Machine**

102 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.recommendedPackage=Machines

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> <span id="page-101-3"></span>AdaptiveModule Instantiation

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

<span id="page-101-1"></span>Set.

**Tags:**

*[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-104-2)*, *UploadableDeployment*

EnterExitTimeout 0..1 aggr This aggregation defines a default timeout in the context

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

**Stereotypes:** atpSplitable

Deployment.shortName

termination of applications.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

\* aggr Target-configuration of secure communication protocol configuration settings to crypto module entities.

**Tags:** atp.Splitkey=secureCommunication

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

**Tags:** atp.Splitkey=moduleInstantiation.shortName

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dltMessage.shortName, dlt Message.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

of a given Machine with respect to the launching and

variables that shall be added to the environment defined

<span id="page-102-0"></span>0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

EthernetEndpointConfiguration.

EthernetEndpointConfiguration.

settings that are valid for the tcp unicast endpoint (Tcp Port + unicast IP Address) defined by the PlatformModule

settings that are valid for the udp unicast endpoint (Udp Port + unicast IP Address) defined by the PlatformModule

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

\* aggr Defintion of remote addresses of peers.

SecureComProps 0..1 ref Reference to communication security configuration

SecureComProps 0..1 ref Reference to communication security configuration

tcpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a tcp port number. udpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a udp port number. **Table A.15: PlatformModuleEthernetEndpointConfiguration**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-104-2) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-102-1"></span>**Table A.16: PortInterface**

5

103 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-102-3"></span>*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, [LogAndTraceInterface,](#page-100-1) ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, [ServiceInterface,](#page-105-0) *StateManagementPortInterface*,

<span id="page-102-2"></span>[SymbolProps](#page-110-0) \* aggr This represents the SymbolProps used for the definition

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*Class* **PlatformModuleEthernetEndpointConfiguration**

*Attribute Type Mult. Kind Note*

EthernetCommunication

address) of the communication on a VLAN.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

Implementation

*Aggregated by* ARPackage.element

remoteConfig RemoteEndpoint

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

existence of ports.

Connector

Configuration

communication Connector

secureCom PropsForTcp

secureCom PropsForUdp

namespace (ordered)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:** atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *[Referrable](#page-104-2)*

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address (local

4

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *[Referrable](#page-104-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-98-1)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

5

104 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

executable [Executable](#page-97-5) \* ref Reference to executable that is executed in the process.

*Note* This meta-class provides information required to execute the referenced [Executable](#page-97-5).

**Table A.17: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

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

communication.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-104-2)*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*PackageElement*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

Annotation

IoHwAbstractionServer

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

triggerPort Annotation

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-103-0"></span>**Tags:** atp.recommendedPackage=Processes

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

0..1 aggr Set of Process States that are defined for the process.

\* aggr Applicable startup configurations.

**Stereotypes:** isOfType

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[10\]](#page-10-12).

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

<span id="page-104-1"></span>**Table A.18: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-98-1)*,

[PortInterface](#page-102-3) 0..1 tref The interface that this port requires.

<span id="page-104-2"></span>**Table A.19: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-104-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.20: Referrable**

105 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Class* **Process**

ModeDeclarationGroup

StateDependentStartup

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-102-1)*, *[Referrable](#page-104-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Prototype

Config

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

processState Machine

stateDependent StartupConfig

required Interface

shortName Fragment

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-105-0"></span>methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-102-3)*, *[Referrable](#page-104-2)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.21: ServiceInterface**

106 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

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

*Class* **SwComponentPrototype**

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

Value

Signal.physicalProps

*Attribute Type Mult. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

SwDataDefProps covers various aspects:

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type SwComponentType 0..1 tref Type of the instance.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-98-1)*, *MultilanguageReferrable*, *[Referrable](#page-104-2)*

<span id="page-106-1"></span><span id="page-106-0"></span>**Table A.22: SwComponentPrototype**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, [DltArgument](#page-94-4)[.networkRepresentation,](#page-94-5) FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

5

107 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

be put into one string.

**Tags:** xml.sequenceOffset=235

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, Cpp

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

**Stereotypes:** isOfType

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

section itself.

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

5

108 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

dataConstr DataConstr 0..1 ref Data constraint for this data object.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

implementation DataType

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

4

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

5

109 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

swIntendedResolution.

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

*Class* «atpVariation» **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

swInterpolation Method

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.23: SwDataDefProps**

110 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Numerical \* attr This attribute is used to specify the dimensions of a value

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

*Class* «atpVariation» **SwDataDefProps**

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

ApplicationPrimitive

DataType

*Class* **SymbolProps**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-104-2)*

*Class* **TraceSwitchConfiguration**

*Enumeration* **TraceSwitchEnum**

*Literal Description*

traceSwitchArtiAnd

<span id="page-110-3"></span>Log

*Base ARObject*

*Attribute Type Mult. Kind Note* – – – – –

*Note* This class maps a DltMessage to a trace switch type.

*Attribute Type Mult. Kind Note*

**Tags:** atp.Status=draft

*Aggregated by* [Executable.](#page-97-5)[traceSwitchConfiguration](#page-97-6)

*Note* This meta-class represents the ability to contribute a part of a namespace.

[namespace,](#page-102-2) SecurityEventDefinition.eventSymbolName

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

<span id="page-110-1"></span>**Table A.24: SymbolProps**

traceMessage [DltMessage](#page-97-0) 0..1 ref Reference to the DltMessage that has to be routed in the

<span id="page-110-4"></span>**Table A.25: TraceSwitchConfiguration**

<span id="page-110-5"></span>traceSwitch [TraceSwitchEnum](#page-110-4) 0..1 attr Defines how the message is routed, either to

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

The message will be routed to ARTI-trace and to the logger.

5

111 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

*Note* This enumeration provides possible trace switches for DltMessages.

traceSwitchArti The message will be routed to ARTI-trace with minimal runtime influence.

**Tags:** atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=3

*Aggregated by* [TraceSwitchConfiguration](#page-110-1)[.traceSwitch](#page-110-5)

atp.Status=draft

atp.Status=draft

<span id="page-110-2"></span>**Tags:**

**Tags:**

trace switch

• ARTI trace, • Logger (default), • ARTI trace and logger

• None

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-110-0"></span>*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *[PortInterface](#page-102-3)*[.](#page-102-2)

4

traceSwitchLog The message will be routed to the logger that further processes the message to different sinks (see

**Table A.26: TraceSwitchEnum**

112 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-111-0"></span>LogMode) with different verbosities at runtime.

traceSwitchNone The message will not be routed. No runtime resources will be used.

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=0

*Enumeration* **TraceSwitchEnum**

**Tags:**

**Tags:**

<span id="page-111-1"></span>atp.Status=draft

atp.Status=draft

<span id="page-112-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

113 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

**(normative)**

operating system).

<span id="page-113-0"></span>**C Platform Extension API (normative)**

<span id="page-113-5"></span>**[SWS\_LOG\_20000] Definition of API function apext::log::TraceArti**

*Syntax:* template <typename MsgId, typename... Params>

*Template param:* MsgId the type of the msg\_id parameter

*Description:* Handles a modeled message, specific to the used trace tool.

void TraceArti (const MsgId &msg\_id, const Params &... params)

This function is only called internally by the Logger framework when switching between Log and TraceArti. It represents the interface to trace tools. The runtime overhead of this function shall

be kept as minimal as possible, e.g. by using specializations based on the MsgId.

114 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

Params the types of the params parameters *Parameters (in):* msg\_id an implementation-defined type identifying the message object params the arguments of the message

<span id="page-113-1"></span>**C.1 Header: apext/log/trace\_arti.h**

<span id="page-113-2"></span>**C.1.1 Non-Member Functions**

*Upstream requirements:* [RS\\_LT\\_00003](#page-15-1)

*Header file:* #include "apext/log/trace\_arti.h" *Scope:* namespace apext::log

<span id="page-113-6"></span>noexcept;

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-113-3"></span>**C.1.1.1 Other**

d

c

<span id="page-113-4"></span>**C.1.1.1.1 TraceArti**

This chapter provides a reference of the Platform Extension Interfaces defined by this functional cluster. Platform Extension Interfaces are intended to be used/provided by an OEM or Integrator to extend the functionality of the AUTOSAR Adaptive Platform.

<span id="page-114-0"></span>**D Not implemented requirements**

sponding requirement specifications.

This functional cluster implements all functional requirements specified in the corre-

115 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

<span id="page-115-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R23-11 and R24-11**

[\[SWS\\_LOG\\_00174\]](#page-57-3) Definition of API function ara::log::LogStream::LogStream [\[SWS\\_LOG\\_00175\]](#page-58-2) Definition of API function ara::log::LogStream::operator= [\[SWS\\_LOG\\_00176\]](#page-58-3) Definition of API function ara::log::LogStream::LogStream [\[SWS\\_LOG\\_00177\]](#page-59-2) Definition of API function ara::log::LogStream::operator=

[\[SWS\\_LOG\\_00262\]](#page-59-3) Definition of API function ara::log::LogStream::~LogStream [\[SWS\\_LOG\\_00265\]](#page-69-5) Definition of API type ara::log::ConnectionStateHandler

**Table E.1: Added Specification Items in R24-11**

5

116 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00259\]](#page-85-4) Definition of API function ara::log::Logger::Logger [\[SWS\\_LOG\\_00260\]](#page-85-5) Definition of API function ara::log::Logger::~Logger

[\[SWS\\_LOG\\_00021\]](#page-75-2) Definition of API function ara::log::CreateLogger [\[SWS\\_LOG\\_00039\]](#page-60-3) Definition of API function ara::log::LogStream::Flush

[\[SWS\\_LOG\\_00040\]](#page-64-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00041\]](#page-62-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00042\]](#page-62-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00043\]](#page-63-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00044\]](#page-63-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00045\]](#page-64-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00046\]](#page-66-2) Definition of API function ara::log::LogStream::operator<<

<span id="page-115-2"></span>**E.1.1 Added Specification Items in R24-11**

<span id="page-115-3"></span>**E.1.2 Changed Specification Items in R24-11**

[\[SWS\\_LOG\\_00001\]](#page-49-5) Queue Log Messages

**Number Heading**

**Number Heading**

This chapter provides an overview of the history of constraints and specification items. Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-115-1"></span>**E.1 Constraint and Specification Item Changes between**

4

[\[SWS\\_LOG\\_00047\]](#page-65-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00048\]](#page-65-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00049\]](#page-66-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00050\]](#page-67-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00051\]](#page-68-2) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00062\]](#page-67-3) Definition of API function ara::log::LogStream::operator<<

[\[SWS\\_LOG\\_00063\]](#page-55-2) Definition of API function ara::log::operator<<

[\[SWS\\_LOG\\_00124\]](#page-55-3) Definition of API function ara::log::operator<< [\[SWS\\_LOG\\_00125\]](#page-53-4) Definition of API function ara::log::operator<< [\[SWS\\_LOG\\_00126\]](#page-54-2) Definition of API function ara::log::operator<< [\[SWS\\_LOG\\_00127\]](#page-54-3) Definition of API function ara::log::operator<<

[\[SWS\\_LOG\\_00128\]](#page-68-3) Definition of API function ara::log::LogStream::operator<< [\[SWS\\_LOG\\_00129\]](#page-60-4) Definition of API function ara::log::LogStream::WithLocation

[\[SWS\\_LOG\\_00203\]](#page-69-4) Definition of API function ara::log::LogStream::operator<<

[\[SWS\\_LOG\\_00205\]](#page-82-2) Definition of API function ara::log::RegisterConnectionStateHandler

5

117 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00204\]](#page-86-4) Definition of API function ara::log::Logger::Log

[\[SWS\\_LOG\\_00131\]](#page-91-1) Definition of API function ara::log::Logger::WithLevel [\[SWS\\_LOG\\_00132\]](#page-61-2) Definition of API function ara::log::LogStream::WithTag [\[SWS\\_LOG\\_00133\]](#page-90-2) Definition of API function ara::log::Logger::LogWith

[\[SWS\\_LOG\\_00172\]](#page-84-3) Definition of API class ara::log::Logger [\[SWS\\_LOG\\_00173\]](#page-56-2) Definition of API class ara::log::LogStream [\[SWS\\_LOG\\_00201\]](#page-70-4) Definition of API function ara::log::Arg

[\[SWS\\_LOG\\_00207\]](#page-82-3) Definition of API class ara::log::Format [\[SWS\\_LOG\\_00208\]](#page-77-2) Definition of API function ara::log::Dflt [\[SWS\\_LOG\\_00209\]](#page-79-2) Definition of API function ara::log::Hex [\[SWS\\_LOG\\_00210\]](#page-79-3) Definition of API function ara::log::Hex [\[SWS\\_LOG\\_00211\]](#page-76-2) Definition of API function ara::log::Dec [\[SWS\\_LOG\\_00212\]](#page-75-3) Definition of API function ara::log::Dec [\[SWS\\_LOG\\_00213\]](#page-81-2) Definition of API function ara::log::Oct [\[SWS\\_LOG\\_00214\]](#page-81-3) Definition of API function ara::log::Oct [\[SWS\\_LOG\\_00215\]](#page-72-2) Definition of API function ara::log::Bin

[\[SWS\\_LOG\\_00064\]](#page-88-2) Definition of API function ara::log::Logger::LogFatal [\[SWS\\_LOG\\_00065\]](#page-87-2) Definition of API function ara::log::Logger::LogError [\[SWS\\_LOG\\_00066\]](#page-89-2) Definition of API function ara::log::Logger::LogWarn [\[SWS\\_LOG\\_00067\]](#page-88-3) Definition of API function ara::log::Logger::LogInfo [\[SWS\\_LOG\\_00068\]](#page-87-3) Definition of API function ara::log::Logger::LogDebug [\[SWS\\_LOG\\_00069\]](#page-89-3) Definition of API function ara::log::Logger::LogVerbose [\[SWS\\_LOG\\_00070\]](#page-86-3) Definition of API function ara::log::Logger::IsEnabled

**Number Heading**

4

**Number Heading**

[\[SWS\\_LOG\\_00216\]](#page-73-3) Definition of API function ara::log::Bin

[\[SWS\\_LOG\\_00217\]](#page-76-3) Definition of API function ara::log::DecFloat [\[SWS\\_LOG\\_00218\]](#page-77-3) Definition of API function ara::log::DecFloatMax [\[SWS\\_LOG\\_00219\]](#page-78-2) Definition of API function ara::log::EngFloat [\[SWS\\_LOG\\_00220\]](#page-78-3) Definition of API function ara::log::EngFloatMax [\[SWS\\_LOG\\_00221\]](#page-80-2) Definition of API function ara::log::HexFloat [\[SWS\\_LOG\\_00222\]](#page-80-3) Definition of API function ara::log::HexFloatMax [\[SWS\\_LOG\\_00223\]](#page-71-1) Definition of API function ara::log::AutoFloat [\[SWS\\_LOG\\_00224\]](#page-72-3) Definition of API function ara::log::AutoFloatMax

[\[SWS\\_LOG\\_00255\]](#page-90-3) Definition of API function ara::log::Logger::SetThreshold

[\[SWS\\_LOG\\_00258\]](#page-61-3) Definition of API function ara::log::LogStream::WithPrivacy

Configurable Namespace for Log and Trace

**Table E.2: Changed Specification Items in R24-11**

**Table E.3: Deleted Specification Items in R24-11**

**Table E.4: Added Constraints in R24-11**

118 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

[\[SWS\\_LOG\\_00256\]](#page-73-2) Definition of API function ara::log::CreateLogger

[\[SWS\\_LOG\\_00263\]](#page-74-1) Definition of API function ara::log::CreateLogger [\[SWS\\_LOG\\_20000\]](#page-113-5) Definition of API function apext::log::TraceArti

<span id="page-117-0"></span>**E.1.3 Deleted Specification Items in R24-11**

**Number Heading**

<span id="page-117-1"></span>**E.1.4 Added Constraints in R24-11**

<span id="page-117-2"></span>**E.1.5 Changed Constraints in R24-11**

[SWS\_LOG\_20005]

**Number Heading**

[\[SWS\\_LOG\\_-](#page-93-3) [CONSTR\\_-](#page-93-3) [00001\]](#page-93-3)

none

<span id="page-118-0"></span>**E.1.6 Deleted Constraints in R24-11**

<span id="page-118-3"></span>**E.3.1 Added Advisories in R22-11**

<span id="page-118-4"></span>**E.3.2 Changed Advisories in R22-11**

<span id="page-118-5"></span>**E.3.3 Deleted Advisories in R22-11**

<span id="page-118-6"></span>**E.3.4 Added Constraints in R22-11**

<span id="page-118-7"></span>**E.3.5 Changed Constraints in R22-11**

<span id="page-118-8"></span>**E.3.6 Deleted Constraints in R22-11**

<span id="page-118-1"></span>**E.2 Constraint and Specification Item Changes between**

<span id="page-118-2"></span>**E.3 Constraint and Specification Item Changes between**

119 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

**AUTOSAR Release R22-11 and R23-11**

**AUTOSAR Release R21-11 and R22-11**

none

none

none

none

none

none

none

<span id="page-119-0"></span>**E.4 Constraint and Specification Item Changes between**

<span id="page-119-7"></span>**E.5 Constraint and Specification Item Changes between**

120 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

**AUTOSAR Release R20-11 and R21-11**

<span id="page-119-1"></span>**E.4.1 Added Advisories "in R21-11"**

<span id="page-119-2"></span>**E.4.2 Changed Advisories "in R21-11"**

<span id="page-119-3"></span>**E.4.3 Deleted Advisories "in R21-11"**

<span id="page-119-4"></span>**E.4.4 Added Constraints "in R21-11"**

<span id="page-119-5"></span>**E.4.5 Changed Constraints "in R21-11"**

<span id="page-119-6"></span>**E.4.6 Deleted Constraints "in R21-11"**

<span id="page-119-8"></span>**E.5.1 Added Constraints in 18-10**

<span id="page-119-9"></span>**E.5.2 Changed Constraints in 18-10**

**AUTOSAR Release 18-03 and 18-10**

none

none

none

none

none

none

none

none

<span id="page-120-0"></span>**E.5.3 Deleted Constraints in 18-10**

<span id="page-120-2"></span>**E.6.1 Added Constraints in 18-03**

<span id="page-120-3"></span>**E.6.2 Changed Constraints in 18-03**

<span id="page-120-4"></span>**E.6.3 Deleted Constraints in 18-03**

**AUTOSAR Release 17-10 and 18-03**

<span id="page-120-1"></span>**E.6 Constraint and Specification Item Changes between**

121 of 121 Document ID 853: AUTOSAR\_AP\_SWS\_LogAndTrace

none

none

none

none