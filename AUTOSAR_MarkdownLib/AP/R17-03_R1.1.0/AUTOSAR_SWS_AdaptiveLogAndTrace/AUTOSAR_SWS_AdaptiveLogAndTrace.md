**Document Title** Specification of Log and Trace

**Document Change History**

Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Change Description**

Release Management

**Document Identification No** 853

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03 AUTOSAR

for Adaptive Platform

1 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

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

2 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Introduction and functional overview**

logging information has its own severity level.

(this also includes e.g. ARA::COM)

sort, or filter the received logging frames.

by the [2] PRS DLT protocol Specification.

Logging.

This specification specifies the functionality of the AUTOSAR Functional Cluster

Adaptive Logging provides interfaces for applications to forward logging information onto the communication bus, the console, or to the file system. Every of the provided

For every severity level, a separate method is provided to be used by applications.

representation format, a protocol is needed. For this purpose, the DLT protocol can

Detailed information regarding the use cases and the DLT protocol itself are provided

The DLT protocol can add additional information like an ECU ID to the provided logging information. This information can be used by a DLT Logging Client to relate,

In addition, utility methods are provided to convert decimal values into the

To pack the provided logging information into a standardized delivering and

hexadecimal number system, or into the binary digit system.

be used which is standardized within the AUTOSAR consortium

4 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Figure 1: Architecture overview**

<span id="page-4-0"></span>**2 Acronyms and abbreviations**

*Description:*

Log message Log message, including header(s)

floats, chars, etc.

DLT protocol Original name of the protocol itself (Diagnostic, Log and Trace) Logging API The main logging interface towards user applications as a library

Logging framework Implementation of the software solution used for Logging purpose

Log severity level Meta information about the severity of a passed logging information PoD Plain old data type supported natively by most platforms. Integers,

Logging Client An external tool which can remotely interact with the logging framework

Logging back-end Implementation of the Logging Protocol, e.g. DLT

*Abbreviation / Acronym:*

5 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Related documentation**

[1] AUTOSAR Requirements on Logging

<span id="page-5-1"></span>**3.1 Input documents** 

AUTOSAR\_RS\_Logging

[2] DLT protocol Specification PRS\_DLTProtocol

<span id="page-5-2"></span>**3.2 Related specification**

N/A

6 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-6-0"></span>**4 Constraints and assumptions**

The provided C++ API is designed to be independent from the underlying Logging

AUTOSAR Adaptive Log and Trace can be used for all car domains.

<span id="page-6-1"></span>**4.1 Limitations**

<span id="page-6-2"></span>protocol back-end implementation.

**4.2 Applicability to car domains**

7 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-7-0"></span>**5 Dependencies to other Functional Clusters**

This specification is part of the AUTOSAR Adaptive Platform and therefore depends

<span id="page-7-1"></span>There are no dependencies to other functional clusters.

**5.1 Platform dependencies**

on it.

8 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

SWS\_LOG\_00003, SWS\_LOG\_00004, SWS\_LOG\_00020

SWS\_LOG\_00008, SWS\_LOG\_00009, SWS\_LOG\_00010, SWS\_LOG\_00011, SWS\_LOG\_00012, SWS\_LOG\_00013, SWS\_LOG\_00018, SWS\_LOG\_00039, SWS\_LOG\_00040, SWS\_LOG\_00041, SWS\_LOG\_00042, SWS\_LOG\_00043, SWS\_LOG\_00044, SWS\_LOG\_00045, SWS\_LOG\_00046, SWS\_LOG\_00047, SWS\_LOG\_00048, SWS\_LOG\_00049, SWS\_LOG\_00064, SWS\_LOG\_00065, SWS\_LOG\_00066, SWS\_LOG\_00067, SWS\_LOG\_00068, SWS\_LOG\_00069, SWS\_LOG\_0050, SWS\_LOG\_0051, SWS\_LOG\_0052,

SWS\_LOG\_00005, SWS\_LOG\_00006, SWS\_LOG\_00021

SWS\_LOG\_00014, SWS\_LOG\_00038, SWS\_LOG\_0061

SWS\_LOG\_00015, SWS\_LOG\_00016, SWS\_LOG\_00022, SWS\_LOG\_00023, SWS\_LOG\_00024, SWS\_LOG\_00025, SWS\_LOG\_00026, SWS\_LOG\_00027, SWS\_LOG\_00028, SWS\_LOG\_00029, SWS\_LOG\_0053, SWS\_LOG\_0054, SWS\_LOG\_0055, SWS\_LOG\_0056, SWS\_LOG\_0057, SWS\_LOG\_0058, SWS\_LOG\_0059, SWS\_LOG\_0060

SWS\_LOG\_00017, SWS\_LOG\_00030, SWS\_LOG\_00031, SWS\_LOG\_00032, SWS\_LOG\_00033, SWS\_LOG\_00034, SWS\_LOG\_00035, SWS\_LOG\_00036, SWS\_LOG\_00037

SWS\_LOG\_00004, SWS\_LOG\_00020

SWS\_LOG\_0062, SWS\_LOG\_0063

SWS\_LOG\_00007, SWS\_LOG\_00070

SWS\_LOG\_00019

RS\_LOG\_00010 Early logging SWS\_LOG\_00001, SWS\_LOG\_00002, SWS\_LOG\_00015,

<span id="page-8-0"></span>**6 Requirements tracing**

registration

Information

Logging Information.

Information targets

severity level

functions for hexadecimal and binary values

RS\_LOG\_00007 Provide raw buffer content

RS\_LOG\_00008 Check the current

RS\_LOG\_00009 Conversion

about Applications

RS\_LOG\_00001 Initialization and

RS\_LOG\_00002 Meta information

RS\_LOG\_00003 Providing Logging

RS\_LOG\_00004 Grouping of

RS\_LOG\_00005 Logging

**Requirement Description Satisfied by**

9 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-9-0"></span>**7 Functional specification**

chapter 7.3)

<span id="page-9-1"></span>**7.1 Necessary parameters**

The concept of log contexts:

with the following information:

- Application description - The default log level

- Application ID

- The log mode - The directory path

the following information: - Context ID

- Context description

be assigned.

default context.

The concept of identifying the user application:

optionally a description has to be assigned.

To do so, the following functionalities are provided:

2) Methods to initiate log messages (see chapter 7.2)

This functional cluster specifies the usage of the defined C++11 API for logging purpose. Applications can use these functions to forward logging information to the

bus, or to forward the logging information to the console or to the file system.

1) Methods for initializing the Logging framework (see chapter 7.1)

3) Utility methods to convert decimal values into hex- or binary values (see

In order to distinguish the logs from different applications within a system (e.g. an ECU or even whole vehicle), every application in the system a particular ID and

In order to distinguish the logs from different logical groups within an application, every context within an application a particular ID and optionally a description has to

Every application can have an arbitrary amount of contexts, but at least one – the

A log context can be seen as a logger instance what is known from other on the

The using application needs to configure the Logging framework once at early startup

market available logging frameworks. E.g. Android logger etc.

10 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The using application can request contexts from the Logging framework, by providing

The Application ID is an identifier which allows to associate generated logging information with its user application. The Application ID is passed as a string value. Depending on the Logging framework actual implementation, the length of the

Application ID might be limited. To be able to unambiguously associate the received logging information to the origin, it is recommended to assign unique Application IDs

It is also recommended to assign unique IDs per application process, meaning if the

same application is started multiple times it shall have an own ID per instance.

Since the length of the Application ID can be quite short, optionally an additional descriptive text can be provided. This Application description is passed as a string.

**7.1.1 Application ID**

**Note:**

within the vehicle or at least within one ECU.

The max. length is implementation dependent.

**7.1.2 Application description**

11 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The Log Level represents the severity of the log messages. Severity levels are

severity level will be processed by the Logging framework, the rest is ignored.

The Default Log Level is the programmatically configured log reporting level for a

The application wide log reporting level shall be adjustable during runtime. The realization is implementation detail of the underlying back-end. E.g. remotely, via a

Design rationale of providing a programmatically default log reporting level only

- The more fine granular adjustments will be still possible during runtime.

information can be processed in different ways. The destination (the log message sink) can be the console output, saved into a file on the file system, or sent over the communication bus. Each of these destinations can be selected in parallel at the

How and if the Logging API and its underlying protocol back-end supports these

In case the file system mode is set as a destination directory path needs to be provided. The actual file name will be generated by the Logging framework.

application wide vs. having them also more fine granular on context level:

Depending on the Logging framework implementation, the passed logging

The application log level acts as a reporting filter. Only log messages having a higher

Each initiated log message is qualified with such a severity level. The default Log Level is set at initialization per Application ID.

client (DLT). Same applies for the context reporting level.

- Simplifying the API usage as much as needed.

**7.1.3 Default Log Level**

defined in chapter 7.3.

certain application.

**7.1.4 Log Mode**

modes, is implementation detail.

same time.

**7.1.5 File path**

**7.1.6 Context ID**

Application.

12 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The Context ID is an identifier, which is used to logically group logging information within the scope of an user application. The Context ID is passed as a string value. Depending on the Logging framework actual implementation, the length of the Context ID might be limited. To be able unambiguously associate the received logging information, it is recommended to assign unique Context IDs within each

Spend special attention to library components, which are meant to be used by applications and therefore are running within the application's process scope. Logs done out of those libraries will end-up inside the scope of the parent application. In order to distinguish the internal library logs from the application logs or from other library logs within same process, each library might need to reserve own Context IDs

system wide – at least when it's going to be used by more than one application.

Since the length of the Context ID can be quite short, optionally an additional descriptive text can be provided. This Context description is passed as a string. The maximum length of the Context description is implementation dependent.

**Note:**

**7.1.7 Context description**

13 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-13-0"></span>**7.2 Initialization of the Logging framework** 

mode.

logging information.

**[SWS\_LOG\_00001]** ⌈

⌋ (RS\_LOG\_00010)

**[SWS\_LOG\_00002]** ⌈

they throw exceptions. ⌋ (RS\_LOG\_00010)

**[SWS\_LOG\_00003]** ⌈

**[SWS\_LOG\_00004]** ⌈

- Application ID

- The log mode

- Application description - The default log level

⌋ (RS\_LOG\_00001, RS\_LOG\_00002)

given properties. ⌋ (RS\_LOG\_00001)

anyway.

Before logging information can be processed, the Logging framework needs to be initialized, and the using application need to be registered. To do so, information needs to be provided to the Logging framework like the Application ID and the log

information, whereas the log mode defines where the logging information is routed to. Possible destinations are the console, the file system, or the communication bus. These three destinations can also be used in combination at the same time.

Next to the registration of the applications at the Logging framework, also the socalled "contexts" need to be registered. These contexts are used to logically cluster

In addition to registration of the applications and the contexts, applications can verify the current active severity (also known as log level). To spare CPU load and memory consumption, this information can be used by the applications to avoid the generation of logging information, which will be filtered out by the Logging framework later on

All messages logged before the initialization of the Logging framework is done shall be stored inside a ring-buffer with a limited size. That means, oldest entries are lost if

In case of any errors occurring inside the Logging framework or underlying system, it is intended to not bother the applications and silently discard the function calls. For this purpose, the relevant interfaces (see chapter 8) do not specify return values nor

Before log messages can be processed, the InitLogging() function needs to be called. This function initializes the Logging framework for the application with the

By calling InitLogging(), the following parameters need to be provided:

- The directory path (opt. in case of LogMode::kFile)

the buffer exceeds. The size of the buffer is implementation detail.

The Application ID is used to identify and to associate the provided logging

14 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

Depending on the Logging framework implementation not all of the features might be

Before log message can be processed, at least one logger context has to be

By calling CreateLogger(), the following parameters need to be provided:

Applications may want to check the actual configured reporting log level of certain logger contexts before doing log data preparation that is runtime intensive. To check if a desired log level is configured, the function IsLogEnabled() shall be called.

Doing this avoids the CPU and memory consuming preparation of logging information, which will be filtered by the Logging framework later on anyway. ⌋

ensured until the end of application's process. ⌋ (RS\_LOG\_00004)

This information might be used by the used Logging framework.

available. Calling function CreateLogger() will create a logger context instance internally inside the Logging framework and returned as reference to the using

application. This strong ownership relationship of contexts to the Logging framework ensure correct housekeeping of the involved resources. The design rationale behind is, once a context was registered against the protocol back-end, its lifetime must be

supported, hence not all of the properties will be used.

**Note:**

**[SWS\_LOG\_00005]** ⌈

**[SWS\_LOG\_00006]** ⌈

⌋ (RS\_LOG\_00004)

**[SWS\_LOG\_00007]** ⌈

(RS\_LOG\_00008)

**Note:**

- The context ID

- The context description

15 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The Adaptive Logging framework offers stream based API for message creation that

Design rationale for having insert stream based API vs. function-like solutions:

- De-facto standard way of concatenating args in C++ or in other words,

C++ stream operators translates to normal function calls after compilation, it's just another syntax, there is no difference compared to functions having a variadic

To initiate log messages to the Logging framework, C++ interfaces are provided. For every severity (also known as log level), a separate function call is foreseen.

- Enables easy way of having a multi-line message builder

argument pack. Actually compilers does expand them in the same way.

- Error (Error with impact to correct functionality)

- Debug (Detailed information for programmers)

- Warn (Warning if correct behavior cannot be ensured)

<span id="page-15-0"></span>**7.3 Log Messages**

**Performance remark:**

**Note:**

**Design rationale:**

generic function:

already supports all primitive data types (PoDs).

- Convenient usage for developers

passing data to objects

The following severities are defined:

- Off (no logging) - Fatal (Fatal error)

- Info (High level information)

- Verbose (Verbose debug message)

- Technically no difference, just a shortcut

instances of the LogStream class.

16 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

Off is not applicable for log message. This level can be used to set reporting level for the Logging framework either programmatically in InitLogging() or during runtime.

For having separate functions per log level vs. passing log level as parameter to a

Each to be processed log message is represented as a stream object which is an

By calling one of the Log\*() functions, a temporary unnamed LogStream object will

be created with a scoped life time, that lasts until the end of the statement.

- Convenient usage of the API, less to type, clearer reading

Design rationale for having temporary stream objects vs. some global-buffer-based

- End-of-statement expression is required to gain **scoped** resource **access** - Guaranteed scoped access if required to ensure **thread safety** which enables to log out messages concurrently and have them processed in one piece - Convenient usage for developer due to the fact that he does not need to care for resource-life-cycle (the stream object goes automatically out-of-scope)

- Costs of trivial constructor/destructor (e.g. empty ones) is cheap, actually

It is also possible to use the API in an alternative way by storing a LogStream object locally in some named variable. The difference to the temporary object is that it won't go out of scope already at the end of the statement, but stays valid and re-usable as long as the variable exists. Hence, it can be feed with data distributed over multiple lines of code. To get the message buffer processed by the Logging framework, the Flush() method needs to be called, otherwise the buffer will be processed when the object dies – when the variable goes out of scope, at the end of the function block.

Due to the fact that no longer a LogStream object is created per message, but rather could be re-used for multiple messages, the costs for this object creation is paid only

depending on the Logging framework implementation. However the main goal of this

applications, because then the developers need to take care for concurrent resource

once – per log level. How much this really influences the actual performance if

alternative usage of the API is to get the multi-line builder functionality.

access as it is no longer ensured by the Logging API.

It is highly advised NOT to hold global LogStream objects in multi-threaded

passes them back via RVO (return-value-optimization is C++11 ISO standard), which results in a no-cost operation for the transition of a LogStream object

instantiating an object in C++ equals of instantiating a struct in C - Logger class API is designed to create a stack object of LogStream and

- Required **destructor** semantic to express **end-of-statement**

- Costs of constructor/destructor depends on their content and is

implementation detail of the Logging framework

log solution (e.g. std::cout):

**Performance remark:**

**Performance remark:**

**Note:** 

after a Log\*() function call

**Store LogStream objects in a variable:**

17 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

// unnamed temporary LogStream object will process the arguments and dies

// locally stored LogStream object will process the arguments until either

// is called or it goes out of scope from the block is was created

All Log\*() interfaces are designed to guarantee no-throw behavior. Actually this

To initiate a log message with the Log level Fatal, the API LogFatal() shall be called. This API returns LogStream object that has to be used by passing arguments

To initiate a log message with the Log level Error, the API LogError() shall be called. This API returns LogStream object that has to be used by passing arguments

To initiate a log message with the Log level Warning, the API LogWarning() shall

be called. This API returns LogStream object that has to be used by passing

To initiate a log message with the Log level Info, the API LogInfo() shall be called. This API returns LogStream object that has to be used by passing arguments

**Usage examples:** 

logInfo.Flush();

**Exception safety:**

**[SWS\_LOG\_00008]** ⌈

**[SWS\_LOG\_00009]** ⌈

(RS\_LOG\_00003)

(RS\_LOG\_00003)

(RS\_LOG\_00003)

(RS\_LOG\_00003)

**[SWS\_LOG\_00012]** ⌈

**[SWS\_LOG\_00011]** ⌈

**[SWS\_LOG\_00010]** ⌈

LogInfo() << "some log information" << 123;

logInfo << "some log information" << 123; logInfo << "some other information";

via the insert stream operator "<<".⌋ (RS\_LOG\_00003)

LogStream logInfo = LogInfo();

applies for the whole Logging API.

via the insert stream operator "<<".⌋

via the insert stream operator "<<".⌋

via the insert stream operator "<<".⌋

arguments via the insert stream operator "<<".⌋

logInfo << "a new message…" << 456;

after ";"

Flush()

18 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

To initiate a log message with the Log level Debug, the API LogDebug() shall be called. This API returns LogStream object that has to be used by passing arguments

To initiate a log message with the Log level Verbose, the API LogVerbose() shall

be called. This API returns LogStream object that has to be used by passing

To log raw data by providing a buffer, the API RawBuffer() shall be called. ⌋

Sometimes it makes sense to represent integer numbers in hexadecimal- or binary

In case a decimal number is converted into the hexadecimal or binary system, it shall be converted into the two's complement representation, whereas the most significant

For this purpose, the following functions are defined to convert provided decimal

bit shall be set to '1' for negative numbers, and shall be set to '0' for positive

To convert an integer decimal number into a hexadecimal format, the function

To convert an integer decimal number into a binary format, the API BinFormat()

**[SWS\_LOG\_00013]** ⌈

(RS\_LOG\_00003)

(RS\_LOG\_00007)

**[SWS\_LOG\_00014]** ⌈

**[SWS\_LOG\_00015]** ⌈

**[SWS\_LOG\_00016]** ⌈

**[SWS\_LOG\_00017]** ⌈

shall be called. ⌋ (RS\_LOG\_00010)

<span id="page-18-0"></span>**7.4 Conversion functions**

format instead of decimal format.

arguments via the insert stream operator "<<".⌋

numbers into the hexadecimal or binary system.

numbers. ⌋ (RS\_LOG\_00009, RS\_LOG\_00010)

HexFormat() shall be called. ⌋ (RS\_LOG\_00009)

19 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

<span id="page-19-0"></span>**8 API specification**

<span id="page-19-1"></span>**8.1 Type definitions**

**8.1.1 LogLevel**

**[SWS\_LOG\_00018]** ⌈ **Name:** LogLevel **Type:** uint8\_t

**Range:** kOff 0 No logging.

**Syntax:** enum class LogLevel : uint8\_t {

**Range:** kRemote 0x01 Sent remotely.

**Syntax:** enum class LogMode : uint8\_t { kRemote, kFile, kConole

provided for this type.

kFile 0x02 Save to file. kConsole 0x04 Forward to console.

**Description:** Log mode. Flags, used to configure the sink for log messages.

 kOff, kFatal, kError, kWarn, kInfo, kDebug, kVerbose

**Description:** List of possible severity levels.

}; **Header file:** logcommon.hpp

⌋ (RS\_LOG\_00003)

**8.1.2 LogMode**

**[SWS\_LOG\_00019]** ⌈ **Name:** LogMode **Type:** uint8\_t

}; **Header file:** logcommon.hpp

⌋ (RS\_LOG\_00005)

kFatal 1 Fatal error.

kError 2 Error with impact to correct functionality. kWarn 3 Warning if correct behavior cannot be ensured.

kInfo 4 Informational, high level understanding. kDebug 5 Detailed information for programmers.

kVerbose 6 Extra-verbose debug messages.

20 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

Note: In order to combine flags, at least the OR and AND operators needs to be

<span id="page-20-0"></span>**8.2 Function definitions**

**Service name:** InitLogging

**Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

**Syntax:** void InitLogging(

std::string appId,

LogMode logMode,

) noexcept; **Parameters (in):** appId The ID of the Application

Usage:

**Parameters (in):** ctxId The context ID

Logging framework.

{

}

⌋ (RS\_LOG\_00001, RS\_LOG\_00002)

**Service name:** CreateLogger

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00004)

**8.2.2 CreateLogger**

**[SWS\_LOG\_00021]** ⌈

std::string appDescription, LogLevel appDefLogLevel,

std::string directoryPath

**Description:** Initializes the logging framework for the application with given

int main(int argc, char\* argv[])

generated by the Logging framework.

LogLevel::kVerbose, LogMode::kRemote);

**Syntax:** Logger& CreateLogger(std::string ctxId, std::string

ctxDescription) noexcept;

**Return value:** Reference to the internal managed instance of a Logger object.

appDescription Description of the Application appDefLogLevel The application's default log level logMode The log mode(s) to be used

directoryPath The directory path for the file log mode

properties. In case that in logMode the kFile flag is set, the directory path needs to be provided as the. The actual file name will be

Note: The call to InitLogging shall be done as early as possible inside the program runnable (e.g. the main() function or some init function).

InitLogging("ABCD", "This is the application known as ABCD",

ctxDescription The description of the provided context ID

**8.2.1 InitLogging**

**[SWS\_LOG\_00020]** ⌈

21 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Description:** Creates a [Logger](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1Logger.xhtml) object, holding the context which is registered in the

Ownership stays within the Logging framework.

hexadecimal number system

hexadecimal number system

hexadecimal number system

**8.2.3 HexFormat (uint8)**

**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00009)

**8.2.4 HexFormat (int8)**

**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.5 HexFormat (uint16)**

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00009)

**Service name:** HexFormat

**Syntax:** LogHex16 HexFormat(

⌋ (RS\_LOG\_00009)

**Syntax:** LogHex8 HexFormat(

**Syntax:** LogHex8 HexFormat(

**[SWS\_LOG\_00022] conversion of a uint8 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**[SWS\_LOG\_00023] conversion of an int8 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**Description:** Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

**[SWS\_LOG\_00024] conversion of a unit16 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

uint8\_t value ) noexcept;

**Return value:** LogHex8 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

int8\_t value ) noexcept;

**Return value:** LogHex8 type that has a built-in stream handler.

uint16\_t value ) noexcept;

**Return value:** LogHex16 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

22 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

hexadecimal number system

hexadecimal number system

hexadecimal number system

**8.2.6 HexFormat (int16)**

**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.7 HexFormat (uint32)**

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.8 HexFormat (int32)**

**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00009)

**Syntax:** LogHex32 HexFormat(

⌋ (RS\_LOG\_00009)

**Service name:** HexFormat

**Syntax:** LogHex32 HexFormat(

⌋ (RS\_LOG\_00009)

**Syntax:** LogHex16 HexFormat(

**[SWS\_LOG\_00025] conversion of an int16 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**Description:** Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

**[SWS\_LOG\_00026] conversion of a uint32 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**[SWS\_LOG\_00027] conversion of an int32 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**Description:** Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

uint32\_t value ) noexcept;

**Return value:** LogHex32 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

int32\_t value ) noexcept;

**Return value:** LogHex32 type that has a built-in stream handler.

int16\_t value ) noexcept;

**Return value:** LogHex16 type that has a built-in stream handler.

23 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

hexadecimal number system

hexadecimal number system

**8.2.9 HexFormat (uint64)**

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.10 HexFormat (int64)**

