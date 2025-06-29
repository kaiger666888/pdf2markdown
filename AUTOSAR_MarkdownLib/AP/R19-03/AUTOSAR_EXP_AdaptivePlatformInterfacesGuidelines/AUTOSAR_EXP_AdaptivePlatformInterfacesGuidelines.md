Clause 4 revised to reflect the updated design on State

Management

Initial release

**Document Title** Guidelines for using Adaptive

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 929

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03 AUTOSAR

2018-10-31 18-10 AUTOSAR

Platform interfaces

1 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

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

2 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

<span id="page-3-0"></span>**1 Introduction to this document**

using Adaptive Platform Interfaces."

Refer to [Contents](#page-3-1) and [Prereads.](#page-3-2)

document; they will be added when it deems valid.

<span id="page-3-2"></span>will be listed or referenced from this guideline.

While SWS of FC is a specification for ARA interfaces, some of the interfaces require

specification, but some are indirect and having such information within each SWS bloats SWS hence making it difficult for readers to grasp the usage. Another

important perspective is that these guidelines are kind of requirement against AA to follow, but SWS of FC are specification requirements for FCs. Therefore, it does not fit well to have these contents in SWS, and this is the purpose of this "Guidelines for

The main contents of this document will be the guidelines for applications to follow as mentioned in the background above. Not necessarily all FCs will have contents in this

The contents are organized per relevant topic, but in general, this will be grouped by

provided in separate AUTOSAR AP documents. If this is the case, such documents

FC, each having its independent chapter. Also, note that the contents may be

This document is a supplementary document to the SWS of AP. Therefore, the

<span id="page-3-3"></span>AP document to be read is [1], which gives the architectural overview of AP.

**1.3 Relationship to other AUTOSAR specifications**

relevant SWS of the topic in these guidelines should be read in parallel. Also, the first

"guidelines" on how to use them. The guidelines are indeed related to the

<span id="page-3-1"></span>**1.1 Contents**

**1.2 Prereads**

4 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

Handling errors is a crucial topic for any software development. For safety-critical software, it is even more important, because lifes can depend on it. However, current

restrictions on the build toolchain, especially with regard to C++ exceptions. For ASIL

The Adaptive Platform introduces a concept that enables error handling without C++

From an application programmer's point of view, the central types implementing this

An instance of ara::core::ErrorCode represents a specific error condition within a software. It is similar to std::error\_code, but differs in significant aspects from

An ErrorCode always contains an enumeration value (type-erased into an integral type) and a reference to an *error domain*. The enumeration value describes the specific type of error, and the error domain reference defines the context where that error is applicable. Additional optional members are a user-defined message string

Class ara::core::Result follows the "ValueOrError" concept from the C++

proposal p0786 (see https://wg21.link/P0786). It either contains a value, or an error. Due to their templated nature, both value and error can be of any type. However, *ErrorType* is defaulted to ara::core::ErrorCode, and it is expected that this

Because the *ErrorType* is defaulted to ara::core::ErrorCode, most declarations

ara::core::Result<int> for a Result type that contains either an int variable,

ARA interfaces use ara::core::Result as return type for functions that can encounter recoverable errors. This type can be used to either generate a C++ exception from the object if the user chooses to use exceptions, or retrieve

This section guides you how to handle such Result objects returned from ARA interface in your application code, and also gives guidance on how to create new

standards for the development of safety-critical software places significant

applications, using C++ exceptions is usually not possible due to the lack of

exceptions support with ASIL-certified C++ compilers.

exceptions and defines a number of C++ data types to aid in this.

and a vendor-defined supplementary error description value.

of ara::core::Result only need to give the *ValueType*, e.g.

error information via observer methods without using exceptions.

Result objects within your own Adaptive Application.

assignment is kept throughout the Adaptive Platform.

concept are ara::core::ErrorCode and ara::core::Result.

<span id="page-4-0"></span>**2 Core Types**

<span id="page-4-1"></span>**2.1 Error handling**

<span id="page-4-2"></span>**2.1.1 ErrorCode**

<span id="page-4-3"></span>**2.1.2 Result**

or an ErrorCode.

it.

5 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

For creating a Result with an embedded *value*, there are constructors allowing implicit conversion from a *ValueType*. This makes defining a Result with a value

Returning a value from a function declared to return a Result is similarly

Putting an *error* inside a Result requires calling an explicit constructor, e.g.:

Alternatively, construction of Result objects is also possible with static member

These forms can be advantageous when *ValueType* or *ErrorType* are expensive to copy, because they allow in-place construction. For instance, returning a Result containing an instance of BigClass which is constructed with two constructor

For *ErrorType*, this also allows implicit construction of the ErrorCode instance,

With this form of construction, only one constructor call is performed, unlike the regular (unnamed) constructor call, where at least two constructor calls are

performed, because the pre-created value must then be copied or moved into the

MyEnum::some\_error, // ErrorCode enum value "this operation did not work", // custom error message 0x12345678 // support data value

Result<int> res1 = Result<int>::FromValue(42); Result<int> res2 = Result<int>::FromError(ec);

return Result<BigClass>::FromValue(a1, a2);

including a custom error message and/or a support data value:

**2.1.2.1 Creation of a Result**

Result<int> res1(42); Result<int> res2 = 42;

Result<int> myfunction()

Result<int> res2(ec);

functions, for instance:

ErrorCode ec = MyEnum::some\_error;

arguments "a1" and "a2" could look like this:

return Result<BigClass>::FromError(

quite straightforward:

straightforward:

return 42;

{

}

);

Result instance.

6 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

When trying to retrieve the value or error that is contained within a Result, one first has to consider which one of these (value or error) is actually available. In general,

When working without exceptions, the Result object is queried to check whether it

This code also works in a completely exception-free environment, including with a

When working with an exception-based workflow, the query code looks quite similar

Here, the Result object that is returned by some\_function() is immediately reduced to its *ValueType* (int) by calling its ValueOrThrow() member function. If the Result did, in fact, contain an ErrorCode, this would immediately throw an

Naturally, a try…catch block should be added at a suitable location in the code.

The two basic methods for retrieving the embedded value or error are called just as such: Result::Value() and Result::Error(). However, when calling any of these, one has to be certain that the Result object does indeed contain what is implied by calling one of these functions. In the previous section, this was done by first calling Result::HasValue(), and calling Value() or Error() depending on

A more convenient way of accessing the embedded value has already also been mentioned in the previous section: By calling Result::ValueOrThrow, no ifstatement is needed, and the invocation collapses into a single-line statement

this is not known, so one has to take care to handle both cases.

**2.1.2.2 Retrieving values and errors**

Result<int> some\_function() { … }

Result<int> res = some\_function();

ErrorCode const& ec = res.Error();

compiler that does not support exceptions at all.

Result<int> some\_function() { … }

int theValue = some\_function().ValueOrThrow();

(excluding the try…catch block, which might exist elsewhere).

exception type that corresponds to the embedded ErrorCode object.

int theValue = res.Value();

contains a value or an error:

if (res.HasValue()) {

to regular exception-based code:

**2.1.2.3 Advanced topics**

the outcome of that call.

} else {

}

7 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

Other convenience methods exist, for instance Result::ValueOr, which retrieves the value, if if exists, or takes a default value otherwise (i.e., in case of any error),

A generalization of Result::ValueOr is called Result::Resolve, which does not take a default value as argument, but a Callable, which is to create the default value on-

Result::ValueOr does not make much sense. However, it can be advantageous when the default value is expensive to create. By using Result::Resolve, the

.Bind([](String const& s) { return "'" + s + "'"); });

The first call to Result::Bind takes the int value contained in the Result object,

The second call to Result::Bind takes the incremented int value from the new Result object, converts it into a String, and returns a new Result<String>

The third and final call to Result::Bind takes the String object contained in the new Result object, adds quote characters to it, and returns a new Result object

If the Result does not contain a value, then none of these Callables are invoked, and the Result object is only type-converted, but retains the original ErrorCode.

can return either a *ValueType* directly (as shown above, and either the same *ValueType* as before, or a new, different *ValueType*), or a Result<ValueType>.

The Callables passed to Result::Bind must take a suitable type as parameter and

Another convenience method is Result::Bind, which allows to transform the contained value into another value, or even into another type. For instance:

.Bind([](int v){ return std::to\_string(v); })

adds one to it, puts that into a new Result object, and returns it.

.Resolve([](ErrorCode const& ec){ return 42; });

For this particular example, using Result::Resolve instead of

default value is only created when it is actually needed.

Result<String> res = some\_function() .Bind([](int v){ return v + 1; })

int res = some\_function().ValueOr(42);

int res = some\_function()

e.g.:

demand:

object with it.

with it.

8 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

<span id="page-8-0"></span>**3 Execution Management**

The Execution State characterizes the internal lifecycle of any Process. Each

Process needs to report changes in its Execution State to Execution Management, using the ExecutionClient::ReportExecutionState() interface (see [2]).

**Figure 3-1 Execution States**

Upon Process startup, Execution Management shall consider Process initialization complete when the state kRunning is reported (see [SWS\_EM\_01053]). Please note that Service Discovery can introduce nondeterministic delays and thus is

advised to be done after reporting kRunning state; thus, the Process may not have completed all its initialization when the kRunning state is reported by the Process.

In the case of a self-terminating Process, the Process shall initiate self-termination by

After reporting kTerminating, the Process is expected to save persistent data and

Execution Management supports a fully deterministic multithreaded execution of a Process, so processing a given set of input data always produces a consistent output

Expected use cases of the AUTOSAR Adaptive Platform where such determinism is required include redundant execution in a Software Lockstep framework for systems with high safety goals (up to ASIL D) and reuse of verified software. For more details

free all internally used resources. The Process indicates completion of the Terminating state by simply exiting (with an appropriate exit code). Execution

Management does not require an explicit notification of actual Process

within a bounded time, i.e. the behavior is reproducible.

Execution Management initiates Process termination by sending the SIGTERM signal to a Process. On reception of SIGTERM, the Process shall acknowledge the state change request by reporting kTerminating to Execution Management (see

reporting the kTerminating state to Execution Management (see

<span id="page-8-1"></span>**3.1 Execution State**

[SWS\_EM\_01070).

[SWS\_EM\_01071).

<span id="page-8-2"></span>termination by the process itself.

**3.2 Deterministic Execution**

see [2], section "Deterministic Execution".

9 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

A Process that can be executed fully deterministically must be designed,

conditions, deviating random numbers etc.

Full deterministic execution includes:

achieve Data Determinism.

support deterministic execution:

objects:

caused by other functions and calculations, sporadic unrelated events, race

computing resources, or uncoordinated access of data, potentially by multiple

such data will affect the result, which makes it non-deterministic.

Process (see subsection "Real-Time Resources" in [2]).

Control of a process-internal cycle by wait point API

implemented and integrated in a way such that it is independent of processor load

Non-deterministic behavior may arise from different reasons; for example insufficient

threads running on multiple processor cores. The order in which the threads access

 Time Determinism: The output of the calculation is always produced before a given deadline. The resource demands of the Process need to be described in a standardized way, so the integrator can assign sufficient resources to the

Data Determinism: Given the same input and internal state, the calculation

WaitForNextActivation() ([SWS\_EM\_01301]). The Process shall

init, run, terminate) of the Process, which must be prepared accordingly

([SWS\_EM\_01306]) which are processed in parallel or sequentially by the

stamps which don't change until the Process reaches its next wait point. API GetRandom() to provide random numbers ([SWS\_EM\_01308]). If used from within the worker pool, the random numbers are assigned to specific

To ensure deterministic behavior, only a "deterministic subset" of all available APIs

The Process is not allowed to create threads on its own by using normal

POSIX mechanisms or access any other POSIX APIs directly, to avoid the risk

GetNextActivationTime() ([SWS\_EM\_01311]) to provide activation time

([SWS\_EM\_01302], [SWS\_EM\_01303] and [SWS\_EM\_01304]).

([SWS\_EM\_01305]) for execution of a set of container elements

container elements to allow deterministic redundant execution.

may be used by the deterministic user Process, including the worker runnable

A blocking deterministic worker pool API RunWorkerPool()

same worker runnable object (i.e. application function). APIs GetActivationTime() ([SWS\_EM\_01310]) and

of inducing indeterministic behavior.

execute one cycle when the API returns and then call the API again to wait for the next activation. A return value of the API controls the internal lifecycle (e.g.

Execution Management} provides DeterministicClient library functions to

always produces the same output. The rest of this section will describe how to

10 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

 Only a "deterministic subset" of all available ara::com mechanisms are allowed to be used by the Process. A detailed list of such APIs and mechanisms will

No other ARA interfaces are allowed to be accessed by the user Process.

If the worker pool API RunWorkerPool() is used, the worker runnable object which processes the container elements, i.e. the jobs to be computed, needs to satisfy

The runnable object is not allowed to exchange any information while it is

Rationale: The runnable object instances can physically run in parallel or

 No locks and synchronization points except common joins for all workers by returning from RunWorkerPool() (e.g. no Semaphores/Mutexes, no

The worker pool cannot be used to process multiple different tasks in parallel. The use of multiple potentially different explicit functions (worker runnable objects) could add unnecessary complexity and can lead to extremely heterogeneous runtime

utilization, as each worker may have different computing time. This would complicate the planning of resource deployment, which is necessary for black-box integration.

Example of the implementation of Worker Pool Users, i.e. of a worker runnable

: public DeterministicClient::WorkerrunnableBase<myContainer::

Rationale: locking/blocking makes Process runtime in-deterministic. Workers are provided to increase utilization of runtime. If synchronization is needed, a

sequentially in any order. Timing between individual workers is not guaranteed. The Operating System is scheduling threads individually. Concurrent influencing of the same data will result in indeterminate results.

running, i.e. it doesn't access data which can be altered by other instances of

be provided at a later point in time.

o DeterministicClient o ExecutionClient

Only the following ara::exec interfaces may be used:

certain implementation rules to ensure Data Determinism:

the runnable object to avoid race conditions.

return from RunWorkerPool() is necessary.

DeterministicClient::WorkerThread& t)

uint64\_t random\_number = t.GetRandom();

locking/blocking).

object:

public:

{

}

};

