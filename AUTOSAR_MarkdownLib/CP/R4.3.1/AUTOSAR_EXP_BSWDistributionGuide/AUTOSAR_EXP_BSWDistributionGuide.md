1 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Document Title** Guide to BSW Distribution

**Document Change History**

Editorial changes

Editorial changes

Minor clarifications

Clarified terms

Initial release

BSW"

Incorporation of concept

"Mechanisms and constraints to protect ASIL BSW against QM

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 631

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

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

3 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

1 [Introduction..........................................................................................................](#page-3-0) 4 2 [BSW Distribution in Multi-Core Systems](#page-4-0) ............................................................. 5 2.1 Overview [......................................................................................................](#page-4-1) 5 2.1.1 [Supported Scenarios.............................................................................](#page-4-2) 5 2.1.2 [Performance Use Cases and Hardware Assigned to Different Cores](#page-4-3) ... 5 2.1.3 [Technical Overview...............................................................................](#page-5-0) 6 2.2 Parallel Execution of BSW modules [.............................................................](#page-8-0) 9 2.2.1 [Core-Dependent Branching...................................................................](#page-8-1) 9 2.2.2 Master/Satellite-approach [.....................................................................](#page-8-2) 9 2.2.3 [Using the BSW Scheduler for Inter-Partition-Communication](#page-9-0) ............. 10 2.2.4 [Using Shared Buffers \(in systems without memory protection\)...........](#page-10-0) 11 2.2.5 Accessing Hardware/Drivers [...............................................................](#page-12-0) 13 2.2.6 [Concurrency safe implementation of modules](#page-13-0) .................................... 14 2.3 [SchM Interfaces for Parallel BSW execution..............................................](#page-13-1) 14 2.4 [Configuration of Basic Software in Partitioned Systems.............................](#page-14-0) 15 2.4.1 [Task Mapping......................................................................................](#page-14-1) 15 2.4.2 [General Configuration of Master and Satellites...................................](#page-19-0) 20 2.4.3 [Configuring the BswM \(per Partition\)](#page-19-1) .................................................. 20 2.4.4 Configuring the EcuM (per Core) [........................................................](#page-20-0) 21 3 [BSW Distribution in Safety Systems..................................................................](#page-21-0) 22 3.1 [General overview on safety........................................................................](#page-21-1) 22 3.2 [Safety solutions in AUTOSAR....................................................................](#page-21-2) 22 3.2.1 Some modules are always ASIL [.........................................................](#page-23-0) 24 3.2.2 Overall configuration [...........................................................................](#page-24-0) 25 3.2.3 [Crossing partition boundaries..............................................................](#page-25-0) 26 3.2.4 [Access to peripherals / hardware........................................................](#page-34-0) 35 3.2.5 Startup, Shutdown and Sleep/Wakeup [...............................................](#page-35-0) 36 3.2.6 [Error handling......................................................................................](#page-36-0) 37 3.2.7 [Timing protection.................................................................................](#page-37-0) 38 3.2.8 Combining Safety and Multi-Core [.......................................................](#page-38-0) 39 3.2.9 [Performance Considerations...............................................................](#page-38-1) 39 3.2.10 [Constraints..........................................................................................](#page-38-2) 39 4 [Outlook on Upcoming AUTOSAR Versions.......................................................](#page-40-0) 41 4.1 Known limitations [.......................................................................................](#page-40-1) 41 4.2 [Inter BSW module calls in distributed BSW................................................](#page-40-2) 41 4.3 [Standardized BSW functional clusters](#page-40-3) ....................................................... 41 5 Glossary [............................................................................................................](#page-42-0) 43 5.1 Acronyms and abbreviations [......................................................................](#page-42-1) 43 5.2 [Technical Terms.........................................................................................](#page-42-2) 43 6 [References........................................................................................................](#page-44-0) 45

**Table of Contents**

4 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

This document is a general introduction to the distribution of BSW in AUTOSAR systems. It consists of two parts, one focusing on the distribution of BSW in case of

Chapter 2 guides to the development and configuration of AUTOSAR-compliant software for multi-core systems. As of release 4.1, it addresses the allocation of AUTOSAR BSW modules [1] to partitions on multi-core systems and their interaction only. The allocation of BSW modules to different BSW partitions allows for both

In chapter 3 the BSW distribution in safety cases is described. As of release 4.2 AUTOSAR allows to map BSW modules into different partitions and to protect those

Chapter 4 gives an outlook of possible future extensions in the area of BSW

A glossary of technical terms and a list of references to external information are

multi-core and the other focusing on distribution in case of safety.

enhanced functional safety and increased performance.

<span id="page-3-0"></span>**1 Introduction**

partitions against each other.

provided in chapters [5](#page-42-0) and [6.](#page-44-0)

distribution.

5 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

 To increase system performance and to reduce resource consumption in systems that are distributed over several cores, it may be necessary to allocate functional clusters of BSW modules to different cores, e.g.

<span id="page-4-0"></span>**2 BSW Distribution in Multi-Core Systems**

and an introduction to inter-partition communication.

Functional clusters to partitions may be assigned such that

In either of these scenarios, the following restrictions apply:

In doing so, it addresses the following essential features:

service is supported.

partition, if required.

a BSW functional cluster is only available in one partition

There is currently at most one QM BSW partition per core.

future releases to help to provide freedom of interference.

This chapter contains a description of the supported scenarios for distributed execution of BSW modules on several partitions and cores and a number of use

It is possible to assign functional clusters of BSW modules (""BSW Functional

a BSW functional cluster is available on all partitions with all interfaces

a BSW functional cluster is distributed over multiple partitions, possibly with

With the aforementioned restrictions, AUTOSAR supports the scenarios listed above.

 All code for communication between BSW partitions can be generated for automatic adaptation to different system configurations. The cross partition communication mechanism can be generated with focus on efficiency, or, in

Efficient access to HW abstraction and drivers is supported in each BSW

In all scenarios, the communication between different module entities remains

<span id="page-4-3"></span>**2.1.2 Performance Use Cases and Hardware Assigned to Different Cores**

access to the peripheral hardware is assigned to multiple cores benefit from the

The following use cases are examples for how system performance can be improved by allocation of the BSW to multiple partitions and cores, and how systems where the

unchanged (in comparison to BSW running in a single partition).

allocation of the BSW to multiple partitions and cores.

 If access to system services (which are not part of a BSW functional cluster) is required, efficient access from each BSW partition that needs the system

partition specific subsets of functionality, to allow a high grade of concurrency.

introduces basic synchronization concepts applicable to distributed BSW execution,

cluster"), which are used by applications to access buses, non-volatile memory, I/O channels, and watchdogs, to different BSW partitions for safety or performance reasons. The clustering of BSW modules is currently not standardized. Parallel usage of the same type of functional clusters in different partitions ("duplication") is not generally supported, but it is possible by using a master satellite approach.

cases in which a distribution of the BSW can enhance performance. It also

<span id="page-4-1"></span>**2.1 Overview**

<span id="page-4-2"></span>**2.1.1 Supported Scenarios**

6 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

communication modules on BSW partition "A" and I/O modules on BSW partition "B", depending on hardware architecture, load balancing and on distribution of SW-Cs. In particular, if HW resources are accessed exclusively by one core in a Multi-Core system, the performance is increased by locating

 Signal gateway functionality is implemented by allocating a FlexRay cluster on one core and a CAN cluster on a different core. The two COM modules need to be synchronized in this case, and there must be some direct cross core communication between the two COM instances. One of the COM modules might be the master COM that coordinates the satellite COM on the other

 Two communication clusters are located on different cores, one accessing a CAN bus and the other one controlling a FlexRay bus. In case the application SW located above one of the communication clusters on the same core needs to send on both buses, the core local COM modules can directly communicate with their counterparts on the other core, to efficiently send the signal over either CAN or FlexRay. For received messages, COM has no information about receivers above the RTE. Therefore, COM has to forward the signals on the receiving side to the RTE, and the RTE is responsible for communication.

Below is a short summary of the technical solution as described in the following

The proposed solution meets the demands on performance and safety while

(RS\_BRF\_00206, RS\_BRF\_01160). Most changes are hidden within modules (e.g. by providing master/satellite implementations) without affecting other modules.

BSW functional clusters are groups of functionally coherent BSW modules. Each functional cluster includes a set of BSW modules. It is possible to have several BSW

partitions), each using a different set of modules (e.g. IOHWA + ADC in one partition

functional clusters of the same type (e.g. several I/O clusters in different BSW

The following types of clusters might be standardized in a later release:

minimizing the impact on already standardized BSW module interfaces

Interfaces between different modules do not change.

and IOHWA + ADC + DIO in the second partition).

 Define clusters of BSW modules that contain preferably all three layers of a stack, or, if needed, a subset of modules of a stack (e.g. communication,

 Module entities can be split into a master and satellites, which are assigned to different BSW partitions. Masters and satellites can use non-standardized AUTOSAR interfaces, for internal cross partition communication. The master/satellite approach is mainly used by distributed system service modules and for communication between BSW clusters of the same type.

the corresponding BSW users, services and drivers on that core.

core.

<span id="page-5-0"></span>**2.1.3 Technical Overview**

memory, I/O stack).

**2.1.3.1 BSW Functional Clusters**

Communication cluster

Memory cluster

I/O cluster

sections:

7 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

The allocation of BSW functional clusters to BSW partitions is determined by the usage of BSW modules by the application software. Functional clusters can be

The same functional cluster can only exist at most once per BSW partition.

The internal structure of a BSW functional cluster, including its internal

of the same module running in different partitions.

allocated to different BSW partitions, and functional clusters of the same type can be available in several BSW partitions. Different functional clusters can be allocated to

BSW functional clusters are used by applications or other BSW modules to access buses, memory, I/O channels and watchdogs, and they are usually required in one or

The introduction of BSW functional clusters does not change the existing AUTOSAR R4.0 interfaces between the BSW and the RTE, which are mainly used to implement AUTOSAR services, i.e. to communicate with the application layer. It may however change the availability of standardized AUTOSAR interfaces on different partitions.

communication between BSW modules, and the communication with system services that the BSW functional cluster uses is not necessarily affected by the parallelization of the BSW, and it does not need to change. It may however be adapted, for example in order to fulfill special demands on concurrency like the support of different entities

The communication and synchronization between modules in BSW functional clusters of the same type (e.g. in two communication clusters to support a gateway functionality) is not standardized. It will be implemented by communication between entities (e.g. by a master and satellites) of specific modules, which can use nonstandardized interfaces for communication across BSW partition boundaries, see

Watchdog cluster

few BSW partitions only.

[Figure 1.](#page-7-0)

the same or to different BSW partitions.

8 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 1: Functional clusters of the same type**

partition/on a different core cannot be implemented as simple C calls to this function,

satellites of the same module on different BSW partitions using either client-server or sender-receiver communication. Details on this API of the SchM are explained in

The actual BSW partition for the handling of an RTE event is determined by its task mapping. Basically, if an event is mapped to a task, it is executed within the partition assigned to this task. If an event is not mapped to a task, it is executed within the same partition as the task that caused the event. Details on the task mapping are

Calls from BSW entities to other BSW entities are not mapped to a partition. They are executed wherever they are called. Therefore, several calls to a BSW function may

be processed in parallel on different partitions and cores. Consequently such functions must be designed and implemented carefully w.r.t. parallel execution in different partitions; if necessary, they shall be reentrant or concurrency safe.

<span id="page-7-0"></span>Modules that do not belong to BSW functional clusters (some MCAL modules, system services) will always be accessed within the same BSW partition where the BSW functional cluster is located. As the interfaces do not change, these modules

Function calls to tasks that are supposed to be executed in a different BSW

The BSW Scheduler (SchM) therefore provides functions to invoke masters or

because these calls would be handled on the local BSW partition.

**2.1.3.3 Determining the Partition for Service Execution** 

must be locally available in each BSW partition, if needed.

**2.1.3.2 Inter-BSW-partition communication**

described in Section [2.4.1](#page-14-1) of this document.

Section [2.2.3.](#page-9-0)

9 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**2.1.3.4 BSW partitions**

Only partitions that have the configuration parameter

<span id="page-8-0"></span>application software components above the RTE. **2.2 Parallel Execution of BSW modules**

This is the chapter for developers of BSW modules.

<span id="page-8-1"></span>**2.2.1 Core-Dependent Branching** 

<span id="page-8-2"></span>**2.2.2 Master/Satellite-approach** 

using the master/satellite pattern.

*EcucPartitionBswModuleExecution* set to true can execute BSW modules. Such partitions are called BSW partitions. BSW partitions may additionally contain

Because entities of the same module share the same implementation, even if they are running on different cores, different behavior cannot be realized by different code.

possible for example to use the core id for this, i.e. branch the control flow depending on the return value of the OS APIs GetCoreID(), or also GetApplicationID().

Modules that need to be accessed in different BSW partitions can be implemented

functionality locally (e.g. local mode management for a complete application which runs in the same BSW partition) and only synchronizes its internal states with the master, if necessary. There might even be several masters for different functionality,

incoming satellite requests. The master and one or several satellites are treated like

Master and satellites are always vendor specific solutions, coming from the same

 The interfaces of master and satellite to other module entities in general are the same as specified in AUTOSAR R4.0 for traditional modules. Master and satellite should provide the same APIs. This means that when migrating to partitioned systems, existing module entities can be replaced by a master and one or several satellites, in most cases without changing other modules. Exceptions might be module internal adaptations to additional delays which are caused by inter-

 Master and satellites have the same entry points in each BSW partition (i.e. they start executing the same functions from shared memory) and internally branch (e.g. by using the "GetApplicationID ()" API) to master or satellite specific code according to the OS-Application (partition) they run in. Depending on the build strategy, other implementations might be possible in multi-Core systems if each core can execute its own code. Also, satellites might share the same code without

to the other modules. At the other extreme, the satellite can provide the full

The master coordinates requests from the satellites and can filter or monitor

e.g. two PduR masters for a distributed PduR gateway.

being one module entity in some respect:

partition communication.

further branching.

vendor.

The distribution of work between master and satellite is implementation specific. One extreme is that the satellite only provides the interfaces to the other modules in the same BSW partition, and that it routes all requests to the master and answers back

Instead, the specific behavior shall be determined by runtime information. It is

10 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

 The communication between master and satellites is not standardized. It is considered to be module-internal and is not visible to other modules. The communication between master and satellite can be initiated in either

to another one.

same BSW module.

partitioned systems.

functionality.

BSW itself.

within the same distributed module.

protected, e.g. by ExclusiveAreas in this case.

direction (i.e. by both the master and the satellites), as well as from one satellite

one BswModuleEntity, or between different BswModuleEntities that belong to the

All interfaces between masters and satellites are only allowed to be connected

The communication between master and satellites can be implemented within

 Depending on the application, usage of master/satellite may be appropriate or not. For example, it may be more efficient to use separate, partition specific watchdog clusters, which work independently from each other, rather than using

 The master is the part of a distributed BSW module that coordinates requests by satellites and can filter or monitor incoming satellite requests. This may result in additional fault detection or fault mitigation mechanisms. Generally, all errors caused by distributed execution of a module should be handled module internally.

The master/satellite implementation is the standard solution for system services in

Specific drivers also might have to provide local satellites, if the hardware can only be accessed from a different core. The standard solution, if possible, is to execute the same multi-core reentrant function in each partition and to separate the data to work on into disjoint sets, one for each partition. For example, the COM module may work on all IPDUs assigned to the bus that the BSW functional cluster of this module belongs to. Concurrent access to the same hardware or shared data needs to be

implemented as master/satellite, if the BSW functional clusters are duplicated and the entities in different BSW partitions need to be synchronized or need to exchange data. This might apply to the Watchdog Manager, the NVRAM manager, and to network and state managers in duplicated communication clusters. COM modules also might need to have a master and a satellite to implement cross partition gateway

communication between BSW module entities that are executed in parallel. More

asynchronous calls (including callbacks) as well as sender-receiver communication.

The functionality is generally similar to that of function calls between SWCs and the BSW. However, because the RTE may not be available at certain points of time (especially during startup of an ECU), this functionality must be available within the

In specific cases, modules within BSW functional clusters also need to be

<span id="page-9-0"></span>**2.2.3 Using the BSW Scheduler for Inter-Partition-Communication**  The BSW Scheduler (SchM) provides a number of functions to support

precisely, it provides the following methods to handle synchronous and

the Watchdog Manager in a master/satellite approach.

11 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Std\_ReturnType SchM\_Call\_<bsnp>[\_<vi>\_<ai>]\_<name>(

Std\_ReturnType SchM\_Call\_<bsnp>[\_<vi>\_<ai>]\_<name>(

and/or re-passed [IN/OUT | OUT] to/from the called service.

The presence of the parameter returnValue and its type

operations with return type void, the parameter is omitted.

AsynchronousServerCallResultPoint of this callback. The AsynchronousServerCallResultPoint refers to the originating

The receiver of a callback is determined by the

[IN|IN/OUT\|OUT]<data\_1> ... [IN|IN/OUT|OUT] <data\_n>)

[IN|IN/OUT\|OUT]<data\_1> ... [IN|IN/OUT|OUT] <data\_n>)

Invoke a client-server-operation, possibly crossing partition boundaries. The actual parameters data\_1 ... data\_n are information that is passed [IN]

<typeOfReturnValue> depend on the called service. For synchronous calls, the parameter is present and <typeOfReturnValue> is the type

[IN|IN/OUT|OUT]<data\_1> ... [IN|IN/OUT|OUT] <data\_n>)

Callback from an asynchronous client-server-operation, possibly crossing

AsynchronousServerCallPoint, which in turn "knows" the calling module entity.

Write data to a sender-receiver link between BSW modules, possibly crossing

Std\_ReturnType SchM\_Receive\_<bsnp>[\_<vi>\_<ai>]\_<name>(OUT

Read data from a sender-receiver link between BSW modules, possibly

In systems without memory protection between the BSW partitions, system services

The services and other called entities might work on module internal data, which is shared between different entities of the same module. All access to such data must be protected by ExclusiveAreas. Appropriateness of concrete protection mechanisms depends on the possible kinds of access. For example, concurrent writing generally

and all BswCalledEntities can be called directly in every partition, including the complete call tree. This requires a reentrant, concurrency safe implementation.

<span id="page-10-0"></span>**2.2.4 Using Shared Buffers (in systems without memory protection)**

Std\_ReturnType SchM\_Send\_<bsnp>[\_<vi>\_<ai>]\_<name>(IN

Std\_ReturnType SchM\_Result\_<bsnp>[\_<vi>\_<ai>]\_<name>(

returned by the called service. For asynchronous client-server-operations and

[OUT <typeOfReturnValue> returnValue]

or

partition boundaries.

partition boundaries.

crossing partition boundaries.

<data>)

<data>)

12 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

The following must be considered for a concurrency safe, reentrant implementation: Access to all shared resources, e.g. buffers, is protected by ExclusiveAreas.

needs to be prohibited, whereas concurrent reading may be acceptable, as long as

**Figure 2: Invocation of same service on different cores**

<span id="page-11-0"></span>[Figure 2](#page-11-0) shows the example of a service "X", where the same API and the same code is called directly by the RTE on different cores. This is the default, if the services (respectively the OperationInvokedEvents) are not mapped to a task.

The code must be reentrant and concurrency safe, which means that all access to data must be protected against concurrent access by the same or by a different entity

In this example, the same service "X" (BswCalledEntity) writes into a module internal

(BswSchedulableEntity), which is mapped to a task, reads the data from the buffer for further processing. In order to prevent read/write-conflicts, this "main function"

This can be considered a special case of the generic master/satellite approach for

The advantage of this approach is that the original, unchanged modules can be used, as long as they are implemented concurrency safe, which is usually the case for single core already, if different entities of the same module work on the same data, as shown in the example for core 0. Compared to the AUTOSAR R4.0 solution, where all service calls have to be routed to the master core, the performance can be improved considerably without much effort (assuming there is no need to do cross-

data buffer accessible from core 0 and from core 1. A "main function"

must be protected from reading the buffer while it is written.

systems without memory protection between the BSW partitions.

BswSchedulableEntities are located on one core only and process the data

only one partition writes at the same time.

periodically or event driven.

of the same module.

core communication later).

**RTE**

module

module

module

module

<span id="page-12-1"></span>13 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 3: Protected Access to Shared Hardware**

shared hardware

protection

module

module A

module A module

module

module module

 Call trees can be made multi-core safe, if either called entities are safe, or calls are protected by ExclusiveAreas (if lock times stay within a specified limit).

BswCalledEntities that are available to CDDs can also be called directly by the CDD.

Spinlocks. A protected spinlock is an exclusive area that has "OS\_SPINLOCK" as its value of "RteExclusiveAreaImplMechanism". This kind of exclusive areas is available for controlled access by BSW modules only. Protected spinlocks are handled by the

The SchM must support cross core ExclusiveAreas, implemented by protected

BswModuleEntities of the MCAL (drivers) are accessed within the BSW partition

 The same reentrant code can be executed in each BSW partition. The driver can be accessed with the same API in each BSW partition. The code does not need to

be partition-aware. This is the default solution, which is safe as long as the

 The driver is of master/satellite type with internal branching, depending on the BSW partition it is running in. The masters may call other entities in the same BSW partition and access the hardware. The satellites may forward the request to the master in a different BSW partition without accessing any hardware directly.

If the same driver is required in different BSW partitions, different types of

hardware objects are exclusively assigned to a single partition.

The same rules apply as in R4.0.

<span id="page-12-0"></span>**2.2.5 Accessing Hardware/Drivers** 

partition 1 partition 2

Basic Software Scheduler.

where the caller is located.

implementations are possible:

**RTE**

CDD

14 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

In general, the same hardware should only be accessed from one BSW partition. However, if concurrent access to the same hardware from different partitions is unavoidable, this needs to be protected within the MCAL module as shown in [Figure](#page-12-1)  [3,](#page-12-1) e.g. by using ExclusiveAreas. This is particularly important if drivers on different

Concurrency safety of BSW modules respectively the functions implemented by

Generally, the following levels of reentrancy can be distinguished according to (TPS\_BSWMDT\_04103). The concrete level of a BswModuleEntity is defined in the

**Multi-core reentrant:** Unlimited concurrent execution of an interface is

possible, including preemption and parallel execution on multi-core systems. This level can be either achieved by mutual exclusion when entering critical regions, or by the absence of such regions, for example if there are no shared

 **Single-core reentrant:** Pseudo-concurrent execution (i.e. preemption) of an interface is possible on single core systems. This is the highest level of reentrancy defined by AUTOSAR 4.0.3. Because it does not explicitly cover multi-core systems, "concurrency safe" has been introduced additionally. This level can generally be ensured by the same mechanisms as "concurrency

safe", but they must be ensured to work across core boundaries. **Non-reentrant:** Concurrent execution of this interface is not possible.

warranty that the module will uphold its desired behavior. In this case, correct behavior shall be ensured by the usage of the module, for example if the caller(s)

This chapter describes the extensions to the SchM required by the concept

reasons of performance, BSW modules use the SchM for communication.

implement the methods SchM\_Call, SchM\_Result, SchM\_Send and

SchM extensions from a BSW developer's point of view.

For the distribution of BSW modules across several partitions, the SchM shall

SchM\_Receive, which are used to handle service calls and callbacks as well as writing data to and reading data from a sender-receiver connection. For details on the

signatures of these functions, please refer to Section [2.2.3,](#page-9-0) which describes the

If a module that is not concurrency safe is invoked in different partitions, there is no

The Basic Software Scheduler (SchM) is responsible for handling the inter-partition communication between BSW modules. This is conceptually similar to the handling of inter-partition communication between SW-Cs by the RTE. Because the BSW modules are arranged below the RTE in the AUTOSAR architecture however, the communication must be available before the RTE is available. Therefore and for

cores access the same hardware.

optional attribute "reentrancyLevel".

<span id="page-13-0"></span>**2.2.6 Concurrency safe implementation of modules**

these modules may be achieved by different mechanisms.

resources (including hardware and memory).

prevent parallel execution by using exclusive areas.

"Enhanced BSW allocation".

<span id="page-13-1"></span>**2.3 SchM Interfaces for Parallel BSW execution**

15 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

The parallelization of BSW modules introduces several new subclasses of BswEvent to the AUTOSAR metamodel. These classes are shown in [Figure 4.](#page-15-0) Each BswEvent

<span id="page-14-0"></span>**2.4 Configuration of Basic Software in Partitioned Systems**

(including instances of subclasses of BswEvent) is assigned to a BswSchedulableEntity, which is started upon occurrence of the event.

The SchM can use IocSend (a direct call to the OS) to send data in inter-partition communication. Other RTE internal mechanism might not be available during startup.

IocSend\_<Id> functions with a uniquely determined <Id> for all client-server and

Analogously, the SchM shall use IocReceive to receive data from inter-partition communication, and the IOC shall provide the corresponding IocReceive\_<Id>

The following frame contains some pseudo code snippets that show how to use the

Std\_ReturnType SchM\_Send\_Data\_Src\_DstN(char \*str){

Std\_ReturnType SchM\_Receive\_Data\_Src\_DstN(char \*str){

The Inter-OS-Application Communicator (IOC) shall be configured to provide

sender-receiver connections that cross partition boundaries.

IOC for inter-partition communication.

void some\_BSW\_function(){ char \*str = "some text";

 IocSend\_1(str, 5); ActivateTask(TASK1);

IocReceive\_1(str);

TASK(TASK1){ char data[20];

SchM\_Send\_Data\_Src\_DstN(str);

SchM\_Receive\_Data\_Master\_Sat1(data);

/\* do something with data \*/

This is the chapter for integrators.

<span id="page-14-1"></span>**2.4.1 Task Mapping**

functions.

}

}

}

}

<span id="page-15-0"></span>16 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 4: Events triggered by the invocation of BSW functions**

17 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

<span id="page-16-0"></span>**Figure 5: Modeling partition specific properties of entities using BswDistinguishedPartitions**

A more fine grained description of the partition specific behavior of an entity can be

BswDistinguishedPartition is the abstract representation of a partition, which allows to the mapping of a specific BswEvent, BswModuleCallPoint or BswVariableAccess to a set of abstract partitions. The representation of a partition at this point is an abstract one in the sense that it is part of the BSW module description (according to the module description template), whereas a concrete partition is determined at ECU

BswModuleEntity aggregates a dataSendPoint with a contextLimitiation to partition 1

described by the use of BswDistinguishedPartitions, as shown in **[Figure 5](#page-16-0)**. A

For example, if a module entity running in partition 1 provides data via a VariableDataPrototype to the same entity running in partitions 2 and 3, the

and a dataSendPoint with a contextLimitation to partitions 2 and 3.

configuration time.

18 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**[Figure 6](#page-18-0)** shows the corresponding excerpt from the AUTOSAR metamodel.

The actual partition for the handling of an event is determined by its task mapping.

19 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

<span id="page-18-0"></span>**Figure 6: Mapping OperationInvokedEvents to tasks**

20 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Additional extensions to the BswM configurations for the allocation of BSW modules

An RteBswEventToTaskMapping refers to a BswEvent (indirectly via its

RteBswMappedToTaskRef). The task is in turn mapped to a partition, and the

partition is mapped to a µC core, which is the core responsible for the processing of the event. Mapping an event to a task is optional; if an event is not mapped to a task, it is handled in its originating partition. If no special mechanisms apply that prevent concurrent execution, a prerequisite for a non-mandatory mapping of an event to a

if the BSW entity is shared between multiple BSW partitions the entity needs

in case it is exclusively available only on one BSW partition it needs to be at

component to multiple partitions [SWS\_Rte\_07347]. For BSW it is possible to map

Modules that shall be available in multiple partitions can be implemented as masters and satellites. In this case, the master and all satellites of the same module share the same code (which may implement core-dependent behavior however) and the same configuration. Hence, a master and its satellites are treated as one module entity

The communication between master and satellites is not to be standardized. It is considered to be module-internal and it is not visible to other modules. However, since it is recommended to use SchM mechanisms for internal communication, the non-standardized client-server entries and data accesses in the BSWMD to connect

On systems with distributed BSW there is one BSW Mode Manager (BswM) per partition (but one OS and EcuM per core, which is the same as long as we have one BSW partition per core). Each of these BswMs can be configured independently. A BswM mainly interacts with the state managers (ECU state manager and bus state

The BswM is also responsible for the initialization and shutdown of BSW modules running in the same partition. Therefore, its configuration depends on the mapping of

The configuration of the BswMs is split across the container BswMGeneral, which contains shared configuration parameters of all BswM entities and BswMConfig containers, where one BswMConfig is defined for each BswM entity. Consequenty, the mapping of a BswM to its partition is defined in the corresponding BswMConfig container, which has a BswMPartitionRef pointing to the respective partition. This mapping of BswM configurations to partitions ensures that for every partition the

Please note that it is currently not allowed to map RunnableEntities of a SW

the same module entities to different tasks and partitions by using different

RteBswEventRef) and to an OsTask (also indirectly via its

<span id="page-19-0"></span>**2.4.2 General Configuration of Master and Satellites**

to be *concurrency safe*

BSWEvents referring to the same entity

master and satellite need to be configured.

<span id="page-19-1"></span>**2.4.3 Configuring the BswM (per Partition)**

managers, for instance) on the same partition.

correct configuration of the BswM can be determined.

least *reentrant*.

w.r.t. their configuration.

BSW modules to partitions.

to multiple partitions are

task is:

21 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

A reference BswMRequestRemoteMode in the container

partition, which is used to propagate mode requests.

BswMBswMModeSwitchNotification in the container

References BswMBswMModeRequest and

that another BswM has switched a mode.

<span id="page-20-0"></span>**2.4.4 Configuring the EcuM (per Core)**

does not support this.

EcuMFlexUserConfig of the EcuM configuration.

all remaining cores with all their satellite EcuMs.

available in the partition this BswM is running in.

BswMAvailableActions. This action indicates a call to a BswM in a different

BswMModeRequestSource. The BswMBswMModeRequest indicates that the

(ECUC\_BswM\_00980, cf. [5]). BswMBswMModeSwitchNotification indicates

All functions listed in an action list that is processed by a BswM entity must be

source of a mode request is a BswM running in a different partition

On systems with distributed BSW there is one EcuM per core (even if there are multiple BSW partitions on that core). In other words, on every core there shall be one and only one partition that runs the EcuM. The partition running the EcuM is determined by the EcuMFlexEcucPartitionRef, which is specified in the container

Distributing the BSW is only possible when using the EcuM Flex; the EcuM Fixed

in which the boot loader starts the master EcuM via EcuM\_init. The EcuM in the master core starts some drivers, determines the Post Build configuration and starts

On architectures where all cores are started at the same time, core dependent branching within the EcuM\_init function can be used to achieve core-specific behavior. This can in turn be used to identify the EcuM master (running on the master core), which is responsible for the EcuM initialization on the slaves.

On architectures with a sequential start of cores, there is one designated master core

22 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

<span id="page-21-0"></span>**3 BSW Distribution in Safety Systems**

respect to software application software and basic software.

realized in the Os module and used by the Rte.

AUTOSAR up to R4.1 supports safety systems by offering different base

mechanisms which are typically required in such ECUs. The following list contains

- Partitioning of SWCs to support the isolation in space. This means that it is

- Timing and control flow supervision to monitor executing entities and to detect faults caused by blocking or wrong execution. In AUTOSAR the Os and the

- A safe communication via end-to-end protection is possible between ECUs (and even inside an ECU). This guarantees e.g. that the data which is send is not modified between the sender and the receiver(s). The responsible module is the

Some other modules support additional mechanisms which are also useful in safety

The following picture shows how an AUTOSAR R4.1 can be used to support an ASIL

possible to separate SWCs of different ASIL from each other and to make sure that the SWCs are not able to write to other SWCs data. The realization requires hardware support (a memory protection or memory management unit) and is

<span id="page-21-2"></span>**3.2 Safety solutions in AUTOSAR** 

WdgM take care of this issue.

systems (e.g. CoreTest or RamTest).

E2Elibrary.

ECU.

the main safety mechanisms:

In today's cars several ECUs may control safety relevant actuators depending on the functionality of the vehicle. Examples are electronic steering lock systems, adaptive cruise control systems or braking systems. If such a system shows a misbehavior a dangerous situation can occur where the driver is no longer able to drive the car in a save manner. To avoid such failures the specific ECUs must be developed in a way that the system can detect and react in a controlled way to such faults. The ISO 26262 is the norm which describes how the development of such ECUs shall be performed to realize a save system. This norm defines four "Automotive Integrity Safety Levels" (ASIL) which classify the risk of the system. Based on the risks

specific (safety) requirements of the system are derived. These requirements may be related to hardware (e.g. support for multiple channels to allow detection of hardware problems) or software (e.g. control flow checking) or both. In AUTOSAR we focus on software, so the hardware part will no longer be considered here. Be aware that an ASIL is always defined for a system, which means hard- and software, and with

<span id="page-21-1"></span>**3.1 General overview on safety** 

23 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

The ASIL modules inside the ASIL partition(s) need to be specifically developed. They not only need to meet the requirements of the ASIL level, but they also need to

detect if they are called from inside the partition or outside the partition.

**Figure 7: All BSW developed according ASIL**

The approach works but has one big disadvantage: **all** BSW modules must be developed according the highest ASIL of the system. This causes a lot of additional work even if only some of the BSW modules are really required for a specific safety

Starting with R4.2 AUTOSAR offers an additional way how a safe system can be developed without the requirement to implement the whole BSW with the according

- The BSW modules are not all mapped to one partition, but can be placed in

separate partitions depending on the ASIL need. This means that a system can have one QM partition and a partition for each ASIL level (or even more ASIL

- The impact of the approach to single BSW modules is minimal. This means the scope of the modules is the same on ASIL and QM. There is no change of

- Only the modules which provide the safety relevant features (e.g. the memory protection offered by the Os) need to be developed according to the system's ASIL. Sometimes it is even possible to limit the required ASIL functionality to a

ASIL. The key aspects of the new approach are:

interfaces between modules.

subset of a BSW module.

requirement.

partitions)

24 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Since the protection mechanism is provided by some specific BSW modules (e.g. the Operating System) these modules have to be developed according to the highest ASIL in the system. If they are not developed at this level it cannot be assured that they are able to fulfill their supervision task. The decision which modules have to be

**Figure 8: BSW modules mapped in different partitions**

It is strongly recommended that QM BSW partitions run in user mode if possible in case we have BSW ASIL partitions in the system to avoid changes to hardware registers (e.g. MPU settings). If this is not possible (e.g. hardware supports supervisor mode only) you need additional means to assure freedom from

- To reuse existing BSW modules which were developed on QM level (no ASIL)

The proposed approach has to be assessed case by case in order to estimate the applicability of this approach for the particular safety case and the benefits of

BSW modules can be placed in different partitions. AUTOSAR supports one QM partition and several ASIL partitions. The following figure shows an example mapping. Here the ASIL SWC has save access to some hardware via an own partition in the BSW which contains an IoHwAbs and the needed drivers below.

combining QM/ASIL modules compared to a pure ASIL approach.

With this approach it is possible:

interference.

<span id="page-23-0"></span>**3.2.1 Some modules are always ASIL**

without module modification.

partitions

25 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Name Value for BSW partitions

**Figure 9: EcuC configuration – mapping of BSW to partitions**

The EcucPartitionCollection (multiplicity 0..1) contains all partitions of the system. For each of them a sub container EcucPartition (0..\*) exists which contains references (EcucPartitionBswModuleDistinguishedPartition (0..\*)) to the BSW modules (via BSWDT) which are placed into this partition.

The following settings apply to the EcucPartition configuration of each BSW

developed to ASIL is always project specific and is determined from the safety

The separation of BSW modules in different BSW partitions for safety needs to be configured in the ECU configuration. The mapping is done in the EcuC and Os

For each such BSW partition an OsApplication is required. The following settings

OsTrusted TRUE

OsTrustedApplicationDelayTimingViolationCall TRUE

Other attributes of the OsApplication can be filled as needed. Note that hook functions of BSW partitions have no meaning in AUTOSAR and shall be avoided.

Name Value for BSW

OsTrustedApplicationWithProtection TRUE or FALSE

Additionally note that the OSApplication TRUSTED attribute (OsTrusted) of the OS-

Afterwards the BSW modules, which are used, have to be configured and mapped to

apply to the Os configuration of each BSW OsApplication:

Application is not related to ASIL/non-ASIL.

the different partitions. The mapping is done in EcuC:

requirements of the system.

<span id="page-24-0"></span>**3.2.2 Overall configuration**

configurations.

partition:

FALSE for ASIL modules

this partition

26 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

EcucPartitionBswQmModuleExecution TRUE for QM modules

OsAppEcucPartitionRef Link to the OsApplication of

At the end we have one QM partition and one (or more) ASIL partitions configured

When BSW modules are placed into different partitions, the crossing of boundaries is the biggest issue which needs to be solved. The following figure shows the scenario

**Figure 10: Cross partition call**

1. Instead of a direct call the caller can do an ActivateTask() to a Task from the callee partition. In this case the activated Task will perform the real call to the function. Instead of the ActivateTask() a SetEvent() can be used as an alternative. Note that both mechanisms work in an asynchronous way which means that the original caller may need to wait or have to poll for the

2. The caller can use CallTrustedFunction() to enter the callee partition, or the callee after being called use CallTrustedFunction() to hand over to its

CallTrustedFuntion() makes sure that the caller gets the appropriate rights to make the call, e.g. changing the memory protection to the setting of the

3. The call of the function may be directly possible if the called function does not write to own data or calls other functions which write to such data. E.g. if the function just reads out a value and return it. Basically, such a function

This is due to the fact that the called service assumes that it has full access to module local data, which is not true if the call is performed from another partition because the memory protection settings are still those of the caller. In general there

partition. After entering the function can be called directly.

PartitionCanBeRestarted FALSE EcucPartitionBswModuleExecution TRUE

<span id="page-25-0"></span>**3.2.3 Crossing partition boundaries**

are 3 possibilities how the problem can be solved:

in a quite general view:

result

called function.

behaves like a library.

27 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 12: Details of QM calls ASIL** 

This stub function can be static or generated and belongs to the called module. It can

be seen as a new function entry of the called function of the ASIL module. The following message sequence chart shows the calling sequence. As you can see the stub itself also has two parts, one on the caller side and one on the callee partition.

Dependent on the mapping of the BSW modules to different partitions the right option has to be chosen. For all function calls between BSW modules located in different partitions which are synchronous, we will focus on the calling possibilities (2) and (3). Because as already stated QM modules are not changed, we have to encapsulate calls which are made from QM partitions to ASIL and vice versa. The ASIL module is always responsible to handle the boundary crossing since the QM module is not touched and does not know this border. This means that if the ASIL module is the caller, the boundary handling needs to take place on the caller side, and if the ASIL module is the callee, the boundary handling needs to take place on the callees side

The following descriptions focus on ASIL and QM BSW modules. Besides BSW modules also CDD might be included in the system. For CDDs the same rules and

**Figure 11: QM calls ASIL**

As already stated the QM module which performs the call is unchanged. Even more: The QM not even knows that the called function (module) belongs to a different partition. This means we have to encapsulate the called function into a stub which

restrictions apply (if not otherwise explicitly stated)

<span id="page-26-0"></span>**3.2.3.1 QM modules calls ASIL**

performs the boundary crossing.

unpack arguments and prepare call

pack results and INOUT / OUT parameter

call real function()

return from call()

ASIL module

28 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

CallTrustedFunction(MODULE\_REALFUNCTION\_ID,NULL)

Note that you have to init your own module application Id (or use directly the

return Modulemodule\_function\_real()

**Stub (caller side) Stub (callee side)**

CallTrustedFunction()

return to caller partition()

**Figure 13: Call sequence when a stub is used**

A static stub has to cover all situations. In our case the important issue is to find the caller partition in order to make type of call. The next code fragment shows an

The stub itself can be static (hand written) or generated based on the available configuration information. The next two sub chapters are detailing the different

Unpack results

Pack arguments

**sd Stub call to ASIL**

approaches.

{

**3.2.3.1.1 Static stub**

example of a static stub:

} else {

…

 } }

StdReturnType module\_function()

{ /\* direct call possible \*/

 runId = GetCurrentApplicationId(); if (runId == *module\_applicationId*)

generated application name)

**3.2.3.1.2 Generated stub**

QM module

module function()

return module function()

29 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 14: Configuration of SchM\_Call()**

If an optimized version of the stub shall be generated the generator needs all information (e.g. who calls the function) in order to create the best code. If

generate the code at all or the code may fail during runtime.

partitions on different cores.

configuration of SchM\_Call():

[3.2.2.](#page-24-0)

information is missing or incomplete the generated code might either not be able to

AUTOSAR has an abstraction for calls between different partitions. This method is used in multicore systems to allow modules a communication between different

The mechanism used by the generated code is offered by the SchM: SchM\_Call(). The SchM\_Call() will then be mapped within the SchM to one of the methods listed in

**Who will call the function (and use the stub)?**

For finding the best method for crossing the boundary the central question is:

This information must be provided by the user via the SchM configuration. The configuration consists of caller, callee and references to their modules (and also

implicit to the partitions). The following diagram from the RTE shows the

30 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

detect any difference when called from an ASIL function or from a QM function in the

same partition, it must be called as would the call be locally performed.

**Figure 15: ASIL calls QM**

This chapter covers now the direction of an ASIL caller and a QM callee. Here the ASIL module already knows that a boundary crossing is required. (Otherwise the called QM function would be an ASIL function). Since the QM function shall not

Based on this information and the information where a BSW module is placed, the

E.g. if there is only one stub user and this user is placed in the same partition as the called BSW module a direct call is possible. Example of a stub using SchM\_Call():

The approach to generate a stub has some limits which need to be considered during

integrator code since this code does not belong to any BSW module and does not have any configuration (EcuConfiguration) and module (BSWDT) information which could be used. In such cases a hand written static stub has to be used.

called by different callers, the generated part of the stub cannot distinguish which SchM\_Call() is required for which caller. In such cases a static stub is required.

Note: If also the QM caller would use a SchM\_Call() instead of the real function name the stub could be avoided completely. But this would contradict the target to reuse

Calls from integrator code: A configuration via SchM\_Call() is not possible for

(void) SchM\_Call\_target\_module\_function(&r);

A SchM\_Call() configures exactly one caller-callee relationship. If a function is

SchM can generate optimized version of the SchM\_Call().

Std\_ReturnType module\_function()

Std\_ReturnType r;

system development:

Return r;

{

}

existing QM code unmodified.

For parameter handling see [3.2.3.5.](#page-32-0)

<span id="page-29-0"></span>**3.2.3.2 ASIL calls QM partition** 

31 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Note that independent of the technical solution it needs to be checked whether such

**Figure 17: Call sequence when a wrapper is used**

We can again differentiate in a static wrapper and wrappers which are generated out

As a consequence of this we need again a code fragment which performs the real

**Figure 16: Wrapper for ASIL calls to QM**

This wrapper function can be statically or dynamically generated and belongs to the

message sequence chart shows the calling sequence, when CallTrustedFunctio() is

ASIL module QM module

**Wrapper (callee side)**

> Unpack arguments and prepare call

> > Call real function()

return from call()

Pack results and INOUT and OUT parameters

caller module but is partly executed in the partition of the callee. The following

Pack arguments

CallTrustedFunction()

return of CallTrustedFunction()

Unpack results

call. This code fragment in this case is named wrapper.

**Wrapper (caller side)**

calls are allowed within the project specific safety goals.

module function()

return from wrapper()

of the configuration.

used:

**sd Wrapper Call to QM**

32 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

If the wrapper shall be generated the generator needs specific information in order to create the best code. If information is missing or incomplete the generated wrapper

Like the stub handling In [3.2.3.1](#page-26-0) we can use the SchM\_Call() service to hide the partition transitioning. In contrast to the stubs we need not to focus on possible users of the wrapper – the users are just the ASIL module functions – but on the called function. This means we have to find out the callees partition in order to make the

(parameter EcucPartitionBswQmModuleExecution ist TRUE) and know where

 Calls to integrator code: A configuration via SchM\_Call() is not possible since the integrator code does not belong to any BSW module and does not have any configuration (EcuConfiguration) and module (BSWDT) information which could be used. In such cases a separate static wrapper has to be used to encapsulate calls from integrator code and the integrator code need small changes, e.g.

right call. Since we only support one QM partition, we can just look this up

changing the name of the called function to avoid name clashes.

The following code fragment shows a possible wrapper in case only one "user" calls

CallTrustedFunction(MODULE\_REALFUNCTION\_ID,NULL)

void TRUSTED\_call\_function (TrustedFunctionIndexType a, parameter\_struct \*local\_struct)

the function (in other cases the buffer handling needs to be extended).

This is the second part of the wrapper which is located in the callee partition:

function\_return\_value = function();

In the example the CallTrustedFunction() mechanism is used:

return function\_return\_value;

uint8 function\_return\_value;

uint8 wrapper\_function()

**3.2.3.2.1 Static wrapper**

/\* … \*/

{

}

{

}

**3.2.3.2.2 Generated wrapper**

return;

the call must be performed.

There is also one limitation of this approach:

code might fail.

33 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

For parameter handling see [3.2.3.5.](#page-32-0)

The case of an ASIL to ASIL call can be seen as a combination of [3.2.3.2](#page-29-0) and

this glue code. In an ASIL system the glue code is normally provided by those

For the generation of the glue code the following limitations exist:

[3.2.3.1.](#page-26-0) Also here a generic glue code might be needed if the modules are not placed in the same ASIL partition. In this case either the caller or the callee have to provide

modules which have the higher ASIL. The glue code can be created statically or can

 Calls to integrator code: A configuration via SchM\_Call() is not possible since the integrator code does not belong to any BSW module and does not have any configuration (EcuConfiguration) and module (BSWDT) information which could

o Either a static glue code has to be used to encapsulate calls from/to

changing the name of the called function to avoid name clashes. o or offer vendor specific configuration parameter which holds per callout a reference to the OsApplication where the integration code is placed.

generic and function pointers are used for the call, e.g. in the PDU Router) we need a dedicated vendor specific configuration parameter for the ASIL module

This caller-callee combination is not supported by AUTOSAR. Reason is that this is not possible without changing an existing QM module. Therefore, only one BSW QM

In the previous sections we showed how a call to a function in another partition can be made. Besides the real call mechanism there is another important topic and this is the passing of parameters to the callee and passing results back to the caller. The question behind this is: How does the callee access these parameters and how can

AUTOSAR differentiates between IN, OUT and INOUT parameters which are passed. IN parameters are not critical, because they are normally passed by value and even for cases where a by reference passing is done the callee is not allowed to write to them. This means that they do not pass any information back to the caller. OUT and INOUT parameters are used to return results from the callee back to the caller. The question now is: how can these values passed back to the caller if callee

If we know only the address of the callee (this can happen if the interface is

which provides the information in which partition the callee is located.

partition is supported. Hence all these calls are partition local.

integrator code and the integrator code might need small changes, e.g.

**3.2.3.3 ASIL calls ASIL**

be used. In such cases

**3.2.3.4 QM calls QM**

<span id="page-32-0"></span>**3.2.3.5 Parameter passing**

results be propagated back to the caller.

and caller are not in the same partition.

In general the following methods are possible:

be generated.

34 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

1. If caller and callee are in different partitions the callee works on a copy (for

the values are copied back. For the inter partition communication of data

2. A hardware specific solution: In such cases a copy / extra buffer is avoided by using dedicated hardware features of the used microcontroller which guarantee freedom of interference. E.g. If the hardware allows for private shared memory

In the following we will show how (1) works. Option (2) depends on the used

an example how the parameter passing works (case: ASIL calls QM)

Std\_ReturnType \_Dem\_GetOperationCycleState(

/\* setup params struct with arguments \*/

IocReceive\_VALUEGETCYCLESTATE(state);

Dem\_OperationCycleStateType\* state)

hardware and is not standardized in AUTOSAR. The following code fragment shows

ret = CallTrustedFunction(GETCYCLESTATE,&params)

IocReceive\_RETURNVALUEGETCYCLESTATE(&ret);

can be avoided by copying such that only read access is needed.

areas between caller and callee.

/\* caller side code \*/

if (ret == E\_OK)

return ret;

uint8 id,

{

….

{

}

}

INOUT data) or empty space (OUT data) and when returning back to the caller

AUTOSAR offers the IOC mechanism of the Os. However, often usage of IOC

35 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Note that the above example is quite typical for AUTOSAR inter-partition calls. It assumes that the lifetime of the buffer is equal to the duration of the called function. If this is different, e.g. one function which just provides a buffer and another function at a later time indicate that the buffer is now ready (example: NvM read mechanism) an

localreturn = Dem\_GetOperationCycleState(localid,

IocSend\_RETURNVALUEGETCYCLESTATE(localreturn);

&localstate);

void TRUSTED\_GETCYCLESTATE(TrustedFunctionIndexType a, parameter\_struct \*local\_struct)

In AUTOSAR the access to peripherals or hardware is limited to BSW modules.

hardware registers or execution of privileged instructions.

If parts of the BSW are now running in a partition where the memory protection is enabled the full access to hardware is normally no longer possible. In such cases a

and may perform further initialization of registers - IO drivers need to access their part of the hardware.

- The Os switches between different contexts and need to read/write the context registers. Also interrupt locking requires normally access to

- During startup the Mcu driver needs to enable the microcontroller clocks

1. "CDD approach": Create a piece of code which access the required hardware and map this code to a trusted OsAppication with memory protection disabled. This allows the code to have full access. From within your BSW module all hardware access must then call this small piece of code. In this case this code

2. "Hardware approach": If possible map the hardware registers into the address space of the partition which requires the access. This normally opens the access to these registers for the BSW modules which are located in the partition. The availability of this method depends strongly on the used microcontroller and the capabilities of the memory protection unit.

adoption is needed.

return;

return;

- …

<span id="page-34-0"></span>**3.2.4 Access to peripherals / hardware** 

/\* callee side code \*/

 Std\_ReturnType localreturn; uint 8 localid;

Dem\_OperationCycleStateType localstate

/\* setup parameters from local\_struct \*/

IocSend\_VALUEGETCYCLESTATE(localstate);

local\_struct.return\_value = function();

{

…

}

}

hardware access can be realized by:

has full access to hardware.

Typically only some of them require a real access, e.g.:

36 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 18: CDD approach**

executed before the memory protection scheme is started in the Os. Details can be

In AUTOSAR the startup is handled by the EcuM module. It takes care about the right order during system start. In an ASIL system the user has to take care that during startup no relevant data is overwritten or the issue is at least detected. Such faults can happen because the memory protection is not yet running because the Os is not yet started. The following figure from the EcuM shows the default sequence

Note that some modules typically have implicit access, because their code is

found in the next chapter.

**3.2.5.1 Startup** 

during startup.

<span id="page-35-0"></span>**3.2.5 Startup, Shutdown and Sleep/Wakeup**

Example for the "CDD approach": A CDD offers methods to read (peek) and write (poke) hardware registers. Note that in such cases it should be mentioned that additionally an access management is necessary ("Who is allowed to call these functions?") because otherwise you could not guarantee freedom from interference.

The CDD is mapped to an partition with full memory access.

37 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

- A BSW function may be executed with timing protection and may run out of time,

Nevertheless the use of more than one partition with BSW modules introduces some

- A BSW function located in a trusted memory protected partition may cause a

**Figure 19: Startup of ECU** As a general hint it is always good to minimize the amount of code which is executed before the Os starts. Depending on the ASIL it might be required to develop all code of the startup as ASIL or to find other ways to make sure that nothing bad happened

during startup e.g. by checking relevant data at a later point in time.

users are allowed to trigger a sleep / do a wakeup validation.

depending on the mapping – may cross partition boundaries.

For the shutdown we have to distinguish different scenarios. From AUTOSAR perspective the EcuM also handles the shutdown. Compared with the startup we have a situation where the memory protection is enabled also during shutdown.

In AUTOSAR EcuM takes also care for the sleep / wakeup handling. If a system has specific safety requirements in this area, also the EcuM shall take care. E.g. check if

When BSW modules are mapped to different partitions they do not change the overall AUTOSAR error handling. E.g. calls to Dem or Det still take place and –

**3.2.5.2 Shutdown**

**3.2.5.3 Sleep / Wakeup**

<span id="page-36-0"></span>**3.2.6 Error handling**

new fault scenarios:

memory violation.

causing a timing violation.

38 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

**Figure 20: Timing fault** Here a runnable of a SWC calls an AUTOSAR service and continues execution in the QM BSW partition. From here a call to an ASIL module located in a different partition is performed. Then – right within the ASIL module – the timing violation takes place. The ASIL module has no chance to detect the problem and the system will shutdown.

To avoid such scenarios, trusted OsApplications have the ability to delay timing violation up to the point when the causing task (or ISR) leaves the partition. If both BSW partitions have the flag enabled the timing violation is reported at the point where the call from the SWC to the BSW module returns. Then it causes a violation and may end with a restart of the QM Application partition. The advantage here is

that the BSW does not report the issue and there is no need for a shutdown.

- A BSW function may try to access some hardware registers where it has no

In AUTOSAR systems without BSW distribution these issues are normally not detected because the timing protection is not used for BSW tasks. This may cause problems during normal program execution probably or at a later point in time. In a partitioned system where the protection is enabled also for BSW modules the problems are detected and reported via the OsProtectionHook. Although it is possible to restart a single OsApplication, restarting of single BSW partitions is not possible, since the BSW as whole has too many dependencies between the modules. This means that also for partitioned systems a protection fault is fatal and will cause a restart of the system. The advantage is that the fault can be detected much earlier

From the errors mentioned in [3.2.6](#page-36-0) the timing faults are a special case since they

and the restart can be made in a more controlled manner.

may happen at any time. E.g. consider the following example:

access to.

<span id="page-37-0"></span>**3.2.7 Timing protection**

- …

39 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

The approach to separate BSW modules into different partitions works, but has

The feature can be enabled for each trusted OsApplication via the configuration

considerations made until now for both, safety and multi-core, are valid. In a multicore system, the BSW is assigned to core specific partitions. If safety is added, we have core specific QM partitions (one per core) and core specific ASIL partitions. The specific multi-core configuration parameters and the specific safety configuration parameters are independent and need to be set according to the multi-core

The main goal for BSW distribution within safety systems is the minimized effort if only (small) parts of the system need to be developed according to ASIL. The

drawback is that the protection schema causes additional overhead. The amount of time required for the overhead depends on the project and on the mapping of the

… as few as possible BSW partitions are used. Adding more partitions causes in

… mapping of BSW modules follows the "nearest" approach. This means that

 … the number of inter partition calls is minimized. The possibilities for the user are normally limited since AUTOSAR defines the interaction between the BSW modules. Nevertheless integrator code and CDDs can be written in such way that

 … specific hardware features are supported. E.g. if there is a possibility to have more memory regions by hardware they can be utilized to avoid copying data for OUT or INOUT parameters. Note that it is not enough that the hardware offers such mechanisms; the AUTOSAR vendor must also utilize it (e.g. by supporting

 … avoid IOC calls. IOC will always do a copy of your data. Thus avoiding calls to it will increase the performance. In general try to "pull" the data instead of "push", this means the caller shall (after return of CallTrustedFunction()) try to read the

modules with a high interaction should be placed in one partition. E.g. placing the whole communication stack in on partition is much faster than splitting it up and

BSW modules and the frequency of interaction between the partitions.

parameter OsTrustedApplicationDelayTimingViolationCall.

In case ASIL systems are implemented using a multi-core architecture, all

<span id="page-38-0"></span>**3.2.8 Combining Safety and Multi-Core**

respectively safety needs.

<span id="page-38-1"></span>**3.2.9 Performance Considerations** 

The overhead will be minimized if …

placing e.g. the PduR in a separate partition.

the number of such inter partition calls is minimal.

such features in the Os or memory mapping handling).

data. The buffer shall be on the callee side if possible.

limitations depending on the available hardware:

all cases more overhead.

<span id="page-38-2"></span>**3.2.10 Constraints**

40 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

 On some MCUs the access to registers is limited to specific processor modes. In such cases a peek/poke approach (see [3.2.4\)](#page-34-0) is usable but consumes more time than a direct access. The amount of time spend for these functions may be fine for startup or shutdown, but not during normal operation if performed

 Normally only write access is limited between (BSW) partitions. Sometimes even a read access to peripheral registers has write effects (e.g. reading the buffer of received characters). In such cases also the read access may be

 Sometimes the hardware does not support the use of memory protection while executing in privileged modes. In such cases it is recommended to run all partitions in non-privileged modes to use memory protection. The amount of

code which requires privilege modes shall be minimal in such cases.

Note that for those measures typically the MCAL vendor is responsible. This may

also apply for an MCAL qualified to an ASIL if the BSW is only QM.

with high frequency.

limited.

41 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

"Standardized BSW functional cluster"). It is very likely that modules of the

<span id="page-40-0"></span>**4 Outlook on Upcoming AUTOSAR Versions**

<span id="page-40-1"></span>**4.1 Known limitations**

standardized.

with a SchM\_Call().

functional clusters

In this chapter, we list changes to the distribution of BSW that may occur in the next backward incompatible release of AUTOSAR. Hence, the content of this chapter is not applicable to AUTOSAR 4.x implementations, but is supposed to show possible extensions and enhancements for future versions of AUTOSAR. Note that all these topics need to be considered in parallel, because definitions of BSW functional clusters and their standardized interfaces, which will be named "Standardized AUTOSAR BSW Cluster Interface" then, are needed to support a safety use case.

The support for Basic Software Allocation in AUTOSAR is currently limited to

following restrictions, which may not apply to future releases of AUTOSAR:

Communication between master and satellites is not standardized.

reused as is. If we would weaken this we can allow a more performant

There is only one QM BSW partition per core.

<span id="page-40-2"></span>**4.2 Inter BSW module calls in distributed BSW**

the call and can prepare the best environment for the call).

clusters can be allocated to the same or to different partitions.

standardized, just the technique is proposed here. Thus:

<span id="page-40-3"></span>**4.3 Standardized BSW functional clusters**

backward compatible changes (w.r.t. AUTOSAR 4.0.3). This currently results in the

BSW functional clusters and their AUTOSAR BSW Cluster Interface are not

Currently the BSW distribution has the constraint that existing QM modules shall be

communication between modules. E.g. it could be possible to include SchM\_Call()s directly at the caller and to avoid the stubs. (Typically the caller knows the context of

Also multi-core systems would benefit if all inter BSW module calls are encapsulated

BSW functional clusters are groups of functionally coherent BSW modules. Each BSW functional cluster includes a set of BSW modules. It is possible to have several functional clusters of the same type (e.g. several I/O clusters in different partitions), each using a different set of modules (e.g. IOHWA + ADC in one partition and IOHWA + ADC + DIO in the second partition). Each functional cluster has a "AUTOSAR BSW Cluster Interface", which is used to communicate with other

BSW functional clusters can be allocated to different partitions, and functional clusters of the same type can be available in several partitions. Different functional

The same functional cluster can only exist at most once in each partition.

But this whole cluster allocation and the resulting real interfaces are not yet

Upcoming versions of AUTOSAR may standardize one or more of the following: Define which modules are assigned to which BSW functional cluster (=>

42 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

same stack (for instance I/O services, I/O hardware abstraction and I/O

 Standardize communication between functional clusters of different types via "Standardized AUTOSAR BSW cluster interfaces", as shown in [Figure 21.](#page-41-0)

<span id="page-41-0"></span>**Figure 21: Standardized BSW Functional Clusters**

drivers) will be assigned to the same functional cluster.

43 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

Master Part of a distributed BSW module that coordinates requests by

All technical terms used throughout this document - except the ones listed here - can be found in the official AUTOSAR glossary [2] or the Software Component Template

A coherent group of BSW modules. The technique is proposed in

currently not standardized. A BSW functional cluster may be similar to what usually is called a "stack", but it would also be possible to combine several stacks into a cluster or to distribute a stack across several clusters. A BSW functional cluster includes the superset of modules, which can be part of the functional cluster, but not all modules need to be available in a specific implementation. In case the real allocation of BSW modules to BSW functional clusters is standardized in future, they probably will be named "Standardized

BSW functional clusters can be allocated to different partitions, and clusters of the same type can be available in several partitions (either on the same or on different cores). Different functional

Note: Contrary to ICC2 clustering, the internal structure and the interfaces between the modules within the functional cluster are not

affected by the BSW multi-core support in AUTOSAR 4.1.1.

Interfaces between BSW functional clusters resulting from a vendor/project specific definition of BSW functional clusters. The technique is proposed in this document in a vendor/project specific way. But the allocation of modules to BSW functional clusters and thus the resulting interfaces are not standardized yet (if possible at all). This term may be defined in an upcoming release of AUTOSAR

as "Standardized AUTOSAR BSW Cluster Interface" after

Contrary to the standardized AUTOSAR interfaces, AUTOSAR BSW Cluster Interfaces shall not be connected to SW-Cs or BSW modules

satellites and can filter or monitor incoming satellite requests. The

clusters can be allocated to the same partition.

this document, but a real allocation of modules to clusters is

QM Quality Managed (i.e. not developed according to ASIL

IOC Inter OS-Application communicator, part of OS

BSW functional clusters".

standardization.

on other MCUs.

<span id="page-42-0"></span>**5 Glossary**

Specification [3].

<span id="page-42-1"></span>**5.1 Acronyms and abbreviations**

ASIL Automotive Safety Integrity Level

requirements)

MCAL microcontroller abstraction layer

MCU microcontroller unit, µC

**Abbreviation Explanation**

<span id="page-42-2"></span>**5.2 Technical Terms**

BSW functional cluster

AUTOSAR BSW Cluster Interface

**Term Explanation**

master may work properly even if the satellites are not available. In future versions of AUTOSAR, where case partitioning may be used to enhance safety, it may be recommended or mandatory to locate the master in a partition with a high trust level, e.g. in a trusted

master and satellite is implementation specific. One possibility is that the satellite only provides the interfaces to the other modules and routes all requests to the master and answers back to the other modules. In a different scenario, the satellite can provide the full functionality locally and only synchronizes its internal states with the

Satellite Part of a distributed BSW module. The distribution of work between

master if necessary. Intermediate forms between these two scenarios are possible, but the satellites in general cannot work

partition.

without the master.

44 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

45 of 45 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR Confidential -

<span id="page-44-0"></span>**6 References**

AUTOSAR\_TR\_Glossary

[3] Software Component Template

[4] Concept Enhanced BSW Allocation

[2] Glossary

[1] Requirements on Basic Software Module Description Template

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CONC\_EnhancedBSWAllocation

[5] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager