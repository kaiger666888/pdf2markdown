Design guidelines for using

• No content changes

• No content changes

• No content changes

Final to published

• Minor changes

• Minor changes

• Minor changes

• Initial release

1 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

to LaTex)

• No content changes (only converted

• Changed Document Status from

on Adaptive Platform

**Document Change History**

parallel processing technologies

**Document Title**

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 R19-03

2018-10-31 R18-10

2018-03-29 R18-03

2017-10-27 R17-10

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 884

technologies on Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

technologies on Adaptive Platform

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Scope](#page-6-0) 7

[5 Architectural design](#page-7-0) 8

[5.3 Rationale: decoupling of parallel processing specific knowledge from](#page-12-0)

[application development](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.4 Adaptive Platform methodology consideration](#page-12-1) . . . . . . . . . . . . . . 13

[6.1 Performance](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1 Interface granularity and communication overhead](#page-13-2) . . . . . . 14 [6.1.2 Data handling and throughput balancing](#page-13-3) . . . . . . . . . . . . 14 [6.2 Deterministic execution](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.3 Safety considerations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.4 Prospects](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.4.1 Adaptive Platform standard application services](#page-15-0) . . . . . . . 16 [6.4.2 More parallel processing within Adaptive Application](#page-15-1) . . . . . 16

[6 Non-functional design topics](#page-13-0) 14

3 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

[4.1 Definition of parallel processing "technologies"](#page-6-1) . . . . . . . . . . . . . . 7 [4.2 Audience](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[5.1 Background](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.1 Evolving parallel processing technologies](#page-7-2) . . . . . . . . . . . 8 [5.1.2 Distributed, concurrent, and parallel](#page-7-3) . . . . . . . . . . . . . . 8 [5.1.3 TLP/DLP/PLP](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Service-based parallel processing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Layered architectural view](#page-9-1) . . . . . . . . . . . . . . . . . . . 10 [5.2.2 Accelerator-model](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2.3 CPU/co-processor-model](#page-11-1) . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5

[1.1 Contents](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Prereads](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.3 Relationship to other AUTOSAR specifications](#page-3-3) . . . . . . . . . . . . . . 4

**Contents**

technologies on Adaptive Platform

This document specifies the guidelines for using parallel processing technologies on

The purpose of this document is to provide design guidelines for using parallel processing technologies on the Adaptive Platform. The focus is on software, especially the application layer including the services. General hardware discussions are also

4 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

This document is one of the high-level conceptual documents of AUTOSAR.

<span id="page-3-3"></span>**1.3 Relationship to other AUTOSAR specifications**

the Adaptive Platform, or Parallel Processing Guidelines, in short.

<span id="page-3-0"></span>**1 Introduction**

included to build the base for software.

Useful pre-reads are [\[1\]](#page-5-1) [\[2\]](#page-5-2) [\[3\]](#page-5-3) [\[4\]](#page-5-4).

Refer to Contents and Prereads.

<span id="page-3-1"></span>**1.1 Contents**

<span id="page-3-2"></span>**1.2 Prereads**

technologies on Adaptive Platform

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation Description**

in the AUTOSAR glossary [\[1\]](#page-5-1) must be defined in this chapter.

ADAS Autonomous Driving and Assistance System

ARA AUTOSAR Run-time for Applications

SOA Service-Oriented Architecture

Acronyms and abbreviations which have a local scope and therefore are not contained

5 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

technologies on Adaptive Platform

<span id="page-5-0"></span>**3 Related Documentation**

<span id="page-5-3"></span>[3] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-5-4"></span>[4] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-5-5"></span>[5] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

6 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

AUTOSAR\_TR\_Glossary

<span id="page-5-2"></span>[2] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-5-1"></span>[1] Glossary

technologies on Adaptive Platform

, and even various message passing APIs like MPI[4](#page-6-6)

<span id="page-6-0"></span>**4 Scope**

niques like OpenMP[1](#page-6-3)

<span id="page-6-2"></span>**4.2 Audience**

gramming language like OpenCL[3](#page-6-5)

advised to reference this document.

<span id="page-6-4"></span><sup>2</sup>https://www.threadingbuildingblocks.org/

<span id="page-6-6"></span><sup>4</sup>http://www.mcs.anl.gov/research/projects/mpi/

<span id="page-6-3"></span><sup>1</sup>http://www.openmp.org/

<span id="page-6-5"></span><sup>3</sup>https://jp.khronos.org/opencl

<span id="page-6-1"></span>**4.1 Definition of parallel processing "technologies"**

processing (see Distributed, concurrent, and parallel).

imum as deemed necessary to describe the design guidelines.

In this document, the meaning of parallel processing technologies is loosely defined. This is so on purpose, with hopes to provide design principles for parallel and related

The term "parallel processing technologies" in this document, therefore, covers both hardware and software. In term of hardware, multicore, manycore, DFP (Data-Flow Processor), GPU (Graphical Processing Unit), FPGA (Field Programmable Gate Array), or alike; in terms of software, multi-thread programming, pragma based tech-

, various template programming such as TBB[2](#page-6-4)

that are not by themselves parallel processing technologies but are tightly related to. The technologies also include various tooling that assists in designing and implementing the parallel processing technologies into an Adaptive Platform based system.

It is not a purpose of this document to list all the existing parallel processing technologies, to explain what they are, nor to guide how to use the technologies themselves. Nevertheless, the document may contain some references to the technologies as min-

This specification is for multiple domains of Adaptive Platform related designers and developers, namely the system designer who decides hardware/software partitioning, hardware designer who design and/or select computing hardware resources, a software designer who design overall software system architecture, Adaptive Platform de-

Adaptive Application developers, on the other hand, who may not directly use parallel processing technologies and only design sequential, single-threaded application, may find this irrelevant, if his/her software architect follows the architectural design guideline described in this document. However, nowadays it is becoming difficult to write an application without some form of multi-thread programming, and it is likely to be more so in future, so essentially everyone concerned with Adaptive Platform is

7 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

velopers, and developers of Adaptive Platform services running on ARA.

technologies on Adaptive Platform

AUTOSAR AP R22-11

, accelerator pro-

, compiler directives based threading like

- though these are not by themselves

. To further complicate the matter, OpenMP 4 now sup-

<span id="page-7-0"></span>**5 Architectural design**

<span id="page-7-2"></span>**5.1.1 Evolving parallel processing technologies**

the evolutions of these existing technologies.

threading libraries such as TBB, MTAPI[1](#page-7-4)

higher-level libraries such as OpenCV[3](#page-7-6)

ports accelerators. And this is not a complete list.

<span id="page-7-3"></span>**5.1.2 Distributed, concurrent, and parallel**

switch processing (threads) triggered by some event.

0BFFFB640F28/CppAMPLanguageAndProgrammingModel.pdf

there are C++ AMP[5](#page-7-8) and SYCL[6](#page-7-9)

<span id="page-7-6"></span><span id="page-7-5"></span><sup>2</sup>High Level Synthesis <sup>3</sup>http://opencv.org/

<span id="page-7-7"></span><sup>4</sup>https://www.khronos.org/openvx/

<span id="page-7-9"></span><sup>6</sup>https://www.khronos.org/sycl

The parallel processing technologies are still rapidly evolving, both in hardware and software. In hardware, GPGPU (General Purpose GPU) is one of them but never the only one - various manycore processors, data flow processors, FPGA, and some dedicated accelerators are emerging, and it seems there are more to come, including

The picture looks similar in software. Starting with the threading library offered by POSIX and C++ Standard libraries that the Adaptive Platform supports, and other

OpenMP, accelerator programming language like OpenCL and CUDAÂ <sup>R</sup> (proprietary), HLS[2](#page-7-5) compiler based FPGA programming, and various parallelization compilers/tools, such as graph or process network-based tools, which generally use threading underneath but technologically not limited to, and there are even model based parallelization tools that can take a SimulinkÂ <sup>R</sup> model as input. Also, there are various message passing APIs, like MPI, that often work along with these technologies. There are

, OpenVX[4](#page-7-7)

parallel processing libraries, they generally use parallel processing technologies underneath to accelerate the processing. At last, similar in a sense that they are higher-level,

In most cases, AUTOSAR systems are distributed systems. A distributed system is concurrent, meaning multiple tasks are running at the same time. Each subsystem in the distributed system has some sort of processing elements, typically CPUs (but not necessarily) - therefore at the whole this is a multi-processor system, capable of both concurrent and parallel computing. Note that if the Adaptive Platform runs on a singlecore processor Machine without any other computing elements, parallel processing is not possible, although concurrency still is, as OS provides the threading mechanism to

<span id="page-7-4"></span><sup>1</sup>The Multicore Association http://www.multicore-association.org/workgroup/mtapi.php

8 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

<span id="page-7-8"></span><sup>5</sup>http://download.microsoft.com/download/4/0/E/40EA02D8-23A7-4BD2-AD3A-

<span id="page-7-1"></span>**5.1 Background**

technologies on Adaptive Platform

Parallel processing may occur at different computing layers, from bit-level, instructionlevel, thread-level, (and/or) task-level. The definition of "task-level" differs among computing models and methodologies. In AUTOSAR Adaptive Platform software point of view, however, parallel processing strictly applies either on thread-level, process level, or on Machine (platform) level. It is also noteworthy to recognize that a process, in the context of the Adaptive Platform that is based on POSIX multi-process OS, is just a container for threads and not an execution entity like a thread by itself. The container provides an enclosure for a certain unique set of resources, which include some logical memory accessible by the process. This is also the same for the machines. It is always the thread-concurrency and parallelism (if more than two processors are available) at the software level that is directly executed on top of the AUTOSAR Adaptive Platform

There may be other processing elements that are either incapable of directly executing Adaptive Platform but offer some useful computing. GPU, FPGA, DFP (Data Flow Processor), and manycore processor, are representative examples, although some of them can execute some executive or OS, and even Adaptive Platform itself, fully or partially. If they are incapable of running Adaptive Platform at least partially, then the parallel processing capability can only be accessed by some kind of specific interfaces from a thread running on Adaptive Platform, regardless of the mechanism behind the interface. They are still programmable in one way or another - but just not in the way

The important architectural design consideration here is that parallel processing at large is a system level topic. Distributed, concurrent, and parallel processing are highly interrelated. One example is that a well-designed multi-threaded program may run concurrently on a single-core processor, or in parallel on a multi-core processor, or even distributed over two machines provided it uses some processor/Machine transparent

In general, there are three types of parallel processing: Task Level Parallelism (TLP), Data Level Parallelism (DLP), and Pipeline Level Parallelism (PLP). The TLP refers performing multiple tasks at the same time as they are (mostly) independent and (mostly) do not depend on each other. DLP refers to performing the same calculation with multiple, (mostly) non-interdependent sets of (large) data. The same calculation is multiplexed with the different set of data. PLP refers to executing multiple inter-dependent tasks in a pipeline fashion. Each task is assigned to a pipeline stage according to the

The three types of parallelism exist in multiple layers of the system. There can be system level parallelism, like two Adaptive Platform machines may have TLP or even PLP. Another example may be that multiple-camera-based 360-degree real-time object recognition may be realized by multiple Adaptive Platform machines performing DLP against a large data set of (virtual) vehicle surrounding video image. The point here

9 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

ARA and C++ bindings that the Adaptive Platform defines.

OS.

thread communication.

<span id="page-8-0"></span>**5.1.3 TLP/DLP/PLP**

data dependency of the task input/output.

technologies on Adaptive Platform

is that it is critical for a vehicle system designer to understand the system overall data flow and processing loads and allocate Adaptive Platform machines accordingly. This

The next physical level below is OS-thread level parallelism. The three types of paral-

Yet another physical level below is the instruction level parallelism. This is generally in the field of processor and compiler technologies. For example, a VLIW[7](#page-9-2) processor architecture has multiple execution units that allow concurrent execution of multiple instruction streams, in either TLP or DLP fashion. A SIMD (Single Instruction Multiple Data) co-processor instruction extension enables DLP at the instruction level. A GPGPU, in general, is a form of instruction level DLP in ["5.2.2](#page-11-0) *Accelerator-model*". The SIMD extension, on the other hand, is DLP in ["5.2.3](#page-11-1) *CPU/co-processor-model*". A manycore processor, including most of DFP (Data Flow Processor), offer in general MIMD (Multiple Instruction Multiple Data) instruction level parallelism. Since it is not the same single instruction as in the case of SIMD, MIMD can be used to implement

Also, regardless of the physical levels, namely Adaptive Platform Machine level, OSthread level, or Instruction level, the TLP, DLP, and PLP are not always used independently. For example, for the multi-stage processing of large data, the combination of

With the background provided in [5.1,](#page-7-1) the key concept of this guideline is to utilize the SOA of Adaptive Platform. That is, to push the use of parallel processing technologies underneath non-platform services, leaving the Adaptive Application free from the various parallel processing technologies used. The service 'implementation', on the other hand, will be specific to the choice of parallel processing technologies used. We call this model of parallel processing as ["5.2](#page-9-0) *Service-based parallel processing*".

This model allows the maximum reuse of Adaptive Application that requires high-performance computing in realizing its functionality. The heavy lifting part will be separated into non-platform services, and the implementation of services are free to utilize the full capability of the parallel processing technologies of choice, provided

Figure [5.1](#page-10-0) illustrates the overall architecture of the service-based parallel processing. The example is based on some ADAS domain application, but it is not the intention to

10 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

can be termed as an Adaptive Platform Machine level parallelism.

lelism described above can be implemented using OS threads.

all three forms of parallelism, namely TLP, DLP, and PLP.

<span id="page-9-0"></span>**5.2 Service-based parallel processing**

they conform to the safety/security requirements of the project.

DLP and PLP are popular.

<span id="page-9-1"></span>**5.2.1 Layered architectural view**

limit the domain in any way.

<span id="page-9-2"></span><sup>7</sup>Very Long Instruction Word

technologies on Adaptive Platform

<span id="page-10-0"></span>**Figure 5.1: Parallel processing consumer-provider layered view example**

The overall picture shows the producers and consumers of various parallel processing

The Adaptive Application layer is the Adaptive Application that uses various services. The Adaptive Application does (or should) not know which of the

The Service layer, in the context of this guideline, consists of the services which use parallel processing technologies. There are non-platform services that use ara::com. They provide C++ interface library generated from the service definition, which is used by the Adaptive Application. Note that these services may very well use other services internally. One example is that one may design a pre-processing or low-level sensing service, and a meta-data provider service that uses the output of the former service. Another example may be that one may design various detection services and a predictor service that use the detection services to predict the object in a future horizon. Also, note that there may well be some common higher-level library or engine used by the Service layer. Such a library may use some parallel processing library underneath. One example may be the relationship between OpenCV and OpenCL. OpenCV provides the vision processing framework/library, which underneath (can) use OpenCL to use programmable accelerators. The OpenCV library may be used by multiple services. This is similar for the relationship between OpenVX and OpenCL - however, unlike OpenCV, OpenVX is designed so that the OpenVX interface implementations can directly access the specific accelerators, without OpenCL in between. Therefore,

it is drawn to be in the Parallel processing library/language layer in the figure.

the purpose of employing the parallel processing in the first place.

The Service layer uses Parallel processing library/language layer, which can vary depending on the choice of parallel processing technologies used in the service implementation. The programming interface for this layer varies as discussed in ["5.1.1](#page-7-2) *Evolving parallel processing technologies*", and it is just not semantically possible to have a single unified interface to generalize all or even most of the different interface/languages, without severely impacting the performance benefit, which contradicts

11 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

services, in a top-down layered fashion.

services it is using uses parallel processing underneath.

technologies on Adaptive Platform

The Parallel processing library/languages layer interacts with the parallel processing hardware in different ways. There are two general models. One is accelerator-model, where the parallel processing library/language calls underneath some form of device drivers that directly controls the parallel processing hardware. The device driver, depending upon the design of OS used, maybe another process or some form of kernel module that executes in the context of OS kernel. The examples of this accelerator model include OpenCL/CUDA, OpenVX, etc. Figure [5.2](#page-11-2) shows the combined process

<span id="page-11-2"></span>**Figure 5.2: Accelerator-model example**

The other model is CPU/co-processor-model, where the parallel processing is executed directly by the CPUs with or without co-processor support. The most popular example is a threading model, which uses multiple POSIX threads to parallelize the processing. This can be fully handwritten, directive-based like OpenMP, or use some other vendor specific semi/full parallelization compiler technologies. Furthermore, there may be support for utilizing the specialized co-processor instructions, also may be manual or semi-automatic. Figure [5.3](#page-12-2) shows the combined process and physical architectural

12 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

views for threading-based (like POSIX threads) parallel processing.

and physical architectural views for OpenCL based parallel processing.

<span id="page-11-0"></span>**5.2.2 Accelerator-model**

<span id="page-11-1"></span>**5.2.3 CPU/co-processor-model**

technologies on Adaptive Platform

<span id="page-12-2"></span>**Figure 5.3: CPU/co-processor-model example**

<span id="page-12-0"></span>**5.3 Rationale: decoupling of parallel processing specific knowl-**

Understanding the specifics of non-general computing hardware requires specific skills. As previously mentioned, the parallel processing technologies are still actively being developed and evolving, it is hard at the best to understand all these. Some standardization effort, such as OpenCL, aims to ease this problem by setting up a hardware independent API set. However, in order to cover various types of hardware and also to fully exploit the hardware features for best performance, the OpenCL, in general, is very low-level API, essentially requiring the similar level of detailed hardware level

Our proposed model of Service-based parallel processing decouples the required knowledge of parallel processing hardware from Adaptive Application developers via Adaptive Platform service interfaces. This frees the Adaptive Application developers from acquiring the specific hardware knowledge every time a new, more efficient, or more suitable hardware is introduced, and also allows the system designer to do so if that the introduction of such hardware yields better system design. At the same time, this decoupling also frees hardware designers to come up with new, innovative parallel processing technologies, as long as they can provide the Adaptive Platform

Service-based parallel processing approach will not introduce any new Adaptive Platform methodology. It uses already defined service interface description to define the

13 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

**edge from application development**

<span id="page-12-1"></span>**5.4 Adaptive Platform methodology consideration**

knowledge.

services.

services required by the users.

technologies on Adaptive Platform

<span id="page-13-0"></span>**6 Non-functional design topics**

One of the primary purposes of using parallel processing is to achieve higher performance. Since "Service-based parallel processing" utilizes the SOA of Adaptive Plat-

The granularity of interface is the size of operation unit per API. If the granularity is small, the service has many API. The finer the granularity is, the more flexible the service is in general, because it will allow the different application to optimize its usage.

In SOA, increasing the granularity will increase the communication between the client and server in general. Caching mechanisms may circumvent that problem. However, in a real-time system such as Adaptive Platform, caching, depending on the architecture

In the Adaptive Platform, there are two possible approaches to minimize the communication overhead of services. One is to make the service interface as coarse as possible, especially for the interface that has a high frequency in its usage. For example, instead of providing an interface only for processing one datum, providing another interface for processing a batch of data at a time is recommended. The other approach is to optimize at the service interface library. This means that the service interface may cache some server-side data for client-local processing, and/or simple interfaces that set up or read fields in an object stored locally in the client process heap. The two

The overhead of moving very large data is costly. This is especially true if a lot of coping of data occurs. Often, parallel processing is used to perform processing a large amount of data, and this is often performed against a stream of data, constituting a data-flow processing. It is therefore essential to design the whole chain of data flow, from a data-generating device, a device driver, a primary server to process the raw data, a secondary server to work on the primary server output, then finally an Adaptive Application that uses the result of the secondary server. One typical design to achieve the highest throughput is to have all these components forming PLP, each component forming a stage of a pipeline. For the servers that perform heavy computation, DLP and/or PLP is employed. The data that flows between the components have to be propagated in an efficient manner, avoiding copying of the data where possible.

14 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

and implementation increases non-determinism, thus not a convenient choice.

form, the general performance-related design techniques also apply.

<span id="page-13-2"></span>**6.1.1 Interface granularity and communication overhead**

<span id="page-13-1"></span>**6.1 Performance**

techniques can be mixed.

<span id="page-13-3"></span>**6.1.2 Data handling and throughput balancing**

technologies on Adaptive Platform

If it is necessary to achieve a high level of deterministic execution by the service-based

For CPU/co-processor-model (Section [5.2.3\)](#page-11-1), especially if there are enough processing elements to perform the redundant execution in parallel, the approach can be applied

For accelerator-model (Section [5.2.2\)](#page-11-0), there is still the server process and also the main thread and some sub-threads, the main computation will be performed by the kernel executed on the accelerator. Although it varies, the accelerator is often only capable of executing a single kernel at a time. Therefore, it is not possible to perform the redundant execution in parallel, unless the accelerator is capable of running multiple kernels in parallel or by employing multiple accelerator units. With a single accelerator, one option is to perform the redundant execution in series. However, as this will impact the performance, a practical option is to abandon the redundant execution and take the system design approach of accepting the service-based parallel processing at ASIL-B, and another ASIL-B or higher sub-system for monitoring the result of accelerator-model

Safety is a system design topic. One of the typical issues is that the parallel processing hardware technology does not satisfy ASIL-D but only up to ASIL-B. The software can be developed based on ASIL-D practices but as the hardware is only capable of ASIL-B, as a whole it cannot achieve ASIL-D. The required ASIL for a "subsystem" depends on the system functionality it provides - e.g. parallel processing subsystem is used for ASIL-B system functionality, which computation result is safety-checked by ASIL-D subsystem. Or, one can go duplicate ASIL-B subsystem to achieve ASIL-D (though it may be expensive). The design guidelines for system design to achieve

To achieve the determinism that is essential for achieving ASIL-D by the service-based parallel processing, it is advised to follow the approach as discussed in "[\[5\]](#page-5-5) *Determin-*

This guideline, especially the parallel processing hidden under the service model, should be capable of surviving a long time to come, due to the intrinsic decoupling. There are two areas with foreseeable advancement in future; (1) Adaptive Platform standard application services and (2) more parallel processing directly within Adap-

15 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

overall functional safety requirements are out of the scope of this document.

parallel processing, the approach defined by [\[5\]](#page-5-5) should be followed.

<span id="page-14-0"></span>**6.2 Deterministic execution**

in a straightforward fashion.

<span id="page-14-1"></span>**6.3 Safety considerations**

service.

*istic execution*".

<span id="page-14-2"></span>**6.4 Prospects**

tive Application.

technologies on Adaptive Platform

<span id="page-15-0"></span>**6.4.1 Adaptive Platform standard application services**

<span id="page-15-1"></span>**6.4.2 More parallel processing within Adaptive Application**

APIs, however, this may not be sufficient.

help to consolidate the situation in future.

It should be reasonable for one to expect such application services that use parallel processing technologies to be standardized by the Adaptive Platform. This indeed will not occur immediately, nor all services at once - however, even incremental introduction of such services should help both the providers of parallel processing technologies and also users of such. Higher level API standardization, that uses parallel processing technologies underneath, are already emerging in some areas, such as OpenVX.

Following the service-based parallel processing design, Adaptive Application will use multiple services in parallel. As the number of services grows and if the Adaptive Application remains single-threaded, then the Adaptive Application itself can be a bottleneck in the whole processing chain. This will call for more parallel processing within Adaptive Application eventually. The Adaptive Platform already provides threading APIs of currently supported C++ standard and POSIX

AUTOSAR Adaptive Platform adopts the C++ standard, along with the CPP Coding Guidelines to use the language with safety and security in mind. The C++ standard is incrementally introducing parallel processing. The most of both open source and commercial compilers support the standard and widely used in the industry. Therefore, it is foreseeable and perhaps promising to introduce the more parallel processing technologies as the C++ standard progresses. One potentially promising standard is SYCL, as it is purely based on standard C++ with template libraries to write parallel processing, part of it being introduced in C++17. The single source approach with the standard language and also capable of mixing with normal C++ multi-threading may

16 of 16 Document ID 884: AUTOSAR\_EXP\_ParallelProcessingGuidelines

technologies on Adaptive Platform