{

class MyWorker1

value\_type, MyWorker1>

11 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

void worker\_runnable(myContainer::value\_type& container\_element,

// Get a unique and deterministic pseudo-random number}

Worker-thread object:

uint64\_t GetRandom();

{

};

...

class DeterministicClient::WorkerThread

// returns a deterministic pseudo-random number} // which is unique for each container element}

12 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

<span id="page-12-1"></span>**4.1 Interaction with AUTOSAR Adaptive (Platform) Applications**

State Management provides a set of 'Trigger' and 'Notifier' fields via ara::com. The SM essentially listens to the 'Triggers', and perform implementation‐specific state machine processing internally, and provides the effect to the 'Notifier' fields if there is

- Other Adaptive (Platform) Applications can be influenced in their behavior

Some of this functions are critical. Therefor the access to the Trigger fields has to be secured properly by Integrator via Identity and Access Management not to change

The internal states of State Management are propagated to the system through its provided 'Notifier' fields. The read access to these fields is less critical and so each Adaptive (Platform) Application can register to their events to be informed whenever

So each Adaptive (Platform) Application can carry out operation(s) (when needed)

any. The State Management also interacts with other FCs through the standard

- FunctionGroups can be requested to be set to a dedicated state

the internal state of State Management (and therefor the depending effects)

The following effects can be achieved by using this mechanism:

- (Partial) Networks can be requested to be de- / activated - The machine can be requested to be shutdown or restarted

- Project specific actions could be performed.

State Managements internal states change.

when the state of State Management changes.

<span id="page-12-0"></span>**4 State Management**

interface provided by them.

accidently.

<span id="page-12-2"></span>**4.1.1 Basic State Management functionality**

13 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

<span id="page-13-0"></span>**4.1.2 Advanced State Management functionality**

Application to support synchronized scenario:

Management has been met)

for the final state

previous operation

its operation.

Some use cases within AUTOSAR Adaptive require to support a synchronized

Adaptive (Platform) Applications which are involved into this low-power mode scenario are finally prepared for low-power (e.g. have persisted its information).

by State Manager via FindService and where State Manager can register to

These are the three things which have to be done by an Adaptive (Platform)

Therefor each Adaptive (Platform) Application which is required to support such a synchronized working mode has to provide a field via ara::com, which can be found

afterwards, to be informed when the Adaptive (Platform) Application has carried out

- Adaptive (Platform) Application shall register for the appropriate 'Trigger' field

- Adaptive (Platform) Application shall do whatever is required to be prepared

- Adaptive (Platform) Application shall write to its provided field the result of the

events of State Manager (to be informed when the condition in State

behavior in the states managed by State Management. One example might be a lowpower mode: State Management can only switch finally to a low-power state when all

14 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

To enable State Management to recognize that an Adaptive (Platform) Application

Adaptive (Platform) Application has to offer its field service as soon as possible AND it has to stop offering the service when the Adaptive (Platform) Application does not

The interface of an Adaptive (Platform) Application should follow the pattern for the

wants to be part of such a synchronized scenario it is necessary that the

want to be part of it any longer (e.g. Application is to be finished)

'TriggerOut' interface of State Management.

15 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -

[1] Explanations of Adaptive Platform Design, AUTOSAR\_EXP\_PlatformDesign.pdf.

<span id="page-15-0"></span>**5 References**

[2] Specification of Execution Management, AUTOSAR\_SWS\_StateManagement.pdf.

16 of 16 Document ID 929: AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines - AUTOSAR Confidential -