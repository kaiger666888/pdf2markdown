**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 166

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 709

Platform

**Document Change History**

• disentangle service interface

• Changed Document Status from

• renamed Application Manifest

• Split of machine design and machine

• Reviewed sections about deployment

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

to [Execution Manifest](#page-137-0) • moved references from spec.item

• Added diagnostic mapping

of Software Packages

• remove machine state

Final to published • editorial changes

• No content changes

body to foot notes • editorial changes

configuration

• Added roles

— AUTOSAR CONFIDENTIAL —

handling

communication between CP and AP

communication between CP and AP

• Removed concept of TransportLay-

• Design of service oriented

• Design of signal oriented

• Deployment by means of

erIndependentInstanceId

SoftwareCluster

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

2017-10-27 17-10

2017-03-31 17-03

2 of 166

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 166

writing from the publisher.

[1 Introduction](#page-11-0) 12

[2 Use Cases for the Adaptive Platform](#page-18-0) 19

[2.1 Overall View](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.1 Purpose](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.2 Description](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.2.1 Domains of Development](#page-18-4) . . . . . . . . . . . . . . . 19 [2.1.2.2 Fundamental Activities](#page-19-0) . . . . . . . . . . . . . . . . . 20 [2.1.2.3 Workflow](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27

[2.2 Architecture and Design](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1 Develop a Service Interface Description](#page-29-1) . . . . . . . . . . . . 30 [2.2.1.1 Purpose](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1.2 Description](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1.3 Workflow](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31

[2.2.2 Design communication between](#page-31-0) Classic Platform and

[2.2.3 Develop the communication structure by means of](#page-38-0) Machine

[2.3 Software Development](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [2.3.1 Develop Adaptive Application Software](#page-44-1) . . . . . . . . . . . . 45 [2.3.1.1 Purpose](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [2.3.1.2 Description](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [2.3.1.3 Workflow](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.3.2 Develop Adaptive Platform-level Software](#page-48-0) . . . . . . . . . . . 49 [2.3.2.1 Purpose](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.3.2.2 Description](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50

— AUTOSAR CONFIDENTIAL —

[2.2.2.1 Design service oriented communication between](#page-31-1)

[2.2.2.2 Design signal oriented communication between](#page-34-0)

[Adaptive Platform](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32

[Design](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[2.2.3.1 Purpose](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.2.3.2 Description](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [2.2.3.3 Workflow](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [2.2.4 Create a Diagnostic Mapping](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [2.2.4.1 Purpose](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [2.2.4.2 Description](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [2.2.4.3 Workflow](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43

Classic Platform and [Adaptive Platform](#page-31-1) . 32

[Classic Platform and Adaptive Platform](#page-34-0) . . . . . . . 35

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[1.1 Objective and Scope](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Document Outline](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.3 Document Conventions](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.4 Abbreviations](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.5 Methodology Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.6 Requirements Traceability](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.7 Known Limitations](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

4 of 166

[2.3.2.3 Workflow](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . 50

[2.4.6.1 Purpose](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [2.4.6.2 Description](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . 70 [2.4.6.3 Workflow](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [2.4.7 Management and provision of](#page-77-0) Software Packages . . . . 78

[2.4.7.1 Purpose](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [2.4.7.2 Description](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . 78 [2.4.7.3 Workflow](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79

[3 Adaptive Methodology Library](#page-81-0) 82

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

5 of 166

[3.1 Roles](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [3.1.1 OEM](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [3.1.2 Tier 1](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [3.1.3 Tier 2](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [3.2 High Level Architecture](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [3.2.1 Tasks](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [3.2.1.1 Develop Adaptive Software](#page-83-2) . . . . . . . . . . . . . . 84 [3.2.1.2 Develop a Common Software Architecture](#page-84-0) . . . . . . 85 [3.2.1.3 Develop a Function Architecture](#page-84-1) . . . . . . . . . . . 85 [3.2.2 Work Products](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [3.2.2.1 Abstract System Description](#page-84-3) . . . . . . . . . . . . . . 85 [3.2.2.2 Adaptive Software](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [3.2.2.3 Common Software Architecture](#page-86-0) . . . . . . . . . . . . 87 [3.2.2.4 Function Architecture](#page-86-1) . . . . . . . . . . . . . . . . . . 87 [3.2.2.5 System Description](#page-86-2) . . . . . . . . . . . . . . . . . . . 87

[2.4 Integration and Deployment](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.1 Integrate Software](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.1.1 Purpose](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.1.2 Description](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . 51 [2.4.1.3 Workflow](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [2.4.2 Define and configure a Machine](#page-53-0) . . . . . . . . . . . . . . . . 54 [2.4.2.1 Preparatory steps](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [2.4.2.2 Configure the Machine](#page-55-0) . . . . . . . . . . . . . . . . . 56 [2.4.3 Create Execution Manifest](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [2.4.3.1 Purpose](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [2.4.3.2 Description](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . 61 [2.4.3.3 Workflow](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62 [2.4.4 Define and Configure Service Instances](#page-62-0) . . . . . . . . . . . . 63 [2.4.4.1 Purpose](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [2.4.4.2 Description](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . 63 [2.4.4.3 Workflow](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [2.4.5 Set up an initial Machine](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [2.4.5.1 Purpose](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [2.4.5.2 Description](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [2.4.5.3 Workflow](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69 2.4.6 Create [Software Package](#page-69-0)s . . . . . . . . . . . . . . . . . 70

[3.3 Service Interface](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [3.3.1 Tasks](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [3.3.1.1 Provide Data Types for Adaptive Platform](#page-89-1) . . . . . . 90 [3.3.1.2 Define Service Interfaces](#page-89-2) . . . . . . . . . . . . . . . 90 [3.3.1.3 Aggregate Service Interfaces](#page-89-3) . . . . . . . . . . . . . 90 [3.3.2 Work Products](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [3.3.2.1 AUTOSAR AP Standard Package](#page-90-1) . . . . . . . . . . . 91 [3.3.2.2 AP Data Types](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [3.3.2.3 Service Interface Description](#page-91-1) . . . . . . . . . . . . . 92 [3.3.2.4 Service Interface Mapping](#page-93-0) . . . . . . . . . . . . . . . 94

[3.4 Communication Mapping](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [3.4.1 Tasks](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [3.4.1.1 Map Method](#page-93-3) . . . . . . . . . . . . . . . . . . . . . . . 94 [3.4.1.2 Map Event](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . 95 [3.4.1.3 Map Field](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . 95 [3.4.1.4 Map Fire and Forget](#page-95-0) . . . . . . . . . . . . . . . . . . 96 [3.4.1.5 Map SignalBasedMethod to ISignalTriggerings](#page-96-0) . . . 97 [3.4.1.6 Map SignalBasedEvent to ISignalTriggerings](#page-96-1) . . . . 97 [3.4.1.7 Map SignalBasedField to ISignalTriggerings](#page-96-2) . . . . . 97 [3.4.1.8 Map ServiceInstance to PortPrototype](#page-97-0) . . . . . . . . 98 [3.4.2 Work Products](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [3.4.2.1 Client Server Interface Description](#page-97-2) . . . . . . . . . . 98 [3.4.2.2 Sender Receiver Interface Description](#page-98-0) . . . . . . . . 99 [3.4.2.3 Trigger Interface Description](#page-98-1) . . . . . . . . . . . . . . 99 [3.4.2.4 Service Interface Mapping Set](#page-99-0) . . . . . . . . . . . . 100

[3.4.2.5 Service Interface Mapping for Service Oriented](#page-99-1)

[3.5 Machine Design](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [3.5.1 Tasks](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [3.5.1.1 Define and configure the network connections of a](#page-101-2)

[3.6 Diagnostic Mapping](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [3.6.1 Tasks](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [3.6.1.1 Associate Diagnostic Mapping with Process Design](#page-103-2) 104 [3.6.1.2 Map Diagnostic Clear Condition to Port\(s\)](#page-103-3) . . . . . . 104 [3.6.1.3 Map Diagnostic Data](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [3.6.1.4 Map Diagnostic Enable Condition to Ports](#page-104-1) . . . . . . 105 [3.6.1.5 Map Diagnostic Event to Port\(s\)](#page-105-0) . . . . . . . . . . . . 106 [3.6.1.6 Map Diagnostic Indicator to Port\(s\)](#page-105-1) . . . . . . . . . . 106

[3.6.1.7 Map Diagnostic Generic UDS Service Handler to](#page-106-0)

— AUTOSAR CONFIDENTIAL —

6 of 166

[3.4.2.6 Service Instance To Signal Mapping Set](#page-100-0) . . . . . . . 101 [3.4.2.7 Service Instance To Signal Mapping](#page-100-1) . . . . . . . . . 101

[3.5.1.2 Configure the Service Discovery Message Exchange](#page-101-3) 102 [3.5.2 Work Products](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [3.5.2.1 Machine Design](#page-102-1) . . . . . . . . . . . . . . . . . . . . 103

[Communication](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100

[Machine](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . . . 102

[Port\(s\)](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 107

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.6.1.8 Map Diagnostic Memory Destination to Port\(s\)](#page-106-1) . . . 107 [3.6.1.9 Map Diagnostic Operation Cycle to Port\(s\)](#page-107-0) . . . . . . 108 [3.6.1.10 Map Diagnostic Security Level to Port\(s\)](#page-107-1) . . . . . . . 108 [3.6.1.11 Map Diagnostic Service Data Identifier to Port\(s\)](#page-108-0) . . 109 [3.6.1.12 Map Diagnostic Storage Condition to Port\(s\)](#page-108-1) . . . . . 109 [3.6.1.13 Map Diagnostic Upload/Download to Port\(s\)](#page-109-0) . . . . . 110 [3.6.2 Work Products](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [3.6.2.1 Diagnostic Machine Extract](#page-110-1) . . . . . . . . . . . . . . 111 [3.6.2.2 DID](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.6.2.3 Diagnostic Enable Condition](#page-112-0) . . . . . . . . . . . . . . 113 [3.6.2.4 Diagnostic Event](#page-112-1) . . . . . . . . . . . . . . . . . . . . 113 [3.6.2.5 Diagnostic Mapping](#page-113-0) . . . . . . . . . . . . . . . . . . 114 [3.6.2.6 Diagnostic Operation Cycle](#page-114-0) . . . . . . . . . . . . . . 115 [3.6.2.7 Diagnostic Storage Condition](#page-114-1) . . . . . . . . . . . . . 115

[3.7 Adaptive Software](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [3.7.1 Tasks](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [3.7.1.1 Generate Header Files for Service Interfaces](#page-115-2) . . . . 116 [3.7.1.2 Design Software Component for Adaptive Platform](#page-115-3) . 116 [3.7.1.3 Implement Software Component Functionality](#page-116-0) . . . . 117 [3.7.1.4 Compile Software Component](#page-116-1) . . . . . . . . . . . . . 117 [3.7.1.5 Develop Main Function](#page-117-0) . . . . . . . . . . . . . . . . . 118 [3.7.1.6 Configure Serialization for Adaptive Platform](#page-117-1) . . . . 118 [3.7.1.7 Generate Serialization Code for Adaptive Platform](#page-118-0) . 119 [3.7.1.8 Implement Service Proxies and Skeletons](#page-118-1) . . . . . . 119 [3.7.1.9 Build \(Adaptive\) Executable](#page-119-0) . . . . . . . . . . . . . . 120 [3.7.2 Work Products](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [3.7.2.1 Build Chain Configuration](#page-119-2) . . . . . . . . . . . . . . . 120 [3.7.2.2 Header Files for Service Interfaces](#page-120-0) . . . . . . . . . . 121 [3.7.2.3 \(Adaptive\) Executable](#page-120-1) . . . . . . . . . . . . . . . . . 121 [3.7.2.4 Implemented Service Proxies and Skeletons](#page-121-0) . . . . 122 [3.7.2.5 Main Function](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . 123 [3.7.2.6 Serialization Configuration for Adaptive Platform](#page-122-1) . . 123 [3.7.2.7 Serialization Source Code](#page-123-0) . . . . . . . . . . . . . . . 124 [3.7.2.8 Software Component Description for Adaptive Platform1](#page-123-1)24 [3.7.2.9 Software Component Object Code](#page-124-0) . . . . . . . . . . 125 [3.7.2.10 Software Component Source Code](#page-125-0) . . . . . . . . . . 126

[3.8 Platform and Machine](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [3.8.1 Tasks](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [3.8.1.1 Define ECU Description](#page-126-2) . . . . . . . . . . . . . . . . 127 [3.8.1.2 Describe Available HW Resources](#page-126-3) . . . . . . . . . . 127 [3.8.1.3 Define Function Groups](#page-127-0) . . . . . . . . . . . . . . . . 128 [3.8.1.4 Define State Timeouts](#page-127-1) . . . . . . . . . . . . . . . . . 128 [3.8.1.5 Map Process To Machine](#page-127-2) . . . . . . . . . . . . . . . 128 [3.8.1.6 Configure OS for Adaptive Platform](#page-128-0) . . . . . . . . . . 129 [3.8.1.7 Configure Log and Trace module](#page-128-1) . . . . . . . . . . . 129 [3.8.1.8 Configure DoIP](#page-128-2) . . . . . . . . . . . . . . . . . . . . . 129

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

7 of 166

[3.8.1.9 Configure NM module](#page-129-0) . . . . . . . . . . . . . . . . . 130 [3.8.2 Work Products](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [3.8.2.1 Middleware Library Header Files](#page-129-2) . . . . . . . . . . . 130 [3.8.2.2 Middleware Libraries](#page-129-3) . . . . . . . . . . . . . . . . . . 130 [3.8.2.3 ECU Resources Description](#page-130-0) . . . . . . . . . . . . . . 131 [3.8.2.4 Configured Machine on Adaptive ECU](#page-131-0) . . . . . . . . 132 [3.8.2.5 Machine Manifest](#page-131-1) . . . . . . . . . . . . . . . . . . . . 132 [3.8.2.6 Platform Object Code](#page-132-0) . . . . . . . . . . . . . . . . . 133 [3.8.2.7 Operating System for Adaptive Platform](#page-133-0) . . . . . . . 134 [3.8.2.8 Process to Machine Mapping](#page-133-1) . . . . . . . . . . . . . 134 [3.8.2.9 Function Groups](#page-133-2) . . . . . . . . . . . . . . . . . . . . 134 [3.8.2.10 Per State Timeouts](#page-134-0) . . . . . . . . . . . . . . . . . . . 135

[3.9 Execution Manifest](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [3.9.1 Tasks](#page-134-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [3.9.1.1 Define Process](#page-134-3) . . . . . . . . . . . . . . . . . . . . . 135 [3.9.1.2 Define Startup Configuration](#page-135-0) . . . . . . . . . . . . . 136 [3.9.1.3 Define Execution Dependencies](#page-135-1) . . . . . . . . . . . 136 [3.9.1.4 Associate Process with Process Design](#page-136-0) . . . . . . . 137 [3.9.2 Work Products](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [3.9.2.1 Execution Manifest](#page-136-2) . . . . . . . . . . . . . . . . . . . 137 [3.9.2.2 Process](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . 138 [3.9.2.3 Process Design](#page-138-0) . . . . . . . . . . . . . . . . . . . . . 139 [3.9.2.4 Mode-dependent Startup Configuration](#page-138-1) . . . . . . . 139 [3.9.2.5 Process Design](#page-139-0) . . . . . . . . . . . . . . . . . . . . . 140

[3.10 Service Instance](#page-139-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [3.10.1 Tasks](#page-139-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [3.10.1.1 Configure Service Interface Deployment](#page-139-3) . . . . . . . 140 [3.10.1.2 Define and Configure Service Instance](#page-140-0) . . . . . . . . 141 [3.10.1.3 Define SOME/IP timing](#page-141-0) . . . . . . . . . . . . . . . . 142 [3.10.1.4 Map Service Instance to Port Prototype](#page-141-1) . . . . . . . 142 [3.10.1.5 Map Service Instance to Machine](#page-142-0) . . . . . . . . . . . 143 [3.10.2 Work Products](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [3.10.2.1 Service Interface Deployment Configuration](#page-142-2) . . . . . 143 [3.10.2.2 Service Instance Configuration](#page-143-0) . . . . . . . . . . . . 144 [3.10.2.3 Service Instance To Machine Mapping](#page-143-1) . . . . . . . . 144 [3.10.2.4 Service Instance To Port Prototype Mapping](#page-143-2) . . . . . 144 [3.10.2.5 Service Instance Manifest](#page-144-0) . . . . . . . . . . . . . . . 145

[3.11 Deployment](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [3.11.1 Tasks](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 3.11.1.1 Create an initial [Software Package Manifest](#page-145-2) . 146 [3.11.1.2 Identify necessary \(software\) artifacts](#page-146-0) . . . . . . . . 147

[3.11.1.3 Collect belonging \(software\) artifacts of Sub Soft-](#page-147-0)

— AUTOSAR CONFIDENTIAL —

8 of 166

[3.11.1.4 Model dependencies between Software Clusters](#page-147-1) . . 148 [3.11.1.5 Create installation instructions](#page-148-0) . . . . . . . . . . . . . 149 [3.11.2 Work Products](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 150

[ware Clusters](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . 148

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.11.2.1 Software Cluster Design](#page-149-1) . . . . . . . . . . . . . . . . 150 [3.11.2.2 Software Package](#page-150-0) . . . . . . . . . . . . . . . . . . . 151 [3.11.2.3 Software Cluster](#page-151-0) . . . . . . . . . . . . . . . . . . . . 152 [3.11.2.4 Software Package Manifest](#page-151-1) . . . . . . . . . . . . . . 152 [3.11.2.5 \(Sub\) Software Cluster Group](#page-152-0) . . . . . . . . . . . . . 153 [3.11.2.6 Uploadable Design Artifacts](#page-153-0) . . . . . . . . . . . . . . 154 [3.11.2.7 Back-end server](#page-154-0) . . . . . . . . . . . . . . . . . . . . 155

[A Change History](#page-155-0) 156

[B Used classes in Manifest files](#page-162-0) 163

— AUTOSAR CONFIDENTIAL —

9 of 166

[B.1 Used classes in Machine Manifest](#page-162-1) . . . . . . . . . . . . . . . . . . . . 163 [B.2 Used classes in Execution Manifest](#page-162-2) . . . . . . . . . . . . . . . . . . . . 163 [B.3 Used classes in Service Instance Manifest](#page-163-0) . . . . . . . . . . . . . . . . 164

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[A.1 Change History for AP 19-11](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . 156 [A.1.1 Added Constraints in 19-11](#page-155-2) . . . . . . . . . . . . . . . . . . . 156 [A.1.2 Changed Constraints in 19-11](#page-155-3) . . . . . . . . . . . . . . . . . 156 [A.1.3 Deleted Constraints in 19-11](#page-155-4) . . . . . . . . . . . . . . . . . . 156 [A.1.4 Added Traceables in 19-11](#page-155-5) . . . . . . . . . . . . . . . . . . . 156 [A.1.5 Changed Traceables in 19-11](#page-155-6) . . . . . . . . . . . . . . . . . . 156 [A.1.6 Deleted Traceables in 19-11](#page-156-0) . . . . . . . . . . . . . . . . . . 157 [A.2 Change History for AP 19-03](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . 157 [A.2.1 Added Constraints in 19-03](#page-156-2) . . . . . . . . . . . . . . . . . . . 157 [A.2.2 Changed Constraints in 19-03](#page-156-3) . . . . . . . . . . . . . . . . . 157 [A.2.3 Deleted Constraints in 19-03](#page-156-4) . . . . . . . . . . . . . . . . . . 157 [A.2.4 Added Traceables in 19-03](#page-156-5) . . . . . . . . . . . . . . . . . . . 157 [A.2.5 Changed Traceables in 19-03](#page-157-0) . . . . . . . . . . . . . . . . . . 158 [A.2.6 Deleted Traceables in 19-03](#page-157-1) . . . . . . . . . . . . . . . . . . 158 [A.3 Change History for AP 18-10](#page-157-2) . . . . . . . . . . . . . . . . . . . . . . . 158 [A.3.1 Added Constraints in 18-10](#page-157-3) . . . . . . . . . . . . . . . . . . . 158 [A.3.2 Changed Constraints in 18-10](#page-157-4) . . . . . . . . . . . . . . . . . 158 [A.3.3 Deleted Constraints in 18-10](#page-157-5) . . . . . . . . . . . . . . . . . . 158 [A.3.4 Added Traceables in 18-10](#page-157-6) . . . . . . . . . . . . . . . . . . . 158 [A.3.5 Changed Traceables in 18-10](#page-157-7) . . . . . . . . . . . . . . . . . . 158 [A.3.6 Deleted Traceables in 18-10](#page-158-0) . . . . . . . . . . . . . . . . . . 159 [A.4 Change History for AP 18-03](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . 159 [A.4.1 Added Specification Items in AP 18-03](#page-158-2) . . . . . . . . . . . . 159 [A.4.2 Changed Specification Items in AP 18-03](#page-158-3) . . . . . . . . . . . 159 [A.4.3 Deleted Specification Items in AP 18-03](#page-159-0) . . . . . . . . . . . . 160 [A.5 Change History for AP 17-10](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . 160 [A.5.1 Added Specification Items in AP 17-10](#page-159-2) . . . . . . . . . . . . 160 [A.5.2 Changed Specification Items in AP 17-10](#page-159-3) . . . . . . . . . . . 160 [A.5.3 Deleted Specification Items in AP 17-10](#page-159-4) . . . . . . . . . . . . 160 [A.6 Change History for AP 17-03](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . 161 [A.6.1 Added Specification Items in AP 17-03](#page-160-1) . . . . . . . . . . . . 161 [A.6.2 Changed Specification Items in AP 17-03](#page-160-2) . . . . . . . . . . . 161 [A.6.3 Deleted Specification Items in AP 17-03](#page-161-0) . . . . . . . . . . . . 162

[B.4 Used classes in Software Distribution](#page-164-0) . . . . . . . . . . . . . . . . . . . 165

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

10 of 166

**References**

<span id="page-10-0"></span>[1] Methodology

AUTOSAR\_TR\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-6"></span>[7] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-10-3"></span>[4] Software Process Engineering Meta-Model Specification

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-10-8"></span>[9] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-10-1"></span>[2] Requirements on Methodology AUTOSAR\_RS\_Methodology

<span id="page-10-4"></span>[5] Software Component Template

<span id="page-10-5"></span>[6] Specification of Manifest

AUTOSAR\_TR\_Glossary

<span id="page-10-7"></span>[8] Glossary

11 of 166

<span id="page-10-2"></span>[3] Standardization Template

<span id="page-11-0"></span>**1 Introduction**

introduced new concepts.

synonym for [ECU](#page-13-2).

12 of 166

<span id="page-11-1"></span>**1.1 Objective and Scope**

steps, called the AUTOSAR methodology.

The corresponding requirements are defined in [\[2\]](#page-10-1).

differ from the concepts of the AUTOSAR Classic Platform.

<span id="page-11-2"></span>the subject of a separate document (foundation document) later.

carried out.c*[\(RS\\_METH\\_00006,](#page-14-2) [RS\\_METH\\_00020,](#page-15-0) [RS\\_METH\\_00056\)](#page-15-1)*

AUTOSAR requires a common technical approach for at least the major development

The methodology for the AUTOSAR Classic Platform is given by [\[1\]](#page-10-0), whereas this

The present expansion was necessary, because the AUTOSAR Adaptive Platform has

In contrast to the AUTOSAR Classic Platform, instances of [Adaptive Software](#page-85-1), are executed within the context of processes (which are entities managed by the operating system). If permitted by the configuration of the operating system, processes may be started, executed or stopped, at any time during the life cycle of a [Machine](#page-13-0). As a consequence, the way of configuration (by the means of [Manifest](#page-13-1)s) or when and how software packages are deployed (e.g., by software updates over-the-air) clearly

Moreover, the term [Machine](#page-13-0) has been newly introduced with the AUTOSAR Adaptive Platform. A [Machine](#page-13-0) is quasi a virtualized [ECU](#page-13-2), an entity where software can be deployed to. In this spirit, one real [ECU](#page-13-2) could run several [Machine](#page-13-0)s, even though the methodology will not detail this. In the simplest case the term [Machine](#page-13-0) may only be a

Although the list is not complete, aforementioned aspects may serve as sufficient mo-

Despite all the differences, there are also many commonalities, such as the description of the system features, like topologies or hardware capabilities. This document, however, will rather focus on the specifics of the AUTOSAR Adaptive platform, in order to avoid duplications. The specification of the common aspects of both platforms may be

**[TR\_AMETH\_00100] Scope of the Methodology for the AUTOSAR Adaptive Platform** dThe methodology for the AUTOSAR Adaptive Platform describes main aspects (use-cases, tasks, work products, ...) necessary to build an Adaptive AUTOSAR system and how they relate to each other. However, the methodology does neither provide a complete process description, nor does it stipulate a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tivation to provide a separate methodology for the AUTOSAR Adaptive Platform.

document defines the methodology for the AUTOSAR Adaptive Platform.

This document will follow the policies of the AUTOSAR Classic Platform, i.e., the way

Thus, the outline of this document follows roughly its counterpart of the AUTOSAR

The rest of this section documents the policies utilized and the requirements traceability

Section [2](#page-18-0) describes the major use cases for the development of a system implementing an AUTOSAR Adaptive Platform. Note that the description of the life cycle of a

Section [3](#page-81-0) lists and describes all tasks and work products, which are used in the

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. ECU. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g.

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

The following table contains a list of abbreviations used in the scope of this document

<span id="page-12-3"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[3\]](#page-10-2)).

along with the spelled-out meaning of each of the abbreviations.

ABI Application Binary Interface AP AUTOSAR Adaptive Platform

API Application Programming Interface

[Software Package](#page-150-1) is not included in the AUTOSAR methodology.

how to model use-cases, how to structure the document and the way to specify.

<span id="page-12-0"></span>**1.2 Document Outline**

descriptions of the use cases in section [2.](#page-18-0)

<span id="page-12-1"></span>**1.3 Document Conventions**

Classic Platform:

map.

lowing.

ECUs.

13 of 166

<span id="page-12-2"></span>**1.4 Abbreviations**

*Abbreviation Meaning*

<span id="page-13-6"></span>4

ECU Electronic Control Unit, for CP also used in the sense of ECU-

Manifest A description to specify the behavior of an AUTOSAR platform

PortInterface An AUTOSAR interface that is used an AUTOSAR Software

<span id="page-13-8"></span><span id="page-13-5"></span><span id="page-13-3"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-13-7"></span><span id="page-13-2"></span>Machine that represents an Adaptive AUTOSAR Software

*Abbreviation Meaning*

HW Hardware ID Identifier

(Adaptive) Ma-

chine

14 of 166

IP Internet Protocol

ARXML AUTOSAR XML

DoIP Diagnostics over IP DM Diagnostic Manager

CP AUTOSAR Classic Platform

DTC Diagnostic Trouble Code

Instance E/E system Electric and Electronic system

JSON JavaScript Object Notation

<span id="page-13-0"></span>Stack.

NM Network Management

OS Operating System

SD Service Discovery

TLV Tag Length Value

SWC Software Component

TCP Transport Control Protocol

UDS Unified Diagnostic Services

UML Unified Modeling Language UUID Universally Unique Identifier

UDP User datagram Protocol

VFB Virtual Functional Bus

NV Non-Volatile

<span id="page-13-1"></span>module or service.

OEM Original Equipment Manufacturer

<span id="page-13-4"></span>Component.

POSIX Portable Operating System Interface

UCM Update and Configuration Management

SOME/IP Scalable service-Oriented MiddlewarE over IP

PHM Platform Health Management

4

**Table 1.1: Abbreviations used in the scope of this Document**

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only mention the

**[TR\_AMETH\_00101] Definition of tasks, work products and use cases** dThe methodology describes typical use cases by means of activitys, entities to aggregate tasks and their corresponding work products. Tasks are defined as reusable elements: input information (e.g., stored within particular work products) is pro-

<span id="page-14-5"></span>**[TR\_AMETH\_00102] Types and kinds of work products** dWork products are either artifacts or deliverables and can be of the kind AUTOSAR XML, source

<span id="page-14-6"></span>**[TR\_AMETH\_00226] Documentation of work products** dIn order to document design decisions or restrictions during the development process, each work product may

The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification (SPEM) [\[4\]](#page-10-3). The symbols are those used by the

The following table references the requirements specified in the corresponding require-

<span id="page-14-4"></span>main principles here. Please refer to section 1.5 in [\[1\]](#page-10-0) for further details.

cessed in order to generate new work products.c*[\(RS\\_METH\\_00018\)](#page-15-2)*

aggregate a corresponding documentation.c*[\(RS\\_METH\\_00069\)](#page-15-3)*

**Requirement Description Satisfied by**

how to build an AUTOSAR

independent of programming

<span id="page-14-3"></span><sup>1</sup>This document describes use cases in Section [2,](#page-18-0) tasks and work products in Section [3.](#page-81-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-14-2"></span>**[RS\_METH\_00006]** The methodology shall explain

<span id="page-14-7"></span>**[RS\_METH\_00015]** The methodology shall be

system

languages

code, object code, executable, text or custom.c*[\(RS\\_METH\\_00018\)](#page-15-2)*

*Abbreviation Meaning*

<span id="page-14-0"></span>**1.5 Methodology Concepts**

Enterprise Architect modeling tool.

ments document [\[2\]](#page-10-1).

15 of 166

<span id="page-14-1"></span>**1.6 Requirements Traceability**

XML Extensible Markup Language

XSD XML Schema Definition

AUTOSAR AP R19-11

[1](#page-14-3)

[\[TR\\_AMETH\\_00016\]](#page-50-4) [\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00013\]](#page-45-1)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00212\]](#page-41-1) [\[TR\\_AMETH\\_00213\]](#page-41-2)

[\[TR\\_AMETH\\_00101\]](#page-14-4) [\[TR\\_AMETH\\_00102\]](#page-14-5) [\[TR\\_AMETH\\_00200\]](#page-18-5)

[\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00001\]](#page-21-0) [\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00200\]](#page-18-5) [\[TR\\_AMETH\\_00201\]](#page-19-1) [\[TR\\_AMETH\\_00202\]](#page-20-0) [\[TR\\_AMETH\\_00205\]](#page-24-0)

[\[TR\\_AMETH\\_00019\]](#page-54-1) [\[TR\\_AMETH\\_00020\]](#page-49-2) [\[TR\\_AMETH\\_00034\]](#page-54-2) [\[TR\\_AMETH\\_00035\]](#page-49-3) [\[TR\\_AMETH\\_00204\]](#page-22-0)

[\[TR\\_AMETH\\_00013\]](#page-45-1) [\[TR\\_AMETH\\_00018\]](#page-51-1)

[\[TR\\_AMETH\\_00100\]](#page-11-2)

[\[TR\\_AMETH\\_00012\]](#page-45-2) [\[TR\\_AMETH\\_00013\]](#page-45-1) [\[TR\\_AMETH\\_00016\]](#page-50-4) [\[TR\\_AMETH\\_00018\]](#page-51-1)

[\[TR\\_AMETH\\_00226\]](#page-14-6)

[\[TR\\_AMETH\\_00014\]](#page-45-3) [\[TR\\_AMETH\\_00015\]](#page-45-4) [\[TR\\_AMETH\\_00016\]](#page-50-4) [\[TR\\_AMETH\\_00024\]](#page-60-3)

[\[TR\\_AMETH\\_00029\]](#page-63-0) [\[TR\\_AMETH\\_00033\]](#page-63-1) [\[TR\\_AMETH\\_00203\]](#page-20-1)

[\[TR\\_AMETH\\_00203\]](#page-20-1)

[\[TR\\_AMETH\\_00208\]](#page-31-2) [\[TR\\_AMETH\\_00209\]](#page-35-0) [\[TR\\_AMETH\\_00210\]](#page-35-1)

[\[TR\\_AMETH\\_00001\]](#page-21-0) [\[TR\\_AMETH\\_00007\]](#page-29-4) [\[TR\\_AMETH\\_00008\]](#page-29-5) [\[TR\\_AMETH\\_00009\]](#page-29-6) [\[TR\\_AMETH\\_00212\]](#page-41-1) [\[TR\\_AMETH\\_00213\]](#page-41-2)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-15-10"></span>**[RS\_METH\_00016]** The methodology shall support

<span id="page-15-0"></span>**[RS\_METH\_00020]** The methodology shall support

<span id="page-15-4"></span>**[RS\_METH\_00032]** The methodology shall support

<span id="page-15-8"></span>**[RS\_METH\_00041]** The methodology shall support

<span id="page-15-12"></span>**[RS\_METH\_00042]** The methodology shall

<span id="page-15-1"></span>**[RS\_METH\_00056]** The AUTOSAR methodology

<span id="page-15-11"></span>**[RS\_METH\_00066]** The methodology shall allow

<span id="page-15-3"></span>**[RS\_METH\_00069]** It shall be possible to add

product

<span id="page-15-13"></span>**[RS\_METH\_00077]** The methodology shall support

<span id="page-15-5"></span>**[RS\_METH\_00078]** The methodology shall explain

<span id="page-15-6"></span>**[RS\_METH\_00079]** The methodology shall explain

<span id="page-15-9"></span>**[RS\_METH\_00200]** The methodology shall support

<span id="page-15-7"></span>**[RS\_METH\_00201]** The methodology shall explain

16 of 166

supplier

system

approaches

life-cycle model

<span id="page-15-2"></span>**[RS\_METH\_00018]** The methodology shall be

ECUs

modular

building a system of both AUTOSAR and Non-AUTOSAR

round-trip engineering

top-down and bottom-up

incorporate the usage of industry standard tools

shall not be bound to a particular

activities that reference tools

precise and human readable documentation to each work

different views on the SW-C structure by OEMs and suppliers

the typical usage of different views on the system of the OEM

the typical usage of different views on the system of the

building a system consisting of several AUTOSAR platforms

how to design the services of a

— AUTOSAR CONFIDENTIAL —

different levels of abstractions

[\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00010\]](#page-45-5) [\[TR\\_AMETH\\_00011\]](#page-45-6) [\[TR\\_AMETH\\_00012\]](#page-45-2) [\[TR\\_AMETH\\_00013\]](#page-45-1) [\[TR\\_AMETH\\_00014\]](#page-45-3) [\[TR\\_AMETH\\_00015\]](#page-45-4) [\[TR\\_AMETH\\_00018\]](#page-51-1) [\[TR\\_AMETH\\_00205\]](#page-24-0) [\[TR\\_AMETH\\_00207\]](#page-21-1) [\[TR\\_AMETH\\_00208\]](#page-31-2) [\[TR\\_AMETH\\_00209\]](#page-35-0) [\[TR\\_AMETH\\_00210\]](#page-35-1)

[\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00004\]](#page-25-0) [\[TR\\_AMETH\\_00005\]](#page-25-1) [\[TR\\_AMETH\\_00021\]](#page-38-3) [\[TR\\_AMETH\\_00022\]](#page-55-1) [\[TR\\_AMETH\\_00023\]](#page-55-2) [\[TR\\_AMETH\\_00024\]](#page-60-3) [\[TR\\_AMETH\\_00025\]](#page-60-4) [\[TR\\_AMETH\\_00026\]](#page-60-5) [\[TR\\_AMETH\\_00027\]](#page-62-3) [\[TR\\_AMETH\\_00028\]](#page-63-2) [\[TR\\_AMETH\\_00029\]](#page-63-0) [\[TR\\_AMETH\\_00033\]](#page-63-1) [\[TR\\_AMETH\\_00214\]](#page-56-0) [\[TR\\_AMETH\\_00215\]](#page-56-1) [\[TR\\_AMETH\\_00216\]](#page-55-3) [\[TR\\_AMETH\\_00217\]](#page-55-4)

[\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00021\]](#page-38-3) [\[TR\\_AMETH\\_00022\]](#page-55-1) [\[TR\\_AMETH\\_00023\]](#page-55-2) [\[TR\\_AMETH\\_00031\]](#page-67-1) [\[TR\\_AMETH\\_00214\]](#page-56-0) [\[TR\\_AMETH\\_00215\]](#page-56-1) [\[TR\\_AMETH\\_00216\]](#page-55-3) [\[TR\\_AMETH\\_00217\]](#page-55-4)

[\[TR\\_AMETH\\_00006\]](#page-25-2) [\[TR\\_AMETH\\_00031\]](#page-67-1) [\[TR\\_AMETH\\_00206\]](#page-70-0)

[\[TR\\_AMETH\\_00005\]](#page-25-1) [\[TR\\_AMETH\\_00027\]](#page-62-3) [\[TR\\_AMETH\\_00028\]](#page-63-2) [\[TR\\_AMETH\\_00029\]](#page-63-0) [\[TR\\_AMETH\\_00033\]](#page-63-1)

[\[TR\\_AMETH\\_00017\]](#page-50-5) [\[TR\\_AMETH\\_00019\]](#page-54-1) [\[TR\\_AMETH\\_00020\]](#page-49-2) [\[TR\\_AMETH\\_00034\]](#page-54-2) [\[TR\\_AMETH\\_00035\]](#page-49-3) [\[TR\\_AMETH\\_00212\]](#page-41-1) [\[TR\\_AMETH\\_00213\]](#page-41-2)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-16-0"></span>**[RS\_METH\_00202]** The methodology shall explain

<span id="page-16-2"></span>**[RS\_METH\_00203]** The methodology shall explain

<span id="page-16-1"></span>**[RS\_METH\_00204]** The methodology shall describe

<span id="page-16-4"></span>**[RS\_METH\_00205]** The methodology shall describe

<span id="page-16-3"></span>**[RS\_METH\_00206]** The methodology shall explain

<span id="page-16-5"></span>**[RS\_METH\_00207]** The methodology shall explain

17 of 166

Platform

Application

how to develop an Adaptive

the high-level usage of the Manifest Specification

how to configure a machine for

how to deploy software on the

how to configure the instances

— AUTOSAR CONFIDENTIAL —

Adaptive Platform

of services of a system

how to develop Platform Software for the Adaptive

the Adaptive Platform

The sections related to the deployment of [Software Package](#page-150-1)s, i.e., Section [2.4.5](#page-66-0) (Set up an initial Machine), Section [2.4.6](#page-69-0) (Create [Software Package](#page-150-1)s) and Section [2.4.7](#page-77-0) (Management and provision of [Software Package](#page-150-1)s), are still under discussion.

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-17-0"></span>**1.7 Known Limitations**

18 of 166

<span id="page-18-0"></span>**2 Use Cases for the Adaptive Platform**

AUTOSAR Adaptive Platform.

approximation.

<span id="page-18-2"></span>**2.1.1 Purpose**

<span id="page-18-3"></span>**2.1.2 Description**

on its particular aspects.

*concerns* and *abstraction*.

• Analysis

• System

19 of 166

<span id="page-18-4"></span>**2.1.2.1 Domains of Development**

<span id="page-18-1"></span>**2.1 Overall View**

This section describes the main use cases for building a system based on the

Each section consists of subsections for the overall purpose of the use case, the de-

Please be aware that the roles shown in the diagrams may only be regarded as a good

This section provides an overview of the design and development steps to build a system based on the AUTOSAR Adaptive Platform. The main activities of the overall development are depicted in Figure [2.6.](#page-26-1) An overview of the workflow including relevant work products is given in Figure [2.7.](#page-28-0) A brief description of these main steps is given below in Section [2.1.2.](#page-18-3) For a detailed description please refer to the relevant sections.

It is good practice to decompose the development of complex systems into different work phases, for example analysis, design, implementation and the like. Each work phase will thereby be linked to a different level of abstraction. Moreover, each stakeholder of this development will need a distinct view on the system in order to emphasize

Thus, all this needs to somehow be represented by the methodology, too. In this respect, the methodology of the AUTOSAR Classic Platform is structured into so-called domains of development [\[1\]](#page-10-0), which is in some way a mix of the concepts *separation of*

**[TR\_AMETH\_00200] Domains of development utilized for the methodology of the AUTOSAR Adaptive Platform** dThe methodology of the Adaptive Platform shall be

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-18-5"></span>The methodology of the AUTOSAR Adaptive Platform will follow this approach.

structured by the following domains of development:

• Architecture and Design

scription in terms of specifications, and the modeled workflow according to [\[4\]](#page-10-3).

• Software Development

<span id="page-19-0"></span>**2.1.2.2 Fundamental Activities**

corresponding use-cases/activities.

**2.1.2.2.2 Architecture and Design**

activity [Develop a Function Architecture](#page-84-4).

in software or hardware or as a mix of both.

20 of 166

**2.1.2.2.1 Analysis**

behavior.

• Integration and Deployment

Analysis tasks are often necessary for the purpose of preparing later decisions. One line of inquiry may be to identify and investigate timing critical event chains between sensors and actuators of a vehicle function in order to comply with the required timing

Although the present version does not, later versions of this document will specify

<span id="page-19-2"></span>**Figure 2.1: From the [Function Architecture](#page-86-3) to a [Common Software Architecture](#page-86-4)**

<span id="page-19-1"></span>**[TR\_AMETH\_00201] Develop a Function Architecture** dAn engineer, e.g., an E/E system architect, may evaluate features and requirements necessary for a specific E/E vehicle project in order to form an appropriate [Function Architecture](#page-86-3) during the

The [Function Architecture](#page-86-3) is composed of a number of function networks. A function network consists of a set of function blocks with their interfaces and corresponding interconnections. One functionality is encapsulated within one function block. Therefore, a particular function network represents all functionality that is needed to execute a particular feature (vehicle function). Note, that function blocks may be realized

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

c*[\(RS\\_METH\\_00018,](#page-15-2) [RS\\_METH\\_00032\)](#page-15-4)*

The result of this activity, i.e., the [Function Architecture](#page-86-3) can be specified by

<span id="page-20-0"></span>**[TR\_AMETH\_00202] Develop a Common Software Architecture** dAnother engineer, e.g., a software architect, could take the [Function Architecture](#page-86-3) as one input to deduce a corresponding [Common Software Architecture](#page-86-4) while executing an

The [Common Software Architecture](#page-86-4) provides a dedicated view of all software entities and their communication relation within the E/E vehicle system. In this light, the [Common Software Architecture](#page-86-4) comprises both types, AUTOSAR software components of the Classic Platform as well as those entities that form later an [Adap](#page-85-1)[tive Software](#page-85-1) deployed to an Adaptive Platform-based machine. It is important to stress this, because not only software components of the same platform type communicate among each other. There is also a service oriented communication possible

between software components or entities that belong to different platform types.

The communication entry and exit points of components are ports typed by a particular interface definition. In case of the Adaptive Platform, interfaces are expressed as [Ser](#page-91-2)[viceInterfaces](#page-91-2). In this respect, typed ports are means to instantiate specific interface

The term *component* may also include the term *compositions of components*. An [Adaptive Software](#page-85-1) may also be subdivided into more fine-granular components.

The result of this activity, i.e., the [Common Software Architecture](#page-86-4) can be speci-

<span id="page-20-3"></span>**Figure 2.2: Views of subsystems enable to emphasize on relevant aspects**

<span id="page-20-1"></span>**[TR\_AMETH\_00203] Provide views of subsystems** dA subsystem is a reduced part

<span id="page-20-2"></span><sup>1</sup>Figure [2.1](#page-19-2) shows that a functionality may be implemented by one or more software components, by software components which are finally be mapped either to a machine running an AUTOSAR Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

of the overall technical system and emphasizes on relevant aspects of it.

Platform (gray boxes, named AApl for Adaptive Application) or to a Classic Platform ECU.

[1](#page-20-2)

means of the [Abstract System Description](#page-85-2).

activity [Develop a Common Software Architecture](#page-84-5).

This activity is optional.c*[\(RS\\_METH\\_00032\)](#page-15-4)*

fied by means of the [System Description](#page-87-0).

This activity is optional.c*[\(RS\\_METH\\_00032\)](#page-15-4)*

definitions.

21 of 166

[2](#page-21-2)

It is absolutely feasible, for example, to generate a pure VFB view or a view on a mixed Adaptive/Classic Platform subsystem. Latter could contain all those software entities which communicate at least to one other Adaptive Application Software. It may be usable to develop the interfaces for communication between software components/entities which belong to different platforms (namely AUTOSAR Adaptive Platform

**[TR\_AMETH\_00001] Identify Service Interfaces** dDuring this activity, services for service-oriented communication are specified, i.e., particular events, methods and fields per interface. This may be done independently of any assignation to specific software components or any instantiation. In this respect it may be seen as a preparation step towards the development of Adaptive Software entities.c*[\(RS\\_METH\\_00201,](#page-15-7)*

<span id="page-21-1"></span>**[TR\_AMETH\_00207] Design communication between Classic Platform [ECU](#page-13-2)s and Adaptive Platform machines** d[Adaptive Software](#page-85-1) communicates in a service oriented manner. However, a typical vehicle will also be equipped with [ECU](#page-13-2)s developed for the Classical Platform. Thus, it is very likely that [ECU](#page-13-2)s of different types need to

In case that the Classic Platform [ECU](#page-13-2) implements [SOME/IP](#page-13-3) they can communicate in service oriented way. However, in order to describe this kind of communication a mapping between the elements of the [ServiceInterface](#page-91-2) and the corresponding elements of

If the counterpart on a Classic Platform [ECU](#page-13-2), however, communicates only in a signal-

«nesting»

**Figure 2.3: Design Communication between Classic Platform and Adaptive Platform**

<span id="page-21-2"></span><sup>2</sup>Figure [2.2](#page-20-3) shows two possible views on subsystems deduced from the [Common Software Ar-](#page-86-4)

<span id="page-21-4"></span><sup>4</sup>The use case of [SOME/IP](#page-13-3) communication is elaborated in section [2.2.2.1.](#page-31-1) The use case of Signal-

— AUTOSAR CONFIDENTIAL —

Design signal oriented communication between Classic and Adaptive Platform

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1

Design communication between Classic and Adaptive Platform

the respective [PortInterface](#page-13-4) of the Classic Platform needs to be specified.

based way, a Signal-to-Service translation is needed.c*[\(RS\\_METH\\_00202\)](#page-16-0)*

Design service oriented communication between Classic and Adaptive Platform

<span id="page-21-3"></span><sup>3</sup>This use case is elaborated in section [2.2.1.](#page-29-1)

to-Service translation is elaborated in section [2.2.2.2.](#page-34-0)

0..1 «nesting»

<span id="page-21-0"></span>This activity is optional.c*[\(RS\\_METH\\_00078,](#page-15-5) [RS\\_METH\\_00079\)](#page-15-6)*

or AUTOSAR Classic Platform).

[3](#page-21-3)

*[RS\\_METH\\_00032\)](#page-15-4)*

communicate.

[chitecture](#page-86-4).

22 of 166

AUTOSAR AP R19-11

[4](#page-21-4)

*Activity* **Design communication between Classic and Adaptive Platform** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Higher level activity that encloses all activities which are necessary to

*Brief Description* Design communication between CP and AP

*Relation Type Related Element Mul. Note*

[Platform](#page-33-0)

[Platform](#page-36-0)

Aggregates [Design service ori-](#page-33-0)

Aggregates [Design signal ori-](#page-36-0)

<span id="page-22-0"></span>ciple also valid here (see Figure [2.4\)](#page-23-1).

of [Machine](#page-13-0)s to [ECU](#page-13-2)s.

c*[\(RS\\_METH\\_00041\)](#page-15-8)*

23 of 166

**[TR\_AMETH\_00204] Develop the System** d

**2.1.2.2.3 System**

Adaptive Platform.

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

[ented communica](#page-36-0)[tion between Clas](#page-36-0)[sic and Adaptive](#page-36-0)

Platform::Architecture and Design::Communication

<span id="page-22-1"></span>0..1

0..1

**Table 2.1: Design communication between Classic and Adaptive Platform**

Like for the CP methodology [\[1\]](#page-10-0), this development domain will cover activities which refine the [Common Software Architecture](#page-86-4) into a system defined by specific [ECU](#page-13-2)s or [Machine](#page-13-0)s. In this respect, the main activities/issues specified there will be in prin-

The subsequent specifications of the Classic Platform methodology shall also be ap-

• *Development of the System (TR\_METH\_01046)* and *(Develop) the overall system (TR\_METH\_01048)*, which talk about the refinement of the [VFB](#page-13-5) by the definition of a topology of [ECU](#page-13-2)s and networks and the deployment of software components onto [ECU](#page-13-2)s, with the extensions necessary for the [Common Software Archi](#page-86-4)[tecture](#page-86-4) and the additions to specify [Machine](#page-13-0)s and the corresponding mapping

• *Two phase development approach (TR\_METH\_01047)* and *Interaction between organizations (TR\_METH\_01049)*, which structures the collaboration between

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

plicable for the Adaptive Platform (by following their general meanings):

different parties, like between OEMs and their suppliers.

design communication between a Classic Platform (ECU) and a

<span id="page-23-1"></span>**Figure 2.4: System development: [ECU](#page-13-2)s, [Machine](#page-13-0)s, communication networks, mapping**

<span id="page-23-0"></span>**[TR\_AMETH\_00002] Develop Adaptive Software** dOnce the service interfaces have been defined, Adaptive Software of category application-level and platform-level can be developed. The development may include several sub-activities like analysis, design, implementation or test. The most important artifacts of this activity are either sourcecode or object-code files, depending on whether or not the developer knows the [Build](#page-120-2) [Chain Configuration](#page-120-2) beforehand. The artifacts are handed over to an integrator.c

[5](#page-23-2)

«nesting»

**Figure 2.5: Develop Adaptive Software**

— AUTOSAR CONFIDENTIAL —

<span id="page-23-2"></span><sup>5</sup>Sections [2.3.1](#page-44-1) and [2.3.2](#page-48-0) will refine the necessary activities associated with the development of

Develop Adaptive Software

Develop Adaptive Platformlevel Software

«output»

0..1

Adaptive Software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**of software entities to [ECU](#page-13-2)s or [Machine](#page-13-0)s**

**2.1.2.2.4 Software Development**

*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00032\)](#page-15-4)*

Develop Adaptive Application

0..1

«nesting»

Software

application-level and platform-level software.

24 of 166

*Activity* **Develop Adaptive Software**

*Brief Description* Develop Adaptive Software

Produces [Adaptive Software](#page-85-1) 1 Aggregates [Develop Adap-](#page-46-1)

Aggregates [Develop Adaptive](#page-49-4)

**2.1.2.2.5 Integration and Deployment**

interface (ABI).

*[00202,](#page-16-0) [RS\\_METH\\_00032\)](#page-15-4)*

designer of an [OEM](#page-81-3).

25 of 166

*Relation Type Related Element Mul. Note*

[Software](#page-46-1)

[ware](#page-49-4)

[6](#page-24-2)

[tive Application](#page-46-1)

[Platform-level Soft-](#page-49-4)

<span id="page-24-0"></span>platform-level Adaptive Software, in order to satisfy all requirements.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

<span id="page-24-3"></span>0..1

0..1

**Table 2.2: Develop Adaptive Software**

The term *Integration and deployment of software* (on the Adaptive Platform) refers to all activities that are necessary to make designated software run on a specific machine, determined by its hardware, connected networks, its operating system and (some)

**[TR\_AMETH\_00205] Integrate Software** dAn integrator will either take source-code or object-code files delivered by the software development and will bind them together in order to form an Executable for a specific machine and notably its application binary

This activity does not include instantiation, i.e., the binding of an actual Executable to the context of an [Process](#page-137-2) (exactly one Executable per [Process](#page-137-2)).c*[\(RS\\_METH\\_-](#page-16-0)*

<span id="page-24-1"></span>**[TR\_AMETH\_00003] Configuration of the machine** dIn AUTOSAR adaptive the meta model element [Machine](#page-13-0) already represents a specific [ECU](#page-13-2) implementation with dedicated configurations. In this respect, the [Machine](#page-131-2) is more a model entity in the scope of an integrator of a [Tier 1](#page-82-2) company, than in the scope of on an communication

Therefore, the meta model element [Machine Design](#page-102-2) has been introduced. It allows a communication designer of an [OEM](#page-81-3) to define requirements on a machine in the context of a [System](#page-87-0) during the system design stage. In this sense, [Machine Design](#page-102-2) acts as a placeholder for a real adaptive [ECU](#page-13-2) instance in early development phases.

In addition, the respective [Machine Design](#page-102-2) will be uploaded onto the machines as part of [Uploadable Design Artifacts](#page-153-1). Since a particular [Machine](#page-13-0) model will

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-24-2"></span><sup>6</sup>Section [2.4.1](#page-50-1) will refine the necessary activities associated with the integration of software.

Applications with category application-level as well as platform-level.

*Description* This higher level activity encloses the development of Adaptive

reference a particular [Machine Design](#page-102-2) model, the configurations of [Machine De-](#page-102-2)

1. The first step is the configuration of the communication structure of a prospective machine and will be performed by a communication designer of an [OEM](#page-81-3) as part

2. The second step covers activities and tasks for the configuration of a real adaptive [ECU](#page-13-2). It will be executed by an integrator of a [Tier 1](#page-82-2) company. The resulting

of the (system) design phase. This step results in a [Machine Design](#page-102-2).

[7](#page-25-3)

<span id="page-25-0"></span>**[TR\_AMETH\_00004] Creation of the [Execution Manifest](#page-137-0)** dExecutables of an Adaptive Software are instantiated by means of the [Execution Manifest](#page-137-0). Instantiation here means to bind the executables to the context of specific processes of the operating system. Each process may start with a different start-up configuration depending on a machine mode. Further on, the [Execution Manifest](#page-137-0) may also define

**[TR\_AMETH\_00005] Configuration of the service instances** dDuring this activity, the service instances are configured, notably the binding of the service interfaces to a chosen transport layer, whether a specific service instance is either provided or required and the mapping to a dedicated machine. The configurations of the service instance are manifested in the [Service Instance Manifest](#page-144-1).c*[\(RS\\_METH\\_00206,](#page-16-3)*

**[TR\_AMETH\_00006] Deployment of the application software** dSoftware is deployed to a machine, i.e., a particular Adaptive AUTOSAR Platform instance, by means of

1. associated software artifacts need to be compiled into a dedicated [Software](#page-150-1)

2. [Software Package](#page-150-1)s are provided by an OEM-specific Back-end server in order

<span id="page-25-3"></span><sup>7</sup>See Section [2.2.3](#page-38-0) for details regarding [Machine Design](#page-102-2). See Section [2.4.2](#page-53-0) for details regarding

<span id="page-25-6"></span><sup>10</sup>See section [2.4.6](#page-69-0) regarding create [Software Package](#page-150-1)s. See section) [2.4.7](#page-77-0) regarding deploy

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[8](#page-25-4)

Thus, the configuration of the machine is subdivided into two process steps:

configuration is then part of the [Machine Manifest](#page-131-2).

[sign](#page-102-2) will also contribute to the [Machine Manifest](#page-131-2).

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

[9](#page-25-5)

[Software Package](#page-150-1)s. This means that:

[10](#page-25-6)

to be accessible by the machines in the field.

<span id="page-25-4"></span><sup>8</sup>The creation of the [Execution Manifest](#page-137-0) is detailed in Section [2.4.3.](#page-60-0)

<span id="page-25-2"></span>*[RS\\_METH\\_00203\)](#page-16-2)*

[Package](#page-150-1).

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

[Machine Manifest](#page-131-2).

[Software Package](#page-150-1)s.

26 of 166

<span id="page-25-5"></span><sup>9</sup>See Section [2.4.4](#page-62-0) for details.

<span id="page-25-1"></span>dependencies of processes.c*[\(RS\\_METH\\_00203\)](#page-16-2)*

Provide and manage Software

Packages

Adaptive Methodology Overview

«nesting»

«nesting»

«nesting»

**Figure 2.6: Adaptive Methodology Overview: Overall Structure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Adaptive Methodology Overview

1

1

1

1

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

«nesting»

Define machine Create Execution Manifest

«nesting»

«nesting»

«nesting»

«nesting»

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

*Process Pattern* **Adaptive Methodology Overview**

*Relation Type Related Element Mul. Note*

[Mapping](#page-43-0)

[Manifest](#page-61-1)

[Package](#page-74-1)

[stances](#page-64-1)

[figure Service In-](#page-64-1)

Aggregates [Create Diagnostic](#page-43-0)

Aggregates [Create Execution](#page-61-1)

Aggregates [Create Software](#page-74-1)

Aggregates [Define and Con-](#page-64-1)

27 of 166

Aggregates [Define machine](#page-57-0) 1

Select OS Distribution

*Brief Description* High-level view of the adaptive AUTOSAR methodology

*Description* This process pattern covers the typical activities to develop an Adaptive AUTOSAR system.

Description

AUTOSAR AP R19-11

Define and Configure Service

Finalize machine configuration

Set Up Initial Machine

Create Software Package

Instances

*Relation Type Related Element Mul. Note*

[ware](#page-49-4)

[tion](#page-30-1)

[Software](#page-24-3)

[nication between](#page-22-1) [Classic and Adap](#page-22-1)[tive Platform](#page-22-1)

[Platform-level Soft-](#page-49-4)

[Interface Descrip-](#page-30-1)

[munication struc](#page-40-2)[ture by means of](#page-40-2) [MachineDesign](#page-40-2)

[age Software](#page-79-0)

[configuration](#page-58-0)

[Packages](#page-79-0)

[tion](#page-54-3)

[chine](#page-68-1)

1

1

1

1

1

1

1

1

1

**Table 2.3: Adaptive Methodology Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Aggregates [Design commu-](#page-22-1)

Aggregates [Develop Adaptive](#page-49-4)

Aggregates [Develop Adaptive](#page-24-3)

Aggregates [Develop a Service](#page-30-1)

Aggregates [Develop the com-](#page-40-2)

Aggregates [Finalize machine](#page-58-0)

Aggregates [Select OS Distribu-](#page-54-3)

Aggregates [Set Up Initial Ma-](#page-68-1)

28 of 166

Aggregates [Integrate Software](#page-52-0) 1 Aggregates [Provide and man-](#page-79-0)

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

1

0..\*

0..\*

(Adaptive) Executable

«output»

1..\*

Integrate Software

Machine Manifest

1 «input»

«input»

0..\*

«input»

Define machine

«output» 1

Machine Design

«output»

1

1

1

Develop the communication structure by means of MachineDesign

«input» 1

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

29 of 166

1

Service Interface Description

«input»

«input»

«input»

«input»

0..\*

1

«input»

1

0..\*

«output» 1..\*

«input»

1..\*

«input»

Topology

Service Instance Manifest

0..\*

«output»

1..\*

«input»

check\_consistency

Execution Manifest

«input»

«input»

Software Package Provide and manage

1..\* «input»

Software Packages

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Create Execution Manifest

«output»

Create Software Package

1

<span id="page-28-0"></span>**Figure 2.7: Adaptive Methodology Overview: Workflow**

— AUTOSAR CONFIDENTIAL —

«output»

0..\* «input»

1..\*

AUTOSAR AP R19-11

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

tors, strings and maps can be defined.c*[\(RS\\_METH\\_00201\)](#page-15-7)*

<span id="page-29-5"></span>tensions for the Adaptive Platform, see [\[5\]](#page-10-4) and [\[6\]](#page-10-5).

based communication.c*[\(RS\\_METH\\_00201\)](#page-15-7)*

30 of 166

This use case gives an outline of the definition of the services in a system, independent of any instantiation. All relevant tasks and deliverables for this use case are given in

<span id="page-29-4"></span>**[TR\_AMETH\_00007] Definition of data types for the Adaptive Platform** dData types for the Adaptive Platform can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform. However, in order to cope with the C++ programming language, for the Adaptive Platform also vec-

For more information on data types as specified for the Classic Platform and the ex-

**[TR\_AMETH\_00008] Develop Service Interfaces for Adaptive Software** dAll service interfaces, which are used in a system, need to be defined. Service interfaces aggregate elements as events, methods and fields. They are the basis for the header file generation. Therefore, it is also possible to define namespaces within a service interface, which has a direct influence on the generated code.c*[\(RS\\_METH\\_00201\)](#page-15-7)*

<span id="page-29-6"></span>**[TR\_AMETH\_00009] Aggregating service interfaces for reducing the bus load** dOptionally, service interfaces can be aggregated to more coarse-grained service interfaces by defining a service interface mapping or a service interface element mapping respectively. This results in an update of the [Service Interface Description](#page-91-2). The newly defined coarse-grained service interfaces are then used for the network-

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Service Interface Description

Service Interface Mapping

0..\*

Develop a Service Interface Description

«nesting» «nesting»

**Figure 2.8: Develop a Service Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This activity describes the definition of the service interfaces,

the network-based communication.

0..1

1

1

Performed by [OEM](#page-81-3) 1 Service Interface Designer: This activity

**Table 2.4: Develop a Service Interface Description**

— AUTOSAR CONFIDENTIAL —

<span id="page-30-2"></span>Define Service Interfaces Aggregate Service Interfaces

Platform::Architecture and Design::Service Interface Definition

aggregating events, methods and fields, including the definition of data types. In addition, coarse-grained service interfaces can be defined for

platform

communication

interface mapping

Interface Designer

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1 Optional input for defining data types and service interfaces for the adaptive

1..\* All service interfaces, which are used for

interfaces are defined by a service

will probably be performed by a Service

0..\* Optionally, coarse-grained service

«output»

<span id="page-30-1"></span>0..1

«output» 1..\*

Select or define Data Types for Adaptive Platform

*Activity* **Develop a Service Interface Description**

*Relation Type Related Element Mul. Note*

[dard Package](#page-90-2)

[Description](#page-91-2)

[Mapping](#page-93-4)

[Interfaces](#page-90-3)

[terfaces](#page-89-4)

[Data Types for](#page-89-5) [Adaptive Platform](#page-89-5)

Consumes [Autosar AP Stan-](#page-90-2)

Produces [Service Interface](#page-91-2)

Produces [Service Interface](#page-93-4)

Aggregates [Aggregate Service](#page-90-3)

Aggregates [Define Service In-](#page-89-4)

Aggregates [Select or define](#page-89-5)

31 of 166

*Brief Description* Define all service interfaces used in the system

«nesting»

Autosar AP Standard Package

0..1 «input»

OEM

«performs»

+Service Interface Designer

<span id="page-30-0"></span>**2.2.1.3 Workflow**

Service Interface Description

Service Interface Mapping

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Autosar AP Standard Package

AP Data Types

**Platform**

**2.2.2.1.1 Purpose**

[Machine](#page-13-0) via [SOME/IP](#page-13-3).

**2.2.2.1.2 Description**

32 of 166

**and Adaptive Platform**

1..\* «input»

1..\*

0..1 «input»

«output»

Select or define Data Types for Adaptive Platform

Define Service Interfaces

Aggregate Service Interfaces

<span id="page-31-3"></span>**Figure 2.9: Workflow for defining Service Interfaces**

<span id="page-31-0"></span>**2.2.2 Design communication between Classic Platform and Adaptive**

<span id="page-31-1"></span>**2.2.2.1 Design service oriented communication between Classic Platform**

This use case covers the activities necessary to design service oriented communication between applications of a [Classic Platform ECU](#page-13-2) and those of an [Adaptive Platform](#page-13-0)

<span id="page-31-2"></span>**[TR\_AMETH\_00208] Design service oriented communication between [Classic](#page-13-6) [Platform](#page-13-6) and [Adaptive Platform](#page-12-3)** dThe background of this activity is the request to enable service oriented communication between applications of a Classic Platform (CP)

— AUTOSAR CONFIDENTIAL —

The respective deliverables, activities and tasks are depicted in Figure [2.10.](#page-33-1)

ECU and those of an Adaptive Platform (AP) machine via [SOME/IP](#page-13-3).

«output» 0..\* 0..\* «input»

«output»

1..\*

0..\*

«output»

Unfortunately, the AUTOSAR Classic Platform does not support [Service Interfaces](#page-91-2). Thus, a [SOME/IP](#page-13-3) service may be composed of different types of Classic Platform [PortInterface](#page-13-4)s like [Sender Receiver Interfaces](#page-98-2), [Client Server Interfaces](#page-97-3) or [Trigger](#page-99-2)

In order to describe the communication over [SOME/IP](#page-13-3) between the CP [ECU](#page-13-2) and an AP [Machine](#page-13-0), this activity describes the mapping of the elements of the [PortInterface](#page-13-4)s of the Classical Platform to the elements of a single [Service Interface](#page-91-2) of the Apdaptive

Thus, the main objective of this activity is to map a single [Service Interface](#page-91-2) to [Port-](#page-13-4)

[Server Interface](#page-97-3) to a method located in a [Service Interface.](#page-91-2)

[Receiver Interface](#page-98-2) to an event located in a [Service Interface.](#page-91-2)

The mapping description serves currently only for documentation.

• to map method(s), i.e., to map a ClientServerOperation located in a [Client](#page-97-3)

• to map event(s), i.e., to map a VariableDataPrototype located in a [Sender](#page-98-2)

• to map field(s), i.e., to map operations located in ClientServerOperations to getter and setter methods of a [Service Interface](#page-91-2) and to map a VariableDataPrototype of a [Sender Receiver Interface](#page-98-2) to the field notifier of the [Service](#page-91-2)

• to map "Fire and Forget", i.e., to map a "Fire and Forget" method located in a [Ser](#page-91-2)[vice Interface](#page-91-2) to a VariableDataPrototype in a [Sender Receiver Interface](#page-98-2) or

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Interfaces](#page-99-2).

Platform.

[Interface](#page-13-4) elements, in detail:

to a trigger of a [Trigger Interface.](#page-99-2)

c*[\(RS\\_METH\\_00200,](#page-15-9) [RS\\_METH\\_00202\)](#page-16-0)*

[Interface.](#page-91-2)

33 of 166

Service Interface Mapping Set

1..\*

«nesting»

1..\*

0..\*

Service Interface Mapping for Service Oriented Communication

Design service oriented communication between Classic and Adaptive Platform

«output»

0..\*

«nesting»

<span id="page-33-1"></span>Map Method Map Event Map Field Map Fire and Forget

**Figure 2.10: Design service oriented communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* The background of this activity is the request to enable service oriented

— AUTOSAR CONFIDENTIAL —

Platform::Architecture and Design::Communication

different types of Classic Platform PortInterfaces like SenderReceiverInterfaces, ClientServiceInterfaces or

communication between applications of a Classic Platform (CP) ECU and those of an Adaptive Platform (AP) machine via SOME/IP.

In order to describe the communication over SOME/IP between the CP ECU and a AP machine, this activity describes the mapping of the elements of the PortInterfaces of the Classical Platform to the elements of a single ServiceInterface of the Apdaptive Platform.

The mapping description serves currently only for documentation.

0..\* The descriptions of Client Server

ServiceInterface or to map a

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ServiceInterface

Interfaces of CP are used to map a ClientServerOperation to a method in a

ClientServerOperation (representing getter or setter methods) to a field in a

Unfortunately, the AUTOSAR Classic Platform does not support ServiceInterfaces. Thus, a SOME/IP service may be composed of

*Activity* **Design service oriented communication between Classic and**

*Brief Description* Design service oriented communication between CPand AP

0..\*

«nesting»

«nesting»

<span id="page-33-0"></span>**Adaptive Platform**

TriggerInterfaces.

[face Description](#page-97-3)

*Relation Type Related Element Mul. Note*

Consumes [Client Server Inter-](#page-97-3)

34 of 166

**2.2.2.1.3 Workflow**

Service Interface Description

OEM

«performs»

0..\*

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

0..\* The descriptions of Sender Receiver Interfaces of CP are used to map a VariableDataPrototype to an Event in a

ServiceInterface or to map a

1..\* Description of the Service Interfaces which communicate to CP in a service-oriented manner

0..\* The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface to a Trigger

1..\* An InterfaceMapping results from the design of service-oriented

communication between CP and AP

will probably be performed by a Service

Interface Designer of an OEM

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ServiceInterface to a VariableDataPrototype in a SenderReceiverInterface

in a TriggerInterface

VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a

*Relation Type Related Element Mul. Note*

[tion](#page-98-2)

[Description](#page-91-2)

[Description](#page-99-2)

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

0..\*

Performed by [OEM](#page-81-3) 1 Service Interface Designer: This activity

**Table 2.5: Design service oriented communication between Classic and Adaptive Plat-**

<span id="page-34-0"></span>**2.2.2.2 Design signal oriented communication between [Classic Platform](#page-13-6) and**

This use case comprises activities to specify a signal oriented communication between [Classic Platform](#page-13-6) and [Adaptive Platform](#page-12-3) applications, if there is no service oriented

The associated elements, i.e, deliverables, activities and tasks and their relations are

— AUTOSAR CONFIDENTIAL —

[Interface Descrip-](#page-98-2)

Consumes [Sender Receiver](#page-98-2)

Consumes [Service Interface](#page-91-2)

Consumes [Trigger Interface](#page-99-2)

Produces [Service Inter-](#page-99-3)

Aggregates [Map Fire and For-](#page-95-2)

**[Adaptive Platform](#page-12-3)**

**2.2.2.2.1 Purpose**

communication possible.

depicted in Figure [2.11.](#page-36-1)

35 of 166

**form**

Aggregates [Map Event](#page-94-2) 0..\* Aggregates [Map Field](#page-95-1) 0..\*

Aggregates [Map Method](#page-94-3) 0..\*

[get](#page-95-2)

<span id="page-35-0"></span>**[TR\_AMETH\_00209] Define a signal-based [Service Interface](#page-91-2)** dAs a prerequisite for the mapping of [Service Interface](#page-91-2) elements to ISignalTriggerings, the definition of a SignalBasedServiceInterfaceDeployment is needed. It specifies the configuration settings for a [Service Interface](#page-91-2) from which the content will be transmitted in the signal-based way over a communication medium and therefore provides the ability to bind a [Service Interface](#page-91-2) to a signal-based communication protocol like CAN or

Details are provided by the specifications TPS\_MANI\_03120, TPS\_MANI\_03121, TPS\_MANI\_03122 and TPS\_MANI\_03123 of the Manifest specification [\[6\]](#page-10-5).c*[\(RS\\_-](#page-15-9)*

**[TR\_AMETH\_00210] Map signals to services** dIn a second step, the mapping of ServiceInstance elements of a specific AdaptivePlatformServiceInstance defined in the context of a process to ISignalTriggerings is described, in detail:

• to map SignalBasedMethodDeployment to ISignalTriggerings, accord-

• to map SignalBasedEventDeployment to ISignalTriggerings, accord-

• to map SignalBasedFieldDeployment to ISignalTriggerings, accord-

• to map a ServiceInstance to a PortPrototype, according to

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ing to TPS\_MANI\_03125 of the Manifest specification [\[6\]](#page-10-5)

ing to TPS\_MANI\_03124 of the Manifest specification [\[6\]](#page-10-5)

ing to TPS\_MANI\_03126 of the Manifest specification [\[6\]](#page-10-5)

TPS\_MANI\_03000 of the Manifest specification [\[6\]](#page-10-5)

c*[\(RS\\_METH\\_00200,](#page-15-9) [RS\\_METH\\_00202\)](#page-16-0)*

**2.2.2.2.2 Description**

<span id="page-35-1"></span>*[METH\\_00200,](#page-15-9) [RS\\_METH\\_00202\)](#page-16-0)*

FlexRay.

36 of 166

Service Instance To Signal Mapping Set

Service Instance To Signal Mapping

1..\*

«nesting»

1..\*

Map ServiceInstance to PortPrototype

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

*Relation Type Related Element Mul. Note*

[Description](#page-91-2)

Consumes [Service Interface](#page-91-2)

37 of 166

«nesting»

<span id="page-36-1"></span>SignalBasedFieldDeployment to ISignalTriggerings

**Adaptive Platform**

0..\* «nesting»

OEM

«performs» +Service Interface Designer

Map

**Figure 2.11: Design signal oriented communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Usually, Adaptive Applications communicate between each other in a

configuration of the translation application.

— AUTOSAR CONFIDENTIAL —

a service oriented way via SOME/IP.

Platform::Architecture and Design::Communication

*Activity* **Design signal oriented communication between Classic and**

*Brief Description* Design signal oriented communication between CP and AP

«nesting»

«nesting»

<span id="page-36-0"></span>SignalBasedMethodDeployment to ISignalTriggerings

service oriented manner. There is even an option that applications deployed to an Adaptive Platform and Classic Platform communicate in

If the counterpart on a Classic Platform ECU, however, communicates only in a signal-based way, a Signal-to-Service translation is needed.

This activity encompasses the description of the mapping of signals to elements of a particular ServiceInterface. It will be the base for the

> 1..\* Description of the Service Interfaces which communicate to CP in a signal-oriented manner

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

Map

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with

1..\* A signal-to-service mapping results from the design of signal-oriented

communication between CP and AP

will probably be performed by a Service

<span id="page-37-0"></span>Interface Designer of an OEM

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Pdus and ISignals

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

ment)

[Services](#page-37-0)

[To Signal Mapping](#page-100-2)

based Service Interface (Signal BasedService InterfaceDeploy1

1

Performed by [OEM](#page-81-3) 1 Service Interface Designer: This activity

**Table 2.6: Design signal oriented communication between Classic and Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Describe the mapping of ServiceInstance elements of a specific

SignalBasedServiceInterface.

[stance to Port](#page-97-4)

Platform::Architecture and Design::Communication

0..\*

0..\*

0..\*

0..\*

**Table 2.7: Map Signals to Services**

— AUTOSAR CONFIDENTIAL —

ISignalTriggerings. The prerequisite is the definition of the

AdaptivePlatformServiceInstance defined in the context of a process to

Consumes [System Descrip-](#page-87-0)

Produces [Service Instance](#page-100-2)

Aggregates Define a signal-

Aggregates [Map Signals to](#page-37-0)

*Activity* **Map Signals to Services**

*Brief Description* Map Signals to Services

Aggregates [Map ServiceIn-](#page-97-4)

Aggregates [Map SignalBased](#page-96-3)

Aggregates [Map SignalBased](#page-96-4)

Aggregates [Map SignalBased](#page-96-5)

38 of 166

*Relation Type Related Element Mul. Note*

[Prototype](#page-97-4)

[EventDeploy](#page-96-3)[ment to ISignal](#page-96-3)

[FieldDeployment](#page-96-4) [to ISignalTrigger-](#page-96-4)

[MethodDeploy](#page-96-5)[ment to ISignal](#page-96-5)

[Triggerings](#page-96-5)

[Triggerings](#page-96-3)

[ings](#page-96-4)

1..\* Description of the Service Interfaces

1 The System Description based on the System Template on the AUTOSAR

classic platform

*Activity* **Define a signal-based ServiceInterface**

*Brief Description* Define SignalBasedServiceInterface

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

[Description](#page-91-2)

Consumes [Service Interface](#page-91-2)

Consumes [System Descrip-](#page-87-0)

**ment)**

<span id="page-38-1"></span>**2.2.3.1 Purpose**

(system) design phase.

<span id="page-38-2"></span>**2.2.3.2 Description**

39 of 166

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

**(SignalBasedServiceInterfaceDeployment)** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Express that a ServiceInterface will be transmitted via a signal-based communication protocol like CAN or FlexRay.

**Table 2.8: Define a signal-based ServiceInterface (SignalBasedServiceInterfaceDeploy-**

By means of this activity, an [OEM](#page-81-3) specifies the communication structure as well as corresponding configuration parameters of prospective machines, already during the

A primary task of an [OEM](#page-81-3) is to specify entities which are associated with the topology,

**[TR\_AMETH\_00021] Define and configure the network communication for machine** dThis activity will cover the definition and configuration of the network communi-

• Define and configure the network connection of a prospective machine, i.e., de-

• Configure the service discovery message exchange of a prospective machine,

The [Machine](#page-131-2) is a model entity which already represents a specific [ECU](#page-13-2) implementation with dedicated configurations. Therefore, it should not be used during system design.

The meta model element [Machine Design](#page-102-2) has been introduced in order to allow the communication designer to define a placeholder for an adaptive [Machine](#page-13-0) in the scope

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

fine all network endpoint with corresponding [IP](#page-13-7) address (IPv4 or IPv6)

i.e., specify all designated multicast IP addresses and a UDP port

<span id="page-38-3"></span>network and the system design, already in early development phases.

cation for a prospective machine and consists of the following tasks:

<span id="page-38-0"></span>**2.2.3 Develop the communication structure by means of [Machine Design](#page-102-2)**

Platform::Architecture and Design::Communication

Machine Design

1

of the System. In this respect, the element [Machine Design](#page-102-2) corresponds to the

Hence, the design activities of this step will result in a deliverable [Machine Design](#page-102-2), which will contribute to the [Machine Manifest](#page-131-2), since a particular [Machine](#page-13-0) model

Since the configuration elements of [Machine Design](#page-102-2) are needed during run-time, [Machine Design](#page-102-2) needs to be uploaded to the target machine. Thus, [Machine De-](#page-102-2)

Figure [2.12](#page-39-1) shows the involved entities – inputs, outputs, tasks – necessary to perform

Develop the communication structure by means of MachineDesign

«output»

Configure the Service Discovery Message Exchange

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[ECU](#page-13-2)Instance of AUTOSAR classic.

this activity.

40 of 166

<span id="page-39-0"></span>**2.2.3.3 Workflow**

Topology

1

«input»

will reference a particular [Machine Design](#page-102-2) model.

[sign](#page-102-2) needs to be part of [Uploadable Design Artifacts](#page-153-1).

Define and configure the network connections of a

<span id="page-39-1"></span>Machine

OEM

«performs»

+Machine Designer

«nesting» «nesting»

**Figure 2.12: Develop the communication structure by means of [Machine Design](#page-102-2)**

— AUTOSAR CONFIDENTIAL —

*Activity* **Develop the communication structure by means of**

the Scope of an System.

machine

[Service Discov](#page-101-4)[ery Message](#page-101-4)

[figure the network](#page-101-5) [connections of a](#page-101-5)

[Exchange](#page-101-4)

[Machine](#page-101-5)

*Relation Type Related Element Mul. Note*

Aggregates [Configure the](#page-101-4)

Aggregates [Define and con-](#page-101-5)

<span id="page-40-0"></span>**2.2.4 Create a Diagnostic Mapping**

<span id="page-40-1"></span>**2.2.4.1 Purpose**

41 of 166

prospective machine

Consumes Topology 1 Description of (inter)connections

Produces [Machine Design](#page-102-2) 1 Configuration settings of the network

Performed by [OEM](#page-81-3) 1 Machine Designer: This activity will

**Table 2.9: Develop the communication structure by means of MachineDesign**

This activity associates given diagnostic information (diagnostic data, diagnostic enable conditions, diagnostic events, diagnostic operation cycles) with the software structure (applications, instances, components, ports, events, data) of a particular machine.

— AUTOSAR CONFIDENTIAL —

1

1

be used during system design.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Brief Description* placeholder during the design phase for an adaptive ECU(Machine) in

*Description* The Machine is a model entity which already represents a specific ECU

This activity will aggregate the following tasks:

Platform::Architecture and Design::Develop Machine Design

implementation with dedicated configurations. Therefore, it should not

The element MachineDesign has been introduced in order to allow the communication designer to define a placeholder for an adaptive ECU (Machine) in the scope of the System. The element MachineDesign corresponds to the EcuInstance of AUTOSAR classic, in this respect.

• Define and configure the network connection of a prospective

between Machines.

designer of an OEM.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

connections and service discovery network exchange of a Machine

probably be performed by a dedicated

• Configure the service discovery message exchange of a

<span id="page-40-2"></span>**MachineDesign**

<span id="page-41-1"></span>**[TR\_AMETH\_00212] Design a diagnostic mapping** dThis activity covers all necessary tasks to perform the diagnostic mapping, except the task which associates corre-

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

This step results in partly filled in artifact [Diagnostic Mapping](#page-113-1).

c*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_METH\\_00201,](#page-15-7) [RS\\_METH\\_00016\)](#page-15-10)*

(meta) model element ProcessDesign may stand in as a proxy.

[Process Design](#page-103-4)).

42 of 166

In order to perform the particular tasks, the following inputs are necessary:

collects the description of software components and their ports

• The [Diagnostic Machine Extract](#page-110-2) that contains the diagnostic information

• [Service Interface Description](#page-91-2) which collects the descriptions of the ser-

• [Software Component Description for Adaptive Platform](#page-123-2) which

<span id="page-41-2"></span>**[TR\_AMETH\_00213] Relate diagnostic mappings to instances of Executables** dIt may be necessary that different instances of a particular application software (i.e., different Processes based on the very same Executable) require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process needs to be established. Since Processes at design do not exist, yet, the

This assignment may be independent of the step of designing diagnostic mappings and may be done in a final extra step ([Associate Diagnostic Mapping with](#page-103-4)

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Map Diagnostic Generic UDS Service Handler to Port(s)

• Map Diagnostic Event to Port(s)

• Map Diagnostic Indicator to Port(s)

<span id="page-41-0"></span>**2.2.4.2 Description**

These tasks are in detail:

• [Map Diagnostic Data](#page-104-2)

To accommodate for this potential modeling, the reference from a diagnostic mapping

This step takes the partly filled in artifact [Diagnostic Mapping](#page-113-1) and the artifact [Pro](#page-138-2)[cess Design](#page-138-2) as inputs and results in a completely filled in [Diagnostic Mapping](#page-113-1).c

Figure [2.13](#page-42-1) depicts an overview of diagnostic mapping; how the involved deliverables,

to Process Design has been decorated by stereotype «atpSplitable».

Design Diagnostic Mapping

1..\* 1..\* «input»

<span id="page-42-1"></span>Map Diagnostic Indicator to Port(s)

«nesting»

0..\*

Map Diagnostic Generic UDS Service Handler to Port(s)

0..\*

«nesting»

Map Diagnostic Memory Destination to Port(s)

**Figure 2.13: Create a Diagnostic Mapping**

— AUTOSAR CONFIDENTIAL —

0..\*

«nesting»

«nesting»

OEM

«performs»

+Diagnostic Designer

«nesting»

+partially

«output»

Map Diagnostic Operation Cycle to Port(s)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

Diagnostic Mapping

«nesting»

«nesting»

«nesting»

«nesting»

+fully 1..\*

1..\* «input»

«output»

«nesting»

Create Diagnostic Mapping

> Map Diagnostic Storage Condition to Port(s)

Map Diagnostic Upload/Download to Port(s)

Map Diagnostic Service Data Identifier to Port(s)

Map Diagnostic Security Level to Port(s)

0..\*

0..\*

*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_METH\\_00201,](#page-15-7) [RS\\_METH\\_00016\)](#page-15-10)*

activities and tasks are related to each other.

<span id="page-42-0"></span>**2.2.4.3 Workflow**

Service Interface Description

1..\*

1

«input»

«input»

«nesting»

«nesting»

«nesting»

«nesting»

Diagnostic Machine Extract

Software Component Description for Adaptive

0..\*

Map Diagnostic Data

0..\*

0..\*

Map Diagnostic Enable Condition to Port(s)

43 of 166

Map Diagnostic Event to Port(s)

0..\*

Map Diagnostic Clear Condition to Port(s)

Platform

AUTOSAR AP R19-11

Process Design

1..\*

«input»

Associate Diagnostic Mapping with Process

Design

0..\*

0..\*

designing the diagnostic mapping will probably be performed by a Diagnostic

1 All available diagnostic information at the

1..\* Collection of service interfaces. Service interfaces can consist of events,

1..\* Description of a software component for the Adaptive Platform with all its ports,

1..\* partially: The diagnostic mapping for a

mappings and the corresponding

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Machine, except the linkage between the

<span id="page-43-1"></span>Designer of an OEM

*Activity* **Create Diagnostic Mapping**

*Brief Description* Create diagnsotic mappings

*Relation Type Related Element Mul. Note*

[Design](#page-103-4)

[Mapping](#page-43-1)

*Activity* **Design Diagnostic Mapping**

*Brief Description* Perform diagnostic mappings

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Service Interface](#page-91-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

Aggregates Map Diagnostic

Aggregates [Map Diagnostic](#page-104-2)

44 of 166

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

Port(s)

[Data](#page-104-2)

[chine Extract](#page-110-2)

[Description](#page-91-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Clear Condition to

Aggregates [Associate Diag-](#page-103-4)

Aggregates [Design Diagnostic](#page-43-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This activity comprises all necessary tasks to create complete

diagnostic mappings.

[nostic Mapping](#page-103-4) [with Process](#page-103-4)

<span id="page-43-0"></span>Platform::Architecture and Design::Diagnostic Mapping

1

1

Performed by [OEM](#page-81-3) 1 Diagnostic Designer: The activity of

**Table 2.10: Create Diagnostic Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

ProcessDesign(s) and DiagnosticMapping(s).

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

*Description* This activity covers all necessary tasks to perform the diagnostic

Platform::Architecture and Design::Diagnostic Mapping

mapping, except the task which associates corresponding

design time

methods and fields.

ProcessDesigns

available at design time.

A diagnostic mapping is a formal model for the relation between the adaptive diagnostic management (module) and specific endpoints in the application software. This mapping enables the configuration of the service-oriented communication middleware, so that the service discovery can connect the corresponding endpoints correctly.

*Relation Type Related Element Mul. Note*

to Port(s)

Port(s)

(s)

Port(s)

Port(s)

to Port(s)

to Port(s)

Enable Condition

Event to Port(s)

Generic UDS Service Handler to

dicator to Port(s)

Memory Destination to Port

Operation Cycle to

Security Level to

tic Service Data Identifier to Port(s)

Storage Condition

Upload/Download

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

**Table 2.11: Design Diagnostic Mapping**

This section explains how to develop application-level software for the Adaptive Platform. First, the design of the software components is described. Based on this description, the functionality can be implemented. An overview of all relevant tasks for this use case is given in Figure [2.14.](#page-46-2) The artifact-based workflow is depicted in Figure

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Aggregates Map Diagnostic

Aggregates Map Diagnostic

Aggregates Map Diagnostic

Aggregates Map Diagnostic In-

Aggregates Map Diagnostic

Aggregates Map Diagnostic

Aggregates Map Diagnostic

Aggregates Map Diagnos-

Aggregates Map Diagnostic

Aggregates Map Diagnostic

<span id="page-44-0"></span>**2.3 Software Development**

<span id="page-44-2"></span>**2.3.1.1 Purpose**

[2.15.](#page-48-2)

45 of 166

<span id="page-44-1"></span>**2.3.1 Develop Adaptive Application Software**

<span id="page-45-5"></span>**[TR\_AMETH\_00010] Application-level Software** dAn Adaptive Application of category application-level is a collection of executables. The executables themselves can

<span id="page-45-6"></span>**[TR\_AMETH\_00011] Design of the software components** dBased on the service interfaces, the development of adaptive application software starts with the design of the software components. The software components can have an hierarchical structure. For all software components it is defined if service interfaces are required or provided. This behavior is designed by using the corresponding ports for the software compo-

<span id="page-45-2"></span>**[TR\_AMETH\_00012] Generation of the header files for service interface** dIn parallel, the header files for the service interfaces are generated. This step is independent of the design of the software component and therefore its ports. Instead, the header files are generated for all service interfaces and afterwards, the relevant ones are used

The generation includes the generation of service proxies and skeletons, which need to be implemented for a specific platform.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00066\)](#page-15-11)*

<span id="page-45-1"></span>**[TR\_AMETH\_00013] Implementation and compilation of software components** dThe generated header files are the basis for the implementation of the core functionality of a software component. Two typical use cases for the development exist that depend on the fact if the [Build Chain Configuration](#page-120-2) is known or not known and therefore if source code or object code is delivered by the application developer.c

**[TR\_AMETH\_00014] Development with knowledge of the [Build Chain Con](#page-120-2)[figuration](#page-120-2)** dIn this approach, the integrator hands over the [Build Chain Con](#page-120-2)[figuration](#page-120-2) to the software developer beforehand. The software developer can build his software component against this build chain and can deliver object code back to

<span id="page-45-4"></span>**[TR\_AMETH\_00015] Development without knowledge of the [Build Chain Con](#page-120-2)[figuration](#page-120-2)** dFor this use case, the application developer is not aware of the [Build](#page-120-2) [Chain Configuration](#page-120-2) and needs to deliver source code to the integrator. The integrator then takes over the compilation of the the software component.c*[\(RS\\_METH\\_-](#page-16-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-45-3"></span>*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00015,](#page-14-7) [RS\\_METH\\_00066,](#page-15-11) [RS\\_METH\\_00042\)](#page-15-12)*

be derived from several software components.c*[\(RS\\_METH\\_00202\)](#page-16-0)*

<span id="page-45-0"></span>**2.3.1.2 Description**

c*[\(RS\\_METH\\_00202\)](#page-16-0)*

*[00202,](#page-16-0) [RS\\_METH\\_00077\)](#page-15-13)*

46 of 166

for the development of the software component.

the integrator.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00077\)](#page-15-13)*

nents.

Software Component Object Code

Software Component Source Code

Software Component Description for Adaptive

Platform

1..\*

0..\*

1

Main Function

Develop Software Components

«nesting»

<span id="page-46-1"></span>Develop Main Function

Implement Software Component Functionality

activity, Adaptive Application Software in terms of Software Component Object Code for the Adaptive Platform is developed. In addition, the main function for the executable is developed. The integration of these is done in the proceeding step. The software component description is needed as deliverable for a later mapping of service instances to port

software

produced

1..\* Service Interfaces are the basis for the development of adaptive application

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«nesting»

«nesting»

+Application Software Developer

«output»

«output»

«output»

«output» 0..\*

<span id="page-46-0"></span>**2.3.1.3 Workflow**

Service Interface Description

1..\* «input»

Design Software Component for Adaptive Platform

«performs»

«nesting»

+Application Software Designer

*Activity* **Develop Adaptive Application Software**

prototypes. *Relation Type Related Element Mul. Note*

[Description](#page-91-2)

Consumes [Service Interface](#page-91-2)

47 of 166

Develop Adaptive Application

Tier 2

<span id="page-46-2"></span>Generate Header Files for Service Interfaces

«nesting»

**Figure 2.14: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application *Brief Description* Design and development of software components for Adaptive Platform *Description* Develop an Adaptive Application with category application-level. In this

Produces [Main Function](#page-122-2) 1 One main function per executable is

— AUTOSAR CONFIDENTIAL —

«performs»

Software

1..\* Output of component model for the software components

0..\* Compiled software components

0..\* Software components as source code

activity will probably be performed by an Application Software Developer of a Tier

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

[nent Object Code](#page-125-1)

[nent Source Code](#page-125-2)

[Component for](#page-116-2) [Adaptive Platform](#page-116-2)

*Brief Description* Implement the core functionality of an executable

[Files for Service](#page-115-4)

[ware Component](#page-116-3) [Functionality](#page-116-3)

[Components](#page-47-0)

*Activity* **Develop Software Components**

*Relation Type Related Element Mul. Note*

[Function](#page-117-2)

[Interfaces](#page-115-4)

Aggregates [Develop Main](#page-117-2)

Aggregates [Generate Header](#page-115-4)

Aggregates [Implement Soft-](#page-116-3)

48 of 166

1

<span id="page-47-0"></span>1

**Table 2.12: Develop Adaptive Application Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

> implemented and compiled. After the header files for the service interfaces are generated, the functionality can be implemented. For each executable, a main function needs to be implemented, which

> > 2 company

defines the internal communication and scheduling.

1

1

1

Performed by [Tier 2](#page-82-3) 1 Application Software Developer: This

**Table 2.13: Develop Software Components**

— AUTOSAR CONFIDENTIAL —

*Description* In this activity, the software components for one executable are

Produces [Software Compo-](#page-123-2)

Produces [Software Compo-](#page-125-1)

Produces [Software Compo-](#page-125-2)

Aggregates [Design Software](#page-116-2)

Aggregates [Develop Software](#page-47-0)

Generate Header Files for Service Interfaces

Header Files for Service Interfaces

0..\*

Compile Software Component

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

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

— AUTOSAR CONFIDENTIAL —

Software Component Source Code

1

«output»

«input»

«output»

1..\*

<span id="page-48-0"></span>**2.3.2 Develop Adaptive Platform-level Software**

The artifact workflow is depicted in Figure [2.16.](#page-49-5)

<span id="page-48-2"></span>Main Function

1

«input»

Develop Main Function

«output»

<span id="page-48-1"></span>**2.3.2.1 Purpose**

**form**

49 of 166

Platform Object Code

<span id="page-49-4"></span>1

0..1 In case standardized service interfaces are used for adaptive platform-level

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-49-3"></span>**[TR\_AMETH\_00035] Platform-level Software** dAn Adaptive Application of category platform-level is a collection of executables. The executable may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a software component model.c*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_-](#page-15-8)*

**[TR\_AMETH\_00020] Development of [Platform Object Code](#page-132-1)** dThe platform modules, which consist of an executable, need to be developed. Similar as applicationlevel software, they are later instantiated in terms of an Execution Manifest and then deployed on the machine. For each executable the corresponding main function needs

> Develop Adaptive Platformlevel Software

+Platform Software Developer

«output»

platform software modules consist of an executable and are deployed together with an Execution Manifest onto the machine (in contrast to e.g. the OS). This activity also includes the implementation of the

software

«output» 1..\*

Middleware Library Main Function

**Figure 2.16: Develop Adaptive Platform-level Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

— AUTOSAR CONFIDENTIAL —

«performs»

Tier 2

«performs»

Designer 0..1

*Activity* **Develop Adaptive Platform-level Software**

*Relation Type Related Element Mul. Note*

[dard Package](#page-90-2)

Consumes [Autosar AP Stan-](#page-90-2)

50 of 166

*Brief Description* Develop an Adaptive Software of category platform-level.

corresponding main function.

*Description* Develop an Adaptive Software of category platform-level. These

«input»

«input»

<span id="page-49-5"></span>0..\*

+Platform Software

to be developed as well.c*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_METH\\_00041\)](#page-15-8)*

<span id="page-49-0"></span>**2.3.2.2 Description**

<span id="page-49-2"></span>*[METH\\_00041\)](#page-15-8)*

<span id="page-49-1"></span>**2.3.2.3 Workflow**

Autosar AP Standard Package

Header Files

0..\* Library header files needed for compiling the adaptive platform-level software

1..\* Object code of platform module

tasks within the development of

code and the like) within the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform-level Software will probably be performed by a Platform Software Designer of a Tier 2 company

development tasks (i.e., to write source

development of Platform-level Software will probably be performed by a Platform Software Developer of a Tier 2 company

executable

*Relation Type Related Element Mul. Note*

[Code](#page-132-1)

[Header Files](#page-129-4)

Produces [Main Function](#page-122-2) 1 Main function for platform-level

Performed by [Tier 2](#page-82-3) 1 Platform Software Designer: The design

Performed by [Tier 2](#page-82-3) 1 Platform Software Developer: The real

**Table 2.14: Develop Adaptive Platform-level Software**

After the implementation and compilation of the software, it needs to be integrated into one executable. Since the executable also contains platform-specific aspects, this process step also describes other activities as e.g. the development of the serialization

<span id="page-50-4"></span>**[TR\_AMETH\_00016] Development of serialization properties** dIt needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP be-

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this [Serialization Configuration](#page-122-3), the serialization code can be generated. The serialization is developed for a dedicated

**[TR\_AMETH\_00017] Implementation of service proxies and skeletons** dThe ser[v](#page-120-3)ice proxies and skeletons, which are contained in the [Header Files for Service](#page-120-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-50-5"></span>Adaptive Platform.c*[\(RS\\_METH\\_00006,](#page-14-2) [RS\\_METH\\_00077,](#page-15-13) [RS\\_METH\\_00066\)](#page-15-11)*

for a specific platform and the implementation of the proxies and skeletons.

Consumes [Middleware Library](#page-129-4)

Produces [Platform Object](#page-132-1)

<span id="page-50-0"></span>**2.4 Integration and Deployment**

<span id="page-50-1"></span>**2.4.1 Integrate Software**

<span id="page-50-2"></span>**2.4.1.1 Purpose**

<span id="page-50-3"></span>**2.4.1.2 Description**

51 of 166

tween Classic and Adaptive Platform.

[Interfaces](#page-120-3) and used within the software components, need to be implemented. For this implementation, the serialization of data needs to be known.c*[\(RS\\_METH\\_00207\)](#page-16-5)*

<span id="page-51-1"></span>**[TR\_AMETH\_00018] Building the [\(Adaptive\) Executable](#page-121-1)** dThe (Adaptive) Executable can be built based on application-level [Software Component Ob](#page-125-1)[ject Code](#page-125-1) or platform-level [Platform Object Code](#page-132-1) together with the respective [Main Function](#page-122-2). Additionally, the [Serialization Source Code](#page-123-3) and all necessary libraries and implementations are linked to one (Adaptive) Executable.c

Integrate Software

+Software Integrator

«nesting»

«output»

«nesting»

Implement Service Proxies and

Skeletons

**Figure 2.17: Integrate the software components**

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00066,](#page-15-11) [RS\\_METH\\_00042\)](#page-15-12)*

Configure Serialization for Adaptive Platform

Tier 1

«performs»

<span id="page-51-0"></span>**2.4.1.3 Workflow**

Service Interface Description

Software Component Object Code

1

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

Build Chain Configuration

52 of 166

AUTOSAR AP R19-11

(Adaptive) Executable

Generate Serialization Code for Adaptive Platform

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Build (Adaptive) Executable

1

*Activity* **Integrate Software**

Consumes [Build Chain Con-](#page-120-2)

Consumes [Header Files for](#page-120-3)

Consumes [Platform Object](#page-132-1)

Consumes [Service Interface](#page-91-2)

Consumes [Software Compo-](#page-125-1)

Consumes [Software Compo-](#page-125-2)

Produces (Adaptive) Exe-

Aggregates Build (Adaptive)

Aggregates [Configure Serial-](#page-118-2)

Aggregates [Generate Serial-](#page-118-3)

Aggregates [Implement Service](#page-118-4)

53 of 166

*Brief Description* Integrate software to one executable

Application. *Relation Type Related Element Mul. Note*

[figuration](#page-120-2)

[Code](#page-132-1)

[Description](#page-91-2)

cutable

Executable

[Platform](#page-118-2)

[tons](#page-118-4)

[nent Object Code](#page-125-1)

[nent Source Code](#page-125-2)

[ization for Adaptive](#page-118-2)

[ization Code for](#page-118-3) [Adaptive Platform](#page-118-3)

[Proxies and Skele-](#page-118-4)

[Service Interfaces](#page-120-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Integration::Integrate Software

and skeletons and necessary middleware libraries.

<span id="page-52-0"></span>integrated into one executable. For this step, several other artifacts may be necessary, as the serialization code, the implemented proxies

Several executables can later be packaged into an Adaptive AUTOSAR

1 Needed for linking all artifacts

0..\* Proxies and skeletons to be implemented

0..\* Object code for platform-level executable

0..\* Needed for defining the serialization

0..\* Object code for application-level

0..\* Source code for application-level

1 Software is integrated into one

probably be performed by a Software Integrator of a Tier 1 company

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable

executable

executable

1

1

1

1

Performed by [Tier 1](#page-82-2) 1 Software Integrator: This activity will

**Table 2.15: Integrate Software**

— AUTOSAR CONFIDENTIAL —

*Description* In this activity, the compiled software and one main function are

Consumes [Main Function](#page-122-2) 1 One main function per executable

Service Interface Description

1..\*

Generate Serialization Code for Adaptive Platform

0..1

«input»

**Figure 2.18: Workflow for integrating the software**

As outlined in [\[TR\\_AMETH\\_00003\]](#page-24-1), the definition and configuration is subdivided into two process steps. This section here will deal with the second one, the activities and tasks necessary for the configuration of a real adaptive ECU in order to obtain a com-

— AUTOSAR CONFIDENTIAL —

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

<span id="page-53-0"></span>**2.4.2 Define and configure a Machine**

plete [Machine Manifest](#page-131-2).

54 of 166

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

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Software Component Object Code

0..\*

0..\*

1

(Adaptive) Executable

Platform Object Code

Header Files for Service Interfaces

1..\* «input»

This subsection describes some preparatory activities towards the real configuration

<span id="page-54-1"></span>**[TR\_AMETH\_00019] Description of the Adaptive Platform** dAs a first preparatory step, the available hardware elements of the particular Adaptive Platform need to be specified. This can be done by means of the [ECU Resources Description](#page-130-1) which enables to describe all hardware elements, like processing units, memories, sensors,

**[TR\_AMETH\_00034] Select the [Operating System for Adaptive Platform](#page-133-3)** dFurthermore, an operating system (OS) needs to be selected for a particular Adaptive Platform and assembled. To that, it might be necessary to port or at least to adjust the

The OS for the Adaptive Platform is a platform module not having an [Execution Man](#page-137-0)[ifest](#page-137-0). Note, that its development workflow will differ from the workflow of platform-

[11](#page-54-4)

Operating System for Adaptive

Platform::Deployment::Define and Configure Machine::Develop

platform modules as the OS is different to the workflow of platform-level applications, which will be instantiated with an Execution Manifest.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-54-3"></span>Platform

1

**Figure 2.19: Select the OS Distribution**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

— AUTOSAR CONFIDENTIAL —

*Description* Select an operating system and assemble it. The workflow for the

<span id="page-54-2"></span>ECU resources can be specified based on the ECU Resource Template [\[7\]](#page-10-6).

actuators or pins.c*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_METH\\_00041\)](#page-15-8)*

level software.c*[\(RS\\_METH\\_00207,](#page-16-5) [RS\\_METH\\_00041\)](#page-15-8)*

Select OS Distribution

Platform Software *Brief Description* Select and assemble an operating system

<span id="page-54-4"></span><sup>11</sup>see section [2.3.2](#page-48-0) for platform-level software development workflow details.

*Relation Type Related Element Mul. Note*

*Activity* **Select OS Distribution**

«output»

<span id="page-54-0"></span>**2.4.2.1 Preparatory steps**

**2.4.2.1.1 Purpose**

step of the machine.

**2.4.2.1.2 Description**

OS for the specific hardware.

**2.4.2.1.3 Workflow**

55 of 166

1 Selected OS distribution

*Relation Type Related Element Mul. Note*

[form](#page-133-3)

[for Adaptive Plat-](#page-133-3)

**Table 2.16: Select OS Distribution**

The machine describes the computing resource on which the Adaptive AUTOSAR Soft-

Based on the assumptions of [\[TR\\_AMETH\\_00003\]](#page-24-1), this use case describes all definition and configuration activities for the machine, independent of the deployment information of applications or service instances. All produced content will be part of the

The overview of inputs, outputs and all tasks is given in Figure [2.20.](#page-57-1) The workflow is

<span id="page-55-1"></span>**[TR\_AMETH\_00022] Definition of function group states and per-state timeouts** dThe configuration of a machine includes the definition of function group states and

A function group on a machine can have several states, in which functionally coherent processes will be activated or deactivated. These states need to be defined and can then be used for the start-up configuration of a process, which might depend on the

It is possible to define timeouts by means of [Per State Timeouts](#page-134-4) for specific func-

<span id="page-55-4"></span>**[TR\_AMETH\_00217] Definition of resources** dThe configuration of a machine may include the definition of resources. Based on the [ECU Resources Description](#page-130-1) (as an input), available hardware resources for a machine can be described .c*[\(RS\\_-](#page-16-1)*

**[TR\_AMETH\_00216] Map Processes to a particular machine** dThe configuration of the machine includes the mapping of Processes to a particular machine via [Process](#page-133-4) [to Machine Mapping](#page-133-4), assuming that one [Process](#page-137-2) shall only be mapped once, to

To perform this, a list of Processes supposed to run on the machine is required as

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tion group states.c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

Produces [Operating System](#page-133-3)

<span id="page-55-0"></span>**2.4.2.2 Configure the Machine**

**2.4.2.2.1 Purpose**

ware Stack is executed.

[Machine Manifest](#page-131-2).

described in Figure [2.21.](#page-59-0)

**2.4.2.2.2 Description**

per-state timeouts.

function group states.

exactly one machine.

56 of 166

<span id="page-55-3"></span>*[METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

<span id="page-55-2"></span>input.c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

**[TR\_AMETH\_00023] Configuration of the operating system** dThe configuration of the operating system is defined via the AdaptiveModuleInstantiation meta class. For a specific instantiation of the operating system, resource groups as well as the supported

<span id="page-56-0"></span>**[TR\_AMETH\_00214] Configuration of Platform Services** dThe configuration of a machine includes the machine-specific configuration of Adaptive Platform Services,

<span id="page-56-1"></span>**[TR\_AMETH\_00215] Configuration of Platform Foundation Modules** dBeside the configuration of the Operating System, the configuration of a machine also includes the machine-specific configuration of the Adaptive Platform Foundation Modules, like

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

timer granularity can be defined.c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

like the machine-specific configuration of

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

the machine-specific configuration of

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

• the Log & Trace module

• the NM module

• DoIP

57 of 166

Machine Manifest

1

«inoutput»

«performs»

Map Process To Machine

«nesting»

0..1 All resources which are available for the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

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

<span id="page-57-0"></span>Configure DoIP Configure NM module

Platform::Deployment::Define and Configure Machine::Machine

do not depend on deployment information of applications or service instances. This includes the configuration for the communication on the network based on service discovery, the description of all function

The Machine Manifest will be completed in the activity Finalize

ECU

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

**Figure 2.20: Define and Configure Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* The activity describes tasks for the configuration of the machine, which

group states and the available resources.

— AUTOSAR CONFIDENTIAL —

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

*Brief Description* Create a Machine Manifest

*Relation Type Related Element Mul. Note*

[Description](#page-130-1)

Consumes [ECU Resources](#page-130-1)

58 of 166

«nesting»

«nesting» 0..\*

<span id="page-57-1"></span>Configure Log and Trace module

Configuration

machine configuration.

Platform

*Activity* **Define machine**

connections and service discovery network exchange of a Machine

configuration settings for one Machine

probably be performed by a Machine Integrator of a Tier 1 company

<span id="page-58-0"></span>activity could also be performed by a Machine Integrator of a Tier 2 company

configuration settings for one Machine

probably be performed by a Machine Integrator of a Tier 1 company

activity could also be performed by a Machine Integrator of a Tier 2 company

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[Groups](#page-127-3)

[HW Resources](#page-126-4)

[outs](#page-127-4)

*Activity* **Finalize machine configuration**

*Relation Type Related Element Mul. Note*

[form](#page-133-3)

[Machine](#page-127-5)

*Brief Description* Finalize a Machine Manifest

Consumes [Operating System](#page-133-3)

Aggregates [Configure Adaptive](#page-59-1)

Aggregates [Map Process To](#page-127-5)

59 of 166

Configuration

[for Adaptive Plat-](#page-133-3)

[Autosar Modules](#page-59-1) [and Platform](#page-59-1)

Aggregates [Define Function](#page-127-3)

Aggregates [Define State Time-](#page-127-4)

Aggregates [Describe Available](#page-126-4)

Consumes [Machine Design](#page-102-2) 1 Configuration settings of the network

Produces [Machine Manifest](#page-131-2) 1 The machine manifest describes all the

Performed by [Tier 1](#page-82-2) 0..1 Machine Integrator: This activity will

Performed by [Tier 2](#page-82-3) 0..1 Machine Integrator: Alternatively, this

**Table 2.17: Define machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* The activity describes tasks to complete the configuration of the

as well as the mapping of processes.

Consumes [Process](#page-137-2) 0..\* Processes dedicated to run Executables

In/out [Machine Manifest](#page-131-2) 1 The machine manifest describes all the

Performed by [Tier 1](#page-82-2) 0..1 Machine Integrator: This activity will

Performed by [Tier 2](#page-82-3) 0..1 Machine Integrator: Alternatively, this

**Table 2.18: Finalize machine configuration**

— AUTOSAR CONFIDENTIAL —

1

1

Platform::Deployment::Define and Configure Machine::Machine

machine with the configuration of the OS and other platform modules

1 OS to be configured

on a Machine

1

1

1

*Activity* **Configure Adaptive Autosar Modules and Platform**

Configuration

[Trace module](#page-128-4)

[Adaptive Platform](#page-128-5)

Operating System for Adaptive Platform

Adaptive Platform

Process

ECU Resources Description

1..\*

Machine Design

0..1 «input»

0..1 «input» 0..1 «input»

1 «input»

1 «input»

1 «input»

*Relation Type Related Element Mul. Note*

[module](#page-129-5)

Aggregates [Configure DoIP](#page-128-3) 1 Aggregates [Configure Log and](#page-128-4)

Aggregates [Configure NM](#page-129-5)

Aggregates [Configure OS for](#page-128-5)

non-OS modules.

*Brief Description*

«SPEM\_Ta... Define ECU Description (from Tasks)

60 of 166

«output»

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Configure individual Adaptive Autosar modules, i.e., the OS as well as

1

1

1

**Table 2.19: Configure Adaptive Autosar Modules and Platform**

Map Process To Machine

Describe Available HW Resources

> Configure Log and Trace module

«output»

«output»

«output»

«output»

«output»

«output»

Configure DoIP

Configure NM module

<span id="page-59-0"></span>**Figure 2.21: Workflow for defining and configuring an machine**

— AUTOSAR CONFIDENTIAL —

Configure OS for

Platform::Deployment::Define and Configure Machine::Machine

<span id="page-59-1"></span>AUTOSAR AP R19-11

Machine Manifest

1

0..1

1..\*

«nesting»

1

Per State Timeouts

Process to Machine Mapping

Define Function Groups Define State Timeouts

«output»

Function Groups

«nesting»

1 «nesting»

0..1

0..1

0..1

0..1

0..1

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«output»

«input»

<span id="page-60-0"></span>**2.4.3 Create Execution Manifest**

This use case defines all tasks, which are necessary in order to instantiate the (Adaptive) Executable. For on overview see Figure [2.22.](#page-61-2) The workflow is given in

<span id="page-60-3"></span>**[TR\_AMETH\_00024] Instantiation of [\(Adaptive\) Executable](#page-121-1)** dDefine the instantiation of an (Adaptive) Executable on a specific machine in terms of a process. One executable can be instantiated several times and in different ways, e.g. varying in the definition of the startup behavior. This results in several processes.c*[\(RS\\_METH\\_-](#page-16-2)*

**[TR\_AMETH\_00025] Definition of startup behavior of a process** dFor each process the startup behavior can depend on function group states. Therefore, the process might have a different startup behavior in one function group state compared to a second function group state. This behavior can e.g. vary in terms of the scheduling priority

<span id="page-60-5"></span>**[TR\_AMETH\_00026] Definition of [Execution Manifest](#page-137-0)** dThe [Execution Man](#page-137-0)[ifest](#page-137-0) aggregates the process and its startup configuration. Therefore, one [Execu-](#page-137-0)

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

or the execution dependencies to other processes.c*[\(RS\\_METH\\_00203\)](#page-16-2)*

[tion Manifest](#page-137-0) is defined per process.c*[\(RS\\_METH\\_00203\)](#page-16-2)*

<span id="page-60-1"></span>**2.4.3.1 Purpose**

<span id="page-60-2"></span>**2.4.3.2 Description**

<span id="page-60-4"></span>*[00203,](#page-16-2) [RS\\_METH\\_00077\)](#page-15-13)*

Figure [2.23.](#page-62-4)

61 of 166

Create Execution Manifest

«output»

<span id="page-61-1"></span>Define Startup Configuration

instantiated several times, which results in multiple processes for one executable. One Execution Manifest is defined per process and contains all its attributes including startup configuration and execution

several times

machine

executable

«nesting» «nesting»

<span id="page-61-2"></span>Associate Process with ProcessDesign

**Figure 2.22: Create an Execution Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Execution Manifest

*Description* In this activity, the processes are defined. One executable can be

Consumes [Machine Manifest](#page-131-2) 1 Instantiation is defined on one specific

Produces [Execution Manifest](#page-137-0) 1..\* One execution manifest per instantiated

1

1

1

Performed by [Tier 1](#page-82-2) 1 Software Integrator: This activity will

— AUTOSAR CONFIDENTIAL —

«nesting»

Tier 1

«performs»

+Software Integrator

Define Execution Dependencies

1 One executable can be instantiated

probably be performed by a Software Integrator of a Tier 1 company

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\*

Execution Manifest

<span id="page-61-0"></span>**2.4.3.3 Workflow**

(Adaptive) Executable

1 «input»

Machine Manifest

Define Process

*Activity* **Create Execution Manifest**

1«input»

«nesting»

*Brief Description* Instantiation-specific configuration of executable

dependencies.

[cess with Process](#page-136-3)

[Dependencies](#page-135-2)

[Configuration](#page-135-4)

*Relation Type Related Element Mul. Note*

cutable

[Design](#page-136-3)

Consumes (Adaptive) Exe-

Aggregates [Associate Pro-](#page-136-3)

Aggregates [Define Execution](#page-135-2)

62 of 166

Aggregates [Define Process](#page-135-3) 1 Aggregates [Define Startup](#page-135-4)

Define Execution Dependencies

Associate Process with ProcessDesign

1..\*

Process Design

«input»

1

*Relation Type Related Element Mul. Note*

«input»

«output»

<span id="page-62-0"></span>**2.4.4 Define and Configure Service Instances**

individual transport layer binding of the service interface.

1 «input»

Define Startup Configuration

<span id="page-62-1"></span>**2.4.4.1 Purpose**

<span id="page-62-2"></span>**2.4.4.2 Description**

63 of 166

(Adaptive) Executable

1 «input»

**Table 2.20: Create Execution Manifest**

<span id="page-62-4"></span>Mode-dependent Startup Configuration

**Figure 2.23: Workflow for defining a Process**

This use case describes the definition and configuration of service instances in the system. For an overview of all tasks see Figure [2.24.](#page-64-2) For the workflow see Figure

<span id="page-62-3"></span>**[TR\_AMETH\_00027] Configuration of Service Interface Deployment** dThe system responsible specifies in [Service Interface Deployment Configuration](#page-142-3) how the service interfaces shall be deployed. This includes the properties describing the

E.g. for SOME/IP deployment, an ID for each service interface is defined. This ID needs to be unique in the system. Additionally methodID, eventID as well as event

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[2.25.](#page-66-2) The outcome of this activity is the [Service Instance Manifest](#page-144-1).

1..\*

1

«output»

«input»

«input»

1..\* «output» 1

1..\* «input»

1

1..\*

Define Process

Process

1

«output»

Machine Manifest

1..\*

[14](#page-63-5)

[15](#page-63-6)

groups are defined unambiguously in the scope of the SOME/IP service interface de-

<span id="page-63-2"></span>**[TR\_AMETH\_00028] Configuration of Service Instances** dAfterwards, the system responsible defines instances of the deployed service interfaces and decides whether the service instance is provided or consumed. In order to set up the serviceoriented communication [Service Instance Configuration](#page-143-3) includes properties

E.g. for SOME/IP, an ID for each provided service instance is defined. This ID needs to be unique in the system (and should be globally unambiguous). For required service instances SOME/IP allows to specify optionally a required service instance ID (which ofcourse should be provided somewhere).c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203\)](#page-16-2)*

<span id="page-63-0"></span>**[TR\_AMETH\_00029] Mapping of Service Instances to Machine** dThe service instances will be deployed to a Machine (i.e. a Adaptive Platform instance) that will execute the service instance. This [Service Instance To Machine Mapping](#page-143-4) in-

E.g. for SOME/IP, the TP and IP configuration for the client and the server are de-

<span id="page-63-1"></span>**[TR\_AMETH\_00033] Mapping of Service Instances to Port Prototypes** dIn addition, the service instances need to be mapped to their representation in the application (i.e. to instances of port prototypes) via the [Service Instance To Port Prototype](#page-144-2) [Mapping](#page-144-2). This mapping is necessary in order to ensure a unique relationship between locally implemented service instances within the application and global service instances available on the network. The [Service Instance To Port Prototype](#page-144-2)

E.g. for SOME/IP the provided (and optionally also required) service instance IDs are

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

scribed.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203,](#page-16-2) [RS\\_METH\\_00078\)](#page-15-5)*

specified.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203,](#page-16-2) [RS\\_METH\\_00078\)](#page-15-5)*

[12](#page-63-3)

ployment.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203\)](#page-16-2)*

for search or offer criteria.

<span id="page-63-6"></span><span id="page-63-5"></span><span id="page-63-4"></span><span id="page-63-3"></span>see [3.10.2.1](#page-142-2) see [3.10.2.2](#page-143-0) see [3.10.1.5](#page-142-0) see [3.10.1.4](#page-141-1)

64 of 166

cludes technology specific properties.

[Mapping](#page-144-2) includes technology specific properties.

AUTOSAR AP R19-11

[13](#page-63-4)

Define and Configure Service Instances

Define and Configure Service Instance

**Figure 2.24: Define and Configure Service Instances**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Brief Description* Configuration of service interface deployment and service instances *Description* This activity covers the configuration of the service interfaces for the

Consumes [Machine Design](#page-102-2) 1 Service instances will be mapped to

Platform::Deployment::Service Instance Definition

1

— AUTOSAR CONFIDENTIAL —

«nesting»

<span id="page-64-1"></span>Define SOME/IP Timing

used network layer, independent of any instantiation on the one hand as well as the definition and configuration of service instances on the

machine

to be configured

Design Service Topology

OEM Tier 1

«nesting»

«output»

Map Service Instance to Port Prototype

1 Deployment of service interfaces needs

1..\* Contains all configuration settings for the service instance on a specific machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Used to map the service instances to ports of a software component

«performs» +Software Integrator

1..\*

<span id="page-64-0"></span>**2.4.4.3 Workflow**

Service Interface Description

1

1

Software Component Description for Adaptive

Machine Design

1

Platform

Map Service Instance to

<span id="page-64-2"></span>Configure Service Interface Deployment

*Activity* **Define and Configure Service Instances**

other. *Relation Type Related Element Mul. Note*

[Description](#page-91-2)

[form](#page-123-2)

[Manifest](#page-144-1)

[Topology](#page-65-0)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Service Interface](#page-91-2)

Consumes [Software Compo-](#page-123-2)

Produces [Service Instance](#page-144-1)

Aggregates [Design Service](#page-65-0)

65 of 166

«nesting»

«nesting» «nesting»

«performs»

«nesting»

1 +Service Topology Designer

«input»

«input»

«input»

Machine

«SPEM\_ParameterIn»

AUTOSAR AP R19-11

Service Instance Manifest

will probably be performed by a Service

Topology Designer of an OEM

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[totype](#page-141-2)

*Relation Type Related Element Mul. Note*

[Timing](#page-141-3)

[stance](#page-140-2)

*Activity* **Design Service Topology**

*Brief Description* Design Service Topology

Aggregates [Configure Ser-](#page-140-1)

Aggregates [Define SOME/IP](#page-141-3)

Aggregates [Define and Con-](#page-140-2)

Aggregates [Map Service In-](#page-142-4)

66 of 166

[stance to Port Pro-](#page-141-2)

of a network topology

[vice Interface](#page-140-1) [Deployment](#page-140-1)

[figure Service In-](#page-140-2)

[stance to Machine](#page-142-4)

<span id="page-65-0"></span>1

**Table 2.21: Define and Configure Service Instances**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This activity subsumed all design tasks which are related to the design

Platform::Deployment::Service Instance Definition

1

1

1

1

Performed by [OEM](#page-81-3) 1 Service Topology Designer: This activity

**Table 2.22: Design Service Topology**

— AUTOSAR CONFIDENTIAL —

Aggregates [Map Service In-](#page-141-2)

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

Software Component Description for Adaptive

1

«input»

Platform

«output»

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Service Interface Deployment Configuration

Configure Service Interface Deployment

«output»

«input»

«output»

1

1

Define SOME/IP Timing

«nesting»

Service Instance Manifest

**Figure 2.25: Workflow for defining and configuring service instances**

This activity describes how a machine is set up so that software can be deployed onto

— AUTOSAR CONFIDENTIAL —

Map Service Instance to Machine

«input»

«nesting»

«nesting»

**Disclaimer**: the content of this section is under discussion.

Machine Design

1

«SPEM\_ParameterIn»

«output»

Service Instance To Machine Mapping

<span id="page-66-2"></span>«nesting»

<span id="page-66-0"></span>**2.4.5 Set up an initial Machine**

<span id="page-66-1"></span>**2.4.5.1 Purpose**

it.

67 of 166

1

Service Interface Description

1

«input»

AUTOSAR AP R19-11

Map Service Instance to Port Prototype

Service Instance To Port Prototype Mapping

1

<span id="page-67-1"></span>**[TR\_AMETH\_00031] Setting up an initial machine** dThe aim of this activity is to obtain a machine that is initially set up. 'Initially set up' means here, that the machine is able to upload and install additional software by means of [Software Package](#page-150-1)s. For this purpose at least the Platform module UCM and dependent modules (like the diagnostic communication module) need to run on the initially set up machine. Thus,

1. Install the selected Operating System on the selected target (machine).

In order to be able to execute this activity, the following inputs are necessary:

• A selected [Operating System for Adaptive Platform](#page-133-3)

• Possibly, design artifacts like the [Machine Design](#page-102-2)

• The configuration settings by means of the [Machine Manifest](#page-131-2)

2. Install all necessary Platform modules on top of the installed OS in order to be able to perform the upload and the installation of additional application software

• The Executables of the Platform and Application modules which shall be installed

• Execution Manifests and Service Instance Manifests of the Platform and Applica-

• Possibly, diagnostic information by means of the [Diagnostic Machine Ex](#page-110-2)[tract](#page-110-2) since the upload and installation process may use the diagnostic environ-

Figure [2.26](#page-68-2) shows the aforementioned; illustrating the relations of the involved entities.

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-67-0"></span>**2.4.5.2 Description**

ment

68 of 166

this activity will (at least) include the following tasks:

by means of [Software Package](#page-150-1)s.

tion modules which shall be installed

c*[\(RS\\_METH\\_00205,](#page-16-4) [RS\\_METH\\_00204\)](#page-16-1)*

Set Up Initial Machine Configured Machine on

«output» 1

«performs»

+Machine Integrator

Platform::Deployment::Define and Configure Machine::Setup Machine

(e.g., UCM) on the machine. The configuration settings are given by the Machine Manifest. In addition, the network connections as well as

> 0..\* Executables of those Platform modules and Adaptive Applications that should run on a initially configured machine. Beside the OS, at least the UCM and connected Platform modules (e.g., a diagnostic communication manager) need to be installed in order to be able to

> > upload other software.

0..1 Diagnostic extract for a Machine

the desired adaptive application

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

(instances or Processes) on a Machine

0..1

Tier 1 Tier 2

«performs» +Machine Integrator

0..1

Adaptive ECU

<span id="page-68-0"></span>**2.4.5.3 Workflow**

Machine Manifest

Operating System for Adaptive Platform

Diagnostic Machine Extract

Service Instance Manifest

0..\*

0..\*

*Activity* **Set Up Initial Machine**

Consumes (Adaptive) Exe-

Consumes [Diagnostic Ma-](#page-110-2)

69 of 166

*Relation Type Related Element Mul. Note*

cutable

[chine Extract](#page-110-2)

0..\*

1

1

0..1

Execution Manifest

(Adaptive) Executable

<span id="page-68-2"></span><span id="page-68-1"></span>Uploadable Design Artifacts

*Brief Description* Set up the machine based on the machine manifest

function groups are set up.

0..1

«input»

**Figure 2.26: Set up initial machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* Configure and install the OS and other necessary platform modules

Consumes [Execution Manifest](#page-137-0) 0..\* All Execution Manifests needed to run

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

«input»

«input»

«input»

*Relation Type Related Element Mul. Note*

[form](#page-133-3)

[Manifest](#page-144-1)

[Artifacts](#page-153-1)

[ECU](#page-131-3)

**Disclaimer**: the content of this section is under discussion.

[for Adaptive Plat-](#page-133-3)

[chine on Adaptive](#page-131-3)

Consumes [Operating System](#page-133-3)

Consumes [Service Instance](#page-144-1)

Consumes [Uploadable Design](#page-153-1)

Produces [Configured Ma-](#page-131-3)

<span id="page-69-0"></span>**2.4.6 Create [Software Package](#page-150-1)s**

<span id="page-69-1"></span>**2.4.6.1 Purpose**

<span id="page-69-2"></span>**2.4.6.2 Description**

70 of 166

Consumes [Machine Manifest](#page-131-2) 1 Containing all configuration settings for

Performed by [Tier 1](#page-82-2) 0..1 Machine Integrator: This activity will

Performed by [Tier 2](#page-82-3) 0..1 Machine Integrator: Alternatively, this

**Table 2.23: Set Up Initial Machine**

This use case comprises all activities and tasks to specify [Software Package](#page-150-1)s.

The AUTOSAR Adaptive Platform offers the ability to upload software onto machines

According to the glossary [\[8\]](#page-10-7), [Software Package](#page-150-1)s are the units for deployment onto machines (AUTOSAR Adaptive Platform instances). In this respect, they are inputs for

• a bundle of the actual software artifacts, referred to as [Software Cluster](#page-151-2) here

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

(AUTOSAR Adaptive Platform instances) without to reflash everything.

and processed by the Adaptive Platform Service [UCM](#page-13-8).

In fact, a [Software Package](#page-150-1) consists of two main parts:

the Machine

1 OS to be installed on machine

0..\* All Service Instance Manifests needed to run the desired adaptive application (instances or Processes) on a Machine

which are not part of an Application or

1 Machine is configured and software can

probably be performed by a Machine Integrator of a Tier 1 company

activity could also be performed by a Machine Integrator of a Tier 2 company

0..1 Optional input: Additional design data

Machine Manifest

now be deployed

• corresponding model data needed to control the upload and installation process of this [Software Cluster](#page-151-2) executed by the [UCM](#page-13-8) [\[9\]](#page-10-8), referred to as [Software](#page-151-3)

Thus, from an [UCM](#page-13-8) point of view, the term [Software Cluster](#page-151-2) identifies a bundle of software artifacts that are uploaded together in order to be installed by the [UCM](#page-13-8). In general, a [Software Cluster](#page-151-2) may contain Executables, [Execution Manifest](#page-137-0)s, [Service Instance Manifest](#page-144-1)s, [Machine Manifest](#page-131-2)s and other development artifacts. It should be mentioned, that a [Software Cluster](#page-151-2) may be structured into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of update and to enable the execution of update campaigns (see details in [\[9\]](#page-10-8)).

Otherwise, the term [Software Cluster](#page-151-2) may also refer to a set of installed software entities (processes that run Executables, data or manifests) which form a logical group and which are addressable by the diagnostic management by a shared diagnos-

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software entities addressed by the same

A [Software Cluster](#page-151-2) (in the [UCM](#page-13-8) sense) is described by its model, collected in the [Software Package Manifest](#page-151-3). The root-element of this description is called [Software Cluster](#page-151-2) (category ROOT\_SOFTWARE\_CLUSTER) [\[6\]](#page-10-5). From a model point of view, the sub-blocks, mentioned above, can be expressed likewise by the same meta model element SoftwareCluster, but in the role subSoftwareCluster (or

The meta model supports also the expression of dependencies between SoftwareClusters or subSoftwareClusters [\[6\]](#page-10-5), the assignment of a diagnostic address for SoftwareCluster of category ROOT\_SOFTWARE\_CLUSTER and, of course, information about which artifact belongs to which SoftwareCluster. See [\[6\]](#page-10-5) for a

In general, it might be useful for integrator to store incoming artifacts as well as assembled [Software Cluster](#page-151-2)s into repository and manage them by some sort of data

Note, that the real format of the [Software Package](#page-150-1) is implementation specific and

**[TR\_AMETH\_00206] Create a [Software Package](#page-150-1)** dThe following activities/tasks

• Collect all software artifacts that belong to a [Software Cluster](#page-151-2), structure and

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Model dependencies between [Software Cluster](#page-151-2) of any category

[Package Manifest](#page-151-3) here

category SUB\_SOFTWARE\_CLUSTER) [\[6\]](#page-10-5).

deeper insight into the respective modeling.

are needed in order to obtain a [Software Package](#page-150-1):

• Create an initial [Software Package Manifest](#page-151-3)

<span id="page-70-0"></span>not covered by any specification [\[9\]](#page-10-8).

• Develop installation instructions

model them

tic address.

base.

71 of 166

diagnostic address.

• Create the [Software Package](#page-150-1)

[16](#page-71-0)

• Identify necessary (software) artifacts

*Clusters* and versions)

accordingly

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

sub-tasks:

72 of 166

• Manage the data base of [Software Cluster](#page-151-2)s (of any category)

internal and external dependencies of [Software Cluster](#page-151-2)s.

company is responsible for the integration and deployment processes.

[ter Design](#page-149-2) into the newly created [Software Package Manifest](#page-151-3).c*()*

[Package](#page-150-1), also with respect to their versions

• Collect belonging (software) artifacts of *Sub Software Cluster*s

<span id="page-71-0"></span><sup>16</sup>Figure [2.27](#page-74-2) shows the corresponding input and output deliverables.

One input of this activity is the deliverable [Software Cluster Design](#page-149-2) based on the meta model element SoftwareClusterDesign [\[6\]](#page-10-5). The deliverable [Software](#page-149-2) [Cluster Design](#page-149-2) contains the requirements that have initially been formulated by an OEM. The formal structure of the SoftwareClusterDesign is similar to SoftwareCluster [\[6\]](#page-10-5). Thus, by means of this, the OEM is able to define the composition and structure of [Software Cluster](#page-151-2)s, dedicated diagnostic addresses as well as

The clear separation of the meta model elements SoftwareCluster and SoftwareClusterDesign is motivated from a methodology point of view, because different parties are involved at different design stages. To specify requirements for the structure of [Software Package](#page-150-1)s is the genuine interest of an OEM, because he knows best about its IT- and vehicle infrastructure, whereas (most probably) a [Tier 1](#page-82-2)

<span id="page-71-2"></span>**[TR\_AMETH\_00218] Create an initial [Software Package Manifest](#page-151-3)** dThe main input for this step are the requirements of the OEM given by means of [Software](#page-149-2) [Cluster Design](#page-149-2). Thus, this task is about to create an new [Software Package](#page-151-3) [Manifest](#page-151-3) and to transfer the structure and the entries of the given [Software Clus-](#page-149-2)

<span id="page-71-1"></span>**[TR\_AMETH\_00219] Collect all software artifacts that belong to a [Software](#page-151-2) [Cluster](#page-151-2), structure and model them** dOn base of the [Software Cluster Design](#page-149-2) o the newly created [Software Package Manifest](#page-151-3), this step includes the following

**–** Identify necessary (software) artifacts in order to build the [Software](#page-150-1)

**–** Check, whether there are deviations between the required and actual sets of *Sub Software Cluster*s (by means of the aggregated artifacts and versions) , if necessary solve them and re-model the [Software Package Manifest](#page-151-3)

**–** Check, whether there are discrepancies between the required and actual set of the (root) [Software Cluster](#page-151-2) (by means of its aggregated *Sub Software*

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**–** Collect belonging (software) artifacts of *Sub Software Cluster*s into separate baskets ((Sub) Software Cluster Groups) in order to prepare the fi-

<span id="page-72-0"></span>**[TR\_AMETH\_00220] Model dependencies between [Software Cluster](#page-151-2)s of any category** dDependencies between [Software Cluster](#page-151-2)s of the same or different categories may already be given by the requirements of an [OEM](#page-81-3) by means of a SoftwareClusterDesign. Dependencies to [Software Cluster](#page-151-2)s are specified by

Therefore, the respective SoftwareClusterDesign is will be one input for this ac-

However, dependencies may change during the development process and the activity

Thus, this task describes the handling of dependencies by at least the following sub-

• Check, whether the dependencies between [Software Cluster](#page-151-2)s of the same or different categories, given by the respective SoftwareClusterDesign are

• Determine changes between the actual and required dependencies between

• If necessary, re-model the [Software Package Manifest](#page-151-3) in accordance with

<span id="page-72-1"></span>**[TR\_AMETH\_00221] Develop installation instructions** dInstallation instruction control the behavior of the [UCM](#page-13-8) during the update of [Software Package](#page-150-1)s. Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation instructions are defined per [Software Cluster](#page-151-2), independent of its category. For

• Specify installation instructions per [Software Cluster](#page-151-2) (of any category)

The particular installation instructions are part of the [Software Package Mani-](#page-151-3)

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

nal step of creating the [Software Package](#page-150-1)

**–** Execute a receiving inspection (optional)

**–** Store incoming artifacts into a repository

means of their identification (name) and version.

[Software Cluster](#page-151-2)s of any category

the outcomes of the both tasks above

Thus, this task may includes the sub-tasks:

• Develop update campaigns (optional)

c*()*

tivity.

tasks:

c*()*

needs to consider it.

still valid

details, see [\[9\]](#page-10-8).

[fest](#page-151-3).

73 of 166

<span id="page-72-2"></span>c*()*

**[TR\_AMETH\_00222] Create the [Software Package](#page-150-1)** dThe format of the [Software](#page-150-1) [Package](#page-150-1) as well as the update strategy, i.e., whether you go for a complete or a delta update are implementation specific. Both issues will not be specified by AUTOSAR.

Thus, this activity handles the compilation of [Software Cluster](#page-151-2) and [Software](#page-151-3)

Since AUTOSAR does not specify how the [Software Package](#page-150-1) looks like, the breakdown of this activity into tasks is also specific to particular [OEM](#page-81-3)s and their suppliers.

<span id="page-73-0"></span>**[TR\_AMETH\_00223] Manage the data base of [Software Cluster](#page-151-2)s (of any category)** dA general activity may be the management of the data base of [Software](#page-151-2)

It is assumed that this activity is also specific to particular [OEM](#page-81-3)s/suppliers. Therefore a

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Cluster](#page-151-2)s with respect to all their versions, dependencies and further aspects.

more fine-granular task structure will not be specified here.c*()*

[Package Manifest](#page-151-3) into a [Software Package](#page-150-1).

c*()*

74 of 166

Configured Machine on Adaptive ECU

check\_consistency

«SPEM\_Ta... Model dependencies between Software Clusters of any category (from Tasks)

«nesting»

<span id="page-74-2"></span><span id="page-74-1"></span>Collect belonging (software) artifacts of Sub Software Clusters

**Figure 2.27: Create a Software Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* This activity describes the creation of a Software Package.

Consumes [Execution Manifest](#page-137-0) 0..\* Several processes can be deployed

— AUTOSAR CONFIDENTIAL —

«nesting»

Collect all software artifacts that belong to a Software Cluster

«input»

«nesting»

«nesting»

«input»

«input»

«input»

«input»

0..\* «input»

Create Software Package

«SPEM\_Ta... Create installation instructions (from Tasks)

«nesting»

Compile the Software Package

0..\* Executables of deployed processes

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1 Diagnostic extract for a Machine

«nesting»

Tier 1

«performs»

+Software Deployment Integrator

<span id="page-74-0"></span>**2.4.6.3 Workflow**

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

*Activity* **Create Software Package**

*Brief Description* Create a Software Package

Consumes (Adaptive) Exe-

Consumes [Diagnostic Ma-](#page-110-2)

75 of 166

*Relation Type Related Element Mul. Note*

cutable

[chine Extract](#page-110-2)

AUTOSAR AP R19-11

Software Package

«nesting»

«output» 1

Manage the data base of Software Clusters (of any category)

0..\* Several service instance manifests can

1 Requirements of the OEM wrt. package structure and parameters given by means of the meta model element

SoftwareClusterDesign.

Machine Manifest

defined

0..1 Optional input: Additional design data

which are not part of an Application or

activity will probably be performed by a Software Deployment Integrator of a Tier

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

be deployed

*Relation Type Related Element Mul. Note*

[Manifest](#page-144-1)

[Design](#page-149-2)

[Artifacts](#page-153-1)

[Cluster](#page-76-0)

[Manifest](#page-146-1)

[instructions](#page-148-1)

category)

[ware Package](#page-76-1)

[artifacts that be](#page-76-0)[long to a Software](#page-76-0)

[Software Package](#page-146-1)

base of Software Clusters (of any

[cies between Soft](#page-148-2)[ware Clusters of](#page-148-2) [any category](#page-148-2)

Produces [Software Package](#page-150-1) 1 Software Package for deployment

1

1

1

1

1

1

1 company

Performed by [Tier 1](#page-82-2) 1 Software Deployment Integrator: This

**Table 2.24: Create Software Package**

— AUTOSAR CONFIDENTIAL —

Consumes [Service Instance](#page-144-1)

Consumes [Software Cluster](#page-149-2)

Consumes [Uploadable Design](#page-153-1)

Aggregates [Collect all software](#page-76-0)

Aggregates [Compile the Soft-](#page-76-1)

Aggregates [Create an initial](#page-146-1)

Aggregates [Create installation](#page-148-1)

Aggregates Manage the data

Aggregates [Model dependen-](#page-148-2)

76 of 166

*Activity* **Collect all software artifacts that belong to a Software Cluster** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* On base of the Software Cluster Design o the newly created Software

Package Manifest, this step includes the following tasks:

• Execute a receiving inspection (optional) • Store incoming artifacts into a repository

<span id="page-76-0"></span>• Identify and gather all needed (software) artifacts in order to build the Software Package, also with respect to their versions

• Assemble belonging (software) artifacts for Sub Software Clusters into separate 'baskets' (Software Cluster Groups) in order to prepare the final step of creating the Software Package

re-model the Software Package Manifest, accordingly

whether you go for a complete or a delta update are implementation

Thus, this activity copes with compilation of the belonging parts into a Software Package, without being able to specify how the Software

0..\* Compile all Sub Software Clusters into

1 Integrate the Software Package Manifest

the Software Package

into the Software Package

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Therefore, the structure of this activity by tasks is also specific to

specific. Both issues will not be specified by AUTOSAR.

aggregated Sub Software Clusters and versions)

1

<span id="page-76-1"></span>1

**Table 2.25: Collect all software artifacts that belong to a Software Cluster**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* The format of the Software Package as well as the update strategy, i.e.,

particular OEMs and their suppliers.

— AUTOSAR CONFIDENTIAL —

• Check, whether there are divergences within the required and actual sets of Sub Software Clusters (by means of the

• Check, whether there are discrepancies between the required and actual set of the Root Software Cluster (by means of its

aggregated artifacts and versions) . If necessary solve them and

*Brief Description* Collect all software artifacts

*Relation Type Related Element Mul. Note*

Clusters

*Activity* **Compile the Software Package**

*Brief Description* Compile the Software Package

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

Cluster Group

Consumes (Sub) Software

Consumes [Software Package](#page-151-3)

77 of 166

(software) artifacts of Sub Software

(software) artifacts

Package looks like.

Aggregates Collect belonging

Aggregates Identify necessary

*Relation Type Related Element Mul. Note*

*Brief Description* Manage the data base of Software Clusters

further aspects.

be specified here.

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

<span id="page-77-0"></span>**2.4.7 Management and provision of [Software Package](#page-150-1)s**

• The provision of [Software Package](#page-150-1)s for the upload

**Disclaimer**: the content of this section is under discussion.

Consumes [Software Package](#page-151-3)

This activity may comprise two aspects:

machines (Adaptive ECUs) in the field.

packages located on a Back-end server.

<span id="page-77-1"></span>**2.4.7.1 Purpose**

<span id="page-77-2"></span>**2.4.7.2 Description**

78 of 166

Produces [Software Package](#page-150-1) 1 Compiled Software Package

**Table 2.26: Compile the Software Package**

*Activity* **Manage the data base of Software Clusters (of any category)** *Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* A general activity may be the management of the data base of

Consumes [Software Cluster](#page-151-2) 1..\* Store and manage software cluster

**Table 2.27: Manage the data base of Software Clusters (of any category)**

• The management of [Software Package](#page-150-1)s ready to upload onto the machines

<span id="page-77-3"></span>**[TR\_AMETH\_00224] Management of [Software Package](#page-150-1)s** dOnce [Software](#page-150-1) [Package](#page-150-1)s have been created, they are generally ready to be deployed to dedicated

In order to do so, the [Software Package](#page-150-1) may be stored, e.g., into a repository of

— AUTOSAR CONFIDENTIAL —

Software Clusters with respect to all their versions, dependencies and

OEMs/suppliers. Therefore a more fine-granular task structure will not

within a repository

Software Cluster

1..\* Manage meta data of corresponding

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

It is assumed that this activity is also specific to particular

The management of this repository of the [Software Package](#page-150-1)s may be supported by

Since the management of [Software Package](#page-150-1)s is an immanent task of an [OEM](#page-81-3) and

<span id="page-78-1"></span>**[TR\_AMETH\_00225] Provision of [Software Package](#page-150-1)s for machines in the field** dA Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access particular versions of particular [Soft](#page-150-1)[ware Package](#page-150-1)s for upload, but also to provide change sets of different versions of

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the [Software Package](#page-150-1) as well as the update strategy are not specified. There will be differences in handling and procedures among [OEM](#page-81-3)s and therefore, this activity will not be further subdivided.c

Provide and manage Software

«output»

Provision of Software Packages for machines in the field

Back-end Server

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\*

Packages

Management of Software

«nesting» «nesting»

**Figure 2.28: Provision of Software Packages**

— AUTOSAR CONFIDENTIAL —

Packages

will differ between the companies, this activity will not be detailed further.c*()*

means of data bases.

[Software Package](#page-150-1)s.

<span id="page-78-0"></span>**2.4.7.3 Workflow**

Software Package

OEM

«performs»

1..\* «input»

+ECU Software Manager

*()*

79 of 166

*Activity* **Provide and manage Software Packages**

*Brief Description* Provide and manage Software Packages *Description* This activity may comprise two aspects:

*Relation Type Related Element Mul. Note*

[ages](#page-79-1)

[field](#page-80-0)

*Activity* **Management of Software Packages**

*Brief Description* Management of Software Packages

detailed further.

*Relation Type Related Element Mul. Note*

80 of 166

Aggregates [Management of](#page-79-1)

Aggregates [Provision of Soft-](#page-80-0)

the machines

[Software Pack-](#page-79-1)

[ware Packages for](#page-80-0) [machines in the](#page-80-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

Consumes [Software Package](#page-150-1) 1..\* Deploy software on a Back-end server by

1

1

Performed by [OEM](#page-81-3) 1 ECU Software Manager: This activity will

**Table 2.28: Provide and manage Software Packages**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* Once Software Packages have been created, they are generally ready

supported by means of data bases.

Consumes [Software Package](#page-150-1) 1..\* Newly created or updated Software

— AUTOSAR CONFIDENTIAL —

to be deployed to dedicated machines (Adaptive ECUs) in the field.

In order to do so, the Software Package may be stored, e.g., into a

The management of this repository of the Software Packages may be

Since the management of Software Packages is an immanent task of an OEM and will differ between the companies, this activity will not be

their history)

repository of packages located on a Back-end server.

Produces [Back-end Server](#page-154-1) 1..\* Store uploadable packages (Software

• The management of Software Packages ready to upload onto

Back-end server

<span id="page-79-0"></span>means of Software Package

Packages) into a repository of a

<span id="page-79-1"></span>be probably performed by an ECU Software Manager of an OEM

Packages are stored into a repository and subject of the management of all available Software Packages (including

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• The provision of Software Packages for the upload

repository of Software Packages.

<span id="page-80-0"></span>including their history.

In addition, update of a common data base of available Software Packages

*Relation Type Related Element Mul. Note*

*Brief Description* Provision of Software Packages

*Relation Type Related Element Mul. Note*

81 of 166

Produces [Back-end Server](#page-154-1) 1..\* Software Packages are stored into a

**Table 2.29: Management of Software Packages**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Deployment::Packaging and Provision

*Description* Present the Software Packages in a way, that the UCM of machines

Consumes [Back-end Server](#page-154-1) 1 Status quo of the presentation layer of

**Table 2.30: Provision of Software Packages for machines in the field**

— AUTOSAR CONFIDENTIAL —

Produces [Back-end Server](#page-154-1) 1 Organize the Back-end Server in

are able to access the respective Software Packages.

A Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access

particular versions of particular Software Packages for upload, but also to provide change sets of different versions of Software Packages.

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the Software Package as well as the update strategy are not

specified. There will be differences in handling and procedures among

the Back-end Server

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

accordance with the requirements of an

OEMs and therefore, this activity will not be further subdivided.

OEM

*Activity* **Provision of Software Packages for machines in the field**

<span id="page-81-0"></span>**3 Adaptive Methodology Library**

*Brief Description* OEM - Original Equipment Manufacturer *Description* OEM - Original Equipment Manufacturer

*Relation Type Related Element Mul. Note*

[Mapping](#page-43-0)

[Topology](#page-65-0)

[Platform](#page-33-0)

[Platform](#page-36-0)

[tion](#page-30-1)

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

[ented communica](#page-36-0)[tion between Clas](#page-36-0)[sic and Adaptive](#page-36-0)

[Interface Descrip-](#page-30-1)

[munication struc](#page-40-2)[ture by means of](#page-40-2) [MachineDesign](#page-40-2)

[age Software](#page-79-0)

**Table 3.1: OEM**

— AUTOSAR CONFIDENTIAL —

[Packages](#page-79-0)

Performs [Create Diagnostic](#page-43-0)

Performs [Design Service](#page-65-0)

Performs [Design service ori-](#page-33-0)

Performs [Design signal ori-](#page-36-0)

Performs [Develop a Service](#page-30-1)

Performs [Develop the com-](#page-40-2)

Performs [Provide and man-](#page-79-0)

82 of 166

consumer marketplace.

modeling the use cases in section [2.](#page-18-0)

*Role* **OEM**

<span id="page-81-1"></span>**3.1 Roles**

<span id="page-81-2"></span>**3.1.1 OEM**

The Adaptive Methodology Library lists all work products and tasks that are used for

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common Elements::Roles

<span id="page-81-3"></span>An OEM refers to a company that makes a final product for the

1 Diagnostic Designer: The activity of

Designer of an OEM

designing the diagnostic mapping will probably be performed by a Diagnostic

1 Service Topology Designer: This activity will probably be performed by a Service

1 Service Interface Designer: This activity will probably be performed by a Service

1 Service Interface Designer: This activity will probably be performed by a Service

1 Service Interface Designer: This activity will probably be performed by a Service

probably be performed by a dedicated

1 ECU Software Manager: This activity will be probably performed by an ECU Software Manager of an OEM

Topology Designer of an OEM

Interface Designer of an OEM

Interface Designer of an OEM

1 Machine Designer: This activity will

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Interface Designer

designer of an OEM.

1 Software Integrator: This activity will probably be performed by a Software Integrator of a Tier 1 company

1 Software Deployment Integrator: This

1 company

activity will probably be performed by a Software Deployment Integrator of a Tier

probably be performed by a Software Integrator of a Tier 1 company

probably be performed by a Machine Integrator of a Tier 1 company

probably be performed by a Machine Integrator of a Tier 1 company

probably be performed by a Machine Integrator of a Tier 1 company

1 Software Integrator: This activity will probably be performed by a Software Integrator of a Tier 1 company

0..1 Machine Integrator: This activity will

0..1 Machine Integrator: This activity will

1 Application Software Designer: The design of software components will probably be performed by an Application Software Designer of a Tier 2 company

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-82-0"></span>**3.1.2 Tier 1**

<span id="page-82-1"></span>**3.1.3 Tier 2**

83 of 166

*Role* **Tier 1**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common Elements::Roles

*Description* Tier 1 companies are direct (major) suppliers of parts to OEMs.

Performs [Integrate Software](#page-52-0) 1 Software Integrator: This activity will

Performs [Define machine](#page-57-0) 0..1 Machine Integrator: This activity will

<span id="page-82-3"></span>**Table 3.2: Tier 1**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Common Elements::Roles

supplying a product directly to OEM companies.

— AUTOSAR CONFIDENTIAL —

*Description* Tier 2 companies are key suppliers to tier 1 suppliers, without

*Brief Description* Direct (major) suppliers of parts to OEMs

*Relation Type Related Element Mul. Note*

<span id="page-82-2"></span>[Manifest](#page-61-1)

[Package](#page-74-1)

[totype](#page-141-2)

[chine](#page-68-1)

*Brief Description* Key suppliers to tier 1 suppliers,

*Relation Type Related Element Mul. Note*

[Component for](#page-116-2) [Adaptive Platform](#page-116-2)

Performs [Design Software](#page-116-2)

[configuration](#page-58-0)

[stance to Port Pro-](#page-141-2)

Performs [Create Execution](#page-61-1)

Performs [Create Software](#page-74-1)

Performs [Map Service In-](#page-141-2)

Performs [Finalize machine](#page-58-0)

Performs [Set Up Initial Ma-](#page-68-1)

*Role* **Tier 2**

1 Platform Software Designer: The design tasks within the development of

1 Platform Software Developer: The real development tasks (i.e., to write source

code and the like) within the

1 Application Software Developer: This

2 company

Platform-level Software will probably be performed by a Platform Software Designer of a Tier 2 company

development of Platform-level Software will probably be performed by a Platform Software Developer of a Tier 2 company

activity will probably be performed by an Application Software Developer of a Tier

activity could also be performed by a Machine Integrator of a Tier 2 company

0..1 Machine Integrator: Alternatively, this activity could also be performed by a Machine Integrator of a Tier 2 company

0..1 Machine Integrator: Alternatively, this activity could also be performed by a Machine Integrator of a Tier 2 company

*Relation Type Related Element Mul. Note*

[ware](#page-49-4)

[ware](#page-49-4)

[Platform-level Soft-](#page-49-4)

[Platform-level Soft-](#page-49-4)

[Components](#page-47-0)

[configuration](#page-58-0)

[chine](#page-68-1)

Performs [Define machine](#page-57-0) 0..1 Machine Integrator: Alternatively, this

**Table 3.3: Tier 2**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive Platform::Develop Adaptive Application

0..1

0..1

**Table 3.4: Develop Adaptive Software**

— AUTOSAR CONFIDENTIAL —

Applications with category application-level as well as platform-level.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* This higher level activity encloses the development of Adaptive

Performs [Develop Adaptive](#page-49-4)

Performs [Develop Adaptive](#page-49-4)

Performs [Develop Software](#page-47-0)

Performs [Finalize machine](#page-58-0)

Performs [Set Up Initial Ma-](#page-68-1)

<span id="page-83-0"></span>**3.2 High Level Architecture**

<span id="page-83-2"></span>**3.2.1.1 Develop Adaptive Software**

*Activity* **Develop Adaptive Software**

*Brief Description* Develop Adaptive Software

Produces [Adaptive Software](#page-85-1) 1 Aggregates [Develop Adap-](#page-46-1)

Aggregates [Develop Adaptive](#page-49-4)

*Relation Type Related Element Mul. Note*

[Software](#page-46-1)

[ware](#page-49-4)

[tive Application](#page-46-1)

[Platform-level Soft-](#page-49-4)

<span id="page-83-1"></span>**3.2.1 Tasks**

84 of 166

<span id="page-84-0"></span>**3.2.1.2 Develop a Common Software Architecture**

*Activity* **Develop a Common Software Architecture**

*Brief Description* Develop a Common Software Architecture

*Relation Type Related Element Mul. Note*

*Activity* **Develop a Function Architecture**

*Brief Description* Develop a Function Architecture

*Relation Type Related Element Mul. Note*

[ture](#page-86-3)

or project family.

See [\[TR\\_AMETH\\_00201\]](#page-19-1)

[Architecture](#page-86-4)

Produces [Common Software](#page-86-4)

<span id="page-84-1"></span>**3.2.1.3 Develop a Function Architecture**

Produces [Function Architec-](#page-86-3)

<span id="page-84-3"></span>**3.2.2.1 Abstract System Description**

<span id="page-84-2"></span>**3.2.2 Work Products**

85 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* A software architect analyzes vehicle functions, features and

See [\[TR\\_AMETH\\_00202\]](#page-20-0)

Platform::Architecture and Design::General::Tasks

<span id="page-84-5"></span><span id="page-84-4"></span>1

Platform::Architecture and Design::General::Tasks

1

**Table 3.6: Develop a Function Architecture**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

features and requirements necessary for a specific E/E vehicle project

**Table 3.5: Develop a Common Software Architecture**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* An E/E system architect evaluates and specifies vehicle functions,

requirements necessary for a specific E/E vehicle project or project family and derives a corresponding Common Software Architecture.

optional input for the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a System Description.

optional input for the activity "Develop a

VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those

0..\* The abstract System Description is an

VFB System Description". The

two views can be established.

*Deliverable* **Abstract System Description**

*Kind* Delivered

*Extends* [System Description](#page-87-0)

Aggregates Overall VFB Sys-

Produced by Develop an Ab-

Consumed by Develop a VFB

*Deliverable* **Adaptive Software**

*Brief Description* Adaptive Software

*Relation Type Related Element Mul. Note*

<span id="page-85-0"></span>**3.2.2.2 Adaptive Software**

*Kind*

86 of 166

*Relation Type Related Element Mul. Note*

tem

tion

<span id="page-85-2"></span>Work products

to be developed.

[TPS\_SYST\_01003]).

stract System

System Descrip-

Description

*Brief Description* Provides an abstract or functional view on the system

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Description and provides an abstract or functional view on the system

This deliverable corresponds to the system description with the system

category "ABSTRACT\_SYSTEM\_DESCRIPTION" (see

1

1..\*

Consumed by Develop System 0..\* The abstract System Description is an

**Table 3.7: Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

\ARMethDeliverable{Main Function}.

— AUTOSAR CONFIDENTIAL —

*Description* Adaptive Software may be of category platform-level or

<span id="page-85-1"></span>Platform::Architecture and Design::General::Work Products

binaries/executables having a specific scope and purpose.

application-level. An Adaptive Software may consist of one or more

Elements are \ARMethDeliverable{Software Component Description for Adaptive Platform}, \ARMethDeliverable{Software Component Source Code}, \ARMethDeliverable{Software Component Object Code},

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* The Abstract System Description extends the general System

*Relation Type Related Element Mul. Note*

*Artifact* **Common Software Architecture**

*Brief Description* Common Software Architecture

*Relation Type Related Element Mul. Note*

[chitecture](#page-84-5)

Produced by [Develop a Com-](#page-84-5)

*Artifact* **Function Architecture**

*Brief Description* Function Architecture

Produced by [Develop a Func-](#page-84-4)

<span id="page-86-2"></span>**3.2.2.5 System Description**

*Relation Type Related Element Mul. Note*

[tion Architecture](#page-84-4)

<span id="page-86-1"></span>**3.2.2.4 Function Architecture**

[Software](#page-24-3)

<span id="page-86-4"></span>1

Platform::Architecture and Design::General::Work Products

communication across Adaptive and Classic Platform.

1

**Table 3.9: Common Software Architecture**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The Function Architecture is composed of a number of function

particular vehicle functions.

See [\[TR\\_AMETH\\_00201\]](#page-19-1)

<span id="page-86-3"></span>Platform::Architecture and Design::General::Work Products

1

**Table 3.10: Function Architecture**

— AUTOSAR CONFIDENTIAL —

networks representing functionalities that are needed to execute

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

software entities and their communication relation within the E/E vehicle system. "All" software entities allows any combination of Adaptive and Classic software components with the possibility of

**Table 3.8: Adaptive Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The Common Software Architecture provides a dedicated view of all

See [\[TR\\_AMETH\\_00202\]](#page-20-0)

[mon Software Ar-](#page-84-5)

Produced by [Develop Adaptive](#page-24-3)

<span id="page-86-0"></span>**3.2.2.3 Common Software Architecture**

*Kind*

*Kind*

87 of 166

*Deliverable* **System Description**

*Kind* Delivered

Aggregates System Descrip-

Aggregates Mapping of Soft-

Aggregates Mapping of Soft-

Aggregates Rapid Prototyping

Aggregates Communication

Aggregates Evaluated Variant

Aggregates Postbuild Variant

Aggregates System Constant

88 of 166

Aggregates Topology 0..1 Aggregates Alias Name Set 0..\*

Aggregates Data Mapping 0..\*

Aggregates Predefined Variant 0..\*

Aggregates Communication

*Relation Type Related Element Mul. Note*

Layers

to ECUs

Scenario

Matrix

Set

Set

Value Set

tion Root Element

ware Components

ware Components to Implementations

*Brief Description* Partial Extract of a System

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Generic deliverable for defining a System. It is used in different roles

selection and an Evaluated Variant Set.

*Extended by* [Abstract System Description,](#page-85-2) System Configuration Description,

system description with the system category

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps, e.g. when defining a subsystem from a complete system or later for the single ECUs. If such variation points are present, the System Description may optionally include PredefinedVariants in order to predefine variants for later

Please note that this generic deliverable does not correspond to the

"SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]). The system

represented by the deliverable "System Configuration Description".

This deliverable is equivalent to a description of a system with any category. In the System Template Specification "system description" is

description with the category "SYSTEM\_DESCRIPTION" is

the most frequently used term for this kind of artifact.

System Constraint Description, System Extract

1

0..1

0..1

0..1

0..1

0..\*

0..\*

0..\*

0..\*

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

— AUTOSAR CONFIDENTIAL —

<span id="page-87-0"></span>Work products

within the methodology.

1 The System Description based on the System Template on the AUTOSAR

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with

1 The System Description based on the System Template on the AUTOSAR

1 The System Description based on the System Template on the AUTOSAR

1 The System Description based on the System Template on the AUTOSAR

1 The System Description based on the System Template on the AUTOSAR

0..1 Needed for definition of alias names with system, system extract or ECU scope, depending of the role of the System

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

classic platform

Pdus and ISignals

classic platform

classic platform

classic platform

classic platform

Description.

0..\*

**Table 3.11: System Description**

This chapter contains the definition of work products and tasks used for the definition

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

Group

ment)

[Platform](#page-36-0)

[Prototype](#page-97-4)

[EventDeploy](#page-96-3)[ment to ISignal](#page-96-3)

[FieldDeployment](#page-96-4) [to ISignalTrigger-](#page-96-4)

[MethodDeploy](#page-96-5)[ment to ISignal](#page-96-5)

[Triggerings](#page-96-5)

Names

Variants

[Triggerings](#page-96-3)

[ings](#page-96-4)

Time Variant

View Mapping

Safety Information

based Service Interface (Signal BasedService InterfaceDeploy-

[ented communica](#page-36-0)[tion between Clas](#page-36-0)[sic and Adaptive](#page-36-0)

[stance to Port](#page-97-4)

0..\*

1

2

1

Aggregates System Signal 0..\*

Aggregates System Timing 0..\*

Aggregates System Signal

In/out Select Design

Consumed by Define System

Consumed by Define System

Consumed by Define a signal-

Consumed by [Design signal ori-](#page-36-0)

Consumed by [Map ServiceIn-](#page-97-4)

Consumed by [Map SignalBased](#page-96-3)

Consumed by [Map SignalBased](#page-96-4)

Consumed by [Map SignalBased](#page-96-5)

Consumed by Define Alias

Consumed by Define System

of service interfaces for the Adaptive Platform.

<span id="page-88-0"></span>**3.3 Service Interface**

89 of 166

<span id="page-89-0"></span>**3.3.1 Tasks**

<span id="page-89-1"></span>**3.3.1.1 Provide Data Types for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[dard Package](#page-90-2)

Consumes [Autosar AP Stan-](#page-90-2)

<span id="page-89-2"></span>**3.3.1.2 Define Service Interfaces**

*Task Definition* **Define Service Interfaces**

Produces [Service Interface](#page-91-2)

<span id="page-89-3"></span>**3.3.1.3 Aggregate Service Interfaces**

90 of 166

generation.

defined. *Relation Type Related Element Mul. Note*

[Description](#page-91-2)

*Task Definition* **Select or define Data Types for Adaptive Platform**

already defined by Autosar.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define a set of AP data types for a specific project, which are not

*Description* Select or define a set of data types, which are required for the Adaptive

Produces [AP Data Types](#page-91-3) 1..\* Defined AP Data Types for a specific

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Define the service interfaces that are used for the header file

*Description* Define service interfaces by defining events, methods and fields.

Consumes [AP Data Types](#page-91-3) 1..\* Used for specifying DataElements in

**Table 3.13: Define Service Interfaces**

— AUTOSAR CONFIDENTIAL —

**Table 3.12: Select or define Data Types for Adaptive Platform**

Platform Instance, but which are not already defined by AUTOSAR. Standardized data types can be used as input in order to copy and refine them. Already existing data types can be reused. The AP Data Types are used for specifying DataElements in service interfaces. The focus is on the definition application data types and implementation

project.

<span id="page-89-4"></span>project

Additionally, a namespace for the header file generation can be

service interfaces

1..\* Collection of all service interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-89-5"></span>0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

data types and the necessary data type mapping sets.

*Task Definition* **Aggregate Service Interfaces**

interfaces.

*Relation Type Related Element Mul. Note*

[Description](#page-91-2)

[Description](#page-91-2)

[Mapping](#page-93-4)

Consumes [Service Interface](#page-91-2)

Produces [Service Interface](#page-91-2)

Produces [Service Interface](#page-93-4)

<span id="page-90-1"></span>**3.3.2.1 AUTOSAR AP Standard Package**

*Kind* AUTOSAR XML

Consumed by [Develop Adaptive](#page-49-4)

Consumed by [Develop a Service](#page-30-1)

Consumed by [Select or define](#page-89-5)

91 of 166

*Deliverable* **Autosar AP Standard Package**

Platform.

*Relation Type Related Element Mul. Note*

[ware](#page-49-4)

[tion](#page-30-1)

[Platform-level Soft-](#page-49-4)

[Interface Descrip-](#page-30-1)

[Data Types for](#page-89-5) [Adaptive Platform](#page-89-5)

<span id="page-90-0"></span>**3.3.2 Work Products**

element mapping.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Tasks *Brief Description* Aggregate service interfaces to a coarse-grained service interface. *Description* In this optional task, it is possible to define coarse-grained service

**Table 3.14: Aggregate Service Interfaces**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

*Brief Description* Package with standardized AUTOSAR elements for the Adaptive

*Description* Package with standardized AUTOSAR elements (e.g. data types,

**Table 3.15: Autosar AP Standard Package**

— AUTOSAR CONFIDENTIAL —

service interfaces) for the Adaptive Platform. This deliverable is released by AUTOSAR and is read only within the methodology.

software

platform

project.

<span id="page-90-3"></span>interfaces, which are used for network communication with the help of a service interface mapping. The service interface mapping maps the

Alternatively, if the service interface mapping would result in a name clash due to equal names of some elements of the service interfaces, then the elements can be mapped by using the service interface

0..\* Fine-grained service interfaces

0..\* Coarse-grained service interfaces

<span id="page-90-2"></span>0..\* Mapping between fine-grained service and coarse-grained service interfaces

0..1 In case standardized service interfaces are used for adaptive platform-level

0..1 Optional input for defining data types and service interfaces for the adaptive

0..1 Use standardized elements (e.g. data types, compu methods) to create the corresponding elements of the specific

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

fine-grained service interfaces to the coarse-grained service

<span id="page-91-0"></span>**3.3.2.2 AP Data Types**

*Artifact* **AP Data Types**

*Kind* AUTOSAR XML

Produced by [Select or define](#page-89-5)

Consumed by [Define Service In-](#page-89-4)

<span id="page-91-1"></span>**3.3.2.3 Service Interface Description**

*Kind* AUTOSAR XML

Produced by [Define Service In-](#page-89-4)

Produced by [Develop a Service](#page-30-1)

Produced by [Aggregate Service](#page-90-3)

Consumed by [Configure Ser-](#page-140-1)

Consumed by [Define and Con-](#page-64-1)

Consumed by Define a signal-

92 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

*Description* Data types, which are required for the Adaptive Platform Instance and

**Table 3.16: AP Data Types**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products

*Brief Description* Collection of service interfaces with events, methods and fields. *Description* Collection of service interfaces. Service interfaces can consist of

specifying DataElements in service interfaces.

<span id="page-91-3"></span>not already defined by AUTOSAR. The AP Data Types are used for

project

events, methods and fields and are the basis for the generation of header files for a software component. In addition, the namespace

used for the header file generation can be defined.

1..\* Defined AP Data Types for a specific

1..\* Used for specifying DataElements in

1..\* Collection of all service interfaces

0..\* Coarse-grained service interfaces

1 Deployment is configured for each

1 Deployment of service interfaces needs

1..\* Description of the Service Interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

communication

service interface

to be configured

1..\* All service interfaces, which are used for

<span id="page-91-2"></span>service interfaces

*Brief Description* Definition of data types for the Adaptive Platform

[Data Types for](#page-89-5) [Adaptive Platform](#page-89-5)

*Relation Type Related Element Mul. Note*

[terfaces](#page-89-4)

*Deliverable* **Service Interface Description**

*Relation Type Related Element Mul. Note*

[terfaces](#page-89-4)

[Interfaces](#page-90-3)

[stances](#page-64-1)

ment)

[tion](#page-30-1)

[Interface Descrip-](#page-30-1)

[vice Interface](#page-140-1) [Deployment](#page-140-1)

[figure Service In-](#page-64-1)

based Service Interface (Signal BasedService InterfaceDeploy-

— AUTOSAR CONFIDENTIAL —

1..\* Collection of service interfaces. Service interfaces can consist of events,

implemented by the software component

methods and fields.

1..\* All service interfaces that shall be

1..\* Description of the Service Interfaces which communicate to CP in a service-oriented manner

1..\* Description of the Service Interfaces which communicate to CP in a signal-oriented manner

1..\* Service Interfaces are the basis for the development of adaptive application

1..\* For all service interfaces header files are

1..\* Service interfaces that are implemented

1..\* Collection of service interfaces. Service interfaces can consist of events,

> which communicate to CP in a service-oriented manner

> which communicate to CP in a service-oriented manner

1..\* Description of the Service Interface which communicates to CP in a service-oriented manner

> which communicate to CP in a service-oriented manner

1..\* Description of the Service Interfaces

1..\* Description of the Service Interfaces

1..\* Description of the Service Interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

methods and fields.

by the software components are needed for generating the serialization code

software

generated.

*Relation Type Related Element Mul. Note*

[Mapping](#page-43-1)

[Platform](#page-33-0)

[Platform](#page-36-0)

[Software](#page-46-1)

[Interfaces](#page-115-4)

[Data](#page-104-2)

[get](#page-95-2)

[Component for](#page-116-2) [Adaptive Platform](#page-116-2)

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

[ented communica](#page-36-0)[tion between Clas](#page-36-0)[sic and Adaptive](#page-36-0)

[tive Application](#page-46-1)

[Files for Service](#page-115-4)

[ization Code for](#page-118-3) [Adaptive Platform](#page-118-3)

[stance to Port](#page-97-4)

[Prototype](#page-97-4)

[EventDeploy](#page-96-3)[ment to ISignal](#page-96-3)

[FieldDeployment](#page-96-4) [to ISignalTrigger-](#page-96-4)

[Triggerings](#page-96-3)

[ings](#page-96-4)

Consumed by [Map Event](#page-94-2) 1..\* Description of the Service Interfaces

Consumed by [Map Field](#page-95-1) 1..\* Description of the Service Interfaces

Consumed by [Map Method](#page-94-3) 1..\* Description of the Service Interfaces

— AUTOSAR CONFIDENTIAL —

Consumed by [Design Diagnostic](#page-43-1)

Consumed by [Design Software](#page-116-2)

Consumed by [Design service ori-](#page-33-0)

Consumed by [Design signal ori-](#page-36-0)

Consumed by [Develop Adap-](#page-46-1)

Consumed by [Generate Header](#page-115-4)

Consumed by [Generate Serial-](#page-118-3)

Consumed by [Map Diagnostic](#page-104-2)

Consumed by [Map Fire and For-](#page-95-2)

Consumed by [Map ServiceIn-](#page-97-4)

Consumed by [Map SignalBased](#page-96-3)

Consumed by [Map SignalBased](#page-96-4)

93 of 166

1..\* Description of the Service Interfaces

0..1 Optional if you only configure default values for the serialization

0..\* Mapping between fine-grained service and coarse-grained service interfaces

interfaces are defined by a service

0..\* Optionally, coarse-grained service

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

interface mapping

<span id="page-93-4"></span>0..\* Fine-grained service interfaces

*Relation Type Related Element Mul. Note*

[MethodDeploy](#page-96-5)[ment to ISignal](#page-96-5)

[ization for Adaptive](#page-118-2)

Consumed by [Integrate Software](#page-52-0) 0..\* Needed for defining the serialization

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Interface Definition::Work Products *Brief Description* Mapping from fine-grained service interfaces to coarse-grained service

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained service interfaces.

mapping of the elements of interfaces.

**Table 3.18: Service Interface Mapping**

— AUTOSAR CONFIDENTIAL —

In case of an element mapping, this work product contains the

**Table 3.17: Service Interface Description**

[Triggerings](#page-96-5)

[Platform](#page-118-2)

[Interfaces](#page-90-3)

Consumed by [Map SignalBased](#page-96-5)

Consumed by [Configure Serial-](#page-118-2)

Consumed by [Aggregate Service](#page-90-3)

<span id="page-93-0"></span>**3.3.2.4 Service Interface Mapping**

*Kind* AUTOSAR XML

Produced by [Aggregate Service](#page-90-3)

Produced by [Develop a Service](#page-30-1)

<span id="page-93-1"></span>**3.4 Communication Mapping**

<span id="page-93-2"></span>**3.4.1 Tasks**

94 of 166

<span id="page-93-3"></span>**3.4.1.1 Map Method**

*Deliverable* **Service Interface Mapping**

interface.

*Relation Type Related Element Mul. Note*

[tion](#page-30-1)

[Interfaces](#page-90-3)

[Interface Descrip-](#page-30-1)

*Task Definition* **Map Method**

*Brief Description* Map Method

Consumes [Client Server Inter-](#page-97-3)

Consumes [Service Interface](#page-91-2)

Produces [Service Inter-](#page-99-3)

*Task Definition* **Map Event**

*Brief Description* Map Event

Consumes [Sender Receiver](#page-98-2)

Consumes [Service Interface](#page-91-2)

Produces [Service Inter-](#page-99-3)

<span id="page-94-0"></span>**3.4.1.2 Map Event**

<span id="page-94-1"></span>**3.4.1.3 Map Field**

95 of 166

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[tion](#page-98-2)

[Description](#page-91-2)

[Interface Descrip-](#page-98-2)

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

[face Description](#page-97-3)

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

[Description](#page-91-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map a ClientServerOperation located in a ClientServerInterface to a method located in a ServiceInterface.

**Table 3.19: Map Method**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map a VariableDataPrototype located in a SenderReceiverInterface to an event located in a ServiceInterface.

**Table 3.20: Map Event**

— AUTOSAR CONFIDENTIAL —

<span id="page-94-3"></span>Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03111 of AUTOSAR\_TPS\_ManifestSpecification

<span id="page-94-2"></span>Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03112 of of AUTOSAR\_TPS\_ManifestSpecification

Interfaces of CP

1..\* Service Interface Mappings

1..\* The descriptions of Sender Receiver

1..\* Description of the Service Interfaces which communicate to CP in a service-oriented manner

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* The descriptions of Client Server

1..\* Description of the Service Interfaces which communicate to CP in a service-oriented manner

Interfaces of CP

1..\* Service Interface Mappings

*Task Definition* **Map Field**

*Brief Description* Map Field

*Relation Type Related Element Mul. Note*

[tion](#page-98-2)

[Description](#page-91-2)

[face Description](#page-97-3)

[Interface Descrip-](#page-98-2)

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

Consumes [Client Server Inter-](#page-97-3)

Consumes [Sender Receiver](#page-98-2)

Consumes [Service Interface](#page-91-2)

Produces [Service Inter-](#page-99-3)

*Task Definition* **Map Fire and Forget**

*Brief Description* Map Fire and Forget

Consumes [Service Interface](#page-91-2)

Consumes [Sender Receiver](#page-98-2)

Consumes [Trigger Interface](#page-99-2)

Produces [Service Inter-](#page-99-3)

96 of 166

<span id="page-95-0"></span>**3.4.1.4 Map Fire and Forget**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map operations located in ClientServerOperations to getter and setter

<span id="page-95-2"></span>**Table 3.21: Map Field**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Map a Fire&Forget method located in a ServiceInterface to a

TrigerInterface.

*Relation Type Related Element Mul. Note*

[tion](#page-98-2)

[Description](#page-91-2)

[Description](#page-99-2)

[Interface Descrip-](#page-98-2)

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

**Table 3.22: Map Fire and Forget**

— AUTOSAR CONFIDENTIAL —

<span id="page-95-1"></span>Platform::Architecture and Design::Communication Mapping::Tasks

methods of a ServiceInterface. Map a VariableDataPrototype of a SenderReceiverInterface to the field notifier of the ServiceInterface.

see TPS\_MANI\_03113 of AUTOSAR\_TPS\_ManifestSpecification

1..\* The descriptions of Client Server

1..\* The descriptions of Sender Receiver

1..\* Description of the Service Interfaces which communicate to CP in a service-oriented manner

Interfaces of CP

Interfaces of CP

1..\* Service Interface Mappings

Platform::Architecture and Design::Communication Mapping::Tasks

see TPS\_MANI\_03115 of AUTOSAR\_TPS\_ManifestSpecification

VariableDataPrototype in a SenderReceiverInterface or to a trigger of a

1..\* Description of the Service Interface which communicates to CP in a service-oriented manner

0..\* The descriptions of Sender Receiver

0..\* The descriptions of Trigger Interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Interfaces of CP

1..\* Service Interface Mappings

1 The System Description based on the System Template on the AUTOSAR

1..\* Description of the Service Interfaces

SignalBasedMethodDeployment to

1 The System Description based on the System Template on the AUTOSAR

1..\* Description of the Service Interfaces

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

SignalBasedEventDeployment to

<span id="page-96-0"></span>**3.4.1.5 Map SignalBasedMethod to ISignalTriggerings**

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

[Description](#page-91-2)

<span id="page-96-1"></span>**3.4.1.6 Map SignalBasedEvent to ISignalTriggerings**

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

[Description](#page-91-2)

<span id="page-96-2"></span>**3.4.1.7 Map SignalBasedField to ISignalTriggerings**

*Relation Type Related Element Mul. Note*

97 of 166

*Brief Description* Map SignalBasedField to ISignalTriggerings

[To Signal Mapping](#page-100-2)

Consumes [System Descrip-](#page-87-0)

Consumes [Service Interface](#page-91-2)

Produces [Service Instance](#page-100-2)

*Brief Description* Map SignalBasedEvent to ISignalTriggerings

[To Signal Mapping](#page-100-2)

Consumes [System Descrip-](#page-87-0)

Consumes [Service Interface](#page-91-2)

Produces [Service Instance](#page-100-2)

*Brief Description* Map SignalBasedMethod to ISignalTriggerings

*Task Definition* **Map SignalBasedMethodDeployment to ISignalTriggerings** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03125 of of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.23: Map SignalBasedMethodDeployment to ISignalTriggerings**

*Task Definition* **Map SignalBasedEventDeployment to ISignalTriggerings** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03124 of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.24: Map SignalBasedEventDeployment to ISignalTriggerings**

*Task Definition* **Map SignalBasedFieldDeployment to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03126 of AUTOSAR\_TPS\_ManifestSpecification

— AUTOSAR CONFIDENTIAL —

Platform::Architecture and Design::Communication Mapping::Tasks

1..\* Mapping of

Platform::Architecture and Design::Communication Mapping::Tasks

1..\* Mapping of

Platform::Architecture and Design::Communication Mapping::Tasks

classic platform

<span id="page-96-4"></span>ISignalTriggerings

<span id="page-96-5"></span>classic platform

<span id="page-96-3"></span>ISignalTriggerings

1 The System Description based on the System Template on the AUTOSAR

1..\* Description of the Service Interfaces

SignalBasedFieldDeployment to

1 The System Description based on the System Template on the AUTOSAR

1..\* Description of the Service Interfaces

1..\* Mapping of ServiceInstance to

classic platform

<span id="page-97-4"></span>ISignalTriggerings

1..\* Mapping of

Platform::Architecture and Design::Communication Mapping::Tasks

classic platform

<span id="page-97-3"></span>PortPrototype

Platform::Architecture and Design::Communication Mapping::Work

Interfaces of CP

Interfaces of CP

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

[Description](#page-91-2)

*Task Definition* **Map ServiceInstance to PortPrototype**

*Brief Description* Map ServiceInstance to PortPrototype

[Description](#page-91-2)

[To Signal Mapping](#page-100-2)

*Relation Type Related Element Mul. Note*

[tion](#page-87-0)

Consumes [System Descrip-](#page-87-0)

Consumes [Service Interface](#page-91-2)

Produces [Service Instance](#page-100-2)

<span id="page-97-2"></span>**3.4.2.1 Client Server Interface Description**

*Kind* AUTOSAR XML

*Deliverable* **Client Server Interface Description**

Products *Brief Description* Client Server Interface Description

*Relation Type Related Element Mul. Note*

the Classic Platform.

<span id="page-97-1"></span>**3.4.2 Work Products**

98 of 166

[To Signal Mapping](#page-100-2)

**Table 3.25: Map SignalBasedFieldDeployment to ISignalTriggerings**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* see TPS\_MANI\_03000 of AUTOSAR\_TPS\_ManifestSpecification

**Table 3.26: Map ServiceInstance to PortPrototype**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the particular description of a ClientServerInterface of

Consumed by [Map Field](#page-95-1) 1..\* The descriptions of Client Server

Consumed by [Map Method](#page-94-3) 1..\* The descriptions of Client Server

— AUTOSAR CONFIDENTIAL —

Consumes [System Descrip-](#page-87-0)

Consumes [Service Interface](#page-91-2)

Produces [Service Instance](#page-100-2)

<span id="page-97-0"></span>**3.4.1.8 Map ServiceInstance to PortPrototype**

0..\* The descriptions of Client Server

ServiceInterface or to map a

<span id="page-98-2"></span>ServiceInterface

Platform::Architecture and Design::Communication Mapping::Work

Interfaces of CP

Interfaces of CP

0..\* The descriptions of Sender Receiver Interfaces of CP are used to map a VariableDataPrototype to an Event in a

ServiceInterface or to map a

0..\* The descriptions of Sender Receiver

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ServiceInterface to a VariableDataPrototype in a SenderReceiverInterface

Interfaces of CP

VariableDataPrototype to the notifier of a Field of a ServiceInterface or to map a Fire&Forget Method that is located in a

Interfaces of CP are used to map a ClientServerOperation to a method in a

ClientServerOperation (representing getter or setter methods) to a field in a

*Relation Type Related Element Mul. Note*

[Platform](#page-33-0)

*Deliverable* **Sender Receiver Interface Description**

Products *Brief Description* Sender Receiver Interface Description

*Relation Type Related Element Mul. Note*

[Platform](#page-33-0)

[get](#page-95-2)

<span id="page-98-0"></span>**3.4.2.2 Sender Receiver Interface Description**

*Kind* AUTOSAR XML

Consumed by [Design service ori-](#page-33-0)

Consumed by [Map Fire and For-](#page-95-2)

<span id="page-98-1"></span>**3.4.2.3 Trigger Interface Description**

99 of 166

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

**Table 3.27: Client Server Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents a particular description of a SenderReceiverInterface

Consumed by [Map Event](#page-94-2) 1..\* The descriptions of Sender Receiver

Consumed by [Map Field](#page-95-1) 1..\* The descriptions of Sender Receiver

**Table 3.28: Sender Receiver Interface Description**

— AUTOSAR CONFIDENTIAL —

of the Classic Platform.

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

Consumed by [Design service ori-](#page-33-0)

<span id="page-99-2"></span>0..\* The descriptions of Trigger Interfaces are used to map a Fire&Forget Method that is located in ServiceInterface to a Trigger

0..\* The descriptions of Trigger Interfaces

in a TriggerInterface

*Deliverable* **Trigger Interface Description**

*Brief Description* Trigger Interface Description

*Kind* AUTOSAR XML

Consumed by [Design service ori-](#page-33-0)

Consumed by [Map Fire and For-](#page-95-2)

<span id="page-99-0"></span>**3.4.2.4 Service Interface Mapping Set**

*Kind* AUTOSAR XML

*Kind* AUTOSAR XML

100 of 166

Aggregates [Service Inter-](#page-99-3)

Products

*Relation Type Related Element Mul. Note*

[Platform](#page-33-0)

[get](#page-95-2)

*Deliverable* **Service Interface Mapping Set**

*Brief Description* Service Interface Mapping Set

Products

*Description* Collection of Service Interface mappings

[face Mapping for](#page-99-3) [Service Oriented](#page-99-3) [Communication](#page-99-3)

*Relation Type Related Element Mul. Note*

Products

*Relation Type Related Element Mul. Note*

*Brief Description* Mappings for service oriented communication

Classic Platform.

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the particular description of the Trigger Interface of the

**Table 3.29: Trigger Interface Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

<span id="page-99-3"></span>1..\*

**Table 3.30: Service Interface Mapping Set**

*Artifact* **Service Interface Mapping for Service Oriented Communication** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Mappings of elements of AP-based ServiceInterfaces to elements of

ClientServerInterfaces and TriggerInterfaces.

— AUTOSAR CONFIDENTIAL —

<span id="page-99-1"></span>**3.4.2.5 Service Interface Mapping for Service Oriented Communication**

Platform::Architecture and Design::Communication Mapping::Work

Platform::Architecture and Design::Communication Mapping::Work

Platform::Architecture and Design::Communication Mapping::Work

corresponding elements of CP-based SenderReceiverInterfaces,

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* An InterfaceMapping results from the design of service-oriented

1..\* Service Interface Mappings

Platform::Architecture and Design::Communication Mapping::Work

Platform::Architecture and Design::Communication Mapping::Work

1..\* A signal-to-service mapping results from the design of signal-oriented

1..\* Mapping of ServiceInstance to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

PortPrototype

communication between CP and AP

communication between CP and AP

*Relation Type Related Element Mul. Note*

[Platform](#page-33-0)

[get](#page-95-2)

<span id="page-100-0"></span>**3.4.2.6 Service Instance To Signal Mapping Set**

*Deliverable* **Service Instance To Signal Mapping Set**

*Description* Collection of Service Instance to Signal mappings

[To Signal Mapping](#page-100-2)

Products *Brief Description* Service Instance To Signal Mapping Set

*Relation Type Related Element Mul. Note*

*Artifact* **Service Instance To Signal Mapping**

Products *Brief Description* Mappings for signal oriented communication

*Relation Type Related Element Mul. Note*

[Platform](#page-36-0)

[Prototype](#page-97-4)

*Description* Mappings of ServiceInstances to ISignalTriggerings.

[ented communica](#page-36-0)[tion between Clas](#page-36-0)[sic and Adaptive](#page-36-0)

[stance to Port](#page-97-4)

[ented communica](#page-33-0)[tion between Clas](#page-33-0)[sic and Adaptive](#page-33-0)

Produced by [Map Event](#page-94-2) 1..\* Service Interface Mappings Produced by [Map Field](#page-95-1) 1..\* Service Interface Mappings

Produced by [Map Method](#page-94-3) 1..\* Service Interface Mappings

**Table 3.31: Service Interface Mapping for Service Oriented Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

<span id="page-100-2"></span>1..\*

**Table 3.32: Service Instance To Signal Mapping Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

— AUTOSAR CONFIDENTIAL —

Produced by [Design service ori-](#page-33-0)

Produced by [Map Fire and For-](#page-95-2)

*Kind* AUTOSAR XML

*Kind* AUTOSAR XML

Produced by [Design signal ori-](#page-36-0)

Produced by [Map ServiceIn-](#page-97-4)

101 of 166

Aggregates [Service Instance](#page-100-2)

<span id="page-100-1"></span>**3.4.2.7 Service Instance To Signal Mapping**

SignalBasedEventDeployment to

SignalBasedFieldDeployment to

SignalBasedMethodDeployment to

ISignalTriggerings

ISignalTriggerings

ISignalTriggerings

1..\* Mapping of

1..\* Mapping of

1..\* Mapping of

Platform::Architecture and Design::Machine Design::Tasks

Platform::Architecture and Design::Machine Design::Tasks

of contracting. All network endpoints with corresponding IP address

<span id="page-101-5"></span>between machines.

between machines.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-101-4"></span>Machine and their configuration

**Table 3.33: Service Instance To Signal Mapping**

<span id="page-101-2"></span>**3.5.1.1 Define and configure the network connections of a Machine**

*Task Definition* **Define and configure the network connections of a Machine** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Definition of all network endpoints with corresponding IP address. *Description* Define all network connections of a Machine and their configuration out

Consumes Topology 1 Description of (inter)connections

Produces [Machine Design](#page-102-2) 0..1 Definition of all network connections of a

**Table 3.34: Define and configure the network connections of a Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Definition of ports and multicast IP addresses for service discovery

*Description* Define ports and multicast IP address over which the service discovery

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[ings](#page-96-4)

[EventDeploy](#page-96-3)[ment to ISignal](#page-96-3)

[FieldDeployment](#page-96-4) [to ISignalTrigger-](#page-96-4)

[MethodDeploy](#page-96-5)[ment to ISignal](#page-96-5)

[Triggerings](#page-96-5)

are specified.

<span id="page-101-3"></span>**3.5.1.2 Configure the Service Discovery Message Exchange**

message exchange

*Relation Type Related Element Mul. Note*

*Task Definition* **Configure the Service Discovery Message Exchange**

messages are exchanged.

Consumes Topology 1 Description of (inter)connections

*Relation Type Related Element Mul. Note*

[Triggerings](#page-96-3)

Produced by [Map SignalBased](#page-96-3)

Produced by [Map SignalBased](#page-96-4)

Produced by [Map SignalBased](#page-96-5)

<span id="page-101-0"></span>**3.5 Machine Design**

<span id="page-101-1"></span>**3.5.1 Tasks**

102 of 166

address over which the service discovery

messages are exchanged.

1 Configuration settings of the network connections and service discovery network exchange of a Machine

0..1 Definition of ports and multicast IP

messages are exchanged.

0..1 Definition of all network connections of a Machine and their configuration

1 Service instances will be mapped to

connections and service discovery network exchange of a Machine

1 Description of machine that the service instances shall be mapped to

> connections and service discovery network exchange of a Machine

0..1 Configuration settings of the network connections and service discovery network exchange of a Machine

0..1 Configuration settings of the network connections and service discovery network exchange of a Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

machine

address over which the service discovery

*Relation Type Related Element Mul. Note*

*Brief Description* Proxy for a Machine at design time

*Relation Type Related Element Mul. Note*

[munication struc](#page-40-2)[ture by means of](#page-40-2) [MachineDesign](#page-40-2)

[Service Discov](#page-101-4)[ery Message](#page-101-4)

[figure the network](#page-101-5) [connections of a](#page-101-5)

[figure Service In-](#page-64-1)

[stance to Machine](#page-142-4)

[Trace module](#page-128-4)

[module](#page-129-5)

Consumed by [Define machine](#page-57-0) 1 Configuration settings of the network

Consumed by [Configure DoIP](#page-128-3) 0..1 Configuration settings of the network

**Table 3.36: Machine Design**

— AUTOSAR CONFIDENTIAL —

[Exchange](#page-101-4)

[Machine](#page-101-5)

[stances](#page-64-1)

<span id="page-102-0"></span>**3.5.2 Work Products**

<span id="page-102-1"></span>**3.5.2.1 Machine Design**

*Artifact* **Machine Design**

*Kind* AUTOSAR XML

Produced by [Develop the com-](#page-40-2)

Produced by [Configure the](#page-101-4)

Produced by [Define and con-](#page-101-5)

Consumed by [Define and Con-](#page-64-1)

Consumed by [Map Service In-](#page-142-4)

Consumed by [Configure Log and](#page-128-4)

Consumed by [Configure NM](#page-129-5)

103 of 166

Produces [Machine Design](#page-102-2) 0..1 Definition of ports and multicast IP

**Table 3.35: Configure the Service Discovery Message Exchange**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This element stands in as a proxy for a Machine at the time when it does not exist, yet, i.e., at design time.

<span id="page-102-2"></span>Platform::Architecture and Design::Machine Design::Work Products

<span id="page-103-0"></span>**3.6 Diagnostic Mapping**

<span id="page-103-2"></span>**3.6.1.1 Associate Diagnostic Mapping with Process Design**

*Task Definition* **Associate Diagnostic Mapping with Process Design**

*Brief Description* Associate one DiagnosticMapping with one ProcessDesign

needs to be established.

stereotype "atpSplitable".

Consumes [Process Design](#page-138-2) 1..\* All dedicated ProssesDesigns for a

**Table 3.37: Associate Diagnostic Mapping with Process Design**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of a diagnostic clear condition (defined

See [TPS\_MANI\_01259] and [constr\_1698].

— AUTOSAR CONFIDENTIAL —

task.

*Relation Type Related Element Mul. Note*

[ping](#page-113-1)

[ping](#page-113-1)

<span id="page-103-3"></span>**3.6.1.2 Map Diagnostic Clear Condition to Port(s)**

*Relation Type Related Element Mul. Note*

[chine Extract](#page-110-2)

Consumes [Diagnostic Ma-](#page-110-2)

104 of 166

*Task Definition* **Map Diagnostic Clear Condition to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

service dependencies.

Consumes [Diagnostic Map-](#page-113-1)

Produces [Diagnostic Map-](#page-113-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* It may be necessary that different instances of a particular application

<span id="page-103-4"></span>Platform::Architecture and Design::Diagnostic Mapping::Tasks

software require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process

This assignment may be done in a final extra step, represented by this

ProcessDesigns

ProcessDesigns

Machine

Platform::Architecture and Design::Diagnostic Mapping::Tasks

as part of the diagnostic protocol) to one or many service port instances of a particular application (instance) by means of SWC

design time

1..\* The diagnostic mapping for a Machine, except the linkage between the mappings and the corresponding

1..\* fully: The linkage between the diagnostic mappings and the corresponding

1 All diagnostic information available at

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

To accommodate for this potential modeling, the reference from a diagnostic mapping to Process Design has been decorated by

<span id="page-103-1"></span>**3.6.1 Tasks**

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic clear condition to port

1 All available diagnostic information at the

1..\* Collection of service interfaces. Service interfaces can consist of events,

1..\* Description of a software component for the Adaptive Platform with all its ports,

1 All available diagnostic information at the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-104-2"></span>mapping

Platform::Architecture and Design::Diagnostic Mapping::Tasks

of an event or field of a DataPrototype aggregated by a ServiceInterface in the context of a PortPrototype. See

part of the diagnostic protocol) and an event or field or even an element

design time

methods and fields.

available at design time.

1 One diagnostic data mapping

[TPS\_MANI\_1037], [TPS\_MANI\_01060] and [constr\_MANI\_1496].

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-104-1"></span>**3.6.1.4 Map Diagnostic Enable Condition to Ports**

*Relation Type Related Element Mul. Note*

[chine Extract](#page-110-2)

Consumes [Diagnostic Ma-](#page-110-2)

105 of 166

[chine Extract](#page-110-2)

[Description](#page-91-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

*Task Definition* **Map Diagnostic Enable Condition to Port(s)**

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

**Table 3.38: Map Diagnostic Clear Condition to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Mapping between a diagnostic data element and an event or field *Description* This task covers the mapping between a diagnostic data element (as

**Table 3.39: Map Diagnostic Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Mapping of a diagnostic enable condition to one or many service ports *Description* This task covers the mapping of a diagnostic enable condition (as part

[TPS\_MANI\_01050] and [constr\_1502]

— AUTOSAR CONFIDENTIAL —

Platform::Architecture and Design::Diagnostic Mapping::Tasks

of the diagnostic protocol) to one or many service ports of a particular application (instance) by means of SwcServiceDependency. See

design time

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

*Task Definition* **Map Diagnostic Data**

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Service Interface](#page-91-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

<span id="page-104-0"></span>**3.6.1.3 Map Diagnostic Data**

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic EnableConditionToPorts

1 All available diagnostic information at the

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic EventToPort mapping

1 All diagnostic information available at

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

mapping

Platform::Architecture and Design::Diagnostic Mapping::Tasks

diagnostic protocol) to one or many service ports of a particular application (instance) by means of SwcServiceDependency. See

Platform::Architecture and Design::Diagnostic Mapping::Tasks

particular application (instance) by means of SWC service

of the diagnostic protocol) to one or many service port instances of a

design time

design time

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

*Task Definition* **Map Diagnostic Event to Port(s)**

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

*Task Definition* **Map Diagnostic Indicator to Port(s)**

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

**Table 3.40: Map Diagnostic Enable Condition to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

[TPS\_MANI\_01048] and [constr\_1500].

**Table 3.41: Map Diagnostic Event to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of a diagnostic indicator (defined as part

See [TPS\_MANI\_01260] and [constr\_1699].

— AUTOSAR CONFIDENTIAL —

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

dependencies.

[chine Extract](#page-110-2)

*Relation Type Related Element Mul. Note*

Consumes [Diagnostic Ma-](#page-110-2)

106 of 166

*Brief Description* Mapping of a diagnostic event to one or many service ports *Description* This task covers the mapping of a diagnostic event (as part of the

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

<span id="page-105-0"></span>**3.6.1.5 Map Diagnostic Event to Port(s)**

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

<span id="page-105-1"></span>**3.6.1.6 Map Diagnostic Indicator to Port(s)**

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

<span id="page-106-0"></span>**3.6.1.7 Map Diagnostic Generic UDS Service Handler to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

dependencies.

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-106-1"></span>**3.6.1.8 Map Diagnostic Memory Destination to Port(s)**

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

107 of 166

*Task Definition* **Map Diagnostic Generic UDS Service Handler to Port(s)**

*Description* This task covers the mapping of diagnostic service instances

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

1

Platform::Architecture and Design::Diagnostic Mapping::Tasks

particular application (instance) by means of SWC service

See [TPS\_MANI\_01264] and [constr\_1703].

**Table 3.43: Map Diagnostic Generic UDS Service Handler to Port(s)**

— AUTOSAR CONFIDENTIAL —

representing a diagnostic generic UDS service handler (defined as part of the diagnostic protocol) to one or many service port instances of a

design time

1 All diagnostic information available at

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic generic UDS service handler to port mapping

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.42: Map Diagnostic Indicator to Port(s)**

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

*Task Definition* **Map Diagnostic Memory Destination to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

service dependencies.

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-107-0"></span>**3.6.1.9 Map Diagnostic Operation Cycle to Port(s)**

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-107-1"></span>**3.6.1.10 Map Diagnostic Security Level to Port(s)**

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

108 of 166

*Task Definition* **Map Diagnostic Operation Cycle to Port(s)**

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of a diagnostic memory destination

See [TPS\_MANI\_01261] and [constr\_1700].

**Table 3.44: Map Diagnostic Memory Destination to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Mapping of a diagnostic operation cycle to one or many service ports *Description* This task covers the mapping of a diagnostic operation cycle (as part of

[TPS\_MANI\_01049] and [constr\_1501].

**Table 3.45: Map Diagnostic Operation Cycle to Port(s)**

— AUTOSAR CONFIDENTIAL —

Platform::Architecture and Design::Diagnostic Mapping::Tasks

(defined as part of the diagnostic protocol) to one or many service port instances of a particular application (instance) by means of SWC

design time

port mapping

Platform::Architecture and Design::Diagnostic Mapping::Tasks

the diagnostic protocol) to one or many service ports of a particular application (instance) by means of SwcServiceDependency. See

design time

mapping

1 All diagnostic information available at

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic memory destination to

1 All available diagnostic information at the

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic OperationCycleToPorts

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Map Diagnostic Security Level to Port(s)**

dependencies.

[chine Extract](#page-110-2)

<span id="page-108-0"></span>**3.6.1.11 Map Diagnostic Service Data Identifier to Port(s)**

*Task Definition* **Map Diagnostic Service Data Identifier to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

service dependencies.

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-108-1"></span>**3.6.1.12 Map Diagnostic Storage Condition to Port(s)**

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

109 of 166

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of a diagnostic security level (defined as

See [TPS\_MANI\_01262] and [constr\_1701].

**Table 3.46: Map Diagnostic Security Level to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of a diagnostic data identifier (DID,

See [TPS\_MANI\_01263] and [constr\_1702].

**Table 3.47: Map Diagnostic Service Data Identifier to Port(s)**

— AUTOSAR CONFIDENTIAL —

Platform::Architecture and Design::Diagnostic Mapping::Tasks

part of the diagnostic protocol) to one or many service port instances of a particular application (instance) by means of SWC service

design time

mapping

Platform::Architecture and Design::Diagnostic Mapping::Tasks

defined as part of the diagnostic protocol) to one or many service port instances of a particular application (instance) by means of SWC

design time

port mapping

1 All diagnostic information available at

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic security level to port

1 All diagnostic information available at

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic service data identifier to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 All available diagnostic information at the

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic storage condition to port

1 All diagnostic information available at

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1 One diagnostic upload/download to port

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Map Diagnostic Storage Condition to Port(s)**

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

<span id="page-109-0"></span>**3.6.1.13 Map Diagnostic Upload/Download to Port(s)**

*Relation Type Related Element Mul. Note*

[form](#page-123-2)

[ping](#page-113-1)

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

110 of 166

*Task Definition* **Map Diagnostic Upload/Download to Port(s)**

*Brief Description* Mapping between a DiagnosticServiceInstance and a SwcServiceDependency

[chine Extract](#page-110-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Compo-](#page-123-2)

Produces [Diagnostic Map-](#page-113-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Mapping of a diagnostic storage condition to one or many service ports *Description* This task covers the mapping of a diagnostic storage condition (as part

[TPS\_MANI\_01051] and [constr\_1503]

**Table 3.48: Map Diagnostic Storage Condition to Port(s)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This task covers the mapping of diagnostic service instances for

Platform::Architecture and Design::Diagnostic Mapping::Tasks

of the diagnostic protocol) to one or many service ports of a particular application (instance) by means of SwcServiceDependency. See

design time

mapping

Platform::Architecture and Design::Diagnostic Mapping::Tasks

(instance) by means of SWC service dependencies.

See [TPS\_MANI\_01266] and [constr\_1704].

**Table 3.49: Map Diagnostic Upload/Download to Port(s)**

— AUTOSAR CONFIDENTIAL —

upload/download purposes (defined as part of the diagnostic protocol) to one or many service port instances of a particular application

design time

mapping

Diagnostic Mapping

<span id="page-110-2"></span>Diagnostic Storage Condition

1 All available diagnostic information at the

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

«aggregation»

0..\*

Platform::Architecture and Design::Diagnostic Mapping::Work Products

design time

«aggregation»

<span id="page-110-0"></span>**3.6.2 Work Products**

DID

0..\*

<span id="page-110-1"></span>**3.6.2.1 Diagnostic Machine Extract**

*Kind* AUTOSAR XML *Extends* Diagnostic Extract

Aggregates [Diagnostic Enable](#page-112-3)

Aggregates [Diagnostic Map-](#page-113-1)

Aggregates [Diagnostic Opera-](#page-114-2)

Aggregates [Diagnostic Storage](#page-115-5)

Consumed by [Design Diagnostic](#page-43-1)

111 of 166

Diagnostic Event

*Deliverable* **Diagnostic Machine Extract**

*Brief Description* Diagnostic information of a Machine

*Relation Type Related Element Mul. Note*

[ping](#page-113-1)

[Condition](#page-112-3)

[tion Cycle](#page-114-2)

[Condition](#page-115-5)

[Mapping](#page-43-1)

Aggregates [DID](#page-112-2) 0..\*

Aggregates [Diagnostic Event](#page-112-4) 0..\*

«aggregation»

0..\*

Diagnostic Extract

0..\*

«aggregation»

«aggregation»

**Figure 3.1: Structure of the Diagnostic Machine Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

0..\*

0..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

*Description* This deliverable contains diagnostic information of a Machine.

Diagnostic Machine Extract

Diagnostic Operation Cycle Diagnostic Enable Condition

0..\*

«aggregation»

1 All diagnostic information available at

1 All available diagnostic information at the

1 All available diagnostic information at the

1 All available diagnostic information at the

1 All diagnostic information available at

1 All diagnostic information available at

1 All diagnostic information available at

1 All available diagnostic information at the

1 All diagnostic information available at

1 All diagnostic information available at

1 All diagnostic information available at

0..1 Diagnostic extract for a Machine

0..1 Diagnostic extract for a Machine

0..1 Diagnostic extract for a Machine

0..1 Diagnostic extract for a Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 All available diagnostic information at the

design time

design time

design time

design time

design time

design time

design time

design time

design time

design time

design time

design time

*Relation Type Related Element Mul. Note*

Port(s)

[Data](#page-104-2)

to Port(s)

Port(s)

(s)

Port(s)

Port(s)

to Port(s)

to Port(s)

Clusters

[Package](#page-74-1)

[chine](#page-68-1)

Clear Condition to

Enable Condition

Event to Port(s)

Generic UDS Service Handler to

dicator to Port(s)

Memory Destination to Port

Operation Cycle to

Security Level to

tic Service Data Identifier to Port(s)

Storage Condition

Upload/Download

(software) artifacts of Sub Software

(software) artifacts

**Table 3.50: Diagnostic Machine Extract**

— AUTOSAR CONFIDENTIAL —

Consumed by Map Diagnostic

Consumed by [Map Diagnostic](#page-104-2)

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic In-

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnos-

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Collect belonging

Consumed by [Create Software](#page-74-1)

Consumed by Identify necessary

Consumed by [Set Up Initial Ma-](#page-68-1)

<span id="page-111-0"></span>**3.6.2.2 DID**

112 of 166

*Artifact* **DID**

*Brief Description*

*Brief Description*

*Brief Description*

*Kind*

113 of 166

<span id="page-112-1"></span>**3.6.2.4 Diagnostic Event**

*Kind*

*Kind*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

diagnostics to read, write or control data.

**Table 3.51: DID**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Represents the definition of a diagnostic enable condition.

<span id="page-112-3"></span>0..\*

0..\*

0..\*

**Table 3.53: Diagnostic Event**

— AUTOSAR CONFIDENTIAL —

**Table 3.52: Diagnostic Enable Condition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the definition of a diagnostic data identifier.

*Relation Type Related Element Mul. Note*

*Artifact* **Diagnostic Enable Condition**

*Relation Type Related Element Mul. Note*

[chine Extract](#page-110-2)

*Description* Represents the definition of a diagnostic event.

*Relation Type Related Element Mul. Note*

[chine Extract](#page-110-2)

[chine Extract](#page-110-2)

Aggregated by [Diagnostic Ma-](#page-110-2)

<span id="page-112-0"></span>**3.6.2.3 Diagnostic Enable Condition**

Aggregated by [Diagnostic Ma-](#page-110-2)

*Artifact* **Diagnostic Event**

Aggregated by [Diagnostic Ma-](#page-110-2)

<span id="page-112-2"></span>Platform::Architecture and Design::Diagnostic Mapping::Work Products

Data Identified according to ISO 14229-1[1]. This 16 bit value uniquely defines one ore more data elements (parameters) that can are used in

Platform::Architecture and Design::Diagnostic Mapping::Work Products

<span id="page-112-4"></span>Platform::Architecture and Design::Diagnostic Mapping::Work Products

A diagnostic event uniquely identifies a fault path of the system. An application monitors the system and reports events to the DM.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-113-0"></span>**3.6.2.5 Diagnostic Mapping**

*Artifact* **Diagnostic Mapping**

*Brief Description* Diagnostic Mappings

*Kind* AUTOSAR XML

Aggregated by [Diagnostic Ma-](#page-110-2)

Produced by Map Diagnostic

Produced by [Map Diagnostic](#page-104-2)

Produced by Map Diagnostic

Produced by Map Diagnostic

Produced by Map Diagnostic

Produced by Map Diagnostic In-

Produced by Map Diagnostic

Produced by Map Diagnostic

Produced by Map Diagnostic

114 of 166

*Relation Type Related Element Mul. Note*

Port(s)

[Data](#page-104-2)

to Port(s)

Port(s)

(s)

Port(s)

Port(s)

[chine Extract](#page-110-2)

Clear Condition to

Enable Condition

Event to Port(s)

Generic UDS Service Handler to

dicator to Port(s)

Memory Destination to Port

Operation Cycle to

Security Level to

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This represents the mapping of information related to the diagnostic protocol content and the application software.

> • DiagnosticServiceDataMapping • DiagnosticServiceSwMapping • DiagnosticEventPortMapping

In detail, it contains the results of the following tasks:

• DiagnosticOperationCyclePortMapping • DiagnosticEnableConditionPortMapping • DiagnosticStorageConditionPortMapping

0..\*

1

— AUTOSAR CONFIDENTIAL —

mapping

mapping

port mapping

mapping

mapping

<span id="page-113-1"></span>Platform::Architecture and Design::Diagnostic Mapping::Work Products

1 One diagnostic clear condition to port

1 One diagnostic EnableConditionToPorts

1 One diagnostic EventToPort mapping

1 One diagnostic generic UDS service handler to port mapping

1 One diagnostic memory destination to

1 One diagnostic OperationCycleToPorts

1 One diagnostic security level to port

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 One diagnostic data mapping

1 One diagnostic service data identifier to

1 One diagnostic storage condition to port

1 One diagnostic upload/download to port

1..\* fully: The linkage between the diagnostic mappings and the corresponding

1..\* partially: The diagnostic mapping for a

mappings and the corresponding

1..\* The diagnostic mapping for a Machine, except the linkage between the mappings and the corresponding

Machine, except the linkage between the

port mapping

mapping

mapping

ProcessDesigns

ProcessDesigns

<span id="page-114-2"></span>ProcessDesigns

Platform::Architecture and Design::Diagnostic Mapping::Work Products

An operation cycle is the execution of monitor within an application, from a start point to a defined end point inside the application run.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

to Port(s)

to Port(s)

[Design](#page-103-4)

[Mapping](#page-43-1)

[Design](#page-103-4)

*Artifact* **Diagnostic Operation Cycle**

*Relation Type Related Element Mul. Note*

[chine Extract](#page-110-2)

Aggregated by [Diagnostic Ma-](#page-110-2)

<span id="page-114-1"></span>**3.6.2.7 Diagnostic Storage Condition**

tic Service Data Identifier to Port(s)

Storage Condition

Upload/Download

[nostic Mapping](#page-103-4) [with Process](#page-103-4)

[nostic Mapping](#page-103-4) [with Process](#page-103-4)

**Table 3.54: Diagnostic Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Represents a definition of an operation cycle that is base of the event qualifying and for DEM scheduling.

0..\*

**Table 3.55: Diagnostic Operation Cycle**

— AUTOSAR CONFIDENTIAL —

Produced by Map Diagnos-

Produced by Map Diagnostic

Produced by Map Diagnostic

Produced by [Associate Diag-](#page-103-4)

Produced by [Design Diagnostic](#page-43-1)

Consumed by [Associate Diag-](#page-103-4)

<span id="page-114-0"></span>**3.6.2.6 Diagnostic Operation Cycle**

*Brief Description*

*Kind*

115 of 166

*Artifact* **Diagnostic Storage Condition**

*Relation Type Related Element Mul. Note*

<span id="page-115-2"></span>**3.7.1.1 Generate Header Files for Service Interfaces**

*Task Definition* **Generate Header Files for Service Interfaces**

be implemented.

[Service Interfaces](#page-120-3)

<span id="page-115-3"></span>**3.7.1.2 Design Software Component for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[Description](#page-91-2)

Consumes [Service Interface](#page-91-2)

Produces [Header Files for](#page-120-3)

[chine Extract](#page-110-2)

Aggregated by [Diagnostic Ma-](#page-110-2)

<span id="page-115-0"></span>**3.7 Adaptive Software**

ment of Adaptive Software.

<span id="page-115-1"></span>**3.7.1 Tasks**

116 of 166

*Brief Description*

*Kind*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

<span id="page-115-5"></span>0..\*

**Table 3.56: Diagnostic Storage Condition**

This chapter contains the definition of work products and tasks used for the develop-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Generate header files for service interfaces with proxies and skeletons *Description* Header files are generated based on service interfaces. Therefore, the

**Table 3.57: Generate Header Files for Service Interfaces**

— AUTOSAR CONFIDENTIAL —

header files are generated regardless of the usage of services by a specific software component. For each service interface one proxy header file and one skeleton header file is generated. The generation contains the header files for the implementation of the software

component as well as the service proxies and skeletons, which need to

<span id="page-115-4"></span>generated.

generated.

1..\* For all service interfaces header files are

1..\* One proxy header file and one skeleton header file per service interface are

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Represents the definition of a diagnostic storage condition.

Platform::Architecture and Design::Diagnostic Mapping::Work Products

<span id="page-116-2"></span>design of software components will probably be performed by an Application Software Designer of a Tier 2 company

implemented by the software component

<span id="page-116-3"></span>ports that implement service interfaces

1..\* All service interfaces that shall be

1 Software component model with the

1..\* Proxy and skeleton header files are the basis for implementing the software

1..\* The software component model as input for the implementation of the software

1 The source code of the software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Design Software Component for Adaptive Platform**

interfaces.

*Relation Type Related Element Mul. Note*

[Description](#page-91-2)

[form](#page-123-2)

<span id="page-116-0"></span>**3.7.1.3 Implement Software Component Functionality**

described. *Relation Type Related Element Mul. Note*

[form](#page-123-2)

[Service Interfaces](#page-120-3)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

[nent Source Code](#page-125-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

*Task Definition* **Implement Software Component Functionality**

Consumes [Service Interface](#page-91-2)

Produces [Software Compo-](#page-123-2)

Consumes [Header Files for](#page-120-3)

Consumes [Software Compo-](#page-123-2)

Produces [Software Compo-](#page-125-2)

<span id="page-116-1"></span>**3.7.1.4 Compile Software Component**

117 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Design a software component with ports that implement service

*Description* A software component is defined with its ports. Each port implements a

Performed by [Tier 2](#page-82-3) 1 Application Software Designer: The

**Table 3.58: Design Software Component for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

**Table 3.59: Implement Software Component Functionality**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Implement the core functionality of the software component. *Description* In this task, the core functionality of the software component is

service interface. If a software component requires a service interface, an RPort is used. If it provides a service interface, an PPort is used. A hierarchy of software components is described by a composition.

implemented. This can be done independently of the main function of the executable, where the scheduling local to the executable is

component

component.

component

*Task Definition* **Compile Software Component**

<span id="page-117-3"></span>service interfaces.

to the integrator.

[nent Source Code](#page-125-2)

[Service Interfaces](#page-120-3)

[nent Object Code](#page-125-1)

*Brief Description* Develop the main function for one executable.

[nent Source Code](#page-125-2)

*Relation Type Related Element Mul. Note*

<span id="page-117-1"></span>**3.7.1.6 Configure Serialization for Adaptive Platform**

[Header Files](#page-129-4)

*Relation Type Related Element Mul. Note*

[figuration](#page-120-2)

Consumes [Build Chain Con-](#page-120-2)

Consumes [Software Compo-](#page-125-2)

Consumes [Header Files for](#page-120-3)

Consumes [Middleware Library](#page-129-4)

Produces [Software Compo-](#page-125-1)

*Task Definition* **Develop Main Function**

Consumes [Software Compo-](#page-125-2)

118 of 166

<span id="page-117-0"></span>**3.7.1.5 Develop Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Compile the software component in order to produce object code. *Description* Compile the software component together with the header files for

given beforehand to the application developer.

**Table 3.60: Compile Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* For one executable, which can contain several software components,

components inside the executable.

Produces [Main Function](#page-122-2) 1 One main function per executable

**Table 3.61: Develop Main Function**

— AUTOSAR CONFIDENTIAL —

This task can be performed by the application developer in case software component object code shall be delivered. In this case, the used compiler and compiler settings need to be agreed on between application developer and integrator. This Build Chain Configuration is

On the other hand, this task can be performed by the integrator. In this case, the application developer has delivered the source code directly

component

for compilation

<span id="page-117-2"></span>after compilation

one main function is developed. The main function defines the control

1..\* Scheduling and communication of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable is defined

several software components within one

flow of the executable including the scheduling of the software

1 Settings used for compiling the software

1 Source code of the software component

0..\* Library header files needed for compiling

1 Object code of the software component

1..\* Used header files of the software component for compilation

the software components

*Task Definition* **Configure Serialization for Adaptive Platform**

needs to be defined.

*Relation Type Related Element Mul. Note*

[Description](#page-91-2)

[figuration](#page-122-3)

<span id="page-118-0"></span>**3.7.1.7 Generate Serialization Code for Adaptive Platform**

*Task Definition* **Generate Serialization Code for Adaptive Platform**

*Brief Description* Generate serialization code for service interfaces.

*Relation Type Related Element Mul. Note*

[figuration](#page-122-3)

[Description](#page-91-2)

[Source Code](#page-123-3)

*Task Definition* **Implement Service Proxies and Skeletons**

for the platform.

[Service Interfaces](#page-120-3)

*Relation Type Related Element Mul. Note*

Consumes [Header Files for](#page-120-3)

119 of 166

<span id="page-118-1"></span>**3.7.1.8 Implement Service Proxies and Skeletons**

Consumes [Service Interface](#page-91-2)

Produces [Serialization Con-](#page-122-3)

Consumes [Serialization Con-](#page-122-3)

Consumes [Service Interface](#page-91-2)

Produces [Serialization](#page-123-3)

*Brief Description* Define serialization properties for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Define the properties of the serialization, i.e. how the data in the

**Table 3.62: Configure Serialization for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks

*Description* Generate the serialization code based on the configuration settings.

**Table 3.63: Generate Serialization Code for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Implement service proxies and skeletons for an Adaptive Platform *Description* Service proxies and skeletons for an Adaptive Platform, i.e. the method

— AUTOSAR CONFIDENTIAL —

service interfaces shall be serialized for the transport on SOME/IP. The alignment, session handling, size of length indicator and endianness

<span id="page-118-3"></span>interfaces

<span id="page-118-4"></span>generated

calls that are used for service-oriented communication, are

implemented. The implementation is based on the serialization settings

1..\* Header files contain proxies and skeletons to be implemented

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-118-2"></span>0..1 Optional if you only configure default values for the serialization

1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

1..\* Service interfaces that are implemented

1 Source code for the serialization can be

by the software components are needed for generating the serialization code

1..\* Serialization of data is needed for implementing service proxies and

1..\* Implementation of service proxies and skeletons given as source code

1 Settings for the compiler and linker

0..\* Source code of service proxies and

0..\* Software component to be linked together to one executable

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\* Libraries needed to build the executable

0..\* Platform modules to be linked together to

0..1 Serialization for the executable

skeletons

code and necessary middleware libraries. Together with the main

skeletons

one executable

1 One executable is built

*Relation Type Related Element Mul. Note*

[figuration](#page-122-3)

[ies and Skeletons](#page-121-2)

**Table 3.64: Implement Service Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Adaptive Application::Tasks *Brief Description* Build executable based on one or more software components. *Description* The software components are linked together with the serialization

function, the executable is build.

Consumes [Main Function](#page-122-2) 1 One main function per executable

**Table 3.65: Build (Adaptive) Executable**

— AUTOSAR CONFIDENTIAL —

Consumes [Serialization Con-](#page-122-3)

Produces [Implemented Prox-](#page-121-2)

<span id="page-119-0"></span>**3.7.1.9 Build (Adaptive) Executable**

Consumes [Build Chain Con-](#page-120-2)

Consumes [Implemented Prox-](#page-121-2)

Consumes [Middleware Li-](#page-130-2)

Consumes [Platform Object](#page-132-1)

Consumes [Software Compo-](#page-125-1)

Produces (Adaptive) Exe-

<span id="page-119-2"></span>**3.7.2.1 Build Chain Configuration**

<span id="page-119-1"></span>**3.7.2 Work Products**

120 of 166

Consumes [Serialization](#page-123-3)

*Task Definition* **Build (Adaptive) Executable**

*Relation Type Related Element Mul. Note*

[figuration](#page-120-2)

[braries](#page-130-2)

[Code](#page-132-1)

cutable

[Source Code](#page-123-3)

[ies and Skeletons](#page-121-2)

[nent Object Code](#page-125-1)

<span id="page-120-2"></span>1 Settings for the compiler and linker

1 Settings used for compiling the software

*Deliverable* **Build Chain Configuration**

*Relation Type Related Element Mul. Note*

Executable

[Component](#page-117-3)

*Deliverable* **Header Files for Service Interfaces**

*Brief Description* Header files generated for service interfaces

software component.

[Files for Service](#page-115-4)

[Proxies and Skele-](#page-118-4)

[ware Component](#page-116-3) [Functionality](#page-116-3)

Consumed by [Integrate Software](#page-52-0) 0..\* Proxies and skeletons to be implemented

**Table 3.67: Header Files for Service Interfaces**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[tons](#page-118-4)

[Interfaces](#page-115-4)

[Component](#page-117-3)

Consumed by Build (Adaptive)

Consumed by [Compile Software](#page-117-3)

<span id="page-120-0"></span>**3.7.2.2 Header Files for Service Interfaces**

*Kind* Source Code

Produced by [Generate Header](#page-115-4)

Consumed by [Compile Software](#page-117-3)

Consumed by [Implement Service](#page-118-4)

Consumed by [Implement Soft-](#page-116-3)

<span id="page-120-1"></span>**3.7.2.3 (Adaptive) Executable**

121 of 166

*Kind* Text

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Used compiler and compiler settings for building the executable

Consumed by [Integrate Software](#page-52-0) 1 Needed for linking all artifacts

Platform::Adaptive Application::Work Products

settings. These settings are platform implementation specific.

<span id="page-120-3"></span>component

• proxy header files for service discovery and method invocation

• skeleton header files for method calls and event publishing

The header files are the basis for implementing the functionality of a

generated.

component

1..\* One proxy header file and one skeleton header file per service interface are

1..\* Proxy and skeleton header files are the basis for implementing the software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1..\* Used header files of the software component for compilation

1..\* Header files contain proxies and skeletons to be implemented

*Description* The Build Chain Configuration contains the used compiler and compiler

**Table 3.66: Build Chain Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The generated header files of service interfaces consist of

Platform::Adaptive Application::Work Products

as well as event subscription and reception

*Deliverable* **(Adaptive) Executable**

*Kind* Executable

Produced by Build (Adaptive)

Consumed by [Create Execution](#page-61-1)

Consumed by Collect belonging

Consumed by [Create Software](#page-74-1)

Consumed by Identify necessary

Consumed by [Set Up Initial Ma-](#page-68-1)

*Kind* Source Code

122 of 166

Produced by [Implement Service](#page-118-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Executable containing one or more software components *Description* The executable can contain an arbitrary hierarchy of software

Produced by [Integrate Software](#page-52-0) 1 Software is integrated into one

Consumed by [Define Process](#page-135-3) 1 Executable to be instantiated

**Table 3.68: (Adaptive) Executable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Implemented source code for the service proxies and skeletons.

Platform::Adaptive Application::Work Products

— AUTOSAR CONFIDENTIAL —

(software) artifacts of Sub Software

(software) artifacts

executable.

Executable

[Manifest](#page-61-1)

Clusters

[Package](#page-74-1)

[chine](#page-68-1)

<span id="page-121-0"></span>**3.7.2.4 Implemented Service Proxies and Skeletons**

*Artifact* **Implemented Proxies and Skeletons**

*Relation Type Related Element Mul. Note*

[tons](#page-118-4)

*Brief Description* Implemented service proxies and skeletons

[Proxies and Skele-](#page-118-4)

*Relation Type Related Element Mul. Note*

<span id="page-121-1"></span>Platform::Adaptive Application::Work Products

components. The software components contain the functionality of the

1 One executable is built

1 One executable can be instantiated

0..\* Executables of deployed processes

0..\* Executables of deployed processes

0..\* Executables of deployed processes

<span id="page-121-2"></span>upload other software.

0..\* Executables of those Platform modules and Adaptive Applications that should run on a initially configured machine. Beside the OS, at least the UCM and connected Platform modules (e.g., a diagnostic communication manager) need to be installed in order to be able to

1..\* Implementation of service proxies and skeletons given as source code

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable

several times

Executables can be of category application-level or platform-level.

0..\* Source code of service proxies and

1 One main function per executable is

1 Main function for platform-level

1 One main function per executable

<span id="page-122-3"></span>1 One main function per executable

1..\* Serialization properties for the service

1..\* Configuration settings are the basis for generating the serialization code.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

skeletons

control flow of the executable including the scheduling of the software

produced

executable

interfaces. For SOME/IP, this is e.g. the length of length fields that is

interfaces

**Table 3.69: Implemented Proxies and Skeletons**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This artifact is the main function for one executable. It contains the

components inside the executable.

Consumed by [Integrate Software](#page-52-0) 1 One main function per executable

**Table 3.70: Main Function**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Configuration of serialization of the data in the service interface *Description* Settings necessary for the serialization of the data in the service

put in front of an array.

[ization for Adaptive](#page-118-2)

[ization Code for](#page-118-3) [Adaptive Platform](#page-118-3)

Platform::Adaptive Application::Work Products

— AUTOSAR CONFIDENTIAL —

<span id="page-122-2"></span>Platform::Adaptive Application::Work Products

*Relation Type Related Element Mul. Note*

*Brief Description* Main function of an executable

*Relation Type Related Element Mul. Note*

[Software](#page-46-1)

[Function](#page-117-2)

Executable

<span id="page-122-1"></span>**3.7.2.6 Serialization Configuration for Adaptive Platform**

*Deliverable* **Serialization Configuration**

*Relation Type Related Element Mul. Note*

[Platform](#page-118-2)

*Kind* AUTOSAR XML

Produced by [Configure Serial-](#page-118-2)

Consumed by [Generate Serial-](#page-118-3)

123 of 166

[ware](#page-49-4)

[tive Application](#page-46-1)

[Platform-level Soft-](#page-49-4)

Executable

Consumed by Build (Adaptive)

*Deliverable* **Main Function**

*Kind* Source Code

Produced by [Develop Adap-](#page-46-1)

Produced by [Develop Adaptive](#page-49-4)

Produced by [Develop Main](#page-117-2)

Consumed by Build (Adaptive)

<span id="page-122-0"></span>**3.7.2.5 Main Function**

1..\* Serialization of data is needed for implementing service proxies and

1 Source code for the serialization can be

0..1 Serialization for the executable

<span id="page-123-3"></span>skeletons

<span id="page-123-2"></span>generated

its ports. A RPort is used, if the software component requires a service interface. A PPort is used, if the software component provides a service interface. A software component can also be of type

1 Software component model with the

1..\* Output of component model for the software components

1 Used to map the service instances to ports of a software component

1 In case the service instances are mapped to ports of a software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

component

ports that implement service interfaces

*Relation Type Related Element Mul. Note*

[tons](#page-118-4)

*Artifact* **Serialization Source Code**

*Brief Description* Serialization of data

Produced by [Generate Serial-](#page-118-3)

Consumed by Build (Adaptive)

*Kind* AUTOSAR XML

Produced by [Design Software](#page-116-2)

Produced by [Develop Adap-](#page-46-1)

Consumed by [Define and Con-](#page-64-1)

Consumed by [Map Service In-](#page-141-2)

124 of 166

*Kind* Source Code

[Proxies and Skele-](#page-118-4)

*Description* Source code for serializing data with SOME/IP.

[ization Code for](#page-118-3) [Adaptive Platform](#page-118-3)

<span id="page-123-1"></span>**3.7.2.8 Software Component Description for Adaptive Platform**

*Deliverable* **Software Component Description for Adaptive Platform**

*Brief Description* Description of a software component for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of a software component for the Adaptive Platform with all

— AUTOSAR CONFIDENTIAL —

Platform::Adaptive Application::Work Products

*Relation Type Related Element Mul. Note*

Executable

composition.

[Component for](#page-116-2) [Adaptive Platform](#page-116-2)

[tive Application](#page-46-1)

[figure Service In-](#page-64-1)

[stance to Port Pro-](#page-141-2)

*Relation Type Related Element Mul. Note*

[Software](#page-46-1)

[stances](#page-64-1)

[totype](#page-141-2)

**Table 3.71: Serialization Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

**Table 3.72: Serialization Source Code**

Platform::Adaptive Application::Work Products

Consumed by [Implement Service](#page-118-4)

<span id="page-123-0"></span>**3.7.2.7 Serialization Source Code**

1..\* Description of a software component for the Adaptive Platform with all its ports,

1..\* The software component model as input for the implementation of the software

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of a software component for the Adaptive Platform with all its ports,

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

1..\* Description of software component for the Adaptive Platform with all their (service) ports, known at design time.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

available at design time.

available at design time.

component.

*Relation Type Related Element Mul. Note*

[Mapping](#page-43-1)

Port(s)

[Data](#page-104-2)

to Port(s)

Port(s)

(s)

Port(s)

Port(s)

to Port(s)

to Port(s)

[ware Component](#page-116-3) [Functionality](#page-116-3)

Clear Condition to

Enable Condition

Event to Port(s)

Generic UDS Service Handler to

dicator to Port(s)

Memory Destination to Port

Operation Cycle to

Security Level to

tic Service Data Identifier to Port(s)

Storage Condition

Upload/Download

**Table 3.73: Software Component Description for Adaptive Platform**

— AUTOSAR CONFIDENTIAL —

Consumed by [Design Diagnostic](#page-43-1)

Consumed by [Implement Soft-](#page-116-3)

Consumed by Map Diagnostic

Consumed by [Map Diagnostic](#page-104-2)

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic In-

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnostic

Consumed by Map Diagnos-

Consumed by Map Diagnostic

Consumed by Map Diagnostic

<span id="page-124-0"></span>**3.7.2.9 Software Component Object Code**

125 of 166

<span id="page-125-1"></span>1 Object code of the software component

after compilation

<span id="page-125-2"></span>executable

software component. The deliverable includes documentation of the

In case the integrator is completely responsible for the compilation of the software components and the build of the executable, the source

component

for compilation

executable

1 The source code of the software

0..\* Software components as source code

1 Source code of the software component

several software components within one

1..\* Scheduling and communication of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable is defined

0..\* Compiled software components

0..\* Software component to be linked together to one executable

*Deliverable* **Software Component Object Code**

*Brief Description* Object code of one software component

*Relation Type Related Element Mul. Note*

[Component](#page-117-3)

[Software](#page-46-1)

Executable

*Deliverable* **Software Component Source Code**

*Relation Type Related Element Mul. Note*

[Software](#page-46-1)

[Function](#page-117-2)

[Component](#page-117-3)

[tive Application](#page-46-1)

*Kind* Object Code

Produced by [Compile Software](#page-117-3)

Produced by [Develop Adap-](#page-46-1)

Consumed by Build (Adaptive)

<span id="page-125-0"></span>**3.7.2.10 Software Component Source Code**

*Kind* Source Code

Produced by [Implement Soft-](#page-116-3)

Produced by [Develop Adap-](#page-46-1)

Consumed by [Compile Software](#page-117-3)

Consumed by [Develop Main](#page-117-2)

126 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Compiled software component source code. Since these software

Consumed by [Integrate Software](#page-52-0) 0..\* Object code for application-level

**Table 3.74: Software Component Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This deliverable contains the source code of the core functionality of a

*Brief Description* Source code of the core functionality of a software component

code will be delivered directly.

Consumed by [Integrate Software](#page-52-0) 0..\* Source code for application-level

**Table 3.75: Software Component Source Code**

— AUTOSAR CONFIDENTIAL —

software component.

[ware Component](#page-116-3) [Functionality](#page-116-3)

[tive Application](#page-46-1)

Platform::Adaptive Application::Work Products

Platform::Adaptive Application::Work Products

components belong to application-level executables, their implementation is restricted to use the standardized ara API.

<span id="page-126-0"></span>**3.8 Platform and Machine**

<span id="page-126-2"></span>**3.8.1.1 Define ECU Description**

<span id="page-126-1"></span>**3.8.1 Tasks**

127 of 166

definition and configuration of a machine.

The reference to the performing role is given in [\[1\]](#page-10-0).

Tasks *Brief Description* Define a particular ECU's resources.

*Relation Type Related Element Mul. Note*

[Description](#page-130-1)

*Task Definition* **Describe Available HW Resources**

Machine. *Relation Type Related Element Mul. Note*

Performed by System Engineer 1 Produces [ECU Resources](#page-130-1)

<span id="page-126-3"></span>**3.8.1.2 Describe Available HW Resources**

*Task Definition* **Define ECU Description**

This chapter contains the definition of work products and tasks, which are used for the

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define a particular ECU's resources by describing Hardware Elements,

PinGroups, connections between HW Pins.

**Table 3.76: Define ECU Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

— AUTOSAR CONFIDENTIAL —

*Brief Description* Description of available hardware resources for the machine *Description* Optional step for describing available hardware resources for the

<span id="page-126-5"></span>pins, connections.The HW Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements, connections between HW

<span id="page-126-4"></span>1..\* Decription of the ECU

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Definition of available HW resources for the Machine based on the description of

<span id="page-127-3"></span>the ECU

function group states individually control groups of functionally

Produces [Machine Manifest](#page-131-2) 0..1 Available hardware resources of machine

**Table 3.77: Describe Available HW Resources**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define function group states of the Machine. Function groups with

Produces [Function Groups](#page-134-5) 0..1 Function groups defined for the Machine

<span id="page-127-4"></span>**Table 3.78: Define Function Groups**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define timeouts for function group states in terms of enter / exit

Consumes [Function Groups](#page-134-5) 1 Function Groups of a Machine

Produces [Per State Timeouts](#page-134-4) 0..1 PerState Timeouts defined for a Machine

**Table 3.79: Define State Timeouts**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

Consumes [Process](#page-137-2) 1 Description of a dedicated Process

— AUTOSAR CONFIDENTIAL —

<span id="page-127-5"></span>1 Mapping of exactly one Process to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

exactly one Machine

coherent Application processes.

*Relation Type Related Element Mul. Note*

[Description](#page-130-1)

*Brief Description* Define Function groups of the Machine

*Relation Type Related Element Mul. Note*

*Brief Description* Define timeouts for function group states

timeouts. *Relation Type Related Element Mul. Note*

Consumes [ECU Resources](#page-130-1)

*Task Definition* **Define Function Groups**

<span id="page-127-0"></span>**3.8.1.3 Define Function Groups**

<span id="page-127-1"></span>**3.8.1.4 Define State Timeouts**

<span id="page-127-2"></span>**3.8.1.5 Map Process To Machine**

*Task Definition* **Map Process To Machine**

Produces [Process to Ma-](#page-133-4)

128 of 166

*Brief Description* Map processes to a particular Machine *Description* Map processes to a particular Machine. *Relation Type Related Element Mul. Note*

[chine Mapping](#page-133-4)

*Task Definition* **Define State Timeouts**

*Relation Type Related Element Mul. Note*

*Task Definition* **Configure OS for Adaptive Platform**

*Relation Type Related Element Mul. Note*

[form](#page-133-3)

*Task Definition* **Configure Log and Trace module**

*Brief Description* Configure the Log and Trace module

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

Consumes [Operating System](#page-133-3)

<span id="page-128-1"></span>**3.8.1.7 Configure Log and Trace module**

<span id="page-128-2"></span>**3.8.1.8 Configure DoIP**

129 of 166

*Task Definition* **Configure DoIP**

*Brief Description* Configure DoIP

<span id="page-128-0"></span>**3.8.1.6 Configure OS for Adaptive Platform**

**Table 3.80: Map Process To Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Configure the operating system, e.g. the resource groups and the timer

**Table 3.81: Configure OS for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define the Machine-specific configuration settings for the Log and

Consumes [Machine Design](#page-102-2) 0..1 Configuration settings of the network

Produces [Machine Manifest](#page-131-2) 1 Configuration of the Log and Trace

**Table 3.82: Configure Log and Trace module**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

Consumes [Machine Design](#page-102-2) 0..1 Configuration settings of the network

— AUTOSAR CONFIDENTIAL —

*Description* Define the Machine-specific configuration settings for DoIP.

Trace functional cluster.

<span id="page-128-5"></span>1 OS to be configured

<span id="page-128-4"></span>connections and service discovery network exchange of a Machine

connections and service discovery network exchange of a Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-128-3"></span>module

*Brief Description* Configuration of the platform and the platform modules

granularity can be defined.

Produces [Machine Manifest](#page-131-2) 0..1 Configuration settings of OS

[for Adaptive Plat-](#page-133-3)

<span id="page-129-5"></span>connections and service discovery network exchange of a Machine

<span id="page-129-4"></span>0..\* Library header files needed for compiling

0..\* Library header files needed for compiling the adaptive platform-level software

the software components

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

<span id="page-129-0"></span>**3.8.1.9 Configure NM module**

<span id="page-129-1"></span>**3.8.2 Work Products**

*Task Definition* **Configure NM module**

*Brief Description* Configure the NM module

<span id="page-129-2"></span>**3.8.2.1 Middleware Library Header Files**

*Kind* Source Code

<span id="page-129-3"></span>**3.8.2.2 Middleware Libraries**

130 of 166

Consumed by [Compile Software](#page-117-3)

Consumed by [Develop Adaptive](#page-49-4)

*Relation Type Related Element Mul. Note*

*Artifact* **Middleware Library Header Files**

*Brief Description* Header files of middleware libraries

*Relation Type Related Element Mul. Note*

[ware](#page-49-4)

development.

[Component](#page-117-3)

[Platform-level Soft-](#page-49-4)

Produces [Machine Manifest](#page-131-2) 0..1 Configuration of DoIP

**Table 3.83: Configure DoIP**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Machine Configuration::Tasks

*Description* Define the Machine-specific configuration settings for the NM module.

**Table 3.84: Configure NM module**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* Header files of middleware libraries, which are needed for application

**Table 3.85: Middleware Library Header Files**

— AUTOSAR CONFIDENTIAL —

Consumes [Machine Design](#page-102-2) 0..1 Configuration settings of the network

Produces [Machine Manifest](#page-131-2) 0..1 Configuration of the NM module

<span id="page-130-2"></span><span id="page-130-1"></span>0..\* Libraries needed to build the executable

*Artifact* **Middleware Libraries**

*Relation Type Related Element Mul. Note*

*Artifact* **ECU Resources Description**

*Relation Type Related Element Mul. Note*

Description

[HW Resources](#page-126-4)

Abstraction Com-

[scription](#page-126-5)

Topology

faces

ponent

ecutable

Executable

The references to other tasks and work products are given in [\[1\]](#page-10-0).

Work products *Brief Description* Definition of the resources available on an ECU.

*Kind* Object Code

Consumed by Build (Adaptive)

<span id="page-130-0"></span>**3.8.2.3 ECU Resources Description**

*Kind* AUTOSAR XML

Aggregated by Complete ECU

Produced by [Define ECU De-](#page-126-5)

Consumed by [Describe Available](#page-126-4)

Consumed by Define System

Consumed by Define BSW Inter-

Consumed by Define ECU

Consumed by Generate ECU Ex-

131 of 166

Consumed by Extend Topology 0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products *Brief Description* Middleware libraries that are needed in order to build the executable *Description* Object code of middleware libraries. These are linked together with

other object code in order to build an Executable.

**Table 3.86: Middleware Libraries**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Definition of the resources available on an ECU. It mainly contains a

represented as a set of HwDescriptionEntity -s

1

1..\*

0..1

0..1

Consumed by [Define machine](#page-57-0) 0..1 All resources which are available for the

— AUTOSAR CONFIDENTIAL —

description of hardware elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

1..\* Decription of the ECU

the ECU

ECU

1 Definition of available HW resources for the Machine based on the description of

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..1 Meth.bindingTime = SystemDesignTime

1 Machine is configured and software can

<span id="page-131-3"></span>now be deployed

*Relation Type Related Element Mul. Note*

Module

sources

nent Resources

Driver Component

sor or Actuator

Component

*Deliverable* **Configured Machine on Adaptive ECU**

*Brief Description* Configured Adaptive Platform instance

*Relation Type Related Element Mul. Note*

[chine](#page-68-1)

0..1

0..1

0..\*

0..\*

**Table 3.87: ECU Resources Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This work product is a configured Adaptive Platform instance, i.e. a

**Table 3.88: Configured Machine on Adaptive ECU**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

Aggregates [Function Groups](#page-134-5) 1 Function Groups configuration of a

Aggregates [Per State Timeouts](#page-134-4) 1 PerState Timeouts configuration of a

— AUTOSAR CONFIDENTIAL —

*Description* Description of deployment content for the configuration of the machine,

<span id="page-131-2"></span>Platform::Machine Configuration::Work Products

independent of any service instances or applications.

machine

Machine

Machine

1..\* All ProcessToMachineMappings of a

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform::Machine Configuration::Work Products

configured machine, where software can be deployed on. The configuration settings are based on the Machine Manifest.

Consumed by Implement a BSW

Consumed by Measure Compo-

Consumed by Measure Re-

Consumed by Define Complex

Consumed by Define VFB Sen-

Use meta model element HwElement 1

<span id="page-131-0"></span>**3.8.2.4 Configured Machine on Adaptive ECU**

*Kind* Custom

<span id="page-131-1"></span>**3.8.2.5 Machine Manifest**

Produced by [Set Up Initial Ma-](#page-68-1)

*Deliverable* **Machine Manifest**

*Kind* AUTOSAR XML

Aggregates [Process to Ma-](#page-133-4)

132 of 166

*Brief Description* Configuration of the machine

*Relation Type Related Element Mul. Note*

[chine Mapping](#page-133-4)

1 Configuration of the Log and Trace

0..1 Configuration of the NM module

0..1 Configuration settings of OS

configuration settings for one Machine

0..1 Available hardware resources of machine

1 The machine manifest describes all the configuration settings for one Machine

1 Instantiation is defined on one specific

1 Execution dependencies are defined per

1 Startup configuration is defined per machine mode given in the Machine

1 Containing all configuration settings for

module

machine

Manifest

standardized service interfaces, as e.g. for the Adaptive Diagnostic Manager, where part of the platform module has been implemented in terms of a software component. Alternatively, the implementation is not based on software components and hence pure platform object code (as e.g. Execution Management). A main function is needed in order to

1..\* Object code of platform module

one executable

0..\* Platform modules to be linked together to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-132-1"></span>the Machine

machine mode.

*Relation Type Related Element Mul. Note*

[module](#page-129-5)

[Trace module](#page-128-4)

Produced by [Configure DoIP](#page-128-3) 0..1 Configuration of DoIP

[Adaptive Platform](#page-128-5)

[HW Resources](#page-126-4)

[configuration](#page-58-0)

[Dependencies](#page-135-2)

[Configuration](#page-135-4)

[Manifest](#page-61-1)

[chine](#page-68-1)

*Brief Description* Object code of platform-level software

*Relation Type Related Element Mul. Note*

[ware](#page-49-4)

Executable

build the executable.

[Platform-level Soft-](#page-49-4)

Produced by [Define machine](#page-57-0) 1 The machine manifest describes all the

**Table 3.89: Machine Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* This is the object code of platform modules. It might be based on

Consumed by [Integrate Software](#page-52-0) 0..\* Object code for platform-level executable

**Table 3.90: Platform Object Code**

— AUTOSAR CONFIDENTIAL —

Produced by [Configure Log and](#page-128-4)

Produced by [Configure NM](#page-129-5)

Produced by [Configure OS for](#page-128-5)

Produced by [Describe Available](#page-126-4)

In/out [Finalize machine](#page-58-0)

Consumed by [Create Execution](#page-61-1)

Consumed by [Define Execution](#page-135-2)

Consumed by [Define Startup](#page-135-4)

Consumed by [Set Up Initial Ma-](#page-68-1)

*Deliverable* **Platform Object Code**

<span id="page-132-0"></span>**3.8.2.6 Platform Object Code**

*Kind* Object Code

133 of 166

Produced by [Develop Adaptive](#page-49-4)

Consumed by Build (Adaptive)

<span id="page-133-0"></span>**3.8.2.7 Operating System for Adaptive Platform**

*Kind* Source Code

Produced by [Select OS Distribu-](#page-54-3)

Consumed by [Configure OS for](#page-128-5)

Consumed by [Finalize machine](#page-58-0)

Consumed by [Set Up Initial Ma-](#page-68-1)

<span id="page-133-1"></span>**3.8.2.8 Process to Machine Mapping**

Produced by [Map Process To](#page-127-5)

*Brief Description*

<span id="page-133-2"></span>**3.8.2.9 Function Groups**

*Kind*

134 of 166

*Deliverable* **Operating System for Adaptive Platform**

*Brief Description* Operating System for the Adaptive Platform

[Adaptive Platform](#page-128-5)

[configuration](#page-58-0)

Configuration

one machine.

*Relation Type Related Element Mul. Note*

[Machine](#page-127-5)

*Relation Type Related Element Mul. Note*

[tion](#page-54-3)

[chine](#page-68-1)

*Artifact* **Process to Machine Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Platform::Work Products

*Description* The operating system for the Adaptive Platform is a platform module,

for configuring and setting up the machine.

**Table 3.91: Operating System for Adaptive Platform**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* A Process to Machine Mapping links exactly one Process to exactly

**Table 3.92: Process to Machine Mapping**

— AUTOSAR CONFIDENTIAL —

Platform::Deployment::Define and Configure Machine::Machine

which does not have an Execution Manifest and therefore does not follow the workflow of platform-level applications. The OS is the basis

<span id="page-133-3"></span>1 Selected OS distribution

1 OS to be configured

1 OS to be configured

<span id="page-133-4"></span>1 OS to be installed on machine

1 Mapping of exactly one Process to

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

exactly one Machine

0..1 Function groups defined for the Machine

0..1 PerState Timeouts defined for a Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Function Groups of a Machine

*Artifact* **Function Groups**

Produced by [Define Function](#page-127-3)

Consumed by [Define State Time-](#page-127-4)

*Artifact* **Per State Timeouts**

*Brief Description* Define state timeouts

Produced by [Define State Time-](#page-127-4)

<span id="page-134-1"></span>**3.9 Execution Manifest**

creating the execution manifest.

<span id="page-134-3"></span>**3.9.1.1 Define Process**

<span id="page-134-0"></span>**3.8.2.10 Per State Timeouts**

*Brief Description*

*Kind*

*Kind*

<span id="page-134-2"></span>**3.9.1 Tasks**

135 of 166

Configuration

*Relation Type Related Element Mul. Note*

[Groups](#page-127-3)

Configuration

states.

*Relation Type Related Element Mul. Note*

[outs](#page-127-4)

[outs](#page-127-4)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This artifact contains the configuration of function groups of a machine.

**Table 3.93: Function Groups**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Adaptive

*Description* This artifact contains the configuration of timeouts for function group

**Table 3.94: Per State Timeouts**

This chapter contains the definition of work products and tasks, which are used for

— AUTOSAR CONFIDENTIAL —

<span id="page-134-5"></span>Platform::Deployment::Define and Configure Machine::Machine

<span id="page-134-4"></span>Platform::Deployment::Define and Configure Machine::Machine

*Task Definition* **Define Process**

Consumes (Adaptive) Exe-

<span id="page-135-0"></span>**3.9.1.2 Define Startup Configuration**

Produces [Mode-dependent](#page-138-3)

<span id="page-135-1"></span>**3.9.1.3 Define Execution Dependencies**

136 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Tasks

Produces [Process](#page-137-2) 1..\* Different instantiation of executables can

**Table 3.95: Define Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Tasks

*Description* Define the startup configuration for one process per machine mode.

Consumes [Process](#page-137-2) 1 Startup configuration to be defined for

**Table 3.96: Define Startup Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Tasks

*Description* Define the execution dependencies for one process to other processes

be launched before this process is started.

Consumes [Machine Manifest](#page-131-2) 1 Execution dependencies are defined per

Consumes [Process](#page-137-2) 1 Execution dependencies defined for one

— AUTOSAR CONFIDENTIAL —

Consumes [Machine Manifest](#page-131-2) 1 Startup configuration is defined per

<span id="page-135-3"></span>instantiated several times (e.g. with different startup parameters)

1 Executable to be instantiated

<span id="page-135-4"></span>result in different processes.

machine mode given in the Machine

1..\* Startup configuration of a process for

Manifest

process

<span id="page-135-2"></span>each mode

per machine mode. Referencing other processes means that they shall

machine mode.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

process

*Brief Description* Define a process as an instantiation of an executable

*Relation Type Related Element Mul. Note*

cutable

*Task Definition* **Define Startup Configuration**

*Relation Type Related Element Mul. Note*

[tion](#page-138-3)

*Task Definition* **Define Execution Dependencies**

*Relation Type Related Element Mul. Note*

*Brief Description* Define the startup configuration for one process

[Startup Configura-](#page-138-3)

*Brief Description* Define execution dependencies to other processes

*Description* Define the instantiation of executables. An executable can be

resulting in different processes.

1..\* Execution dependencies of a process for

respective ProcessDesign

ProcessDesign

design time for the real Process

<span id="page-136-3"></span>each mode

*Relation Type Related Element Mul. Note*

[tion](#page-138-3)

<span id="page-136-0"></span>**3.9.1.4 Associate Process with Process Design**

*Task Definition* **Associate Process with ProcessDesign**

*Relation Type Related Element Mul. Note*

[Startup Configura-](#page-138-3)

**Table 3.97: Define Execution Dependencies**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Tasks

*Description* Establish a 1:1 relation between a actual process and its placeholder during the design phase ProcessDesign.

Consumes [Process](#page-137-2) 1..\* Process as input in order to link it to the

Consumes [Process Design](#page-138-2) 1..\* ProcessDesign as placeholder during

**Table 3.98: Associate Process with ProcessDesign**

Execution Manifest

«nesting»

**Figure 3.2: Structure of Deliverable [Execution Manifest](#page-137-0)**

— AUTOSAR CONFIDENTIAL —

Process

1 «nesting»

> Mode-dependent Startup Configuration

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

0..\*

Produces [Process](#page-137-2) 1..\* A Process references a respective

Produces [Mode-dependent](#page-138-3)

*Brief Description*

<span id="page-136-1"></span>**3.9.2 Work Products**

137 of 166

<span id="page-136-2"></span>**3.9.2.1 Execution Manifest**

*Deliverable* **Execution Manifest**

*Kind* AUTOSAR XML

Aggregates [Mode-dependent](#page-138-3)

Produced by [Create Execution](#page-61-1)

Consumed by Collect belonging

Consumed by [Create Software](#page-74-1)

Consumed by Identify necessary

Consumed by [Set Up Initial Ma-](#page-68-1)

*Artifact* **Process**

*Kind* AUTOSAR XML

Produced by [Associate Pro-](#page-136-3)

Consumed by [Define Execution](#page-135-2)

<span id="page-137-1"></span>**3.9.2.2 Process**

138 of 166

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Work Products

*Description* The execution manifest defines the process with all its properties. It is

Aggregates [Process](#page-137-2) 1 The process is defined via the Execution

<span id="page-137-2"></span>**Table 3.99: Execution Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Work Products

*Description* The process is the top-level element of the Execution Manifest and

Produced by [Define Process](#page-135-3) 1..\* Different instantiation of executables can

— AUTOSAR CONFIDENTIAL —

adaptive platform and refers to a POSIX process.

<span id="page-137-0"></span>defined for a specific machine by referencing its modes in the startup

Manifest

executable

references an executable. It is the unit of deployment on the AUTOSAR

ProcessDesign

process

1..\* A Process references a respective

result in different processes.

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Execution dependencies defined for one

0..\* For each process the startup

Execution Manifest

configuration can be defined in the

1..\* One execution manifest per instantiated

0..\* Several processes can be deployed

0..\* Several processes can be deployed

0..\* Several processes can be deployed

0..\* All Execution Manifests needed to run the desired adaptive application

(instances or Processes) on a Machine

configuration. One execution manifest is defined per process.

*Brief Description* Definition of a process and all its properties

[Startup Configura-](#page-138-3)

(software) artifacts of Sub Software

(software) artifacts

*Relation Type Related Element Mul. Note*

[tion](#page-138-3)

[Manifest](#page-61-1)

Clusters

[Package](#page-74-1)

[chine](#page-68-1)

*Brief Description* Instantiation of an executable

*Relation Type Related Element Mul. Note*

[Design](#page-136-3)

[cess with Process](#page-136-3)

[Dependencies](#page-135-2)

1 Startup configuration to be defined for

1..\* Process as input in order to link it to the respective ProcessDesign

0..\* Processes dedicated to run Executables

1 Description of a dedicated Process

process

on a Machine

Platform::Architecture and Design::Common Design Artifacts::Work

does not exist, yet, i.e., at design time, although the element Process is needed during runtime in order to distinguish different instances of

Machine

1..\* All dedicated ProssesDesigns for a

1..\* ProcessDesign as placeholder during design time for the real Process

1..\* Execution dependencies of a process for

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-138-3"></span>each mode

*Relation Type Related Element Mul. Note*

[Configuration](#page-135-4)

[cess with Process](#page-136-3)

<span id="page-138-2"></span>**Table 3.100: Process**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This element stands in as a proxy for a Process at the time when it

**Table 3.101: Process Design**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Execution Manifest::Work Products

*Description* Startup configuration for one process and depending on the machine

— AUTOSAR CONFIDENTIAL —

[Machine](#page-127-5)

[Design](#page-136-3)

[configuration](#page-58-0)

Products *Brief Description* Proxy for a Process at design time

Executables.

[nostic Mapping](#page-103-4) [with Process](#page-103-4)

[cess with Process](#page-136-3)

*Relation Type Related Element Mul. Note*

[Design](#page-103-4)

[Design](#page-136-3)

*Artifact* **Mode-dependent Startup Configuration**

<span id="page-138-1"></span>**3.9.2.4 Mode-dependent Startup Configuration**

*Brief Description* Startup configuration of a process

mode.

*Relation Type Related Element Mul. Note*

[Dependencies](#page-135-2)

*Kind* AUTOSAR XML

139 of 166

Produced by [Define Execution](#page-135-2)

Consumed by [Define Startup](#page-135-4)

Consumed by [Map Process To](#page-127-5)

Consumed by [Associate Pro-](#page-136-3)

Consumed by [Finalize machine](#page-58-0)

*Artifact* **Process Design**

*Kind* AUTOSAR XML

Consumed by [Associate Diag-](#page-103-4)

Consumed by [Associate Pro-](#page-136-3)

<span id="page-138-0"></span>**3.9.2.3 Process Design**

1..\* Startup configuration of a process for

each mode

Platform::Architecture and Design::Common Design Artifacts::Work

does not exist, yet, i.e., at design time, although the element Process is needed during runtime in order to distinguish different instances of

Machine

1..\* All dedicated ProssesDesigns for a

1..\* ProcessDesign as placeholder during design time for the real Process

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Relation Type Related Element Mul. Note*

[Configuration](#page-135-4)

Products *Brief Description* Proxy for a Process at design time

Executables.

[nostic Mapping](#page-103-4) [with Process](#page-103-4)

[cess with Process](#page-136-3)

*Relation Type Related Element Mul. Note*

[Design](#page-103-4)

[Design](#page-136-3)

<span id="page-139-3"></span>**3.10.1.1 Configure Service Interface Deployment**

**Table 3.102: Mode-dependent Startup Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* This element stands in as a proxy for a Process at the time when it

**Table 3.103: Process Design**

This chapter contains the definition of work products and tasks necessary for instanti-

— AUTOSAR CONFIDENTIAL —

Produced by [Define Startup](#page-135-4)

*Artifact* **Process Design**

*Kind* AUTOSAR XML

Consumed by [Associate Diag-](#page-103-4)

Consumed by [Associate Pro-](#page-136-3)

<span id="page-139-1"></span>**3.10 Service Instance**

ating the services.

<span id="page-139-2"></span>**3.10.1 Tasks**

140 of 166

<span id="page-139-0"></span>**3.9.2.5 Process Design**

*Task Definition* **Configure Service Interface Deployment**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

> <span id="page-140-1"></span>configure the binding of a service interface to this transport layer. For all elements of the service interface, i.e., events, methods and fields,

For SOME/IP, an identifier for the service interface is defined. This ID needs to be uniquely defined system-wide and is send as service ID in SOME/IP service discovery messages. In addition, message IDs and SOME/IP event groups for a logical grouping of events are defined. The IDs for messages and event groups need to be uniquely defined in

The User Defined service interface deployment can e.g. be used

several times for different purposes resulting in several service instances. There can be provided service instances (server) if the functionality of a service interface is provided, and there can be required service instances (client) in case a service is required.

Configure search criteria for required service instances and offer criteria for provided service instances. For search criteria in SOME/IP, the required service instance IDs and required service interface version needs to be defined. Also, required event groups can be specified. For offer criteria in SOME/IP, the provided service instance IDs need to defined. The instance IDs need to be defined system-wide.

defined

The responsibility of the configuration of service interface deployment

<span id="page-140-2"></span>service interface

1 Deployment is configured for each

1 Configuration of binding of a service interface to a transport layer

1 Instances of service interfaces to be

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

the context of the enclosing SomeipServiceInterface.

*Brief Description* Configure the binding of a Service Interface to a transport layer *Description* Define the transport layer (e.g. SOME/IP or User Defined) and

the deployment is configured.

machine local IPC communication.

lies with the system responsible.

**Table 3.104: Configure Service Interface Deployment**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks *Brief Description* Define the service instances and configure their search or offer criteria *Description* Define service instances. A service interface can be instantiated

*Relation Type Related Element Mul. Note*

<span id="page-140-0"></span>**3.10.1.2 Define and Configure Service Instance**

[Description](#page-91-2)

*Task Definition* **Define and Configure Service Instance**

*Relation Type Related Element Mul. Note*

[face Deployment](#page-142-3) [Configuration](#page-142-3)

— AUTOSAR CONFIDENTIAL —

Consumes [Service Inter-](#page-142-3)

141 of 166

[face Deployment](#page-142-3) [Configuration](#page-142-3)

Consumes [Service Interface](#page-91-2)

Produces [Service Inter-](#page-142-3)

1..\* Service instances and their configuration

<span id="page-141-3"></span>defined

This task is optional and only necessary if communication via SOME/IP

<span id="page-141-2"></span>defined

ServiceInstanceToPortPrototypeMapping. This mapping is needed in order to ensure a unique relationship between all local service instances within the application (represented by software component ports) and the service instances on the network (e.g. SOME/IP service

prototypes

component

1 Timing for service instances to be

1 Timing for service instances contributes to Service Instance Manifest

> probably be performed by a Software Integrator of a Tier 1 company

1 Service instances to be mapped to port

1 In case the service instances are mapped to ports of a software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.105: Define and Configure Service Instance**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

(SomeipSdServerServiceInstanceConfig,

(SomeipSdClientServiceInstanceConfig, SomeipSdClientEventGroupTimingConfig).

**Table 3.106: Define SOME/IP Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

Performed by [Tier 1](#page-82-2) 1 Software Integrator: This activity will

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define mapping of service instance to a port prototype

*Description* Map service instance to a software component port using the

SomeipSdServerEventTimingConfig) and the client

*Brief Description* Define the timing for SOME/IP for the server and the client

*Relation Type Related Element Mul. Note*

[Configuration](#page-143-3)

Produces [Service Instance](#page-143-3)

*Task Definition* **Define SOME/IP Timing**

*Description* Define SOME/IP timing for the server

is used. *Relation Type Related Element Mul. Note*

[Manifest](#page-144-1)

<span id="page-141-1"></span>**3.10.1.4 Map Service Instance to Port Prototype**

[Configuration](#page-143-3)

*Task Definition* **Map Service Instance to Port Prototype**

instances). *Relation Type Related Element Mul. Note*

[Configuration](#page-143-3)

[form](#page-123-2)

[nent Description](#page-123-2) [for Adaptive Plat-](#page-123-2)

Consumes [Service Instance](#page-143-3)

Produces [Service Instance](#page-144-1)

Consumes [Service Instance](#page-143-3)

Consumes [Software Compo-](#page-123-2)

142 of 166

<span id="page-141-0"></span>**3.10.1.3 Define SOME/IP timing**

1 Mapping contributes to Service Instance

<span id="page-142-4"></span>Manifest

using the ServiceInstanceToMachineMapping. This allows to configure the communication without any assumptions on the applications. For SOME/IP, IP and TP configuration for the client and the server are

machine

<span id="page-142-3"></span>Manifest

instances shall be mapped to

1 Service instances to be mapped to

1 Configuration of binding of a service interface to a transport layer

1 Instances of service interfaces to be

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

1 Mapping contributes to Service Instance

*Relation Type Related Element Mul. Note*

[Mapping](#page-144-2)

*Task Definition* **Map Service Instance to Machine**

defined. *Relation Type Related Element Mul. Note*

[Configuration](#page-143-3)

[ping](#page-143-4)

<span id="page-142-2"></span>**3.10.2.1 Service Interface Deployment Configuration**

*Relation Type Related Element Mul. Note*

[stance](#page-140-2)

[To Machine Map-](#page-143-4)

*Artifact* **Service Interface Deployment Configuration**

*Brief Description* Deployment configuration for a service interface

[vice Interface](#page-140-1) [Deployment](#page-140-1)

[figure Service In-](#page-140-2)

[To Port Prototype](#page-144-2)

*Brief Description* Define mapping of service instance to machine

**Table 3.107: Map Service Instance to Port Prototype**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Service Instance Manifest::Tasks

*Description* Map service instance to a machine via a communication connector

Consumes [Machine Design](#page-102-2) 1 Description of machine that the service

**Table 3.108: Map Service Instance to Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Description of deployment configuration with respect to a transport

message IDs and event groups are defined.

**Table 3.109: Service Interface Deployment Configuration**

— AUTOSAR CONFIDENTIAL —

Platform::Service Instance Manifest::Work Products

layer for a service interface. For SOME/IP, service interface ID,

defined

Produces [Service Instance](#page-144-2)

<span id="page-142-0"></span>**3.10.1.5 Map Service Instance to Machine**

Consumes [Service Instance](#page-143-3)

Produces [Service Instance](#page-143-4)

*Kind* AUTOSAR XML

Produced by [Configure Ser-](#page-140-1)

Consumed by [Define and Con-](#page-140-2)

<span id="page-142-1"></span>**3.10.2 Work Products**

143 of 166

<span id="page-143-3"></span>1..\* Service instances and their configuration

1 Timing for service instances to be

1 Service instances to be mapped to

1 Service instances to be mapped to port

1 Mapping contributes to Service Instance

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-143-0"></span>**3.10.2.2 Service Instance Configuration**

*Kind* AUTOSAR XML

Produced by [Define and Con-](#page-140-2)

Consumed by [Define SOME/IP](#page-141-3)

Consumed by [Map Service In-](#page-142-4)

Consumed by [Map Service In-](#page-141-2)

*Brief Description*

*Kind*

144 of 166

*Artifact* **Service Instance Configuration**

specified.

*Relation Type Related Element Mul. Note*

[stance](#page-140-2)

[Timing](#page-141-3)

[totype](#page-141-2)

*Artifact* **Service Instance To Machine Mapping**

*Relation Type Related Element Mul. Note*

<span id="page-143-2"></span>**3.10.2.4 Service Instance To Port Prototype Mapping**

[stance to Machine](#page-142-4)

Produced by [Map Service In-](#page-142-4)

<span id="page-143-1"></span>**3.10.2.3 Service Instance To Machine Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Required as well as provided service instances are defined and

*Brief Description* Definition and configuration of the service instances

[figure Service In-](#page-140-2)

[stance to Machine](#page-142-4)

[stance to Port Pro-](#page-141-2)

**Table 3.110: Service Instance Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Service Instances shall be mapped to a Machine (to be more precise: to a communication connector of a Machine)

**Table 3.111: Service Instance To Machine Mapping**

— AUTOSAR CONFIDENTIAL —

Platform::Service Instance Manifest::Work Products

Platform::Service Instance Manifest::Work Products

configured. For the configuration, the search criteria for required service instances and offer criteria for provided service instances are

defined

defined

machine

<span id="page-143-4"></span>prototypes

Manifest

1 Mapping contributes to Service Instance

Service Instance To Port Prototype Mapping

*Artifact* **Service Instance To Port Prototype Mapping**

*Relation Type Related Element Mul. Note*

[totype](#page-141-2)

[stance to Port Pro-](#page-141-2)

Service Instance Configuration

*Brief Description* Definition and configuration of a service instance

Produced by [Map Service In-](#page-141-2)

<span id="page-144-0"></span>**3.10.2.5 Service Instance Manifest**

Service Interface Deployment Configuration

*Kind* AUTOSAR XML

145 of 166

Aggregates [Service Instance](#page-143-3)

*Deliverable* **Service Instance Manifest**

*Relation Type Related Element Mul. Note*

[Configuration](#page-143-3)

*Brief Description*

*Kind*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Service Instances need to be mapped to Port Prototypes in instance

**Table 3.112: Service Instance To Port Prototype Mapping**

Service Instance Manifest

«nesting» «nesting» «nesting» «nesting»

**Figure 3.3: Parts of the Service Instance Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Definition of a service instance with its configuration for the service

component ports is specified.

<span id="page-144-1"></span>Service Instance To Machine Mapping

Platform::Service Instance Manifest::Work Products

1

— AUTOSAR CONFIDENTIAL —

discovery. The mapping of the service instances to the machine is defined. Optionally, the mapping of service instances to the software

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Platform::Service Instance Manifest::Work Products

levels of the software composition and the port prototype).

context (the instance context includes process, executable, all nesting

With this mapping it is possible to define how specific Port Prototypes are represented in the middleware in terms of service configuration.

<span id="page-144-2"></span>Manifest

1 Timing for service instances contributes to Service Instance Manifest

1..\* Contains all configuration settings for the service instance on a specific machine

0..\* Several service instance manifests can

0..\* Several service instance manifests can

0..\* Several service instance manifests can

0..\* All Service Instance Manifests needed to run the desired adaptive application (instances or Processes) on a Machine

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

be deployed

be deployed

be deployed

*Relation Type Related Element Mul. Note*

[ping](#page-143-4)

[Mapping](#page-144-2)

[Timing](#page-141-3)

[stances](#page-64-1)

Clusters

[Package](#page-74-1)

[chine](#page-68-1)

<span id="page-145-2"></span>**3.11.1.1 Create an initial [Software Package Manifest](#page-151-3)**

[To Machine Map-](#page-143-4)

[To Port Prototype](#page-144-2)

[face Deployment](#page-142-3) [Configuration](#page-142-3)

[figure Service In-](#page-64-1)

(software) artifacts of Sub Software

(software) artifacts

**Table 3.113: Service Instance Manifest**

This chapter contains the definition of work products and tasks necessary for deploying

— AUTOSAR CONFIDENTIAL —

1

1

1

Aggregates [Service Instance](#page-143-4)

Aggregates [Service Instance](#page-144-2)

Aggregates [Service Inter-](#page-142-3)

Produced by [Define SOME/IP](#page-141-3)

Produced by [Define and Con-](#page-64-1)

Consumed by Collect belonging

Consumed by [Create Software](#page-74-1)

Consumed by Identify necessary

Consumed by [Set Up Initial Ma-](#page-68-1)

<span id="page-145-0"></span>**3.11 Deployment**

Software Packages.

<span id="page-145-1"></span>**3.11.1 Tasks**

146 of 166

*Task Definition* **Create an initial Software Package Manifest**

*Brief Description* Create an initial Software Package Manifest

*Relation Type Related Element Mul. Note*

[Design](#page-149-2)

[Manifest](#page-151-3)

*Task Definition* **Identify necessary (software) artifacts**

<span id="page-146-0"></span>**3.11.1.2 Identify necessary (software) artifacts**

*Brief Description* Identify necessary artifacts

*Relation Type Related Element Mul. Note*

[Design](#page-149-2)

[Manifest](#page-151-3)

[Artifacts](#page-153-1)

cutable

[chine Extract](#page-110-2)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Software Cluster](#page-149-2)

Consumes [Software Package](#page-151-3)

Consumes [Uploadable Design](#page-153-1)

Consumes (Adaptive) Exe-

147 of 166

Consumes [Software Cluster](#page-149-2)

Produces [Software Package](#page-151-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* The main input for this step are the requirements of the OEM given by means of the Software Cluster Design.

**Table 3.114: Create an initial Software Package Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Identify necessary (software) artifacts in order to build the Software Package, also with respect to their versions.

Platform::Deployment::Tasks

Package Manifest accordingly.

Sub Software Clusters and versions)

— AUTOSAR CONFIDENTIAL —

This task is about to create an new Software Package Manifest and to transfer the structure and the entries of the given Software Cluster

> <span id="page-146-1"></span>1 Requirements regarding Software Clusters by the OEM

> > Software Package

Check, whether there are divergences within the required and actual sets of Sub Software Clusters (by means of the aggregated artifacts and versions) , if necessary solve them and re-model the Software

Check, whether there are discrepancies between the required and actual set of the Root Software Cluster (by means of its aggregated

0..1 Diagnostic extract for a Machine

Package Manifest

Machine Manifest

0..1 Requirements that have initially been formulated by an OEM

0..1 Meta data which are already transferred from Software Cluster Design

0..1 Optional input: Additional design data

0..\* Executables of deployed processes

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Here, not necessarily needed since the data is already available in Software

which are not part of an Application or

1 partially: Initial meta data of a respective

Design into the newly created Software Package Manifest.

Platform::Deployment::Tasks

0..\* Several service instance manifests can

1 Updates of the meta data after checks

1 Already consolidated meta data (after checks and re-modeling)

0..1 Optional input: Additional design data

0..\* Executables of deployed processes

0..\* Several service instance manifests can

0..\* Collection of corresponding artifacts (per

which are not part of an Application or

0..1 Diagnostic extract for a Machine

Machine Manifest

be deployed

Sub Software Cluster)

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

be deployed

separate baskets (Sub Software Cluster Group) in order to prepare the

(Optional) Execute a receiving inspection of the software artifacts

*Relation Type Related Element Mul. Note*

[Manifest](#page-144-1)

[Manifest](#page-151-3)

Consumes [Service Instance](#page-144-1)

Produces [Software Package](#page-151-3)

*Brief Description* Collect belonging artifacts

Consumes [Software Package](#page-151-3)

Consumes [Diagnostic Ma-](#page-110-2)

Consumes [Uploadable Design](#page-153-1)

Consumes (Adaptive) Exe-

Consumes [Service Instance](#page-144-1)

Produces (Sub) Software

148 of 166

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

[Artifacts](#page-153-1)

cutable

[Manifest](#page-144-1)

Cluster Group

<span id="page-147-1"></span>**3.11.1.4 Model dependencies between Software Clusters**

[chine Extract](#page-110-2)

Consumes [Execution Manifest](#page-137-0) 0..\* Several processes can be deployed

**Table 3.115: Identify necessary (software) artifacts**

<span id="page-147-0"></span>**3.11.1.3 Collect belonging (software) artifacts of Sub Software Clusters**

Platform::Deployment::Tasks

*Task Definition* **Collect belonging (software) artifacts of Sub Software Clusters** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Collect belonging (software) artifacts of Sub Software Clusters into

Consumes [Execution Manifest](#page-137-0) 0..\* Several processes can be deployed

**Table 3.116: Collect belonging (software) artifacts of Sub Software Clusters**

— AUTOSAR CONFIDENTIAL —

final step of creating the Software Package

*Task Definition* **Model dependencies between Software Clusters of any category** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Thus, this activity describes the handling of dependencies by at least

**Table 3.117: Model dependencies between Software Clusters of any category**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Description* Installation instruction control the behavior of the UCM during the

Thus, this activity may includes the tasks:

— AUTOSAR CONFIDENTIAL —

• Develop update campaigns (optional)

Platform::Deployment::Tasks

SoftwareClusterDesign are still valid

• Check, whether the dependencies between Software Clusters of the same or different categories, given by the respective

• Determine changes between the actual and required

dependencies between Software Clusters of any category • If necessary, re-model the Software Package Manifest in accordance with the outcomes of the both tasks above

> <span id="page-148-2"></span>1 Dependencies of the Software Package Manifest were transferred from the

> > dependencies between Software

Software Cluster Design

1 Re-modeled (consolidated)

update of Software Packages. Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation

• Specify installation instructions per Software Cluster (of any

1 Software Package Manifest without or incomplete installation instructions

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

instructions are defined per Software Cluster, independent of its

<span id="page-148-1"></span>Clusters of any category

0..\* Optional source in order to check dependencies between Software Clusters (of any category)

Platform::Deployment::Tasks

the following tasks:

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

[Manifest](#page-151-3)

*Task Definition* **Create installation instructions**

*Brief Description* Create installation instructions

category.

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

Consumes [Software Package](#page-151-3)

149 of 166

category)

Cluster Group

Consumes [Software Package](#page-151-3)

Consumes (Sub) Software

Produces [Software Package](#page-151-3)

<span id="page-148-0"></span>**3.11.1.5 Create installation instructions**

*Brief Description* Model dependencies

1 Software Package Manifest, enhanced

1 Requirements of the OEM wrt. package structure and parameters given by means of the meta model element

SoftwareClusterDesign.

Package Manifest

1 Requirements regarding Software Clusters by the OEM

0..1 Requirements that have initially been formulated by an OEM

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Here, not necessarily needed since the data is already available in Software

<span id="page-149-2"></span>by installation instruction

that have initially been formulated by an OEM. The formal structure of the corresponding meta model element SoftwareClusterDesign is similar to its counterpart SoftwareCluster. Thus, by means of this, the OEM is able to define the composition and structure of Software Clusters, dedicated diagnostic addresses as well as internal and

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

**Table 3.118: Create installation instructions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* The deliverable Software Cluster Design contains the requirements

external dependencies of Software Cluster.

1

**Table 3.119: Software Cluster Design**

— AUTOSAR CONFIDENTIAL —

Produces [Software Package](#page-151-3)

<span id="page-149-1"></span>**3.11.2.1 Software Cluster Design**

*Deliverable* **Software Cluster Design**

*Brief Description* Software Cluster Design

*Kind* AUTOSAR XML

Consumed by [Create Software](#page-74-1)

Consumed by [Create an initial](#page-146-1)

Consumed by Identify necessary

Use meta model element SoftwareCluster

150 of 166

*Relation Type Related Element Mul. Note*

[Package](#page-74-1)

[Manifest](#page-146-1)

Design

[Software Package](#page-146-1)

(software) artifacts

<span id="page-149-0"></span>**3.11.2 Work Products**

<span id="page-150-0"></span>**3.11.2.2 Software Package**

*Deliverable* **Software Package**

*Kind* Custom

Software Package

1

*Brief Description* Container to deploy software artifacts to a machine

Management).

Cluster

UCM

*Relation Type Related Element Mul. Note*

[Manifest](#page-151-3)

[Package](#page-74-1)

[Packages](#page-79-0)

[ages](#page-79-1)

[ware Package](#page-76-1)

[Software Pack-](#page-79-1)

[age Software](#page-79-0)

Aggregates [Software Cluster](#page-151-2) 1 Aggregates [Software Package](#page-151-3)

Produced by [Compile the Soft-](#page-76-1)

Produced by [Create Software](#page-74-1)

Consumed by [Management of](#page-79-1)

Consumed by [Provide and man-](#page-79-0)

151 of 166

«nesting»

<span id="page-150-1"></span>Software Package Manifest Software Cluster

**Figure 3.4: Parts of a Software Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* According to the AUTOSAR glossary, Software Packages are the units

«nesting»

1

for deployment onto machines (AUTOSAR Adaptive Platform instances). In this respect, they are inputs for and processed by the

Adaptive Platform Service UCM} (Update and Configuration

• a bundle of the actual software artifacts, referred to as Software

1 Compiled Software Package

1 Software Package for deployment

1..\* Newly created or updated Software

Packages are stored into a repository and subject of the management of all available Software Packages (including

1..\* Deploy software on a Back-end server by means of Software Package

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• corresponding model data needed to control the upload and installation process of this Software Cluster executed by the

defined

their history)

In fact, a Software Package consists of two main parts:

1

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

campaigns.

*Relation Type Related Element Mul. Note*

category)

base of Software Clusters (of any

<span id="page-151-0"></span>**3.11.2.3 Software Cluster**

*Artifact* **Software Cluster**

*Brief Description* Software Cluster

*Kind* Custom

Consumed by Manage the data

<span id="page-151-1"></span>**3.11.2.4 Software Package Manifest**

*Kind* AUTOSAR XML

152 of 166

*Artifact* **Software Package Manifest**

*Brief Description* Software Package Manifest

*Relation Type Related Element Mul. Note*

<span id="page-151-2"></span>**Table 3.120: Software Package**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* Thus, from an UCM point of view, the term Software Cluster identifies a

bundle of software artifacts that are uploaded together in order to be installed by the UCM. In general, a Software Cluster may contain Executable(s), Execution Manifest(s), Service Instance Manifest(s), Machine Manifest(s) and other development artifacts. It should be mentioned, that a Software Cluster may be structured into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of update and to enable the execution of update

Otherwise, the term Software Cluster may also refer to a set of installed software entities (processes that run executables, data or manifests) which form a logical group and which are addressable by

the diagnostic management by a shared diagnostic address.

entities addressed by the same diagnostic address.

**Table 3.121: Software Cluster**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* Model, based on meta model element SoftwareCluster, needed to

— AUTOSAR CONFIDENTIAL —

executed by the UCM.

control the upload and installation process of a Software Cluster

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software

1..\* Store and manage software cluster

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-151-3"></span>within a repository

1 partially: Initial meta data of a respective

1 Software Package Manifest, enhanced

1 Updates of the meta data after checks

dependencies between Software

1 Already consolidated meta data (after checks and re-modeling)

1 Integrate the Software Package Manifest

1 Software Package Manifest without or incomplete installation instructions

1 Dependencies of the Software Package Manifest were transferred from the

into the Software Package

Software Cluster Design

Software Cluster

1..\* Manage meta data of corresponding

0..1 Meta data which are already transferred from Software Cluster Design

0..\* Collection of corresponding artifacts (per

0..\* Compile all Sub Software Clusters into

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Sub Software Cluster)

the Software Package

by installation instruction

1 Re-modeled (consolidated)

Clusters of any category

Software Package

*Relation Type Related Element Mul. Note*

[Manifest](#page-146-1)

[instructions](#page-148-1)

[Software Package](#page-146-1)

(software) artifacts

[cies between Soft](#page-148-2)[ware Clusters of](#page-148-2) [any category](#page-148-2)

(software) artifacts of Sub Software

[cies between Soft](#page-148-2)[ware Clusters of](#page-148-2) [any category](#page-148-2)

base of Software Clusters (of any

(software) artifacts

**Table 3.122: Software Package Manifest**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* Basket to collect the (software) artifacts of a Sub Software Cluster

— AUTOSAR CONFIDENTIAL —

Clusters

[ware Package](#page-76-1)

[instructions](#page-148-1)

category)

Produced by [Create an initial](#page-146-1)

Produced by [Create installation](#page-148-1)

Produced by Identify necessary

Produced by [Model dependen-](#page-148-2)

Consumed by Collect belonging

Consumed by [Compile the Soft-](#page-76-1)

Consumed by [Create installation](#page-148-1)

Consumed by [Model dependen-](#page-148-2)

Consumed by Manage the data

Consumed by Identify necessary

<span id="page-152-0"></span>**3.11.2.5 (Sub) Software Cluster Group**

Produced by Collect belonging

Consumed by [Compile the Soft-](#page-76-1)

*Kind* Custom

153 of 166

Use meta model element SoftwareCluster 1

*Deliverable* **(Sub) Software Cluster Group**

*Brief Description* (Sub) Software Cluster Group

*Relation Type Related Element Mul. Note*

Clusters

[ware Package](#page-76-1)

(software) artifacts of Sub Software

0..\* Optional source in order to check dependencies between Software Clusters (of any category)

*Relation Type Related Element Mul. Note*

[cies between Soft](#page-148-2)[ware Clusters of](#page-148-2) [any category](#page-148-2)

0..\*

«nesting»

*Deliverable* **Uploadable Design Artifacts**

*Kind* AUTOSAR XML

Consumed by Collect belonging

Consumed by [Create Software](#page-74-1)

Consumed by Identify necessary

Consumed by [Set Up Initial Ma-](#page-68-1)

154 of 166

Products

Manifests.

(software) artifacts of Sub Software

(software) artifacts

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

Clusters

[Package](#page-74-1)

[chine](#page-68-1)

Aggregates [Machine Design](#page-102-2) 0..1 Aggregates [Process Design](#page-138-2) 0..\*

**Table 3.123: (Sub) Software Cluster Group**

Uploadable Design Artifacts

<span id="page-153-1"></span>0..1

Platform::Architecture and Design::Common Design Artifacts::Work

that are needed to be uploaded to the Machine in addition to the

0..1 Optional input: Additional design data

0..1 Optional input: Additional design data

0..1 Optional input: Additional design data

0..1 Optional input: Additional design data

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Machine Manifest

Machine Manifest

Machine Manifest

Machine Manifest

which are not part of an Application or

which are not part of an Application or

which are not part of an Application or

which are not part of an Application or

Process Design Machine Design

**Figure 3.5: Design artifacts needed to be uploaded to the Machine**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive

*Brief Description* Design artifacts needed needed to be uploaded to the Machine *Description* Covers design artifacts, i.e., 'Machine Design' and 'Process Design',

«nesting»

Consumed by [Model dependen-](#page-148-2)

<span id="page-153-0"></span>**3.11.2.6 Uploadable Design Artifacts**

*Relation Type Related Element Mul. Note*

<span id="page-154-0"></span>**3.11.2.7 Back-end server**

*Kind* Custom

*Deliverable* **Back-end Server**

Produced by [Provision of Soft-](#page-80-0)

Produced by [Management of](#page-79-1)

Produced by [Provide and man-](#page-79-0)

Consumed by [Provision of Soft-](#page-80-0)

155 of 166

**Table 3.124: Uploadable Design Artifacts**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Adaptive Platform::Deployment::Work Products

*Description* Repository of uploadable packages (Software Packages) including

<span id="page-154-1"></span>corresponding data bases and server programs in order to provide dedicated versions, change sets and the like to the Machines (Adaptive

OEM

1 Organize the Back-end Server in

1..\* Software Packages are stored into a repository of Software Packages.

1..\* Store uploadable packages (Software Packages) into a repository of a

1 Status quo of the presentation layer of

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

including their history.

Back-end server

the Back-end Server

accordance with the requirements of an

In addition, update of a common data base of available Software Packages

*Brief Description* Repository of uploadable packages on a Back-end server

ECUs) in the field.

[ware Packages for](#page-80-0) [machines in the](#page-80-0)

[Software Pack-](#page-79-1)

[age Software](#page-79-0)

[ware Packages for](#page-80-0) [machines in the](#page-80-0)

**Table 3.125: Back-end Server**

— AUTOSAR CONFIDENTIAL —

[Packages](#page-79-0)

[field](#page-80-0)

*Relation Type Related Element Mul. Note*

[field](#page-80-0)

[ages](#page-79-1)

<span id="page-155-0"></span>**A Change History**

none

none

none

none

<span id="page-155-1"></span>**A.1 Change History for AP 19-11**

<span id="page-155-2"></span>**A.1.1 Added Constraints in 19-11**

<span id="page-155-3"></span>**A.1.2 Changed Constraints in 19-11**

<span id="page-155-4"></span>**A.1.3 Deleted Constraints in 19-11**

<span id="page-155-5"></span>**A.1.4 Added Traceables in 19-11**

<span id="page-155-6"></span>**A.1.5 Changed Traceables in 19-11**

[\[TR\\_AMETH\\_00001\]](#page-21-0) Disentangle service interface handling

[\[TR\\_AMETH\\_00008\]](#page-29-5) Disentangle service interface handling

[\[TR\\_AMETH\\_00024\]](#page-60-3) editorial changes, fix tech-term references

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00022\]](#page-55-1) remove machine state (which was replaced by function group states)

[\[TR\\_AMETH\\_00025\]](#page-60-4) remove machine state (which was replaced by function group states)

5

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

[\[TR\\_AMETH\\_00002\]](#page-23-0) [\[TR\\_AMETH\\_00003\]](#page-24-1) [\[TR\\_AMETH\\_00004\]](#page-25-0) [\[TR\\_AMETH\\_00006\]](#page-25-2)

[\[TR\\_AMETH\\_00018\]](#page-51-1) [\[TR\\_AMETH\\_00021\]](#page-38-3)

156 of 166

4

editorial changes, replace outdated term 'executable group' by 'adaptive exe-

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00212\]](#page-41-1) editorial changes, consider all currently defined diagnostic mappings

editorial changes, fix tech-term references

**Table A.1: Changed Traceables in 19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

cutable'.

[\[TR\\_AMETH\\_00034\]](#page-54-2) [\[TR\\_AMETH\\_00201\]](#page-19-1) [\[TR\\_AMETH\\_00202\]](#page-20-0) [\[TR\\_AMETH\\_00204\]](#page-22-0)

[\[TR\\_AMETH\\_00205\]](#page-24-0)

[\[TR\\_AMETH\\_00207\]](#page-21-1) [\[TR\\_AMETH\\_00208\]](#page-31-2) [\[TR\\_AMETH\\_00209\]](#page-35-0)

[\[TR\\_AMETH\\_00216\]](#page-55-3) [\[TR\\_AMETH\\_00213\]](#page-41-2) [\[TR\\_AMETH\\_00219\]](#page-71-1) [\[TR\\_AMETH\\_00220\]](#page-72-0) [\[TR\\_AMETH\\_00221\]](#page-72-1) [\[TR\\_AMETH\\_00222\]](#page-72-2) [\[TR\\_AMETH\\_00223\]](#page-73-0)

none

none

none

none

none

157 of 166

<span id="page-156-0"></span>**A.1.6 Deleted Traceables in 19-11**

<span id="page-156-2"></span>**A.2.1 Added Constraints in 19-03**

<span id="page-156-3"></span>**A.2.2 Changed Constraints in 19-03**

<span id="page-156-4"></span>**A.2.3 Deleted Constraints in 19-03**

<span id="page-156-5"></span>**A.2.4 Added Traceables in 19-03**

<span id="page-156-1"></span>**A.2 Change History for AP 19-03**

<span id="page-157-0"></span>**A.2.5 Changed Traceables in 19-03**

<span id="page-157-1"></span>**A.2.6 Deleted Traceables in 19-03**

<span id="page-157-3"></span>**A.3.1 Added Constraints in 18-10**

<span id="page-157-4"></span>**A.3.2 Changed Constraints in 18-10**

<span id="page-157-5"></span>**A.3.3 Deleted Constraints in 18-10**

<span id="page-157-6"></span>**A.3.4 Added Traceables in 18-10**

<span id="page-157-7"></span>**A.3.5 Changed Traceables in 18-10**

[\[TR\\_AMETH\\_00004\]](#page-25-0) Creation of the [Execution Manifest](#page-137-0) [\[TR\\_AMETH\\_00020\]](#page-49-2) Development of [Platform Object Code](#page-132-1)

5

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00026\]](#page-60-5) Definition of [Execution Manifest](#page-137-0)

[\[TR\\_AMETH\\_00031\]](#page-67-1) Setting up an initial machine

**Number Heading**

<span id="page-157-2"></span>**A.3 Change History for AP 18-10**

none

none

none

none

none

none

158 of 166

4

**Table A.2: Changed Traceables in 18-10**

**Table A.3: Deleted Traceables in 18-10**

[\[TR\\_AMETH\\_00219\]](#page-71-1) Collect all software artifacts that belong to a Software Cluster, structure

**Table A.4: Added specification items in AP 18-03**

[\[TR\\_AMETH\\_00022\]](#page-55-1) Definition of machine states, function group states and per-state timeouts

**Table A.5: Changed specification items in AP 18-03**

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

— AUTOSAR CONFIDENTIAL —

[\[TR\\_AMETH\\_00220\]](#page-72-0) Model dependencies between Software Clusters of any category

[\[TR\\_AMETH\\_00223\]](#page-73-0) Manage the data base of Software Clusters (of any category)

[\[TR\\_AMETH\\_00225\]](#page-78-1) Provision of Software Packages for machines in the field

[\[TR\\_AMETH\\_00021\]](#page-38-3) Configuration of network communication for machine [\[TR\\_AMETH\\_00208\]](#page-31-2) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00034\]](#page-54-2) Select the [Operating System for Adaptive Platform](#page-133-3)

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[\[TR\\_AMETH\\_00215\]](#page-56-1) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-55-3) Map Processes to a particular machine

and model them

[\[TR\\_AMETH\\_00224\]](#page-77-3) Management of Software Packages

[\[TR\\_AMETH\\_00218\]](#page-71-2) Create an initial Software Package Manifest

[\[TR\\_AMETH\\_00213\]](#page-41-2) Relate diagnostic mappings to instances of Executables

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

159 of 166

[\[TR\\_AMETH\\_00205\]](#page-24-0) Integrate Software

[\[TR\\_AMETH\\_00206\]](#page-70-0) Create a Software Package

[\[TR\\_AMETH\\_00031\]](#page-67-1) Setting up an initial machine

<span id="page-158-0"></span>**A.3.6 Deleted Traceables in 18-10**

<span id="page-158-1"></span>**A.4 Change History for AP 18-03**

<span id="page-158-2"></span>**A.4.1 Added Specification Items in AP 18-03**

[\[TR\\_AMETH\\_00212\]](#page-41-1) Design a diagnostic mapping

[\[TR\\_AMETH\\_00217\]](#page-55-4) Definition of resources

[\[TR\\_AMETH\\_00214\]](#page-56-0) Configuration of Platform Services

[\[TR\\_AMETH\\_00221\]](#page-72-1) Develop installation instructions [\[TR\\_AMETH\\_00222\]](#page-72-2) Create the Software Package

[\[TR\\_AMETH\\_00226\]](#page-14-6) Documentation of work products

<span id="page-158-3"></span>**A.4.2 Changed Specification Items in AP 18-03**

<span id="page-159-0"></span>**A.4.3 Deleted Specification Items in AP 18-03**

TR\_AMETH\_00032 Deploying the Software Package

<span id="page-159-1"></span>**A.5 Change History for AP 17-10**

<span id="page-159-2"></span>**A.5.1 Added Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00203\]](#page-20-1) Provide views of subsystems

machines

<span id="page-159-3"></span>**A.5.2 Changed Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00001\]](#page-21-0) Description of the services in a system

[\[TR\\_AMETH\\_00006\]](#page-25-2) Deployment of the application software [TR\_AMETH\_00032] Deploying the Software Package

[\[TR\\_AMETH\\_00209\]](#page-35-0) Define a signal-based ServiceInterface

[\[TR\\_AMETH\\_00204\]](#page-22-0) Develop the System

[\[TR\\_AMETH\\_00206\]](#page-70-0) Create SoftwareCluster

[\[TR\\_AMETH\\_00210\]](#page-35-1) Map signals to services

[\[TR\\_AMETH\\_00102\]](#page-14-5) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-23-0) Development of the software

<span id="page-159-4"></span>**A.5.3 Deleted Specification Items in AP 17-10**

tive Platform [\[TR\\_AMETH\\_00201\]](#page-19-1) Develop a Function Architecture

[\[TR\\_AMETH\\_00202\]](#page-20-0) Develop a Common Software Architecture

[\[TR\\_AMETH\\_00205\]](#page-24-0) Integrate Software to form AdaptiveAutosarApplications

[\[TR\\_AMETH\\_00208\]](#page-31-2) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00100\]](#page-11-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-4) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00033\]](#page-63-1) Mapping of Service Instances to Port Prototypes

[TR\_AMETH\_00030] Machine-driven and model-driven approach

**Table A.6: Deleted specification items in AP 18-03**

[\[TR\\_AMETH\\_00200\]](#page-18-5) Domains of development utilized for the methodology of the AUTOSAR Adap-

[\[TR\\_AMETH\\_00207\]](#page-21-1) Design communication between Classic Platform ECUs and Adaptive Platform

**Table A.7: Added specification items in AP 17-10**

**Table A.8: Changed specification items in AP 17-10**

**Table A.9: Deleted specification items in AP 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

160 of 166

<span id="page-160-0"></span>**A.6 Change History for AP 17-03**

[\[TR\\_AMETH\\_00102\]](#page-14-5) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-23-0) Development of the software [\[TR\\_AMETH\\_00003\]](#page-24-1) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-45-5) Application-level Software

**Number Heading**

<span id="page-160-1"></span>**A.6.1 Added Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00001\]](#page-21-0) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-25-0) Creation of the [Application Manifest] [\[TR\\_AMETH\\_00005\]](#page-25-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-25-2) Deployment of the application software

[\[TR\\_AMETH\\_00011\]](#page-45-6) Design of the software components

[\[TR\\_AMETH\\_00016\]](#page-50-4) Development of serialization properties

[\[TR\\_AMETH\\_00018\]](#page-51-1) Building the (Adaptive) Executable [\[TR\\_AMETH\\_00019\]](#page-54-1) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-49-2) Development of Platform Software

[\[TR\\_AMETH\\_00022\]](#page-55-1) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-55-2) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-60-3) Instantiation of (Adaptive) Executable [\[TR\\_AMETH\\_00025\]](#page-60-4) Defintion of startup behavior of a process

[\[TR\\_AMETH\\_00027\]](#page-62-3) Configuration of Service Interface Deployment

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-63-1) Mapping of Service Instances to Application Endpoints

[\[TR\\_AMETH\\_00034\]](#page-54-2) Selecting the [Operating System for Adaptive Platform](#page-133-3)

**Table A.10: Added specification items in AP 17-03**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00026\]](#page-60-5) Defintion of [Application Manifest]

[\[TR\\_AMETH\\_00028\]](#page-63-2) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-63-0) Deployment of Service Instances

[TR\_AMETH\_00032] Deploying the Software Package

<span id="page-160-2"></span>**A.6.2 Changed Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00031\]](#page-67-1) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-49-3) Platform-level Software

N/A

161 of 166

[\[TR\\_AMETH\\_00100\]](#page-11-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-4) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00007\]](#page-29-4) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-45-2) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-45-1) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-50-5) Implementation of service proxies and skeletons

[\[TR\\_AMETH\\_00021\]](#page-38-3) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-29-5) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-29-6) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00014\]](#page-45-3) Development with knowledge of the [Build Chain Configuration](#page-120-2) [\[TR\\_AMETH\\_00015\]](#page-45-4) Development without knowledge of the [Build Chain Configuration](#page-120-2)

<span id="page-161-0"></span>**A.6.3 Deleted Specification Items in AP 17-03**

N/A

162 of 166

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-162-0"></span>**B Used classes in Manifest files**

<span id="page-162-1"></span>**B.1 Used classes in Machine Manifest**

**Used Class Base** CryptoKeySlot other CryptoModuleInstantiation other DoIpInstantiation other DoIpNetworkConfiguration other DoIpRequestConfiguration other EnterExitTimeout other

EthernetCommunicationConnector other EthernetNetworkConfiguration other EthernetPhysicalChannel other GenericModuleInstantiation other LogAndTraceInstantiation other

ModeDeclaration other

ModeDeclarationGroupPrototype other NetworkEndpoint other

NmInstantiation other OsModuleInstantiation other Processor other ProcessorCore other PureLocalTimeBase other ResourceGroup other SomeipServiceDiscovery other SynchronizedMasterTimeBase other SynchronizedSlaveTimeBase other TimeSyncModuleInstantiation other UdpNmCluster other UdpNmNode other

<span id="page-162-2"></span>**B.2 Used classes in Execution Manifest**

**Used Class Base** AliveSupervision other CheckpointTransition other DeadlineSupervision other ExecutionDependency other GlobalSupervision other HealthChannelExternalStatus other HealthChannelSupervision other HttpAcceptEncoding other LocalSupervision other

163 of 166

EthernetCluster PackageableElement

Machine PackageableElement MachineDesign PackageableElement

ModeDeclarationGroup PackageableElement

NmConfig PackageableElement

**Table B.1: Used classes in MachineManifest**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

LogicalSupervision other ModeDeclaration other

ModeDeclarationGroupPrototype other

PersistencyKeyValuePair other

PhmActionList other

PhmLogicalExpression other PhmRule other

PlatformPhmActionItem other

ProcessPhmActionItem other ProcessToMachineMapping other

StartupConfig other

StartupOption other StateDependentStartupConfig other SupervisionCheckpoint other WatchdogPhmActionItem other

<span id="page-163-0"></span>**B.3 Used classes in Service Instance Manifest**

CryptoServiceCertificate PackageableElement CryptoServiceKey PackageableElement CryptoServicePrimitive PackageableElement

DdsProvidedServiceInstance PackageableElement DdsRequiredServiceInstance PackageableElement DdsServiceInstanceToMachineMapping PackageableElement DdsServiceInterfaceDeployment PackageableElement

E2EProfileConfigurationSet PackageableElement

ProvidedSomeipServiceInstance PackageableElement ProvidedUserDefinedServiceInstance PackageableElement

RequiredSomeipServiceInstance PackageableElement

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Used Class Base**

DdsEventDeployment other DdsEventQosProps other DdsMethodQosProps other

E2EProfileConfiguration other

End2EndEventProtectionProps other InitialSdDelayConfig other

RequestResponseDelay other

164 of 166

ModeDeclarationGroup PackageableElement

PersistencyFile PackageableElement PersistencyFileArray PackageableElement PersistencyKeyValueDatabase PackageableElement

PersistencyPortPrototypeToFileArrayMapping PackageableElement PersistencyPortPrototypeToKeyValueDatabaseMapping PackageableElement

PhmContributionToMachineMapping PackageableElement

PlatformHealthManagementContribution PackageableElement

Process PackageableElement

ProcessToMachineMappingSet PackageableElement RestHttpPortPrototypeMapping PackageableElement ServiceInstanceToPortPrototypeMapping PackageableElement

StartupConfigSet PackageableElement

**Table B.2: Used classes in ExecutionManifest**

RequiredUserDefinedServiceInstance PackageableElement

SecureComPropsSet PackageableElement

SomeipSdClientEventGroupTimingConfig PackageableElement SomeipSdClientServiceInstanceConfig PackageableElement SomeipSdServerEventGroupTimingConfig PackageableElement SomeipSdServerServiceInstanceConfig PackageableElement SomeipServiceInstanceToMachineMapping PackageableElement SomeipServiceInterfaceDeployment PackageableElement

UserDefinedServiceInstanceToMachineMapping PackageableElement UserDefinedServiceInterfaceDeployment PackageableElement

DiagnosticSoftwareClusterProps PackageableElement

SoftwareCluster PackageableElement SoftwareClusterDesign PackageableElement

SoftwarePackage PackageableElement

**Table B.3: Used classes in ServiceInstanceManifest**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

SecOcJobRequirement other SecOcSecureComProps other

ServiceInterfaceElementSecureComConfig other SomeipCollectionProps other SomeipEventDeployment other SomeipEventGroup other SomeipEventProps other SomeipFieldDeployment other SomeipMethodDeployment other SomeipMethodProps other SomeipProvidedEventGroup other SomeipRequiredEventGroup other

SomeipServiceVersion other TagWithOptionalValue other TlsCryptoCipherSuite other TlsSecureComProps other UserDefinedEventDeployment other UserDefinedFieldDeployment other UserDefinedMethodDeployment other

<span id="page-164-0"></span>**B.4 Used classes in Software Distribution**

**Used Class Base**

SoftwareActivationDependencyCompareCondition other SoftwareActivationDependencyFormula other SoftwareActivationDependencyLogicalOperatorEnum other SoftwareActivationDependencyOperatorEnum other

SoftwareClusterDesignDependency other SoftwareClusterDiagnosticAddressSemanticsEnum other SoftwareClusterDoipDiagnosticAddress other

SoftwarePackageActionTypeEnum other SoftwarePackageActivationActionEnum other SoftwarePackageStep other UcmDescription other UcmStep other VehicleDriverNotification other

165 of 166

VehicleDriverNotificationEnum other

VehicleRolloutStep other

166 of 166

VehiclePackage PackageableElement

**Table B.4: Used classes in SoftwareDistribution**

— AUTOSAR CONFIDENTIAL —

Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology