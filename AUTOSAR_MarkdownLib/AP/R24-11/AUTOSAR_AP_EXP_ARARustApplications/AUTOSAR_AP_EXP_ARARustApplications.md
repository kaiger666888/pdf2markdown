**Document Title** Explanation of ARA Applications in Rust

**Document Change History**

1 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1079

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Definition of terms and acronyms](#page-7-0) 8

[3 Related Documentation](#page-8-0) 9

[4 Rust language tutorials](#page-9-0) 10

[5 Tour of AUTOSAR with Rust](#page-16-0) 17

[6 In depth discussion](#page-24-0) 25

3 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

[6.1 Application linking](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.2 Foreign Function Interface types](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [6.3 Rust to C++](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.4 ara::com binding generation](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.4.1 Proxy code](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.4.1.1 C++ side](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.4.1.2 Rust side](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.4.2 Skeleton code](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.4.2.1 C++ side](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[5.1 AUTOSAR Rust API overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Finding the example code](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1 Generating the latest documentation](#page-17-0) . . . . . . . . . . . . . . . 18 [5.3 Minimal example](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.4 Writing a simple ara::com client](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 Implementing an ara::com service](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [5.6 Creating a new ErrorDomain](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[2.1 Acronyms and abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definition of terms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9

[4.1 Tool installation](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Which Advanced Rust concepts to know](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [4.2.1 Asynchronous Rust: futures, streams, tasks](#page-9-3) . . . . . . . . . . 10 4.2.1.1 Async [operations and executors](#page-10-0) . . . . . . . . . . . . 11 [4.2.1.2 The](#page-11-0) Future trait . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.3 Tasks](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.4 Main function usage](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [4.2.1.5 I/O operations](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1.6 Streams](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1.7 Synchronization](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Motivation](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Rust Binding Advantages](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Binding Methodology](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Layered architecture](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[6.4.2.2 Rust side](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[6.5 Application lifecycle](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.6 UML and Rust](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.6.1 Module](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.6.2 Struct](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.6.3 Enumeration](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.6.4 Type alias](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.6.5 Traits and impl blocks](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [6.6.6 Generics](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.7 Advanced concepts](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.7.1 Ownership](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.7.2 Structured concurrency](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . 35 [6.7.3 Detailed event handling](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36

[7 Recommend further readings](#page-38-0) 39

[A Appendix](#page-40-0) 41

4 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

[7.1 Recommended](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2 Outlook](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1 WebAssembly Interface Types](#page-39-0) . . . . . . . . . . . . . . . . . . 40

Formalized ownership based memory management, checked at compile time

Send and Sync restrict thread local and concurrent access, checked at compile time

Objects are moved by default, read-write interference is prevented across modules

Always checked at compile or runtime, unchecked access is verbose and requires

Multiple versions of the same dependency

in a single binary are possible

careful review

This document introduces the current proposal for a programmer's interface to write AUTOSAR Adaptive applications in the Rust programming language. This [API](#page-7-3) was

The target audience of this document is application developers who want to write Adaptive applications in the Rust programming language. Some level of familiarity with Adaptive AUTOSAR concepts and its C++ application programmer interface is

Challenges of C++ usage for automotive like memory management complexity, multithreading complexity, default copying semantics, absence of out-of-range detection motivate us to introduce AUTOSAR Adaptive Rust binding. Its purpose is to utilize Rust advantages for AUTOSAR Adaptive platform usage and potential future structural

Rust is a relatively recent programming language with modern tooling. It is convenient, fast-growing and understandable for C++ developers. It brings improvements in many areas that have traditionally been hard to manage in C++. Rust also has advanced compile time checking which can prevent whole categories of common but non-trivial

The introduction of Rust aims to address the following challenges with C++:

Association between critical sections and data by documentation, checked by runtime

No boundary check by default. Checking bounds is the more verbose variant.

Language design focus Speed and maximum flexibility Correctness with good enough speed

Object initialization Initialization checked by static analyzers Object initialization required by compiler Modules Introduced in C++20 Modules are a core language feature.

5

5 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

**Use cases C++ approach Rust approach**

<span id="page-4-0"></span>**1 Introduction**

assumed.

changes.

errors in code.

Data protection for multithreaded application

Out of range detection for array-like data type

<span id="page-4-2"></span>**1.2 Rust Binding Advantages**

Memory management Speed-optimized manual memory

Object semantics Objects are copied by default, aliasing

management

instrumentation

between pointers

<span id="page-4-1"></span>**1.1 Motivation**

created within the AUTOSAR Rust working group.

arguments

reviews

Pure C++ communication example

C++ to Rust communication example Rust to C++ communication example

Pure Rust communication example

cargo, rustfmt

Declarative and procedural types of macros. Enable introspection and variable number of

Compile time checks global correctness, unsafe code requires manual module-local

Single widely accepted solution: Clippy,

4

Despite availability of several Rust binding generators, we introduce manually implemented Rust bindings for AUTOSAR Adaptive APIs to provide community agreed and reviewed bindings, and also avoid inconsistency of automated data types conversion between languages. This approach may change in the future as Rust binding generators become more feature rich and production ready. In our Rust binding methodology, we would like to utilize the best of both worlds, top-down (package design drives implementation) design and bottom-up (interface implementation leads to usable packages structure) to introduce Rust bindings that will be easy to understand, fast to adapt to

> Radar app proxy Radar app skeleton Camera app skeleton Ultrasonic app proxy

> Lidar app proxy Lidar app skeleton Ultrasonic app skeleton Camera app proxy

**Figure 1.1: Current AUTOSAR-Rust communication diagram**

6 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

**Rust**

**APD (C++)**

Stackless co-routines co\_await since C++20 async since 2018

Type casting Implicit casting prevented by MISRA checks Only explicit type casting[1](#page-5-1)

management and build systems, code styles

manual review of global correctness

Macros Macros bypass syntax checks and have non-local effects

Code checking and review Static code checking with local reasoning,

and test harnesses

Ecosystem Variety of code checkers, dependency

new projects and minimize incorrect usage cases.

ara::com

ara::com adaption layer

<span id="page-5-1"></span><sup>1</sup>Error propagation will automatically convert the error type.

ara::com Rust wrapper

<span id="page-5-0"></span>**1.3 Binding Methodology**

Starting with a simple application, omitting ARXML generated code for now, we see that Rust application support needs numerous layers. The Rust API adapter can't directly talk to the AUTOSAR C++ API, because there is no common binary interoperability between Rust and C++ objects. A language independent binary interface, an [ABI](#page-7-4), is

tions, because the standardized binary interface for the language C is accessible from both C++ and Rust. The current implementation defines this interface on the Rust side

Please note that there exists no C code for this purpose, it merely uses the C compati-

**Rust Application**

POSIX PSE51 API Operating system **Table 1.1: Layers of the Rust binding**

Zooming in on the AUTOSAR specific part, it consists of application independent code and ARXML generated proxy and skeleton code. The middle columns contain three

**Rust Application** AUTOSAR Rust API App independent Rust adapter Proxy Rust adapter Skeleton Rust adapter ... Language independent binary interface (ABI) App independent ABI to C++ adapter Proxy ABI to C++ adapter Skeleton ABI to C++ adapter ... **AUTOSAR C++ API** AUTOSAR C++ stack Stack specific proxy code Stack specific skeleton code ...

**Table 1.2: Rust binding with ara::com**

<span id="page-6-1"></span><sup>2</sup>See the outlook section [7.2.1](#page-39-0) for a future option to define this interface for multiple languages at

7 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

separate files per skeleton or proxy which are generated from ARXML:

and uses cbindgen to generate C(++) headers used by the C++ adapter.

AUTOSAR Rust API AUTOSAR Rust adapter Language neutral binary interface (ABI) Language neutral to C++ adapter **AUTOSAR C++ API** AUTOSAR C++ stack

is to define this interface with C compatible data types and calling conven-

<span id="page-6-0"></span>**1.3.1 Layered architecture**

ble subset of Rust and C++ to interoperate.

needed.

once.

One option[2](#page-6-1)

AUTOSAR AP R24-11

Rust standard library

<span id="page-7-0"></span>**2 Definition of terms and acronyms**

<span id="page-7-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

I/O Input/Output

Note: [ABI](#page-7-4)[1](#page-7-5) and [API](#page-7-3)[2](#page-7-6) are easily confused.

**Terms: Description:** async asynchronous impl implementation

<span id="page-7-2"></span>**2.2 Definition of terms**

explanations in this document.

needed.

<span id="page-7-4"></span>ABI Application Binary Interface

MDG Model Driven Generation SDK Software Development Kit TDD Test Driven Development UML Unified Modeling Language

<span id="page-7-3"></span>APD Adaptive Platform Demonstrator API Application Programming Interface ARA AUTOSAR Adaptive (Platform) FFI Foreign Function Interface

<span id="page-7-7"></span>ANSSI Agence nationale de la sécurité des systèmes d'information

in the AUTOSAR glossary.

Acronyms and abbreviations which have a local scope and therefore are not contained

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Definition of terms which are not self-explaining and are needed to understand the

**Table 2.2: Definition of terms in the scope of this Document**

<span id="page-7-5"></span><sup>1</sup>An ABI is a low level representation defined for a specific platform to interact between binary mod-

If this API also maps to an ABI, an API definition can be sufficient to combine multiple languages. To communicate over a network a common binary representation of data beyond a specific ABI is

8 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

ules. These modules can be created from different programming languages.

<span id="page-7-6"></span><sup>2</sup>An API is a high level abstraction created for programmers.

<span id="page-8-0"></span>**3 Related Documentation**

High Assurance Rust standard [\[2\]](#page-40-2)

SAE International good practices [\[3\]](#page-40-3)

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

Qualified toolchain for Functional Safety and matching specification [\[4\]](#page-40-4)

9 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Programming rules for secure applications by [ANSSI](#page-7-7) [\[1\]](#page-40-1)

<span id="page-9-0"></span>**4 Rust language tutorials**

tutorials available on the Internet:

• A good free course [\[6\]](#page-40-6)

learning process.

<span id="page-9-1"></span>**4.1 Tool installation**

overview of its features.

code again.

• The Rust cheat sheet [\[9\]](#page-40-9)

enabled ARA SDK. See [5](#page-16-0) for the details.

<span id="page-9-2"></span>**4.2 Which Advanced Rust concepts to know**

advanced topic end users should be familiar with.

<span id="page-9-3"></span>**4.2.1 Asynchronous Rust: futures, streams, tasks**

pool, Rust's async is the equivalent to C++-20's co\_await.

• The official documentation [\[5\]](#page-40-5)

Rust is equivalent to co\_await in modern C++.

This chapter first introduces the Rust programming language and then the more recently standardized asynchronous Rust used for the AUTOSAR binding. Asynchronous

Rust is a complex multi-paradigm programming language. While it might take a while to learn it compared to Python or Swift, it pays off when designing large-scale projects with high stability and security requirements. There is a number of free books and

• C and C++ developers might find a lot of familiar concepts like manual memory management, RAII, destructors. They can read [\[7\]](#page-40-7) and [\[8\]](#page-40-8) to speed up the

We recommend using the version of the toolchain (rustc/cargo) included in the Rust-

The Rust binding to AUTOSAR Adaptive uses asynchronous programming to minimize the number of necessary threads and context switches. So Asynchronous Rust is an

The main source of information about asynchronous Rust is [\[10\]](#page-40-10). Here is a short

While the identically named C++ feature std::async is typically based on a thread

Using the AUTOSAR specific ara::core::Future::then extension to the C++ std::future already reduces context switches and is more efficient than a blocking method invocation, but also reduces readability by introducing nested callbacks. Coroutines, like co\_await and async Rust functions, can re-linearize this callback

10 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<span id="page-10-1"></span>**Figure 4.1: async function execution**

Diagram [4.1](#page-10-1) shows how the state machine represented in the Future data structure enables async functions remember their state. So in a way which maintains sourcecode readability, async automatically resumes execution at the last wait point across

Since its introduction to Rust in 2018 async became a commonly taught and used language feature. It also showed unique performance advantages in microcontroller environments (see [\[11\]](#page-40-11)), which looks promising in context of future AUTOSAR Classic

Rust supports asynchronous operations to allow time-consuming operations like I/O interactions (network, files) or procedures dependent on waiting for external events to perform without blocking program execution. Async operations rely on an executor, which polls asynchronous operation result to check if progress could be made or if the

There are four main Rust packages implementing async executors and features for

11 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

invocations of poll until the function finally returns a value.

<span id="page-10-0"></span>**4.2.1.1 Async operations and executors**

whole operation has finished.

async operations:

• *async-std*

• *tokio*

Rust bindings.

*tokio* and *async-std* are the most popular, general-purpose runtimes providing well developed tools for asynchronous and concurrent operations like Future bookkeep-

*tokio* seems to be more mature and stable. It also covers more features like select for concurrency, however *async-std* appears to be faster, so a choice between the two

*smol* is set of basic async packages made in a way to improve speed and space efficiency. It also supports essential async runtime features like task spawning, executor implementation and I/O handler, but its overall possibilities are more limited than e.g.

*embassy* is a bare metal abstraction layer providing features to perform asynchronous operations on bare metal embedded systems (typically lacking an operating system). Because embassy is very low-level, asynchronous I/O processes could be done in cooperation with hardware abstractions directly. For example, it has API for timers usage for queuing and sleep in async operations. It also could use interrupts as awakening mechanisms. Besides that embassy implements similar features as the

Since embassy is specified for bare metal systems, and *AUTOSAR Adaptive* is based

The Executor's polling entry point and indicator for the state of the asynchronous oper-

A Future represents an operation that may not have produced its value yet. This kind of "asynchronous value" makes it possible for a thread to continue doing useful work while it waits for the value to become available. The core method of Future, poll, attempts to resolve the Future into a final value. This method does not block if the value is not ready. Instead, the current operation is scheduled to be woken up when it's possible to make further progress by polling again. The context passed to the poll

method can provide a Waker, which is a handle for waking up the current task. <sup>1</sup> fn poll(self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output>

Poll::Ready(val) with the result val of this Future if it has finished successfully.

Futures alone are inert; they must be actively polled to make progress, meaning that each time the current operation is woken up, it should actively re-poll pending Futures

12 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

on POSIX API and abstraction, it will not be discussed further in this document.

ing, task scheduling, I/O operations and inter-task synchronization.

depends on importance of high performance.

rest of the runtimes: executor, task spawner etc.

Poll::Pending if the Future is not ready yet

<span id="page-11-0"></span>**4.2.1.2 The Future trait**

This function returns:

that it still has an interest in.

ation is a concept called a Future.

• *smol*

*tokio*.

• *embassy*

Example:

<sup>8</sup> async {

<sup>10</sup> x + 5

<span id="page-12-0"></span>**4.2.1.3 Tasks**

<sup>2</sup> //async closure

<sup>2</sup> //async closure

*Tokio* example:

<sup>3</sup> runtime.block(async {

<sup>4</sup> //asynchronous operations

<sup>1</sup> fn main() {

<sup>3</sup> });

or

<sup>3</sup> });

<sup>11</sup> } <sup>12</sup> }

4

<sup>3</sup> async fn foo() -> u8 { 5 }

<sup>7</sup> // 'Future<Output = u8>'.

<sup>1</sup> handler = tokio::spawn(async{

then get polled by the executor.

<span id="page-12-1"></span>**4.2.1.4 Main function usage**

<sup>1</sup> handler = async\_std::task::spawn(async{

<sup>9</sup> let x: u8 = foo().await;

<sup>5</sup> fn bar() -> impl Future<Output = u8> {

keyword) until it finishes and returns a result.

<sup>1</sup> // 'foo()' returns a type that implements 'Future<Output = u8>'.

Inside the async block, the Future for function foo will be polled (with the await

Inside an async executor we can spawn tasks, which are concurrent units of execution with their own context. Unlike threads, tasks are handled inside executor thread, where

Tasks have to be spawned in the context of an executor, and produce Futures which

The life-cycle of an asynchronous Rust application starts by first creating the async executor instance and having it run a top-level task to completion in a blocking manner. This top-level task can only complete when all of its arbitrarily nested sub-tasks have

13 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

also completed. The common way is to do this in the main function.

<sup>2</sup> let runtime = tokio::runtime::Runtime::new();

<sup>6</sup> // This 'async' block results in a type that implements

they are polled and managed (without creating/switching threads).

Spawning tasks is available for each listed packages, in similar manner:

<sup>2</sup> // 'foo().await' will result in a value of type 'u8'.

For convenience, we can use a macro to create an equivalent structure with simplified

Async allows for the continuation of program execution during time-consuming external

All async runtime packages implement functions to interact with I/O in a non-blocking

These packages also include features to simplify performing async read/write operations, especially when we have multiple connections assigned to multiple tasks, and all

A stream is an asynchronous series of values. It is the asynchronous equivalent to Rust's std::iter::Iterator and is represented by the Stream trait. Streams can

14 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<sup>5</sup> });

code:

<sup>1</sup> #[tokio::main] <sup>2</sup> async fn main() {

<sup>3</sup> //asynchronous operations

For example async accessing a file:

<sup>2</sup> async fn main() -> io::Result<()> {

<sup>3</sup> let mut f = File::open("foo.txt").await?;

of them could perform reads and/or writes in parallel.

<sup>2</sup> let (mut rd, mut wr) = io::split(socket);

<sup>6</sup> wr.write\_all(b"hello\r\n").await?; <sup>7</sup> wr.write\_all(b"world\r\n").await?;

<sup>2</sup> let n = rd.read(&mut buf).await?

<sup>4</sup> // Write data in the background

<sup>5</sup> tokio::spawn(async move {

and somewhere else:

<span id="page-13-1"></span>**4.2.1.6 Streams**

<sup>1</sup> let socket = TcpStream::connect("127.0.0.1:6142").await?;

<span id="page-13-0"></span>**4.2.1.5 I/O operations**

Similar declarations could be done for the other packages.

operations like network communication or file read/write.

<sup>6</sup> }

<sup>4</sup> }

way.

<sup>4</sup> }

3

<sup>8</sup> })?;

<sup>1</sup> loop {

<sup>3</sup> }

<sup>1</sup> #[tokio::main]

be iterated in async functions. They can also be transformed using adapters.

let mut stream = tokio\_stream::iter(&[1, 2, 3]);

while let Some(v) = stream.next().await {

tasks wait asynchronously for messages to pass.

let (tx, mut rx) = mpsc::channel(100);

tx.send(res).await.unwrap();

while let Some(res) = rx.recv().await {

println!("got = {}", res);

let res = some\_computation(i).await;

 async fn some\_computation(input: u32) -> String { format!("the result of computation {}", input)

use tokio\_stream::StreamExt;

<span id="page-14-0"></span>**4.2.1.7 Synchronization**

println!("GOT = {:?}", v);

 } }

channels).

Example:

 #[tokio::main] async fn main() {

 } });

 } }

 } 

use tokio::sync::mpsc;

 tokio::spawn(async move { for i in 0..10 {

 #[tokio::main] async fn main() {

Currently, the Rust programming language does not support async for loops. Instead, iterating streams is done using a while let loop paired with StreamExt::next().

All async runtime packages provide methods for asynchronous resource sharing and inter-task communication similar to multithreading features (async mutex guards and

Channel communication creates transmitter and receiver (producer and consumer) to exchange data between tasks. Channels can have a single producer and multiple consumers, multiple producers and a single consumer, or be broadcast. Receiver

15 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Mutexes could also be used for task synchronization. However, a locked async mu-

16 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

tex will yield context of the task and not block the thread.

 let data1 = Arc::new(Mutex::new(0)); let data2 = Arc::clone(&data1);

let mut lock = data2.lock().await;

let mut lock = data1.lock().await;

tokio::spawn(async move {

Example:

});

}

async fn main() {

\*lock += 1;

\*lock += 1;

<span id="page-16-0"></span>**5 Tour of AUTOSAR with Rust**

<span id="page-16-1"></span>**5.1 AUTOSAR Rust API overview**

creating a new ErrorDomain.

fusion sample applications.

• Execution Management

• Logging

• Communication

is explained in details.

scratch.

• Core Types: String, Result, etc.

<span id="page-16-2"></span>**5.2 Finding the example code**

This chapter explains the Adaptive Platform Rust binding for applications.

Section [5.1](#page-16-1) describes some higher level concepts of the API, section [5.2](#page-16-2) points to the existing examples and documentation, sections [5.3](#page-17-1) to [5.6](#page-22-0) guide through adaptive Rust application code, starting at the basic APIs, then introducing ara::com and finally

The Adaptive Platform Rust binding is an example of integrating Rust-based applications into Adaptive AUTOSAR ecosystem (APD in this particular case). It can be used to develop AUTOSAR applications in Rust, which could bring enhanced memory safety combined with high performance and modern high-level abstractions. It may prove especially useful when building data processing, network protocols, command line interfaces, security applications or virtually any long-running services with high requirements towards robustness, memory footprint, and availability. Also, it is possible to port existing ARA-based applications to Rust, as it was done with radar and

The Rust binding grants access to the most important parts of ARA API, such as:

The Rust API mostly resembles the existing the C++ counterpart while following Rust best practices. The resulting applications can communicate with other AUTOSAR services by means of ARA Communication API. In [5.2.1,](#page-17-0) API documentation generation

In the next sections, we will try to show how to build ARA Rust applications from

The AUTOSAR Adaptive Demonstrator examples have a rust subfolder. Within this folder there is the ara folder containing the Rust adapter for AUTOSAR Adaptive APIs, an examples folder containing several example applications and a UML folder contain-

17 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Other clusters could also be added in the future upon request.

ing styles for Enterprise Architect. Each of these Rust folders have C++ and

Rust libraries are typically documented within the source code similarly to doxygen tool for C++. To generate documentation for the ara package navigate to the ara

Here creating the documentation for dependencies is skipped and the generated doc-

First, let's install a Rust-enabled version AUTOSAR Adaptive SDK a.k.a. ARA SDK. Here we'll assume it's installed to the directory /opt/sdk. Next, we need to initialize

Also, there is an optional dependency on the clang-format that formats the C++ source code. If it is not installed, the generated C++ code will be left unformatted. It can be set up by means of the packet manager of the development machine. For

Executing cargo new project\_name will start a new Rust project. Let's name it

Here, core2-32-poky-linux is the target system root directory of a 32-bit Intel i686 version of the SDK. It will be different for other targets. You can identify it by looking up the SDKTARGETSYSROOT environment variable, e.g., echo \$SDKTARGETSYSROOT.

Within main ara::core::initialized gives you lifetime constrained access to logging (via the create\_logger method) and takes care of automatic initialization and

18 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<sup>6</sup> path = "/opt/sdk/sysroots/core2-32-poky-linux/usr/local/src/ara\_rust"

instance, Ubuntu users could use the following command:

deinitialization of the AUTOSAR Adaptive stack:

<sup>1</sup> fn main() -> ara::core::MainResult<()> {

<sup>2</sup> ara::core::initialized(|env| {

fusion\_test. Then, let's add the ara and log dependencies:

Rust sources built with CMake and cargo respectively. (cpp and src folders.)

<span id="page-17-0"></span>**5.2.1 Generating the latest documentation**

subfolder and run

<sup>1</sup> cargo doc --no-deps --open

<span id="page-17-1"></span>**5.3 Minimal example**

<sup>1</sup> source /opt/sdk/environment\*

<sup>1</sup> sudo apt install clang-format

the SDK by running:

<sup>1</sup> [dependencies] <sup>2</sup> log = "0.4.17"

<sup>3</sup> // ...

<sup>4</sup> [dependencies.ara] <sup>5</sup> version = "0.1.0"

3

umentation is opened in a web browser.

The ara package provides logging macros similar to the standard Rust logging facade with an additional logger target:. This gives access to switching between multiple

The method set\_default connects a logger to the normal Rust logging macros which

Reporting the state to the execution manager is supported via

The async equivalent to initialized is async\_main which enables await from within

Err(ara::core::rust::MainError::Terminated) => Ok(()), // not an

while async programs should use env.spawn and ara::core::sleep instead

ara::core::rust::sleep(Duration::from\_millis(400)).await;

Within blocking code, std::thread::spawn and std::thread::sleep work as usual:

19 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

ara::info!(target: self.logger, "Initializing Component...");

"Demonstrator Tutorial", LogLevel::Verbose))?;

ara::core::Environment::report\_execution\_state\_running call:

log::info!("Starting DemonstratorTutorialRust...");

match ara::core::async\_main(|env| async move {

Ok(())

loggers in the program.

don't require a target:

this main closure:

 // ... Ok(())

error r => r,

// ...

// ...

});

});

}) {

 } }

env.set\_default(env.create\_logger("Ttrl",

env.report\_execution\_state\_running();

fn main() -> ara::core::MainResult<()> {

let thread = std::thread::spawn(|| { // ...

let task = env.spawn(async move { // ...

cargo build will compile and link the program.

<span id="page-18-0"></span>For Rust Logging facade see the log crate at [\[12\]](#page-40-12)

std::thread::sleep(Duration::from\_millis(1000));

 })?; Ok(())

}

<span id="page-19-0"></span>**5.4 Writing a simple ara::com client**

<sup>2</sup> aragen-rs --app fusion -m RadarFusionMachine

fusion application:

<sup>1</sup> cd fusion\_gen <sup>2</sup> ./build.sh

<sup>1</sup> [dependencies] <sup>2</sup> futures = "0.3.21"

<sup>6</sup> [dependencies.ara] <sup>7</sup> version = "0.1.0"

<sup>8</sup> path = "fusion\_gen/ara"

subscribe to events and call methods.

Then we can search for the service:

<sup>2</sup> use fusion\_gen::radar\_proxy::Proxy;

<sup>4</sup> // and this is the service search code <sup>5</sup> let m\_proxy = Proxy::find\_service(

<sup>1</sup> // add this line at the top:

port\_specifier),

<sup>6</sup> env,

<sup>8</sup> ).await?;

The first step is to look up an instance specifier:

<sup>2</sup> ("fusion/fusion/radar\_RPort")?;

<sup>1</sup> let port\_specifier = ara::core::InstanceSpecifier::new

<sup>4</sup> ... 5

3

<sup>1</sup> cd path/to/fusion\_test

In order to communicate with other APD programs, an application is supposed to have ARXML configuration and be integrated into the APD machine configuration. In our case, the easiest option is to simply reuse the configuration of one of existing example applications. The SDK includes a tool called aragen-rs generating Rust projects out of ARA COM wrappers for a particular APD application. Let's generate one for the

This will create a new project fusion\_gen containing a Rust package and a C++/CMake shared library project wrapping the fusion service API. Let's build it:

After that, we will be able to link it to our example project. First, fusion\_gen and futures dependencies should be added to Cargo.toml. Also, [dependencies.ara]

Now we can implement the client code. To call methods and receive events from a service offered via the Communications framework ara::com, the first step is to connect to the service by means of the proxy code generated from ARXML, and then

Note the error forwarding to the calling function by the question mark operator.

20 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<sup>7</sup> ara::com::FindServiceParameter::InstanceSpecifier(

path should now point the symlink ara inside the fusion\_gen folder:

<sup>3</sup> fusion\_gen = { version = "0.1.0", path = "fusion\_gen" }

Here, we use an enum (variant) to select the type of search (here InstanceSpecifier). As finding the service might take a while, we pass control back to the executor by awaiting the result. The executor resumes the current task (there is no context switch: async tasks are implemented as state machines, purely in user space) once

the service is found.

<sup>8</sup> match result {

<sup>12</sup> Err(e) => {

3 4

<sup>11</sup> }

<sup>14</sup> } <sup>15</sup> }

3

<sup>8</sup> }

arrive.

<sup>1</sup> // add this line at the top:

<sup>1</sup> // add this line at the top: <sup>2</sup> use futures::stream::StreamExt;

or select on multiple next calls.

above for details):

<span id="page-20-0"></span>**5.5 Implementing an ara::com service**

Services react to method calls and send events.

Calling a method looks similar (second let):

<sup>5</sup> // this code invokes the proxy method Adjust

<sup>13</sup> log::error!("Adjust failed {e:?}");

<sup>6</sup> let pos = Position{ x: 1, y: 2, z: 3}; <sup>7</sup> let result = m\_proxy.Adjust(pos).await;

<sup>2</sup> use fusion\_gen::types::{radar::AdjustOutput, Position};

<sup>9</sup> Ok(AdjustOutput{success, effective\_position}) => {

<sup>10</sup> log::info!("Adjust result {success} {effective\_position:?}");

Events are best modeled as a stream (a.k.a. generator or async iterator):

<sup>4</sup> // add this code receiving a stream of parkingBrake events from Proxy <sup>5</sup> let mut brake\_subscription = m\_proxy.parkingBrakeEvent().subscribe(3)?;

<sup>7</sup> log::info!("ParkingBrakeEvent received: active={}", item.active);

<sup>6</sup> while let Some(item) = brake\_subscription.stream.next().await {

<sup>1</sup> let brake\_task = env.spawn(async move { /\* task code \*/ });

Here we choose a position, call the method, await the result and handle potential errors.

Here we subscribe to a buffer of up to three samples, then loop over the events as they

If you want to process multiple events you can either create separate tasks per event:

First, we'll need to create another Cargo project (see the previous sections) named radar\_test. Next, we need to generate a communication project (see the section

21 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

cd path/to/radar\_test

 cd radar\_gen ./build.sh

 [dependencies] log = "0.4.17"

...

 }; 

 } } 

}

async-trait = "0.1.56"

object implementing the skeleton trait:

radar::{AdjustOutput, CalibrateOutput},

struct RadarImp { /\* member variables \*/ }

 impl radar\_skeleton::RadarSkeleton for RadarImp { async fn Adjust(&self, target\_position: Position)

) -> ara::core::Result<CalibrateOutput> { todo!() }

let service = radar\_skeleton::create\_service(

async fn Echo(&self, text: ara::core::String) { todo!() }

22 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Self { /\* member variables \*/ }

-> ara::core::Result<AdjustOutput>

configuration: ara::core::String,

 use radar\_gen::radar\_skeleton; use async\_trait::async\_trait;

FusionVariant, Position,

use radar\_gen::types::{

impl RadarImp {

#[async\_trait]

{ todo!() }

&self,

Offer the service:

env,

async fn Calibrate(

variant: FusionVariant,

fn new() -> Self {

aragen-rs --app radar -m RadarFusionMachine

library interfacing the radar service API. Let's build it:

 radar\_gen = { version = "0.1.0", path = "radar\_gen" } ara = { version = "0.1.0", path = "radar\_gen/ara" }

This will create a new project radar\_gen containig a Rust package and a C++ shared

Having done that, we can link it to our example project. First, radar\_gen should be

Now we can start writing the service code. To implement methods, let's create an

added to Cargo.toml. Also, the path to ara package must be updated:

RadarImp::new,

event.active = true;

event.send().unwrap();

 use ara::c\_string\_ptr; use std::sync::Mutex; use ara::core::ErrorCode; use once\_cell::sync::Lazy;

NoInstanceFound,

.objectVector

)?

event

 } 

}

}

1234

 } }

fn id() -> u64 {

 } }

#[repr(i32)]

InstanceSpecifier::new("radar/radar/radar\_PPort")?,

let mut event = service.parkingBrakeEvent\_allocate().unwrap();

To send events, simply use the skeleton's matching methods:

.append(&mut vec![0x10, 0x20, 0x30, 42]);

<span id="page-22-0"></span>**5.6 Creating a new ErrorDomain**

used all across AUTOSAR Adaptive.

pub(crate) enum MyErrorDomain {

 type CodeType = MyErrorDomain; extern "C" fn name() -> \*const u8 { c\_string\_ptr!("MyErrorDomain")

#[derive(strum\_macros::FromRepr, Copy, Clone)]

impl ara::core::ErrorDomain for MyErrorDomain {

 extern "C" fn message(elem: i32) -> \*const u8 { match MyErrorDomain::from\_repr(elem) {

None => c\_string\_ptr!("unknown"),

 Some(MyErrorDomain::NoInstanceFound) => { c\_string\_ptr!("No Radar instance found")

// This number is assigned on a vehicle level

.offer\_service(radar\_skeleton::RadarSkeletonDefaultValues::default())?;

An ErrorDomain is a collection of error codes (usually in the form of an enum) offering conversion into human-readable text. To create an ErrorDomain, we require a unique domain identifier, which is typically centrally assigned during the vehicle design stage.

To turn an enum into an ErrorDomain, we simply implement the ErrorDomain trait for it. This makes it suitable for generating ErrorCode objects, which is the error type

23 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

30

39

<sup>34</sup> } <sup>35</sup> } 36

<sup>43</sup> } <sup>44</sup> }

<sup>33</sup> e as i32

register()));

and thus added as well.

<sup>40</sup> impl MyErrorDomain {

<sup>31</sup> impl From<MyErrorDomain> for i32 { <sup>32</sup> fn from(e: MyErrorDomain) -> Self {

<sup>37</sup> static INSTANCE: Lazy<Mutex<ara::core::rust::ErrorDomain<MyErrorDomain>>> = <sup>38</sup> Lazy::new(|| Mutex::new(ara::core::rust::ErrorDomain::<MyErrorDomain>::

Please note that to convert from an integer to enum, we rely on the strum-macros package's from\_repr method. Clone and Copy are natural properties of an integer

As the Interface expects a static C string, we rely on the c\_string\_ptr macro to create

The conversion from enum to integer is required by the default trait implementation, so we use once\_cell::sync::Lazy to easily register the static object once with C++.

24 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Then using this set of error codes in AUTOSAR Adaptive becomes as easy as

<sup>1</sup> return Err(MyErrorDomain::NoInstanceFound.make\_error\_code());

<sup>41</sup> pub(crate) fn make\_error\_code(&self) -> ErrorCode {

the return values of name and message at compile time.

<sup>42</sup> INSTANCE.lock().unwrap().make\_error\_code(self.clone())

This chapter briefly describes the internal adapter layers between the Rust application

Chapter [6.1](#page-24-1) describes why a C interface is needed, chapter [6.2](#page-24-2) describes the basic C interface types, chapter [6.3](#page-25-0) describes the logic of the Rust to C layer, chapter [6.4](#page-25-1) describes the ARMXL generated C interface, chapter [6.5](#page-28-0) discusses program start and termination, chapter [6.6](#page-28-1) discusses documenting Rust code with UML and chapter [6.7](#page-34-0)

Currently, Rust projects that interact with C++ can utilize the cxx package. However, in our case, it would be really complicated since we have 2 different C++ runtimes involved: Rust is LLVM based while ARA API is build with gcc. This creates an ABI incompatibility issue, which was sorted out by introducing a C API isolation layer in between. Consequently, Rust applications link to the C++ shared libraries: libara\_rust.so for general ARA API wrappers and application-specific \*\_gen.so ARA COM wrappers generated by the aragen-rs tool, see [6.4.](#page-25-1) The C++ code building is managed by CMake and is similar to C++ APD applications. Linking is done by

This section presents the C structures which are used by both Rust and C++ for interoperability. They are defined in Rust code and then exported to C headers by cbindgen.

Wrapping a C++ type requires understanding its lifetime. If it is a read-only reference

If a complex result of a function needs to be passed to Rust, a constant size object could be wrapped in a C struct and variable size objects need to be allocated on the

• ResultWrapper wraps the Result generic. It may contain either an ErrorCode or a Value, which has to be referenced from heap as the size is instantiation specific. If obj is nullptr, then the object contains an Error, i.e. HasValue() is false. There is a static dummy\_object used for ara::core::Result. If this object is created on the Rust side, the obj pointer will be invalid if nonzero and require correction before use (as the object is directly stored in the ResultWrapper). This works around the missing stable interface to the Pin objects on the stack.

25 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

to a long living object, just passing the const pointer to a Rust object will do.

• ErrorCode is of a constant size and typically part of Result

<span id="page-24-0"></span>**6 In depth discussion**

explains ownership, lifetime and event timing.

<span id="page-24-2"></span>**6.2 Foreign Function Interface types**

heap requiring a destructor to be called on Drop.

<span id="page-24-1"></span>**6.1 Application linking**

the SDK-provided linker.

and the C++ stack.

• VectorView gives read-only access to a vector reference, containing .data()

• VectorHandle (variable size) owns the elements contained; the C++ side uses

• OwnedSamplePtr is a family of types for sample pointer ownership. (Allocatee is

• Promise<> and PromiseBase wrap an ara::core::Promise object whose own-

• std::vector: due to the C++ binary interface incompatibility described in [6.1,](#page-24-1) the ara\_core\_Vector\_ functions provide access to it from Rust using the AU-

Callbacks offered towards C++ need to be qualified as extern "C". If you pass objects to the callback, Box::into\_raw is the most elegant way to send an object via a C

If the value and callback need to be used multiple times (e.g. event reception), the receiver/callback has to access the Box via pointer. Also, the surrounding infrastructure has to destroy the Box pointer after the last callback was made. For asynchronous

If the callback is known to happen exactly once (e.g. find\_service or method invocation), the callback can use Box::from\_raw to access it. It would have to free the allocated Box. For asynchronous waiting, oneshot channels provide a good solution.

Each AUTOSAR Adaptive application is described in the ARXML format being part of an AUTOSAR Machine. The Communication wrappers (a C++ library and a Rust package) are generated by the aragen-rs command line tool, which is part of the SDK. It reads the ARXML configuration of a specified machine and generates all necessary glue code for a particular application. The primary source of ARXML configuration is the current SDK, which must be initialized beforehand, see [5.3.](#page-17-1) It also supports external ARXML sources (i.e. not a part of the SDK) including the whole machine

It is recommended to place the generated project inside the folder of the application

26 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

waiting, mpsc channels and StreamExt::next() work well.

<span id="page-25-1"></span>**6.4 ara::com binding generation**

using it. An example of how to link it is provided in [5.4.](#page-19-0)

• StringView is an equivalent for character arrays

std::move to pass ownership to Rust.

and .size()

the skeleton variant)

TOSAR compiler

<span id="page-25-0"></span>**6.3 Rust to C++**

callback.

configurations.

ership is controlled by Rust

To get the function name, replace SVC with the name of a service, MTD with the name

• SVC\_proxy\_StartFindService\_ starts the search for a service; its arguments consist of the search parameters, a callback on changes to the list, and

• SVC\_proxy\_StopFindService stops a running service search (for FindSer-

• call\_MTD One function per method; arguments consist of proxy, the arguments

• subscribe\_EVT registers a callback passing ownership of the sample pointer

The service discovery function creates an oneshot channel, calls StartFindService with proper parameters, and waits on the channel. The callback will call StopFindService and send the discovered service to the waiting task via the channel.

A Proxy offers member functions for event access, field access/manipulation, and

An event is referenced via an Event structure which provides a subscribe method. Subscribing for an event creates an mpsc (MultiPublisherSingleConsumer) channel, which provides a Stream to read from. A callback is registered to forward received OwnedSamplePtrs to the channel. A subscription is kept alive by the handle object returned by a subscribe\_ call: dropping the object would automatically unsubscribe

A field is accessed via the accessor methods of the Field structure. Depending on the field specification, it can support setting, getting, and subscription to field updates.

27 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

of a method, EVT with the name of an event, and FLD with a field name.

The interface between the Rust and C++ side uses the following functions:

to the method, plus a callback on completion and user\_data

• unsubscribe\_EVT unregisters a registered event callback

<span id="page-26-0"></span>**6.4.1 Proxy code**

<span id="page-26-1"></span>**6.4.1.1 C++ side**

vice)

to Rust

<span id="page-26-2"></span>**6.4.1.2 Rust side**

method invocation.

the client code from the event.

opaque user data.

Generated for each proxy type.

• get\_FLD requests the value of FLD

• set\_FLD modifies the value of FLD

Similarly to events, field subscription produces a subscription handle unsubscribing the

For each skeleton, a class is generated on the C++ side. It calls the connected Rust

A method is simply invoked by calling the matching method of the Proxy.

The interface between the Rust and C++ side uses the following functions:

• make\_SVCImp creates the service instance from function pointers

• allocate\_EVT allocates an OwnedSamplePtr for data filling

• update\_FLD updates the field value and broadcasts it to clients.

• Promise\_set\_result return a value from a method call (fulfills the Promise)

• Promise\_retain moves the ownership of the return value Promise to Rust (the

Until Rust supports async functions on traits (the most wanted feature for async support) we need to use the async-trait package which leverages heap allocation to

The skeleton provides the callbacks to call the matching trait methods and a method to

The method callback will poll the async method once from the method handler context and if necessary (Pending) register the future with the executor. Please note that the self reference passed to the methods is constant, so if a method needs to modify state,

28 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

• register\_FLD\_getter registers a custom field getter.

• ProcessRequests runs the dispatch loop for the incoming method calls

client from the field updates upon dropping it.

callbacks, which then call into the trait.

• OfferService starts offering the service

• send\_EVT sends the prepared data.

method awaited to complete)

<span id="page-27-2"></span>**6.4.2.2 Rust side**

work around this limitation.

allocate sample pointers for an event.

• StopOfferService stops offering the service

• DestroyService destroys the service instance

<span id="page-27-0"></span>**6.4.2 Skeleton code**

<span id="page-27-1"></span>**6.4.2.1 C++ side**

it is bound to use internal mutability (e.g. via Mutex or RwLock). Otherwise, caching, aliasing, and async make a proof of non-interference very difficult even for a single

Since Rust futures are lazily evaluated, there is no easier way to postpone it to but require the copying of the arguments at the first await, thus the arguments are cloned and passed by value. Passing a reference would lead to unsoundness if the method implementation does not clone its input before the first await. Documenting this as a non-automatically checkable requirement on the function, which would void the benefits

Sample pointer allocation returns a handle offering access (Deref) to the elements

The APD application lifecycle is the same for Rust and C++ applications9: the program

The APD execution environment is created by either ara::core::initialized (synchronous code) or ara::core::async\_main (async code running the Rust ARA COM bindings). Once the application initialization is done, it should report with env.report\_execution\_state\_running call, see [5.3.](#page-17-1) Then an endless main loop

The implementation uses ctrl\_c package to support a graceful shutdown triggered by either SIGTERM or SIGINT signal. User code should .await on something so that the runtime could break the main loop on shutdown, e.g. ara::core::rust::sleep. Upon termination, ara::core::async\_main returns a special error type ara::core::rust::MainError::Terminated, which is a marker of normal program termination. Also, it gracefully stops all the async tasks launched by env.spawn, Proxy::spawn or OfferingService::spawn. They should also contain

UML stems from the object-oriented programming. While Rust supports some concepts of UML (e.g. trait is a UML interface; generics is a UML template), it also intro-

In this document, a subset of UML elements are used to describe the architecture. This appendix is a summary of elements mentioned in this document with their interpretation

29 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

is launched and shut down by the Execution Management service.

threaded case.

of Rust over C++.

is usually entered.

and a send method consuming the handle.

<span id="page-28-0"></span>**6.5 Application lifecycle**

some .await to be interruptible.

duces new concepts such as the reference lifetime.

<span id="page-28-1"></span>**6.6 UML and Rust**

in Rust context.

To support the development of architecture pictures, an MDG technology of Enterprise Architect has been developed. It's included in the UML directory of the Rust example

Rust modules are represented by means of the class stereotype Module.

Functions and static variables can be represented as class operations and class at-

**Figure 6.1: Module**

Struct can be modeled using standard class element plus same stereotypes to express

**Figure 6.2: Struct and inherent implementation**

30 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

code.

tributes.

<span id="page-29-0"></span>**6.6.1 Module**

<sup>1</sup> // src/module1.rs

<sup>7</sup> fn private\_fun() {}

<sup>1</sup> // src/module2.rs <sup>2</sup> use crate::module1;

<span id="page-29-1"></span>**6.6.2 Struct**

Rust specific semantic.

<sup>3</sup> pub static STATIC\_VAR\_PUBLIC:u64=0; <sup>4</sup> static STATIC\_VAR\_PRIVATE:u64=1234;

<sup>6</sup> pub fn pub\_func<'a>(p:&'a u64) {}

2

5

Operations declared in the struct stereotype shall be interpreted as defined in

<sup>8</sup> pub async fn method1<'a> (&mut self, p1:u32,p2:&mut u32,p3: &'a u16)

Enumeration can be represented the same way as in C language, although in Rust,

**Figure 6.3: Enumeration**

Similarly to C typedefs, Rust type aliases are represented with dependency relation-

31 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

variants can contain data. In this case, the UML operations can be used.

an inherent implementation block.

<sup>6</sup> fn method2 (&self) {} <sup>7</sup> pub fn func1() {}

<sup>10</sup> extern "C" fn my\_extern\_func() {} <sup>11</sup> pub unsafe fn my\_unsafe\_func() {}

<sup>1</sup> struct MyStruct { <sup>2</sup> pub field : u32

<sup>5</sup> impl MyStruct {

<sup>9</sup> #[no\_mangle]

<span id="page-30-0"></span>**6.6.3 Enumeration**

<sup>1</sup> enum Enumeration1 {

<sup>3</sup> Variant2(String), <sup>4</sup> Variant3(u8,u8)

<span id="page-30-1"></span>**6.6.4 Type alias**

<sup>2</sup> Variant1,

<sup>5</sup> }

ship.

{}

<sup>3</sup> } 4

<sup>12</sup> }

**Figure 6.4: Type alias**

Trait can be considered an interface from the UML point of view. Rust doesn't have the concept of implementing types: there is an implementation block that associates

**Figure 6.5: Trait and implementation**

The previous picture could appear cumbersome just to indicate the location of impl blocks. Frequently, showing the location of impl block is not necessary, so a simpler representation is possible as shown in the below picture. The great advantages of

32 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<sup>1</sup> type TypeAlias = MyStruct2;

<span id="page-31-0"></span>**6.6.5 Traits and impl blocks**

<sup>1</sup> use crate::module1::MyStruct2;

<sup>7</sup> impl Trait1 for MyStruct2 {

2

<sup>5</sup> } 6

<sup>9</sup> }

<sup>3</sup> trait Trait1 { <sup>4</sup> fn func1();

<sup>8</sup> fn func1() {}

implementing type with associated items.

previous representation will become clear in [6.6.6](#page-32-0) chapter. The stereotyped real-

**Figure 6.6: Simplified representation of trait and implementation**

Rust generics are conceptually similar to C++ templates, therefore it is natural to rep-

In the images below, there is a simple example showing generics of a struct and a trait. The impl relationship means that there exists an implementation block

**Figure 6.7: Simple representation of generic trait and implementation**

33 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

resent Rust generics with the same UML representation.

that implements the trait for all possible types.

<span id="page-32-0"></span>**6.6.6 Generics**

<sup>1</sup> pub trait Trait1<T>

<sup>3</sup> T: Into<u64> + Copy,

<sup>5</sup> fn get\_val(&self) -> T;

<sup>8</sup> pub struct Struct1<'a, T>

<sup>2</sup> where

<sup>4</sup> {

<sup>6</sup> } 7

ization connector indicates that the semantic it is not exactly as in UML.

where

where

 } }

{

 } 

{

T: Send,

pub var1: &'a T,

\*self.var1

impl<'a, T> Trait1<T> for Struct1<'a, T>

separately from the trait and structure element.

implementation is in the trait module instead of the struct module.

When a more detailed representation is needed, the implementation can be placed

E.g. when additional trait bounds should be expressed or when the location of the

**Figure 6.8: Detailed representation of generic trait and implementation**

34 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

T: Send + Into<u64> + Copy,

fn get\_val(&self) -> T {

pub struct Struct1<'a, T>

pub var1: &'a T,

pub trait Trait2<T> {

T: Send + Display,

fn convert\_to(self) -> T;

fn convert\_to(self) -> String {

self.var1.to\_string()

impl<'a, T> Trait2<String> for Struct1<'a, T>

where

{

 } 

 } 

{

where

T: Send,

The representation may appear inconsistent compared to the type parameters. Rust lifetimes are syntactically represented as type parameters of generics and one can

• Lifetimes have very different semantic compared to type parameters of generics

Passing ownership of an object to a function is typically modelled in C++ by an rvalue reference (&&) on the callee side and std::move on the calling side. This added complexity makes this form of calling convention unpopular in C++ code, also because a

For Rust passing ownership is the default calling convention unless you explicitly borrow the argument, either mutably or constant, to the callee for a limited amount of time.

So, sending a complex object to a single receiver will prefer passing ownership, sending

Thus calling an ara::com method will consume the arguments, pass their ownership to the called method and return ownership of the result object to the caller. Publishing an event to the network stack will consume the argument, but subscribers only receive a

On the other hand, passing objects by value is likely an error for large objects, because it implicitly invokes the copy constructor. Thus, Rust requires an explicit .clone() until

Structured concurrency, limiting the lifetime of theads and tasks, is uncommon with the most popular asynchronous executor, tokio. Thus tokio requires 'static lifetime for futures. The smol executor permits shorter lifetimes down to matching its executor

It was a design decision to facilitate passing references to e.g. the ara environment, which represents the time span between Initialize and Deinitialize, proxy or

35 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

It has been decided to represent differently for the following reasons:

borrowing call (& or const &) creates less effort on the caller's side.

Typically, this borrowing ends once the called function returns.

the object is Copy (the equivalent to trivially copyable in C++).

an object to multiple receivers will use borrowing.

• Lifetimes are so widely used that pictures would become too complex

expect to represent them using UML template.

<span id="page-34-0"></span>**6.7 Advanced concepts**

<span id="page-34-1"></span>**6.7.1 Ownership**

shared reference.

object.

<span id="page-34-2"></span>**6.7.2 Structured concurrency**

<sup>18</sup> } <sup>19</sup> }

skeleton objects by allowing a shorter than static lifetime for each matching spawn

Send bounds are necessary for multithreaded execution and can be activated via the

The following graph illustrates how calling a method on a services traverses several layers of Rust and C++ code, with autogenerated application specific parts marked

The result is asynchronous, thus the control is given back to the executor until the result is announced via a callback from the C++ side and then passed via a channel to the

**Figure 6.9: Calling a Method**

Creating and offering a service are synchronous operations traversing many layers.

36 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

Rust and C++ provide to each other function tables of operation callbacks.

function.

with (gen).

suspended function.

send feature of the ara crate.

<span id="page-35-0"></span>**6.7.3 Detailed event handling**

**Figure 6.10: Creating a service**

Invoking a method from the stack side calls into an asynchronous trait function implemented by the skeleton object. If the call directly returns a value, it is passed back to

**Figure 6.11: Fast method invocation**

Please note that the async function feature of the Rust programming language will hide the poll function and its results Ready(X) and Pending from the application programmer. Pin and Waker are also implicitly added by the async/await syntactic

If the invoked method depends on an external event or method invocation, it internally returns Pending, this requires moving the promise to the heap and registering a new

If the method is not ready when unconditionally invoked next time by the executor, it

Then the signal wakes up the task fulfilling the promise, which then sends the result

37 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

will register a waking signal and return control to the executor.

the caller and no asynchronous task is created.

sugar.

task with the executor.

via the ara::com stack on the C++ side.

**Figure 6.12: Slow method invocation**

38 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<span id="page-38-0"></span>**7 Recommend further readings**

Profiling method on Linux - profiling chapter of [\[14\]](#page-40-14)

Rust standard formatter, shipped with the compiler - [\[15\]](#page-40-15)

Rust language Lint tool for static analysis of code [\[16\]](#page-40-16)

**Performance measurement, finding most used parts of code, profiling:** Performance measurement package for Rust - criterion crate at [\[12\]](#page-40-12)

Unit test coverage and extension tool - cargo-llvm-cov crate at [\[17\]](#page-40-17)

Crate for testing potential concurrency errors - loom crate at [\[17\]](#page-40-17)

Dependencies trustworthiness checker - cargo-crev crate at [\[17\]](#page-40-17)

Dependencies trustworthiness checker - cargo-vet crate at [\[17\]](#page-40-17)

Runtime tester of possible bugs which language compiler could miss or ignore -

Checker for included in project cargo versions and known vulnerabilities - cargo-

The infrastructure for asynchronous Rust, or more generally user space task management and user space I/O, is currently seeing a lot of innovation. io\_uring changes currently form a large part of Linux kernel innovations and user space libraries are

39 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<span id="page-38-1"></span>**7.1 Recommended**

**Ide for Rust language:**

IDE for i.e. VS Code, Vim - [\[13\]](#page-40-13)

**Rust coding style formatter:**

**Static analyzer:**

[\[18\]](#page-41-0)

**Runtime test tools:**

**Build checkers:**

<span id="page-38-2"></span>**7.2 Outlook**

extended to support these APIs.

checkmate crate at [\[17\]](#page-40-17)

Since async became part of the Rust language in 2018 the most widespread async infrastructure, tokio has gone a long way to its current stable form. C++20 brought co\_await, which is the exact C++ equivalent of Rust's async. But async function in traits are still missing from the Rust core language (requiring runtime memory allocation via async-trait as a workaround) and there is no equivalent for thread scopes.

As nano-coroutines offer significant advantage to model network protocols and I/O drivers for microcontrollers, Rust's async (e.g. embassy project) and co\_await will see more adoption in resource constrained small embedded systems. Thus, introducing this future technology in the Rust binding for AUTOSAR Adaptive paves the road for its use in a future AUTOSAR Classic binding. Furthermore, existing async network protocol libraries (e.g. for SOME/IP) facilitate the creation of future fully Rust and async frameworks which support the necessary subset of an AUTOSAR stack for

The increasing support for functional programming introduced by Rust compared to C will speed up the adoption of higher order abstractions into the embedded software industry, helping to cut down code maintenance costs due to better readability and increased automated checking. This is especially true for object lifetimes and ownership across library boundaries, as currently there is no widely adopted and machine verifiable lifetime notation for C and C++ and this leads to higher programming efforts and

Rust is currently fashionable for formal proofs of program correctness, facilitated by its increased guarantees for memory insulation or freedom from interference and the much stricter aliasing rules. As guidelines for Rust in functional safety get created and more and more automated verification tools are worked on, Rust is well positioned for

Wrapping a function like FindService which returns a Result<Vector<InstanceId>> in a C interface is error-prone, because C doesn't support any generic or templated types, neither does it provide a standardized way to forward ownership of heap allocated data

Over the past three years, the component model working group of the WebAssembly standard committee created a language neutral binary interface description which directly supports Result, Vector (called list<> there) and object handles (resources).

Since this directly adds support for a multitude of languages, including Rust, Python, Go, JavaScript, C++ and Kotlin, a future version of the AUTOSAR Rust binding will

This will also enable low-cost sub-application-sized modules, often called microservices, and creating stacks in other languages which then also support the C++

40 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

interoperability.

safety critical systems.

structures to called functions.

<span id="page-39-0"></span>**7.2.1 WebAssembly Interface Types**

define and migrate to this language neutral layer.

API by a shared implementation written in C++.

bugs.

<span id="page-40-0"></span>**A Appendix**

[tions-with-rust/](https://www.ssi.gouv.fr/en/guide/programming-rules-to-develop-secure-applications-with-rust/)

Related Systems

<span id="page-40-6"></span>[6] Comprehensive Rust

<span id="page-40-9"></span>[9] Rust Cheat Sheet <https://cheats.rs/>

<span id="page-40-12"></span>[12] Crate documentations <https://docs.rs/>

<span id="page-40-13"></span>[13] Rust analyzer

<span id="page-40-15"></span>[15] Format Rust code

<https://crates.io/>

<span id="page-40-16"></span>[16] Clippy rules

<span id="page-40-5"></span>[5] Learn Rust

<https://highassurance.rs/>

<span id="page-40-4"></span>[4] Ferrocene Language Specification <https://spec.ferrocene.dev/>

<https://doc.rust-lang.org/learn/>

<span id="page-40-7"></span>[7] Rust for the Polyglot Programmer

<https://github.com/nrc/r4cppp>

<span id="page-40-10"></span>[10] Asynchronous programmming in Rust <https://rust-lang.github.io/async-book/>

<span id="page-40-11"></span>[11] Async Rust vs RTOS showdown!

<https://rust-analyzer.github.io/>

<https://github.com/rust-lang/rustfmt>

<span id="page-40-17"></span>[17] The Rust community's crate registry

<https://rust-lang.github.io/rust-clippy/master/>

<span id="page-40-14"></span>[14] Rust SIMD Performance Guide

<span id="page-40-8"></span>[8] Rust for C++ Programmers

<https://google.github.io/comprehensive-rust/>

<span id="page-40-1"></span>[1] Programming rules to develop secure applications with Rust

<span id="page-40-2"></span>[2] High Assurance Rust, Developing Secure and Robust Software

[https://www.ssi.gouv.fr/en/guide/programming-rules-to-develop-secure-applica-](https://www.ssi.gouv.fr/en/guide/programming-rules-to-develop-secure-applications-with-rust/)

<span id="page-40-3"></span>[3] SAE JA1020 – Recommendations for the Rust Programming Language in Safety-

[https://www.chiark.greenend.org.uk/\~ianmdlvl/rust-polyglot/index.html](https://www.chiark.greenend.org.uk/~ianmdlvl/rust-polyglot/index.html)

<https://tweedegolf.nl/en/blog/65/async-rust-vs-rtos-showdown>

41 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

[https://rust-lang.github.io/packed\\\_simd/perf-guide/](https://rust-lang.github.io/packed_simd/perf-guide/)

<span id="page-41-0"></span>[18] MIRI - An interpreter for Rust's mid-level intermediate representation

42 of 42 Document ID 1079: AUTOSAR\_AP\_EXP\_ARARustApplications

<https://github.com/rust-lang/miri>