**Service name:** HexFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.11 BinFormat (uint8)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin8 BinFormat(

⌋ (RS\_LOG\_00009)

**Syntax:** LogHex64 HexFormat(

⌋ (RS\_LOG\_00009)

**Service name:** HexFormat

**Syntax:** LogHex64 HexFormat(

**[SWS\_LOG\_00028] conversion of a uint64 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**[SWS\_LOG\_00029] conversion of an int64 into a hexadecimal value** ⌈

**Parameters (in):** value Decimal number to be converted into

**Description:** Logs decimal numbers in hexadecimal format. Negatives are represented in 2's complement.

uint64\_t value ) noexcept;

**Return value:** LogHex64 type that has a built-in stream handler.

**Description:** Logs decimal numbers in hexadecimal format.

int64\_t value ) noexcept;

**Return value:** LogHex64 type that has a built-in stream handler.

**[SWS\_LOG\_00030] conversion of a uint8 into a binary value** ⌈

uint8\_t value ) noexcept;

**Return value:** LogBin8 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

24 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Parameters (in):** value Decimal number to be converted into a binary

value

**8.2.12 BinFormat (int8)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.13 BinFormat (uint16)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.14 BinFormat (int16)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin16 BinFormat(

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin16 BinFormat(

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin8 BinFormat(

**[SWS\_LOG\_00031] conversion of an int8 into a binary value** ⌈

**Parameters (in):** value Decimal number to be converted into a binary

**Description:** Logs decimal numbers in binary format. Negatives are represented in

**Parameters (in):** value Decimal number to be converted into a binary

value

value

int8\_t value ) noexcept;

**Return value:** LogBin8 type that has a built-in stream handler.

2's complement.

**[SWS\_LOG\_00032] conversion of a uint16 into a binary value** ⌈

uint16\_t value ) noexcept;

**Return value:** LogBin16 type that has a built-in stream handler.

**[SWS\_LOG\_00033] conversion of an int16 into a binary value** ⌈

int16\_t value ) noexcept;

**Return value:** LogBin16 type that has a built-in stream handler.

2's complement.

**Description:** Logs decimal numbers in binary format.

25 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Parameters (in):** value Decimal number to be converted into a binary

**Description:** Logs decimal numbers in binary format. Negatives are represented in

value

**8.2.15 BinFormat (uint32)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.16 BinFormat (int32)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.2.17 BinFormat (uint64)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin64 BinFormat(

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin32 BinFormat(

⌋ (RS\_LOG\_00010)

**Syntax:** LogBin32 BinFormat(

**[SWS\_LOG\_00034] conversion of a uint32 into a binary value** ⌈

**Parameters (in):** value Decimal number to be converted into a binary

**Parameters (in):** value Decimal number to be converted into a binary

**Description:** Logs decimal numbers in binary format. Negatives are represented in

**Parameters (in):** value Decimal number to be converted into a binary

value

value

value

uint32\_t value ) noexcept;

**Return value:** LogBin32 type that has a built-in stream handler.

**[SWS\_LOG\_00035] conversion of an int32 into a binary value** ⌈

int32\_t value ) noexcept;

**Return value:** LogBin32 type that has a built-in stream handler.

**[SWS\_LOG\_00036] conversion of a uint64 into a binary value** ⌈

uint64\_t value ) noexcept;

**Return value:** LogBin64 type that has a built-in stream handler.

**Description:** Logs decimal numbers in binary format.

2's complement.

**Description:** Logs decimal numbers in binary format.

26 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**8.2.18 BinFormat (int64)**

**Service name:** BinFormat

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00010)

**8.2.19 RawBuffer**

**[SWS\_LOG\_00038]** ⌈

**Service name:** RawBuffer

**Parameters (in):** value **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00007)

**Syntax:** template <typename T>

**Syntax:** LogBin64 BinFormat(

**[SWS\_LOG\_00037] conversion of an int64 into a binary value** ⌈

**Parameters (in):** value Decimal number to be converted into a binary

**Description:** Logs decimal numbers in binary format. Negatives are represented in

LogRawBuffer RawBuffer(

**Return value:** LogRawBuffer type that has a built-in stream handler

const T& value ) noexcept;

**Description:** Logs raw binary data by providing a buffer

value

int64\_t value ) noexcept;

**Return value:** LogBin64 type that has a built-in stream handler.

2's complement.

27 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The Class LogStream represents a log message, allowing for insert stream operators

Normally, using applications would not use this class directly, but use one of the log methods provided in the main logging API instead. Those methods automatically setup a temporary object of this class with the given log severity level. The only reason to get in touch with this class directly is, if developers want to hold a

LogStream object longer than the default one-statement scope. This is useful in order to create log messages that are distributed over multiple code lines. See Flush()

Once this temporary object gets out of scope, its destructor is taking care that the

LogStream supports all of the PoDs natively. However, it can be easily extended for new complex types by providing a stream operator that makes use of already

LogStream& operator<<(LogStream& out, const MyCustomType& value) {

message buffer is ready to be processed in the Logging framework.

**8.3.1.1 Extending the Logging API to understand custom types**

return (out << value.foo << value.bar);

LogDebug() << MyCustomType{42, "The answer is"};

<span id="page-27-0"></span>**8.3 Class definitions**

**8.3.1 Class LogStream**

**Note:**

to be used for appending data.

method for further information.

struct MyCustomType {

 int8\_t foo; std::string bar;

supported types.

};

}

Example:

28 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**8.3.1.2 LogStream::Flush**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

**Service name:** LogStream::Flush **Syntax:** void Flush ();

**[SWS\_LOG\_00039]** ⌈

⌋ (RS\_LOG\_00003)

**Note:**

29 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Description:** Sends out the current log buffer and initiates a new message stream.

Calling [Flush\(\)](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/group__logstream.xhtml%23ga5f1381ad08898c84202c3a7b3eb8e035) is only necessary if the [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object is going to be re-used within the same scope. Otherwise, if the object goes out of scope (e.g. end of

function block), than flush operation will be anyway done internally by the destructor.

**8.3.1.3 Build-in operators for natively supported types:**

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Syntax:** LogStream& operator<<(bool value) noexcept

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator<<(uint8\_t value) noexcept

**Syntax:** LogStream& operator<<(uint16\_t value) noexcept

**Syntax:** LogStream& operator<<(uint32\_t value) noexcept

**[SWS\_LOG\_00040]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00041]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00042]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00043]** ⌈

⌋ (RS\_LOG\_00003)

**Service name:** bool handler

**Parameters (in):** bool value **Parameters (inout):** None **Parameters (out):** None

**Service name:** uint8\_t handler

**Parameters (in):** uint8\_t value

**Service name:** uint16\_t handler

**Parameters (in):** uint16\_t value

**Service name:** uint32\_t handler

**Parameters (in):** uint32\_t value

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Exceptions:** None

30 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**[SWS\_LOG\_00044]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00045]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00046]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00047]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00048]** ⌈

⌋ (RS\_LOG\_00003)

**Service name:** uint64\_t handler

**Parameters (in):** uint64\_t value

**Service name:** int8\_t handler

**Parameters (in):** int8\_t value **Parameters (inout):** None **Parameters (out):** None

**Service name:** int16\_t handler

**Parameters (in):** int16\_t value

**Service name:** int32\_t handler

**Parameters (in):** int32\_t value

**Service name:** int64\_t handler

**Parameters (in):** int64\_t value

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Exceptions:** None

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Syntax:** LogStream& operator<<(uint64\_t value) noexcept

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator<<(int8\_t value) noexcept

**Syntax:** LogStream& operator<<(int16\_t value) noexcept

**Syntax:** LogStream& operator<<(int32\_t value) noexcept

**Syntax:** LogStream& operator<<(int64\_t value) noexcept

31 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**[SWS\_LOG\_00049]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_0050]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_0051]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_0052]** ⌈

⌋ (RS\_LOG\_00003)

**Service name:** float handler

**Parameters (in):** float value **Parameters (inout):** None **Parameters (out):** None

**Service name:** double handler

**Parameters (in):** double value

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (in):** char\* value **Parameters (inout):** None **Parameters (out):** None

**Service name:** int16\_t handler

**Parameters (in):** int16\_t value

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Exceptions:** None

**Exceptions:** None

**Syntax:** LogStream& operator<<(float value) noexcept

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator<<(int16\_t value) noexcept

**Syntax:** LogStream& operator<<(double value) noexcept

**Syntax:** LogStream& operator<<(const char\* const value)

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Service name:** null-terminated char string handler

noexcept

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

32 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**8.3.1.4 Build-in operators for conversion types:**

**Parameters (in):** Reference to LogHex8 value

**Return value:** Reference to a LogStream object

noexcept

**Return value:** Reference to a LogStream object

noexcept

**Return value:** Reference to a LogStream object

noexcept

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to LogHex64 value

**Parameters (in):** Reference to LogHex32 value

**Parameters (in):** Reference to LogHex16 value

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator<<(const LogHex16& value)

**Syntax:** LogStream& operator<<(const LogHex32& value)

**Syntax:** LogStream& operator<<(const LogHex64& value)

**Syntax:** LogStream& operator<<(const LogHex8& value) noexcept

**[SWS\_LOG\_0053]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0054]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0055]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0056]** ⌈

⌋ (RS\_LOG\_00009)

**Service name:** LogHex handler

**Service name:** LogHex16 handler

**Service name:** LogHex32 handler

**Service name:** LogHex64 handler

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

33 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**Syntax:** LogStream& operator<<(const LogBin8& value) noexcept

**[SWS\_LOG\_0057]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0058]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0059]** ⌈

⌋ (RS\_LOG\_00009)

**[SWS\_LOG\_0060]** ⌈

⌋ (RS\_LOG\_00009)

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Service name:** LogBin8 handler

**Service name:** LogBin16 handler

**Service name:** LogBin32 handler

**Service name:** LogBin64 handler

