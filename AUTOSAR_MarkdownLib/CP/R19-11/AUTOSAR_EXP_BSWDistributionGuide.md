Incorporation of concept "BSW

Changed Document Status from

Incorporation of concept "MCAL

Multicore Distribution"

Multicore Distribution"

Incorporation of concept

"Mechanisms and constraints to protect ASIL BSW against QM

Final to published

Editorial changes

Editorial changes

Minor clarifications

Clarified terms

Initial release

BSW"

1 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Document Title** Guide to BSW Distribution

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 631

2 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

3 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

1 [Introduction..........................................................................................................](#page-4-0) 5 2 BSW Distribution in Multi-Core Systems [.............................................................](#page-5-0) 6 2.1 Overview [......................................................................................................](#page-5-1) 6 2.1.1 [Supported Scenarios.............................................................................](#page-5-2) 6 2.1.2 [Performance Use Cases and Hardware Assigned to Different Cores](#page-5-3) ... 6 2.1.3 [Technical Overview...............................................................................](#page-6-0) 7 2.2 Parallel Execution of BSW modules [...........................................................](#page-9-0) 10 2.2.1 [Core-Dependent Branching.................................................................](#page-9-1) 10 2.2.2 Master/Satellite-approach [...................................................................](#page-9-2) 10 2.2.3 [Using the BSW Scheduler for Inter-Partition-Communication](#page-11-0) ............. 12 2.2.4 [Using Shared Buffers \(in systems without memory protection\)...........](#page-12-0) 13 2.2.5 Accessing Hardware/Drivers [...............................................................](#page-13-0) 14 2.2.6 [Concurrency safe implementation of modules](#page-13-1) .................................... 14 2.2.7 [Kernel based Master-Satellite Realization](#page-14-0) .......................................... 15 2.2.8 [Atomic Operations Library...................................................................](#page-16-0) 17 2.3 SchM Interfaces for [Parallel BSW execution..............................................](#page-17-0) 18 2.4 [Configuration of Basic Software in Partitioned Systems.............................](#page-18-0) 19 2.4.1 [Task Mapping......................................................................................](#page-18-1) 19 2.4.2 [General Configuration of Master and Satellites...................................](#page-23-0) 24 2.4.3 [Configuring the BswM \(per Partition\)](#page-23-1) .................................................. 24 2.4.4 Configuring the EcuM (per Core) [........................................................](#page-24-0) 25 2.5 MCAL Distribution [......................................................................................](#page-24-1) 25 2.5.1 Introduction [.........................................................................................](#page-24-2) 25 2.5.2 Assumptions of Use [............................................................................](#page-24-3) 25 2.5.3 [Constraints..........................................................................................](#page-25-0) 26 2.5.4 [Definition of MCAL Users....................................................................](#page-26-0) 27 2.5.5 [Multi-Core Capabilities Classification Criteria......................................](#page-26-1) 27 2.5.6 [Definition of MCAL Multi-Core Types](#page-27-0) .................................................. 28 2.5.7 Mapping [MCAL Modules to Multi-Core Types.....................................](#page-32-0) 33 2.5.8 [Seperation Stragies and Mapping of Elements](#page-34-0) ................................... 35 2.5.9 [Separation Strategies..........................................................................](#page-35-0) 36 2.5.10 Mapping of Elements [..........................................................................](#page-37-0) 38 2.5.11 Examples [............................................................................................](#page-40-0) 41 2.6 [Mapping Software to different Core Partitions............................................](#page-42-0) 43 2.6.1 Allocation with Global scope [...............................................................](#page-42-1) 43 2.6.2 Allocation with Local scope [.................................................................](#page-43-0) 44 2.6.3 [Allocation using Cloning capabilities](#page-44-0) ................................................... 45 2.6.4 [Applying MemMap to the according Multi-Core-Types........................](#page-45-0) 46 2.7 [Com-Stack Distribution...............................................................................](#page-45-1) 46 2.7.1 Introduction [.........................................................................................](#page-46-0) 47 2.7.2 Assumptions of Use [............................................................................](#page-46-1) 47 2.7.3 [Constraints..........................................................................................](#page-46-2) 47 2.7.4 [Functional Elements............................................................................](#page-47-0) 48 2.7.5 [Architectural Components...................................................................](#page-50-0) 51 3 [BSW Distribution in Safety Systems..................................................................](#page-53-0) 54 3.1 [General overview on safety........................................................................](#page-53-1) 54 3.2 [Safety solutions in AUTOSAR....................................................................](#page-53-2) 54 3.2.1 Some modules are always ASIL [.........................................................](#page-55-0) 56

**Table of Contents**

4 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

3.2.2 Overall configuration [...........................................................................](#page-56-0) 57 3.2.3 [Crossing partition boundaries..............................................................](#page-57-0) 58 3.2.4 [Access to peripherals / hardware........................................................](#page-66-0) 67 3.2.5 [Startup, Shutdown and Sleep/Wakeup](#page-67-0) ............................................... 68 3.2.6 [Error handling......................................................................................](#page-68-0) 69 3.2.7 [Timing protection.................................................................................](#page-69-0) 70 3.2.8 Combining Safety and Multi-Core [.......................................................](#page-70-0) 71 3.2.9 [Performance Considerations...............................................................](#page-70-1) 71 3.2.10 [Constraints..........................................................................................](#page-70-2) 71 4 [Outlook on Upcoming AUTOSAR Versions.......................................................](#page-72-0) 73 4.1 Known limitations [.......................................................................................](#page-72-1) 73 4.2 [Inter BSW module calls in distributed BSW................................................](#page-72-2) 73 4.3 [Standardized BSW functional clusters](#page-72-3) ....................................................... 73 5 Glossary [............................................................................................................](#page-74-0) 75 5.1 Acronyms and abbreviations [......................................................................](#page-74-1) 75 5.2 [Technical Terms.........................................................................................](#page-74-2) 75 6 [References........................................................................................................](#page-76-0) 77

5 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

This document is a general introduction to the distribution of BSW in AUTOSAR systems. It consists of two parts, one focusing on the distribution of BSW in case of

Chapter 2 guides to the development and configuration of AUTOSAR-compliant software for multi-core systems. As of release 4.1, it addresses the allocation of AUTOSAR BSW modules [1] to partitions on multi-core systems and their interaction only. The allocation of BSW modules to different BSW partitions allows for both

All concept parts of "BSW Multicore Distribution" which is described in chapters [2.2.8](#page-16-0) [Atomic Operations Library](#page-16-0) and [2.7](#page-45-1) [Com-Stack Distribution](#page-45-1) have the status "draft".

In chapter 3 the BSW distribution in safety cases is described. As of release 4.2 AUTOSAR allows to map BSW modules into different partitions and to protect those

Chapter 4 gives an outlook of possible future extensions in the area of BSW

A glossary of technical terms and a list of references to external information are

multi-core and the other focusing on distribution in case of safety.

enhanced functional safety and increased performance.

<span id="page-4-0"></span>**1 Introduction**

partitions against each other.

provided in chapters [5](#page-74-0) and [6.](#page-76-0)

distribution.

6 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

 To increase system performance and to reduce resource consumption in systems that are distributed over several cores, it may be necessary to allocate functional clusters of BSW modules to different cores, e.g.

<span id="page-5-0"></span>**2 BSW Distribution in Multi-Core Systems**

and an introduction to inter-partition communication.

This chapter contains a description of the supported scenarios for distributed execution of BSW modules on several partitions and cores and a number of use

It is possible to assign functional clusters of BSW modules (""BSW Functional

approach. Functional clusters to partitions may be assigned such that a BSW functional cluster is only available in one partition

There is currently at most one QM BSW partition per core.

future releases to help to provide freedom of interference.

In either of these scenarios, the following restrictions apply:

In doing so, it addresses the following essential features:

needs the system service.

partition.

introduces basic synchronization concepts applicable to distributed BSW execution,

cluster"), which are used by applications to access buses, non-volatile memory, I/O channels, and watchdogs, to different BSW partitions for safety or performance

a BSW functional cluster is available on all partitions with all interfaces

reasons. The clustering of BSW modules is currently not standardized. Except for the MCAL, parallel usage of the same type of functional clusters in different partitions ("duplication") is not generally supported, but it is possible by using a master satellite

 a BSW functional cluster is distributed over multiple partitions, possibly with partition specific subsets of functionality, to allow a high grade of concurrency.

With the aforementioned restrictions, AUTOSAR supports the scenarios listed above.

 All code for communication between BSW partitions can be generated for automatic adaptation to different system configurations. The cross partition communication mechanism can be generated with focus on efficiency, or, in

Efficient access to HW abstraction and drivers is supported in each BSW

In all scenarios, the communication between different module entities remains

<span id="page-5-3"></span>**2.1.2 Performance Use Cases and Hardware Assigned to Different Cores**

access to the peripheral hardware is assigned to multiple cores benefit from the

The following use cases are examples for how system performance can be improved by allocation of the BSW to multiple partitions and cores, and how systems where the

unchanged (in comparison to BSW running in a single partition).

allocation of the BSW to multiple partitions and cores.

 If access to system services (which are not part of a BSW functional cluster) is required, the according interfaces shall be provided to each BSW partition that

cases in which a distribution of the BSW can enhance performance. It also

<span id="page-5-1"></span>**2.1 Overview**

<span id="page-5-2"></span>**2.1.1 Supported Scenarios**

7 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

<span id="page-6-0"></span>**2.1.3 Technical Overview**

memory, I/O stack).

**2.1.3.1 BSW Functional Clusters**

Communication cluster

Memory cluster

I/O cluster

sections:

8 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

The allocation of BSW functional clusters to BSW partitions is determined by the usage of BSW modules by the application software. Functional clusters can be

The same functional cluster can only exist at most once per BSW partition.

The internal structure of a BSW functional cluster, including its internal

of the same module running in different partitions.

allocated to different BSW partitions, and functional clusters of the same type can be available in several BSW partitions. Different functional clusters can be allocated to

BSW functional clusters are used by applications or other BSW modules to access buses, memory, I/O channels and watchdogs, and they are usually required in one or

The introduction of BSW functional clusters does not change the existing AUTOSAR interfaces between the BSW and the RTE, which are mainly used to implement AUTOSAR services, i.e. to communicate with the application layer. It may however change the availability of standardized AUTOSAR interfaces on different partitions.

communication between BSW modules, and the communication with system services that the BSW functional cluster uses is not necessarily affected by the parallelization of the BSW, and it does not need to change. It may however be adapted, for example in order to fulfill special demands on concurrency like the support of different entities

The communication and synchronization between modules in BSW functional clusters of the same type (e.g. in two communication clusters to support a gateway functionality) is not standardized. It will be implemented by communication between entities (e.g. by a master and satellites) of specific modules, which can use nonstandardized interfaces for communication across BSW partition boundaries, see

Watchdog cluster

few BSW partitions only.

[Figure 1.](#page-8-0)

the same or to different BSW partitions.

9 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 1: Functional clusters of the same type**

partition/on a different core cannot be implemented as simple C calls to this function,

satellites of the same module on different BSW partitions using either client-server or sender-receiver communication. Details on this API of the SchM are explained in

The actual BSW partition for the handling of an RTE event is determined by its task mapping. Basically, if an event is mapped to a task, it is executed within the partition assigned to this task. If an event is not mapped to a task, it is executed within the same partition as the task that caused the event. Details on the task mapping are

Calls from BSW entities to other BSW entities are not mapped to a partition. They are executed wherever they are called. Therefore, several calls to a BSW function may

be processed in parallel on different partitions and cores. Consequently such functions must be designed and implemented carefully w.r.t. parallel execution in different partitions; if necessary, they shall be reentrant or concurrency safe.

<span id="page-8-0"></span>Modules that do not belong to BSW functional clusters (e.g. system services) will always be accessed within the same BSW partition where the BSW functional cluster is located. As the interfaces do not change, these modules must be locally available

Function calls to tasks that are supposed to be executed in a different BSW

The BSW Scheduler (SchM) therefore provides functions to invoke masters or

because these calls would be handled on the local BSW partition.

**2.1.3.3 Determining the Partition for Service Execution** 

in each BSW partition, if needed.

Section [2.2.3.](#page-11-0)

**2.1.3.2 Inter-BSW-partition communication**

described in Section [2.4.1](#page-18-1) of this document.

10 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**2.1.3.4 BSW partitions**

Only partitions that have the configuration parameter

application software components above the RTE.

<span id="page-9-0"></span>**2.2 Parallel Execution of BSW modules**

<span id="page-9-1"></span>**2.2.1 Core-Dependent Branching** 

<span id="page-9-2"></span>**2.2.2 Master/Satellite-approach** 

using the master/satellite pattern.

This is the chapter for developers of BSW modules.

implement a core-dependent branching for the MCAL.

e.g. two PduR masters for a distributed PduR gateway.

being one module entity in some respect:

partition communication.

vendor.

*EcucPartitionBswModuleExecution* set to true can execute BSW modules. Such partitions are called BSW partitions. BSW partitions may additionally contain

Because entities of the same module share the same implementation, even if they are running on different cores, different behavior cannot be realized by different code.

possible for example to use the core id for this, i.e. branch the control flow depending on the return value of the OS APIs GetCoreID(), or also GetApplicationID().

Another variant of implementing modules operating sharing the same implementation but running on different cores can be realized basing on a different core individual configuration. This requires to call the initialization routine Init() per core passing a pointer to the according configuration. This design pattern is considered as ideal to

Modules that need to be accessed in different BSW partitions can be implemented

functionality locally (e.g. local mode management for a complete application which runs in the same BSW partition) and only synchronizes its internal states with the master, if necessary. There might even be several masters for different functionality,

incoming satellite requests. The master and one or several satellites are treated like

Master and satellites are always vendor specific solutions, coming from the same

 The interfaces of master and satellite to other module entities in general are the same as specified in AUTOSAR for traditional modules. Master and satellite should provide the same APIs. This means that when migrating to partitioned systems, existing module entities can be replaced by a master and one or several satellites, in most cases without changing other modules. Exceptions might be module internal adaptations to additional delays which are caused by inter-

to the other modules. At the other extreme, the satellite can provide the full

The master coordinates requests from the satellites and can filter or monitor

The distribution of work between master and satellite is implementation specific. One extreme is that the satellite only provides the interfaces to the other modules in the same BSW partition, and that it routes all requests to the master and answers back

Instead, the specific behavior shall be determined by runtime information. It is

11 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

 Master and satellites have the same entry points in each BSW partition (i.e. they start executing the same functions from shared memory) and internally branch (e.g. by using the "GetApplicationID ()" API) to master or satellite specific code according to the OS-Application (partition) they run in. Depending on the build strategy, other implementations might be possible in multi-Core systems if each core can execute its own code. Also, satellites might share the same code without

As an alternate realization the master- satellite approach could be implemented in

implementation consists of the BSW module kernel only so that all requests can be exchanged with this kernel. This approach is considered as ideal for MCAL

direction (i.e. by both the master and the satellites), as well as from one satellite

 The communication between master and satellites can be implemented within one BswModuleEntity, or between different BswModuleEntities that belong to the

All interfaces between masters and satellites are only allowed to be connected

 Depending on the application, usage of master/satellite may be appropriate or not. For example, it may be more efficient to use separate, partition specific watchdog clusters, which work independently from each other, rather than using

 The master is the part of a distributed BSW module that coordinates requests by satellites and can filter or monitor incoming satellite requests. This may result in additional fault detection or fault mitigation mechanisms. Generally, all errors caused by distributed execution of a module should be handled module internally.

The master/satellite implementation is the standard solution for system services in

Specific drivers also might have to provide local satellites, if the hardware can only be accessed from a different core. The standard solution, if possible, is to execute the same multi-core reentrant function in each partition and to separate the data to work on into disjoint sets, one for each partition. For example, the COM module may work on all IPDUs assigned to the bus that the BSW functional cluster of this module belongs to. Concurrent access to the same hardware or shared data needs to be

implemented as master/satellite, if the BSW functional clusters are duplicated and the entities in different BSW partitions need to be synchronized or need to exchange data. This might apply to the Watchdog Manager, the NVRAM manager, and to network and state managers in duplicated communication clusters. COM modules also might need to have a master and a satellite to implement cross partition gateway

In specific cases, modules within BSW functional clusters also need to be

the Watchdog Manager in a master/satellite approach.

a way that the master is realized as a satellite too, while the real master

 The communication between master and satellites is not standardized. It is considered to be module-internal and is not visible to other modules. The communication between master and satellite can be initiated in either

further branching.

implementations.

to another one.

same BSW module.

partitioned systems.

functionality.

within the same distributed module.

protected, e.g. by ExclusiveAreas in this case.

12 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-11-0"></span>**2.2.3 Using the BSW Scheduler for Inter-Partition-Communication**  The BSW Scheduler (SchM) provides a number of functions to support

precisely, it provides the following methods to handle synchronous and

BSW itself.

or

partition boundaries.

partition boundaries.

<data>)

<data>)

communication between BSW module entities that are executed in parallel. More

asynchronous calls (including callbacks) as well as sender-receiver communication.

The functionality is generally similar to that of function calls between SWCs and the BSW. However, because the RTE may not be available at certain points of time (especially during startup of an ECU), this functionality must be available within the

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

Std\_ReturnType SchM\_Send\_<bsnp>[\_<vi>\_<ai>]\_<name>(IN

Std\_ReturnType SchM\_Result\_<bsnp>[\_<vi>\_<ai>]\_<name>(

returned by the called service. For asynchronous client-server-operations and

[OUT <typeOfReturnValue> returnValue]

13 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 2: Invocation of same service on different cores**

<span id="page-12-1"></span>[Figure 2](#page-12-1) shows the example of a service "X", where the same API and the same code is called directly by the RTE on different cores. This is the default, if the services (respectively the OperationInvokedEvents) are not mapped to a task.

The code must be reentrant and concurrency safe, which means that all access to data must be protected against concurrent access by the same or by a different entity

In this example, the same service "X" (BswCalledEntity) writes into a module internal

(BswSchedulableEntity), which is mapped to a task, reads the data from the buffer for further processing. In order to prevent read/write-conflicts, this "main function"

data buffer accessible from core 0 and from core 1. A "main function"

must be protected from reading the buffer while it is written.

Read data from a sender-receiver link between BSW modules, possibly

In systems without memory protection between the BSW partitions, system services

The services and other called entities might work on module internal data, which is shared between different entities of the same module. All access to such data must be protected by ExclusiveAreas. Appropriateness of concrete protection mechanisms depends on the possible kinds of access. For example, concurrent writing generally needs to be prohibited, whereas concurrent reading may be acceptable, as long as

and all BswCalledEntities can be called directly in every partition, including the complete call tree. This requires a reentrant, concurrency safe implementation.

BswSchedulableEntities are located on one core only and process the data

<span id="page-12-0"></span>**2.2.4 Using Shared Buffers (in systems without memory protection)**

crossing partition boundaries.

only one partition writes at the same time.

periodically or event driven.

of the same module.

14 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

possible, including preemption and parallel execution on multi-core systems.

This can be considered a special case of the generic master/satellite approach for

The advantage of this approach is that the original, unchanged modules can be used, as long as they are implemented concurrency safe, which is usually the case for single core already, if different entities of the same module work on the same data, as shown in the example for core 0. Compared to the AUTOSAR R4.0 solution, where all service calls have to be routed to the master core, the performance can be improved considerably without much effort (assuming there is no need to do cross-

The following must be considered for a concurrency safe, reentrant implementation:

BswCalledEntities that are available to CDDs can also be called directly by the CDD.

Spinlocks. A protected spinlock is an exclusive area that has "OS\_SPINLOCK" as its value of "RteExclusiveAreaImplMechanism". This kind of exclusive areas is available for controlled access by BSW modules only. Protected spinlocks are handled by the

 Access to all shared resources, e.g. buffers, is protected by ExclusiveAreas. Call trees can be made multi-core safe, if either called entities are safe, or calls are protected by ExclusiveAreas (if lock times stay within a specified limit).

The SchM must support cross core ExclusiveAreas, implemented by protected

BswModuleEntities of the MCAL (drivers) shall be accessed in the following way:

single core only. So the FLS driver is available on exactly that core.

<span id="page-13-1"></span>**2.2.6 Concurrency safe implementation of modules**

these modules may be achieved by different mechanisms.

Any BSW required by the application shall be accessed in the BSW partition

where the caller is located. For example I/O drivers such as DIO, ADC and PWM can be used by any core / partition. These are either realized as master/satellite implementation or as a redundant implementation per core basing on atomic

The detailed realization of the MCAL multi-core approach is described in chapter [2.5](#page-24-1)

Concurrency safety of BSW modules respectively the functions implemented by

Generally, the following levels of reentrancy can be distinguished according to (TPS\_BSWMDT\_04103). The concrete level of a BswModuleEntity is defined in the

**Multi-core reentrant:** Unlimited concurrent execution of an interface is

 Access by the BSW functional cluster within the BSW partition where the caller is located. So for example the FLS driver belongs to the BSW functional cluster "Memory". In case of NVM access, the NVM module might be provided on all cores as a master/satellite implementation. The master uses the FLS driver on a

systems without memory protection between the BSW partitions.

core communication later).

The same rules apply as in R4.0.

<span id="page-13-0"></span>**2.2.5 Accessing Hardware/Drivers** 

Basic Software Scheduler.

access to the hardware.

optional attribute "reentrancyLevel".

MCAL Distribution.

15 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

In the second step the SW designer needs to select an according BSW distribution

Multi-Core Mechanism

Data Lock Lock

This level can be either achieved by mutual exclusion when entering critical regions, or by the absence of such regions, for example if there are no shared

 **Single-core reentrant:** Pseudo-concurrent execution (i.e. preemption) of an interface is possible on single core systems. This is the highest level of reentrancy defined by AUTOSAR 4.0.3. Because it does not explicitly cover multi-core systems, "concurrency safe" has been introduced additionally. This level can generally be ensured by the same mechanisms as "concurrency

safe", but they must be ensured to work across core boundaries. **Non-reentrant:** Concurrent execution of this interface is not possible.

warranty that the module will uphold its desired behavior. In this case, correct behavior shall be ensured by the usage of the module, for example if the caller(s)

distribution of the according BSW module as a guidance for similar cases.

If a module that is not concurrency safe is invoked in different partitions, there is no

One way of realizing the master-satellite concept is the implementation of a module split into kernel and according interfaces, which are provided for all partitions the module shall be used from. The focus of the chapter is to describe the idea of the

In a first step the service API's are categorized, e.g. according to MCAL distribution

Service API which are required by one partition only (e.g. initialization,

Service API required by multiple cores / partitions for triggering and reading /

Global Scope

Global

Interface Code

USER\_TRIG\_API

USER\_RW\_API (Read/Write)

(Trigger)

resources (including hardware and memory).

prevent parallel execution by using exclusive areas.

<span id="page-14-0"></span>**2.2.7 Kernel based Master-Satellite Realization**

This will lead to the following BSW module architecture:

KERNEL\_API (Trigger)

pattern for each service API following the below listed categories:

CONTROL\_API (e.g. Init, Shutdown)

concept:

Local Scope

writing of data

shutdown)

Local Kernel

16 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Note that the USER\_TRIG\_API is available to any partition, so these are also used if the call is done from the same partition where the kernel resides. The KERNEL\_API

Trigger a control flow from service API to kernel API (if required including

Write a symbol to a global buffer, which is later-on polled by the kernel

For reading and writing data, one will typically implement according get and set operations into the interface part of the BSW module, adding an according data

For transferring control flow, one will implement on the one hand side the user API operation and on the other hand the same operation inside the kernel API. The relation can be 1:1 (one user API matches one kernel API) or n:1 (several user API

All local API have to be allocated with local core scope and all global API with global

Applying this idea to the PWM driver, one would get the following API distribution:

Pwm\_Init local (same partition as kernel) Pwm\_DeInit local (same partition as kernel) Pwm\_Main\_PowerTransitionManager local (same partition as kernel)

USER\_RW API Access / Core Scope Pwm\_GetOutputState read global data Pwm\_GetCurrentPowerState read global data Pwm\_GetTargetPowerState read global data

Pwm\_GetVersionInfo read static information

is done from the same partition where the kernel resides.

Pwm\_DisableNotification write to global data (atomic flag) Pwm\_EnableNotification write to global data (atomic flag)

User trigger API with global scope and related kernel API with local scope: USER\_TRIG\_API / Global Scope KERNEL\_API / Local Scope

Pwm\_SetOutputToIdle() Pwm\_Kernel\_SetOutputToIdle()

Pwm\_SetPowerState()\_ Pwm\_Kernel\_PowerStateManager() Pwm\_PreparePowerState()

Pwm\_SetDutyCycle() Pwm\_Kernel\_SetValues() Pwm\_SetPeriodAndDuty()

Note that these API's are available to any partition, so these are also used if the call

Note that these API's are restricted to the local kernel partition. The task calling the transition manager needs to be scheduled within the same partition / on the same

data)

match one kernel API).

Read of a symbol from a global buffer

protection mean (e.g. spinlock) if necessary.

(AUTOSAR\_SWS\_MemoryMapping).

User read/write API with global scope:

Control API with local scope:

core.

core scope applying the memory allocation specification

CONTROL API Core Scope

17 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Introducing the BMC Libray, AUTOSAR now provides a multi-core atomic library. The interfaces of this library cover similar use cases / interfaces as the C11 standard

Core 2 Core 3

1. All user callbacks shall be called in the local partition. The user needs then to provide similarly a service API with global scope, which can be called. This is useful as the implementer of each BSW module or CDD knows ideally how its module is designed. Doing the other way around could waste CPU resources instead as caller and called module might implement the partition transfer

2. It is strongly not recommended to apply this or other master-satellite concepts for crossing partitions on the same core, e.g. motivated by safety, as this will

When choosing the according protection and multi-core means one shall always try to achieve a blockade free implementation to allow parallel operation along multiple

USER\_API<sup>s</sup> USER\_API<sup>s</sup>

however is not accessible to the user. It is internal only. The calls from the local

Finally, the picture below shall summarize the interface availability along the cores / partitions for the given example, while the kernel API is hidden inside the BSW

Core 0 Core 1

USER\_API<sup>s</sup> USER\_API<sup>s</sup>

Global Code

partition are passed through the USER\_TRIG\_API.

CONTROL\_API

Local Code

The following points shall be noted in addition:

also waste CPU resources.

atomic library (<http://en.cppreference.com/w/c/atomic>).

<span id="page-16-0"></span>**2.2.8 Atomic Operations Library**

twice.

cores.

module not visible to the outside.

18 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

The library shall support developers implementing efficient lock-free implementations and so ease the implementation of distributed BSW (Master/Satellite) without the use

Atomic operations typically perform a read-modify-write sequence on a memory address. For example, an atomic increment loads a value, increments it, and stores the result in such a way that no other thread can modify the value in the middle. So, a cross-core set request can be realized with atomic operations in an efficient way.

This chapter describes the extensions to the SchM required by the concept

reasons of performance, BSW modules use the SchM for communication.

implement the methods SchM\_Call, SchM\_Result, SchM\_Send and

SchM extensions from a BSW developer's point of view.

sender-receiver connections that cross partition boundaries.

IOC for inter-partition communication.

For the distribution of BSW modules across several partitions, the SchM shall

SchM\_Receive, which are used to handle service calls and callbacks as well as writing data to and reading data from a sender-receiver connection. For details on the

signatures of these functions, please refer to Section [2.2.3,](#page-11-0) which describes the

The Inter-OS-Application Communicator (IOC) shall be configured to provide

The SchM can use IocSend (a direct call to the OS) to send data in inter-partition communication. Other RTE internal mechanism might not be available during startup.

IocSend\_<Id> functions with a uniquely determined <Id> for all client-server and

Analogously, the SchM shall use IocReceive to receive data from inter-partition communication, and the IOC shall provide the corresponding IocReceive\_<Id>

The following frame contains some pseudo code snippets that show how to use the

The Basic Software Scheduler (SchM) is responsible for handling the inter-partition communication between BSW modules. This is conceptually similar to the handling of inter-partition communication between SW-Cs by the RTE. Because the BSW modules are arranged below the RTE in the AUTOSAR architecture however, the communication must be available before the RTE is available. Therefore and for

<span id="page-17-0"></span>**2.3 SchM Interfaces for Parallel BSW execution**

of a heavy weight mutex.

"Enhanced BSW allocation".

functions.

19 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-18-0"></span>**2.4 Configuration of Basic Software in Partitioned Systems**

Std\_ReturnType SchM\_Receive\_Data\_Src\_DstN(char \*str){

Std\_ReturnType SchM\_Send\_Data\_Src\_DstN(char \*str){

(including instances of subclasses of BswEvent) is assigned to a BswSchedulableEntity, which is started upon occurrence of the event.

SchM\_Receive\_Data\_Master\_Sat1(data);

/\* do something with data \*/

The parallelization of BSW modules introduces several new subclasses of BswEvent to the AUTOSAR metamodel. These classes are shown in [Figure 3.](#page-19-0) Each BswEvent

This is the chapter for integrators.

 IocSend\_1(str, 5); ActivateTask(TASK1);

IocReceive\_1(str);

void some\_BSW\_function(){ char \*str = "some text";

SchM\_Send\_Data\_Src\_DstN(str);

<span id="page-18-1"></span>**2.4.1 Task Mapping**

TASK(TASK1){ char data[20];

}

}

}

}

<span id="page-19-0"></span>20 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 3: Events triggered by the invocation of BSW functions**

21 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-20-0"></span>**Figure 4: Modeling partition specific properties of entities using BswDistinguishedPartitions**

A more fine grained description of the partition specific behavior of an entity can be

BswDistinguishedPartition is the abstract representation of a partition, which allows to the mapping of a specific BswEvent, BswModuleCallPoint or BswVariableAccess to a set of abstract partitions. The representation of a partition at this point is an abstract one in the sense that it is part of the BSW module description (according to the module description template), whereas a concrete partition is determined at ECU

BswModuleEntity aggregates a dataSendPoint with a contextLimitiation to partition 1

described by the use of BswDistinguishedPartitions, as shown in **[Figure 4](#page-20-0)**. A

For example, if a module entity running in partition 1 provides data via a VariableDataPrototype to the same entity running in partitions 2 and 3, the

and a dataSendPoint with a contextLimitation to partitions 2 and 3.

configuration time.

22 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**[Figure 5](#page-22-0)** shows the corresponding excerpt from the AUTOSAR metamodel.

The actual partition for the handling of an event is determined by its task mapping.

23 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-22-0"></span>**Figure 5: Mapping OperationInvokedEvents to tasks**

24 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

<span id="page-23-0"></span>**2.4.2 General Configuration of Master and Satellites**

to be *concurrency safe*

BSWEvents referring to the same entity

master and satellite need to be configured.

<span id="page-23-1"></span>**2.4.3 Configuring the BswM (per Partition)**

managers, for instance) on the same partition.

correct configuration of the BswM can be determined.

least *reentrant*.

w.r.t. their configuration.

BSW modules to partitions.

to multiple partitions are

task is:

25 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

To apply the MCAL distribution several assumptions of use shall be given, to define

A reference BswMRequestRemoteMode in the container

partition, which is used to propagate mode requests.

BswMBswMModeSwitchNotification in the container

References BswMBswMModeRequest and

that another BswM has switched a mode.

<span id="page-24-0"></span>**2.4.4 Configuring the EcuM (per Core)**

EcuMFlexUserConfig of the EcuM configuration.

all remaining cores with all their satellite EcuMs.

the implementation of the required functionality.

the boundary conditions of the MCAL environment:

modules and not mentioned furthermore in the chapter below.

<span id="page-24-1"></span>**2.5 MCAL Distribution**

<span id="page-24-3"></span>**2.5.2 Assumptions of Use**

<span id="page-24-2"></span>**2.5.1 Introduction**

available in the partition this BswM is running in.

BswMAvailableActions. This action indicates a call to a BswM in a different

BswMModeRequestSource. The BswMBswMModeRequest indicates that the

(ECUC\_BswM\_00980, cf. [5]). BswMBswMModeSwitchNotification indicates

All functions listed in an action list that is processed by a BswM entity must be

source of a mode request is a BswM running in a different partition

On systems with distributed BSW there is one EcuM per core (even if there are multiple BSW partitions on that core). In other words, on every core there shall be one and only one partition that runs the EcuM. The partition running the EcuM is determined by the EcuMFlexEcucPartitionRef, which is specified in the container

On architectures with a sequential start of cores, there is one designated master core

Because it is required to provide access to hardware features from several cores and

distribution of MCAL modules is not identically done for all MCAL modules but needs to follow the needs of the functional clusters described in the chapters before. The following chapters shall guide through the classification of the required multi-core capabilities, introduce an according multi-core type which is assigned to the

individual modules. Furthermore some basic design patterns shall be shown to allow

It shall be noted that the introduction of the multi-core MCAL requires the introduction of asynchronously behaving interfaces to enable non-blocking parallel execution on multiple cores. These are introduced to the individual SWS of the affected AUTOSAR

partitions the MCAL functionality needs to be provided to exactly that core it is required and where it is useful to provide the functionality. So consequently the

in which the boot loader starts the master EcuM via EcuM\_init. The EcuM in the master core starts some drivers, determines the Post Build configuration and starts

On architectures where all cores are started at the same time, core dependent branching within the EcuM\_init function can be used to achieve core-specific behavior. This can in turn be used to identify the EcuM master (running on the master core), which is responsible for the EcuM initialization on the slaves.

26 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

required to introduce cross-core means. Besides the usage of atomic

1. A multi-partition (multi-application) AUTOSAR operating system is required to

2. The hardware implementation shall allow a mapping of peripherals at least to cores. In future it is expected that hardware implementations allow a mapping

3. It shall be possible to route hardware and software interrupts to one partition

4. Service modules which are required by the MCAL drivers shall support multicore use-cases by being able to accept calls to their service API's on

Furthermore it is assumed that a multi-core microcontroller is used however this is not mandatory as the concept provides an identical set of service API's regardless whether it is a single- or multi-core implementation. Additionally it is possible to

realize mixed ASIL systems with segregation in space and time where the mappable MCAL elements are assigned to the different partitions respecting the safety integrity

concept, MCAL elements can be individually assigned to the two partitions and thus

To realize the concept further constraints are defined to prevent inefficient and multicore blocking implementations. In this sense it is especially important to consider that

1. Access Serialization on a single core: For single-core systems concurrency problems are well understood and mitigated by exclusive areas, which limit concurrent access to one process at a time. This is typically done by locking interrupts, employing OS resources or creating a non-pre-emptive scheduling.

This effectively means access-serialization of the different processes. 2. Access Serialization across cores: Since exclusive areas only have a core-

wide scope, they are not sufficient to prevent concurrent access in multi-core environments. But as soon as it is required to access the same resource (e.g. by access to the service API's, processing of the ISRs and main-functions) it is

resources, the worst – because blocking – one would be the introduction of a

it is not sufficient anymore to implement exclusive areas on a single core but to additionally ensure an access serialization in case resources need to be shared

An example is a system with two partitions on one core which both access the MCAL. Without this concept, the driver must belong exclusively to one of the partitions, making partition crossings execution time expensive. With the new

support the use cases defined within this concept.

or at least a dedicated core (for further routing by the OS).

respectively by any core. The relevant services are:

to cores and partitions.

level of the resulting MCAL implementation.

eliminating the need to cross partition boundaries.

across several partitions distributed to several cores.

 Det Dem EcuM Os SchM NvM

<span id="page-25-0"></span>**2.5.3 Constraints**

cross-core exclusive area by using a semaphore (spin lock) which would block several cores. Instead a better option would be a classical master-satellite

As a summary, exclusive areas could technically be extended for multi-core scope

So the MCAL multi-core support needs to be provided independently of the RTE to

The following paragraphs are given to unify the understanding the required multi-core

To classify the multi-core capability of a MCAL module it is first essential to

1a: Local service API's (executable on one core only)

**2.5.5.2 Criteria 2 – MCAL Kernel Execution Context**

2a: One Local kernel (executable on one core only)

**2.5.5.3 Criteria 3 – HW Elements Mapping**

mapping. The following cases are defined:

2b: Global (distributed /shared) kernel (executable on any core)

As a third point one needs to consider the scope of mappable elements, refer to section 4.1.3, including its data to the according kernel instance. Taking this aspect into account, one extends the classification according to the hardware capabilities in terms of mapping of HW peripherals to cores. Here not only the pure hardware capability needs to be considered but also the performance impact of the according

understand the user expectation in the sense of "from what core the service API's shall be reachable". Out of this definition the following two cases can be derived:

1b: Global (distributed /shared) service API's (executable on any core)

Secondly one needs to understand where the MCAL module kernel shall ideally reside/located to limit the side effects of collisions on busses and bridges due to

concurrent access to HW peripherals from several cores. Defining a local kernel does not exclude a multiplicity, to e.g. provide several kernels dealing with independent peripheral modules or core individual resources. The following cases are defined:

however these would be implemented, but these would cause a significant performance drawback as two or even multiple cores would be blocked. So the concept will describe according design patterns showing the optimal protection

implementation basing on a proprietary – lean – IOC.

means aligned to the defined multi-core types within this chapter.

There are the following different MCAL users to be considered: Application SWC (above the RTE) via IoHwAbstr

CDD or BSW Module (below the RTE)

capabilities from different point of perspective.

**2.5.5.1 Criteria 1 – APIs Availability**

<span id="page-26-1"></span>**2.5.5 Multi-Core Capabilities Classification Criteria**

<span id="page-26-0"></span>**2.5.4 Definition of MCAL Users**

cover both the use-cases.

27 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

28 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

 3a: One HW element mappable to one core only 3b: One HW element mappable to several cores

**2.5.5.4 Multi-Core Capabilities Classification Summary**

<span id="page-27-0"></span>**2.5.6 Definition of MCAL Multi-Core Types**

**2.5.6.1 MCAL Multi-Core Module Type I**

shall be accessed by one core only.

modules classifying the according multi-core capabilities.

criteria.

*Context*

*Kernel Execution* 

globally available.

The following table summarizes the scope of the required options for the shown

*APIs* 1a 1b

*HW Elements* 3a 3b

**Table 1: MC Capabilities Criteria**

The following paragraphs introduce according multi-core types to be applied to MCAL

Type I = 1a + 2a + 3a

The type is defined as a single-core module providing its service API's to one core only and implementing the kernel on exactly this core as the according HW elements

The MCAL modules are available on a single core only, the interfaces are not

*One Core Only Several Cores*

2a 2b

29 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 6 - Type I**

Examples of Type I are FLS, MEMIF and FEE. To limit the scope to this core, an

The MCAL modules provides a distributed kernel, executed per core, acting on

Type II = 1b + 2b + 3a

The type is defined as a special kind of a multi-core module providing its service API's as well as control API's (Init, DeInit etc.) on any core individual instance. So the

action is performed on the core the action is triggered on. Each core instance operates on its own set of data. This especially makes sense for MCAL modules operating on HW elements which can be mapped to one dedicated core. A typical

example for this type is, communication drivers such as CAN, ETH and FR.

according SwAddrMethod with local scope can be applied.

<span id="page-28-0"></span>**2.5.6.2 MCAL Multi-Core Module Type II**

individually mapped HW elements.

30 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 7 - Type II**

Type III = 1b + 2b + 3b

The type is defined as a special kind of a multi-core module providing its service API's on all cores but implementing the kernel in a global manner so that the action is

performed on the core the action is triggered on directly accessing the globally available HW elements, mappable to any core including the related data. The according control API's (Init, DeInit etc.) instead are available on one single core only. Especially in case the HW can be accessed atomically this module type is

considered as useful. The most prominent example is the DIO driver.

The MCAL modules provides a distributed kernel executed per core acting on

<span id="page-29-0"></span>**2.5.6.3 MCAL Multi-Core Module Type III**

globally available HW elements.

31 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 8 - Type III**

The MCAL module provides interfaces available on any core and one kernel on a

Type IV = 1b + 2a + 3a

The type is defined as a special kind of multi-core module which provides its service API's across all cores but implements the kernel on one core only performing the

SwAddrMethod "local". This case requires proprietary multi-core means to perform synchronization (serialization) of requests towards the kernel. Such multi-core means could be a highly efficient message passing basing on polling or interrupts, a multibuffering in combination with semaphores (for low recurrences). The according control API's (Init, DeInit etc.) of the type IV MCAL module are available on the core the kernel resides only with the according local scope. Examples for such a kind of BSW modules are ADC, PWM, ICU and OCU. This is a classical master-satellite

access the mappable HW elements. The kernel could be allocated with the

**2.5.6.4 MCAL Multi-Core Module Type IV**

implementation.

single core accessing the mappable element by one core only

32 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 9 - Type IV**

The MCAL module provides interfaces available on any core and multiple kernels on individual cores accessing the mappable element by the according core individually.

Type V = 1b + 2a + 3b

This multi-core module is an extension of type IV which can be realized with HW implementations which allows a fully independent handling of peripheral modules or sub-modules. This is a rather academic constellation, no example picture is given.

**2.5.6.5 MCAL Multi-Core Module Type V**

> *Only one Core*

*Several Cores*

33 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Table 3 - Relevant Modules**

**2.5.6.6 MCAL Multi-Core Type Summary**

*Only one Core*

types:

following table:

*Module Abbreviation*

The following table summarizes the scope of the defined MCAL multi-core module

*Type III X X X*

*Type V X X X*

The concept shall be generally applied to all MCAL drivers, which are listed in the

*MSN SW Layer*

**Table 2 - MC Capabilities Classification**

*Several Cores*

*Type I X X X Type II X X X*

*Type IV X X X*

<span id="page-32-0"></span>**2.5.7 Mapping MCAL Modules to Multi-Core Types**

*Adc ADC Driver I/O Drivers*

*Dio DIO Driver I/O Drivers*

*Icu ICU Driver I/O Drivers*

*Ocu OCU Driver I/O Drivers Port Port Driver I/O Drivers Pwm PWM Driver I/O Drivers RamTst RAM Test Memory Drivers*

*Can CAN Driver Communication Drivers*

*CorTst Core test Microcontroller Drivers*

*Eth Ethernet Driver Communication Drivers*

*Fr FlexRay Driver Communication Drivers*

*Gpt GPT Driver Microcontroller Drivers*

*Lin LIN Driver Communication Drivers*

*Mcu MCU Driver Microcontroller Drivers*

*Spi SPI Handler Driver Communication Drivers Ttcan TTCAN Driver Communication Drivers WEth Wireless Ethernet Driver Wireless Comm. Drivers*

*CanTrcv CAN Transceiver Driver Communication HW Abstraction*

*EthSwt Ethernet Switch Driver Communication HW Abstraction EthTrcv Ethernet Transceiver Driver Communication HW Abstraction*

*FrTrcv FlexRay Transceiver Driver Communication HW Abstraction*

*LinTrcv LIN Transceiver Driver Communication HW Abstraction*

*WEthTrcv Wireless Ethernet Transceiver Wireless Comm. HW Abstraction*

*APIs Kernel Execution HW Elements*

*1a 1b 2a 2b 3a 3b*

*Several Cores*

*Only one Core*

*Multi-Core Type*

*Type II Type III*

34 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Table 4 - Relevant Modules** As a conclusion drivers belonging to type I which are consequently not impacted by this concept are listed below. For each driver, a rationale is given why it is deemed to

To identify the multi-core type and mapping relation of the standardized MCAL

derive a later design pattern recommendation for implementing the according

*Mappable Element (ME)*

*Adc HW Units Channel group n:m Type IV Can CAN Controller Network n:1 Type II CanTrcv Transceiver ASIC Network n:1 Type II CorTst Core Core 1:1 Type II*

*Eth MAC Network n:1 Type II EthSwt Switch ASIC Network n:1 Type II EthTrcv Transceiver ASIC Network n:1 Type II Eep EEPROM Driver MCAL Module 1:1 Type I Fls Flash MCAL Module 1:1 Type I FlsTst Flash Test MCAL Module 1:1 Type I Fr Controller Network n:1 Type II FrTrcv Transceiver ASIC Network n:1 Type II*

*Global Timer*

*Lin Lin Channel Network n:1 Type II LinTrcv Transceiver ASIC Network n:1 Type II Mcu Core Core, System 1:1 Type II Ocu Timer OCU Channel n:m Type IV*

*Pwm Timer PWM Channel n:m Type IV RamTst Core Core, System n:1 Type II*

*Ttcan CAN Controller Network n:1 Type II*

*WEth MAC Network n:1 Type II WEthTrcv Transceiver ASIC Network n:1 Type II*

*Resource*

AUTOSAR module.

*Crypto* 

*Dio*

*Gpt* 

*Icu* 

*Port*

*Spi*

*Wdg*

be not relevant.

*Driver HW "Natural" Element*

> *HW based: HSM SW based: Job*

*Port / Channel (HW dependent)*

*Timer / Edge Detector*

*Port / Channel (HW dependent)*

*Channel (for individual sequences) / Device*

*Timer Resource Local Timer*

*Watchdog Driver Watchdog* 

modules one first needs to identify the HW "natural element" which shall be accessed by the module. Furthermore one need to identify the mappable element means the element which the user running on an individual core likes to access. Out of the definition one can then derive the relation of mappable elements to cores. Here the mappable element (ME) is shown in relation to the number of cores (Core) it can get mapped to. As a final conclusion the according multi-core type is shown required to

> *Relation (ME : Core)*

*Job n:1 Type II*

*Port / Channel n:m Type III*

*n:1 1:m*

*ICU Channel n:m Type IV*

*Port / Channel n:m Type III*

*Spi Device n:m Type IV*

*n:1 Type II*

35 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Eep (EEPROM Driver): Memory services (NvM) are bound to one core. Hence

Fls (Flash Driver): Memory services (NvM) are bound to one core. Hence

 FlsTst (Flash Test): Flash Test offers no potential for additional (application) use cases. Its purpose is to Check the functionality of the microcontrollers' flash memory as kind of a service. There are typically no SW functionalities

watchdogs on a multi-core system the multi-core type II is assigned even if it is today

there is no need for multi-core functionalities of the driver.

there is no need for multi-core functionalities of the driver.

Note: As for future implementations of Wdg it is obvious to support multiple

The challenge of the MCAL multi-core distribution is how to deal with global

According to the given constraints in the chapters before it is obvious that two process contexts will access an identical global resource simultaneously. This can

 Corrupted data (Especially a problem with complex (non-atomic) data types.) o Part of the data is written by the first process; another part is

o Only part of the data is written, and then the writing process is pre-

o Data written by a process (e.g. increment of a value) gets lost due to

realized with this module.

resources. These are: Global data

lead to:

contexts:

Peripheral registers

mostly a single-core implementation according to type I.

<span id="page-34-0"></span>**2.5.8 Seperation Stragies and Mapping of Elements**

written by a second process.

Races with read-modify-write data:

empted, leaving a corrupt data-set.

Main function: Mapped- and executed in task context

Interrupt Service Routine: Called in interrupt context

the architecture and functionality realized by the SW.

two interleaved read-modify-write operations.

Service API: Called in the context of one or several tasks or ISR

In MCAL drivers, there are up to three elements which can have their own process

Especially service API's might be called in several process contexts. Depending on

This chapter describes the multi-core capabilities according to the mappable element (which corresponds to the functional elements) which are mentioned earlier in this document and which shall be annotated to the MCAL driver. In addition the chapter defines basic separation strategies required to implement the mappable elements.

Shared special function registers

36 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-35-0"></span>**2.5.9 Separation Strategies**

shown in [Figure 10.](#page-35-1)

**2.5.9.1 Separation on HW Level**

**2.5.9.2 Separation on SW Level**

i.e: mapping peripheral modules to individual cores.

One of the ideal ways to be able to realize a multi-core implementation according to

Ideal case is when the HW supports distribution/separation of physical peripherals,

Note: This HW level separation requires independed register-sets of the individual peripheral which can be controlled from one core without impacting another one as

**Figure 10 - Independent Register-Set HW Level Separation**

<span id="page-35-1"></span>As shown in [Figure 10,](#page-35-1) the register-sets behind the individual hardware/peripheral elements are independent of each other and so can be considered as mappable element. Mappable element means, one element can be mapped to a certain core exclusively. In case the register-set element allows an atomic access, mapping to

multiple cores can be supported with this separation approach too.

Not all microcontrollers provide strictly separated register sets, respectively

and peripheral features. Due to that a separation by software is required.

functionality of the hardware element (peripheral, core, memory). Typically those hardware elements require a common set of registers to control the functionality which cannot be atomically accessed .This is the case for several peripheral modules

the defined multi-core-types is by distribution/separation on hardware level.

37 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 12 - Separable Module on SW Level Example**

An alternate solution to the protection of shared registers is to limit the access to one core only by finally changing the scope of the mappable element towards the next higher hardware element which allows an exclusive mapping to one core. Refer to [Figure 11.](#page-36-0) For that purpose all accesses to the hardware element are coordinated by

**Figure 11 - Shared Register-Set Separable on SW Level**

<span id="page-36-0"></span>For that purpose a software design pattern needs to be applied what can be in the worst case a spinlock (semaphore) in between the MCAL modules accessing the same hardware element from different cores. The performance impact of the exclusive area depends on the hardware element it shall be applied as well as the implementation of the spinlock. So for example hardware elements which are only written occasionally e.g. during start up or shutdown of the controller have a far less

impact compared to "business" registers which are accessed frequently.

38 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 13 - Separation on SW level Alternative Solution**

The mappable element is the MCAL module itself according to Multi-Core Type I.

implementation and hence does not enable one of the new use cases. The reason for that is that the used hardware element does not allow any kind of concurrent

Nevertheless the concept impacts the mapping of this MCAL driver as it is required to map the whole driver to a core. This is done by mapping its cyclic main function(s) and/or interrupt routine(s) (if there are any of these) to exactly one OS Application.

Application is assigned to. As a consequence the scope of the MCAL driver becomes

With this capability a MCAL driver does not provide any multi-core specific

By doing so, the driver is exclusively available on the core on which this OS

local. This capability is fulfilled by any standard single-core implementation.

one core while all cores transfer their requests using a messaging system (as IOC, but optimized to the MCAL needs). This use case requires that all service API implemented for MCAL modules dealing with such hardware elements behave asynchronously so that a no core is blocked by another one. As mentioned for the spinlock strategy above the implementation has a high influence on the performance

in case it is done wrongly.

<span id="page-37-0"></span>**2.5.10 Mapping of Elements**

**2.5.10.1 The Single-Core Module as Mappable Element**

access without a highly complex protection strategy.

39 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 14 – Mappable Element - Single Core Module** 

<span id="page-38-0"></span>[Figure 14](#page-38-0) shows the simplified model of such a MCAL module. All core bound elements (service API, ISR and main function) have access to the according data (with local scope) and the microcontroller registers (mappable to this core). There is

All mappable µC elements (e.g. Timer channels) are handled by the same main function; all service APIs can control all µC elements. As a consequence the service

Consequently the related hardware element is mapped to the same core only.

The mappable element is an independent hardware element such as a HW

If for example a peripheral has two independent peripheral modules, means

core only accesses the register set which is relevant for its peripheral element.

it cannot be mapped 1:1 to the peripheral elements.

peripheral (e.g. CAN controller, Ethernet controller), core or memory which can be exclusively mapped to one core and consequently to one instance of a MCAL module. This mappable element is required to implement the described multi core type II, and also multi-core type IV, refer to [MCAL Multi-Core Module](#page-28-0) Type II.

As a conclusion the related ISRs and service APIs are mapped to the same core too.

elements (e.g. CAN networks) one is mapped to core 1 and the other to core 2. Each

The same applies to the data of the MCAL driver which are now in local scope of the according driver instance. So data must be separated by element respectively core if

**2.5.10.2 The Independent Hardware Element as Mappable Element**

The resulting mapping rule is: The module shall be mapped to one core only.

no separation regarding:

Data (RAM, Register)

Processing (Main functions)

API can be called by one core only.

40 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 15 - Mappable Element - Independent HW**

atomically. Same applies to status registers which are readable without side effects.

From the behavioral point of view, MCAL modules realizing this principle appear to be instantiated multiple times, each instance includes a subset of the mappable

The resulting mapping rule is: An independent hardware element shall be mapped to one core only. Consequently the MCAL module instance operating on the hardware

The mappable element in this special case is an independent hardware element such

as a HW peripheral feature which can be accessed atomically using the native access width of the hardware busses (e.g. 32bit for a 32bit microcontroller). This

concurrent access (e.g. DIO). Consequently this mappable element is required to implement multi core type III, described in section [MCAL Multi-Core Module Type III.](#page-29-0)

allows a mapping to several cores without the necessity to take care about

elements but using a common code available with global scope.

**2.5.10.3 The Atomic Hardware Element as Mappable Element**

element is mapped to the same core.

This principle still applies if there are shared data and/or registers if they do not require exclusive access. The global driver status can for example be read

41 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 16 - Mappable Element - Atomic HW**

For this kind of mappable element there is typically a simple implementation available not implementing a main function as the access is done by the service API directly. In case data are used it is required that the access can be done atomic similarly to the

The resulting mapping rule is: An atomic hardware element can be mapped to any and even multiple cores. Consequently the MCAL module is mapped to the cores

In this case the mappable element is again the MCAL module which can be mapped to at least one or multiple cores. The MCAL module itself is implemented according to multi-core type IV and applies one of the shown software separation strategies. However the service API are available on all cores the MCAL module is mapped to. The ISR of the MCAL module are ideally mapped to the core the user is running on. Typical MCAL modules are IO drivers required by any core implementing non atomic

The resulting mapping rule is: A multi-core MCAL module can be mapped to any and even multiple cores. Consequently all hardware elements are mapped to all cores

As a conclusion the MCAL distribution provides required service API to the cores these are needed. This is done depending on the multi-core type and the related

mappable element. Consequently a few examples shall be shown below:

mappable hardware element.

the MCAL module is used on.

<span id="page-40-0"></span>**2.5.11 Examples**

the hardware element is mapped to.

**2.5.10.4 The Multi-Core-Module as Mappable Element**

hardware elements, such as ADC, PWM, ICU, OCU and SPI.

Example 1: DIO Concurrently Access by 2 IoHwAb

42 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 18 - Example 2 - DIO – Accessed by CanTrcv and IoHWAb on Different Cores** As shown in the example, DIO is used by the CAN transceiver on core 1 and in the

Dio\_WriteChannel(6, val) Dio\_WriteChannel(7, val)

IOHWAB

same time by the IOHWAB on core 2. Both DIO-users can directly call

DIO

Dio\_WriteChannel() in their local core context.

Example 3: DIO Accessed By Master\Satellite Services

**Figure 17 - Example 1 – DIO – Concurrently Accessed by 2 IoHWAb on Different Cores** In the example Channel 5 of DIO is assigned to core 1 and core 2 whereas channel 6 is assigned to core 2. Each core contains an IOHWAB module. Both modules are allowed to directly call Dio\_WriteChannel() in their local core context. Limitation

is that these only write to the channels assigned to the same core.

Example 2: DIO Accessed by 2 IoHwAb

Core 1 Core 2

CANT RCV

43 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

According to the BSW module design it could be nevertheless interesting to map a certain amount of code differently, e.g. to map a library routine to a fast clone RAM

**Figure 19 - Example 3 - DIO - Accessed by Dem Master and Satellite** As shown in the example, DIO reports a diagnostic error to DEM. The call to DEM is issued on the core it occurs. DIO is not responsible to change the call context to another core. This of course requires that DEM provides its service API to the

Dem\_SetEventStatus(Dem\_SetEventStatus( 7, status) 6, status)

To be able to map symbols of a BSW module (or any other software) to the correct memory the memory mapping mechanism according to AUTOSAR\_SWS\_MemMap shall be applied which offers an according multi-core support by introducing a core scope for the Software Addressing Methods. One can either apply GLOBAL (shared) or core LOCAL scope. Adding no scope, the mechanism assumes that GLOBAL

The following little example considers the core scope only not taking care about the additional safety partition information. Therefore, it is assumed that all examples consider QM software only. To comply with the latest standard 'QM' is added to the

For GLOBAL (shared) allocation the implementer does not need to consider anything special as it is the default allocation making the allocated symbol visible within all

PWM\_START\_SEC\_CODE\_QM Simple way to allocate global

memory

<span id="page-42-0"></span>**2.6 Mapping Software to different Core Partitions**

DEM (Satellite)

**Memory Allocation Keyword Explanation**

according core / partition.

Core 1 Core 2

DEM (Master)

DIO

scope is intended.

cores.

Example:

SwAddrMethod accordingly.

<span id="page-42-1"></span>**2.6.1 Allocation with Global scope**

area. One could do it in two different ways.

44 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

According to the description given at the global allocation section it is recommended to keep a vendor generic SwAddrMethod 'CODE\_QM\_LOCAL' which is mapped

Option 1 – Different SwAddrMethod:

**Memory Allocation Keyword Explanation**

**Memory Allocation Keyword Explanation**

Therefore, a generic mapping can be applied.

generic catalog. Instead, option 2 might be applied.

<span id="page-43-0"></span>**2.6.2 Allocation with Local scope**

allocation.

Example:

PWM\_START\_SEC\_CODE\_LIB\_QM Library operation

Option 2 – Different Prefix using the implementation extension 'IE':

PWM\_LIB\_START\_SEC\_CODE\_QM Code of library

PWM\_START\_SEC\_CODE\_CTRL\_QM Control interfaces, e.g.

PWM\_USERIF\_START\_SEC\_CODE\_QM Code of user interfaces

PWM\_CTRL\_START\_SEC\_CODE\_QM Code of control interfaces

Even if both options are technically feasible it is recommended to apply option 1 in the case the selected SwAddrMethods are re-used in an identical way across several BSW modules of one vendor, represented in a vendor specific SwAddrMethod catalog. Equipping the according SwAddrMethod with either standardized or vendor specific attributes one can easily apply an automated Memory Mapping later on.

Option 2 instead is not the recommended way of doing as the SwAddrMethod applied is the same and so identical options are provided so that the Memory Mapping will require user interaction to map according to the Prefix. Consequently, a specific mapping is required. However, there might be cases where it does not make sense to introduce very special (almost module specific) SwAddrMethods in a

According to the distribution concept, it is required to map symbols to a special core, which is not known at software development time but instead at integration time. Means during software development the author needs to express the need of local

PWM\_FEATURE\_A\_START\_SEC\_CODE\_QM\_LOCAL A special feature to be

PWM\_FEATURE\_B\_START\_SEC\_CODE\_QM\_LOCAL A special feature to be

mapped to a specific core independently of

mapped to a specific core independently of

feature B

feature A

**Memory Allocation Keyword Explanation**

Init, Shutdown

implementation

PWM\_START\_SEC\_CODE\_USERIF\_QM User Interface

code to be mapped to

code to be mapped to

core 0

core 0

45 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

However, when using a special SwAddrMethod for the purpose of CLONE one needs to consider that this one is hardware dependent and may not be supported on all platforms. So consequently, the integrator would need to remove the cloning capability by mapping it elsewhere. Especially for variables, this cannot be easily done as the symbol would automatically become GLOBAL and one would cause according resource access conflicts. Instead, a change of the code would be

according to the prefix. Means during the Memory Mapping process the core scope

When mapping the integrator needs to map FEATURE\_A and FEATURE\_B to the

So as a bottom line the use of the LOCAL suffix in the memory allocation keyword as well as the use of the core scope attribute 'coreLocal' in the SwAddrMethods express the intent of the software developer that a particular piece of code and/or data shall be mapped to core local memory. By using different Prefixes in the memory allocation keyword (e.g., FEATURE\_A and FEATURE\_B in the above example) the software developer gives the integrator the possibility to decide upon integration time

For generated configuration code, it would also be possible that a generator already knows the core the symbols shall be mapped to. Consequently, the following

PWM\_CNF\_CORE0\_START\_SEC\_CODE\_QM\_LOCAL Generated configuration

PWM\_CNF\_CORE1\_START\_SEC\_CODE\_QM\_LOCAL Generated configuration

Special hardware architectures offer in addition the possibility of true memory area cloning, means those provide a local memory on each individual core at an identical global address. So, one could – for example for Multi-Core-Type II / III implementations – use a symbol with an identical name and address on each core. However, later-on the individual cores would act on the according individual local memory. Those symbols need to be allocated with a global SwAddrMethod or a

to which core the piece of code and/or data effectively will be mapped to.

**Memory Allocation Keyword Explanation**

attribute 'coreLocal' can be considered accordingly.

according cores.

Example:

specific prefix.

required.

example would be feasible too:

<span id="page-44-0"></span>**2.6.3 Allocation using Cloning capabilities**

**Memory Allocation Keyword Explanation**

As a conclusion, a different prefix shall be applied instead.

MFL\_START\_SEC\_CODE\_CLONE\_QM Something to clone

Option 1 – Different SwAddrMethod:

> **MemMap Scope for VAR**

46 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Only minor impact on backward compatibility because this concept introduces mainly

Option 2 – Different Prefix using the implementation extension 'IE':

MFL\_ADD\_START\_SEC\_CODE\_LIB\_QM Add operations – which might

MFL\_MUL\_START\_SEC\_CODE\_LIB\_QM Multiplication operations –

performance critical items such as interrupt nesting counters of the OS.

<span id="page-45-0"></span>**2.6.4 Applying MemMap to the according Multi-Core-Types**

III GLOBAL (shared or cloned)

\*… for shared items e.g. semaphores or shared configuration

**MemMap Scope for CODE**

<span id="page-45-1"></span>**2.7 Com-Stack Distribution**

new optional functionality.

AUTOSAR BSW on multi-core microcontrollers.

namespace.

**Multi-Core-Type**

HW

Finally, the prefix usage allows to implement a generic software which can be either cloned or not independently of the used SwAddrMethod. Therefore, the integrator can finally decide what to clone or what to allocate in global memory. But note that also in this case the cloning of data needs to be considered inside the implementation what might lead to a variant of code (e.g. by conditional compilation). So the cloning can be recommended most likely for library implementations, or highly

Note: In case a software designed for cloning is mapped to global memory the linker will cause an error for all variables originally intended for cloning. This is caused by the fact, that the variable would be instantiated several times with the same

The following table summarizes the typical resulting scope according to the Multi-Core-Type definition for code, constants and variables. Other memory types are

> **MemMap Scope for CONST**

design specific or use typically a global memory scope, such as calibration data.

I LOCAL LOCAL

IV GLOBAL / LOCAL GLOBAL V GLOBAL / LOCAL GLOBAL

Note: Older existing AUTOSAR BSW implementations usually comply with Multi-Core-Type I or III (libraries). Especially for type I, the global memory allocation is used as this was state of the art before. Therefore, it is possible for backward

The proposed solution will provide concrete means to improve the usage of

compatibility to allocate Type I modules using the GLOBAL SwAddrMethod, but one shall consider that other cores might call the operations due to the global scope.

II GLOBAL GLOBAL\* / LOCAL GLOBAL\* / LOCAL

be cloned to speed up

which might be cloned to speed up performance – if

supported by HW

performance – if supported by

**Memory Allocation Keyword Explanation**

47 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

The increasing use of multi-core processors makes it more and more important to efficiently use the provided cores of the controllers. Limiting the deployment of huge basic software packages like the Com-Stack to one single core is heavily limiting the effective use of the microcontroller's resources. Therefore, the distribution of the

The Com-Stack distribution requires specification changes in several BSW modules but shall not break existing contracts between modules. It is one goal of this concept

synchronous to asynchronous. For instance, when a job triggered on one core needs to be executed on another core and the initiating core should not be forced to wait

The main benefit of this concept is the increased support for load distribution of the

To apply the Com-Stack distribution several assumptions of use shall be given, to

1. The hardware implementation shall allow an individual mapping of peripherals

2. It shall be possible to route hardware and software interrupts to one partition or at least a dedicated core (Hint: Routing of interrupts means to implement a kind of message passing, e.g. if the interrupt occurs on core1, but one needs to execute the code of ISR on core2 one needs to route the context from core

3. Single instance Crypto-Stack located in one AUTOSAR partition, where the

4. The standard assignment of PDUs to Com instances does not consider ASW deployment but follows an assignment of PDUs according to the linked

5. Any interaction with EcuM needs to be done with the core-local EcuM instance

To keep the complexity of the Com-Stack distribution in a manageable range several

1. The Com-Stack distribution is limited to a setup, where each network specific

2. A multi-partition (multi-application) AUTOSAR operating system is required to

a. Channel individual distribution in order to distribute finer grained is not

to keep existing functionalities. The concept shall only extend the current

AUTOSAR stack by supporting additional distribution techniques.

define the boundary conditions of the BSW environment:

to partitions or at least a dedicated core

1 to 2 before the ISR is executed)

constraints need to be taken in account.

stack can be allocated to one core

supported by AUTOSAR yet

support the BSW distribution use cases

whole Crypto processing takes place

Functionalities (sequences) which are not or only hardly adaptable to the new mapping scenarios will be kept as they are. To avoid unexpected behavior, limitations will be created which limit the mapping to the AUTOSAR scheme. The main impact on interface level will be the change of some APIs from

Com-Stack is a key for further basic software distribution.

functionalities by additional mapping scenarios.

(i.e. in a spinlock) until the job has finished.

<span id="page-46-1"></span>**2.7.2 Assumptions of Use**

network type

<span id="page-46-2"></span>**2.7.3 Constraints**

Constraints:

<span id="page-46-0"></span>**2.7.1 Introduction**

48 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

3. There shall be one partition, where the central modules for communication

4. There shall be one single SecOC instance which can be allocated to one core

a. i.e. each TriggerTransmit PDU has to be assigned to the same

b. Gateway use cases are excluded from this constraint (cross core routings supported, as the PDU buffer is managed by PduR) 6. Com assumes signal related API calls always occur in the partition, where the

7. V2X stack has to be mapped to the same partition as the other Ethernet

8. The entire J1939 stack (all J1939 modules) shall be assigned to the same partition as the DEM (due to the wide API between J1939DCM and DEM). 9. In a setup with a distributed Com-Stack, the post-build time configuration

10.The APIs of the BusMirroring module shall only be called in the partition to which BusMirroring module is mapped to (via MirrorEcucPartitionRef).

In an environment with a distributed Com-Stack, the network dependent module clusters are mapped to different cores (e.g. Can is mapped to Core 0, FlexRay to

To manage this setup in the Com and IpduM module in an efficient way, individual

All PDUs are assigned to the available main function instances according to the

In this setup the PduR as the central instance for routing PDUs can call the target of each routing path directly, means RxIndications and TxConfirmations can be handled on the local instances as source and target are always located in the same partition.

Com/IpduM instance located in the same partition as the according network. This is however, no limitation, as PDURouter would care to transfer the according I-PDU to the right target partition, in case upper- and lower-layer connection is not assigned to the same partition. For sure, there are drawbacks if doing so, mainly affecting the system performance and resource consumption, but in principle, it is not limited by

Com\_MainFunctionTx\_Can/Fr/Eth, Com\_MainFunctionRx\_Can/Fr/Eth, IpduM\_MainFunctionTx\_Can/Fr/Eth, IpduM\_MainFunctionRx\_Can/Fr/Eth.

For PDUs with direct transmission, it is recommended to assign them to a

5. TriggerTransmit (e.g. LIN, FlexRay) shall only be used "core local"

an EcuM instance shall be available as well).

switch between Com and <Net>If)

**2.7.4.1 I-PDU configuration in a distributed environment**

main functions per network type can be defined, i.e.

affected signal (Pdu) is located in

APIs.

feature is not supported.

related modules

<span id="page-47-0"></span>**2.7.4 Functional Elements**

Core 1 and Ethernet to Core 2).

network type.

the approach.

related state, mode and network management are assigned to (in this partition

partition, where the according network type is located at (no context

a. Rationale: It might be possible for a software component to send data to another ECU via a PDU, which might be located in a different partition than the sending software component. In this case, Rte shall take care to switch the context to the target partition before calling Com

49 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Pdu gateway routings with *TriggerTransmit* handling need to be managed in a slightly

In case TriggerTransmit handling is used, the according PDU must be assigned to a Com/IpduM instance located in the same partition as the according network (i.e. the assignment of TriggerTransmit PDUs to a Com/IpduM instance located in another

A special case is the LdCom module, as it is just a pure forwarding component,

Therefore, the assignment of PDUs to partitions (via MainFunctions) like for Com does not work for LdCom and therefore needs to be covered more individually. One approach could be to deal with LdCom data in the UL (most likely Rte) only in the partition, where the underlying network type is assigned to. In this setup, PduR

Another approach would be to inform PduR in which UL context the LdCom I-PDUs will be handled (e.g., where Rte\_LdComCbkRxIndication\_<sn> API shall be called; where LdCom\_Transmit is called from UL (most likely Rte)). This information can be

(EcucPduDefaultPartitionRef or EcucPduDedicatedPartition for LdCom module) on

In this case, the PduR will dispatch, if upper and lower layer connections are

In general, one major job of the PduR is to take care of PDU routings between

In case the network specific module clusters are assigned to different cores, the PduR needs to take care to bring the context from source (RxIndication) partition (core) to target partition (core) and call the transmit API towards the lower layer only

different networks. The principles how to master this in a multi-core environment are

In case *direct transmission* communication pattern is used, the PduR needs to cover

Routings just within the same network-type do not need any special treatment, means PduR can call the transmit API in context of RxIndication directly (no PDU

The same handling can be applied for routings between different network types

Routings between different network types assigned to different EcuC partitions

target core, where the PduR must call the transmit API for the buffered PDU.

different way as the PDU is provided to the lower layer Interface module in the

(cores) require special treatment. In particular this means the PduR has to buffer the received PDU (in a shared memory area) and provide an execution context on the

which has neither buffers nor tasks and thus no own execution context.

partition, as the according network is not supported at all).

provided to the PduR via the Pdu to partition assignment

would forward the I-PDU without dispatching.

basis of the EcuC Pdu.

**2.7.4.2 Pdu gateway**

following scenarios.

there.

assigned to different partitions.

described in the following section.

buffering within PduR required).

assigned to the same EcuC partition.

context of the PduR TriggerTransmit callback.

50 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

In case source and target are in same partition, the TpTransmit can be called directly

Due to this pattern the PduR needs to buffer the received PDU in any case, even so

Therefore, the required extension is limited to routings between different network types assigned to different EcuC partitions. In this case the PduR needs to switch the context from source to target, before calling the transmit API in addition to the normal

routing mechanisms and take care to store the buffer in a shared memory area, which can be accessed from both contexts. The PduR needs to apply appropriate data protection mechanisms to guarantee data consistency even in a multi-core

According to current AUTOSAR architecture it is assumed, the CSM module is only present in one partition. In order to avoid a dependency between the Com-Stack and the Crypto-Stack the PDUs connected to SecOC module should be assigned to the partition, where SecOC module is assigned to (via an EcucPduDedicatedPartition per PDU connected to SecOC module). By doing so there is no core affinity between the SecOC and the rest of the Com-Stack, because PduR dispatches the context to/from

In this case, the SecOC module could be deployed on the "Crypto-Stack core", no matter where the Com-Stack is deployed. A multi instantiation of SecOC is not

In order to achieve an efficient treatment of the security relevant PDUs dedicated Com main functions (Com\_MainFunctionTx\_SecOC; Com\_MainFunctionTx\_SecOC) are seen as beneficial. In such a setup, a context switch to SecOC partition for Tx PDUs as well as the handling of SecOC RxIndication can be managed core locally.

In a gateway use-case for transport protocol modules, the PduR\_TpStartOfReception

In a routing-on-the-fly gateway, use-case PduR shall transfer the context to the target

The behavior of PduR\_TpCopyRxData and PduR\_TpRxIndication shall depend on

PduR\_TpCopyRxData shall only copy data into Tp buffer (no calls across core

 if PduRTpThreshold is reached within PduR\_TpCopyRxData call if PduR\_TpRxIndication is called before threshold is reached In both flavors, TpTransmit API is called in context of target partition.

is managed by PduR locally, means no inter-partition activity is triggered.

In a direct gateway routing use-case, for transport protocol modules

PduR shall transfer the context to the target partition only within

the routing takes place within one network type.

**2.7.4.3 Connection to security stack via SecOC**

SecOC to the other modules.

**2.7.4.4 <Net>Tp Routing**

boundaries shall be made).

PduR\_TpRxIndication call.

inside the source partition.

the routing variant.

partition either

setup.

supported.

51 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

 EcucPduDefaultPartitionRef to provide a default reference to an EcucPartition. A list of EcucPduDedicatedPartition container to provide individual references to an EcucPartition on a per BSW module instance basis which override the

**2.7.4.5 Mode, state and network management**

dedicated modules.

inter-core calls can be avoided.

<span id="page-50-0"></span>**2.7.5 Architectural Components**

Transport protocol Interfacing

the following configuration elements:

**2.7.5.1 PduR as central inter-core dispatcher**

**2.7.4.6 Startup/shutdown**

local instance of BswM.

partition setup.

ComM and Nm shall take care for all interactions with <Net>Nm and <Net>SM modules, even so the network type is assigned to another partition. By doing so a centralized approach can be realized and the multi-core impact is limited to very few

The kernels of ComM and Nm modules shall be assigned to the same partition in

In addition, Dcm shall be assigned to the same core as ComM, so the mode APIs

In order to enable an efficient implementation of the NetworkManagement, the users of "Extra services provided by NM Interface" (details see [<IdRelatedDoc>, Guide to BSW Distribution]) should call the respective APIs (e.g. Nm\_GetUserData) only in the partition, where the underlying <Bus>Nm is assigned to. In this setup, synchronous

EcuM calls towards other BSW modules shall only happen in case they are used in the pre OS phase. Otherwise, they shall be called via BswM, means by the partition-

The PduR shall cover all I-PDU related multi-core features caused by a setup with distributed network dependent module clusters in case <Net>If interfacing is used.

In order to ensure a high efficiency and performance the following types of PduR routing paths are excluded from the set of routing paths for which the PduR takes care of a potentially required core/partition transition. Thus, for those excluded routing paths the PduR does not need to check, if the source and the destination(s) of a routing path are assigned to different cores/partitions but can act like in a single

- Transport protocol Reception/Transmission requires special means

- Special means for time synchronization need to be covered by StbM

As the PduR shall be capable to dispatch inter-partition communication, it needs to know the partition, to which each communication partner is assigned to. To provide this information, the Pdu configuration element in the EcuC module is augmented by

- Time sync messages must not be delayed, so standard PduR mechanism

- Tp routing use cases are covered by Pdu Gateway

with asynchronous processing not sufficient

Reception / Transmission of global time sync messages

order to keep the interaction between these two central modules simple.

between Dcm and ComM can be kept as intra-partition communication.

52 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

For Com module take over partition assignment from Com internal

default reference of the EcucPduDefaultPartitionRef.

EcucPduDedicatedPartitionBswModuleRef.

**2.7.5.2 Hints for partition assignment of I-PDUs**

assigned to one dedicated partition.

MainFunction reference

Rules for dedicated partition assignment

EcuC Pdu config

least a warning should be raised.

Examples for PDU partition assignments

information.

configuration module individually

For each routing path the PDURouter shall check, if

judge properly which kind of routing path should be realized.

and just forwards the call to/from PDURouter.

MainFunction assignment to EcuC PDU configuration

according PDU configuration default partition assignment found

Some hints, how a default partition assignment can be defined:

handled individually during integration (not mandatory)

intra- or inter-partition routing.

/ target of each routing path.

EcucPduDedicatedPartition in turn consists of the two elements

EcucPduDedicatedPartitionRef referencing an EcucPartition and a foreign reference to the EcucModuleConfigurationValues of a BSW module named

Based on the above described partition assignment the PDURouter will assume an

In case the PDURouter multi-core support is enabled, each module needs to take care to provide its partition assignment information for all referenced PDUs. The

PDURouter will check EcuC PDU configuration to find partition assignment for source

 The default partition for a PDU is assigned based on its <Net> connections (<Net>If or <Net>Tp or <Net>Nm …), as all network dependent modules are

If default partition for a PDU is still undefined, do assignment according to

If default partition for a PDU is still empty, the default partition needs to be

Based on module features the dedicated partitions should be added to EcuC

partition assignment, it needs to introduce a dedicated partition container to

A dedicated partition assignment for the connected module is found inside the

In case the module connection is on a different partition then the default

If partition assignment information of an I-PDU is missing, the PDURouter cannot

The PDURouter behavior for such cases shall be kept implementation specific, but at

 In case either source or target module of a routing path is LdCom the partition assignment depends on SWC deployment, as the LdCom has no own context

Recommendation would be to raise an error and inform the user about the missing

53 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

For IpduM take over partition assignment from Com internal MainFunction

Example: The COM module transmits an I-PDU via CanIf. CanIf is assigned to partition 1, means all CanIf\_Transmit calls need to be executed in this partition. On COM module level, the I-PDU is assigned to a Com\_MainFunction instance running in partition 2. In this case, the PDURouter has to dispatch, as partition boundaries

assignment to EcuC PDU configuration

are crossed (inter-partition communication).

54 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-53-0"></span>**3 BSW Distribution in Safety Systems**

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

<span id="page-53-2"></span>**3.2 Safety solutions in AUTOSAR** 

WdgM take care of this issue.

systems (e.g. CoreTest or RamTest).

E2Elibrary.

ECU.

the main safety mechanisms:

In today's cars several ECUs may control safety relevant actuators depending on the functionality of the vehicle. Examples are electronic steering lock systems, adaptive cruise control systems or braking systems. If such a system shows a misbehavior a dangerous situation can occur where the driver is no longer able to drive the car in a save manner. To avoid such failures the specific ECUs must be developed in a way that the system can detect and react in a controlled way to such faults. The ISO 26262 is the norm which describes how the development of such ECUs shall be performed to realize a save system. This norm defines four "Automotive Integrity Safety Levels" (ASIL) which classify the risk of the system. Based on the risks

specific (safety) requirements of the system are derived. These requirements may be related to hardware (e.g. support for multiple channels to allow detection of hardware problems) or software (e.g. control flow checking) or both. In AUTOSAR we focus on software, so the hardware part will no longer be considered here. Be aware that an ASIL is always defined for a system, which means hard- and software, and with

<span id="page-53-1"></span>**3.1 General overview on safety** 

55 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

The ASIL modules inside the ASIL partition(s) need to be specifically developed. They not only need to meet the requirements of the ASIL level, but they also need to

detect if they are called from inside the partition or outside the partition.

**Figure 20: All BSW developed according ASIL**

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

56 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Since the protection mechanism is provided by some specific BSW modules (e.g. the Operating System) these modules have to be developed according to the highest ASIL in the system. If they are not developed at this level it cannot be assured that they are able to fulfill their supervision task. The decision which modules have to be

**Figure 21: BSW modules mapped in different partitions**

It is strongly recommended that QM BSW partitions run in user mode if possible in case we have BSW ASIL partitions in the system to avoid changes to hardware registers (e.g. MPU settings). If this is not possible (e.g. hardware supports supervisor mode only) you need additional means to assure freedom from

- To reuse existing BSW modules which were developed on QM level (no ASIL)

The proposed approach has to be assessed case by case in order to estimate the applicability of this approach for the particular safety case and the benefits of

BSW modules can be placed in different partitions. AUTOSAR supports one QM partition and several ASIL partitions. The following figure shows an example mapping. Here the ASIL SWC has save access to some hardware via an own partition in the BSW which contains an IoHwAbs and the needed drivers below.

combining QM/ASIL modules compared to a pure ASIL approach.

With this approach it is possible:

interference.

<span id="page-55-0"></span>**3.2.1 Some modules are always ASIL**

without module modification.

partitions

57 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Name Value for BSW partitions

**Figure 22: EcuC configuration – mapping of BSW to partitions**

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

<span id="page-56-0"></span>**3.2.2 Overall configuration**

configurations.

partition:

FALSE for ASIL modules

this partition

58 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

EcucPartitionBswQmModuleExecution TRUE for QM modules

OsAppEcucPartitionRef Link to the OsApplication of

At the end we have one QM partition and one (or more) ASIL partitions configured

When BSW modules are placed into different partitions, the crossing of boundaries is the biggest issue which needs to be solved. The following figure shows the scenario

**Figure 23: Cross partition call**

1. Instead of a direct call the caller can do an ActivateTask() to a Task from the callee partition. In this case the activated Task will perform the real call to the function. Instead of the ActivateTask() a SetEvent() can be used as an alternative. Note that both mechanisms work in an asynchronous way which means that the original caller may need to wait or have to poll for the

2. The caller can use CallTrustedFunction() to enter the callee partition, or the callee after being called use CallTrustedFunction() to hand over to its

CallTrustedFuntion() makes sure that the caller gets the appropriate rights to make the call, e.g. changing the memory protection to the setting of the

3. The call of the function may be directly possible if the called function does not write to own data or calls other functions which write to such data. E.g. if the function just reads out a value and return it. Basically, such a function

This is due to the fact that the called service assumes that it has full access to module local data, which is not true if the call is performed from another partition because the memory protection settings are still those of the caller. In general there

partition. After entering the function can be called directly.

PartitionCanBeRestarted FALSE EcucPartitionBswModuleExecution TRUE

<span id="page-57-0"></span>**3.2.3 Crossing partition boundaries**

are 3 possibilities how the problem can be solved:

in a quite general view:

result

called function.

behaves like a library.

59 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 25: Details of QM calls ASIL** 

This stub function can be static or generated and belongs to the called module. It can

be seen as a new function entry of the called function of the ASIL module. The following message sequence chart shows the calling sequence. As you can see the stub itself also has two parts, one on the caller side and one on the callee partition.

Dependent on the mapping of the BSW modules to different partitions the right option has to be chosen. For all function calls between BSW modules located in different partitions which are synchronous, we will focus on the calling possibilities (2) and (3). Because as already stated QM modules are not changed, we have to encapsulate calls which are made from QM partitions to ASIL and vice versa. The ASIL module is always responsible to handle the boundary crossing since the QM module is not touched and does not know this border. This means that if the ASIL module is the caller, the boundary handling needs to take place on the caller side, and if the ASIL module is the callee, the boundary handling needs to take place on the callees side

The following descriptions focus on ASIL and QM BSW modules. Besides BSW modules also CDD might be included in the system. For CDDs the same rules and

**Figure 24: QM calls ASIL**

As already stated the QM module which performs the call is unchanged. Even more: The QM not even knows that the called function (module) belongs to a different partition. This means we have to encapsulate the called function into a stub which

restrictions apply (if not otherwise explicitly stated)

<span id="page-58-0"></span>**3.2.3.1 QM modules calls ASIL**

performs the boundary crossing.

unpack arguments and prepare call

pack results and INOUT / OUT parameter

call real function()

return from call()

ASIL module

60 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

CallTrustedFunction(MODULE\_REALFUNCTION\_ID,NULL)

Note that you have to init your own module application Id (or use directly the

return Modulemodule\_function\_real()

**Figure 26: Call sequence when a stub is used**

**Stub (caller side) Stub (callee side)**

CallTrustedFunction()

return to caller partition()

A static stub has to cover all situations. In our case the important issue is to find the

caller partition in order to make type of call. The next code fragment shows an

StdReturnType module\_function()

{ /\* direct call possible \*/

 runId = GetCurrentApplicationId(); if (runId == *module\_applicationId*)

The stub itself can be static (hand written) or generated based on the available configuration information. The next two sub chapters are detailing the different

Unpack results

Pack arguments

approaches.

{

**sd Stub call to ASIL**

QM module

module function()

return module function()

**3.2.3.1.1 Static stub**

example of a static stub:

} else {

…

 } }

generated application name)

**3.2.3.1.2 Generated stub**

61 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 27: Configuration of SchM\_Call()**

If an optimized version of the stub shall be generated the generator needs all information (e.g. who calls the function) in order to create the best code. If

generate the code at all or the code may fail during runtime.

partitions on different cores.

configuration of SchM\_Call():

[3.2.2.](#page-56-0)

information is missing or incomplete the generated code might either not be able to

AUTOSAR has an abstraction for calls between different partitions. This method is used in multicore systems to allow modules a communication between different

The mechanism used by the generated code is offered by the SchM: SchM\_Call(). The SchM\_Call() will then be mapped within the SchM to one of the methods listed in

**Who will call the function (and use the stub)?**

For finding the best method for crossing the boundary the central question is:

This information must be provided by the user via the SchM configuration. The configuration consists of caller, callee and references to their modules (and also

implicit to the partitions). The following diagram from the RTE shows the

62 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

detect any difference when called from an ASIL function or from a QM function in the

same partition, it must be called as would the call be locally performed.

**Figure 28: ASIL calls QM**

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

For parameter handling see [3.2.3.5.](#page-64-0)

<span id="page-61-0"></span>**3.2.3.2 ASIL calls QM partition** 

63 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

Note that independent of the technical solution it needs to be checked whether such

calls are allowed within the project specific safety goals.

**sd Wrapper Call to QM**

**Wrapper (caller side)**

module function()

return from wrapper()

**Figure 30: Call sequence when a wrapper is used**

We can again differentiate in a static wrapper and wrappers which are generated out

As a consequence of this we need again a code fragment which performs the real

**Figure 29: Wrapper for ASIL calls to QM**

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

used:

of the configuration.

64 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

If the wrapper shall be generated the generator needs specific information in order to create the best code. If information is missing or incomplete the generated wrapper

Like the stub handling In [3.2.3.1](#page-58-0) we can use the SchM\_Call() service to hide the partition transitioning. In contrast to the stubs we need not to focus on possible users of the wrapper – the users are just the ASIL module functions – but on the called function. This means we have to find out the callees partition in order to make the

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

65 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

For parameter handling see [3.2.3.5.](#page-64-0)

The case of an ASIL to ASIL call can be seen as a combination of [3.2.3.2](#page-61-0) and

this glue code. In an ASIL system the glue code is normally provided by those

For the generation of the glue code the following limitations exist:

[3.2.3.1.](#page-58-0) Also here a generic glue code might be needed if the modules are not placed in the same ASIL partition. In this case either the caller or the callee have to provide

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

<span id="page-64-0"></span>**3.2.3.5 Parameter passing**

results be propagated back to the caller.

and caller are not in the same partition.

In general the following methods are possible:

be generated.

66 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

67 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

- …

<span id="page-66-0"></span>**3.2.4 Access to peripherals / hardware** 

/\* callee side code \*/

 Std\_ReturnType localreturn; uint 8 localid;

Dem\_OperationCycleStateType localstate

/\* setup parameters from local\_struct \*/

IocSend\_VALUEGETCYCLESTATE(localstate);

{

…

}

hardware access can be realized by:

has full access to hardware.

Typically only some of them require a real access, e.g.:

68 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 31: CDD approach**

executed before the memory protection scheme is started in the Os. Details can be

In AUTOSAR the startup is handled by the EcuM module. It takes care about the right order during system start. In an ASIL system the user has to take care that during startup no relevant data is overwritten or the issue is at least detected. Such faults can happen because the memory protection is not yet running because the Os is not yet started. The following figure from the EcuM shows the default sequence

Note that some modules typically have implicit access, because their code is

found in the next chapter.

**3.2.5.1 Startup** 

during startup.

<span id="page-67-0"></span>**3.2.5 Startup, Shutdown and Sleep/Wakeup**

Example for the "CDD approach": A CDD offers methods to read (peek) and write (poke) hardware registers. Note that in such cases it should be mentioned that additionally an access management is necessary ("Who is allowed to call these functions?") because otherwise you could not guarantee freedom from interference.

The CDD is mapped to an partition with full memory access.

69 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

- A BSW function may be executed with timing protection and may run out of time,

Nevertheless the use of more than one partition with BSW modules introduces some

- A BSW function located in a trusted memory protected partition may cause a

**Figure 32: Startup of ECU** As a general hint it is always good to minimize the amount of code which is executed before the Os starts. Depending on the ASIL it might be required to develop all code of the startup as ASIL or to find other ways to make sure that nothing bad happened

during startup e.g. by checking relevant data at a later point in time.

users are allowed to trigger a sleep / do a wakeup validation.

depending on the mapping – may cross partition boundaries.

For the shutdown we have to distinguish different scenarios. From AUTOSAR perspective the EcuM also handles the shutdown. Compared with the startup we have a situation where the memory protection is enabled also during shutdown.

In AUTOSAR EcuM takes also care for the sleep / wakeup handling. If a system has specific safety requirements in this area, also the EcuM shall take care. E.g. check if

When BSW modules are mapped to different partitions they do not change the overall AUTOSAR error handling. E.g. calls to Dem or Det still take place and –

**3.2.5.2 Shutdown**

**3.2.5.3 Sleep / Wakeup**

<span id="page-68-0"></span>**3.2.6 Error handling**

new fault scenarios:

memory violation.

causing a timing violation.

70 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

**Figure 33: Timing fault** Here a runnable of a SWC calls an AUTOSAR service and continues execution in the QM BSW partition. From here a call to an ASIL module located in a different partition is performed. Then – right within the ASIL module – the timing violation takes place. The ASIL module has no chance to detect the problem and the system will shutdown.

To avoid such scenarios, trusted OsApplications have the ability to delay timing violation up to the point when the causing task (or ISR) leaves the partition. If both BSW partitions have the flag enabled the timing violation is reported at the point where the call from the SWC to the BSW module returns. Then it causes a violation and may end with a restart of the QM Application partition. The advantage here is

that the BSW does not report the issue and there is no need for a shutdown.

- A BSW function may try to access some hardware registers where it has no

In AUTOSAR systems without BSW distribution these issues are normally not detected because the timing protection is not used for BSW tasks. This may cause problems during normal program execution probably or at a later point in time. In a partitioned system where the protection is enabled also for BSW modules the problems are detected and reported via the OsProtectionHook. Although it is possible to restart a single OsApplication, restarting of single BSW partitions is not possible, since the BSW as whole has too many dependencies between the modules. This means that also for partitioned systems a protection fault is fatal and will cause a restart of the system. The advantage is that the fault can be detected much earlier

From the errors mentioned in [3.2.6](#page-68-0) the timing faults are a special case since they

and the restart can be made in a more controlled manner.

may happen at any time. E.g. consider the following example:

access to.

<span id="page-69-0"></span>**3.2.7 Timing protection**

- …

71 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

<span id="page-70-0"></span>**3.2.8 Combining Safety and Multi-Core**

respectively safety needs.

<span id="page-70-1"></span>**3.2.9 Performance Considerations** 

The overhead will be minimized if …

placing e.g. the PduR in a separate partition.

the number of such inter partition calls is minimal.

such features in the Os or memory mapping handling).

data. The buffer shall be on the callee side if possible.

limitations depending on the available hardware:

all cases more overhead.

<span id="page-70-2"></span>**3.2.10 Constraints**

72 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

 On some MCUs the access to registers is limited to specific processor modes. In such cases a peek/poke approach (see [3.2.4\)](#page-66-0) is usable but consumes more time than a direct access. The amount of time spend for these functions may be fine for startup or shutdown, but not during normal operation if performed

 Normally only write access is limited between (BSW) partitions. Sometimes even a read access to peripheral registers has write effects (e.g. reading the buffer of received characters). In such cases also the read access may be

 Sometimes the hardware does not support the use of memory protection while executing in privileged modes. In such cases it is recommended to run all partitions in non-privileged modes to use memory protection. The amount of

code which requires privilege modes shall be minimal in such cases.

Note that for those measures typically the MCAL vendor is responsible. This may

also apply for an MCAL qualified to an ASIL if the BSW is only QM.

with high frequency.

limited.

73 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

"Standardized BSW functional cluster"). It is very likely that modules of the

<span id="page-72-0"></span>**4 Outlook on Upcoming AUTOSAR Versions**

<span id="page-72-1"></span>**4.1 Known limitations**

standardized.

with a SchM\_Call().

functional clusters

In this chapter, we list changes to the distribution of BSW that may occur in the next backward incompatible release of AUTOSAR. Hence, the content of this chapter is not applicable to AUTOSAR 4.x implementations, but is supposed to show possible extensions and enhancements for future versions of AUTOSAR. Note that all these topics need to be considered in parallel, because definitions of BSW functional clusters and their standardized interfaces, which will be named "Standardized AUTOSAR BSW Cluster Interface" then, are needed to support a safety use case.

The support for Basic Software Allocation in AUTOSAR is currently limited to

following restrictions, which may not apply to future releases of AUTOSAR:

Communication between master and satellites is not standardized.

reused as is. If we would weaken this we can allow a more performant

There is only one QM BSW partition per core.

<span id="page-72-2"></span>**4.2 Inter BSW module calls in distributed BSW**

the call and can prepare the best environment for the call).

clusters can be allocated to the same or to different partitions.

standardized, just the technique is proposed here. Thus:

<span id="page-72-3"></span>**4.3 Standardized BSW functional clusters**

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

74 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

same stack (for instance I/O services, I/O hardware abstraction and I/O

 Standardize communication between functional clusters of different types via "Standardized AUTOSAR BSW cluster interfaces", as shown in [Figure 34.](#page-73-0)

<span id="page-73-0"></span>**Figure 34: Standardized BSW Functional Clusters**

drivers) will be assigned to the same functional cluster.

75 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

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

<span id="page-74-0"></span>**5 Glossary**

Specification [3].

<span id="page-74-1"></span>**5.1 Acronyms and abbreviations**

ASIL Automotive Safety Integrity Level

requirements)

MCAL microcontroller abstraction layer

MCU microcontroller unit, µC

**Abbreviation Explanation**

<span id="page-74-2"></span>**5.2 Technical Terms**

BSW functional cluster

AUTOSAR BSW Cluster Interface

**Term Explanation**

master may work properly even if the satellites are not available. In future versions of AUTOSAR, where case partitioning may be used to enhance safety, it may be recommended or mandatory to locate the master in a partition with a high trust level, e.g. in a trusted

master and satellite is implementation specific. One possibility is that the satellite only provides the interfaces to the other modules and routes all requests to the master and answers back to the other modules. In a different scenario, the satellite can provide the full functionality locally and only synchronizes its internal states with the

Satellite Part of a distributed BSW module. The distribution of work between

master if necessary. Intermediate forms between these two scenarios are possible, but the satellites in general cannot work

partition.

without the master.

76 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

77 of 77 Document ID 631: AUTOSAR\_EXP\_BSWDistributionGuide - AUTOSAR confidential -

<span id="page-76-0"></span>**6 References**

AUTOSAR\_TR\_Glossary

[3] Software Component Template

[4] Concept Enhanced BSW Allocation

[2] Glossary

[1] Requirements on Basic Software Module Description Template

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CONC\_EnhancedBSWAllocation

[5] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager