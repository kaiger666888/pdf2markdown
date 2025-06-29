• editorial changes (consolidated

• removed obsolete signal-based

classes in Manifest files'

• remove machine state

Final to published • editorial changes

• No content changes

body to foot notes • editorial changes

• disentangle service interface

• Changed Document Status from

• renamed Application Manifest

to [Execution Manifest](#page-120-0) • moved references from spec.item

• removed obsolete appendix 'Used

Service Interface

handling

usage of terms ECU and Machine)

**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Document Identification No** 709

Platform

**Document Change History**

• Split of machine design and machine

• Reviewed sections about deployment

communication between CP and AP

communication between CP and AP

• Removed concept of TransportLay-

• Added diagnostic mapping

of Software Packages

• Design of service oriented

• Design of signal oriented

• Deployment by means of

erIndependentInstanceId

SoftwareCluster

• Initial release

2 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

configuration

• Added roles

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-11-0) 12

[2 Use Cases for the Adaptive Platform](#page-18-0) 19

[2.1 Overall View](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.1 Purpose](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.2 Description](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.2.1 Domains of Development](#page-18-4) . . . . . . . . . . . . . . . 19 [2.1.2.2 Fundamental Activities](#page-19-0) . . . . . . . . . . . . . . . . . 20 [2.1.2.3 Workflow](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27

[2.2 Architecture and Design](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1 Develop a Service Interface Description](#page-29-1) . . . . . . . . . . . . 30 [2.2.1.1 Purpose](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1.2 Description](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1.3 Workflow](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31

[2.2.2 Design communication between](#page-31-0) Classic Platform and

[2.2.3 Develop the communication structure by means of](#page-37-0) Machine

[2.3 Software Development](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [2.3.1 Develop Adaptive Application Software](#page-43-1) . . . . . . . . . . . . 44 [2.3.1.1 Purpose](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [2.3.1.2 Description](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . 44 [2.3.1.3 Workflow](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [2.3.2 Develop Adaptive Platform-level Software](#page-46-0) . . . . . . . . . . . 47 [2.3.2.1 Purpose](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.3.2.2 Description](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48

4 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[2.2.2.1 Design service oriented communication between](#page-31-1)

[2.2.2.2 Design signal oriented communication between](#page-34-0)

[Adaptive Platform](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32

[Design](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[2.2.3.1 Purpose](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [2.2.3.2 Description](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [2.2.3.3 Workflow](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.2.4 Create a Diagnostic Mapping](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [2.2.4.1 Purpose](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [2.2.4.2 Description](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . 40 [2.2.4.3 Workflow](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42

Classic Platform and [Adaptive Platform](#page-31-1) . 32

[Classic Platform and Adaptive Platform](#page-34-0) . . . . . . . 35

[1.1 Objective and Scope](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Document Outline](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.3 Document Conventions](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.4 Abbreviations](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.5 Methodology Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.6 Requirements Traceability](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.7 Known Limitations](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

[2.3.2.3 Workflow](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48

[2.4.6.1 Purpose](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [2.4.6.2 Description](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . 66 [2.4.6.3 Workflow](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [2.4.7 Management and provision of](#page-72-0) Software Packages . . . . 73

[2.4.7.1 Purpose](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [2.4.7.2 Description](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . 73 [2.4.7.3 Workflow](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . 74

[3 Adaptive Methodology Library](#page-75-0) 76

5 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.1 Roles](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [3.1.1 OEM](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [3.1.2 Tier 1](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [3.1.3 Tier 2](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [3.2 High Level Architecture](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [3.2.1 Tasks](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [3.2.1.1 Develop Adaptive Software](#page-77-2) . . . . . . . . . . . . . . 78 [3.2.1.2 Develop a Common Software Architecture](#page-77-3) . . . . . . 78 [3.2.1.3 Develop a Function Architecture](#page-77-4) . . . . . . . . . . . 78 [3.2.2 Work Products](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [3.2.2.1 Abstract System Description](#page-78-1) . . . . . . . . . . . . . . 79 [3.2.2.2 Adaptive Software](#page-78-2) . . . . . . . . . . . . . . . . . . . 79 [3.2.2.3 Common Software Architecture](#page-79-0) . . . . . . . . . . . . 80 [3.2.2.4 Function Architecture](#page-79-1) . . . . . . . . . . . . . . . . . . 80 [3.2.2.5 System Description](#page-79-2) . . . . . . . . . . . . . . . . . . . 80

[2.4 Integration and Deployment](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.4.1 Integrate Software](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.4.1.1 Purpose](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.4.1.2 Description](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . 49 [2.4.1.3 Workflow](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.4.2 Define and configure a Machine](#page-51-0) . . . . . . . . . . . . . . . . 52 [2.4.2.1 Preparatory steps](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [2.4.2.2 Configure the Machine](#page-53-0) . . . . . . . . . . . . . . . . . 54 [2.4.3 Create Execution Manifest](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [2.4.3.1 Purpose](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [2.4.3.2 Description](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . 58 [2.4.3.3 Workflow](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [2.4.4 Define and Configure Service Instances](#page-59-0) . . . . . . . . . . . . 60 [2.4.4.1 Purpose](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [2.4.4.2 Description](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [2.4.4.3 Workflow](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62 [2.4.5 Set up an initial Machine](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [2.4.5.1 Purpose](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [2.4.5.2 Description](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . 64 [2.4.5.3 Workflow](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 2.4.6 Create [Software Package](#page-65-0)s . . . . . . . . . . . . . . . . . 66

[3.3 Service Interface](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [3.3.1 Tasks](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [3.3.1.1 Provide Data Types for Adaptive Platform](#page-81-2) . . . . . . 82 [3.3.1.2 Define Service Interfaces](#page-81-3) . . . . . . . . . . . . . . . 82 [3.3.1.3 Aggregate Service Interfaces](#page-82-0) . . . . . . . . . . . . . 83 [3.3.2 Work Products](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [3.3.2.1 AUTOSAR AP Standard Package](#page-82-2) . . . . . . . . . . . 83 [3.3.2.2 AP Data Types](#page-82-3) . . . . . . . . . . . . . . . . . . . . . 83 [3.3.2.3 Service Interface Description](#page-83-0) . . . . . . . . . . . . . 84 [3.3.2.4 Service Interface Mapping](#page-84-0) . . . . . . . . . . . . . . . 85

[3.4 Communication Mapping](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.4.1 Tasks](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.4.1.1 Map Method](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . 86 [3.4.1.2 Map Event](#page-85-3) . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.4.1.3 Map Field](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87 [3.4.1.4 Map Fire and Forget](#page-86-1) . . . . . . . . . . . . . . . . . . 87 [3.4.1.5 Map SignalBasedMethod to ISignalTriggerings](#page-86-2) . . . 87 [3.4.1.6 Map SignalBasedEvent to ISignalTriggerings](#page-87-0) . . . . 88 [3.4.1.7 Map SignalBasedField to ISignalTriggerings](#page-87-1) . . . . . 88 [3.4.1.8 Map ServiceInstance to PortPrototype](#page-88-0) . . . . . . . . 89 [3.4.2 Work Products](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [3.4.2.1 Client Server Interface Description](#page-88-2) . . . . . . . . . . 89 [3.4.2.2 Sender Receiver Interface Description](#page-88-3) . . . . . . . . 89 [3.4.2.3 Trigger Interface Description](#page-89-0) . . . . . . . . . . . . . . 90 [3.4.2.4 Service Interface Mapping Set](#page-89-1) . . . . . . . . . . . . 90

[3.4.2.5 Service Interface Mapping for Service Oriented](#page-90-0)

[3.5 Machine Design](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [3.5.1 Tasks](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [3.5.1.1 Define and configure the network connections of a](#page-91-2)

[3.6 Diagnostic Mapping](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [3.6.1 Tasks](#page-92-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [3.6.1.1 Associate Diagnostic Mapping with Process Design](#page-92-4) 93 [3.6.1.2 Map Diagnostic Clear Condition to Port\(s\)](#page-93-0) . . . . . . 94 [3.6.1.3 Map Diagnostic Data](#page-93-1) . . . . . . . . . . . . . . . . . . 94 [3.6.1.4 Map Diagnostic Enable Condition to Ports](#page-94-0) . . . . . . 95 [3.6.1.5 Map Diagnostic Event to Port\(s\)](#page-94-1) . . . . . . . . . . . . 95 [3.6.1.6 Map Diagnostic Indicator to Port\(s\)](#page-95-0) . . . . . . . . . . 96

[3.6.1.7 Map Diagnostic Generic UDS Service Handler to](#page-95-1)

6 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.4.2.6 Service Instance To Signal Mapping Set](#page-90-1) . . . . . . . 91 [3.4.2.7 Service Instance To Signal Mapping](#page-90-2) . . . . . . . . . 91

[3.5.1.2 Configure the Service Discovery Message Exchange](#page-91-3) 92 [3.5.2 Work Products](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [3.5.2.1 Machine Design](#page-92-1) . . . . . . . . . . . . . . . . . . . . 93

[Communication](#page-90-0) . . . . . . . . . . . . . . . . . . . . . 91

[Machine](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . . 92

[Port\(s\)](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[3.6.1.8 Map Diagnostic Memory Destination to Port\(s\)](#page-95-2) . . . 96 [3.6.1.9 Map Diagnostic Operation Cycle to Port\(s\)](#page-96-0) . . . . . . 97 [3.6.1.10 Map Diagnostic Security Level to Port\(s\)](#page-96-1) . . . . . . . 97 [3.6.1.11 Map Diagnostic Service Data Identifier to Port\(s\)](#page-97-0) . . 98 [3.6.1.12 Map Diagnostic Storage Condition to Port\(s\)](#page-97-1) . . . . . 98 [3.6.1.13 Map Diagnostic Upload/Download to Port\(s\)](#page-97-2) . . . . . 98 [3.6.2 Work Products](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [3.6.2.1 Diagnostic Machine Extract](#page-98-1) . . . . . . . . . . . . . . 99 [3.6.2.2 DID](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [3.6.2.3 Diagnostic Enable Condition](#page-100-0) . . . . . . . . . . . . . . 101 [3.6.2.4 Diagnostic Event](#page-100-1) . . . . . . . . . . . . . . . . . . . . 101 [3.6.2.5 Diagnostic Mapping](#page-100-2) . . . . . . . . . . . . . . . . . . 101 [3.6.2.6 Diagnostic Operation Cycle](#page-101-0) . . . . . . . . . . . . . . 102 [3.6.2.7 Diagnostic Storage Condition](#page-102-0) . . . . . . . . . . . . . 103

[3.7 Adaptive Software](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [3.7.1 Tasks](#page-102-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [3.7.1.1 Generate Header Files for Service Interfaces](#page-102-3) . . . . 103 [3.7.1.2 Design Software Component for Adaptive Platform](#page-103-0) . 104 [3.7.1.3 Implement Software Component Functionality](#page-103-1) . . . . 104 [3.7.1.4 Compile Software Component](#page-104-0) . . . . . . . . . . . . . 105 [3.7.1.5 Develop Main Function](#page-104-1) . . . . . . . . . . . . . . . . . 105 [3.7.1.6 Configure Serialization for Adaptive Platform](#page-104-2) . . . . 105 [3.7.1.7 Generate Serialization Code for Adaptive Platform](#page-105-0) . 106 [3.7.1.8 Implement Service Proxies and Skeletons](#page-105-1) . . . . . . 106 [3.7.1.9 Build \(Adaptive\) Executable](#page-106-0) . . . . . . . . . . . . . . 107 [3.7.2 Work Products](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [3.7.2.1 Build Chain Configuration](#page-106-2) . . . . . . . . . . . . . . . 107 [3.7.2.2 Header Files for Service Interfaces](#page-106-3) . . . . . . . . . . 107 [3.7.2.3 \(Adaptive\) Executable](#page-107-0) . . . . . . . . . . . . . . . . . 108 [3.7.2.4 Implemented Service Proxies and Skeletons](#page-108-0) . . . . 109 [3.7.2.5 Main Function](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . 109 [3.7.2.6 Serialization Configuration for Adaptive Platform](#page-108-2) . . 109 [3.7.2.7 Serialization Source Code](#page-109-0) . . . . . . . . . . . . . . . 110 [3.7.2.8 Software Component Description for Adaptive Platform1](#page-109-1)10 [3.7.2.9 Software Component Object Code](#page-110-0) . . . . . . . . . . 111 [3.7.2.10 Software Component Source Code](#page-111-0) . . . . . . . . . . 112

[3.8 Platform and Machine](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.8.1 Tasks](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.8.1.1 Define ECU Resource Description](#page-111-3) . . . . . . . . . . 112 [3.8.1.2 Describe Available HW Resources](#page-112-0) . . . . . . . . . . 113 [3.8.1.3 Define Function Groups](#page-112-1) . . . . . . . . . . . . . . . . 113 [3.8.1.4 Define State Timeouts](#page-112-2) . . . . . . . . . . . . . . . . . 113 [3.8.1.5 Map Process To Machine](#page-113-0) . . . . . . . . . . . . . . . 114 [3.8.1.6 Configure OS for Adaptive Platform](#page-113-1) . . . . . . . . . . 114 [3.8.1.7 Configure Log and Trace module](#page-113-2) . . . . . . . . . . . 114 [3.8.1.8 Configure DoIP](#page-113-3) . . . . . . . . . . . . . . . . . . . . . 114

7 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.8.1.9 Configure NM module](#page-114-0) . . . . . . . . . . . . . . . . . 115 [3.8.2 Work Products](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [3.8.2.1 Middleware Library Header Files](#page-114-2) . . . . . . . . . . . 115 [3.8.2.2 Middleware Libraries](#page-114-3) . . . . . . . . . . . . . . . . . . 115 [3.8.2.3 ECU Resources Description](#page-115-0) . . . . . . . . . . . . . . 116 [3.8.2.4 Configured Machine on Adaptive ECU](#page-116-0) . . . . . . . . 117 [3.8.2.5 Machine Manifest](#page-116-1) . . . . . . . . . . . . . . . . . . . . 117 [3.8.2.6 Platform Object Code](#page-117-0) . . . . . . . . . . . . . . . . . 118 [3.8.2.7 Operating System for Adaptive Platform](#page-117-1) . . . . . . . 118 [3.8.2.8 Process to Machine Mapping](#page-117-2) . . . . . . . . . . . . . 118 [3.8.2.9 Function Groups](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [3.8.2.10 Per State Timeouts](#page-118-1) . . . . . . . . . . . . . . . . . . . 119

[3.9 Execution Manifest](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [3.9.1 Tasks](#page-118-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [3.9.1.1 Define Process](#page-118-4) . . . . . . . . . . . . . . . . . . . . . 119 [3.9.1.2 Define Startup Configuration](#page-119-0) . . . . . . . . . . . . . 120 [3.9.1.3 Define Execution Dependencies](#page-119-1) . . . . . . . . . . . 120 [3.9.1.4 Associate Process with Process Design](#page-119-2) . . . . . . . 120 [3.9.2 Work Products](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [3.9.2.1 Execution Manifest](#page-120-2) . . . . . . . . . . . . . . . . . . . 121 [3.9.2.2 Process](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [3.9.2.3 Process Design](#page-121-1) . . . . . . . . . . . . . . . . . . . . . 122 [3.9.2.4 Mode-dependent Startup Configuration](#page-121-2) . . . . . . . 122

[3.10 Service Instance](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [3.10.1 Tasks](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [3.10.1.1 Configure Service Interface Deployment](#page-122-2) . . . . . . . 123 [3.10.1.2 Define and Configure Service Instance](#page-123-0) . . . . . . . . 124 [3.10.1.3 Define SOME/IP timing](#page-123-1) . . . . . . . . . . . . . . . . 124 [3.10.1.4 Map Service Instance to Port Prototype](#page-123-2) . . . . . . . 124 [3.10.1.5 Map Service Instance to Machine](#page-124-0) . . . . . . . . . . . 125 [3.10.2 Work Products](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [3.10.2.1 Service Interface Deployment Configuration](#page-124-2) . . . . . 125 [3.10.2.2 Service Instance Configuration](#page-125-0) . . . . . . . . . . . . 126 [3.10.2.3 Service Instance To Machine Mapping](#page-125-1) . . . . . . . . 126 [3.10.2.4 Service Instance To Port Prototype Mapping](#page-125-2) . . . . . 126 [3.10.2.5 Service Instance Manifest](#page-126-0) . . . . . . . . . . . . . . . 127

[3.11 Deployment](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [3.11.1 Tasks](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 3.11.1.1 Create an initial [Software Package Manifest](#page-127-2) . 128 [3.11.1.2 Identify necessary \(software\) artifacts](#page-127-3) . . . . . . . . 128

[3.11.1.3 Collect belonging \(software\) artifacts of Sub Soft-](#page-128-0)

8 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.11.1.4 Model dependencies between Software Clusters](#page-128-1) . . 129 [3.11.1.5 Create installation instructions](#page-129-0) . . . . . . . . . . . . . 130 [3.11.2 Work Products](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [3.11.2.1 Software Cluster Design](#page-129-2) . . . . . . . . . . . . . . . . 130

[ware Clusters](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129

[3.11.2.2 Software Package](#page-130-0) . . . . . . . . . . . . . . . . . . . 131 [3.11.2.3 Software Cluster](#page-131-0) . . . . . . . . . . . . . . . . . . . . 132 [3.11.2.4 Software Package Manifest](#page-131-1) . . . . . . . . . . . . . . 132 [3.11.2.5 \(Sub\) Software Cluster Group](#page-132-0) . . . . . . . . . . . . . 133 [3.11.2.6 Uploadable Design Artifacts](#page-132-1) . . . . . . . . . . . . . . 133 [3.11.2.7 Back-end server](#page-133-0) . . . . . . . . . . . . . . . . . . . . 134

[A Change History](#page-134-0) 135

9 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[A.1 Change History for AP R20-11](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . 135 [A.1.1 Added Constraints in R20-11](#page-134-2) . . . . . . . . . . . . . . . . . . 135 [A.1.2 Changed Constraints in R20-11](#page-134-3) . . . . . . . . . . . . . . . . 135 [A.1.3 Deleted Constraints in R20-11](#page-134-4) . . . . . . . . . . . . . . . . . 135 [A.1.4 Added Traceables in R20-11](#page-134-5) . . . . . . . . . . . . . . . . . . 135 [A.1.5 Changed Traceables in R20-11](#page-134-6) . . . . . . . . . . . . . . . . . 135 [A.1.6 Deleted Traceables in R20-11](#page-134-7) . . . . . . . . . . . . . . . . . 135 [A.2 Change History for AP R19-11](#page-134-8) . . . . . . . . . . . . . . . . . . . . . . 135 [A.2.1 Added Constraints in R19-11](#page-134-9) . . . . . . . . . . . . . . . . . . 135 [A.2.2 Changed Constraints in R19-11](#page-135-0) . . . . . . . . . . . . . . . . 136 [A.2.3 Deleted Constraints in R19-11](#page-135-1) . . . . . . . . . . . . . . . . . 136 [A.2.4 Added Traceables in R19-11](#page-135-2) . . . . . . . . . . . . . . . . . . 136 [A.2.5 Changed Traceables in R19-11](#page-135-3) . . . . . . . . . . . . . . . . . 136 [A.2.6 Deleted Traceables in R19-11](#page-136-0) . . . . . . . . . . . . . . . . . 137 [A.3 Change History for AP 19-03](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . 137 [A.3.1 Added Constraints in 19-03](#page-136-2) . . . . . . . . . . . . . . . . . . . 137 [A.3.2 Changed Constraints in 19-03](#page-136-3) . . . . . . . . . . . . . . . . . 137 [A.3.3 Deleted Constraints in 19-03](#page-136-4) . . . . . . . . . . . . . . . . . . 137 [A.3.4 Added Traceables in 19-03](#page-136-5) . . . . . . . . . . . . . . . . . . . 137 [A.3.5 Changed Traceables in 19-03](#page-136-6) . . . . . . . . . . . . . . . . . . 137 [A.3.6 Deleted Traceables in 19-03](#page-137-0) . . . . . . . . . . . . . . . . . . 138 [A.4 Change History for AP 18-10](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . 138 [A.4.1 Added Constraints in 18-10](#page-137-2) . . . . . . . . . . . . . . . . . . . 138 [A.4.2 Changed Constraints in 18-10](#page-137-3) . . . . . . . . . . . . . . . . . 138 [A.4.3 Deleted Constraints in 18-10](#page-137-4) . . . . . . . . . . . . . . . . . . 138 [A.4.4 Added Traceables in 18-10](#page-137-5) . . . . . . . . . . . . . . . . . . . 138 [A.4.5 Changed Traceables in 18-10](#page-137-6) . . . . . . . . . . . . . . . . . . 138 [A.4.6 Deleted Traceables in 18-10](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [A.5 Change History for AP 18-03](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . 139 [A.5.1 Added Specification Items in AP 18-03](#page-138-2) . . . . . . . . . . . . 139 [A.5.2 Changed Specification Items in AP 18-03](#page-138-3) . . . . . . . . . . . 139 [A.5.3 Deleted Specification Items in AP 18-03](#page-138-4) . . . . . . . . . . . . 139 [A.6 Change History for AP 17-10](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . 140 [A.6.1 Added Specification Items in AP 17-10](#page-139-1) . . . . . . . . . . . . 140 [A.6.2 Changed Specification Items in AP 17-10](#page-139-2) . . . . . . . . . . . 140 [A.6.3 Deleted Specification Items in AP 17-10](#page-139-3) . . . . . . . . . . . . 140 [A.7 Change History for AP 17-03](#page-139-4) . . . . . . . . . . . . . . . . . . . . . . . 140 [A.7.1 Added Specification Items in AP 17-03](#page-139-5) . . . . . . . . . . . . 140

[A.7.2 Changed Specification Items in AP 17-03](#page-140-0) . . . . . . . . . . . 141 [A.7.3 Deleted Specification Items in AP 17-03](#page-140-1) . . . . . . . . . . . . 141

10 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**References**

<span id="page-10-0"></span>[1] Methodology

<span id="page-10-3"></span>[4] Glossary

AUTOSAR\_TR\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-7"></span>[8] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-10-4"></span>[5] Software Process Engineering Meta-Model Specification

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-10-8"></span>[9] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

11 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-10-1"></span>[2] Requirements on Methodology AUTOSAR\_RS\_Methodology

<span id="page-10-2"></span>[3] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-10-5"></span>[6] Software Component Template

<span id="page-10-6"></span>[7] Specification of Manifest

<span id="page-11-0"></span>**1 Introduction**

introduced new concepts.

be a synonym for [ECU-HW](#page-13-2).

<span id="page-11-1"></span>**1.1 Objective and Scope**

steps, called the AUTOSAR methodology.

The corresponding requirements are defined in [\[2\]](#page-10-1).

differ from the concepts of the AUTOSAR Classic Platform.

the subject of a separate document (foundation document) later.

carried out.c*[\(RS\\_METH\\_00006,](#page-15-1) [RS\\_METH\\_00020,](#page-15-2) [RS\\_METH\\_00056\)](#page-15-3)*

AUTOSAR requires a common technical approach for at least the major development

The methodology for the AUTOSAR Classic Platform is given by [\[1\]](#page-10-0), whereas this

The present expansion was necessary, because the AUTOSAR Adaptive Platform has

In contrast to the AUTOSAR Classic Platform, instances of [Adaptive Software](#page-78-3), are executed within the context of processes (which are entities managed by the operating system). If permitted by the configuration of the operating system, processes may be started, executed or stopped, at any time during the life cycle of a [Machine](#page-13-0). As a consequence, the way of configuration (by the means of [Manifest](#page-13-1)s) or when and how software packages are deployed (e.g., by software updates over-the-air) clearly

Moreover, the term [Machine](#page-13-0) has been newly introduced with the AUTOSAR Adaptive Platform. A [Machine](#page-13-0) is quasi a virtualized [ECU-HW](#page-13-2), an entity where software can be deployed to. In this spirit, one real [ECU-HW](#page-13-2) could run several [Machine](#page-13-0)s, even though the methodology will not detail this. In the simplest case the term [Machine](#page-13-0) may only

Although the list is not complete, aforementioned aspects may serve as sufficient mo-

Despite all the differences, there are also many commonalities, such as the description of the system features, like topologies or hardware capabilities. This document, however, will rather focus on the specifics of the AUTOSAR Adaptive platform, in order to avoid duplications. The specification of the common aspects of both platforms may be

<span id="page-11-2"></span>**[TR\_AMETH\_00100] Scope of the Methodology for the AUTOSAR Adaptive Platform** dThe methodology for the AUTOSAR Adaptive Platform describes main aspects (use-cases, tasks, work products, ...) necessary to build an Adaptive AUTOSAR system and how they relate to each other. However, the methodology does neither provide a complete process description, nor does it stipulate a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

12 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tivation to provide a separate methodology for the AUTOSAR Adaptive Platform.

document defines the methodology for the AUTOSAR Adaptive Platform.

This document will follow the policies of the AUTOSAR Classic Platform, i.e., the way

Thus, the outline of this document follows roughly its counterpart of the AUTOSAR

The rest of this section documents the policies utilized and the requirements traceability

Section [2](#page-18-0) describes the major use cases for the development of a system implementing an AUTOSAR Adaptive Platform. Note that the description of the life cycle of a

Section [3](#page-75-0) lists and describes all tasks and work products, which are used in the

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. Machine. As a general rule, plural forms of technical terms are created by adding "s" to the singular

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

The following table contains a list of abbreviations used in the scope of this document

<span id="page-12-3"></span>5

13 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[3\]](#page-10-2)).

along with the spelled-out meaning of each of the abbreviations.

ABI Application Binary Interface AP AUTOSAR Adaptive Platform

API Application Programming Interface

[Software Package](#page-130-1) is not included in the AUTOSAR methodology.

how to model use-cases, how to structure the document and the way to specify.

<span id="page-12-0"></span>**1.2 Document Outline**

descriptions of the use cases in section [2.](#page-18-0)

<span id="page-12-1"></span>**1.3 Document Conventions**

Classic Platform:

map.

lowing.

form, e.g. Machines.

<span id="page-12-2"></span>**1.4 Abbreviations**

*Abbreviation Meaning*

ARXML AUTOSAR XML

4

For clarity we use the term CP Gateway instead.

combination of AP and CP stacks.

tance this is explicitly mentioned.

<span id="page-13-4"></span>is not applicable for AP and

ECU-HW (with hypervisor).

is not applicable for CP and

ECU-HW (with hypervisor).

module or service.

TR Glossary ([\[4\]](#page-10-3)) defines: A gateway is functionality within an ECU that performs a frame or signal mapping function between two communication systems. Communication system in this context means e.g. a CAN system or one channel of a

AUTOSAR TR Glossary ([\[4\]](#page-10-3)) defines: ECU = Electronic Con-

For clarity we use the terms ECU-HW and ECU-Instance in-

We consider an Electronic Control Unit as a container for any

For this document the term ECU-HW is typically abstracted/independent from physical or virtual realization - if issues like ECU-Housing containing multiple physical ECU-HW, or physical ECU-HW providing multiple virtual ECU-HWs are of impor-

may run on physical ECU-HW (without hypervisor) or on virtual

may run on physical ECU-HW (without hypervisor) or on virtual

An ECU-Instance is a single instantiation of a CP stack,

<span id="page-13-7"></span>A Machine is a single instantiation of an AP stack,

<span id="page-13-1"></span>Manifest A description to specify the behavior of an AUTOSAR platform

5

14 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Abbreviation Meaning*

CP Gateway

<span id="page-13-3"></span>ECU

<span id="page-13-2"></span>ECU-HW

ECU-Instance

(Adaptive) Ma-

<span id="page-13-0"></span>chine

HW Hardware ID Identifier

IP Internet Protocol

<span id="page-13-5"></span>CP AUTOSAR Classic Platform

DoIP Diagnostics over IP DM Diagnostic Manager

DTC Diagnostic Trouble Code

trol Unit.

E/E system Electric and Electronic system

JSON JavaScript Object Notation

NM Network Management

NV Non-Volatile

stead.

<span id="page-13-6"></span>FlexRay system.

<span id="page-14-8"></span><span id="page-14-4"></span>4

PortInterface An AUTOSAR interface that is used an AUTOSAR Software

<span id="page-14-7"></span>**Table 1.1: Abbreviations used in the scope of this Document**

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only mention the

<span id="page-14-2"></span>**[TR\_AMETH\_00101] Definition of tasks, work products and use cases** dThe methodology describes typical use cases by means of activitys, entities to aggregate tasks and their corresponding work products. Tasks are defined as reusable elements: input information (e.g., stored within particular work products) is pro-

<span id="page-14-3"></span>**[TR\_AMETH\_00102] Types and kinds of work products** dWork products are either artifacts or deliverables and can be of the kind AUTOSAR XML, source

<span id="page-14-1"></span><sup>1</sup>This document describes use cases in Section [2,](#page-18-0) tasks and work products in Section [3.](#page-75-0)

15 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

main principles here. Please refer to section 1.5 in [\[1\]](#page-10-0) for further details.

cessed in order to generate new work products.c*[\(RS\\_METH\\_00018\)](#page-15-4)*

code, object code, executable, text or custom.c*[\(RS\\_METH\\_00018\)](#page-15-4)*

*Abbreviation Meaning*

OS Operating System

SD Service Discovery

TLV Tag Length Value

SWC Software Component

TCP Transport Control Protocol

UDS Unified Diagnostic Services

UML Unified Modeling Language UUID Universally Unique Identifier

XML Extensible Markup Language

UDP User datagram Protocol

VFB Virtual Functional Bus

XSD XML Schema Definition

<span id="page-14-0"></span>**1.5 Methodology Concepts**

OEM Original Equipment Manufacturer

<span id="page-14-9"></span><span id="page-14-6"></span>Component.

POSIX Portable Operating System Interface

UCM Update and Configuration Management

SOME/IP Scalable service-Oriented MiddlewarE over IP

PHM Platform Health Management

<span id="page-14-5"></span>AUTOSAR AP R20-11

[1](#page-14-1)

[\[TR\\_AMETH\\_00016\]](#page-48-4) [\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00013\]](#page-43-4)

[\[TR\\_AMETH\\_00212\]](#page-39-3) [\[TR\\_AMETH\\_00213\]](#page-40-0)

[\[TR\\_AMETH\\_00101\]](#page-14-2) [\[TR\\_AMETH\\_00102\]](#page-14-3) [\[TR\\_AMETH\\_00200\]](#page-18-5)

[\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00001\]](#page-21-0) [\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00200\]](#page-18-5) [\[TR\\_AMETH\\_00201\]](#page-19-1) [\[TR\\_AMETH\\_00202\]](#page-20-0) [\[TR\\_AMETH\\_00205\]](#page-24-0)

[\[TR\\_AMETH\\_00019\]](#page-52-1) [\[TR\\_AMETH\\_00020\]](#page-47-2) [\[TR\\_AMETH\\_00034\]](#page-52-2) [\[TR\\_AMETH\\_00035\]](#page-47-3) [\[TR\\_AMETH\\_00204\]](#page-22-0)

[\[TR\\_AMETH\\_00013\]](#page-43-4) [\[TR\\_AMETH\\_00018\]](#page-49-1)

[\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00012\]](#page-43-5) [\[TR\\_AMETH\\_00013\]](#page-43-4) [\[TR\\_AMETH\\_00016\]](#page-48-4) [\[TR\\_AMETH\\_00018\]](#page-49-1)

<span id="page-15-5"></span>**[TR\_AMETH\_00226] Documentation of work products** dIn order to document design decisions or restrictions during the development process, each work product may

The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification (SPEM) [\[5\]](#page-10-4). The symbols are those used by the

The following table references the requirements specified in the corresponding require-

aggregate a corresponding documentation.c*[\(RS\\_METH\\_00069\)](#page-16-0)*

**Requirement Description Satisfied by**

how to build an AUTOSAR

independent of programming

building a system of both AUTOSAR and Non-AUTOSAR

round-trip engineering

different abstraction levels

top-down and bottom-up

incorporate the usage of industry standard tools

shall not be bound to a particular

16 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

activities that reference tools

<span id="page-15-1"></span>**[RS\_METH\_00006]** The methodology shall explain

<span id="page-15-8"></span>**[RS\_METH\_00016]** The methodology shall support

<span id="page-15-2"></span>**[RS\_METH\_00020]** The methodology shall support

<span id="page-15-6"></span>**[RS\_METH\_00032]** The methodology shall support

<span id="page-15-7"></span>**[RS\_METH\_00041]** The methodology shall support

<span id="page-15-11"></span>**[RS\_METH\_00042]** The methodology shall

<span id="page-15-3"></span>**[RS\_METH\_00056]** The AUTOSAR methodology

<span id="page-15-9"></span>**[RS\_METH\_00066]** The methodology shall allow

approaches

life-cycle model

[ECU](#page-13-3)s

modular

<span id="page-15-10"></span>**[RS\_METH\_00015]** The methodology shall be

<span id="page-15-4"></span>**[RS\_METH\_00018]** The methodology shall be

system

languages

Enterprise Architect modeling tool.

ments document [\[2\]](#page-10-1).

<span id="page-15-0"></span>**1.6 Requirements Traceability**

[\[TR\\_AMETH\\_00226\]](#page-15-5)

[\[TR\\_AMETH\\_00014\]](#page-43-6) [\[TR\\_AMETH\\_00015\]](#page-44-1) [\[TR\\_AMETH\\_00016\]](#page-48-4) [\[TR\\_AMETH\\_00024\]](#page-57-3)

[\[TR\\_AMETH\\_00029\]](#page-60-1) [\[TR\\_AMETH\\_00033\]](#page-60-2) [\[TR\\_AMETH\\_00203\]](#page-20-1)

[\[TR\\_AMETH\\_00203\]](#page-20-1)

[\[TR\\_AMETH\\_00208\]](#page-32-0) [\[TR\\_AMETH\\_00210\]](#page-34-1)

[\[TR\\_AMETH\\_00001\]](#page-21-0) [\[TR\\_AMETH\\_00007\]](#page-29-4) [\[TR\\_AMETH\\_00008\]](#page-29-5) [\[TR\\_AMETH\\_00009\]](#page-29-6) [\[TR\\_AMETH\\_00212\]](#page-39-3) [\[TR\\_AMETH\\_00213\]](#page-40-0)

[\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00010\]](#page-43-7) [\[TR\\_AMETH\\_00011\]](#page-43-8) [\[TR\\_AMETH\\_00012\]](#page-43-5) [\[TR\\_AMETH\\_00013\]](#page-43-4) [\[TR\\_AMETH\\_00014\]](#page-43-6) [\[TR\\_AMETH\\_00015\]](#page-44-1) [\[TR\\_AMETH\\_00018\]](#page-49-1) [\[TR\\_AMETH\\_00205\]](#page-24-0) [\[TR\\_AMETH\\_00207\]](#page-21-1) [\[TR\\_AMETH\\_00208\]](#page-32-0) [\[TR\\_AMETH\\_00210\]](#page-34-1)

[\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00004\]](#page-25-0) [\[TR\\_AMETH\\_00005\]](#page-25-1) [\[TR\\_AMETH\\_00021\]](#page-37-3) [\[TR\\_AMETH\\_00022\]](#page-53-1) [\[TR\\_AMETH\\_00023\]](#page-54-0) [\[TR\\_AMETH\\_00024\]](#page-57-3) [\[TR\\_AMETH\\_00025\]](#page-58-1) [\[TR\\_AMETH\\_00026\]](#page-58-2) [\[TR\\_AMETH\\_00027\]](#page-60-3) [\[TR\\_AMETH\\_00028\]](#page-60-4) [\[TR\\_AMETH\\_00029\]](#page-60-1) [\[TR\\_AMETH\\_00033\]](#page-60-2) [\[TR\\_AMETH\\_00214\]](#page-54-1) [\[TR\\_AMETH\\_00215\]](#page-54-2) [\[TR\\_AMETH\\_00216\]](#page-53-2) [\[TR\\_AMETH\\_00217\]](#page-53-3)

<span id="page-16-0"></span>**[RS\_METH\_00069]** It shall be possible to add

product

<span id="page-16-7"></span>**[RS\_METH\_00077]** The methodology shall support

<span id="page-16-1"></span>**[RS\_METH\_00078]** The methodology shall explain

<span id="page-16-2"></span>**[RS\_METH\_00079]** The methodology shall explain

<span id="page-16-6"></span>**[RS\_METH\_00200]** The methodology shall support

<span id="page-16-3"></span>**[RS\_METH\_00201]** The methodology shall explain

<span id="page-16-4"></span>**[RS\_METH\_00202]** The methodology shall explain

<span id="page-16-5"></span>**[RS\_METH\_00203]** The methodology shall explain

supplier

system

Application

precise and human readable documentation to each work

different views on the SW-C structure by [OEM](#page-14-4)s and suppliers

the typical usage of different views on the system of the [OEM](#page-14-4)

the typical usage of different views on the system of the

building a system consisting of several AUTOSAR platforms

how to design the services of a

how to develop an Adaptive

the high-level usage of the Manifest Specification

17 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00021\]](#page-37-3) [\[TR\\_AMETH\\_00022\]](#page-53-1) [\[TR\\_AMETH\\_00023\]](#page-54-0) [\[TR\\_AMETH\\_00031\]](#page-63-3) [\[TR\\_AMETH\\_00214\]](#page-54-1) [\[TR\\_AMETH\\_00215\]](#page-54-2) [\[TR\\_AMETH\\_00216\]](#page-53-2) [\[TR\\_AMETH\\_00217\]](#page-53-3)

[\[TR\\_AMETH\\_00006\]](#page-25-2) [\[TR\\_AMETH\\_00031\]](#page-63-3) [\[TR\\_AMETH\\_00206\]](#page-66-0)

[\[TR\\_AMETH\\_00005\]](#page-25-1) [\[TR\\_AMETH\\_00027\]](#page-60-3) [\[TR\\_AMETH\\_00028\]](#page-60-4) [\[TR\\_AMETH\\_00029\]](#page-60-1) [\[TR\\_AMETH\\_00033\]](#page-60-2)

[\[TR\\_AMETH\\_00017\]](#page-48-5) [\[TR\\_AMETH\\_00019\]](#page-52-1) [\[TR\\_AMETH\\_00020\]](#page-47-2) [\[TR\\_AMETH\\_00034\]](#page-52-2) [\[TR\\_AMETH\\_00035\]](#page-47-3) [\[TR\\_AMETH\\_00212\]](#page-39-3) [\[TR\\_AMETH\\_00213\]](#page-40-0)

<span id="page-17-1"></span>**[RS\_METH\_00204]** The methodology shall describe

<span id="page-17-3"></span>**[RS\_METH\_00205]** The methodology shall describe

<span id="page-17-2"></span>**[RS\_METH\_00206]** The methodology shall explain

<span id="page-17-4"></span>**[RS\_METH\_00207]** The methodology shall explain

<span id="page-17-0"></span>**1.7 Known Limitations**

Platform

how to configure a machine for

how to deploy software on the

how to configure the instances

The sections related to the deployment of [Software Package](#page-130-1)s, i.e., Section [2.4.5](#page-63-0) (Set up an initial Machine), Section [2.4.6](#page-65-0) (Create [Software Package](#page-130-1)s) and Section [2.4.7](#page-72-0) (Management and provision of [Software Package](#page-130-1)s), are still under discussion.

18 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Adaptive Platform

of services of a system

how to develop Platform Software for the Adaptive

the Adaptive Platform

<span id="page-18-0"></span>**2 Use Cases for the Adaptive Platform**

AUTOSAR Adaptive Platform.

approximation.

<span id="page-18-2"></span>**2.1.1 Purpose**

<span id="page-18-3"></span>**2.1.2 Description**

on its particular aspects.

*concerns* and *abstraction*.

• Analysis

• System

<span id="page-18-4"></span>**2.1.2.1 Domains of Development**

<span id="page-18-1"></span>**2.1 Overall View**

This section describes the main use cases for building a system based on the

Each section consists of subsections for the overall purpose of the use case, the de-

Please be aware that the roles shown in the diagrams may only be regarded as a good

This section provides an overview of the design and development steps to build a system based on the AUTOSAR Adaptive Platform. The main activities of the overall development are depicted in Figure [2.6.](#page-26-1) An overview of the workflow including relevant work products is given in Figure [2.7.](#page-28-0) A brief description of these main steps is given below in Section [2.1.2.](#page-18-3) For a detailed description please refer to the relevant sections.

It is good practice to decompose the development of complex systems into different work phases, for example analysis, design, implementation and the like. Each work phase will thereby be linked to a different level of abstraction. Moreover, each stakeholder of this development will need a distinct view on the system in order to emphasize

Thus, all this needs to somehow be represented by the methodology, too. In this respect, the methodology of the AUTOSAR Classic Platform is structured into so-called domains of development [\[1\]](#page-10-0), which is in some way a mix of the concepts *separation of*

<span id="page-18-5"></span>**[TR\_AMETH\_00200] Domains of development utilized for the methodology of the AUTOSAR Adaptive Platform** dThe methodology of the Adaptive Platform shall be

19 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The methodology of the AUTOSAR Adaptive Platform will follow this approach.

structured by the following domains of development:

• Architecture and Design

scription in terms of specifications, and the modeled workflow according to [\[5\]](#page-10-4).

• Software Development

<span id="page-19-0"></span>**2.1.2.2 Fundamental Activities**

corresponding use-cases/activities.

**2.1.2.2.2 Architecture and Design**

activity [Develop a Function Architecture](#page-77-5).

in software or hardware or as a mix of both.

**2.1.2.2.1 Analysis**

behavior.

• Integration and Deployment

Analysis tasks are often necessary for the purpose of preparing later decisions. One line of inquiry may be to identify and investigate timing critical event chains between sensors and actuators of a vehicle function in order to comply with the required timing

Although the present version does not, later versions of this document will specify

<span id="page-19-2"></span>**Figure 2.1: From the [Function Architecture](#page-79-3) to a [Common Software Architecture](#page-79-4)**

<span id="page-19-1"></span>**[TR\_AMETH\_00201] Develop a Function Architecture** dAn engineer, e.g., an E/E system architect, may evaluate features and requirements necessary for a specific E/E vehicle project in order to form an appropriate [Function Architecture](#page-79-3) during the

The [Function Architecture](#page-79-3) is composed of a number of function networks. A function network consists of a set of function blocks with their interfaces and corresponding interconnections. One functionality is encapsulated within one function block. Therefore, a particular function network represents all functionality that is needed to execute a particular feature (vehicle function). Note, that function blocks may be realized

20 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

c*[\(RS\\_METH\\_00018,](#page-15-4) [RS\\_METH\\_00032\)](#page-15-6)*

The result of this activity, i.e., the [Function Architecture](#page-79-3) can be specified by

<span id="page-20-0"></span>**[TR\_AMETH\_00202] Develop a Common Software Architecture** dAnother engineer, e.g., a software architect, could take the [Function Architecture](#page-79-3) as one input to deduce a corresponding [Common Software Architecture](#page-79-4) while executing an

The [Common Software Architecture](#page-79-4) provides a dedicated view of all software entities and their communication relation within the E/E vehicle system. In this light, the [Common Software Architecture](#page-79-4) comprises both types, AUTOSAR software components of the Classic Platform as well as those entities that form later an [Adap](#page-78-3)[tive Software](#page-78-3) deployed to an Adaptive Platform-based machine. It is important to stress this, because not only software components of the same platform type communicate among each other. There is also a service oriented communication possible

between software components or entities that belong to different platform types.

The communication entry and exit points of components are ports typed by a particular interface definition. In case of the Adaptive Platform, interfaces are expressed as [Ser](#page-83-1)[viceInterfaces](#page-83-1). In this respect, typed ports are means to instantiate specific interface

The term *component* may also include the term *compositions of components*. An [Adaptive Software](#page-78-3) may also be subdivided into more fine-granular components.

The result of this activity, i.e., the [Common Software Architecture](#page-79-4) can be speci-

<span id="page-20-3"></span>**Figure 2.2: Views of subsystems enable to emphasize on relevant aspects**

<span id="page-20-1"></span>**[TR\_AMETH\_00203] Provide views of subsystems** dA subsystem is a reduced part

<span id="page-20-2"></span><sup>1</sup>Figure [2.1](#page-19-2) shows that a functionality may be implemented by one or more software components, by software components which are finally be mapped either to a machine running an AUTOSAR Adaptive Platform (gray boxes, named AApl for Adaptive Application) or to a Classic Platform [ECU-Instance](#page-13-4).

21 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

of the overall technical system and emphasizes on relevant aspects of it.

[1](#page-20-2)

means of the [Abstract System Description](#page-78-4).

activity [Develop a Common Software Architecture](#page-77-6).

This activity is optional.c*[\(RS\\_METH\\_00032\)](#page-15-6)*

fied by means of the [System Description](#page-79-5).

This activity is optional.c*[\(RS\\_METH\\_00032\)](#page-15-6)*

definitions.

[2](#page-21-2)

It is absolutely feasible, for example, to generate a pure VFB view or a view on a mixed Adaptive/Classic Platform subsystem. Latter could contain all those software entities which communicate at least to one other Adaptive Application Software. It may be usable to develop the interfaces for communication between software components/entities which belong to different platforms (namely AUTOSAR Adaptive Platform

<span id="page-21-0"></span>**[TR\_AMETH\_00001] Identify Service Interfaces** dDuring this activity, services for service-oriented communication are specified, i.e., particular events, methods and fields per interface. This may be done independently of any assignation to specific software components or any instantiation. In this respect it may be seen as a preparation step towards the development of Adaptive Software entities.c*[\(RS\\_METH\\_00201,](#page-16-3)*

<span id="page-21-1"></span>**[TR\_AMETH\_00207] Design communication between Classic Platform [ECU-](#page-13-4)[Instance](#page-13-4)s and Adaptive Platform [Machine](#page-13-0)s** d[Adaptive Software](#page-78-3) communicates in a service oriented manner. However, a typical vehicle will be equipped with

[ECU-HW](#page-13-2) that hosts [CP](#page-13-5) [ECU-Instance](#page-13-4)s and [AP](#page-12-3) [Machine](#page-13-0)s in any combination.

Thus, it is very likely that [ECU-Instance](#page-13-4)s and [Machine](#page-13-0)s need to communicate:

• If the [ECU-Instance](#page-13-4) implements [SOME/IP](#page-14-5) the service oriented communication

**–** This works directly if both sides implement compatible [SOME/IP](#page-14-5) messages

**–** In case of incompatible [SOME/IP](#page-14-5) messages a [CP Gateway](#page-13-6) is required to

• If the [ECU-Instance](#page-13-4) communicates only in a signal based way, a [Sig-](#page-31-2)

Both sides use different [PortInterface](#page-14-6) types, the artifact [Service Interface](#page-90-3) [Mapping for Service Oriented Communication](#page-90-3) documents this communica-

<span id="page-21-2"></span><sup>2</sup>Figure [2.2](#page-20-3) shows two possible views on subsystems deduced from the [Common Software Ar-](#page-79-4)

<span id="page-21-4"></span><sup>4</sup>The use case of [SOME/IP](#page-14-5) communication is elaborated in section [2.2.2.1.](#page-31-1) The use case of [Signal-](#page-31-2)

22 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

This activity is optional.c*[\(RS\\_METH\\_00078,](#page-16-1) [RS\\_METH\\_00079\)](#page-16-2)*

or AUTOSAR Classic Platform).

[3](#page-21-3)

with [Machine](#page-13-0)s can be achieved.

achieve compatibility on bus level

[nal-to-Service Translation](#page-31-2) is needed.

[4](#page-21-4)

on bus level.

tion scenario.c*[\(RS\\_METH\\_00202\)](#page-16-4)*

<span id="page-21-3"></span><sup>3</sup>This use case is elaborated in section [2.2.1.](#page-29-1)

[to-Service Translation](#page-31-2) is elaborated in section [2.2.2.2.](#page-34-0)

[chitecture](#page-79-4).

*[RS\\_METH\\_00032\)](#page-15-6)*

<span id="page-22-1"></span>Design signal oriented communication between Classic and Adaptive Platform

0..1

«nesting»

**Figure 2.3: Design Communication between Classic Platform and Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* Higher level activity that encloses all activities which are necessary to design communication between a Classic Platform (ECU) and a Adaptive Platform.

0..1

0..1

**Table 2.1: Design communication between Classic and Adaptive Platform**

Like for the CP methodology [\[1\]](#page-10-0), this development domain will cover activities which refine the [Common Software Architecture](#page-79-4) into a system defined by specific [ECU-Instance](#page-13-4)s or [Machine](#page-13-0)s. In this respect, the main activities/issues specified

The subsequent specifications of the Classic Platform methodology shall also be ap-

23 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• *Development of the System (TR\_METH\_01046)* and *(Develop) the overall system (TR\_METH\_01048)*, which talk about the refinement of the [VFB](#page-14-7) by the definition of a topology of [ECU-Instance](#page-13-4)s and networks and the deployment of software components onto [ECU-Instance](#page-13-4)s, with the extensions necessary for the [Com](#page-79-4)[mon Software Architecture](#page-79-4) and the additions to specify [Machine](#page-13-0)s and the

plicable for the Adaptive Platform (by following their general meanings):

corresponding mapping of [Machine](#page-13-0)s to [ECU-HW](#page-13-2)s.

Design communication between Classic and Adaptive Platform

Design service oriented communication between Classic and Adaptive Platform

Design::Communication *Brief Description* Design communication between CP and AP

*Relation Type Related Element Mult. Note*

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

[communication between](#page-35-0) [Classic and Adaptive](#page-35-0)

there will be in principle also valid here (see Figure [2.4\)](#page-23-1).

<span id="page-22-0"></span>**[TR\_AMETH\_00204] Develop the System** d

Aggregates [Design service oriented](#page-33-0)

Aggregates [Design signal oriented](#page-35-0)

**2.1.2.2.3 System**

[Platform](#page-33-0)

[Platform](#page-35-0)

0..1 «nesting»

*Activity* **Design communication between Classic and Adaptive Platform**

• *Two phase development approach (TR\_METH\_01047)* and *Interaction between organizations (TR\_METH\_01049)*, which structures the collaboration between

<span id="page-23-1"></span>**Figure 2.4: System development: [ECU-HW](#page-13-2)s, communication networks, mapping of soft-**

<span id="page-23-0"></span>**[TR\_AMETH\_00002] Develop Adaptive Software** dOnce the service interfaces have been defined, Adaptive Software of category application-level and platform-level can be developed. The development may include several sub-activities like analysis, design, implementation or test. The most important artifacts of this activity are either sourcecode or object-code files, depending on whether or not the developer knows the [Build](#page-106-4) [Chain Configuration](#page-106-4) beforehand. The artifacts are handed over to an integrator.c

[5](#page-23-2)

<span id="page-23-2"></span><sup>5</sup>Sections [2.3.1](#page-43-1) and [2.3.2](#page-46-0) will refine the necessary activities associated with the development of

24 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**ware entities to [ECU-Instance](#page-13-4)s or [Machine](#page-13-0)s**

**2.1.2.2.4 Software Development**

*[\(RS\\_METH\\_00202,](#page-16-4) [RS\\_METH\\_00032\)](#page-15-6)*

application-level and platform-level software.

different parties, like between OEMs and their suppliers.

c*[\(RS\\_METH\\_00041\)](#page-15-7)*

Adaptive Software

Develop Adaptive Platformlevel Software

«output»

0..1

Develop Adaptive Application

0..1

«nesting»

Develop Adaptive Software

«nesting»

**Figure 2.5: Develop Adaptive Software**

The term *Integration and deployment of software* (on the Adaptive Platform) refers to all activities that are necessary to make designated software run on a specific machine, determined by its hardware, connected networks, its operating system and (some)

<span id="page-24-0"></span>**[TR\_AMETH\_00205] Integrate Software** dAn integrator will either take source-code or object-code files delivered by the software development and will bind them together in order to form an Executable for a specific machine and notably its application binary

This activity does not include instantiation, i.e., the binding of an actual Executable to the context of an [Process](#page-121-3) (exactly one Executable per [Process](#page-121-3)).c*[\(RS\\_METH\\_-](#page-16-4)*

<span id="page-24-1"></span>**[TR\_AMETH\_00003] Configuration of the Machine** dA [Machine](#page-13-0) has a configuration that is tailored as per [ECU Resources Description](#page-115-1) of a concrete [ECU-HW](#page-13-2). Due to this the activities [Define machine](#page-55-0) and [Finalize machine configuration](#page-56-0) are

The Activity [Develop the communication structure by means of Ma](#page-38-1)[chineDesign](#page-38-1) - which is in the scope of a communication designer of an [OEM](#page-75-5) is a precondition for this. This happens in an early design phase, the resulting [Machine Design](#page-92-5) represents requirements regarding the network communication for

• The first step is the configuration of the communication structure of a prospective [Machine](#page-13-0) and will be performed by a communication designer of an [OEM](#page-75-5) as part

Thus, the configuration of the [Machine](#page-13-0) is subdivided into two process steps:

<span id="page-24-2"></span><sup>6</sup>Section [2.4.1](#page-48-1) will refine the necessary activities associated with the integration of software.

25 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

platform-level Adaptive Software, in order to satisfy all requirements.

[6](#page-24-2)

in scope of [Tier 1](#page-75-4) company integrators.

Software

**2.1.2.2.5 Integration and Deployment**

See also [3.2.1.1](#page-77-2)

interface (ABI).

*[00202,](#page-16-4) [RS\\_METH\\_00032\)](#page-15-6)*

a prospective [Machine](#page-13-0).

of the (system) design phase. Result is a [Machine Design](#page-92-5).

c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

[9](#page-25-5)

[Software Package](#page-130-1)s. This means that:

[10](#page-25-6)

to be accessible by the machines in the field.

<span id="page-25-4"></span><sup>8</sup>The creation of the [Execution Manifest](#page-120-0) is detailed in Section [2.4.3.](#page-57-0)

dependencies of processes.c*[\(RS\\_METH\\_00203\)](#page-16-5)*

[1](#page-75-4) company.

*[RS\\_METH\\_00203\)](#page-16-5)*

[Package](#page-130-1).

c*[\(RS\\_METH\\_00205\)](#page-17-3)*

[Machine Manifest](#page-116-2).

[Software Package](#page-130-1)s.

<span id="page-25-5"></span><sup>9</sup>See Section [2.4.4](#page-59-0) for details.

• The second step covers activities and tasks for the configuration of a [Machine](#page-13-0) to be deployed on a real [ECU-HW](#page-13-2) and will be performed by an integrator of a [Tier](#page-75-4)

The resulting configuration is then part of the [Machine Manifest](#page-116-2).

[7](#page-25-3)

<span id="page-25-0"></span>**[TR\_AMETH\_00004] Creation of the [Execution Manifest](#page-120-0)** dExecutables of an Adaptive Software are instantiated by means of the [Execution Manifest](#page-120-0). Instantiation here means to bind the executables to the context of specific processes of the operating system. Each process may start with a different start-up configuration depending on a machine mode. Further on, the [Execution Manifest](#page-120-0) may also define

<span id="page-25-1"></span>**[TR\_AMETH\_00005] Configuration of the service instances** dDuring this activity, the service instances are configured, notably the binding of the service interfaces to a chosen transport layer, whether a specific service instance is either provided or required and the mapping to a dedicated machine. The configurations of the service instance are manifested in the [Service Instance Manifest](#page-126-1).c*[\(RS\\_METH\\_00206,](#page-17-2)*

<span id="page-25-2"></span>**[TR\_AMETH\_00006] Deployment of the application software** dSoftware is deployed to a machine, i.e., a particular Adaptive AUTOSAR Platform instance, by means of

1. associated software artifacts need to be compiled into a dedicated [Software](#page-130-1)

2. [Software Package](#page-130-1)s are provided by an OEM-specific Back-end server in order

<span id="page-25-3"></span><sup>7</sup>See Section [2.2.3](#page-37-0) for details regarding [Machine Design](#page-92-5). See Section [2.4.2](#page-51-0) for details regarding

<span id="page-25-6"></span><sup>10</sup>See section [2.4.6](#page-65-0) regarding create [Software Package](#page-130-1)s. See section) [2.4.7](#page-72-0) regarding deploy

26 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[8](#page-25-4)

Define and Configure Service

Finalize machine configuration

Set Up Initial Machine

Create Software Package

Instances

Provide and manage Software

Packages

Adaptive Methodology Overview

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Define machine Create Execution Manifest

<span id="page-26-0"></span>**2.1.2.3 Workflow**

Develop Adaptive Software

Develop the communication structure by means of MachineDesign

Create Diagnostic Mapping

Design communication between Classic and Adaptive Platform

Develop a Service Interface

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

<span id="page-26-1"></span>Integrate Software

Methodology Overview *Brief Description* High-level view of the adaptive AUTOSAR methodology

*Relation Type Related Element Mult. Note*

*Process Pattern* **Adaptive Methodology Overview**

Aggregates [Create Diagnostic Mapping](#page-41-1) 1 Aggregates [Create Execution Manifest](#page-58-3) 1 Aggregates [Create Software Package](#page-70-0) 1

Aggregates [Define machine](#page-55-0) 1

Aggregates [Develop Adaptive Software](#page-77-7) 1

[Service Instances](#page-61-1)

[between Classic and](#page-22-1) [Adaptive Platform](#page-22-1)

[Platform-level Software](#page-47-4)

Aggregates [Define and Configure](#page-61-1)

Aggregates [Design communication](#page-22-1)

Aggregates [Develop Adaptive](#page-47-4)

Select OS Distribution

«nesting»

«nesting»

«nesting»

**Figure 2.6: Adaptive Methodology Overview: Overall Structure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Adaptive

*Description* This process pattern covers the typical activities to develop an Adaptive AUTOSAR system.

1

1

1

5

27 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Description

4

1

1

1

1

**Table 2.2: Adaptive Methodology Overview**

28 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Process Pattern* **Adaptive Methodology Overview** Aggregates [Develop a Service Interface](#page-30-1) [Description](#page-30-1)

[configuration](#page-56-0)

Aggregates [Integrate Software](#page-49-2) 1

Aggregates [Select OS Distribution](#page-52-3) 1 Aggregates [Set Up Initial Machine](#page-64-1) 1

[Software Packages](#page-73-1)

[structure by means of](#page-38-1) [MachineDesign](#page-38-1)

Aggregates [Develop the communication](#page-38-1)

Aggregates [Finalize machine](#page-56-0)

Aggregates [Provide and manage](#page-73-1)

Autosar AP Standard Package

«input»

0..1

Develop a Service Interface Description

0..1 «input»

> Develop Adaptive Application Software

«output»

Software Component Object Code

0..\* «input»

«output» 1

0..\*

(Adaptive) Executable

«output»

1..\*

Integrate Software

Machine Manifest

Define machine

«output» 1

Machine Design

1

1

1

«output»

«input»

«input»

Develop the communication structure by means of MachineDesign

«input» 1

«input»

«input»

1

Define and Configure Service Instances

Set Up Initial Machine

«output»

Operating System for Adaptive Platform

1

1

Select OS Distribution

«output»

«input»

Configured Machine on Adaptive ECU

1

Service Interface Description

1

Topology

Service Instance Manifest

0..\* «input»

«output»

1..\*

0..\*

«output»

«input»

«input»

«output»

«input»

0..\*

1 «input»

check\_consistency

Execution Manifest

«input»

0..\*

«input»

0..\*

1

1..\*

«input»

«output» 1..\*

0..\*

«input»

Software Package Provide and manage

1..\* «input»

Software Packages

Create Execution Manifest

1..\*

0..\* «input»

Create Software Package

1

<span id="page-28-0"></span>**Figure 2.7: Adaptive Methodology Overview: Workflow**

29 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR AP R20-11

Develop Adaptive Platform-level Software

«output»

0..\*

«input»

Platform Object Code

1..\*

Back-end Server

<span id="page-29-0"></span>**2.2 Architecture and Design**

<span id="page-29-2"></span>**2.2.1.1 Purpose**

<span id="page-29-3"></span>**2.2.1.2 Description**

<span id="page-29-1"></span>**2.2.1 Develop a Service Interface Description**

Figure [2.8.](#page-30-2) The workflow is depicted in Figure [2.9.](#page-31-3)

tors, strings and maps can be defined.c*[\(RS\\_METH\\_00201\)](#page-16-3)*

tensions for the Adaptive Platform, see [\[6\]](#page-10-5) and [\[7\]](#page-10-6).

based communication.c*[\(RS\\_METH\\_00201\)](#page-16-3)*

This use case gives an outline of the definition of the services in a system, independent of any instantiation. All relevant tasks and deliverables for this use case are given in

<span id="page-29-4"></span>**[TR\_AMETH\_00007] Definition of data types for the Adaptive Platform** dData types for the Adaptive Platform can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform. However, in order to cope with the C++ programming language, for the Adaptive Platform also vec-

For more information on data types as specified for the Classic Platform and the ex-

<span id="page-29-5"></span>**[TR\_AMETH\_00008] Develop Service Interfaces for Adaptive Software** dAll service interfaces, which are used in a system, need to be defined. Service interfaces aggregate elements as events, methods and fields. They are the basis for the header file generation. Therefore, it is also possible to define namespaces within a service interface, which has a direct influence on the generated code.c*[\(RS\\_METH\\_00201\)](#page-16-3)*

<span id="page-29-6"></span>**[TR\_AMETH\_00009] Aggregating service interfaces for reducing the bus load** dOptionally, service interfaces can be aggregated to more coarse-grained service interfaces by defining a service interface mapping or a service interface element mapping respectively. This results in an update of the [Service Interface Description](#page-83-1). The newly defined coarse-grained service interfaces are then used for the network-

30 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Service Interface Description

Service Interface Mapping

0..\*

0..1 Optional input for defining data types and service interfaces for the adaptive platform

by a service interface mapping

1..\* All service interfaces, which are used for communication

performed by a Service Interface Designer

Develop a Service Interface Description

«nesting» «nesting»

**Figure 2.8: Develop a Service Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* This activity describes the definition of the service interfaces, aggregating events, methods and

Produces [Service Interface Mapping](#page-84-1) 0..\* Optionally, coarse-grained service interfaces are defined

0..1

1

Performed by [OEM](#page-75-5) 1 Service Interface Designer: This activity will probably be

**Table 2.3: Develop a Service Interface Description**

31 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-30-2"></span><span id="page-30-1"></span>Define Service Interfaces Aggregate Service Interfaces

fields, including the definition of data types. In addition, coarse-grained service interfaces can be

«output»

0..1

«output» 1..\*

Select or define Data Types for Adaptive Platform

*Activity* **Develop a Service Interface Description**

*Brief Description* Define all service interfaces used in the system

*Relation Type Related Element Mult. Note*

Design::Service Interface Definition

defined for the network-based communication.

«nesting»

Autosar AP Standard Package

Consumes [Autosar AP Standard](#page-82-4)

Produces [Service Interface](#page-83-1)

Aggregates [Aggregate Service](#page-82-5)

[Package](#page-82-4)

[Description](#page-83-1)

[Interfaces](#page-82-5)

Aggregates [Select or define Data Types](#page-81-5)

Aggregates [Define Service Interfaces](#page-81-4) 1

[for Adaptive Platform](#page-81-5)

0..1 «input»

OEM

«performs»

+Service Interface Designer

<span id="page-30-0"></span>**2.2.1.3 Workflow**

Service Interface Description

Service Interface Mapping

Autosar AP Standard Package

AP Data Types

**Platform**

**2.2.2.1.1 Purpose**

**and Adaptive Platform**

Adaptive Platform [Machine](#page-13-0) via [SOME/IP](#page-14-5).

1..\* «input»

1..\*

0..1 «input»

«output»

Select or define Data Types for Adaptive Platform

Define Service Interfaces

Aggregate Service Interfaces

<span id="page-31-3"></span>**Figure 2.9: Workflow for defining Service Interfaces**

<span id="page-31-0"></span>**2.2.2 Design communication between Classic Platform and Adaptive**

<span id="page-31-2"></span>The [Signal-to-Service Translation](#page-90-4) description includes all necessary details to establish the communication between Classic Platform and Adaptive Platform.

<span id="page-31-1"></span>**2.2.2.1 Design service oriented communication between Classic Platform**

This use case covers the activities necessary to design service oriented communication between applications of a Classic Platform [ECU-Instance](#page-13-4) and those of an

32 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The respective deliverables, activities and tasks are depicted in Figure [2.10.](#page-33-1)

«output» 0..\* 0..\* «input»

«output»

1..\*

0..\*

«output»

<span id="page-32-0"></span>**[TR\_AMETH\_00208] Design service oriented communication between AUTOSAR Classic Platform ([CP](#page-13-5)) and Adaptive Platform ([AP](#page-12-3))** dThe background of this activity is the request to enable service oriented communication between software on

Unfortunately, [CP](#page-13-5) does not support [Service Interfaces](#page-83-1). Instead, on [CP](#page-13-5) side a [SOME/IP](#page-14-5) service may be composed using different types of [PortInterface](#page-14-6)s (like [Sender/-](#page-88-4)

In order to describe the communication over [SOME/IP](#page-14-5) between an [ECU-Instance](#page-13-4) and a [Machine](#page-13-0), the activity [Design service oriented communication be](#page-33-0)[tween Classic and Adaptive Platform](#page-33-0) describes the mapping of the elements of one or more [CP](#page-13-5) [PortInterface](#page-14-6)s to the elements of a single [AP](#page-12-3) [Service](#page-83-1)

**–** map a [CP](#page-13-5) Client/Server Operation to a method of the Service Interface.

**–** map a [CP](#page-13-5) Trigger to a "Fire and Forget" method of the Service Interface.

**–** map a [CP](#page-13-5) Sender/Receiver Data Prototype to an event of the Service Inter-

**–** map [CP](#page-13-5) Client/Server Operations to field-getter/setter methods of the Ser-

**–** map a [CP](#page-13-5) Sender/Receiver Data Prototype to a field-notifier of the Service

The resulting artifact [Service Interface Mapping for Service Oriented](#page-90-3) [Communication](#page-90-3) serves currently only for documentation purposes.c*[\(RS\\_METH\\_-](#page-16-6)*

33 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

a [CP](#page-13-5) [ECU-Instance](#page-13-4) and software on a [AP](#page-12-3) [Machine](#page-13-0) via [SOME/IP](#page-14-5).

[Receiver,](#page-88-4) [Client/Server](#page-88-5) or [Trigger](#page-89-2) Interfaces in any combination).

**2.2.2.1.2 Description**

[Interface:](#page-83-1)

• map [AP](#page-12-3) method(s):

• map [AP](#page-12-3) event(s):

face.

• map [AP](#page-12-3) field(s):

vice Interface

Interface.

*[00200,](#page-16-6) [RS\\_METH\\_00202\)](#page-16-4)*

Service Interface Mapping Set

1..\*

«nesting»

1..\*

<span id="page-33-0"></span>0..\*

0..\* The descriptions of Client Server Interfaces of CP are

0..\* The descriptions of Sender Receiver Interfaces of CP

used to map a ClientServerOperation to a method in a ServiceInterface or to map a ClientServerOperation (representing getter or setter methods) to a field in a

are used to map a VariableDataPrototype to an Event in a ServiceInterface or to map a VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a ServiceInterface to a VariableDataPrototype in a SenderReceiver

Service Interface Mapping for Service Oriented Communication

Design service oriented communication between Classic and Adaptive Platform

«output»

0..\*

applications of a Classic Platform (CP) ECU and those of an Adaptive Platform (AP) machine via

Unfortunately, the AUTOSAR Classic Platform does not support ServiceInterfaces. Thus, a SOME/ IP service may be composed of different types of Classic Platform PortInterfaces like Sender

In order to describe the communication over SOME/IP between the CP ECU and a AP machine, this activity describes the mapping of the elements of the PortInterfaces of the Classical Platform to the

ServiceInterface

Interface

5

34 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

<span id="page-33-1"></span>Map Method Map Event Map Field Map Fire and Forget

**Figure 2.10: Design service oriented communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* The background of this activity is the request to enable service oriented communication between

ReceiverInterfaces, ClientServiceInterfaces or TriggerInterfaces.

elements of a single ServiceInterface of the Apdaptive Platform. The mapping description serves currently only for documentation.

0..\*

*Activity* **Design service oriented communication between Classic and Adaptive Platform**

«nesting»

«nesting»

**2.2.2.1.3 Workflow**

Service Interface Description

OEM

«performs»

0..\*

Design::Communication

*Relation Type Related Element Mult. Note*

SOME/IP.

Consumes [Client Server Interface](#page-88-5)

Consumes [Sender Receiver Interface](#page-88-4)

[Description](#page-88-5)

[Description](#page-88-4)

*Brief Description* Design service oriented communication between CPand AP

«nesting»

+Service Interface Designer

Client Server Interface Description

Sender Receiver Interface Description

0..\*

1..\*

0..\*

«input»

«input»

0..\* «input»

«input»

Trigger Interface Description

1..\* Description of the Service Interfaces which

to a Trigger in a TriggerInterface

1..\* An InterfaceMapping results from the design of

communicate to CP in a service-oriented manner

service-oriented communication between CP and AP

performed by a Service Interface Designer of an OEM

0..\* The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface

4

Performed by [OEM](#page-75-5) 1 Service Interface Designer: This activity will probably be

**Table 2.4: Design service oriented communication between Classic and Adaptive Plat-**

<span id="page-34-0"></span>**2.2.2.2 Design signal oriented communication between [Classic Platform](#page-13-5) and**

This use case comprises activities to specify a signal oriented communication between [Classic Platform](#page-13-5) and [Adaptive Platform](#page-12-3) applications, if there is no service oriented

The associated elements, i.e, deliverables, activities and tasks and their relations are

<span id="page-34-1"></span>**[TR\_AMETH\_00210] Map signals to services** dTo allow [Signal-to-Service](#page-31-2) [Translation](#page-31-2) all [Service Interface](#page-83-1) elements of a [Service Instance](#page-59-2) are mapped to the corresponding items of a signal-based communication protocol like CAN or

• for the concrete instance context see TPS\_MANI\_03000 of the Manifest specifi-

35 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• for methods see TPS\_MANI\_03125 of the Manifest specification [\[7\]](#page-10-6)

• for events see TPS\_MANI\_03124 of the Manifest specification [\[7\]](#page-10-6)

• for fields see TPS\_MANI\_03126 of the Manifest specification [\[7\]](#page-10-6)

*Activity* **Design service oriented communication between Classic and Adaptive Platform**

Consumes [Service Interface](#page-83-1)

Consumes [Trigger Interface](#page-89-2)

**form**

[Description](#page-83-1)

[Description](#page-89-2)

Aggregates [Map Event](#page-85-4) 0..\* Aggregates [Map Field](#page-86-3) 0..\* Aggregates [Map Fire and Forget](#page-86-4) 0..\* Aggregates [Map Method](#page-85-5) 0..\*

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

Produces [Service Interface Mapping](#page-90-3)

**[Adaptive Platform](#page-12-3)**

**2.2.2.2.1 Purpose**

communication possible.

depicted in Figure [2.11.](#page-35-1)

**2.2.2.2.2 Description**

cation [\[7\]](#page-10-6)

c*[\(RS\\_METH\\_00200,](#page-16-6) [RS\\_METH\\_00202\)](#page-16-4)*

FlexRay.

Service Instance To Signal Mapping Set

Service Instance To Signal Mapping

1..\*

«nesting»

1..\*

<span id="page-35-0"></span>Map ServiceInstance to PortPrototype

0..\*

Design signal oriented communication between Classic and Adaptive Platform

«output»

Map Signals to Services

«nesting»

**2.2.2.2.3 Workflow**

Service Interface Description

1..\* «input»

1

«input»

«nesting»

System Description

Define a signal-based ServiceInterface (SignalBasedServiceInterfaceDeployment)

SignalBasedEventDeployment to ISignalTriggerings

0..\*

Map

«nesting»

Design::Communication

*Relation Type Related Element Mult. Note*

[Description](#page-83-1)

Produces [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

*Brief Description* Design signal oriented communication between CP and AP

Signal-to-Service translation is needed.

<span id="page-35-1"></span>SignalBasedFieldDeployment to ISignalTriggerings

*Activity* **Design signal oriented communication between Classic and Adaptive Platform**

communicate in a service oriented way via SOME/IP.

0..\* «nesting»

OEM

«performs» +Service Interface Designer

Map

**Figure 2.11: Design signal oriented communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* Usually, Adaptive Applications communicate between each other in a service oriented manner.

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

5

36 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

«nesting»

SignalBasedMethodDeployment to ISignalTriggerings

There is even an option that applications deployed to an Adaptive Platform and Classic Platform

This activity encompasses the description of the mapping of signals to elements of a particular ServiceInterface. It will be the base for the configuration of the translation application.

ISignals

If the counterpart on a Classic Platform ECU, however, communicates only in a signal-based way, a

1..\* Description of the Service Interfaces which

communicate to CP in a signal-oriented manner

1..\* A signal-to-service mapping results from the design of signal-oriented communication between CP and AP

on the AUTOSAR classic platform is used; it contains a communication matrix description with Pdus and

0..\*

Map

Consumes [Service Interface](#page-83-1)

<span id="page-36-1"></span>performed by a Service Interface Designer of an OEM

4

1

Performed by [OEM](#page-75-5) 1 Service Interface Designer: This activity will probably be

**Table 2.5: Design signal oriented communication between Classic and Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* Describe the mapping of ServiceInstance elements of a specific AdaptivePlatformServiceInstance

0..\*

0..\*

0..\*

0..\*

**Table 2.6: Map Signals to Services**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* Express that a ServiceInterface will be transmitted via a signal-based communication protocol like

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

**Table 2.7: Define a signal-based ServiceInterface (SignalBasedServiceInterfaceDeploy-**

37 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* Description of the Service Interfaces

<span id="page-36-0"></span>on the AUTOSAR classic platform

*Activity* **Define a signal-based ServiceInterface (SignalBasedServiceInterfaceDeployment)**

defined in the context of a process to ISignalTriggerings. The prerequisite is the definition of the

*Activity* **Design signal oriented communication between Classic and Adaptive Platform**

Aggregates [Define a signal-based](#page-36-0)

*Activity* **Map Signals to Services**

*Brief Description* Map Signals to Services

Aggregates [Map ServiceInstance to](#page-88-6)

Aggregates [Map SignalBasedEvent](#page-87-2)

Aggregates [Map SignalBasedField](#page-87-3)

Aggregates [Map SignalBasedMethod](#page-86-5)

[PortPrototype](#page-88-6)

[Triggerings](#page-87-2)

[Triggerings](#page-87-3)

[Triggerings](#page-86-5)

*Brief Description* Define SignalBasedServiceInterface

[Description](#page-83-1)

Consumes [Service Interface](#page-83-1)

**ment)**

CAN or FlexRay. *Relation Type Related Element Mult. Note*

[Deployment to ISignal](#page-87-2)

[Deployment to ISignal](#page-87-3)

[Deployment to ISignal](#page-86-5)

Design::Communication

[ServiceInterface \(Signal](#page-36-0) [BasedServiceInterface](#page-36-0)

Design::Communication

SignalBasedServiceInterface. *Relation Type Related Element Mult. Note*

[Deployment\)](#page-36-0)

Aggregates [Map Signals to Services](#page-36-1) 1

<span id="page-37-0"></span>**2.2.3 Develop the communication structure by means of [Machine Design](#page-92-5)**

By means of this activity, an [OEM](#page-75-5) specifies the communication structure as well as corresponding configuration parameters of prospective machines, already during the

A primary task of an [OEM](#page-75-5) is to specify entities which are associated with the topology,

<span id="page-37-3"></span>**[TR\_AMETH\_00021] Define and configure the network communication for machine** dThis activity will cover the definition and configuration of the network communi-

• Define and configure the network connection of a prospective machine, i.e., de-

• Configure the service discovery message exchange of a prospective machine,

The [Machine](#page-116-2) is a model entity which already represents a specific [ECU-HW](#page-13-2) implementation with dedicated configurations. Therefore, it should not be used during system

The meta model element [Machine Design](#page-92-5) has been introduced in order to allow the communication designer to define a placeholder for an adaptive [Machine](#page-13-0) in the scope of the System. In this respect, the element [Machine Design](#page-92-5) corresponds to the

Hence, the design activities of this step will result in a deliverable [Machine Design](#page-92-5), which will contribute to the [Machine Manifest](#page-116-2), since a particular [Machine](#page-13-0) model

Since the configuration elements of [Machine Design](#page-92-5) are needed during run-time, [Machine Design](#page-92-5) needs to be uploaded to the target machine. Thus, [Machine De-](#page-92-5)

Figure [2.12](#page-38-2) shows the involved entities – inputs, outputs, tasks – necessary to perform

38 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

fine all network endpoint with corresponding [IP](#page-13-7) address (IPv4 or IPv6)

i.e., specify all designated multicast IP addresses and a UDP port

network and the system design, already in early development phases.

cation for a prospective machine and consists of the following tasks:

<span id="page-37-1"></span>**2.2.3.1 Purpose**

(system) design phase.

<span id="page-37-2"></span>**2.2.3.2 Description**

design.

this activity.

c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

[ECU-Instance](#page-13-4) of AUTOSAR classic.

will reference a particular [Machine Design](#page-92-5) model.

[sign](#page-92-5) needs to be part of [Uploadable Design Artifacts](#page-133-1).

Machine Design

1

service discovery network exchange of a Machine

performed by a dedicated designer of an OEM.

Develop the communication structure by means of MachineDesign

«output»

<span id="page-38-1"></span>Configure the Service Discovery Message Exchange

Define and configure the network connections of a

*Activity* **Develop the communication structure by means of MachineDesign**

This activity will aggregate the following tasks:

<span id="page-38-2"></span>Machine

Design::Develop Machine Design

*Relation Type Related Element Mult. Note*

[Discovery Message](#page-91-4) [Exchange](#page-91-4)

[network connections of a](#page-91-5)

Aggregates [Configure the Service](#page-91-4)

Aggregates [Define and configure the](#page-91-5)

[Machine](#page-91-5)

OEM

«performs»

+Machine Designer

«nesting» «nesting»

**Figure 2.12: Develop the communication structure by means of [Machine Design](#page-92-5)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Brief Description* placeholder during the design phase for an adaptive ECU(Machine) in the Scope of an System. *Description* The Machine is a model entity which already represents a specific ECU implementation with

Consumes Topology 1 Description of (inter)connections between Machines. Produces [Machine Design](#page-92-5) 1 Configuration settings of the network connections and

1

1

**Table 2.8: Develop the communication structure by means of MachineDesign**

39 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Performed by [OEM](#page-75-5) 1 Machine Designer: This activity will probably be

dedicated configurations. Therefore, it should not be used during system design.

• Define and configure the network connection of a prospective machine • Configure the service discovery message exchange of a prospective machine

The element MachineDesign has been introduced in order to allow the communication designer to define a placeholder for an adaptive ECU (Machine) in the scope of the System. The element MachineDesign corresponds to the EcuInstance of AUTOSAR classic, in this respect.

<span id="page-38-0"></span>**2.2.3.3 Workflow**

Topology

1

«input»

<span id="page-39-0"></span>**2.2.4 Create a Diagnostic Mapping**

This activity associates given diagnostic information (diagnostic data, diagnostic enable conditions, diagnostic events, diagnostic operation cycles) with the software structure (applications, instances, components, ports, events, data) of a particular machine.

<span id="page-39-3"></span>**[TR\_AMETH\_00212] Design a diagnostic mapping** dThis activity covers all necessary tasks to perform the diagnostic mapping, except the task which associates corre-

sponding Process Design(s) and Diagnostic Mapping(s).

• Map Diagnostic Clear Condition to Port(s)

• Map Diagnostic Enable Condition to Port(s)

• Map Diagnostic Memory Destination to Port(s)

• Map Diagnostic Operation Cycle to Port(s)

• Map Diagnostic Security Level to Port(s)

• Map Diagnostic Storage Condition to Port(s)

• Map Diagnostic Upload/Download to Port(s)

• Map Diagnostic Service Data Identifier to Port(s)

vice interfaces with their events, methods and fields

This step results in partly filled in artifact [Diagnostic Mapping](#page-100-3).

c*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_METH\\_00201,](#page-16-3) [RS\\_METH\\_00016\)](#page-15-8)*

In order to perform the particular tasks, the following inputs are necessary:

collects the description of software components and their ports

• The [Diagnostic Machine Extract](#page-98-2) that contains the diagnostic information

• [Service Interface Description](#page-83-1) which collects the descriptions of the ser-

• [Software Component Description for Adaptive Platform](#page-109-2) which

40 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Map Diagnostic Generic UDS Service Handler to Port(s)

• Map Diagnostic Event to Port(s)

• Map Diagnostic Indicator to Port(s)

<span id="page-39-1"></span>**2.2.4.1 Purpose**

<span id="page-39-2"></span>**2.2.4.2 Description**

These tasks are in detail:

• [Map Diagnostic Data](#page-93-2)

<span id="page-40-0"></span>**[TR\_AMETH\_00213] Relate diagnostic mappings to instances of Executables** dIt may be necessary that different instances of a particular application software (i.e., different Processes based on the very same Executable) require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process needs to be established. Since Processes at design do not exist, yet, the

This assignment may be independent of the step of designing diagnostic mappings and may be done in a final extra step ([Associate Diagnostic Mapping with](#page-92-6)

To accommodate for this potential modeling, the reference from a diagnostic mapping

This step takes the partly filled in artifact [Diagnostic Mapping](#page-100-3) and the artifact [Pro](#page-121-4)[cess Design](#page-121-4) as inputs and results in a completely filled in [Diagnostic Mapping](#page-100-3).c

Figure [2.13](#page-41-2) depicts an overview of diagnostic mapping; how the involved deliverables,

41 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

(meta) model element ProcessDesign may stand in as a proxy.

to Process Design has been decorated by stereotype «atpSplitable».

*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_METH\\_00201,](#page-16-3) [RS\\_METH\\_00016\)](#page-15-8)*

activities and tasks are related to each other.

[Process Design](#page-92-6)).

Map Diagnostic Operation Cycle to Port(s)

0..\*

Diagnostic Mapping

«nesting»

«nesting»

«nesting»

Create Diagnostic Mapping

«nesting»

«output»

1..\* «input»

+fully 1..\*

«nesting»

<span id="page-41-0"></span>**2.2.4.3 Workflow**

Service Interface Description

Diagnostic Machine Extract

1

1..\*

«input»

«input»

1..\* «input»

«nesting»

«nesting»

«nesting»

«nesting»

Software Component Description for Adaptive Platform

0..\*

Map Diagnostic Data

0..\*

0..\*

Map Diagnostic Enable Condition to Port(s)

> Map Diagnostic Event to Port(s)

*Activity* **Create Diagnostic Mapping**

*Brief Description* Create diagnsotic mappings

0..\*

Map Diagnostic Clear Condition to Port(s)

Design Diagnostic Mapping

> <span id="page-41-2"></span><span id="page-41-1"></span>Map Diagnostic Indicator to Port(s)

*Description* This activity comprises all necessary tasks to create complete diagnostic mappings.

connect the corresponding endpoints correctly.

«nesting»

«nesting»

0..\*

Map Diagnostic Generic UDS Service Handler to Port(s)

Design::Diagnostic Mapping

0..\*

«nesting»

Map Diagnostic Memory Destination to Port(s)

A diagnostic mapping is a formal model for the relation between the adaptive diagnostic

management (module) and specific endpoints in the application software. This mapping enables the configuration of the service-oriented communication middleware, so that the service discovery can

**Figure 2.13: Create a Diagnostic Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

5

42 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

«nesting»

«nesting»

+Diagnostic Designer

+partially 1..\*

«output»

OEM

«performs»

AUTOSAR AP R20-11

Process Design

1..\*

«input»

Associate Diagnostic Mapping with Process Design

Map Diagnostic Storage Condition to Port(s)

Map Diagnostic Upload/Download to Port(s)

Map Diagnostic Service Data Identifier to Port(s)

Map Diagnostic Security Level to Port(s)

0..\*

0..\*

0..\*

0..\*

diagnostic mapping will probably be performed by a

1..\* Collection of service interfaces. Service interfaces can consist of events, methods and fields.

1..\* Description of a software component for the Adaptive Platform with all its ports, available at design time.

the linkage between the mappings and the

corresponding ProcessDesigns

<span id="page-42-0"></span>Diagnostic Designer of an OEM

4

1

Performed by [OEM](#page-75-5) 1 Diagnostic Designer: The activity of designing the

**Table 2.9: Create Diagnostic Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Architecture and

*Description* This activity covers all necessary tasks to perform the diagnostic mapping, except the task which associates corresponding ProcessDesign(s) and DiagnosticMapping(s).

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time

Produces [Diagnostic Mapping](#page-100-3) 1..\* partially: The diagnostic mapping for a Machine, except

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

**Table 2.10: Design Diagnostic Mapping**

43 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Activity* **Create Diagnostic Mapping**

[Design](#page-92-6)

*Activity* **Design Diagnostic Mapping**

*Brief Description* Perform diagnostic mappings

[Description](#page-83-1)

[Platform](#page-109-2)

Consumes [Service Interface](#page-83-1)

Consumes [Software Component](#page-109-2)

Aggregates [Map Diagnostic Clear](#page-93-3)

Aggregates [Map Diagnostic Enable](#page-94-2)

Aggregates [Map Diagnostic Event to](#page-94-3) [Port\(s\)](#page-94-3)

Aggregates [Map Diagnostic Generic UD](#page-95-3)

Aggregates [Map Diagnostic Indicator to](#page-95-4) [Port\(s\)](#page-95-4)

Aggregates [Map Diagnostic Memory](#page-95-5)

Aggregates [Map Diagnostic Operation](#page-96-2)

Aggregates [Map Diagnostic Security](#page-96-3)

Aggregates [Map Diagnostic Service](#page-97-3)

Aggregates [Map Diagnostic Storage](#page-97-4)

Aggregates [Map Diagnostic](#page-97-5)

Aggregates [Design Diagnostic Mapping](#page-42-0) 1

Aggregates [Associate Diagnostic](#page-92-6)

*Relation Type Related Element Mult. Note*

[Mapping with Process](#page-92-6)

Design::Diagnostic Mapping

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

[Condition to Port\(s\)](#page-93-3)

[Condition to Port\(s\)](#page-94-2)

[S Service Handler to Port\(s\)](#page-95-3)

[Destination to Port\(s\)](#page-95-5)

[Data Identifier to Port\(s\)](#page-97-3)

[Upload/Download to Port\(s\)](#page-97-5)

[Condition to Port\(s\)](#page-97-4)

[Cycle to Port\(s\)](#page-96-2)

[Level to Port\(s\)](#page-96-3)

Aggregates [Map Diagnostic Data](#page-93-2) 0..\*

<span id="page-43-0"></span>**2.3 Software Development**

<span id="page-43-2"></span>**2.3.1.1 Purpose**

<span id="page-43-3"></span>**2.3.1.2 Description**

c*[\(RS\\_METH\\_00202\)](#page-16-4)*

[2.15.](#page-46-2)

nents.

<span id="page-43-1"></span>**2.3.1 Develop Adaptive Application Software**

for the development of the software component.

the integrator.c*[\(RS\\_METH\\_00202,](#page-16-4) [RS\\_METH\\_00077\)](#page-16-7)*

This section explains how to develop application-level software for the Adaptive Platform. First, the design of the software components is described. Based on this description, the functionality can be implemented. An overview of all relevant tasks for this use case is given in Figure [2.14.](#page-44-2) The artifact-based workflow is depicted in Figure

<span id="page-43-7"></span>**[TR\_AMETH\_00010] Application-level Software** dAn Adaptive Application of category application-level is a collection of executables. The executables themselves can

<span id="page-43-8"></span>**[TR\_AMETH\_00011] Design of the software components** dBased on the service interfaces, the development of adaptive application software starts with the design of the software components. The software components can have an hierarchical structure. For all software components it is defined if service interfaces are required or provided. This behavior is designed by using the corresponding ports for the software compo-

<span id="page-43-5"></span>**[TR\_AMETH\_00012] Generation of the header files for service interface** dIn parallel, the header files for the service interfaces are generated. This step is independent of the design of the software component and therefore its ports. Instead, the header files are generated for all service interfaces and afterwards, the relevant ones are used

The generation includes the generation of service proxies and skeletons, which need to be implemented for a specific platform.c*[\(RS\\_METH\\_00202,](#page-16-4) [RS\\_METH\\_00066\)](#page-15-9)*

<span id="page-43-4"></span>**[TR\_AMETH\_00013] Implementation and compilation of software components** dThe generated header files are the basis for the implementation of the core functionality of a software component. Two typical use cases for the development exist that depend on the fact if the [Build Chain Configuration](#page-106-4) is known or not known and therefore if source code or object code is delivered by the application developer.c

<span id="page-43-6"></span>**[TR\_AMETH\_00014] Development with knowledge of the [Build Chain Con](#page-106-4)[figuration](#page-106-4)** dIn this approach, the integrator hands over the [Build Chain Con](#page-106-4)[figuration](#page-106-4) to the software developer beforehand. The software developer can build his software component against this build chain and can deliver object code back to

44 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*[\(RS\\_METH\\_00202,](#page-16-4) [RS\\_METH\\_00015,](#page-15-10) [RS\\_METH\\_00066,](#page-15-9) [RS\\_METH\\_00042\)](#page-15-11)*

be derived from several software components.c*[\(RS\\_METH\\_00202\)](#page-16-4)*

Develop Software Components

«nesting»

Develop Main Function

Software Component Object Code

Software Component Source Code

Software Component Description for Adaptive

Platform

1..\*

0..\*

1

Main Function

Implement Software Component Functionality

«nesting»

«nesting»

+Application Software Developer

«output»

«output»

«output»

«output» 0..\*

<span id="page-44-1"></span>**[TR\_AMETH\_00015] Development without knowledge of the [Build Chain Con](#page-106-4)[figuration](#page-106-4)** dFor this use case, the application developer is not aware of the [Build](#page-106-4) [Chain Configuration](#page-106-4) and needs to deliver source code to the integrator. The integrator then takes over the compilation of the the software component.c*[\(RS\\_METH\\_-](#page-16-4)*

Develop Adaptive Application

Tier 2

<span id="page-44-2"></span>Generate Header Files for Service Interfaces

*Brief Description* Design and development of software components for Adaptive Platform

«nesting»

**Figure 2.14: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive

<span id="page-44-3"></span>5

45 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«performs»

Software

*[00202,](#page-16-4) [RS\\_METH\\_00077\)](#page-16-7)*

Service Interface Description

1..\* «input»

Design Software Component for Adaptive Platform

«performs»

*Activity* **Develop Adaptive Application Software**

Application

«nesting»

+Application Software Designer

<span id="page-44-0"></span>**2.3.1.3 Workflow**

1..\* Service Interfaces are the basis for the development of

probably be performed by an Application Software

Developer of a Tier 2 company

adaptive application software

1..\* Output of component model for the software

4

*Description* Develop an Adaptive Application with category application-level. In this activity, Adaptive Application

Produces [Main Function](#page-108-3) 1 One main function per executable is produced

1

<span id="page-45-0"></span>1

**Table 2.11: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive

*Description* In this activity, the software components for one executable are implemented and compiled. After

1

1

**Table 2.12: Develop Software Components**

46 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Performed by [Tier 2](#page-76-1) 1 Application Software Developer: This activity will

Software in terms of Software Component Object Code for the Adaptive Platform is developed. In addition, the main function for the executable is developed. The integration of these is done in the proceeding step. The software component description is needed as deliverable for a later mapping

components

the header files for the service interfaces are generated, the functionality can be implemented. For

each executable, a main function needs to be implemented, which defines the internal

0..\* Compiled software components

0..\* Software components as source code

*Activity* **Develop Adaptive Application Software**

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

[Component for Adaptive](#page-103-2)

*Brief Description* Implement the core functionality of an executable

communication and scheduling. *Relation Type Related Element Mult. Note*

[Description](#page-83-1)

[Platform](#page-109-2)

[Object Code](#page-110-1)

[Source Code](#page-111-4)

[Components](#page-45-0)

[Platform](#page-103-2)

*Activity* **Develop Software Components**

Application

Aggregates [Develop Main Function](#page-104-3) 1

[Service Interfaces](#page-102-4)

[Component Functionality](#page-103-3)

Aggregates [Generate Header Files for](#page-102-4)

Aggregates [Implement Software](#page-103-3)

Consumes [Service Interface](#page-83-1)

Produces [Software Component](#page-109-2)

Produces [Software Component](#page-110-1)

Produces [Software Component](#page-111-4)

Aggregates [Design Software](#page-103-2)

Aggregates [Develop Software](#page-45-0)

of service instances to port prototypes.

Generate Header Files for Service Interfaces

Header Files for Service Interfaces

0..\*

Compile Software Component

«input»

Build Chain Configuration

Middleware Library Header Files

1

Software Component Object Code

1

«input»

Service Interface Description

1..\* «input» 1..\*

«output»

1..\*

«input»

«output»

1..\*

1..\*

Design Software Component for Adaptive

Software Component Description for Adaptive

Platform

«input»

1

Platform

1..\*

«input»

Implement Software Component Functionality

1

«input»

**Figure 2.15: Workflow for developing application-level software for the Adaptive Plat-**

This section explains how to develop platform-level software for the Adaptive Platform.

47 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Software Component Source Code

1

«output»

«input»

«output»

1..\*

<span id="page-46-0"></span>**2.3.2 Develop Adaptive Platform-level Software**

The artifact workflow is depicted in Figure [2.16.](#page-47-5)

<span id="page-46-2"></span>Main Function

1

«input»

Develop Main Function

«output»

<span id="page-46-1"></span>**2.3.2.1 Purpose**

**form**

Platform Object Code

1

0..1 In case standardized service interfaces are used for

adaptive platform-level software

<span id="page-47-3"></span>**[TR\_AMETH\_00035] Platform-level Software** dAn Adaptive Application of category platform-level is a collection of executables. The executable may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a software component model.c*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_-](#page-15-7)*

<span id="page-47-2"></span>**[TR\_AMETH\_00020] Development of [Platform Object Code](#page-117-3)** dThe platform modules, which consist of an executable, need to be developed. Similar as applicationlevel software, they are later instantiated in terms of an Execution Manifest and then deployed on the machine. For each executable the corresponding main function needs

> Develop Adaptive Platformlevel Software

+Platform Software Developer

<span id="page-47-4"></span>«output»

of an executable and are deployed together with an Execution Manifest onto the machine (in contrast to e.g. the OS). This activity also includes the implementation of the corresponding main function.

«output» 1..\*

Middleware Library Main Function

**Figure 2.16: Develop Adaptive Platform-level Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive

*Description* Develop an Adaptive Software of category platform-level. These platform software modules consist

5

48 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«performs»

Tier 2

«performs»

Designer 0..1

«input»

«input»

*Activity* **Develop Adaptive Platform-level Software**

*Brief Description* Develop an Adaptive Software of category platform-level.

*Relation Type Related Element Mult. Note*

Application

[Package](#page-82-4)

<span id="page-47-5"></span>0..\*

+Platform Software

to be developed as well.c*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_METH\\_00041\)](#page-15-7)*

<span id="page-47-0"></span>**2.3.2.2 Description**

*[METH\\_00041\)](#page-15-7)*

<span id="page-47-1"></span>**2.3.2.3 Workflow**

Autosar AP Standard Package

Header Files

Consumes [Autosar AP Standard](#page-82-4)

0..\* Library header files needed for compiling the adaptive

development of Platform-level Software will probably be performed by a Platform Software Designer of a Tier 2

tasks (i.e., to write source code and the like) within the development of Platform-level Software will probably be performed by a Platform Software Developer of a Tier 2

platform-level software

company

company

4

Performed by [Tier 2](#page-76-1) 1 Platform Software Designer: The design tasks within the

Performed by [Tier 2](#page-76-1) 1 Platform Software Developer: The real development

**Table 2.13: Develop Adaptive Platform-level Software**

After the implementation and compilation of the software, it needs to be integrated into one executable. Since the executable also contains platform-specific aspects, this process step also describes other activities as e.g. the development of the serialization

<span id="page-48-4"></span>**[TR\_AMETH\_00016] Development of serialization properties** dIt needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP be-

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this [Serialization Configuration](#page-108-4), the serialization code can be generated. The serialization is developed for a dedicated

<span id="page-48-5"></span>**[TR\_AMETH\_00017] Implementation of service proxies and skeletons** dThe service proxies and skeletons, which are contained in the [Header Files for Service](#page-106-5) [Interfaces](#page-106-5) and used within the software components, need to be implemented. For this implementation, the serialization of data needs to be known.c*[\(RS\\_METH\\_00207\)](#page-17-4)*

49 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Adaptive Platform.c*[\(RS\\_METH\\_00006,](#page-15-1) [RS\\_METH\\_00077,](#page-16-7) [RS\\_METH\\_00066\)](#page-15-9)*

for a specific platform and the implementation of the proxies and skeletons.

Produces [Main Function](#page-108-3) 1 Main function for platform-level executable

Produces [Platform Object Code](#page-117-3) 1..\* Object code of platform module

*Activity* **Develop Adaptive Platform-level Software**

Consumes [Middleware Library Header](#page-114-4) [Files](#page-114-4)

<span id="page-48-0"></span>**2.4 Integration and Deployment**

<span id="page-48-1"></span>**2.4.1 Integrate Software**

<span id="page-48-2"></span>**2.4.1.1 Purpose**

<span id="page-48-3"></span>**2.4.1.2 Description**

tween Classic and Adaptive Platform.

<span id="page-49-1"></span>**[TR\_AMETH\_00018] Building the (Adaptive) Executable** dThe (Adaptive) Executable can be built based on application-level [Software Component Ob](#page-110-1)[ject Code](#page-110-1) or platform-level [Platform Object Code](#page-117-3) together with the respective [Main Function](#page-108-3). Additionally, the [Serialization Source Code](#page-109-3) and all necessary libraries and implementations are linked to one (Adaptive) Executable.c

Integrate Software

+Software Integrator

«nesting»

«output»

«nesting»

Implement Service Proxies and

this step, several other artifacts may be necessary, as the serialization code, the implemented

Several executables can later be packaged into an Adaptive AUTOSAR Application. 5

Skeletons

<span id="page-49-2"></span>**Figure 2.17: Integrate the software components**

*Description* In this activity, the compiled software and one main function are integrated into one executable. For

50 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

proxies and skeletons and necessary middleware libraries.

«nesting»

«nesting»

*[\(RS\\_METH\\_00202,](#page-16-4) [RS\\_METH\\_00066,](#page-15-9) [RS\\_METH\\_00042\)](#page-15-11)*

Configure Serialization for Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Integration::Integrate Software

Tier 1

«performs»

<span id="page-49-0"></span>**2.4.1.3 Workflow**

Service Interface Description

Software Component Object Code

1

*Activity* **Integrate Software**

*Brief Description* Integrate software to one executable

0..\*

0..\*

1

0..\*

0..\*

0..\* «input»

«input»

«input»

«input»

«input»

«input»

«input»

Header Files for Service Interfaces

Platform Object Code

Main Function

Software Component Source Code

Build Chain Configuration AUTOSAR AP R20-11

(Adaptive) Executable

Generate Serialization Code for Adaptive Platform

Build (Adaptive) Executable

1

0..\* Proxies and skeletons to be implemented

0..\* Needed for defining the serialization

0..\* Object code for application-level executable

0..\* Source code for application-level executable

performed by a Software Integrator of a Tier 1 company

4

*Activity* **Integrate Software**

Consumes [Header Files for Service](#page-106-5)

Consumes [Service Interface](#page-83-1)

Consumes [Software Component](#page-110-1)

Consumes [Software Component](#page-111-4)

Aggregates [Configure Serialization for](#page-104-4)

Aggregates [Implement Service Proxies](#page-105-3)

Aggregates [Generate Serialization](#page-105-2)

[Interfaces](#page-106-5)

[Description](#page-83-1)

[Object Code](#page-110-1)

[Source Code](#page-111-4)

Aggregates [Build \(Adaptive\) Executable](#page-106-6) 1

[Adaptive Platform](#page-104-4)

[and Skeletons](#page-105-3)

[Code for Adaptive Platform](#page-105-2)

*Relation Type Related Element Mult. Note*

Consumes [Build Chain Configuration](#page-106-4) 1 Needed for linking all artifacts

Consumes [Main Function](#page-108-3) 1 One main function per executable Consumes [Platform Object Code](#page-117-3) 0..\* Object code for platform-level executable

Produces [\(Adaptive\) Executable](#page-107-1) 1 Software is integrated into one executable

1

1

1

**Table 2.14: Integrate Software**

51 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Performed by [Tier 1](#page-75-4) 1 Software Integrator: This activity will probably be

Service Interface Description

1..\*

Generate Serialization Code for Adaptive Platform

0..1

«input»

**Figure 2.18: Workflow for integrating the software**

As outlined in [\[TR\\_AMETH\\_00003\]](#page-24-1), the definition and configuration is subdivided into two process steps. This section here will deal with the second one, the activities and tasks necessary for the configuration of a real adaptive [ECU-HW](#page-13-2) (i.e. a [Machine](#page-13-0)) in

52 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Serialization Source Code

1

Serialization Configuration

1..\* «input»

«output»

«input»

0..1

«input»

«input»

«input»

Implement Service Proxies and

1..\*

Skeletons

«output»

«input»

Configure Serialization for Adaptive Platform

«output»

1..\*

1..\*

«input»

Main Function

Build Chain Configuration

<span id="page-51-0"></span>**2.4.2 Define and configure a Machine**

order to obtain a complete [Machine Manifest](#page-116-2).

Implemented Proxies and Skeletons

0..\*

1

1

Build (Adaptive) Executable

Middleware Libraries

«input»

0..\*

«input»

«input»

«output»

Software Component Object Code

0..\*

0..\*

1

(Adaptive) Executable

Platform Object Code

Header Files for Service Interfaces

1..\* «input»

This subsection describes some preparatory activities towards the real configuration

<span id="page-52-1"></span>**[TR\_AMETH\_00019] Description of the Adaptive Platform** dAs a first preparatory step, the available hardware elements of the particular Adaptive Platform need to be specified. This can be done by means of the [ECU Resources Description](#page-115-1) which enables to describe all hardware elements, like processing units, memories, sensors,

<span id="page-52-2"></span>**[TR\_AMETH\_00034] Select the [Operating System for Adaptive Platform](#page-117-4)** dFurthermore, an operating system ([OS](#page-14-8)) needs to be selected for a particular Adaptive Platform and assembled. To that, it might be necessary to port or at least to adjust the

The [OS](#page-14-8) for the Adaptive Platform is a platform module not having an [Execution Man](#page-120-0)[ifest](#page-120-0). Note, that its development workflow will differ from the workflow of platform-

[11](#page-52-4)

Operating System for Adaptive

Platform

different to the workflow of platform-level applications, which will be instantiated with an Execution

1

Platform::Deployment::Define and Configure Machine::Develop Platform Software

*Description* Select an operating system and assemble it. The workflow for the platform modules as the OS is

5

53 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-52-3"></span>**Figure 2.19: Select the OS Distribution**

ECU resources can be specified based on the ECU Resource Template [\[8\]](#page-10-7).

actuators or pins.c*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_METH\\_00041\)](#page-15-7)*

level software.c*[\(RS\\_METH\\_00207,](#page-17-4) [RS\\_METH\\_00041\)](#page-15-7)*

Select OS Distribution

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

<span id="page-52-4"></span><sup>11</sup>see section [2.3.2](#page-46-0) for platform-level software development workflow details.

«output»

<span id="page-52-0"></span>**2.4.2.1 Preparatory steps**

**2.4.2.1.1 Purpose**

step of the machine.

**2.4.2.1.2 Description**

[OS](#page-14-8) for the specific hardware.

*Activity* **Select OS Distribution**

*Brief Description* Select and assemble an operating system

Manifest.

**2.4.2.1.3 Workflow**

4

**Table 2.15: Select OS Distribution**

The machine describes the computing resource on which the Adaptive AUTOSAR Soft-

Based on the assumptions of [\[TR\\_AMETH\\_00003\]](#page-24-1), this use case describes all definition and configuration activities for the machine, independent of the deployment information of applications or service instances. All produced content will be part of the

The overview of inputs, outputs and all tasks is given in Figure [2.20.](#page-55-1) The workflow is

<span id="page-53-1"></span>**[TR\_AMETH\_00022] Definition of function group states and per-state timeouts** dThe configuration of a machine includes the definition of function group states and

A function group on a machine can have several states, in which functionally coherent processes will be activated or deactivated. These states need to be defined and can then be used for the start-up configuration of a process, which might depend on the

It is possible to define timeouts by means of [Per State Timeouts](#page-118-5) for specific func-

<span id="page-53-3"></span>**[TR\_AMETH\_00217] Definition of resources** dThe configuration of a machine may include the definition of resources. Based on the [ECU Resources Description](#page-115-1) (as an input), available hardware resources for a machine can be described .c*[\(RS\\_-](#page-17-1)*

<span id="page-53-2"></span>**[TR\_AMETH\_00216] Map Processes to a particular machine** dThe configuration of the machine includes the mapping of Processes to a particular machine via [Process](#page-117-5) [to Machine Mapping](#page-117-5), assuming that one [Process](#page-121-3) shall only be mapped once, to

54 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tion group states.c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

1 Selected OS distribution

*Activity* **Select OS Distribution**

Produces [Operating System for](#page-117-4)

<span id="page-53-0"></span>**2.4.2.2 Configure the Machine**

**2.4.2.2.1 Purpose**

ware Stack is executed.

[Machine Manifest](#page-116-2).

described in Figure [2.21.](#page-57-4)

**2.4.2.2.2 Description**

per-state timeouts.

function group states.

exactly one machine.

*[METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

*Relation Type Related Element Mult. Note*

[Adaptive Platform](#page-117-4)

To perform this, a list of Processes supposed to run on the machine is required as

<span id="page-54-0"></span>**[TR\_AMETH\_00023] Configuration of the operating system** dThe configuration of the operating system is defined via the AdaptiveModuleInstantiation meta class. For a specific instantiation of the operating system, resource groups as well as the supported

<span id="page-54-1"></span>**[TR\_AMETH\_00214] Configuration of Platform Services** dThe configuration of a machine includes the machine-specific configuration of Adaptive Platform Services,

<span id="page-54-2"></span>**[TR\_AMETH\_00215] Configuration of Platform Foundation Modules** dBeside the configuration of the Operating System, the configuration of a machine also includes the machine-specific configuration of the Adaptive Platform Foundation Modules, like

55 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

timer granularity can be defined.c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

input.c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

like the machine-specific configuration of

c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

the machine-specific configuration of

c*[\(RS\\_METH\\_00204,](#page-17-1) [RS\\_METH\\_00203\)](#page-16-5)*

• the Log & Trace module

• the NM module

• DoIP

Machine Manifest

1

«inoutput»

«performs»

Map Process To Machine

«nesting»

service discovery network exchange of a Machine

Finalize machine configuration

+Machine Integrator

+Machine Integrator

«performs»

Define machine

«performs» +Machine Integrator

0..1

Configure Adaptive Autosar Modules and Platform

«nesting»

1

Configure DoIP Configure NM module

deployment information of applications or service instances. This includes the configuration for the communication on the network based on service discovery, the description of all function group

The Machine Manifest will be completed in the activity Finalize machine configuration.

«input»

«input»

«output» 1

Tier 2

0..1

Tier 1

0..1

0..1

«performs»

+Machine Integrator

Operating System for Adaptive Platform

«nesting» «nesting»

«nesting»

<span id="page-55-0"></span>**Figure 2.20: Define and Configure Machine**

Platform::Deployment::Define and Configure Machine::Machine Configuration

*Description* The activity describes tasks for the configuration of the machine, which do not depend on

Consumes [ECU Resources Description](#page-115-1) 0..1 All resources which are available for the ECU

Consumes [Machine Design](#page-92-5) 1 Configuration settings of the network connections and

5

56 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Process

**2.4.2.2.3 Workflow**

ECU Resources Description

Machine Design

Describe Available HW Resources

1

0..1

«input»

«input»

«nesting»

«nesting»

Define Function Groups

Define State Timeouts

Configure OS for Adaptive

«nesting»

«nesting» 0..\*

<span id="page-55-1"></span>Configure Log and Trace module

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

states and the available resources.

*Relation Type Related Element Mult. Note*

Platform

*Brief Description* Create a Machine Manifest

*Activity* **Define machine**

performed by a Machine Integrator of a Tier 1 company

performed by a Machine Integrator of a Tier 1 company

be performed by a Machine Integrator of a Tier 2

be performed by a Machine Integrator of a Tier 2

4

settings for one Machine

Produces [Machine Manifest](#page-116-2) 1 The machine manifest describes all the configuration

1

Performed by [Tier 2](#page-76-1) 0..1 Machine Integrator: Alternatively, this activity could also

**Table 2.16: Define machine**

Platform::Deployment::Define and Configure Machine::Machine Configuration

*Description* The activity describes tasks to complete the configuration of the machine with the configuration of the OS and other platform modules as well as the mapping of processes.

Consumes [Process](#page-121-3) 0..\* Processes dedicated to run Executables on a Machine

1

In/out [Machine Manifest](#page-116-2) 1 The machine manifest describes all the configuration

Performed by [Tier 2](#page-76-1) 0..1 Machine Integrator: Alternatively, this activity could also

**Table 2.17: Finalize machine configuration**

Platform::Deployment::Define and Configure Machine::Machine Configuration

1

5

57 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Configure individual Adaptive Autosar modules, i.e., the OS as well as non-OS modules.

Performed by [Tier 1](#page-75-4) 0..1 Machine Integrator: This activity will probably be

<span id="page-56-0"></span>company

1 OS to be configured

<span id="page-56-1"></span>company

settings for one Machine

Performed by [Tier 1](#page-75-4) 0..1 Machine Integrator: This activity will probably be

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Activity* **Define machine**

Aggregates [Describe Available HW](#page-112-5)

Aggregates [Define Function Groups](#page-112-3) 1 Aggregates [Define State Timeouts](#page-112-4) 1

[Resources](#page-112-5)

*Activity* **Finalize machine configuration**

*Relation Type Related Element Mult. Note*

[Adaptive Platform](#page-117-4)

[Modules and Platform](#page-56-1)

*Activity* **Configure Adaptive Autosar Modules and Platform**

*Relation Type Related Element Mult. Note*

Aggregates [Configure DoIP](#page-113-5) 1

Aggregates [Configure NM module](#page-114-5) 1

Aggregates [Configure Log and Trace](#page-113-6) [module](#page-113-6)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Brief Description* Finalize a Machine Manifest

Consumes [Operating System for](#page-117-4)

*Brief Description*

Aggregates [Configure Adaptive Autosar](#page-56-1)

Aggregates [Map Process To Machine](#page-113-4) 1

4

1

Map Process To Machine

Describe Available HW Resources

> Configure Log and Trace module

> > «output»

«output»

«output»

«output»

«output»

«output»

Configure DoIP

Configure NM module

<span id="page-57-4"></span>**Figure 2.21: Workflow for defining and configuring an machine**

This use case defines all tasks, which are necessary in order to instantiate the (Adaptive) Executable. For on overview see Figure [2.22.](#page-58-4) The workflow is given in

<span id="page-57-3"></span>**[TR\_AMETH\_00024] Instantiation of (Adaptive) Executable** dDefine the instantiation of an (Adaptive) Executable on a specific machine in terms of a process.

58 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Configure OS for

Operating System for Adaptive Platform

Adaptive Platform

1 «input»

> 1 «input»

0..1 «input»

0..1 «input»

0..1 «input»

1 «input»

Process

ECU Resources Description

Machine Design

**Table 2.18: Configure Adaptive Autosar Modules and Platform**

*Activity* **Configure Adaptive Autosar Modules and Platform**

Aggregates [Configure OS for Adaptive](#page-113-7) [Platform](#page-113-7)

> «output» 1..\*

<span id="page-57-0"></span>**2.4.3 Create Execution Manifest**

<span id="page-57-1"></span>**2.4.3.1 Purpose**

<span id="page-57-2"></span>**2.4.3.2 Description**

Figure [2.23.](#page-59-3)

«SPEM\_Ta... Define ECU Description (from Tasks)

AUTOSAR AP R20-11

Process to Machine Mapping

Machine Manifest

1

1..\*

Per State Timeouts

0..1

Define Function Groups Define State Timeouts

«output»

Function Groups

«nesting»

«input»

0..1

0..1

1 «nesting»

0..1

«output»

0..1

0..1

«nesting»

1

One executable can be instantiated several times and in different ways, e.g. varying in the definition of the startup behavior. This results in several processes.c*[\(RS\\_METH\\_-](#page-16-5)*

<span id="page-58-1"></span>**[TR\_AMETH\_00025] Definition of startup behavior of a process** dFor each process the startup behavior can depend on function group states. Therefore, the process might have a different startup behavior in one function group state compared to a second function group state. This behavior can e.g. vary in terms of the scheduling priority

<span id="page-58-2"></span>**[TR\_AMETH\_00026] Definition of [Execution Manifest](#page-120-0)** dThe [Execution Man](#page-120-0)[ifest](#page-120-0) aggregates the process and its startup configuration. Therefore, one [Execu-](#page-120-0)

Create Execution Manifest

«output»

Define Startup Configuration

results in multiple processes for one executable. One Execution Manifest is defined per process and

«nesting» «nesting»

<span id="page-58-4"></span><span id="page-58-3"></span>Associate Process with ProcessDesign

**Figure 2.22: Create an Execution Manifest**

*Description* In this activity, the processes are defined. One executable can be instantiated several times, which

5

59 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

contains all its attributes including startup configuration and execution dependencies.

«nesting»

Define Execution Dependencies

1..\*

Execution Manifest

or the execution dependencies to other processes.c*[\(RS\\_METH\\_00203\)](#page-16-5)*

Tier 1

«performs»

+Software Integrator

[tion Manifest](#page-120-0) is defined per process.c*[\(RS\\_METH\\_00203\)](#page-16-5)*

(Adaptive) Executable

*Activity* **Create Execution Manifest**

1 «input»

Machine Manifest

Define Process

*Brief Description* Instantiation-specific configuration of executable

*Relation Type Related Element Mult. Note*

1«input»

«nesting»

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Execution Manifest

*[00203,](#page-16-5) [RS\\_METH\\_00077\)](#page-16-7)*

<span id="page-58-0"></span>**2.4.3.3 Workflow**

performed by a Software Integrator of a Tier 1 company

Process Design

«input»

1

Define Execution Dependencies

Associate Process with ProcessDesign

1..\*

4

Consumes [\(Adaptive\) Executable](#page-107-1) 1 One executable can be instantiated several times Consumes [Machine Manifest](#page-116-2) 1 Instantiation is defined on one specific machine Produces [Execution Manifest](#page-120-0) 1..\* One execution manifest per instantiated executable

1

1

1

**Table 2.19: Create Execution Manifest**

1..\*

Define Process

Process

1

«output»

Machine Manifest

1..\*

<span id="page-59-3"></span><span id="page-59-2"></span>Mode-dependent Startup Configuration

**Figure 2.23: Workflow for defining a Process**

This use case describes the definition and configuration of **Service Instance**s in the system. For an overview of all tasks see Figure [2.24.](#page-61-2) For the workflow see Figure

60 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[2.25.](#page-62-0) The outcome of this activity is the [Service Instance Manifest](#page-126-1).

1..\*

1

«output»

«input»

«input»

1..\* «output» 1

1..\* «input»

1

Performed by [Tier 1](#page-75-4) 1 Software Integrator: This activity will probably be

*Activity* **Create Execution Manifest**

Aggregates [Associate Process with](#page-119-3)

Define Startup Configuration

<span id="page-59-1"></span>**2.4.4.1 Purpose**

(Adaptive) Executable

1 «input»

«input»

«output»

<span id="page-59-0"></span>**2.4.4 Define and Configure Service Instances**

1 «input»

Aggregates [Define Execution](#page-119-4)

Aggregates [Define Startup](#page-119-5)

[ProcessDesign](#page-119-3)

[Dependencies](#page-119-4)

Aggregates [Define Process](#page-118-6) 1

[Configuration](#page-119-5)

[14](#page-60-7)

[15](#page-60-8)

<span id="page-60-3"></span>**[TR\_AMETH\_00027] Configuration of Service Interface Deployment** dThe system responsible specifies in [Service Interface Deployment Configuration](#page-124-3) how the service interfaces shall be deployed. This includes the properties describing the

E.g. for SOME/IP deployment, an ID for each service interface is defined. This ID needs to be unique in the system. Additionally methodID, eventID as well as event groups are defined unambiguously in the scope of the SOME/IP service interface de-

<span id="page-60-4"></span>**[TR\_AMETH\_00028] Configuration of Service Instances** dAfterwards, the system responsible defines instances of the deployed service interfaces and decides whether the service instance is provided or consumed. In order to set up the serviceoriented communication [Service Instance Configuration](#page-125-3) includes properties

E.g. for SOME/IP, an ID for each provided service instance is defined. This ID needs to be unique in the system (and should be globally unambiguous). For required service instances SOME/IP allows to specify optionally a required service instance ID (which ofcourse should be provided somewhere).c*[\(RS\\_METH\\_00206,](#page-17-2) [RS\\_METH\\_00203\)](#page-16-5)*

<span id="page-60-1"></span>**[TR\_AMETH\_00029] Mapping of Service Instances to Machine** dThe service instances will be deployed to a Machine (i.e. a Adaptive Platform instance) that will execute the service instance. This [Service Instance To Machine Mapping](#page-125-4) in-

E.g. for SOME/IP, the TP and IP configuration for the client and the server are de-

<span id="page-60-2"></span>**[TR\_AMETH\_00033] Mapping of Service Instances to Port Prototypes** dIn addition, the service instances need to be mapped to their representation in the application (i.e. to instances of port prototypes) via the [Service Instance To Port Prototype](#page-125-5) [Mapping](#page-125-5). This mapping is necessary in order to ensure a unique relationship between locally implemented service instances within the application and global service instances available on the network. The [Service Instance To Port Prototype](#page-125-5)

E.g. for SOME/IP the provided (and optionally also required) service instance IDs are

61 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

scribed.c*[\(RS\\_METH\\_00206,](#page-17-2) [RS\\_METH\\_00203,](#page-16-5) [RS\\_METH\\_00078\)](#page-16-1)*

specified.c*[\(RS\\_METH\\_00206,](#page-17-2) [RS\\_METH\\_00203,](#page-16-5) [RS\\_METH\\_00078\)](#page-16-1)*

[12](#page-60-5)

individual transport layer binding of the service interface.

ployment.c*[\(RS\\_METH\\_00206,](#page-17-2) [RS\\_METH\\_00203\)](#page-16-5)*

<span id="page-60-0"></span>**2.4.4.2 Description**

for search or offer criteria.

<span id="page-60-8"></span><span id="page-60-7"></span><span id="page-60-6"></span><span id="page-60-5"></span>see [3.10.2.1](#page-124-2) see [3.10.2.2](#page-125-0) see [3.10.1.5](#page-124-0) see [3.10.1.4](#page-123-2)

cludes technology specific properties.

[Mapping](#page-125-5) includes technology specific properties.

AUTOSAR AP R20-11

[13](#page-60-6)

Define and Configure Service Instances

Define and Configure Service Instance

**Figure 2.24: Define and Configure Service Instances**

«nesting»

independent of any instantiation on the one hand as well as the definition and configuration of

component

<span id="page-61-1"></span>Define SOME/IP Timing

Design Service Topology

OEM Tier 1

«nesting»

«output»

Map Service Instance to Port Prototype

1 Deployment of service interfaces needs to be configured

1 Used to map the service instances to ports of a software

instance on a specific machine

«performs» +Software Integrator

1..\*

<span id="page-61-0"></span>**2.4.4.3 Workflow**

Service Interface Description

1

1

Software Component Description for Adaptive

Machine Design

1

Platform

Map Service Instance to

Consumes [Service Interface](#page-83-1)

Consumes [Software Component](#page-109-2)

Aggregates [Map Service Instance to](#page-123-3)

<span id="page-61-2"></span>Configure Service Interface Deployment

service instances on the other. *Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

*Activity* **Define and Configure Service Instances**

[Description](#page-83-1)

[Platform](#page-109-2)

Aggregates [Design Service Topology](#page-62-1) 1

[Port Prototype](#page-123-3)

«nesting»

«nesting» «nesting»

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Service Instance Definition *Brief Description* Configuration of service interface deployment and service instances

*Description* This activity covers the configuration of the service interfaces for the used network layer,

Consumes [Machine Design](#page-92-5) 1 Service instances will be mapped to machine

Produces [Service Instance Manifest](#page-126-1) 1..\* Contains all configuration settings for the service

1

**Table 2.20: Define and Configure Service Instances**

62 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«performs»

«nesting»

1 +Service Topology Designer

«input»

«input»

«input»

Machine

«SPEM\_ParameterIn»

AUTOSAR AP R20-11

Service Instance Manifest

performed by a Service Topology Designer of an OEM

Software Component Description for Adaptive

1

«input»

Platform

«output»

Map Service Instance to Port Prototype

Service Instance To Port Prototype Mapping

1

*Activity* **Design Service Topology**

*Brief Description* Design Service Topology

Aggregates [Configure Service Interface](#page-122-3) [Deployment](#page-122-3)

Aggregates [Define and Configure](#page-123-5)

Service Interface Description

Aggregates [Map Service Instance to](#page-124-4) [Machine](#page-124-4)

1

Aggregates [Define SOME/IP Timing](#page-123-4) 1

[Service Instance](#page-123-5)

«input»

Map Service Instance to Machine

«input»

«nesting»

«nesting»

Machine Design

1

«SPEM\_ParameterIn»

«output»

Service Instance To Machine Mapping

<span id="page-62-0"></span>«nesting»

1

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Service Instance Definition

*Description* This activity subsumed all design tasks which are related to the design of a network topology

<span id="page-62-1"></span>1

1

1

Performed by [OEM](#page-75-5) 1 Service Topology Designer: This activity will probably be

**Table 2.21: Design Service Topology**

1

1

«output»

«input»

«output»

Define and Configure Service Instance

1

1

1..\*

1

«input»

1

«output»

Service Instance Configuration

«input»

Service Interface Deployment Configuration

Configure Service Interface Deployment

Define SOME/IP Timing

«nesting»

Service Instance Manifest

**Figure 2.25: Workflow for defining and configuring service instances**

63 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-63-0"></span>**2.4.5 Set up an initial Machine**

<span id="page-63-1"></span>**2.4.5.1 Purpose**

<span id="page-63-2"></span>**2.4.5.2 Description**

ment

it.

**Disclaimer**: the content of this section is under discussion.

this activity will (at least) include the following tasks:

by means of [Software Package](#page-130-1)s.

tion modules which shall be installed

c*[\(RS\\_METH\\_00205,](#page-17-3) [RS\\_METH\\_00204\)](#page-17-1)*

This activity describes how a machine is set up so that software can be deployed onto

<span id="page-63-3"></span>**[TR\_AMETH\_00031] Setting up an initial machine** dThe aim of this activity is to obtain a machine that is initially set up. 'Initially set up' means here, that the machine is able to upload and install additional software by means of [Software Package](#page-130-1)s. For this purpose at least the Platform module UCM and dependent modules (like the diagnostic communication module) need to run on the initially set up machine. Thus,

1. Install the selected Operating System on the selected target (machine).

In order to be able to execute this activity, the following inputs are necessary:

• A selected [Operating System for Adaptive Platform](#page-117-4)

• Possibly, design artifacts like the [Machine Design](#page-92-5)

• The configuration settings by means of the [Machine Manifest](#page-116-2)

2. Install all necessary Platform modules on top of the installed OS in order to be able to perform the upload and the installation of additional application software

• The Executables of the Platform and Application modules which shall be installed

• Execution Manifests and Service Instance Manifests of the Platform and Applica-

• Possibly, diagnostic information by means of the [Diagnostic Machine Ex](#page-98-2)[tract](#page-98-2) since the upload and installation process may use the diagnostic environ-

Figure [2.26](#page-64-2) shows the aforementioned; illustrating the relations of the involved entities.

64 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Set Up Initial Machine Configured Machine on

Applications that should run on a initially configured machine. Beside the OS, at least the UCM and connected Platform modules (e.g., a diagnostic communication manager) need to be installed in order

adaptive application (instances or Processes) on a

to be able to upload other software.

«output» 1

«performs»

+Machine Integrator

0..1

Tier 1 Tier 2

«performs» +Machine Integrator

0..1

Adaptive ECU

<span id="page-64-0"></span>**2.4.5.3 Workflow**

Machine Manifest

Operating System for Adaptive Platform

Diagnostic Machine Extract

Service Instance Manifest

0..\*

0..\*

0..\*

1

1

0..1

Execution Manifest

(Adaptive) Executable

*Activity* **Set Up Initial Machine**

Consumes [Operating System for](#page-117-4)

<span id="page-64-2"></span>Uploadable Design Artifacts

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

Consumes [Diagnostic Machine Extract](#page-98-2) 0..1 Diagnostic extract for a Machine

*Brief Description* Set up the machine based on the machine manifest

*Relation Type Related Element Mult. Note*

[Adaptive Platform](#page-117-4)

as well as function groups are set up.

0..1

«input»

<span id="page-64-1"></span>**Figure 2.26: Set up initial machine**

Platform::Deployment::Define and Configure Machine::Setup Machine

*Description* Configure and install the OS and other necessary platform modules (e.g., UCM) on the machine.

Consumes [\(Adaptive\) Executable](#page-107-1) 0..\* Executables of those Platform modules and Adaptive

Consumes [Execution Manifest](#page-120-0) 0..\* All Execution Manifests needed to run the desired

Consumes [Machine Manifest](#page-116-2) 1 Containing all configuration settings for the Machine

5

65 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The configuration settings are given by the Machine Manifest. In addition, the network connections

Machine

1 OS to be installed on machine

«input»

«input»

«input»

«input»

«input»

«input»

desired adaptive application (instances or Processes)

performed by a Machine Integrator of a Tier 1 company

be performed by a Machine Integrator of a Tier 2

of an Application or Machine Manifest

1 Machine is configured and software can now be

4

Consumes [Uploadable Design Artifacts](#page-133-1) 0..1 Optional input: Additional design data which are not part

Performed by [Tier 2](#page-76-1) 0..1 Machine Integrator: Alternatively, this activity could also

**Table 2.22: Set Up Initial Machine**

This use case comprises all activities and tasks to specify [Software Package](#page-130-1)s.

The AUTOSAR Adaptive Platform offers the ability to upload software onto machines

According to the glossary [\[4\]](#page-10-3), [Software Package](#page-130-1)s are the units for deployment onto machines (AUTOSAR Adaptive Platform instances). In this respect, they are inputs for

• a bundle of the actual software artifacts, referred to as [Software Cluster](#page-131-2) here

• corresponding model data needed to control the upload and installation process of this [Software Cluster](#page-131-2) executed by the [UCM](#page-14-9) [\[9\]](#page-10-8), referred to as [Software](#page-131-3)

Thus, from an [UCM](#page-14-9) point of view, the term [Software Cluster](#page-131-2) identifies a bundle of software artifacts that are uploaded together in order to be installed by the [UCM](#page-14-9). In general, a [Software Cluster](#page-131-2) may contain Executables, [Execution Manifest](#page-120-0)s, [Service Instance Manifest](#page-126-1)s, [Machine Manifest](#page-116-2)s and other development artifacts. It should be mentioned, that a [Software Cluster](#page-131-2) may be structured into

66 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

(AUTOSAR Adaptive Platform instances) without to reflash everything.

and processed by the Adaptive Platform Service [UCM](#page-14-9).

[Package Manifest](#page-131-3) here

In fact, a [Software Package](#page-130-1) consists of two main parts:

on a Machine

deployed

company

Consumes [Service Instance Manifest](#page-126-1) 0..\* All Service Instance Manifests needed to run the

Performed by [Tier 1](#page-75-4) 0..1 Machine Integrator: This activity will probably be

*Activity* **Set Up Initial Machine**

Produces [Configured Machine on](#page-116-3)

<span id="page-65-0"></span>**2.4.6 Create [Software Package](#page-130-1)s**

<span id="page-65-1"></span>**2.4.6.1 Purpose**

<span id="page-65-2"></span>**2.4.6.2 Description**

**Disclaimer**: the content of this section is under discussion.

[Adaptive ECU](#page-116-3)

sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of update and to enable the execution of update campaigns (see details in [\[9\]](#page-10-8)).

Otherwise, the term [Software Cluster](#page-131-2) may also refer to a set of installed software entities (processes that run Executables, data or manifests) which form a logical group and which are addressable by the diagnostic management by a shared diagnos-

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software entities addressed by the same

A [Software Cluster](#page-131-2) (in the [UCM](#page-14-9) sense) is described by its model, collected in the [Software Package Manifest](#page-131-3). The root-element of this description is called [Software Cluster](#page-131-2) (category ROOT\_SOFTWARE\_CLUSTER) [\[7\]](#page-10-6). From a model point of view, the sub-blocks, mentioned above, can be expressed likewise by the same meta model element SoftwareCluster, but in the role subSoftwareCluster (or

The meta model supports also the expression of dependencies between SoftwareClusters or subSoftwareClusters [\[7\]](#page-10-6), the assignment of a diagnostic address for SoftwareCluster of category ROOT\_SOFTWARE\_CLUSTER and, of course, information about which artifact belongs to which SoftwareCluster. See [\[7\]](#page-10-6) for a

In general, it might be useful for integrator to store incoming artifacts as well as assembled [Software Cluster](#page-131-2)s into repository and manage them by some sort of data

Note, that the real format of the [Software Package](#page-130-1) is implementation specific and

<span id="page-66-0"></span>**[TR\_AMETH\_00206] Create a [Software Package](#page-130-1)** dThe following activities/tasks

• Collect all software artifacts that belong to a [Software Cluster](#page-131-2), structure and

• Model dependencies between [Software Cluster](#page-131-2) of any category

• Manage the data base of [Software Cluster](#page-131-2)s (of any category)

67 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tic address.

base.

diagnostic address.

category SUB\_SOFTWARE\_CLUSTER) [\[7\]](#page-10-6).

deeper insight into the respective modeling.

are needed in order to obtain a [Software Package](#page-130-1):

• Create an initial [Software Package Manifest](#page-131-3)

<span id="page-66-1"></span><sup>16</sup>Figure [2.27](#page-69-1) shows the corresponding input and output deliverables.

not covered by any specification [\[9\]](#page-10-8).

• Develop installation instructions

• Create the [Software Package](#page-130-1)

[16](#page-66-1)

model them

c*[\(RS\\_METH\\_00205\)](#page-17-3)*

One input of this activity is the deliverable [Software Cluster Design](#page-129-3) based on the meta model element SoftwareClusterDesign [\[7\]](#page-10-6). The deliverable [Software](#page-129-3) [Cluster Design](#page-129-3) contains the requirements that have initially been formulated by an OEM. The formal structure of the SoftwareClusterDesign is similar to SoftwareCluster [\[7\]](#page-10-6). Thus, by means of this, the OEM is able to define the composition and structure of [Software Cluster](#page-131-2)s, dedicated diagnostic addresses as well as

The clear separation of the meta model elements SoftwareCluster and SoftwareClusterDesign is motivated from a methodology point of view, because different parties are involved at different design stages. To specify requirements for the structure of [Software Package](#page-130-1)s is the genuine interest of an OEM, because he knows best about its IT- and vehicle infrastructure, whereas (most probably) a [Tier 1](#page-75-4)

<span id="page-67-1"></span>**[TR\_AMETH\_00218] Create an initial [Software Package Manifest](#page-131-3)** dThe main input for this step are the requirements of the OEM given by means of [Software](#page-129-3) [Cluster Design](#page-129-3). Thus, this task is about to create an new [Software Package](#page-131-3) [Manifest](#page-131-3) and to transfer the structure and the entries of the given [Software Clus-](#page-129-3)

<span id="page-67-0"></span>**[TR\_AMETH\_00219] Collect all software artifacts that belong to a [Software](#page-131-2) [Cluster](#page-131-2), structure and model them** dOn base of the [Software Cluster Design](#page-129-3) o the newly created [Software Package Manifest](#page-131-3), this step includes the following

**–** Identify necessary (software) artifacts in order to build the [Software](#page-130-1)

**–** Check, whether there are deviations between the required and actual sets of *Sub Software Cluster*s (by means of the aggregated artifacts and versions) , if necessary solve them and re-model the [Software Package Manifest](#page-131-3)

**–** Check, whether there are discrepancies between the required and actual set of the (root) [Software Cluster](#page-131-2) (by means of its aggregated *Sub Software*

**–** Collect belonging (software) artifacts of *Sub Software Cluster*s into separate baskets ((Sub) Software Cluster Groups) in order to prepare the fi-

68 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

internal and external dependencies of [Software Cluster](#page-131-2)s.

company is responsible for the integration and deployment processes.

[ter Design](#page-129-3) into the newly created [Software Package Manifest](#page-131-3).c*()*

[Package](#page-130-1), also with respect to their versions

• Collect belonging (software) artifacts of *Sub Software Cluster*s

nal step of creating the [Software Package](#page-130-1)

**–** Execute a receiving inspection (optional)

**–** Store incoming artifacts into a repository

• Identify necessary (software) artifacts

*Clusters* and versions)

accordingly

sub-tasks:

c*()*

<span id="page-68-0"></span>**[TR\_AMETH\_00220] Model dependencies between [Software Cluster](#page-131-2)s of any category** dDependencies between [Software Cluster](#page-131-2)s of the same or different categories may already be given by the requirements of an [OEM](#page-75-5) by means of a SoftwareClusterDesign. Dependencies to [Software Cluster](#page-131-2)s are specified by

Therefore, the respective SoftwareClusterDesign is will be one input for this ac-

However, dependencies may change during the development process and the activity

Thus, this task describes the handling of dependencies by at least the following sub-

• Check, whether the dependencies between [Software Cluster](#page-131-2)s of the same or different categories, given by the respective SoftwareClusterDesign are

• Determine changes between the actual and required dependencies between

• If necessary, re-model the [Software Package Manifest](#page-131-3) in accordance with

<span id="page-68-1"></span>**[TR\_AMETH\_00221] Develop installation instructions** dInstallation instruction control the behavior of the [UCM](#page-14-9) during the update of [Software Package](#page-130-1)s. Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation instructions are defined per [Software Cluster](#page-131-2), independent of its category. For

• Specify installation instructions per [Software Cluster](#page-131-2) (of any category)

The particular installation instructions are part of the [Software Package Mani-](#page-131-3)

<span id="page-68-2"></span>**[TR\_AMETH\_00222] Create the [Software Package](#page-130-1)** dThe format of the [Software](#page-130-1) [Package](#page-130-1) as well as the update strategy, i.e., whether you go for a complete or a delta update are implementation specific. Both issues will not be specified by AUTOSAR.

Thus, this activity handles the compilation of [Software Cluster](#page-131-2) and [Software](#page-131-3)

69 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

means of their identification (name) and version.

[Software Cluster](#page-131-2)s of any category

the outcomes of the both tasks above

Thus, this task may includes the sub-tasks:

• Develop update campaigns (optional)

[Package Manifest](#page-131-3) into a [Software Package](#page-130-1).

tivity.

tasks:

c*()*

needs to consider it.

still valid

details, see [\[9\]](#page-10-8).

[fest](#page-131-3).

c*()*

Since AUTOSAR does not specify how the [Software Package](#page-130-1) looks like, the breakdown of this activity into tasks is also specific to particular [OEM](#page-75-5)s and their suppliers.

<span id="page-69-2"></span>**[TR\_AMETH\_00223] Manage the data base of [Software Cluster](#page-131-2)s (of any category)** dA general activity may be the management of the data base of [Software](#page-131-2)

It is assumed that this activity is also specific to particular [OEM](#page-75-5)s/suppliers. Therefore a

Configured Machine on Adaptive ECU

check\_consistency

«SPEM\_Ta... Model dependencies between Software Clusters of any category (from Tasks)

«nesting»

<span id="page-69-1"></span>Collect belonging (software) artifacts of Sub Software Clusters

**Figure 2.27: Create a Software Package**

70 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

Create Software Package

«SPEM\_Ta... Create installation instructions (from Tasks)

«nesting»

Compile the Software Package

«nesting»

Tier 1

«performs»

+Software Deployment Integrator

[Cluster](#page-131-2)s with respect to all their versions, dependencies and further aspects.

more fine-granular task structure will not be specified here.c*()*

Collect all software artifacts that belong to a Software Cluster

«input»

«nesting»

«nesting»

«input»

«input»

«input»

«input»

0..\* «input»

c*()*

<span id="page-69-0"></span>**2.4.6.3 Workflow**

Service Instance Manifest

Diagnostic Machine Extract

Execution Manifest

(Adaptive) Executable

Uploadable Design Artifacts

Software Cluster Design

1

0..1

0..\*

0..\*

0..1

Create an initial Software Package Manifest

> Identify necessary (software) artifacts

«nesting»

AUTOSAR AP R20-11

Software Package

«nesting»

«output» 1

Manage the data base of Software Clusters (of any category)

<span id="page-70-0"></span>parameters given by means of the meta model element

probably be performed by a Software Deployment

<span id="page-70-1"></span>Integrator of a Tier 1 company

• Identify and gather all needed (software) artifacts in order to build the Software Package,

5

SoftwareClusterDesign.

of an Application or Machine Manifest

*Activity* **Create Software Package**

*Brief Description* Create a Software Package

Aggregates [Collect all software artifacts](#page-70-1)

Aggregates [Compile the Software](#page-71-0)

Aggregates [Create installation](#page-129-4)

Aggregates [Create an initial Software](#page-127-4)

Aggregates [Manage the data base of](#page-71-1)

*Brief Description* Collect all software artifacts

Aggregates [Model dependencies](#page-128-2)

[Cluster](#page-70-1)

[Package](#page-71-0)

[instructions](#page-129-4)

[category\)](#page-71-1)

[of any category](#page-128-2)

[Package Manifest](#page-127-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

Consumes [\(Adaptive\) Executable](#page-107-1) 0..\* Executables of deployed processes Consumes [Diagnostic Machine Extract](#page-98-2) 0..1 Diagnostic extract for a Machine Consumes [Execution Manifest](#page-120-0) 0..\* Several processes can be deployed

Consumes [Service Instance Manifest](#page-126-1) 0..\* Several service instance manifests can be deployed Consumes [Software Cluster Design](#page-129-3) 1 Requirements of the OEM wrt. package structure and

Consumes [Uploadable Design Artifacts](#page-133-1) 0..1 Optional input: Additional design data which are not part

1

1

1

1

1

1

**Table 2.23: Create Software Package**

*Description* On base of the Software Cluster Design o the newly created Software Package Manifest, this step

5

71 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Performed by [Tier 1](#page-75-4) 1 Software Deployment Integrator: This activity will

Produces [Software Package](#page-130-1) 1 Software Package for deployment defined

*Description* This activity describes the creation of a Software Package.

*Relation Type Related Element Mult. Note*

[that belong to a Software](#page-70-1)

[Software Clusters \(of any](#page-71-1)

[between Software Clusters](#page-128-2)

includes the following tasks:

*Activity* **Collect all software artifacts that belong to a Software Cluster** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

> also with respect to their versions • Execute a receiving inspection (optional) • Store incoming artifacts into a repository

4

re-model the Software Package Manifest, accordingly

1

<span id="page-71-0"></span>1

*Description* The format of the Software Package as well as the update strategy, i.e., whether you go for a

Consumes [Software Package Manifest](#page-131-3) 1 Integrate the Software Package Manifest into the

**Table 2.25: Compile the Software Package**

*Description* A general activity may be the management of the data base of Software Clusters with respect to all

Consumes [Software Cluster](#page-131-2) 1..\* Store and manage software cluster within a repository 5

72 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

It is assumed that this activity is also specific to particular OEMs/suppliers. Therefore a more

being able to specify how the Software Package looks like.

complete or a delta update are implementation specific. Both issues will not be specified by

Therefore, the structure of this activity by tasks is also specific to particular OEMs and their

Thus, this activity copes with compilation of the belonging parts into a Software Package, without

Package

<span id="page-71-1"></span>Software Package

0..\* Compile all Sub Software Clusters into the Software

**Table 2.24: Collect all software artifacts that belong to a Software Cluster**

4 • Assemble belonging (software) artifacts for Sub Software Clusters into separate 'baskets' (Software Cluster Groups) in order to prepare the final step of creating the Software

• Check, whether there are divergences within the required and actual sets of Sub Software Clusters (by means of the aggregated artifacts and versions) . If necessary solve them and

• Check, whether there are discrepancies between the required and actual set of the Root Software Cluster (by means of its aggregated Sub Software Clusters and versions)

*Activity* **Collect all software artifacts that belong to a Software Cluster**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

Produces [Software Package](#page-130-1) 1 Compiled Software Package

their versions, dependencies and further aspects.

fine-granular task structure will not be specified here.

*Activity* **Manage the data base of Software Clusters (of any category)** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

Package

*Relation Type Related Element Mult. Note*

[artifacts of Sub Software](#page-128-3)

[\(software\) artifacts](#page-127-5)

Aggregates [Collect belonging \(software\)](#page-128-3)

Aggregates [Identify necessary](#page-127-5)

[Clusters](#page-128-3)

*Activity* **Compile the Software Package**

*Brief Description* Compile the Software Package

AUTOSAR.

suppliers.

Consumes [\(Sub\) Software Cluster](#page-132-2) [Group](#page-132-2)

*Relation Type Related Element Mult. Note*

*Brief Description* Manage the data base of Software Clusters

*Relation Type Related Element Mult. Note*

4

Consumes [Software Package Manifest](#page-131-3) 1..\* Manage meta data of corresponding Software Cluster **Table 2.26: Manage the data base of Software Clusters (of any category)**

• The management of [Software Package](#page-130-1)s ready to upload onto the machines

<span id="page-72-3"></span>**[TR\_AMETH\_00224] Management of [Software Package](#page-130-1)s** dOnce [Software](#page-130-1) [Package](#page-130-1)s have been created, they are generally ready to be deployed to dedicated

In order to do so, the [Software Package](#page-130-1) may be stored, e.g., into a repository of

The management of this repository of the [Software Package](#page-130-1)s may be supported by

Since the management of [Software Package](#page-130-1)s is an immanent task of an [OEM](#page-75-5) and

<span id="page-72-4"></span>**[TR\_AMETH\_00225] Provision of [Software Package](#page-130-1)s for machines in the field** dA Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access particular versions of particular [Soft](#page-130-1)[ware Package](#page-130-1)s for upload, but also to provide change sets of different versions of

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the [Software Package](#page-130-1) as well as the update strategy are not specified. There will be differences in handling and procedures among [OEM](#page-75-5)s and therefore, this activity will not be further subdivided.c

73 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

will differ between the companies, this activity will not be detailed further.c*()*

*Activity* **Manage the data base of Software Clusters (of any category)**

<span id="page-72-0"></span>**2.4.7 Management and provision of [Software Package](#page-130-1)s**

• The provision of [Software Package](#page-130-1)s for the upload

**Disclaimer**: the content of this section is under discussion.

<span id="page-72-1"></span>**2.4.7.1 Purpose**

<span id="page-72-2"></span>**2.4.7.2 Description**

means of data bases.

[Software Package](#page-130-1)s.

*()*

adaptive [Machine](#page-13-0)s in the field.

packages located on a Back-end server.

This activity may comprise two aspects:

Back-end Server

1..\*

Provide and manage Software

«output»

<span id="page-73-1"></span>Provision of Software Packages for machines in the field

Packages

Management of Software

«nesting» «nesting»

**Figure 2.28: Provision of Software Packages**

• The provision of Software Packages for the upload

Consumes [Software Package](#page-130-1) 1..\* Deploy software on a Back-end server by means of

Produces [Back-end Server](#page-133-2) 1..\* Store uploadable packages (Software Packages) into a

1

1

Performed by [OEM](#page-75-5) 1 ECU Software Manager: This activity will be probably

**Table 2.27: Provide and manage Software Packages**

74 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• The management of Software Packages ready to upload onto the machines

Software Package

repository of a Back-end server

performed by an ECU Software Manager of an OEM

Packages

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

<span id="page-73-0"></span>**2.4.7.3 Workflow**

Software Package

*Activity* **Provide and manage Software Packages**

*Brief Description* Provide and manage Software Packages *Description* This activity may comprise two aspects:

Aggregates [Management of Software](#page-74-0) [Packages](#page-74-0)

[the field](#page-74-1)

Aggregates [Provision of Software](#page-74-1)

*Relation Type Related Element Mult. Note*

[Packages for machines in](#page-74-1)

OEM

«performs»

1..\* «input»

+ECU Software Manager

into a repository and subject of the management of all available Software Packages (including their history)

In addition, update of a common data base of available

<span id="page-74-1"></span>Software Packages including their history.

*Activity* **Management of Software Packages**

*Brief Description* Management of Software Packages

bases.

*Brief Description* Provision of Software Packages

on a Back-end server.

*Relation Type Related Element Mult. Note*

*Activity* **Provision of Software Packages for machines in the field**

respective Software Packages.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

this activity will not be further subdivided.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

<span id="page-74-0"></span>machines (Adaptive ECUs) in the field.

*Description* Once Software Packages have been created, they are generally ready to be deployed to dedicated

Consumes [Software Package](#page-130-1) 1..\* Newly created or updated Software Packages are stored

**Table 2.28: Management of Software Packages**

Produces [Back-end Server](#page-133-2) 1..\* Software Packages are stored into a repository of

*Description* Present the Software Packages in a way, that the UCM of machines are able to access the

provide change sets of different versions of Software Packages.

Consumes [Back-end Server](#page-133-2) 1 Status quo of the presentation layer of the Back-end

Produces [Back-end Server](#page-133-2) 1 Organize the Back-end Server in accordance with the

**Table 2.29: Provision of Software Packages for machines in the field**

75 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

between the companies, this activity will not be detailed further.

In order to do so, the Software Package may be stored, e.g., into a repository of packages located

The management of this repository of the Software Packages may be supported by means of data

Software Packages.

A Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access particular versions of particular Software Packages for upload, but also to

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the Software Package as well as the update strategy are not specified. There will be differences in handling and procedures among OEMs and therefore,

Server

requirements of an OEM

Since the management of Software Packages is an immanent task of an OEM and will differ

diagnostic mapping will probably be performed by a

performed by a Service Topology Designer of an OEM

1 Service Interface Designer: This activity will probably be performed by a Service Interface Designer of an OEM

1 Service Interface Designer: This activity will probably be performed by a Service Interface Designer of an OEM

1 Service Interface Designer: This activity will probably be performed by a Service Interface Designer

1 ECU Software Manager: This activity will be probably performed by an ECU Software Manager of an OEM

performed by a Software Integrator of a Tier 1 company

1 Machine Designer: This activity will probably be performed by a dedicated designer of an OEM.

Diagnostic Designer of an OEM

<span id="page-75-0"></span>**3 Adaptive Methodology Library**

Elements::Roles *Brief Description* OEM - Original Equipment Manufacturer *Description* OEM - Original Equipment Manufacturer

*Relation Type Related Element Mult. Note*

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

[communication between](#page-35-0) [Classic and Adaptive](#page-35-0)

[structure by means of](#page-38-1) [MachineDesign](#page-38-1)

<span id="page-75-4"></span>[Software Packages](#page-73-1)

Elements::Roles *Brief Description* Direct (major) suppliers of parts to OEMs

*Relation Type Related Element Mult. Note*

*Description* Tier 1 companies are direct (major) suppliers of parts to OEMs.

modeling the use cases in section [2.](#page-18-0)

Performs [Design service oriented](#page-33-0)

Performs [Design signal oriented](#page-35-0)

[Platform](#page-33-0)

[Platform](#page-35-0)

Performs [Develop a Service Interface](#page-30-1) [Description](#page-30-1)

Performs [Develop the communication](#page-38-1)

Performs [Provide and manage](#page-73-1)

<span id="page-75-3"></span>**3.1.2 Tier 1**

*Role* **Tier 1**

<span id="page-75-1"></span>**3.1 Roles**

<span id="page-75-2"></span>**3.1.1 OEM**

*Role* **OEM**

The Adaptive Methodology Library lists all work products and tasks that are used for

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common

Performs [Create Diagnostic Mapping](#page-41-1) 1 Diagnostic Designer: The activity of designing the

Performs [Design Service Topology](#page-62-1) 1 Service Topology Designer: This activity will probably be

**Table 3.1: OEM**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common

Performs [Create Execution Manifest](#page-58-3) 1 Software Integrator: This activity will probably be

5

76 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-75-5"></span>An OEM refers to a company that makes a final product for the consumer marketplace.

probably be performed by a Software Deployment

performed by a Software Integrator of a Tier 1 company

performed by a Software Integrator of a Tier 1 company

performed by a Machine Integrator of a Tier 1 company

performed by a Machine Integrator of a Tier 1 company

performed by a Machine Integrator of a Tier 1 company

1 Application Software Designer: The design of software components will probably be performed by an Application Software Designer of a Tier 2 company

1 Platform Software Designer: The design tasks within the development of Platform-level Software will probably be performed by a Platform Software Designer of a Tier 2

1 Platform Software Developer: The real development

1 Application Software Developer: This activity will

Developer of a Tier 2 company

tasks (i.e., to write source code and the like) within the development of Platform-level Software will probably be performed by a Platform Software Developer of a Tier 2

probably be performed by an Application Software

be performed by a Machine Integrator of a Tier 2

be performed by a Machine Integrator of a Tier 2

0..1 Machine Integrator: Alternatively, this activity could also be performed by a Machine Integrator of a Tier 2

Integrator of a Tier 1 company

1 Software Integrator: This activity will probably be

0..1 Machine Integrator: This activity will probably be

4

Performs [Create Software Package](#page-70-0) 1 Software Deployment Integrator: This activity will

Performs [Integrate Software](#page-49-2) 1 Software Integrator: This activity will probably be

Performs [Define machine](#page-55-0) 0..1 Machine Integrator: This activity will probably be

Performs [Set Up Initial Machine](#page-64-1) 0..1 Machine Integrator: This activity will probably be

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common

**Table 3.2: Tier 1**

*Description* Tier 2 companies are key suppliers to tier 1 suppliers, without supplying a product directly to OEM

Performs [Define machine](#page-55-0) 0..1 Machine Integrator: Alternatively, this activity could also

Performs [Set Up Initial Machine](#page-64-1) 0..1 Machine Integrator: Alternatively, this activity could also

**Table 3.3: Tier 2**

77 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

company

company

company

company

company

*Role* **Tier 1**

Performs [Map Service Instance to](#page-123-3)

Performs [Finalize machine](#page-56-0)

<span id="page-76-0"></span>**3.1.3 Tier 2**

*Role* **Tier 2**

Performs [Design Software](#page-103-2)

Performs [Develop Adaptive](#page-47-4)

Performs [Develop Adaptive](#page-47-4)

Performs [Develop Software](#page-45-0)

Performs [Finalize machine](#page-56-0)

[Port Prototype](#page-123-3)

[configuration](#page-56-0)

<span id="page-76-1"></span>Elements::Roles

*Relation Type Related Element Mult. Note*

[Component for Adaptive](#page-103-2)

[Platform-level Software](#page-47-4)

[Platform-level Software](#page-47-4)

[Components](#page-45-0)

[configuration](#page-56-0)

*Brief Description* Key suppliers to tier 1 suppliers,

companies.

[Platform](#page-103-2)

<span id="page-77-0"></span>**3.2 High Level Architecture**

<span id="page-77-2"></span>**3.2.1.1 Develop Adaptive Software**

*Activity* **Develop Adaptive Software**

*Brief Description* Develop Adaptive Software

Aggregates [Develop Adaptive](#page-44-3)

Aggregates [Develop Adaptive](#page-47-4)

Produces [Common Software](#page-79-4)

<span id="page-77-7"></span>Application

Produces [Adaptive Software](#page-78-3) 1

*Relation Type Related Element Mult. Note*

[Application Software](#page-44-3)

[Platform-level Software](#page-47-4)

<span id="page-77-3"></span>**3.2.1.2 Develop a Common Software Architecture**

*Activity* **Develop a Common Software Architecture**

Design::General::Tasks *Brief Description* Develop a Common Software Architecture

See [\[TR\\_AMETH\\_00202\]](#page-20-0) *Relation Type Related Element Mult. Note*

[Architecture](#page-79-4)

<span id="page-77-4"></span>**3.2.1.3 Develop a Function Architecture**

Design::General::Tasks

See [\[TR\\_AMETH\\_00201\]](#page-19-1) *Relation Type Related Element Mult. Note*

*Activity* **Develop a Function Architecture**

*Brief Description* Develop a Function Architecture

Produces [Function Architecture](#page-79-3) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive

0..1

<span id="page-77-6"></span>0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* A software architect analyzes vehicle functions, features and requirements necessary for a specific

<span id="page-77-5"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* An E/E system architect evaluates and specifies vehicle functions, features and requirements necessary for a specific E/E vehicle project or project family.

**Table 3.6: Develop a Function Architecture**

78 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.5: Develop a Common Software Architecture**

E/E vehicle project or project family and derives a corresponding Common Software Architecture.

**Table 3.4: Develop Adaptive Software**

*Description* This higher level activity encloses the development of Adaptive Applications with category

application-level as well as platform-level.

<span id="page-77-1"></span>**3.2.1 Tasks**

the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a

0..\* The abstract System Description is an optional input for the activity "Develop a VFB System Description". The VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those two views can be

<span id="page-78-0"></span>**3.2.2 Work Products**

*Kind* Delivered

Extends [System Description](#page-79-5)

Produced by Develop an Abstract

Consumed by Develop a VFB System

<span id="page-78-2"></span>**3.2.2.2 Adaptive Software**

*Deliverable* **Adaptive Software**

*Brief Description* Adaptive Software

*Kind*

<span id="page-78-1"></span>**3.2.2.1 Abstract System Description**

*Deliverable* **Abstract System Description**

*Brief Description* Provides an abstract or functional view on the system

*Relation Type Related Element Mult. Note*

Design::General::Work Products

*Relation Type Related Element Mult. Note*

Produced by [Develop Adaptive Software](#page-77-7) 1

Object Code}, \ARMethDeliverable{Main Function}.

System Description

Aggregates Overall VFB System 1

Description

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

<span id="page-78-4"></span>or functional view on the system to be developed.

SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]).

*Description* The Abstract System Description extends the general System Description and provides an abstract

1..\*

Consumed by Develop System 0..\* The abstract System Description is an optional input for

<span id="page-78-3"></span>**Table 3.7: Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Adaptive Software may be of category platform-level or application-level. An Adaptive Software may consist of one or more binaries/executables having a specific scope and purpose.

**Table 3.8: Adaptive Software**

79 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Elements are \ARMethDeliverable{Software Component Description for Adaptive Platform}, \ARMethDeliverable{Software Component Source Code}, \ARMethDeliverable{Software Component

This deliverable corresponds to the system description with the system category "ABSTRACT\_

System Description.

established.

<span id="page-79-0"></span>**3.2.2.3 Common Software Architecture**

*Artifact* **Common Software Architecture**

*Brief Description* Common Software Architecture

Produced by [Develop a Common](#page-77-6)

<span id="page-79-1"></span>**3.2.2.4 Function Architecture**

*Artifact* **Function Architecture**

*Brief Description* Function Architecture

Produced by [Develop a Function](#page-77-5)

<span id="page-79-2"></span>**3.2.2.5 System Description**

*Kind* Delivered

*Deliverable* **System Description**

*Brief Description* Partial Extract of a System

*Kind*

*Kind*

<span id="page-79-4"></span>Design::General::Work Products

and Classic Platform. See [\[TR\\_AMETH\\_00202\]](#page-20-0)

*Relation Type Related Element Mult. Note*

[Software Architecture](#page-77-6)

Design::General::Work Products

See [\[TR\\_AMETH\\_00201\]](#page-19-1)

*Relation Type Related Element Mult. Note*

Configuration Description".

[Architecture](#page-77-5)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* The Common Software Architecture provides a dedicated view of all software entities and their

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

that are needed to execute particular vehicle functions.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Description* Generic deliverable for defining a System. It is used in different roles within the methodology.

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps, e.g. when defining a subsystem from a complete system or later for the single ECUs. If such variation points are present, the System Description may optionally include PredefinedVariants in order to predefine variants for later selection and an Evaluated Variant Set. Please note that this generic deliverable does not correspond to the system description with the system category "SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]). The system description with the category "SYSTEM\_DESCRIPTION" is represented by the deliverable "System

This deliverable is equivalent to a description of a system with any category. In the System Template

Specification "system description" is the most frequently used term for this kind of artifact.

5

80 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* The Function Architecture is composed of a number of function networks representing functionalities

1

<span id="page-79-5"></span>**Table 3.10: Function Architecture**

<span id="page-79-3"></span>**Table 3.9: Common Software Architecture**

communication relation within the E/E vehicle system. "All" software entities allows any combination of Adaptive and Classic software components with the possibility of communication across Adaptive

4

Extended By [Abstract System Description,](#page-78-4) System Configuration Description, System Constraint Description,

1

0..1

0..1

2

1

Consumed by Define Alias Names 0..1 Needed for definition of alias names with system,

5

81 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 The System Description based on the System Template

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with Pdus and

1 The System Description based on the System Template

1 The System Description based on the System Template

1 The System Description based on the System Template

1 The System Description based on the System Template

system extract or ECU scope, depending of the role of

on the AUTOSAR classic platform

on the AUTOSAR classic platform

on the AUTOSAR classic platform

on the AUTOSAR classic platform

on the AUTOSAR classic platform

the System Description.

ISignals

*Deliverable* **System Description**

Aggregates System Description Root Element

Aggregates Mapping of Software

Aggregates Mapping of Software

Consumed by Define System View

Consumed by Define System Safety

Consumed by [Define a signal-based](#page-36-0)

Consumed by [Design signal oriented](#page-35-0)

Consumed by [Map ServiceInstance to](#page-88-6)

Consumed by [Map SignalBasedEvent](#page-87-2)

Consumed by [Map SignalBasedField](#page-87-3)

Consumed by [Map SignalBasedMethod](#page-86-5)

Mapping

Information

[Deployment\)](#page-36-0)

[Platform](#page-35-0)

[PortPrototype](#page-88-6)

[Triggerings](#page-87-2)

[Triggerings](#page-87-3)

[Triggerings](#page-86-5)

[ServiceInterface \(Signal](#page-36-0) [BasedServiceInterface](#page-36-0)

[communication between](#page-35-0) [Classic and Adaptive](#page-35-0)

[Deployment to ISignal](#page-87-2)

[Deployment to ISignal](#page-87-3)

[Deployment to ISignal](#page-86-5)

System Extract

Aggregates Communication Layers 0..1

Components to Implementations

Aggregates Rapid Prototyping Scenario 0..1 Aggregates Topology 0..1 Aggregates Alias Name Set 0..\* Aggregates Communication Matrix 0..\* Aggregates Data Mapping 0..\* Aggregates Evaluated Variant Set 0..\* Aggregates Postbuild Variant Set 0..\* Aggregates Predefined Variant 0..\* Aggregates System Constant Value Set 0..\* Aggregates System Signal 0..\* Aggregates System Signal Group 0..\* Aggregates System Timing 0..\* In/out Select Design Time Variant 1

*Relation Type Related Element Mult. Note*

Components to ECUs

4

**Table 3.11: System Description**

This chapter contains the definition of work products and tasks used for the definition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

Produces [AP Data Types](#page-82-6) 1..\* Defined AP Data Types for a specific project

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

*Brief Description* Define the service interfaces that are used for the header file generation.

header file generation can be defined.

*Brief Description* Define a set of AP data types for a specific project, which are not already defined by Autosar. *Description* Select or define a set of data types, which are required for the Adaptive Platform Instance, but which

and implementation data types and the necessary data type mapping sets.

**Table 3.12: Select or define Data Types for Adaptive Platform**

*Description* Define service interfaces by defining events, methods and fields. Additionally, a namespace for the

Consumes [AP Data Types](#page-82-6) 1..\* Used for specifying DataElements in service interfaces

**Table 3.13: Define Service Interfaces**

82 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

are not already defined by AUTOSAR. Standardized data types can be used as input in order to copy and refine them. Already existing data types can be reused. The AP Data Types are used for specifying DataElements in service interfaces. The focus is on the definition application data types

specific project.

1..\* Collection of all service interfaces

0..1 Use standardized elements (e.g. data types, compu

<span id="page-81-5"></span>methods) to create the corresponding elements of the

*Deliverable* **System Description**

<span id="page-81-0"></span>**3.3 Service Interface**

<span id="page-81-1"></span>**3.3.1 Tasks**

Consumed by Define System Variants 0..\*

of service interfaces for the Adaptive Platform.

Definition::Tasks

<span id="page-81-2"></span>**3.3.1.1 Provide Data Types for Adaptive Platform**

*Task Definition* **Select or define Data Types for Adaptive Platform**

*Relation Type Related Element Mult. Note*

Consumes [Autosar AP Standard](#page-82-4)

<span id="page-81-3"></span>**3.3.1.2 Define Service Interfaces**

*Task Definition* **Define Service Interfaces**

Produces [Service Interface](#page-83-1)

<span id="page-81-4"></span>Definition::Tasks

[Description](#page-83-1)

*Relation Type Related Element Mult. Note*

[Package](#page-82-4)

<span id="page-82-0"></span>**3.3.1.3 Aggregate Service Interfaces**

*Task Definition* **Aggregate Service Interfaces**

Consumes [Service Interface](#page-83-1)

Produces [Service Interface](#page-83-1)

<span id="page-82-1"></span>**3.3.2 Work Products**

*Kind* AUTOSAR XML

Consumed by [Develop Adaptive](#page-47-4)

<span id="page-82-3"></span>**3.3.2.2 AP Data Types**

*Artifact* **AP Data Types**

Consumed by [Develop a Service Interface](#page-30-1) [Description](#page-30-1)

Consumed by [Select or define Data Types](#page-81-5)

<span id="page-82-5"></span>Definition::Tasks

[Description](#page-83-1)

[Description](#page-83-1)

<span id="page-82-2"></span>**3.3.2.1 AUTOSAR AP Standard Package**

Definition::Work Products

*Relation Type Related Element Mult. Note*

[Platform-level Software](#page-47-4)

[for Adaptive Platform](#page-81-5)

Definition::Work Products *Brief Description* Definition of data types for the Adaptive Platform

*Deliverable* **Autosar AP Standard Package**

interface element mapping. *Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

Produces [Service Interface Mapping](#page-84-1) 0..\* Mapping between fine-grained service and

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

*Brief Description* Package with standardized AUTOSAR elements for the Adaptive Platform.

**Table 3.14: Aggregate Service Interfaces**

*Description* Package with standardized AUTOSAR elements (e.g. data types, service interfaces) for the Adaptive

<span id="page-82-6"></span>**Table 3.15: Autosar AP Standard Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

*Description* Data types, which are required for the Adaptive Platform Instance and not already defined by

5

83 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR. The AP Data Types are used for specifying DataElements in service interfaces.

Platform. This deliverable is released by AUTOSAR and is read only within the methodology.

*Description* In this optional task, it is possible to define coarse-grained service interfaces, which are used for

maps the fine-grained service interfaces to the coarse-grained service interfaces.

network communication with the help of a service interface mapping. The service interface mapping

0..\* Fine-grained service interfaces

0..\* Coarse-grained service interfaces

coarse-grained service interfaces

<span id="page-82-4"></span>0..1 In case standardized service interfaces are used for

0..1 Optional input for defining data types and service interfaces for the adaptive platform

0..1 Use standardized elements (e.g. data types, compu

methods) to create the corresponding elements of the

adaptive platform-level software

specific project.

Alternatively, if the service interface mapping would result in a name clash due to equal names of some elements of the service interfaces, then the elements can be mapped by using the service

*Brief Description* Aggregate service interfaces to a coarse-grained service interface.

<span id="page-83-1"></span>1..\* Defined AP Data Types for a specific project

1..\* All service interfaces, which are used for communication

1 Deployment is configured for each service interface

1 Deployment of service interfaces needs to be configured

4

Consumed by [Define Service Interfaces](#page-81-4) 1..\* Used for specifying DataElements in service interfaces **Table 3.16: AP Data Types**

*Description* Collection of service interfaces. Service interfaces can consist of events, methods and fields and are

Consumed by [Design Diagnostic Mapping](#page-42-0) 1..\* Collection of service interfaces. Service interfaces can

the basis for the generation of header files for a software component. In addition, the namespace

0..\* Coarse-grained service interfaces

1..\* Description of the Service Interfaces

software component

consist of events, methods and fields.

1..\* Description of the Service Interfaces which

1..\* Description of the Service Interfaces which

adaptive application software

code

5

84 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* All service interfaces that shall be implemented by the

communicate to CP in a service-oriented manner

communicate to CP in a signal-oriented manner

1..\* Service Interfaces are the basis for the development of

1..\* For all service interfaces header files are generated.

1..\* Service interfaces that are implemented by the software components are needed for generating the serialization

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

*Artifact* **AP Data Types** *Kind* AUTOSAR XML

Produced by [Select or define Data Types](#page-81-5)

<span id="page-83-0"></span>**3.3.2.3 Service Interface Description**

*Deliverable* **Service Interface Description**

*Kind* AUTOSAR XML

Produced by [Aggregate Service](#page-82-5)

Consumed by [Define and Configure](#page-61-1)

Consumed by [Define a signal-based](#page-36-0)

Consumed by [Design Software](#page-103-2)

Consumed by [Design service oriented](#page-33-0)

Consumed by [Design signal oriented](#page-35-0)

Consumed by [Generate Header Files for](#page-102-4)

Consumed by [Generate Serialization](#page-105-2)

Consumed by [Develop Adaptive](#page-44-3)

Produced by [Develop a Service Interface](#page-30-1) [Description](#page-30-1)

Consumed by [Configure Service Interface](#page-122-3) [Deployment](#page-122-3)

[Interfaces](#page-82-5)

[Service Instances](#page-61-1)

[Deployment\)](#page-36-0)

[Platform](#page-103-2)

[Platform](#page-33-0)

[Platform](#page-35-0)

[ServiceInterface \(Signal](#page-36-0) [BasedServiceInterface](#page-36-0)

[Component for Adaptive](#page-103-2)

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

[communication between](#page-35-0) [Classic and Adaptive](#page-35-0)

[Application Software](#page-44-3)

[Service Interfaces](#page-102-4)

[Code for Adaptive Platform](#page-105-2)

*Relation Type Related Element Mult. Note*

Definition::Work Products

*Relation Type Related Element Mult. Note*

*Brief Description* Collection of service interfaces with events, methods and fields.

used for the header file generation can be defined.

Produced by [Define Service Interfaces](#page-81-4) 1..\* Collection of all service interfaces

[for Adaptive Platform](#page-81-5)

consist of events, methods and fields.

1..\* Description of the Service Interfaces

1..\* Description of the Service Interfaces

1..\* Description of the Service Interfaces

1..\* Description of the Service Interfaces

serialization

0..\* Fine-grained service interfaces

0..1 Optional if you only configure default values for the

0..\* Mapping between fine-grained service and coarse-grained service interfaces

by a service interface mapping

0..\* Optionally, coarse-grained service interfaces are defined

communicate to CP in a service-oriented manner

communicate to CP in a service-oriented manner

communicates to CP in a service-oriented manner

communicate to CP in a service-oriented manner

4

Consumed by [Map Diagnostic Data](#page-93-2) 1..\* Collection of service interfaces. Service interfaces can

Consumed by [Map Event](#page-85-4) 1..\* Description of the Service Interfaces which

Consumed by [Map Field](#page-86-3) 1..\* Description of the Service Interfaces which

Consumed by [Map Fire and Forget](#page-86-4) 1..\* Description of the Service Interface which

Consumed by [Map Method](#page-85-5) 1..\* Description of the Service Interfaces which

Consumed by [Integrate Software](#page-49-2) 0..\* Needed for defining the serialization

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained

**Table 3.18: Service Interface Mapping**

85 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

In case of an element mapping, this work product contains the mapping of the elements of

*Brief Description* Mapping from fine-grained service interfaces to coarse-grained service interface.

<span id="page-84-1"></span>**Table 3.17: Service Interface Description**

*Deliverable* **Service Interface Description**

Consumed by [Map ServiceInstance to](#page-88-6)

Consumed by [Map SignalBasedEvent](#page-87-2)

Consumed by [Map SignalBasedField](#page-87-3)

Consumed by [Map SignalBasedMethod](#page-86-5)

Consumed by [Configure Serialization for](#page-104-4)

<span id="page-84-0"></span>**3.3.2.4 Service Interface Mapping**

*Deliverable* **Service Interface Mapping**

Consumed by [Aggregate Service](#page-82-5)

[PortPrototype](#page-88-6)

[Triggerings](#page-87-2)

[Triggerings](#page-87-3)

[Triggerings](#page-86-5)

[Interfaces](#page-82-5)

[Deployment to ISignal](#page-87-2)

[Deployment to ISignal](#page-87-3)

[Deployment to ISignal](#page-86-5)

Definition::Work Products

service interfaces.

*Relation Type Related Element Mult. Note*

interfaces.

[Interfaces](#page-82-5)

Produced by [Develop a Service Interface](#page-30-1) [Description](#page-30-1)

*Kind* AUTOSAR XML

Produced by [Aggregate Service](#page-82-5)

[Adaptive Platform](#page-104-4)

1..\* The descriptions of Client Server Interfaces of CP

communicate to CP in a service-oriented manner

1..\* The descriptions of Sender Receiver Interfaces of CP

communicate to CP in a service-oriented manner

1..\* Description of the Service Interfaces which

1..\* Service Interface Mappings

1..\* Description of the Service Interfaces which

1..\* Service Interface Mappings

<span id="page-85-0"></span>**3.4 Communication Mapping**

Interface.

[Description](#page-88-5)

[Description](#page-83-1)

Interface.

[Description](#page-88-4)

[Description](#page-83-1)

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

Consumes [Sender Receiver Interface](#page-88-4)

Produces [Service Interface Mapping](#page-90-3)

Consumes [Service Interface](#page-83-1)

*Relation Type Related Element Mult. Note*

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

Consumes [Client Server Interface](#page-88-5)

Produces [Service Interface Mapping](#page-90-3)

Consumes [Service Interface](#page-83-1)

<span id="page-85-3"></span>**3.4.1.2 Map Event**

*Task Definition* **Map Event**

*Brief Description* Map Event

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Map a ClientServerOperation located in a ClientServerInterface to a method located in a Service

**Table 3.19: Map Method**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

see TPS\_MANI\_03112 of of AUTOSAR\_TPS\_ManifestSpecification

*Description* Map a VariableDataPrototype located in a SenderReceiverInterface to an event located in a Service

**Table 3.20: Map Event**

86 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

see TPS\_MANI\_03111 of AUTOSAR\_TPS\_ManifestSpecification

<span id="page-85-5"></span>Design::Communication Mapping::Tasks

<span id="page-85-4"></span>Design::Communication Mapping::Tasks

<span id="page-85-1"></span>**3.4.1 Tasks**

<span id="page-85-2"></span>**3.4.1.1 Map Method**

*Task Definition* **Map Method**

*Brief Description* Map Method

<span id="page-86-0"></span>**3.4.1.3 Map Field**

*Task Definition* **Map Field**

*Brief Description* Map Field

Consumes [Client Server Interface](#page-88-5)

Consumes [Service Interface](#page-83-1)

<span id="page-86-1"></span>**3.4.1.4 Map Fire and Forget**

*Task Definition* **Map Fire and Forget**

*Brief Description* Map Fire and Forget

Consumes [Service Interface](#page-83-1)

Consumes [Trigger Interface](#page-89-2)

Consumes [Sender Receiver Interface](#page-88-4)

Produces [Service Interface Mapping](#page-90-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Map operations located in ClientServerOperations to getter and setter methods of a Service

see TPS\_MANI\_03113 of AUTOSAR\_TPS\_ManifestSpecification

<span id="page-86-4"></span>**Table 3.21: Map Field**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Map a Fire&Forget method located in a ServiceInterface to a VariableDataPrototype in a Sender

**Table 3.22: Map Fire and Forget**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-86-5"></span>5

87 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

see TPS\_MANI\_03115 of AUTOSAR\_TPS\_ManifestSpecification

Design::Communication Mapping::Tasks

ReceiverInterface or to a trigger of a TrigerInterface.

Interface. Map a VariableDataPrototype of a SenderReceiverInterface to the field notifier of the

1..\* The descriptions of Client Server Interfaces of CP

1..\* Description of the Service Interfaces which

1..\* Description of the Service Interface which

0..\* The descriptions of Trigger Interfaces

1..\* Service Interface Mappings

communicates to CP in a service-oriented manner

0..\* The descriptions of Sender Receiver Interfaces of CP

1..\* Service Interface Mappings

1..\* The descriptions of Sender Receiver Interfaces of CP

communicate to CP in a service-oriented manner

<span id="page-86-3"></span>Design::Communication Mapping::Tasks

ServiceInterface.

[Description](#page-88-5)

[Description](#page-88-4)

[Description](#page-83-1)

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

*Relation Type Related Element Mult. Note*

[Description](#page-83-1)

[Description](#page-88-4)

[Description](#page-89-2)

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

*Brief Description* Map SignalBasedMethod to ISignalTriggerings

<span id="page-86-2"></span>**3.4.1.5 Map SignalBasedMethod to ISignalTriggerings**

*Task Definition* **Map SignalBasedMethodDeployment to ISignalTriggerings**

Design::Communication Mapping::Tasks

Consumes [Sender Receiver Interface](#page-88-4)

Produces [Service Interface Mapping](#page-90-3)

*Relation Type Related Element Mult. Note*

on the AUTOSAR classic platform

on the AUTOSAR classic platform

on the AUTOSAR classic platform

1..\* Mapping of SignalBasedFieldDeployment to ISignal

1..\* Description of the Service Interfaces

Triggerings

1..\* Mapping of SignalBasedEventDeployment to ISignal

1..\* Description of the Service Interfaces

<span id="page-87-3"></span>Triggerings

1..\* Mapping of SignalBasedMethodDeployment to ISignal

1..\* Description of the Service Interfaces

<span id="page-87-2"></span>Triggerings

4

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

**Table 3.23: Map SignalBasedMethodDeployment to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

**Table 3.24: Map SignalBasedEventDeployment to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

**Table 3.25: Map SignalBasedFieldDeployment to ISignalTriggerings**

88 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Map SignalBasedMethodDeployment to ISignalTriggerings** *Description* see TPS\_MANI\_03125 of of AUTOSAR\_TPS\_ManifestSpecification

*Relation Type Related Element Mult. Note*

<span id="page-87-0"></span>**3.4.1.6 Map SignalBasedEvent to ISignalTriggerings**

*Brief Description* Map SignalBasedEvent to ISignalTriggerings

[Description](#page-83-1)

Produces [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

*Relation Type Related Element Mult. Note*

<span id="page-87-1"></span>**3.4.1.7 Map SignalBasedField to ISignalTriggerings**

*Brief Description* Map SignalBasedField to ISignalTriggerings

[Description](#page-83-1)

Produces [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

*Relation Type Related Element Mult. Note*

*Task Definition* **Map SignalBasedFieldDeployment to ISignalTriggerings**

Design::Communication Mapping::Tasks

*Description* see TPS\_MANI\_03126 of AUTOSAR\_TPS\_ManifestSpecification

*Task Definition* **Map SignalBasedEventDeployment to ISignalTriggerings**

Design::Communication Mapping::Tasks

*Description* see TPS\_MANI\_03124 of AUTOSAR\_TPS\_ManifestSpecification

[Description](#page-83-1)

Produces [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

Consumes [Service Interface](#page-83-1)

Consumes [Service Interface](#page-83-1)

Consumes [Service Interface](#page-83-1)

<span id="page-88-0"></span>**3.4.1.8 Map ServiceInstance to PortPrototype**

*Relation Type Related Element Mult. Note*

Design::Communication Mapping::Tasks

*Description* see TPS\_MANI\_03000 of AUTOSAR\_TPS\_ManifestSpecification

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

Consumes [System Description](#page-79-5) 1 The System Description based on the System Template

**Table 3.26: Map ServiceInstance to PortPrototype**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This represents the particular description of a ClientServerInterface of the Classic Platform.

Consumed by [Map Field](#page-86-3) 1..\* The descriptions of Client Server Interfaces of CP Consumed by [Map Method](#page-85-5) 1..\* The descriptions of Client Server Interfaces of CP

**Table 3.27: Client Server Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This represents a particular description of a SenderReceiverInterface of the Classic Platform.

Consumed by [Map Event](#page-85-4) 1..\* The descriptions of Sender Receiver Interfaces of CP Consumed by [Map Field](#page-86-3) 1..\* The descriptions of Sender Receiver Interfaces of CP 5

89 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Design::Communication Mapping::Work Products

Design::Communication Mapping::Work Products

<span id="page-88-6"></span>on the AUTOSAR classic platform

<span id="page-88-5"></span>1..\* Mapping of ServiceInstance to PortPrototype

0..\* The descriptions of Client Server Interfaces of CP are

<span id="page-88-4"></span>ServiceInterface

used to map a ClientServerOperation to a method in a ServiceInterface or to map a ClientServerOperation (representing getter or setter methods) to a field in a

1..\* Description of the Service Interfaces

*Task Definition* **Map ServiceInstance to PortPrototype**

*Brief Description* Map ServiceInstance to PortPrototype

[Description](#page-83-1)

<span id="page-88-2"></span>**3.4.2.1 Client Server Interface Description**

*Deliverable* **Client Server Interface Description**

*Brief Description* Client Server Interface Description

*Relation Type Related Element Mult. Note*

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

<span id="page-88-3"></span>**3.4.2.2 Sender Receiver Interface Description**

*Relation Type Related Element Mult. Note*

*Deliverable* **Sender Receiver Interface Description**

*Brief Description* Sender Receiver Interface Description

*Kind* AUTOSAR XML

*Kind* AUTOSAR XML

Consumed by [Design service oriented](#page-33-0)

[Platform](#page-33-0)

Produces [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

Consumes [Service Interface](#page-83-1)

<span id="page-88-1"></span>**3.4.2 Work Products**

0..\* The descriptions of Sender Receiver Interfaces of CP

0..\* The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface

to a Trigger in a TriggerInterface

are used to map a VariableDataPrototype to an Event in a ServiceInterface or to map a VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a ServiceInterface to a VariableDataPrototype in a SenderReceiver

4

Consumed by [Map Fire and Forget](#page-86-4) 0..\* The descriptions of Sender Receiver Interfaces of CP **Table 3.28: Sender Receiver Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This represents the particular description of the Trigger Interface of the Classic Platform.

Consumed by [Map Fire and Forget](#page-86-4) 0..\* The descriptions of Trigger Interfaces

Design::Communication Mapping::Work Products

**Table 3.29: Trigger Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

1..\*

**Table 3.30: Service Interface Mapping Set**

90 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Design::Communication Mapping::Work Products

<span id="page-89-2"></span>Interface

*Deliverable* **Sender Receiver Interface Description**

[Platform](#page-33-0)

<span id="page-89-0"></span>**3.4.2.3 Trigger Interface Description**

*Deliverable* **Trigger Interface Description**

*Brief Description* Trigger Interface Description

*Kind* AUTOSAR XML

Consumed by [Design service oriented](#page-33-0)

[Platform](#page-33-0)

<span id="page-89-1"></span>**3.4.2.4 Service Interface Mapping Set**

*Deliverable* **Service Interface Mapping Set**

*Brief Description* Service Interface Mapping Set

Aggregates [Service Interface Mapping](#page-90-3)

*Kind* AUTOSAR XML

*Description* Collection of Service Interface mappings

*Relation Type Related Element Mult. Note*

[for Service Oriented](#page-90-3) [Communication](#page-90-3)

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

*Relation Type Related Element Mult. Note*

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

Consumed by [Design service oriented](#page-33-0)

1..\* An InterfaceMapping results from the design of

1..\* A signal-to-service mapping results from the design of signal-oriented communication between CP and AP

1..\* Mapping of ServiceInstance to PortPrototype

<span id="page-90-3"></span>service-oriented communication between CP and AP

<span id="page-90-0"></span>**3.4.2.5 Service Interface Mapping for Service Oriented Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Mappings of elements of AP-based ServiceInterfaces to elements of corresponding elements of

**Table 3.31: Service Interface Mapping for Service Oriented Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-90-5"></span><span id="page-90-4"></span>1..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

5

91 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.32: Service Instance To Signal Mapping Set**

CP-based SenderReceiverInterfaces, ClientServerInterfaces and TriggerInterfaces.

*Artifact* **Service Interface Mapping for Service Oriented Communication**

*Brief Description* Mappings for service oriented communication

*Relation Type Related Element Mult. Note*

[communication between](#page-33-0) [Classic and Adaptive](#page-33-0)

<span id="page-90-1"></span>**3.4.2.6 Service Instance To Signal Mapping Set**

*Description* Collection of Service Instance to Signal mappings

*Relation Type Related Element Mult. Note*

<span id="page-90-2"></span>**3.4.2.7 Service Instance To Signal Mapping**

*Brief Description* Mappings for signal oriented communication *Description* Mappings of ServiceInstances to ISignalTriggerings.

*Relation Type Related Element Mult. Note*

[communication between](#page-35-0) [Classic and Adaptive](#page-35-0)

*Artifact* **Service Instance To Signal Mapping**

*Deliverable* **Service Instance To Signal Mapping Set**

*Brief Description* Service Instance To Signal Mapping Set

*Kind* AUTOSAR XML

*Kind* AUTOSAR XML

Produced by [Design signal oriented](#page-35-0)

Produced by [Map ServiceInstance to](#page-88-6)

[Platform](#page-35-0)

[PortPrototype](#page-88-6)

Aggregates [Service Instance To Signal](#page-90-5) [Mapping](#page-90-5)

*Kind* AUTOSAR XML

Produced by [Design service oriented](#page-33-0)

[Platform](#page-33-0)

Design::Communication Mapping::Work Products

Produced by [Map Event](#page-85-4) 1..\* Service Interface Mappings Produced by [Map Field](#page-86-3) 1..\* Service Interface Mappings Produced by [Map Fire and Forget](#page-86-4) 1..\* Service Interface Mappings Produced by [Map Method](#page-85-5) 1..\* Service Interface Mappings

Design::Communication Mapping::Work Products

Design::Communication Mapping::Work Products

1..\* Mapping of SignalBasedEventDeployment to ISignal

1..\* Mapping of SignalBasedFieldDeployment to ISignal

1..\* Mapping of SignalBasedMethodDeployment to ISignal

4

**Table 3.33: Service Instance To Signal Mapping**

<span id="page-91-2"></span>**3.5.1.1 Define and configure the network connections of a Machine**

endpoints with corresponding IP address are specified.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Define all network connections of a Machine and their configuration out of contracting. All network

Consumes Topology 1 Description of (inter)connections between machines. Produces [Machine Design](#page-92-5) 0..1 Definition of all network connections of a Machine and

**Table 3.34: Define and configure the network connections of a Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Define ports and multicast IP address over which the service discovery messages are exchanged.

Consumes Topology 1 Description of (inter)connections between machines. Produces [Machine Design](#page-92-5) 0..1 Definition of ports and multicast IP address over which

**Table 3.35: Configure the Service Discovery Message Exchange**

92 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Definition of ports and multicast IP addresses for service discovery message exchange

*Task Definition* **Define and configure the network connections of a Machine**

*Brief Description* Definition of all network endpoints with corresponding IP address.

<span id="page-91-3"></span>**3.5.1.2 Configure the Service Discovery Message Exchange**

*Task Definition* **Configure the Service Discovery Message Exchange**

Design::Machine Design::Tasks

*Relation Type Related Element Mult. Note*

Design::Machine Design::Tasks

*Relation Type Related Element Mult. Note*

Triggerings

Triggerings

Triggerings

<span id="page-91-5"></span><span id="page-91-4"></span>their configuration

the service discovery messages are exchanged.

*Artifact* **Service Instance To Signal Mapping**

[Triggerings](#page-87-2)

[Triggerings](#page-87-3)

[Triggerings](#page-86-5)

[Deployment to ISignal](#page-87-2)

[Deployment to ISignal](#page-87-3)

[Deployment to ISignal](#page-86-5)

Produced by [Map SignalBasedEvent](#page-87-2)

Produced by [Map SignalBasedField](#page-87-3)

Produced by [Map SignalBasedMethod](#page-86-5)

<span id="page-91-0"></span>**3.5 Machine Design**

<span id="page-91-1"></span>**3.5.1 Tasks**

1 Configuration settings of the network connections and service discovery network exchange of a Machine

0..1 Definition of ports and multicast IP address over which the service discovery messages are exchanged.

0..1 Definition of all network connections of a Machine and

service discovery network exchange of a Machine

service discovery network exchange of a Machine

service discovery network exchange of a Machine

1 Description of machine that the service instances shall

0..1 Configuration settings of the network connections and service discovery network exchange of a Machine

1 Service instances will be mapped to machine

their configuration

be mapped to

<span id="page-92-0"></span>**3.5.2 Work Products**

<span id="page-92-1"></span>**3.5.2.1 Machine Design**

*Artifact* **Machine Design**

*Kind* AUTOSAR XML

*Brief Description* Proxy for a Machine at design time

*Relation Type Related Element Mult. Note*

[structure by means of](#page-38-1) [MachineDesign](#page-38-1)

[Discovery Message](#page-91-4) [Exchange](#page-91-4)

[Service Instances](#page-61-1)

[network connections of a](#page-91-5)

time.

Produced by [Develop the communication](#page-38-1)

Produced by [Configure the Service](#page-91-4)

Produced by [Define and configure the](#page-91-5)

Consumed by [Define and Configure](#page-61-1)

Consumed by [Map Service Instance to](#page-124-4) [Machine](#page-124-4)

Consumed by [Configure Log and Trace](#page-113-6) [module](#page-113-6)

<span id="page-92-2"></span>**3.6 Diagnostic Mapping**

<span id="page-92-3"></span>**3.6.1 Tasks**

[Machine](#page-91-5)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This element stands in as a proxy for a Machine at the time when it does not exist, yet, i.e., at design

Consumed by [Define machine](#page-55-0) 1 Configuration settings of the network connections and

Consumed by [Configure DoIP](#page-113-5) 0..1 Configuration settings of the network connections and

Consumed by [Configure NM module](#page-114-5) 0..1 Configuration settings of the network connections and

**Table 3.36: Machine Design**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-92-6"></span>5

93 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-92-4"></span>**3.6.1.1 Associate Diagnostic Mapping with Process Design**

*Task Definition* **Associate Diagnostic Mapping with Process Design**

Design::Diagnostic Mapping::Tasks *Brief Description* Associate one DiagnosticMapping with one ProcessDesign

<span id="page-92-5"></span>Design::Machine Design::Work Products

linkage between the mappings and the corresponding

4

This assignment may be done in a final extra step, represented by this task.

diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular

To accommodate for this potential modeling, the reference from a diagnostic mapping to Process

protocol) to one or many service port instances of a particular application (instance) by means of

time.

and an event or field or even an element of an event or field of a DataPrototype aggregated by a

ProcessDesigns

<span id="page-93-3"></span>the corresponding ProcessDesigns

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

*Description* It may be necessary that different instances of a particular application software require different

Consumes [Diagnostic Mapping](#page-100-3) 1..\* The diagnostic mapping for a Machine, except the

Produces [Diagnostic Mapping](#page-100-3) 1..\* fully: The linkage between the diagnostic mappings and

**Table 3.37: Associate Diagnostic Mapping with Process Design**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic clear condition (defined as part of the diagnostic

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic clear condition to port mapping

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping between a diagnostic data element (as part of the diagnostic protocol)

See [TPS\_MANI\_1037], [TPS\_MANI\_01060] and [constr\_MANI\_1496].

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time 5

94 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-93-2"></span>**Table 3.38: Map Diagnostic Clear Condition to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01259] and [constr\_1698].

Consumes [Process Design](#page-121-4) 1..\* All dedicated ProssesDesigns for a Machine

Design has been decorated by stereotype "atpSplitable".

*Task Definition* **Associate Diagnostic Mapping with Process Design**

Process needs to be established.

*Relation Type Related Element Mult. Note*

<span id="page-93-0"></span>**3.6.1.2 Map Diagnostic Clear Condition to Port(s)**

SWC service dependencies.

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

Design::Diagnostic Mapping::Tasks *Brief Description* Mapping between a diagnostic data element and an event or field

*Relation Type Related Element Mult. Note*

ServiceInterface in the context of a PortPrototype.

Consumes [Software Component](#page-109-2)

<span id="page-93-1"></span>**3.6.1.3 Map Diagnostic Data**

*Task Definition* **Map Diagnostic Data**

[Platform](#page-109-2)

Design::Diagnostic Mapping::Tasks

*Task Definition* **Map Diagnostic Clear Condition to Port(s)**

1..\* Collection of service interfaces. Service interfaces can consist of events, methods and fields.

<span id="page-94-2"></span>1..\* Description of a software component for the Adaptive Platform with all its ports, available at design time.

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

4

**Table 3.39: Map Diagnostic Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic enable condition (as part of the diagnostic protocol) to

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic EnableConditionToPorts mapping

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic event (as part of the diagnostic protocol) to one or

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time

**Table 3.41: Map Diagnostic Event to Port(s)**

95 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.40: Map Diagnostic Enable Condition to Port(s)**

one or many service ports of a particular application (instance) by means of SwcService

<span id="page-94-3"></span>time.

many service ports of a particular application (instance) by means of SwcServiceDependency.

time.

*Task Definition* **Map Diagnostic Data** Consumes [Service Interface](#page-83-1)

Consumes [Software Component](#page-109-2)

[Description](#page-83-1)

[Platform](#page-109-2)

[Description for Adaptive](#page-109-2)

<span id="page-94-0"></span>**3.6.1.4 Map Diagnostic Enable Condition to Ports**

Design::Diagnostic Mapping::Tasks

*Brief Description* Mapping of a diagnostic enable condition to one or many service ports

See [TPS\_MANI\_01050] and [constr\_1502]

*Task Definition* **Map Diagnostic Enable Condition to Port(s)**

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

Design::Diagnostic Mapping::Tasks *Brief Description* Mapping of a diagnostic event to one or many service ports

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

See [TPS\_MANI\_01048] and [constr\_1500].

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic EventToPort mapping

Dependency.

[Platform](#page-109-2)

<span id="page-94-1"></span>**3.6.1.5 Map Diagnostic Event to Port(s)**

*Task Definition* **Map Diagnostic Event to Port(s)**

Consumes [Software Component](#page-109-2)

Consumes [Software Component](#page-109-2)

[Platform](#page-109-2)

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic data mapping

<span id="page-95-0"></span>**3.6.1.6 Map Diagnostic Indicator to Port(s)**

Design::Diagnostic Mapping::Tasks

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

**Table 3.42: Map Diagnostic Indicator to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic generic UDS service handler to port

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic memory destination (defined as part of the diagnostic

5

96 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01261] and [constr\_1700].

**Table 3.43: Map Diagnostic Generic UDS Service Handler to Port(s)**

*Description* This task covers the mapping of diagnostic service instances representing a diagnostic generic UDS

a particular application (instance) by means of SWC service dependencies.

*Description* This task covers the mapping of a diagnostic indicator (defined as part of the diagnostic protocol) to

one or many service port instances of a particular application (instance) by means of SWC service

<span id="page-95-3"></span>time.

service handler (defined as part of the diagnostic protocol) to one or many service port instances of

time.

<span id="page-95-5"></span>mapping

protocol) to one or many service port instances of a particular application (instance) by means of

<span id="page-95-4"></span>1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01260] and [constr\_1699].

<span id="page-95-1"></span>**3.6.1.7 Map Diagnostic Generic UDS Service Handler to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01264] and [constr\_1703].

*Task Definition* **Map Diagnostic Generic UDS Service Handler to Port(s)**

Design::Diagnostic Mapping::Tasks

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

<span id="page-95-2"></span>**3.6.1.8 Map Diagnostic Memory Destination to Port(s)**

Design::Diagnostic Mapping::Tasks

*Task Definition* **Map Diagnostic Memory Destination to Port(s)**

SWC service dependencies.

*Relation Type Related Element Mult. Note*

*Task Definition* **Map Diagnostic Indicator to Port(s)**

dependencies.

Consumes [Software Component](#page-109-2)

Consumes [Software Component](#page-109-2)

[Platform](#page-109-2)

[Platform](#page-109-2)

Produces [Diagnostic Mapping](#page-100-3) 1

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

4

<span id="page-96-2"></span>time.

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic memory destination to port mapping **Table 3.44: Map Diagnostic Memory Destination to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic operation cycle (as part of the diagnostic protocol) to

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic OperationCycleToPorts mapping

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic security level (defined as part of the diagnostic

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic security level to port mapping

**Table 3.46: Map Diagnostic Security Level to Port(s)**

97 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01262] and [constr\_1701].

**Table 3.45: Map Diagnostic Operation Cycle to Port(s)**

one or many service ports of a particular application (instance) by means of SwcService

<span id="page-96-3"></span>time.

protocol) to one or many service port instances of a particular application (instance) by means of

time.

*Task Definition* **Map Diagnostic Memory Destination to Port(s)**

[Description for Adaptive](#page-109-2)

<span id="page-96-0"></span>**3.6.1.9 Map Diagnostic Operation Cycle to Port(s)**

Design::Diagnostic Mapping::Tasks

*Brief Description* Mapping of a diagnostic operation cycle to one or many service ports

See [TPS\_MANI\_01049] and [constr\_1501].

*Task Definition* **Map Diagnostic Operation Cycle to Port(s)**

Dependency.

[Platform](#page-109-2)

Consumes [Software Component](#page-109-2)

Consumes [Software Component](#page-109-2)

[Platform](#page-109-2)

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

<span id="page-96-1"></span>**3.6.1.10 Map Diagnostic Security Level to Port(s)**

SWC service dependencies.

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

Design::Diagnostic Mapping::Tasks

*Task Definition* **Map Diagnostic Security Level to Port(s)**

Consumes [Software Component](#page-109-2)

[Platform](#page-109-2)

<span id="page-97-0"></span>**3.6.1.11 Map Diagnostic Service Data Identifier to Port(s)**

Design::Diagnostic Mapping::Tasks

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic data identifier (DID, defined as part of the diagnostic

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic service data identifier to port mapping **Table 3.47: Map Diagnostic Service Data Identifier to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of a diagnostic storage condition (as part of the diagnostic protocol) to

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All available diagnostic information at the design time

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic storage condition to port mapping

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This task covers the mapping of diagnostic service instances for upload/download purposes

Consumes [Diagnostic Machine Extract](#page-98-2) 1 All diagnostic information available at design time 5

98 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

application (instance) by means of SWC service dependencies.

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01266] and [constr\_1704].

**Table 3.48: Map Diagnostic Storage Condition to Port(s)**

one or many service ports of a particular application (instance) by means of SwcService

<span id="page-97-5"></span>time.

(defined as part of the diagnostic protocol) to one or many service port instances of a particular

protocol) to one or many service port instances of a particular application (instance) by means of

<span id="page-97-4"></span>time.

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

<span id="page-97-3"></span>Platform with all their (service) ports, known at design

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

See [TPS\_MANI\_01263] and [constr\_1702].

*Task Definition* **Map Diagnostic Service Data Identifier to Port(s)**

SWC service dependencies.

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

*Task Definition* **Map Diagnostic Storage Condition to Port(s)**

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

<span id="page-97-2"></span>**3.6.1.13 Map Diagnostic Upload/Download to Port(s)**

Design::Diagnostic Mapping::Tasks

*Task Definition* **Map Diagnostic Upload/Download to Port(s)**

*Relation Type Related Element Mult. Note*

Dependency.

[Platform](#page-109-2)

Consumes [Software Component](#page-109-2)

<span id="page-97-1"></span>**3.6.1.12 Map Diagnostic Storage Condition to Port(s)**

Design::Diagnostic Mapping::Tasks

*Brief Description* Mapping of a diagnostic storage condition to one or many service ports

See [TPS\_MANI\_01051] and [constr\_1503]

Consumes [Software Component](#page-109-2)

[Platform](#page-109-2)

Diagnostic Mapping

Diagnostic Storage Condition

0..\*

«aggregation»

0..\*

«aggregation»

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

4

**Table 3.49: Map Diagnostic Upload/Download to Port(s)**

Diagnostic Machine Extract

<span id="page-98-2"></span>Diagnostic Operation Cycle Diagnostic Enable Condition

0..\*

«aggregation»

Produces [Diagnostic Mapping](#page-100-3) 1 One diagnostic upload/download to port mapping

Diagnostic Extract

0..\*

«aggregation»

«aggregation»

**Figure 3.1: Structure of the Diagnostic Machine Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

0..\*

5

99 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Design::Diagnostic Mapping::Work Products

*Description* This deliverable contains diagnostic information of a Machine.

*Relation Type Related Element Mult. Note*

time.

*Task Definition* **Map Diagnostic Upload/Download to Port(s)**

[Description for Adaptive](#page-109-2)

Consumes [Software Component](#page-109-2)

<span id="page-98-0"></span>**3.6.2 Work Products**

DID

0..\*

<span id="page-98-1"></span>**3.6.2.1 Diagnostic Machine Extract**

*Deliverable* **Diagnostic Machine Extract**

*Kind* AUTOSAR XML Extends Diagnostic Extract

Aggregates [Diagnostic Enable](#page-100-4)

*Brief Description* Diagnostic information of a Machine

Aggregates [DID](#page-99-1) 0..\*

[Condition](#page-100-4)

Diagnostic Event

«aggregation»

0..\*

[Platform](#page-109-2)

1 All diagnostic information available at design time

1 All available diagnostic information at the design time

1 All available diagnostic information at the design time

1 All diagnostic information available at design time

1 All diagnostic information available at design time

1 All diagnostic information available at design time

1 All diagnostic information available at design time

1 All diagnostic information available at design time

1 All diagnostic information available at design time

0..1 Diagnostic extract for a Machine

0..1 Diagnostic extract for a Machine

Data Identified according to ISO 14229-1[1]. This 16 bit value uniquely defines one ore more data

elements (parameters) that can are used in diagnostics to read, write or control data.

5

100 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 All available diagnostic information at the design time

1 All available diagnostic information at the design time

4

0..\*

Consumed by [Design Diagnostic Mapping](#page-42-0) 1 All available diagnostic information at the design time

Consumed by [Map Diagnostic Data](#page-93-2) 1 All available diagnostic information at the design time

*Deliverable* **Diagnostic Machine Extract**

Aggregates [Diagnostic Storage](#page-102-5)

Consumed by [Map Diagnostic Clear](#page-93-3)

Consumed by [Map Diagnostic Enable](#page-94-2)

Consumed by [Map Diagnostic Event to](#page-94-3) [Port\(s\)](#page-94-3)

Consumed by [Map Diagnostic Generic UD](#page-95-3)

Consumed by [Map Diagnostic Indicator to](#page-95-4) [Port\(s\)](#page-95-4)

Consumed by [Map Diagnostic Memory](#page-95-5)

Consumed by [Map Diagnostic Operation](#page-96-2)

Consumed by [Map Diagnostic Security](#page-96-3)

Consumed by [Map Diagnostic Service](#page-97-3)

Consumed by [Map Diagnostic Storage](#page-97-4)

Consumed by [Collect belonging \(software\)](#page-128-3)

[Clusters](#page-128-3)

Consumed by [Map Diagnostic](#page-97-5)

Consumed by [Identify necessary](#page-127-5)

<span id="page-99-0"></span>**3.6.2.2 DID**

*Brief Description*

*Artifact* **DID**

Aggregates [Diagnostic Event](#page-100-5) 0..\* Aggregates [Diagnostic Mapping](#page-100-3) 0..\* Aggregates [Diagnostic Operation Cycle](#page-101-1) 0..\*

[Condition](#page-102-5)

[Condition to Port\(s\)](#page-93-3)

[Condition to Port\(s\)](#page-94-2)

[S Service Handler to Port\(s\)](#page-95-3)

[Destination to Port\(s\)](#page-95-5)

[Data Identifier to Port\(s\)](#page-97-3)

[Upload/Download to Port\(s\)](#page-97-5)

Consumed by [Create Software Package](#page-70-0) 0..1 Diagnostic extract for a Machine

Consumed by [Set Up Initial Machine](#page-64-1) 0..1 Diagnostic extract for a Machine

<span id="page-99-1"></span>Design::Diagnostic Mapping::Work Products

*Description* This represents the definition of a diagnostic data identifier.

**Table 3.50: Diagnostic Machine Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

[artifacts of Sub Software](#page-128-3)

[\(software\) artifacts](#page-127-5)

[Condition to Port\(s\)](#page-97-4)

[Cycle to Port\(s\)](#page-96-2)

[Level to Port\(s\)](#page-96-3)

4

<span id="page-100-4"></span>**Table 3.51: DID**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-100-5"></span>**Table 3.52: Diagnostic Enable Condition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-100-3"></span>**Table 3.53: Diagnostic Event**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This represents the mapping of information related to the diagnostic protocol content and the application software. In detail, it contains the results of the following tasks:

5

101 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

A diagnostic event uniquely identifies a fault path of the system. An application monitors the system

5

Design::Diagnostic Mapping::Work Products

Design::Diagnostic Mapping::Work Products

Design::Diagnostic Mapping::Work Products

• DiagnosticServiceDataMapping • DiagnosticServiceSwMapping • DiagnosticEventPortMapping

*Description* Represents the definition of a diagnostic enable condition.

*Relation Type Related Element Mult. Note*

*Description* Represents the definition of a diagnostic event.

*Relation Type Related Element Mult. Note*

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

and reports events to the DM.

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

<span id="page-100-1"></span>**3.6.2.4 Diagnostic Event**

*Artifact* **Diagnostic Event**

<span id="page-100-2"></span>**3.6.2.5 Diagnostic Mapping**

*Artifact* **Diagnostic Mapping**

*Brief Description* Diagnostic Mappings

*Artifact* **DID**

*Brief Description*

*Brief Description*

*Kind*

*Kind*

*Relation Type Related Element Mult. Note*

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

<span id="page-100-0"></span>**3.6.2.3 Diagnostic Enable Condition**

*Artifact* **Diagnostic Enable Condition**

*Kind*

4

• DiagnosticOperationCyclePortMapping • DiagnosticEnableConditionPortMapping • DiagnosticStorageConditionPortMapping

Produced by [Map Diagnostic Data](#page-93-2) 1 One diagnostic data mapping

4

1 One diagnostic clear condition to port mapping

1 One diagnostic EnableConditionToPorts mapping

1 One diagnostic generic UDS service handler to port

1 One diagnostic memory destination to port mapping

1 One diagnostic service data identifier to port mapping

1 One diagnostic storage condition to port mapping

1 One diagnostic upload/download to port mapping

the corresponding ProcessDesigns

corresponding ProcessDesigns

ProcessDesigns

1..\* fully: The linkage between the diagnostic mappings and

the linkage between the mappings and the

1..\* The diagnostic mapping for a Machine, except the

linkage between the mappings and the corresponding

1 One diagnostic OperationCycleToPorts mapping

1 One diagnostic security level to port mapping

1 One diagnostic EventToPort mapping

mapping

1

Produced by [Design Diagnostic Mapping](#page-42-0) 1..\* partially: The diagnostic mapping for a Machine, except

**Table 3.54: Diagnostic Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

<span id="page-101-1"></span>5

102 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Design::Diagnostic Mapping::Work Products

*Artifact* **Diagnostic Mapping**

*Kind* AUTOSAR XML

Produced by [Map Diagnostic Clear](#page-93-3)

Produced by [Map Diagnostic Enable](#page-94-2)

Produced by [Map Diagnostic Event to](#page-94-3) [Port\(s\)](#page-94-3)

Produced by [Map Diagnostic Generic UD](#page-95-3)

Produced by [Map Diagnostic Indicator to](#page-95-4) [Port\(s\)](#page-95-4)

Produced by [Map Diagnostic Memory](#page-95-5)

Produced by [Map Diagnostic Operation](#page-96-2)

Produced by [Map Diagnostic Security](#page-96-3)

Produced by [Map Diagnostic Service](#page-97-3)

Produced by [Map Diagnostic Storage](#page-97-4)

Produced by [Map Diagnostic](#page-97-5)

Produced by [Associate Diagnostic](#page-92-6)

Consumed by [Associate Diagnostic](#page-92-6)

[Design](#page-92-6)

[Design](#page-92-6)

<span id="page-101-0"></span>**3.6.2.6 Diagnostic Operation Cycle**

*Artifact* **Diagnostic Operation Cycle**

*Brief Description*

*Relation Type Related Element Mult. Note*

[Condition to Port\(s\)](#page-93-3)

[Condition to Port\(s\)](#page-94-2)

[S Service Handler to Port\(s\)](#page-95-3)

[Destination to Port\(s\)](#page-95-5)

[Data Identifier to Port\(s\)](#page-97-3)

[Upload/Download to Port\(s\)](#page-97-5)

[Condition to Port\(s\)](#page-97-4)

[Mapping with Process](#page-92-6)

[Mapping with Process](#page-92-6)

[Cycle to Port\(s\)](#page-96-2)

[Level to Port\(s\)](#page-96-3)

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

4

<span id="page-102-5"></span>**Table 3.55: Diagnostic Operation Cycle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

**Table 3.56: Diagnostic Storage Condition**

This chapter contains the definition of work products and tasks used for the develop-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* Header files are generated based on service interfaces. Therefore, the header files are generated

5

103 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

regardless of the usage of services by a specific software component. For each service interface one proxy header file and one skeleton header file is generated. The generation contains the header files for the implementation of the software component as well as the service proxies and skeletons,

<span id="page-102-4"></span>1..\* For all service interfaces header files are generated.

*Brief Description* Generate header files for service interfaces with proxies and skeletons

An operation cycle is the execution of monitor within an application, from a start point to a defined

*Description* Represents a definition of an operation cycle that is base of the event qualifying and for DEM

*Artifact* **Diagnostic Operation Cycle**

*Kind*

*Brief Description*

<span id="page-102-2"></span>**3.7.1 Tasks**

*Kind*

scheduling.

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

<span id="page-102-0"></span>**3.6.2.7 Diagnostic Storage Condition**

*Artifact* **Diagnostic Storage Condition**

end point inside the application run.

Design::Diagnostic Mapping::Work Products

*Description* Represents the definition of a diagnostic storage condition.

<span id="page-102-3"></span>**3.7.1.1 Generate Header Files for Service Interfaces**

which need to be implemented. *Relation Type Related Element Mult. Note*

*Task Definition* **Generate Header Files for Service Interfaces**

Application::Tasks

[Description](#page-83-1)

*Relation Type Related Element Mult. Note*

Aggregated by [Diagnostic Machine Extract](#page-98-2) 0..\*

<span id="page-102-1"></span>**3.7 Adaptive Software**

ment of Adaptive Software.

Consumes [Service Interface](#page-83-1)

*Relation Type Related Element Mult. Note*

1..\* One proxy header file and one skeleton header file per

components will probably be performed by an Application Software Designer of a Tier 2 company

1..\* All service interfaces that shall be implemented by the

<span id="page-103-3"></span>1 Software component model with the ports that implement service interfaces

1..\* Proxy and skeleton header files are the basis for implementing the software component

1..\* The software component model as input for the implementation of the software component.

1 The source code of the software component

<span id="page-103-2"></span>service interface are generated.

4

**Table 3.57: Generate Header Files for Service Interfaces**

*Task Definition* **Generate Header Files for Service Interfaces**

<span id="page-103-0"></span>**3.7.1.2 Design Software Component for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* A software component is defined with its ports. Each port implements a service interface. If a

Performed by [Tier 2](#page-76-1) 1 Application Software Designer: The design of software

**Table 3.58: Design Software Component for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* In this task, the core functionality of the software component is implemented. This can be done

**Table 3.59: Implement Software Component Functionality**

104 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

software component requires a service interface, an RPort is used. If it provides a service interface,

software component

independently of the main function of the executable, where the scheduling local to the executable is

an PPort is used. A hierarchy of software components is described by a composition.

*Brief Description* Design a software component with ports that implement service interfaces.

*Task Definition* **Design Software Component for Adaptive Platform**

Application::Tasks

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

*Task Definition* **Implement Software Component Functionality**

*Relation Type Related Element Mult. Note*

[Description for Adaptive](#page-109-2)

Application::Tasks

described.

[Interfaces](#page-106-5)

[Platform](#page-109-2)

[Source Code](#page-111-4)

Consumes [Header Files for Service](#page-106-5)

Consumes [Software Component](#page-109-2)

Produces [Software Component](#page-111-4)

<span id="page-103-1"></span>**3.7.1.3 Implement Software Component Functionality**

*Brief Description* Implement the core functionality of the software component.

[Description](#page-83-1)

[Platform](#page-109-2)

Produces [Header Files for Service](#page-106-5)

Consumes [Service Interface](#page-83-1)

Produces [Software Component](#page-109-2)

[Interfaces](#page-106-5)

1 Source code of the software component for compilation

0..\* Library header files needed for compiling the software

1..\* Scheduling and communication of several software components within one executable is defined

1 Object code of the software component after compilation

1..\* Used header files of the software component for

<span id="page-104-0"></span>**3.7.1.4 Compile Software Component**

*Task Definition* **Compile Software Component**

Consumes [Software Component](#page-111-4)

Produces [Software Component](#page-110-1)

<span id="page-104-1"></span>**3.7.1.5 Develop Main Function**

Consumes [Software Component](#page-111-4)

*Task Definition* **Develop Main Function**

Consumes [Header Files for Service](#page-106-5)

Consumes [Middleware Library Header](#page-114-4) [Files](#page-114-4)

<span id="page-104-5"></span>Application::Tasks

the application developer.

*Relation Type Related Element Mult. Note*

[Source Code](#page-111-4)

[Interfaces](#page-106-5)

[Object Code](#page-110-1)

Application::Tasks *Brief Description* Develop the main function for one executable.

*Relation Type Related Element Mult. Note*

<span id="page-104-2"></span>**3.7.1.6 Configure Serialization for Adaptive Platform**

*Brief Description* Define serialization properties for the Adaptive Platform

and endianness needs to be defined.

*Task Definition* **Configure Serialization for Adaptive Platform**

Application::Tasks

[Source Code](#page-111-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* Compile the software component together with the header files for service interfaces.

developer has delivered the source code directly to the integrator.

Consumes [Build Chain Configuration](#page-106-4) 1 Settings used for compiling the software component

<span id="page-104-3"></span>**Table 3.60: Compile Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* For one executable, which can contain several software components, one main function is

**Table 3.61: Develop Main Function**

the software components inside the executable.

Produces [Main Function](#page-108-3) 1 One main function per executable

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* Define the properties of the serialization, i.e. how the data in the service interfaces shall be

<span id="page-104-4"></span>5

105 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

This task can be performed by the application developer in case software component object code shall be delivered. In this case, the used compiler and compiler settings need to be agreed on between application developer and integrator. This Build Chain Configuration is given beforehand to

compilation

components

developed. The main function defines the control flow of the executable including the scheduling of

serialized for the transport on SOME/IP. The alignment, session handling, size of length indicator

On the other hand, this task can be performed by the integrator. In this case, the application

*Brief Description* Compile the software component in order to produce object code.

0..1 Optional if you only configure default values for the

1..\* Service interfaces that are implemented by the software components are needed for generating the serialization

<span id="page-105-2"></span>serialization

serialization code.

<span id="page-105-3"></span>code

service-oriented communication, are implemented. The implementation is based on the serialization

implemented

as source code

proxies and skeletons

1..\* Header files contain proxies and skeletons to be

1..\* Implementation of service proxies and skeletons given

4

**Table 3.62: Configure Serialization for Adaptive Platform**

Consumes [Serialization Configuration](#page-108-4) 1..\* Configuration settings are the basis for generating the

Produces [Serialization Source Code](#page-109-3) 1 Source code for the serialization can be generated **Table 3.63: Generate Serialization Code for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* Service proxies and skeletons for an Adaptive Platform, i.e. the method calls that are used for

Consumes [Serialization Configuration](#page-108-4) 1..\* Serialization of data is needed for implementing service

**Table 3.64: Implement Service Proxies and Skeletons**

106 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Produces [Serialization Configuration](#page-108-4) 1..\* Serialization properties for the service interfaces

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Task Definition* **Configure Serialization for Adaptive Platform** *Relation Type Related Element Mult. Note*

<span id="page-105-0"></span>**3.7.1.7 Generate Serialization Code for Adaptive Platform**

*Description* Generate the serialization code based on the configuration settings.

*Task Definition* **Generate Serialization Code for Adaptive Platform**

Application::Tasks *Brief Description* Generate serialization code for service interfaces.

[Description](#page-83-1)

*Relation Type Related Element Mult. Note*

<span id="page-105-1"></span>**3.7.1.8 Implement Service Proxies and Skeletons**

*Brief Description* Implement service proxies and skeletons for an Adaptive Platform

*Task Definition* **Implement Service Proxies and Skeletons**

Application::Tasks

Consumes [Header Files for Service](#page-106-5)

Produces [Implemented Proxies and](#page-108-5) [Skeletons](#page-108-5)

[Interfaces](#page-106-5)

settings for the platform. *Relation Type Related Element Mult. Note*

[Description](#page-83-1)

Consumes [Service Interface](#page-83-1)

Consumes [Service Interface](#page-83-1)

0..\* Source code of service proxies and skeletons

0..\* Software component to be linked together to one

1 Settings used for compiling the software component

executable

executable

<span id="page-106-0"></span>**3.7.1.9 Build (Adaptive) Executable**

*Task Definition* **Build (Adaptive) Executable**

Consumes [Implemented Proxies and](#page-108-5) [Skeletons](#page-108-5)

Consumes [Software Component](#page-110-1)

<span id="page-106-2"></span>**3.7.2.1 Build Chain Configuration**

*Deliverable* **Build Chain Configuration**

<span id="page-106-4"></span>Application::Work Products

*Relation Type Related Element Mult. Note*

[Component](#page-104-5)

<span id="page-106-3"></span>**3.7.2.2 Header Files for Service Interfaces**

Application::Work Products *Brief Description* Header files generated for service interfaces

*Deliverable* **Header Files for Service Interfaces**

*Brief Description* Used compiler and compiler settings for building the executable

platform implementation specific.

<span id="page-106-1"></span>**3.7.2 Work Products**

*Kind* Text

Consumed by [Compile Software](#page-104-5)

[Object Code](#page-110-1)

<span id="page-106-6"></span>Application::Tasks

*Relation Type Related Element Mult. Note*

*Brief Description* Build executable based on one or more software components.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Consumes [Build Chain Configuration](#page-106-4) 1 Settings for the compiler and linker Consumes [Main Function](#page-108-3) 1 One main function per executable Consumes [Serialization Source Code](#page-109-3) 0..1 Serialization for the executable

Consumes [Middleware Libraries](#page-114-6) 0..\* Libraries needed to build the executable Consumes [Platform Object Code](#page-117-3) 0..\* Platform modules to be linked together to one

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 1 Settings for the compiler and linker

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Consumed by [Integrate Software](#page-49-2) 1 Needed for linking all artifacts

Produces [\(Adaptive\) Executable](#page-107-1) 1 One executable is built

*Description* The software components are linked together with the serialization code and necessary middleware libraries. Together with the main function, the executable is build.

**Table 3.65: Build (Adaptive) Executable**

*Description* The Build Chain Configuration contains the used compiler and compiler settings. These settings are

**Table 3.66: Build Chain Configuration**

<span id="page-106-5"></span>5

107 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

4

• skeleton header files for method calls and event publishing

Consumed by [Integrate Software](#page-49-2) 0..\* Proxies and skeletons to be implemented

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* The executable can contain an arbitrary hierarchy of software components. The software components contain the functionality of the executable.

Executables can be of category application-level or platform-level.

Produced by [Integrate Software](#page-49-2) 1 Software is integrated into one executable Consumed by [Create Execution Manifest](#page-58-3) 1 One executable can be instantiated several times

<span id="page-107-1"></span>**Table 3.67: Header Files for Service Interfaces**

The header files are the basis for implementing the functionality of a software component.

compilation

implemented

• proxy header files for service discovery and method invocation as well as event subscription

1..\* One proxy header file and one skeleton header file per

service interface are generated.

0..\* Executables of deployed processes

0..\* Executables of deployed processes

to be able to upload other software.

Applications that should run on a initially configured machine. Beside the OS, at least the UCM and connected Platform modules (e.g., a diagnostic communication manager) need to be installed in order

1..\* Used header files of the software component for

1..\* Header files contain proxies and skeletons to be

1..\* Proxy and skeleton header files are the basis for implementing the software component

*Deliverable* **Header Files for Service Interfaces**

*Kind* Source Code

Consumed by [Compile Software](#page-104-5)

Consumed by [Implement Software](#page-103-3)

<span id="page-107-0"></span>**3.7.2.3 (Adaptive) Executable**

*Kind* Executable

*Deliverable* **(Adaptive) Executable**

Consumed by [Collect belonging \(software\)](#page-128-3)

Consumed by [Identify necessary](#page-127-5)

[Clusters](#page-128-3)

Produced by [Generate Header Files for](#page-102-4)

Consumed by [Implement Service Proxies](#page-105-3)

*Description* The generated header files of service interfaces consist of

and reception

*Relation Type Related Element Mult. Note*

[Component Functionality](#page-103-3)

Application::Work Products *Brief Description* Executable containing one or more software components

*Relation Type Related Element Mult. Note*

[artifacts of Sub Software](#page-128-3)

[\(software\) artifacts](#page-127-5)

Produced by [Build \(Adaptive\) Executable](#page-106-6) 1 One executable is built

Consumed by [Define Process](#page-118-6) 1 Executable to be instantiated

Consumed by [Create Software Package](#page-70-0) 0..\* Executables of deployed processes

Consumed by [Set Up Initial Machine](#page-64-1) 0..\* Executables of those Platform modules and Adaptive

**Table 3.68: (Adaptive) Executable**

108 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Service Interfaces](#page-102-4)

[Component](#page-104-5)

[and Skeletons](#page-105-3)

<span id="page-108-5"></span>1..\* Implementation of service proxies and skeletons given

1 One main function per executable is produced

1..\* Serialization properties for the service interfaces

serialization code.

1..\* Configuration settings are the basis for generating the

1 Main function for platform-level executable

as source code

<span id="page-108-0"></span>**3.7.2.4 Implemented Service Proxies and Skeletons**

Application::Work Products

*Relation Type Related Element Mult. Note*

<span id="page-108-3"></span>Application::Work Products

*Relation Type Related Element Mult. Note*

[Application Software](#page-44-3)

[Platform-level Software](#page-47-4)

*Description* Implemented source code for the service proxies and skeletons.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 0..\* Source code of service proxies and skeletons

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Produced by [Develop Main Function](#page-104-3) 1 One main function per executable Consumed by [Build \(Adaptive\) Executable](#page-106-6) 1 One main function per executable Consumed by [Integrate Software](#page-49-2) 1 One main function per executable

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

the length of length fields that is put in front of an array.

<span id="page-108-2"></span>**3.7.2.6 Serialization Configuration for Adaptive Platform**

*Brief Description* Configuration of serialization of the data in the service interface

Application::Work Products

*Relation Type Related Element Mult. Note*

[Code for Adaptive Platform](#page-105-2)

[Adaptive Platform](#page-104-4)

*Description* This artifact is the main function for one executable. It contains the control flow of the executable including the scheduling of the software components inside the executable.

<span id="page-108-4"></span>**Table 3.70: Main Function**

*Description* Settings necessary for the serialization of the data in the service interfaces. For SOME/IP, this is e.g.

5

109 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.69: Implemented Proxies and Skeletons**

*Artifact* **Implemented Proxies and Skeletons**

*Kind* Source Code

<span id="page-108-1"></span>**3.7.2.5 Main Function**

*Deliverable* **Main Function**

*Kind* Source Code

Produced by [Develop Adaptive](#page-44-3)

Produced by [Develop Adaptive](#page-47-4)

*Deliverable* **Serialization Configuration**

*Kind* AUTOSAR XML

Produced by [Configure Serialization for](#page-104-4)

Consumed by [Generate Serialization](#page-105-2)

Produced by [Implement Service Proxies](#page-105-3)

*Brief Description* Main function of an executable

*Brief Description* Implemented service proxies and skeletons

[and Skeletons](#page-105-3)

<span id="page-109-3"></span>1..\* Serialization of data is needed for implementing service

<span id="page-109-2"></span>1 Source code for the serialization can be generated

1 Software component model with the ports that implement service interfaces

1..\* Output of component model for the software

1 Used to map the service instances to ports of a software

1 In case the service instances are mapped to ports of a

1..\* The software component model as input for the implementation of the software component.

1..\* Description of software component for the Adaptive

Platform with all its ports, available at design time.

Platform with all their (service) ports, known at design

Platform with all its ports, available at design time.

proxies and skeletons

4

**Table 3.71: Serialization Configuration**

**Table 3.72: Serialization Source Code**

*Description* Description of a software component for the Adaptive Platform with all its ports. A RPort is used, if

Consumed by [Design Diagnostic Mapping](#page-42-0) 1..\* Description of a software component for the Adaptive

Consumed by [Map Diagnostic Data](#page-93-2) 1..\* Description of a software component for the Adaptive

5

110 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

the software component requires a service interface. A PPort is used, if the software component

components

component

time.

software component

provides a service interface. A software component can also be of type composition.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 0..1 Serialization for the executable

<span id="page-109-1"></span>**3.7.2.8 Software Component Description for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Deliverable* **Software Component Description for Adaptive Platform**

*Brief Description* Description of a software component for the Adaptive Platform

Application::Work Products

*Relation Type Related Element Mult. Note*

[Component for Adaptive](#page-103-2)

[Component Functionality](#page-103-3)

[Condition to Port\(s\)](#page-93-3)

[Application Software](#page-44-3)

[Service Instances](#page-61-1)

[Port Prototype](#page-123-3)

[Platform](#page-103-2)

*Deliverable* **Serialization Configuration** Consumed by [Implement Service Proxies](#page-105-3)

<span id="page-109-0"></span>**3.7.2.7 Serialization Source Code**

*Artifact* **Serialization Source Code**

*Brief Description* Serialization of data

Produced by [Generate Serialization](#page-105-2)

*Kind* Source Code

*Kind* AUTOSAR XML

Produced by [Design Software](#page-103-2)

Produced by [Develop Adaptive](#page-44-3)

Consumed by [Define and Configure](#page-61-1)

Consumed by [Implement Software](#page-103-3)

Consumed by [Map Diagnostic Clear](#page-93-3)

Consumed by [Map Service Instance to](#page-123-3)

[and Skeletons](#page-105-3)

Application::Work Products

*Description* Source code for serializing data with SOME/IP.

*Relation Type Related Element Mult. Note*

[Code for Adaptive Platform](#page-105-2)

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

1..\* Description of software component for the Adaptive

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

Platform with all their (service) ports, known at design

1 Object code of the software component after compilation

4

time.

time.

time.

time.

time.

time.

time.

time.

time.

<span id="page-110-1"></span>time.

application-level executables, their implementation is restricted to use the standardized ara API.

executable

0..\* Compiled software components

**Table 3.73: Software Component Description for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* Compiled software component source code. Since these software components belong to

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 0..\* Software component to be linked together to one

**Table 3.74: Software Component Object Code**

111 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumed by [Integrate Software](#page-49-2) 0..\* Object code for application-level executable

*Deliverable* **Software Component Description for Adaptive Platform**

[Condition to Port\(s\)](#page-94-2)

[S Service Handler to Port\(s\)](#page-95-3)

[Destination to Port\(s\)](#page-95-5)

[Cycle to Port\(s\)](#page-96-2)

[Level to Port\(s\)](#page-96-3)

[Data Identifier to Port\(s\)](#page-97-3)

[Upload/Download to Port\(s\)](#page-97-5)

Application::Work Products

*Relation Type Related Element Mult. Note*

[Application Software](#page-44-3)

[Condition to Port\(s\)](#page-97-4)

<span id="page-110-0"></span>**3.7.2.9 Software Component Object Code**

*Brief Description* Object code of one software component

[Component](#page-104-5)

*Deliverable* **Software Component Object Code**

Consumed by [Map Diagnostic Enable](#page-94-2)

Consumed by [Map Diagnostic Event to](#page-94-3) [Port\(s\)](#page-94-3)

Consumed by [Map Diagnostic Generic UD](#page-95-3)

Consumed by [Map Diagnostic Indicator to](#page-95-4) [Port\(s\)](#page-95-4)

Consumed by [Map Diagnostic Memory](#page-95-5)

Consumed by [Map Diagnostic Operation](#page-96-2)

Consumed by [Map Diagnostic Security](#page-96-3)

Consumed by [Map Diagnostic Service](#page-97-3)

Consumed by [Map Diagnostic Storage](#page-97-4)

Consumed by [Map Diagnostic](#page-97-5)

*Kind* Object Code

Produced by [Compile Software](#page-104-5)

Produced by [Develop Adaptive](#page-44-3)

<span id="page-111-0"></span>**3.7.2.10 Software Component Source Code**

Application::Work Products

*Relation Type Related Element Mult. Note*

[Component Functionality](#page-103-3)

[Application Software](#page-44-3)

[Component](#page-104-5)

*Brief Description* Source code of the core functionality of a software component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive

*Description* This deliverable contains the source code of the core functionality of a software component. The deliverable includes documentation of the software component.

the build of the executable, the source code will be delivered directly.

Consumed by [Develop Main Function](#page-104-3) 1..\* Scheduling and communication of several software

**Table 3.75: Software Component Source Code**

This chapter contains the definition of work products and tasks, which are used for the

*Description* Define a particular ECU's resources by describing Hardware Elements, pins, connections.The HW

connections between HW PinGroups, connections between HW Pins. 5

112 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-111-5"></span>Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements,

Consumed by [Integrate Software](#page-49-2) 0..\* Source code for application-level executable

In case the integrator is completely responsible for the compilation of the software components and

<span id="page-111-4"></span>1 The source code of the software component

1 Source code of the software component for compilation

components within one executable is defined

0..\* Software components as source code

*Deliverable* **Software Component Source Code**

*Kind* Source Code

Produced by [Implement Software](#page-103-3)

Produced by [Develop Adaptive](#page-44-3)

Consumed by [Compile Software](#page-104-5)

<span id="page-111-1"></span>**3.8 Platform and Machine**

<span id="page-111-2"></span>**3.8.1 Tasks**

definition and configuration of a machine.

<span id="page-111-3"></span>**3.8.1.1 Define ECU Resource Description**

*Brief Description* Define a particular ECU's resources.

*Task Definition* **Define ECU Description**

The reference to the performing role is given in [\[1\]](#page-10-0).

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

4

**Table 3.76: Define ECU Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

Produces [Machine Manifest](#page-116-2) 0..1 Available hardware resources of machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

control groups of functionally coherent Application processes.

Produces [Function Groups](#page-118-7) 0..1 Function groups defined for the Machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

Produces [Per State Timeouts](#page-118-5) 0..1 PerState Timeouts defined for a Machine

**Table 3.79: Define State Timeouts**

113 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Define timeouts for function group states in terms of enter / exit timeouts.

Consumes [Function Groups](#page-118-7) 1 Function Groups of a Machine

Consumes [ECU Resources Description](#page-115-1) 1 Definition of available HW resources for the Machine

<span id="page-112-3"></span>**Table 3.77: Describe Available HW Resources**

*Description* Define function group states of the Machine. Function groups with function group states individually

<span id="page-112-4"></span>**Table 3.78: Define Function Groups**

<span id="page-112-5"></span>based on the description of the ECU

*Description* Optional step for describing available hardware resources for the Machine.

*Task Definition* **Define ECU Description**

*Relation Type Related Element Mult. Note*

Produces [ECU Resources Description](#page-115-1) 1..\* Decription of the ECU

Performed by System Engineer 1

<span id="page-112-0"></span>**3.8.1.2 Describe Available HW Resources**

Configuration::Tasks

*Relation Type Related Element Mult. Note*

Configuration::Tasks *Brief Description* Define Function groups of the Machine

*Relation Type Related Element Mult. Note*

Configuration::Tasks *Brief Description* Define timeouts for function group states

*Relation Type Related Element Mult. Note*

*Brief Description* Description of available hardware resources for the machine

*Task Definition* **Describe Available HW Resources**

<span id="page-112-1"></span>**3.8.1.3 Define Function Groups**

*Task Definition* **Define Function Groups**

<span id="page-112-2"></span>**3.8.1.4 Define State Timeouts**

*Task Definition* **Define State Timeouts**

<span id="page-113-7"></span><span id="page-113-4"></span>1 Mapping of exactly one Process to exactly one Machine

service discovery network exchange of a Machine

<span id="page-113-0"></span>**3.8.1.5 Map Process To Machine**

*Task Definition* **Map Process To Machine**

Produces [Process to Machine](#page-117-5)

Consumes [Operating System for](#page-117-4)

[Mapping](#page-117-5)

<span id="page-113-1"></span>**3.8.1.6 Configure OS for Adaptive Platform**

Configuration::Tasks

*Relation Type Related Element Mult. Note*

[Adaptive Platform](#page-117-4)

<span id="page-113-2"></span>**3.8.1.7 Configure Log and Trace module**

Configuration::Tasks

*Relation Type Related Element Mult. Note*

<span id="page-113-5"></span>Configuration::Tasks

*Task Definition* **Configure Log and Trace module**

*Brief Description* Configure the Log and Trace module

<span id="page-113-3"></span>**3.8.1.8 Configure DoIP**

*Task Definition* **Configure DoIP**

*Brief Description* Configure DoIP

*Brief Description* Configuration of the platform and the platform modules

*Task Definition* **Configure OS for Adaptive Platform**

Configuration::Tasks *Brief Description* Map processes to a particular Machine *Description* Map processes to a particular Machine.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

Consumes [Process](#page-121-3) 1 Description of a dedicated Process

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

*Description* Define the Machine-specific configuration settings for the Log and Trace functional cluster.

Produces [Machine Manifest](#page-116-2) 1 Configuration of the Log and Trace module

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

Consumes [Machine Design](#page-92-5) 0..1 Configuration settings of the network connections and

**Table 3.82: Configure Log and Trace module**

5

114 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Produces [Machine Manifest](#page-116-2) 0..1 Configuration settings of OS

**Table 3.80: Map Process To Machine**

*Description* Configure the operating system, e.g. the resource groups and the timer granularity can be defined.

**Table 3.81: Configure OS for Adaptive Platform**

<span id="page-113-6"></span>1 OS to be configured

service discovery network exchange of a Machine

service discovery network exchange of a Machine

<span id="page-114-4"></span>0..\* Library header files needed for compiling the software

0..\* Library header files needed for compiling the adaptive

components

platform-level software

4

Consumes [Machine Design](#page-92-5) 0..1 Configuration settings of the network connections and

<span id="page-114-5"></span>**Table 3.83: Configure DoIP**

Consumes [Machine Design](#page-92-5) 0..1 Configuration settings of the network connections and

**Table 3.84: Configure NM module**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work

**Table 3.85: Middleware Library Header Files**

<span id="page-114-6"></span>5

115 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work

*Brief Description* Middleware libraries that are needed in order to build the executable

*Description* Header files of middleware libraries, which are needed for application development.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

*Task Definition* **Configure DoIP**

<span id="page-114-0"></span>**3.8.1.9 Configure NM module**

*Task Definition* **Configure NM module**

*Brief Description* Configure the NM module

<span id="page-114-1"></span>**3.8.2 Work Products**

*Kind* Source Code

Consumed by [Compile Software](#page-104-5)

Consumed by [Develop Adaptive](#page-47-4)

<span id="page-114-3"></span>**3.8.2.2 Middleware Libraries**

*Artifact* **Middleware Libraries**

Products

*Description* Define the Machine-specific configuration settings for DoIP.

Produces [Machine Manifest](#page-116-2) 0..1 Configuration of DoIP

*Description* Define the Machine-specific configuration settings for the NM module.

Produces [Machine Manifest](#page-116-2) 0..1 Configuration of the NM module

*Relation Type Related Element Mult. Note*

Configuration::Tasks

*Relation Type Related Element Mult. Note*

<span id="page-114-2"></span>**3.8.2.1 Middleware Library Header Files**

*Artifact* **Middleware Library Header Files**

Products *Brief Description* Header files of middleware libraries

[Component](#page-104-5)

*Relation Type Related Element Mult. Note*

[Platform-level Software](#page-47-4)

4

<span id="page-115-1"></span>**Table 3.86: Middleware Libraries**

*Description* Object code of middleware libraries. These are linked together with other object code in order to

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 0..\* Libraries needed to build the executable

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Description* Definition of the resources available on an ECU. It mainly contains a description of hardware

0..1

0..1

0..\*

0..\*

**Table 3.87: ECU Resources Description**

116 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumed by [Define machine](#page-55-0) 0..1 All resources which are available for the ECU

Consumed by Generate ECU Executable 0..1 may be used to set up build environment

Consumed by Implement a BSW Module 0..1 Meth.bindingTime = SystemDesignTime

elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

> 1 Definition of available HW resources for the Machine based on the description of the ECU

> > Meth.bindingTime = CompileTime

The references to other tasks and work products are given in [\[1\]](#page-10-0).

represented as a set of HwDescriptionEntity -s

Produced by [Define ECU Description](#page-111-5) 1..\* Decription of the ECU

*Artifact* **Middleware Libraries**

<span id="page-115-0"></span>**3.8.2.3 ECU Resources Description**

*Artifact* **ECU Resources Description**

*Kind* AUTOSAR XML

Consumed by [Describe Available HW](#page-112-5)

Consumed by Define ECU Abstraction

Consumed by Measure Component

Consumed by Define Complex Driver

Consumed by Define VFB Sensor or

Use meta model element

*Kind* Object Code

build an Executable.

*Relation Type Related Element Mult. Note*

*Brief Description* Definition of the resources available on an ECU.

*Relation Type Related Element Mult. Note*

Aggregated by Complete ECU Description 1

[Resources](#page-112-5)

Consumed by Define System Topology 1..\* Consumed by Define BSW Interfaces 0..1

Component

Consumed by Extend Topology 0..1

Resources

Consumed by Measure Resources 0..1

Component

Actuator Component

HwElement 1

<span id="page-116-0"></span>**3.8.2.4 Configured Machine on Adaptive ECU**

Configuration::Work Products

*Relation Type Related Element Mult. Note*

<span id="page-116-2"></span>Configuration::Work Products

instances or applications.

*Relation Type Related Element Mult. Note*

Produced by [Configure DoIP](#page-113-5) 0..1 Configuration of DoIP

Produced by [Configure NM module](#page-114-5) 0..1 Configuration of the NM module

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

*Description* This work product is a configured Adaptive Platform instance, i.e. a configured machine, where

Produced by [Set Up Initial Machine](#page-64-1) 1 Machine is configured and software can now be

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine

Aggregates [Function Groups](#page-118-7) 1 Function Groups configuration of a machine Aggregates [Per State Timeouts](#page-118-5) 1 PerState Timeouts configuration of a Machine

**Table 3.88: Configured Machine on Adaptive ECU**

*Description* Description of deployment content for the configuration of the machine, independent of any service

Produced by [Define machine](#page-55-0) 1 The machine manifest describes all the configuration

Consumed by [Create Execution Manifest](#page-58-3) 1 Instantiation is defined on one specific machine

Consumed by [Set Up Initial Machine](#page-64-1) 1 Containing all configuration settings for the Machine **Table 3.89: Machine Manifest**

117 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

software can be deployed on. The configuration settings are based on the Machine Manifest.

<span id="page-116-3"></span>deployed

1..\* All ProcessToMachineMappings of a Machine

1 Configuration of the Log and Trace module

0..1 Available hardware resources of machine

settings for one Machine

given in the Machine Manifest

1 The machine manifest describes all the configuration

1 Execution dependencies are defined per machine mode.

1 Startup configuration is defined per machine mode

settings for one Machine

0..1 Configuration settings of OS

*Deliverable* **Configured Machine on Adaptive ECU**

*Brief Description* Configured Adaptive Platform instance

*Kind* Custom

<span id="page-116-1"></span>**3.8.2.5 Machine Manifest**

*Deliverable* **Machine Manifest**

*Kind* AUTOSAR XML

Aggregates [Process to Machine](#page-117-5)

Produced by [Configure Log and Trace](#page-113-6) [module](#page-113-6)

Produced by [Configure OS for Adaptive](#page-113-7) [Platform](#page-113-7)

[Resources](#page-112-5)

[configuration](#page-56-0)

[Dependencies](#page-119-4)

[Configuration](#page-119-5)

Produced by [Describe Available HW](#page-112-5)

In/out [Finalize machine](#page-56-0)

Consumed by [Define Execution](#page-119-4)

Consumed by [Define Startup](#page-119-5)

[Mapping](#page-117-5)

*Brief Description* Configuration of the machine

<span id="page-117-0"></span>**3.8.2.6 Platform Object Code**

*Kind* Object Code

*Kind* Source Code

Consumed by [Finalize machine](#page-56-0)

*Brief Description*

*Kind*

Consumed by [Configure OS for Adaptive](#page-113-7) [Platform](#page-113-7)

[configuration](#page-56-0)

<span id="page-117-2"></span>**3.8.2.8 Process to Machine Mapping**

*Artifact* **Process to Machine Mapping**

Produced by [Develop Adaptive](#page-47-4)

*Deliverable* **Platform Object Code**

Products *Brief Description* Object code of platform-level software

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work

Consumed by [Build \(Adaptive\) Executable](#page-106-6) 0..\* Platform modules to be linked together to one

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work

*Description* The operating system for the Adaptive Platform is a platform module, which does not have an

**Table 3.91: Operating System for Adaptive Platform**

Platform::Deployment::Define and Configure Machine::Machine Configuration

Produced by [Map Process To Machine](#page-113-4) 1 Mapping of exactly one Process to exactly one Machine **Table 3.92: Process to Machine Mapping**

118 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

OS is the basis for configuring and setting up the machine.

Produced by [Select OS Distribution](#page-52-3) 1 Selected OS distribution

Consumed by [Set Up Initial Machine](#page-64-1) 1 OS to be installed on machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* A Process to Machine Mapping links exactly one Process to exactly one machine.

**Table 3.90: Platform Object Code**

Consumed by [Integrate Software](#page-49-2) 0..\* Object code for platform-level executable

is needed in order to build the executable.

*Relation Type Related Element Mult. Note*

[Platform-level Software](#page-47-4)

<span id="page-117-1"></span>**3.8.2.7 Operating System for Adaptive Platform**

*Deliverable* **Operating System for Adaptive Platform**

*Brief Description* Operating System for the Adaptive Platform

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

Products

*Description* This is the object code of platform modules. It might be based on standardized service interfaces, as

<span id="page-117-3"></span>e.g. for the Adaptive Diagnostic Manager, where part of the platform module has been implemented in terms of a software component. Alternatively, the implementation is not based on software components and hence pure platform object code (as e.g. Execution Management). A main function

<span id="page-117-4"></span>executable

Execution Manifest and therefore does not follow the workflow of platform-level applications. The

1 OS to be configured

<span id="page-117-5"></span>1 OS to be configured

1..\* Object code of platform module

<span id="page-118-0"></span>**3.8.2.9 Function Groups**

*Brief Description*

*Kind*

*Kind*

<span id="page-118-3"></span>**3.9.1 Tasks**

*Artifact* **Function Groups**

<span id="page-118-1"></span>**3.8.2.10 Per State Timeouts**

*Artifact* **Per State Timeouts**

*Brief Description* Define state timeouts

<span id="page-118-2"></span>**3.9 Execution Manifest**

creating the execution manifest.

<span id="page-118-4"></span>**3.9.1.1 Define Process**

*Task Definition* **Define Process**

<span id="page-118-6"></span>Manifest::Tasks

*Brief Description* Define a process as an instantiation of an executable

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This artifact contains the configuration of function groups of a machine.

Consumed by [Define State Timeouts](#page-112-4) 1 Function Groups of a Machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This artifact contains the configuration of timeouts for function group states.

Produced by [Define State Timeouts](#page-112-4) 0..1 PerState Timeouts defined for a Machine

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

different startup parameters) resulting in different processes.

Consumes [\(Adaptive\) Executable](#page-107-1) 1 Executable to be instantiated

*Description* Define the instantiation of executables. An executable can be instantiated several times (e.g. with

Produces [Process](#page-121-3) 1..\* Different instantiation of executables can result in

**Table 3.95: Define Process**

119 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

different processes.

Produced by [Define Function Groups](#page-112-3) 0..1 Function groups defined for the Machine

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

<span id="page-118-7"></span>Platform::Deployment::Define and Configure Machine::Machine Configuration

<span id="page-118-5"></span>**Table 3.93: Function Groups**

Platform::Deployment::Define and Configure Machine::Machine Configuration

**Table 3.94: Per State Timeouts**

This chapter contains the definition of work products and tasks, which are used for

<span id="page-119-0"></span>**3.9.1.2 Define Startup Configuration**

*Task Definition* **Define Startup Configuration**

Produces [Mode-dependent Startup](#page-121-5)

Manifest::Tasks *Brief Description* Define the startup configuration for one process

[Configuration](#page-121-5)

<span id="page-119-1"></span>**3.9.1.3 Define Execution Dependencies**

Manifest::Tasks

[Configuration](#page-121-5)

*Brief Description* Define execution dependencies to other processes

*Relation Type Related Element Mult. Note*

<span id="page-119-2"></span>**3.9.1.4 Associate Process with Process Design**

*Task Definition* **Associate Process with ProcessDesign**

Manifest::Tasks

ProcessDesign. *Relation Type Related Element Mult. Note*

*Task Definition* **Define Execution Dependencies**

Produces [Mode-dependent Startup](#page-121-5)

*Brief Description*

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

Consumes [Machine Manifest](#page-116-2) 1 Startup configuration is defined per machine mode

**Table 3.96: Define Startup Configuration**

Consumes [Process](#page-121-3) 1 Startup configuration to be defined for process

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

*Description* Define the execution dependencies for one process to other processes per machine mode.

Consumes [Machine Manifest](#page-116-2) 1 Execution dependencies are defined per machine mode. Consumes [Process](#page-121-3) 1 Execution dependencies defined for one process

**Table 3.97: Define Execution Dependencies**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

*Description* Establish a 1:1 relation between a actual process and its placeholder during the design phase

Consumes [Process](#page-121-3) 1..\* Process as input in order to link it to the respective

Consumes [Process Design](#page-121-4) 1..\* ProcessDesign as placeholder during design time for

**Table 3.98: Associate Process with ProcessDesign**

120 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Produces [Process](#page-121-3) 1..\* A Process references a respective ProcessDesign

ProcessDesign

the real Process

Referencing other processes means that they shall be launched before this process is started.

<span id="page-119-5"></span>given in the Machine Manifest

<span id="page-119-4"></span>1..\* Startup configuration of a process for each mode

<span id="page-119-3"></span>1..\* Execution dependencies of a process for each mode

*Description* Define the startup configuration for one process per machine mode.

<span id="page-120-1"></span>**3.9.2 Work Products**

<span id="page-120-2"></span>**3.9.2.1 Execution Manifest**

*Deliverable* **Execution Manifest**

*Kind* AUTOSAR XML

Aggregates [Mode-dependent Startup](#page-121-5)

Consumed by [Collect belonging \(software\)](#page-128-3)

Consumed by [Identify necessary](#page-127-5)

[Clusters](#page-128-3)

[Configuration](#page-121-5)

Execution Manifest

«nesting»

**Figure 3.2: Structure of Deliverable [Execution Manifest](#page-120-0)**

*Description* The execution manifest defines the process with all its properties. It is defined for a specific machine

Aggregates [Process](#page-121-3) 1 The process is defined via the Execution Manifest

Produced by [Create Execution Manifest](#page-58-3) 1..\* One execution manifest per instantiated executable

Consumed by [Set Up Initial Machine](#page-64-1) 0..\* All Execution Manifests needed to run the desired

**Table 3.99: Execution Manifest**

121 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumed by [Create Software Package](#page-70-0) 0..\* Several processes can be deployed

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

<span id="page-120-0"></span>Process

Manifest::Work Products *Brief Description* Definition of a process and all its properties

*Relation Type Related Element Mult. Note*

[artifacts of Sub Software](#page-128-3)

[\(software\) artifacts](#page-127-5)

1 «nesting»

> Mode-dependent Startup Configuration

by referencing its modes in the startup configuration. One execution manifest is defined per process.

0..\* For each process the startup configuration can be defined in the Execution Manifest

adaptive application (instances or Processes) on a

0..\* Several processes can be deployed

0..\* Several processes can be deployed

Machine

0..\*

<span id="page-121-0"></span>**3.9.2.2 Process**

*Artifact* **Process**

*Kind* AUTOSAR XML

Consumed by [Define Execution](#page-119-4)

Consumed by [Define Startup](#page-119-5)

Produced by [Associate Process with](#page-119-3)

Consumed by [Associate Process with](#page-119-3)

Consumed by [Finalize machine](#page-56-0)

<span id="page-121-1"></span>**3.9.2.3 Process Design**

*Artifact* **Process Design**

*Kind* AUTOSAR XML

Consumed by [Associate Diagnostic](#page-92-6)

Consumed by [Associate Process with](#page-119-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

*Description* The process is the top-level element of the Execution Manifest and references an executable. It is

Produced by [Define Process](#page-118-6) 1..\* Different instantiation of executables can result in

<span id="page-121-4"></span>**Table 3.100: Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* This element stands in as a proxy for a Process at the time when it does not exist, yet, i.e., at design

**Table 3.101: Process Design**

<span id="page-121-5"></span>5

122 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution

time, although the element Process is needed during runtime in order to distinguish different

the real Process

Design::Common Design Artifacts::Work Products

Consumed by [Map Process To Machine](#page-113-4) 1 Description of a dedicated Process

the unit of deployment on the AUTOSAR adaptive platform and refers to a POSIX process.

1..\* A Process references a respective ProcessDesign

1 Execution dependencies defined for one process

1 Startup configuration to be defined for process

1..\* Process as input in order to link it to the respective

1..\* All dedicated ProssesDesigns for a Machine

1..\* ProcessDesign as placeholder during design time for

0..\* Processes dedicated to run Executables on a Machine

different processes.

ProcessDesign

<span id="page-121-3"></span>Manifest::Work Products

*Relation Type Related Element Mult. Note*

[ProcessDesign](#page-119-3)

[Dependencies](#page-119-4)

[Configuration](#page-119-5)

[ProcessDesign](#page-119-3)

[configuration](#page-56-0)

*Brief Description* Proxy for a Process at design time

[Design](#page-92-6)

instances of Executables.

*Relation Type Related Element Mult. Note*

[Mapping with Process](#page-92-6)

<span id="page-121-2"></span>**3.9.2.4 Mode-dependent Startup Configuration**

Manifest::Work Products

*Artifact* **Mode-dependent Startup Configuration**

*Brief Description* Startup configuration of a process

[ProcessDesign](#page-119-3)

*Brief Description* Instantiation of an executable

1..\* Execution dependencies of a process for each mode

1..\* Startup configuration of a process for each mode

4

**Table 3.102: Mode-dependent Startup Configuration**

This chapter contains the definition of work products and tasks necessary for instanti-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Define the transport layer (e.g. SOME/IP or User Defined) and configure the binding of a service

interface to this transport layer. For all elements of the service interface, i.e., events, methods and

For SOME/IP, an identifier for the service interface is defined. This ID needs to be uniquely defined system-wide and is send as service ID in SOME/IP service discovery messages. In addition, message IDs and SOME/IP event groups for a logical grouping of events are defined. The IDs for messages and event groups need to be uniquely defined in the context of the enclosing Someip

The User Defined service interface deployment can e.g. be used machine local IPC communication.

transport layer

1 Deployment is configured for each service interface

1 Configuration of binding of a service interface to a

The responsibility of the configuration of service interface deployment lies with the system

**Table 3.103: Configure Service Interface Deployment**

123 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Startup configuration for one process and depending on the machine mode.

*Artifact* **Mode-dependent Startup Configuration**

[Dependencies](#page-119-4)

[Configuration](#page-119-5)

*Relation Type Related Element Mult. Note*

<span id="page-122-2"></span>**3.10.1.1 Configure Service Interface Deployment**

*Brief Description* Configure the binding of a Service Interface to a transport layer

fields, the deployment is configured.

*Task Definition* **Configure Service Interface Deployment**

<span id="page-122-3"></span>Manifest::Tasks

ServiceInterface.

*Relation Type Related Element Mult. Note*

[Deployment Configuration](#page-124-3)

responsible.

[Description](#page-83-1)

Consumes [Service Interface](#page-83-1)

Produces [Service Interface](#page-124-3)

*Kind* AUTOSAR XML

Produced by [Define Execution](#page-119-4)

Produced by [Define Startup](#page-119-5)

<span id="page-122-0"></span>**3.10 Service Instance**

ating the services.

<span id="page-122-1"></span>**3.10.1 Tasks**

<span id="page-123-0"></span>**3.10.1.2 Define and Configure Service Instance**

case a service is required.

*Relation Type Related Element Mult. Note*

[Deployment Configuration](#page-124-3)

[Configuration](#page-125-3)

Manifest::Tasks

GroupTimingConfig).

*Relation Type Related Element Mult. Note*

<span id="page-123-2"></span>**3.10.1.4 Map Service Instance to Port Prototype**

*Brief Description* Define mapping of service instance to a port prototype

*Task Definition* **Map Service Instance to Port Prototype**

Manifest::Tasks

[Configuration](#page-125-3)

*Brief Description* Define the timing for SOME/IP for the server and the client

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Define service instances. A service interface can be instantiated several times for different purposes

version needs to be defined. Also, required event groups can be specified. For offer criteria in SOME/IP, the provided service instance IDs need to defined.

**Table 3.104: Define and Configure Service Instance**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Define SOME/IP timing for the server (SomeipSdServerServiceInstanceConfig, SomeipSdServer

Produces [Service Instance Manifest](#page-126-1) 1 Timing for service instances contributes to Service

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Map service instance to a software component port using the ServiceInstanceToPortPrototype

5

124 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

instances on the network (e.g. SOME/IP service instances).

**Table 3.105: Define SOME/IP Timing**

This task is optional and only necessary if communication via SOME/IP is used.

EventTimingConfig) and the client (SomeipSdClientServiceInstanceConfig, SomeipSdClientEvent

<span id="page-123-3"></span>Instance Manifest

Mapping. This mapping is needed in order to ensure a unique relationship between all local service instances within the application (represented by software component ports) and the service

resulting in several service instances. There can be provided service instances (server) if the functionality of a service interface is provided, and there can be required service instances (client) in

Configure search criteria for required service instances and offer criteria for provided service

For search criteria in SOME/IP, the required service instance IDs and required service interface

1 Instances of service interfaces to be defined

1 Timing for service instances to be defined

<span id="page-123-4"></span>1..\* Service instances and their configuration defined

*Brief Description* Define the service instances and configure their search or offer criteria

The instance IDs need to be defined system-wide.

*Task Definition* **Define and Configure Service Instance**

<span id="page-123-5"></span>Manifest::Tasks

instances.

Consumes [Service Interface](#page-124-3)

Produces [Service Instance](#page-125-3)

<span id="page-123-1"></span>**3.10.1.3 Define SOME/IP timing**

*Task Definition* **Define SOME/IP Timing**

Consumes [Service Instance](#page-125-3)

performed by a Software Integrator of a Tier 1 company

1 Service instances to be mapped to port prototypes

<span id="page-124-4"></span>1 Mapping contributes to Service Instance Manifest

software component

1 In case the service instances are mapped to ports of a

4

**Table 3.106: Map Service Instance to Port Prototype**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Map service instance to a machine via a communication connector using the ServiceInstanceTo

Consumes [Machine Design](#page-92-5) 1 Description of machine that the service instances shall

**Table 3.107: Map Service Instance to Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Description of deployment configuration with respect to a transport layer for a service interface. For SOME/IP, service interface ID, message IDs and event groups are defined.

**Table 3.108: Service Interface Deployment Configuration**

125 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

MachineMapping. This allows to configure the communication without any assumptions on the applications. For SOME/IP, IP and TP configuration for the client and the server are defined.

be mapped to

1 Service instances to be mapped to machine

1 Mapping contributes to Service Instance Manifest

<span id="page-124-3"></span>1 Configuration of binding of a service interface to a

1 Instances of service interfaces to be defined

transport layer

Performed by [Tier 1](#page-75-4) 1 Software Integrator: This activity will probably be

*Task Definition* **Map Service Instance to Port Prototype** *Relation Type Related Element Mult. Note*

[Configuration](#page-125-3)

[Platform](#page-109-2)

[Description for Adaptive](#page-109-2)

[Prototype Mapping](#page-125-5)

<span id="page-124-0"></span>**3.10.1.5 Map Service Instance to Machine**

Manifest::Tasks *Brief Description* Define mapping of service instance to machine

[Configuration](#page-125-3)

[Machine Mapping](#page-125-4)

<span id="page-124-2"></span>**3.10.2.1 Service Interface Deployment Configuration**

*Artifact* **Service Interface Deployment Configuration**

Manifest::Work Products *Brief Description* Deployment configuration for a service interface

*Relation Type Related Element Mult. Note*

[Service Instance](#page-123-5)

*Relation Type Related Element Mult. Note*

*Task Definition* **Map Service Instance to Machine**

Consumes [Service Instance](#page-125-3)

Consumes [Service Instance](#page-125-3)

<span id="page-124-1"></span>**3.10.2 Work Products**

*Kind* AUTOSAR XML

Produced by [Configure Service Interface](#page-122-3) [Deployment](#page-122-3)

Consumed by [Define and Configure](#page-123-5)

Produces [Service Instance To](#page-125-4)

Consumes [Software Component](#page-109-2)

Produces [Service Instance To Port](#page-125-5)

<span id="page-125-0"></span>**3.10.2.2 Service Instance Configuration**

Manifest::Work Products *Brief Description* Definition and configuration of the service instances

*Relation Type Related Element Mult. Note*

[Service Instance](#page-123-5)

[Port Prototype](#page-123-3)

<span id="page-125-1"></span>**3.10.2.3 Service Instance To Machine Mapping**

Manifest::Work Products

*Relation Type Related Element Mult. Note*

*Artifact* **Service Instance To Port Prototype Mapping**

Manifest::Work Products

*Relation Type Related Element Mult. Note*

[Port Prototype](#page-123-3)

<span id="page-125-2"></span>**3.10.2.4 Service Instance To Port Prototype Mapping**

middleware in terms of service configuration.

*Artifact* **Service Instance To Machine Mapping**

of a Machine)

Produced by [Map Service Instance to](#page-124-4) [Machine](#page-124-4)

Produced by [Map Service Instance to](#page-123-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Required as well as provided service instances are defined and configured. For the configuration,

**Table 3.109: Service Instance Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Service Instances shall be mapped to a Machine (to be more precise: to a communication connector

**Table 3.110: Service Instance To Machine Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Service Instances need to be mapped to Port Prototypes in instance context (the instance context

**Table 3.111: Service Instance To Port Prototype Mapping**

126 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

includes process, executable, all nesting levels of the software composition and the port prototype). With this mapping it is possible to define how specific Port Prototypes are represented in the

Consumed by [Define SOME/IP Timing](#page-123-4) 1 Timing for service instances to be defined

the search criteria for required service instances and offer criteria for provided service instances are

<span id="page-125-3"></span>1..\* Service instances and their configuration defined

1 Service instances to be mapped to machine

<span id="page-125-4"></span>1 Service instances to be mapped to port prototypes

<span id="page-125-5"></span>1 Mapping contributes to Service Instance Manifest

1 Mapping contributes to Service Instance Manifest

*Artifact* **Service Instance Configuration**

specified.

*Kind* AUTOSAR XML

Produced by [Define and Configure](#page-123-5)

Consumed by [Map Service Instance to](#page-124-4) [Machine](#page-124-4)

Consumed by [Map Service Instance to](#page-123-3)

*Brief Description*

*Brief Description*

*Kind*

*Kind*

Service Instance To Port Prototype Mapping

<span id="page-126-0"></span>**3.10.2.5 Service Instance Manifest**

Service Interface Deployment Configuration

*Deliverable* **Service Instance Manifest**

*Kind* AUTOSAR XML

Aggregates [Service Instance](#page-125-3)

Aggregates [Service Instance To](#page-125-4)

Aggregates [Service Interface](#page-124-3)

Produced by [Define and Configure](#page-61-1)

Consumed by [Identify necessary](#page-127-5)

Consumed by [Collect belonging \(software\)](#page-128-3)

[Clusters](#page-128-3)

Aggregates [Service Instance To Port](#page-125-5)

Manifest::Work Products *Brief Description* Definition and configuration of a service instance

*Relation Type Related Element Mult. Note*

[Configuration](#page-125-3)

[Machine Mapping](#page-125-4)

[Prototype Mapping](#page-125-5)

[Service Instances](#page-61-1)

[\(software\) artifacts](#page-127-5)

[Deployment Configuration](#page-124-3)

[artifacts of Sub Software](#page-128-3)

software component ports is specified.

Service Instance Manifest

«nesting» «nesting» «nesting» «nesting»

**Figure 3.3: Parts of the Service Instance Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance

*Description* Definition of a service instance with its configuration for the service discovery. The mapping of the

1

1

1

1

Produced by [Define SOME/IP Timing](#page-123-4) 1 Timing for service instances contributes to Service

Consumed by [Create Software Package](#page-70-0) 0..\* Several service instance manifests can be deployed

Consumed by [Set Up Initial Machine](#page-64-1) 0..\* All Service Instance Manifests needed to run the

**Table 3.112: Service Instance Manifest**

127 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Service Instance To Machine Mapping

service instances to the machine is defined. Optionally, the mapping of service instances to the

Instance Manifest

on a Machine

1..\* Contains all configuration settings for the service instance on a specific machine

0..\* Several service instance manifests can be deployed

0..\* Several service instance manifests can be deployed

desired adaptive application (instances or Processes)

<span id="page-126-1"></span>Service Instance Configuration

This chapter contains the definition of work products and tasks necessary for deploying

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Tasks

*Description* The main input for this step are the requirements of the OEM given by means of the Software

Consumes [Software Cluster Design](#page-129-3) 1 Requirements regarding Software Clusters by the OEM Produces [Software Package Manifest](#page-131-3) 1 partially: Initial meta data of a respective Software

**Table 3.113: Create an initial Software Package Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Tasks

*Description* Identify necessary (software) artifacts in order to build the Software Package, also with respect to

Cluster (by means of its aggregated Sub Software Clusters and versions)

Consumes [Software Cluster Design](#page-129-3) 0..1 Requirements that have initially been formulated by an

Consumes [Software Package Manifest](#page-131-3) 0..1 Meta data which are already transferred from Software

Consumes [Uploadable Design Artifacts](#page-133-1) 0..1 Optional input: Additional design data which are not part

5

128 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

This task is about to create an new Software Package Manifest and to transfer the structure and the entries of the given Software Cluster Design into the newly created Software Package Manifest.

<span id="page-127-5"></span><span id="page-127-4"></span>Package

Check, whether there are divergences within the required and actual sets of Sub Software Clusters (by means of the aggregated artifacts and versions) , if necessary solve them and re-model the

Check, whether there are discrepancies between the required and actual set of the Root Software

OEM

Cluster Design

Here, not necessarily needed since the data is already

available in Software Package Manifest

of an Application or Machine Manifest

<span id="page-127-2"></span>**3.11.1.1 Create an initial [Software Package Manifest](#page-131-3)**

*Task Definition* **Create an initial Software Package Manifest**

*Brief Description* Create an initial Software Package Manifest

*Relation Type Related Element Mult. Note*

<span id="page-127-3"></span>**3.11.1.2 Identify necessary (software) artifacts**

*Relation Type Related Element Mult. Note*

Software Package Manifest accordingly.

Consumes [Diagnostic Machine Extract](#page-98-2) 0..1 Diagnostic extract for a Machine

Consumes [\(Adaptive\) Executable](#page-107-1) 0..\* Executables of deployed processes Consumes [Execution Manifest](#page-120-0) 0..\* Several processes can be deployed

*Task Definition* **Identify necessary (software) artifacts**

their versions.

*Brief Description* Identify necessary artifacts

Cluster Design.

<span id="page-127-0"></span>**3.11 Deployment**

Software Packages.

<span id="page-127-1"></span>**3.11.1 Tasks**

4

**Table 3.114: Identify necessary (software) artifacts**

Consumes [Service Instance Manifest](#page-126-1) 0..\* Several service instance manifests can be deployed

Produces [Software Package Manifest](#page-131-3) 1 Updates of the meta data after checks

<span id="page-128-0"></span>**3.11.1.3 Collect belonging (software) artifacts of Sub Software Clusters**

(Optional) Execute a receiving inspection of the software artifacts

Consumes [Diagnostic Machine Extract](#page-98-2) 0..1 Diagnostic extract for a Machine

Consumes [\(Adaptive\) Executable](#page-107-1) 0..\* Executables of deployed processes Consumes [Execution Manifest](#page-120-0) 0..\* Several processes can be deployed

<span id="page-128-1"></span>**3.11.1.4 Model dependencies between Software Clusters**

*Task Definition* **Model dependencies between Software Clusters of any category**

Clusters of any category

the both tasks above

*Relation Type Related Element Mult. Note*

Consumes [Software Package Manifest](#page-131-3) 1 Already consolidated meta data (after checks and

Consumes [Uploadable Design Artifacts](#page-133-1) 0..1 Optional input: Additional design data which are not part

Consumes [Service Instance Manifest](#page-126-1) 0..\* Several service instance manifests can be deployed

**Table 3.115: Collect belonging (software) artifacts of Sub Software Clusters**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Tasks

Consumes [Software Package Manifest](#page-131-3) 1 Dependencies of the Software Package Manifest were

Produces [Software Package Manifest](#page-131-3) 1 Re-modeled (consolidated) dependencies between

**Table 3.116: Model dependencies between Software Clusters of any category**

129 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Thus, this activity describes the handling of dependencies by at least the following tasks:

<span id="page-128-3"></span>re-modeling)

<span id="page-128-2"></span>Cluster)

• Check, whether the dependencies between Software Clusters of the same or different

• Determine changes between the actual and required dependencies between Software

• If necessary, re-model the Software Package Manifest in accordance with the outcomes of

categories, given by the respective SoftwareClusterDesign are still valid

of an Application or Machine Manifest

0..\* Collection of corresponding artifacts (per Sub Software

transferred from the Software Cluster Design

0..\* Optional source in order to check dependencies between Software Clusters (of any category)

Software Clusters of any category

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Tasks

*Description* Collect belonging (software) artifacts of Sub Software Clusters into separate baskets (Sub Software Cluster Group) in order to prepare the final step of creating the Software Package

*Task Definition* **Collect belonging (software) artifacts of Sub Software Clusters**

*Relation Type Related Element Mult. Note*

*Task Definition* **Identify necessary (software) artifacts**

*Brief Description* Collect belonging artifacts

Produces [\(Sub\) Software Cluster](#page-132-2) [Group](#page-132-2)

*Brief Description* Model dependencies

Consumes [\(Sub\) Software Cluster](#page-132-2) [Group](#page-132-2)

<span id="page-129-0"></span>**3.11.1.5 Create installation instructions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Tasks

*Description* Installation instruction control the behavior of the UCM during the update of Software Packages.

Consumes [Software Package Manifest](#page-131-3) 1 Software Package Manifest without or incomplete

Produces [Software Package Manifest](#page-131-3) 1 Software Package Manifest, enhanced by installation

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

*Description* The deliverable Software Cluster Design contains the requirements that have initially been

well as internal and external dependencies of Software Cluster.

Consumed by [Create Software Package](#page-70-0) 1 Requirements of the OEM wrt. package structure and

**Table 3.118: Software Cluster Design**

130 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.117: Create installation instructions**

• Develop update campaigns (optional)

<span id="page-129-4"></span>Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation instructions are defined per Software Cluster, independent of its category. Thus, this activity may includes the

installation instructions

instruction

formulated by an OEM. The formal structure of the corresponding meta model element Software ClusterDesign is similar to its counterpart SoftwareCluster. Thus, by means of this, the OEM is able to define the composition and structure of Software Clusters, dedicated diagnostic addresses as

OEM

SoftwareClusterDesign.

parameters given by means of the meta model element

Here, not necessarily needed since the data is already

1 Requirements regarding Software Clusters by the OEM

0..1 Requirements that have initially been formulated by an

available in Software Package Manifest

• Specify installation instructions per Software Cluster (of any category)

*Task Definition* **Create installation instructions**

*Brief Description* Create installation instructions

tasks:

<span id="page-129-1"></span>**3.11.2 Work Products**

<span id="page-129-2"></span>**3.11.2.1 Software Cluster Design**

*Deliverable* **Software Cluster Design**

*Brief Description* Software Cluster Design

Consumed by [Create an initial Software](#page-127-4)

Consumed by [Identify necessary](#page-127-5)

Use meta model element

*Kind* AUTOSAR XML

<span id="page-129-3"></span>Products

*Relation Type Related Element Mult. Note*

[Package Manifest](#page-127-4)

[\(software\) artifacts](#page-127-5)

SoftwareClusterDesign 1

*Relation Type Related Element Mult. Note*

<span id="page-130-0"></span>**3.11.2.2 Software Package**

*Deliverable* **Software Package**

*Kind* Custom

Products

*Brief Description* Container to deploy software artifacts to a machine

*Relation Type Related Element Mult. Note*

[Software Packages](#page-73-1)

Aggregates [Software Cluster](#page-131-2) 1 Aggregates [Software Package Manifest](#page-131-3) 1

[Package](#page-71-0)

Produced by [Compile the Software](#page-71-0)

Consumed by [Management of Software](#page-74-0) [Packages](#page-74-0)

Consumed by [Provide and manage](#page-73-1)

Software Package

1

«nesting»

<span id="page-130-1"></span>Software Package Manifest Software Cluster

**Figure 3.4: Parts of a Software Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

machines (AUTOSAR Adaptive Platform instances). In this respect, they are inputs for and processed by the Adaptive Platform Service UCM} (Update and Configuration Management). In

• corresponding model data needed to control the upload and installation process of this

1 Compiled Software Package

Software Package

1..\* Newly created or updated Software Packages are stored into a repository and subject of the management of all available Software Packages (including their history)

1..\* Deploy software on a Back-end server by means of

• a bundle of the actual software artifacts, referred to as Software Cluster

*Description* According to the AUTOSAR glossary, Software Packages are the units for deployment onto

fact, a Software Package consists of two main parts:

Software Cluster executed by the UCM

Produced by [Create Software Package](#page-70-0) 1 Software Package for deployment defined

**Table 3.119: Software Package**

131 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

1

<span id="page-131-0"></span>**3.11.2.3 Software Cluster**

*Artifact* **Software Cluster**

*Brief Description* Software Cluster

*Kind* Custom

Consumed by [Manage the data base of](#page-71-1)

[category\)](#page-71-1)

<span id="page-131-1"></span>**3.11.2.4 Software Package Manifest**

*Artifact* **Software Package Manifest**

*Kind* AUTOSAR XML

Produced by [Create installation](#page-129-4)

Produced by [Identify necessary](#page-127-5)

Produced by [Model dependencies](#page-128-2)

Consumed by [Compile the Software](#page-71-0)

Consumed by [Create installation](#page-129-4)

Consumed by [Model dependencies](#page-128-2)

Consumed by [Collect belonging \(software\)](#page-128-3)

[Clusters](#page-128-3)

[Package](#page-71-0)

[instructions](#page-129-4)

[of any category](#page-128-2)

Produced by [Create an initial Software](#page-127-4)

Products *Brief Description* Software Package Manifest

<span id="page-131-2"></span>Products

*Relation Type Related Element Mult. Note*

[Software Clusters \(of any](#page-71-1)

*Relation Type Related Element Mult. Note*

[Package Manifest](#page-127-4)

[\(software\) artifacts](#page-127-5)

[of any category](#page-128-2)

[between Software Clusters](#page-128-2)

[artifacts of Sub Software](#page-128-3)

[between Software Clusters](#page-128-2)

[instructions](#page-129-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

*Description* Thus, from an UCM point of view, the term Software Cluster identifies a bundle of software artifacts

<span id="page-131-3"></span>**Table 3.120: Software Cluster**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

process of a Software Cluster executed by the UCM.

*Description* Model, based on meta model element SoftwareCluster, needed to control the upload and installation

5

132 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Package

instruction

re-modeling)

Software Package

installation instructions

update and to enable the execution of update campaigns.

the diagnostic management by a shared diagnostic address.

that are uploaded together in order to be installed by the UCM. In general, a Software Cluster may contain Executable(s), Execution Manifest(s), Service Instance Manifest(s), Machine Manifest(s) and other development artifacts. It should be mentioned, that a Software Cluster may be structured into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of

Otherwise, the term Software Cluster may also refer to a set of installed software entities (processes that run executables, data or manifests) which form a logical group and which are addressable by

1..\* Store and manage software cluster within a repository

1 partially: Initial meta data of a respective Software

1 Updates of the meta data after checks

1 Software Package Manifest, enhanced by installation

1 Re-modeled (consolidated) dependencies between Software Clusters of any category

1 Already consolidated meta data (after checks and

1 Integrate the Software Package Manifest into the

1 Software Package Manifest without or incomplete

1 Dependencies of the Software Package Manifest were transferred from the Software Cluster Design

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software entities addressed by the same diagnostic address.

1..\* Manage meta data of corresponding Software Cluster

0..1 Meta data which are already transferred from Software

<span id="page-132-2"></span>0..\* Collection of corresponding artifacts (per Sub Software

0..\* Compile all Sub Software Clusters into the Software

0..\* Optional source in order to check dependencies between Software Clusters (of any category)

Cluster Design

Cluster)

Package

0..1

4

**Table 3.121: Software Package Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

**Table 3.122: (Sub) Software Cluster Group**

Uploadable Design Artifacts

Process Design Machine Design

**Figure 3.5: Design artifacts needed to be uploaded to the Machine**

133 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

0..\*

«nesting»

*Artifact* **Software Package Manifest** Consumed by [Manage the data base of](#page-71-1)

Consumed by [Identify necessary](#page-127-5)

*Kind* Custom

Use meta model element

[category\)](#page-71-1)

<span id="page-132-0"></span>**3.11.2.5 (Sub) Software Cluster Group**

*Deliverable* **(Sub) Software Cluster Group**

Products *Brief Description* (Sub) Software Cluster Group

Produced by [Collect belonging \(software\)](#page-128-3)

Consumed by [Compile the Software](#page-71-0)

Consumed by [Model dependencies](#page-128-2)

[Clusters](#page-128-3)

[Package](#page-71-0)

<span id="page-132-1"></span>**3.11.2.6 Uploadable Design Artifacts**

[of any category](#page-128-2)

[Software Clusters \(of any](#page-71-1)

SoftwareCluster 1

*Description* Basket to collect the (software) artifacts of a Sub Software Cluster

*Relation Type Related Element Mult. Note*

[artifacts of Sub Software](#page-128-3)

[between Software Clusters](#page-128-2)

[\(software\) artifacts](#page-127-5)

0..1 Optional input: Additional design data which are not part of an Application or Machine Manifest

0..1 Optional input: Additional design data which are not part of an Application or Machine Manifest

1 Organize the Back-end Server in accordance with the

In addition, update of a common data base of available

1..\* Software Packages are stored into a repository of

Software Packages including their history.

repository of a Back-end server

1..\* Store uploadable packages (Software Packages) into a

1 Status quo of the presentation layer of the Back-end

requirements of an OEM

Software Packages.

of an Application or Machine Manifest

of an Application or Machine Manifest

*Deliverable* **Uploadable Design Artifacts**

*Kind* AUTOSAR XML

Consumed by [Identify necessary](#page-127-5)

<span id="page-133-0"></span>**3.11.2.7 Back-end server**

*Kind* Custom

*Deliverable* **Back-end Server**

Produced by [Provision of Software](#page-74-1)

Produced by [Provide and manage](#page-73-1)

Consumed by [Provision of Software](#page-74-1)

Produced by [Management of Software](#page-74-0) [Packages](#page-74-0)

<span id="page-133-2"></span>Products

[the field](#page-74-1)

[the field](#page-74-1)

*Brief Description* Repository of uploadable packages on a Back-end server

(Adaptive ECUs) in the field.

*Relation Type Related Element Mult. Note*

[Packages for machines in](#page-74-1)

[Software Packages](#page-73-1)

[Packages for machines in](#page-74-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Architecture and

*Description* Covers design artifacts, i.e., 'Machine Design' and 'Process Design', that are needed to be uploaded

Consumed by [Create Software Package](#page-70-0) 0..1 Optional input: Additional design data which are not part

Consumed by [Set Up Initial Machine](#page-64-1) 0..1 Optional input: Additional design data which are not part

**Table 3.123: Uploadable Design Artifacts**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work

*Description* Repository of uploadable packages (Software Packages) including corresponding data bases and

server programs in order to provide dedicated versions, change sets and the like to the Machines

Server

**Table 3.124: Back-end Server**

134 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-133-1"></span>Design::Common Design Artifacts::Work Products

*Brief Description* Design artifacts needed needed to be uploaded to the Machine

*Relation Type Related Element Mult. Note*

[artifacts of Sub Software](#page-128-3)

[\(software\) artifacts](#page-127-5)

Aggregates [Machine Design](#page-92-5) 0..1 Aggregates [Process Design](#page-121-4) 0..\*

Consumed by [Collect belonging \(software\)](#page-128-3)

[Clusters](#page-128-3)

to the Machine in addition to the Manifests.

<span id="page-134-0"></span>**A Change History**

none

none

none

none

none

none

<span id="page-134-1"></span>**A.1 Change History for AP R20-11**

<span id="page-134-2"></span>**A.1.1 Added Constraints in R20-11**

<span id="page-134-3"></span>**A.1.2 Changed Constraints in R20-11**

<span id="page-134-4"></span>**A.1.3 Deleted Constraints in R20-11**

<span id="page-134-5"></span>**A.1.4 Added Traceables in R20-11**

<span id="page-134-6"></span>**A.1.5 Changed Traceables in R20-11**

<span id="page-134-7"></span>**A.1.6 Deleted Traceables in R20-11**

<span id="page-134-8"></span>**A.2 Change History for AP R19-11**

<span id="page-134-9"></span>**A.2.1 Added Constraints in R19-11**

[TR\_AMETH\_00209] Define a signal-based [Service Interface](#page-83-1)

**Table A.1: Deleted Traceables in R20-11**

135 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

<span id="page-135-0"></span>**A.2.2 Changed Constraints in R19-11**

<span id="page-135-1"></span>**A.2.3 Deleted Constraints in R19-11**

<span id="page-135-2"></span>**A.2.4 Added Traceables in R19-11**

<span id="page-135-3"></span>**A.2.5 Changed Traceables in R19-11**

[\[TR\\_AMETH\\_00001\]](#page-21-0) Disentangle service interface handling

[\[TR\\_AMETH\\_00008\]](#page-29-5) Disentangle service interface handling

[\[TR\\_AMETH\\_00024\]](#page-57-3) editorial changes, fix tech-term references

cutable'.

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00022\]](#page-53-1) remove machine state (which was replaced by function group states)

[\[TR\\_AMETH\\_00025\]](#page-58-1) remove machine state (which was replaced by function group states)

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00212\]](#page-39-3) editorial changes, consider all currently defined diagnostic mappings

5

136 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

editorial changes, replace outdated term 'executable group' by 'adaptive exe-

**Number Heading**

[\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00004\]](#page-25-0) [\[TR\\_AMETH\\_00006\]](#page-25-2)

[\[TR\\_AMETH\\_00018\]](#page-49-1) [\[TR\\_AMETH\\_00021\]](#page-37-3)

[\[TR\\_AMETH\\_00034\]](#page-52-2) [\[TR\\_AMETH\\_00201\]](#page-19-1) [\[TR\\_AMETH\\_00202\]](#page-20-0) [\[TR\\_AMETH\\_00204\]](#page-22-0)

[\[TR\\_AMETH\\_00205\]](#page-24-0)

[\[TR\\_AMETH\\_00207\]](#page-21-1) [\[TR\\_AMETH\\_00208\]](#page-32-0) [TR\_AMETH\_00209]

none

none

none

4

**Table A.2: Changed Traceables in 19-11**

137 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

editorial changes, fix tech-term references

**Number Heading**

<span id="page-136-0"></span>**A.2.6 Deleted Traceables in R19-11**

<span id="page-136-1"></span>**A.3 Change History for AP 19-03**

<span id="page-136-2"></span>**A.3.1 Added Constraints in 19-03**

<span id="page-136-3"></span>**A.3.2 Changed Constraints in 19-03**

<span id="page-136-4"></span>**A.3.3 Deleted Constraints in 19-03**

<span id="page-136-5"></span>**A.3.4 Added Traceables in 19-03**

<span id="page-136-6"></span>**A.3.5 Changed Traceables in 19-03**

[\[TR\\_AMETH\\_00216\]](#page-53-2) [\[TR\\_AMETH\\_00213\]](#page-40-0) [\[TR\\_AMETH\\_00219\]](#page-67-0) [\[TR\\_AMETH\\_00220\]](#page-68-0) [\[TR\\_AMETH\\_00221\]](#page-68-1) [\[TR\\_AMETH\\_00222\]](#page-68-2) [\[TR\\_AMETH\\_00223\]](#page-69-2)

none

none

none

none

none

none

<span id="page-137-0"></span>**A.3.6 Deleted Traceables in 19-03**

<span id="page-137-2"></span>**A.4.1 Added Constraints in 18-10**

<span id="page-137-3"></span>**A.4.2 Changed Constraints in 18-10**

<span id="page-137-4"></span>**A.4.3 Deleted Constraints in 18-10**

<span id="page-137-5"></span>**A.4.4 Added Traceables in 18-10**

<span id="page-137-6"></span>**A.4.5 Changed Traceables in 18-10**

[\[TR\\_AMETH\\_00004\]](#page-25-0) Creation of the [Execution Manifest](#page-120-0) [\[TR\\_AMETH\\_00020\]](#page-47-2) Development of [Platform Object Code](#page-117-3)

[\[TR\\_AMETH\\_00034\]](#page-52-2) Select the [Operating System for Adaptive Platform](#page-117-4)

**Table A.3: Changed Traceables in 18-10**

138 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00026\]](#page-58-2) Definition of [Execution Manifest](#page-120-0)

[\[TR\\_AMETH\\_00031\]](#page-63-3) Setting up an initial machine

**Number Heading**

<span id="page-137-1"></span>**A.4 Change History for AP 18-10**

none

none

none

none

none

<span id="page-138-0"></span>**A.4.6 Deleted Traceables in 18-10**

<span id="page-138-1"></span>**A.5 Change History for AP 18-03**

<span id="page-138-2"></span>**A.5.1 Added Specification Items in AP 18-03**

[\[TR\\_AMETH\\_00212\]](#page-39-3) Design a diagnostic mapping

[\[TR\\_AMETH\\_00217\]](#page-53-3) Definition of resources

[\[TR\\_AMETH\\_00214\]](#page-54-1) Configuration of Platform Services

[\[TR\\_AMETH\\_00221\]](#page-68-1) Develop installation instructions [\[TR\\_AMETH\\_00222\]](#page-68-2) Create the Software Package

[\[TR\\_AMETH\\_00226\]](#page-15-5) Documentation of work products

<span id="page-138-3"></span>**A.5.2 Changed Specification Items in AP 18-03**

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[\[TR\\_AMETH\\_00215\]](#page-54-2) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-53-2) Map Processes to a particular machine

and model them

[\[TR\\_AMETH\\_00224\]](#page-72-3) Management of Software Packages

[\[TR\\_AMETH\\_00218\]](#page-67-1) Create an initial Software Package Manifest

[\[TR\\_AMETH\\_00213\]](#page-40-0) Relate diagnostic mappings to instances of Executables

**Table A.4: Deleted Traceables in 18-10**

[\[TR\\_AMETH\\_00219\]](#page-67-0) Collect all software artifacts that belong to a Software Cluster, structure

**Table A.5: Added specification items in AP 18-03**

[\[TR\\_AMETH\\_00022\]](#page-53-1) Definition of machine states, function group states and per-state timeouts

**Table A.6: Changed specification items in AP 18-03**

**Table A.7: Deleted specification items in AP 18-03**

139 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00220\]](#page-68-0) Model dependencies between Software Clusters of any category

[\[TR\\_AMETH\\_00223\]](#page-69-2) Manage the data base of Software Clusters (of any category)

[\[TR\\_AMETH\\_00225\]](#page-72-4) Provision of Software Packages for machines in the field

[\[TR\\_AMETH\\_00021\]](#page-37-3) Configuration of network communication for machine [\[TR\\_AMETH\\_00208\]](#page-32-0) Map a single ServiceInterface to PortInterface elements

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

[\[TR\\_AMETH\\_00205\]](#page-24-0) Integrate Software

[\[TR\\_AMETH\\_00206\]](#page-66-0) Create a Software Package

[\[TR\\_AMETH\\_00031\]](#page-63-3) Setting up an initial machine

<span id="page-138-4"></span>**A.5.3 Deleted Specification Items in AP 18-03**

TR\_AMETH\_00032 Deploying the Software Package

<span id="page-139-0"></span>**A.6 Change History for AP 17-10**

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-139-1"></span>**A.6.1 Added Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00203\]](#page-20-1) Provide views of subsystems

machines

<span id="page-139-2"></span>**A.6.2 Changed Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00001\]](#page-21-0) Description of the services in a system

[\[TR\\_AMETH\\_00006\]](#page-25-2) Deployment of the application software [TR\_AMETH\_00032] Deploying the Software Package

[TR\_AMETH\_00209] Define a signal-based ServiceInterface

[\[TR\\_AMETH\\_00204\]](#page-22-0) Develop the System

[\[TR\\_AMETH\\_00206\]](#page-66-0) Create SoftwareCluster

[\[TR\\_AMETH\\_00210\]](#page-34-1) Map signals to services

[\[TR\\_AMETH\\_00102\]](#page-14-3) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-23-0) Development of the software

<span id="page-139-3"></span>**A.6.3 Deleted Specification Items in AP 17-10**

<span id="page-139-4"></span>**A.7 Change History for AP 17-03**

<span id="page-139-5"></span>**A.7.1 Added Specification Items in AP 17-03**

tive Platform [\[TR\\_AMETH\\_00201\]](#page-19-1) Develop a Function Architecture

[\[TR\\_AMETH\\_00202\]](#page-20-0) Develop a Common Software Architecture

[\[TR\\_AMETH\\_00205\]](#page-24-0) Integrate Software to form AdaptiveAutosarApplications

[\[TR\\_AMETH\\_00208\]](#page-32-0) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00100\]](#page-11-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-2) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00033\]](#page-60-2) Mapping of Service Instances to Port Prototypes

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00100\]](#page-11-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-2) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00200\]](#page-18-5) Domains of development utilized for the methodology of the AUTOSAR Adap-

[\[TR\\_AMETH\\_00207\]](#page-21-1) Design communication between Classic Platform ECUs and Adaptive Platform

**Table A.8: Added specification items in AP 17-10**

**Table A.9: Changed specification items in AP 17-10**

**Table A.10: Deleted specification items in AP 17-10**

140 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00102\]](#page-14-3) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-23-0) Development of the software [\[TR\\_AMETH\\_00003\]](#page-24-1) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-43-7) Application-level Software

[\[TR\\_AMETH\\_00001\]](#page-21-0) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-25-0) Creation of the [Application Manifest] [\[TR\\_AMETH\\_00005\]](#page-25-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-25-2) Deployment of the application software

[\[TR\\_AMETH\\_00011\]](#page-43-8) Design of the software components

[\[TR\\_AMETH\\_00016\]](#page-48-4) Development of serialization properties

[\[TR\\_AMETH\\_00018\]](#page-49-1) Building the (Adaptive) Executable [\[TR\\_AMETH\\_00019\]](#page-52-1) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-47-2) Development of Platform Software

[\[TR\\_AMETH\\_00022\]](#page-53-1) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-54-0) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-57-3) Instantiation of (Adaptive) Executable [\[TR\\_AMETH\\_00025\]](#page-58-1) Defintion of startup behavior of a process

[\[TR\\_AMETH\\_00027\]](#page-60-3) Configuration of Service Interface Deployment

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-60-2) Mapping of Service Instances to Application Endpoints

[\[TR\\_AMETH\\_00034\]](#page-52-2) Selecting the [Operating System for Adaptive Platform](#page-117-4)

**Table A.11: Added specification items in AP 17-03**

141 of 141 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00026\]](#page-58-2) Defintion of [Application Manifest]

[\[TR\\_AMETH\\_00028\]](#page-60-4) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-60-1) Deployment of Service Instances

[TR\_AMETH\_00032] Deploying the Software Package

<span id="page-140-0"></span>**A.7.2 Changed Specification Items in AP 17-03**

<span id="page-140-1"></span>**A.7.3 Deleted Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00031\]](#page-63-3) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-47-3) Platform-level Software

N/A

N/A

[\[TR\\_AMETH\\_00007\]](#page-29-4) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-43-5) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-43-4) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-48-5) Implementation of service proxies and skeletons

[\[TR\\_AMETH\\_00021\]](#page-37-3) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-29-5) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-29-6) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00014\]](#page-43-6) Development with knowledge of the [Build Chain Configuration](#page-106-4) [\[TR\\_AMETH\\_00015\]](#page-44-1) Development without knowledge of the [Build Chain Configuration](#page-106-4)