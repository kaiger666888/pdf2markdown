hardware accelerators

• Initial release

**Document Title** Explanation of Safe API for

**Document Change History**

1 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1086

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Definition of terms and acronyms](#page-6-0) 7

[3 Related Documentation](#page-7-0) 8

[4 API Design Visions and Guidelines](#page-8-0) 9

[5 Detailed API description](#page-14-0) 15

[6 Explanation and examples for Application developers](#page-22-0) 23

[7 Safety Approach Explanation for Application developers](#page-31-0) 32

3 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

[7.1 API Safety explanation](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[6.1 Base scenario example](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.1.1 Code executed on the Host](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [6.1.2 Code executed on the Device](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [6.2 Accessors management](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.3 Device management approaches](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [6.4 Error handling](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.5 Device state monitoring](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[5.1 Safe HWA API architecture](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 Queue class](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 Event class](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 Buffer class](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.5 Accessor class](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.6 Range class](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.7 Id class](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.8 Device class](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.9 Device monitor class](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.10 Task handler class](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.11 Platform class](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Scope](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Acronyms and abbreviations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Definition of terms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8

[4.1 The approach](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 The goals of API design](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Functional breakdown](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3.1 Data storage and management](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [4.3.2 Tasks execution](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3.3 Device management and monitoring](#page-11-1) . . . . . . . . . . . . . . . 12 [4.3.4 Runtime configuration](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.4 Interaction with AP application](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.2 Safe HWA API utilization rules](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3 Additional Safety concerns - Error handling](#page-32-0) . . . . . . . . . . . . . . . . 33

[A Appendix](#page-33-0) 34

4 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

This document summarizes the motivation, objective and make recommendations for usage of "Safe API for hardware accelerators". A short name can be used: "Safe HWA API". Strategic goal is to make Safe HWA API as built-in functionality into AUTOSAR

Safe HWA API is a concept which provides possibility to utilize platform available hardware accelerators for high performance computing independently of hardware pres-

Safe HWA API concept is only defining the API and providing requirements for it. The actual Safe HWA API implementation and integration of all needed libraries will be the

The main goal of Safe HWA API is to enable parallel heterogeneous programming (general information can be found here [\[1\]](#page-7-2)) in a convenient and efficient way using a standardized C++ based API. Mentioned can leverage diverse processors to utilize all available hardware for solving the issue of high-performance computing. Also, the current concept was developed with respect to ISO-26262, part 6, which will increase reliability of Automotive software developed for high performance computing. The safety for hardware, vendor's implementation and underlying technology libraries are also highly demanded but is out of scope of the current concept. Especially parallel heterogeneous programming will be actual for AD/ADAS development domain, which

Safe HWA API will allow application developers to delegate the computation of specific tasks to the most suitable hardware (e.g. GPU, FPGA etc.). There are two options

Also, there are convenient methods for tasks ordering and synchronization. The choice of particular backend implementation, which supports different hardware, will not affect

Scope of current document is to introduce Safe HWA API, describe main approaches

5 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

• Choose particular hardware accelerator for task execution in runtime

• Use precompiled kernel function for specific hardware accelerator

ence physically or in a virtualized form (e.g., hypervisor virtualization)

<span id="page-4-0"></span>**1 Introduction**

Adaptive platform.

<span id="page-4-1"></span>**1.1 Objectives**

responsibility of the AP Platform Vendor.

is a strategic goal for AUTOSAR Adaptive.

to use it efficiently by application developers.

**NOTE**

available:

client code.

<span id="page-4-2"></span>**1.2 Scope**

In this document we will go through Safe HWA API architecture and explain main functionality. We will examine coding examples that provide the reader with a deeper un-

6 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

derstanding of how to use Safe HWA API in practice.

<span id="page-6-0"></span>**2 Definition of terms and acronyms**

<span id="page-6-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-6-2"></span>**2.2 Definition of terms**

explanations in this document.

**Terms: Description:**

in the [\[2\]](#page-7-3).

Acronyms and abbreviations which have a local scope and therefore are not contained

SYCL A C++ based high-level heterogeneous programming model to improve

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Definition of terms which are not self-explaining and are needed to understand the

Device A Device is one of the available hardware accelerators e.g. GPU, FPGA, DSP

Single-source programming model This model allows the kernel code to be embedded in the host code, meaning the

**Table 2.2: Definition of terms in the scope of this Document**

7 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

host & kernel code in same language in same translation unit.

Host A Host Device is native computation unit of the ECU. Usually it is a CPU

computations.

hardware.

Kernel A function that is executed on a device

programming productivity on various hardware accelerators.

etc., typically a non-cpu ones, but the CPU also can be considered as Device for

<span id="page-7-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-5"></span>[4] Specification of Manifest

<span id="page-7-3"></span>[2] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_AP\_EXP\_ParallelProcessingGuidelines

<span id="page-7-4"></span>[3] Guidelines for using Adaptive Platform interfaces AUTOSAR\_AP\_EXP\_InterfacesGuidelines

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-7-6"></span>[5] List of Adaptive Platform Functional Clusters AUTOSAR\_AP\_TR\_FunctionalClusterList

<span id="page-7-7"></span>[6] Specification of Platform Health Management

AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR\_FO\_ASWS\_HealthMonitoring

AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-7-9"></span>[8] Specification of Execution Management

<span id="page-7-8"></span>[7] Specification of State Management

<span id="page-7-10"></span>[9] Specification of Health Monitoring

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-7-2"></span>[1] Design guidelines for using parallel processing technologies on Adaptive Platform

8 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<span id="page-8-0"></span>**4 API Design Visions and Guidelines**

• Safe HWA API - specifies set of functions needed for:

**–** performing tasks on hardware accelerators

**–** performing tasks execution and hardware accelerator state monitoring to provide necessary information to make the appropriate safety measures.

• Vendor implementation - contains actual implementation of Safe HWA API. ISO26262, part 6 should be considered. Generally a vendor implementation can be considered as a wrapper over one or more libraries in order to provide needed

• Libraries integration - integration of all needed libraries to provide functionality specified in the Safe HWA API. The libraries should implemented according to

The major part of the Safe HWA API can be implemented based on SYCL 2020 stan-

9 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

dard but a vendor can choose any suitable underlying technology.

The general approach is shown on the following figure:

Generally the approach assumes three parts:

<span id="page-8-1"></span>**4.1 The approach**

functionality.

**NOTE**

ISO26262, part 6.

**Figure 4.1: General approach**

The goal of the API design was to have it as lean as possible. Meaning, that it should only provide the basic set of functionality needed to satisfy the required AUTOSAR Adaptive use-cases like high performance computation for lidar point cloud processing (usually LiDAR can produce 100-300K points for a single Point cloud), sensors fusion, filtering, transforming and other heavy algorithms which can be executed in parallel.

All this could be easily built on top of the open SYCL 2020 Standard API created by Khronos group but it needs to be standardized to support typical collaboration models

The second goal for the API design was to have it high-level as much as possible considering re-use of the development approach in AUTOSAR Adaptive platform - so,

The third goal is to standardize the approach considering used rules and requirements

10 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<span id="page-9-0"></span>**4.2 The goals of API design**

and portability in AUTOSAR Adaptive.

for the safety in AUTOSAR Adaptive.

we base it on C++ language.

One of the central design points was (as already stated in the introduction) to support ease of the development, having high-level standardized approach considering safety goals. So, you will see in the later chapters, that the application developer, when using Safe HWA API, needs to know modern C++ only, without mandatory knowledges of

The additional functionality provided by the API like hardware monitoring will require utilization of existing monitoring tools provided by the Adaptive platform or integra-

• Will be exception free (named constructors C++ idiom with ara::core::Re-

• Will have configuration capabilities to limit hardware resources usage according

• Will provide additional control of library methods calls which try to use more hard-

These groups are similar for most of the HWA frameworks with small deviations so Safe HWA API will reuse existed experience of HWA frameworks functional distribution. Next

Since main use-case for HWA usage is efficient computation over big sets of data or multiple small sets of data using parallel computing paradigm, Safe HWA API has to provide convenient mechanism for data read/write access on both HWA and host ECU.

For these purposes Safe HWA API has Buffer class which manages data storage and shared access from host ECU and HWA. But at the same point Buffer doesn't have

11 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

tion/utilization of 3rd party libraries, considering safety goals as well.

• Will have methods for hardware availability monitoring.

ware resources than allowed by hardware configuration

Functionality of Safe HWA API can be split into 4 groups:

chapters will describe these groups and classes used for it.

• Use safe AUTOSAR defined datatypes (e.g. ara::core::Vector).

to safety needs of exact system using particular machine manifest.

deep low-level hardware specifics.

<span id="page-10-0"></span>**4.3 Functional breakdown**

• Tasks execution

• Runtime configuration

• Data storage and management

<span id="page-10-1"></span>**4.3.1 Data storage and management**

• Devices management and monitoring

The API is designed following the next rules:

sult return values will be used [\[3\]](#page-7-4)).

methods for accessing and modifying stored data, for this goal Safe HWA API contains specific class Accessor. This functionality was moved to the separate class for more granular management of access from host ECU and HWA and preventing redundant

To make work with data stored inside of the Buffer more convenient, Safe HWA API introduces two additional classes - Range and Id, which will help to choose particular item within the Buffer or work with collection of items in Buffer. Also, Range can

Next step is to execute needed operations over the stored data. Main class for this part of functionality is Queue. Using Queue class, it's possible to submit tasks for execution on the HWA. After submitting the task to the Queue host application (regular AP application run on host ECU) will get object of Event class which will give possibility to order tasks in correct manner and block some tasks execution before other important

An important feature of task execution on the HWA is error handling. The thing is that tasks submitted to the HWA are executed asynchronously (which is good for better performance on host ECU), but error handling in this case also must be asynchronous. Therefore, mandatory parameter for Queue creation is AsyncErrorHandler, call-

Another important feature is the right choice of appropriate HWA for particular task

For convenient choice of concrete HWA for task execution, it's needed to have class representing appropriate HWA on the host ECU (let's not forget that we don't have an access to the HWA driver or some other low-level information). For this purpose, Safe HWA API has Device class which incapsulates actual HWA. Using of Device will give possibility to construct Queue for specific HWA and check some base characteristics of

Since we can't know which exact HWAs are available on the ECU on compile time it's important to have possibility to check available Devices in runtime and choose needed one. This functionality is incapsulated in Platform class, which will give possibility to

Another important part of functionality (especially in scope of safety) is the ability to check the status of Device - healthy / not healthy, highly loaded / not loaded etc. This information will give possibility for host application to perform preventive measures and

12 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

tasks will not be finished (will also block appropriate process on host ECU).

execution. This topic will be described in more detail in the next chapter.

data copying.

HWA.

get all available Devices.

<span id="page-11-0"></span>**4.3.2 Tasks execution**

be used to define desired size of the Buffer.

back which will be called when error occurs.

<span id="page-11-1"></span>**4.3.3 Device management and monitoring**

not run some tasks if determinism of task execution is not guaranteed. Safe HWA API

Important is to prevent not supported resource consumption by AP application. For these purposes capability of machine manifest will be extended with possibility to con-

Safe HWA API will have a number of entities to choose appropriate hardware accelerator, submit and execute tasks on it. There will be available an API for data allocation

AP applications can use Buffer to allocate memory and choose which Device to use for this allocation. Queue allows to submit multiple TaskHandlers to be executed on Device. Data allocated in Buffer can be accessible from Device (in order to operate

13 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

with it on hardware accelerator) if it's bound to the same Device as Queue.

has DeviceMonitor class which provides appropriate functionality.

figure HWA resources. Appropriate changes will be integrated to [\[4\]](#page-7-5).

<span id="page-12-0"></span>**4.3.4 Runtime configuration**

<span id="page-12-1"></span>**4.4 Interaction with AP application**

and processing on the selected device.

**Figure 4.2: High-level SW Architecture**

It's possible to track the state and explicitly manage the order of TaskHandlers execution inside of Queue using Event, which will be returned after task submit to Queue, if Queue was constructed as unordered. Otherwise tasks will be executed in order

14 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

which they were submitted.

In this chapter we will go through the Safe HWA API classes, the relations between them and the main methods of each class. It is worth to mention that here we will not show the full interface of each class because it would blow up the document signifi-

First of all lets go through API class diagram to understand the relations between dif-

**Figure 5.1: Class diagram**

Important to mention several architectural decisions relevant to all Safe HWA API

constructors - static Create() methods which are present in each class

plePtr to the object instead of object itself

• All constructors are private so it's possible to construct objects only using named

• Create() methods of classes which are owning data returns ara::com::Sam-

• Most of return values of methods in Safe HWA API are wrapped in ara::core:: Result which is described in [\[3\]](#page-7-4). So, it's possible check if operation was suc-

15 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<span id="page-14-0"></span>**5 Detailed API description**

<span id="page-14-1"></span>**5.1 Safe HWA API architecture**

ferent entities.

classes.

cessful

cantly. But we will make precise look at the API elements.

Safe HWA API requires new functional cluster and namespace, and it is assumed that it does exist. Temporary shortname SHWA is taken for the convenience before official

The Queue class is designed to collect and handle tasks sent to Device for execution. It's possible to construct ordered and unordered Queue using CreateOrdered() or

As we can see from previous code snippet, there is one mandatory parameter for all Queues - AsyncErrorHandler. Since part of the code will be executed asynchronously in runtime on the Device, it's not possible to handle all errors using ara:: core::Result return value. For such situations we need to set AsyncErrorHandler. Basically it's error handling function or functional object which will be called

Please keep in mind that AsyncErrorHandler can be called not immediately, it de-

It's also possible to construct both types of Queue for specific DeviceType or even for concrete Device. Let's view appropriate interfaces for ordered Queue only as the

16 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

**NOTE**

4

10

<sup>15</sup> }

**NOTE**

6

functional cluster introduction in [\[5\]](#page-7-6)

CreateUnordered() factory methods accordingly.

<sup>2</sup> std::function<void(ara::core::Vector<ara::shwa::Error>)>; <sup>3</sup> using AsyncErrorList = ara::core::Vector<ara::shwa::Error>;

<sup>7</sup> static ara::core::Result<ara::com::SamplePtr<Queue>> <sup>8</sup> CreateOrdered(const AsyncErrorHandler& errorHandler, <sup>9</sup> const PropertyList& propList = {}) noexcept

<sup>12</sup> static ara::core::Result<ara::com::SamplePtr<Queue>>

pends on scheduling features of particular Device.

interface for unordered Queue is absolutely the same.

<sup>2</sup> static ara::core::Result<ara::com::SamplePtr<Queue>> <sup>3</sup> CreateOrdered(const AsyncErrorHandler& errorHandler, <sup>4</sup> const DeviceSelector& deviceSelector,

<sup>7</sup> static ara::core::Result<ara::com::SamplePtr<Queue>> <sup>8</sup> CreateOrdered(const AsyncErrorHandler& errorHandler,

<sup>5</sup> const PropertyList& propList = {}) noexcept;

<sup>1</sup> template <typename DeviceSelector>

<sup>13</sup> CreateUnordered(const AsyncErrorHandler& errorHandler, <sup>14</sup> const PropertyList& propList = {}) noexcept

<span id="page-15-0"></span>**5.2 Queue class**

<sup>1</sup> using AsyncErrorHandler =

<sup>6</sup> // Create ordered Queue

<sup>11</sup> // Create unordered Queue

when such error occurs.

<sup>5</sup> class Queue final {

<sup>9</sup> const Device& device,

ECU through ara::com is not provided.

execution until task will be completed.

<sup>1</sup> static ara::core::Result<void>

<sup>4</sup> template <typename ProfilingInfo>

<sup>1</sup> template <typename Info>

<sup>1</sup> ara::core::Result<void> Wait() noexcept;

<sup>2</sup> ara::core::Result<Event> Submit(T task) noexcept

<sup>1</sup> queue->Submit([&](ara::shwa::TaskHandler& handler) {

by using Submit() method. <sup>1</sup> template <typename T>

TaskHandler as input.

<sup>2</sup> // Task code

<span id="page-16-0"></span>**5.3 Event class**

Events as an input.

3

<sup>3</sup> }

**NOTE**

<sup>10</sup> const PropertyList& propList = {}) noexcept;

Key Queue functionality is submitting tasks for execution on Device. It's being done

Submit() method expects functional objects (functor, lambda function etc.) with

It is important to mention that Queue can submit tasks only for accelerator device available on current ECU (physically or virtualized). Any transmitting task to another

For ordered Queue it's possible to manage tasks execution order using Eventss. By default tasks are executed in order they were submitted to the ordered Queue. For the unordered Queue tasks are executed in most efficient for Device order. In this case

An AP Application is not restricted to one Queue, so application developer can create

The Event class is designed to provide explicit control of tasks scheduling on Device which is available for ordered Queue. Submit() method of Queue class is returning Event object and it's possible to call Wait() method of Event to block AP Application

There is also static variation of Wait() method able to accept wait list(Vector) of

Event Object also provides opportunities to perform task execution monitoring and

17 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<sup>5</sup> ara::core::Result<ProfilingInfo> GetProfilingInfo() const noexcept;

performance usually better, but AP Application can't control task execution order.

several Queues with different tasks and Devices within one Application.

<sup>2</sup> Wait(const ara::core::Vector<Event>& eventList) noexcept;

profiling using GetInfo() and GetProfilingInfo() methods.

<sup>2</sup> ara::core::Result<Info> GetInfo() const noexcept;

Buffer class is designed to own data available on both - host (AP Application) and device (hardware accelerator, e.g. GPU). Buffer is a template class and have to be created with defined data type and buffer dimensions (max is 3-dimensional buffer).

Buffer doesn't have own methods to access hosted data. For accessing data inside

As was stated before, the Accessor class is designed to access data hosted by Buffer. Accessor has very tight relation to Buffer and provide three different ca-

• define the requirements to memory objects which determine the scheduling of

The Accessor provides access to the Buffer data in 3 modes - read-only, write-only

The Accessor can be created only with defined data type and dimensions like Buffer. In addition to it for Accessor need to be specified template parameters

18 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<sup>2</sup> typename AllocatorT = BufferAllocator<std::remove\_const\_t<T>>>

<sup>5</sup> static ara::core::Result<ara::com::SamplePtr<Buffer>> <sup>6</sup> Create(const Range<Dimensions>& bufferRange,

<sup>7</sup> const PropertyList& propList = {}) noexcept

<sup>9</sup> static ara::core::Result<ara::com::SamplePtr<Buffer>>

<sup>12</sup> const PropertyList& propList = {}) noexcept;

<sup>10</sup> Create(const Range<Dimensions>& bufferRange,

<span id="page-17-0"></span>**5.4 Buffer class**

<sup>3</sup> class Buffer final

<sup>14</sup> // other methods

<span id="page-17-1"></span>**5.5 Accessor class**

<sup>4</sup> {

8

13

15

<sup>16</sup> };

pabilities:

kernels

<sup>1</sup> enum class AccessMode

<sup>3</sup> read, // Read-only access. <sup>4</sup> write, // Write-only access.

for access mode and target device.

and read-write.

<sup>2</sup> {

<sup>6</sup> };

<sup>1</sup> template <typename T, int Dimensions = 1,

<sup>11</sup> AllocatorT allocator,

the Buffer, Accessor class is used.

• access to the data managed by a buffer

• access to local memory on a device

<sup>5</sup> read\_write // Read and write access.

<sup>1</sup> template <typename T, <sup>2</sup> int Dimensions = 1,

<sup>6</sup> class Accessor final

is created within the task.

native Set()/Get() methods.

<span id="page-18-0"></span>**5.6 Range class**

<sup>5</sup> DataT Get(Id<Dimensions> index);

<sup>3</sup> noexcept;

<sup>8</sup> // Accessor methods

<sup>7</sup> {

<sup>9</sup> };

4

2

4

<sup>3</sup> AccessMode AccessModeType = AccessMode::read, <sup>4</sup> Target AccessTargetType = Target::device,

<sup>1</sup> static ara::core::Result<ara::com::SamplePtr<Accessor>>

<sup>5</sup> static ara::core::Result<ara::com::SamplePtr<Accessor>>

<sup>7</sup> TaskHandler& handler) noexcept;

<sup>5</sup> typename AllocatorT = BufferAllocator<std::remove\_const\_t<DataT>>>

Since Accessor can act only in conjunction with Buffer so it has to be constructed with specified Buffer object. Also it's possible to specify TaskHandler if Accessor

<sup>2</sup> Create(const ara::com::SamplePtr<Buffer<T, Dimensions>>& bufferRef)

<sup>6</sup> Create(const ara::com::SamplePtr<Buffer<T, Dimensions>>& bufferRef,

Accessor objects must always be constructed in host code, either in command group scope or in application scope. Whether the constructor blocks waiting for data to synchronize depends on the type of accessor. Those accessors which provide access to data within a command do not block. Instead, these accessors define a requirement which influences the scheduling of the command. Those accessors which provide ac-

It is worth to note here that accessors can be created with different access modes and most accessors have an AccessMode template parameter, which specifies whether the accessor can read or write the underlying data. This information is used by the runtime when defining the requirements for the associated command, and it tells the runtime whether data needs to be transferred to or from a device before data can be accessed through the accessor. Accessors provide the runtime with information about how we plan to use the data in buffers, allowing it to correctly schedule data movement.

To access Buffer data Accessor overloads operator[] with Id as input. It gives access to particular element from Buffer. Also application developer can use alter-

The Range class is designed to define up to 3-dimensional range which is required for queues, buffers and accessors. The Range is a lightweight class needed to support

19 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

cess to data from host code do block until the data is available on the host.

<sup>1</sup> Reference<DataT> operator[](Id<Dimensions> index) const;

<sup>3</sup> void Set(Id<Dimensions> index, DataT value);

interfaces of other classes. For Buffer and Queue it can be used to define size of the Buffer or range of access to Buffer data. For Queue and TaskHandler it can be

Range have to be constructed with defined Dimensions. For this purpose it has

The Id class is designed to define particular item index within Range. It has very similar interface to Range interface, but semantically defines particular position inside

20 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

Dimensions template parameter and 3 variants of named constructor.

used to perform iteration within Buffer data.

template <int Dimensions = 1>

static ara::core::Result<Range>

 static ara::core::Result<Range> Create(std::size\_t dim0,

 static ara::core::Result<Range> Create(std::size\_t dim0, std::size\_t dim1,

template <int Dimensions = 1>

static ara::core::Result<Id>

 static ara::core::Result<Id> Create(std::size\_t dim0,

 static ara::core::Result<Id> Create(std::size\_t dim0, std::size\_t dim1,

Create(std::size\_t dim0) noexcept;

std::size\_t dim1) noexcept;

std::size\_t dim2) noexcept;

Id is actively used for iterations inside of the Buffer.

Create(std::size\_t dim0) noexcept;

std::size\_t dim1) noexcept;

std::size\_t dim2) noexcept;

class Range final

{

};

<span id="page-19-0"></span>**5.7 Id class**

class Id final

the Range.

{

};

The Device class is designed to represent a hardware accelerator device. It's needed

Device can be created with DeviceSelector argument, which will create Device

DeviceSelector marker which helps to specify correct device type. DeviceSelec-

In case of DefaultSelector usage, default Device will be used. Default Device

The DeviceMonitor class is designed for monitoring of current state of particular Device. It can help to understand if device is ready to perform more tasks and make correct decision for AP application. For this purposes DeviceMonitor has Cur-

It's also possible to trace device failures using DeviceFailure() and RuntimeEr-

21 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

to define particular computation unit choosen to execute tasks from Queue.

<sup>2</sup> static ara::core::Result<ara::com::SamplePtr<Device>> <sup>3</sup> Create(const DeviceSelector& deviceSelector) noexcept;

 class DefaultSelector: public DeviceSelector; class GpuSelector: public DeviceSelector; class CpuSelector: public DeviceSelector; class AcceleratorSelector: public DeviceSelector; class HostSelector: public DeviceSelector;

<sup>1</sup> ara::core::Result<bool> IsCpu() const noexcept; <sup>2</sup> ara::core::Result<bool> IsGpu() const noexcept;

tor is designed as stand-alone class hierarchy to improve type safety.

Also Device has methods to check nature of actual Device object.

<sup>3</sup> ara::core::Result<bool> IsAccelerator() const noexcept;

<span id="page-20-0"></span>**5.8 Device class**

<sup>1</sup> class DeviceSelector;

can be set in run parameters.

<span id="page-20-1"></span>**5.9 Device monitor class**

<sup>2</sup> const noexcept;

<sup>4</sup> const noexcept;

<sup>2</sup> const noexcept;

<sup>4</sup> const noexcept;

ror() methods.

rentLoad() and HealthStatus() methods.

<sup>1</sup> ara::core::Result<bool> DeviceFailure()

<sup>1</sup> ara::core::Result<DeviceLoadStatus> CurrentLoad()

<sup>3</sup> ara::core::Result<DeviceHealthStatus> HealthStatus()

<sup>3</sup> ara::core::Result<DeviceRuntimeError> RuntimeError()

2

entity for particular type of computation unit. <sup>1</sup> template <typename DeviceSelector>

The TaskHandler class is designed as class contains number of methods which can

TaskHandler can't be used outside of Queue::Submit() functionality, it's useful

The Platform class is designed to represent platform which contains a set of devices or host device. It's possible to get available on platform devices or check for host device

22 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

void ParallelFor(std::size\_t bufferSize, T cgf) noexcept;

handler.ParallelFor(bufferSize, [&](ara::shwa::Id<1> id) {

ara::core::Vector<ara::com::SamplePtr<Device>> GetDevices()

queue->Submit([&](ara::shwa::TaskHandler& handler) {

<span id="page-21-0"></span>**5.10 Task handler class**

void SingleTask(T cgf) noexcept;

be performed on Device. template <typename T>

template <typename T>

only inside submitted task.

// Accessing Buffer

<span id="page-21-1"></span>**5.11 Platform class**

next methods can be used.

ara::core::Result<bool> IsHost()

noexcept;

noexcept;

int random\_value = 0;

accessor.Value()->Set(id, random);

});

}

<span id="page-22-0"></span>**6 Explanation and examples for Application**

In this section we want to go through base scenario of Safe HWA API usage which will

**developers**

show main API components.

{

#include "ara/com/sample\_ptr.h"

 #include "ara/shwa/accessor.h" #include "ara/shwa/buffer.h" #include "ara/shwa/id.h" #include "ara/shwa/range.h"

#include "ara/shwa/queue.h"

using BufferDataT = int;

auto error\_handler =

// Creating queue

});

#include "ara/shwa/task\_handler.h"

// Creating async error handler

// Async error handling logic

 constexpr int bufferDimension(1); constexpr int bufferSize(4);

ara::core::Result<ara::com::SamplePtr<

::Create(range.Value());

// Submit some work to be done in Queue

// Creating buffer of 4 ints

ara::core::Result<

>>>

[&](ara::shwa::AsyncErrorList error\_list) {

// Creating one-dimentional range for 4 elements

 ara::core::Result<ara::com::SamplePtr<ara::shwa::Queue>> queue = ara::shwa::Queue::CreateOrdered(error\_handler);

 ara::core::Result<ara::shwa::Range<bufferDimension>> range = ara::shwa::Range<bufferDimension>::Create(bufferSize);

queue.Value()->Submit([&](ara::shwa::TaskHandler& handler) {

::Create(buffer.Value(), handler);

BufferDataT, bufferDimension, ara::shwa::AccessMode::read

23 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

 ara::shwa::Buffer<int, bufferDimension>>> buffer = ara::shwa::Buffer<BufferDataT, bufferDimension>

ara::com::SamplePtr<ara::shwa::Accessor<

 accessor = ara::shwa::Accessor< BufferDataT, bufferDimension, ara::shwa::AccessMode::read>

int main(int argc, char\* argv[])

<span id="page-22-1"></span>**6.1 Base scenario example**

handler.ParallelFor(bufferSize, [&](ara::shwa::Id<1> id) {

int index = id.Get(0);

handler.SingleTask([&]() {

id.Set(0, i);

<span id="page-23-0"></span>**6.1.1 Code executed on the Host**

handler to catch asynchronous errors. // Creating async error handler

// Async error handling logic

 constexpr int bufferDimension(1); constexpr int bufferSize(4);

ate with. And then creating Buffer itself.

using BufferDataT = int;

auto error\_handler =

// Creating queue

});

// ...

});

 } }); });

}

accessor.Value()->Set(id, 10 \* index);

ara::core::Result<ara::shwa::Id<1>> idRes

for (std::size\_t i = 0; i < bufferSize; ++i) {

Let's go through this code step by step. Skipping trivial parts like includes, in first section we can see Queue creation. In this case we see default Queue creation, without binding to specific Device (default Device will be used). But we still have to set error

Next thing we do is creating Range to define size of our future Buffer. We will create one-dimensional Range and define size for 4 elements. Buffer with one-dimensional Range acts as regular C++ array. It's also possible to create 2 or 3 dimensional Range.

Now let's discuss Buffer creation. First we define type of data which Buffer will oper-

24 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

int value = accessor.Value()->Get(id);

[&](ara::shwa::AsyncErrorList error\_list) {

// Creating one-dimensional range for 4 elements

 ara::core::Result<ara::com::SamplePtr<ara::shwa::Queue>> queue = ara::shwa::Queue::CreateOrdered(error\_handler);

 ara::core::Result<ara::shwa::Range<bufferDimension>> range = ara::shwa::Range<bufferDimension>::Create(bufferSize);

= ara::shwa::Id<1>::Create(0);

ara::shwa::Id<1> id = idRes.Value();

<sup>5</sup> ara::core::Result<ara::com::SamplePtr<

<sup>8</sup> ::Create(range.Value());

<sup>1</sup> // Submit some work to be done in Queue

<sup>2</sup> ara::com::SamplePtr<ara::shwa::Accessor<

<sup>4</sup> accessor = ara::shwa::Accessor<

<sup>3</sup> accessor.Value()->Set(id, 10 \* index);

<sup>2</sup> ara::core::Result<ara::shwa::Id<1>> idRes

<sup>7</sup> for (std::size\_t i = 0; i < bufferSize; ++i) {

<sup>3</sup> = ara::shwa::Id<1>::Create(0);

<sup>5</sup> ara::shwa::Id<1> id = idRes.Value();

<span id="page-24-0"></span>**6.1.2 Code executed on the Device**

within this particular handler.

<sup>2</sup> int index = id.Get(0);

<sup>1</sup> handler.SingleTask([&]() {

manage Id manually.

<sup>4</sup> });

4

6

<sup>1</sup> ara::core::Result<

<sup>3</sup> // ...

<sup>4</sup> });

<sup>6</sup> ara::shwa::Buffer<int, bufferDimension>>> buffer <sup>7</sup> = ara::shwa::Buffer<BufferDataT, bufferDimension>

After that we are ready to submit our task to the Queue and the Queue will manage scheduling this task to be performed on Device. In the current example we use nonblocking task submission. In order to block the host code execution we need to use

As a first step we are creating Accessor. Accessor will give us possibility access Buffer data on the Device. In this example we are creating read accessor, which is defined by template parameter ara::shwa::AccessMode::read. Also important to mention that we bind our access to the handler, so this accessor can only be used

<sup>3</sup> BufferDataT, bufferDimension, ara::shwa::AccessMode::read>>>

<sup>5</sup> BufferDataT, bufferDimension, ara::shwa::AccessMode::read>

Having Accessor we can execute some operations with Buffer data on Device. First shown type of operation is ParallelFor(). In this example we are simply iter-

Next type of operation is SingleTask(). In SingleTask() we can do some operation with single data entity or also iterate over whole Buffer, but here we need to

25 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

Wait() operation. This is last code portion which will be executed on the host.

<sup>2</sup> queue.Value()->Submit([&](ara::shwa::TaskHandler& handler) {

Now let's explore the code which will be executed on Device

<sup>6</sup> ::Create(buffer.Value(), handler);

ating over the Buffer and multiplying each value by 10.

<sup>1</sup> handler.ParallelFor(bufferSize, [&](ara::shwa::Id<1> id) {

id.Set(0, i);

ara::core::Result<

 } });

int value = accessor.Value()->Get(id);

ara::com::SamplePtr<ara::shwa::Accessor<

accessor = ara::shwa::Accessor<

ara::core::Result<ara::shwa::Id<1>> idRes

for (std::size\_t i = 0; i < bufferSize; ++i) {

= ara::shwa::Id<1>::Create(0);

ara::shwa::Id<1> id = idRes.Value();

tions. Set value by index - example:

int index = id.Get(0);

Get value by index - example: handler.SingleTask([&]() {

id.Set(0, i);

 #include "ara/core/result.h" #include "ara/com/sample\_ptr.h"

 #include "ara/shwa/accessor.h" #include "ara/shwa/buffer.h" #include "ara/shwa/id.h" #include "ara/shwa/range.h"

#include "ara/shwa/task\_handler.h"

call

call

});

 } });

access the stored data it is required to utilize Accessor object.

::Create(buffer.Value(), handler);

handler.ParallelFor(bufferSize, [&](ara::shwa::Id<1> id) {

The Accessor object creation can look like on the code snippet below:

BufferDataT, bufferDimension, ara::shwa::AccessMode::read>>>

BufferDataT, bufferDimension, ara::shwa::AccessMode::read>

accessor.Value()->Set(id, 10 \* index); // Accessor Set(..) function

int value = accessor.Value()->Get(id); // Accessor Get(..) function

26 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

Below you can observe simple but complete example of accessor usage.

Accessors allows to get and set values in the buffer by index, having appropriate func-

As Buffers are not directly accessed by the program and are instead used through accessor objects, it is worth to recall that the data actually is stored in Buffer but to

<span id="page-25-0"></span>**6.2 Accessors management**

#include "ara/shwa/queue.h"

using namespace ara::shwa;

 std::array < int, N > a, b, c; for(int i = 0; i < N; i++) { a[i] = b[i] = c[i] = 0;

// Creating async error handler

// Async error handling logic

constexpr int bufferDimension(1);

::Create(range.Value(), a);

::Create(range.Value(), b);

::Create(range.Value(), c);

// Submitting first task

auto error\_handler = [&](ara::shwa::AsyncErrorList error\_list) {

ara::shwa::Queue::CreateOrdered(error\_handler);

shwa::Range<bufferDimension>::Create(N);

// Buffers creation. Separate for each array

queue.submit([&](shwa::TaskHandler& handler) {

handler.parallel\_for(N, [=](id <1> i) {

ara::core::Result<shwa::Range<bufferDimension>> range =

buffer\_a = shwa::Buffer<BufferDataT, bufferDimension>

buffer\_b = shwa::Buffer<BufferDataT, bufferDimension>

buffer\_c = shwa::Buffer<BufferDataT, bufferDimension>

ara::core::Result < ara::com::SamplePtr < ara::shwa::Queue >> queue =

ara::core::Result <ara::com::SamplePtr<shwa::Buffer<int, bufferDimension>>>

ara::core::Result<ara::com::SamplePtr<shwa::Buffer<int, bufferDimension>>>

ara::core::Result<ara::com::SamplePtr<shwa::Buffer<int, bufferDimension>>>

 ara::core::Result<ara::com::SamplePtr<ara::shwa::Accessor<BufferDataT, bufferDimension, shwa::AccessMode::read>>> // Read Only accessor accessor\_a = shwa::Accessor<BufferDataT, bufferDimension,

shwa::AccessMode::read>::Create(buffer\_a.Value(), handler);

shwa::AccessMode::write>::Create(buffer\_b.Value(), handler)

27 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

 ara::core::Result<ara::com::SamplePtr<shwa::Accessor<BufferDataT, bufferDimension, shwa::AccessMode::write>>> // Write Only accessor accessor\_b = shwa::Accessor<BufferDataT, bufferDimension,

constexpr int N = 42;

#include <array>

int main() {

// Creating queue

 } 

 }); 

;

// compute B

\*(accessor\_b)[i] = \*(accessor\_a)[i] + 1;

queue.submit([&](shwa::TaskHandler& handler) {

handler.parallel\_for(N, [=](id <1> i) {

queue.submit([&](shwa::TaskHandler& handler) {

 handler.parallel\_for(N, [=](id < 1 > i) { \*(accessor\_c)[i] = \*(accessor\_b)[i] + 2;

<span id="page-27-0"></span>**6.3 Device management approaches**

forward way is to use DeviceSelector.

default device will be used.

 // Useful only as an example int data = \*(accessor\_a)[i];

 ara::core::Result<ara::com::SamplePtr<shwa::Accessor< BufferDataT, bufferDimension, shwa::AccessMode::read>>> // Read Only accessor accessor\_a = shwa::Accessor<BufferDataT, bufferDimension,

shwa::AccessMode::read>::Create(buffer\_a.Value(), handler);

 ara::core::Result<ara::com::SamplePtr<ara::shwa::Accessor<BufferDataT, bufferDimension, shwa::AccessMode::read>>> // Read Only accessor accessor\_b = shwa::Accessor<BufferDataT, bufferDimension,

shwa::AccessMode::read>::Create(buffer\_b.Value(), handler);

shwa::AccessMode::write>::Create(buffer\_c.Value(), handler)

Using Safe HWA API we can work with Devices in several ways. The most straight-

Created Device can be later used for Queue creation. Alternatively Queue can be created with DeviceSelector or without specifying any Device at all, in this case

28 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

ara::core::Result<ara::com::SamplePtr<ara::shwa::Device>> device =

ara::shwa::Device::Create(ara::shwa::GpuSelector);

 ara::core::Result<ara::com::SamplePtr<shwa::Accessor<BufferDataT, bufferDimension, shwa::AccessMode::write>>> // Write Only accessor accessor\_c = shwa::Accessor<BufferDataT, bufferDimension,

 }); }); 

// read A

 }); }); 

 } ;

 }); }); 

return 0;

// compute C

// Submitting second task

// Submitting third task

// RAW of buffer\_b

auto error\_handler =

queue\_for\_cpu

CpuSelector);

queue\_for\_default

<< "Device used: "

and IsAccelerator()

if (device.IsGpu() == true)

ara::shwa::Platform platform)

if (device.IsGpu() == true)

gpu\_device\_result

return gpu\_device\_result;

<< std::endl;

});

std::cout

{

}

{

}

{

{

 } }

break;

form.

[&](ara::shwa::AsyncErrorList error\_list) {

ara::core::Result<ara::com::SamplePtr<ara::shwa::Queue>>

ara::core::Result<ara::com::SamplePtr<ara::shwa::Queue>>

= ara::shwa::Queue::CreateOrdered(error\_handler);

std::cout << "Acting on GPU Device" << std::endl;

ara::core::Result<ara::shwa::Device> FindGPUDevice(

for (auto device : platform.GetDevices())

ara::core::Result<ara::shwa::Device> gpu\_device\_result;

= ara::shwa::Queue::CreateOrdered(error\_handler, ara::shwa::

For such approaches we can check which exact device is used by Queue

<< queue.Value()->GetDevice().GetInfo<ara::shwa::info::device::name>()

Also Device has additional methods to define Device nature - IsCpu(), IsGpu()

For some cases we need to examine existed capabilities on current platform and make the most efficient decision. For this case we can get all available Devices from Plat-

= ara::core::Result<ara::shwa::Device>::FromValue(device);

29 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

// Async error handling logic

There are two mechanisms to handle errors using Safe HWA API - synchronous and

There is one more important error handling mechanism - using PHM and reporting checkmarks. It's not a part of Safe HWA API, but general error handling mechanism for all AUTOSAR AP. This topic will be described in more details in chapter 7 Safety

Synchronous errors are handled by processing operation return value. Most of return values in Safe HWA API are wrapped into ara::core::Result. Using it application developer can check result of operation - if it contains an Error or Value. It's possible

to get a Value if there is no Error or check exact Error in opposite case.

<sup>9</sup> buffer\_res = ara::shwa::Buffer<BufferDataT, bufferDimension>

Asynchronous error handling method is used to handle errors occurred inside of submitted task, since it's not possible to handle it synchronously. To catch this kind of error we need to use AsyncErrorHandler which we set during Queue creation. Handler function bound to AsyncErrorHandler will be called (obviously asynchronously) if

30 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<sup>4</sup> ara::core::Result<ara::shwa::Range<bufferDimension>> range\_res

<sup>5</sup> = ara::shwa::Range<bufferDimension>::Create(16);

Approach Explanation for Application developers

<span id="page-29-0"></span>**6.4 Error handling**

<sup>1</sup> using BufferDataT = int;

<sup>12</sup> if (buffer\_res.HasValue()) {

<sup>17</sup> // provide error handling

<sup>1</sup> // Create error handler <sup>2</sup> auto error\_handler =

<sup>11</sup> // Submit task to the Queue,

<sup>2</sup> constexpr int bufferDimension(1);

<sup>7</sup> ara::core::Result<ara::com::SamplePtr<

<sup>10</sup> ::Create(range\_res.Value());

<sup>16</sup> auto buffer\_err = buffer\_res.Error();

any errors will occur inside of submitted task.

<sup>4</sup> // Async error handling logic

<sup>3</sup> [&](ara::shwa::AsyncErrorList error\_list) {

<sup>8</sup> ara::core::Result<ara::com::SamplePtr<ara::shwa::Queue>> <sup>9</sup> queue = ara::shwa::Queue::CreateOrdered(error\_handler);

<sup>12</sup> // all inner errors will be caught by error\_handler

<sup>13</sup> auto buffer = buffer\_res.Value(); <sup>14</sup> // proceed with Buffer handling

<sup>8</sup> ara::shwa::Buffer<int, bufferDimension>>>

asynchronous.

**NOTE**

3

6

11

<sup>18</sup> }

<sup>15</sup> } else {

<sup>5</sup> });

<sup>7</sup> // Create Queue

6

10

queue.Value()->Submit(

// Task logic

});

// ...

{

 } else {

}

});

[&](ara::shwa::TaskHandler& handler) {

 ara::core::Result<ara::shwa::DeviceMonitor> monitor = ara::shwa::DeviceMonitor::Create(device);

 auto device\_health = monitor.Value().HealthStatus(); auto device\_load = monitor.Value().CurrentLoad();

if (device\_health.HasValue() && device\_load.HasValue()

[&](ara::shwa::TaskHandler& handler) {

// Performing application corrective measures

 && device\_health.Value() != ara::shwa::DeviceHealthStatus::None && device\_health.Value() != ara::shwa::DeviceHealthStatus::Faulty && device\_load.Value() <= ara::shwa::DeviceLoadStatus::Percents70)

In code example above we can see that we are creating DeviceMonitor to check if Device is in appropriate state for performing needed tasks. And only after that we are submitting task itself for execution. Also it's possible to provide corrective measures if Device is not ready for performing current task - choose another task for execution,

31 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

skip an iteration and try once more, report application health status etc.

For the reasons of correct and robustness AP application performing, it's important to know state of Device before submitting task there. For this purposes Safe HWA API has DeviceMonitor class which can provide general information about Device like

<span id="page-30-0"></span>**6.5 Device state monitoring**

Load and HealthStatus. // Creating Queue and Device

// Creating DeviceMonitor

// Checking Device state

 // Performing planned tasks queue.Value()->Submit(

// Task logic

<span id="page-31-0"></span>**7 Safety Approach Explanation for Application**

safely. Hardware monitoring functions are provided by the API.

The following rules should be considered during application development:

meaning how long can the application wait for the device response.

<span id="page-31-2"></span>**7.2 Safe HWA API utilization rules**

Health Management system. [\[6\]](#page-7-7)

[\[6\]](#page-7-7)

[\[6\]](#page-7-7)

Supervision. [\[6\]](#page-7-7)

to provide the health status via checkpoints

start or termination by Execution Management)

line and Logical Supervisions. See [\[9\]](#page-7-10)

The API on its own can not provide the required safety level. It can be achieved in conjunction with the other entities in the entire safety stack, like runtime libraries, compiler, hardware driver and the hardware itself. The API it is just one part of the Safety stack.

In order to get higher level of the safety, it is recommended for application developers to utilize existing AUTOSAR Adaptive Safety related Mechanisms like Platform Health Management(PHM) [\[6\]](#page-7-7), State Management(SM) [\[7\]](#page-7-8) and Execution Management(EM) [\[8\]](#page-7-9). Also, Hardware monitoring is required to gather all needed information to proceed

• The application should use Hardware Monitoring (provided by the API) to handle potential HW errors internally and gather necessary hadware status information

• The application developer should define upper bounds(maximum time) for waiting for the device response and use software timers for checks that the kernel function is executed on the device within defined time range. Otherwise this situation should be considered as device failure and appropriate measures should be performed. The upper bounds can be defined based on application criticality,

• The application should be registered as Supervised Entity (SE) within Platform

• The application should report its checkpoints (a point in control flow of a Supervised Entity, where the activity is reported) to Platform Health Management. See

• The application should be part of appropriate Function Group (to allow application

• The application should be monitored by PHM via appropriate Health Channel

• The application should be running under Health Monitoring performed by PHM.

• Application developer should configure appropriate checkpoints for Alive, Dead-

32 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

**developers**

<span id="page-31-1"></span>**7.1 API Safety explanation**

• The Elementary Supervision Status(current state of an Alive Supervision, Deadline Supervision or Logical Supervision) based on the evaluation (correct/incor-

The Logical Supervision is required by the safety standards(IEC61508 or

• Internal error handling: In this case application developer handles the errors himself within the application and decides what actions should be performed.

• External error handling: In this case the application developer should use existing safety related mechanisms like checkpoints reporting to the PHM, In this case the Health Monitoring initiates mechanisms to recover from supervision failures. These range from notifying a central error handler to a global reset of the ECU.

33 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

rect) of the supervision, should be performed. [\[6\]](#page-7-7)

<span id="page-32-0"></span>**7.3 Additional Safety concerns - Error handling**

It is worth to mention that 2 types of error handling should be applied:

**NOTE**

ISO26262)

For the details see [\[9\]](#page-7-10)

34 of 34 Document ID 1086: AUTOSAR\_AP\_EXP\_SafeAPIHardwareAccelerators

<span id="page-33-0"></span>**A Appendix**

No content