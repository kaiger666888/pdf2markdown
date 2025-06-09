Handling within AUTOSAR

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Finalized for Release 4.1

Legal disclaimer revised

Legal disclaimer revised

Initial Release

Changed Document Status from

**Document Title** Explanation of Interrupt

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

**Document Identification No** 307

1 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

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

2 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

1 Introduction and purpose of document [................................................................](#page-3-0) 4

2 Acronyms and abbreviations [...............................................................................](#page-4-0) 5

3 [Related documentation........................................................................................](#page-5-0) 6

4 Summary of Interrupt Configuration [....................................................................](#page-6-0) 7

5 Overview of Interrupt Operation [..........................................................................](#page-8-0) 9

6 [Steps in the operation of interrupts....................................................................](#page-10-0) 11

7 Configuration of Interrupts [.................................................................................](#page-14-0) 15

8 [Recommendations for the use of cat1 interrupts](#page-20-0) ............................................... 21

8.1.1 [Communication between adjacent modules using cat1 interrupts](#page-20-1) ........ 21 8.1.2 [Trust......................................................................................................](#page-21-0) 22

7.1 [Device Driver configuration and code..........................................................](#page-14-1) 15 7.1.1 Placement of Interrupt Handlers [...........................................................](#page-15-0) 16 7.2 [OS configuration..........................................................................................](#page-15-1) 16 7.3 [BSW Scheduler configuration......................................................................](#page-16-0) 17 7.3.1 TASK for main functions [.......................................................................](#page-16-1) 17 7.3.2 [Other TASKs in the stack......................................................................](#page-17-0) 18 7.3.3 [Critical sections.....................................................................................](#page-17-1) 18 7.3.4 Summary [..............................................................................................](#page-19-0) 20

5.1 [Distinction between cat1 and cat2 interrupts](#page-8-1) ................................................. 9

6.1 [Handling cat1 interrupts...............................................................................](#page-10-1) 11 6.1.1 [Initial state.............................................................................................](#page-10-2) 11 6.1.2 [When the hardware requests an interrupt.............................................](#page-10-3) 11 6.2 [Handling cat2 interrupts...............................................................................](#page-12-0) 13 6.2.1 [Initial state.............................................................................................](#page-12-1) 13 6.2.2 [When the hardware requests an interrupt.............................................](#page-12-2) 13

3.1 [Input documents............................................................................................](#page-5-1) 6 3.2 Related standards and norms [.......................................................................](#page-5-2) 6

**Table of Contents**

3 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Introduction and purpose of document**

specifying modules that, in some way interact with interrupts.

This document captures the way that interrupts work and are configured in Autosar. The purpose of the document is to guide the specification work of the WPs that are

4 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

<span id="page-4-0"></span>**2 Acronyms and abbreviations**

interrupt service routine.

ISR Interrupt Service Routine. Also used as a macro to declare in C a cat2

Cat2 Category 2. Cat2 ISRs are supported by the OS and can make OS calls. Cat1 Category 1. Cat1 interrupts are not supported by the OS and are only

the user code that is normally a part of the BSW module.

Interrupt Logic This is the MCU logic that controls all interrupts for all devices. This is

Device A hardware I/O device that, for the purposes of this document, can also

normally controlled by the OS.

cause interrupts.

microcontroller specific

in the XML.

interrupt handler before the user's interrupt handler is called.

Definition Ref A reference from one part of the XML to another. In particular, the XML for a BSW module may refer to another BSW module's XML for certain

allowed to make a very small selection of OS calls to enable and disable all

In the case of a Cat2 interrupts, the ISR is synonymous with Interrupt Handler. In the case of Cat1 interrupt the Interrupt handler is the function called by the hardware interrupt vector. In both cases the Interrupt handler is

So we consider the Interrupt Handler to be a user level piece of code. However, in the case of Cat2 interrupts are initially handled in the OS's

This is the bit/bits within one hardware device, that is controlled by the device driver, to enable/disable the interrupt source for that device only.

An interrupt frame is the code which is generated by the compiler, or the assembler code, for prefix and postfix of interrupt routines. This code is

information. This prevents the same information appearing in multiple places

A BSW module is delivered in two parts: code and a Code Generator. The Code Generator consumes complete and correctly formed XML for the BSW

module and generates code and data that configures the module.

*Acronym: Description:*

*Abbreviation: Description:*

*Terminology: Description:*

Interrupt Handler

Device Interrupt Enable Bit

Interrupt Frame

Code Generator

RETI Return from Interrupt

GCE Generic Configuration Editor

interrupts.

5 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Related documentation**

**3.2 Related standards and norms**

<span id="page-5-1"></span>**3.1 Input documents** 

<span id="page-5-2"></span>None

None

6 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

*Rationale*

OS.

used.

All of these are necessary in order to configure the

The high level tools need to ensure that only legal combinations of priority, vector and category are

The references to the OS are required to find out the priority and type of objects (TASK or interrupt) that access critical region.

Knowing these enables the BSW Scheduler's code generator to generate the

appropriate code.

The C definition of the interrupt handler needs to agree with the name and the category in the OS

The name of the handler needs to be consistent between the C source and

The C source may need some information in the OS XML for correct generator (for example, some compilers need a

object.

OS XML.

<span id="page-6-0"></span>**4 Summary of Interrupt Configuration**

placed in the ECU Configuration.

the rest of this document.

OS All relevant code is

automatically generated by the OS code generator.

Code to enter and exit critical regions that need to be guarded in the interrupt handler. This code is automatically generated by the BSW Scheduler's code generator.

Declaration of the interrupt handler. This is in C and written by the

module's author, i.e.

it is not automatically generated.

cases.

Note that the declarations are different in the category 1 and 2

*BSW Module*

BSW Scheduler

Device driver module

This chapter summarises the configuration parameters required for interrupts and where (i.e. in which module) each parameter resides. This summary is from the point-of-view of the ECU Configuration. It is assumed that some system configuration editor with a high level view of the ECU is responsible for the parameter values being

The following table represents a summary of the information to be found in the rest of this document. For longer explanations for what the parameters mean, please read

> Interrupt Priority, Category, Vector and

Definition ref to OS object that defines this interrupt.

Definition refs to other OS

Interrupts) that access the

Definition ref to OS object that defines this interrupt.

The BSW Scheduler's code generation may also generate RESOURCEs that need to be pushed

objects (TASKs or

critical region.

into the OS's configuration XML.

*Code contained Parameters Contained in XML*

name.

7 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

*Rationale*

*Code contained Parameters Contained in XML*

No timing information is to be found in the above table. This is because no timing model exists currently. Therefore it is not clear how the BSW scheduler can be configured to use anything other than interrupt enable and disable for critical

Note that this document makes references to the BSW Scheduler. Although the BSW Scheduler is now being incorporated into the RTE the arguments presented are still

*BSW Module*

sections.

valid.

8 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

AUTOSAR CP R19-11

vector address in order to declare a cat 1 handler).

<span id="page-8-0"></span>**5 Overview of Interrupt Operation**

summarized in the next table.

Latency. This is the time from the interrupt being

instruction of the Interrupt

Support by the OS. This means that the OS's code generator and libraries abstract the interrupt from the hardware in some

requested by the hardware to the first

Handler.

portable way.

Configuration. This

can be described.

means capturing enough information in the XML for the OS so that interrupt

Control of interrupt logic. (Target dependency)

<span id="page-8-1"></span>maps those steps onto the different BSW modules involved.

**5.1 Distinction between cat1 and cat2 interrupts**

*Attribute Cat1 Cat2*

make are to

interrupts.

advantage.

some other way.

code is generated depends upon the compiler and processor.

enable/disable all

Cat1 interrupts have

typically lower latency than cat2. This is their main

Unsupported. This means that the code to get safely into and out of the interrupt handler is not generated by the OS and, therefore, has to be generated in

Typically the way that this

The XML contains all the relevant information about cat1 interrupts. However, it may or may not be used, depending upon the target.

Interaction with the OS Cat1 interrupts are not

This overview first explains the steps involved in the handling of an interrupt and then

There are significant differences between cat1 and cat2 interrupts. These are

allowed to interact with the OS data structures. In practice this means that the only OS calls they can

9 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

Where interrupt logic needs to be manipulated to get in or out of the handler; whether or not

AUTOSAR CP R19-11

Cat2 interrupts are allowed to make most OS calls,

Cat2 ISRs have typically higher latency than cat1.

Supported. This is by the ISR macro in C files that declares a function, in a portable manner, to be an interrupt handler. For

example, ISR(Can\_tx) { /\* some code \*/

This is their main

The XML contains all the relevant information about a cat2 interrupts. This is then used to generate the vector table and interrupt hardware manipulation code to get into and out of

The OS performs the appropriate manipulation.

advantage.

cat2 ISRs.

}

other are illegal.

tool.

this happens depends upon the target. For

Communication with other threads: either tasks or other interrupts handlers. This is really about how mutual exclusion on buffers is

handled.

example, some compilers have an "interrupt" key word to help with this. However, the level of support is very variable.

In a TASK or lower priority interrupt, exclusion would be achieved by locking out

because there is no API to set the priority to specific

disable/enable a specific

Handler there would be no need to lock out interrupts because the critical region is shared with a lower priority thread (a TASK or lower priority interrupt).

We assume that there is no use case for two Cat1 Interrupt Handlers to directly communicate.

all interrupts. This is

level and no API to

In the cat1 Interrupt

interrupt source.

10 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

AUTOSAR CP R19-11

The OS RESOURCE abstraction is the best way

to handle interaction between cat2 ISR and TASKs, or other cat2 ISRs. This mechanism knows about cat2 interrupt priorities as well as TASK priorities and, therefore, locks to the lowest priority that guarantees exclusion. The correct priority can be calculated off-line by a

<span id="page-10-0"></span>**6 Steps in the operation of interrupts**

<span id="page-10-1"></span>occur, and who is responsible for setting that state.

compiler directives or modifying the vector table.

/\* some user application code \*/

<span id="page-10-3"></span>part of the device driver (i.e. in the user's domain).

**6.1.2 When the hardware requests an interrupt**

overview of how they are handled.

**6.1 Handling cat1 interrupts**

<span id="page-10-2"></span>**6.1.1 Initial state**

for this. For example:

\_\_interrupt Can\_tx() {

performed on a per-target basis.

return to the interrupted thread.

handler.

}

Due to the significant differences between cat1 and cat2 interrupts they are handled

The vector table entry for the interrupt needs to be set so that it points to the interrupt

For cat1 interrupts setting this entry is target-specific. Some implementations of the Autosar OS may support setting the vector table whereas others may not. In the case where the OS does not support this some other method needs to be used such as

The interrupt handler needs to be declared correctly. Often there is compiler support

However, sometimes there is no compiler support and, typically, the syntax and semantics of the support change between compilers. So it may be necessary to provide processor and compiler-specific support for declaring a cat1 handler.

The processor's interrupt logic needs to be set up so that it can request an interrupt. Typically there is no OS support for this in the cat1 case. So this would need to be

The interrupting device needs to be set up so that it generates an interrupt under the required conditions. This setup is required in the cat1 and cat2 cases and is typically

in very different ways in the OS and application code. So this section gives an

In each case we discuss what state needs to be set up before the interrupt can

11 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

These are the steps that occur from when a device requests an interrupt up to the

and sometimes not.

method was used).

CPU

CPU

Restore compiler registers. Interrupt handler code generated in response

RETI Interrupt handler code generated in response

**Dev i ce Interrupt Logic CPU/MCU OS ISR/Interrupt**

IRQ

Interrupt logic. Sometimes part of the CPU,

Interrupt handler code generated in response to the \_\_interrupt keyword (or whatever

User code in the interrupt handler. Note that

User code in the interrupt handler. Note that

\_\_interrupt keyword (or whatever method was used). However, may also be in the user's domain. Depends upon the compiler.

**Handler**

Interrupt Frame Entry

Interrupt Frame Exit

User Code

this code cannot make most OS calls.

this code cannot make most OS calls.

Post-amble code generated by the

to the \_\_interrupt keyword.

to the \_\_interrupt keyword.

Interrupt Dispatch

*Action Responsibility*

Requesting the interrupt Device

Prioritization. Waiting until the processor's priority is low enough that the interrupt can

Following the vector table's entry into the

Interrupt handler preamble, such as saving

Performing the action associated with the

Dismissing the interrupt in the device so that

Setting the interrupt controller's state so that

Restore state of interrupted thread. CPU

Recognizing the interrupt. This is allowing the

Saving interrupt state. CPU

be recognized.

interrupt handler.

interrupt.

request to interrupt the CPU.

compiler-specific registers, etc.

it does not immediately re-occur.

the interrupt can occur again.

**sd Cat1 InterruptHandler logic**

IRQ

12 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

Interrupt logic. Sometimes part of the CPU,

Code generated by the OS's code generator and code which is part of the OS library.

User code in the ISR. Note that this code can

User code in the ISR. Note that this code can

and sometimes not.

make any OS calls.

make any OS calls.

CPU

<span id="page-12-1"></span>These provide a much higher level of abstraction than cat1 interrupts but are more expensive at run-time and consume more of the RAM and ROM allocated to the OS.

The processor's vector table entry for the interrupt needs to be set so that it points to the OS. For cat2 interrupts setting this entry is handled by the OS's code generator.

The interrupt handler needs to be declared correctly. This is defined as follows for

The ISR macro may or may not cause the OS to be entered when an interrupt

occurs. However, the main point of this macro is that it encapsulates a cat2 interrupt handler. Therefore the code that ISR expands to is an implementation decision.

The processor's interrupt logic needs to be set up so that it can request an interrupt.

The interrupting device needs to be set up so that it generates an interrupt under the required conditions. This setup is required in the cat1 and cat2 cases and is typically

The CPU behavior required for a cat2 interrupt is the same as a cat1. Most other

<span id="page-12-0"></span>**6.2 Handling cat2 interrupts**

/\* some user application code \*/

In the cat2 case the OS handles this.

aspects are different.

request to interrupt the CPU.

wrapper around the ISR.

it does no immediately re-occur.

be recognized.

interrupt.

<span id="page-12-2"></span>part of the device driver (i.e. in the user's domain).

**6.2.2 When the hardware requests an interrupt**

Requesting the interrupt Device

Prioritization. Waiting until the processor's priority is low enough that the interrupt can

OS preamble, such as saving compilerspecific registers, etc. Establishing an OS

Performing the action associated with the

Dismissing the interrupt in the device so that

Recognizing the interrupt. This is allowing the

Saving interrupt state. CPU Following the vector table's entry into the OS. CPU

*Action Responsibility*

**6.2.1 Initial state**

AUTOSAR:

}

ISR(Can\_tx) {

13 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

Leaving the handler and reentering the OS. When the OS is reentered it checks for TASK

at user priority.

Interrupt Dispatch

Restore compiler registers. Part of the OS's generated code and library. RETI Part of the OS's generated code and library.

**Dev i ce Interrupt Logic CPU/MCU OS ISR/Interrupt**

IRQ

Setting the interrupt logic's state so that the

Restore state of interrupted thread. CPU

interrupt can occur again.

IRQ

**sd Cat2 ISR logic**

activations and then runs appropriate tasks

Part of the OS's generated code and library.

Interrupt Frame Entry

Call

Task Dispatch

Interrupt Frame Exit

14 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

AUTOSAR CP R19-11

**Handler**

User Code

The discussion in chapter [5](#page-8-0) identified the following actors in the handling of

We will now consider the configuration issues for each of these actors, in both the

Each device driver needs to contain the code for the interrupt handler. i.e. the author of the device driver must also write the interrupt handler code as part of the device driver's implementation. However, the code is different in the cat1 and cat2 cases.

Cat2 ISRS are the simplest because they have OS support. The code is based upon

Cat1 interrupt handlers are a problem because they do not have OS support.

However, the exact code required is very processor and compiler specific and not portable. This may not be a problem as device drivers tend not to be very portable

It is the device driver author's responsibility to write the handlers and, particularly in the cat1 case, to ensure that the correct interaction with the interrupt controller takes

<some target specific preamble to mark this function as an interrupt handler>

<span id="page-14-0"></span>**7 Configuration of Interrupts**

**7.1 Device Driver configuration and code**

The <name> must agree with that chosen in the OS configuration.

interrupts:

The OS

<span id="page-14-1"></span>cat1 and cat2 cases.

the following template:

<user code to handle ISR> <user code to dismiss interrupt>

<user code to handle ISR>

<user code to dismiss interrupt>

<user code to set up interrupt controller>

Typically the template would be:

ISR(<name>) {

<name>() {

anyway.

place.<sup>1</sup>

 1

}

}

The device driver

 The BSW scheduler Not-configured items

15 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

In the author's experience this interaction is hard to get right. We expect this to be a source of bugs.

Category 1 interrupt handlers are used because they have the fastest response time. Therefore doing anything that slows down category 1 interrupts is counter productive. Therefore category 1 interrupt handlers shall reside in the driver for that interrupting

Category 2 handlers are slower and, therefore, more scope in their placement could be allowed. However, to put them anywhere other than the same place as the

Therefore category 2 interrupt handlers shall also reside in the driver for that interrupting device – there is no thunk in the BSW Scheduler or elsewhere. The term "thunk" in this context means a short piece of code in the BSW Scheduler that simply

The OS needs to know some fairly complex information in order to configure

On some targets one parameter implies a limited range of values for another. For example, on the TriCore the vector implies the priority. So not all combinations of

The Interrupt Handler's <name> can be set either by the person configuring the OS or the person configuring the device driver. It doesn't really matter who thinks of the name provided that the same name is used in the OS configuration and in the device

The category (cat1 or cat2) selected in the OS configuration must agree with the implementation strategy chosen in the driver and interface. For validator 2 style

implementation strategies in the driver, interface and the OS category agree with

In the longer term, however, it would be preferable to have some automatic support. For example, the XML for each module describes which categories are allowed and the configuration captures which category is used. This will enable automatic code

, the person writing the configuration must ensure that the

Setting the vector, priority and category is much more interesting.<sup>2</sup>

Especially as the Autosar XML has no parameters for the vector or priority.

interrupts correctly. In both cat1 and cat2 cases the following must be known:

category 1 handlers multiplies complexity for no useful benefit.

<span id="page-15-0"></span>**7.1.1 Placement of Interrupt Handlers**

<span id="page-15-1"></span>calls the real handler in the device driver.

The Interrupt Handler's <name>

vector, priority and category are legal.

**7.2 OS configuration**

 The interrupt vector The interrupt priority

The category

driver.

configuration<sup>3</sup>

each other.

generation.

module checking or consistency.

 2

3

device.

16 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

This is where all modules are configured automatically by hand. i.e. there is no automatic cross

So for validator 2 it is probably adequate that the GCE and operator manually select the category based upon information about the implementation of the BSW module.

Setting the vector and priority will also be manual (i.e. via the GCE) in validator 2.

There is typically a degree of dependency between the category, vector and priority.<sup>4</sup> The GCE does not patrol these dependencies and so they must be patrolled by the

In the medium term one would expect knowledge of these dependencies to be built into higher level authoring tools so that the correct relationships are guaranteed by

The RESOURCEs to be supplied by the OS must also be specified. In order for these to work correctly the OS must know all the objects (TASKs and ISRs) that refer to

and, therefore, is logically responsible for configuring the OS. However, the BSW

There is no extra OS configuration required for the suspend and resume all interrupts

2. to provide code that is responsible for locking critical sections. Therefore

The configuration of these two aspects will now be discussed. This discussion relies

<span id="page-16-1"></span>The authors are also making the assumption that the BSW scheduler will be written so that it attempts to use the most appropriate method for protecting critical regions.<sup>6</sup>

The configuration for the BSW scheduler needs to know which main functions to call and in what order. Typically the code generator for the BSW scheduler will generate code that calls the main functions in order. For example (I've made up plausible

scheduler needs knowledge of what critical sections each BSW module needs.

The BSW Scheduler is responsible for handling critical regions

However, once again, in the long term, some automated help would be required.

user of the GCE in conjunction with the manuals for the OS.

So the priority and vector are also configuration items for the OS.

1. to provide a TASK that calls the BSW main functions, and

critical sections are implemented via the BSW Scheduler only.

very heavily upon the author's experience of the communications stack.

the authoring tools.

each RESOURCE.<sup>5</sup>

**7.3 BSW Scheduler configuration**

The BSW scheduler fulfils two purposes:

**7.3.1 TASK for main functions**

For more information on this see [1].

<span id="page-16-0"></span>calls.

names):

cat2 interrupt.

5

6

17 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

<sup>4</sup> Many implementations mandate that at cat1 interrupts must be of a higher priority than the highest

If the OS does not get all of this information correctly critical sections will have obscure bugs.

void Run\_com\_stack() {

etc…

}

canif\_main\_rx(); linif\_main\_rx(); frif\_main\_rx(); pdur\_main\_rx(); pdumux\_main\_rx(); com\_main\_rx(); com\_main\_gw(); com\_main\_tx();

TerminateTask();

**7.3.2 Other TASKs in the stack**

references the RESOURCE used.

<span id="page-17-1"></span>BSW scheduler and hence the OS.

TASK or an interrupt) called T1.

**7.3.3.1 Mutual exclusion in category 1 handlers**

2) Assume that the priority(C1) > priority(T1).

**7.3.3 Critical sections**

<span id="page-17-0"></span>able to find this information from its configuration data.

18 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

1) Assume that we have a cat1 interrupt called C1 and some other thread (either a

This means that the BSW scheduler needs to know the TASKs that contains the main functions in order to tell the OS configuration to configure the RESOURCEs correctly. The BSW scheduler also needs to know the threads of control through the BSW modules and the critical regions referenced. The BSW Scheduler needs to be

Typically, BSW modules are entered from flows of control other than the main functions. Therefore, also of interest is, for example, the context that the BSW is entered in from the RTE. This is because the RTE's TASK (or one of its many TASKs) will also, eventually access a critical section and, therefore, call the BSW scheduler. Therefore the RTE's TASK (or TASKs) need to be added to the list that

All such flows of control into the BSW must be identified and used to configure the

This chapter is in 3 sub-sections. The first two sub-sections discuss the issues around critical sections in the two categories of interrupt handler. The final subsection discusses critical section implementation in the BSW scheduler. So the first two sub-sections describe the problems that the interrupt handlers have and the third

sub-section describes how the BSW Scheduler helps to solve those problems.

Assumption 2 implies that, when C1 is running T1 cannot pre-empt, and if T1 is running then C1 can pre-empt. Therefore it is necessary to place protection in T1. Typically this protection is to contain the critical section in matching

In this case T1 must be another cat1 interrupt. (i.e. it cannot be anything else) and, therefore, it is C1's responsibility to contain the critical section protection. We assume that there is no use case for this in Autosar. However, for completeness we now

The dependency between the code and the configuration must be guaranteed to be

Manually: put the suspend and resume calls into the driver, low overheads

 Automatically: using the BSW Scheduler module, put the suspend and resume calls into the BS W scheduler with calls to the BSW scheduler in the driver.

We would suggest that the BSW scheduler handles this problem, i.e. the automatic option. Therefore it is necessary for the BSW scheduler's configuration to know the

In order to achieve mutual exclusion between TASKs and CAT2 ISRs OS RESOURCEs may be used. Interrupt locking can also be used, and is also discussed. RESOURCEs work in all 2 unique cases in the cross product ( TASK/ISR,

Disabling interrupts can also be used for mutual exclusion. If the two ISRs are of the same priority there is no need for mutual exclusion because they can not run at the

In the user code a critical section is enclosed in calls to the BSW scheduler to enter and leave the critical section. In the BSW scheduler these enter/leave calls are resolved either into resource lock and unlock calls or into interrupt suspend and resume calls. The choice is in the domain of the BSW scheduler's configuration algorithms. However, whichever decision is made, the BSW scheduler needs to have the right information to make that decision and must also inform the OS of any

This has higher overheads and lower probability of getting it wrong.

SuspendAllInterrupts and ResumeAllInterrupts calls.

The complimentary case is when:

describe the issues in this case.

category of an interrupt handler.

additional configuration objects.

ISR/ISR).

same time.

3) assume that priority(C1) < priority(T1).

consistent. This can be done two ways:

and high probability of getting it wrong, or

**7.3.3.2 Mutual exclusion in category 2 handlers**

19 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

**7.3.3.3 Critical sections in the BSW Scheduler**

Suspend/resume or enable/disable interrupts

we attempted to identify where that information comes from.

ways:

RESOURCEs

sections is long.

section.

neither of these exist.

**7.3.4 Summary**

clear how this information is obtained.

In the BSW scheduler critical sections will typically be implemented in one of two

This is an important point for the configuration point-of-view. In order to protect critical sections the BSW scheduler could simply suspend/resume all interrupts to enter/leave critical sections. This is very simple to configure requiring almost no knowledge of the application's behavior (i.e. you don't need extra RESOURCEs and, therefore, don't need to know which TASKs/ISRs reference them). However, it also can lead to very long high priority blocking times if the time spent in the critical

A better BSW scheduler will use RESOURCEs so that less time is spent at high priority. However, much more information is required for this. In the discussion above

A further solution is to make everything a Cat2 ISR or TASK. Then Suspend/Resume OS Interrupts can be used. This requires no knowledge of which BSW requires which RESOURCE. However, it does block out all TASKS and cat2 ISRs in every critical

The decision about which scheme is the most appropriate depends upon having timing figures for many parts of the BSW software and a timing model. Currently

In the case where the BSW scheduler is used to decouple cat1 interrupts (see

The configuration of the BSW scheduler is a problem. To configure it trivially (the suspend/resume interrupts case) is simple but has significant disadvantages such as long high priority blocking times. A better configuration (RESOURCEs) needs a lot of information in the BSW scheduler that must then be transferred to the OS. It is not

<span id="page-19-0"></span>section [8\)](#page-20-0) then it is only permitted to use suspend/resume all interrupts.

20 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

Main function

<span id="page-20-0"></span>**8 Recommendations for the use of cat1 interrupts**

when the defined Interrupt Handler would require low jitter.

preferred method for handling interrupts.

cat2 wrappers, or

are blocked out. Not just a subset.

cat1 interrupts and an interface.

Most device drivers will be able to use cat2 ISR and shall use cat2 ISRs as the

When the interrupt arrival rate causes unacceptable overheads in the OS due

when the interrupt latency must be so low that a cat2 ISR is not fast enough.

When a Cat1 interrupt is used in a driver the interrupt should be decoupled as soon

Propagating cat1 interrupts too far from the driver is a problem because it means that, for critical sections, large amounts of the stack (memory, communications,

Long blocking times are a special worry with cat1 interrupts because **all** interrupts

Therefore cat1 interrupts shall be decoupled as soon as possible. In practice this will work as follows. The figure below show two adjacent modules: a driver that handles

Upper layer

<span id="page-20-1"></span>as possible. At the latest this should be the layer immediately above the driver.

**8.1.1 Communication between adjacent modules using cat1 interrupts**

whatever) need to know about cat1 interrupts and the blocking times are long.

Cat1 interrupts shall only to be used in the following limited set of circumstances:

21 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -

interface locks the buffer by suspending all interrupts via the BSW Scheduler, copies

When the Upper layer wants to send data downwards it asks the interface. The

Hardware

buffer

Driver

interrupt

Interface

the data into the buffer or directly to the driver, and then resumes interrupts again via

When data is received by the driver via an interrupt the driver asks the interface to buffer the data and then exits. This minimizes the amount of time spent at the cat1 priority. At some later point in time the main function is run. This locks out the cat1 interrupts and then copies the data upwards from the buffer by making calls to the

If the data to be copied to the upper layers then it may be necessary to code the main function as a series of small critical sections. For example, the next piece of

This is the smallest and fastest implementation but has the longest blocking time. A

This is less efficient but has a shorter blocking time and, therefore, is less likely to

Temporal and spatial protection is specified for the OS to support untrusted code in order to detect and prevent time or space overruns. These checks cannot be implemented for cat1 interrupts. Therefore all cat1 interrupt handlers must be trusted.

However, the situation is rather worse than would be indicated by the previous paragraph. Any code that locks out all interrupts (by suspend all interrupts) also prevents the timer that monitors execution time from interrupting. Therefore temporal protection of any module that, **even without its knowledge as this is a BSW** 

The ramification of this is that the simple BSW scheduler implementation, using only disable interrupts for mutual exclusion, implies that all BSW modules must be trusted

**scheduler decision,** locks out all interrupts must be trusted.

the BSW Scheduler.

upper layer(s).

}

}

**8.1.2 Trust**

in such an ECU.

Suspend interrupts(); While data in buffers {

Resume interrupts();

similar implementation is:

While data in buffers {

code shows one large critical section.

Copy single buffer

Suspend interrupts(); Copy single buffer Resume interrupts();

<span id="page-21-0"></span>delay rapidly occurring cat1 interrupts.

22 of 22 Document ID 307: AUTOSAR\_EXP\_InterruptHandlingExplanation - AUTOSAR confidential -