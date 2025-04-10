**Document Title** Requirements on Runtime

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 083

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 106

Environment

**Document Change History**

• Added support for RTE Implementation Plug-ins:

[\[SRS\\_Rte\\_00300\]](#page-97-0) - [\[SRS\\_Rte\\_00317\]](#page-102-0)

• Editorial changes

• Added support for

• Added requirement: [\[SRS\\_Rte\\_00253\]](#page-76-0)

Document ID 083: AUTOSAR\_SRS\_RTE

ExtendedBufferAccess: [\[SRS\\_Rte\\_00254\]](#page-72-0), [\[SRS\\_Rte\\_00255\]](#page-72-1), [\[SRS\\_Rte\\_00256\]](#page-72-2), [\[SRS\\_Rte\\_00257\]](#page-73-0), [\[SRS\\_Rte\\_00258\]](#page-73-1), [\[SRS\\_Rte\\_00259\]](#page-74-0), [\[SRS\\_Rte\\_00260\]](#page-74-1)

• Added support for Extended

Serialization for Data Structures in SOME/IP with tag/length/value encoding (TLV): [\[SRS\\_Rte\\_00261\]](#page-77-0)

• Added support for concepts: **–** NVDataHandlingRTE: [\[SRS\\_Rte\\_00245\]](#page-40-0)

[\[SRS\\_Rte\\_00246\]](#page-25-0)

[\[SRS\\_Rte\\_00247\]](#page-75-0), [\[SRS\\_Rte\\_00248\]](#page-75-1), [\[SRS\\_Rte\\_00249\]](#page-76-1), [\[SRS\\_Rte\\_00250\]](#page-76-2), [\[SRS\\_Rte\\_00251\]](#page-26-0)

• Added requirement: [\[SRS\\_Rte\\_00252\]](#page-57-0)

• Removed requirement: [SRS\_Rte\_00125]

• Added support for concepts:

[\[SRS\\_Rte\\_00236\]](#page-36-0) **–** Refined Scheduling of

[\[SRS\\_Rte\\_00238\]](#page-71-0)

[\[SRS\\_Rte\\_00241\]](#page-40-1), [\[SRS\\_Rte\\_00242\]](#page-94-0), [\[SRS\\_Rte\\_00243\]](#page-46-0)

AUTOSAR ECUs: [\[SRS\\_Rte\\_00244\]](#page-71-1)

• Added requirements: [\[SRS\\_Rte\\_00239\]](#page-81-0), [\[SRS\\_Rte\\_00240\]](#page-81-1) • Changed requirements: [\[SRS\\_Rte\\_00084\]](#page-88-0)

• Changed requirements: [\[SRS\\_Rte\\_00155\]](#page-92-0), [\[SRS\\_Rte\\_00154\]](#page-46-1) • Added requirements: [\[SRS\\_Rte\\_00234\]](#page-61-0), [\[SRS\\_Rte\\_00235\]](#page-53-0)

**–** Enhance Port Compatibility:

**–** Enhanced BSW Allocation:

**–** Rapid Prototyping Support for

Document ID 083: AUTOSAR\_SRS\_RTE

Runnables: [\[SRS\\_Rte\\_00237\]](#page-36-1) **–** Provide Activating RTE Event:

**–** EfficientCOMforLargeData:

**–** SenderReceiverSerialization:

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2 of 106

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

• Changed requirements: [\[SRS\\_Rte\\_00210\]](#page-22-0), [\[SRS\\_Rte\\_00020\]](#page-19-0)

• Added support for concepts: **–** AUTOSAR Scheduler harmonization

**–** Triggered Event

Calibration

Definitions

Enhancement

**–** DLT Concept

**–** Error Handling

• Legal disclaimer revised

• Changed requirement: [\[SRS\\_Rte\\_00005\]](#page-77-1) • Removed requirement: [SRS\_Rte\_00044]

• Legal disclaimer revised

extended

— AUTOSAR CONFIDENTIAL —

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

Document ID 083: AUTOSAR\_SRS\_RTE

**–** VMM AMM Concept

**–** RTE API enhancement

**–** Enhance Measurement and

**–** Avoidance of duplicated Type

**–** Integrity and Scaling at ports

**–** Implicit Communication

**–** A2L Generation Support **–** Support of large data types

**–** Memory related Concepts **–** Build System Enhancement **–** Multi Core Architectures **–** Memory Partitioning

**–** Fixed Data Exchange **–** Variant Handling **–** Time Determinism

2011-04-15 4.0.2

2009-12-18 4.0.1

2009-02-04 3.1.2

2008-08-13 3.1.1

2007-12-21 3.0.1

3 of 106

2.1.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Added requirements: [\[SRS\\_Rte\\_00153\]](#page-46-2), [\[SRS\\_Rte\\_00154\]](#page-46-1), [\[SRS\\_Rte\\_00155\]](#page-92-0), [\[SRS\\_Rte\\_00156\]](#page-47-0), [\[SRS\\_Rte\\_00157\]](#page-48-0), [\[SRS\\_Rte\\_00158\]](#page-48-1), [\[SRS\\_Rte\\_00159\]](#page-48-2), [\[SRS\\_Rte\\_00160\]](#page-29-0), [\[SRS\\_Rte\\_00161\]](#page-30-0) • Changed requirement: [\[SRS\\_Rte\\_00151\]](#page-66-0) • Legal disclaimer revised

• Added requirement: [\[SRS\\_Rte\\_00152\]](#page-37-0) • Changed requirements: [\[SRS\\_Rte\\_00133\]](#page-33-0), [\[SRS\\_Rte\\_00013\]](#page-27-0), [\[SRS\\_Rte\\_00077\]](#page-28-0), [\[SRS\\_Rte\\_00075\]](#page-83-0) • Removed requirement: [SRS\_Rte\_00136]

• Initial release

— AUTOSAR CONFIDENTIAL —

• Date format changed to dd-mm-yyyy

Document ID 083: AUTOSAR\_SRS\_RTE

2006-11-28 2.1

2006-05-16 2.0

2005-05-31 1.0

4 of 106

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

5 of 106

writing from the publisher.

[1 Scope of this document](#page-13-0) 14

[2 Functional Overview](#page-15-0) 16

[3 Requirements Tracing](#page-16-0) 17

[4 Requirements on RTE](#page-19-1) 20

[4.1 Functional Requirements](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.1.1 Interaction with AUTOSAR OS](#page-19-3) . . . . . . . . . . . . . . . . . 20 [\[SRS\\_Rte\\_00020\] Access to OS](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [\[SRS\\_Rte\\_00099\] Decoupling of interrupts](#page-19-4) . . . . . . . . . . . . . 20 [\[SRS\\_Rte\\_00036\] Assignment to OS Applications](#page-20-0) . . . . . . . . . 21 [\[SRS\\_Rte\\_00049\] Construction of task bodies](#page-20-1) . . . . . . . . . . . 21 [\[SRS\\_Rte\\_00193\] Support for Runnable Entity execution chaining](#page-22-1) 23 [\[SRS\\_Rte\\_00210\] Support for inter OS application communication](#page-22-0) 23 [4.1.2 Interaction with AUTOSAR COM](#page-23-0) . . . . . . . . . . . . . . . . 24 [\[SRS\\_Rte\\_00068\] Signal initial values](#page-23-1) . . . . . . . . . . . . . . . . 24 [\[SRS\\_Rte\\_00069\] Communication timeouts](#page-23-2) . . . . . . . . . . . . . 24 [\[SRS\\_Rte\\_00073\] Atomic transport of Data Elements](#page-23-3) . . . . . . . 24 [\[SRS\\_Rte\\_00082\] Standardized communication protocol](#page-24-0) . . . . . 25 [\[SRS\\_Rte\\_00091\] Inter-ECU Marshalling](#page-24-1) . . . . . . . . . . . . . . 25

[\[SRS\\_Rte\\_00181\] Conversion between internal and network data](#page-25-1)

[\[SRS\\_Rte\\_00012\] Multiple instantiated AUTOSAR software com-](#page-27-1)

[\[SRS\\_Rte\\_00017\] Rejection of inconsistent component implemen-](#page-28-1)

[\[SRS\\_Rte\\_00046\] Support for "Executable Entity runs inside" Ex-](#page-31-0)

— AUTOSAR CONFIDENTIAL —

[\[SRS\\_Rte\\_00142\] Support for InterRunnableVariables](#page-32-0) . . . . . . . 33

[\[SRS\\_Rte\\_00246\] Support of Efficient COM for large data](#page-25-0) . . . . . 26 [\[SRS\\_Rte\\_00251\] Array based signal group handling with Com](#page-26-0) . . 27 [4.1.3 Interaction with Application Software Components](#page-26-1) . . . . . . 27 [\[SRS\\_Rte\\_00011\] Support for multiple Application Software Com-](#page-26-2)

[\[SRS\\_Rte\\_00013\] Per-instance memory](#page-27-0) . . . . . . . . . . . . . . . 28 [\[SRS\\_Rte\\_00077\] Instantiation of per-instance memory](#page-28-0) . . . . . . 29

[\[SRS\\_Rte\\_00134\] Runnable Entity categories supported by the RTE](#page-28-2) 30 [\[SRS\\_Rte\\_00072\] Activation of Runnable Entities](#page-29-1) . . . . . . . . . . 30 [\[SRS\\_Rte\\_00160\] Debounced start of Runnable Entities](#page-29-0) . . . . . . 30 [\[SRS\\_Rte\\_00161\] Activation offset of Runnable Entities](#page-30-0) . . . . . . 31 [\[SRS\\_Rte\\_00031\] Multiple Runnable Entities](#page-30-1) . . . . . . . . . . . . 31 [\[SRS\\_Rte\\_00032\] Data consistency mechanisms](#page-30-2) . . . . . . . . . . 31

[types](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[ponent instances.](#page-26-2) . . . . . . . . . . . . . . . . . . . . 27

[ponents delivered as binary code shall share code](#page-27-1) . 28

[tations](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[clusive Areas](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32

Document ID 083: AUTOSAR\_SRS\_RTE

[1.1 Document Conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

6 of 106

[\[SRS\\_Rte\\_00033\] Serialized execution of Server Runnable Entities](#page-32-1) 33 [\[SRS\\_Rte\\_00133\] Concurrent invocation of Runnable Entities](#page-33-0) . . . 34 [\[SRS\\_Rte\\_00143\] Mode Switches](#page-33-1) . . . . . . . . . . . . . . . . . . 35 [\[SRS\\_Rte\\_00176\] Sharing of NVRAM data](#page-34-0) . . . . . . . . . . . . . 35 [\[SRS\\_Rte\\_00180\] DataSemantics range check during runtime](#page-34-1) . . 35 [\[SRS\\_Rte\\_00182\] Self Scaling Signals at Port Interfaces](#page-35-0) . . . . . 36 [\[SRS\\_Rte\\_00236\] Support for ModeInterfaceMapping](#page-36-0) . . . . . . . 37 [\[SRS\\_Rte\\_00237\] Time recurrent activation of Runnable Entities](#page-36-1) . 37 [4.1.4 Interaction with Basic Software Components](#page-37-1) . . . . . . . . . 38 [\[SRS\\_Rte\\_00152\] Support for port-defined argument values](#page-37-0) . . . 38 [\[SRS\\_Rte\\_00022\] Interaction with call-backs](#page-37-2) . . . . . . . . . . . . 38 [\[SRS\\_Rte\\_00062\] Local access to basic software components](#page-37-3) . . 38

[\[SRS\\_Rte\\_00169\] Map code and memory allocated by the RTE to](#page-38-0)

[\[SRS\\_Rte\\_00233\] Generation of the Basic Software Module De-](#page-39-2)

[\[SRS\\_Rte\\_00241\] Support for Local or Remote Handling of BSW](#page-40-1)

[\[SRS\\_Rte\\_00170\] Provide used memory sections description](#page-38-1) . . . 40 [\[SRS\\_Rte\\_00177\] Support of NvBlockComponentType](#page-39-0) . . . . . . . 40 [\[SRS\\_Rte\\_00228\] Fan-out NvBlock callback function](#page-39-1) . . . . . . . . 40

[\[SRS\\_Rte\\_00245\] Support of Writing Strategies for NV data](#page-40-0) . . . . 41 [4.1.5 Generation of the BSW Scheduler](#page-41-0) . . . . . . . . . . . . . . . 42 [\[SRS\\_Rte\\_00211\] Cyclic time based scheduling of BSW Schedu-](#page-41-1)

[\[SRS\\_Rte\\_00212\] Activation Offset of BSW Schedulable Entities](#page-41-2) . 42 [\[SRS\\_Rte\\_00213\] Mode Switches for BSW Modules](#page-41-3) . . . . . . . . 42

[\[SRS\\_Rte\\_00215\] API for Mode switch notification to the SchM](#page-42-0) . . 43

[\[SRS\\_Rte\\_00214\] Common Mode handling for Basic SW and Ap-](#page-41-4)

[\[SRS\\_Rte\\_00216\] Triggering of BSW Schedulable Entities by oc-](#page-42-1)

[\[SRS\\_Rte\\_00230\] Triggering of BSW Schedulable Entities by oc-](#page-43-0)

[\[SRS\\_Rte\\_00217\] Synchronized activation of Runnable Entities](#page-43-1)

[\[SRS\\_Rte\\_00218\] API for Triggering BSW modules by Triggered](#page-43-2)

[\[SRS\\_Rte\\_00219\] Support for interlaced execution sequences of](#page-44-0)

[\[SRS\\_Rte\\_00222\] Support shared exclusive areas in BSW Service](#page-45-0)

— AUTOSAR CONFIDENTIAL —

7 of 106

[\[SRS\\_Rte\\_00220\] ECU life cycle dependent scheduling](#page-44-1) . . . . . . 45 [\[SRS\\_Rte\\_00221\] Support for "BSW integration" builds](#page-44-2) . . . . . . 46

[\[SRS\\_Rte\\_00229\] Support for Variant Handling of BSW Modules](#page-45-1) . 46

[memory sections](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39

[scription](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . 40

[Service Calls on Partitioned Systems](#page-40-1) . . . . . . . . . 41

[lable Entities](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42

[plication SW](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . 43

[currence of External Trigger](#page-42-1) . . . . . . . . . . . . . . 43

[currence of Internal Trigger](#page-43-0) . . . . . . . . . . . . . . 44

[and BSW Schedulable Entities](#page-43-1) . . . . . . . . . . . . 44

[Events](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[Runnable Entities and BSW Schedulable Entities](#page-44-0) . . 45

[Modules and the corresponding Service Component](#page-45-0) 46

Document ID 083: AUTOSAR\_SRS\_RTE

[\[SRS\\_Rte\\_00243\] Support for inter-partition communication of](#page-46-0)

[4.1.6 Support for Measurement and Calibration](#page-46-3) . . . . . . . . . . . 47 [\[SRS\\_Rte\\_00153\] Support for Measurement](#page-46-2) . . . . . . . . . . . . 47 [\[SRS\\_Rte\\_00154\] Support for Calibration](#page-46-1) . . . . . . . . . . . . . . 47

[\[SRS\\_Rte\\_00156\] Support for different calibration data emulation](#page-47-0)

[\[SRS\\_Rte\\_00144\] RTE shall support the notification of mode](#page-54-0)

[\[SRS\\_Rte\\_00164\] Ensure a unique naming of generated types vis-](#page-55-1)

[\[SRS\\_Rte\\_00166\] Use the AUTOSAR Standard Types in the global](#page-56-1)

[\[SRS\\_Rte\\_00167\] Encapsulate a Software Component local name](#page-56-2)

— AUTOSAR CONFIDENTIAL —

8 of 106

[\[SRS\\_Rte\\_00018\] Rejection of invalid configurations](#page-54-1) . . . . . . . . 55 [\[SRS\\_Rte\\_00055\] RTE use of global namespace](#page-55-0) . . . . . . . . . . 56

[\[SRS\\_Rte\\_00165\] Suppress identical "C" type re-definitions](#page-56-0) . . . . 57

[\[SRS\\_Rte\\_00252\] Encapsulate a BSW Module local name space](#page-57-0) . 58 [\[SRS\\_Rte\\_00126\] C language support](#page-57-1) . . . . . . . . . . . . . . . . 58 [\[SRS\\_Rte\\_00138\] C++ language support](#page-57-2) . . . . . . . . . . . . . . 58 [\[SRS\\_Rte\\_00051\] RTE API mapping](#page-58-0) . . . . . . . . . . . . . . . . . 59 [\[SRS\\_Rte\\_00048\] RTE Generator input](#page-58-1) . . . . . . . . . . . . . . . 59 [\[SRS\\_Rte\\_00023\] RTE Overheads](#page-59-0) . . . . . . . . . . . . . . . . . . 60 [\[SRS\\_Rte\\_00024\] Source-code AUTOSAR software components](#page-59-1) . 60 [\[SRS\\_Rte\\_00140\] Binary-code AUTOSAR software components](#page-60-0) . 61 [\[SRS\\_Rte\\_00083\] Optimization for source-code components](#page-60-1) . . . 61 [\[SRS\\_Rte\\_00027\] VFB to RTE mapping shall be semantic preserving](#page-60-2) 61 [\[SRS\\_Rte\\_00190\] Support for variable-length Data Types](#page-61-1) . . . . . 62

[\[SRS\\_Rte\\_00157\] Support for calibration parameters in NVRAM](#page-48-0) . 49 [\[SRS\\_Rte\\_00158\] Support separation of calibration parameters](#page-48-1) . . 49 [\[SRS\\_Rte\\_00159\] Sharing of calibration parameters](#page-48-2) . . . . . . . . 49 [\[SRS\\_Rte\\_00189\] A2L Generation Support](#page-49-0) . . . . . . . . . . . . . 50 [4.1.7 General Requirements](#page-49-1) . . . . . . . . . . . . . . . . . . . . . 50 [\[SRS\\_Rte\\_00021\] Per-ECU RTE customization](#page-49-2) . . . . . . . . . . . 50 [\[SRS\\_Rte\\_00065\] Deterministic generation](#page-50-0) . . . . . . . . . . . . . 51 [\[SRS\\_Rte\\_00028\] "1:n" Sender-receiver communication](#page-50-1) . . . . . . 51 [\[SRS\\_Rte\\_00131\] "n:1" Sender-receiver communication](#page-50-2) . . . . . . 52 [\[SRS\\_Rte\\_00029\] "n:1" Client-server communication](#page-51-0) . . . . . . . . 52 [\[SRS\\_Rte\\_00079\] Single asynchronous client-server interaction](#page-51-1) . 52 [\[SRS\\_Rte\\_00080\] Multiple requests of servers](#page-52-0) . . . . . . . . . . . 53 [\[SRS\\_Rte\\_00162\] "1:n" External Trigger communication](#page-52-1) . . . . . . 53 [\[SRS\\_Rte\\_00163\] Support for InterRunnableTriggering](#page-53-1) . . . . . . 54 [\[SRS\\_Rte\\_00235\] Support queued triggers](#page-53-0) . . . . . . . . . . . . . 54 [\[SRS\\_Rte\\_00025\] Static communication](#page-53-2) . . . . . . . . . . . . . . . 54

[BSW modules](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47

[methods](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48

[switches via AUTOSAR interfaces](#page-54-0) . . . . . . . . . . 55

[ible in the global namespace](#page-55-1) . . . . . . . . . . . . . 56

[an AUTOSAR Standard Type](#page-56-1) . . . . . . . . . . . . . 57

[space](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 57

Document ID 083: AUTOSAR\_SRS\_RTE

[namespace if the AUTOSAR data type is mapped to](#page-56-1)

[\[SRS\\_Rte\\_00234\] Support for Record Type sub-setting](#page-61-0) . . . . . . 62 [\[SRS\\_Rte\\_00098\] Explicit Sending](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [\[SRS\\_Rte\\_00129\] Implicit Sending](#page-62-1) . . . . . . . . . . . . . . . . . . 63 [\[SRS\\_Rte\\_00128\] Implicit Reception](#page-63-0) . . . . . . . . . . . . . . . . . 64 [\[SRS\\_Rte\\_00141\] Explicit Reception](#page-63-1) . . . . . . . . . . . . . . . . . 64 [\[SRS\\_Rte\\_00092\] Implementation of VFB model "waitpoints"](#page-64-0) . . . 65 [\[SRS\\_Rte\\_00145\] Compatibility mode](#page-64-1) . . . . . . . . . . . . . . . . 65 [\[SRS\\_Rte\\_00146\] Vendor mode](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [\[SRS\\_Rte\\_00148\] Support "Specification of Memory Mapping"](#page-65-1) . . 66 [\[SRS\\_Rte\\_00149\] Support "Specification of Compiler Abstraction"](#page-65-2) 66 [\[SRS\\_Rte\\_00150\] Support "Specification of Platform Types"](#page-66-1) . . . . 67

[\[SRS\\_Rte\\_00151\] Support RTE relevant requirements of the "Gen-](#page-66-0)

[\[SRS\\_Rte\\_00204\] Support the selection / de-selection of SWC pro-](#page-69-1)

[\[SRS\\_Rte\\_00207\] Support N to M communication patterns while](#page-70-0)

[\[SRS\\_Rte\\_00231\] Support native interface between Rte and Com](#page-70-1)

[\[SRS\\_Rte\\_00238\] Allow enabling of RTE-Feature to get the acti-](#page-71-0)

[\[SRS\\_Rte\\_00247\] The Rte shall execute transformer chains for](#page-75-0)

[\[SRS\\_Rte\\_00248\] The Rte shall provide the buffer for the data](#page-75-1)

[\[SRS\\_Rte\\_00249\] The Rte shall provide transformation errors to](#page-76-1)

— AUTOSAR CONFIDENTIAL —

9 of 106

[\[SRS\\_Rte\\_00206\] Support the selection of a signal provider](#page-69-2) . . . . 70

[\[SRS\\_Rte\\_00232\] Synchronization of runnable entities](#page-70-2) . . . . . . . 72

[\[SRS\\_Rte\\_00244\] Support for bypass](#page-71-1) . . . . . . . . . . . . . . . . 72 [\[SRS\\_Rte\\_00254\] Selectable RP Preparation](#page-72-0) . . . . . . . . . . . . 73 [\[SRS\\_Rte\\_00255\] RP Memory Interface](#page-72-1) . . . . . . . . . . . . . . . 73 [\[SRS\\_Rte\\_00256\] Conditional Bypass](#page-72-2) . . . . . . . . . . . . . . . . 74 [\[SRS\\_Rte\\_00257\] RunnableEntity Bypass](#page-73-0) . . . . . . . . . . . . . . 74 [\[SRS\\_Rte\\_00258\] RTE Generated Service Points](#page-73-1) . . . . . . . . . 74 [\[SRS\\_Rte\\_00259\] Manually Inserted Service Points](#page-74-0) . . . . . . . . 75 [\[SRS\\_Rte\\_00260\] RP Interface Documentation](#page-74-1) . . . . . . . . . . . 75

[\[SRS\\_Rte\\_00171\] Support for fixed and constant data](#page-66-2) . . . . . . . 67 [\[SRS\\_Rte\\_00178\] Data consistency of NvBlockComponentType](#page-67-0) . 68 [\[SRS\\_Rte\\_00179\] Support of Update Flag for Data Reception](#page-67-1) . . . 68 [\[SRS\\_Rte\\_00184\] RTE Status "Never Received"](#page-67-2) . . . . . . . . . . 69 [\[SRS\\_Rte\\_00191\] Support for Variant Handling](#page-68-0) . . . . . . . . . . . 69 [\[SRS\\_Rte\\_00201\] Contract Phase with Variant Handling support](#page-68-1) . 69 [\[SRS\\_Rte\\_00202\] Support for array size variants](#page-69-0) . . . . . . . . . . 70

[eral Requirements on Basic Software Modules"](#page-66-0) . . . 67

[totypes](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[cations](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[for Strings and uint8 arrays](#page-70-1) . . . . . . . . . . . . . . 71

[vating Event of Executable Entity](#page-71-0) . . . . . . . . . . . 72

[SWC communication](#page-75-0) . . . . . . . . . . . . . . . . . . 76

[transformation](#page-75-1) . . . . . . . . . . . . . . . . . . . . . 76

[the SWCs](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . 77

Document ID 083: AUTOSAR\_SRS\_RTE

[unresolved variations are affecting these communi-](#page-70-0)

[\[SRS\\_Rte\\_00253\] The RTE shall execute data transformation for](#page-76-0)

[\[SRS\\_Rte\\_00250\] The Rte shall provide size indications of variable](#page-76-2)

[\[SRS\\_Rte\\_00239\] Support rule-based initialization of composite](#page-81-0)

[\[SRS\\_Rte\\_00059\] RTE API shall pass "in" primitive data types by](#page-82-1)

[\[SRS\\_Rte\\_00060\] RTE API shall pass "in" composite data types](#page-82-2)

[\[SRS\\_Rte\\_00147\] Support for communication infrastructure time-](#page-87-0)

[\[SRS\\_Rte\\_00123\] The RTE shall forward application level errors](#page-89-0)

[\[SRS\\_Rte\\_00124\] API for application level errors during Client](#page-89-1)

— AUTOSAR CONFIDENTIAL —

10 of 106

[\[SRS\\_Rte\\_00089\] Independent access to interface elements](#page-90-0) . . . 91

[\[SRS\\_Rte\\_00078\] Support for Data Element Invalidation](#page-87-1) . . . . . . 88 [\[SRS\\_Rte\\_00122\] Support for Transmission Acknowledgement](#page-88-1) . . 89 [\[SRS\\_Rte\\_00094\] Communication and Resource Errors](#page-88-2) . . . . . . 89 [\[SRS\\_Rte\\_00084\] Support infrastructural errors](#page-88-0) . . . . . . . . . . . 89

[\[SRS\\_Rte\\_00061\] "in/out" and "out" parameters](#page-83-1) . . . . . . . . . . 84 [\[SRS\\_Rte\\_00115\] API for data consistency mechanism](#page-83-2) . . . . . . 84 [\[SRS\\_Rte\\_00075\] API for accessing per-instance memory](#page-83-0) . . . . 84 [\[SRS\\_Rte\\_00107\] Support for INFORMATION\\_TYPE attribute](#page-84-0) . . 85 [\[SRS\\_Rte\\_00108\] Support for INIT\\_VALUE attribute](#page-84-1) . . . . . . . . 85 [\[SRS\\_Rte\\_00109\] Support for RECEIVE\\_MODE attribute](#page-85-0) . . . . . 86 [\[SRS\\_Rte\\_00110\] Support for BUFFERING attribute](#page-85-1) . . . . . . . . 86 [\[SRS\\_Rte\\_00111\] Support for CLIENT\\_MODE attribute](#page-86-0) . . . . . . 87 [\[SRS\\_Rte\\_00121\] Support for FILTER attribute](#page-86-1) . . . . . . . . . . . 87

[\[SRS\\_Rte\\_00240\] Support of init runnables for initialization purposes](#page-81-1) 82 [4.1.10 API](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [\[SRS\\_Rte\\_00100\] Compiler independent API](#page-81-3) . . . . . . . . . . . . 82 [\[SRS\\_Rte\\_00168\] Typing of RTE API.](#page-82-0) . . . . . . . . . . . . . . . . 83

[DataPrototypes and compound primitive DataProto-](#page-81-0)

[types](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82

[value](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 83

[by reference](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . 84

[out notification](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88

[from server to client](#page-89-0) . . . . . . . . . . . . . . . . . . 90

[Server communication](#page-89-1) . . . . . . . . . . . . . . . . . 90

Document ID 083: AUTOSAR\_SRS\_RTE

[\[SRS\\_Rte\\_00261\] The RTE shall support optional struct members.](#page-77-0) 78 [4.1.8 VFB Tracing](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [\[SRS\\_Rte\\_00005\] The RTE generator shall support "trace" builds](#page-77-1) 78 [\[SRS\\_Rte\\_00045\] Standardized VFB tracing interface](#page-77-3) . . . . . . . 79 [\[SRS\\_Rte\\_00008\] VFB tracing configuration](#page-78-0) . . . . . . . . . . . . . 79 [\[SRS\\_Rte\\_00192\] Support multiple trace clients](#page-78-1) . . . . . . . . . . 79 [\[SRS\\_Rte\\_00003\] Tracing of sender-receiver communication](#page-79-0) . . . 80 [\[SRS\\_Rte\\_00004\] Tracing of client-server communication](#page-79-1) . . . . . 80 [4.1.9 Application Software Component Initialization and Finalization](#page-79-2) 80 [\[SRS\\_Rte\\_00052\] Initialization and finalization of components](#page-79-3) . . . 80 [\[SRS\\_Rte\\_00070\] Invocation order of Runnable Entities](#page-80-0) . . . . . . 81

[SWC/BSW communication within one ECU](#page-76-0) . . . . . 77

[size arrays to SWCs](#page-76-2) . . . . . . . . . . . . . . . . . . 77

[\[SRS\\_Rte\\_00137\] API for mismatched ports](#page-90-1) . . . . . . . . . . . . 91 [\[SRS\\_Rte\\_00139\] Support for unconnected ports](#page-91-0) . . . . . . . . . . 92 [\[SRS\\_Rte\\_00200\] Support of unconnected R-Ports](#page-91-1) . . . . . . . . . 92 [\[SRS\\_Rte\\_00155\] API to access calibration parameters](#page-92-0) . . . . . . 93 [\[SRS\\_Rte\\_00183\] RTE Read API returning the dataElement value](#page-92-1) 93 [\[SRS\\_Rte\\_00185\] RTE API with Rte\\_IFeedback](#page-93-0) . . . . . . . . . . 94 [\[SRS\\_Rte\\_00203\] API to read system constant](#page-93-1) . . . . . . . . . . . 94 [\[SRS\\_Rte\\_00242\] Support for Cross-Core Exclusive Areas](#page-94-0) . . . . 95 [4.1.11 C/C++ API](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [\[SRS\\_Rte\\_00087\] Software Module Header File generation](#page-94-2) . . . . 95 [4.1.12 Initialization and Finalization Operation](#page-95-0) . . . . . . . . . . . . 96 [\[SRS\\_Rte\\_00116\] RTE Initialization and finalization](#page-95-1) . . . . . . . . 96 [4.1.13 Partition Restarting and Termination](#page-95-2) . . . . . . . . . . . . . . 96 [\[SRS\\_Rte\\_00195\] No activation of Runnable Entities in terminated](#page-95-3)

[or restarting partitions](#page-95-3) . . . . . . . . . . . . . . . . . 96

[munication](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . 98

[munication](#page-97-3) . . . . . . . . . . . . . . . . . . . . . . . 98

[stantiation](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . 99

[tion Plug-Ins](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . 101

[communication](#page-100-1) . . . . . . . . . . . . . . . . . . . . . 101

[partition communication](#page-100-2) . . . . . . . . . . . . . . . . 101

[in client server communication](#page-102-1) . . . . . . . . . . . . 103

[in trigger communication](#page-102-0) . . . . . . . . . . . . . . . . 103

[properties](#page-102-2) . . . . . . . . . . . . . . . . . . . . . . . . 103

Document ID 083: AUTOSAR\_SRS\_RTE

[\[SRS\\_Rte\\_00196\] Inter-partition communication consistency](#page-95-4) . . . 96 [\[SRS\\_Rte\\_00223\] Callout for partition termination notification](#page-96-0) . . . 97 [\[SRS\\_Rte\\_00224\] Callout for partition restart request](#page-96-1) . . . . . . . 97 [4.1.14 Fault Operation](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [4.1.15 RTE Implementation Plug-Ins](#page-97-2) . . . . . . . . . . . . . . . . . . 98 [\[SRS\\_Rte\\_00300\] RTE Implementation Plug-Ins for explicit com-](#page-97-0)

[\[SRS\\_Rte\\_00301\] RTE Implementation Plug-Ins for implicit com-](#page-97-3)

[\[SRS\\_Rte\\_00303\] RTE Implementation Plug-Ins for global copy in-](#page-98-1)

[\[SRS\\_Rte\\_00306\] Standardized interfaces for RTE Implementa-](#page-100-0)

[\[SRS\\_Rte\\_00307\] RTE Implementation Plug-Ins for cross core](#page-100-1)

[\[SRS\\_Rte\\_00309\] RTE Implementation Plug-Ins for cross safety](#page-100-2)

[\[SRS\\_Rte\\_00312\] RTE Implementation Plug-Ins for transformers](#page-102-1)

[\[SRS\\_Rte\\_00317\] RTE Implementation Plug-Ins for transformers](#page-102-0)

[\[SRS\\_Rte\\_00313\] Description of RTE Implementation Plug-in](#page-102-2)

— AUTOSAR CONFIDENTIAL —

11 of 106

[\[SRS\\_Rte\\_00314\] Avoid nesting of critical sections](#page-103-0) . . . . . . . . . 104 [\[SRS\\_Rte\\_00315\] Protection of mode machine instance access](#page-103-1) . 104

[\[SRS\\_Rte\\_00310\] Shared mode queue](#page-101-0) . . . . . . . . . . . . . . . 102 [\[SRS\\_Rte\\_00311\] Core synchronous transitions for mode switches](#page-101-1) 102

[\[SRS\\_Rte\\_00302\] RTE Implementation Plug-Ins for exclusive areas](#page-98-0) 99

[\[SRS\\_Rte\\_00304\] Multiple RTE Plug-Ins](#page-99-0) . . . . . . . . . . . . . . . 100 [\[SRS\\_Rte\\_00305\] Graduated validation strategy](#page-99-1) . . . . . . . . . . 100

[\[SRS\\_Rte\\_00316\] RTE Implementation Plug-Ins for compatibility](#page-103-2)

[4.2 Non-Functional Requirements](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . 105 [4.2.1 General Requirements](#page-104-1) . . . . . . . . . . . . . . . . . . . . . 105 [\[SRS\\_Rte\\_00064\] AUTOSAR methodology](#page-104-2) . . . . . . . . . . . . . 105 [\[SRS\\_Rte\\_00019\] RTE is the communication infrastructure](#page-104-3) . . . . 105

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

12 of 106

[mode](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 104

**References**

<span id="page-12-0"></span>[1] Standardization Template

<span id="page-12-2"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-12-3"></span>[4] Software Component Template

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-12-4"></span>[5] Basic Software Module Description Template

<span id="page-12-5"></span>[6] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_CompilerAbstraction

<span id="page-12-9"></span>[10] General Requirements on Basic Software Modules

<span id="page-12-7"></span>[8] Specification of Compiler Abstraction

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_SRS\_BSWGeneral

13 of 106

<span id="page-12-10"></span>[11] Specification of Diagnostic Log and Trace

AUTOSAR\_SWS\_DiagnosticLogAndTrace

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-12-6"></span>[7] Specification of Memory Mapping

<span id="page-12-8"></span>[9] Specification of Platform Types

<span id="page-12-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-13-0"></span>**1 Scope of this document**

of the AUTOSAR Run-time environment.

14 of 106

sure that at least one feasible implementations is possible.

The goal of AUTOSAR and of this document is to define the requirements and behavior

It is not within the remit of AUTOSAR to consider how the RTE is implemented but however all requirements and behavioral specifications are reviewed internally to en-

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-14-0"></span>**1.1 Document Conventions**

([\[1\]](#page-12-0)).

15 of 106

Traceability ([\[1\]](#page-12-0)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-15-0"></span>**2 Functional Overview**

the RTE is optimal for the ECU.

mapped.

16 of 106

basic software components including the OS.

The Run-Time Environment (RTE) is at the heart of the AUTOSAR ECU architecture. The RTE is the realization (for a particular ECU) of the interfaces of the AUTOSAR Virtual Function Bus (VFB) and thus provides the infrastructure services for communication between Application Software Components as well as facilitating access to

Application Software Components contain system software that is CPU and location independent. This means that, subject to constraints imposed by the system designer, an Application Software Component can be mapped to any available ECU during system configuration. The RTE is responsible for ensuring that components can communicate and that the system continues to function as expected wherever the components are

The RTE encompasses both the *variable elements* of the system infrastructure that arise from the different mappings of components to ECUs as well as *standardized* RTE services. The RTE is generated and/or configured for each ECU to ensure that

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-16-0"></span>**3 Requirements Tracing**

ments of these.

17 of 106

The following table references the requirements specified in [\[2\]](#page-12-1) and links to the fulfill-

**Requirement Description Satisfied by**

BSW data resolved after system start-up

ScheduleTables to an outside time source

transparent to the Software Components

— AUTOSAR CONFIDENTIAL —

<span id="page-16-3"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a memory mapping

<span id="page-16-6"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public

<span id="page-16-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of configured

<span id="page-16-4"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW distribution on multi-core MCUs

<span id="page-16-8"></span>**[RS\_BRF\_01216]** AUTOSAR OS shall support to synchronize

<span id="page-16-1"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall support communication between OSApplications

<span id="page-16-9"></span>**[RS\_BRF\_01248]** AUTOSAR OS shall support to terminate and restart OSApplications

<span id="page-16-2"></span>**[RS\_BRF\_01316]** AUTOSAR RTE shall support data transformation

<span id="page-16-7"></span>**[RS\_BRF\_01304]** AUTOSAR RTE shall support broadcast communication

mechanism

symbols

AUTOSAR CP Release 4.4.0

[\[SRS\\_Rte\\_00169\]](#page-38-0) [\[SRS\\_Rte\\_00170\]](#page-38-1)

[\[SRS\\_Rte\\_00164\]](#page-55-1) [\[SRS\\_Rte\\_00165\]](#page-56-0) [\[SRS\\_Rte\\_00166\]](#page-56-1) [\[SRS\\_Rte\\_00167\]](#page-56-2) [\[SRS\\_Rte\\_00168\]](#page-82-0) [\[SRS\\_Rte\\_00252\]](#page-57-0)

[\[SRS\\_Rte\\_00191\]](#page-68-0) [\[SRS\\_Rte\\_00201\]](#page-68-1) [\[SRS\\_Rte\\_00202\]](#page-69-0) [\[SRS\\_Rte\\_00203\]](#page-93-1) [\[SRS\\_Rte\\_00204\]](#page-69-1) [\[SRS\\_Rte\\_00206\]](#page-69-2) [\[SRS\\_Rte\\_00207\]](#page-70-0) [\[SRS\\_Rte\\_00229\]](#page-45-1)

[\[SRS\\_Rte\\_00241\]](#page-40-1) [\[SRS\\_Rte\\_00242\]](#page-94-0) [\[SRS\\_Rte\\_00243\]](#page-46-0)

[\[SRS\\_Rte\\_00232\]](#page-70-2)

[\[SRS\\_Rte\\_00210\]](#page-22-0)

[\[SRS\\_Rte\\_00195\]](#page-95-3) [\[SRS\\_Rte\\_00196\]](#page-95-4) [\[SRS\\_Rte\\_00223\]](#page-96-0) [\[SRS\\_Rte\\_00224\]](#page-96-1)

[\[SRS\\_Rte\\_00179\]](#page-67-1) [\[SRS\\_Rte\\_00183\]](#page-92-1)

[\[SRS\\_Rte\\_00247\]](#page-75-0) [\[SRS\\_Rte\\_00248\]](#page-75-1) [\[SRS\\_Rte\\_00249\]](#page-76-1) [\[SRS\\_Rte\\_00250\]](#page-76-2) [\[SRS\\_Rte\\_00251\]](#page-26-0) [\[SRS\\_Rte\\_00253\]](#page-76-0)

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-17-0"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC and BSW

<span id="page-17-6"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support scheduling of

<span id="page-17-1"></span>**[RS\_BRF\_01376]** AUTOSAR RTE shall support automatic re-scaling

<span id="page-17-10"></span>**[RS\_BRF\_01393]** AUTOSAR RTE shall support a bypass selectable after generation of an ECU image

<span id="page-17-11"></span>**[RS\_BRF\_01394]** AUTOSAR shall support a memory interface for RTE-managed buffer access

<span id="page-17-3"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

fixed size and dynamic size signals

<span id="page-17-7"></span>**[RS\_BRF\_01568]** AUTOSAR communication stack shall support

<span id="page-17-8"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall support initial values for signals

dedicated optimized module

<span id="page-17-4"></span>**[RS\_BRF\_01816]** AUTOSAR non-volatile memory functionality shall

<span id="page-17-2"></span>**[RS\_BRF\_01649]** AUTOSAR communication shall support

blocks

18 of 106

of signals into transferrable protocol data units

communication of large and dynamic data in a

organize persistent data based on logical memory

— AUTOSAR CONFIDENTIAL —

<span id="page-17-5"></span>**[RS\_BRF\_01384]** AUTOSAR RTE shall support automatic range

checks of data

<span id="page-17-9"></span>**[RS\_BRF\_01392]** AUTOSAR RTE shall support a bypass implementation

executable entities on defined events

and conversion of port data elements

modules

AUTOSAR CP Release 4.4.0

[\[SRS\\_Rte\\_00049\]](#page-20-1) [\[SRS\\_Rte\\_00116\]](#page-95-1) [\[SRS\\_Rte\\_00211\]](#page-41-1) [\[SRS\\_Rte\\_00212\]](#page-41-2) [\[SRS\\_Rte\\_00213\]](#page-41-3) [\[SRS\\_Rte\\_00214\]](#page-41-4) [\[SRS\\_Rte\\_00215\]](#page-42-0) [\[SRS\\_Rte\\_00216\]](#page-42-1) [\[SRS\\_Rte\\_00217\]](#page-43-1) [\[SRS\\_Rte\\_00218\]](#page-43-2) [\[SRS\\_Rte\\_00219\]](#page-44-0) [\[SRS\\_Rte\\_00220\]](#page-44-1) [\[SRS\\_Rte\\_00221\]](#page-44-2) [\[SRS\\_Rte\\_00222\]](#page-45-0) [\[SRS\\_Rte\\_00229\]](#page-45-1) [\[SRS\\_Rte\\_00230\]](#page-43-0)

[\[SRS\\_Rte\\_00162\]](#page-52-1) [\[SRS\\_Rte\\_00163\]](#page-53-1) [\[SRS\\_Rte\\_00216\]](#page-42-1) [\[SRS\\_Rte\\_00230\]](#page-43-0) [\[SRS\\_Rte\\_00235\]](#page-53-0)

[\[SRS\\_Rte\\_00181\]](#page-25-1) [\[SRS\\_Rte\\_00182\]](#page-35-0)

[\[SRS\\_Rte\\_00180\]](#page-34-1)

[\[SRS\\_Rte\\_00244\]](#page-71-1)

[\[SRS\\_Rte\\_00254\]](#page-72-0) [\[SRS\\_Rte\\_00255\]](#page-72-1) [\[SRS\\_Rte\\_00256\]](#page-72-2) [\[SRS\\_Rte\\_00257\]](#page-73-0) [\[SRS\\_Rte\\_00258\]](#page-73-1) [\[SRS\\_Rte\\_00259\]](#page-74-0) [\[SRS\\_Rte\\_00260\]](#page-74-1)

[\[SRS\\_Rte\\_00255\]](#page-72-1) [\[SRS\\_Rte\\_00256\]](#page-72-2) [\[SRS\\_Rte\\_00257\]](#page-73-0) [\[SRS\\_Rte\\_00258\]](#page-73-1) [\[SRS\\_Rte\\_00259\]](#page-74-0) [\[SRS\\_Rte\\_00260\]](#page-74-1)

[\[SRS\\_Rte\\_00251\]](#page-26-0)

[\[SRS\\_Rte\\_00190\]](#page-61-1)

[\[SRS\\_Rte\\_00184\]](#page-67-2)

[\[SRS\\_Rte\\_00246\]](#page-25-0)

[\[SRS\\_Rte\\_00176\]](#page-34-0) [\[SRS\\_Rte\\_00177\]](#page-39-0) [\[SRS\\_Rte\\_00178\]](#page-67-0) [\[SRS\\_Rte\\_00228\]](#page-39-1) [\[SRS\\_Rte\\_00245\]](#page-40-0)

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-18-0"></span>**[RS\_BRF\_02056]** AUTOSAR OS shall support timing protection [\[SRS\\_Rte\\_00193\]](#page-22-1)

<span id="page-18-2"></span>**[RS\_BRF\_02272]** AUTOSAR shall offer tracing of application software behavior

<span id="page-18-3"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-18-1"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

— AUTOSAR CONFIDENTIAL —

19 of 106

AUTOSAR CP Release 4.4.0

[\[SRS\\_Rte\\_00003\]](#page-79-0) [\[SRS\\_Rte\\_00004\]](#page-79-1) [\[SRS\\_Rte\\_00005\]](#page-77-1) [\[SRS\\_Rte\\_00008\]](#page-78-0) [\[SRS\\_Rte\\_00045\]](#page-77-3) [\[SRS\\_Rte\\_00192\]](#page-78-1)

[\[SRS\\_Rte\\_00300\]](#page-97-0) [\[SRS\\_Rte\\_00301\]](#page-97-3) [\[SRS\\_Rte\\_00302\]](#page-98-0) [\[SRS\\_Rte\\_00303\]](#page-98-1) [\[SRS\\_Rte\\_00304\]](#page-99-0) [\[SRS\\_Rte\\_00305\]](#page-99-1) [\[SRS\\_Rte\\_00306\]](#page-100-0) [\[SRS\\_Rte\\_00307\]](#page-100-1) [\[SRS\\_Rte\\_00309\]](#page-100-2) [\[SRS\\_Rte\\_00310\]](#page-101-0) [\[SRS\\_Rte\\_00311\]](#page-101-1) [\[SRS\\_Rte\\_00312\]](#page-102-1) [\[SRS\\_Rte\\_00313\]](#page-102-2) [\[SRS\\_Rte\\_00314\]](#page-103-0) [\[SRS\\_Rte\\_00315\]](#page-103-1) [\[SRS\\_Rte\\_00316\]](#page-103-2) [\[SRS\\_Rte\\_00317\]](#page-102-0)

[\[SRS\\_Rte\\_00261\]](#page-77-0)

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-19-1"></span>**4 Requirements on RTE**

<span id="page-19-2"></span>**4.1 Functional Requirements**

<span id="page-19-3"></span>**4.1.1 Interaction with AUTOSAR OS**

**[SRS\_Rte\_00020] Access to OS** d

*Dependencies:* [\[SRS\\_Rte\\_00025\]](#page-53-2)

service interface.

Components.

<span id="page-19-4"></span>**[SRS\_Rte\_00099] Decoupling of interrupts** d

Software Components.

periods of time.

be propagated to the RTE.

<span id="page-19-0"></span>*ized interface*.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

20 of 106

*Type:* valid

*Dependencies:* –

c*()*

*Type:* valid

The requirements in this section all concern how the RTE interacts with the AUTOSAR OS. The AUTOSAR ECU architecture defines all interactions to occur over a *standard-*

available for AUTOSAR Software Components directly.

OS tasks is not made visible to the application.

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

therefore there can be no direct interaction.

The RTE shall abstract the features of Os from AUTOSAR Software Components. Only the access to the service interface of the RTE shall be

The Application Software Components are intended to be Os independent and therefore should not access any particular Os function directly, except for the

For example, the RTE uses task-based functionality (tasks, resources, events, .) to provide Runnable Entity functionality to the application. The existence of

The Os offers a standardized interface. This interface is accessed by Software Components only via the RTE API and hence access is controlled by the RTE. The Os offers a service interface. This is directly accessible by the Software

The AUTOSAR ECU architecture defines a standardized interface for the OS and an AUTOSAR interface for Application Software Components and

The RTE shall not permit interrupt context to be propagated to Application

To ensure low latency times and determinism, the interrupt context may have to

Document ID 083: AUTOSAR\_SRS\_RTE

If Application Software Components were able to execute within an interrupt context they would be able to block the system schedule for unacceptably long

5

— AUTOSAR CONFIDENTIAL —

4

notification. The Runnable Entity executes in the context of a task.

In this requirement, blocking meant to indicate that the RTE shall not suspend (Running->Waiting) the thread of control executing the callback. It is not meant

When partitioning is in use, the RTE generator shall reject configurations where the Runnable Entities of one Software Component instance are not assigned to

All objects (e.g. resources, alarms) which belong to one OS-Application have access to each other - the OS will kill tasks that attempt direct access without

Efficient access is required - if mapped to different OS applications then the RTE would be required to implement the protection mode switches which would

Where memory protection is used the tasks mapped for a component instance form a single OS Application - this permits intra-component interactions to

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:* The RTE 'intercepts' interrupts and enables a Runnable Entity to handle the

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

**[SRS\_Rte\_00036] Assignment to OS Applications** d

tasks within the same OS-Application.

have a significant impact on efficiency.

occur with minimum overhead.

<span id="page-20-1"></span>**[SRS\_Rte\_00049] Construction of task bodies** d

being mapped to the same OS application.

to indicate that the thread cannot be pre-empted. i.e. blocking is "suspended" but not "pre-empted"

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

21 of 106

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00018\]](#page-54-1)

<span id="page-20-0"></span>c*()*

The RTE generator shall construct task bodies to execute Runnable Entities and Basic Software Schedulable Entities in a form suitable for the AUTOSAR

The SW-Component description declares the Runnable Entities present in a component. The Basic Software Module description declares the Basic

The mapping of Runnable Entities and Basic Software Schedulable Entities to tasks forms part of the input to the generator. Automatic mapping is too complex a task (and insufficient data is present in the input) to be considered

Runnable Entities and Basic Software Schedulable Entities in a sequence

• tasks with support for interlaced execution of Runnable Entites and

OS - this will typically be as a function exported with C linkage.

Software Schedulable Entities present in a BSW Module.

as part of AUTOSAR at this stage.

• tasks with only Runnable Entities

Basic Software Schedulable Entities

• tasks with only Basic Software Schedulable Entities. 5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

mapped to the same task. It is possible to provide

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00219\]](#page-44-0)

*Description:*

*Rationale:*

*Use Case:*

22 of 106

4

The RTE Generator shall allow Runnable Entity monitoring by mapping of the monitored Runnable Entities to one or several OS Tasks and - in case of the

In order to monitor the execution time of Runnable Entities per individual (or several) Runnable Entity, the mechanism of task chaining shall be used so the

The RTE shall be able to activate (chain) the execution of the chained tasks in

Runnable Entities which are configured to be executed sequentially in one OS

execution time monitoring on a fine grained level (individual Runnable Entity or

RTE shall support the communication between Software Component instance that are allocated to different OS applications, where different OS applications

As Software Component instances from different OS applications may be located on different cores and different memory partitions, the communication between them may require the use of dedicated communication and signaling methods like the use of a Cross OS Application Communication Module.

may be located on different memory partitions and/or cores.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Task shall be able to be spilt to several OS Tasks in order to apply OS

To get the same behavior the chain task mechanism shall be applied.

usage of several OS Tasks - chain the execution of these OS Tasks.

monitoring can be implemented using OS Task monitoring.

order to get the desired Runnable Entity execution order.

<span id="page-22-1"></span>**[SRS\_Rte\_00193] Support for Runnable Entity execution chaining** d

several Runnable Entities).

*Use Case:* Multi core support, memory partitioning support

<span id="page-22-0"></span>**[SRS\_Rte\_00210] Support for inter OS application communication** d

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

23 of 106

c*[\(RS\\_BRF\\_01240\)](#page-16-1)*

c*[\(RS\\_BRF\\_02056\)](#page-18-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

–

–

*Dependencies:* [\[SRS\\_Rte\\_00011\]](#page-26-2)

–

<span id="page-23-0"></span>**4.1.2 Interaction with AUTOSAR COM**

**[SRS\_Rte\_00068] Signal initial values** d

specified are initialized.

[\[SRS\\_Rte\\_00108\]](#page-84-1)

<span id="page-23-2"></span>**[SRS\_Rte\_00069] Communication timeouts** d

function call. *Rationale:* Prevent infinite blocking of receivers.

<span id="page-23-3"></span>**[SRS\_Rte\_00073] Atomic transport of Data Elements** d

*Dependencies:* [\[SRS\\_Rte\\_00147\]](#page-87-0)

<span id="page-23-1"></span>*dardized interface*.

*Dependencies:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

24 of 106

c*()*

*Use Case:* –

*Type:* valid

*Type:* valid

The requirements in this section all concern how the RTE interacts with the AUTOSAR COM. The AUTOSAR ECU architecture defines all interaction to occur over a *stan-*

*Description:* The RTE generator shall ensure that signals for which an INIT\_VALUE is

The INVALIDATE attribute shall be initialized too.

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

*Rationale:* Data can be read before COM or Efficient COM for large data has provided a

since COM or Efficient COM for large data or the RTE started.

first value and applications should be prevented from reading uninitialized data.

The INVALIDATE attribute can be used in conjunction with an INIT\_VALUE to indicate to an Application Software Component that no data has been received

The RTE generator shall include run-time checks for monitoring timeouts

When synchronous intra-task client server communication is optimized to a direct function call, no timeout can occur though clients can still be written to expect a timeout were the configuration to change. Therefore this requirement does not apply when the synchronous client server call is optimized to a direct

Specification of the Virtual Functional Bus [\[3\]](#page-12-2) - timeouts are required within components to prevent infinite blocking and thus apply both to inter-ECU communication (that uses COM or Efficient COM for large data) and intra-ECU communication (that may or may not use COM or Efficient COM for large data).

Document ID 083: AUTOSAR\_SRS\_RTE

specified in the ECU Configuration for blocking communication.

*Use Case:* A Runnable Entity performs a blocking "read" of a data item. A blocking read will wait forever if no data arrives unless a timeout is applied.

— AUTOSAR CONFIDENTIAL —

The RTE shall ensure that the transmission and reception of data elements (regardless whether they are simple or composite), and all arguments of a

Where a parameter is passed by reference rather than by value the RTE is forced to rely on the component not modifying the target of the reference while

This should not be read as requiring COM to treat the transmission as atomic it (or a lower layer in the COM stack) shall remain free to split across multiple

Elements of a record cannot be handled separately by the Application Software Component but, instead, the whole record should be treated as a single atomic

The RTE shall define and implement the protocol (e.g. message sequences)

channels then both RTEs shall implement the same mapping to be compatible.

[\[SRS\\_Rte\\_00091\]](#page-24-1) - common protocol for COM or Efficient COM for large data

The RTE shall use a common format for transmitting/receiving data elements or parameters of operations between ECUs. On transmission the (target specific) signal data shall be converted to the common format and the reverse operation

It shall be possible to exchange record types between components written in

Document ID 083: AUTOSAR\_SRS\_RTE

5

— AUTOSAR CONFIDENTIAL —

For communication mechanisms that are not directly provided by the AUTOSAR COM layer (e.g. client-server communication) a standardized protocol that is implemented by every AUTOSAR RTE has to be defined.

(network) frames as long as the split is not visible to the RTE.

single RTE operation are treated as atomic units.

the parameter is in use by the RTE.

[\[SRS\\_Rte\\_00032\]](#page-30-2) - data consistency.

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

for inter-ECU client-server communication.

*Rationale:* This ensures that RTEs of different vendors are interoperable.

*Use Case:* If C/S is mapped to paired COM or Efficient COM for large data message

Software Component Template [\[4\]](#page-12-3)

**[SRS\_Rte\_00082] Standardized communication protocol** d

*Type:* valid

*Rationale:* –

unit.

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

25 of 106

<span id="page-24-1"></span>c*()*

*Type:* valid

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00062\]](#page-37-3)

transmissions.

**[SRS\_Rte\_00091] Inter-ECU Marshalling** d

performed on reception.

different programming languages.

<span id="page-24-0"></span>c*()*

*Description:*

4

transformation shall be performed by the receiving RTE.

*Dependencies:* [\[SRS\\_Rte\\_00082\]](#page-24-0) - defines common message sequence for client-server.

<span id="page-25-1"></span>**[SRS\_Rte\_00181] Conversion between internal and network data types** d

the data is converted back to the original type.

Efficient COM for large data are supported.

The term "Marshalling" is used synonymously to "Serialization".

Software Component Template [\[4\]](#page-12-3)

*Rationale:* Save bandwidth in inter-ECU communication.

<span id="page-25-0"></span>**[SRS\_Rte\_00246] Support of Efficient COM for large data** d

interoperate.

The RTE is responsible for ensuring that data elements or parameters of operations (e.g. records, parameter lists, .) can be sent between ECUs. Since each ECU may define signals differently in memory a straight transmission cannot be performed and, instead, the sender shall convert the data elements or parameters to a common format before transmission and the reverse

A common communication protocol enables RTEs from different vendors to

The RTE shall generate conversion routines - when configured - for different data types for data elements used in sender-receiver communication within one ECU (high resolution) and data elements used between ECUs (low resolution) to save serial data link bandwidth and non-productive development work.

Within one ECU the SWCs want to use data types with high resolutions in computations to get a small epsilon (computational deviation). When the same

representation on the sender side (with loss of precision). On the receiver side

data is transported to another ECU it is converted into the network

*Description:* RTE shall support more than one Interaction layer module. Currently COM and

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Besides the "traditional" COM a lean module shall be supported giving the option to omit either of them in case they are not needed.

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01376\)](#page-17-1)*

*Type:* valid

*Dependencies:* –

26 of 106

c*()*

*Use Case:* –

*Type:* valid

*Dependencies:* –

–

4

This ECU may omit COM if no use case out of COM is needed.

*Description:* The Rte shall use the uint8-array API to pass the serialized representation of a

*Use Case:* Usage of transformer with Com-based serialization and Com Interaction to enable the communication with a fixed communication matrix.

Includes Application Software Components, sensor components and actuator compo-

**[SRS\_Rte\_00011] Support for multiple Application Software Component in-**

Application/Sensor/Actuator Software Component type mapped to the same

Name space - rules for "instantiating" an application / sensor / actuator have to

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE shall support multiple instances of the same

*Rationale:* Repetition of the same Application Software Component type on an ECU to

5

— AUTOSAR CONFIDENTIAL —

**[SRS\_Rte\_00251] Array based signal group handling with Com** d

one entity to COM.

<span id="page-26-1"></span>**4.1.3 Interaction with Application Software Components**

promote component reuse.

composite data to COM when this configured.

An ECU has many Signals of large and dynamic size. The usage of Efficient COM for large data will save resources in the communication stack (e.g.

Another ECU has only large and dynamic signals being transmitted on request.

The AUTOSAR transformer chain provides means to serialize composite data into a uint8-array representation. This serialized uint8-array shall be passed as

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-26-2"></span>nents.

**stances.** d

*Description:*

*Dependencies:*

27 of 106

*Type:* valid

<span id="page-26-0"></span>c*[\(RS\\_BRF\\_01649\)](#page-17-2)*

*Type:* valid

*Dependencies:* –

buffers).

–

–

c*[\(RS\\_BRF\\_01316,](#page-16-2) [RS\\_BRF\\_01560\)](#page-17-3)*

ECU.

be defined. [\[SRS\\_Rte\\_00210\]](#page-22-0)

4

which is instantiated four times in a vehicle.

**[SRS\_Rte\_00012] Multiple instantiated AUTOSAR software components deliv-**

duplication. This depends on the implementation of the RTE.

fault tolerance.

**ered as binary code shall share code** d

*Dependencies:* [\[SRS\\_Rte\\_00133\]](#page-33-0)

<span id="page-27-0"></span>**[SRS\_Rte\_00013] Per-instance memory** d

1) VFB metamodel.

2) Requirement to minimise code space.

must use the same object-code.

Software Component Template [\[4\]](#page-12-3)

Software Component type.

Software Component type.

Also required for multiple instance support. *Dependencies:* [\[SRS\\_Rte\\_00075\]](#page-83-0) - API for accessing per-instance memory

5

— AUTOSAR CONFIDENTIAL —

Software Component Template [\[4\]](#page-12-3)

• Having one Application Software Component type for the window lifter

• Homogenous SW redundancy is a basic/simple solution for increasing

The RTE generator shall implement multiple instantiations (delivered as binary code) of the AUTOSAR software component type (on the same ECU) through sharing the same Application Software Component code for all instances. Source code deliverables can be instantiated either by code sharing or code

3) Cannot modify binary-code software components and therefore all instances

Code that is to be shared between instances should be re-entrant because of the pre-emptive environment it which it will run. Re-entrant code is indicated by the "supportsMultipleInstantiation" flag in the software component description.

The RTE shall provide per-instance memory to Application Software

Components, where each Application Software Component instance has its own copy of memory, not shared with other instances of the same Application

Require variables with lifetime greater than that of a Runnable Entity but remain protected from different instances of the same Software Component type. RTE shall not provide memory shared between instances of an Application

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

28 of 106

c*()*

*Use Case:* –

*Type:* valid

*Type:* valid

<span id="page-27-1"></span>c*()*

4

The RTE generator shall instantiate each per-instance memory section of a software component according to the attributes given in its software component

The instantiation of per-instance memory shall be either derived from input information or instantiated automatically by the RTE generator (where such information is not available). In the latter case the address of the per-instance memory is assigned by the RTE generator and therefore is not subject to

The per-instance memory presented as input to the RTE generator shall be

The RTE generator shall ensure that the compiler can detect (and reject)

rejecting invalid APIs (i.e. calls to an unknown port at compile time).

— AUTOSAR CONFIDENTIAL —

The RTE generator is required to reject "invalid" configurations, part of this is

The component description defines the names of the ports that a component "requires" and "provides" and the associated interfaces. The RTE generator

For example, consider a component that has a Port 'p1' with a data items 'a' and 'b'. In this case, the RTE generator will only create an API for the send of data items 'a' and 'b'. Thus an attempt by the component to send any invalid data item, e.g. 'c' on the interface shall be detected by the compiler and a

Document ID 083: AUTOSAR\_SRS\_RTE

Software Component Template [\[4\]](#page-12-3)

**[SRS\_Rte\_00077] Instantiation of per-instance memory** d

control by the system integrator. *Rationale:* Required by the Software Component Template

Software Component Template [\[4\]](#page-12-3)

access to undefined RTE API calls.

can then define only the valid API calls.

Software Component Template [\[4\]](#page-12-3)

warning issued.

<span id="page-28-1"></span>**[SRS\_Rte\_00017] Rejection of inconsistent component implementations** d

description.

*Use Case:* RAM mirror from NVRAMManager.

uniquely identifiable.

*Use Case:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-28-2"></span>c*()*

29 of 106

c*()*

*Dependencies:* –

*Type:* valid

*Rationale:* – *Dependencies:* –

<span id="page-28-0"></span>c*()*

**[SRS\_Rte\_00134] Runnable Entity categories supported by the RTE** d

read/write is also allowed.

*Rationale:* Support several kinds of runnable entity implementation kinds.

[\[SRS\\_Rte\\_00098\]](#page-62-0) - Explicit transmission.

*Dependencies:* [\[SRS\\_Rte\\_00128\]](#page-63-0), [\[SRS\\_Rte\\_00129\]](#page-62-1) - Implicit reception and transmission.

*Use Case:* It is easier to reason about time behavior for category 1a Runnable Entities that

*Description:* The RTE shall start/resume a Runnable Entity according to the RTEEvents to

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Entities is based on the RTEEvent model [\[4\]](#page-12-3).

Software Component Template [\[4\]](#page-12-3)

<span id="page-29-0"></span>**[SRS\_Rte\_00160] Debounced start of Runnable Entities** d

Activations of Runnable Entities due to arrival of data from other components, invocation of operations of one port or time based execution of Runnable

Cyclic, time based activation of Runnable Entities; activation of a Runnable Entity due to the arrival of data using the sender-receiver communication

do not invoke RTE API calls that (may) not execute in constant time.

blocking behavior.

Software Component Template [\[4\]](#page-12-3)

<span id="page-29-1"></span>**[SRS\_Rte\_00072] Activation of Runnable Entities** d

which it is linked.

*Dependencies:* [\[SRS\\_Rte\\_00160\]](#page-29-0), [\[SRS\\_Rte\\_00161\]](#page-30-0)

pattern.

Runnable Entity category:

The RTE shall support the Runnable Entity categories 1a, 1b and 2

• 1a) The Runnable Entity is only allowed to use implicit reading (DataReadAccess) and writing (DataWriteAcess). A category 1a Runnable Entity cannot block and cannot use explicit read/write.

• 1b) The Runnable Entity can use explicit reading and writing

• 2) The Runnable Entity may use explicit reading/writing including

(DataReadAccess). A category 1b Runnable Entity cannot block. Implicit

*Type:* valid

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

30 of 106

*Type:* valid

c*()*

The RTE shall allow the configuration of a debounce start time of Runnable Entities to avoid the same Runnable Entity being executed shortly after each

In case several RTE Events occur within a short time interval there shall only be a limited amount of executions of the Runnable Entity. It shall be possible to define a minimum time which in which all activations are noticed, but the

Runnable Entities being activated with along timing period and additionally activated on several DataReceivedEvents. If the Runnable Entity has just been executed the RTE shall wait for the defined period until the Runnable Entity is

In order to allows optimizations in the scheduling (smooth cpu load, mapping of Runnable Entities with different periods in the same task to avoid data sharing, etc.), the RTE has to handle the activation offset information from a task shared

Runnable Entity will start only after that period has passed.

*Description:* The RTE shall allow the definition of an activation offset of Runnable Entites.

*Description:* The RTE shall support multiple Runnable Entities in one Software Component

*Rationale:* Runnable Entities are used for servers, receivers, feedback, . etc and therefore each component can have many Runnable Entities.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

reference point for time trigger Runnable Entites.

*Type:* valid

other.

executed again.

<span id="page-30-0"></span>**[SRS\_Rte\_00161] Activation offset of Runnable Entities** d

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-29-1)

–

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-29-1)

–

<span id="page-30-1"></span>**[SRS\_Rte\_00031] Multiple Runnable Entities** d

VFB Metamodel

<span id="page-30-2"></span>**[SRS\_Rte\_00032] Data consistency mechanisms** d

type.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

31 of 106

c*()*

The RTE shall support one or more mechanism for ensuring data consistency

No direct access to data 'outside' the component instance is possible within

The scope of the mechanism (e.g. exclusive area) shall be all Runnable Entities (that statically specify the same exclusive area - RTE\_IN004) in the software component instance. If consistency between component instances is required then an additional software component can be created to provide

A side effect of a data consistency mechanism may be to prevent other Runnable Entities in different component instances from executing, for

Multiple Runnable Entities can be active within an Application Software Component and therefore a mechanism shall exist to prevent concurrency conflicts. An Application Software Component cannot access the OS directly

An Application Software component, which server function is concurrently called by several clients: in this case multiple executions of runnable entities (associated to each call, supporting "canBeInvokedConcurrently") usually need

To permit an exclusive area to affect all instances of a software component type would be incorrect since component instances are independent and would also open a non-AUTOSAR communication channel between the components. Note: The APIs using in this requirement that are mentioned are only examples of how the APIs may look like - the API presented in the SWS is subject to

example, the RTE may lock out all interrupts for a short period of time. However this is not deemed to be an illegal (non-AUTOSAR) communication channel since the set of affected Runnable Entities is not defined and therefore cannot

within an Application Software Component instance.

appropriate access semantics to the encapsulated data.

and therefore the RTE shall provide the mechanism.

Exclusive areas are an example of a mechanism suitable, e.g.:

<span id="page-31-0"></span>**[SRS\_Rte\_00046] Support for "Executable Entity runs inside" Exclusive Areas** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

be relied upon by a component author.

void RTERunnable\_a(RTEInstance self)

VFB Requirements (VFB\_C60, Sched70)

RTEEnter\_<region>(self); /\* read-modify-write data \*/ RTEExit\_<region>(self);

to access shared data.

change.

*Type:* valid

AUTOSAR.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

32 of 106

*Dependencies:* –

} .

The RTE shall support exclusive areas where a Runnable Entity or a Basic Software Schedulable Entity is declared as "running inside" the Exclusive Area. All Runnable Entities in a SW-Component or Basic Software Schedulable Entities that specify the same "runs inside" Exclusive Area shall be scheduled non preemptively with respect to other Runnable Entities respectively Basic

SW-Component template and Basic Software Module Description template that certain Exclusive Areas can be defined that are automatically entered whenever

"Runs inside" Exclusive Areas satisfies the requirement from the

a Executable Entity is invoked by the RTE / Basic Software Scheduler.

Software Schedulable Entities in the set.

SW-Component Template [\[4\]](#page-12-3)

<span id="page-32-0"></span>**[SRS\_Rte\_00142] Support for InterRunnableVariables** d

The RTE shall support InterRunnableVariables.

implement the "variable copies" strategy.

<span id="page-32-1"></span>**[SRS\_Rte\_00033] Serialized execution of Server Runnable Entities** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

A Software Component shall be able to declare one or more InterRunnableVariables used for data consistency purposes. An

Software Component instance access the same data item.

Runnable Entity accesses to the one original data item.

InterRunnableVariable is use when several Runnable Entities of the same

InterRunnableVariables are used to store data item copies to avoid concurrent

InterRunnableVariables satisfy the requirement from the software component template that certain InterRunnableVariables can be defined that can be accessed by Runnable Entities of same software component instance to

Data item write access by Runnable Entity in 10ms task. Several data item read accesses by Runnable Entity in 50ms task. 50ms task can be preempted by 10ms task. Data inconsistency can be prevented if Runnable Entity in 50ms task gets a copy of the original data in an InterRunnableVariable to work on

BSWMD Template [\[5\]](#page-12-4)

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-30-2)

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-30-2)

during activation.

SW-Component Template [\[4\]](#page-12-3)

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

33 of 106

c*()*

*Use Case:* –

*Type:* valid

The RTE shall support serialized and non-serialized execution of Server

The RTE shall complete the processing of one serialized service request

The serialization is applied on the service level, so one server can handle multiple service calls concurrently (this implies that the service's Runnable Entities are mapped to different tasks and there is no shared data between

If serialization is supported by a server and how big the actual queue is shall be

A serialized server only accepts and processes requests atomically and thus avoids potential conflicting concurrent access. Invocation of the server's Runnable Entity shall be encapsulated within an exclusive area when

The NVRAM Manager is capable of handling multiple requests. If for each stored data item there is a separate port generated during configuration the

The execution of a server is independent of how it is invoked, in particular, whether the call is synchronous or asynchronous is a property of the client and

This requirement explicitly enforces strict serialization of Server Runnable Entities. An RTE generator can optimize a client/server call to a direct function call only if serialization is maintained. This can be done through the insertion of

RTE has to allow and support the concurrent invocation of a Runnable Entity (means several activations of same Runnable Entity at same time) for those Runnable Entities whose attribute "canBeInvokedConcurrently" is set to TRUE. The RTE generator shall reject input configurations requiring several concurrent activations of a Runnable Entity when the attribute "canBeInvokedConcurrently"

Note that this is independent of the Runnable Entities ability to be multiple

*Use Case:* Direct client-server calls implementation with Runnable Entity implemented as

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

a server. E.g. needed for Basic-SW services.

before it accepts and dispatches the next request for that server.

simultaneous intra-ECU and inter-ECU execution is possible.

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-30-2) - Per-instance scope of exclusive areas. [\[SRS\\_Rte\\_00110\]](#page-85-1) - Support for buffering.

resource locks or other mechanisms.

<span id="page-33-0"></span>**[SRS\_Rte\_00133] Concurrent invocation of Runnable Entities** d

of the Runnable Entity is set to FALSE.

*Rationale:* Requirement from SwCT Runnable Entities description

Software Component Template [\[4\]](#page-12-3)

instantiated or not.

*Dependencies:* [\[SRS\\_Rte\\_00012\]](#page-27-1)

generic serialization mechanism works fine.

*Type:* valid

Runnable Entities.

them).

configurable.

not the server.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Description:*

*Supporting Material:*

<span id="page-33-1"></span>c*()*

34 of 106

c*()*

**[SRS\_Rte\_00143] Mode Switches** d

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-54-0)

*Description:* The RTE shall implement the functionality of ModeSwitchEvent and

communication partners of the ports to be available).

*Description:* Several Application Software Components shall be able to access the same data - through ports - defined in NvBlockComponentType.

ModeDisablingDependency is the only mean by which AUTOSAR allows to

ModeSwitchEvent allows to trigger Runnable Entities on the transitions

different communication modes (telling, whether the SW-C can expect the

This permits to lower the amount of NVRAM needed on an ECU and to avoid

Provide functionality in the RTE to enable checking the ranges of data element

If configured during ECU Configuration a violation shall be reported to the DET.

Document ID 083: AUTOSAR\_SRS\_RTE

If specified at SW-Component level a violation shall be reported to the SW-Component and a correction strategy shall be implemented.

5

— AUTOSAR CONFIDENTIAL —

duplication of data and the maintenance of this duplicated data in the

define sets of Runnable Entities that run only in certain modes.

ModeDisablingDependency.

Initialization and finalization phases,

Software Component Template [\[4\]](#page-12-3) Requirements on Mode Management [\[6\]](#page-12-5)

between modes.

<span id="page-34-0"></span>**[SRS\_Rte\_00176] Sharing of NVRAM data** d

*Use Case:* Reuse of common parameters.

–

engineering processes.

Reduce NVRAM usage.

**[SRS\_Rte\_00180] DataSemantics range check during runtime** d

values for both S/R and C/S communication.

Use cases are, e.g.:

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

35 of 106

*Type:* valid

*Dependencies:* –

<span id="page-34-1"></span>c*[\(RS\\_BRF\\_01816\)](#page-17-4)*

*Type:* valid

c*()*

4

actual contract is needed in order to detect violations.

Error may be raised.

in the status value.

**[SRS\_Rte\_00182] Self Scaling Signals at Port Interfaces** d

do it completely on its own.

SWCs is necessary.

according to the compatibility rules of the SWC-T.

RTE generator independent of its implementation.

value.

–

For integration of SW-Components from different providers the check of the

Even when a SW-Component specifies in the PortInterface that a certain DataElementPrototype value shall be within 0-100 it is technically possible to send a value of 110. The RTE shall be able to check for such range violations. Range check on sender/client side: No propagation of illegal values through the RTE (local and remote). Reaction in case of error: "Out Of Bounds" error code

Range check on receiver/server side: Protection against reception of out of bounds values on the receiver side (assuming the sender has not already checked). Reaction in case of error: "Out Of Bounds" error code in the status

When explicitly specified, the RTE shall support the connection of ports whose interfaces have incompatible data types or incompatible data semantics

sender/server side and the receiver/client side to allow automatic re-scaling in the RTE. A deterministic generation of the re-scaling shall be supported by the

Dedicated connector needs to be modeled on VFB level, and based on that the RTE generator has to create the adapter. The RTE generator is not allowed to

Avoid writing SWC glue code to interface two different SWCs conversion code

COMPU-METHOD). Hence, no recalculation of signal resolution in the affected

In order to allow deterministic generation of the re-scaling code additional input information might be need to specify the details of the desired re-scaling.

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE shall allow specifying the scaling of signals for ports on the

provided by the integrator / sub-system designer (e.g. using a

5

— AUTOSAR CONFIDENTIAL —

For debugging it is useful to check whether SWCs sending data do provide the data within the specified ranges. In case there is a violation a Development

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

36 of 106

*Dependencies:* –

<span id="page-35-0"></span>c*[\(RS\\_BRF\\_01384\)](#page-17-5)*

*Type:* valid

*Dependencies:* –

4

signals in the correct resolution the SWC is not required to do this

In diagnostics the resolution of signals has to be provided as specified in the ISO document for OBDII (e.g. engine speed). If the RTE could provide these

For the re-scaling of LINEAR to LINEAR data an optional/alternative call-out function from the RTE might be utilized in order to support deterministic

The RTE shall support that ports are connected which are typed by different ModeSwitchInterfaces and where the ModeDeclarationGroupPrototype of the provide port are typed by ModeDeclarationGroup which ModeDeclarations are mapped to ModeDeclarations of the require port. Hereby the number of ModeDeclarations of the require port might be different than the number of

Receiving Software Component has to be connected to a Mode Manager providing a ModeDeclarationGroup with different ModeDeclaration than the

In the case that Software Component is reused scenarios happens that the ModeDeclarationGroup used by the ModeManager is incompatible to the

A) the ModeManager is basically able to differentiate sub-states more fin grained as it is required by the generic ModeUser. But due to the definition of the mode communication it is not possible to use two Mode Switch Ports at the

B) the generic Mode User is basically able to support additionally modes which

Document ID 083: AUTOSAR\_SRS\_RTE

Mode Manager because this would lead to two independent and

— AUTOSAR CONFIDENTIAL —

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

37 of 106

c*[\(RS\\_BRF\\_01376\)](#page-17-1)*

*Type:* valid

*Dependencies:* –

re-calculation.

–

user.

–

For instance

conversion formula specification.

<span id="page-36-0"></span>**[SRS\_Rte\_00236] Support for ModeInterfaceMapping** d

ModeDeclarations of the provide port.

*Rationale:* Mode Manager and mode User are designed independently from each other.

ModeDeclarationGroup used by the ModeUser.

unsynchronized ModeMachineInstances in the RTE.

are not used by all Mode Manager.

<span id="page-36-1"></span>**[SRS\_Rte\_00237] Time recurrent activation of Runnable Entities** d

The RTE shall support the time recurrent activation of Runnable Entities. The applicable time period shall be definable by the software component type and

be overwriteable per component instance.

*Rationale:* Support closed loop controllers with different time base

*Use Case:* Reuse of components in different rasters

<span id="page-37-1"></span>**4.1.4 Interaction with Basic Software Components**

<span id="page-37-0"></span>**[SRS\_Rte\_00152] Support for port-defined argument values** d

infrastructural basic software.

*Use Case:* Access of a SW-C to the NVRAM Manager.

therefore lead to data loss. *Dependencies:* [\[SRS\\_Rte\\_00099\]](#page-19-4) - decoupling of interrupts.

<span id="page-37-2"></span>**[SRS\_Rte\_00022] Interaction with call-backs** d

later point.

*Description:* The mechanism of "port-defined argument values", as defined in the AUTOSAR Software Component Template [\[4\]](#page-12-3), has to be supported.

*Rationale:* To allow the interaction of Application Software Components with the

AUTOSAR Software Component Template [\[4\]](#page-12-3)

*Description:* The RTE shall not suspend execution while executing a call-back.

<span id="page-37-3"></span>**[SRS\_Rte\_00062] Local access to basic software components** d

*Rationale:* Blocking COM (e.g. in a call-back) could prevent reception of data and

A call-back is not the same as activation of a Runnable Entity.

— AUTOSAR CONFIDENTIAL —

If the RTE cannot process (e.g. pass the information to a Runnable Entity) the call-back immediately then the information must be queued and processed at a

Document ID 083: AUTOSAR\_SRS\_RTE

–

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Use Case:* –

*Supporting Material:*

c*()*

38 of 106

*Supporting Material:*

c*()*

*Description:*

*Supporting Material:*

c*()*

The RTE shall permit application and basic software components to directly (via RTE) access the AUTOSAR interfaces of basic software components

The RTE generator shall prevent direct access to the AUTOSAR interfaces of remote basic software components. One exception is the BswM module which

• Efficiency - remote access to a basic software component permits only the lowest level of optimization. For example, the RTE generated would

communication to either a direct function call (client-server) or queue

• Control - an ECU integrator can know, a priori, that scheduling will not be affected by components on remote ECUs accessing the basic software

sensor/actuator SWCs SHALL be mapped to the same ECU to which the

• Exception: A mode request to the local BswM is also distributed by the RTE to other ECUs which are configured to need the mode request as

See VFB chapter 4.4.2.2. The location of a service can be implemented by a

Efficiency of the interactions between SWC Runnable Entities and generated code. Memory Mapping of calibration parameters. Memory partitioning and memory mapping of PIM and other variables in the same partition as the users.

Document ID 083: AUTOSAR\_SRS\_RTE

Indirect access to the AUTOSAR interfaces of basic software components located on a remote ECU shall be possible via the inclusion of an Application Software Component on the remote ECU to 'export' an appropriate AUTOSAR

be unable to take advantage of intra-task access to optimize

• On a given ECU, sensor/actuators components are not allowed to communicate with remote ECU abstraction. This means that

*Type:* valid

located on the same ECU.

is allowed to be accessed on other ECUs as well.

interface to the basic software component.

write (sender-receiver).

*Dependencies:* [\[SRS\\_Rte\\_00018\]](#page-54-1) - rejection invalid configurations.

well.

sections.

–

This requirement is imposed for two reasons:

and blocking access by local components.

sensor/actuator devices are mapped.

proxy implemented as an AUTOSAR software component.

<span id="page-38-0"></span>**[SRS\_Rte\_00169] Map code and memory allocated by the RTE to memory sec-**

*Description:* The RTE shall map its generated code and allocated memory to RTE memory

*Rationale:* Enable memory mapping control of the whole ECU, not only BSWM and SWC.

— AUTOSAR CONFIDENTIAL —

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

**tions** d

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

39 of 106

<span id="page-38-1"></span>c*[\(RS\\_BRF\\_00057\)](#page-16-3)*

**[SRS\_Rte\_00170] Provide used memory sections description** d

*Description:* The RTE generator shall produce an XML file with a description of memory sections used by the means of the BSW Module template. *Rationale:* Enable memory mapping control of the whole ECU, not only BSWM and SWC. *Dependencies:* [\[SRS\\_Rte\\_00169\]](#page-38-0) - Map code and memory allocated by the RTE to memory

Basic Software Module Description template [\[5\]](#page-12-4)

*Rationale:* Allow data to be grouped together in the same NVRAM block to lower the

<span id="page-39-0"></span>**[SRS\_Rte\_00177] Support of NvBlockComponentType** d

amount of needed NVRAM blocks.

*Use Case:* Storage of several small flags in a large NvRAM block.

**[SRS\_Rte\_00228] Fan-out NvBlock callback function** d

use the corresponding NvBlock.

has to be fan-out by the RTE.

*Use Case:* Two Software Component Instances accessing the same NvBlock.

<span id="page-39-2"></span>**[SRS\_Rte\_00233] Generation of the Basic Software Module Description** d

— AUTOSAR CONFIDENTIAL —

Efficiency of the interactions between SWC Runnable Entities and generated code. Memory Mapping of calibration parameters. Memory partitioning and memory mapping of PIM and other variables in the same partition as the users.

The RTE shall support NvBlockComponentType by providing a NvRAM and NvROM block to the NVRAM Manager and access to the data stored in the

The RTE shall support the fan-out (take one incoming callback function and distribute it into several callback function calls) of the NvBlock callback function from the NVRAM Manager to multiple Software Component instances which

It is possible to define several users for one NvBlock,but the NVRAM Manager is not able to handle several callback functions. Therefore the callback function

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

40 of 106

c*[\(RS\\_BRF\\_01816\)](#page-17-4)*

c*[\(RS\\_BRF\\_00057\)](#page-16-3)*

*Type:* valid

*Dependencies:* –

<span id="page-39-1"></span>c*[\(RS\\_BRF\\_01816\)](#page-17-4)*

*Type:* valid

sections.

block.

–

*Dependencies:* [\[SRS\\_Rte\\_00177\]](#page-39-0)

–

*Description:* The RTE Generator shall provide a Basic Software Module Description of the

Specification of Basic Software Module Description [\[5\]](#page-12-4)

<span id="page-40-1"></span>**[SRS\_Rte\_00241] Support for Local or Remote Handling of BSW Service Calls**

for routing service calls to the partition as configured.

described module interacts with other modules and needs to be integrated.

For systems where the BSW modules can be executed in multiple partitions, the RTE generator shall redirect the BSW service call from a SWC either to the local or to a remote partition based on the partition mapping(s) assigned to the

If a module is available on a local partition, execution within that partition is preferable for performance reasons. If it is not available, the RTE is responsible

The RTE shall provide a mechanism in order to write updated NV data of RAM

Document ID 083: AUTOSAR\_SRS\_RTE

Blocks to NV memory with a certain timing schema (writing strategy).

The availability of this mechanism shall be configurable.

*Use Case:* SW-Cs that have to fulfill different functional requirements on NV data handling.

— AUTOSAR CONFIDENTIAL —

*Rationale:* The Basic Software Module Description provides information how the

actual generated RTE.

*Use Case:* Support the integration of AUTOSAR software.

*Dependencies:* [\[SRS\\_Rte\\_00169\]](#page-38-0), [\[SRS\\_Rte\\_00170\]](#page-38-1)

BSW Module.

*Use Case:* BSW running on multi core systems.

**[SRS\_Rte\_00245] Support of Writing Strategies for NV data** d

*Rationale:* Support different write strategies for NV data.

–

–

*Type:* valid

**on Partitioned Systems** d

*Type:* valid

*Dependencies:* –

<span id="page-40-0"></span>c*[\(RS\\_BRF\\_01160\)](#page-16-4)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01816\)](#page-17-4)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

41 of 106

c*()*

<span id="page-41-0"></span>**4.1.5 Generation of the BSW Scheduler**

Entities.

IPdus.

Entities.

–

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-54-0)

–

–

*Dependencies:* [\[SRS\\_Rte\\_00072\]](#page-29-1)

*Type:* valid

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

42 of 106

<span id="page-41-4"></span>c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

<span id="page-41-1"></span>**[SRS\_Rte\_00211] Cyclic time based scheduling of BSW Schedulable Entities** d

*Description:* The RTE shall support to the cyclic time based scheduling of BSW Schedulable

*Rationale:* Many BSW Modules rely on the cyclic time based call of their Schedulable

*Use Case:* Call of the function "Com\_MainFunctionTx" to achieve periodic sending of

*Description:* The RTE shall allow the definition of an Activation Offset of BSW Schedulable

*Use Case:* Mapping of BSW Schedulable Entities with different periods in the same task

*Rationale:* Conditional scheduling of BSW Schedulable Entities dependent on different

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

• Initialization and finalization phases • Different communication modes

In order to allow optimizations in the scheduling the RTE has to handle the activation offset information from a task shared reference point for time trigger

The RTE shall support Mode Switches for BSW modules. BSW Schedulable Entities are scheduled dependent on modes or are activated by entering and

Entities in order to fulfill their functionality.

<span id="page-41-2"></span>**[SRS\_Rte\_00212] Activation Offset of BSW Schedulable Entities** d

BSW Schedulable Entities.

<span id="page-41-3"></span>**[SRS\_Rte\_00213] Mode Switches for BSW Modules** d

operating modes of the ECU.

exiting a mode.

*Dependencies:* [\[SRS\\_Rte\\_00211\]](#page-41-1), [\[SRS\\_Rte\\_00161\]](#page-30-0)

**[SRS\_Rte\_00214] Common Mode handling for Basic SW and Application SW** d

*Description:* The RTE shall support the coordinated switching of a Mode affecting BSW Modules and Application Software Components.

*Rationale:* Synchronized behavior during a mode transition controlling AUTOSAR BSW Modules and Application Software Components.

*Description:* The SchM shall provide APIs for communication of active modes from the BSW

*Rationale:* The SchM needs to disable the execution of certain BSW Schedulable Entities

<span id="page-42-1"></span>**[SRS\_Rte\_00216] Triggering of BSW Schedulable Entities by occurrence of Ex-**

by means of the OS (e.g. expiration of an OS Alarm). Restriction: This is only applicable for intra-ECU usage.

*Use Case:* Angle periodic triggering of the ignition for a combustion engine.

*Rationale:* Sporadic and non timing based periodic activation of BSW Schedulable Entities

5

— AUTOSAR CONFIDENTIAL —

The RTE shall support the triggering of BSW Schedulable Entities by the

Particular BSW Schedulable Entities in BSW dependent from External Triggers shall be executed after occurrence of the event in a defined and deterministic

The occurrence of the External Trigger is either reported via API to the RTE or

Document ID 083: AUTOSAR\_SRS\_RTE

depending on modes, therefore it needs to know the current modes.

This might be implemented via a Port-Based API or a direct C-API.

*Dependencies:* [\[SRS\\_Rte\\_00144\]](#page-54-0), [\[SRS\\_Rte\\_00143\]](#page-33-1), [\[SRS\\_Rte\\_00213\]](#page-41-3)

**[SRS\_Rte\_00215] API for Mode switch notification to the SchM** d

mode manager to the SchM.

occurrence of External Triggers.

order specified by the integrator.

in different BSW Modules.

*Dependencies:* [\[SRS\\_Rte\\_00213\]](#page-41-3), [\[SRS\\_Rte\\_00214\]](#page-41-4)

*Use Case:* See [\[SRS\\_Rte\\_00213\]](#page-41-3)

–

*Use Case:* ECU initialization and finalization phase.

–

*Type:* valid

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00218\]](#page-43-2)

**ternal Trigger** d

*Description:*

43 of 106

<span id="page-42-0"></span>c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

4

<span id="page-43-0"></span>**[SRS\_Rte\_00230] Triggering of BSW Schedulable Entities by occurrence of In-**

Entities by the occurrence of Internal Trigger.

by means of the OS (e.g. expiration of an OS Alarm). Restriction: This is only applicable for intra-ECU usage.

*Rationale:* Decoupling from Interrupt Context inside a Basic Software Module.

*Use Case:* An interrupt which shall not exceed a certain WCET activates a BSW

Schedulable Entity to process more time consuming algorithms.

**[SRS\_Rte\_00217] Synchronized activation of Runnable Entities and BSW**

*Rationale:* Synchronous activation of routines in AUTOSAR BSW modules and Application

*Use Case:* Angle periodic triggering of the routines in Application Software Components

and Complex Drivers for a combustion engine.

<span id="page-43-2"></span>**[SRS\_Rte\_00218] API for Triggering BSW modules by Triggered Events** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Description:* The RTE shall support the triggering of both, Runnable Entities and BSW Schedulable Entities by the same Triggered Events.

Software Components.

order specified by the integrator.

The Basic Software Scheduler shall support the triggering of BSW Schedulable

Particular BSW Schedulable Entities in BSW dependent from Internal Events shall be executed after occurrence of the event in a defined and deterministic

The occurrence of the Internal Trigger is either reported via API to the RTE or

*Supporting Material:*

**ternal Trigger** d

*Description:*

*Supporting Material:*

*Dependencies:* –

**Schedulable Entities** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Supporting Material:*

44 of 106

*Type:* valid

–

c*[\(RS\\_BRF\\_01328,](#page-17-6) [RS\\_BRF\\_01320\)](#page-17-0)*

–

<span id="page-43-1"></span>c*[\(RS\\_BRF\\_01328,](#page-17-6) [RS\\_BRF\\_01320\)](#page-17-0)*

–

*Description:* The RTE shall provide an API usable for BSW modules to notify the RTE about

*Rationale:* The sources for Triggered Events may be captured in the BSW and need to be

**[SRS\_Rte\_00219] Support for interlaced execution sequences of Runnable Enti-**

and BSW Schedulable Entities within the same Os Task.

*Rationale:* Usage of OS Tasks for scheduling of Application Software Components and

*Rationale:* Support different life-cycles of BSW Modules and Application Software

*Use Case:* Exclusive Scheduling of BSW Modules during start-up and shut-down phase of

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE shall support the interlaced execution sequences of Runnable Entities

The whole execution sequence for all Runnable Entities and BSW Schedulable Entities which are mapped to the same OS Task can be arbitrarily defined.

Reduce response time of a closed loop control by configuration of a signal flow orientated calculation sequence (plant determination, controller, actuator).

The RTE shall support the exclusive Scheduling of BSW modules dependent from the ECU life cycle. Before the RTE is fully initialized (call of Rte\_Start) or after the RTE is finalized (call of Rte\_Stop) only BSW Schedulable Entities shall

the occurrence of Triggered Events.

forwarded to the application SWCs.

*Dependencies:* [\[SRS\\_Rte\\_00216\]](#page-42-1), [\[SRS\\_Rte\\_00217\]](#page-43-1)

*Use Case:* See [\[SRS\\_Rte\\_00216\]](#page-42-1)

**ties and BSW Schedulable Entities** d

–

BSW Modules.

be scheduled.

Components.

the ECU.

–

Reduce number of tasks.

<span id="page-44-1"></span>**[SRS\_Rte\_00220] ECU life cycle dependent scheduling** d

–

*Type:* valid

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

45 of 106

<span id="page-44-0"></span>c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

*Dependencies:* –

<span id="page-44-2"></span>c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

The RTE generator shall provide means to generate the API for only for BSW Modules (with the related BSW Scheduling code), excluding the API for

When the input information contains Application Software Component parts

The complete input information must be valid, including the ignored parts.

Coordinated access to shared memory between BSW Schedulable Entities and BSW Runnable Entities of the SAME module (i.e. the AUTOSAR Service which

Coordinate the access to the NvM job buffer from the NvM module Schedulable

The RTE Generator shall support the generation of the BSW scheduling where "PreCompileTime" and "PostBuild" variability is left open and shall be resolved

A simple NvM only needs one Schedulable Entity while the full-featured NvM requires several Schedulable Entities. Both variants can be described in one input information and the generated RTE shall contain means to switch

Document ID 083: AUTOSAR\_SRS\_RTE

Entities and the NvM server Runnable Entities called by the Application

*Rationale:* Support integration of BSW Modules without Application Software Components.

<span id="page-45-0"></span>**[SRS\_Rte\_00222] Support shared exclusive areas in BSW Service Modules and**

*Description:* The RTE shall provide APIs to enter or exit exclusive areas for both, BSW Service Modules and the corresponding Service Component.

has both, a BSW aspect and a SW-C aspect).

<span id="page-45-1"></span>**[SRS\_Rte\_00229] Support for Variant Handling of BSW Modules** d

between both variants after the generation.

*Rationale:* Some variability may stay in the input information after the RTE Generation

5

— AUTOSAR CONFIDENTIAL —

**[SRS\_Rte\_00221] Support for "BSW integration" builds** d

Application Software Components.

these shall be ignored in this mode.

*Use Case:* Pre-integration and test of BSW Module packages.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

–

**the corresponding Service Component** d

SW-Components.

after the generation.

phase.

*Dependencies:* [\[SRS\\_Rte\\_00201\]](#page-68-1)

*Dependencies:* [\[SRS\\_Rte\\_00046\]](#page-31-0)

–

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

46 of 106

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

4

<span id="page-46-0"></span>**[SRS\_Rte\_00243] Support for inter-partition communication of BSW modules** d

service invocation on a specific partition.

On multi-core systems that use the SchM for parallel execution of BSW modules, the SchM shall provide APIs for the inter-partition communication of modules, including APIs for the initialization of satellites and functions for

The SchM needs to provide mechanisms for inter-partition communication, because invocations of a module function are not assigned to specific

The RTE generator shall create code allowing read out of ECU internal communication data and variable contents. Responsibility of RTE is to supply RAM locations where the measurement data can be read by other SW (e.g. Basic SW, external measurement tools). This read out might be asynchronous

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Measurement is needed to get knowledge about ECU internal behavior when

— AUTOSAR CONFIDENTIAL —

*Use Case:* Monitor SWC internal signals (e.g.InterRunnableVariables), VFB

communication or mode states.

The RTE is not responsible to deliver the measurement values to ECU external

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01320,](#page-17-0) [RS\\_BRF\\_01136\)](#page-16-5)*

partitions.

–

*Use Case:* BSW running on multi core systems.

<span id="page-46-3"></span>**4.1.6 Support for Measurement and Calibration**

to all RTE actions.

ECU is running.

instances.

<span id="page-46-1"></span>**[SRS\_Rte\_00154] Support for Calibration** d

<span id="page-46-2"></span>**[SRS\_Rte\_00153] Support for Measurement** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01160\)](#page-16-4)*

*Type:* valid

*Dependencies:* –

*Description:*

*Supporting Material:*

c*()*

47 of 106

RTE and BSW Scheduler shall support calibration process of ECUs. RTE and BSW Scheduler are not responsible to make parameter or

emulation. RTE and BSW Scheduler are neither responsible to handle exchange of calibration parameter values nor for communication with ECU

physical processes resp. to fit to special project needs or environments.

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

The RTE generator shall support these data emulation methods for calibration

Calibration data is stored in ROM and accessed directly. This method can be

Calibration data accesses are done via one indirection over a pointer table in

Calibration data accesses are done via a base pointer in RAM and over a

RTE accesses calibration parameters located in RAM directly (without any indirection) and copies the values from ROM/FLASH during startup

No overhead. Appropriate HW support present or after rebuild for production

more available RAM present than with InitRAM method, only 1 indirection, no

5

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Calibration is the process of adjusting an ECU SW to fulfill its tasks to control

*Dependencies:* [\[SRS\\_Rte\\_00153\]](#page-46-2) - Support of Measurement: calibration needs means of

**[SRS\_Rte\_00156] Support for different calibration data emulation methods** d

Environment specific adaptation of ECU SW.

used with appropriate calibration hardware.

Methods 2-4 need SW support from RTE.

*Rationale:* Projects in different domains have different requirements and different RAM

5

— AUTOSAR CONFIDENTIAL —

interpolation curve/map modifications by itself but must support calibration data

*Type:* valid

external instances.

measurement to work properly.

ASAP Standard (www.asam.net)

*Use Case:* Adapt ECU SW to motor specific properties.

Single pointered method

Double pointered method

pointer table in ROM/FLASH InitRAM parameter method

purposes: directAccess

RAM

availabilities.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-46-1) - Support of Calibration.

DirectAccess method:

time for initial copy

Single pointered method:

Double pointered method:

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

48 of 106

*Type:* valid

<span id="page-47-0"></span>c*()*

4

several modified parameters simultaneously

**[SRS\_Rte\_00157] Support for calibration parameters in NVRAM** d

instances without re-flashing the ECU

window lifter speed or enable a SW option

**[SRS\_Rte\_00158] Support separation of calibration parameters** d

*Description:* RTE shall support separation of calibration parameters

*Rationale:* Separation required e.g. due to security reasons *Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-46-1) - Support of Calibration.

<span id="page-48-2"></span>**[SRS\_Rte\_00159] Sharing of calibration parameters** d

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-46-1) - Support of Calibration.

*Description:* RTE shall support allocation of calibration parameters in NVRAM

*Rationale:* Allocation in NVRAM allows independent parameter manipulation by other

*Use Case:* Modify a NVRAM calibration parameter via a diagnostic service, e.g. modify

InitRAM parameter method: Only few parameters to calibrate

*Supporting Material:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*()*

49 of 106

<span id="page-48-1"></span>c*()*

*Type:* valid

*Type:* valid

<span id="page-48-0"></span>c*()*

4 less RAM needs than single pointered method when calibration is off, activate

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

Separate calibration parameters for monitoring purposes from the other calibration parameters to get independency from parameters for normal

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

functional operation in case of partly corrupted memory.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Several software components (and also several instances of software components) shall be able to share same calibration parameters defined in

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

The RTE generator is allocating the variables which shall be measurable. Therefore the information about the allocated variables shall be exported for

The RTE shall be customizable (generated and/or configured) for each ECU. The RTE generator should avoid, where possible, the use of generic functions

Document ID 083: AUTOSAR\_SRS\_RTE

and should, instead, favor functions that are configured/generated to

specifically implement the required communication patterns. 5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Avoids potential inconsistencies between several calibration parameters for same item on 1 ECU, reduces ECU resource consumption

*Use Case:* Common use of calibration parameters like maximum vehicle speed, left/right steering wheel, temperature sensor interpolation curve, ..

*Description:* The RTE generator shall support the generation of output information in order to support the later generation of a complete A2L file.

*Use Case:* In order to measure some RTE allocated variables the symbols used in the allocation have to be available for the measurement tools.

further usage by subsequent tools.

*Type:* valid

*Type:* valid

*Dependencies:* –

–

<span id="page-49-1"></span>**4.1.7 General Requirements**

*Type:* valid

*Description:*

50 of 106

<span id="page-49-2"></span>**[SRS\_Rte\_00021] Per-ECU RTE customization** d

CalprmComponentTypes.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-46-1) - Support of Calibration.

<span id="page-49-0"></span>**[SRS\_Rte\_00189] A2L Generation Support** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

4

necessary for the production of optimal systems.

independent, ECUs and therefore multiple RTEs.

*Rationale:* The generated RTE code shall be equal in case the same generator (version)

*Use Case:* There shall be no difference (other than information in comments) between

RTEs generated by the same generator for the same input files.

The RTE shall support "1:n" sender-receiver communication.

scenarios with a single-sender-multiple-receivers ("1:n"). *Rationale:* VFB Specification requires support for single-sender-multiple-receiver ("1:n")

— AUTOSAR CONFIDENTIAL —

Sender-receiver communication is message passing and the RTE shall support

Document ID 083: AUTOSAR\_SRS\_RTE

Generic functions are considered to be too computationally expensive since the function needs to dynamically determine what actions to perform (e.g. switch

In contrast, statically configured/generated functions know implicitly what needs to be done and therefore avoid these costs and are therefore considered

An ECU with two or more micro-controllers can be configured using either shared memory (and hence a single OS, single basic software set, etc) or with separate memory (multiple OSs, multiple basic software sets, etc.). In the first case there is only a single ECU according to the AUTOSAR ECU architecture

A given version of a RTE generator from a vendor - for an identical set of input files - shall reproduce, every time it is invoked, the same RTE code with the exception of time-related information in code comments, like 'generated at..',

and therefore only one RTE. In the second case there are multiple,

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Use Case:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-50-2"></span>c*()*

51 of 106

c*()*

on parameters).

<span id="page-50-0"></span>**[SRS\_Rte\_00065] Deterministic generation** d

which may differ.

–

and input information is used.

<span id="page-50-1"></span>**[SRS\_Rte\_00028] "1:n" Sender-receiver communication** d

*Dependencies:* [\[SRS\\_Rte\\_00131\]](#page-50-2) - "n:1" communication.

VFB Specification

**[SRS\_Rte\_00131] "n:1" Sender-receiver communication** d

*Dependencies:* [\[SRS\\_Rte\\_00028\]](#page-50-1) - "1:n" communication.

<span id="page-51-0"></span>**[SRS\_Rte\_00029] "n:1" Client-server communication** d

VFB Specification

The RTE shall support "n:1" sender-receiver communication.

scenarios with multiple-senders-single-receiver ("n:1"). *Rationale:* VFB Specification requires support for multiple-senders-one-receiver ("n:1")

is no coordination of requests between clients.

<span id="page-51-1"></span>**[SRS\_Rte\_00079] Single asynchronous client-server interaction** d

provided each is to different server operations.

5

— AUTOSAR CONFIDENTIAL —

*Dependencies:* VFB requires support multiple-clients-one-server ("n:1") but explicitly does not

Sender-receiver communication is message passing and the RTE shall support

The RTE shall support multiple-client-single-server ("n:1") client-server

Single-client-multiple-server ("1:n") communication is not required. Such communication raises issues about buffering and selection of results that are application dependent and therefore not considered to be the domain of the

require to support single-client-multiple-server ("1:n") communication

(function invocation) communication. Individual clients are independent - there

The fog light shall serve as backup for the brake light this can be implemented by one "fog light" - server switching fog light on/off and two clients, the "fog light"-client and the "brake light"-client both switching fog lights on and off for

The RTE shall support at most one asynchronous call at a time from a single operation in a required port categorized by a client-server interface (i.e. there can only be one outstanding request per "AsynchronousServerCallPoint"). Note that a single client can simultaneously have multiple outstanding requests

5

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

*Use Case:* –

*Type:* valid

*Rationale:* –

*Type:* valid

RTE.

different purposes.

VFB Specification

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

52 of 106

c*()*

c*()*

4

the reply, for example, through sequence numbers.

server's queue using first-in-first-out semantics.

*Rationale:* Requirement from VFB spec (4.1.4.2 Client-Server Communication)

trigger source to multiple trigger sinks ("1:n").

Restriction: This is only applicable for intra-ECU usage.

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Sporadic and non timing based periodic activation of Runnable Entities in

Software Component Template [\[4\]](#page-12-3)

VFB Specification [\[3\]](#page-12-2)

<span id="page-52-0"></span>**[SRS\_Rte\_00080] Multiple requests of servers** d

in the RTE or in COM.

interface has a dedicated queue.

<span id="page-52-1"></span>**[SRS\_Rte\_00162] "1:n" External Trigger communication** d

defined by the integrator.

different Software Components.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

53 of 106

c*()*

c*()*

*Dependencies:* – *Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* –

*Dependencies:* [\[SRS\\_Rte\\_00033\]](#page-32-1)

4 When a SW-component instance restarts it may receive a stale reply - replies to a request made before the component was restarted. The RTE shall forward stale replies and it is the job of the SW-component instance to detect and reject

Requirement from VFB spec (4.1.4.2 Client-Server Communication). There is

The RTE shall support the queuing of concurrent calls to a server (by different clients). A server specified using the "BUFFERING queue(n)" attribute may have queued requests from multiple clients. Requests shall be read from the

Depending on the RTE implementation the queue may be present in the either

Queues are applied at the operation level, i.e. each operation in a client-server

The RTE shall support the communication of External Trigger events from one

Document ID 083: AUTOSAR\_SRS\_RTE

The Runnable Entity(s) in the trigger sink(s) linked to the event shall be executed after occurrence of the event in a defined and deterministic order

no queuing (of parameters and return locations) on the client-side and therefore only one single outstanding request can be supported.

4

*Use Case:* Angle periodic triggering of the Mass Air Flow calculation for a combustion

The RTE shall support InterRunnableTriggering.

of Runnable Entities of the same component instance.

*Rationale:* Decoupling of calculation and processing sequences inside a Software

to process more time consuming exception handling.

A software component instance shall be able to explicitly trigger the execution

A time base triggered Runnable Entity which shall not exceed a certain WCET activates a second Runnable Entity of the same SW-C instance in case of error

External and internal trigger event communication shall support queuing the number of triggers issued by a trigger source. When the trigger source is informed of the end of execution of all triggered executable entities, the RTE shall (if any trigger is in the queue) dequeue a trigger by activating again the

There are use cases existing where it is important to queue the number of activations done by a trigger source when triggers are faster issued in the trigger source as the runnables in the trigger target can be activated.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

engine.

<span id="page-53-1"></span>**[SRS\_Rte\_00163] Support for InterRunnableTriggering** d

Component instance.

–

–

–

<span id="page-53-2"></span>**[SRS\_Rte\_00025] Static communication** d

**[SRS\_Rte\_00235] Support queued triggers** d

triggered executable entities.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

54 of 106

c*[\(RS\\_BRF\\_01328\)](#page-17-6)*

<span id="page-53-0"></span>c*[\(RS\\_BRF\\_01328\)](#page-17-6)*

*Type:* valid

*Rationale:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01328\)](#page-17-6)*

*Type:* valid

*Dependencies:* –

The RTE shall support only those communication connections known when the RTE is generated - the source(s) and destination(s) of all communication shall

Static communication is considered to include Application Software Component

access to the publisher-subscriber service - components are statistically configured to access the service and then subscribers are dynamically chosen

Dynamic communication is deemed too expensive (both at run-time and in code overhead) and would therefore limit the range of devices for which the

In AUTOSAR (and in COM) only static communication connections are

<span id="page-54-0"></span>**[SRS\_Rte\_00144] RTE shall support the notification of mode switches via**

*Rationale:* Use the flexibility and configuration mechanisms defined for AUTOSAR

permitted. If dynamic communication will be allowed in future, all specifications

RTE shall use the well defined mechanisms of AUTOSAR interfaces for the communication of active modes from the mode manager to the mode

AUTOSAR. Software Component Template. Version 1.04 - Final, 04 2005 (p.

The RTE generator shall detect, and reject where appropriate, the invalid deployment and communication configuration of application and basic software

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* The RTE is required to reject "invalid" configurations, e.g. wait point in category 1a or 1b Runnable Entity, interface incompatibility, .

5

— AUTOSAR CONFIDENTIAL —

*Type:* valid

be known statically.

RTE is suitable.

VFB Specification

have to be reworked.

dependent software component.

<span id="page-54-1"></span>**[SRS\_Rte\_00018] Rejection of invalid configurations** d

*Dependencies:* [\[SRS\\_Rte\\_00062\]](#page-37-3) - local access to basic software.

interfaces.

61, L 7-8)

components.

*Dependencies:* [\[SRS\\_Rte\\_00143\]](#page-33-1) *Use Case:* See [\[SRS\\_Rte\\_00143\]](#page-33-1)

from a statically configured set.

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* – *Use Case:* –

**AUTOSAR interfaces** d

*Type:* valid

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

55 of 106

c*()*

4

implementation is possible, if inefficient, for extended tasks).

A valid RTE cannot be generated for an invalid configuration.

The RTE generator shall reject the mapping of event-triggered and "communication triggered" Runnable Entities to the same basic task. (An

Multiple instantiation of a component where the "supportsMultipleInstantiation"

For example, AUTOSAR is required to be interoperable with "legacy ECUs" (Requirement RS\_Main\_00190, AUTOSAR\_MainRequirements\_v2.2\_r.doc, p. 32). The capabilities of such ECUs may not be precisely compatible with AUTOSAR and therefore some configurations, e.g. client-server communication

with the legacy ECU, should be rejected - that's an invalid configuration.

The RTE specification shall define standard naming conventions for all the symbols created by the RTE generator that are visible within the global

Creating symbol definitions within the global namespace using this naming convention is the exclusive right of the RTE generator. Application and/or basic

software components shall not create symbols defined by this naming

convention within the global namespace.

All symbols use the prefix "RTE".

*Rationale:* Prevents conflicts with symbols created by application and/or basic software

**[SRS\_Rte\_00164] Ensure a unique naming of generated types visible in the**

implementation within the global namespace is named uniquely.

*Rationale:* Prevent type conflicts within the global namespace caused by integration of

5

— AUTOSAR CONFIDENTIAL —

SWC provided from different suppliers.

The RTE shall define standard naming conventions for all the type symbols created by the RTE generator that are visible within the global namespace. The naming convention shall be defined in a way, that each type requiring an own

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* – *Use Case:* –

**global namespace** d

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-55-0)

*Description:*

*Supporting Material:*

*Description:*

56 of 106

<span id="page-55-1"></span>c*()*

<span id="page-55-0"></span>c*()*

flag is not set.

**[SRS\_Rte\_00055] RTE use of global namespace** d

namespace.

components.

4

**[SRS\_Rte\_00165] Suppress identical "C" type re-definitions** d

identical type definitions.

*Description:* The RTE generator shall suppress the re-definition of compatible type declarations resulting in identical "C" type definition.

*Use Case:* Improvement of code quality by avoidance of type re-definitions.

**the AUTOSAR data type is mapped to an AUTOSAR Standard Type** d

*Rationale:* ECU Extract can contain (compatible) type definitions which are resulting in the

<span id="page-56-1"></span>**[SRS\_Rte\_00166] Use the AUTOSAR Standard Types in the global namespace if**

*Rationale:* Improving code quality by avoidance of type casts in case of communication

with Basic Software and in case of library calls.

<span id="page-56-2"></span>**[SRS\_Rte\_00167] Encapsulate a Software Component local name space** d

5

— AUTOSAR CONFIDENTIAL —

Enabling stricter type checking and suppress compiler errors/warnings.

The RTE shall suppress the re-declaration of AUTOSAR data types mapped to the AUTOSAR Standard Types and shall use directly the AUTOSAR Standard

The RTE generator shall encapsulate a Software Component local name space for declarations and definitions for APIs and types related to one Software

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:* –

<span id="page-56-0"></span>c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

57 of 106

–

–

Types instead.

Component.

–

*Supporting Material:*

4

the names used within the global namespace.

<span id="page-57-0"></span>**[SRS\_Rte\_00252] Encapsulate a BSW Module local name space** d

*Use Case:* Support embedding of SW-Components in different ECUs by avoiding type

*Description:* The RTE generator shall encapsulate a BSW Module local name space for

*Use Case:* Support embedding of BSW Modules in different ECUs by avoiding type

can be ensured by the BSW Module provider.

*Rationale:* From a BSW Module providers point of view this is the only name space which

*Description:* The RTE generator shall support SW-Components and BSW Modules created

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

ANSI/ISO 9899-1989, "Programming Languages - C"

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

declarations and definitions for APIs and types related to one BSW Module.

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-55-0), [\[SRS\\_Rte\\_00087\]](#page-94-2)

*Dependencies:* [\[SRS\\_Rte\\_00055\]](#page-55-0), [\[SRS\\_Rte\\_00087\]](#page-94-2)

conflicts.

<span id="page-57-1"></span>**[SRS\_Rte\_00126] C language support** d

using 'ANSI C'.

**[SRS\_Rte\_00138] C++ language support** d

*Rationale:* Support common used programming language.

–

conflicts.

–

From a SW-C providers point of view this is the only name space which can be ensured by the SW-C provider. Therefore the RTE Generator has to provide the mapping from the SW-C locally used names within the application header file to

*Rationale:*

*Supporting Material:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-57-2"></span>c*()*

58 of 106

c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Description:* The RTE generator shall support SW-Components and BSW Modules created

ISO/IEC 14882-1998, "Programming Languages - C++"

The hiding of signatures is desirable for two reasons:

component is compiled, such as the instance name.

*Description:* The RTE generator shall accept input consisting of zero or more

*Rationale:* It is not reasonable to expect input as a single file. The RTE generator shall

5

— AUTOSAR CONFIDENTIAL —

collect information from multiple input files and check their consistency.

Document ID 083: AUTOSAR\_SRS\_RTE

The RTE specification shall define a standard naming convention for all RTE API artifacts visible by a component author that are created by the RTE

The names of RTE API artifacts shall not include the component instance

The names of generated RTE functions may be long (to ensure name uniqueness) and therefore unwieldy for users to reference directly.

The generated function name may include information not known when the

At the point the component is written the component instance name is not defined (deployment has not be performed) and therefore the component instance name cannot be included in the API. However, the instance name is required by the RTE generator when actually generating the RTE to ensure name uniqueness and therefore the RTE generator shall implement a well-defined API mapping from the RTE API to the generated RTE API

The requirement for an API mapping enables the signature of generated RTE functions to be hidden from users and permits targeted optimization depending

Specification of the Virtual Functional Bus [\[3\]](#page-12-2)

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

59 of 106

*Dependencies:* – *Use Case:* –

*Type:* valid

c*()*

using ISO C++.

<span id="page-58-0"></span>**[SRS\_Rte\_00051] RTE API mapping** d

generator.

on configuration.

names.

functions.

<span id="page-58-1"></span>**[SRS\_Rte\_00048] RTE Generator input** d

databases/files.

*Rationale:* Support common used programming language.

4

• Provide the System description in a separate input file.

• Provide each Software Component type description in a separate input

• Be prepared to not find any input file and provide proper error reporting.

AUTOSAR design flow does not restrict input to one source and therefore RTE

The RTE generator shall provide a configuration option specifying the overall design goal of the generated RTE - minimizing memory and/or run-time

Unfortunately, the different feasible directions of optimizations can contradict each other and only a trade-off close to the overall design goal can be found. But this may sufficient in order to meet the constraints of the ECU or the mapping of that special functionality to the ECU is not possible, anyway. Thus, this requirement requests that the RTE generator should be able to generate RTEs that fit on a wide a range of devices as possible (obviously depending on

VFB\_C20 - Rephrased since requirement is inherently untestable - one can never know when requirements have been minimized (e.g. local minima). However, rejection does not absolve an implementation from a general

The test is - does the generated RTE fit for the ECUs resources, but not more!

*Dependencies:* –

file.

**[SRS\_Rte\_00023] RTE Overheads** d

overhead.

*Type:* valid

generator must be flexible.

configuration and component deployment).

*Use Case:* The RTE generator shall generate RTEs for the ECUs needs with respect to the given resources (processor speed, memory, etc.).

*Description:* The RTE shall support AUTOSAR software components where the source is

*Rationale:* AUTOSAR software components as source-code increase the optimization

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

available ("source-code software components").

requirement to be "efficient" with ECU resources.

<span id="page-59-1"></span>**[SRS\_Rte\_00024] Source-code AUTOSAR software components** d

potential for the generated RTE.

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

60 of 106

<span id="page-59-0"></span>c*()*

4

*Description:* The RTE shall support AUTOSAR software components where only the object code ("binary-code software components") is available. *Rationale:* Binary-code AUTOSAR software components are required for IP hiding.

Support for binary-code AUTOSAR software components requires the same

The RTE generator should provide optimized communication when the source-code of an Application Software Component is available.

[\[SRS\\_Rte\\_00023\]](#page-59-0) - minimize overheads, has been rephrased from the specification of VFB\_C20 to be testable. This requirement is considered testable provided the "contemporary" solution is suitable for comparison.

known when a binary-code component is compiled.

**[SRS\_Rte\_00027] VFB to RTE mapping shall be semantic preserving** d

Optimizations envisaged include elimination of the RTE for that communication

Conversion of intra-task S-R communication to direct variable write. This can only be performed for source-code components since the deployment is not

VFB\_C20 requires that optimizations should enable the RTE to impose zero

When comparing solutions, one should make sure that the AUTOSAR system

Document ID 083: AUTOSAR\_SRS\_RTE

overhead when compared with "contemporary" implementations.

example, by using the "SupportsMultipleInstantiation" attribute of the

has the same features as the "contemporary solution", for

— AUTOSAR CONFIDENTIAL —

Software Component Template [\[4\]](#page-12-3)

<span id="page-60-0"></span>**[SRS\_Rte\_00140] Binary-code AUTOSAR software components** d

Software Component Template [\[4\]](#page-12-3)

compiler type and compiler version.

<span id="page-60-1"></span>**[SRS\_Rte\_00083] Optimization for source-code components** d

*Supporting Material:*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* VFB\_C20

channel.

"Implementation" class.

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

<span id="page-60-2"></span>c*()*

61 of 106

c*()*

c*()*

*Type:* valid

*Dependencies:* –

*Type:* valid

VFB\_C10

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

62 of 106

c*[\(RS\\_BRF\\_01568\)](#page-17-7)*

*Dependencies:* –

<span id="page-61-1"></span>c*()*

*Description:* The RTE generator shall configure the RTE to implement the specified communication paths while retaining their semantics.

required to be semantic preserving.

**[SRS\_Rte\_00190] Support for variable-length Data Types** d

• primitive byte arrays

terminated.

<span id="page-61-0"></span>**[SRS\_Rte\_00234] Support for Record Type sub-setting** d

–

• strings

than 8 bytes but has a fixed maximum size). The variable length support shall be applicable to

ECU resources will be allocated by this approach.

bandwidth in case of not used but reserved space.

• Transferring (variable) strings to a display.

The mapping from VFB model expressed in the XML input to generated RTE is

This requirement applies regardless of whether communication is done by COM, by the RTE directly or if the RTE generator optimizes the generated RTE

The RTE shall support the transfer of data with variable size (could be bigger

The support of variable length data allows a more efficient utilization of resources in the ECU and on the communication busses. It also supports the implementation of dynamic communication protocols (like SAE J1939). Handling of strings with always a fixed length is not preferable, since a lot of

The usage of an always fixed size would result in wasting runtime and

sizes will complicate the APIs and waste configuration freedom.

ECU's, e.g. Central ECU and Instrument Cluster. • Transferring the content of a received SMS to display it.

— AUTOSAR CONFIDENTIAL —

The alternative usage of a couple of interfaces and signals to serve different

• Primitive byte arrays which are similar to strings but are not zero

• Transferring message and information strings of variable length between

Document ID 083: AUTOSAR\_SRS\_RTE

to bypasses the RTE completely for certain communication paths.

*Use Case:* The RTE generator is not permitted to modify the semantics of communication, for example, converting synchronous to asynchronous.

The RTE shall support that ports are connected which are typed by different interfaces and where the elements of the provide port are typed by composite data types which composite elements are mapped to elements of the require port. Hereby the require port might contain only a sub set of the elements

Since the handling of data in a consistent manner requires using a record type, it shall be allowed at the receiver of a RecordType to only receive a sub-set of the sent record data elements. Since different receivers do require a different

4 wheel speed signals and the movement direction signal are provided in one record. If a receiver is only interested in the movement direction information all of the other information from this record does not have to be considered at this

The RTE shall provide a mechanism for making requests for explicit sending of

data-element in a provided port. Using the DataSendPoint, a Runnable Entity

data-element (which may cause an immediate send depending on component

[\[SRS\\_Rte\\_00134\]](#page-28-2), [\[SRS\\_Rte\\_00128\]](#page-63-0) and [\[SRS\\_Rte\\_00129\]](#page-62-1) - The current SwCT and VFB specifications require that the Runnable Entity is of cat 2 for explicit sending. This situation is being revised so that cat 1b and 2 will be able

AUTOSAR signals (i.e. an implementation of DataSendPoint). The DataSendPoint of a Runnable Entity references an instance of a

can use an explicit RTE API call to write new values of the specified

*Type:* valid

contained in the provide port.

sub-set of the provided data.

and communication configuration).

Software Component Template [\[4\]](#page-12-3)

VFB Specification [\[3\]](#page-12-2)

<span id="page-62-1"></span>**[SRS\_Rte\_00129] Implicit Sending** d

*Rationale:* Implementation of internal component model from VFB Specification.

to access DataSendPoints (e.g. extended to cat 1b).

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

specific receiver.

–

<span id="page-62-0"></span>**[SRS\_Rte\_00098] Explicit Sending** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Supporting Material:*

c*()*

63 of 106

*Use Case:* –

c*()*

*Dependencies:* –

*Type:* valid

The RTE shall provide a mechanism for the implicit sending of data elements. The mechanism shall grant write-access to a data element of a provided port

potentially modify the DataElement in the pPort. The Runnable Entity has free access to the data-element while it is running but the Runnable Entity should

When using DataWriteAccess the new values of the data-element are made available, by the RTE, when the Runnable Entity returns. Depending on the configuration the RTE may either have nothing to do or it may need to actually

The RTE shall provide a mechanism for the implicit reception of data elements. The mechanism shall grant read-access to a data element of a required port that will not be modified by the RTE and may be freely read until the Runnable

The presence of DataReadAccess means that the Runnable Entity will require access to the DataElement in the rPort. The Runnable Entity expects that the contents of this data does not change during execution of the Runnable Entity.

[\[SRS\\_Rte\\_00134\]](#page-28-2) and [\[SRS\\_Rte\\_00129\]](#page-62-1) - Previous SwCT and VFB specifications required that the Runnable Entity is (at most?) of cat 1b. This situation is being revised so that cat 1a are allowed to access DataReadAccess

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

The presence of DataWriteAccess means that the Runnable Entity will

ensure that the data-element is in a consistent state when it returns.

[\[SRS\\_Rte\\_00134\]](#page-28-2) and [\[SRS\\_Rte\\_00128\]](#page-63-0) - Previous SwCT and VFB specifications required that the Runnable Entity is (at most?) of cat 1b. This situation is being revised so that cat 1a are allowed to access DataReadAccess

that may be freely changed until the Runnable Entity returns.

initiate sending of the data element.

Software Component Template [\[4\]](#page-12-3)

and DataWriteAccess.

VFB Specification [\[3\]](#page-12-2)

<span id="page-63-0"></span>**[SRS\_Rte\_00128] Implicit Reception** d

Entity returns.

and DataWriteAccess.

VFB Specification [\[3\]](#page-12-2)

<span id="page-63-1"></span>**[SRS\_Rte\_00141] Explicit Reception** d

Software Component Template [\[4\]](#page-12-3)

*Rationale:* Implementation of internal component model from VFB Specification.

*Type:* valid

*Description:*

*Dependencies:*

*Supporting Material:*

*Description:*

c*()*

*Use Case:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Dependencies:*

*Supporting Material:*

c*()*

64 of 106

The RTE shall provide a mechanism for making requests for explicit reception

The RTE API shall support wait points at which Runnable Entities will block

A category 2 Runnable Entity shall, through the RTE API, be able to suspend

This requirement does not mean that "wait points" shall be explicitly specified in the API and could be satisfied by blocking calls that suspend the caller until an

its execution (i.e. block) until a well-defined event occurs.

*Rationale:* Runnable Entities need to be able to suspend execution (block) until a defined

This requirement is a special case of [\[SRS\\_Rte\\_00027\]](#page-60-2).

The RTE Generator shall provide a compatibility operating mode that guarantees compatibility between different RTE implementations both for

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

event (defined in the VFB meta-model) occurs.

• Waiting for the arrival of data • Waiting for the return of a call

source code and object code components.

Software Component Template [\[4\]](#page-12-3)

of AUTOSAR signals (i.e. an implementation of DataReceivePoint). The DataReceivePoint of a Runnable Entity references an instance of a data-element in a required port. Using the DataReceivePoint, a Runnable Entity can use an explicit RTE API call to receive new values of the specified

data-element (e.g. the 'next' value is read out of the local queue).

*Rationale:* Implementation of internal component model from VFB Specification.

*Dependencies:* [\[SRS\\_Rte\\_00134\]](#page-28-2), [\[SRS\\_Rte\\_00128\]](#page-63-0), [\[SRS\\_Rte\\_00098\]](#page-62-0), and

<span id="page-64-0"></span>**[SRS\_Rte\_00092] Implementation of VFB model "waitpoints"** d

until an "RTEEvent" occurs.

event occurs.

*Dependencies:* [\[SRS\\_Rte\\_00027\]](#page-60-2)

<span id="page-64-1"></span>**[SRS\_Rte\_00145] Compatibility mode** d

[\[SRS\\_Rte\\_00129\]](#page-62-1)

VFB Specification [\[3\]](#page-12-2)

*Type:* valid

*Use Case:* –

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

65 of 106

*Type:* valid

c*()*

c*()*

4

*Description:* The RTE Generator may provide a vendor operating mode allowing

for an additional reduction of the RTE overhead.

<span id="page-65-1"></span>**[SRS\_Rte\_00148] Support "Specification of Memory Mapping"** d

*Rationale:* To allow the integration of several software modules in one ECU.

<span id="page-65-2"></span>**[SRS\_Rte\_00149] Support "Specification of Compiler Abstraction"** d

Specification of Memory Mapping [\[7\]](#page-12-6)

implementations.

*Description:* The document "Specification of Memory Mapping" shall be supported by RTE

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

vendor-specific optimizations.

integration environment.

*Dependencies:* [\[SRS\\_Rte\\_00146\]](#page-65-0)

<span id="page-65-0"></span>**[SRS\_Rte\_00146] Vendor mode** d

*Dependencies:* [\[SRS\\_Rte\\_00145\]](#page-64-1)

–

–

For IP hiding purposes a component may be delivered as object code only. Then it has to be precompiled against a header file created by an RTE implementation that may not be the RTE implementation that is used in the

The vendor mode does not need to rely on predefined data structures and gives the individual RTE implementations the freedom for further optimizations

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

66 of 106

c*()*

*Use Case:* –

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:* The document "Specification of Compiler Abstraction" shall be supported by

*Description:* The document "Specification of Platform Types" shall be supported by RTE

**[SRS\_Rte\_00151] Support RTE relevant requirements of the "General Require-**

Modules" shall be supported by RTE implementations: [SRS\_BSW\_00007] [SRS\_BSW\_00101] [SRS\_BSW\_00161] [SRS\_BSW\_00300] [SRS\_BSW\_00305] [SRS\_BSW\_00307] [SRS\_BSW\_00308] [SRS\_BSW\_00310] [SRS\_BSW\_00312] [SRS\_BSW\_00326] [SRS\_BSW\_00327] [SRS\_BSW\_00330] [SRS\_BSW\_00336] [SRS\_BSW\_00337] [SRS\_BSW\_00338] [SRS\_BSW\_00342] [SRS\_BSW\_00345] [SRS\_BSW\_00346] [SRS\_BSW\_00347] [SRS\_BSW\_00353] [SRS\_BSW\_00397] [SRS\_BSW\_00399] [SRS\_BSW\_00400] [SRS\_BSW\_00405] [SRS\_BSW\_00407] [SRS\_BSW\_00415] [SRS\_BSW\_00447]

requirements needs to be taken into account for the RTE.

— AUTOSAR CONFIDENTIAL —

<span id="page-66-2"></span>**[SRS\_Rte\_00171] Support for fixed and constant data** d

The following requirements of the "General Requirements on Basic Software

General Requirements on Basic Software Modules [\[10\]](#page-12-9), only a subset of the

Document ID 083: AUTOSAR\_SRS\_RTE

Specification of Compiler Abstraction [\[8\]](#page-12-7)

**[SRS\_Rte\_00150] Support "Specification of Platform Types"** d

Specification of Platform Types [\[9\]](#page-12-8)

RTE implementations.

implementations.

**ments on Basic Software Modules"** d

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

67 of 106

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-66-1"></span>c*()*

<span id="page-66-0"></span>c*()*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_01816\)](#page-17-4)*

*Type:* valid

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

68 of 106

<span id="page-67-2"></span>c*[\(RS\\_BRF\\_01304\)](#page-16-7)*

c*()*

between SWCs.

several SWCs.

avogadro).

access.

*Dependencies:* [\[SRS\\_Rte\\_00176\]](#page-34-0)

–

*Description:* The RTE shall support the access to fixed and constant data shareable

*Rationale:* SWCs shall be able to access fixed data which are commonly defined for

*Use Case:* Definition of general constant values to be used by many SWCs (like pi,

*Description:* The RTE shall protect the data defined in NvBlockComponentType against

concurrent write and read access (by SWCs or NVRAM Manager).

The data of a NvBlockComponentType is shared amongst SWCs (and also with the NVM). The data needs to be protected against concurrent write and read

In case of Sender Receiver communication with last is best semantics, if the configuration requires, RTE shall support an update flag that indicates whether there has been an update of the data since the last read operation from the Software Component to the data element. The update flag shall be set during reception of the data by the RTE and reset during the read operation from the

This allows a Runnable Entity - that is, e.g., triggered by the FlexRay cycle - to

It shall be possible to refrain from re-reading the data element, if the data is not

Document ID 083: AUTOSAR\_SRS\_RTE

take action depending on the availability of new data.

— AUTOSAR CONFIDENTIAL —

<span id="page-67-0"></span>**[SRS\_Rte\_00178] Data consistency of NvBlockComponentType** d

Software Component Template [\[4\]](#page-12-3)

<span id="page-67-1"></span>**[SRS\_Rte\_00179] Support of Update Flag for Data Reception** d

software component.

*Rationale:* Allows polling for updates.

updated.

–

*Dependencies:* [\[SRS\\_Rte\\_00110\]](#page-85-1)

The RTE shall support the RTE-Status "never received". This is the new initial status of each data element for which it is configured. This initial status will be

With the support of variant handling it is also possible to leave some variation until the RTE generation. Then the RTE Generator needs to support the

• Using the same ECU (hardware and software) for several vehicle lines. This leads to different communication matrices, which need to be used depending in which vehicle line the ECU is build in. Also the functionality

compatible interfaces to implement the sum of the system functionality.

• A project can choose out of different existing implementations of AUTOSAR SWCs respectively SW-compositions with same or

The RTE shall support the generation of the Application Software Component header file where "PreCompileTime" or "PostBuildLoadable" variability is left

Some variability may be defined as having the binding time "PreCompileTime" or "PostBuildLoadable". This variability has to be represented in the generated

Document ID 083: AUTOSAR\_SRS\_RTE

**[SRS\_Rte\_00184] RTE Status "Never Received"** d

<span id="page-68-0"></span>**[SRS\_Rte\_00191] Support for Variant Handling** d

cleared when the first reception occurs.

system start or partition restart.

Variant Handling mechanism.

resolution of these variation points.

*Rationale:* This additional status establishes the possibility to check, whether a data

element has been changed since system start or partition restart.

*Use Case:* Get the information whether involved data have been received at any time since

*Description:* The RTE shall support the resolution and implementation of the AUTOSAR

may be slightly different in each vehicle line.

This addresses pre-built variant handling.

<span id="page-68-1"></span>**[SRS\_Rte\_00201] Contract Phase with Variant Handling support** d

application software component header file.

5

— AUTOSAR CONFIDENTIAL —

open and shall be resolved later.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01616\)](#page-17-8)*

*Type:* valid

*Dependencies:* –

–

–

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

69 of 106

c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

4

*Description:* The RTE generator shall be able generate arrays whose size is depending on a

"Length of Arrays, size of Calibration Axis": depending on the system, the number of cylinders varies, values required per cylinder are combined in arrays

The RTE shall support the configuration - post-build time - a software

When the SWC does not run, the RTE needs to behave as if the software component does not exist, therefore all RTE events for that SWC's Runnable

*Rationale:* Software supporting a variable - but fixed during runtime - number of entities.

<span id="page-69-1"></span>**[SRS\_Rte\_00204] Support the selection / de-selection of SWC prototypes** d

*Dependencies:* The behavior of a "deselected" SW-Component prototype shall be defined.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

benefit from the binding during compiling.

The existence of a Port is specified to be variable with a binding time "PreCompile". Then in the application software component header file the corresponding APIs could be wrapped in #IFDEFs so the compiler can actually

When the binding time is PostBuildLoadable the application software component header file shall consider the superset of all possible variants.

*Dependencies:* –

–

–

<span id="page-69-0"></span>**[SRS\_Rte\_00202] Support for array size variants** d

model attribute.

*Dependencies:* This shall be resolved until "PreCompile" time.

component to run or not.

*Rationale:* Handling of optional functionality.

–

*Use Case:* Disabling trailer functionality if not used.

Entities shall be suppressed.

<span id="page-69-2"></span>**[SRS\_Rte\_00206] Support the selection of a signal provider** d

to implement scalable algorithms.

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

70 of 106

c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

*Description:* RTE shall support selection of a signal provider at "PostBuildLoadable" time.

**[SRS\_Rte\_00207] Support N to M communication patterns while unresolved vari-**

1:N or N:1 communication shall be possible.

one publisher is actually sending the data.

*Rationale:* Allow an easy access to data natively supported by Com.

This shall be available for PostBuildLoadable variants.

**[SRS\_Rte\_00231] Support native interface between Rte and Com for Strings and**

— AUTOSAR CONFIDENTIAL —

source post-build loadable.

to the ECU.

via the network.

**ations are affecting these communications** d

–

–

Com.

–

The provider of a signal could come from one/several internal software

component, or via a network signal. The RTE shall support the selection of the

Support variants where the source of a signal can be either internal or external

A system where in one variant the temperature sensor is connected to the local ECU and is available locally, another variant the temperature value is provided

In a system N:M communication shall be allowed when this communication is subject to a variation point. After all affecting variants have been resolved only

Some variants will have multiple components publish the same data. The receivers require the data from any publisher. But after variant resolving only

Com does support the sending / receiving of an array of uint8 natively. The Rte shall use this native interface if the communicated data type is supported by

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* valid

*Dependencies:* –

<span id="page-70-0"></span>c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-70-1"></span>c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

*Dependencies:* – *Use Case:* –

**uint8 arrays** d

*Description:*

*Supporting Material:*

<span id="page-70-2"></span>c*()*

71 of 106

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**[SRS\_Rte\_00232] Synchronization of runnable entities** d

The RTE shall support the synchronization of runnable entities.

*Rationale:* In some cases, multiple sensors or actuators have to be acquired or driven by different runnable entities at the same point of time.

**[SRS\_Rte\_00238] Allow enabling of RTE-Feature to get the activating Event of**

*Rationale:* The Executable Entity's code shall be able to identify the actually activating

It is possible to request the activation of one Executable Entity by several Events. It shall be possible to identify the activating Event during the execution

A Executable Entity is defined to be activated by a "TimingEvent" as well as by a "DataReceivedEvent". During the execution of the Executable Entity the code needs to distinguish which activation source actually triggered the execution.

The RTE shall provide support for implementation of software component

A bypass consists in reading/modifying/writing a data for testing or rapid

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* To support the integration on a standard RTE of different implementations of

5

— AUTOSAR CONFIDENTIAL —

Event which caused the current execution of this Executable Entity.

activated, set, etc...) at the same point of time.

*Dependencies:* Global time service for synchronization over ECU is required.

synchronized between ECUs.

of the activated Executable Entity.

–

–

<span id="page-71-1"></span>**[SRS\_Rte\_00244] Support for bypass** d

bypass.

prototyping purpose.

bypass tools and software.

*Use Case:* On a Flexray cluster, some processus are time triggered and shall be

Synchronization means that the mechanisms that implement the runnable entity activation (OsAlarm, OsTask, OsEvent, etc...) are triggered (expired,

Synchronization shall be possible even if runnable entity are mapped to

different OsTasks, different OsPartitions, different cores or even different ECUs.

*Type:* valid

*Description:*

*Supporting Material:*

<span id="page-71-0"></span>c*[\(RS\\_BRF\\_01216\)](#page-16-8)*

**Executable Entity** d

*Dependencies:* –

*Type:* valid

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

72 of 106

c*()*

*Type:* valid

4

A Rapid Prototyping tool/software vendor provides an implementation that can be integrated on a standard RTE. A Tier 1 supplier integrates the Rapid

Prototyping software in an AUTOSAR ECU. The Rapid Prototyping tool is used by an OEM on the ECU provided by the Tier 1 supplier to evaluate/test new

A "hookable" flag attached to data permits the RTE generator to enable RP preparation for the data element and thus ensure that resources are only

"Interesting" signals generated/consumed by SWCs are prepared for RP and subsequently made available for presentation to RP tool users by the RTE

The write-read pattern results in the RTE generator writing each associated RP prepared data element to a RP buffer and subsequently reading from the RP

These modifications ensure that if an RP tool patches the write to the RP buffer then the value that is written by the RP tool to the RP buffer will be used by subsequent RTE generated code instead of the actual API parameter.

Document ID 083: AUTOSAR\_SRS\_RTE

An RP tool intercepts writes to the RP global buffer and uses bypass functionality to change the written value. Since the RTE no longer uses the original but performs subsequent reads from the RP global buffer it will use the

— AUTOSAR CONFIDENTIAL —

*Dependencies:* –

control algorithms.

<span id="page-72-0"></span>**[SRS\_Rte\_00254] Selectable RP Preparation** d

generator.

<span id="page-72-1"></span>**[SRS\_Rte\_00255] RP Memory Interface** d

–

<span id="page-72-2"></span>c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

–

*Description:* The RTE shall support selectable data preparation for RP.

allocated where they are required.

*Description:* The RTE shall support a write-read access pattern for RP prepared data.

buffer rather than the data element.

value as modified by the RP tool.

–

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

73 of 106

c*[\(RS\\_BRF\\_01393\)](#page-17-10)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01392\)](#page-17-9)*

*Type:* valid

*Dependencies:* –

**[SRS\_Rte\_00256] Conditional Bypass** d

–

c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

<span id="page-73-0"></span>**[SRS\_Rte\_00257] RunnableEntity Bypass** d

side-effects.

be compared.

**[SRS\_Rte\_00258] RTE Generated Service Points** d

*Description:* The RTE shall support the generation of service points.

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

–

<span id="page-73-1"></span>c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

*Description:* The RP memory interface provided by the RTE shall support the enabling or

*Use Case:* Algorithm under test, i.e. the bypass functionality, is erroneous and the original

*Description:* The RTE generator shall support disabling the execution of runnable entities.

RP enables the bypass of existing functionality and therefore it may be necessary to disable the original runnable entity to prevent unwanted

The enable/disable decision is dynamic and may be selected by, for example, calibration tools, either prior to system start or change during run-time. The conditional execution of the original RunnableEntity is unrelated to the normal conditionality of the invocation, e.g. due to the presence of pre-scalers created by the RTE generator when multiple RteEvents are mapped to the task.

The introduction of bypass functionality replaces an existing algorithm and to reduce system load the original algorithm is not executed. The switch between the two algorithms occurs during run-time so that the behavior of the two can

entity and thus disable the bypass functionality.

RP enables the bypass of existing functionality however the selection is dynamic and therefore it may be necessary to re-enable the original runnable

disabling of bypass functionality.

algorithm must be re-enabled.

*Type:* valid

*Dependencies:* –

*Type:* valid

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

74 of 106

*Dependencies:* –

*Type:* valid

4

(typically a BSW module, not a SwServiceComponentType).

*Description:* The RTE generator shall support manually inserted service points within SWCs.

In this scenario the service function signature of the BSW that provides the service is known by the SWC developer and manually inserted into the SWC's code when it is developed. The description of these service points is both an input to, and output from, the RTE generator however the generator's role is restricted to validating the manual service points do not conflict with the

Note that there is no requirement for the RTE generator to insert calls within generated code for manually inserted service points. However the RTE generator must ensure that the description of the SWC's service hooks is

A SWC developer implements the service function calls at the required positions within the RunnableEntity's code, typically one right before and a second one right after every area to be prepared for bypassing. This mechanism might be used in migration scenarios where a RunnableEntity

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

the stimulation occurs.

bypass values.

<span id="page-74-0"></span>**[SRS\_Rte\_00259] Manually Inserted Service Points** d

generated service points.

exported for subsequent tools.

contains multiple functionality.

–

c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

–

c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

<span id="page-74-1"></span>**[SRS\_Rte\_00260] RP Interface Documentation** d

transferred to/from the RP tool.

A service point is a call of a service function provided by the service component

Data is sampled and/or stimulated at service points. During either sampling or stimulation the data is read and/or written from the memory associated with the data to/from a local buffer during the execution of the service point and hence

A service point placed before a runnable entity can be used to trigger the RP system. A service point placed after a runnable entity can be used to sample

The service function is responsible for sampling (reading) and stimulating (writing) the bypass data. The action of sampling may then trigger the RP system to perform the bypass (this may involve the communication of the sampled data to an external system for computation) ready for reading when

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

75 of 106

*Dependencies:* –

*Dependencies:* –

*Type:* valid

The RP interface documentation shall describe the elements of the RP memory interface provided by the RTE and their relationship to the bypassed SWCs and

The RP interface documentation provides the standardized mechanism for an RP tool to determine the use of memory, e.g. buffers and flags, of the RP

(including their relationship to SWCs) and their usage (e.g. the use as pre- and

The RP interface documentation describes the symbol of the buffer used by the RP memory interface to implement the write-read cycle. Using this information, along with address information from the linker output, the RP tool can provide

The Rte shall execute transformer chains for SWC communication for Senders,

Modification or extension of data is often necessary within the communication between Software Components in inter-ECU communication in a way which is

Extend the data with checksums which are created at the sender's and checked

Receivers, Servers and Clients of Sender/Receiver and Client/Server

Serialize complex data which are sent over a communication bus and

**[SRS\_Rte\_00248] The Rte shall provide the buffer for the data transformation** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

The same documentation also describes the generated service points

<span id="page-75-0"></span>**[SRS\_Rte\_00247] The Rte shall execute transformer chains for SWC communi-**

*Type:* valid

service points.

prepared RTE.

post-hooks).

–

c*[\(RS\\_BRF\\_01393,](#page-17-10) [RS\\_BRF\\_01394\)](#page-17-11)*

–

direct access to the buffer.

inter-ECU communication.

at the receiver's side RTE.

transparent for the Software Components.

de-serialized them at the receiver's RTE.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**cation** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

76 of 106

<span id="page-75-1"></span>c*[\(RS\\_BRF\\_01316\)](#page-16-2)*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Use Case:* –

<span id="page-76-1"></span>c*[\(RS\\_BRF\\_01316\)](#page-16-2)*

*Type:* valid

*Dependencies:* SRS\_Rte\_00247

*Dependencies:* SRS\_Rte\_00247

**munication within one ECU** d

*Type:* valid

*Dependencies:* –

–

–

–

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**SWCs** d

77 of 106

<span id="page-76-2"></span>c*[\(RS\\_BRF\\_01316\)](#page-16-2)*

c*[\(RS\\_BRF\\_01316\)](#page-16-2)*

*Description:* The Rte shall provide the buffer for the data transformation.

**[SRS\_Rte\_00249] The Rte shall provide transformation errors to the SWCs** d

*Description:* The Rte shall provide transformation errors to the SWCs to enable them to

*Use Case:* Safety related SWCs want to distinguish between deserialization error and

*Rationale:* SWCs are not only interested in the fact that communication failed but they also

<span id="page-76-0"></span>**[SRS\_Rte\_00253] The RTE shall execute data transformation for SWC/BSW com-**

*Description:* The Rte shall execute data transformation for SWC/BSW communication for

**[SRS\_Rte\_00250] The Rte shall provide size indications of variable size arrays to**

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Senders, Receivers of Sender/Receiver intra-ECU communication.

Transformation of data is often necessary within the communication between Software Components or Basic Software Modules in intra-ECU communication

Transform different representations of data structures between Software Components or Basic Software Modules within one ECU - e.g. between

transformers work on.

react accordingly to errors.

failed checksum checking.

in a transparent way.

NvBlockSwComponentType and DCM.

Data Transformation requires space to be executed on. As the Rte coordinates

might need more detailed information which transformer failed with which error.

the execution of transformers, also the Rte has to provide the buffer the

*Type:* valid

the receiver. *Dependencies:* SRS\_Rte\_00202, SRS\_Rte\_00247

–

*Dependencies:* SRS\_Xfrm\_00106

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-18-1)*

<span id="page-77-2"></span>**4.1.8 VFB Tracing**

*Type:* valid

*Use Case:* DLT, Debugging

*Description:*

*Supporting Material:*

78 of 106

<span id="page-77-3"></span>c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

<span id="page-77-0"></span>c*[\(RS\\_BRF\\_01316\)](#page-16-2)*

*Type:* draft

*Description:* The Rte shall provide size indications of variable size arrays to SWCs.

*Use Case:* Bus load efficient transmission of arrays with a variable size.

**[SRS\_Rte\_00261] The RTE shall support optional struct members.** d

<span id="page-77-1"></span>**[SRS\_Rte\_00005] The RTE generator shall support "trace" builds** d

*Rationale:* Allow monitoring of VFB communication and runtime behavior.

— AUTOSAR CONFIDENTIAL —

statically during RTE generation.

*Dependencies:* [\[SRS\\_Rte\\_00045\]](#page-77-3), [\[SRS\\_Rte\\_00008\]](#page-78-0)

VFB90, VFB\_C10

*Description:* The RTE shall support optional struct members.

during serialization.

SWCs which send variable size arrays to other SWCs are the only instances which know how many elements of the variable size array are filled with valid data. These SWC can indicate the number of valid elements to the Rte. Then, the Rte can consider that information and transmit only the valid elements to

A support for optional members in the RTE allows that the SOME/IP

Transformer can use this information to skip members which are not available

Optional members are helpful in large data structures where not all members exist at the same time. The provider only has to provide members which are currently available. Only this data needs to be transferred to a consumer.

If the RTE provides means for tracing which cost additional RAM and/or ROM and/or RUNTIME in the ECU. It shall be possible to switch these features off

Document ID 083: AUTOSAR\_SRS\_RTE

In 'trace' build the RTE implementation shall provide a standardized interface to

When in 'trace' build the RTE generator inserts hook calls at interesting points (e.g. API invocation, interactions with COM, task start, Runnable Entity start,

existing trace tools quickly - this will promote the adoption of AUTOSAR ECUs.

The VFB tracing interface shall be configurable to interface with the AUTOSAR

If the RTE is configured for tracing communication across the VFB, it shall be possible to detail the configuration of the RTE for what has to be logged and

VFB Specification (VFB90); VFB Specification V1.03, Sect. 4.4.3, p. 94 An RTE implementation can define 'null' implementations of the hooks - to enable an RTE to build - but then permit them to be re-implemented by tool vendors to target vendor specific interfaces to standard tracing tools.

make data values and events available to VFB tracing tools.

*Rationale:* By defining a standardized VFB tracing interface tool vendors can adapt

Diagnostic Log and Trace [\[11\]](#page-12-10) functionality.

*Rationale:* Tracing only of interesting signals/activations/system states, to reduce

*Description:* The RTE Generator shall be able to support multiple trace clients for the same

*Rationale:* It shall be possible to configure several trace functions on the same trace event.

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* The Debugger and the Diagnostic Log and Trace (DLT) are interested in the

The individual trace functions shall not need to know about each other.

Document ID 083: AUTOSAR\_SRS\_RTE

overhead in RAM+RUNTIME.

VFB Specification (VFB90)

**[SRS\_Rte\_00192] Support multiple trace clients** d

trace event.

same trace event.

*Dependencies:* [\[SRS\\_Rte\\_00008\]](#page-78-0)

**[SRS\_Rte\_00045] Standardized VFB tracing interface** d

*Type:* valid

*Use Case:* –

<span id="page-78-0"></span>c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

*Description:*

*Supporting Material:*

79 of 106

*Type:* valid

*Use Case:* –

<span id="page-78-1"></span>c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

*Type:* valid

etc).

**[SRS\_Rte\_00008] VFB tracing configuration** d

traced.

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-77-1)

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-77-1)

*Description:*

*Supporting Material:*

4

The 'trace' builds of the RTE generator shall support tracing of sender-receiver

The 'trace' builds of the RTE generator shall support the tracing of client-server

The RTE should provide means for the tracing of transported signals of client-server communication. It should be possible to trace both intra-ECU and

The RTE should provide means for the tracing of transported signals of sender-receiver communication. It should be possible to trace both intra-ECU

<span id="page-79-0"></span>**[SRS\_Rte\_00003] Tracing of sender-receiver communication** d

and inter-ECU communication. *Rationale:* Log data and supply it for debugging purposes.

VFB Specification (VFB90)

<span id="page-79-1"></span>**[SRS\_Rte\_00004] Tracing of client-server communication** d

inter-ECU communication. *Rationale:* Log data and supply it for debugging purposes.

VFB Specification (VFB90)

<span id="page-79-2"></span>**4.1.9 Application Software Component Initialization and Finalization**

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

<span id="page-79-3"></span>**[SRS\_Rte\_00052] Initialization and finalization of components** d

communication.

signals on the VFB.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

80 of 106

c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

*Type:* valid

*Use Case:* –

c*[\(RS\\_BRF\\_02272\)](#page-18-2)*

–

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-77-1)

*Dependencies:* [\[SRS\\_Rte\\_00005\]](#page-77-1)

The RTE shall support initialization and finalization of Application Software

The term "initialization of a component" refers to the phase of a software components life cycle which will be executed before entering the normal operational mode, normally in order to set up an appropriate environment for

The term "finalization of a component" refers to the phase of a software

states to run states and back to the inoperational states of the

conceptually with modules of the basic software via the RTE.

*Description:* The RTE generator shall respect the invocation order of Runnable Entities as

SW-Components or in the configuration of the RTE.

The invocation order of Runnable Entities may be of importance to the

A control loop implemented with several SW-Components. The execution of the individual Runnable Entities of this control loop shall be respected by the

Document ID 083: AUTOSAR\_SRS\_RTE

The invocation order may be provided with the description of the

5

— AUTOSAR CONFIDENTIAL —

Reading application specific parameters from non-volatile RAM while initialization application specific software component, writing application specific parameters to the non-volatile RAM while finalization of the Application

components life cycle which will be executed after the normal operational mode, normally in order to reset the operational environment to a determined state.

The general ECU life-cycle is characterized by transitions from inoperational

ECUStateManager. When in run states the OS scheduler is responsible for the ECUs schedule and Runnable Entities will be executed with respect to the OS scheduler. In all other states the ECUStateManager is responsible for schedule of the ECU, but Runnable Entities can only be executed in synchronous and sequential way. Since the initialization and finalization phase of components refer to the transition from inoperational state to run states or vice versa, the Runnable Entities given for initialization and finalization can be executed synchronously as well as asynchronously depending on the intention of the system designer. That means the RTE shall provide means to invoke those Runnable Entities in the one or the other way and shall ensure that Runnable Entities of Application Software Components always communicate at least

*Type:* valid

Components.

*Dependencies:* SWS ECUStateManager

Software Component.

VFB Specification (Sched42)

<span id="page-80-0"></span>**[SRS\_Rte\_00070] Invocation order of Runnable Entities** d

specified in the input information.

generated RTE code.

functionality of the algorithm or its timing.

executing the application.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

81 of 106

*Type:* valid

*Dependencies:* –

c*()*

4

<span id="page-81-0"></span>**[SRS\_Rte\_00239] Support rule-based initialization of composite DataPrototypes**

The RTE shall support the rule-based initialization of composite DataPrototypes and compound primitive DataPrototypes.

R-Port feature of RTE shall be used which ends up in a plenty of

• explicit list of values, rest shall be initialized with a given value

Init values are required at sender and receiver side if the UNCONNECTED

The RTE shall support the execution of initialization runnable entities as a part of startup sequence controlled by the Bsw Manager and delay the start of

Software Component Template [\[4\]](#page-12-3)

The rule shall support the following cases:

<span id="page-81-1"></span>**[SRS\_Rte\_00240] Support of init runnables for initialization purposes** d

timing events until the end of the startup sequence.

*Rationale:* Simpler approach to initialize data inside a software-component other than to

*Use Case:* Define initialization runnables without being aware of integration details like

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

• same value for all elements

**and compound primitive DataPrototypes** d

ValueSpecifications.

use mode-management.

Software Component Template [\[4\]](#page-12-3)

ECU modes.

<span id="page-81-3"></span>**[SRS\_Rte\_00100] Compiler independent API** d

*Use Case:* SWCs with many interfaces

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-81-2"></span>**4.1.10 API**

82 of 106

c*()*

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

c*()*

*Description:* The RTE API (for a particular programming language) shall be compiler and

statement about RTE implementation and not RTE behavior.

related to the used Base Type. The kind of API is defined in the SWC-Description and is part of the contract phase input.

There shall be no need to change an Application Software Component

In addition the RTE should, ideally, also be retargetable (i.e. portable) with minimum effort. This is explicitly not stated as an RTE requirement since it is a

For parameters which are typed by an AUTOSAR data type the RTE API shall either use data types related to the whole AUTOSAR data type or data types

Dependent from the SWCs implementation either usage of Base Type related types (comprising only the "C" implementation aspect) or full AUTOSAR data type related types (comprising the semantic of the data type as well) is more advantageous. This depends how many library functions are used in the SW-C's implementation. In general the RTE shall support both typing to avoid unnecessary type casts as far as possible and to support strong type checking.

source-code when the component is moved between ECUs and/or the compiler

platform independent.

*Use Case:* Strong type checking with a static code analyzer.

string) shall be passed by value.

*Rationale:* Pass by value is efficient for small data types.

**[SRS\_Rte\_00059] RTE API shall pass "in" primitive data types by value** d

*Description:* An API input parameter that is a primitive data type (with the exception of a

signed and unsigned), floating point and opaque types.

— AUTOSAR CONFIDENTIAL —

In the context of this requirement, primitive data types include integers (both

Document ID 083: AUTOSAR\_SRS\_RTE

is changed.

**[SRS\_Rte\_00168] Typing of RTE API.** d

–

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-82-1"></span>c*[\(RS\\_BRF\\_01024\)](#page-16-6)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-82-2"></span>c*()*

83 of 106

<span id="page-82-0"></span>c*()*

**[SRS\_Rte\_00060] RTE API shall pass "in" composite data types by reference** d

*Description:* The RTE API shall pass all input parameters that are composite data types (i.e.

a record or an array) or strings by reference.

[\[SRS\\_Rte\\_00036\]](#page-20-0) - Assignment to OS Applications.

*Description:* The RTE API shall pass 'in/out' and "out" formal parameters by reference. *Rationale:* Required so that modifications to the actual parameters made by the called

*Description:* The RTE shall provide an API to access the data consistency mechanism(s). *Rationale:* The data mechanism may rely on AUTOSAR OS mechanisms (e.g. resources)

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

which cannot be accessed directly by Application Software Components.

*Rationale:* Pass by reference is efficient for large data types.

<span id="page-83-1"></span>**[SRS\_Rte\_00061] "in/out" and "out" parameters** d

function are visible to the caller.

<span id="page-83-2"></span>**[SRS\_Rte\_00115] API for data consistency mechanism** d

*Dependencies:* [\[SRS\\_Rte\\_00032\]](#page-30-2) - data consistency mechanism.

<span id="page-83-0"></span>**[SRS\_Rte\_00075] API for accessing per-instance memory** d

VFB Requirements (VFB\_C60, Sched70)

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Use Case:* –

*Supporting Material:*

–

*Supporting Material:*

*Supporting Material:*

c*()*

c*()*

c*()*

84 of 106

The RTE generator shall generate an API in the application header file through

which the Runnable Entities of a component instance can access their

"per-instance memory" is synonymous to "Individual data of a component

The RTE does not impose a data consistency mechanism on access to per-instance memory. If a component requires consistency then the RTEEnter

The RTE generator shall support the INFORMATION\_TYPE attribute with

The RTE generator shall support different information types for each data item

The RTE generator shall raise a configuration-time error if the specification of

INFORMATION\_TYPE is inconsistent for sender and receiver.

When "data" is specified, the RTE shall presume the following; Receive mode shall be (explicit read) "data\_read\_access".

When "event" is specified, the RTE shall presume the following:

— AUTOSAR CONFIDENTIAL —

An attempt to redefine the presumptions shall cause a configuration time error.

Document ID 083: AUTOSAR\_SRS\_RTE

Failure to fulfill the presumptions shall cause a configuration time error.

instance" described in Software Component Template [\[4\]](#page-12-3)

per-instance memory for reading and writing.

and RTEExit API calls should be used.

<span id="page-84-0"></span>**[SRS\_Rte\_00107] Support for INFORMATION\_TYPE attribute** d

values "data" and "event".

in an AUTOSAR interface.

VFB Specification v1.03, p. 40

Buffering shall be "last\_is\_best".

VFB Specification v1.03, Section 4.1.7.4 VFB Specification v1.03, Table 4-15 VFB Specification v1.04, p. 61 line 14

Specification of an initial value is required.

Specification of "LIVELIHOOD" is required.

The "TIME\_FOR\_RESYNC" is not specified.

The "LIVELIHOOD" is not specified.

<span id="page-84-1"></span>**[SRS\_Rte\_00108] Support for INIT\_VALUE attribute** d

Specification of "TIME\_FOR\_RESYNC" is required.

*Rationale:* Required by VFB Specification.

*Rationale:* Required by the software component template *Dependencies:* [\[SRS\\_Rte\\_00013\]](#page-27-0) - per-instance memory.

*Type:* valid

*Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

85 of 106

c*()*

The RTE generator shall support the INIT\_VALUE attribute for both intra-ECU and inter-ECU communication (though the latter is expected to requires no

If an initial value is specified for a receiver and not a sender (or vice versa) the RTE generator shall apply the same initial value to both sender and receiver. If an initial value is specified for both sender and receiver the RTE generator

The RTE generator shall support the RECEIVE\_MODE attribute with the values

The RTE generator shall support different receive modes for each data item in

When "data\_read\_access" is specified the RTE generator shall create a non-blocking read API for the data item. The name of the API could include the

When "wake\_up\_of\_wait\_point" is specified the RTE generator shall create a blocking read API for the data item. The name of the API shall include the port name and data item name. The API could support a timeout specified at

When "activation\_of\_runnable\_entity" is specified the RTE generator shall invoke a Runnable Entity when data is received passing the received data as parameters to the Runnable Entity. The name of the Runnable Entity could

direct support if AUTOSAR COM is used).

shall use the specifications for the receiver.

attribute (sender and receiver).

VFB Specification v1.03, p. 42

**[SRS\_Rte\_00109] Support for RECEIVE\_MODE attribute** d

"activation\_of\_runnable\_entity".

VFB Specification v1.03, p. 43

port name and data item name.

include the port name and data item name.

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

an AUTOSAR interface.

*Rationale:* Derived from the VFB Specification.

configuration time.

<span id="page-85-1"></span>**[SRS\_Rte\_00110] Support for BUFFERING attribute** d

*Dependencies:* [\[SRS\\_Rte\\_00068\]](#page-23-1) - Signal initial values.

*Rationale:* The input information can contain conflicting values for the INIT\_VALUE

"data\_read\_access", "wake\_up\_of\_wait\_point" and

*Use Case:* The INIT\_VALUE is different in the sender- and receiver com spec.

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

86 of 106

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-85-0"></span>c*()*

The RTE generator shall support the BUFFERING attribute with the values "last\_is\_best" (sender/receiver only), "queue" and "no" (client/server only). The RTE generator shall support different buffering specifications for each data

Shall create a non-consuming read API for the data item. The name of the API

Shall create a consuming read API for the data item. The name of the API shall

Shall store received data shall be stored in a single-element queue and new

Shall store received data in a queue (the length of which is specified by the

When "no" or "queue" is specified for client/server see [\[SRS\\_Rte\\_00033\]](#page-32-1).

The RTE generator shall support the CLIENT\_MODE attribute with the values

The RTE generator shall support different client mode specifications for each

Shall create an API that invokes the operation synchronously. The name of the

Shall support a timeout specified at the configuration time. The RTE generator

Shall create an API that invokes the operation asynchronously. The name of

Reject configurations that specify asynchronous invocation of server where

Document ID 083: AUTOSAR\_SRS\_RTE

When "queue" is specified for sender/receiver the RTE generator

"queue" attribute value) accessed on a first-in-first-out basis.

Note the queues may be implemented by either the RTE or by COM.

item in an AUTOSAR interface.

VFB Specification v1.03, p. 43

data shall overwrite existing data.

<span id="page-86-0"></span>**[SRS\_Rte\_00111] Support for CLIENT\_MODE attribute** d

*Dependencies:* [\[SRS\\_Rte\\_00049\]](#page-20-1) - construction of task bodies.

**[SRS\_Rte\_00121] Support for FILTER attribute** d

VFB Specification v1.03, p. 51

"synchronous" and "asynchronous".

operation in an AUTOSAR interface.

When "synchronous" is specified the RTE generator

API could include the port name and operation name.

When "asynchronous" is specified the RTE generator

both Runnable Entities are mapped to the same task.

the API could include the port name and operation name.

— AUTOSAR CONFIDENTIAL —

should ignore any timeout specified for intra-task communication.

*Dependencies:* [\[SRS\\_Rte\\_00033\]](#page-32-1) - Serialization of Server Runnable Entities.

When "last\_is\_best" is specified the RTE generator

shall include the port name and data item name.

include the port name and data item name.

Shall discard new data if the queue is full.

*Type:* valid

*Rationale:* –

*Use Case:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Description:*

*Supporting Material:*

<span id="page-86-1"></span>c*()*

87 of 106

*Description:*

*Supporting Material:*

c*()*

The RTE generator shall support the FILTER attribute. If specified, the attribute

The RTE generator shall support different filter specifications for each data item

The RTE generator shall ensure that value-based filtering is available for all receivers whether communication occurs via COM or is handled by the RTE.

value shall specify the filter type used.

*Rationale:* Same behavior independent of RTE implementation and component

**[SRS\_Rte\_00147] Support for communication infrastructure time-out notification**

*Use Case:* When the "vehicle speed" signals is not updated because of communication

The value is specified as "timeout" in combination with

The RTE shall support the invalidation of Data Elements.

5

— AUTOSAR CONFIDENTIAL —

The RTE shall support the notification of time-outs on cyclically received

The deadline monitoring has to be enabled for these signals and the callback

This is only applicable for sender-receiver communication with info-type "data".

infrastructure errors it needs to be indicated to the SW-Components interested.

The value is specified as "aliveTimeout" in the Software Component Template

The RTE shall provide an API to invalidate a Data Element and to query if a Data Element has been invalidated. Also a notification on the reception of an

Document ID 083: AUTOSAR\_SRS\_RTE

"needsOutdatedIndication" in the System Template (SystemSignal). COM already performs the "deadline monitoring" and notifies the RTE.

in an AUTOSAR interface.

VFB Specification v1.03, p. 44

signals/signal-groups via COM.

has to be configured in COM.

*Rationale:* Indicate the missing update of signals received via COM.

nonBSW Feature list (v0.40) F049

[\[4\]](#page-12-3) (Required ComSpec).

<span id="page-87-1"></span>**[SRS\_Rte\_00078] Support for Data Element Invalidation** d

invalid Data Element shall be supported.

deployment.

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* [\[SRS\\_Rte\\_00069\]](#page-23-2)

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Type:* valid

*Description:*

88 of 106

c*()*

<span id="page-87-0"></span>c*()*

d

4

*Description:* The RTE generator shall support Transmission Acknowledgement for outgoing

acknowledgement and handle the successful / failed transmission.

The RTE shall handle errors related to communication or resources. The RTE is required to handle communication errors (e.g. message transmission failed) and resource errors (e.g. network not available) and to

VFB v1.03 explicitly delegates the definition of the error handling mechanism to

Document ID 083: AUTOSAR\_SRS\_RTE

notify the relevant software component through the RTE API.

— AUTOSAR CONFIDENTIAL —

*Rationale:* Allow the transmitting Application Software Component to wait for the

*Rationale:* The "canInvalidate" communication attribute shall be visible to the software

<span id="page-88-1"></span>**[SRS\_Rte\_00122] Support for Transmission Acknowledgement** d

components.

communication.

<span id="page-88-2"></span>**[SRS\_Rte\_00094] Communication and Resource Errors** d

*Dependencies:* [\[SRS\\_Rte\\_00084\]](#page-88-0) - Support infrastructural errors.

be defined by WP RTE.

<span id="page-88-0"></span>**[SRS\_Rte\_00084] Support infrastructural errors** d

Software Component Template [\[4\]](#page-12-3)

*Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Rationale:* –

*Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

89 of 106

c*()*

*Supporting Material:*

c*()*

*Use Case:* Data invalid

–

–

The RTE API shall support the forwarding of infrastructural errors (see [\[3\]](#page-12-2)) to components. This can occur synchronously with API calls (e.g. read, send) or asynchronously (i.e. activation of Runnable Entity). Infrastructural errors include communication and resource errors and are split into two groups:

If the RTE detects an error which is specific to the current processed data.

If the RTE detects an error which is not specific to the current processed data.

The RTE shall pass the application error ID together with the communication reply from the server to the client. The RTE shall only pass the application

For client-server communication, the application SW components require a method to transfer application specific errors under the condition that there are

The remaining bit0..bit5 may describe the specific error.

**[SRS\_Rte\_00123] The RTE shall forward application level errors from server to**

*Use Case:* A crypto library provides a server. An application error should be returned if the

**[SRS\_Rte\_00124] API for application level errors during Client Server communi-**

5

— AUTOSAR CONFIDENTIAL —

The RTE shall communicate application level errors on the same path as

The RTE shall receive error information from the server operation's return

Document ID 083: AUTOSAR\_SRS\_RTE

Immediate Infrastructure Error:

Overlayed Errors are set using bit6.

*Dependencies:* [\[SRS\\_Rte\\_00094\]](#page-88-2) - Communication and Resource Errors.

Software Component Template [\[4\]](#page-12-3)

error, if no structural error is present.

*Dependencies:* [\[SRS\\_Rte\\_00124\]](#page-89-1) - API for application level server errors.

arguments of the call are miss-configured.

structural errors of the communication stack.

no structural errors on the communication path.

Overlayed Error:

VFB Specification [\[3\]](#page-12-2)

*Rationale:* VFB Specification [\[3\]](#page-12-2)

–

value.

*Type:* valid

*Description:*

*Use Case:* –

*Type:* valid

*Supporting Material:*

<span id="page-89-0"></span>c*()*

**client** d

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-89-1"></span>c*()*

**cation** d

90 of 106

*Description:*

*Type:* valid

4

application only has to check once for "OK". *Dependencies:* [\[SRS\\_Rte\\_00123\]](#page-89-0) - Forwarding of application level server errors.

return ERROR\_IMAGINARY\_NUMBER;

<span id="page-90-0"></span>**[SRS\_Rte\_00089] Independent access to interface elements** d

between the same end-points (ports).

*Description:* The RTE API shall support independent access to data items (sender-receiver

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

Data items (or operations) in an interface form multiple logical channels

Each logical channel is handled independently - data can be sent and received or operations invoked without reference to other logical channels. Since logical channels are independent there is not guarantee of consistency between sends

interface) or operations (client-server interface).

Rte\_StatusType sqrt(Rte\_Instance self, Double p, Double \*result)

if (p < (Double)0.0) } /\* Set application error \* (API to be defined) \*/

\*result = (Double)sqrt(p); return RTE\_E\_OK;

}

{

{

–

*Rationale:* Required by the VFB Specification

VFB Specification

over different channels.

**[SRS\_Rte\_00137] API for mismatched ports** d

This requirement enables the efficient use of return values to pass error IDs. By a common use of the return value for structural and application errors, the

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Supporting Material:*

<span id="page-90-1"></span>c*()*

91 of 106

c*()*

4

the input parameters and return "no error".

but shall have no effect.

<span id="page-91-0"></span>**[SRS\_Rte\_00139] Support for unconnected ports** d

connected.

be the init value.

is not connected.

*Use Case:* A not connected port of a software component.

<span id="page-91-1"></span>**[SRS\_Rte\_00200] Support of unconnected R-Ports** d

Software Component Template [\[4\]](#page-12-3)

*Dependencies:* [\[SRS\\_Rte\\_00200\]](#page-91-1)

Software Component Template [\[4\]](#page-12-3)

The RTE generator shall provide null API calls for data elements or operations

The API for an unconnected provided data element or operation shall discard

A provided sender-receiver port defines two data elements 'a' and 'b' yet is required by a port with only element 'a'. The API call for 'b' shall be generated

The RTE shall handle ports, whether required or provided, that are not

a dedicated status code that the server is not connected.

In a variant rich system design unconnected ports can occur.

5

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

input parameters and return "no error".

unconnected ports for software components.

The APIs for an unconnected required sender/receiver port shall return a dedicated status code that the sender is not connected. The result value shall

The API to call a client-server port for an unconnected required port shall return

The API to collect the result from an asynchronous client-server port for an unconnected required port shall return a dedicated status code that the server

The API for an unconnected provided sender/receiver port shall discard the

In a component based system design there is a high chance to end up with

for ports where more elements/operations are provided than required.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Type:* valid

c*()*

92 of 106

c*()*

*Rationale:* – *Dependencies:* –

*Type:* valid

4

*Use Case:* The RTE Generator issues a warning for each unconnected R-Port during the

*Rationale:* The SW-C source code shall use a dedicated API to access the calibration

possible to generate an RTE anyways.

generation if strict checking is enabled.

<span id="page-92-0"></span>**[SRS\_Rte\_00155] API to access calibration parameters** d

parameters.

*Dependencies:* [\[SRS\\_Rte\\_00154\]](#page-46-1) - Support of Calibration.

emulation with SW support.

<span id="page-92-1"></span>**[SRS\_Rte\_00183] RTE Read API returning the dataElement value** d

directly in the C-language return statement of the API.

*Rationale:* When the SWC implementation does not need the Std\_ReturnType value, this more efficient API returns the result as a return value.

5

— AUTOSAR CONFIDENTIAL —

The RTE Generator shall support generating an RTE with unconnected

The strict checking of unconnected R-Ports shall be supported via configuration

During the development of an ECU there are intermediate building states when not all needed communication partners are available yet, however it shall be

The SW-C and basic software module source code shall be independent from the actual calibration method (data emulation with SW or HW support) chosen for the needed calibration parameters. To abstract from the different access methods to calibration parameters the RTE and SchM shall provide an API.

The SW-C code uses the same API call regardless whether the calibration parameter is stored directly in ROM or is stored in a structure to support data

Software Component Template [\[4\]](#page-12-3) chapter "Measurement & Calibration"

For explicit sender-receiver communication, when it is configured, the RTE generator shall provide an API returning the value of a primitive DataElement

Document ID 083: AUTOSAR\_SRS\_RTE

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

93 of 106

*Type:* valid

*Dependencies:* –

c*()*

*Type:* valid

c*()*

R-Ports.

as well.

*Dependencies:* [\[SRS\\_Rte\\_00139\]](#page-91-0)

–

4

*Description:* The RTE shall support the generation of an API to retrieve the transmission acknowledgement in an implicit communication. *Rationale:* Allow to query the transmission state also for implicit communication.

*Use Case:* Enable a Runnable Entity to check whether the information provided from the last execution (in an implicit API) has actually been transmitted.

compilers to benefit from.

**[SRS\_Rte\_00185] RTE API with Rte\_IFeedback** d

<span id="page-93-1"></span>**[SRS\_Rte\_00203] API to read system constant** d

in its execution code.

element.

behavior.

components.

–

–

Many calls to RTE\_Read() are expected for Application SWCs. Allow the RTE to generate efficient code which does not need special code optimization

The RTE shall provide an API to read a system constant value. This API shall

The software module implementation can use the value of the system constant

Document ID 083: AUTOSAR\_SRS\_RTE

The software module implementation can query the existence of a variable

This is applicable for Basic Software as well as for application software

is [\[SRS\\_Rte\\_00171\]](#page-66-2) which might lead to the same implementation.

The existence of a Port is specified to be variable with a binding time "PreCompile". The implementation of the SWC can query the value of the system constant used to enable/disable the port, in order to change its

be usable for the C-preprocessor code or the C-compiler code. Support for the following kinds if information shall be generated:

• Read the actual value of the SystemConstantDef • Read the setting of an attribute (e.g. array size)

• Check the existence of a variable element

*Dependencies:* This requirement is dedicated to variant handing, a more generic requirement

5

— AUTOSAR CONFIDENTIAL —

*Use Case:*

*Supporting Material:*

<span id="page-93-0"></span>c*[\(RS\\_BRF\\_01304\)](#page-16-7)*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

94 of 106

c*()*

4

On multi-core systems, the APIs to enter and exit exclusive areas shall ensure that no two entities may run inside the same exclusive area at any one time, neither by preemption nor by parallel execution of multiple entities on different

The RTE Generator shall create exactly one software module header file to be explicitly included in each C/C++ application or basic software component type that defines that component's RTE API. There may be a hierarchy of include

Required to define API mapping and to perform optimizations and monitoring

The software component header file is generated and can therefore include component specific information, including task header files for zero-overhead

This requirement does not preclude a component including its own header files.

Document ID 083: AUTOSAR\_SRS\_RTE

— AUTOSAR CONFIDENTIAL —

For systems where the BSW modules can safely be executed in multiple partitions, possibly running on multiple cores, access to shared data shall be

<span id="page-94-0"></span>**[SRS\_Rte\_00242] Support for Cross-Core Exclusive Areas** d

<span id="page-94-2"></span>**[SRS\_Rte\_00087] Software Module Header File generation** d

targeted for specific components.

files implicitly included.

access to OS facilities.

AUTOSAR design flow.

protected across partition and core boundaries.

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01160\)](#page-16-4)*

<span id="page-94-1"></span>**4.1.11 C/C++ API**

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

c*()*

95 of 106

*Dependencies:* – *Use Case:* –

c*[\(RS\\_BRF\\_01136\)](#page-16-5)*

*Type:* valid

–

cores.

*Use Case:* BSW running on multi core systems.

*Dependencies:* [\[SRS\\_Rte\\_00046\]](#page-31-0)

–

<span id="page-95-0"></span>**4.1.12 Initialization and Finalization Operation**

in two steps:

communication

<span id="page-95-2"></span>**4.1.13 Partition Restarting and Termination**

not resuscitate in any way.

*Use Case:* Error handling strategy in case of a memory or timing fault. Avoid usage of potentially inconsistent data.

<span id="page-95-4"></span>**[SRS\_Rte\_00196] Inter-partition communication consistency** d

*Dependencies:* [\[SRS\\_Rte\\_00223\]](#page-96-0), [\[SRS\\_Rte\\_00224\]](#page-96-1)

–

–

*Type:* valid

*Description:*

*Supporting Material:*

**partitions** d

*Description:*

*Rationale:*

*Supporting Material:*

96 of 106

c*[\(RS\\_BRF\\_01248\)](#page-16-9)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01320\)](#page-17-0)*

*Type:* valid

**[SRS\_Rte\_00116] RTE Initialization and finalization** d

start the schedule of BSW modules

*Rationale:* Support the initialization of the BSW Scheduler and the RTE.

*Use Case:* Initialize the mode management and the scheduling of BSW before initializing

<span id="page-95-3"></span>**[SRS\_Rte\_00195] No activation of Runnable Entities in terminated or restarting**

When a partition is terminated or restarting, the RTE shall ensure that RTEEvents will not activate Runnable Entities of the terminated or restarting OS-Application (RTE may use OS means to implement this requirement).

environment has been cleaned up. This should be enforced by RTE.

— AUTOSAR CONFIDENTIAL —

Terminated partitions shall not be executed. The RTE shall ensure that they will

During restarting activities partitions are not ready to be executed before their

Document ID 083: AUTOSAR\_SRS\_RTE

and executing the Application SW-Components.

<span id="page-95-1"></span>Requirements for component finalization are considered above [\[SRS\\_Rte\\_00052\]](#page-79-3).

The RTE generator shall provide mechanisms to initialize and finalize the RTE

Step 1: set all initial values of the communication and mode machine instances

The RTE startup shall support the startup of SW-C and BSW modules mapped to different OS applications, specifically different cores and memory partitions.

treat the communication with application SW-Cs like unconnected remote

Step2: start the schedule and communication of all application SW-Cs

When two SWCs communicate, if one SWC is on a terminated partition (resp. a partition being restarted), it should behave for the initiating SWC as if it was mapped on a shutdown remote ECU (resp. an ECU being restarted). The RTE may provide the feedback with a timeout error immediately.

Servers on terminated partitions will not answer and server calls should result

Servers' feedback should be dropped if the client is terminated or has been

Received data during a restart should be discarded and init values should be

The RTE generator shall provide an API to indicate to the RTE that a partition needs to be restarted. This API should restore an initial RTE environment for

In case of restart, the partition is first terminated from the ProtectionHook, and

Document ID 083: AUTOSAR\_SRS\_RTE

the partition and re-activate communication with this partition.

needs to be restarted when the infrastructure is ready. Init values will be expected by the restarted SWCs.

— AUTOSAR CONFIDENTIAL —

*Use Case:* Call from the OSRestartTask, after the BSW have been also notified.

Avoid inconsistent feedback to clients (sequence number needed).

*Description:* The RTE generator shall provide an API to indicate to the RTE that a partition

*Rationale:* The RTE should stop communications with the specified partition.

*Type:* valid

in timeouts for the clients.

proposed to the SWCs.

restarted since it sent the request.

*Use Case:* Avoid transmission of potentially inconsistent data.

<span id="page-96-0"></span>**[SRS\_Rte\_00223] Callout for partition termination notification** d

will be terminated or restarted.

*Use Case:* Call from a ProtectionHook / ErrorHandling manager.

<span id="page-96-1"></span>**[SRS\_Rte\_00224] Callout for partition restart request** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01248\)](#page-16-9)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01248\)](#page-16-9)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01248\)](#page-16-9)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

97 of 106

–

–

–

Errors are directly reported to invoking Software Component (see [\[SRS\\_Rte\\_00094\]](#page-88-2)).

Please note, that the requirements concerning *RTE Implementation Plug-Ins* in this chapter are set to draft to support a simple revise of requirements in case of defects. Nevertheless, all addressed concept elements were fully elaborated and incorporated

It's expected, that all draft requirements in this section will be set to valid in the next

The RTE shall support to implement for explicit communication following sub

• APIs to enable the communication across different ASIL levels

via RTE Implementation Plug-Ins outside the RTE Generator. This includes

port based communication as well as Inter Runnable Variables.

*Rationale:* Runtime and memory optimization of semaphore mechanisms in complex

*Use Case:* Activation of RunnableEntities accessing the same data. The access is mutually exclusive due to functional conditions.

<span id="page-97-3"></span>**[SRS\_Rte\_00301] RTE Implementation Plug-Ins for implicit communication** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

**[SRS\_Rte\_00300] RTE Implementation Plug-Ins for explicit communication** d

<span id="page-97-1"></span>**4.1.14 Fault Operation**

<span id="page-97-2"></span>**4.1.15 RTE Implementation Plug-Ins**

functionality

• getting a semaphore • releasing a semaphore

• implementation of the semaphore • accessing the global copy of the data

• invocation of transformers

scheduling scenarios.

in the AUTOSAR specifications.

<span id="page-97-0"></span>minor release.

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

–

*Supporting Material:*

98 of 106

*Type:* draft

The RTE shall support an implicit communication implementation with the

via RTE Implementation Plug-Ins outside the RTE Generator. This includes

Customized buffering strategies differing from the RTE standardized ones.

The RTE shall support an exclusive area implementation with the following

• access buffer or global copy by a RunnableEntity

port based communication as well as Inter Runnable Variables.

following sub-functionalities:

• decision about buffering

• implementation of the buffering • buffer fill and buffer flush routines

*Rationale:* Runtime and memory optimization of implicit communication buffering.

<span id="page-98-0"></span>**[SRS\_Rte\_00302] RTE Implementation Plug-Ins for exclusive areas** d

• implementation of the semaphore

via RTE Implementation Plug-Ins outside the RTE Generator.

*Rationale:* Runtime and memory optimization of semaphore mechanisms in complex

*Use Case:* Activation of RunnableEntities accessing the same data. The access is mutually exclusive due to functional conditions.

<span id="page-98-1"></span>**[SRS\_Rte\_00303] RTE Implementation Plug-Ins for global copy instantiation** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Use Case:* Time triggered buffering supporting the Logical Execution Time paradigms.

*Type:* draft

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

–

sub-functionalities:

scheduling scenarios.

• getting a semaphore • releasing a semaphore

*Supporting Material:*

*Description:*

*Supporting Material:*

99 of 106

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

–

*Description:* The RTE shall support to implement the instantiation of the global copy via RTE Implementation Plug-Ins outside the RTE Generator.

> The RTE shall support the implementation of specific sub-functionalities in distinct communication graphs. It shall be realized either by dedicated RTE Implementation Plug-Ins or by the RTE Generator. Thereby all accesses to one

> In a large set of software components only few communication graphs are utilizing RTE features which are not supported by the RTE Plug-In provider. Such communication graphs are fully implemented by RTE Generator whereas the majority of communication can still be optimized. In a large ECU different sets of software components applying different scheduling principles. Different scheduling principles require different RTE Implementation Plug-Ins in one

The RTE shall support a graduated validation strategy to detect and to reject invalid configurations. In case a communication graph is assigned to an RTE Implementation Plug-In the RTE Generator shall only apply validation checks safeguarding the sub-functionality in the RTE implementation. In addition the RTE Implementation Plug-In provider shall apply checks safeguarding the

Document ID 083: AUTOSAR\_SRS\_RTE

sub-functionality in the RTE Implementation Plug-In. *Rationale:* An RTE Implementation Plug-In may handle configurations which are not

5

— AUTOSAR CONFIDENTIAL —

supported by a standard RTE Generator.

communication graph are solely handled either by one specific RTE Implementation Plug-In or by the RTE Generator. Different communication graphs might be handled by different RTE Implementation Plug-Ins.

*Rationale:* Data consistency mechanisms with various global copies.

*Use Case:* Data consistency by ring-buffer principle.

–

<span id="page-99-0"></span>**[SRS\_Rte\_00304] Multiple RTE Plug-Ins** d

environment.

<span id="page-99-1"></span>**[SRS\_Rte\_00305] Graduated validation strategy** d

–

*Dependencies:* RTE measurement support with symbols for measurement buffers.

*Rationale:* Multiple RTE Implementation Plug-In instances in one environment.

*Dependencies:* [\[SRS\\_Rte\\_00300\]](#page-97-0); [\[SRS\\_Rte\\_00301\]](#page-97-3); [\[SRS\\_Rte\\_00302\]](#page-98-0); [\[SRS\\_Rte\\_00303\]](#page-98-1) ; [\[SRS\\_Rte\\_00311\]](#page-101-1); [\[SRS\\_Rte\\_00312\]](#page-102-1); [\[SRS\\_Rte\\_00315\]](#page-103-1)

*Type:* draft

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

100 of 106

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

4

<span id="page-100-0"></span>**[SRS\_Rte\_00306] Standardized interfaces for RTE Implementation Plug-Ins** d

*Rationale:* RTE Implementation Plug-In and RTE Generator are provided by different

*Dependencies:* [\[SRS\\_Rte\\_00300\]](#page-97-0); [\[SRS\\_Rte\\_00301\]](#page-97-3); [\[SRS\\_Rte\\_00302\]](#page-98-0); [\[SRS\\_Rte\\_00303\]](#page-98-1) ; [\[SRS\\_Rte\\_00311\]](#page-101-1); [\[SRS\\_Rte\\_00312\]](#page-102-1); [\[SRS\\_Rte\\_00315\]](#page-103-1)

<span id="page-100-1"></span>**[SRS\_Rte\_00307] RTE Implementation Plug-Ins for cross core communication** d

<span id="page-100-2"></span>**[SRS\_Rte\_00309] RTE Implementation Plug-Ins for cross safety partition com-**

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

between software components in an RTE Implementation Plug-In.

*Description:* The RTE shall support the implementation of cross core communication

*Rationale:* Distribute whole software components to different cores.

The standard implicit buffering in RTE is not capable to handle pre-emptiv scheduled Runnable since this would require multiple buffers for one data access. In case the RTE Implementation Plug-In offers functionality to handle

In case a communication graph is assigned an RTE Implementation Plug-In the

RTE Generator shall provide a standardized interface to implement the selected sub-functionality by the assigned RTE Implementation Plug-In.

multiple buffers for one data access of a Runnable it can accept this

*Dependencies:* [\[SRS\\_Rte\\_00018\]](#page-54-1)

–

configuration.

vendors.

–

–

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Supporting Material:*

**munication** d

101 of 106

The RTE shall support the implementation of cross safety partition

RTE Implementation Plug-In.

*Rationale:* ISO26262 "Freedom of interference" for safety related functionalities

may be assigned to different partitions. *Rationale:* Preserve global execution order of mode switch requests.

<span id="page-101-1"></span>**[SRS\_Rte\_00311] Core synchronous transitions for mode switches** d

the notification of a task coordinator about::

Additionally the interface shall support:

• the reception of the mode switch notification

ExecutableEntitys, on-exit ExecutableEntitys • the dequeuing of the mode switch notification

• the execution of on-entry ExecutableEntitys, on-transition

• waiting until currently executed tasks have been finished. • resuming the task system on all cores/partitions in the group

5

— AUTOSAR CONFIDENTIAL —

communication between software components with a different ASIL level in an

The RTE shall queue mode switch requests of configurable sets of mode machine instances in common queues. Thereby the mode machine instances

The RTE shall provide interfaces for the graduated ramp-down and ramp-up of the task schedule during a mode switch. Thereby the interfaces shall support

• delaying all pending and newly activated tasks until the transition is over

Document ID 083: AUTOSAR\_SRS\_RTE

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

–

<span id="page-101-0"></span>**[SRS\_Rte\_00310] Shared mode queue** d

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

102 of 106

4

*Use Case:* The mode transition in a multi core configuration with many OS task shall be

<span id="page-102-1"></span>**[SRS\_Rte\_00312] RTE Implementation Plug-Ins for transformers in client server**

*Description:* The RTE shall support to implement the invocation of transformers for client server communication in an RTE Implementation Plug-In. *Rationale:* Adapt the transformer buffer allocation strategy (static, stack based) to the ECU

<span id="page-102-0"></span>**[SRS\_Rte\_00317] RTE Implementation Plug-Ins for transformers in trigger com-**

*Description:* The RTE shall support to implement the invocation of transformers for trigger communication in an RTE Implementation Plug-In.

*Rationale:* Adapt the transformer buffer allocation strategy (static, stack based) to the ECU

<span id="page-102-2"></span>**[SRS\_Rte\_00313] Description of RTE Implementation Plug-in properties** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

*Rationale:* Deterministic task execution during mode switches.

performed in a managed way.

SW architecture needs.

SW architecture needs.

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

**communication** d

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Supporting Material:*

**munication** d

*Supporting Material:*

103 of 106

–

–

–

*Supporting Material:*

*Description:* The RTE Implementation Plug-In shall describe its implementation properties

*Rationale:* The to be generated RTE code can depend on RTE Implementation Plug-In

*Use Case:* In case of a buffering strategy without global copy the RTE Generator shall not provide a global copy for the related communication graph.

*Description:* The RTE code shall prevent from nesting of critical sections caused from the

the other macros. Such a code can cause dead locks.

*Description:* The RTE shall support to protect the access to mode machine instances and

<span id="page-103-2"></span>**[SRS\_Rte\_00316] RTE Implementation Plug-Ins for compatibility mode** d

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

shared mode queues related data via the RTE Implementation Plug-in.

Runnables accessing the same mode machine instance from different cores. Runnables accessing mode machines instances handled in a common shared

In case the RTE API gets implemented as macro and the SWC uses one RTE API as argument for another RTE API it may occur that the critical sections (and according protection calls) might be interleaved with the critical sections of

interleaved usage of macro based RTE API.

<span id="page-103-1"></span>**[SRS\_Rte\_00315] Protection of mode machine instance access** d

mode queue from different cores.

relevant for the RTE Generator.

<span id="page-103-0"></span>**[SRS\_Rte\_00314] Avoid nesting of critical sections** d

properties.

–

–

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

104 of 106

The RTE and RTE Implementation Plug-ins shall support to apply RTE Implementation Plug-ins for Software Components using the compatibility

*Description:* The RTE generator shall operate according to the AUTOSAR methodology.

All communication between Application Software Components and between Application Software Components and basic software components shall occur,

Note that communication between modules within the basic software and to

communication involving Application Software Components. This requirement is not intended to prevent the RTE generator providing optimizations that bypass the RTE such as optimizing client-server to direct function call.

Document ID 083: AUTOSAR\_SRS\_RTE

This is a basic requirement and ensures that the RTE controls all

5

— AUTOSAR CONFIDENTIAL —

*Type:* draft

*Rationale:* –

c*[\(RS\\_Main\\_00200\)](#page-18-3)*

mode.

*Use Case:* A Software Component is integrated as object code.

*Dependencies:* [\[SRS\\_Rte\\_00145\]](#page-64-1)

<span id="page-104-1"></span>**4.2.1 General Requirements**

*Type:* valid

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

105 of 106

*Dependencies:* –

c*()*

–

<span id="page-104-0"></span>**4.2 Non-Functional Requirements**

<span id="page-104-2"></span>**[SRS\_Rte\_00064] AUTOSAR methodology** d

*Rationale:* AUTOSAR ECU architecture

AUTOSAR Methodology

<span id="page-104-3"></span>**[SRS\_Rte\_00019] RTE is the communication infrastructure** d

at least conceptually, via the RTE.

shared libraries does NOT occur through the RTE.

*Description:*

*Supporting Material:*

4

— AUTOSAR CONFIDENTIAL —

Document ID 083: AUTOSAR\_SRS\_RTE

This requirement applies regardless of whether communication is done by COM, by the RTE directly or if the RTE generator optimizes the generated RTE to bypasses the RTE completely for certain communication paths. The phrase "at least conceptually" is used to indicate that on the conceptual (model M2/M1 levels) all communication occurs via the virtual function bus and, since the RTE is the realization of the VFB for an ECU, via the RTE. However this is only conceptual since the actual implementation (model M0 level) may not use the RTE for communication. For example, client-server communication conceptually occurs via the RTE but may be implemented as a direct function

*Use Case:* –

VFB Specification

call (and hence bypass the RTE).

*Supporting Material:*

c*()*

106 of 106