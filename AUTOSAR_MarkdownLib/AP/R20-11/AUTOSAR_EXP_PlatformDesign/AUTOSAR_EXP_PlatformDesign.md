• Moderate amount of changes in the State Management, Update and Configuration Management, Cryptography, and Safety • Minor changes in Execution Management, Diagnostics,

Persistency, Identity and Access

• Updated the architecture logical view • Updates in Execution Management, Communication Management, Security, Diagnostics, Persistency,

• Minor changes in the architecture

State Management, Network Management, Update and

Configuration Management, Platform Health Management, Core Types chapters updated due to changes in

• Various minor updates for clarification • Changed Document Status from Final

Changes to reflect the latest SWS contents. Chapter 17.4 C++ coding

Changes to reflect the latest SWS

Management

logical view

SWS

to published

guidelines deleted.

contents.

**Document Title** Explanation of Adaptive Platform Design

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2019-03-29 19-03 AUTOSAR

2018-10-31 18-10 AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 706

1 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Update of a logical view of AP architecture.

Addition of Update and Configuration Management, State Management, Time

Synchronization, Adaptive Network

Management, Cryptography, and Core

Management, Identity Access

Added RESTful Communication

**Document Change History**

types.

Initial release

**Date Release Changed by Description**

Release Management

Release Management

Release Management

2018-03-29 18-03 AUTOSAR

2017-10-27 17-10 AUTOSAR

2017-03-31 17-03 AUTOSAR

2 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Disclaimer**

in writing from the publisher.

work.

3 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

[Figure 5-2 Deterministic Client....................................................................................28](#page-27-1) [Figure 6-1 State Management interactions.................................................................31](#page-30-1) [Figure 7-1 Service-oriented communication](#page-32-3) ...............................................................33 [Figure 7-2 Example Language and Network Binding](#page-33-1) .................................................34 [Figure 8-1 ara::rest stack architecture overview.........................................................37](#page-36-3) [Figure 8-2 ara::rest components.................................................................................38](#page-37-1) Figure 12-1 Overview NM [...........................................................................................48](#page-47-0) Figure 13-1 Overview Software Package [...................................................................50](#page-49-2) Figure 13-2 Overview [Backend Package....................................................................52](#page-51-1) [Figure 13-3 Overview Vehicle Package......................................................................53](#page-52-1) Figure 13-4 Packaging steps [......................................................................................54](#page-53-0) [Figure 13-5 Packages distribution to vehicle](#page-54-1) ..............................................................55 [Figure 13-6 Overview Processing and Activation of Software Package](#page-55-0) ....................56 [Figure 13-7 UCM Master state machine.....................................................................58](#page-57-2) Figure 14-1 IAM Sequence [.........................................................................................66](#page-65-0) Figure 15-1 Crypto Stack – [Reference Architecture...................................................68](#page-67-1) [Figure 15-2 CKI Key Management Interactions..........................................................69](#page-68-1) Figure 16-1 Overview Log and Trace [.........................................................................71](#page-70-0)

7 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-7-0"></span>**1 Introduction to this document**

for both AP users and AP implementers.

<span id="page-7-2"></span>the relevant RS, SWS, TR and EXP documents.

This specification describes the AUTOSAR Adaptive Platform (AP) design. The purpose of this document is to provide an overview of AP but is not to detail all the elements of AP design. It is to provide the overall design of the AP and key concepts

The document is organized as follows. It starts with [Technical Scope and Approach](#page-8-0) to provide some background of AP, followed by [Architecture](#page-14-0) describing both logical and physical views of AP. Independent chapters of [Methodology and Manifest](#page-18-1) and all

The detailed specification and discussions on the explained concepts are defined in

Functional Clusters follow, which are the units of functionalities of AP, each

This document is one of the high-level conceptual documents of AUTOSAR.

containing its overview and introductions to their key concepts.

**1.3 Relationship to other AUTOSAR specifications**

<span id="page-7-1"></span>**1.1 Contents**

**1.2 Prereads**

<span id="page-7-3"></span>Useful pre-reads are [1] [2] [3].

**Refer to** [Contents](#page-7-1) **and** [Prereads](#page-7-2)**.**

8 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-8-0"></span>**2 Technical Scope and Approach**

functionality.

<span id="page-8-2"></span>in the focus of standardization.

**2.2 Technology Drivers**

other is processors.

<span id="page-8-1"></span>**2.1 Overview – a landscape of intelligent ECUs** 

target vehicle and does not change significantly during vehicle lifetime.

Traditionally ECUs mainly implement functionality that replaces or augments electromechanical systems. Software in those deeply-embedded ECUs controls electrical output signals based on input signals and information from other ECUs connected to the vehicle network. Much of the control software is designed and implemented for the

New vehicle functions, such as highly automated driving, will introduce highly complex and computing resource demanding software into the vehicles and must fulfill strict integrity and security requirements. Such software realizes functions, such as environment perception and behavior planning, and integrates the vehicle into external backend and infrastructure systems. The software in the vehicle needs to be updated during the lifecycle of the vehicle, due to evolving external systems or improved

The **AUTOSAR Classic Platform (CP)** standard addresses the needs of deeplyembedded ECUs, while the needs of ECUs described above cannot be fulfilled. Therefore, AUTOSAR specifies a second software platform, the **AUTOSAR Adaptive Platform (AP)**. AP provides mainly high-performance computing and communication mechanisms and offers flexible software configuration, e.g. to support software update over-the-air. Features specifically defined for the CP, such as access to electrical signals and automotive specific bus systems, can be integrated into the AP but is not

There are two major groups of technology drivers behind. One is Ethernet, and the

The ever-increasing bandwidth requirement of the on-vehicle network has led to the introduction of Ethernet, that offers higher bandwidth and with switched networks, enabling the more efficient transfer of long messages, point-to-point communications, among others, compared to the legacy in-vehicle communication technologies such as CAN. The CP, although it supports Ethernet, is primarily designed for the legacy communication technologies, and it has been optimized for such, and it is difficult to

fully utilize and benefit from the capability of Ethernet-based communications.

Similarly, performance requirements for processors have grown tremendously in recent years as vehicles are becoming even more intelligent. Multicore processors are already in use with CP, but the needs for the processing power calls for more than multicore. Manycore processors with tens to hundreds of cores, GPGPU

9 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

(General Purpose use of GPU), FPGA, and dedicated accelerators are emerging, as

these offer orders of magnitudes higher performance than the conventional MCUs. The increasing number of cores overwhelms the design of CP, which was originally

computing power swells, the power efficiency is already becoming an issue even in data centers, and it is in fact much more significant for these intelligent ECUs. From semiconductor and processor technologies point of view, constrained by Pollack's Rule, it is physically not possible to increase the processor frequency endlessly and the only way to scale the performance is to employ multiple (and many) cores and execute in parallel. Also, it is known that the best performance-per-watt is achieved by a mix of different computing resources like manycore, co-processors, GPU, FPGA, and accelerators. This is called heterogeneous computing – which is now being exploited in HPC (High-Performance Computing) - certainly overwhelms the

It is also worthwhile to mention that there is a combined effect of both processors and faster communications. As more processing elements are being combined in a single

elements is becoming orders of magnitude faster and efficient than legacy inter-ECU communications. This has been made possible by the new type of processor interconnect technologies such as Network-on-Chip (NoC). Such combined effects of more processing power and faster communication within a chip also prompts the need for a new platform that can scale over ever-increasing system requirements.

The characteristic of AP is shaped by the Overview – [landscape of intelligent ECUs](#page-8-1) and [Technology Drivers.](#page-8-2) The landscape inevitably demands significantly more computing power, and the technologies trend provides a baseline of fulfilling such needs. However, the HPC in the space of safety-related domain while power and cost

To tackle them, AP employs various proven technologies traditionally not fully exploited by ECUs, while allowing maximum freedom in the AP implementation to leverage the

From top-down, the applications can be programmed in C++. It is now the language of choice for the development of new algorithms and application software in performance critical complex applications in the software industry and in academics. This should bring faster adaptations of novel algorithms and improve application development

efficiencies also matter, is by itself imposes various new technical challenges.

chip like manycore processors, the communication between these processing

<span id="page-9-0"></span>**2.3 Adaptive Platform – Characteristics**

designed for a single core MCU, though it can support multicore. Also, as the

scope of CP by far.

innovative technologies.

productivity if properly employed.

<span id="page-9-1"></span>**2.3.1 C++**

<span id="page-9-2"></span>**2.3.2 SOA**

10 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AP follows serviceoriented-architecture (SOA). The SOA is based on the concept that a system consists of a set of services, in which one may use another in turn, and applications that use

one or more of the services depending on its needs. Often SOA exhibits system-ofsystem characteristics, which AP also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases – the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication

Distributed computing is inherently parallel. The SOA, as different applications use a different set of services, shares this characteristic. The advancement or manycore processors and heterogeneous computing that offer parallel processing capability offer technological opportunities to harness the computing power to match the inherent parallelism. Thus, the AP possesses the architectural capability to scale its functionality and performance as the manycore-heterogeneous computing technologies advance. Indeed, the hardware and platform interface specification are only parts of the equation, and advancements in OS/hypervisor technologies and development tools such as automatic parallelization tools are also critical, which are to be fulfilled by AP provider and the industry/academic eco-system. The AP aims to accommodate such

There is no point in re-inventing the wheels, especially when it comes to

development of the AP itself and benefiting from the eco-systems of existing standards. It is, therefore, a critical focus in developing the AP specification not to casually introduce a new replacement functionality that an existing standard already

offers. For instance, this means no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

specifications, not implementations. As with already described in [C++,](#page-9-1) AP takes the strategy of reusing and adapting the existing open standards, to facilitate the faster

The systems that AP targets often require some level of safety and security, possibly at its highest level. The introduction of new concepts and technologies should not undermine such requirements although it is not trivial to achieve. To cope with the challenge, AP combines architectural, functional, and procedural approaches. The architecture is based on distributed computing based on SOA, which inherently makes each component more independent and free of unintended interferences, dedicated functionalities to assist achieving safety and security, and guidelines such as C++ coding guideline, which facilitates the safe and secure usage of complex

such as Ethernet.

technologies as well.

<span id="page-10-1"></span>**2.3.4 Leveraging existing standard**

superficially not easy to understand.

<span id="page-10-2"></span>**2.3.5 Safety and security**

language like C++, for example.

<span id="page-10-0"></span>**2.3.3 Parallel processing**

11 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-11-0"></span>**2.3.6 Planned dynamics**

configured ranges, for example.

12 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The AP supports the incremental deployment of applications, where resources and

development and integration, enabling short iteration cycles. Incremental deployment

qualification. Dynamic behavior of an application will be limited by constraints stated in the [Execution manifest.](#page-21-1) The interplay of the manifests of several applications may cause that already at design time. Nevertheless, at execution time dynamic allocation

Implementations of an AP may further remove dynamic capabilities from the software

communications are managed dynamically to reduce the effort for software

For product delivery, AP allows the system integrator to carefully limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety

of resources and communication paths are only possible in defined ways, within

configuration for production use. Examples of planned dynamics might be:

Although not directly reflected in the platform functionalities, the AP aims to be adaptive to different product development processes, especially agile based

**2.4 Integration of Classic, Adaptive and Non-AUTOSAR ECUs**

As described in previous sections, AP will not replace CP or Non-AUTOSAR platforms in IVI/COTS. Rather, it will interact with these platforms and external backend systems such as road-side infrastructures, to form an integrated system (Figure 2-1 [Exemplary deployment of different platforms,](#page-12-0) and Figure 2-2 [Exemplary](#page-12-1)  [interactions of AP and CP\)](#page-12-1). As an example, CP already incorporates SOME/IP,

processes. For agile based development, it is critical that the underlying architecture of the system is incrementally scalable, with the possibility of updating the system after its deployment. The architecture of AP should allow this. As the proof of concept, the AP specification itself and the demonstrator, the demonstrative

Restriction of dynamic memory allocation to the startup phase only

Fair scheduling policy in addition to priority-based scheduling

also supports explorative software development phases.

Pre-determination of the service discovery process

 Access to pre-existing files in the file-system only Constraints for AP API usage by Applications

<span id="page-11-2"></span>implementation of AP, are both developed with Scrum.

which is also supported by AP, among other protocols.

Fixed allocation of processes to CPU cores

Execution of authenticated code only

<span id="page-11-1"></span>**2.3.7 Agile**

<span id="page-12-1"></span>13 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 2-2 Exemplary interactions of AP and CP** 

<span id="page-12-0"></span>**Figure 2-1 Exemplary deployment of different platforms** 

<span id="page-13-0"></span>**2.5 Scope of specification**

be met to implement the platform itself.

AP defines the runtime system architecture, what constitutes a platform, and what functionalities and interfaces it provides. It also defines machine-readable models that are used in the development of such a system. The specification should provide necessary information on developing a system using the platform, and what needs to

14 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-14-0"></span>**3 Architecture**

<span id="page-14-1"></span>**3.1 Logical view** 

**platform service** in the figure.

and it is up to the design of AP implementation.

<span id="page-14-2"></span>**3.1.1 ARA**

releases of AP.

15 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-14-3"></span>**Figure 3-1 AP architecture logical view** Be aware that Figure 3-1 [AP architecture logical view](#page-14-3) contains Functional Clusters that are not part of the current release of AP, to provide a better idea of overall

structure. Further new Functional Clusters not shown here may well be added future

Figure 3-1 [AP architecture logical view](#page-14-3) shows the architecture of AP. The **Adaptive** 

functionalities of AP, and **Adaptive Platform Services** provide platform standard services of AP. Any AA can also provide Services to other AA, illustrated as **Non-**

The interface of Functional Clusters, either they are those of Adaptive Platform Foundation or Adaptive Platform Services, are indifferent from AA point of view – they just provide specified C++ interface or any other language bindings AP may support in future. There are indeed differences under the hood. Also, note that underneath the ARA interface, including the libraries of ARA invoked in the AA contexts, may use other interfaces than ARA to implement the specification of AP

**Applications (AA)** run on top of **ARA, AUTOSAR Runtime for Adaptive applications**. ARA consists of application interfaces provided by **Functional Clusters**, which belong to either **Adaptive Platform Foundation** or **Adaptive** 

**Platform Services**. Adaptive Platform Foundation provides fundamental

<span id="page-15-0"></span>**3.1.2 Language binding, C++ Standard Library, and POSIX API**

interference among applications.

combined use of both interfaces may be necessary.

<span id="page-15-1"></span>**3.1.3 Application launch and shutdown**

The language binding of these API is based on C++, and the C++ Standard library is also available as part of ARA. Regarding the OS API, only PSE51 interface, a singleprocess profile of POSIX standard is available as part of ARA. The PSE51 has been selected to offer portability for existing POSIX applications and to achieve freedom of

Note that the C++ Standard Library contains many interfaces based on POSIX, including multi-threading APIs. It is recommended not to mix the C++ Standard library threading interface with the native PSE51 threading interface to avoid

functionalities, such as setting a thread scheduling policy. In such cases, the

Lifecycles of applications are managed by Execution Management (EM).

complications. Unfortunately, the C++ Standard Library does not cover all the PSE51

Loading/launching of an application is managed by using the functionalities of EM, and it needs appropriate configuration at system integration time or at runtime to launch an application. In fact, all the Functional Clusters are applications from EM point of view, and they are also launched in the same manner, except for EM itself. Figure 3-2 [Applications](#page-15-2) illustrates different types of applications within and on AP.

16 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 3-2 Applications**

implementation is project specific. The SM also interact with other FCs to coordinate the overall machine behavior. The SM should use only the standard ARA interface to

<span id="page-15-2"></span>Note that decisions on which and when the application starts or terminates are not

made by EM. A special FC, called State Management (SM), is the controller, commanding EM based on the design of a system, arbitrating different states thus controlling the overall system behavior. Since the system here refers to the whole

machine AP and its application are running, the internal behavior thus the

maintain portability among different AP stack implementations.

<span id="page-16-0"></span>**3.1.4 Application interactions**

provided by the respective ARA interfaces.

<span id="page-16-2"></span>the software portability onto other AP implementations.

executable. Also, AA may constitute multiple executables.

<span id="page-16-1"></span>**3.1.5 Non-standard interfaces**

internal architecture in more detail.

Development View as described in [6].

<span id="page-16-3"></span>**3.2.1 OS, processes, and threads**

**3.2 Physical view**

as processes.

Regarding the interaction between AAs, PSE51 do not include IPC (Inter-Process-

Communication Management (CM) is the only explicit interface. CM also provides Service Oriented Communication for both intra-machine and inter-machine, which are transparent to applications. CM handles routing of Service requests/replies

regardless of the topological deployment of Service and client applications. Note that other ARA interfaces may internally trigger interactions between AAs, however, this is not an explicit communication interface but just a byproduct of functionalities

AA and Functional Clusters may use any non-standard interfaces, provided that they do not conflict with the standard AP functionalities and also that they conform to the safety/security requirements of the project. Unless they are pure application local runtime libraries, care should be taken to keep such use minimal, as this will impact

The physical architecture<sup>1</sup> of AP is discussed here. Note that most of the contents in

additional source of information, refer to EXP\_SWArchiteture which describes the AP

The AP Operating System is **required** to provide multi-process POSIX OS capability. Each AA is implemented as an independent process, with its own logical memory space and namespace. Note that a single AA may contain multiple processes, and this may be deployed onto a single AP instance or distributed over multiple AP instances. From the module organization point of view, each process is instantiated by OS from an executable. Multiple processes may be instantiated from a single

Functional Clusters are also typically implemented as processes. A Functional

Cluster may also be implemented with a single process or multiple (sub) processes. The Adaptive Platform Services and the non-platform Services are also implemented

All these processes can be a single-threaded process or a multi-threaded process. However, the OS API they can use differs depending on which logical layer the

<sup>1</sup> The 'physical architecture' here means mainly the Process View, Physical View, and some

this section are for illustration purpose only, and do not constitute the formal requirement specification of AP, as the internals of AP is implementation-defined.

Any formal requirement on the AP implementation is explicitly stated. As an

Communication), so there is no direct interface to interact between AAs.

17 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

processes belong to. If they are AAs running on top of ARA, then they should only use PSE51. If a process is one of the Functional Clusters, it is free to use any OS

In summary, from the OS point of view, the AP and AA forms just a set of processes,

processes, though it is up to the implementation of AP to offer any sort of partitioning.

functionalities available. Note that AA processes, may not use IPC directly and can

Adaptive Platform Foundation module or an Adaptive Platform Service. As described previously, these are generally both processes. For them to interact with AAs, which are also processes, they need to use IPC. There are two alternative designs to

achieve this. One is "Library-based" design, in which the interface library, provided by

the Functional Cluster and linked to AA, calls IPC directly. The other is "Servicebased" design, where the process uses Communication Management functionality

Communication Management interface, which coordinates IPC between the AA process and Server process. Note it is implementation-defined whether AA only directly performs IPC with Communication Management or mix with direct IPC with

A general guideline to select a design for Functional Cluster is that if it is only used locally in an AP instance, the Library-based design is more appropriate, as it is simpler and can be more efficient. If it is used from other AP instance in a distributed fashion, it is advised to employ the Service-based design, as the Communication Management provides transparent communication regardless of the locations of the

Foundation are "Library-based" and Adaptive Platform Services are "Service-based"

Finally, note that it is allowed for an implementation of an FC to not to have a process but realize in the form of a library, running in the context of AA process, as long as it fulfills the defined RS and SWS of the FC. In this case, the interaction between an AA and the FC will be regular procedure call instead of IPC-based as described

client AA and Service. Functional Clusters belonging to Adaptive Platform

In general, the Functional Clusters may interact with each other in the AP

implementation-specific ways, as they are not bound to ARA interfaces, like for example PSE51, that restricts the use of IPC. It may indeed use ARA interfaces of other Functional Clusters, which are public interfaces. One typical interaction model between Functional Clusters is to use protected interfaces of Functional

<span id="page-17-1"></span>**3.2.3 The interaction between Functional Clusters**

and has a Server proxy library linked to the AA. The proxy library calls

each containing one or multiple threads – there is no difference among these

<span id="page-17-0"></span>**3.2.2 Library-based or Service based Functional Cluster implementation**

As in Figure 3-1 [AP architecture logical view,](#page-14-3) a Functional Cluster can be an

These processes do interact with each other through IPC or any other OS

interface available.

only communicate via ARA.

the Server through the proxy library.

as the name rightly indicate.

previously.

18 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Clusters to provide privileged access required to achieve the special functionalities of

Also, from AP18-03, a new concept of Inter-Functional-Cluster (IFC) interface has been introduced. It describes the interface an FC provides to other FCs. Note that it is not part of ARA, nor does it constitute formal specification requirements to AP implementations. These are provided to facilitate the development of the AP

specification by clarifying the interaction between FCs, and they may also provide better architectural views of AP for the users of AP specification. The interfaces are

The AP regards hardware it runs on as a **Machine**. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or any other

On hardware, there can be one or more Machines, and only a single instance of AP runs on a machine. It is generally assumed that this 'hardware' includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips

The support for distributed, independent, and agile development of functional applications requires a standardized approach to the development methodology. AUTOSAR adaptive methodology involves the standardization of **work products** for

configuration; and the respective **tasks** to define how these work products shall interact to achieve the exchange of design information for the various activities

Figure 3-3 illustrates a draft overview of how adaptive methodology might be

the description of artifacts like services, applications, machines, and their

required for the development of products for the adaptive platform.

implemented. For the details of these steps see [3].

Functional Clusters.

<span id="page-18-0"></span>**3.2.4 Machine/hardware**

virtualized environment.

described in the Annex of respective FC SWS.

<span id="page-18-1"></span>form a single Machine if the AP implementation allows it.

**3.3 Methodology and Manifest**

19 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

20 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR CP and the system design for the entire vehicle will, therefore, have to cover both – ECUs built on top of the AUTOSAR CP and ECUs created on

**Figure 3-3 AP development workflow**

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR AP product and which is uploaded to the AUTOSAR AP product, potentially in combination with other artifacts (like binary files)

The usage of a Manifest is limited to the AUTOSAR AP. This does not mean, however, that all ARXML produced in a development project that targets the

In fact, the AUTOSAR AP is usually not exclusively used in a vehicle project.

that contain executable code to which the Manifest applies.

AUTOSAR AP is automatically considered a Manifest.

<span id="page-19-1"></span><span id="page-19-0"></span>**3.4 Manifest**

top of the AUTOSAR AP.

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that

application design aids the definition of the deployment of application software in the

**Execution manifest** This kind of Manifest is used to specify the deployment-related

An Execution manifest is bundled with the actual executable code to support the

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without

A Machine Manifest is bundled with the software taken to establish an instance of the

A Service Instance Manifest is bundled with the actual executable code that

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be

In addition to the Application Design and the different kinds of Manifest, the

AUTOSAR Methodology supports a **System Design** with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a System in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of Signals to Services to create a bridge between the service-

implements the respective usage of service-oriented communication.

any applications running on the machine) that runs an AUTOSAR AP.

apply to the creation of application software for the AUTOSAR AP. It is not necessarily required to be deployed to the adaptive platform machine, but the

Execution manifest and Service Instance Manifest.

information of applications running on the AUTOSAR AP.

integration of the executable code onto the machine.

used to store the content of the three kinds of Manifest.

oriented communication and the signal-based communication.

project.

transport protocols.

AUTOSAR AP.

21 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-21-0"></span>**3.5 Application Design**

the transport on the network

**3.6 Execution manifest**

possible to

to

service by means of the REST pattern Description of client and server capabilities

be reused in different deployment scenarios.

application software per machine.

<span id="page-21-1"></span>implementations for different deployment scenarios.

actual deployment of an application onto the AUTOSAR AP.

implementation

The application design describes all design-related modeling that applies to the

 Service interfaces as the pivotal element for service-oriented communication Definition how service-oriented communication is accessible by the application Persistency Interfaces as the pivotal element to access persistent data and files

Definition how the Platform Health Management is accessible by the application

Serialization properties to define the characteristics of how data is serialized for

REST service interfaces as the pivotal element to communicate with a web

Grouping of applications in order to ease the deployment of software.

The artifacts defined in the application design are independent of a specific deployment of the application software and thus ease the reuse of application

The purpose of the execution manifest is to provide information that is needed for the

The general idea is to keep the application software code as independent as possible from the deployment scenario to increase the odds that the application software can

With the execution manifest the instantiation of applications is controlled, thus it is

instantiate the same application software several times on the same machine, or

deploy the application software to several machines and instantiate the

Data types used to classify information for the software design and

Definition how persistent storage is accessible by the application

Definition how crypto software is accessible by the application

Definition how Time Bases are accessible by the application

creation of application software for the AUTOSAR AP.

Application Design focuses on the following aspects:

Definition how files are accessible by the application

22 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The Execution manifest focuses on the following aspects:

**3.7 Service Instance Manifest**

specific communication technology.

 The configuration of E2E protection The configuration of Security protection The configuration of Log and Trace

running on specific hardware (machine).

 Definition of the used machine states Definition of the used function groups

 The configuration of the Crypto platform Module The configuration of Platform Health Management

The configuration of Time Synchronization

how many processor cores are available)

The Machine Manifest focuses on the following aspects:

compatible on both sides.

<span id="page-22-1"></span>**3.8 Machine Manifest**

the definition of DHCP).

Startup configuration to define how the application instance shall be started. The

The implementation of service-oriented communication on the network requires configuration which is specific to the used communication technology (e.g.

SOME/IP). Since the communication infrastructure shall behave the same on the provider and the requesters of a service, the implementation of the service must be

Service interface deployment to define how a service shall be represented on the

Service instance deployment to define for specific provided and required service

instances the required credentials for the communication technology.

The machine manifest allows to configure the actual adaptive platform instance

 Configuration of the network connection and defining the basic credentials for the network technology (e.g. for Ethernet this involves setting of a static IP address or

Configuration of the service discovery technology (e.g. for SOME/IP this involves

Configuration of the adaptive platform functional cluster implementations (e.g. the

Documentation of available hardware resources (e.g. how much RAM is available;

the definition of the IP port and IP multicast address to be used).

operating system provides a list of OS users with specific rights).

Each startup may be dependent on machines states and/or function group states.

startup includes the definition of startup options and access roles.

<span id="page-22-0"></span>Resource Management, in particular resource group assignments.

The Service Instance Manifest focuses on the following aspects:

23 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-23-0"></span>**4 Operating System**

The Operating System (OS) is responsible for run-time scheduling, resource management (including policing memory and time constraints) and inter-process communication for all Applications on the Adaptive Platform. The OS works in conjunction with Execution Management which is responsible for platform

The Adaptive Platform does not specify a new Operating System for highly performant processors. Rather, it defines an execution context and Operating

The OSI specification contains application interfaces that are part of ARA, the standard application interface of Adaptive Application. The OS itself may very well provide other interfaces, such as creating processes, that are required by Execution

Management to start an Application. However, the interfaces providing such

The OSI provides both C and C++ interfaces. In the case of a C program, the

<span id="page-23-2"></span>function calls defined in the C++ Standard and its Standard C++ Library.

functionality, among others, are not available as part of ARA and it is defined to be

application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [1]. During compilation, the compiler determines which C library from the platform's operating system provides these C functions and the applications executable shall be linked against at runtime. In case of a C++ program, application software component's source code includes

There are several operating systems on the market, e.g. Linux, that provide POSIX compliant interfaces. However, applications are required to use a more restricted API

The general assumption is that a user Application shall use PSE51 as OS interface whereas platform Application may use full POSIX. In case more features are needed on application level they will be taken from the POSIX standard and NOT newly

The implementation of Adaptive Platform Foundation and Adaptive Platform Services functionality may use further POSIX calls. The use of specific calls will be left open to

to the operating systems as compared to the platform services and foundation.

System Interface (OSI) for use by Adaptive Applications.

platform implementation dependent.

initialization and uses the OS to perform the start-up and shut-down of Applications.

<span id="page-23-1"></span>**4.1 Overview**

**4.2 POSIX**

specified wherever possible.

the implementer and not standardized.

24 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-24-0"></span>**4.3 Scheduling**

<span id="page-24-2"></span>pages in memory.

functionalities.

**4.6 Networking**

within and across systems.

stack.

**4.4 Memory management**

**4.5 Device management**

<span id="page-24-3"></span>through Adaptive Platform Services.

25 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The Operating System provides multi-threading and multi-process support. The standard scheduling policies are SCHED\_FIFO and SCHED\_RR, which are defined by the POSIX standard. Other scheduling policies such as SCHED\_DEADLINE or any other operating system specific policies are allowed, with the limitation that this

One of the reasons behind the multi-process support is to realize 'freedom of

interferences' among different Functional Clusters and AA. The multi-process support by OS forces each process to be in an independent address space, separated and protected from other processes. Two instances of the same executable run in

different address spaces such that they may share the same entry point address and code as well as data values at startup, however, the data will be in different physical

Device management is largely Operating System-specific. Intentionally, the Adaptive

Platform Foundation favors the creation of services to expose the main system

While there is no current plan to standardize the concrete APIs of device drivers themselves, higher-level functionality fulfilled by such drivers may be standardized

The main interconnection mechanism between multiple Machines, as well as with other sensors is expected to be based on Ethernet. Consequently, the use of

It is therefore expected that the Operating System will provide such a networking

additional features like VLAN, IPSEC and more are enabling secure communications

Applications will transparently benefit from the networking support by using Communication Management. As part of the Adaptive Platform Foundation,

TCP/IP- and UDP/IP-based protocols is clearly described.

<span id="page-24-1"></span>may not be portable across different AP implementations.

<span id="page-25-0"></span>**5 Execution Management**

<span id="page-25-2"></span>run-time scheduling of Applications.

**5.2 System Startup**

Execution manifest information.

Execution Management is responsible for all aspects of system execution

management including platform initialization and startup/shutdown of Applications. Execution Management works in conjunction with the Operating System to perform

When the Machine is started, the OS will be initialized first and then Execution Management is launched as one of the OS's initial processes. Other functional

clusters and platform-level Applications of the Adaptive Platform Foundation are then launched by Execution Management. After the Adaptive Platform Foundation is up and running, Execution Management continues launching Adaptive Applications. The startup order of the platform-level Applications and the Adaptive Applications are determined by the Execution Management, based on Machine Manifest and

<span id="page-25-1"></span>**5.1 Overview**

26 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Through these mechanisms, a Trusted Platform can be established.

<span id="page-25-3"></span>**Figure 5-1 AP start-up sequence** Execution Management optionally supports authenticated Startup where starting from a trust anchor the Adaptive Platform is started while maintaining the chain of trust. During authenticated startup Execution Management validates the authenticity and integrity of applications and will prevent their execution if violations are detected.

<span id="page-26-0"></span>**5.3 Execution Management Responsibilities**

1. Platform Lifecycle Management

2. Application Lifecycle Management

**5.4 Deterministic Execution**

5-2 [Deterministic Client"](#page-27-1).

deployed Applications.

<span id="page-26-1"></span>manifests.

management and Application execution management including:

Execution Management is responsible for all aspects of Adaptive Platform execution

Execution Management is launched as part of the Adaptive Platform startup phase and is responsible for the initialization of the Adaptive Platform and

The Execution Management is responsible for the ordered startup and shutdown of the deployed Applications. The Execution Management determines the set of

Platform startup or later, however it is not expected that all will begin active work immediately since many Applications will provide services to other Applications

deployed Applications based on information in the Machine Manifest and Execution manifests and derives an ordering for startup/shutdown based on declared Application dependencies. Depending on the Machine State and on the

Function Group States, deployed Applications are started during Adaptive

Applications since this is the responsibility of the Operating System. However, the Execution Management is responsible for initialization/configuration of the OS to enable it to perform the necessary run-time scheduling based on information

extracted by the Execution Management from the Machine Manifest and Execution

Deterministic execution provides a mechanism such that a calculation using a given input data set always produces a consistent output within a bounded time. Execution Management distinguishes between time and data determinism. The former states that the output is always produced by the deadline whereas the latter refers to generating the same output from the same input data set and internal state.

The support provided by Execution Management focuses on data determinism as it assumes time determinism has handled by the provision of sufficient resources. For data determinism, Execution Management provides the DeterministicClient APIs to support control of the process-internal cycle, a deterministic worker pool, activation time stamps, and random numbers. DeterministicClient interacts with Communication Management to synchronize data handling with cycle activation. The API supported by DeterministicClient and its interaction with an application is illustrated in ["Figure](#page-27-1) 

and therefore wait and "listen" for incoming service requests.

The Execution Management is not responsible for run-time scheduling of

27 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

28 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 5-2 Deterministic Client**

The Adaptive Platform permits execution of multiple Adaptive Applications on the same Machine and thus ensuring freedom from interference is a system property. Hence an incorrectly behaving Adaptive Application should be limited with respect to its ability to affect other applications, for example, an application should be prevented from consuming more CPU time than specified due to the potential for consequent

Execution Management supports freedom from interference through the configuration of one or more ResourceGroups to which application's processes are assigned. Each ResourceGroup may then be assigned a limit for CPU time or memory that permits

impacts on the correct functioning of other applications.

restricting the Application's available resources.

<span id="page-27-1"></span><span id="page-27-0"></span>**5.5 Resource Limitation**

<span id="page-28-0"></span>**5.6 Application Recovery**

**5.7 Trusted Platform**

integrator to build a Trusted Platform.

Execution Management is configured properly.

by an already authenticated and thus trustworthy entity.

<span id="page-28-1"></span>Manifest.

HSM.

Execution Management is responsible for the state-dependent management of Process start/stop, so it has to have the special right to start and stop Processes. The Platform Health Management monitors Processes and could trigger a Recovery

Action in case any Process behaves not within the specified parameters. The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the Execution

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the platform has legitimate origin. Keeping this property allows the

A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an

A system designer is responsible to ensure at least that the system starts beginning with a Trust Anchor and that the trust is kept until the Execution Management is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system may have been checked at this point in the system start-up. However, if the system designer only ensured that the already executed software has been checked regarding integrity and authenticity, the Execution Management takes over responsibility on continuing the chain of trust when it takes over control of the system. In this case, the system integrator is responsible to ensure that the

One example of passing trust from the Trust Anchor to the OS and the Adaptive Platform (i.e. establishing a chain of trust) could look like this: The Trust Anchor - as an authentic entity by definition - authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started Executable shall be authenticated first. This authenticity check shall be done by an already authenticated entity, i.e. the authenticity check could be done e.g. by the Executable started previously or by some external entity like an HSM, for example.

After the OS has been authentically started, it shall launch Execution Management as one of its first processes. Before Execution Management is being launched, the OS shall ensure that the authenticity of the Execution Management has been verified

29 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Note: If authentication is not checked by the functionality of the Trust Anchor itself,

instance, if the Crypto API shall be used to verify authentication of Executables, the Crypto API itself shall be authenticated by some trusted entity before it is used.

Execution Management takes now over the responsibility of authenticating Adaptive Applications before launching them. However, there exists more than one possibility

SWS\_ExecutionManagement, a list of possible mechanisms is provided that fulfill

which is authentic by definition, the Software that shall be applied to verify authenticity of an Executable has to be authenticated before it is applied. For

to validate the integrity and authenticity of the Executable code. In

this task.

30 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-30-0"></span>**6 State Management**

needs.

State Management is a unique Functional Cluster that is intended to be mostly an ECU development project specific, and generally, the final implementation is to be performed by the system integrator. It is responsible for all aspects of the operational state of the AUTOSAR Adaptive Platform, including handling of incoming events, prioritization of these events/requests to set the corresponding internal states. State Management may consist of one or more state machines depending on the project

The State Management interact with Adaptive Applications via project specific

between State Management and other Function Clusters shall be done via a

standardized interface(s) defined by each Function Cluster.

ara::com service interface consisting of 'Fields" as described below. The interaction

<span id="page-30-1"></span>31 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 6-1 State Management interactions**

The following effects can be requested by State Management:

• Project-specific actions could be performed

from Diagnostics

Management

any.

Management.

Management or by Execution Management

within (parts of) the machine (e.g. Power Modes)

scope of Communication Groups of Communication Management.

encapsulate the actual arbitration logic into project specific code.

based on standardized configuration parameters.

• FunctionGroups can be requested to be set to a dedicated state

• Other Adaptive (Platform) Applications can be influenced in their behavior

• Recover from (supervision) errors when being informed by Platform Health

• Influence behavior of running Processes to achieve synchronized behavior

• Execution of project specific reset per Diagnostic Addresses on request

• Preparation and verification of software clusters for being installed, updated or removed on request from Update and Configuration

To achieve synchronized behavior State Management provides defined messages and reply messages from where ara::com methods and fields are generated in the

State Management provides a set of 'Trigger' and 'Notifier' fields via ara::com. The SM essentially listens to the 'Triggers', and perform implementation‐specific state machine processing internally, and provides the effect to the 'Notifier' fields if there is

Since State Management functionality is critical, access from other Functional Clusters or Applications must be secured, e.g. by IAM (Identity and Access

Management). State Management is monitored and supervised by Platform Health

State Management functionality is highly project-specific, and AUTOSAR decided against specifying functionality like the Classic Platforms BswM for the Adaptive Platform for now. It is planned to only specify a set of basic service interfaces and to

The arbitration logic code might be individually developed or (partly) generated,

• (Partial) Networks can be requested to be de- / activated • The machine can be requested to be shutdown or restarted

32 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-32-0"></span>**7 Communication Management**

<span id="page-32-2"></span>the specific purpose of their application.

A service consists of a combination of

Communication Management software.

**7.2 Service Oriented Communication**

The Communication Management is responsible for all aspects of communication

The concept behind is to abstract from the actual mechanisms to find and connect communication partners such that implementers of application software can focus on

The notion of a service means functionality provided to applications beyond the functionality already provided by the basic operating software. The Communication Management software provides mechanisms to offer or consume such services for

Communication paths between communication partners can be established at

*Service Registry* that acts as a brokering instance and is also part of the

design-, at startup- or at run-time. An important component of that mechanism is the

intra-machine communication as well as inter-machine communication.

between applications in a distributed real-time embedded environment.

<span id="page-32-1"></span>**7.1 Overview**

 Events Methods Fields

33 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 7-1 Service-oriented communication**

<span id="page-32-3"></span>Each application that provides services registers these services at the *Service Registry*. To use a service a consuming application needs to find the requested

service by querying the *Service Registry*, this process is known as *Service* 

The Communication Management provides standardized means how a defined service is presented to the application implementer (upper layer, *Language Binding*) as well as the respective representation of the service's data on the network (lower layer, *Network Binding*). This assures portability of source code and compatibility of

The *Language binding* defines how the methods, events, and fields of a service are translated into directly accessible identifiers by using convenient features of the targeted programming language. Performance and type safety (as far as supported by the target language) are the primary goals. Therefore, the *Language Binding* is typically implemented by a source code generator that is fed by the service interface

compiled services across different implementations of the platform.

**7.3 Language binding and Network binding**

<span id="page-33-0"></span>*Discovery*.

definition.

34 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 7-2 Example Language and Network Binding**

<span id="page-33-1"></span>The *Network Binding* defines how the actual data of a configured service is serialized and bound to a specific network. It can be implemented based on Communication Management configuration (interface definition of the AUTOSAR meta model) either

by interpreting a generated service specific recipe or by directly generating the serializing code itself. Currently, Communication Management supports SOME/IP, DDS, IPC (Inter-Process-Communication or any other custom binding), and Signal

The local *Service Registry* is also part of the *Network Binding*.

PDU (Signal-Based Network binding).

35 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Please note: the interface between *Language Binding* and *Network Binding* is considered as a private interface inside Communication Management software. Therefore, a normative specification defining this interface is currently out of scope. Nevertheless, platform vendors are encouraged to define independently such an interface for their software to allow for easy implementation of other *Language Bindings* than C++ together with other *Network Bindings* inside their platform

**7.4 Generated Proxies and Skeletons of C++ Language Binding**

A generator that is part of the development tooling for the Communication

For Service Methods, a Service Requester Proxy provides mechanisms for

features of the Core Type ara::core::future. See chapter [18.1.](#page-75-1)

of the fields, events, and methods of each respective service.

The upper layer interface of the C++ Language Binding provides an object-oriented mapping of the services defined in the interface description of the AUTOSAR meta

Management software generates C++ classes that contain type safe representations

On the service implementation side, these generated classes are named *Service Provider Skeletons.* On the client side, they are called *Service Requester Proxies*.

synchronous (blocking the caller until the server returns a result) and asynchronous calling (called function returns immediately). A caller can start other activities in

parallel and receives the result when the server's return value is available via special

A platform implementation may be configured such that the generator creates mockup classes for easy development of client functionality when the respective server is not yet available. The same mechanism can also be used for unit testing the client.

Whereas proxy classes can be used directly by the client the *Service Provider* 

implementation shall derive from the generated base class and implement the

The interfaces of ara::com can also provide proxies and skeletons for safety-related E2E protected communication. These interfaces are designed that compatibility to the applications is assured independent whether E2E protection is switched on or off.

The configuration of communication paths can happen at design-, at startup- or at

*Skeletons* for the C++ binding are just abstract base classes. A service

<span id="page-34-0"></span>implementation.

respective functionality.

<span id="page-34-1"></span>**7.5 Static and dynamic configuration**

run-time and is therefore considered either static or dynamic:

model.

service discovery is not needed at all as the server knows all clients and clients

the clients know the server but the server does not know the clients. Event subscription is the only dynamic communication pattern in the application.

No communication paths are known at configuration time. An API for Service discovery allows the application code to choose the service instance at runtime.

In SOA environments the client and the provider of a service rely on a contract which covers the service interface and behavior. During the development of a service the service interface or the behavior may change over time. Therefore, service contract versioning has been introduced to differentiate between the different versions of a service. The AUTOSAR Adaptive platform supports contract versioning for the design and for the deployment phase of a service. Additionally, the Service Discovery of a client may be configured to support version backwards-combability. This means that

Besides the Service Oriented Communication, the Communication Management also

channel, and to read and write raw data (a stream of bytes) over the communication channel. The Raw Data Stream channels can be configured by an integrator by applying deployment information, containing e.g. network endpoint information and selected protocols. Currently, TCP/IP sockets shall be used as a transport layer, but other alternatives can be added in the future. The Raw Data Stream interface is

a client service can connect to different provided service versions if these are

provides a standalone API for processing raw binary data streams towards an external ECU, e.g. a sensor in an ADAS system. The API is static and implements functionality for a client application to establish a communication channel to a server, and for a server application to wait for incoming connections from a client. The API provides functionality for both clients and servers, to destroy a communication

<span id="page-35-1"></span>backwards-compatible to the required service version of the client.

**Full static configuration**:

**No discovery by application code:** 

<span id="page-35-0"></span>**7.6 Service Contract Versioning**

**7.7 Raw Data Streaming Interface**

available in the namespace ara::com::raw.

**Full service discovery in the application**:

know the server.

36 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-36-0"></span>**8 RESTful Communication**

<span id="page-36-2"></span>HTTP/JSON client and vice versa.

**8.2 Architecture**

ara::rest.

Both communication stacks, ara::com and ara::rest can establish communication paths between Adaptive Applications. ara::rest is a framework to build RESTful APIs as well as specific services on top of such an API. It does not define a specific API out-of-the-box to construct directly RESTful services. This framework is modular, it

AUTOSAR peers. For example, an ara::rest service can communicate with a mobile

enables developers to access different layers involved in RESTful message transactions directly. In contrast, the focus of ara::com is to provide a traditional function call interface and to hide all details of the transactions beyond this point. Another important difference is that ara::rest ensures interoperability with non-

The Architecture of ara::rest is based on a modular design which supports developers at the level of API as well as service design. The following diagram illustrates its general design. It depicts how a service application is composed in

<span id="page-36-1"></span>**8.1 Overview**

37 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-36-3"></span>**Figure 8-1 ara::rest stack architecture overview** The generic REST layer of ara::rest only provides three fundamental abstractions: A tree-structured message payload (Object Graph), a URI and a request method (like GET or POST known from HTTP). From these basic primitives domain-specific RESTful APIs can be composed which defines a concrete high-level protocol for interaction via object graphs, URI and methods. Its purpose is to define the rules for access into a domain-specific data model and to provide an abstract (C++) API to an application. Instead of using this Domain API, it is also possible for an Adaptive

<span id="page-37-0"></span>Application to use ara::rest directly when this further abstraction is not needed.

<span id="page-37-1"></span>**Figure 8-2 ara::rest components**  The Object Graph is a protocol-binding independent tree-like data structure which is the cornerstone of all ara::rest communication. Its purpose is to map to a protocol format such as JSON as well as to C structs. This maximizes compatibility with non-ARA communication peers and Classic AUTOSAR. Object graphs are transmitted in messages which abstract completely from a concrete underlying protocol binding.

Messages encapsulate the entire context of a request/reply communication cycle in

The routing concept provides a means to map requests (including request method and URI) onto user-defined handler functions. Routing is the cornerstone to lift

ara::rest provides so-called (network) endpoints for server and client communication which both provide a comparable degrees of resource control. Both are designed to provide fast and efficient communication capabilities on single as well as multi-core

The entire framework design is strictly geared towards maximal resource control. All computations and allocations can be strictly controlled and customized to the precise

Still they enable a user to access protocol-specific details if required.

abstraction from generic REST into a specific kind of RESTful API.

Uri is a generic RFC-compliant but highly efficient URI representation.

the asynchronous programming model of ara::rest.

needs of an application (deployment).

ara::rest comprises of the following set of components.

**8.3 Components**

systems.

38 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-38-0"></span>**9 Diagnostics**

<span id="page-38-1"></span>**9.1 Overview**

the foundation layer.

the Classic Platform.

clients, production-/workshop tester).

<span id="page-38-2"></span>be able to repair the vehicle.

**9.2 Software Cluster**

cases.

39 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The Diagnostic Management (DM) realizes the ISO 14229-5 (UDSonIP) which is

Diagnostic Management represents a functional cluster of the Adaptive Platform on

The configuration is based on the AUTOSAR Diagnostic Extract Template (DEXT) of

The supported Transport Layer is DoIP. DoIP is a vehicle discovery protocol and designed for off-board communication with the diagnostic infrastructure (diagnostic

UDS is typically used within the production of a vehicle and within the workshops to

The atomic updateable/extendable parts are managed by *SoftwareClusters (SWCL).*  A *SoftwareCluster* contains all parts which are relevant to update installed or deploy a particular set of new functionalities/applications. Hence the Adaptive Diagnostics Manager supports an own *DiagnosticAddress* for each installed *SoftwareCluster*. Note that this *SoftwareCluster* is also coupled with the Software Package of UCM so

<span id="page-38-3"></span>that the *SoftwareCluster* can be updated or newly introduced to a machine.

support of further UDS services will be extended in future releases.

diagnostic clients. This allows satisfying the demands of modern vehicle

The diagnostic communication sub-cluster realizes the diagnostic server (like the DCM of the Classic Platform). Currently, the supported services are limited, but the

Besides the pseudo-parallel client handling of ISO 14229-1, the Diagnostic Manager (DM) is extended to support full parallel handling in the default session of different

architectures including several diagnostic clients (tester) for data collection, access from the backend and finally some of the classic workshop and production use-

**9.3 Diagnostic communication sub-cluster** 

In-vehicle or for remote diagnostics often other transport protocols are used, wherefore an API to extend the platform with a custom transport layer is provided.

based on the ISO 14229-1 (UDS) and ISO 13400-2 (DoIP).

<span id="page-39-0"></span>**9.4 Diagnostic in Adaptive Application (AA)**

- A RoutineControl message is available as a

- A DataIdentifier Message is available as a

takes care of the serialization.

**9.5 Typed vs generic interfaces**

o Typed interface.

serialization.

o Generic interface

o Typed interface

o Generic interface

o DataElement individual

different processes.

<span id="page-39-2"></span>**9.6 Diagnostic conversations**

Adaptive Platform.

The DM dispatch as a diagnostic server incoming diagnostic requests (like a routine

The API signature includes all requests- and response message parameters with their primitive types. The DM takes care of the

The API signature includes only a Byte-Vector for the request- and response message. The application is in the responsibility of the

The same API could be used for multiple RoutineControl messages.

The API signature includes all requests- (for writing) and response message (for reading) parameters with their primitive types. The DM

The API signature includes only a Byte-Vector for the request- and response message. The application is in the responsibility of the

Each request- and response message parameter has its own interface. This is the highest level of abstraction i.e. any change in the requestand response message structure will have no effect on the API. Further, the parameters of the same diagnostic message could be in

This API is individual to a specific RoutineControl message.

<span id="page-39-1"></span>control or DID service) to the mapped providing port of the corresponding AA. To realize this the AA needs to provide a specialized *DiagnosticPortInterface*.

There are different abstraction levels of *DiagnosticPortInterfaces* available:

request- and response message serialization.

request- and response message serialization.

40 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

As the DM demands pseudo-parallel handling as it is mentioned above, it supports Diagnostic Conversations to reflect a distinct conversation between a Diagnostic Client and a Diagnostic Server. A Diagnostic Server is identified by a target address of the according UDS request and is dynamically allocated during run-time in the

<span id="page-40-0"></span>**9.7 Event memory sub-cluster**

management (like the DEM of the Classic Platform).

to the DTC like the number of reoccurrences).

configurable UserMemories (accessible via 0x19 17/18/19).

the Snapshot- or ExtendedDataRecord is changed.

or multiple DiagnosticEvent(s).

Operation Cycles.

The event memory sub-cluster is responsible for DiagnosticTroubleCode (DTC)

An active DTC is representing a certainly detected issue (typically important for production or workshop) in the vehicle. The DM is managing the storage of DTCs and its configured SnapshotRecords (a set of configured environmental data on the occurrence time of the DTC) and/or ExtendedDataRecords (statistical data belonging

The detection logic is called Diagnostic Monitor. Such a monitor is reporting its recent test result to a DiagnosticEvent in the DM. The UDS DTC status is derived from one

The DTC can be assigned to PrimaryMemory (accessible via 19 02/04/06) or to

Counter- and Timebase Debouncing are supported. Furthermore, DM offers notifications about internal transitions: interested parties are informed about DTC status byte changes, the need to monitor re-initialization for DiagnosticEvents and if

A DTC can vanish from the DTC memory if it is not active for a configured amount of

The DM supports generalized handling for the storage- and enable conditions. Enabling Conditions can be used to control the update of DTCs under special conditions like to disable all network-related DTCs within under-voltage condition.

41 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-41-0"></span>**10 Persistency**

• Key-Value Storage

either together or independently.

encrypted before storing it on a physical device.

• File Storage

<span id="page-41-1"></span>**10.1Overview**

42 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Persistency offers mechanisms to applications and other functional clusters of the Adaptive Platform to store information in the non-volatile memory of an Adaptive Machine. The data is available over boot and ignition cycles. Persistency offers

The Persistency APIs take storage location identifiers as parameters from the

Every application may use a combination of multiple of these storage types.

beneath the functionality provided by Communication Management.

Persistent data is always private to one process of one application. There is no mechanism available to share data between different processes using the Persistency. This decision was taken to prevent a second communication path

Persistency is prepared to handle concurrent access from multiple threads of

the same application, running in the context of the same Process. To create shared access to a Key-Value Storage or File Storage, either the SharedHandle returned by OpenKeyValueStorage and OpenFileStorage can be passed on (i.e. copied) to another thread or OpenKeyValueStorage and OpenFileStorage can be called in independent threads for the same Key-Value Storage or File Storage, respectively.

Persistency is able to take care of the integrity of the stored data. It uses redundant information to detect data corruption. The redundant information consists in CRC codes, Hash values, and "M out of N" schema. These mechanisms can be used

redundancy, but with the additional feature of letting the application know if there was any problem with the stored data, even if it could be recovered using redundant data.

Persistency offers to application statistics regarding the number of used resources.

Persistency offers encryption for stored data to make sure that sensitive data will be

Persistency offers also safe storage. This is basically implemented using

standard interfaces to access the non-volatile memory.

The available storage locations fall into two categories:

application to address different storage locations.

<span id="page-42-0"></span>**10.2Key-Value Storage**

application.

<span id="page-42-1"></span>is planned.

string format.

**10.3File Storage**

supported directly by Key -Value Storage:

Data types defined in SWS\_AdaptivePlatformTypes.

application using the methods provided by the Persistency.

databases are a suitable storage mechanism.

<span id="page-42-2"></span>is allowed to create multiple files (accessors).

43 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Uninstallation of the existing application software from the Adaptive Machine

The Key-Value Storage provides a mechanism to store and retrieve multiple Key-Value pairs in one storage location. The following three kinds of data types are

Simple byte arrays that result from a streaming of complex types in the

PersistencyDataElements of that interface in the Application Design

The keys need to be unique for each Key-Value database and are defined by an

serialization code for AUTOSAR data types which are defined in Application Design

Not all data relevant for persistent storage is structured in such a way that Key-Value

For this kind of data the mechanism of File Storage was introduced. A File Storage

or multiple accessors in it. These accessors again are identified by unique keys in

To give a better impression of this mechanism, a comparison to a file system helps: a File Storage Port can be understood as a filesystem directory in which an application

Handling the persistent data/persistent files of UCM use cases by Persistency during

In general, there are three main use cases supported in UCM for handling adaptive

Port allows an application to access a storage location and create one

**10.4Use cases for handling persistent data for UCM**

the UCM process purely depends on persistency configuration.

applications over the life cycle of the CAR ECU or adaptive machine.

 Installation of new application software to the Adaptive Machine Update of existing application software to the Adaptive Machine

"PersistencyKeyValueDatabaseInterface" or specialized as

Adding serialization/storage support based on application/platform specific

All Implementation Data Types referred via "dataTypeForSerialization" by a

44 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

In the first two scenarios, Persistency is triggered by UCM via EM to deploy/update

the persistent data of an application. In the third scenario, UCM may remove remaining persistent data using the URIs from the Persistency configuration.

Persistency shall be able to deploy the persistent data to a Key-Value

database or File Storage that was defined by an application designer during

Persistency shall be able to deploy the persistent data to Key-Value database

Persistency shall be able to deploy the persistent data to Key-Value database

Value database or File Storage as per the update strategies configured for the Key-Value database or File Storage when a new version of an application is

Persistency shall be able to overwrite or retain the persistent data to Key-

deployment. Persistency shall be able to use the deployment stage configuration to override the application design configuration. If deployment stage configurations are missing, then configuration from the application design will be considered for the

In general, the Persistency layer is configured during application design and

Persistency shall support the below-mentioned scenarios.

or File Storage that was changed by an integrator

or File Storage that was defined by an integrator

the Adaptive Application installation

installed

deployment of persistent data.

<span id="page-44-0"></span>**11 Time Synchronization**

Time Synchronization (TS) between different applications and/or ECUs is of

retrieve the time information synchronized with other Entities / ECUs.

Library chrono - either std::chrono (C++11) or boost::chrono

to fulfill all necessary Time Synchronization requirements:

paramount importance when the correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at

For this reason, a Time Synchronization API is offered to the Application, so it can

The Time Synchronization functionality is then offered by means of different "Time Base Resources" (from now on referred to as TBR) which are present in the system

For the Adaptive Platform, the following three different technologies were considered

After an analysis of the interfaces of these modules and the Time Synchronization features they cover, the motivation is to design a Time Synchronization API that

The following functional aspects are considered by the Time Synchronization

The following functional aspects will be considered in future releases:

provides a functionality wrapped around the StbM module of the Classic Platform, but

<span id="page-44-1"></span>**11.1Overview**

an accurate point in time.

<span id="page-44-2"></span>via a pre-build configuration.

StbM of the Classic Platform

The Time POSIX interface

with a std::chrono like flavor.

Startup Behavior

 Normal Operation Error Handling

 Shutdown Behavior Error Classification Version Check

Constructor Behavior (Initialization)

**11.2Design**

module:

45 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-45-0"></span>**11.3Architecture**

synchronize the TBRs.

provider.

each Time Base Resource (TBR).

Application will also be able to create a timer directly.

46 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The application will have access to a different specialized class implementation for

From this handle, the Application will be able to inquire about the type of Time Base offered (which shall be one of the five types presented above) to then obtain a specialized class implementation for that type of Time Base. From this handle, the

The TS module itself does not provide means to synchronize TBRs to Time Bases on other nodes and/or ECUs like network time protocols or time agreement protocols.

An implementation of TBRs may have a dedicated cyclic functionality, which retrieves

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the "real" Time Base

the time information from the Time Synchronization Ethernet module or alike to

<span id="page-46-0"></span>**12 Network Management**

system.

mode.

<span id="page-46-2"></span>**12.2Architecture**

chapter do not yet reflect the design.

<span id="page-46-1"></span>**12.1Overview on Network Management Algorithm**

received by all nodes in the cluster via multicast messages.

cluster awake by starting the transmission NM messages.

The AUTOSAR NM is based on a decentralized network management strategy, which means that every network node performs activities independently depending only on the NM messages received and/or transmitted within the communication

The AUTOSAR NM algorithm is based on periodic NM messages, which are

cluster awake. If any node is ready to go to sleep mode, it stops sending NM

If any node in the NM-cluster requires bus-communication, it can keep the NM-

The Adaptive Platform specification describes the functionality, the API design and the configuration of the Network Management for the AUTOSAR Adaptive Platform independently of the underlying communication media used. At the moment only

The Network Management (NM) is intended to be controlled via State Management as the control of partial network needs to be coordinated with the set of the relevant application via Function Group State of EM controlled by SM. The contents in this

Ethernet is considered but the architecture is kept bus – independent.

The reception of NM messages indicates that sending nodes want to keep the NM-

messages, but as long as NM messages from other nodes are received, it postpones the transition to sleep mode. Finally, if a dedicated timer elapses because no NM messages are received any more, every node performs the transition to the sleep

47 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

48 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 12-1 Overview NM**

<span id="page-47-0"></span>Its main purpose is to coordinate the transition between normal operation and bus-

It provides a Serviceinterface to the Statemanagement for requesting and releasing networks and querying their actual state. It coordinates the requests of different instances (Network Handles) and provides an aggregated machine request over the

Network (PN) requests, giving the ECU the possibility to ignore Nm messages which do not request any PN which is relevant to the ECU. This gives the possibility to shut

sleep mode of the underlying networks (Partial Networks, VLANs or physical

If the Partial Networking feature is used the Nm messages can contain Partial

down the ECU (or parts of it), allthough communication is still going on in other

channel) in internally coordinated state machines.

network..

Partial Networks.

<span id="page-48-0"></span>**13 Update and Config Management**

<span id="page-48-2"></span>considered as an AUTOSAR standard UCM Client.

receiving data from multiple clients without limitations.

pausing or resuming of parallel transfers.

One of the declared goals of the AUTOSAR Adaptive Platform is the ability to flexibly update the software and its configuration through over-the-air updates (OTA). To

UCM is responsible for updating, installing, removing and keeping a record of the software on an Adaptive Platform. Its role is similar to known package management systems like dpkg or YUM in Linux, with additional functionality to ensure a safe and

UCM Master is providing a standard Adaptive Platform solution to update vehicle software over-the-air or by a diagnostic tester. It is coordinating and distributing packages within a vehicle among several UCMs. UCM Master can, therefore, be

UCM and UCM Master services have been designed to support the software

configuration management over vehicle diagnostics and support performing changes in Adaptive Platforms in safe, secure and resource-efficient update processes. To fulfill the requirements to support updates from several clients and to enable fast download, UCM needs to be capable of transferring Software Packages (UCM input)

Data transfer is done by streaming data over ara::com. This enables transferring data

backend or diagnostic tester. UCM can store packages into a local repository where

into UCM or UCM Master without the need to buffer data on the way from the

packages can be processed in the order requested by the UCM client or UCM

The transfer phase can be separated from the processing phase, UCM supports

UCM Master is relying on the same transfer API as UCM but accessible through its own dedicated service interface. It allows the same streaming features as UCM like

support changes in the software on an Adaptive Platform, the Update and Configuration Management (UCM) provides an Adaptive Platform service that

secure way to update or modify the software on the Adaptive Platform.

<span id="page-48-1"></span>**13.1Overview**

handles software update requests.

**13.2Update protocol**

separately from their processing.

<span id="page-48-3"></span>**13.2.1 Data transfer**

Master.

49 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-49-0"></span>**13.3Packages**

targeted UCM.

General information

<span id="page-49-1"></span>**13.3.1 Software package**

specific information for processing the package.

The unit of installation which is the input for the UCM is a Software Package. The package includes, for example, one or several executables of (Adaptive) Applications, operating system or firmware updates, or updated configuration and calibration data that shall be deployed on the Adaptive Platform. This constitutes the Updatable Package part in Software Packages and contains the actual data to be added to or changed in the Adaptive Platform. Beside application and configuration data, each Software Package contains a Software Package Manifest providing metadata like the package name, version, dependencies and possible some vendor-

The format of the Software Package is not specified, which enables using a different kind of solutions for the implementation of UCM. Software Package consists of updates to be performed in software and metadata. This content is packaged by the UCM vendor tooling to generate a Software Package which will be processed by the

Software Package A

SoftwareCluster Executables

Data

Manifests

Signed container

50 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

https://semver.org semantic versioning specification with the exception that build number is mandatory for debugging/tracking purposes. Used primitive

**Figure 13-1 Overview Software Package**

Authentication tag

Software Package Manifest

metadata. You can find below for information purpose a description of the fields that

<span id="page-49-2"></span>UCM processes the vendor-specific Software Package based on the provided

Version: Version from Software Cluster model that has to follow

must be contained in a Software Package Manifest:

Package name: fully qualified short-name.

name is StrongRevisionLabelString

deltaPackageApplicableVersion: Version of the Software Cluster to which this

 Dependencies: Manifest Specification document contains a model that has to be followed describing dependencies of Software Cluster after it is updated or

uncompressedSoftwareClusterSize: Size of Software Cluster in the targeted

 Packager authentication tag: for package consistency check and security purposes (for UCM to check if the Software Package is trustable)

Type approval: optional, homologation information. Could, for instance, be

Diagnostic address: coming from the Software Cluster model, used in case

For an OEM backend to understand packages contents from several package suppliers, a backend package format is proposed as described in below picture:

Minimum and maximum supported UCM version: to make sure that the

Software Package can be parsed properly by the UCM.

compressedSoftwareClusterSize: Size of Software Package

Sizes to allow checking if there is enough memory available:

 Release notes: description of this release changes License: for instance, MIT, GPL, BSD, proprietary.

To distribute the package to the correct UCM within the vehicle:

Action type: can be update, install, or remove

package is coming from the tester via UDS for instance

delta package can be applied

installed.

platform

For information and tracking purpose

Vendor authentication tag

RXSWIN from UN ECE WP.29

Vendor: vendor id

<span id="page-50-0"></span>**13.3.2 Backend package**

Packager: vendor id

51 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

52 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-2 Overview Backend Package**

Authentication tag

Software Package manifest

Authentication tag

Software Package manifest

Backend Package

Software Package A

SoftwareCluster Executables

Data

manifests

Signed container

Signed container

<span id="page-51-1"></span>The software package format is vendor-specific. However, as the backend package is meant to be vendor-independent, Software Package Manifest (in red [Figure 13-2\)](#page-51-1)

collection of Software Package Manifests extracted from backend packages stored in

A vehicle package is typically assembled by an OEM backend. It contains a

the backend database. It also contains a Vehicle Package Manifest including a campaign orchestration and other fields needed for packages distribution by UCM

must use the ARXML file format.

Master within the vehicle [\(Figure 13-3\)](#page-52-1).

<span id="page-51-0"></span>**13.3.3 Vehicle Package**

Software Package B

SoftwareCluster Executables

Data

Software Package Manifest

Software Package manifest B

Signed container

53 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-3 Overview Vehicle Package**

<span id="page-52-1"></span>You can find below for information purpose a description of the fields that must be

Vehicle Package manifest

Manifests Manifests

Authentication tag Authentication tag

Repository: uri, repository or diagnostic address, for history, tracking and

UCM Master identifying UCMs in the vehicle

transfer, processing, and activation

Software Package A

SoftwareCluster Executables

Data

Software Package Manifest

Vehicle Package

Signed container

Software Package manifest A

OEM authentication tag

Signed container

shall be an ARXML file format for interoperability purposes.

<span id="page-52-0"></span>**13.3.4 Software release and packaging workflow**

o UCM identifier: unique identifier within vehicle architecture, to allow

o Vehicle driver notification: to interact with vehicle driver, asking for his consent or notifying him at several steps of the vehicle update

o Associations of Software Packages to describe the sequence of

Vehicle Package could be used by a garage to fix a car having issues downloading an update for instance. Therefore, like backend Package, Vehicle Package Manifest

compatible with the targeted UCM. This package could be provided by an Adaptive Platform stack vendor including the targeted UCM. After the integrator is assembling

In order to create a backend package, an integrator has to use a packager

contained in Vehicle Package Manifest:

For update campaign orchestration:

security purposes Vehicle description

Backend Package

Signed container Software Package A

Signed container

SoftwareCluster Executables Data(PER) manifests

OEM Integrator

Integrator Authentication tag

Software Package manifest(ARXML)

Authentication tag

Software Package manifest

Tier 1 Tier 1 Integrator OEM Backend

Integrator Packager OEM Packager

executable, Manifests, persistency, etc., he uses the packager to create a Software Package using UCM vendor-specific format. This same Software Package is then embedded into a backend Package along with ARXML Software Package Manifest.

authentication tag included in Software Package Manifest. As backend Package might be transferred via the internet between an integrator and an OEM backend, both Software Package and Software Package Manifest should be signed into a container along with its authentication tag in order to avoid any Software Package

The Software Package could be signed by the packager or integrator and

Executable apps Executable apps

1…\*

Source/bin Data(PER) Execution, service instance manifests

Integrate SW

Develop SW Create SW pkg

Tier 1 Integrator

Manifest modification.

Vendor specific format

Developer provides

> Source code Data(PER)

Number.

Service, machine, SWCL designs

OEM provides

54 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-4 Packaging steps**

SWCL design

1

Vendor specific extensions

Executable Data(PER)

Integrator

Execution, service instance manifests

<span id="page-53-0"></span>Backend Packages assembled by integrator can then be put in the backend database or repository. When a vehicle needs an update or new installation, the backend server will query software packages from backend package database and merge the related Software Package Manifests into a Vehicle Package. In this package, backend server embeds a campaign orchestration selected based on a specific vehicle electronic architecture, deducted for instance from Vehicle Identifying

AUTOSAR AP R20-11

Vehicle Package

Software Package manifest(ARXML)

Software Package manifest

Authentication tag

manifests

Vehicle Package manifest container

Campaign orchestration

1

1…\*

1…\*

Software Package A

Software Package A

Signed container SoftwareCluster Executables Data

55 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-5 Packages distribution to vehicle**

Install, update, and uninstall actions are performed through the ProcessSwPackage interface where UCM parses from metadata which actions need to be performed.

UCM sequence has been designed to support for example A/B update scenario or 'in-place' scenario where package manager provides the possibility to roll back into

<span id="page-54-1"></span><span id="page-54-0"></span>**13.4UCM processing and activating Software Packages**

the previous version if this is needed.

56 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-6 Overview Processing and Activation of Software Package**

**VERIFYING** do / MonitorApplicationRestart

OnSuccess

**PackageManagerStatus**

ProcessSwPackage

[ProcessedPackages=0]

OnSuccess

Cancelled

RevertProcessedSwPackages

RevertProcessedSwPackages

Initial

do / clean up

Finish

**ROLLING-BACK ACTIVATED**

Rollback

Rollback

**ROLLED-BACK CLEANING\_UP**

Finish

**IDLE**

<span id="page-55-0"></span>To keep implementation simpler and more robust, only one client at a time can request to process a Software Package with the ProcessSwPackage method, switching UCM state to PROCESSING. Several clients can request to process transferred packages in sequence. In the case of A/B partition update scenario, several clients can process the inactive /B partition being updated; in case of software cluster cross dependencies, each client must update in sequence into "B partition". Once, processing is finished, UCM state switches to READY for activation

Activation of changes with the Activate method is done for all processed packages regardless of the requesting client. UCM Master is coordinating this multi-client scenario. UCM might not know if all targeted Software Packages have been

processed, but it shall perform a dependency check to see that system is consistent

dependencies are not fulfilled, UCM shall reject the activation and switch back to

PrepareUpdate method is called. It executes Function Group specific preparation steps. On success, the state changes to VERIFYING. UCM then requests either a

When updates are being activated, UCM opens an UpdateSession at SM via ara::com. For each Function Group in each affected Software Cluster the

with the requirements of the installed software in "B partition". In case of

or another processing.

do / roll back to old version

OnFailure

READY state.

AUTOSAR AP R20-11

**PROCESSING** do / process SW package

Cancel

**READY**

Cancelled, PackageProcessed [ProcessedPackages>0]

ProcessSwPackage

**ACTIVATING** do / DependencyCheck

Activate

OnFailure

machine reset or a Function Group restart depending on the type of update via SM interface. For instance, if the update includes the operating system or functional

successfully, UCM switches to ACTIVATED state.

cleans all unneeded resources and returns to IDLE.

ROLLED-BACK state.

session at SM.

cluster updates, UCM might want to reset the machine. However, if the update is only about a low criticality function, only restarting Function Groups could be enough, reducing annoyance to the driver. In this phase, UCM requests from SM to verify that targeted Function Groups are running properly. Once these restarts are finished

When updates have been ACTIVATED, other processing requests will be rejected

until activation has been resolved. In this phase, UCM Client or UCM Master can either call Finish for confirming the changes or Rollback for ignoring the changes and going back to the previous version of the software. This is intended for instance in case such update is part of a global update campaign coordinated by UCM Master, during which the update of another ECU has failed. After Finish is called, UCM

In the case of Rollback is called, UCM is switched to the ROLLING-BACK state to reactivate the old versions of the software clusters by calling PrepareRollback

method for each Function Group in each affected Software Cluster. For instance, in this state, in case of an A/B partition scenario, UCM will prepare the "A partition" to be reactivated/executed at the next restart. Then, when the restart takes place by calling the SM interface and the "A partition" is reactivated, UCM switches to the

In both cases, Rollback and successful activation, UCM has to finish the update

Processing while transferring is supported by UCM design in order to avoid storing Software Packages in Adaptive Platform, reducing costs and update time. For

instance, in the case of Software Cluster containing only Adaptive application, UCM

As UCM Master is coordinating several elements within the vehicle, its state machine is accessible from the CampaignState field, allowing to reduce UCM Master's API complexity. UCM Master is continuously discovering the UCM service instances in

could decompress received blocks, place files to its target location, finally

<span id="page-56-0"></span>authenticate and check integrity of the Software Package.

**13.5UCM Master update campaign coordination**

the vehicle using service discovery from ara::com.

57 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Transfer finished

All SWPs transferred, DriverApproval(), Start Processing first SWP

DriverApproval() [not (InvalidManifest & LackResources & FailedDependency)]

**SOFTWAREPACKAGE\_TRANSFERRING** do / DistributeSoftwarePackages

> Update start

**PROCESSING** do / ProcessingSoftwarePackages

transferData()

**TRANSFERRING**

**VEHICLEPACKAGE\_TRANSFERRING** do / VehiclePackageReceiving

transferData()

Choice

transferExit()

58 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

OTA Client sets the communication channel between backend and UCM Master. The

communication protocol between backend and OTA Client is not specified. OTA Client could include a scheduler regularly triggering synchronization of databases

**Figure 13-7 UCM Master state machine**

<span id="page-57-2"></span>The UCM Master state machine is not completely matching the UCM state machine as specific vehicle aspects have to be considered. For instance, the vehicle package transfer, synchronization of available software in vehicle and backend or vehicle

A vehicle update involves OEM specificities, so OEM specific aspects are pushed by

design into the Adaptive Application side. In order to have interoperability and exchangeability for those applications with several vendors platforms, the UCM Master interface is standardized as a Platform Service, like UCM. UCM Master

assumes three applications to interact with itself, as described below.

integrity check after update, are specific to UCM Master.

<span id="page-57-1"></span>**13.5.2 OTA Client**

stm UCMMaster State Machine

SwPackageInventory(), GetSwClusterInfo()

**IDLE**

Campaign failed

**CANCELLING** do / Cancelling

[All CurrentStatus==Idle]

**ACTIVATING**

All CurrentStatus == Activated

cancelCampaign(), VehicleChecksFailed

do / UCM.Activate()

cancelCampaign(), ActivationFailure

**SYNCING** do / ComputeUpdates

[SyncingDone]

Initial

<span id="page-57-0"></span>**13.5.1 Adaptive applications interacting with UCM Master**

Campaign start

transferVehiclePackage()

Campaign aborted

Campaign successful

**VEHICLE\_CHECKING** do / VehicleSanityCheck **UPDATING**

[VehicleChecksSuccessful && All CurrentStatus==Idle]

transferData()

cancelCampaign()

All Packages processed successfully, DriverApproval() [All SoftwarePackageStates == kProcessed]

cancelCampaign() [InvalidManifest]

[InvalidManifest | LackResources | FailedDependency]

cancelCampaign(), UCMMaster.deleteTransfer()

(managed by backend or UCM Master) containing available software from backend and present software in the vehicle. Updatable, installable or removable software are

If a UCM Master is failing, it could be replaced by another one present in the vehicle. OTA Client should then include the decision mechanism to choose with which UCM

During an update, it could be necessary to interact with the vehicle human driver to: get consent to download (impacting data transfer costs), process or activate

Vehicle State Manager is collecting state from all vehicle ECUs and provides UCM Master a field to subscribe, and a judgment against the safety policy referred to in the

Vehicle Package. If the safety policy is not met, the UCM Master can decide to

UCM provides service interfaces that expose functionality to retrieve Adaptive

Platform software information, such as names and versions of transferred packages, for processed but not committed software and for the last committed software. As the UCM update process has clear states, UCM provides information in which state is

UCM Master also provides service interfaces to expose Software information but at the vehicle level, aggregating information from several UCMs. This information is then exchanged with backend through OTA Client, for instance, to resolve what Software could be updated in the vehicle. Furthermore UCM Master provides a way to access the history of its actions like activation time and the result of processed packages. This history can be used by the backend to gather update campaign statistics from a fleet of cars or to troubleshoot issues at garage with a Diagnostic

**13.7Software update consistency and authentication**

UCM and UCM Master shall authenticate their respective packages using an authentication tag covering the whole package as described in [Figure 13-1](#page-49-2) and [Figure 13-3.](#page-52-1) The Adaptive platform shall provide necessary checksum algorithms, cryptographic signatures or other vendor and/or OEM specific mechanisms to validate the package, otherwise, an error will be returned by UCM or UCM Master. Practically, a package should be packaged by the tool coming from the same vendor

put the vehicle in a specific state (to guarantee safety during a critical update,

computed by the difference between these two in backend or UCM Master.

the software (safety measures acknowledgment)

it could be asked to stop vehicle and shutdown engine)

Master to interact.

<span id="page-58-3"></span>Tester.

<span id="page-58-0"></span>**13.5.3 Vehicle driver**

<span id="page-58-1"></span>**13.5.4 Vehicle state manager**

<span id="page-58-2"></span>postpone, pause or cancel an update.

**13.6Software information reporting**

the processing of each Software Package.

59 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

as the one developing the targeted UCM or UCM Master in order to have

<span id="page-59-0"></span>processed by UCM or UCM Master for maximum security.

As authentication algorithms are using hashes, consistency is also checked when authenticating a package. Packages authentication and consistency could be

UCM and UCM Master provide services over ara::com. There is no authentication step of a client in both UCM and UCM Master update protocol. Instead, it is up to Identity and Access Management to ensure that the client requesting services over

**13.9Appropriate State Management during an update process**

The definition of an updatable state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need

to be switched into an 'update state', so that they are ignoring missing or faulty

gives a chance to perform a Rollback if some processes fail to reach the

runningState. Fig. 13-9 provides an overview of this concept.

Additionally, there must be also a minimal check of the system after the update. For this, the OEM specific Diagnostic Application will put the machine into a 'verification state' and check if all the relevant processes have reached the runningState. This

checked at TransferData, TransferExit and ProcessSwPackages calls to cover many possible use cases and scenarios but shall be performed before any package is

authentication algorithm compatibility.

**13.8Securing the update process**

messages during the update process.

<span id="page-59-1"></span>ara::com is legit.

60 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

61 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 13-9 State Management during an update process**

<span id="page-61-0"></span>**14 Identity and Access Management**

RFC3198 (https://tools.ietf.org/html/rfc3198).

checking the Access Control Policy.

partial acceptance of Intent.

running POSIX processes.

pointing to exactly one AAID.

from a PDP and enforces this decision.

of the caller and the Access Control Policy.

modeled resources.

<span id="page-61-1"></span>**14.1Terminology**

The concept of Identity and Access Management (IAM) is driven by the increasing need for security, as the AUTOSAR Adaptive Platform needs a robust and well-defined trust relationship with its applications. IAM introduces privilege separation for Adaptive Applications and protection against privilege escalation in case of attacks. In addition, IAM enables integrators to verify access on resources requested by Adaptive Applications in advance during deployment. Identity and Access Management provides a framework for access control for requests from Adaptive Applications on Service Interfaces, Functional Clusters of the Adaptive Platform Foundation and related

To understand how the framework works, a few important notions must be defined in advance. As a reference see also 'Terminology for Policy-Based Management' in

 **Access Control Decision:** The access control decision is a Boolean value indicating if the requested operation is permitted or not. It is based on the identity

 **Access Control Policy:** Access Control Policies are used to define constraints that have to be met in order to access specific objects (e.g. Service Interfaces). **Policy Decision Point (PDP):** A PDP makes the access control decision. It determines if an Adaptive Application is allowed to perform the requested task by

 **Policy Enforcement Point (PEP):** A PEP interrupts the control flow during requests from Adaptive Applications by requesting the Access Control Decision

 **Intent:** An Intent is a property of an Adaptive Application Identity. Access to an AUTOSAR resource (e.g. Service interface) is granted only if a requesting AA possesses all acknowledged Intents that are mandatory for that specific resource.

 **Grant:** During deployment of Adaptive Applications, each Intent requested in the design phase shall be acknowledged. Grant elements are available in the metamodel. Grants will support integrators to review Intents, but it's not intended to allow

 **Intermediate Identifier (IntID):** An identifier that enables the identification of running POSIX-processes and the mapping to modeled AUTOSAR Processes. The concrete nature of IntID depends on the mechanism that is used to authenticate

**Adaptive Application Identity (AAID):** The modelled identity of an Adaptive

**Adaptive Application Identifier:** A referrer to AAID, i.e. AUTOSAR Process,

Intents are assigned to AAs within their Application Manifest.

Application is represented by the AUTOSAR Process.

62 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

RS\_IdentityAndAccessManagement

SWS\_IdentityAndAccessManagement

SWS\_IdentityAndAccessManagement

TPS\_Manifest\_Specification

SWS\_IdentityAndAccessManagement

<span id="page-62-0"></span>**14.2Scope and Focus of the IAM framework:**

on system resources like CPU or RAM is not covered by IAM.

request gets rejected and a notification is raised.

<span id="page-62-1"></span>**14.3Contents of the AUTOSAR specification**

**Description Affiliated to Part of**

access control).

for IAM

Requirement specification

Behavioral description of the IAM framework (regarding interfaces)

API for communication between AAs implementing a PDP and the PEP in the

API for communication between Functional clusters implementing a PDP and the PEP in the Adaptive

The application intents & Access control policies (Manifest file information).

Format and contents of warnings/error messages that the applications receive on failed authorization.

Adaptive Platform

Platform.

The IAM framework provides a mechanism for developers of AUTOSAR Adaptive Platform stacks and Adaptive Applications to model the intents of each application, to provide access control decisions upon access requests, and to enforce the access control. IAM focuses on providing means to limit access from Adaptive Applications to interfaces of the Adaptive Platform Foundation, Service Interfaces, and well-defined resources related to Function Clusters (e.g. KeySlots). In particular enforcing quotas

During runtime, the process of IAM is transparent to Adaptive Applications unless a

The framework is designed to enforce access control to AUTOSAR resources at runtime. It is assumed that Adaptive Applications will be authenticated during startup and that an existing protected runtime environment ensures that Adaptive Applications are properly isolated and prevented from escalating their privileges (i.e., by-passing

The following table represents which parts of the IAM framework will be defined by

AUTOSAR and which parts are up to the developer implementation-wise.

AUTOSAR Specification

AUTOSAR specification

AUTOSAR Specification

AUTOSAR specification

AUTOSAR specification

Not specified by AUTOSAR

-

63 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Not yet decided

Not yet decided

-

-

The IAM architecture divides the authorizing entities logically into an entity that decides whether an Adaptive Application is allowed to access a resource (PDP) and an entity that enforces the access control decision (PEP). Functional Clusters that need to restrict access to their application interfaces need to implement the PEP that enforces the access control decision provided by a PDP. For that, the PEP will communicate with the PDP if an Adaptive Application requests access to such an interface. Access control decisions are sent back to the PEP based on the request and the application's intents. The necessary information for the access control decision is based on the intents found in the Application Manifest of the Adaptive Application that initiated the request as well as the policies. Policies represent the rules that apply for the interfaces, i.e. the preliminaries that an Adaptive Application must fulfill in order to gather access. For each resource under access control, policies are defined within the specification

• Applications are designed/configured to have intents (properties that allow

• Deployed applications will be cryptographically signed to make verification of

• An Adaptive Application that is subject to IAM has to be started authentically in order and its manifest has to be authenticated during deployment. The PEP interprets the request and demands a Policy Decision from a PDP (may be

• Applications are deployed together with an Application Manifest containing

API for activity logging. AUTOSAR

Contents of the logging

Interface between Adaptive Application and Functional

Identification of Adaptive Applications during runtime

<span id="page-63-1"></span>**14.4.1 General Framework**

of Functional Clusters.

intents.

**Preliminaries and Assumptions**

authenticity possible.

them to access certain resources).

implemented in the same process).

• Each intent will be acknowledged during deployment.

information.

Clusters

Specification

AUTOSAR Specification

Not specified by AUTOSAR

Not specified by AUTOSAR

<span id="page-63-0"></span>**14.4The architecture of the IAM Framework**

64 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-64-0"></span>**14.4.2 Identification of Adaptive Applications**

In order to request a Policy Decision from a PDP, the PEP has to determine the identity of calling Adaptive Applications. Since every call is mediated through Inter-

PortPrototypes and therefore to SWComponentType (see Manifest Specification).

appropriate solution heavily depends on the operating system and platform a stack vendor chooses. Many modern operating systems do support the identification of peers on communication endpoints (see SO\_PEERCRED in Linux, getpeerid() or Message Passing in QNX). On platforms that do not provide such mechanisms, it

Since Execution Management creates running instances of Adaptive Applications by modeled AUTOSAR Processes it is responsible for keeping track of properties of running processes (i.e. PID of running Adaptive Application) or for assigning

properties like setting dedicated UID or assigning keys or UUIDs for message-level implementations. Execution Management shall enable PEPs to find the modeled

The PEP shall be implemented in the Adaptive Foundation and shall be properly isolated from the calling Adaptive Application. PDP shall not be provided by an Adaptive Applications that itself is subject to access control regarding requested action.

1. Adaptive Application (AA) initiates request to resource (e.g. Service Interface).

5. PDP checks if intents of AA are sufficient and returns the Access Control

6. PEP enforces Access Control Decision by blocking or allowing the request.

The IAM Framework does not fully specify the identification of AAs. The most

Process-Communication, the middleware shall support this identification.

The identity itself is a reference to a modeled AA. Intents are bound to

might be appropriate to implement a protocol on message-level.

3. PEP resolves identity of the requesting Process via EM. 4. PEP passes identity of caller and request parameters to PD.

Adaptive Application for each valid request to the PEP.

<span id="page-64-1"></span>**14.4.3 The IAM Sequence**

2. PEP interrupts control flow.

Decisions to PEP.

65 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

66 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 14-1 IAM Sequence**

<span id="page-65-0"></span>The Transport Library is aligned with the mechanism used by EM to identify AAs. Giving the example using POSIX-Process-IDs EM tracks the PID retrieved from the operating system during the call to fork(). EM provides this information to PEPs by a protected Functional-Cluster Interface. When using UID EM shall actively set the UID

of new POSIX-processes.

<span id="page-66-0"></span>**15 Cryptography**

imported on demand.

SecOC.

applications as reported by IAM.

<span id="page-66-1"></span>Status Protocol (OCSP).

**15.1Security Architecture**

67 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The general architecture is depicted in Figure 15-1. On the highest layer, AUTOSAR AP, as well as native and hybrid applications, link against the AUTOSAR AP Crypto

AUTOSAR Adaptive Platform supports an API for common cryptographic operations and secure key management. The API supports the dynamic generation of keys and crypto jobs at runtime, as well as operating on data streams. To reduce storage requirements, keys may be stored internally in the crypto backend or externally and

The API is designed to support encapsulation of security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decrypt-only), or limiting the availability of keys to individual

Depending on application support, the API can also be used to protect session keys and intermediate secrets when processing cryptographic protocols such as TLS and

The FC Crypto offers applications and other Adaptive AUTOSAR Functional Clusters a standardized interface, which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management

and certificate handling. FC Crypto handles the actual implementation of all operations, including all necessary configuration and brokering of operations between requesting application and stack-provided implementation. The

X.509 Certificate Management Provider (CMP, namespace ara::crypto::x509) is responsible for X.509 certificates parsing, verification, authentic storage and local searching by different attributes. In addition, CMP is responsible for storage,

While AUTOSAR AP only defines the high-level Crypto Stack API exposed to applications, this API is defined with a security architecture in mind that was

Stack API. The API implementation may refer to a central unit (Crypto Service Manager) to implement platform-level tasks such as access control and certificate storage consistently across applications. The implementation may also use the Crypto Service Manager to coordinate the offloading of functionality to a Crypto Driver, such as a Hardware Security Module (HSM). Indeed, the offloading

designed to meet above security and functional requirements.

management, and processing of Certificate Revocation Lists (CRLs) and Delta CRLs. CMP supports of requests preparation and responses parsing for On-line Certificate

standardized interface is exposed by the CryptoAPI.

functionality of the Crypto Stack API this way is expected to be a typical

managed keys from malicious applications.

provides native support for:

<span id="page-67-0"></span>**15.2Key Management Architecture**

implementation strategy: The Crypto Driver may implement the complete set of key management and crypto functions in order to accelerate crypto operations and shield

**Figure 15-1 Crypto Stack – Reference Architecture**

(2) Managing keys securely despite possible application compromise (3) Constraining application access to and allowed operations on keys

<span id="page-67-1"></span>In order to realize this layered security architecture, the Crypto Stack API does not

only perform typical crypto operations like encryption and decryption but also

To support the secure remote management of keys despite potential application compromise, the Crypto Stack integrates a key management architecture where keys

provisioning key, or in an untrusted fashion via local key generation. Assuming an appropriately secured crypto backend/driver, applications are unable to modify keys

and associated data are managed in end-to-end protected form. Keys can be introduced into the system either in a trusted fashion, based on an existing

except via well-defined, authorized requests such as key update or revocation.

(1) Operating with encrypted keys or key handles

68 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

69 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

**Figure 15-2 CKI Key Management Interactions**

ownership/permission checks can be introduced by adding a corresponding new key usage policy and enforcing the new logic in all key management operations involving

Significant new usages and interactions that require the introduction of new or modified permission/policy validation logic should be tied to corresponding new key

usage policy flags. For example, alternative provisioning keys with different

<span id="page-68-1"></span><span id="page-68-0"></span>**15.3Remarks on API Extension**

those new keys.

<span id="page-69-0"></span>**16 Log and Trace**

<span id="page-69-1"></span>**16.1Overview**

**16.2Architecture**

Management.

70 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The Log and Trace Functional Cluster is responsible for managing and instrumenting the logging features of the AUTOSAR Adaptive Platform. The logging and tracing features can be used by the platform during development as well as in and after production. These two use cases differ, and the Log and Trace component allows

spectrum. The logging information can be forwarded to multiple sinks, depending on the configuration, such as the communication bus, a file on the system and a serial console. The provided logging information is marked with severity levels and the Log

flexible instrumentation and configuration of logging in order to cover the full

and Trace component can be instrumented to log the information only above a certain severity level, this enables complex filtering and straightforward fault detection of issues on the logging client side. For each severity level, a separate method is provided to be used by Adaptive applications or by Functional Clusters. The AUTOSAR Adaptive Platform and the logging Functional Cluster are responsible

for maintaining the platform stability to not overload the system resources.

Log and Trace relies on the LT protocol standardized within the AUTOSAR consortium. The protocol ensures that the logging information is packed into a

In addition, utility methods are provided, e.g. to convert decimal values into the hexadecimal numeral system or into the binary numeral system. These are

<span id="page-69-2"></span>the standardized serialization format of the LT protocol.

to forward logging onto one of the aforementioned logging sinks.

fulfill certain features, such as Time Synchronization or Communication

standardized delivery and presentation format. Furthermore, the LT protocol can add additional information to the logging messages, such as an ECU ID. This information can be used by a logging client to relate, sort or filter the received logging frames.

necessary to enable applications to provide data to Log and Trace which conforms to

The Log and Trace interfaces are provided in the namespace ara::log for applications

The Log and Trace interfaces rely on the back-end implementation that is a part of the Logging framework. The Logging framework can use other Functional Clusters to

71 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-70-0"></span>**Figure 16-1 Overview Log and Trace**

<span id="page-71-0"></span>**17 Safety**

<span id="page-71-1"></span>**17.1Functional Safety Architecture**

requirements document (RS\_Safety).

AUTOSAR provides a safety overview and safety requirements for the Adaptive

(AUTOSAR\_EXP\_SafetyOverview) and safety requirements in the form of

general guidance on how to map contents in RS\_Safety and

System definition, system context and fault considerations

 Hazard analysis (AUTOSAR\_EXP\_SafetyOverview) Safety Goals (AUTOSAR\_EXP\_SafetyOverview)

cases (AUTOSAR\_EXP\_SafetyOverview)

Technical safety requirements (RS\_Safety)

The following content is scheduled for later releases:

(AUTOSAR\_EXP\_SafetyOverview)

Platform to support the integration of the Adaptive Platform in safety projects. For this release, the safety overview is presented in the form of an explanatory document

These documents shall help functional safety engineers to identify functional safetyrelated topics within the AUTOSAR Adaptive Platform. The following list provides a

AUTOSAR Adaptive Platform assumptions, objectives, scenarios and use-

Functional safety concept and functional safety requirements (RS\_Safety)

The objective of the safety overview document (AUTOSAR\_EXP\_SafetyOverview) is to state top-level safety goals and assumed use-cases or scenarios. The explanatory document contains assumptions, exemplary items such as reference models, and/or references to exemplary technical solutions, devices, processes or software. Any such assumptions or exemplary items contained in this document are for illustration

described in EXP\_PlatformDesign document. The functional safety requirements are derived from the safety goals and hazards mentioned in EXP\_SafetyOverview. Technical safety requirements towards the AUTOSAR functional cluster and safety

purposes only. These assumptions are not part of the AUTOSAR standard.

The requirement specification (RS\_Safety) elaborates the high-level safety requirements written in RS\_Main. It makes use of the intended functionality

relevant applications are derived from the functional safety requirements.

Technical safety concept and technical safety requirements

AUTOSAR\_EXP\_SafetyOverview to the contents and structures in ISO 26262:

72 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Validation of safety requirements, safety analysis, and exemplary use-cases

As a final remark, the use of the AUTOSAR Adaptive Platform does not imply ISO 26262 compliance. It is still possible to build unsafe systems using the AUTOSAR Adaptive Platform safety measures and mechanisms. The architecture of the

AUTOSAR Adaptive Platform can, in the best case, only be considered to be a

E2E profiles within AUTOSAR will be supported to allow safe communication between all combinations of AUTOSAR AP and CP instances, whether they are in the same or different ECUs. Where useful, mechanisms will be provided to allow safe communication using more capabilities of the service-oriented approaches within the

Adaptive Platform. The provided functionality gives the possibility to verify that information sent from a publisher and received by a subscriber has not changed during the transmission. Acknowledgment of transmission and transmission security is not provided in the E2E context according to the E2E mechanism in AUTOSAR

When E2E protection is used in communication between a publisher and a subscriber, the E2E protection is invoked synchronously in the process of the publisher. On the subscriber side, the E2E check is invoked at the reception of the

Methods (for limitation see AP SWS Communication Management)

subscriber will run E2ECheck which will return a result showing if any of the

The principle for E2E protection of periodic events is that the publisher of an event serializes the event data and adds the E2E header. When receiving the event, the

detectable faults (defined by the E2E profiles) occurred during transmission. After

The profiles that can be used for E2E protection are described in the AUTOSAR

Periodic and mixed periodic events in polling mode

**17.2Protection of Information Exchange (E2E-Protection)**

<span id="page-72-0"></span>Safety Element out-of Context (SEooC).

data within the subscriber process.

this check, the message can be de-serialized.

The following are not yet supported:

Methods (without constraints)

<span id="page-72-1"></span>Foundation (AUTOSAR\_PRS\_E2EProtocol)

**17.3Platform Health Management**

 Events in callout mode Non-periodic events

independently):

For this release E2E supports:

CP.

73 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

The Platform Health Management supervises the execution of software. It offers the

following supervision functionalities (all supervision functions can be invoked

74 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Alive Supervision checks that a supervised entity is not running too frequently and

Deadline supervision checks that steps in a supervised entity are executed in a time

Logical supervision checks that the control flow during execution matches the

Alive, Deadline and Logical Supervision are performed based on reporting of checkpoints by applications/non-platform services or functional clusters via API

Health channel supervision provides the possibility to hook external supervision results (like RAM test, voltage monitoring, …) to the Platform Health Management.

Health channel supervision is performed based on reporting of Health statuses via

Platform Health Management notifies State Manager if a failure is detected in the

Functionality shared by CP and AP is described in the foundation documents and named "Health Monitoring" (RS\_HealthMonitoring and ASWS\_HealthMonitoring). Additional specifications for AP only are described in the AP documents and named

Note that the architectural elements EM, SM and PHM are highly safety-relevant; safe execution management and safe health monitoring are fundamental to the safe

operation of an Adaptive Application. The EM, PHM, SM elements are inter-

In case a failure in Execution Management or State Management is detected,

Platform Health Management can trigger a watchdog reset.

Dependency on the Diagnostic Manager is not defined, yet

"Platform Health Management" (RS\_PlatformHealthManagement,

that is within the configured minimum and maximum limits.

 Alive supervision Deadline supervision Logical supervision

not too rarely.

designed control flow.

ReportCheckpoint.

API ReportHealthStatus.

Known limitations for this release:

SWS\_PlatformHealthManagement).

supervised entities.

Health Channel Supervision

dependent and coordinate their activities to ensure functional safety within the

AUTOSAR Adaptive Platform.

75 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-75-0"></span>**18 Core Types**

**18.1Error Handling**

<span id="page-75-2"></span>**18.1.1 Overview**

<span id="page-75-3"></span>**18.1.2 ErrorCode**

it.

conditions.

<span id="page-75-4"></span>**18.1.3 Result**

<span id="page-75-1"></span>definition.

76 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

Core Types defines common classes and functionality used by multiple Functional Clusters as part of their public interfaces. One of the rationale to define Core Types was to include common complex data types that are often used in the interface

Handling errors is a crucial topic for any software development. For safety-critical software, it is even more important, because lives can depend on it. However, current

restrictions on the build toolchain, especially with regard to C++ exceptions. For ASIL

The Adaptive Platform introduces a concept that enables error handling without C++

From an application programmer's point of view, the central types implementing this

An instance of ara::core::ErrorCode represents a specific error condition within a software. It is similar to std::error\_code, but differs in significant aspects from

An ErrorCode always contains an enumeration value (type-erased into an integral type) and a reference to an *error domain*. The enumeration value describes the specific type of error, and the error domain reference defines the context where that error is applicable. Additional optional members are a user-defined message string

Within the Adaptive Platform, each Functional Cluster defines one or more error domains. For instance, the Functional Cluster "Core Types" defines two error domains "Core" and "Future", which contain error codes for different sets of error

Class ara::core::Result is a wrapper type that either contains a value or an error. Due to its templated nature, both value and error can be of any type. However, the error type is defaulted to ara::core::ErrorCode, and it is expected that this

standards for the development of safety-critical software impose significant

applications, using C++ exceptions is usually not possible due to the lack of

exceptions support with ASIL-certified C++ compilers.

exceptions and defines a number of C++ data types to aid in this.

and a vendor-defined supplementary error description value.

assignment is kept throughout the Adaptive Platform.

concept are ara::core::ErrorCode and ara::core::Result.

Because the error type has a default, most declarations of ara::core::Result only need to give the type of the value, e.g. ara::core::Result<int> for a Result type that contains either an int or an ara::core::ErrorCode.

Result::Value or Result::Error. It is the caller's responsibility to ensure that these access functions are called only if the Result instance contains a value or an error, respectively. The type of the content of a Result, i.e. a value or an error, can be queried by Result::HasValue. None of these member functions throw any

The contained value or error can be accessed via the member functions

exceptions and thus can be used in environments that do not support C++

ara::core::Result allows to convert a contained ara::core::ErrorCode object into a C++ exception, by calling ara::core::Result::ValueOrThrow. This call returns any contained value as-is, but treats a contained error by throwing the corresponding exception type, which is automatically derived from the contents of

Similar to the way ara::core::Result is used as a generalized return type for synchronous function calls, ara::core::Future is used as a generalized return

ara::core::Future is closely modeled on std::future, but has been extended

1. by calling ara::core::Future::get, which returns the contained value, if

ara::core::Result object which contains the value or the error from the

Both of these calls will block until the value or error has been made available by the

In addition to the error-handling data types mentioned in the previous section, the Adaptive Platform also contains a number of other data types and helper functions.

Some of these types are already contained in the C++11 standard; however, types with almost identical behavior are re-defined within the ara::core namespace. The

reason for this is that the memory allocation behavior of the std:: types is often

Similar to ara::core::Result, ara::core::Future is a class that either

contains a value or an error. This content can be extracted in two ways:

2. by calling ara::core::Future::GetResult, which returns a

In addition to the exception-less workflow described above, the class

the contained ara::core::ErrorCode.

to interoperate with ara::core::Result.

it exists, or throws an exception otherwise

type for asynchronous function calls.

<span id="page-76-0"></span>**18.1.4 Future and Promise**

Future

<span id="page-76-1"></span>asynchronous function call.

**18.2Advanced data types**

exceptions.

77 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

unsuitable for automotive purposes. Thus, the ara::core ones define their own

Other types defined in ara::core have been defined in or proposed for a newer

<span id="page-77-0"></span>Examples of such data types are StringView, Span, Optional, and Variant.

Another document, AUTOSAR\_SWS\_AdaptivePlatformTypes, exists, which defines primitive types that can be used in ServiceInterface descriptions. This document may

The following functions are available to initialize and de-initialize respective data

ara::core::Initialize initializes data structures and threads of the AUTOSAR Adaptive Runtime for Applications. Prior to this call, no interaction with the ARA is

individual functional cluster specification, the calling application may have to provide

structures and threads of the AUTOSAR Runtime for Adaptive Application:

possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that static memory initialization has completed. Depending on the

additional configuration data (e.g., set an Application ID for Logging) or make additional initialization calls (e.g., start a FindService in ara::com) before other API calls to the respective functional cluster can be made. Such calls must be made after

the call to Initialize(). Calls to ARA APIs made before static initialization has completed lead to undefined behavior. Calls made after static initialization has completed but before Initialize() was called will be rejected by the functional cluster

implementation with an error or, if no error to be reported is defined, lead to

initialized data has not yet started. Calls made to ARA APIs after a call to

ara::core::Deinitialize destroys all data structures and threads of the AUTOSAR Adaptive Runtime for Applications. After this call, no interaction with the ARA is possible. This call must be made inside of main(), i.e., in a place where it is guaranteed that the static initialization has completed and destruction of statically

ara::core::Deinitialize() but before destruction of statically initialized data will be rejected with an error or, if no error is defined, lead to undefined behavior. Calls

C++ standard, and the Adaptive Platform includes them into the ara::core namespace, because they are necessary for supporting certain constructs of the

Manifest, or because they are deemed very useful to use in an API.

<span id="page-77-1"></span>be considered to be merged with Core Types document in the future.

**18.4Global initialization and shutdown functions**

Examples of such data types are Vector, Map, and String.

memory allocation behavior.

**18.3Primitive data types**

 ara::core::Initialize ara::core::Deinitialize

undefined behavior.

78 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

made to ARA APIs after the destruction of statically initialized data will lead to

undefined behavior.

79 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign

<span id="page-79-0"></span>**19 References**

[1] Glossary, AUTOSAR\_TR\_Glossary.pdf.

[2] Main Requirement, AUTOSAR\_RS\_Main.pdf.

[3] Methodology for Adaptive Platform, AUTOSAR\_TR\_AdaptiveMethodology.pdf.

[5] FCDesign IAM, AUTOSAR\_EXP\_FCDesignIdentityAndAccessManagement.pdf.

[4] Design guidelines for using parallel processing technologies on Adaptive

[6] P. Kruchten, "Architectural Blueprints—The "4+ 1" View Model of Software Architecture," *IEEE Software,* vol. 12, no. 6, pp. 42-50, November 1995.

Platform, AUTOSAR\_EXP\_ParallelProcessingGuidelines.pdf.

80 of 80 Document ID 706: AUTOSAR\_EXP\_PlatformDesign