**Parameters (in):** Reference to LogBin8 value

**Return value:** Reference to a LogStream object

noexcept

**Return value:** Reference to a LogStream object

**Parameters (in):** Reference to LogBin16 value

**Parameters (in):** Reference to LogBin32 value

**Parameters (in):** Reference to LogBin64 value

**Return value:** Reference to a LogStream object

**Return value:** Reference to a LogStream object

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Description:** Appends given value to the internal message buffer.

**Syntax:** LogStream& operator<<(const LogBin16& value)

**Syntax:** LogStream& operator<<(const LogBin32& value) noexcept

**Syntax:** LogStream& operator<<(const LogBin64& value) noexcept

34 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**8.3.1.5 Build-in operators for extra types:**

**Service name:** LogRawBuffer handler

**Service name:** std::string handler

**Service name:** LogLevel handler

noexcept **Parameters (in):** Reference to LogRawBuffer value

**Return value:** Reference to a LogStream object

noexcept **Parameters (in):** Reference to std::string value

**Return value:** Reference to a LogStream object

**Description:** Appends STL string to message buffer.

**Parameters (in):** Reference to LogLevel value

**Return value:** Reference to a LogStream object

**Description:** Appends plain binary data into message buffer.

**Syntax:** LogStream& operator<<(const LogRawBuffer& value)

**Syntax:** LogStream& operator<<(const std::string& value)

**Syntax:** LogStream& operator<<(LogLevel value) noexcept

**Description:** Appends LogLevel enum parameter as text into message.

**[SWS\_LOG\_0061]** ⌈

⌋ (RS\_LOG\_00007)

**[SWS\_LOG\_0062]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_0063]** ⌈

⌋ (RS\_LOG\_00003)

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

35 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

The Class Logger represents a LT logger context. LT defines so called contexts which can be seen as logger instances within one application or process scope.

A context will be automatically registered against the LT back-end during creation phase, as well as automatically deregistered during process shutdown phase. So the

towards the Logging framework. That means, using applications are not supposed to

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Fatal severity that has to be used by

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Error severity that has to be used by

passing arguments via the input stream operator "<<".

passing arguments via the input stream operator "<<".

end user does not care for the objects life time. To ensure such housekeeping functionality, a strong ownership of the logger instances needs to be ensured

**8.3.2 Class Logger**

**8.3.2.1 Logger::LogFatal**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.3.2.2 Logger::LogError**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.3.2.3 Logger::LogWarn**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Service name:** Logger::LogWarn

**[SWS\_LOG\_00066]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00064]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00065]** ⌈

⌋ (RS\_LOG\_00003)

call the Logger constructor by themselves.

**Service name:** Logger::LogFatal

**Service name:** Logger::LogError

**Syntax:** LogStream LogFatal() noexcept;

**Syntax:** LogStream LogError() noexcept;

**Return value:** LogStream object of log level Error

**Syntax:** LogStream LogWarn() noexcept;

**Return value:** LogStream object of log level Warn

**Return value:** LogStream object of log level Fatal

36 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

passing arguments via the input stream operator "<<".

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Warn severity that has to be used by

**8.3.2.4 Logger::LogInfo**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.3.2.5 Logger::LogDebug**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**8.3.2.6 Logger::LogVerbose**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Service name:** Logger::LogVerbose

**Service name:** Logger::LogDebug

**Service name:** Logger::LogInfo

**Syntax:** LogStream LogInfo() noexcept;

**Syntax:** LogStream LogDebug()noexcept;

**Return value:** LogStream object of log level Debug

**Syntax:** LogStream LogVerbose()noexcept;

**Return value:** LogStream object of log level Verbose

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Info severity that has to be used by

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Debug severity that has to be used by

**Description:** Creates a [LogStream](file:///C:/ManfredZajicek/BMW/AdaptivePlatform/Logging/logging/doc/html/classbmw_1_1paads_1_1fs_1_1libs_1_1logging_1_1LogStream.xhtml) object of Verbose severity that has to be used by

passing arguments via the input stream operator "<<".

passing arguments via the input stream operator "<<".

passing arguments via the input stream operator "<<".

**Return value:** LogStream object of log level Info

**[SWS\_LOG\_00067]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00068]** ⌈

⌋ (RS\_LOG\_00003)

**[SWS\_LOG\_00069]** ⌈

⌋ (RS\_LOG\_00003)

37 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -

**8.3.2.7 Logger::IsLogEnabled**

**Parameters (in):** logLevel **Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

⌋ (RS\_LOG\_00008)

**Service name:** Logger::IsLogEnabled **Syntax:** bool IsLogEnabled (

LogLevel logLevel

**Return value:** True if desired log level satisfies the configured reporting level,

**Description:** The Application can check if the current configured log will pass

) noexcept;

otherwise False.

desired log level.

**[SWS\_LOG\_00070]** ⌈

38 of 38 Document ID 853: AUTOSAR\_SWS\_AdaptiveLogAndTrace - AUTOSAR confidential -