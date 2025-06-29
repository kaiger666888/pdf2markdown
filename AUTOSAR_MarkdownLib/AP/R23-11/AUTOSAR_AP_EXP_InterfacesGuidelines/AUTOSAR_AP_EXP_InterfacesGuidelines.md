• Introduction of the Common

chapter

chapter

added

5

1 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

Regulations, Diagnostics Management, and the Raw Data Streams chapter

• Overall improvement of the Execution Management, Update and Configuration Management, and Persistency chapters

• Overall update of the State Management

• Removal of the Deterministic Execution Client in the Execution Management

• Minor updates of Adaptive Core and Platform Health Management chapters

• A new chapter "Common Regulations"

• Minor updates in the Persistency chapter

• A new chapter - Update and Configuraiton Management

**Document Title** Guidelines for using Adaptive

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 929

Platform interfaces

• The name of the chapter "Core Types" to

"Adaptive Core" and some minor

• Moderate changes in the State

• Minor changes in the Persistency

• Persistency and Platform Health Management chapters added

design on State Management

• Changed Document Status from Final to

• Clause 4 revised to reflect the updated

changes in the chapter

Management chapter

Chapter

published

• Initial release

2 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction to this document](#page-5-0) 6

[2 Common Regulations](#page-6-0) 7

[3 Adaptive Core](#page-7-0) 8

[4 Execution Management](#page-13-0) 14

[5 State Management](#page-18-0) 19

[6 Persistency](#page-22-0) 23

[7 Platform Health Management](#page-28-0) 29

4 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

[7.1 Supervision and Checkpoints](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2 Recovery actions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3 Shutdown functionality](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[6.1 Overview](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.1.1 Key Value Storage](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.1.2 File Storage](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.1.3 Configuration](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.2 Redundancy feature](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.3 Reset Storage](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.4 Update and Removal of Persistent Data](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [6.5 Example usage of the Key-Value Storage API](#page-24-2) . . . . . . . . . . . . . . . 25 [6.6 Example usage of File Storage API](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27

[5.1 Interaction with AUTOSAR Adaptive \(Platform\) Applications](#page-18-1) . . . . . . . 19 [5.1.1 Basic State Management functionality](#page-18-2) . . . . . . . . . . . . . . 19 [5.1.2 State Management StateMachine functionality](#page-19-0) . . . . . . . . . 20

[4.1 Execution Client](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Exit code](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 State Client](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Error handling](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.1.1 ErrorCode](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.1.2 Result](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.1.2.1 Creation of a Result](#page-8-0) . . . . . . . . . . . . . . . . . . . 9 [3.1.2.2 Retrieving values and errors](#page-9-0) . . . . . . . . . . . . . . . 10 [3.1.2.3 Advanced topics](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [3.1.3 Faults inside constructors](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Startup and Shutdown](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Reserved symbols](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3.1 Preprocessor macros](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Contents](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Prereads](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Relationship to other AUTOSAR specifications](#page-5-3) . . . . . . . . . . . . . . . 6

**Contents**

[8 Update and Configuration Management](#page-29-0) 30

[9 Raw Data Streams](#page-32-0) 33

[10 Diagnostic Management](#page-41-0) 42

[11 Related Documentation](#page-44-0) 45

5 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

[10.1 Diagnostic Communication Management](#page-41-1) . . . . . . . . . . . . . . . . . . 42 [10.2 Diagnostic Event Management](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42 [10.3 Negative Return Codes](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.4 Diagnostic communication over Internet Protocol](#page-43-0) . . . . . . . . . . . . . 44 [10.5 Service oriented Vehicle Diagnostics](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44

[9.1 Raw Data Streaming Interface](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.1 Introduction](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.2 Functional description](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.3 Class and Model](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.3.1 Class and signatures](#page-33-1) . . . . . . . . . . . . . . . . . . . 34 [9.1.3.2 Destructor](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.3.3 Manifest Model](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.4 Methods of class RawDataStream](#page-34-0) . . . . . . . . . . . . . . . . 35 [9.1.4.1 Timeout parameter](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [9.1.4.2 Methods](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.1.5 Security](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.6 Safety](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.7 Hints for implementers](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38 [9.2 Usage of RawDataStreaming](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2.1 Sequence diagrams](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2.2 Usage](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [9.2.2.1 Example of usage as server](#page-39-1) . . . . . . . . . . . . . . . 40 [9.2.2.2 Example of usage as client](#page-40-0) . . . . . . . . . . . . . . . 41

[8.1 Port configuration](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Method deployments](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3 Data transfer, message loss and block sizes](#page-30-0) . . . . . . . . . . . . . . . . 31

<span id="page-5-0"></span>**1 Introduction to this document**

document; they will be added when it deems valid.

or referenced from this guideline.

Refer to Contents [1.1](#page-5-1) and Prereads [1.2.](#page-5-2)

<span id="page-5-2"></span>**1.2 Prereads**

While SWS of FC is a specification for ARA interfaces, some of the interfaces require "guidelines" on how to use them. The guidelines are indeed related to the specification, but some are indirect and having such information within each SWS bloats SWS hence making it difficult for readers to grasp the usage. Another important perspective is that these guidelines are a kind of requirement against AA to follow, but SWS of FC are specification requirements for FCs. Therefore, it does not fit well to have these contents in SWS, and this is the purpose of this "Guidelines for using Adaptive Platform

The main contents of this document will be the guidelines for applications to follow as mentioned in the background above. Not necessarily all FCs will have contents in this

The contents are organized per relevant topic, but in general, this will be grouped by FC, each having its independent chapter. Also, note that the contents may be provided in separate AUTOSAR AP documents. If this is the case, such documents will be listed

This document is a supplementary document to the SWS of AP. Therefore, the relevant SWS of the topic in these guidelines should be read in parallel. Also, the first AP

6 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

document to be read is [\[1\]](#page-44-1), which gives the architectural overview of AP.

<span id="page-5-3"></span>**1.3 Relationship to other AUTOSAR specifications**

<span id="page-5-1"></span>**1.1 Contents**

Interfaces."

<span id="page-6-0"></span>**2 Common Regulations**

core\_fwd.h.

The namespace ara (and all namespaces below it) are reserved by AUTOSAR.

tions to namespace ara or to a namespace within namespace ara.

dors to be able to implement the standard or to provide extensions.

Data type declarations usually are also available via forwarding header files.

The behavior of an Adaptive Application is undefined if it adds declarations or defini-

Note: the standardized namespaces could have been extended by the platform ven-

All data types for a particular Functional Cluster are available in a single forwarding header file whose filename follows the pattern <fc>\_fwd.h. For instance, forwarding declarations of all ara::core types are available in a header file ara/core/-

7 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

Handling errors is a crucial topic for any software development. For safety-critical software, it is even more important, because lives can depend on it. However, current standards for the development of safety-critical software places significant restrictions on the build toolchain, especially with regard to C++ exceptions. For ASIL applications, using C++ exceptions is usually not possible due to the lack of exceptions support with

The Adaptive Platform introduces a concept that enables error handling without C++

From an application programmer's point of view, the central types implementing this

An instance of ara::core::ErrorCode represents a specific error condition within a soft-

An ErrorCode always contains an enumeration value (type-erased into an integral type) and a reference to an error domain. The enumeration value describes the specific type of error, and the error domain reference defines the context where that error is applicable. Additional optional members are a user-defined message string and a

Class ara::core::Result follows the "ValueOrError" concept from the C++ proposal p0786 (see <https://wg21.link/P0786>). It either contains a value or an error. Due to their templated nature, both value and error can be of any type. However, ErrorType defaults to ara::core::ErrorCode, and it is expected that this assignment is kept

Because the ErrorType is defaulted to ara::core::ErrorCode, most declarations of ara::core::Result only need to give the ValueType, e.g. ara::core::Result<int> for a

ARA interfaces use ara::core::Result as the return type for functions that can encounter recoverable errors. This type can be used to either generate a C++ exception from the object if the user chooses to use exceptions, or retrieve error information via observer

8 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

ware. It is similar to std::error\_code, but differs in significant aspects from it.

exceptions and defines a number of C++ data types to aid in this.

concept are ara::core::ErrorCode and ara::core::Result.

vendor-defined supplementary error description value.

Result type that contains either an int variable, or an ErrorCode.

<span id="page-7-0"></span>**3 Adaptive Core**

<span id="page-7-1"></span>**3.1 Error handling**

ASIL-certified C++ compilers.

<span id="page-7-2"></span>**3.1.1 ErrorCode**

<span id="page-7-3"></span>**3.1.2 Result**

throughout the Adaptive Platform.

methods without using exceptions.

This section guides you on how to handle such Result objects returned from ARA interface in your application code, and also gives guidance on how to create new Result

For creating a Result with an embedded value, there are constructors allowing implicit conversion from a ValueType. This makes defining a Result with a value quite straight-

Returning a value from a function declared to return a Result is similarly straightfor-

Alternatively, construction of Result objects is also possible with static member func-

These forms can be advantageous when ValueType or ErrorType are expensive to copy because they allow in-place construction. For instance, returning a Result containing an instance of BigClass which is constructed with two constructor arguments "a1" and

For ErrorType, this also allows implicit construction of the ErrorCode instance, including

With this form of construction, only one constructor call is performed, unlike the regular (unnamed) constructor call, where at least two constructor calls are performed, because the pre-created value must then be copied or moved into the Result instance.

9 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<sup>2</sup> MyEnum::some\\_error, // ErrorCode enum value <sup>3</sup> 0x12345678 // support data value

Putting an error inside a Result requires calling an explicit constructor, e.g.:

objects within your own Adaptive Application.

<span id="page-8-0"></span>**3.1.2.1 Creation of a Result**

<sup>1</sup> Result<int> res1(42); <sup>2</sup> Result<int> res2 = 42;

<sup>1</sup> Result<int> myfunction()

<sup>2</sup> Result<int> res2(ec);

"a2" could look like this:

tions, for instance:

<sup>1</sup> ErrorCode ec = MyEnum::some\_error;

<sup>1</sup> Result<int> res1 = Result<int>::FromValue(42); <sup>2</sup> Result<int> res2 = Result<int>::FromError(ec);

<sup>1</sup> return Result<BigClass>::FromValue(a1, a2);

an optional supplementary data value: <sup>1</sup> return Result<BigClass>::FromError(

forward:

ward:

<sup>3</sup> return 42;

<sup>2</sup> {

<sup>4</sup> }

<sup>4</sup> );

When trying to retrieve the value or error that is contained within a Result, one first has to consider which one of these (value or error) is available. In general, this is not

When working without exceptions, the Result object is queried to check whether it

This code also works in a completely exception-free environment, including with a com-

When working with an exception-based workflow, the query code looks quite similar to

Here, the Result object that is returned by some\_function() is immediately reduced to

If the Result did contain an ErrorCode, this would immediately throw an exception type

The two basic methods for retrieving the embedded value or error are called just as such: Result::Value() and Result::Error(). However, when calling any of these, one has to be certain that the Result object does indeed contain what is implied by calling one of these functions. In the previous section, this was done by first calling Result::HasValue(), and calling Value() or Error() depending on the outcome of that call.

A more convenient way of accessing the embedded value has already also been mentioned in the previous section: By calling Result::ValueOrThrow, no if-statement is needed, and the invocation collapses into a single-line statement (excluding the

Other convenience methods exist, for instance Result::ValueOr, which retrieves the value, if if exists, or takes a default value otherwise (i.e., in case of any error), e.g.:

10 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

Naturally, a try...catch block should be added at a suitable location in the code.

<span id="page-9-0"></span>**3.1.2.2 Retrieving values and errors**

<sup>1</sup> Result<int> some\_function() { ... }

<sup>3</sup> Result<int> res = some\_function();

<sup>7</sup> ErrorCode const& ec = res.Error();

piler that does not support exceptions at all.

<sup>1</sup> Result<int> some\_function() { ... }

<sup>3</sup> int theValue = some\_function().ValueOrThrow();

that corresponds to the embedded ErrorCode object.

try...catch block, which might exist elsewhere).

its ValueType (int) by calling its ValueOrThrow() member function.

<sup>5</sup> int theValue = res.Value();

regular exception-based code:

<span id="page-9-1"></span>**3.1.2.3 Advanced topics**

contains a value or an error:

<sup>4</sup> if (res.HasValue()) {

2

<sup>8</sup> }

2

<sup>6</sup> } else {

known, so one has to take care to handle both cases.

A generalization of Result::ValueOr is called Result::Resolve, which does not take a default value as an argument, but a Callable, which is to create the default value on-

For this particular example, using Result::Resolve instead of Result::ValueOr does not make much sense. However, it can be advantageous when the default value is expensive to create. By using Result::Resolve, the default value is only created when it is

Another convenience method is Result::Bind, which allows to transform the contained

The first call to Result::Bind takes the int value contained in the Result object, adds one to it, puts that into a new Result object, and returns it. The second call to Result::Bind takes the incremented int value from the new Result object, converts it into a String, and returns a new Result<String> object with it. The third and final call to Result::Bind takes the String object contained in the new Result object, adds quote characters to it,

If the Result does not contain a value, then none of these Callables are invoked, and

The Callables passed to Result::Bind must take a suitable type as a parameter and can return either a ValueType directly (as shown above, and either the same ValueType as

Constructors cannot return ara::core::Result objects. Therefore, constructors that may encounter recoverable errors will throw exceptions when they do so. The ARA API uses a technique that is similar to the named constructor idiom to support applications that do not use exception mechanisms. For each constructor that may throw exceptions as part of its defined behavior, a class provides an additional static method as an alternative to create objects. The method has the name Create and does not throw

11 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

the Result object is only type-converted but retains the original ErrorCode.

before, or a new, different ValueType), or a Result<ValueType>.

exceptions. It has the same parameters as the constructor.

which may throw exceptions, also provides the static method

For example, a class that provides the constructor

<sup>1</sup> int res = some\_function().ValueOr(42);

<sup>1</sup> Result<String> res = some\_function() <sup>2</sup> .Bind([](int v){ return v + 1; })

and returns a new Result object with it.

<span id="page-10-0"></span>**3.1.3 Faults inside constructors**

<sup>1</sup> SomeClass::SomeClass(uint8\_t i);

<sup>2</sup> .Resolve([](ErrorCode const& ec){ return 42; });

value into another value, or even into another type. For instance:

<sup>4</sup> .Bind([](String const& s) { return "'" + s + "'"); });

<sup>3</sup> .Bind([](int v){ return std::to\_string(v); })

<sup>1</sup> int res = some\\_function()

demand:

needed.

<sup>1</sup> static ara::core::Result<SomeClass> SomeClass::Create(uint8\_t i) noexcept

The method Create returns an ara::core::Result object, which either contains the new instance of the class or an error. Retrieving one or the other from the return value is similar to all other functions that return ara::core::Result objects (see Section 2.1.2).

Both the constructor itself and the method Create are available for constructors that may throw exceptions if the toolchain supports exceptions. However, if the toolchain does not support exceptions, only the method Create is available. Calling the constructor will result in a compilation error. Accordingly, code that uses the static method will compile on both kinds of toolchains. Code that uses the constructor will only compile

The static methods for creating instances of a class are only provided for constructors that may throw exceptions as part of their defined behavior. For other constructors,

The general advice is to call ara::core::Initialize to initialize the platform right at the entry point of an Adaptive Application. That entry point could be either the standard main function or a user-defined function that is called from main (e.g., to support unit tests for that function). If necessary, actions that do not rely on ARA APIs can be performed prior to calling ara::core::Initialize, such as registering a SIGTERM handler or parsing command line arguments. However, only the ARA APIs that are listed in

At the end of the Adaptive Application lifecycle, ara::core::Deinitialize needs to be called prior to termination of the Adaptive Application after any ARA resources held by the Adaptive Application (including those that are in use by other threads of the

Both ara::core::Initialize and ara::core::Deinitialize return a ara::core::Result<void> that needs to be checked because these operations may fail. There is no way for the Adaptive Application to recover from this situation (e.g., no retry is allowed) and the Adaptive Application needs to terminate with an error status (EXIT\_FAILURE). The Adaptive Application may perform additional actions prior to termination if necessary. However, only the ARA APIs that are listed in [SWS\_CORE\_15002] may be used in

[SWS\_CORE\_15002] may be used prior to calling ara::core::Initialize.

The usual entry point function of an Adaptive Application looks like this:

<sup>4</sup> // TODO: Perform setup actions that do not rely on ARA APIs if

12 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<sup>2</sup> int adaptive\_application\_main(int argc, char\* argv[])

;

on toolchains that support exceptions.

invariably use the constructor.

<span id="page-11-0"></span>**3.2 Startup and Shutdown**

Adaptive Application) have been freed.

<sup>1</sup> // Could also be directly defined as main

this case.

<sup>5</sup> // necessary

<sup>3</sup> {

6

if (!ara::core::Initialize()) {

if (!ara::core::Deinitialize()) {

// be used here.

// be used here.

return EXIT\_SUCCESS;

<span id="page-12-0"></span>**3.3 Reserved symbols**

<span id="page-12-1"></span>**3.3.1 Preprocessor macros**

developers of an Adaptive Application.

return EXIT\_FAILURE;

return EXIT\_FAILURE;

}

}

}

...

// necessary.

// used here.

// TODO: Add additional actions here if necessary.

// All ARA APIs are now initialized and usable

// ARA APIs other than those listed in SWS\_CORE\_15002 cannot

// TODO: Join threads and free any resources from ARA APIs if

// ARA APIs other than those listed in SWS\_CORE\_15002 cannot

// ARA APIs other than those listed in SWS\_CORE\_15002 cannot be

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros.

However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Macros with this prefix should thus not be defined by

13 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

// TODO: Add additional actions here if necessary.

// TODO: Add additional actions here if necessary.

Execution Management is a Functional Cluster responsible for all aspects of system execution management including platform initialization and startup / shutdown of pro-

Execution Management provides multiple dedicated interfaces to the processes as part

As mentioned in TPS\_ManifestSpecification a Modelled Process is an instance of an Executable. On the AUTOSAR Adaptive Platform, a Modelled Process is realized at run-time as an OS process. As Execution Management is responsible for tracking the life cycle of a Modelled Process, a reporting process is expected to notify Execution Management about its own state. This is done by instantiation of an Execution Client (ara::exec::ExecutionClient) and reporting Running Execution State (ara::exec::ExecutionState::kRunning) via the ara::exec::ExecutionClient::ReportExecutionState class method. A process should typically report kRunning as soon as initialization has been completed. Delaying further the report according to service availability (service discovery over Communication Management) for example may introduce non-deterministic delays impacting other

Please also note, that Execution Management is monitoring the start-up time of the process, which is measured until the report of the kRunning. If kRunning is not reported before the configured amount of time, Execution Management will consider this as a

Execution Management will initiate process termination by sending the SIGTERM signal to a process. Handling of the SIGTERM signal should be done via the termination

<sup>2</sup> \* Example: ExecutionClient instantiation, providing Termination Handler

<sup>6</sup> auto executionClientResult = ara::exec::ExecutionClient::Create([&]() {

14 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<sup>11</sup> ara::exec::ExecutionClient executionClient = std::move(

<sup>13</sup> // Do some application specific initialization ...

failure during the start-up and will terminate the process.

handler, which is defined by ExecutionClient::Create().

and Execution State report

<sup>4</sup> bool termination\_requested{false};

<sup>7</sup> termination\_requested = true;

<sup>10</sup> if (executionClientResult.HasValue()) {

executionClientResult).Value();

<span id="page-13-0"></span>**4 Execution Management**

of the AUTOSAR Runtime for Adaptive (ARA).

<span id="page-13-1"></span>**4.1 Execution Client**

cesses.

processes.

<sup>1</sup> /\*

<sup>3</sup> \*/

<sup>8</sup> });

5

9

12

<sup>14</sup> auto reportExecutionStateResult = executionClient.

<sup>16</sup> if (reportExecutionStateResult.HasValue()) {

<sup>19</sup> // Until termination has been requested

<sup>20</sup> while (!termination\_requested) {

<< executionClientResult.Error();

non 0 exit code are handled as Unexpected Termination.

tion Group State change activation from Execution Management.

<sup>21</sup> // Do work ...

15

18

;

<sup>22</sup> } <sup>23</sup> } else {

<sup>26</sup> } <sup>27</sup> } else {

<sup>30</sup> }

<sup>25</sup> // ...

<span id="page-14-0"></span>**4.2 Exit code**

(e.g. via SIGKILL).

<span id="page-14-1"></span>**4.3 State Client**

platform internal requests).

<sup>29</sup> // ...

ReportExecutionState(ara::exec::ExecutionState::kRunning);

<sup>17</sup> logger.LogInfo() << "Report of running Execution State succeeded"

<sup>24</sup> logger.LogError() << "Failed to report running Execution State.

<sup>28</sup> logger.LogError() << "Failed to create ExecutionClient. Error code: "

On reception of the SIGTERM the process should initiate its own termination procedure. Execution Management will monitor the time needed for process termination. If the process does not terminate before the configured amount of time, this will be considered as a failure during the termination and the process will be forcibly terminated

A graceful termination of the process is expected to report 0 (EXIT\_SUCCESS). Any

State Management Functional Cluster is responsible for coordinating states of Function Groups to achieve a certain functionality (based on internal decisions, external or

Function Groups provide the capability to coherently control group of processes. Each Function Group State (belonging to a Function Group) defines which processes shall be started/terminated/restarted. This is done when State Management requests Func-

The states of MachineFG are used to control machine life cycle (shutdown/restart) and therefore processes of platform level, while other Function Group States individually

15 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

control processes which belong to functionally coherent user-level Applications.

Error code: " << reportExecutionStateResult.Error();

The ara::exec::StateClient class provides multiple methods to State Management to request Function Group state changes. The undefinedStateCallback is a parameter of the State Client constructor. Execution Management will invoke the undefinedState-Callback in case of unexpected termination of a process outside a state transition. In such a case, the related Function Group and ExecutionError are passed in the form of

At Machine startup, Execution Management is responsible for selfinitiating the transition of MachineFG to Startup state (once per machine life cycle). Assessing the transition success is possible using the

The ara::exec::StateClient::SetState class method allows State Management to request FunctionGroupState transitions. The method is asynchronous. The returned ara::core::Future can be used to check if the request has been successfully performed. The FunctionGroupState parameter has a specific constructor requiring fully qualified short names (Function Group and Function Group State) in form of

In some failure cases (process startup timeout, failed authenticity check or unexpected process termination for example), the FunctionGroupState will be set to the Undefined FunctionGroupState. The ara::exec::StateClient::GetExecutionError class method allows to retrieve the associated execution error (configured in the Execution Manifest) . The ExecutionError can be used for error recovery actions. Please note that the API returns values (ExecutionErrors) only if the Function Group is in an Undefined Function Group State. Otherwise, the API returns an error (meaning "API should not be used

<sup>4</sup> auto stateClientResult = ara::exec::StateClient::Create([&logger](const

<sup>5</sup> logger.LogError() << "Unexpected termination. Function Group: " << event.functionGroup << ", Execution Error: " << event.executionError;

<sup>10</sup> ara::exec::StateClient stateClient = std::move(stateClientResult).

<sup>13</sup> logger.LogError() << "Failed to create StateClient. Error code: " <<

16 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

ara::exec::StateClient::GetInitialMachineStateTransitionResult class method.

an ExecutionErrorEvent.

ara::core::StringView parameters.

<sup>2</sup> \* Example: StateClient instantiation

<sup>9</sup> if (stateClientResult.HasValue()) {

stateClientResult.Error();

ara::exec::ExecutionErrorEvent& event) {

<sup>18</sup> \* Example: get initial machine state transition result

<sup>20</sup> auto getInitialMachineStateTransitionResult = stateClient. GetInitialMachineStateTransitionResult().GetResult();

for this case").

<sup>6</sup> /\* ... \*/

Value(); <sup>11</sup> /\* ... \*/ <sup>12</sup> } else {

<sup>14</sup> /\* ... \*/

<sup>1</sup> /\*

<sup>3</sup> \*/

<sup>7</sup> });

8

<sup>15</sup> } 16 <sup>17</sup> /\*

<sup>19</sup> \*/

if (getInitialMachineStateTransitionResult.HasValue()) {

} else if (ara::exec::ExecErrc::kCancelled == error) {

if (ara::exec::ExecErrc::kFailed == error) {

\* Example: Perform Function Group State transition

auto setStateError = setStateResult.Error();

if (getExecutionErrorResult.HasValue()) {

getExecutionErrorResult).Value();

logger.LogInfo() << "Initial machine state transition succeeded.";

logger.LogError() << "Initial machine state transition failed.";

logger.LogInfo() << "Initial machine state transition has been

logger.LogError() << "General error while getting initial machine

auto functionGroupState = ara::exec::FunctionGroupState(kFunctionGroup,

auto setStateResult = stateClient.SetState(functionGroupState).GetResult

logger.LogInfo() << "Transition to Function Group State succeeded.";

logger.LogError() << "Failed to set Function Group State. Error code:

ara::core::ErrorCode errc = getExecutionErrorResult.Error();

17 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

if (errc == ara::exec::ExecErrc::kCommunicationError) {

 if (ara::exec::ExecErrc::kMetaModelError != setStateError) { auto getExecutionErrorResult = stateClient.GetExecutionError(

ara::exec::ExecutionErrorEvent event = std::move(

logger.LogError() << "Execution Error: " << event.

 } else if (ara::exec::ExecErrc::kCommunicationError == error) { logger.LogError() << "Failed to get initial machine state

auto error = getInitialMachineStateTransitionResult.Error();

 /\* ... \*/ } else {

/\* ... \*/

cancelled."; /\* ... \*/

 /\* ... \*/ } else {

/\* ... \*/

 } } /\*

\*/

();

 /\* ... \*/ } else {

transition result.";

kFunctionGroupState);

" << setStateError;

functionGroupState);

executionError; /\* ... \*/ } else {

if (setStateResult.HasValue()) {

state transition result.";

<sup>67</sup> logger.LogError() << "Failed to get Execution Error.

::ExecErrc::kCommunicationError);

<sup>68</sup> /\* ... \*/

<sup>69</sup> } <sup>70</sup> } <sup>71</sup> } <sup>72</sup> }

Error code: " << static\_cast<ara::core::ErrorDomain::CodeType>(ara::exec

18 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<span id="page-18-1"></span>**5.1 Interaction with AUTOSAR Adaptive (Platform) Applications**

State Management provides a set of 'Trigger' and 'Notifier' fields via ara::com. The SM essentially listens to the 'Triggers', and perform implementationspecific state machine processing internally, and provides the effect to the 'Notifier' fields if there is any. The State Management also interacts with other FCs through the standard interface

<span id="page-18-0"></span>**5 State Management**

provided by them.

changes.

<span id="page-18-2"></span>**5.1.1 Basic State Management functionality**

The following effects can be achieved by using this mechanism:

• (Partial) Networks can be requested to be de- / activated

• Project specific actions could be performed.

• The machine can be requested to be shutdown or restarted

• FunctionGroups can be requested to be set to a dedicated state

• Other Adaptive (Platform) Applications can be influenced in their behavior

Some of these functions are critical. Therefor the access to the Trigger fields has to be secured properly by Integrator via Identity and Access Management not to change the internal state of State Management (and therefor the depending effects) accidently.

The internal states of State Management are propagated to the system through its provided 'Notifier' fields. The read access to these fields is less critical and so each Adaptive (Platform) Application can register to their events to be informed whenever State Managements internal states change. So each Adaptive (Platform) Application can carry out an operation(s) (when needed) when the state of State Management

19 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

**Figure 5.1: A basic application State transition example**

With the newly introduced optional StateMachine approach of StateManagement the user is now able to configure a certain set of actions to be taken when a StateMachine

state is entered. Currently the following actions are possible to configure:

• FunctionGroups can be requested to be set to a dedicated state

• (Partial) Networks can be requested to be set to FullCom or NoCom

Please note that the list of actions might be extended it future AUTOSAR releases.

Beside the actions it is for sure possible to configure the amount of states for a certain StateMachine. To complete StateMachine definition two more tables have to be

• TransitionRequestTable, which contains the possible transitions based on user input triggers (from SMControlApplication) and / or changes in NMHandle states

20 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<span id="page-19-0"></span>**5.1.2 State Management StateMachine functionality**

• StateMachine(s) can be started or stopped

• Synchonization between actions is possible

• Sleeping between actions is possible

configured:

**Figure 5.2: StateMachine TransitionRequestTable**

**Figure 5.3: Extended StateMachine TransitionRequestTable**

**Figure 5.4: StateMachine ErrorTable**

To keep the configuration of StateMachines simple, the StateMachines do not contain business / project logic. Therefore customer application(s), called SMControlApplica-

21 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

• ErrorRecoveryTable, which contains unconditional transitions, based on ExecutionError, coming from PlatformHealthManagement and/or ExecutionManagement

tion, are needed on top of StateManagement, which decide under which conditions to

**Figure 5.5: StateMachine interactions**

To differentiate between the pure customer written StateManagement and the StateMachine approach, which is provided by stack vendor new interfaces were introduced.

• StateMachineService::RequestState, to be used by SMControlApplication to re-

• UpdateAllowedService::UpdateAllowed, which will be used by SMControlApplication to signal StateManagement if under current conditions an update is allowed

The number of StateMachines, which can be configured by the user is not limited.

To cover the interaction with UpdateAndConfigurationManagement each StateMachine

• PrepareUpdate, where - at least - all managed FunctionGroups and StateMa-

• VerifyUpdate, where - at least - all managed FunctionGroups and StateMachines

• PrepareRollback, where - at least - all managed FunctionGroups and StateMa-

The request of the corresponding states will be done within StateManagement, follow-

Please note that the interaction with DiagnosticManagement for the StateMachine ap-

22 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

request which state from a certain StateMachine.

quest a certain state

has to have a number of mandatory states:

chines shall be set to Off state, respectively stopped

chines shall be set to Off state, respectively stopped

proach will be defined within future release of Autosar.

shall be set to Verify state, respectively started in Verify state

ing the needed sequence from UpdateAndConfigurationManagement.

or not

Persistency is one of the foundation clusters of the adaptive AUTOSAR platform which provides an API to the application to store and retrieve user data. It supports two

Both storage mechanisms might use a file system of the operating system, and in this case rely on this file system to be able to synchronize changes. This has to be ensured by a proper integration of the file system, e.g. by using appropriate mount options.

**Figure 6.1: Persistency functionality overview**

This is a simple key based data base that helps the user to store their data in the data

Key-Value Storages support a simple transactional context that starts when the Key-Value Storage is opened, and is stopped and restarted when SyncToStorage or DiscardPendingChanges is called, and finally stopped when the Key-Value Storage is

23 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

closed. It is well suited for a medium to large number of not too large data items.

different storage mechanisms: Key-Value Storage and File Storage.

<span id="page-22-0"></span>**6 Persistency**

<span id="page-22-2"></span>**6.1.1 Key Value Storage**

base.

<span id="page-22-1"></span>**6.1 Overview**

This is a simple file based storage where the data is stored in files inside a folder. It

An application needs to design Key Value Storage and File Storage as a port interface in order to access the Key Value Storage and File Storage features. After designing the persistency port interfaces, further configuration information will be provided during the deployment stage (e.g. storage location, redundancy CRC, redundancy M out of

Based on the logging implementation inside persistency, the cluster can log the run

Note: AUTOSAR\_SWS\_Persistency does not specify the above details as that is im-

This feature ensures persistent data safety for both Key-Value Storage and File Stor-

It is a configurable parameter. Based on the project need, either one or a combination of them can be configured. With respect to CRC, all the AUTOSAR CRCs are supported to configure. In addition to the detection of integrity M out of N approach helps

Persistency also allows the application to install a callback that will report any problems detected in any of the storages, even if the problem could be corrected because the redundancy was sufficient. This callback can be used in safety critical application, or

Recover Storage: It is part of the Redundancy Feature. If integrity checks fail for a Key-Value Storage or a File Storage or a file or a key-value pair, the user can use RecoverKeyValueStorage/RecoverFileStorage/RecoverFile/RecoverKey APIs to recover the data based on a best effort recovery mechanism. Upon invocation of the Recover APIs, a valid Key-Value Storage/File Storage/file/key-value pair could be retrieved which might have lost some key-value pairs/files as it is a best effort recovery mecha-

24 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

age. There are three possible ways to ensure data safety (integrity).

to recover the data if there are sufficient redundant copies available.

when the application wants to monitor the health of the hardware.

<span id="page-23-0"></span>**6.1.2 File Storage**

<span id="page-23-1"></span>**6.1.3 Configuration**

plementation specific.

1. CRC

nism.

2. Hashes

<span id="page-23-2"></span>**6.2 Redundancy feature**

3. M out of N approach

N, etc.)

supports storing huge amounts of data.

time-related warnings errors and fatal problems.

This feature resets a Key-Value Storage/File Storage/file/key-value pair to the initial state, containing only Keys/Files which were deployed from the manifest, with their initial values and it will fail with a kResourceBusyError when the Key-Value Storage/FileStorage/File/Key-Value Pair is currently open/accessed and with a kInit-ValueNotAvailableError when deployment does not define an initial content for the Key-

• ResetPersistency(): Reset all Key-Value Storages and File Storages to the initial

• ResetKeyValueStorage(): Reset Key-Value Storage to the initial state with key-

• ResetAllFiles(): Reset the whole File Storage, including all files from the deployed

• ResetFile(): Reset a single file to its initial content which was deployed from the

• ResetKey(): Reset a single key-value pair to its initial content which was deployed

There are APIs which will perform the specific action (update/rollback/remove) on the persistent data of the application based on the invocation of API UpdatePersistency(Update all persistency file and key-value storages after a new manifest was installed). An application may also register a callback function (RegisterApplication-DataUpdateCallback) that is called after the update of any Key-Value Storage and File Storage. This callback function will be called from the context of UpdatePersistency(),

The configuration needs to map the InstanceSpecifier of the Key-Value Storage to a

25 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

ara::core::Result<SharedHandle<KeyValueStorage>> kvsRes = ara::per

state with key-value pairs and files deployed from manifest

value pairs deployed from manifest

<span id="page-24-1"></span>**6.4 Update and Removal of Persistent Data**

<span id="page-24-2"></span>**6.5 Example usage of the Key-Value Storage API**

specific location during deployment of the Key-Value Storage.

::OpenKeyValueStorage(kDatabaseNameIS);

1. Open the Key-Value Storage with the ara::core::InstanceSpecifier

OpenKeyValueStorage(), or OpenFileStorage().

content from manifest

from the manifest

Write operation sequence

manifest

<span id="page-24-0"></span>**6.3 Reset Storage**

Value Pair/File.

Reset APIs:

Parse the ara::core::Result to check success or error in case of failure of the

SharedHandle<KeyValueStorage> db = std::move(kvsRes).Value();

3. Invoke the SetValue with key and value that needs to be persisted in the Key-

ara::core::Result<void> result = db->SetValue(kDoubleKeyName,

Hint: In order to effectively use the underlying storage device it is designed that all the user requests are stored intermediately in the RAM and the data will be persisted to file system only after invoking the below sync call. Hence it is suggested that after opening the Key-Value Storage, perform multiple SetValue() operations

4. Invoke the below API to persist data to the nonvolatile storage (Flash/Hard disk)

5. There is a possibility that a user can go to last sync state by calling the API DiscardPendingChanges() which will discard the transaction of syncing the locally

ara::core::Result<void> result = db->DiscardPendingChanges();

ara::core::Result<SharedHandle<KeyValueStorage>> kvsRes = ara::per

This returns ara::core::Result which contains kvsobject or error in case of failure

SharedHandle<KeyValueStorage> db = std::move(kvsRes).Value();

3. Invoke the GetValue with key and value that needs to be retrieved from the Key-

26 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

ara::core::Result<ara::core::String> first\_value = db->GetValue<

ara::core::Result<void> result = db->SyncToStorage();

2. Parse the KeyValueStorage object (kvs) from ara::core::Result

Parse the result to check the status of the write operation

Parse the result to check the status of the sync operation

stored key value pairs with the underlying data base.

1. Open the Key-Value Storage with the instance specifier

::OpenKeyValueStorage(kDatabaseNameIS);

2. Parse the Kvs object from ara::core::Result

String>(kStringKeyName);

then persist the data finally via sync call.

OpenKeyValueStorage operation.

Value Storage

Read operation sequence:

Value Storage

DoubleValue);

Parse the result to check the status of the read operation and get the value as-

signed to a key

Write operation

Read operation

object

<span id="page-26-0"></span>**6.6 Example usage of File Storage API**

OpenFileStorage(kFolderNameIS);

2. Parse the File Storage object from ara::core::Result

PortPrototype to get the WriteAccessor object

4. Perform the formatted writing via overloading operator

1. Open File Storage with the short name of the PortPrototype

(\*(std::move(fileRes).Value())) << "Overwriting!";

ara::core::Result<SharedHandle<FileStorage>> fsRes =

Parse the ara::core::Result to check success or error in case of failure

SharedHandle<FileStorage> fs = std::move(fsRes).Value();

3. Invoke the OpenFileReadWrite() with the file name to get the ReadWriteAccessor

27 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

ara::core::Result<UniqueHandle<ReadWriteAccessor>> fileRes = fs->

OpenFileWriteOnly(kFileName);

OpenFileStorage(kFolderNameIS);

OpenFileReadWrite(kFileName);

4. Perform the read operation

2. Parse the FileStorage object from ara::core::Result

1. Open File Storage with the short name of the PortPrototype

ara::core::Result<SharedHandle<FileStorage>> fsRes =

Parse the ara::core::Result to check success or error in case of failure

SharedHandle<FileStorage> fs = std::move(fsRes).Value();

3. Invoke the OpenFileWriteOnly with the file name which is the short name of the

ara::core::Result<UniqueHandle<ReadWriteAccessor>> fileRes = fs->

UniqueHandle<ReadWriteAccessor> rwa = std::move(fileRes).Value();

ara::core::Result<ara::core::String> = rwa->ReadLine();

28 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

Read the value in the buffer until default delimiter.

<span id="page-28-0"></span>**7 Platform Health Management**

Platform Health Management offers supervision of software. The software reports by checkpoints when a specific point of the code is reached. PHM supervises that the checkpoints are reached in the correct order and with the correct timing. If the designed order or timing constraints are missed, State Management is informed to

Additionally, the watchdog is serviced and stopped triggering if a failure in EM or SM is

Usage of checkpoints is depending on the software design and the safety requirements. Whenever the correct order of execution or the timing constraints between specific points of code must be ensured, calls of the ReportCheckpoint API can be placed in the code and the correct order and timing must be modelled. Platform Health Monitoring checks the sequence of reported checkpoints and time between the reporting of checkpoints against the modeled sequence and triggers recovery actions in case

void ara::phm::SupervisedEntity::ReportCheckpoint (EnumT checkpointId)

Recovery actions can be defined and assigned to specific supervisions. Platform Health Management calls the recovery handler of recovery actions in case of violations. Recovery handlers must be implemented project specific in State Management.

virtual void ara::phm::RecoveryAction::RecoveryHandler (const ara::exec ::ExecutionErrorEvent &executionError, TypeOfSupervision supervision)=0;

In the sense of a safe system, the integrator shall ensure that the applications are configured to be supervised by Platform Health Management are terminated before

29 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

triggering shut down of the Platform Health Management. Please refer to [\[2\]](#page-44-2).

<span id="page-28-1"></span>**7.1 Supervision and Checkpoints**

trigger recovery actions.

detected.

of violations.

noexcept;

<span id="page-28-2"></span>**7.2 Recovery actions**

<span id="page-28-3"></span>**7.3 Shutdown functionality**

API:

API:

<span id="page-29-0"></span>**8 Update and Configuration Management**

UCM can be configured to share a network port with other applications and does not

Most UCM methods have no or small parameters or return values that fit into an unsegmented SOMEIP message (~1300 byte payload) and could therefore be deployed via UDP. Some have however potentially large parameters or return values and therefore

UCM interface follows a request response design pattern and clients as well as service might end up in blocked state if message loss occurs on request or response message. SOMEIP stacks usually open one dedicated socket which stays open for as long as services are consumed by the client. Therefore, it is best to simply deploy all messages and also fields via TCP if possible to avoid these possible deadlocks. If the use of TCP is not possible, then refer to chapter [8.3](#page-30-0) for choosing block sizes for SOMEIP/TP deployments and handle message loss by project specific application timeouts and retries. Alternatively, the vehicle network has to guarantee that UDP messages are always delivered to the destination, e.g. via special switches and ensuring

The following table shows which methods can be deployed via UDP because they fit inside the UDP MTU and which need to be deployed via SOMEIP/TP because they could exceed it with (x). As explained above, it is recommended to use a TCP deployment

**Method UDP SOMEIP/TP TCP** Activate x X Cancel x X DeleteTransfer x X Finish x X GetHistory x X GetId x X GetSwClusterChangeInfo x X GetSwClusterDescription x X GetSwClusterInfo x X GetSwPackages x X GetSwProcessProgress x X ProcessSwPackage x X RevertProcessedSwPackages x X Rollback x X 5

30 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

for all methods because the overhead is minimal, marked with (X).

<span id="page-29-1"></span>**8.1 Port configuration**

necessarily need a dedicated port.

<span id="page-29-2"></span>**8.2 Method deployments**

load thresholds are not exceeded.

need to be deployed via TCP or SOMEIP/TP.

4

TransferData x X TransferExit x X TransferStart x X

A similar consideration can be done for the UCM master interface methods.

<span id="page-30-0"></span>**8.3 Data transfer, message loss and block sizes**

application context before sending the next block.

of the data transmission.

mentation effort into lower layers.

UCM needs to transfer potentially large amounts of data over the ara::com service interface. The configuration of the TransferData method is crucial for the performance

Non-trivial software packages exceed the segmantation size of a single SOMEIP message transmitted over UDP. UCM can set the maximum BlockSize that may be used by the client so that the message will not be segemented (∼1440 byte). However, this will lead to poor transfer performance because each block has to be acknowledged in the

If the platform supports method calls via TCP or SOMEIP/TP segmentation the Block-Size setting can be increased to reduce protocol header overhead and move the seg-

In case of SOMEIP/TP the integrator has to consider that a message loss will lead to the loss of the complete SOMEIP message. The following formula shows how to calcu-

31 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

**Method UDP SOMEIP/TP TCP** AllowCampaign x X CancelCampaign x X DeleteTransfer x X DriverApproval x X GetCampaignHistory x X GetSwClusterDescription x X GetSwClusterInfo x X GetSwPackageDescription x X GetSwPackages x X GetSwProcessProgress x X GetSwTransferToUCMProgress x X GetSwTransferToUCMMasterProgress x X PublishSafetyState x X ReportUnsupportedSafetyConditions x X SwPackageInventory x X TransferData x X TransferExit x X TransferStart x X TransferVehiclePackage x X VehicleCheck x X

TransferID+BlockSize+BlockCounter MTUEth−HeaderIP−HeaderUDP−HeaderSOMEIP/TP

<sup>=</sup> <sup>p</sup>UDP<sup>l</sup>

16+BlockSize <sup>1460</sup> <sup>m</sup>

Reliable message delivery

Handshake required, once per (IP address, TCP port) pair

late the total probability of losing the segmented message pSOMEIP/TP from the probability of a single UDP message loss pUDP, the maximum transmission unit MTUEth, the individual layers header sizes Header<sup>i</sup> and the BlockSize. The individual loss probability is multiplicated by the number of messages sent to get the total loss probability. Note: For IPv6 the header size is 40 byte, so the denominator would be 1440 instead

> 8+BlockSize+8 <sup>1500</sup>−20−8−<sup>12</sup> <sup>m</sup>

In case of TCP, message loss is handled by its retransmission features, so loss of an individual TCP message does not break the SOMEIP message. The block size is virtually unlimited, so you could transfer the complete software package in a single TransferData call. In addition to this, the segmantation is handled in kernel space with highly optimized implementations. However, establishing the connection in a threeway handshake and keeping the connection context on both sides consumes more resources compared to SOMEIP/TP, but is only done once per (IP address, TCP port)

The following table shows a summary of pros and cons of the options.

Unreliable message delivery can cause deadlocks Application level

timeout or special network equipment needed

**UDP SOMEIP/TP TCP Benefits** Simple No handshake required Segmentation in kernel space

32 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

Loss of one UDP message causes loss of the complete SOMEIP message

Segmentation in SOMEIP layer

of 1460.

pair.

**Limitations**

<sup>p</sup>SOMEIP/TP <sup>=</sup> <sup>p</sup>UDP<sup>l</sup>

<sup>p</sup>SOMEIP/TP <sup>=</sup> <sup>p</sup>UDP<sup>l</sup>

Max blocksize ~1400 byte Segmentation in application

layer

AUTOSAR AP R23-11

m

<span id="page-32-0"></span>**9 Raw Data Streams**

<span id="page-32-2"></span>**9.1.1 Introduction**

raw binary data.

sockets.

pace ara::rds.

sequence:

• As client

• As server

<span id="page-32-3"></span>**9.1.2 Functional description**

but the client cannot wait for connections.

<span id="page-32-1"></span>**9.1 Raw Data Streaming Interface**

plications with a service-oriented design.

The Adaptive AUTOSAR Communication Management is based on Service Oriented communication. This is good for implementing platform independent and dynamic ap-

For ADAS applications, it is important to be able to transfer raw binary data streams over Ethernet efficiently between applications and sensors, where service oriented communication (e.g. SOME/IP, DDS) either creates unnecessary overhead for efficient communication, or the sensors do not even have the possibility to send anything but

The Raw Data Binary Stream API provides a way to send and receive Raw Binary Data Streams, which are sequences of bytes, without any data type. They enable efficient communication with external sensors in a vehicle (e.g. sensor delivers video and map data in "Raw data" format). The communication is performed over a network using

The Raw Data Streaming API is static, i.e. its is not generated. It is located in names-

The Raw Data Binary Stream API can be used in both the client or the server side. The functionality of both client and server allow to send and receive. The only difference is that the server can wait for connections but cannot actively connect to a client. On the other side, the client can connect to a server (that is already waiting for connections)

The usage of the Raw Data Binary Streams API from Adaptive Autosar must follow this

1. Connect: Establishes connection to sensor (not needed for UDP)

1. WaitForConnection: Waits for incoming connections from clients (not

33 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

2. ReadData/WriteData: Receives or sends data

3. Shutdown: Connection is closed.

needed for UDP)

2. ReadData/WriteData: Receives or sends data

<span id="page-33-0"></span>**9.1.3 Class and Model**

**9.1.3.1.1 Constructor**

<span id="page-33-2"></span>**9.1.3.2 Destructor**

parameters for the instance.

~RawDataStreamClient(); ~RawDataStreamServer();

<span id="page-33-3"></span>**9.1.3.3 Manifest Model**

unicast or multicast is used.

and UDP are supported.

work.

treamServer

<span id="page-33-1"></span>**9.1.3.1 Class and signatures**

3. Shutdown: Connection is closed and stops waiting for connections.

The namespace ara::rds defines a RawDataStream class for reading and writing binary data streams over a network connection using sockets. The client side is an object of the class ara::rds::RawDataStreamClient and the server side is ara::rds::RawDataS-

The constructor takes as input the instance specifier qualifying the network binding and

Destructor of RawDataStream. If the connection is still open, it will be shut down before destroying the RawDataStream object.Destructor of RawDataStream. If the connection

The manifest defines the parameters of the Raw Data Stream deployment on the net-

The RawDataStreamMapping defines the actual transport that raw data uses in the sub-classes of EthernetRawDataStreamMapping. It also defines which local- and remote network endpoints (IP addresses) and ports to use for the communication, and if

In principle, Raw Data Streaming can use any transport protocol but currently only TCP

34 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

is still open, it will be shut down before destroying the RawDataStream object.

RawDataStreamClient(const ara::com::InstanceSpecifier\& instance); RawDataStreamServer(const ara::com::InstanceSpecifier\& instance);

The local IP address is defined in the attribute communicationConnector (type EthernetCommunicationConnector), and the protocol and port is defined in the following attributes of the sub-class EthernetRawDataStreamMapping with type Pos-

At least one of the two previous attributes has to be defined. The socketOption attribute allows to specify non-formal socket options that might only be valid for specific platforms. This is defined as an array of strings and the possible values are platform

Remote credentials for the different use cases are defined in attributes RawDataStreamUdpCredentials and RawDataStreamUdpTcpCredentials. See TPS

The EthernetRawDataStreamMapping also has an attribute regarding security, where TLS secure communication properties for the Raw Data Stream connection can be

Detailed information about the methods of ara::rds::RawDataStream can be found in

All Connect/WaitForConnection/Read/Write methods of RawDataStream clients and servers have an optional input parameter for the timeout. This argument defines the timeout of the method in milliseconds. The type is std::chrono::milliseconds.

If timeout is specified is > 0 the method call will return a timeout error if the time to

The API methods are synchronous, so they will block until the method returns or until

35 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

If timeout is 0 or not specified the operation will block until it returns.

itiveInteger:

• localTcpPort

• localUdpPort

and vendor specific.

Manifest [\[3\]](#page-44-3) for details.

• tlsSecureComProps

<span id="page-34-0"></span>**9.1.4 Methods of class RawDataStream**

perform the operation exceeds the timeout limit.

chapter API Specification of [\[4\]](#page-44-4).

<span id="page-34-1"></span>**9.1.4.1 Timeout parameter**

<span id="page-34-2"></span>**9.1.4.2 Methods**

timeout is reached.

defined:

**9.1.4.2.1 WaitForConnection**

InstanceSpecifer provided in the constructor.

ara::core:Result<void> Connect();

ara::core:Result<void> Shutdown();

size\_t length,

struct ReadDataResult{

**9.1.4.2.2 Connect**

**9.1.4.2.3 Shutdown**

**9.1.4.2.4 ReadData**

sides of the Raw Data Stream.

addresses.

This method is available only in the server side of the Raw Data Stream.

This method is available only in the client side of the Raw Data Stream.

only used if TCP is used. For UDP this operation will do nothing.

The server side of the Raw Data Stream is ready to be connected from a client. No connection from clients can be established until this method is called in the server. It is

This method initializes the socket and establishes a connection to the TCP server. In the case of UDP, no connection needs to be established, and the operation will do nothing. Incoming and outgoing packets are restricted to the specified local and remote

The socket configurations are specified in the manifest which is accessed through the

This method shuts down communication. It is available from both client and server

This method reads bytes from the socket connection. The maximum number of bytes

If the operation worked, it returns a struct with a pointer to the memory containing the

36 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

to read is provided with the parameter length. The timeout parameter is optional.

ara::core::Result<ReadDataResult> ReadData(size\_t length);

std::unique\_ptr<ara::core::Byte[]> data;

ara::core::Result<ReadDataResult> ReadData(

read data and the actual number of read bytes.

std::chrono::milliseconds timeout);

ara::core:Result<void> Connect(std::chrono::milliseconds timeout);

size\_t numberOfBytes;

An optional timeout parameter can also be used.

ara::core:Result<size\_t> WriteData(

ara::core:Result<size\_t> WriteData(

error, it will return a ara::Core::ErrorCode:

size\_t length);

size\_t length,

In case of an error it retuns an ara::Core::ErrorCode from ara::rds::RawEr-

• Stream Not Connected: If the connection is not yet established (TCP only).

This method writes bytes to the socket connection. The data is provided as a buffer with the data parameter. The number of bytes to write is provided in the length parameter.

If the operation worked, it will return the actual number of bytes written. In case of an

• Stream Not Connected: If the connection is not yet established (TCP only).

• Communication Timeout: No data was written until the timeout expiration.

Raw Data Stream communication can be transported using TCP and UDP. Therefore different security mechanisms have to be available to secure the stream communication. Currently the security protocols TLS, DTLS, IPSec and MACsec are available.

All security functions are configurable in the deployment and mapping model of Raw

If sensor data must fulfill security requirements, security extensions have to be used.

37 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

• Interrupted By Signal: The operation was interrupted by the system.

Access control to Raw Data Streams can also be defined by the IAM.

• Interrupted By Signal: The operation was interrupted by the system.

std::unique\_ptr<ara::core::Byte[]> data,

std::unique\_ptr<ara::core::Byte[]> data,

std::chrono::milliseconds timeout);

• Communication Timeout: No data was read until the timeout expiration.

}

rorDomain:

**9.1.4.2.5 WriteData**

<span id="page-36-0"></span>**9.1.5 Security**

Data Streaming Interface.

The RawDataStream interface only transmits raw data without any data type information. Therefore Raw Data Stream interface cannot provide any data protection, such as E2E protection. If it is required it must be implemented in the application that uses

Implementation of Raw Data Streaming interface should be independent from the un-

This chapter describes how RawDataStreams can be used in an AUTOSAR Adaptive

RawDataStreaming currently supports four use cases regarding configuration of unicast/multicast and UDP/TCP connections. These use cases are described in chapter

The most common use case is "'1:1 TCP unicast"', so that is used as example in this

The diagram [9.1](#page-38-0) shows the sequence when using the Raw Data Streaming API on the

38 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<span id="page-37-0"></span>**9.1.6 Safety**

application.

tutorial.

client side.

the RawDataStream interface.

<span id="page-37-1"></span>**9.1.7 Hints for implementers**

Raw Data Streaming of [\[4\]](#page-44-4).

<span id="page-37-3"></span>**9.2.1 Sequence diagrams**

derlying Sockets API (e.g. POSIX Sockets).

<span id="page-37-2"></span>**9.2 Usage of RawDataStreaming**

<span id="page-38-0"></span>**Figure 9.1: Client sequence diagram**

The diagram [9.2](#page-38-1) shows the sequence when using the Raw Data Streaming API on the

<span id="page-38-1"></span>**Figure 9.2: Client sequence diagram**

39 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

server side.

Note that the sequences with a client that sends data and a server that reads data are

Since the Raw Data Streaming provides an API it is required to have the instances of the RawDataStreamServer or RawDataStreamClient and call the methods according

The code [9.1](#page-39-2) shows how to use the RawDataStreamServer for sending and receiving

<span id="page-39-2"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

also valid.

data.

 int main() { size\_t rval;

{...}

do{

}

 int i=0; do{

++i;

}while (i<1000);

<span id="page-39-0"></span>**9.2.2 Usage**

to the sequences described in [9.2.1](#page-37-3)

<span id="page-39-1"></span>**9.2.2.1 Example of usage as server**

#include "ara/core/instance\_specifier.h"

 // Instance Specifier from model ara::core::InstanceSpecifier instspec

 // Wait for incoming connections server.WaitForConnection();

 result = server.ReadData(10); rval = result.numberOfBytes;

// assumes the data is printable

// Shutdown RawDataStream connection

if (rval > 0) {

} while (rval > 0);

// Create RawDataStream Server instance

ara::rds::RawDataStreamServer server{instspec};

// Read data from the RawData stream in chunks of 10 bytes

std::cout << "-->" << result.data.get() << std::endl;

std::unique\_ptr<uint8\_t> write\_buf (new uint8\_t[1024] \{....});

40 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

// Write data to the RawData stream in chunks of 16 bytes

rval = server.WriteData(std::move(write\_buf), 16);

#include "raw\_data\_stream.h"

**Listing 9.1: Example of usage as server**

The code [9.2](#page-40-1) shows how to use the RawDataStreamClient for sending and receiving

<span id="page-40-1"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

server.Shutdown(); return 0;

<span id="page-40-0"></span>**9.2.2.2 Example of usage as client**

#include "ara/core/instance\_specifier.h"

 // Instance Specifier from model ara::core::InstanceSpecifier instspec

// Connect to RawDataStream Server

 result = client.ReadData(4); rval = result.numberOfBytes;

// assumes the data is printable

// Shutdown RawDataStream connection

client.Shutdown(); return 0;

// Create a RawDataStreamClient instance

ara::rds::RawDataStreamClient client {instspec};

// Write data to RawData stream in chunks of 40 bytes

rval = client.WriteData(std::move(write\_buf), 40);

// Read data from the RawData stream in chunks of 4 bytes

std::cout << "-->" << result.data.get() << std::endl;

**Listing 9.2: Example of usage as client**

41 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

std::unique\_ptr<uint8\_t> write\_buf (new uint8\_t[1024]{.....});

#include "raw\_data\_stream.h"

}

data.

 int main() { size\_t rval;

{...}

 int i=0; do {

++i;

do {

}

client.Connect();

} while (i<1000);

if (rval > 0){

} while (rval > 0);

}

The Diagnostic Management consists of several parts. One is the Diagnostic Communication Management, which includes the handling of sessions and security within Diagnostic Conversations (see Diagnsotic Communication Management). Another part is the Diagnostic Event Management, which handles diagnostic events in the system, error management and error memory management. A further area is the DoIP, which implements a diangostic protocol based on the Internet Protocol. The most recent topic is the Service oriented Vehicle Diagnostics, which allows diagnostics wire i.e.

A UDS request is always processed in the context of a Diagnostic Conversation. A single Diagnostic Server can handle multiple Diagnostic Conversations in parallel. With this the Diagnostic Conversation is one of the central elements of the Diagnostic Com-

A Diagnostic Conversation depicts a conversation between a distinct Diagnostic Client and a Diagnostic Server instance. The Diagnostic Conversation is dynamically allocated during runtime of the Diagnostic Server instance and has a specific life-cycle, how it is started up, replaced during runtime and teared down again. Because of the beforehand characteristics a Diagnostic Conversation has to be prioritized in special

For an incoming UDS request, the Diagnostic Server instance is identified via the target address of the UDS request, whereas the identification of the Diagnostic Client is

Parallel processing of client requests are possible as long as the conversation is not an elevated session. This means if all running conversations are in default session, the clients can be handled fully parallel. If one conversation is in an elevated session, the other conversation has to be in a default session. Only one client can be handled in an

Interfaces are partially implemented internally and externally. This means, that Adaptive Applications may have the full control of interface or UDS service. Internal interfaces or services are implemented within a diagnostic stack and work without involve-

Contrary to the Diagnostic Communication Management where actions are mostly done as a reaction of a request, the Diagnostic Event Management is acting independent of requests. For the Diagnostic Event Management it is also unknown if the DM

42 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

elevated session. Multiple clients can be handled in parallel in default session.

web browser and consists of an entitiy-based communication paradigm.

<span id="page-41-1"></span>**10.1 Diagnostic Communication Management**

<span id="page-41-0"></span>**10 Diagnostic Management**

munication Management.

transport layer specific.

ment of an external Adaptive Application.

<span id="page-41-2"></span>**10.2 Diagnostic Event Management**

cases.

daemon is currently running or not. Therefore a caching mechanism is implemented, which acts in the cases, that an Adaptive Application is reporting information even if the DM daemon is not running or there is a temporary communication interruption between

Diagnostic Events are used to monitor an specific entity in the system, what may result in a Diagnostic Trouble Code state change or creating a snapshot of the current state and store it in the event memory. A diagnostic monitor is a routine running inside an AA entity determining the proper functionality of a component. This monitoring function identifies a specific fault type (e.g. short-circuit to ground, missing signal, etc.) for a monitoring path. A monitoring path represents the physical system or a circuit, that is being monitored (e.g. sensor input). Each monitoring path is associated with exactly

Event combination defines the ability of the DM to map several events to one DTC. It is used to adapt different monitor results to one significant fault, which is clearly evaluable

The DM provides also Enable Conditions to ignore a certain reporting of monitor sta-

Debouncing of reported events is the capability of the DM to filter out undesirable noise

Operation Cycles are a further feature of the Diagnostic Event Management, where the Diagnostic Trouble Code status may be altered and stored under certain conditions. A typical Operation Cycle is the Ignition on/off cycle, where a timeframe is represented

Furthermore the Diagnostic Event Management includes the Event Memory and features, which may alter the event related data in the Event Memory. Typical features are storing and clearing of event related data, aging of a Diagnostic Trouble Code, reporting the passive or active status of events, event memory overflow reactions, as well as

Negative Return Codes can be given back by an Adaptive Application and can be routed back to the Diagnostic Client as a consequence of a request. Some Services may return any ISO-defined Negative Return Codes, others may return only a subset of it. Negative Return Codes may be part of an Error Code Domain and have their own

43 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

reported by monitors. This is used to mature the result of the monitor.

reporting of the current number and order of event memory entries.

ara::diag interfaces and the DM daemon.

when the ignition of the car is on or off.

<span id="page-42-0"></span>**10.3 Negative Return Codes**

namespace and ID.

one diagnostic event.

in a service-station.

tuses.

<span id="page-43-0"></span>**10.4 Diagnostic communication over Internet Protocol**

<span id="page-43-1"></span>**10.5 Service oriented Vehicle Diagnostics**

converts between SOVD specific and AUTOSAR specific data types.

address of a Diagnostic Client.

One of the protocols the Diagnostic Management may use for the communication is the DoIP. Another one can proprietary and can be introduced wire specific transport protocol mechanisms. DoIP supports the identification of the vehicle, power mode status, activation of certain ECUs and dispatching of messages based on the target

Besides the DoIP the Diagnostic Management may also use Service oriented Vehicle Diagnostics protocol, where the Diagnostic Service instance represents an entity or subcomponent in the system. The Diagnostic Management implements interaction between Unified Diagnostic Services and the Service oriented Vehicle Diagnostics protocol. The SOVD comprises an own set of services and APIs, which also need to be verified and validated. Furthermore a data conversion mechanism is specified, which

44 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<span id="page-44-0"></span>**11 Related Documentation**

<span id="page-44-3"></span>[3] Specification of Manifest

<span id="page-44-4"></span>[4] Specification of Raw Data Stream

<span id="page-44-1"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-44-2"></span>[2] Specification of Platform Health Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_RawDataStream

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

45 of 45 Document ID 929: AUTOSAR\_AP\_EXP\_InterfacesGuidelines