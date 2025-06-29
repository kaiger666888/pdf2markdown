A new chapter - Update and Configuraiton Management

 A new chapter "Common Regulations" added

chapter

Chapter

Minor updates in the Persistency

The name of the chapter "Core

minor changes in the chapter Moderate changes in the State

Minor changes in the Persistency

 Persistency and Platform Health Management chapters added Changed Document Status from

 Clause 4 revised to reflect the updated design on State

Management chapter

Final to published

Management

Initial release

Types" to "Adaptive Core" and some

**Document Title** Guidelines for using Adaptive

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2019-03-29 19-03 AUTOSAR

2018-10-31 18-10 AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 929

Platform interfaces

1 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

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

2 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-3-0"></span>**1 Introduction to this document**

using Adaptive Platform Interfaces."

Refer to [Contents](#page-3-1) and [Prereads.](#page-3-2)

document; they will be added when it deems valid.

<span id="page-3-2"></span>will be listed or referenced from this guideline.

While SWS of FC is a specification for ARA interfaces, some of the interfaces require

important perspective is that these guidelines are a kind of requirement against AA to follow, but SWS of FC are specification requirements for FCs. Therefore, it does not fit well to have these contents in SWS, and this is the purpose of this "Guidelines for

The main contents of this document will be the guidelines for applications to follow as mentioned in the background above. Not necessarily all FCs will have contents in this

The contents are organized per relevant topic, but in general, this will be grouped by

provided in separate AUTOSAR AP documents. If this is the case, such documents

FC, each having its independent chapter. Also, note that the contents may be

This document is a supplementary document to the SWS of AP. Therefore, the

<span id="page-3-3"></span>AP document to be read is [1], which gives the architectural overview of AP.

**1.3 Relationship to other AUTOSAR specifications**

relevant SWS of the topic in these guidelines should be read in parallel. Also, the first

specification, but some are indirect and having such information within each SWS bloats SWS hence making it difficult for readers to grasp the usage. Another

"guidelines" on how to use them. The guidelines are indeed related to the

<span id="page-3-1"></span>**1.1 Contents**

**1.2 Prereads**

4 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-4-0"></span>**2 Common Regulations**

<span id="page-4-1"></span>**2.1 Reserved namespaces**

The namespace ara (and all namespaces below it) are reserved by AUTOSAR.

The behavior of an Adaptive Application is undefined if it adds declarations or

Note: the standardized namespaces could have been extended by the platform

definitions to namespace ara or to a namespace within namespace ara.

vendors to be able to implement the standard or to provide extensions.

5 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

Handling errors is a crucial topic for any software development. For safety-critical software, it is even more important, because lives can depend on it. However, current

restrictions on the build toolchain, especially with regard to C++ exceptions. For ASIL

The Adaptive Platform introduces a concept that enables error handling without C++

From an application programmer's point of view, the central types implementing this

An instance of ara::core::ErrorCode represents a specific error condition within a software. It is similar to std::error\_code, but differs in significant aspects from it.

An ErrorCode always contains an enumeration value (type-erased into an integral type) and a reference to an *error domain*. The enumeration value describes the specific type of error, and the error domain reference defines the context where that error is applicable. Additional optional members are a user-defined message string

Class ara::core::Result follows the "ValueOrError" concept from the C++

for a Result type that contains either an int variable, or an ErrorCode.

error information via observer methods without using exceptions.

Result objects within your own Adaptive Application.

proposal p0786 (see https://wg21.link/P0786). It either contains a value or an error. Due to their templated nature, both value and error can be of any type. However, *ErrorType* defaults to ara::core::ErrorCode, and it is expected that this assignment

Because the *ErrorType* is defaulted to ara::core::ErrorCode, most declarations of ara::core::Result only need to give the *ValueType*, e.g. ara::core::Result<int>

ARA interfaces use ara::core::Result as the return type for functions that can encounter recoverable errors. This type can be used to either generate a C++ exception from the object if the user chooses to use exceptions, or retrieve

This section guides you on how to handle such Result objects returned from ARA interface in your application code, and also gives guidance on how to create new

standards for the development of safety-critical software places significant

applications, using C++ exceptions is usually not possible due to the lack of

exceptions support with ASIL-certified C++ compilers.

exceptions and defines a number of C++ data types to aid in this.

concept are ara::core::ErrorCode and ara::core::Result.

and a vendor-defined supplementary error description value.

is kept throughout the Adaptive Platform.

<span id="page-5-0"></span>**3 Adaptive Core**

<span id="page-5-1"></span>**3.1 Error handling**

<span id="page-5-2"></span>**3.1.1 ErrorCode**

<span id="page-5-3"></span>**3.1.2 Result**

6 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

For creating a Result with an embedded *value*, there are constructors allowing implicit conversion from a *ValueType*. This makes defining a Result with a value

Returning a value from a function declared to return a Result is similarly

Putting an *error* inside a Result requires calling an explicit constructor, e.g.:

Alternatively, construction of Result objects is also possible with static member

These forms can be advantageous when *ValueType* or *ErrorType* are expensive to copy because they allow in-place construction. For instance, returning a Result containing an instance of BigClass which is constructed with two constructor

For *ErrorType*, this also allows implicit construction of the ErrorCode instance,

MyEnum::some\_error, // ErrorCode enum value 0x12345678 // support data value

With this form of construction, only one constructor call is performed, unlike the regular (unnamed) constructor call, where at least two constructor calls are

performed, because the pre-created value must then be copied or moved into the

When trying to retrieve the value or error that is contained within a Result, one first has to consider which one of these (value or error) is available. In general, this is not

**3.1.2.1 Creation of a Result**

quite straightforward:

straightforward:

return 42;

{

}

);

Result instance.

Result<int> res1(42); Result<int> res2 = 42;

Result<int> myfunction()

Result<int> res2(ec);

functions, for instance:

ErrorCode ec = MyEnum::some\_error;

arguments "a1" and "a2" could look like this:

return Result<BigClass>::FromValue(a1, a2);

including an optional supplementary data value:

return Result<BigClass>::FromError(

**3.1.2.2 Retrieving values and errors**

known, so one has to take care to handle both cases.

Result<int> res1 = Result<int>::FromValue(42); Result<int> res2 = Result<int>::FromError(ec);

7 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

When working without exceptions, the Result object is queried to check whether it

This code also works in a completely exception-free environment, including with a

When working with an exception-based workflow, the query code looks quite similar

Here, the Result object that is returned by some\_function() is immediately reduced

If the Result did contain an ErrorCode, this would immediately throw an exception

The two basic methods for retrieving the embedded value or error are called just as such: Result::Value() and Result::Error(). However, when calling any of these, one has to be certain that the Result object does indeed contain what is implied by calling one of these functions. In the previous section, this was done by first calling Result::HasValue(), and calling Value() or Error() depending on the outcome of

A more convenient way of accessing the embedded value has already also been mentioned in the previous section: By calling Result::ValueOrThrow, no if-statement is needed, and the invocation collapses into a single-line statement (excluding the

Naturally, a try…catch block should be added at a suitable location in the code.

to its *ValueType* (int) by calling its ValueOrThrow() member function.

contains a value or an error:

if (res.HasValue()) {

} else {

}

Result<int> some\_function() { … }

Result<int> res = some\_function();

ErrorCode const& ec = res.Error();

compiler that does not support exceptions at all.

int theValue = some\_function().ValueOrThrow();

type that corresponds to the embedded ErrorCode object.

try…catch block, which might exist elsewhere).

int res = some\_function().ValueOr(42);

int theValue = res.Value();

to regular exception-based code:

**3.1.2.3 Advanced topics**

that call.

demand:

Result<int> some\_function() { … }

8 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

A generalization of Result::ValueOr is called Result::Resolve, which does not take a default value as an argument, but a Callable, which is to create the default value on-

Other convenience methods exist, for instance Result::ValueOr, which retrieves the value, if if exists, or takes a default value otherwise (i.e., in case of any error), e.g.:

int res = some\_function()

created when it is needed.

with it.

Result<String> res = some\_function() .Bind([](int v){ return v + 1; })

<span id="page-8-0"></span>**3.1.3 Faults inside constructors**

For example, a class that provides the constructor

which may throw exceptions, also provides the static method

SomeClass::SomeClass(uint8\_t i);

noexcept;

.Resolve([](ErrorCode const& ec){ return 42; });

.Bind([](int v){ return std::to\_string(v); })

adds one to it, puts that into a new Result object, and returns it.

For this particular example, using Result::Resolve instead of Result::ValueOr does not make much sense. However, it can be advantageous when the default value is expensive to create. By using Result::Resolve, the default value is only

Another convenience method is Result::Bind, which allows to transform the contained value into another value, or even into another type. For instance:

.Bind([](String const& s) { return "'" + s + "'"); });

The first call to Result::Bind takes the int value contained in the Result object,

The second call to Result::Bind takes the incremented int value from the new Result object, converts it into a String, and returns a new Result<String> object

The third and final call to Result::Bind takes the String object contained in the new Result object, adds quote characters to it, and returns a new Result object with it.

If the Result does not contain a value, then none of these Callables are invoked, and

The Callables passed to Result::Bind must take a suitable type as a parameter and

Constructors cannot return ara::core::Result objects. Therefore, constructors that may encounter recoverable errors will throw exceptions when they do so. The ARA API uses a technique that is similar to the named constructor idiom to support applications that do not use exception mechanisms. For each constructor that may throw exceptions as part of its defined behavior, a class provides an additional static method as an alternative to create objects. The method has the name Create and

the Result object is only type-converted but retains the original ErrorCode.

can return either a *ValueType* directly (as shown above, and either the same *ValueType* as before, or a new, different *ValueType*), or a Result<ValueType>.

does not throw exceptions. It has the same parameters as the constructor.

static ara::core::Result<SomeClass> SomeClass::Create(uint8\_t i)

9 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

The method Create returns an ara::core::Result object, which either contains the new instance of the class or an error. Retrieving one or the other from the return value is similar to all other functions that return ara::core::Result objects (see

Both the constructor itself and the method Create are available for constructors that may throw exceptions if the toolchain supports exceptions. However, if the toolchain

constructors that may throw exceptions as part of their defined behavior. For other

does not support exceptions, only the method Create is available. Calling the constructor will result in a compilation error. Accordingly, code that uses the static method will compile on both kinds of toolchains. Code that uses the constructor will

The static methods for creating instances of a class are only provided for

only compile on toolchains that support exceptions.

constructors, invariably use the constructor.

Section 2.1.2).

10 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-10-0"></span>**3.2 Reserved symbols**

<span id="page-10-1"></span>**3.2.1 Preprocessor macros**

developers of an Adaptive Application.

<span id="page-10-2"></span>**4 Execution Management**

<span id="page-10-3"></span>**4.1 Execution State**

The Adaptive Platform generally avoids the use of C/C++ preprocessor macros.

The Execution State characterizes the internal lifecycle of any Process. Each

Process needs to report changes in its Execution State to Execution Management, using the ExecutionClient::ReportExecutionState() interface (see [2]).

**Figure 4-1 Execution States**

Upon Process startup, Execution Management shall consider Process initialization

nondeterministic delays and thus is advised to be done after reporting kRunning state; thus, the Process may not have completed all its initialization when the

Execution Management initiates Process termination by sending the SIGTERM

On receipt of SIGTERM, the Process is expected to save persistent data and free all internally used resources. The Process indicates completion of the

Management does not require an explicit notification of actual Process

Terminating state by termination with exit status 0 (EXIT\_SUCCESS). Execution

complete when the state kRunning is reported (see [SWS\_EM\_01004 and

SWS\_EM\_01402]). Please note that Service Discovery can introduce

kRunning state is reported by the Process.

signal to a Process.

termination by the process itself.

However, in case macros are introduced at some later point in time, any such macro will start with the prefix ARA. Macros with this prefix should thus not be defined by

11 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

Execution Management supports a fully deterministic multithreaded execution of a Process, so processing a given set of input data always produces a consistent output

Expected use cases of the AUTOSAR Adaptive Platform where such determinism is required include redundant execution in a Software Lockstep framework for systems with high safety goals (up to ASIL D) and reuse of verified software. For more details

implemented and integrated in a way such that it is independent of processor load

Non-deterministic behavior may arise from different reasons; for example insufficient

threads running on multiple processor cores. The order in which the threads access

 Time Determinism: The output of the calculation is always produced before a given deadline. The resource demands of the Process need to be described in a standardized way, so the integrator can assign sufficient resources to the

Data Determinism: Given the same input and internal state, the calculation

WaitForNextActivation() ([SWS\_EM\_01301]). The Process shall

init, run, terminate) of the Process, which must be prepared accordingly

([SWS\_EM\_01305]) for the execution of a set of container elements

([SWS\_EM\_01306]) which are processed in parallel or sequentially by the

GetNextActivationTime() ([SWS\_EM\_01311]) to provide activation time

([SWS\_EM\_01302], [SWS\_EM\_01303] and [SWS\_EM\_01304]).

A blocking deterministic worker pool API RunWorkerPool()

same worker runnable object (i.e. application function). APIs GetActivationTime() ([SWS\_EM\_01310]) and

execute one cycle when the API returns and then call the API again to wait for the next activation. A return value of the API controls the internal lifecycle (e.g.

Execution Management provides DeterministicClient library functions to

always produces the same output. The rest of this section will describe how to

A Process that can be executed fully deterministically must be designed,

caused by other functions and calculations, sporadic unrelated events, race

computing resources, or uncoordinated access of data, potentially by multiple

such data will affect the result, which makes it non-deterministic.

Process (see subsection "Real-Time Resources" in [2]).

Control of a process-internal cycle by wait point API

<span id="page-11-0"></span>**4.2 Deterministic Execution**

see [2], section "Deterministic Execution".

conditions, deviating random numbers, etc.

Full deterministic execution includes:

achieve Data Determinism.

support deterministic execution:

within a bounded time, i.e. the behavior is reproducible.

12 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

container elements to allow deterministic redundant execution.

stamps which don't change until the Process reaches its next wait point. API GetRandom() to provide random numbers ([SWS\_EM\_01308]). If used from within the worker pool, the random numbers are assigned to specific

To ensure deterministic behavior, only a "deterministic subset" of all available APIs

The Process is not allowed to create threads on its own by using normal

No other ARA interfaces are allowed to be accessed by the user Process.

If the worker pool API RunWorkerPool() is used, the worker runnable object which processes the container elements, i.e. the jobs to be computed, needs to satisfy

The runnable object is not allowed to exchange any information while it is

Rationale: The runnable object instances can physically run in parallel or sequentially in any order. The timing between individual workers is not guaranteed. The Operating System is scheduling threads individually. Concurrent influencing of the same data will result in indeterminate results.

 No locks and synchronization points except common joins for all workers by returning from RunWorkerPool() (e.g. no Semaphores/Mutexes, no

are provided to increase the utilization of runtime. If synchronization is

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime

utilization, as each worker may have different computing time. This would complicate the planning of resource deployment, which is necessary for black-box integration.

needed, a return from RunWorkerPool() is necessary.

Rationale: locking/blocking makes Process runtime in-deterministic. Workers

running, i.e. it doesn't access data which can be altered by other instances of

POSIX mechanisms or access any other POSIX APIs directly, to avoid the risk

 Only a "deterministic subset" of all available ara::com mechanisms are allowed to be used by the Process. A detailed list of such APIs and mechanisms will

may be used by the deterministic user Process, including the worker runnable

of inducing indeterministic behavior.

be provided at a later point in time.

o DeterministicClient o ExecutionClient

Only the following ara::exec interfaces may be used:

certain implementation rules to ensure Data Determinism:

the runnable object to avoid race conditions.

locking/blocking).

objects:

13 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

Example of the implementation of Worker Pool Users, i.e. of a worker runnable

: public DeterministicClient::WorkerrunnableBase<myContainer::

void worker\_runnable(myContainer::value\_type& container\_element,

// Get a unique and deterministic pseudo-random number}

object:

public:

{

}

...

Worker-thread object:

uint64\_t GetRandom();

};

{

};

{

class MyWorker1

value\_type, MyWorker1>

DeterministicClient::WorkerThread& t)

uint64\_t random\_number = t.GetRandom();

// returns a deterministic pseudo-random number} // which is unique for each container element}

class DeterministicClient::WorkerThread

14 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-14-1"></span>**5.1 Interaction with AUTOSAR Adaptive (Platform) Applications**

State Management provides a set of 'Trigger' and 'Notifier' fields via ara::com. The SM essentially listens to the 'Triggers', and perform implementation‐specific state machine processing internally, and provides the effect to the 'Notifier' fields if there is

- Other Adaptive (Platform) Applications can be influenced in their behavior

Some of these functions are critical. Therefor the access to the Trigger fields has to be secured properly by Integrator via Identity and Access Management not to change

The internal states of State Management are propagated to the system through its provided 'Notifier' fields. The read access to these fields is less critical and so each Adaptive (Platform) Application can register to their events to be informed whenever State Managements internal states change. So each Adaptive (Platform) Application can carry out an operation(s) (when needed) when the state of State Management

the internal state of State Management (and therefor the depending effects)

any. The State Management also interacts with other FCs through the standard

- FunctionGroups can be requested to be set to a dedicated state

The following effects can be achieved by using this mechanism:

- (Partial) Networks can be requested to be de- / activated - The machine can be requested to be shutdown or restarted

- Project specific actions could be performed.

<span id="page-14-0"></span>**5 State Management**

interface provided by them.

accidently.

changes.

<span id="page-14-2"></span>**5.1.1 Basic State Management functionality**

15 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

16 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

**Figure 5-1 A basic application State transition example**

behavior in the states managed by State Management. One example might be a lowpower mode: State Management can only switch finally to a low-power state when all Adaptive (Platform) Applications which are involved in this low-power mode scenario

To achieve such kind of synchronized communication AUTOSAR adaptive provides a mechanism called CommunicationGroup. This mechanism provides a template for the messages and reply messages, from which the corresponding ara::com methods and events are generated by the tooling. For Details see TPS\_ManifestSpecification

Some use cases within AUTOSAR Adaptive require to support a synchronized

are finally prepared for low-power (e.g. have persisted its information).

<span id="page-15-0"></span>**5.1.2 Advanced State Management functionality**

and SWS\_CommunicationManagement.

17 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

**Figure 5-2 CoomunicationGroup ServiceInterface**

Therefore each Adaptive (Platform) Application which is required to support such a synchronized working mode has to offer the method and the event generated in the

StateMangement provides two predefined sets of messages and reply messages:

context of CommunicationGroupClient.

For details see SWS\_StateManagement.

 PowerMode DiagnosticReset

18 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

**Figure 5-3 Distributing PowerMode example**

CommunicationGroupServer. So it can broadcast the PowerMode to all Processes, which are part of the CommunicationGroup (means offering the methods and events

StateManagement can retrieve a list of all clients in the CommunicationGroup, thus it

answered, not all clients answered (in time), the answer was different from "success",

The messages and reply messages for the DiagnosticReset are meant as a tool for Diagnostic reset requests, where it should be possible to communicate to running Processes (without the need to terminate and restart them). If and how this tool is

of the CommunicationGroupClient). Each Process has to give its answer to the request by writing to the response field, thus StateManagement can collect all

can check if all clients did answer (in time). Depending on the result (all clients

StateManagement offers methods and events in the context of

StateManagement has to do a project-specific reaction.

answers.

used is project-specific.

...)

Persistency is one of the foundation clusters of the adaptive AUTOSAR platform which provides static APIs to the application to store and retrieve the user data. It supports two different storage mechanisms: Key-Value Storage and File Storage.

Both storage mechanisms might use a file system of the operating system, and in this case rely on this file system to be able to synchronize changes immediately. This has to be ensured by a proper integration of the file system, e.g. by using appropriate

mount options. See also Appendix C of the SWS Persistency.

<span id="page-18-0"></span>**6 Persistency cluster**

<span id="page-18-2"></span>**6.1.1 Key Value Storage**

supports storing huge data into files.

the data base.

<span id="page-18-3"></span>**6.1.2 File Storage**

<span id="page-18-1"></span>**6.1 Overview**

19 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

interface in order to access the Key Value Storage and File Storage features. After designing the persistency port interfaces, further configuration information will be

**Figure 6-1 Persistency functionality overview**

It is a simple key based data base that helps the user to store their smaller data in

It is a file based storage and the data is stored in the files under a folder and it

An application needs to design Key Value Storage and File Storage as a port

provided during the deployment stage (e.g. storage location, redundancy CRC,

time-related warnings errors and fatal problems can be reported to PHM.

**6.2 Example usage of Key-Value Storage API**

ara::per::OpenKeyValueStorage(kDatabaseNameIS);

open Key-Value Storage operation

1. Open the Key-Value Storage with the instance specifier

ara::core::Result<SharedHandle<KeyValueStorage>> kvsRes =

Based on the logging implementation inside persistency, the cluster can log the run

Note: AUTOSAR\_SWS\_Persistency does not specify the above details as that is

Deploy the Key-Value Storage in a specific location and map the short name of the

Parse the ara::core::Result to check success or error in case of failure of

3. Invoke the SetValue with key and value that needs to be persisted in the Key-

Hint: In order to effectively use the underlying storage device it is designed that all the user requests are stored intermediately in the RAM and the data will be persisted to file system only after invoking the below sync call. Hence it

is suggested that after opening the Key-Value Storage, perform multiple

4. Invoke the below API to persist data to the nonvolatile storage (Flash/Hard

5. There is a possibility that a user can go to last sync state by calling the API DiscardPendingChanges() which will discard the transaction of syncing the

SetValue() operations then persist the data finally via sync call.

Key-Value Storage with location during deployment of the Key-Value Storage.

2. Parse the KeyValueStorage object (kvs) from ara::core::Result

SharedHandle<KeyValueStorage> db = std::move(kvsRes).Value();

ara::core::Result<void> result = db->SetValue(kDoubleKeyName,

Parse the result to check the status of the write operation

ara::core::Result<void> result = db->SyncToStorage();

Parse the result to check the status of the sync operation

locally stored key value pairs with the underlying data base.

ara::core::Result<void> result = db->DiscardPendingChanges();

1. Open the Key-Value Storage with the instance specifier

redundancy M out of N configurations, etc.)

<span id="page-19-0"></span>implementation specific.

**Write operation sequence**

Value Storage

DoubleValue);

disk)

**Read operation sequence:**

20 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

ara::core::Result<SharedHandle<KeyValueStorage>> kvsRes =

SharedHandle<KeyValueStorage> db = std::move(kvsRes).Value();

ara::core::Result<ara::core::String> first\_value = db->

1. Open File storage with the short name of the portprototype

Parse the ara::core::Result to check success or error in case of failure

ara::core::Result<UniqueHandle<ReadWriteAccessor>> fileRes = fs->

3. Invoke the OpenFileWriteOnly with the file name which is short name of the

ara::core::Result<SharedHandle<FileStorage>> fsRes =

2. Parse the File Storage object from ara::core::Result

SharedHandle<FileStorage> fs = std::move(fsRes).Value();

4. Perform the formatted writing via overloading operator

1. Open File storage with the short name of the portprototype

ara::core::Result<SharedHandle<FileStorage>> fsRes =

(\*(std::move(fileRes).Value())) << "Overwriting!";

portprototype to get the writeaccessor object

This returns ara::core::Result which contains kvsobject or error in case of

3. Invoke the GetValue with key and value that needs to be retrieved from the

Parse the result to check the status of the read operation and get the value

ara::per::OpenKeyValueStorage(kDatabaseNameIS);

2. Parse the Kvs object from ara::core::Result

failure

**Write operation**

**Read operation**

Key-Value Storage

assigned to a key

GetValue<String>(kStringKeyName);

OpenFileStorage(kFolderNameIS);

OpenFileWriteOnly(kFileName);

OpenFileStorage(kFolderNameIS);

<span id="page-20-0"></span>**6.3 Example usage of File Storage API**

21 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

Parse the ara::core::Result to check success or error in case of failure

ara::core::Result<UniqueHandle<ReadWriteAccessor>> fileRes = fs->

UniqueHandle<ReadWriteAccessor> rwa = std::move(fileRes).Value();

This feature ensures persistent data safety for both Key-Value Storage and File

Storage. There are three possible ways to ensure data safety (integrity).

It is a configurable parameter. Based on the project need, either one or a

combination of them can be configured. With respect to CRC, all the AUTOSAR CRCs are supported to configure. In addition to the detection of integrity M out of N approach helps to recover the data if there are sufficient redundant copies available.

Persistency also allows the application to install a callback that will report any problems detected in any of the storages, even if the problem could be corrected because the redundancy was sufficient. This callback can be used in safety critical application, or when the application wants to monitor the health of the hardware.

**Recover Storage:** It is part of Redundancy Feature if integrity checks fail for Key-

RecoverKeyValueStorage/RecoverFileStorage/RecoverFile/RecoverKey APIs to recover the data based on best effort recovery mechanism. Upon invocation of Recover APIs, a valid Key-Value Storage/File Storage/file/key-value pair could be retrieved which might have lost some key-value pairs/files as it is a best effort

Value Storage or File Storage or file or key-value pair, user can use

2. Parse the FileStorage object from ara::core::Result

readwriteaccessor object

4. Perform the read operation

OpenFileReadWrite(kFileName);

<span id="page-21-0"></span>**6.4 Redundancy feature**

3. M out of N approach

1. CRC 2. Hashes

<span id="page-21-1"></span>recovery mechanism.

**6.5 Reset Storage**

kInitValueNotAvailableError when deployment

does not define an initial content for the Key-Value Pair/File.

SharedHandle<FileStorage> fs = std::move(fsRes).Value();

ara::core::Result<ara::core::String> = rwa->ReadLine();

Read the value in the buffer until default delimiter.

3. Invoke the OpenFileReadWrite() with the file name to get the

22 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

This feature resets a Key-Value Storage/File Storage/file/key-value pair to the initial state, containing only Keys/Files which were deployed from the manifest, with their

initial values and it will fail with a kResourceBusyError when the Key-Value Storage/FileStorage/File/Key-Value Pair is currently open/accessed and with a

-ResetPersistency(): Reset all Key-Value Storages and File Storages to the initial

-ResetKeyValueStorage(): Reset Key-Value Storage to the initial state with key-value

-ResetAllFiles(): Reset the whole File Storage, including all files from the deployed

-ResetKey(): Reset a single key-value pair to its initial content which was deployed

There are APIs which will perform the specific action (update/rollback/remove) on the

UpdatePersistency(Update all persistency file and key-value storages after a new

(RegisterApplicationDataUpdateCallback) that is called after the update of any Key-Value Storage and File Storage. This callback function will be called from the context

manifest was installed). An application may also register a callback function

of UpdatePersistency(), OpenKeyValueStorage(), or OpenFileStorage().

-ResetFile(): Reset a single file to its initial content which was deployed from the

state with key-value pairs deployed from manifest

<span id="page-22-0"></span>**6.6 Update and Removal of Persistent Data**

persistent data of the application based on the invocation of API

Reset APIs:

manifest

pairs deployed from manifest

content from manifest

from the manifest

23 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-23-0"></span>**7 Platform Health Management**

In the sense of a safe system, the integrator shall ensure that the applications are configured to be supervised by Platform Health Management are terminated before

triggering shut down of the Platform Health Management. Please refer to [3]

<span id="page-23-1"></span>**7.1 Shutdown functionality**

24 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-24-0"></span>**8 Update and Configuration Management**

Activate • Cancel • DeleteTransfer • Finish •

GetId •

GetSwProcessProgress • ProcessSwPackage • RevertProcessedSwPackages • Rollback •

TransferExit • TransferStart •

UCM can be configured to share a network port with other applications and does not

Most UCM methods have no or small parameters or return values that fit into an unsegmented SOMEIP message (~1300 byte payload) and can therefore be

and therefore need to be deployed via TCP or SOMEIP/TP. The following table

deployed via UDP. Some have however potentially large parameters or return values

**Method UDP SOMEIP/TP TCP**

GetHistory • •

GetSwClusterChangeInfo • • GetSwClusterDescription • • GetSwClusterInfo • • GetSwPackages • •

TransferData • •

A similar consideration can be done for the UCM master interface methods.

<span id="page-24-1"></span>**8.1 Port configuration**

<span id="page-24-2"></span>necessarily need a dedicated port.

shows the recommended deployments.

**8.2 Method deployments**

25 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

**Method UDP SOMEIP/TP TCP**

GetCampaignHistory • • GetSwClusterDescription • • GetSwClusterInfo • • GetSwPackageDescription • • GetSwPackages • •

SwPackageInventory • • TransferData • •

UCM needs to transfer potentially large amounts of data over the ara::com service

Non-trivial software packages exceed the segmantation size of a single SOMEIP message transmitted over UDP. UCM can set the maximum BlockSize that may be

However, this will lead to poor transfer performance because each block has to be

In case of SOMEIP/TP the integrator has to consider that a message loss will lead to the loss of the complete SOMEIP message. The following formula shows how to calculate the total probability of losing the segmented message SOMEIP/TP from the probability of a single UDP message loss UDP, the maximum transmission unit

MTUEth, the individual layers header sizes Header and the BlockSize. The individual loss probability is multiplicated by the number of messages sent to get the total loss probability. Note: For IPv6 the header size is 40 byte, so the denominator would be

used by the client so that the message will not be segemented (~1440 byte).

If the platform supports method calls via TCP or SOMEIP/TP segmentation the BlockSize setting can be increased to reduce protocol header overhead and move

acknowledged in the application context before sending the next block.

interface. The configuration of the TransferData method is crucial for the

AllowCampaign • CancelCampaign • DeleteTransfer • DriverApproval •

GetSwProcessProgress • GetSwTransferToUCMProgress • GetSwTransferToUCMMasterProgress • PublishSafetyState • ReportUnsupportedSafetyConditions •

TransferExit • TransferStart • TransferVehiclePackage • VehicleCheck •

<span id="page-25-0"></span>**8.3 Data transfer, message loss and block sizes**

performance of the data transmission.

the segmentation effort into lower layers.

1440 instead of 1460.

SOMEIP/TP = UDP ⌈

26 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

TransferID + BlockSize + BlockCounter MTUEth <sup>−</sup> HeaderIP <sup>−</sup> HeaderUDP <sup>−</sup> HeaderSOMEIP/TP⌉

8 + BlockSize + 8 <sup>1500</sup> <sup>−</sup> <sup>20</sup> <sup>−</sup> <sup>8</sup> <sup>−</sup> <sup>12</sup>⌉

16 + BlockSize <sup>1460</sup> ⌉

Loss of one UDP message causes loss of the complete

Segmentation in SOMEIP

SOMEIP message,

SOMEIP/TP = UDP ⌈

more resources compared to SOMEIP/TP.

~1400 byte, Segmentation in application layer

Limitations Max Blocksize

SOMEIP/TP = UDP ⌈

The following table shows a summary of pros and cons of the options.

In case of TCP, message loss is handled by its retransmission features, so loss of an individual TCP message does not break the SOMEIP message. The block size is virtually unlimited, so you could transfer the complete software package in a single TransferData call. In addition to this, the segmantation is handled in kernel space with highly optimized implementations. However, establishing the connection in a three-way handshake and keeping the connection context on both sides consumes

**UDP SOMEIP/TP TCP** Benefits Simple No handshake required Segmentation in

layer

27 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

AUTOSAR AP R22-11

kernel space

Handshake required

[1] Explanations of Adaptive Platform Design, AUTOSAR\_EXP\_PlatformDesign.pdf.

<span id="page-27-0"></span>**9 References**

[2] Specification of Execution Management,

AUTOSAR\_SWS\_ExecutionManagement.pdf. [3] Specification of Platform Health Management,

AUTOSAR\_SWS\_PlatformHealthManagement.pdf.

[4] Explanation of ara::com API, AUTOSAR\_EXP\_ARAComAPI.pdf.

28 of 28 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines