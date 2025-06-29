• Updated chapter Secure Coding

introducing RAII idiom.

• Initial release

**Document Title** Explanation of Security Overview

**Document Change History**

1 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1077

2023-11-23 R23-11

2022-11-24 R22-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Security Overview](#page-7-0) 8

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . . 6

[4.1 Protected Runtime Environment](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 Introduction](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.2 Protection against Memory Corruption Attacks](#page-8-0) . . . . . . . . . 9 [4.1.3 Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.4 Secure Coding](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.5 Attacks and Countermeasures](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [4.1.5.1 Code Corruption Attack](#page-11-0) . . . . . . . . . . . . . . . . . 12 [4.1.5.2 Control-flow Hijack Attack](#page-11-1) . . . . . . . . . . . . . . . . 12 [4.1.5.3 Data-only Attack](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [4.1.5.4 Information Leak](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [4.1.6 Existing Solutions](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.6.1 Write xor Execute, Data Execution Prevention \(DEP\)](#page-13-3) . 14 [4.1.6.2 Stack Smashing Protection \(SSP\)](#page-14-0) . . . . . . . . . . . 15 [4.1.6.3 Address Space Layout Randomization \(ASLR\)](#page-16-0) . . . . 17 [4.1.6.4 Control-flow Integrity \(CFI\)](#page-18-0) . . . . . . . . . . . . . . . . 19

[4.1.6.5 Code Pointer Integrity \(CPI\), Code Pointer Separa-](#page-19-0)

3 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

[4.1.6.6 Pointer Authentication](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [4.1.7 Isolation](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.8 Horizontal Isolation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.1.8.1 Virtual Memory](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [4.1.9 OS-Level Virtualization](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [4.1.10 Vertical Isolation](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[tion \(CPS\)](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

This explanatory document provides additional information regarding secure design for the AUTOSAR standards. This document is currently limited to the AUTOSAR Adaptive Platform. Support for the AUTOSAR Classic Platform may be added in

This document explains security features which could be utilized within the AUTOSAR Adaptive Platform. The motivation is to provide standardized and portable security for Adaptive Applications as well as the whole AUTOSAR Adaptive

This document shall be explanatory and help the security engineer to identify security related topics within Adaptive Applications and the AUTOSAR Adaptive

4 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

The content of this document will address the following topics:

• Isolation of software components between each other.

• Isolation of the operating system from software components.

• Protection against memory corruption attacks.

• Existing security solutions

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

Platform.

<span id="page-3-2"></span>**1.2 Scope**

Platform.

a future release of this document.

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

All acronyms used are included in the AUTOSAR TR Glossary.

5 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

<span id="page-5-0"></span>**3 Related Documentation**

<span id="page-5-2"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-5-5"></span>[4] The SPARC Architectural Manual, Version 8

<http://www.openbsd.org/33.html>

<span id="page-5-7"></span>[6] Smashing The Stack For Fun And Profit <http://phrack.org/issues/49/14.html>

<http://sparc.org/wp-content/uploads/2014/01/v8.pdf.gz>

<span id="page-5-10"></span><span id="page-5-9"></span>[8] Jump-oriented Programming:A New Class of Code-reuse Attack

<span id="page-5-6"></span>[5] OpenBSD-3.3 announcement, public release of WˆX

[9] On the Expressiveness of Return-into-libc Attacks

<span id="page-5-14"></span><span id="page-5-13"></span>[12] PaX ASLR (Address Space Layout Randomization)

<http://support.amd.com/TechDocs/24593.pdf>

<span id="page-5-17"></span>[16] PowerPC Operating Environment Architecture Book III

<span id="page-5-18"></span>[17] Linux Kernel, Summary of changes from v2.6.7 to v2.6.8

<http://public.dhe.ibm.com/software/dw/library/es-ppcbook3.zip>

<https://www.kernel.org/pub/linux/kernel/v2.6/ChangeLog-2.6.8>

<span id="page-5-16"></span>[15] PowerPC Architecture Book, Version 2.02

<https://pax.grsecurity.net/docs/pax.txt>

<span id="page-5-4"></span><span id="page-5-3"></span>[2] SoK:Eternal War in Memory

[3] C++ Core Guidelines

Calls (on the x86)

<span id="page-5-11"></span>[10] Code-Pointer Integrity

<span id="page-5-15"></span>[13] Control-flow Integrity

<span id="page-5-20"></span>[19] CPI LLVM on github

<https://github.com/cpi-llvm>

<span id="page-5-19"></span>[18] PAX

<span id="page-5-12"></span>[11] ARM Pointer Authentication

<https://lwn.net/Articles/718888/>

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

<span id="page-5-8"></span>[7] The Geometry of Innocent Flesh on the Bone:Return-into-libc without Function

[14] AMD64 Architecture Programmer's Manual Volume 2:System Programming

<https://www.ibm.com/developerworks/systems/library/es-archguide-v2.html>

6 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-6-0"></span>[20] Flipping bits in memory without accessing them:An experimental study of DRAM

<span id="page-6-3"></span>[22] ANVIL:Software-Based Protection Against Next-Generation Rowhammer Attacks

<https://man.openbsd.org/cgi-bin/man.cgi/OpenBSD-current/man2/pledge.2>

7 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-6-2"></span><span id="page-6-1"></span>[21] Drammer:Deterministic Rowhammer Attacks on Mobile Platforms

<span id="page-6-4"></span>[24] Frequently Asked Questions for FreeBSD 10.X and 11.X <https://www.freebsd.org/doc/en/books/faq/security.html>

disturbance errors

[23] A seccomp overview

<span id="page-6-5"></span>[25] pledge(2)

<https://lwn.net/Articles/656307/>

<span id="page-7-0"></span>**4 Security Overview**

<span id="page-7-2"></span>**4.1.1 Introduction**

higher level.

isolates an untrusted process.

be a combination of multiple measures.

<span id="page-7-1"></span>**4.1 Protected Runtime Environment**

Vulnerabilities in software programs lead to unauthorized system manipulation and access when they are exploited by runtime attacks. Unauthorized system manipulations are, for instance, arbitrary code execution, privilege escalation, or persistent manipulation of storage. The cause of the vulnerabilities are mostly programming mistakes and design flaws. Although design rules and guidelines might be followed during the development process or quality assurance processes like static code analysis or fuzzing are performed, vulnerabilities exist statistically in nearly all projects. These measures can be specified only qualitatively by the AUTOSAR Adaptive Platform specification. However, there are technical countermeasures on the operating system level to harden a system against such attacks. Note that the term harden includes that there is still no guaranteed system security but the effort for a successful attack can be raised to a

The hardening measures are combined as the term *Protected Runtime Environment* (PRE) in the context of AUTOSAR Adaptive Platform. A PRE includes the most important, basic protection mechanisms for a complex software environment. Without it, any other security mechanism will be circumventable, as any compromised process or service will be able to compromise any other running process on a system. The goal of a protected runtime environment is to protect the integrity of a process's control-flow during runtime and to limit the impact of a successful attack. So, two strategies of hardening are considered for AUTOSAR Adaptive Platform: proactive protection that should mitigate the exploitation of vulnerabilities and "post-mortem" measures that

The present document is a guidance for integrators and implementers who are going to develop an automotive system that is compliant to the AUTOSAR Adaptive Platform specifications. It contains recommendations and hints to fulfil the desired security requirements listed in this document. The actual implementation of a specific measure is yet to be defined and may depend on the concrete system at hand, or may

Section [4.1.2](#page-8-0) introduces exploit mitigation approaches and presents related integration options. Afterwards, Section [4.1.7](#page-20-1) discusses the isolation aspects that limits the action scope of a compromised or untrusted process. In each chapter the general attack and mitigating techniques are detailed and existing countermeasure implementations are

8 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

presented. Further, technical prerequisites for the integration are highlighted.

<span id="page-8-0"></span>**4.1.2 Protection against Memory Corruption Attacks**

escalation, or the leakage of sensitive information.

attack surface.

<span id="page-8-1"></span>**4.1.3 Overview**

attack.

AP are presented in Section [4.1.6.](#page-13-2)

errors, as the manual management of memory is very error prone.

Unmanaged languages, such as C or C++, enable programmers to implement their code with a high degree of freedom to manage resources. As such, code can be optimized for runtime performance or memory consumption and access to low level functions of the operating system is possible. However, programmers are fully responsible for bounds checking and memory management since C/C++ is memory-unsafe. In practice, this often leads to the violation of the *Memory Safety* policy or memory

Memory errors in turn can be utilized to cause memory corruption, the root cause of nearly all vulnerabilities in software components. If the vulnerabilities are exploited by an attacker the possible impact is, for example, arbitrary code execution, privilege

The language of choice in the AUTOSAR Adaptive Platform is C++14 as proposed in platform design explanatory document [\[1,](#page-5-2) Section 2.3.1]. As such, the designated programming language for Adaptive Applications (AA), AUTOSAR Runtime for Adaptive Applications (ARA), as well as Functional Clusters on the Adaptive Platform Foundation or the Adaptive Platform Services is unmanaged, resulting in a large attack surface. One goal of a PRE is the minimization of this

This chapter is structured as follows. Section [4.1.3](#page-8-1) gives an overview of the potential types of memory corruption vulnerabilities. The typical pitfalls during coding are detailed in section [4.1.4.](#page-9-0) In section [4.1.5](#page-10-0) an explanation of the basic technical reasons of memory corruption attacks and the corresponding state-of-the-art protection techniques on various attack stages is given. Further, possible practical solutions to implement and integrate the presented protection techniques in terms of the AUTOSAR

The exploitation of vulnerabilities and its mitigation is a complex topic. Computer security researchers continuously develop new attacks and corresponding defenses. A general model for memory corruption attacks and the corresponding protecting techniques is described in [\[2\]](#page-5-3). The model (cf. Figure [4.1\)](#page-9-1) summarizes the general causes of vulnerabilities, the way to exploit them according to the targeted impact, as well as mitigation policies on the individual attack stages for four types of attacks: *Code corruption attack*, *Control-flow hijack attack*, *Data-only attack*, and *Information leak*. On each attack stage they define several policies that must hold to prevent a successful

The first two stages are common for all attack types and describe the root cause of vulnerabilities. In the first stage a memory corruption manipulates a pointer. When this *invalid* pointer is then dereferenced, a corruption is triggered. A pointer is invalid if it is an *out-of-bounds* pointer, i.e. pointing out of the bounds of a previously allo-

9 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

. The exploration of memory errors is the first step of

cated memory area, or if it becomes a *dangling pointer*, i.e. pointing to a deleted object. Commonly known out-of-bounds vulnerabilities are for example: *buffer over- /underflow*, *format string bug*, and *indexing bugs* like *integer overflow*, *truncation* or *signedness bug*, or *incorrect pointer casting*. Typical dangling pointer vulnerabilities are: *use-after-free* or *double-free*. A collection of C and C++ related issues can be found, for instance, in the *List of Software Weakness Types* of the *Common Weakness*

an attack. Subsequently a pointer is dereferenced to read, write or free memory.

<span id="page-9-1"></span>**Figure 4.1: Attack model from [\[2\]](#page-5-3) demonstrating four attack types, policies mitigating**

A first measure to counter vulnerabilities at their root is to avoid mistakes and errors in the first place. To reach this goal programmers have to take care of many pitfalls during the development process. A simple example is the usage of unsafe functions from the standard C library like strcpy(). It copies a null character terminated character string to a buffer until the null character is reached. If the allocated destination buffer is not large enough, the function still copies characters behind the end of the buffer and thus overwrites other data. This is one of many pitfalls commonly known as a *buffer overflow* and can be used by an attacker, for example, to overwrite the stored return pointer if the buffer is allocated on the stack. For the given example a programmer should use safer variants instead. To that end, many standard C library

10 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-9-2"></span><sup>1</sup><http://cwe.mitre.org/data/definitions/659.html>

*Enumeration (CWE)* from *MITRE*[1](#page-9-2)

**the attacks in different attack stages**

<span id="page-9-0"></span>**4.1.4 Secure Coding**

functions have been supplemented with versions including a bounds check, for strcpy() this is strncpy(). Therewith the length of the input is limited and the buffer, if it is allocated properly, does not get overflowed. While there are supposedly more safe functions, such as strncpy(), they come with their own quirks and flaws. But also

To avoid memory leaks, dangling pointers, or multiple deallocations of memory, usage of the "resource acquisition is initialization" (RAII) idiom is strongly encouraged. The goal is to make sure every previously allocated resource will be deallocated properly. Applying RAII to C++ means to encapsulate the allocation and corresponding deallocating of a resource into a dedicated class. While the resource will be allocated in the constructor, it's meant to be deallocated by the destructor of the same object. This ensures proper resource deallocation at the end of the objects lifetime. However, it must be made sure the encapsulating objects lifetime is limited to the time the resource in question is in use. Usually, this is achieved by creating block scope objects placed on the stack. While RAII could also be used for memory allocations on heap, it is not limited to this use case. RAII also helps to prevent deadlocks when dealing with mutexes were the whole logic being protected by the mutex will be executed in context of the object acquiring and releasing a lock. It's also noteworthy that RAII does not necessarily require an encapsulating class, but could also be implemented by means of compiler extensions were a stack object, e.g., a local variable or structure, could be associated with a corresponding clean up function. Such extensions are available for LLVM and other compilers like GCC supporting GNU syntax. This makes it possible to apply RAII

In practice programmers should have coding guidelines at hand like the *MISRA* for safety-related systems. Unfortunately the C++ Core Guidelines do not cover a rule set for security related issues [\[3\]](#page-5-4). But there are third party guidelines which deals with

Since these guides are very comprehensive only few programmers will follow them in practice due to time reasons. However, there are some tools that can support the

as runtime conditions (or execution contexts) are out-of-scope of such tools. Similarly, identified vulnerabilities may not be fixed sufficiently with respect to runtime behavior.

For a second line of defense it is assumed that vulnerabilities are present and that some will always be inserted by developers. Therefore a requirement for enhanced

<span id="page-10-3"></span><sup>4</sup>[https://security.web.cern.ch/security/recommendations/en/codetools/rats.](https://security.web.cern.ch/security/recommendations/en/codetools/rats.shtml)

11 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-10-1"></span><sup>2</sup>[https://www.securecoding.cert.org/confluence/pages/viewpage.action?](https://www.securecoding.cert.org/confluence/pages/viewpage.action?pageId=637)

. In any case the application of tools does not guarantee vulnerability-free code

.

, *RATS*[4](#page-10-3)

, or *CodeS-*

more complex, context related issues must be considered.

these issues, like the *SEI CERT C++ Coding Standard*[2](#page-10-1)

<span id="page-10-0"></span>**4.1.5 Attacks and Countermeasures**

<span id="page-10-2"></span><sup>3</sup><https://www.dwheeler.com/flawfinder/>

<span id="page-10-4"></span><sup>5</sup><https://www.grammatech.com/products/codesonar>

check against some rules in a static code analysis, e.g. *Flawfinder* [3](#page-10-2)

to plain C.

*onar* [5](#page-10-4)

[pageId=637](https://www.securecoding.cert.org/confluence/pages/viewpage.action?pageId=637)

[shtml](https://security.web.cern.ch/security/recommendations/en/codetools/rats.shtml)

countermeasures is independence from written code. The goal is to mitigate exploita-

A *Code Corruption Attack* intends to manipulate the executable instructions in the text segment in the virtual memory space and to breach the *Code Integrity* policy (cf. Fig-

The countermeasure is to set the memory pages containing code to read-only or W ⊕ X (write xor execute), respectively. It has to be implemented on both system levels, i.e. the processor as well as the operating system. The MMU of the CPU has to provide fine-grained memory permission layout (e.g. NX-bit [\[4,](#page-5-5) p.248]) or the operating system should emulate this. Further, the operating system level has to support the underlying permission layout, e.g. like W ⊕ X [\[5\]](#page-5-6) or Data Execution Prevention (DEP) . But care has to be taken if self-modifying code and Just-In-Time (JIT) compilation is used, as the generated code must first be written to writeable pages, which are then set to be

A *Control-flow Hijack Attack* starts with the exploitation of a memory corruption to modify a code pointer so that it points to an attacker defined address and the *Code Pointer Integrity* policy is harmed (cf. Figure [4.1\)](#page-9-1). This pointer is then used by a indirect control flow transfer in the original code. Therewith the control-flow is diverted from the original and so its *Control-flow Integrity* is violated. The last step is the execution of the exploit payload. The literature distinguishes between two approaches: *code-injection attacks* and *code-reuse attacks*. While code-injection attacks [\[6\]](#page-5-7) are based on injecting arbitrary and custom instructions (a.k.a. *shellcode*) into the memory as exploit payload, code-reuse attacks, such as *Return Oriented Programming* (ROP) [\[7\]](#page-5-8), *Jump Oriented Programming* (JOP) [\[8\]](#page-5-9), and *return-to-libc* [\[9\]](#page-5-10), utilize existing code in the process memory to construct so called *gadgets*, which enable the targeted malicious functionality.

All in all, a control-flow hijack attack will be successful if the integrity of a code pointer and of the control-flow are broken. Further, the value of the target address of the malicious functionality must be known and in the case of code-injection, the memory

The goal of *Code Pointer Integrity* (CPI) is satisfied if all dereferences that either dereference or access sensitive pointers, such as direct and references to code pointers, are not modified (cf. [\[10\]](#page-5-11)). There are a few recent feasible approaches which detect the alteration of code pointers and references to code pointers at this early stage. The *Code Pointer Integrity* [\[10\]](#page-5-11) mechanism provides full memory safety but just for direct and references to code pointers. According to the authors, this approach protects against all control-flow hijack attacks. CPI is a combination of static code analysis to identify all

12 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

tion of vulnerabilities.

ure [4.1\)](#page-9-1).

executable.

<span id="page-11-0"></span>**4.1.5.1 Code Corruption Attack**

<span id="page-11-1"></span>**4.1.5.2 Control-flow Hijack Attack**

pages holding the injected code must be executable.

sensitive pointers, rewrite the program to protect identified pointers in a safe memory region, called *safe-stack*, and instruction level isolation that controls the access to the safe region. These mechanisms require both compiler and runtime support and comes with an overhead of ca. 8% on runtime. An additional requirement is Code Integrity.

Among others, CPS limits the set of protected pointers to code pointers (no indirec-

A further approach to detect modification on code pointers is *Pointer Authentication* [\[11\]](#page-5-12). This approach uses cryptographic functions to authenticate and verify pointers before dereferencing. Pointers are replaced by a generated signature and cannot be dereferenced directly. This requires compiler and instruction set support. To reduce

With *Stack Smashing Protection* (SSP) stack-based buffer overflows, which overwrite the saved return address, can be detected. Therefore, a pseudo-random value, also known as *Stack Canary* or *Stack Cookie*, is inserted on the stack before the saved base pointer and the saved return address as part of the function prologue. When the function returns and the function epilogue is performed, the value is compared to a protected copy. If the value is overwritten by a buffer overflow targeting the return

As mentioned before, code-injection attacks require executable memory pages for the injected instructions. With principle of *W* ⊕ *X*, also called *Data Execution Prevention* (DEP), a memory page is either flagged as writable or executable, but not both. This prevents that instructions overwrite data memory such as stack or heap and execute it afterwards. The approach requires a fine-grained page permissions support either by the MMU of the CPU and the so called *NX-bit* (No-execute bit) or emulated in Software as described in Section [4.1.5.1.](#page-11-0) Moreover, the employed operating system

Code-reuse attacks are not affected by the W ⊕ X mechanism since existing memory regions marked as executable are utilized and no additional code must be injected into the memory. To mitigate such kind of attacks currently deployed countermeasures are implemented on previous attack stages. On the fourth attack stage it is stated that the target address of the malicious functionality must be known. In general, the attacker knows or can just estimate an address in the virtual address space since it is static for a binary after compilation. A countermeasure in practice is the obfuscation of the address space layout by *Address Space Layout Randomization* (ASLR) [\[12\]](#page-5-13). Therefore, the locations of various memory segments get randomized which makes it harder to predict the correct target addresses. ASLR requires high entropy to prevent brute-force de-randomization attacks and depends on the prevention of unintended Information Leaks (Section [4.1.5.4\)](#page-13-1) that are used by dynamically constructed exploit payloads. To guarantee high entropy ASLR should be implemented on 64-bit architectures (or above). Additionally, every memory area must be randomized, including

13 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

tions) to lower the overhead to ca. 2%. It still has strong detection guarantees.

overhead, hardware acceleration for the cryptographic primitives is required.

address, the program aborts, because the values do not match anymore.

must support it.

stack, heap, main code segment, and libraries.

*Code Pointer Separation* (CPS) [\[10\]](#page-5-11) is a relaxation of CPI.

In addition to ASLR the policy Control-flow Integrity intends to detect a diversion of the original control-flow. Established techniques are: *Shadow Stack* and *Control-flow integrity (Abadi)* (CFI) [\[13\]](#page-5-14). The idea of shadow stack is to push the saved return address to a separate shadow stack so that it is compared upon a function return. In addition, CFI also protects indirect calls and jumps as well. The original CFI creates a static control-flow graph by determining valid targets statically and give them a unique identity (ID). Afterwards, calls and returns are instrumented to compare the target address to the ID before jumping there. It is required to protect valid targets from overwritten by

A memory corruption can also be exploited to modify security critical data that is not related to control-flow data. For instance, exploiting a buffer overflow to alter a conditional construct can lead to unintended program behavior. Therewith the policy *Data Integrity* is violated. Techniques such as *Data Space Randomization* and *Write Integrity Testing* (WIT) makes it harder to perform such kinds of attacks but they are not established in

Memory corruption attacks are also used to leak memory contents. Therewith probabilistic countermeasures like ASLR can be circumvented by the knowledge of randomly generated data. As for the data-only attack *Data Space Randomization* might help to

In this section current state-of-the-art solutions of implemented countermeasures mentioned in the sections before are presented. For each approach the system level (compiler, operating system, or hardware) at which an approach is enforced is stated and

The idea of this approach is to flag memory pages either writable or executable, but not both at the same time. Therewith code-injected attacks are mitigated. At the lowest system level a mechanism for fine-grained memory page permissions is required. Further the operating system must support the hardware mechanism or even emulate

14 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

which technical and security requirements are expected.

**System Level: Hardware, Operating System**

a memory page permission mechanism.

<span id="page-13-3"></span>**4.1.6.1 Write xor Execute, Data Execution Prevention (DEP)**

W ⊕ X.

practice yet.

<span id="page-13-0"></span>**4.1.5.3 Data-only Attack**

<span id="page-13-1"></span>**4.1.5.4 Information Leak**

mitigate information leakage.

<span id="page-13-2"></span>**4.1.6 Existing Solutions**

Translation Storage Buffer (optional)

support or emulates memory page per-

Core 1 through 6[6](#page-14-1) and Red Hat Enter-

support or emulates memory page per-

, uses hardware support

[7](#page-14-2)[8](#page-14-3)

or emulates memory page

Segment Lookaside Buffer (SLB)

**Architecture Instruction Set Enforcement**

ture 2011

**Family Name Implementation**

Unix OpenBSD OpenBSD ≥ 3.3[12](#page-14-7)

<span id="page-14-0"></span>**4.1.6.2 Stack Smashing Protection (SSP)**

<span id="page-14-2"></span><sup>7</sup><http://people.redhat.com/mingo/exec-shield/>

**System Level: Compiler**

[64/os/RELEASE-NOTES.html](https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86_64/os/RELEASE-NOTES.html)

<span id="page-14-7"></span><sup>12</sup><http://www.openbsd.org/33.html>

p. 33]

SPARC Oracle SPARC Architec-

PowerPC IBM PowerISA [\[15\]](#page-5-16) [\[16,](#page-5-17)

x86 AMD64 [\[14,](#page-5-15) p. 56] No-eXecution bit (NX-bit), Page Table

ARM ARMv6 execute never bit (XN-bit), Page Table

**Table 4.1: Examples of Hardware Support for Execution Prevention**

Android Android ≥ 2.3[11](#page-14-6)

NetBSD NetBSD ≥ 2.0[13](#page-14-8) FreeBSD FreeBSD ≥ 5.3

**Table 4.2: Examples of Operating System Support for Execution Prevention**

<span id="page-14-1"></span><sup>6</sup>[https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86\\_](https://archives.fedoraproject.org/pub/archive/fedora/linux/core/1/x86_64/os/RELEASE-NOTES.html)

<span id="page-14-4"></span><sup>9</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Enforce_non-executable_kernel_pages)

<span id="page-14-5"></span><sup>10</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Paging_based_non-executable_pages)

15 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-14-6"></span><sup>11</sup><https://source.android.com/security/#memory-management-security-enhancements>

<span id="page-14-3"></span><sup>8</sup>[https://www.redhat.com/f/pdf/rhel/WHP0006US\\_Execshield.pdf](https://www.redhat.com/f/pdf/rhel/WHP0006US_Execshield.pdf)

[Configuration\\_Options#Enforce\\_non-executable\\_kernel\\_pages](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Enforce_non-executable_kernel_pages)

[Configuration\\_Options#Paging\\_based\\_non-executable\\_pages](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Paging_based_non-executable_pages)

<span id="page-14-8"></span><sup>13</sup><http://www.netbsd.org/docs/kernel/non-exec.html>

Linux Linux kernel Linux kernel mainline ≥ 2.6.8 [\[17\]](#page-5-18)

Intel64 eXecute Disable (XD-bit), Page Table

ARMv8-A PEN privileged execute never, PAN privileged access never

PaX Patch for the Linux kernel, uses hardware

mission [\[18\]](#page-5-19) Exec Shield Patch for the Linux kernel, part of Fedora

prise Linux ≥ 3

grsecurity Patch for the Linux kernel, uses hardware

mission[9](#page-14-4)[10](#page-14-5)

flows, such as stack smashing attacks. This is done by adding a guard variable to functions with vulnerable objects. This includes functions that call alloca, and functions with buffers larger than 8 bytes. The guards are initialized when a function is entered and then checked when the function exits. If a guard check fails, an error message is printed and the program exits.

Like -fstack-protector except that all func-

Like -fstack-protector but includes additional functions to be protected – those that have local array definitions, or have references to local frame addresses.

Like -fstack-protector but only protects those functions which have the

Force the usage of stack protectors for all

Use a strong heuristic to apply stack pro-

tentially vulnerable to stack smashing.

This option determines whether the compiler generates code that detects some buffer overruns that overwrite the return address. This is a common technique for exploiting code that does not enforce

the stack protection feature. Use no\_protect\_stack to explicitly disable this feature. If both options are specified, the last option specified takes effect.

Stack Smashing Protection (SSP) mechanisms place pseudo-random values (*Stack Canaries* or *Stack Cookie*) on the stack before the saved base pointer and the saved return address as part of the function prologue and compare the value again before a function returns. SSP is enforced at compile-time. Due to performance reasons, the compiler has to decide which function has to be protected. If the compiler implementation makes the wrong decision and the concerned function is vulnerable, SSP fails. Further, information leaks enable an attacker to read the pseudo-random value and

-fstack-protector Emit extra code to check for buffer over-

tions are protected.

stack\_protect attribute.

tectors to functions. -fstack-protector Enable stack protectors for functions po-

buffer size restrictions.

-protect\_stack Use -protect\_stack to enable

functions.

integrate it to her exploit so that the buffer is overwritten with the correct value.

-fstack-protector-

-fstack-protector-

-fstack-protector-

-fstack-protector-

<span id="page-15-0"></span><sup>14</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.html#Instrumentation-Options)

<span id="page-15-3"></span><sup>17</sup>[http://www.keil.com/support/man/docs/armcc/armcc\\_chr1359124940593.htm](http://www.keil.com/support/man/docs/armcc/armcc_chr1359124940593.htm)

16 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-15-1"></span><sup>15</sup>[https://clang.llvm.org/docs/ClangCommandLineReference.html#](https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-fstack-protector)

**Compiler Option Description**

all

Clang[15](#page-15-1) -fstack-protector-

Intel C++ Compiler[16](#page-15-2) -fstack-security-

Keil ARM C/C++ Com-

[html#Instrumentation-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Instrumentation-Options.html#Instrumentation-Options)

[cmdoption-clang-fstack-protector](https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-fstack-protector)

piler[17](#page-15-3)

all

strong

check

<span id="page-15-2"></span><sup>16</sup><https://software.intel.com/en-us/node/523162>

strong

explicit

GNU Compiler Collection

(GCC)[14](#page-15-0)

this protection to all functions regardless

user-space programs and Kernel Address Space Layout Randomization (KASLR)[19](#page-16-2)

for the kernel itself.

-protect\_stack\_all The -protect\_stack\_all option adds

**Table 4.3: Examples of Stack Smashing Protection Compiler Support**

Address Space Layout Randomization (ASLR) obfuscates the address space layout of a process. Therewith the locations of various memory segments get randomized which makes it harder to predict the correct target address which is needed to perform a codereuse attack. ASLR requires high entropy to prevent brute-force de-randomization attacks and depends on the prevention of unintended Information Leak (Section [4.1.5.4\)](#page-13-1) that are used by dynamically constructed exploit payloads. To guarantee high entropy ASLR should be implemented on 64-bit architectures (or above). Additionally, ASLR requires position-independent executables (PIE) which allows to use a random base

ASLR is enforced by the operating system primarily but requires position-independent executables for binaries and position independent code for shared libraries generated

Linux Linux kernel Linux kernel mainline ≥ 3.14[18](#page-16-1). ASLR for

Android Android ≥ 4.1[23](#page-16-6)

NetBSD NetBSD ≥ 5.0[25](#page-16-8) FreeBSD FreeBSD as patch[26](#page-16-9)

**Table 4.4: Examples of ASLR Operating System Support**

<span id="page-16-2"></span><sup>19</sup>[http://selinuxproject.org/~jmorris/lss2013\\_slides/cook\\_kaslr.pdf](http://selinuxproject.org/~jmorris/lss2013_slides/cook_kaslr.pdf)

<span id="page-16-6"></span><sup>23</sup><https://source.android.com/security/enhancements/enhancements41>

<span id="page-16-5"></span><sup>22</sup>[https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity\\_and\\_PaX\\_](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Restrict_mprotect.28.29)

<span id="page-16-9"></span><sup>26</sup><https://hardenedbsd.org/content/freebsd-and-hardenedbsd-feature-comparisons>

17 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-16-4"></span><sup>21</sup>[http://www.redhat.com/f/pdf/rhel/WHP0006US\\_Execshield.pdf](http://www.redhat.com/f/pdf/rhel/WHP0006US_Execshield.pdf)

<span id="page-16-8"></span><sup>25</sup><https://netbsd.org/releases/formal-5/NetBSD-5.0.html>

PaX Patch for the Linux kernel[20](#page-16-3) Exec Shield Patch for the Linux kernel[21](#page-16-4) grsecurity Patch for Linux kernel[22](#page-16-5)

**Family Name Implementation**

BSD OpenBSD OpenBSD ≥ 4.4[24](#page-16-7)

<span id="page-16-0"></span>**4.1.6.3 Address Space Layout Randomization (ASLR)**

**System Level: Compiler, Operating System**

address for the main executable binary.

<span id="page-16-1"></span><sup>18</sup><https://lwn.net/Articles/569635/>

<span id="page-16-3"></span><sup>20</sup><https://pax.grsecurity.net/docs/aslr.txt>

[Configuration\\_Options#Restrict\\_mprotect.28.29](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Grsecurity_and_PaX_Configuration_Options#Restrict_mprotect.28.29)

<span id="page-16-7"></span><sup>24</sup><https://www.openbsd.org/plus44.html>

by the complier.

of their vulnerability.

-fPIC, but generated position independent code can be only linked into executables. Usually these options are used when -pie GCC option is used during linking. This is especially difficult to plumb into packaging in a safe way, since it requires the executable be built with -fPIE for any .o files that are linked at the end with -pie. There is some amount of performance loss, but only due to the -fPIE, which is already true for all the linked li-

position-independent code, suitable for dynamic linking and avoiding any limit on the size of the global offset table. This option makes a difference on AArch64, m68k, PowerPC and SPARC. Positionindependent code requires special support, and therefore works only on certain

ates position-independent code that will

There is support for -fropi and -frwpi in armclang. You can use these options to create bare-metal position independent executables. ) A bare-metal Position Independent Executable (PIE) is an executable that does not need to be executed at a specific address but can be executed

Read-Only Position-Independent (ROPI)

Read/Write Position-Independent (RWPI)

be linked into an executable.

ates position-independent code.

at any suitably aligned address.

-fpie, -fPIE These options are similar to -fpic and

braries (via their -fPIC).

-fPIC If supported for the target machine, emit

machines.

-fpic Determines whether the compiler gener-

-bare\_metal\_pie (Bare-metal PIE support is deprecated.

-fropi, -fno-ropi Enables or disables the generation of

code. -frwpi, -fno-rwpi Enables or disables the generation of

code.

**Compiler Option Description**

Clang[29](#page-17-2) -fpie, -fPIE See GCC.

-fPIC See GCC. Intel C++ Compiler[30](#page-17-3)[31](#page-17-4) -pie Determines whether the compiler gener-

<span id="page-17-0"></span><sup>27</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

<span id="page-17-5"></span><sup>32</sup>[http://www.keil.com/support/man/docs/armclang\\_dev/armclang\\_dev\\_](http://www.keil.com/support/man/docs/armclang_dev/armclang_dev_chr1405439371691.htm)

18 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-17-2"></span><span id="page-17-1"></span><sup>28</sup>[https://wiki.debian.org/Hardening#gcc\\_-pie\\_-fPIE](https://wiki.debian.org/Hardening#gcc_-pie_-fPIE) <sup>29</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

<span id="page-17-4"></span><span id="page-17-3"></span><sup>30</sup><https://software.intel.com/en-us/node/523278> <sup>31</sup><https://software.intel.com/en-us/node/523158>

GNU Compiler Collection

Keil ARM C/C++ Com-

[Code-Gen-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

[chr1405439371691.htm](http://www.keil.com/support/man/docs/armclang_dev/armclang_dev_chr1405439371691.htm)

piler[32](#page-17-5)

(GCC)[27](#page-17-0)[28](#page-17-1)

This option is only available when compiling C++ code. It turns on (or off, if using fvtable-verify=none) the security feature that verifies at run time, for every virtual call, that the vtable pointer through which the call is made is valid for the type of the object, and has not been corrupted or overwritten. If an invalid vtable pointer is detected at run time, an error is reported and execution of the program

This option causes run-time data structures to be built at program startup, which are used for verifying the vtable pointers. The options std and preinit control the timing of when these data structures are built. In both cases the data structures are built before execution reaches main. Using -fvtable-verify=std causes the data structures to be built after shared libraries have been loaded and initialized. fvtable-verify=preinit causes them to be built before shared libraries have been

If this option appears multiple times in the command line with different values specified, none takes highest priority over both std and preinit; preinit takes priority over std.

Base-to-derived cast to the wrong dynamic

**Table 4.5: Examples of ASLR Compiler Support**

Control-flow Integrity (CFI) is a current research topic. However, Clang includes an implementation of a number of Control-flow Integrity (CFI) schemes, which are designed to abort the program upon detecting certain forms of undefined behavior that can potentially allow attackers to subvert the program's control flow. These schemes have been optimized for performance, allowing developers to enable them in release builds. The CFI implementation in Clang has a performance overhead of ca. 1% and a binary

.

is immediately halted.

loaded and initialized.

Enables strict cast checks.

type.

<span id="page-18-2"></span><sup>34</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

19 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-18-0"></span>**4.1.6.4 Control-flow Integrity (CFI)**

size overhead of ca. 15% (only forward-edges)[33](#page-18-1)

Clang[35](#page-18-3) -fsanitize=cfi-

[Code-Gen-Options](https://gcc.gnu.org/onlinedocs/gcc-7.2.0/gcc/Code-Gen-Options.html#Code-Gen-Options)

cast-strict

-fsanitize=cfiderived-cast

<span id="page-18-1"></span><sup>33</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

<span id="page-18-3"></span><sup>35</sup><https://clang.llvm.org/docs/ControlFlowIntegrity.html>

**Compiler Option Description**

-fvtable-verify =[std|preinit|none]

**System Level: Compiler**

GNU Compiler Collection (GCC)[34](#page-18-2)

Cast from void\* or another unrelated type to

Non-virtual call via an object whose vptr is of

Virtual call via an object whose vptr is of the

Indirect call of a function with wrong dynamic

SafeStack is an instrumentation pass that protects programs against attacks based on stack buffer overflows, without introducing any measurable performance overhead. It works by separating the program stack into two distinct regions: the safe stack and the unsafe stack. The safe stack stores return addresses, register spills, and local variables that are always accessed in a safe way, while the unsafe stack stores everything else. This separation ensures that buffer overflows on the unsafe stack cannot be used to overwrite anything on the safe stack.

the wrong dynamic type.

the wrong dynamic type.

wrong dynamic type.

type.

-fsanitize=cfi Enable all the schemes.

**Table 4.6: Examples of CFI Compiler Support**

Code-Pointer Integrity (CPI) is a property of C/C++ programs that guarantees absence of control-flow hijack attacks by requiring integrity of all direct and indirect pointers to code. Code-Pointer Separation (CPS) is a simplified version of CPI that provides strong protection against such attacks in practice. SafeStack is a component of CPI/CPS, which can be used independently and protects against stack-based control-flow hi-

CPI/CPS/SafeStack can be automatically enforced for C/C++ programs through compile-time instrumentation with low performance overheads of 8.5% / 1.9% / 0.05% correspondingly. The SafeStack enforcement mechanism is now part of the Clang compiler, while CPI and CPS are available as research prototypes. For the current

**Table 4.7: Examples of CPI and CPS Compiler Support**

20 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-19-0"></span>**4.1.6.5 Code Pointer Integrity (CPI), Code Pointer Separation (CPS)**

-fsanitize=cfiunrelated-cast

-fsanitize=cfi-

-fsanitize=cfi-

-fsanitize=cfi-

**Compiler Option Description**

stack

Clang[36](#page-19-1)[37](#page-19-2) -fsanitize=safe-

<span id="page-19-1"></span><sup>36</sup><http://dslab.epfl.ch/proj/cpi/>

<span id="page-19-2"></span><sup>37</sup><https://clang.llvm.org/docs/SafeStack.html>

nvcall

vcall

icall

**System Level: Compiler**

status please see [\[19\]](#page-5-20).

jacks.

.

Select the function scope on which return address signing will be applied. Permissible values are none, which disables return address signing, non-leaf, which enables pointer signing for functions which are not leaf functions, and all, which enables pointer signing for all functions. The default value is none.

<span id="page-20-0"></span>**4.1.6.6 Pointer Authentication**

GNU Compiler Collection

(GCC)[41](#page-20-5)

<span id="page-20-1"></span>**4.1.7 Isolation**

[AArch64-Options](https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#AArch64-Options)

i.e. *how* isolation can be implemented.

<span id="page-20-3"></span><sup>39</sup><https://gcc.gnu.org/gcc-7/changes.html>

<span id="page-20-4"></span><sup>40</sup><https://lwn.net/Articles/719270/>

**System Level: Hardware, Compiler**

of hardware acceleration for the cryptographic primitives[40](#page-20-4)

scope

**Compiler Option Description**

-msign-return-address=

Pointer Authentication uses cryptographic functions to authenticate and verify pointers before dereferencing [\[11\]](#page-5-12). Pointers are replaced by a generated signature and cannot be dereferenced directly. This requires compiler and instruction set support. ARM recently introduces the Pointer Authentication extensions in ARMv8.3-A specification[38](#page-20-2). The GCC introduces basic support for pointer authentication in version 7[39](#page-20-3) for the *AArch64* target (ARMv8.3-A architecture). The overhead is negligible because

**Table 4.8: Examples of Pointer Authentication Compiler Support**

Isolating software components within a system is a common protection measure to protect other components from erroneous ones, either through unintentional programming errors, or intentional harm caused by an attacker taking over a corruptible component. While the protective measures detailed in section [4.1.2](#page-8-0) are a preventive measure, intended to impede an attacker from taking over a software component by exploiting programming errors, isolation intends to limit the influence an attacker might have to other software components *after* taking over a software component. As such, isolation is only an effective measure, if the architecture of the system is appropriately designed, dividing and isolating different functional aspects of the system accordingly. Note that this guide does not cover this architectural aspect of isolation, but the technical aspect,

The following sections describe two approaches to isolation: the isolation of multiple software components between each other, and the isolation of software components and the operating system itself. These two approaches are orthogonal – i.e. horizontal

<span id="page-20-5"></span><sup>41</sup>[https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#](https://gcc.gnu.org/onlinedocs/gcc-7.1.0/gcc/AArch64-Options.html#AArch64-Options)

21 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

<span id="page-20-2"></span><sup>38</sup><https://community.arm.com/processors/b/blog/posts/armv8-a-architecture-2016-additions>

isolation between applications and vertical isolation between applications and the OS

The oldest and most prevalent isolation mechanism is the concept of virtual memory, i.e. presenting each running software component of a system with its own virtual address space, which is mapped to the available physical memory by the operating system. The origins date back to the 1950s, with the original intention of hiding the fragmentation of physical memory, but offers the possibility of isolating software components. As each component operates in a virtual address space, it cannot access the memory of other components (unless explicitly allowed by the operating system). This feature requires hardware support, e.g. by a Memory Management Unit (MMU), but this support is nearly ubiquitous in most computer systems except very small micro-

An extension of this concept is that of *virtual machines* (or *virtualization*), whereby multiple virtual machines (VM) are emulated by a *hypervisor*. Each VM may run a complete operating system, depending on the degree of virtualization even in an unmodified state. The hypervisor controls the access of each VM to the physical hardware components, or even emulate certain components such as network interfaces. Similar to virtual memory, the virtualization requires dedicated hardware support to achieve an

Note that both approaches have limitations. The isolation provided by virtual memory or virtualization is only as strong as the operating system or hypervisor itself, as a malicious application might take control over the OS or hypervisor through a programming error (the measures described in section [4.1.10](#page-22-1) intend to minimize this attack surface). Similarly, a malicious application might use its access to other hardware components to circumvent the isolation, as some hardware components may have unrestricted access to the systems memory. "IOMMUs", a technique which presents hardware components with a virtual address space, can be used to counter this. Lastly, an attacker might use the volatile properties of physical memory itself to circumvent the isolation. For example, in [\[20\]](#page-6-0) the "rowhammer" attack is described, which is capable of flipping bits in memory locations usually inaccessible to an application. The attack uses prolonged reads to a memory location performed in quick succession, which in the case of "DRAM" memory will cause neighbouring memory cells to change state. This effect has been shown to be capable of raising the privileges of an application in Linux and Android (cf. [\[21\]](#page-6-1)) systems. System designers must consider using one or more mitigations to such attacks, for example, by using memory with error correction, or software

22 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

– and can be combined accordingly.

appropriate level of performance and security.

mitigations as shown in [\[22\]](#page-6-2).

<span id="page-21-0"></span>**4.1.8 Horizontal Isolation**

<span id="page-21-1"></span>**4.1.8.1 Virtual Memory**

controllers.

UNIX alike systems, which can be used to set up a an execution environment with a different root filesystem. As such, it only isolates the filesystem of the host from the container. If the container contains privileged processes, they can easily af-

Many solutions building upon the Linux Namespacing functionality exist, many allowing the setup of isolated containers. Resources of other containers or the host are not visible to the processes running inside these containers, unless assigned. This way, even privileged processes inside a container are not capable of affect-

proved security. For example, these containers (or called "jails" in this context) offer an isolated network, as well as restricting the capabilities of privileged processes inside (e.g. privileged processes cannot affect the rest of the system).

fect the system

ing the rest of the system.

<span id="page-22-0"></span>**4.1.9 OS-Level Virtualization**

user-space instance can be run side-by-side.

Linux Namespaces, LXC,

<span id="page-22-1"></span>**4.1.10 Vertical Isolation**

<span id="page-22-2"></span><sup>42</sup>https://linuxcontainers.org/

attack.

<span id="page-22-3"></span><sup>43</sup>https://www.freebsd.org/doc/handbook/jails.html

**OS Family Solution Description**

Docker, systemd-nspawn

A more lightweight form of virtualization, often called operating-system-level virtualization or *containerization*, is available in modern OS. Prominent examples are "LXC"[42](#page-22-2)

which is built on top of the Linux Kernel Namespacing functionality, or the "Jail"[43](#page-22-3) functionality provided by the FreeBSD operating system. These tools only virtualize certain resources of an operating system, for example, file system, the process tree, or the network stack. This way, the operating system creates a *container* with a tightly controlled access to system resources or other containers. In contrast to full virtualization, these containers cannot execute a different operating system, albeit a completely separate

UNIX chroot This is a system call available in many

FreeBSD Jails A solution similar to chroot, except for im-

**Table 4.9: Operating System Virtualization / Container Implementations**

Isolating the operating system from applications, often called *sandboxing* is an another important aspect of a protected runtime environment. The basic idea is to limit the capabilities of a process, i.e. restricting what a process can do[44](#page-22-4). The classic way to

<span id="page-22-4"></span><sup>44</sup>Not to be confused with "what a process does", as the behaviour of a process is changed by an

23 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

AUTOSAR FO R23-11

,

Processes on the Linux operating system can limit their set of allowed system calls in a very easy manner. The allowed subset is extremely strict, limiting the process to read, write, exit and sigreturn. Once activated, this Seccomp mode can-

A more recent version of the Seccomp mode, the seccomp filter mode, allows a much more fine-grained control. The concept is to allow a process to attach a small filter program, which will check each system call. This filter program must be a "Berkley Packet Filter" (BPF), a very restricted form of byte-code, which will be executed by the kernel before each system call. This filter can than examine each system call, for example, check which system call is made or what the parameters are set. The filter then returns a decision as to what the kernel should do. The system call can be allowed or blocked and if the call is blocked, several choices can be made as to how it is blocked. The filter may decide to immediately kill the process, to simply let the system call return an error, send a signal to the offending process or to notify a tracer attached to the program (such as a debugger). A notable property of these filters is, that they are inherited by the spawned child processes, which enables a setup of a filter before a potentially dan-

not be deactivated again.

gerous process is started.

system).

24 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview

This functionality limits the possibilities of all processes running on a system in incremental levels, which cannot be lowered once entered (until a reboot of the

do this is by dropping privileges as soon as they are not needed anymore, i.e. *privilege revocation*. For example, the ping command requires root privileges on UNIX systems to create a raw network socket, but will drop its privileges to a regular user after creating it. Ideally, a software component should drop (or never be given) any privileges it does not require, or drop them as soon as they are no longer required. As with the example of ping, any software component must then be structured with a setup phase, in which all advanced privileges are used and subsequently dropped. The following shows a few examples of operating system functionalities, which allow an application to drop

**OS Family Solution Description**

Linux Seccomp Mode 1 (Strict) [\[23\]](#page-6-3)

Linux Seccomp Mode 2 (Filter) [\[23\]](#page-6-3)

FreeBSD Securelevel [\[24,](#page-6-4) chapter 13]

capabilities or privileges.

system calls a process can execute. Certain system calls can be prohibited completely, others can be restricted in their functionality. For example, the open system call can be limited to only open a small set of system files, or the mprotect cannot set memory to be executable. Once the limitations are in place, the process cannot lift them again.

OpenBSD Pledge [\[25\]](#page-6-5) This functionality can be used to limit the

**Table 4.10: Sandboxing Mechanisms in Operating Systems**

25 of 25 Document ID 1077: AUTOSAR\_FO\_EXP\_SecurityOverview