• Consolidate the usage of Glossary

give an overall view of the

• spec.items kept their ID and

reworked as per updated

• disentangle service interface

• Changed Document Status from

methodology flow.

usage scenarios

artifact names etc.

• remove machine state

Final to published • editorial changes

• No content changes

handling

• New description of the Use Cases for the Adaptive Platform, starting with the big picture of the work flow to

• Introduced top-down and bottom-up

semantics but have been heavily

methodology description, task and

• Add signal-based Service Interface

**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 R19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Document Identification No** 709

Platform

**Document Change History**

• renamed Application Manifest

• Split of machine design and machine

• Reviewed sections about deployment

communication between CP and AP

communication between CP and AP

• Removed concept of TransportLay-

to [Execution Manifest](#page-126-0) • moved references from spec.item

• Added diagnostic mapping

of Software Packages

• Design of service oriented

• Design of signal oriented

• Deployment by means of

erIndependentInstanceId

SoftwareCluster

• Initial release

2 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

body to foot notes • editorial changes

configuration

• Added roles

2018-10-31 R18-10

2018-03-29 R18-03

2017-10-27 R17-10

2017-03-31 R17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Use Cases for the Adaptive Platform](#page-16-0) 17

4 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[2.1 System - High Level Architecture](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [2.1.1 Overall System View](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [2.1.2 Derive Sub-Systems](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2 System Design](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.2.1 System Design Usage Scenario \(top-down\)](#page-30-0) . . . . . . . . . . 31 [2.2.2 System Design Usage Scenario \(bottom-up\)](#page-32-0) . . . . . . . . . 33 [2.2.3 Signal to Service Translation](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [2.3 Service Interface Design](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [2.3.1 Service Interface Design Usage Scenario](#page-37-0) . . . . . . . . . . . 38 [2.4 Application Design](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [2.4.1 Application Design Usage Scenario \(top-down\)](#page-41-0) . . . . . . . . 42 [2.4.2 Application Design Usage Scenario \(bottom-up\)](#page-43-0) . . . . . . . 44 [2.5 Implementation of Adaptive Software](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [2.6 Diagnostic Design](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.7 Machine Design](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [2.7.1 Machine Design Usage Scenario](#page-54-0) . . . . . . . . . . . . . . . . 55 [2.8 Machine Manifest](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.9 Software Cluster Design](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [2.9.1 Outline SW Cluster Design](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [2.9.2 Define \(and map\) provided and required service instances](#page-61-0) . 62 [2.9.3 Associate content elements](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [2.9.4 Software Cluster Design Usage Scenario \(top-down\)](#page-64-0) . . . . 65 [2.9.5 Software Cluster Design Usage Scenario \(bottom-up\)](#page-67-0) . . . . 68 [2.10 Software Cluster Integration](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [2.10.1 Build SW for test environment](#page-70-0) . . . . . . . . . . . . . . . . . 71 [2.10.2 Create Execution Manifest](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [2.10.3 Create Platform Module Configuration](#page-74-0) . . . . . . . . . . . . . 75 [2.10.4 Create or Finalize Service Instance Manifest](#page-75-0) . . . . . . . . . 76 [2.10.5 Integrate Diagnostics](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [2.11 Software Packaging](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [2.11.1 Define SW Package](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [2.11.2 Specify update campaign](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84

[1.1 Objective and Scope](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Document Outline](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.3 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4 Abbreviations and Technical Terms](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11 [1.5 Methodology Concepts](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.6 Requirements Traceability](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.7 Known Limitations](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.8 Design vs. Deployment](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[3 Adaptive Methodology Library](#page-85-0) 86

[3.1 High Level Architecture](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.1.1 Tasks](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [3.1.1.1 Define High Level Architecture](#page-85-3) . . . . . . . . . . . . 86 [3.1.1.2 Develop Function Architecture](#page-85-4) . . . . . . . . . . . . . 86 [3.1.1.3 Develop Abstract Platform Specification](#page-86-0) . . . . . . . 87 [3.1.1.4 Develop Vehicle Software Architecture](#page-86-1) . . . . . . . . 87 [3.1.1.5 Develop Vehicle Hardware Architecture](#page-87-0) . . . . . . . 88 [3.1.2 Work Products](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [3.1.2.1 High Level Architecture](#page-87-2) . . . . . . . . . . . . . . . . 88 [3.1.2.2 Function Architecture](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [3.1.2.3 Abstract Platform Specification](#page-88-1) . . . . . . . . . . . . 89 [3.1.2.4 Vehicle Software Architecture](#page-89-0) . . . . . . . . . . . . . 90 [3.1.2.5 Vehicle Hardware Architecture](#page-89-1) . . . . . . . . . . . . 90

[3.2 System Design](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [3.2.1 Tasks](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [3.2.1.1 Define Global Time](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 [3.2.1.2 Define Network Management](#page-90-2) . . . . . . . . . . . . . 91 [3.2.1.3 Identify Software Cluster](#page-90-3) . . . . . . . . . . . . . . . 91 [3.2.1.4 Define System Topology](#page-91-0) . . . . . . . . . . . . . . . . 92 [3.2.1.5 Define Signal to Service Translation](#page-91-1) . . . . . . . . . 92 [3.2.2 Work Products](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [3.2.2.1 System Design](#page-92-1) . . . . . . . . . . . . . . . . . . . . . 93 [3.2.2.2 Global Time Description](#page-92-2) . . . . . . . . . . . . . . . . 93 [3.2.2.3 Network Management Description](#page-93-0) . . . . . . . . . . 94 [3.2.2.4 System Topology Description](#page-93-1) . . . . . . . . . . . . . 94 [3.2.2.5 Signal to Service Translation Description](#page-94-0) . . . . . . . 95

[3.3 Application Design](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [3.3.1 Tasks](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [3.3.1.1 Define Executable with enclosed SW Composition](#page-95-2) . 96 [3.3.1.2 Define Interaction with Applications](#page-95-3) . . . . . . . . . . 96 [3.3.1.3 Define Interaction with Functional Clusters](#page-96-0) . . . . . . 97 [3.3.1.4 Define SW-Component Design](#page-96-1) . . . . . . . . . . . . 97 [3.3.1.5 Define Process Design](#page-97-0) . . . . . . . . . . . . . . . . . 98 [3.3.2 Work Products](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [3.3.2.1 Application Design Description](#page-97-2) . . . . . . . . . . . . 98 [3.3.2.2 Functional Cluster Interface Description](#page-98-0) . . . . . . . 99 [3.3.2.3 Process Design Description](#page-98-1) . . . . . . . . . . . . . . 99 [3.3.2.4 Executable Description](#page-99-0) . . . . . . . . . . . . . . . . . 100 [3.3.2.5 SW Component Design](#page-99-1) . . . . . . . . . . . . . . . . 100 [3.3.2.6 SW Composition Description](#page-100-0) . . . . . . . . . . . . . 101 [3.3.2.7 SW Interaction Description](#page-100-1) . . . . . . . . . . . . . . 101

[3.4 Adaptive Software Implementation](#page-100-2) . . . . . . . . . . . . . . . . . . . . 101 [3.4.1 Tasks](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [3.4.1.1 Develop Adaptive Software](#page-101-1) . . . . . . . . . . . . . . 102 [3.4.2 Work Products](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 102

5 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.4.2.1 Adaptive Software Implementation](#page-101-3) . . . . . . . . . . 102 [3.4.2.2 Adaptive Software Source Code](#page-102-0) . . . . . . . . . . . 103 [3.4.2.3 Adaptive Software Object Code](#page-102-1) . . . . . . . . . . . . 103 [3.4.2.4 Adaptive Software Generated Item](#page-102-2) . . . . . . . . . . 103 [3.4.2.5 Adaptive Software Build Configuration](#page-103-0) . . . . . . . . 104

[3.5 Diagnostic Design](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [3.5.1 Tasks](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [3.5.1.1 Define Diagnostic Contribution Description](#page-103-3) . . . . . . 104 [3.5.1.2 Define Diagnostic Interface Description](#page-104-0) . . . . . . . 105 [3.5.1.3 Provide DEXT for Application Set-up](#page-104-1) . . . . . . . . . 105 [3.5.2 Work Products](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [3.5.2.1 Diagnostic Design](#page-105-1) . . . . . . . . . . . . . . . . . . . 106 [3.5.2.2 Diagnostic Extract \(DEXT\)](#page-105-2) . . . . . . . . . . . . . . . 106 [3.5.2.3 Diagnostic Contribution Description](#page-106-0) . . . . . . . . . . 107 [3.5.2.4 Diagnostic Interface Description](#page-106-1) . . . . . . . . . . . . 107 [3.5.2.5 SW to Diagnostics Interaction Description](#page-107-0) . . . . . . 108

[3.6 Machine Design](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [3.6.1 Tasks](#page-107-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [3.6.1.1 Define Machine Design](#page-107-3) . . . . . . . . . . . . . . . . 108 [3.6.2 Work Products](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [3.6.2.1 Machine Design](#page-108-1) . . . . . . . . . . . . . . . . . . . . 109 [3.6.2.2 ECU Resource Description](#page-108-2) . . . . . . . . . . . . . . 109

[3.7 Machine Manifest](#page-108-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [3.7.1 Tasks](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.7.1.1 Define Machine Manifest](#page-109-1) . . . . . . . . . . . . . . . . 110 [3.7.2 Work Products](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.7.2.1 Machine Manifest](#page-109-3) . . . . . . . . . . . . . . . . . . . . 110 [3.7.2.2 Machine Description](#page-110-0) . . . . . . . . . . . . . . . . . . 111

[3.8 Service Interface Design](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [3.8.1 Tasks](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [3.8.1.1 Aggregatie Service Interfaces \(for reducing the bus](#page-110-3)

[3.9 Software Cluster Design](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [3.9.1 Tasks](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [3.9.1.1 Define provided and required service instances](#page-113-2) . . . 114

6 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.9.1.2 Map provided and required service instances to con-](#page-114-0)

[3.9.1.3 Outline SW Cluster Design](#page-115-0) . . . . . . . . . . . . . . 116 [3.9.1.4 Associate content elements](#page-115-1) . . . . . . . . . . . . . . 116 [3.9.1.5 Associate Diagnostic Address and Contribution](#page-116-0) . . . 117

[3.8.1.2 Define Data Types \(for the Adaptive Platform\)](#page-111-0) . . . . 112 [3.8.1.3 Define Service Interface](#page-111-1) . . . . . . . . . . . . . . . . 112 [3.8.2 Work Products](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.8.2.1 Datatypes for the Adaptive Platform](#page-111-3) . . . . . . . . . 112 [3.8.2.2 Service Interface Description](#page-112-0) . . . . . . . . . . . . . 113 [3.8.2.3 Service Interface \(Element\) Mapping](#page-112-1) . . . . . . . . . 113

[load\)](#page-110-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 111

[tained executables](#page-114-0) . . . . . . . . . . . . . . . . . . . 115

[3.9.2 Work Products](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [3.9.2.1 SW Cluster Design Description](#page-116-2) . . . . . . . . . . . . 117 [3.9.2.2 Associated uploadable elements](#page-117-0) . . . . . . . . . . . 118 [3.9.2.3 Black box of contained SW](#page-117-1) . . . . . . . . . . . . . . 118 [3.9.2.4 Service Deployment Description](#page-118-0) . . . . . . . . . . . 119 [3.9.2.5 Service Instance Description](#page-118-1) . . . . . . . . . . . . . 119 [3.9.2.6 Service Instance Mapping](#page-119-0) . . . . . . . . . . . . . . . 120

[3.10 Software Cluster Integration](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . 120 [3.10.1 Tasks](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [3.10.1.1 Build SW for test environment](#page-119-3) . . . . . . . . . . . . . 120 [3.10.1.2 Define Execution Manifest](#page-120-0) . . . . . . . . . . . . . . . 121 [3.10.1.3 Define Platform Module Configuration](#page-121-0) . . . . . . . . 122 [3.10.1.4 Create or Finalize Service Instance Manifest](#page-121-1) . . . . 122 [3.10.1.5 Integrate Diagnostics](#page-122-0) . . . . . . . . . . . . . . . . . . 123 [3.10.2 Work Products](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [3.10.2.1 Software Cluster Description](#page-123-1) . . . . . . . . . . . . . 124 [3.10.2.2 Adaptive Software Binary](#page-123-2) . . . . . . . . . . . . . . . 124 [3.10.2.3 Diagnostic Manager Binary](#page-124-0) . . . . . . . . . . . . . . 125 [3.10.2.4 Diagnostic Mappings for Adaptive SW](#page-124-1) . . . . . . . . 125 [3.10.2.5 Execution Manifest](#page-126-1) . . . . . . . . . . . . . . . . . . . 127 [3.10.2.6 Service Instance Manifest](#page-127-0) . . . . . . . . . . . . . . . 128 [3.10.2.7 Function Group Configuration](#page-127-1) . . . . . . . . . . . . . 128 [3.10.2.8 Adaptive Software Glue Code](#page-128-0) . . . . . . . . . . . . . 129 [3.10.2.9 Platform Module Configuration](#page-128-1) . . . . . . . . . . . . 129 [3.10.2.10 Process Configuration](#page-129-0) . . . . . . . . . . . . . . . . . 130

[3.11 Software Packaging](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [3.11.1 Tasks](#page-129-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [3.11.1.1 Build SW for target runtime environment](#page-129-3) . . . . . . . 130 [3.11.1.2 Define SW Package](#page-130-0) . . . . . . . . . . . . . . . . . . 131 [3.11.1.3 Specify Update Campaign](#page-131-0) . . . . . . . . . . . . . . . 132 [3.11.2 Work Products](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [3.11.2.1 Adaptive Software Package](#page-132-1) . . . . . . . . . . . . . . 133 [3.11.2.2 SW Package Description](#page-132-2) . . . . . . . . . . . . . . . . 133 [3.11.2.3 Update Campaign Description](#page-133-0) . . . . . . . . . . . . . 134

[A Mentioned Class Tables](#page-135-0) 136

[B Change History](#page-140-0) 141

[R17-03](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [B.1.1 Added Traceables in 17-03](#page-140-2) . . . . . . . . . . . . . . . . . . . 141

[R17-10](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [B.2.1 Added Traceables in 17-10](#page-141-1) . . . . . . . . . . . . . . . . . . . 142 [B.2.2 Changed Traceables in 17-10](#page-141-2) . . . . . . . . . . . . . . . . . . 142 [B.2.3 Deleted Traceables in 17-10](#page-141-3) . . . . . . . . . . . . . . . . . . 142

[B.1 Change History of this document according to AUTOSAR Release](#page-140-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-141-0)

7 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[B.3 Change History of this document according to AUTOSAR Release](#page-141-4)

[B.4 Change History of this document according to AUTOSAR Release](#page-142-2)

[B.5 Change History of this document according to AUTOSAR Release](#page-143-1)

[B.6 Change History of this document according to AUTOSAR Release](#page-143-5)

[B.7 Change History of this document according to AUTOSAR Release](#page-144-2)

[B.8 Change History of this document according to AUTOSAR Release](#page-145-2)

[B.9 Change History of this document according to AUTOSAR Release](#page-147-1)

8 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[R18-03](#page-141-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [B.3.1 Added Traceables in 18-03](#page-141-5) . . . . . . . . . . . . . . . . . . . 142 [B.3.2 Changed Traceables in 18-03](#page-142-0) . . . . . . . . . . . . . . . . . . 143 [B.3.3 Deleted Traceables in 18-03](#page-142-1) . . . . . . . . . . . . . . . . . . 143

[R18-10](#page-142-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [B.4.1 Added Traceables in 18-10](#page-142-3) . . . . . . . . . . . . . . . . . . . 143 [B.4.2 Changed Traceables in 18-10](#page-142-4) . . . . . . . . . . . . . . . . . . 143 [B.4.3 Deleted Traceables in 18-10](#page-143-0) . . . . . . . . . . . . . . . . . . 144

[R19-03](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [B.5.1 Added Traceables in 19-03](#page-143-2) . . . . . . . . . . . . . . . . . . . 144 [B.5.2 Changed Traceables in 19-03](#page-143-3) . . . . . . . . . . . . . . . . . . 144 [B.5.3 Deleted Traceables in 19-03](#page-143-4) . . . . . . . . . . . . . . . . . . 144

[R19-11](#page-143-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [B.6.1 Added Traceables in 19-11](#page-143-6) . . . . . . . . . . . . . . . . . . . 144 [B.6.2 Changed Traceables in 19-11](#page-144-0) . . . . . . . . . . . . . . . . . . 145 [B.6.3 Deleted Traceables in 19-11](#page-144-1) . . . . . . . . . . . . . . . . . . 145

[R20-11](#page-144-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [B.7.1 Added Traceables in R20-11](#page-144-3) . . . . . . . . . . . . . . . . . . 145 [B.7.2 Changed Traceables in R20-11](#page-145-0) . . . . . . . . . . . . . . . . . 146 [B.7.3 Deleted Traceables in R20-11](#page-145-1) . . . . . . . . . . . . . . . . . 146

[R21-11](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [B.8.1 Added Traceables in R21-11](#page-145-3) . . . . . . . . . . . . . . . . . . 146 [B.8.2 Changed Traceables in R21-11](#page-145-4) . . . . . . . . . . . . . . . . . 146 [B.8.3 Deleted Traceables in R21-11](#page-147-0) . . . . . . . . . . . . . . . . . 148

[R22-11](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [B.9.1 Added Traceables in R22-11](#page-147-2) . . . . . . . . . . . . . . . . . . 148 [B.9.2 Changed Traceables in R22-11](#page-147-3) . . . . . . . . . . . . . . . . . 148 [B.9.3 Deleted Traceables in R22-11](#page-147-4) . . . . . . . . . . . . . . . . . 148

**References**

<span id="page-8-3"></span>[4] Glossary

<span id="page-8-0"></span>[1] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

AUTOSAR\_RS\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_EXP\_SWArchitecture

<span id="page-8-7"></span>[8] Layered Software Architecture

<span id="page-8-10"></span>[11] Software Component Template

<span id="page-8-11"></span>[12] Diagnostic Extract Template

<span id="page-8-8"></span>[9] Specification of Abstract Platform

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-8-4"></span>[5] Software Process Engineering Meta-Model Specification

<span id="page-8-6"></span>[7] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_TPS\_AbstractPlatformSpecification

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-12"></span>[13] Specification of Update and Configuration Management

AUTOSAR\_SWS\_UpdateAndConfigurationManagement

9 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_TPS\_DiagnosticExtractTemplate

<span id="page-8-2"></span>[3] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-8-5"></span>[6] Specification of Manifest

<span id="page-8-9"></span>[10] System Template

<span id="page-8-1"></span>[2] Requirements on Methodology for Classic and Adaptive Platform

<span id="page-9-0"></span>**1 Introduction**

introduced new concepts.

between a Machine and a ECU-HW.

<span id="page-9-1"></span>**1.1 Objective and Scope**

steps, called the AUTOSAR Methodology.

The corresponding requirements are defined in [\[2\]](#page-8-1).

differ from the concepts of the AUTOSAR Classic Platform.

the subject of a separate document (foundation document) later.

carried out.c*[\(RS\\_METH\\_00006,](#page-12-1) [RS\\_METH\\_00020,](#page-12-2) [RS\\_METH\\_00056\)](#page-12-3)*

AUTOSAR requires a common technical approach for at least the major development

The methodology for the AUTOSAR Classic Platform is given by [\[1\]](#page-8-0), whereas this

The present expansion was necessary, because the AUTOSAR Adaptive Platform has

In contrast to the AUTOSAR Classic Platform, instances of [Adaptive Software](#page-11-1), are executed within the context of processes (which are entities managed by the operating system). If permitted by the configuration of the operating system, processes may be started, executed or stopped, at any time during the life cycle of a Machine. As a consequence, the way of configuration (by the means of Manifests) or when and how software packages are deployed (e.g., by software updates over-the-air) clearly

Moreover, the term Machine has been newly introduced with the AUTOSAR Adaptive Platform. A Machine is quasi a virtualized ECU-HW, an entity where software can be deployed to. In this spirit, one real ECU-HW could run several Machines, even though the methodology will not detail this. In the simplest case there is a 1:1 mapping

Although the list is not complete, aforementioned aspects may serve as sufficient mo-

Despite all the differences, there are also many commonalities, such as the description of the system features, like topologies or hardware capabilities. This document, however, will rather focus on the specifics of the AUTOSAR Adaptive platform, in order to avoid duplications. The specification of the common aspects of both platforms may be

<span id="page-9-2"></span>**[TR\_AMETH\_00100] Scope of the Methodology for the AUTOSAR Adaptive Platform** dThe methodology for the AUTOSAR Adaptive Platform describes main aspects (use-cases, tasks, work products, ...) necessary to build an Adaptive AUTOSAR system and how they relate to each other. However, the methodology does neither provide a complete process description, nor does it stipulate a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

10 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tivation to provide a separate methodology for the AUTOSAR Adaptive Platform.

document defines the methodology for the AUTOSAR Adaptive Platform.

This document will follow the policies of the AUTOSAR Classic Platform, i.e., the way

Thus, the outline of this document follows roughly its counterpart of the AUTOSAR

• Section [2](#page-16-0) [\(Use Cases for the Adaptive Platform\)](#page-16-0) describes the major use cases for the development of a system implementing an AUTOSAR Adaptive Platform. Note that the description of the life cycle of a Software Package is not included in

• Section [3](#page-85-0) [\(Adaptive Methodology Library\)](#page-85-0) lists and describes all tasks and work products, which are used in the descriptions of the use cases in section [2.](#page-16-0)

• The rest of this [Introduction](#page-9-0) section documents the policies utilized and the re-

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. Machine. As a general rule, plural forms of technical terms are created by adding "s" to the singular

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

The main list of terms and abbreviations are defined in [\[4\]](#page-8-3). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[4\]](#page-8-3) along with the spelled-out meaning of each of the abbreviations.

**Table 1.1: Abbreviations used in the scope of this Document**

11 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[3\]](#page-8-2)).

<span id="page-10-2"></span>**1.4 Abbreviations and Technical Terms**

how to model use-cases, how to structure the document and the way to specify.

<span id="page-10-0"></span>**1.2 Document Outline**

the AUTOSAR Methodology.

quirements traceability map.

<span id="page-10-1"></span>**1.3 Document Conventions**

Classic Platform:

lowing.

form, e.g. Machines.

*Abbreviation Meaning*

- -

<span id="page-11-1"></span>An application-level or platform-level software entity tailored to run on the AUTOSAR Adaptive Platform. These software entities may consist of multiple [Executable](#page-135-1)s

<span id="page-11-5"></span>A methodology pattern in which the work/design flows from a concrete/fine grained methodology to an abstract/coarse grained methodology, e.g. SWC → binary →

<span id="page-11-6"></span>The term Diagnostic Management is a placeholder for the complete functionality of diagnostic communication

<span id="page-11-8"></span>A Function Group defines a state-machine for a set of cohesive instances (i.e. [Process](#page-137-0)es) likely having a runtime interdependency. The [Process](#page-137-0) specifies it's partic-

<span id="page-11-7"></span>An Instance Specifier is a shortened, "stringified" representation of an instance reference. In terms of ARXML an instance reference is stereotyped with InstanceRef and if it is not necessary on target also with atpUriDef: in this scenario only the Instance Specifier is visible in the configuration data on

<span id="page-11-4"></span>A methodology pattern in which the work/design flows from a abstract/coarse grained methodology to a concrete/fine grained methodology, e.g. System → software

running in multiple OS [Process](#page-137-0)es.

software cluster → System

ipation in a Function Group.

cluster → binary → SWC

**Table 1.2: Technical terms used in the scope of this Document**

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only mention the

<span id="page-11-3"></span>**[TR\_AMETH\_00101] Definition of tasks, work products and use cases** dThe methodology describes typical use cases by means of activitys, entities to aggregate tasks and their corresponding work products. Tasks are defined as reusable elements: input information (e.g., stored within particular work products) is pro-

<span id="page-11-2"></span><sup>1</sup>This document describes use cases in Section [2,](#page-16-0) tasks and work products in Section [3.](#page-85-0)

12 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

main principles here. Please refer to section 1.5 in [\[1\]](#page-8-0) for further details.

cessed in order to generate new work products.c*[\(RS\\_METH\\_00018\)](#page-12-4)*

and event handling.

target.

*Technical Term Meaning*

Adaptive Software

Bottom-up approach

Diagnostic Manager

Function Group

Instance Specifier

Top-down approach

<span id="page-11-0"></span>**1.5 Methodology Concepts**

AUTOSAR AP R22-11

[1](#page-11-2)

<span id="page-12-5"></span>**[TR\_AMETH\_00102] Types and kinds of work products** dWork products are either artifacts or deliverables and can be of the kind AUTOSAR XML, source

<span id="page-12-6"></span>**[TR\_AMETH\_00226] Documentation of work products** dIn order to document design decisions or restrictions during the development process, each work product may

The definitions and figures follow mostly the Software Process Engineering Meta-Model Specification [\[5,](#page-8-4) SPEM] using symbols as per SPEM support of Enterprise Ar-

The following table references the requirements specified in the corresponding require-

**Requirement Description Satisfied by**

system of both AUTOSAR and

<span id="page-12-4"></span>**[RS\_METH\_00018]** The methodology shall be modular [\[TR\\_AMETH\\_00101\]](#page-11-3)

programming languages

Non-AUTOSAR ECUs

<span id="page-12-1"></span>**[RS\_METH\_00006]** The methodology shall explain how to build an AUTOSAR system

<span id="page-12-11"></span>**[RS\_METH\_00015]** The methodology shall be independent of

<span id="page-12-13"></span>**[RS\_METH\_00016]** The methodology shall support building a

<span id="page-12-2"></span>**[RS\_METH\_00020]** The methodology shall support round-trip engineering

<span id="page-12-7"></span>**[RS\_METH\_00032]** The methodology shall support different abstraction levels

<span id="page-12-8"></span>**[RS\_METH\_00041]** The methodology shall support top-down

<span id="page-12-12"></span>**[RS\_METH\_00042]** The methodology shall incorporate the

<span id="page-12-9"></span>**[RS\_METH\_00062]** The methodology shall support

<span id="page-12-3"></span>**[RS\_METH\_00056]** The AUTOSAR methodology shall not be

binding time.

<span id="page-12-10"></span>**[RS\_METH\_00066]** The methodology shall allow activities that reference tools

and bottom-up approaches

usage of industry standard tools

bound to a particular life-cycle model

configuration of parameters with different

13 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

code, object code, executable, text or custom.c*[\(RS\\_METH\\_00018\)](#page-12-4)*

aggregate a corresponding documentation.c*[\(RS\\_METH\\_00069\)](#page-13-0)*

chitect modeling tool.

ments document [\[2\]](#page-8-1).

<span id="page-12-0"></span>**1.6 Requirements Traceability**

AUTOSAR AP R22-11

[\[TR\\_AMETH\\_00016\]](#page-71-0) [\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00013\]](#page-46-0)

[\[TR\\_AMETH\\_00212\]](#page-51-0) [\[TR\\_AMETH\\_00213\]](#page-77-0)

[\[TR\\_AMETH\\_00102\]](#page-12-5) [\[TR\\_AMETH\\_00200\]](#page-16-1)

[\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00001\]](#page-20-1) [\[TR\\_AMETH\\_00002\]](#page-45-1) [\[TR\\_AMETH\\_00200\]](#page-16-1) [\[TR\\_AMETH\\_00201\]](#page-20-2) [\[TR\\_AMETH\\_00202\]](#page-21-0) [\[TR\\_AMETH\\_00205\]](#page-71-1)

[\[TR\\_AMETH\\_00019\]](#page-57-0) [\[TR\\_AMETH\\_00020\]](#page-47-0) [\[TR\\_AMETH\\_00034\]](#page-57-1) [\[TR\\_AMETH\\_00035\]](#page-41-1) [\[TR\\_AMETH\\_00204\]](#page-16-2)

[\[TR\\_AMETH\\_00013\]](#page-46-0) [\[TR\\_AMETH\\_00018\]](#page-71-2)

[\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00251\]](#page-16-3)

[\[TR\\_AMETH\\_00012\]](#page-46-1) [\[TR\\_AMETH\\_00013\]](#page-46-0) [\[TR\\_AMETH\\_00016\]](#page-71-0) [\[TR\\_AMETH\\_00018\]](#page-71-2)

<span id="page-13-0"></span>**[RS\_METH\_00069]** It shall be possible to add precise and

work product

<span id="page-13-2"></span>**[RS\_METH\_00075]** The methodology shall specify the tasks of resolving variant

<span id="page-13-1"></span>**[RS\_METH\_00074]** The methodology shall specify binding times

<span id="page-13-3"></span>**[RS\_METH\_00076]** The methodology shall specify a work

<span id="page-13-9"></span>**[RS\_METH\_00077]** The methodology shall support different

<span id="page-13-5"></span>**[RS\_METH\_00078]** The methodology shall explain the typical

<span id="page-13-6"></span>**[RS\_METH\_00079]** The methodology shall explain the typical

the supplier

platforms

<span id="page-13-4"></span>**[RS\_METH\_00201]** The methodology shall explain how to

<span id="page-13-7"></span>**[RS\_METH\_00202]** The methodology shall explain how to

<span id="page-13-8"></span>**[RS\_METH\_00200]** The methodology shall support building a

suppliers

the OEM

human readable documentation to each

product for values of variant selectors

views on the SW-C structure by OEMs and

usage of different views on the system of

usage of different views on the system of

system consisting of several AUTOSAR

design the services of a system

develop an Adaptive Application

14 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR AP R22-11

[\[TR\\_AMETH\\_00226\]](#page-12-6)

[\[TR\\_AMETH\\_00251\]](#page-16-3)

[\[TR\\_AMETH\\_00251\]](#page-16-3)

[\[TR\\_AMETH\\_00251\]](#page-16-3)

[\[TR\\_AMETH\\_00014\]](#page-46-2) [\[TR\\_AMETH\\_00015\]](#page-46-3) [\[TR\\_AMETH\\_00016\]](#page-71-0) [\[TR\\_AMETH\\_00024\]](#page-73-0)

[\[TR\\_AMETH\\_00029\]](#page-76-1) [\[TR\\_AMETH\\_00033\]](#page-76-2) [\[TR\\_AMETH\\_00203\]](#page-22-1)

[\[TR\\_AMETH\\_00203\]](#page-22-1)

[\[TR\\_AMETH\\_00208\]](#page-34-0) [\[TR\\_AMETH\\_00210\]](#page-35-0)

[\[TR\\_AMETH\\_00001\]](#page-20-1) [\[TR\\_AMETH\\_00007\]](#page-37-1) [\[TR\\_AMETH\\_00008\]](#page-36-1) [\[TR\\_AMETH\\_00009\]](#page-36-2) [\[TR\\_AMETH\\_00212\]](#page-51-0) [\[TR\\_AMETH\\_00213\]](#page-77-0)

[\[TR\\_AMETH\\_00002\]](#page-45-1) [\[TR\\_AMETH\\_00010\]](#page-41-2) [\[TR\\_AMETH\\_00011\]](#page-41-3) [\[TR\\_AMETH\\_00012\]](#page-46-1) [\[TR\\_AMETH\\_00013\]](#page-46-0) [\[TR\\_AMETH\\_00014\]](#page-46-2) [\[TR\\_AMETH\\_00015\]](#page-46-3) [\[TR\\_AMETH\\_00018\]](#page-71-2) [\[TR\\_AMETH\\_00205\]](#page-71-1) [\[TR\\_AMETH\\_00207\]](#page-34-1) [\[TR\\_AMETH\\_00208\]](#page-34-0) [\[TR\\_AMETH\\_00210\]](#page-35-0)

<span id="page-14-3"></span>**[RS\_METH\_00203]** The methodology shall explain the

Specification

<span id="page-14-2"></span>**[RS\_METH\_00204]** The methodology shall describe how to

<span id="page-14-5"></span>**[RS\_METH\_00205]** The methodology shall describe how to

<span id="page-14-4"></span>**[RS\_METH\_00206]** The methodology shall explain how to

<span id="page-14-1"></span>**[RS\_METH\_00207]** The methodology shall explain how to

Platform

<span id="page-14-0"></span>**[RS\_METH\_00208]** The methodology shall support the data

system

Platform

high-level usage of the Manifest

configure a machine for the Adaptive

deploy software on the Adaptive Platform

configure the instances of services of a

develop Platform Software for the Adaptive

exchange between different stakeholders

15 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR AP R22-11

[\[TR\\_AMETH\\_00003\]](#page-53-1) [\[TR\\_AMETH\\_00004\]](#page-72-1) [\[TR\\_AMETH\\_00005\]](#page-63-1) [\[TR\\_AMETH\\_00021\]](#page-54-1) [\[TR\\_AMETH\\_00022\]](#page-72-2) [\[TR\\_AMETH\\_00023\]](#page-58-0) [\[TR\\_AMETH\\_00024\]](#page-73-0) [\[TR\\_AMETH\\_00025\]](#page-73-1) [\[TR\\_AMETH\\_00026\]](#page-73-2) [\[TR\\_AMETH\\_00027\]](#page-63-2) [\[TR\\_AMETH\\_00028\]](#page-75-1) [\[TR\\_AMETH\\_00029\]](#page-76-1) [\[TR\\_AMETH\\_00033\]](#page-76-2) [\[TR\\_AMETH\\_00214\]](#page-58-1) [\[TR\\_AMETH\\_00215\]](#page-58-2) [\[TR\\_AMETH\\_00216\]](#page-73-3) [\[TR\\_AMETH\\_00217\]](#page-57-2)

[\[TR\\_AMETH\\_00003\]](#page-53-1) [\[TR\\_AMETH\\_00021\]](#page-54-1) [\[TR\\_AMETH\\_00022\]](#page-72-2) [\[TR\\_AMETH\\_00023\]](#page-58-0) [\[TR\\_AMETH\\_00031\]](#page-80-0) [\[TR\\_AMETH\\_00214\]](#page-58-1) [\[TR\\_AMETH\\_00215\]](#page-58-2) [\[TR\\_AMETH\\_00216\]](#page-73-3) [\[TR\\_AMETH\\_00217\]](#page-57-2)

[\[TR\\_AMETH\\_00006\]](#page-81-1) [\[TR\\_AMETH\\_00031\]](#page-80-0) [\[TR\\_AMETH\\_00206\]](#page-81-2) [\[TR\\_AMETH\\_00218\]](#page-81-3) [\[TR\\_AMETH\\_00219\]](#page-82-0) [\[TR\\_AMETH\\_00220\]](#page-83-1) [\[TR\\_AMETH\\_00221\]](#page-83-2) [\[TR\\_AMETH\\_00222\]](#page-82-1) [\[TR\\_AMETH\\_00223\]](#page-82-2) [\[TR\\_AMETH\\_00224\]](#page-80-1) [\[TR\\_AMETH\\_00225\]](#page-84-0)

[\[TR\\_AMETH\\_00005\]](#page-63-1) [\[TR\\_AMETH\\_00027\]](#page-63-2) [\[TR\\_AMETH\\_00028\]](#page-75-1) [\[TR\\_AMETH\\_00029\]](#page-76-1) [\[TR\\_AMETH\\_00033\]](#page-76-2)

[\[TR\\_AMETH\\_00017\]](#page-71-3) [\[TR\\_AMETH\\_00019\]](#page-57-0) [\[TR\\_AMETH\\_00020\]](#page-47-0) [\[TR\\_AMETH\\_00034\]](#page-57-1) [\[TR\\_AMETH\\_00035\]](#page-41-1) [\[TR\\_AMETH\\_00212\]](#page-51-0) [\[TR\\_AMETH\\_00213\]](#page-77-0)

[\[TR\\_AMETH\\_00204\]](#page-16-2)

<span id="page-15-0"></span>**1.7 Known Limitations**

<span id="page-15-1"></span>**1.8 Design vs. Deployment**

level [3](#page-15-3)

level [6](#page-15-6)

<span id="page-15-2"></span><sup>2</sup>e.g. for service interfaces

<span id="page-15-6"></span><sup>6</sup>e.g. process vs. process design

only.

<span id="page-15-5"></span><span id="page-15-4"></span><sup>4</sup>e.g. for PHM configuration and checkpoint ID

Elaboration of chapter [2.10](#page-69-0) / [3.10](#page-119-1) [Software Cluster Integration](#page-69-0) is pending

Elaboration of chapter [2.11](#page-78-0) / [3.11](#page-129-1) [Software Packaging](#page-78-0) is pending

Please note that the workflow of an individual artifact (or deliverable)

2. may be associated to both design and deployment steps [2](#page-15-2)

4. may be associated to deployment steps depending on information from design

(a) this may include design data items replicated into deployment artifacts [4](#page-15-4)

5. may be associated to deployment steps having direct counterparts on design

which indicates that the border between design and deployment on the AUTOSAR

adaptive platform is not as easily defined as on the AUTOSAR classic platform.

<span id="page-15-3"></span><sup>3</sup>e.g. COM configuration may depend on com-specs of software component ports

<sup>5</sup>e.g. an instance specifier reflects the content of a reference to a port of a software component instance. See also [\[6\]](#page-8-5), the content of references marked with atpUriDef is in scope of design

16 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

(b) this may need only structural information from design level [5](#page-15-5)

1. may be associated exclusively to design steps

3. may be associated exclusively to deployment steps

<span id="page-16-0"></span>**2 Use Cases for the Adaptive Platform**

Software Process Engineering Meta-Model Specification].

be structured by the following domains of development:

• Analysis

• Architecture and Design

• System Development

• Software Development

• Integration and Deployment

c*[\(RS\\_METH\\_00018,](#page-12-4) [RS\\_METH\\_00032\)](#page-12-7)*

form (by following their general meanings):

c*[\(RS\\_METH\\_00041,](#page-12-8) [RS\\_METH\\_00208\)](#page-14-0)*

code-generation or pre-compile time.

*[METH\\_00076\)](#page-13-3)*

This chapter describes the main use cases for building a system based on the AUTOSAR Adaptive Platform in terms of tasks and work products according to [\[5,](#page-8-4)

<span id="page-16-1"></span>**[TR\_AMETH\_00200] Domains of development utilized for the methodology of the AUTOSAR Adaptive Platform** dThe methodology of the Adaptive Platform shall

<span id="page-16-2"></span>**[TR\_AMETH\_00204]**{DRAFT} **Develop the System** dThe subsequent specifications of the Classic Platform methodology [\[1\]](#page-8-0) shall also be applicable for the Adaptive Plat-

• *Development of the System ([TR\_METH\_01046])* and *(Develop) the overall system ([TR\_METH\_01048])*, which talk about the refinement of the VFB by the definition of a topology of ECU-Instances and networks and the deployment of software components onto ECU-Instances, with the extensions necessary for the [Vehicle Software Architecture](#page-89-3) and the additions to specify [Machine](#page-135-2)s

• *Two phase development approach ([TR\_METH\_01047])* and *Interaction between organizations ([TR\_METH\_01049])*, which structures the collaboration between

<span id="page-16-3"></span>**[TR\_AMETH\_00251]**{DRAFT} **Variant handling** dThe variant mechanisms as known

Any design time related AP configuration item has implicitly a latest binding time of

Any AP configuration item defined as manifest content is subject to post-build and runtime variance: the behavior of an [Adaptive Software](#page-11-1) can be changed by replacing manifest files only.c*[\(RS\\_METH\\_00062,](#page-12-9) [RS\\_METH\\_00074,](#page-13-1) [RS\\_METH\\_00075,](#page-13-2) [RS\\_-](#page-13-3)*

Figure [2.1](#page-17-0) shows the main areas of the Adaptive Platform methodology reaching from

17 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and the corresponding mapping of [Machine](#page-135-2)s to ECU-HWs.

different parties, like between OEMs and their suppliers.

from CP apply to AP only for configuration items shared with CP.

-

-

-

 

 

 

 

 

 

\*+ , \*- 

.//( 

./+ -0\* ,/( 

High level architecture via several design and integration steps to application imple-

 !"# \$%"&% \$&%"

 

 

 

' () \* 

' () \* , \* 

<span id="page-17-0"></span>' 

**Figure 2.1: Adaptive Methodology**

18 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

mentation and SW packaging.

 

 

 

 

-

-

-

 

 

 

 

1 2+ ( .\*)\*

 

 -

-

-

-

-

 

 

 

 

 -

-

-

<span id="page-18-0"></span>**2.1 System - High Level Architecture**

in [Adaptive Methodology Library](#page-85-0) (see chapter [3.1\)](#page-85-1).

«contributes» «contributes»

«output» «output»

-

«TaskDefinition» Develop Abstract Platform Specification

> «Artifact» Abstract Platform Specification

> > «contributes»



-

tities).

--

High Level Architecture

 

«TaskDefinition» Develop Function Architecture

> «Artifact» Function Architecture

> > «contributes»

A typical vehicle will be most likely equipped with ECUs hosting

– and eventually also HW entities with non-AUTOSAR software.

– ECU-Instances with software developed for the AUTOSAR classic platform (CP) – and [Machine](#page-135-2)s with software developed for the AUTOSAR adaptive platform (AP)

The software architecture and System design for the entire vehicle has therefore to cover all these ECUs as well as the communication between these ECUs, considering – communication between AUTOSAR AP and CP hardware and software entities

– communication between AUTOSAR and non-AUTOSAR hardware and software en-

Figure [2.2](#page-18-1) gives an overview of the tasks and work products in scope of [High Level](#page-87-3) [Architecture](#page-87-3). Please find the detailed definitions of these tasks and work products

> «TaskDefinition» Define High Level Architecture

> > «TaskDefinition» Develop Vehicle Software Architecture

«contributes»

«Artifact» Vehicle Software Architecture

«output»

«contributes»

«Deliverable» High Level Architecture

<span id="page-18-1"></span>«TaskDefinition» Define System Topology

**Figure 2.2: High Level Architecture**

19 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

AUTOSAR AP R22-11

«Deliverable» Service Interface Description

«TaskDefinition» Develop Vehicle Hardware Architecture

«contributes»

«Artifact» Vehicle Hardware Architecture

«output»

«contributes»

In a [top-down approach](#page-11-4) the activities related to [Define High Level Archi](#page-85-5)[tecture](#page-85-5) start with [Develop Function Architecture](#page-85-6) and/or [Develop Ab](#page-86-2)[stract Platform Specification](#page-86-2) resulting in the [Function Architecture](#page-88-2) and [Abstract Platform Specification](#page-88-3) contributions to [High Level Archi-](#page-87-3)

1. [Develop Function Architecture](#page-85-6) puts the focus on vehicle functions abstracting from their future implementation: An E/E system architect evaluates and specifies vehicle functions, features and requirements necessary for a specific E/E vehicle project or project family. The resulting [Function Architec](#page-88-2)[ture](#page-88-2) (see [\[TR\\_AMETH\\_00201\]](#page-20-2)) is likely a non-AUTOSAR document (or model) describing function networks representing functionalities that are needed to exe-

2. [Develop Abstract Platform Specification](#page-86-2) puts the focus on a platform independent component model for vehicle functions and their interaction.

AP / CP / non-AUTOSAR software entities or as hardware entities.

• abstract components disregarding their future implementation as AUTOSAR

• communication endpoints based on abstract [PortInterface](#page-136-0) descriptions

• connections between communication endpoints disregarding their future implementation via AUTOSAR AP service discovery or CP connectors or cross

• and defines the required AP and CP intra and cross platform communication as well as the demand for "external" communication with non-AUTOSAR

Figure [2.3](#page-21-1) outlines the derivation of [Vehicle Software Architecture](#page-89-3) from

Please see also explanatory documents for AP and CP software architecture [\[7,](#page-8-6) Explanation of Adaptive Platform Software Architecture] and [\[8,](#page-8-7) Layered Software

4. [Develop Vehicle Hardware Architecture](#page-87-4) puts the focus on ECUs hosting the software entities from [Vehicle Software Architecture](#page-89-3). The resulting [Vehicle Hardware Architecture](#page-89-4) specifies the required ECUs with

<span id="page-19-0"></span><sup>1</sup>Non-AUTOSAR software is out of scope here. In case of demand for "external" communication with

20 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

non-AUTOSAR entities both sides need to exchange messages compatible on bus-level.

3. [Develop Vehicle Software Architecture](#page-86-3) puts the focus on software components targeting at AUTOSAR AP or CP in any combination. [1](#page-19-0) The resulting

[Vehicle Software Architecture](#page-89-3) (see [\[TR\\_AMETH\\_00202\]](#page-21-0))

• allocates functionalities to AP and CP platforms

The resulting [Abstract Platform Specification](#page-88-3) identifies

[tecture](#page-87-3):

cute particular vehicle functions.

(see [\[TR\\_AMETH\\_00001\]](#page-20-1)).

platform communication.

entities.

Architecture].

[Function Architecture](#page-88-2).

their HW resources for AP ([Machine](#page-135-2)s), CP (ECU-Instances) and communica-

Figure [2.6](#page-25-0) outlines the association of software entities from [Vehicle Soft](#page-89-3)[ware Architecture](#page-89-3) to hardware entities from [Vehicle Hardware Archi-](#page-89-4)

<span id="page-20-1"></span>**[TR\_AMETH\_00001]**{DRAFT} **Identify Abstract Port Interfaces** dThis activity specifies capabilities of [PortInterface](#page-136-0)s required for communication endpoints in [Ab-](#page-88-3)

The abstract [PortInterface](#page-136-0)s as defined in [\[9,](#page-8-8) Specification of Abstract Platform]

• *commands* as an abstracted form of AP methods and CP client/server operations

• *indications* as an abstracted form of AP events or fields and CP sender/receiver

• *attributes* as an abstracted form of AP fields and collected CP client/server oper-

• all using abstracted data types outlining the demand for future concrete AP and

and may be seen as a preparation step towards the development of AP or CP Software

This activity is optional and will not show up in a [bottom-up approach](#page-11-5).c*[\(RS\\_-](#page-13-4)*

<span id="page-20-2"></span>**[TR\_AMETH\_00201]**{DRAFT} **Develop a Function Architecture** dAn engineer, e.g. an E/E system architect, may evaluate features and requirements necessary for a specific E/E vehicle project in order to form an appropriate [Function Architecture](#page-88-2)

The [Function Architecture](#page-88-2) consists of a number of vehicle functions with their

In an analysis step, a vehicle function may be detailed into a number of function blocks which later lead to the abstract SWCs in the derived [Abstract Platform Specifi-](#page-88-3)

21 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Note, that function blocks may be realized in software or hardware or as a mix of

tion infrastructure.

[stract Platform Specification](#page-88-3).

ations, sender/receiver data prototypes

– any assignment to platform specific software components types

during the activity [Develop Function Architecture](#page-85-6).

• A function block encapsulates a specific functionality.

interfaces and the corresponding connections.

Please be aware that this is independent of – any assignment to a specific network binding,

*[METH\\_00201,](#page-13-4) [RS\\_METH\\_00032\)](#page-12-7)*

<span id="page-20-0"></span>**2.1.1 Overall System View**

[tecture](#page-89-4).

data prototypes

CP data types.

specify

entities.

[cation](#page-88-3):

both.

**abstract SWC 4**

**classic SWC 4**

• A composition of function blocks represents the functionality that is needed to

**Function Architecture**

**Abstract Platform Specification**

**Derive Abstract Platform Specification from Function Architecture**

**abstract SWC 3**

> **classic SWC 3**

> > **signal-based communication**

**Vehicle Function C**

> **Function Block C.2**

**Function Block C.1**

**abstract SWC 2**

**classic SWC 2**

**Figure 2.3: From the [Function Architecture](#page-88-2) to a [Vehicle Software Architec-](#page-89-3)**

<span id="page-21-0"></span>**[TR\_AMETH\_00202]**{DRAFT} **Develop a Vehicle Software Architecture** dAn engineer, e.g. a software architect, could take the [Function Architecture](#page-88-2) and/or a [Abstract Platform Specification](#page-88-3) as input to derive a corresponding [Ve](#page-89-3)[hicle Software Architecture](#page-89-3) while executing the activity [Develop Vehicle](#page-86-3)

The [Vehicle Software Architecture](#page-89-3) provides a dedicated view of all AUTOSAR software entities and their communication relations within the E/E vehicle

22 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• AUTOSAR software components of the Adaptive Platform (AP SWCs),

• AUTOSAR software components of the Classic Platform (CP SWCs),

**Vehicle Software Architecture (AUTOSAR only)**

**Derive Vehicle Software Architecture from Abstract Platform Specification**

**translation**

**abstract SWC 6**

**Function Block B.1**

**adaptive SWC 6**

<span id="page-21-1"></span>**communication signal / service** 

**Vehicle Function B**

> **Function Block B.2**

This activity is optional and will not show up in a [bottom-up approach](#page-11-5).c*[\(RS\\_-](#page-12-7)*

execute a particular vehicle function.

*[METH\\_00032\)](#page-12-7)*

**Function Block A.1**

**Vehicle Function A**

> **Function Block A.2**

**abstract SWC 1**

**adaptive SWC 1**

**[ture](#page-89-3)**

system, with

**abstract SWC 5**

**adaptive SWC 5**

[Software Architecture](#page-86-3).

**service-oriented** 

AUTOSAR AP R22-11

**Vehicle Function D**

> **Function Block D.2**

**Function Block D.1**

> **abstract SWC 7**

Non-AUTOSAR

**non-AUTOSAR SWC 7 external communication**

• AUTOSAR software compositions with arbitrary combinations of AP and/or CP

∗ adaptive (i.e. service oriented) communication between AP SWCs

∗ service oriented communication between AP and CP SWCs via SOME/IP

∗ communication between AP and CP SWCs via signal/service translation

**–** with external software entities (e.g. non-AUTOSAR SWCs not covered by

∗ classic (i.e. signal based) communication between CP SWCs

This activity is optional and will not show up in a [bottom-up approach](#page-11-5).c*[\(RS\\_-](#page-12-7)*

Please be aware that SWCs allocated to different ECUs may exchange data through the

The communication end points of SWCs are Ports typed by a particular [PortInter](#page-136-0)[face](#page-136-0) definition. In case of the Adaptive Platform, interfaces are expressed as [Service](#page-112-2)

<span id="page-22-1"></span>**[TR\_AMETH\_00203]**{DRAFT} **Derive Sub-Systems** dA sub-system is a reduced part of the overall technical system and emphasizes on relevant aspects of it. Feasible use

[Interfaces](#page-112-2) tailored for the individual service oriented communication use cases.

• derive a pure AUTOSAR Classic Platform sub-system as VFB view

• derive a view on a mixed Adaptive/Classic Platform sub-system.

• functional aspects, e.g. scoping of sub-system by vehicle functions

• logistics, e.g. scoping of sub-system by intended sub-contracting

at an AUTOSAR Adaptive Platform stack either at an AUTOSAR Classic Platform stack.

• technology aspects, e.g. scoping of sub-system by AUTOSAR platform

<span id="page-22-2"></span><sup>2</sup>Figure [2.3](#page-21-1) From the [Function Architecture](#page-88-2) to a [Vehicle Software Architecture](#page-21-1) shows that a vehicle function may be implemented by one or more software components targeting either

23 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• derive a pure AUTOSAR Adaptive Platform sub-system

Motivations for the decomposition into sub-systems are

• the communication between software components

[Vehicle Software Architecture](#page-89-3)).

**–** local to [Vehicle Software Architecture](#page-89-3) with

SWCs,

*[METH\\_00032\)](#page-12-7)*

cases are

[2](#page-22-2)

communication infrastructure.

<span id="page-22-0"></span>**2.1.2 Derive Sub-Systems**

[3](#page-23-0)

**classic SWC 3**

**classic SWC 3**

Any sub-system may interact with other sub-systems: in such cases software components allocated to different sub-systems communicate. To support this the subsystem shall include [PortInterface](#page-136-0) definitions at least for the AUTOSAR Adaptive and Classic Platform software component ports interfacing to other sub-systems.

**Vehicle Software Architecture**

**signal / service translation**

**Extract sub-system as AP/CP Mixed View**

**AP/CP Mixed View**

<span id="page-23-1"></span>**Figure 2.4: Extract sub-systems from [Vehicle Software Architecture](#page-89-3)**

The overall [Vehicle Software Architecture](#page-89-3) covers a whole System considering all AUTOSAR software entities of a vehicle. The next steps in a [top-down ap](#page-11-4)[proach](#page-11-4) are related to the decomposition into sub-systems - eventually with arbitrary intermediate levels - until platform specific sub-systems (see [\[TR\\_AMETH\\_00203\]](#page-22-1)) are

• A mixed AP and CP sub-system will be handled like [Vehicle Software Ar](#page-89-3)[chitecture](#page-89-3) with limited scope (covering only parts of the AUTOSAR software

• A CP sub-system extracted from [Vehicle Software Architecture](#page-89-3) covers CP software of arbitrary CP ECU-Instances in a vehicle. This CP system will be handled as per CP Methodology with the step by step decomposition into System Extract for multiple ECUs, System Extract for a single ECU and ECU Extract.

<span id="page-23-0"></span><sup>3</sup>Figure [2.4](#page-23-1) Extract sub-systems from [Vehicle Software Architecture](#page-23-1) shows three possible

24 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

views on sub-systems derived from the [Vehicle Software Architecture](#page-89-3).

**classic SWC 2**

> **classic SWC 2**

This activity is optional.c*[\(RS\\_METH\\_00078,](#page-13-5) [RS\\_METH\\_00079\)](#page-13-6)*

**adaptive SWC 6**

**adaptive SWC 6**

**adaptive SWC 1**

**AP View**

reached.

in a vehicle).

**adaptive SWC 1**

**adaptive SWC 5**

> **service-oriented communication**

**adaptive SWC 5**

**Extract sub-system as AP View**

AUTOSAR AP R22-11

**classic SWC 4**

> **external communication**

**classic SWC 4**

**CP VFB View**

**signal-based communication**

**Extract sub-system as CP VFB View**

**CP VFB View**

**classic SWC 4**

> **classic SWC 4**

**classic SWC 3**

**optional CP Software Clusters**

**classic SW Cluster 4**

**classic SWC 3**

**classic SW Cluster 3**

**classic SWC 2**

• A AP sub-system extracted from [Vehicle Software Architecture](#page-89-3) covers AP software of arbitrary AP [Machine](#page-135-2)s in a vehicle. This AP System will be handled as per AP Methodology with the decomposition into Machine (Design) Ex-

• At least the communication endpoints of extracted sub-systems need (outlined but technology specific) [PortInterface](#page-136-0) descriptions (as concretion of the ab-

Figure [2.4](#page-23-1) outlines the derivation of sub-systems from [Vehicle Software Archi-](#page-89-3)

Please be aware that [Vehicle Software Architecture](#page-89-3) is required only in a

In a [bottom-up approach](#page-11-5) the [Vehicle Software Architecture](#page-89-3) is clearly optional but may be aggregated from the individually created CP and/or AP sub-systems.

> **classic SWC 2**

**Map to adaptive software cluster Optionally map to classic software cluster**

<span id="page-24-0"></span>**Figure 2.5: Specify software clusters for sub-systems**

The adaptive and classic SWCs identified in [Vehicle Software Architecture](#page-89-3) need to be deployed on ECUs identified in [Vehicle Hardware Architecture](#page-89-4):

25 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**–** This is mandatory in AP only: here SWCs are integrated to an executable that

**–** For CP software clusters allow a grouping of SWCs to be deployed together

• Figure [2.5](#page-24-0) outlines the grouping of SWCs into software clusters.

**AP/CP Mixed View**

tract down to Software Cluster Extract.

[tecture](#page-89-3).

**AP View**

**adaptive SWC 5**

**AP Software Clusters**

**adaptive SW Cluster 2 adaptive executable 2**

can be deployed to a specific [Machine](#page-135-2).

to a specific ECU-Instance.

**adaptive SWC 6**

**adaptive SWC 1**

**adaptive SWC 1**

**adaptive SW Cluster 1 adaptive executable 1**

**adaptive SWC 5**

stract [PortInterface](#page-136-0)s from [\[TR\\_AMETH\\_00001\]](#page-20-1)).

[top-down approach](#page-11-4) at [Define High Level Architecture](#page-85-5).

**adaptive SWC 6**

**optional CP Software Clusters**

• Finally we can map the software clusters to HW entities.

**adaptive SW Cluster 2 adaptive executable 2**

**adaptive SWC 6**

[Vehicle Hardware Architecture](#page-89-4).

**AP Software Clusters**

**Machine 1**

a vehicle. This hardware topology consists of

either a specific CP ECU-Instance

or a specific combination of these.

or a specific AP [Machine](#page-135-2)

**adaptive SW Cluster 1 adaptive executable 1**

**Instances or [Machine](#page-135-2)s**

**adaptive SWC 5**

**adaptive SWC 1**

Figure [2.6](#page-25-0) outlines the allocation of software clusters from [Vehicle Software](#page-89-3) [Architecture](#page-89-3) to HW entities for AP ([Machine](#page-135-2)s) and CP (ECU-Instances) from

**Vehicle Hardware Architecture**

<span id="page-25-0"></span>**Figure 2.6: Map software entities from [Vehicle Software Architecture](#page-89-3) to ECU-**

The overall [Vehicle Hardware Architecture](#page-89-4) (as outlined in figure [2.7\)](#page-26-0) covers the topology of all ECUs along with the interconnecting communication infrastructure in

• Connectors between nodes representing the communication possibilities.

cation technologies like CAN or Ethernet for CP and SOME/IP for AP.

This allows to take part in the communication clusters of the required communi-

• Connectors for over-the-air communication (e.g. for vehicle-to-vehicle communi-

26 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Nodes representing physical or virtual ECU-HW items that host

cation use cases or software update over-the-air use cases).

**Map adaptive software clusters to Machines Map classic software coponents/clusters to ECU Instances**

**classic SW Cluster 3**

ECU-HW 1 ECU-HW 2

**ECU-Instance 1**

**classic SWC 2**

AUTOSAR AP R22-11

**classic SW Cluster 4**

**ECU-Instance 2**

**classic SWC 4**

**classic SWC 3**

ECU-HW 3

**Machine 2**

**Ethernet VLAN for communication via signal / service translation**

**Vehicle Hardware Architecture**

**ECU-Instance 2**

**Figure 2.7: Specify the overall [Vehicle Hardware Architecture](#page-89-4)**

27 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ECU-HW 1 ECU-HW 2

<span id="page-26-0"></span>**CAN for signal based communication**

**ECU-Instance 1**

**Machine 1**

**Ethernet VLAN** 

**for service oriented communication**

AUTOSAR AP R22-11

**Machine 3**

> **over the air**

«Deliverable» High Level Architecture

«Deliverable» SW Cluster Design Description

«output»

«output» «inoutput»

product»

«inoutput»

«related work «contributes»

«TaskDefinition» Identify Software Cluster

«input»

Figure [2.8](#page-27-1) gives an overview of the tasks and work products in scope of [System De](#page-92-3)[sign](#page-92-3). Please find the detailed definitions of these tasks and work products in [Adaptive](#page-85-0)

Main inputs are [Vehicle Software Architecture](#page-89-3) and [Vehicle Hardware](#page-89-4) [Architecture](#page-89-4) from [High Level Architecture](#page-87-3), see also chapter [2.1.2.](#page-22-0) The [System Design](#page-92-3) represents a – preferably platform specific – sub-system derived

> «Deliverable» Service Interface Description

«TaskDefinition» Define Signal to Service Translation

«input»

«Artifact» Signal to Service Translation Description

<span id="page-27-0"></span>**2.2 System Design**

System Design

«TaskDefinition» Define Global Time

«Artifact» Global Time Description

«contributes»

«Deliverable» Service Instance Description

 

«output»

<span id="page-27-2"></span>The [System Design](#page-92-3) consists of

tion needs. This includes:

[Software Cluster Design.](#page-59-0)

--

[Methodology Library](#page-85-0) (see chapter [3.2\)](#page-89-2).

from [High Level Architecture](#page-87-3).



-

-

«output»

«TaskDefinition» Define Network Management

«Artifact» Network Management Description

«contributes»

«Deliverable» System Design

> <span id="page-27-1"></span>«TaskDefinition» Define Machine Design

**Figure 2.8: System Design**

1. [System Topology Description](#page-93-2) as outcome of task [Define System](#page-91-2) [Topology](#page-91-2) with the intention to refine the [Vehicle Software Architecture](#page-89-3) and to define sub-systems with the required functionalities and their communica-

28 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Specify groups for distributed but coherent functionality. These function groups will be detailed as [SW Cluster Design Description](#page-116-3)s during

«contributes»

AUTOSAR AP R22-11

«TaskDefinition» Define System Topology

«input»

«Artifact» System Topology Description

> «Deliverable» Machine Design

«extends»

, the instantiation of service

In AP the [Function Group Description](#page-93-3) defines a set of cohesive executable instances (aka application processes) likely having run-time interde-

• Specify the network connectivity for the communication clusters of the required communication technologies like CAN or Ethernet for CP and

For Ethernet (and of course also SOME/IP) the [Network Endpoint](#page-94-1) [Description](#page-94-1) defines the network addresses (as Internet Protocol version 4 or version 6 address and/or Media-Access-Control (MAC) multicast address) for the individual communication connectors of ECUs (or to be more precise of the CP-ECU-Instances and AP-[Machine](#page-135-2)s) taking part in a com-

• Specify the network of services as [Service Topology Description](#page-94-2). This includes the specification of service interfaces (see chapter [2.3\)](#page-36-0), the

providers, the allocation of service instances to the CP-ECU-Instances and AP-[Machine](#page-135-2)s and finally also the allocation of service instances to network

Optionally also the instantiation of service consumers and the connectivity between service providers and consumers via provided and required service

Please be aware that this is abstracted from the actual functionality of service providers and consumers but constrains the technology binding of their

<span id="page-28-3"></span>2. Some initial [SW Cluster Design Description](#page-116-3) as outcome of task [Iden](#page-90-4)[tify Software Cluster](#page-90-4) with the intention to define the major building blocks in the sub-system software architecture. See chapter [2.9](#page-59-0) [Software Cluster De-](#page-59-0)

We shall/may group software components into software clusters with the intention to deploy the software clusters on an ECU. For CP this is an optional grouping to facilitate the mapping of SWCs to ECU-Instances. For AP this is a mandatory grouping of SWCs taking part in the build of executables to be deployed on a

See also chapter Software Distribution in [\[6,](#page-8-5) Manifest Specification] and chapter

<span id="page-28-0"></span><sup>4</sup>A physical channel is the transmission medium that is used to send and receive information between communicating ECUs. This element represents a physical connection (in case of CAN, FlexRay, LIN) or

<span id="page-28-1"></span><sup>5</sup>Services are based on technology independent interfaces but require technology specific IDs to be used in service oriented communication. Therefore service (instances) need to be explicitly specified

<span id="page-28-2"></span><sup>6</sup>The demand for service providers and consumers and their connectivity is visible as ports and

29 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[sign](#page-59-0) for the actual elaboration of [SW Cluster Design Description](#page-116-3).

pendencies.

SOME/IP for AP.

munication cluster.

instances may be specified.

Software Cluster in [\[10,](#page-8-9) System Template] .

with a technology binding for SOME/IP or DDS etc..

connectors in [Abstract Platform Specification](#page-88-3)

a logical connection (VLAN in case of Ethernet) between communicating devices.

endpoints.

implementation.

specific [Machine](#page-135-2).

[4](#page-28-0)

definition of technology specific services [5](#page-28-1) [6](#page-28-2)

<span id="page-29-2"></span>3. [Global Time Description](#page-92-4) as outcome of task [Define Global Time](#page-90-5) with the intention to take part in the vehicle-wide time synchronization of ECUs. [7](#page-29-0)

[chine](#page-135-2)s need to synchronize to the same time bases.

the communication infrastructure.

Ethernet.

Functional Cluster **X**

**[chine](#page-135-2)s**

It may be necessary that several ECUs in a vehicle E/E system need to act in concert while executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected CP-ECU-Instances and AP-[Ma-](#page-135-2)

Please see in the schematic figure [2.9](#page-29-1) [Synchronize functional clusters across](#page-29-1) CP-[ECU-Instance](#page-29-1)s and AP-[Machine](#page-135-2)s how the involved global time functional clusters (labeled **X** in diagram) may exchange synchronization messages through

[Global Time Description](#page-92-4) for AP describes how the [Machine](#page-135-2)s in scope take part in the Global Time Synchronization of a vehicle. This happens via Ethernet. For CP the Global Time Synchronization may happen via CAN or

See also chapter Time Synchronization Deployment in [\[6,](#page-8-5) Manifest Specification]

**Synchronize Functional Clusters for a specific purpose**

BSW Module **X**

Ethernet VLAN for sync. X

**Figure 2.9: Synchronize functional clusters across CP-ECU-Instances and AP-[Ma-](#page-135-2)**

<span id="page-29-3"></span>4. [Network Management Description](#page-93-4) as outcome of task [Define Network](#page-90-6) [Management](#page-90-6) with the intention to take part in the vehicle-wide wake-up and sleep

Please see in the schematic figure [2.9](#page-29-1) [Synchronize functional clusters across](#page-29-1) CP-[ECU-Instance](#page-29-1)s and AP-[Machine](#page-135-2)s how the involved network management functional clusters (labeled **X** in diagram) may exchange synchronization mes-

<span id="page-29-0"></span><sup>7</sup>A very trivial example for this requirement is the activation of turn indicators in a car. These are rarely connected to a single ECU (which could take care of synchronously flashing the turn indicators)

30 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**exchange synchronization messages**

and chapter Global Time Synchronization in [\[10,](#page-8-9) System Template].

<span id="page-29-1"></span>ECU-HW 1 ECU-HW 2

behavior of Networks (and network-connectors of ECUs).

sages through the communication infrastructure.

but their synchronized execution is still essential for the vehicle operation.

**Machine 1 ECU-Instance 1 ECU-Instance 2**

BSW Module **X**

AUTOSAR AP R22-11

ECU-HW 3

**Machine 2 Machine 3**

Functional Cluster **X**

**no participation in synchronization**

Typically an OEM provides the network configuration with all configuration settings that are relevant for the network management functional clusters across all con-

[Network Management Description](#page-93-4) for AP describes how the [Machine](#page-135-2)s in

See also TPS\_MANI\_03166 and TPS\_MANI\_03226 and related explanations in [\[6,](#page-8-5) Manifest Specification] and chapter Network Management in [\[10,](#page-8-9) System Tem-

5. [Signal to Service Translation Description](#page-94-3) as outcome of task [De](#page-91-3)[fine Signal to Service Translation](#page-91-3) with the intention to define how SOME/IP serialized communication of AP can be translated into signal based

The above mentioned tasks may be executed - as per demand - in arbitrary order.

Figure [2.10](#page-31-0) shows the tailored task and work product definitions of [System Design](#page-92-3) in a top-down usage scenario targeting at a vehicle wide system description. This may

Define the major building blocks in the sub-system software architecture (see overview in list item [2](#page-28-3) on page [29\)](#page-28-3) for software entities and sub-systems identified in [Vehicle Software Architecture](#page-89-3), see also [\[TR\\_AMETH\\_00203\]](#page-22-1).

Define the vehicle-wide time synchronization of ECUs (see overview in list item [3](#page-29-2)

<span id="page-30-1"></span><sup>8</sup>AUTOSAR Adaptive Network Management (NM) is based on periodic NM messages between nodes in the network. The reception of NM messages indicates that the sender of this message wants to keep a partial network awake. If any node is ready to go to sleep mode, it stops sending NM messages, but as long as NM messages from other nodes are received, it postpones the transition to sleep mode.

31 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

nected CP-ECU-Instances and AP-[Machine](#page-135-2)s in a vehicle.

See chapter [2.2.3](#page-33-0) [Signal to Service Translation](#page-33-0) for details.

communication of CP and vice versa.

<span id="page-30-0"></span>**2.2.1 System Design Usage Scenario (top-down)**

• [Define \(complete\) System Topology](#page-91-2) with

– [Define Function Groups](#page-91-2) – [Define Network Endpoints](#page-91-2) – [Define Service Topology](#page-91-2)

– [Decompose System into Sub-Systems](#page-91-2)

(see overview in list item [1](#page-27-2) on page [28\)](#page-27-2)

• [Define system-wide Global Time:](#page-90-5)

on page [30\)](#page-29-2) .

• [Identify Software Clusters for function groups:](#page-90-4)

start from scratch or from some base line system description.

plate].

Elements are:

scope take part in the overall network management in a vehicle. [8](#page-30-1)

**Network Management Description**

**Define systemwide Network Management**

This enables the synchronization of the global time functional clusters across all

Define the vehicle-wide wake-up and sleep behavior of Networks (see overview

This enables the network management functional clusters across all connected CP-ECU-Instances and AP-[Machine](#page-135-2)s to control the network-connectors as per

**Develop System Design (top-down approach)**

**Define systemwide Global Time**

**System Design**

<span id="page-31-0"></span>**Figure 2.10: How to elaborate System Design (top-down approach)**

The top-down approach leads to the following work products tailored for System-

as outcome of [Define \(complete\) System Topology](#page-91-2) considering sub-systems, function groups, network endpoints and the service topology as per current sys-

as outcome of [Identify Software Clusters for function groups](#page-90-4) identifying and describing the software clusters implementing the function groups as per current

32 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Global Time Description**

connected CP-ECU-Instances and AP-[Machine](#page-135-2)s to same time bases.

• [Define system-wide Network Management:](#page-90-6)

expected wake-up and sleep behavior.

in list item [4](#page-29-3) on page [30\)](#page-29-3).

**System Topology Description**

• [System Topology Description](#page-93-2)

as outcome of [Define system-wide Global Time](#page-90-5)

as outcome of [Define system-wide Network Management](#page-90-6)

• [Network Management Description](#page-93-4)

• [SW Cluster Design Description](#page-116-3)s

• [Global Time Description](#page-92-4)

tem design scope.

system design scope.

**Define (complete) System Topology** • Decompose System into Sub-Systems

• Define Function Groups • Define Network Endpoints • Define Service Topology

**Start activities in arbitrary order**

scope:

AUTOSAR AP R22-11

**Software Cluster Design Description**

**Identify Software Clusters for function groups**

**System Topology Contribution**

**Define the System Topology Contribution for a Machine**

• Define the Sub-System for a Machine • Contribute Function Groups for a Machine • Contribute Network Endpoints for a Machine • Contribute the Service Topology for a Machine

**Network Connector Description**

<span id="page-32-0"></span>**2.2.2 System Design Usage Scenario (bottom-up)**

[work Endpoints for a Machine](#page-93-2)

**Software Cluster Description**

• [Software Cluster Descriptions](#page-116-3)

scope:

scope.

**Outline the Sub-System in scope of a specific Machine**

**Start system-design activities from Machine perspective**

[2.7.1](#page-54-0) [Machine Design Usage Scenario\)](#page-54-0)

• [Define the System Topology Contribution for a Machine](#page-93-2)

• [Outline the Sub-System in scope of a specific Machine](#page-90-4)

**Define the Machine Design Locally**

<span id="page-32-1"></span>**Contribution to System Design**

to identify the [SoftwareCluster](#page-138-0)s in scope.

AP-[Machine](#page-135-2).

Elements are:

Figure [2.11](#page-32-1) shows the tailored task and work product definitions of [System Design](#page-92-3) in a bottom-up usage scenario targeting at a [Contribution to System Design](#page-92-3) for a specific

with the intention to [Define the Sub-System for a Machine](#page-93-2) and [Contribute Net-](#page-93-2)

eventually in combination with [Define the Machine Design Locally](#page-107-4) (see chapter

**Develop System Design (bottom-up approach)**

**Figure 2.11: How to elaborate System Design (bottom-up approach)**

The bottom-up approach leads to the following work products tailored for [Machine](#page-135-2)-

33 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

as outcome of [Outline the Sub-System in scope of a specific Machine](#page-90-4) identifying the software clusters implementing the function groups as per current machine

Develop Machine Design

AUTOSAR AP R22-11

**Service Discovery Description**

as outcome of [Define the System Topology Contribution for a Machine](#page-93-2) considering function groups, network endpoints and the service topology as per current

Figure [2.12](#page-33-1) [Signal to Service Translation](#page-33-1) outlines the activity of designing the service oriented communication between Classic and Adaptive Platform software entities, if (and only if) the CP side does not directly and completely fulfill the SOME/IP message

Service Interface Design Software Cluster Design

**Service Interface** 

**System Design**

**Develop System Design (Signal to Service Translation)**

• Map events • Map methods • Map fields

<span id="page-33-1"></span>**Figure 2.12: Signal to Service Translation**

• The background of this activity is the request to enable service oriented communication between applications of a Classic Platform (CP) ECU-Instance and

• If CP communicates as per SOME/IP no signal to service translation is necessary.

**–** CP communicates directly via Ethernet and fulfills the SOME/IP message

**–** a Gateway does the necessary translation (e.g. from CAN) to the SOME/IP

34 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

those of an Adaptive Platform (AP) [Machine](#page-135-2) via SOME/IP.

**Define Service Instance**

**Define Signal to Service Translation**

• Map SOME/IP messages

**Signal to Service Translation Description**

• [System Topology Contribution](#page-93-2)

<span id="page-33-0"></span>**2.2.3 Signal to Service Translation**

**Define Service Interface Description**

machine scope.

format.

for

**Map AP and CP interface elements in their definition and in their instantiation**

This is the case if

format.

message format.

**Classic Platform Interfaces** 

• Sender/Receiver • Client/Server • Trigger

Remarks:

AUTOSAR AP R22-11

**Service Instance Description**

**Classic Platform Communication Matrix**

• Otherwise a signal to service translation as per [\[TR\\_AMETH\\_00207\]](#page-34-1),

**–** Unfortunately CP does not support service interfaces. Thus, the equivalent to an AP service interface may be composed of different types of CP [Port-](#page-136-0)[Interface](#page-136-0)s like Sender/Receiver, Client/Server or Trigger interfaces.

**–** A signal to service translation specification needs to cover the mapping of AP and CP interface elements as well as the mapping of data instances (i.e.

SOME/IP messages from AP service instances and CP signals).

<span id="page-34-1"></span>**[TR\_AMETH\_00207]**{DRAFT} **Design communication between Classic Platform (CP) ECU-Instances and Adaptive Platform (AP) [Machine](#page-135-2)s** d[Adaptive Soft](#page-11-1)[ware](#page-11-1) communicates in a service oriented manner. However, a typical vehicle will be equipped with ECU-HW that hosts CP ECU-Instances and AP [Machine](#page-135-2)s in any com-

Thus, it is very likely that ECU-Instances and [Machine](#page-135-2)s need to communicate:

• If the ECU-Instance implements SOME/IP the service oriented communication

**–** This works directly if both sides implement compatible SOME/IP messages

**–** In case of incompatible SOME/IP messages a Gateway is required to

**–** Both sides use different [PortInterface](#page-136-0) types, the artifact [Signal to](#page-94-3) [Service Translation Description](#page-94-3) documents this communication

**–** The context includes a PDU or Ethernet-socket on CP side and a [Service](#page-127-2)

<span id="page-34-0"></span>**[TR\_AMETH\_00208]**{DRAFT} **Design Signal to Service translation between**

In order to describe the communication between AP and CP even in use cases where the CP side does not fully comply to SOME/IP, the activity [Define Signal to Ser](#page-91-3)[vice Translation](#page-91-3) describes the mapping of the elements of one or more CP [Port-](#page-136-0)[Interface](#page-136-0)s to the elements of a single AP [Service Interface](#page-112-2) in scope of an individual

35 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**AUTOSAR Classic Platform (CP) and Adaptive Platform (AP)** d

• If the ECU-Instance communicates in a signal based way (e.g. via CAN or Ethernet in a non-SOME/IP use case) a [Signal to Service Translation](#page-94-3)

bination.

with [Machine](#page-135-2)s can be achieved.

achieve compatibility on bus level

on bus level.

[Description](#page-94-3) is needed.

[Instance](#page-127-2) on AP side.

scenario.

c*[\(RS\\_METH\\_00202\)](#page-13-7)*

[Service Instance:](#page-127-2)

[\[TR\\_AMETH\\_00208\]](#page-34-0) and [\[TR\\_AMETH\\_00210\]](#page-35-0) has to do the job:

**–** map a CP Client/Server Operation to a method of the Service Interface.

**–** map a CP Trigger to a "Fire and Forget" method of the Service Interface.

**–** map a CP Sender/Receiver Data Prototype to an event of the Service Inter-

**–** map CP Client/Server Operations to field-getter/setter methods of the Ser-

**–** map a CP Sender/Receiver Data Prototype to a field-notifier of the Service

**–** consider the service instance ID as context in service discovery

The resulting artifact [Signal to Service Translation Description](#page-94-3) may be

<span id="page-35-0"></span>**[TR\_AMETH\_00210]**{DRAFT} **Map signals to services** dFor a [Signal to Ser](#page-94-3)[vice Translation Description](#page-94-3) all [Service Interface](#page-112-2) elements of a [Service](#page-118-2) [Instance Description](#page-118-2) are mapped to the corresponding items of a signal-based

• for the concrete instance context see TPS\_MANI\_03000 in [\[6,](#page-8-5) Manifest Specifi-

36 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

used to generate translation code.c*[\(RS\\_METH\\_00200,](#page-13-8) [RS\\_METH\\_00202\)](#page-13-7)*

• for methods see TPS\_MANI\_03125 in [\[6,](#page-8-5) Manifest Specification]

• for events see TPS\_MANI\_03124 in [\[6,](#page-8-5) Manifest Specification]

• for fields see TPS\_MANI\_03126 in [\[6,](#page-8-5) Manifest Specification]

• map AP SOME/IP message(s) as per service instance:

**–** map event messages to ISignal triggerings

communication protocol like CAN or FlexRay.

c*[\(RS\\_METH\\_00200,](#page-13-8) [RS\\_METH\\_00202\)](#page-13-7)*

**–** map method messages to ISignal triggerings

• map AP method(s):

• map AP event(s):

face.

• map AP field(s):

vice Interface

Interface.

cation]

<span id="page-36-0"></span>**2.3 Service Interface Design**

 

-

«TaskDefinition» Aggregate Service Interfaces for reducing the bus load

> «TaskDefinition» Define provided and required service instances

Service Interface Design

 

«Artifact» Service Interface Mapping

The resulting work products are

[terface](#page-111-4)

code.c*[\(RS\\_METH\\_00201\)](#page-13-4)*

--

Figure [2.13](#page-36-3) gives an overview of the tasks and work products in scope of [Service](#page-112-2) [Interface \(Design\) Description.](#page-112-2) Please find the detailed definitions of these tasks and

> «TaskDefinition» Define Service Interface

«Deliverable» Service Interface Description

**Figure 2.13: Service Interface Design**

• [Service Interface Description](#page-112-2) as outcome of [Define Service In-](#page-111-4)

• [Datatypes for the Adaptive Platform](#page-111-5) as outcome of [Define](#page-111-6)

<span id="page-36-1"></span>**[TR\_AMETH\_00008]**{DRAFT} **Develop Service Interfaces for Adaptive Software** dAll service interfaces used in [Adaptive Software](#page-11-1) need to be defined as [Service](#page-112-2)

They are the basis for the header file generation. Therefore, it is also possible to define name spaces within a service interface, which has a direct influence on the generated

<span id="page-36-2"></span>**[TR\_AMETH\_00009]**{DRAFT} **Aggregating service interfaces for reducing the bus load** dOptionally, service interfaces can be aggregated to more coarse-grained service interfaces by defining a [Service Interface Mapping](#page-112-3) or a service interface ele[m](#page-112-2)ent mapping respectively. This results in an update of the [Service Interface](#page-112-2)

37 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[gregate Service Interfaces for reducing the bus load](#page-110-4)

eventually enhanced by [Service Interface Mapping](#page-112-3) as outcome of [Ag-](#page-110-4)

«output» «inoutput» «input» «inoutput»

«input»

<span id="page-36-3"></span>«TaskDefinition» Define Signal to Service Translation

«input»

work products in [Adaptive Methodology Library](#page-85-0) (see chapter [3.8\)](#page-110-1).

«inoutput»

«extends»

[Datatypes for the Adaptive Platform](#page-111-6)

[Interface Description](#page-112-2) with event, method and field details.

-

AUTOSAR AP R22-11

«TaskDefinition» Define Datatypes for the Adaptive Platform

> «TaskDefinition» Define Interaction with Applications

«Deliverable» Datatypes for the Adaptive Platform

[Description](#page-112-2). The newly defined coarse-grained service interfaces are then used for

<span id="page-37-1"></span>**[TR\_AMETH\_00007]**{DRAFT} **Definition of data types for the Adaptive Platform** [d](#page-111-5) [Datatypes for the Adaptive Platform](#page-111-5) can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform.

However, in order to cope with the C++ programming language [Datatypes for the](#page-111-5) [Adaptive Platform](#page-111-5) include C++ implementation data types (supporting vectors,

For more information on data types as specified for the Classic Platform and the extensions for the Adaptive Platform, see [\[6,](#page-8-5) Manifest Specification] and [\[11,](#page-8-10) Software

Figure [2.14](#page-38-0) shows the usage scenario of how to obtain [Service Interface De-](#page-112-2)

**–** this may be done in the context of system and/or application design activities

**–** this may be done in the context of system and/or application design activities

38 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• either in create/change use cases based on the tailored tasks:

**–** [Define \(or re-use\) Datatypes for a Service Interface](#page-111-6)

**–** [\(Define or\) re-use Datatypes for a Service Interface](#page-111-6)

• either in re-use use cases based on the tailored tasks:

**–** [Service Interface Description](#page-112-2)

**–** [Data Type Descriptions for Service Interfaces](#page-111-5)

the network-based communication.c*[\(RS\\_METH\\_00201\)](#page-13-4)*

strings, maps etc.).c*[\(RS\\_METH\\_00201\)](#page-13-4)*

<span id="page-37-0"></span>**2.3.1 Service Interface Design Usage Scenario**

**–** [Define \(or re-use\) Service Interface](#page-111-4)

in top-down approach

**–** [Re-use Service Interface](#page-111-4)

in bottom-up approach

• resulting in tailored work products

Component Template].

[scription](#page-112-2)s

Develop System Design

**System Topology Contribution**

**Data Type Descriptions for Service Interfaces**

**Service Interface Design**

**Figure 2.14: How to elaborate Service Interface Design**

39 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Service Interface Description**

**Component**

Application Design

**SW Component Design Define re-usable SW** 

**Re-use Service Interface**

<span id="page-38-0"></span>**Define Service Interface**

AUTOSAR AP R22-11

**Define System Topology Contribution** • Define/contribute Service Topology

**Service interface design may be done independently or as support of application / system design**

**Define or re-use Datatypes for a Service Interface**

«Deliverable» Functional Cluster Interface Description

«input»

<span id="page-39-0"></span>**2.4 Application Design**

Application Design

 !"# \$ %"& '(\$

 

«TaskDefinition» Define Process Design

«Deliverable» Process Design Description

)\*\$# !&+" %,\*-,\$

[sign](#page-96-2).

Dependencies are:

«input»

--

[Adaptive Methodology Library](#page-85-0) (see chapter [3.3\)](#page-95-0).

-

«TaskDefinition» Define Executable with enclosed SW Composition

> «Deliverable» Application Design Description

«contributes»

«Deliverable» Service Interface Description

> «Artifact» SW Component Design

«TaskDefinition» Develop Adaptive Software

The resulting [Application Design Description](#page-97-3) consists of

(application-level or platform-level) [PortInterface](#page-136-0)s.

**–** all addressed [SW Component Design](#page-99-2)s are available.

«contributes»

<span id="page-39-1"></span>«input»

**Figure 2.15: Application Design**

• [SW Component Design](#page-99-2) as outcome of task [Define SW Component De-](#page-96-2)

• [Executable Description](#page-99-3) including a [SW Composition Description](#page-100-3) as outcome of task [Define Executable with enclosed SW Composition](#page-95-4).

40 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The [SW Component Design](#page-99-2) defines – among other aspects not to be detailed here – interaction endpoints in terms of SWC Ports instantiating specific



-

«Artifact» Executable Description

«output» «input»

«output»

«contributes»

Figure [2.15](#page-39-1) gives an overview of the tasks and work products in scope of [Applica](#page-97-3)[tion Design.](#page-97-3) Please find the detailed definitions of these tasks and work products in

> «Artifact» SW Composition Description

«TaskDefinition» Define SW Component Design

«output»

«input»

«output» «contributes»

AUTOSAR AP R22-11

«TaskDefinition» Define Interaction with Applications

> «Artifact» SW Interaction Description

«output»

«input»

«input»

«contributes»

«input»

«input»

«TaskDefinition» Define Interaction with Functional Clusters

• [Process Design Description](#page-98-2) as outcome of task [Define Process De](#page-97-4)[sign](#page-97-4) with the intention to define a design time proxy for the actual OS process

• [SW Interaction Description](#page-100-4) with the at design-time known (and integration relevant) interaction configuration for the SWC Port instances existing in an

**–** application-level interactions as outcome of task [Define Interaction](#page-95-5)

**–** platform-level interactions as outcome of task [Define Interaction](#page-96-3)

For diagnostics this may include/anticipate the [Diagnostic Design](#page-48-0) related [SW](#page-107-5) [to Diagnostics Interaction Description](#page-107-5) contributions (see also

**–** [Process Design Description](#page-98-2) and related [Executable Descrip-](#page-99-3)

**–** [SW Component Design](#page-99-2)s include the application-level and platform-level

[tion](#page-99-3) with [SW Composition Description](#page-100-3) are available.

The above mentioned tasks have inter-dependencies and may be executed - as per

Figure [2.16](#page-41-4) gives an overview of the AUTOSAR Adaptive Platform software layers. We distinct between application-level and platform-level software. Please be aware that the activities defined in this chapter to describe the [Application Design](#page-97-3) may also apply to platform-level software, especially if platform-level software supports the Port /

41 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Ports to be configured as interaction endpoints.

instantiating (i.e. starting) a specific executable.

**–** [Executable Description](#page-99-3) is available.

Dependencies are:

Dependencies are:

demand - in a suitable order.

[PortInterface](#page-136-0) concept.

executable instance. Containing

[with Applications](#page-95-5).

[with Functional Clusters](#page-96-3).

Figure [2.20](#page-48-1) [Diagnostic Design\)](#page-48-1).

<span id="page-41-4"></span>**Figure 2.16: AP Software Layers**

<span id="page-41-2"></span>**[TR\_AMETH\_00010]**{DRAFT} **Application-level Software** dAn [Adaptive Soft-](#page-11-1)

Any application-level [Executable](#page-135-1)s may compose one or more software components.c

<span id="page-41-3"></span>**[TR\_AMETH\_00011] Design of the software components** dBased on the service interfaces, the development of adaptive application software starts with the design of

Any software component design defines its interaction endpoints via required and/or provided Ports instantiating service interfaces (for application-level Ports) and func-

<span id="page-41-1"></span>**[TR\_AMETH\_00035]**{DRAFT} **Platform-level Software** dAn [Adaptive Software](#page-11-1)

A platform-level [Executable](#page-135-1) may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a

Figure [2.17](#page-43-1) shows the usage scenario of how to elaborate the [Application Design,](#page-97-3) targeting at complete executables and their instantiation as [Process Design De-](#page-98-2)

42 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[ware](#page-11-1) of category application-level is a collection of [Executable](#page-135-1)s.

The software components may have an hierarchical structure.

of category platform-level is a collection of [Executable](#page-135-1)s.

<span id="page-41-0"></span>**2.4.1 Application Design Usage Scenario (top-down)**

[scription](#page-98-2) (top-down approach) based on the tailored tasks:

tional cluster interfaces (for platform-level Ports).c*[\(RS\\_METH\\_00202\)](#page-13-7)*

software component model.c*[\(RS\\_METH\\_00207,](#page-14-1) [RS\\_METH\\_00041\)](#page-12-8)*

*[\(RS\\_METH\\_00202\)](#page-13-7)*

the software components.

• [Define Executable with enclosed SW Composition](#page-95-4) with

This includes the specification of SWC interaction endpoints in terms of Ports instantiating specific (application-level or platform-level) [PortIn-](#page-136-0)

Inputs are [Functional Cluster Interface Description](#page-98-3)s and [Service Interface Description](#page-112-2)s, deliverable is a [SW Component](#page-99-2)

This includes the instantiation of SWCs in the dedicated SW composition of

Inputs are [SW Component Descriptions](#page-99-2), deliverable is the [Executable](#page-99-3) [Description](#page-99-3) along with the related [SW Composition Description](#page-100-3)

**–** [Define Process Design](#page-97-4) as design time proxy for the actual OS process

Input is the [Executable Description](#page-99-3), deliverable is a [Process Design.](#page-98-2)

**–** Inputs come from [Application Design,](#page-97-3) deliverable is a [SW Interaction](#page-100-4)

The above mentioned activities have predecessor-dependencies and need to be exe-

43 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Define SW Interaction for the SWC Port instances existing in an executable in-

**–** [Define or re-use SW Components](#page-96-2)

• [Define Executable Run-time Behavior](#page-97-4) with

**–** [Define Interaction with Application SW](#page-95-5)

instantiating (i.e. starting) a specific executable.

**–** [Define Interaction with Functional Clusters](#page-96-3)

[Description](#page-100-4) that extends the [Application Design.](#page-97-3)

[terface](#page-136-0)s.

[Description.](#page-99-2)

**–** [Define Executable](#page-95-4)

an executable.

cuted as per order of the bullet points.

stance, with

**Application Design (top-down approach)**

Service Interface Design

**Service Interface Description**

**Define Executable**

 **Define Executable with enclosed SW Composition**

**SW Composition Description**

<span id="page-43-0"></span>**2.4.2 Application Design Usage Scenario (bottom-up)**

**SW Component Description**

AUTOSAR SW Specification

**Functional Cluster Interface Description**

> **Define or re-use SW Components**

**Define Executable Run-time Behavior**

**Define Process Design**

[Design](#page-97-3) based on the tailored task:

**Application Design**

**Process Design**

<span id="page-43-1"></span>**Figure 2.17: How to elaborate Application Design (top-down approach)**

Figure [2.18](#page-44-0) shows the usage scenario of how to elaborate a [Contribution to Application](#page-97-3)

[Interface Description](#page-112-2)s, deliverable is a [SW Component Description.](#page-99-2)

44 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Inputs are [Functional Cluster Interface Description](#page-98-3)s and [Service](#page-112-2)

• [Define SW Components for re-use](#page-96-2) with [Define re-usable SW Component](#page-96-2)

**Executable Description**

AUTOSAR AP R22-11

**Start application design from executable perspective**

> **Define Interaction with Functional Clusters**

**Define SW Interaction**

**Define Interaction with Application SW**

**SW Interaction Description**

AUTOSAR SW Specification

**Functional Cluster Interface Description**

**Start application design from SW component perspective**

**Application Design (bottom-up approach)**

**Define SW Components for re-use**

**Define re-usable SW Component**

**Figure 2.18: How to elaborate Application Design (bottom-up approach)**

45 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-44-0"></span>**Design SW Component Description**

**Contribution to Application** 

Service Interface Design

**Service Interface Description**

<span id="page-45-0"></span>**2.5 Implementation of Adaptive Software**

several sub-activities like analysis, design, implementation or test.

(see chapter [3.4\)](#page-100-2).

--

details:

[Build Configuration](#page-103-4) beforehand.

Adaptive Software Implementation

 

-

-

«TaskDefinition» Develop Adaptive Software

«Deliverable» Adaptive Software Implementation

«output»

«contributes»

See also chapter [2.3](#page-36-0) [Service Interface Design.](#page-36-0)

 

«Artifact» Adaptive Software Source Code

[terface](#page-136-0)s.

«Artifact» Adaptive Software Object Code

Figure [2.19](#page-45-2) gives an overview of the tasks and work products in scope of applicationlevel and platform-level [Adaptive Software Implementation](#page-101-4). Please find the detailed definitions of these tasks and work products in [Adaptive Methodology Library](#page-85-0)

<span id="page-45-1"></span>**[TR\_AMETH\_00002]**{DRAFT} **Develop Adaptive Software** dThe development of application-level and/or platform-level [Adaptive Software](#page-11-1) can start when the adaptive (service) interfaces have been defined. This software development may include

The most important outcome of this activity are either source-code or object-code artifacts, depending on whether or not the developer knows the [Adaptive Software](#page-103-4)

Finally the adaptive software developer forwards the resulting [Adaptive Software](#page-101-4)

«Artifact» Adaptive Software Build Configuration

«contributes» «output»

«input»

«input»

<span id="page-45-2"></span>«Artifact» Adaptive Software Generated Item

**Figure 2.19: Adaptive Software Implementation**

[Develop Adaptive Software](#page-101-5) and [Adaptive Software Implementation](#page-101-4)

46 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Input to the actual software development are [Adaptive Software Gener](#page-102-3)[ated Item](#page-102-3)s (see [\[TR\\_AMETH\\_00012\]](#page-46-1)). This is necessary for (but not restricted to) service proxies and skeletons implementing COM Ports and related [PortIn-](#page-136-0)

«contributes»

«contributes»

[Implementation](#page-101-4) to an integrator.c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00032\)](#page-12-7)*

AUTOSAR AP R22-11

«Deliverable» Application Design Description

«Deliverable» Service Interface Description

«TaskDefinition» Build SW for target runtime environment

> «Artifact» Adaptive Software Binary

• The actual software development (see [\[TR\\_AMETH\\_00013\]](#page-46-0)) depends on the

**–** Of course the [Adaptive Software Source Code](#page-102-4) needs to be devel-

**–** If the integrator provides the [Adaptive Software Build Configu](#page-103-4)[ration](#page-103-4) (see [\[TR\\_AMETH\\_00014\]](#page-46-2)) [Adaptive Software Object Code](#page-102-5) can be delivered (with no need to expose the [Adaptive Software](#page-102-4)

**–** Else [Adaptive Software Source Code](#page-102-4) is delivered (see

• Please be aware that application-level and platform-level [Adaptive Software](#page-11-1) need a main function and a execution manifest (see also [\[TR\\_AMETH\\_00020\]](#page-47-0)).

<span id="page-46-1"></span>**[TR\_AMETH\_00012]**{DRAFT} **Generation of the header files for service interfaces** dThis step is independent of the design of the software component and its concrete ports: the header files are generated for any number of service interfaces in scope, to

The resulting [Adaptive Software Generated Item](#page-102-3)s include service proxies (for requiring COM Ports) and service skeletons (for providing COM Ports). This includes platform independent header files and optionally also platform specific implementa-

<span id="page-46-0"></span>**[TR\_AMETH\_00013]**{DRAFT} **Implementation and compilation of software components** dThe generated header files are the basis for the implementation of the core functionality of a software component.c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00015,](#page-12-11) [RS\\_-](#page-12-10)*

Two typical use cases for the development exist that depend on the fact if the [Adap](#page-103-4)[tive Software Build Configuration](#page-103-4) is known or not known and therefore if

<span id="page-46-2"></span>**[TR\_AMETH\_00014]**{DRAFT} **Development with knowledge of the [Adaptive](#page-103-4) [Software Build Configuration](#page-103-4)** dIn this approach, the integrator hands over the [Adaptive Software Build Configuration](#page-103-4) to the software developer before-

The software developer can build his software component against this build chain and can deliver object code back to the integrator.c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00077\)](#page-13-9)*

<span id="page-46-3"></span>**[TR\_AMETH\_00015]**{DRAFT} **Development without knowledge of the [Adaptive](#page-103-4) [Software Build Configuration](#page-103-4)** dFor this use case, the application developer is not aware of the [Adaptive Software Build Configuration](#page-103-4) and needs to de-

The integrator then takes care for the compilation of the the software component source

47 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

be used on demand for the development of software components.

source code or object code is delivered by the application developer.

availability of [Adaptive Software Build Configuration](#page-103-4):

oped first.

[Source Code](#page-102-4) itself).

[\[TR\\_AMETH\\_00015\]](#page-46-3)).

tions.c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00066\)](#page-12-10)*

*[METH\\_00066,](#page-12-10) [RS\\_METH\\_00042\)](#page-12-12)*

liver source code to the integrator.

code.c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00077\)](#page-13-9)*

hand.

<span id="page-47-0"></span>**[TR\_AMETH\_00020]**{DRAFT} **Development of platform-level [Adaptive Soft](#page-102-5)[ware Object Code](#page-102-5)** dThe platform modules, which consist of an executable, need to be developed. Similar as application-level software, they are later instantiated in

For each executable the corresponding main function needs to be developed as well.c

48 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

terms of an Execution Manifest and then deployed on the machine.

*[\(RS\\_METH\\_00207,](#page-14-1) [RS\\_METH\\_00041\)](#page-12-8)*

Figure [2.20](#page-48-1) gives an overview of the tasks and work products in scope of Diagnostic Design. Please find the detailed definitions of these tasks and work products in

> «TaskDefinition» Define Interaction with Functional Clusters

<span id="page-48-0"></span>**2.6 Diagnostic Design**

 !""#\$\$ %&\$

Diagnostic Design

 

«TaskDefinition» Define Diagnostic Interface Description

«Artifact» Diagnostic Interface Description

 '( #)&\* +\*\$

diagnostic manager for a specific machine.

--

vehicle.

[Adaptive Methodology Library](#page-85-0) (see chapter [3.5\)](#page-103-1).



-

-

«output» «output»

«contributes»

«TaskDefinition» Define Diagnostic Contribution Description

> «Deliverable» Diagnostic Design

«contributes»

«Artifact» Diagnostic Contribution Description

> <span id="page-48-1"></span>«TaskDefinition» Integrate Diagnostics

**Figure 2.20: Diagnostic Design**

This activity associates given diagnostic information (diagnostic data, diagnostic enable conditions, diagnostic events, diagnostic operation cycles) with the software structure (application design information for components, ports etc.) targeting at a particular

The configuration of diagnostics on the *AUTOSAR adaptive platform* will typically be done by creating a Diagnostic Extract ([DEXT](#page-105-3)) as per [\[12,](#page-8-11) Diagnostic Extract Template] that is also used on the *AUTOSAR classic platform*. Therefore, concepts within the Diagnostic Extract are similarly applicable to models on both platforms uniformly: It can even be safely expected that a given [DEXT](#page-105-3) can be divided into parts applying to CP ECU-Instances and parts applying to AP [Machine](#page-135-2)s that all belong to the same

In order to exemplify the approach, the diagram depicted in Figure [2.21](#page-49-0) describes a very simplistic situation where two different Ports typed by possibly two different

49 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

AUTOSAR AP R22-11

«TaskDefinition» Provide DEXT for Application Set-up

«output»

«contributes»

«Deliverable» Diagnostic Mappings for Adaptive SW

«Artifact» DEXT

«contributes»

«contributes»

«input»

«contributes»

«output»

«output»

«Artifact» SW to Diagnostics Interaction Description

«Artifact» SW Interaction Description

Diagnostic Manager

Data Element

Diagnostic Data Identifier

Data Element

Data Element

Data Element

diagnostic [PortInterface](#page-136-0)s exposed by an adaptive SWC are queried by the [Diag](#page-11-6)[nostic Manager](#page-11-6) with the purpose of accessing the related (i.e. mapped) diagnostic

Figure [2.21](#page-49-0) [Example data exchange for diagnostic purpose](#page-49-0) shows a diagnostic data to port mapping (from [Diagnostic Mappings for Adaptive SW](#page-124-2)) that formalizes

> Diagnostic Data Port Mapping

> > Process Design

Diagnostic … Interface

**Figure 2.21: Example data exchange for diagnostic purpose**

• [Define Diagnostic Interface Description](#page-104-2) results in [Diagnostic](#page-106-2) [Interface Description](#page-106-2)s to be used in [Application Design](#page-39-0) during [Define](#page-96-2) [SW Component Design](#page-96-2) to specify the diagnostic Ports of adaptive SWCs.

• [Provide DEXT for Application Set-up](#page-104-3) includes all activities to specify diagnostic resources (like e.g. diagnostic data identifiers) and add them to [DEXT](#page-105-3).

• An adaptive SWC may be multiply instantiated in an [Executable](#page-135-1), and an adap-

In consequence each diagnostic Port instance has an unambiguous [Instance](#page-11-7) [Specifier](#page-11-7) in the context of an [Executable Description](#page-99-3) and needs a ded-

**–** This mapping needs to be associated to an OS [Process](#page-137-0) as per [Process](#page-98-2) [Design Description](#page-98-2) which may be done at design time, but shall be finalized at integration time during [Integrate Diagnostics](#page-122-1) (see Figure

icated mapping in [SW to Diagnostics Interaction Description](#page-107-5):

<span id="page-49-1"></span><sup>9</sup>While diagnostics for CP uses the different types of CP [PortInterface](#page-136-0)s like Sender/Receiver or Client/Server interfaces, diagnostics for AP introduces dedicated diagnostic [PortInterface](#page-136-0)s tailored

Please be aware that the diagnostic mapping completely specifies the port on the diagnostic manager

50 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

side which may be virtualized or generated along with the diagnostic manager implementation.

tive [Executable](#page-135-1) may be multiply instantiated in [Process](#page-137-0)es.

[2.21](#page-49-0) [Example data exchange for diagnostic purpose\)](#page-49-0).

Diagnostic Data Identifier Interface

R

the "connection" between both ends of the communication. [9](#page-49-1)

P

<span id="page-49-0"></span>P

Activities to obtain a [Diagnostic Design](#page-105-4):

to the respective diagnostic use case.

data identifier (aka DID).

Application Software Component

**–** [DEXT](#page-105-3) includes [SW to Diagnostics Interaction Description](#page-107-5)s that may have been specified during [Application Design](#page-39-0) in [Define](#page-96-3) [Interaction with Functional Clusters](#page-96-3), but shall be finalized during [Software Cluster Integration](#page-69-0) by completing [SW to Diagnostics](#page-107-5) [Interaction Description](#page-107-5) to obtain [Diagnostic Mappings for](#page-124-2)

[Adaptive SW](#page-124-2) (see Figure [2.33](#page-74-1) [Software Cluster Integration \(part 2\)\)](#page-74-1).

• [Provide DEXT for Application Set-up](#page-104-3) results in the applicable [DEXT](#page-105-3) with contents collected at [Application Design](#page-39-0) and/or [Diagnostic Design](#page-48-0) and/or

Please be aware that a [DEXT](#page-105-3) may hold the diagnostic configuration for multiple [Executable](#page-135-1)s, [Diagnostic Manager](#page-11-6)s and [SoftwareCluster](#page-138-0)s. [Provide](#page-104-3) [DEXT for Application Set-up](#page-104-3) ensures that the diagnostics demand of a

• [Define Diagnostic Contribution Description](#page-103-5) results in [Diagnos](#page-106-3)[tic Contribution Description](#page-106-3) specifying what content of a [DEXT](#page-105-3) shall be used in the [Diagnostic Manager](#page-11-6) tailored for the [Executable](#page-135-1)s in a specific

Figure [2.22](#page-50-0) [Diagnostic Design](#page-50-0) outlines the diagnostic design activities as per [\[TR\\_AMETH\\_00212\]](#page-51-0) and anticipates the finalization of diagnostic mappings as per

> **SW Component Description**

**Define Diagnostic Mappings**

**Diagnostic Design**

<span id="page-50-0"></span>**Diagnostic Extract (DEXT)**

**Figure 2.22: Diagnostic Design**

A diagnostic mapping is a formal model for the relation between the adaptive diagnostic manager (module) and specific diagnostics-related endpoints in the application

51 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Description**

specific [Application Design Description](#page-97-3) is completely covered.

[Software Cluster Design.](#page-59-0)

[SoftwareCluster](#page-138-0).

Application Design

Software Cluster Integration

> **Finalize Diagnostic Mappings**

[\[TR\\_AMETH\\_00213\]](#page-77-0) during software cluster integration.

**Define Interaction with Diagnostics**

**Process Design Executable** 

**Diagnostic Mappings**

AUTOSAR AP R22-11

**Prepare Diagnostic Design as per demand from Application Design**

> **Define Diagnostic Resources**

**Diagnostic Resources**

software (see also Figure [2.21](#page-49-0) [Example data exchange for diagnostic purpose\)](#page-49-0) and

[Mappings](#page-100-4) for [SW to Diagnostics Interaction Description](#page-107-5).

[plication Set-up](#page-104-3)) resulting in consolidated [Diagnostic Mappings](#page-107-5)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-51-0) shall be fulfilled and

in the activity [Define Interaction with Diagnostics](#page-96-3) (as part of [Define Interac](#page-96-3)[tion with Functional Clusters](#page-96-3)) resulting in an early form of [Diagnostic](#page-100-4)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-51-0) and [\[TR\\_AMETH\\_00213\]](#page-77-0) may be fulfilled at that point of time (depending on the availability of the related [Diagnostic](#page-105-3)

in the activity [Define Diagnostic Mappings](#page-104-3) (as part of [Provide DEXT for Ap-](#page-104-3)

the expectations from [\[TR\\_AMETH\\_00213\]](#page-77-0) may be fulfilled at that point of time.

in the activity [Finalize Diagnostic Mappings](#page-122-1) (as part of [Integrate Diagnos](#page-122-1)[tics](#page-122-1)) resulting in finalized [Diagnostic Mappings](#page-124-2) based on [SW to Diagnos-](#page-107-5)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-51-0) and [\[TR\\_AMETH\\_00213\]](#page-77-0) shall be

<span id="page-51-0"></span>**[TR\_AMETH\_00212]**{DRAFT} **Design a diagnostic mapping** dThis activity covers most necessary tasks to perform the diagnostic mapping (only the association of the

52 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

corresponding [Process Designs](#page-98-2) will or may be done later by an integrator).

may be elaborated

1. during [Application Design](#page-39-0)

[Resources](#page-105-3) in [DEXT](#page-105-3)).

2. during [Diagnostic Design](#page-48-0)

3. during [Software Cluster Integration](#page-69-0)

fulfilled at that point of time.

These tasks are in detail:

[tics Interaction Description](#page-107-5)

• Map Diagnostic Clear Condition to Port(s)

• Map Diagnostic Enable Condition to Port(s)

• Map Diagnostic Generic Service to Port(s)

• Map Diagnostic Operation Cycle to Port(s)

• Map Diagnostic Security Level to Port(s)

• Map Diagnostic SW Service to Port(s)

• Map Diagnostic Memory Destination to Port(s)

• Map Diagnostic Data to Port(s)

• Map Diagnostic Event to Port(s)

• Map Diagnostic Indicator to Port(s)

In order to perform the individual tasks, the following inputs are necessary:

specifying the included software components and their ports.

[Description](#page-107-5).c*[\(RS\\_METH\\_00207,](#page-14-1) [RS\\_METH\\_00201,](#page-13-4) [RS\\_METH\\_00016\)](#page-12-13)*

resources.

• The [DEXT](#page-105-3) as [Diagnostic \(Machine\) Extract](#page-105-3) that contains the required diagnostic

• [Executable Description](#page-99-3) with the [SW Composition Description](#page-100-3)s

This step results in partly filled in artifact [Diagnostic Mappings for Adaptive](#page-124-2) [SW](#page-124-2) which is represented at design time by [SW to Diagnostics Interaction](#page-107-5)

53 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Figure [2.23](#page-53-2) gives an overview of the tasks and work products in scope of [Machine](#page-108-4) [Design](#page-108-4). Please find the detailed definitions of these tasks and work products in

> <span id="page-53-2"></span>«TaskDefinition» Define Machine Manifest

**Figure 2.23: Machine Design**

The resulting [Machine Design](#page-108-4) as outcome of [Define Machine Design](#page-107-4) uses or

<span id="page-53-1"></span>**[TR\_AMETH\_00003]**{DRAFT} **Configuration of the Machine** dA [Machine](#page-135-2) has a configuration that is tailored as per [ECU Resource Description](#page-108-5) of a concrete ECU-HW. Due to this the activities [Define Machine Design](#page-107-4) and [Define Machine Mani-](#page-109-4)

The provisioning of [Network Endpoint Description](#page-94-1) - which is in the scope of a communication designer of an OEM - is a precondition for this. This happens in an early design phase, the resulting [Machine Design](#page-108-4) represents requirements regarding the

• The first step is the configuration of the communication structure of a prospective

either performed by a communication designer of an OEM as part of the (system)

either performed by an integrator of a Tier 1 company based on the [Network](#page-94-1)

54 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Thus, the configuration of the [Machine](#page-135-2) is subdivided into two process steps:

«input»

«input» 0..1

«extends»

<span id="page-53-0"></span>**2.7 Machine Design**

Machine Design

 

«TaskDefinition» Map provided and required service instances to contained executables

--

[Adaptive Methodology Library](#page-85-0) (see chapter [3.6\)](#page-107-1).

-

«TaskDefinition» Define Machine Design

> «Deliverable» Machine Design

«input»

«inoutput»

anticipates network endpoint definitions from [System Design](#page-92-3)

[fest](#page-109-4) are in scope of Tier 1 company integrators.

network communication for a prospective [Machine](#page-135-2).

[Endpoint Description](#page-94-1) shared by an OEM.

[Machine](#page-135-2) and will be

Result is a [Machine Design](#page-108-4).

design phase,

 

-

AUTOSAR AP R22-11

«Deliverable» System Design

«contributes»

«Deliverable» ECU Resource Description

«Artifact» System Topology Description

«contributes»

«input»

«Artifact» Network Endpoint Description

• The second step covers activities and tasks for the configuration of a [Machine](#page-135-2) to be deployed on a real ECU-HW and will be performed by an integrator of a

The resulting configuration is then part of the [Machine Manifest](#page-109-5).

[10](#page-54-2)

<span id="page-54-1"></span>**[TR\_AMETH\_00021]**{DRAFT} **Define and configure the network communication for a [Machine](#page-135-2)** dThis activity will cover the definition and configuration of the network communication for a prospective [Machine](#page-135-2) resulting in a [Machine Design](#page-108-4) with:

• Configuration of the network connections with the network endpoint IP (version

• Configuration of the service discovery message exchange with the multicast IP

Figure [2.24](#page-55-0) shows the usage scenario of how to obtain the – at design time necessary

• either in the context of an existing [System Design](#page-92-3) (top-down approach) based on the [Network Endpoint Description](#page-94-1)s defined in [System Topology](#page-93-2)

• or locally (bottom-up approach) – eventually along with a system topology contri-

• [Network Connector Description](#page-108-4) and [Service Discovery Description](#page-108-4) as [Machine](#page-108-4)

55 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• optionally also [System Topology Contribution](#page-93-2) in [System Design](#page-92-3)

– communication related [Machine](#page-135-2) configuration (i.e. the [Machine Design](#page-108-4))

**–** [Define Machine Design as per System Topology](#page-107-4)

Tier 1 company.

c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

4 or version 6) addresses.

addresses and UDP ports.

c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

<span id="page-54-0"></span>**2.7.1 Machine Design Usage Scenario**

[Description](#page-93-2) as per tailored task:

bution – based on the tailored task:

resulting in tailored work products

<span id="page-54-2"></span><sup>10</sup>see also chapter [2.8](#page-56-0) [Machine Manifest](#page-56-0)

[Design](#page-108-4)

**–** [Define Machine Design Locally](#page-107-4)

Develop System Design (top-down approach)

Network Endpoints in **System Topology Description**

**Service Discovery Description**

**Start activities as per bottom-up or top-down approach**

(top-down approach) **Define Machine Design as per System Topology**

**Develop Machine Design**

**Figure 2.24: How to obtain Machine Design**

56 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

contribute to

Network Endpoints in **System Topology Contribution**

<span id="page-55-0"></span>**Machine Design**

(bottom-up approach) **Define Machine Design Locally**

**Network Connector Description**

**Define the System Topology Contribution for a Machine**

Develop System Design (bottom-up approach)

Figure [2.25](#page-56-1) gives an overview of the tasks and work products in scope of [Machine](#page-109-5) [Manifest](#page-109-5). Please find the detailed definitions of these tasks and work products in

<span id="page-56-0"></span>**2.8 Machine Manifest**

Machine Manifest

 

«Artifact» Machine Description

«output»

«Artifact» Function Group Configuration

[Machine Design.](#page-53-0)

[form Module Configuration.](#page-74-0)

--

[Adaptive Methodology Library](#page-85-0) (see chapter [3.7\)](#page-108-3).

«contributes»

The resulting [Machine Manifest](#page-109-5) includes

[\[TR\\_AMETH\\_00019\]](#page-57-0) and [\[TR\\_AMETH\\_00217\]](#page-57-2).

-

«TaskDefinition» Define Machine Manifest

> «Deliverable» Machine Manifest

«inoutput»

«contributes» «contributes»

**Figure 2.25: Machine Manifest**

A major input for [Define Machine Manifest](#page-109-4) is the configuration of the communication structure available in [Machine Design](#page-108-4) which was prepared during [Machine](#page-53-0)

• [Machine Description](#page-110-5) describing the available ECU-HW resources, see also

• [Machine Design](#page-108-4) as outcome of [Define Machine Design](#page-107-4), see chapter [2.7](#page-53-0)

• [Platform Module Configuration](#page-128-2)s as outcome of [Define Plat](#page-121-2)[form Module Configuration](#page-121-2), see also [\[TR\\_AMETH\\_00023\]](#page-58-0), [\[TR\\_AMETH\\_00214\]](#page-58-1), [\[TR\\_AMETH\\_00215\]](#page-58-2) and chapter [2.10.3](#page-74-0) [Create Plat-](#page-74-0)

• The configuration of what processes run on a specific [Machine](#page-135-2) is part of [Exe-](#page-126-0)

57 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[cution Manifest](#page-126-0), see chapter [2.10.2](#page-72-0) [Create Execution Manifest.](#page-72-0)

Figure [2.26](#page-57-3) outlines the activities at set-up of machine manifest.

<span id="page-56-1"></span>«Deliverable» Execution Manifest

[Design](#page-53-0) (see chapter [2.7\)](#page-53-0), there [\[TR\\_AMETH\\_00003\]](#page-53-1) defines this work split.

 

-

AUTOSAR AP R22-11

«Deliverable» Machine Design

«Deliverable» ECU Resource Description

«TaskDefinition» Define Platform Module Configuration

«Artifact» Platform Module Configuration

«output»

«TaskDefinition» Define Execution Manifest

«output»

«input»

«input»

«input»

«contributes»

Develop Machine Design

**Define Machine Design**

**Collect Communication related Configuration**

**Describe available HW Resources**

for a particular Adaptive Platform instance need to be specified.

level software.c*[\(RS\\_METH\\_00207,](#page-14-1) [RS\\_METH\\_00041\)](#page-12-8)*

*[\(RS\\_METH\\_00207,](#page-14-1) [RS\\_METH\\_00041\)](#page-12-8)*

**Network Connector Description**

**ECU Resource Description**

**Start activities when Machine Design is available. Machine Manifest may be iteratively completed.**

**Service Discovery Description**

**Figure 2.26: Machine Manifest**

<span id="page-57-0"></span>**[TR\_AMETH\_00019]**{DRAFT} **Description of the ECU-HW resources available for the Adaptive Platform** dAs a first preparatory step, the available hardware elements

Major configuration entity for this is the [ECU Resource Description](#page-108-5) describing the available hardware elements like processing units, memories, sensors, actuators or pins. The [ECU Resource Description](#page-108-5) should come from the ECU-HW provider.c

<span id="page-57-1"></span>**[TR\_AMETH\_00034]**{DRAFT} **Select the Operating System for Adaptive Platform** dAn operating system (OS) needs to be selected and provided for a particular Adaptive Platform. It might be necessary to tailor the OS for the specific ECU-HW and [Machine](#page-135-2).

The OS for the Adaptive Platform is a platform module not having an [Execution Man](#page-126-0)[ifest](#page-126-0). Note, that its development work flow will differ from the work flow of platform-

<span id="page-57-2"></span>**[TR\_AMETH\_00217]**{DRAFT} **Definition of resources** dThe configuration of a [Ma-](#page-135-2)

58 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[chine](#page-135-2) may include the specification of resources as [Machine Description](#page-110-5)

**Configure Machine**

<span id="page-57-3"></span>**Machine Manifest**

AUTOSAR AP R22-11

SW Cluster Integration

**Configure Platform Module**

**Platform Module Configuration**

**Collect Platform Module Configuration**

Based on the [ECU Resource Description](#page-108-5) of the target ECU-HW, available hardware resources for a specific [Machine](#page-135-2) can be described and added to the [Machine](#page-109-5)

<span id="page-58-0"></span>**[TR\_AMETH\_00023]**{DRAFT} **Configuration of the operating system** dThe operating system [Platform Module Configuration](#page-128-2) specifies a specific instantiation of the operating system with resource groups, the supported timer granularity etc..c

<span id="page-58-1"></span>**[TR\_AMETH\_00214]**{DRAFT} **Configuration of Platform Services** dThe configuration of a [Machine](#page-135-2) includes the machine-specific [Platform Module Configura](#page-128-2)[tion](#page-128-2)s of Adaptive Platform Services (like Network Management, DoIP).c*[\(RS\\_METH\\_-](#page-14-2)*

<span id="page-58-2"></span>**[TR\_AMETH\_00215]**{DRAFT} **Configuration of Platform Foundation Modules** dBeside the configuration of the Operating System, the configuration of a [Machine](#page-135-2) also includes the machine-specific [Platform Module Configuration](#page-128-2)s of the Adaptive Platform Foundation Modules (like Log & Trace).c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_-](#page-14-3)*

59 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Manifest](#page-109-5).c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

*[00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

*[00203\)](#page-14-3)*

«TaskDefinition» Define provided and required service instances

«input»

«output»

«Artifact» Service Deployment Description

«contributes»

«Deliverable» Service Instance Description

«Deliverable» Service Interface Description

<span id="page-59-0"></span>**2.9 Software Cluster Design**



-

«contributes»

-

«related work product»

«Deliverable» Application Design Description

«TaskDefinition» Map provided and required service instances to contained executables

> «TaskDefinition» Identify Software Cluster

«contributes»

represent such a driving function.

«output» «contributes»

«output»

SW Cluster Design

«Artifact» SW Interaction Description

 

«TaskDefinition» Outline SW Cluster Design

«Artifact» Black box of contained SW

«input»

--

Figure [2.27](#page-59-1) and Figure [2.29](#page-64-1) give an overview of the tasks and work products in scope of [SW Cluster Design Description](#page-116-3). Please find the detailed definitions of these

> «Deliverable» Process Design Description

«TaskDefinition» Create or Finalize Service Instance Manifest

«input»

«input»

«input»

«related work product»

«related work product»

«input» «input»

tasks and work products in [Adaptive Methodology Library](#page-85-0) (see chapter [3.9\)](#page-113-0).

«contributes»

«Deliverable» SW Cluster Design Description

<span id="page-59-1"></span>«output»

units in the field requires upfront design-support for such software.

with other application level software inside or across driving functions.

larity of software and may therefore also cover multiple driving functions.

[SW Cluster Design Description](#page-116-3) around for a longer period in time.

«Artifact» Service instance mapping

«contributes»

**Figure 2.27: Software Cluster Design (Part 1)**

The nature of the *AUTOSAR adaptive platform* as a platform for deploying software

This requires support for a design process for application-level software communicating

We use [SW Cluster Design Description](#page-116-3) for the design of software that might

Please note that [SW Cluster Design Description](#page-116-3) supports an arbitrary granu-

Please note also that the conversion of a [SW Cluster Design Description](#page-116-3) to a [Software Cluster Description](#page-123-3) is not formalized by AUTOSAR. This step can be done by a tool at the discretion of the integrator. In some cases this conversion may be done relatively early in the development project, while other projects may keep the

60 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

As an example, such a software unit could be a self-contained driving function.

«output»

AUTOSAR AP R22-11

«Artifact» System Topology Description

«output»

The [SW Cluster Design Description](#page-116-3) covers various design aspects of a deployable software entity that may be specified in top-down or bottom-up work flows:

[Architecture](#page-23-1):

[scription](#page-116-3).

<span id="page-60-0"></span>**2.9.1 Outline SW Cluster Design**

the development of the software progresses.

**–** support consistency

• In a top-down approach, the [SW Cluster Design Description](#page-116-3) considers a part of the [Vehicle Software Architecture](#page-89-3), which was (de)composed into a building block of a sub-system software architecture during [System De](#page-27-0)[sign](#page-27-0) in the activities [Define System Topology](#page-91-2) and [Identify Software](#page-90-4) [Cluster](#page-90-4) as shown in Figure [2.4](#page-23-1) [Extract sub-systems from](#page-23-1) [Vehicle Software](#page-89-3)

**–** [Define System Topology](#page-91-2) considers the decomposition into sub-

**–** [Identify Software Cluster](#page-90-4) considers the [SW Cluster Design](#page-116-3)

Based on this information, the elaboration of [SW Cluster Design Descrip](#page-116-3)[tion](#page-116-3) starts and identifies the included application- and platform-level software

• In a bottom-up approach, some independently developed [Application De](#page-97-3)[sign Description](#page-97-3)s (see Figure [2.15](#page-39-1) [Application Design](#page-39-1) in chapter [2.4](#page-39-0) [Ap](#page-39-0)[plication Design\)](#page-39-0) may be input for the set-up of a [SW Cluster Design De-](#page-116-3)

• In both cases, [Define provided and required service instances](#page-113-3) for the functionality in scope (along with the related [Service Interface De-](#page-112-2)

The [SW Cluster Design Description](#page-116-3) represents the formalized response to requirements, which have initially been formulated by an OEM, and may be enriched as

• Purpose of any [SW Cluster Design Description](#page-116-3) is the design of an installation change on a target [Machine](#page-135-2): an installable entity shall be added, updated

**–** In simple cases, a [SW Cluster Design Description](#page-116-3) covers exactly

61 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

systems along with the definition of the service topology.

[Description](#page-116-3) content available at system design time.

[scription](#page-112-2)s) is a good starting point for the development.

or removed. This includes (but is not restricted to):

**–** define building blocks for the future deployment

**–** front-load the definitions of SW Clusters

• Granularity and partitioning of installable entities:

one (consistent) installable entity.

entities to be detailed in [Application Design.](#page-39-0)

**–** in more complex cases, a [SW Cluster Design Description](#page-116-3) has a nested structure reflecting a set of installable entities to be installed con-

– A distributed development scenario (nesting as per involved parties).

**–** The concept of [SW Cluster Design Description](#page-116-3) applies to platform

– A piece-wise update logistics (nesting defines building blocks).

Please note that [SW Cluster Design Description](#page-116-3) is not intended to be uploaded to the target platform. It is just an early form of the final [Software Cluster](#page-123-3)

[Outline SW Cluster Design](#page-115-2) covers the basic set-up of a [SW Cluster Design](#page-116-3)

• Specify the [Black box of contained SW](#page-117-2), identifying the communication endpoints in [SW Cluster Design Description](#page-116-3) (see also Figure [2.28](#page-62-0) [Ser](#page-62-0)[vice instance mapping\)](#page-62-0), likely before any [Application Design](#page-39-0) activities are started.

• Dependencies between [SW Cluster Design Description](#page-116-3)s allow to de-

Since [SW Cluster Design Description](#page-116-3) does not include a version-tag,

This may include [Machine Design](#page-108-4) for the intended target machine as context for the future uploadable software package in an early phases of a development

The detailed content is added at a later point of time, in any order, as per the individual

Usually, [Define provided and required service instances](#page-113-3) is the starting

Based on the necessary input of [Service Interface Description](#page-112-2)s, this results in [Service Instance Description](#page-118-2)s (see [\[TR\\_AMETH\\_00005\]](#page-63-1)) based on [Ser-](#page-118-3)

62 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• The relation to [High Level Architecture](#page-87-3) may be orthogonal:

level and application level software in any combination.

• Specify the [SW Cluster Design Description](#page-116-3) container itself.

scribe in an early design phase what needs to be installed together.

• optionally [Associate Diagnostic Address and Contribution](#page-116-4)

these dependencies just consider software clusters in general.

• optionally [Associate content elements](#page-115-3) currently known.

<span id="page-61-0"></span>**2.9.2 Define (and map) provided and required service instances**

[vice Deployment Description](#page-118-3)s (see [\[TR\\_AMETH\\_00027\]](#page-63-2)).

point for the development of software clusters.

**–** e.g. a driving function may have multiple SW cluster designs

sistently. Uses cases are:

[Description](#page-123-3) that does get uploaded.

[Description](#page-116-3):

project.

design work flow.

[Black box of contained SW](#page-117-2) outlines the communication endpoints as delegation ports (representing the exposed ports of the enclosed software of [SW Cluster](#page-116-3) [Design Description](#page-116-3)) at an early design stage – typically before the actual [Appli-](#page-97-3)

In order to associate a [Service Instance Description](#page-118-2) to a [SW Cluster De](#page-116-3)[sign Description](#page-116-3), we need to make it effective at a specific communication end-

• To achieve this, [Black box of contained SW](#page-117-2) specifies an individual delegation port per [Service Instance Description](#page-118-2) addressed in the [SW Clus-](#page-116-3)

• Only when [Application Design Description](#page-97-3) and [Process Design](#page-98-2) [Description](#page-98-2)s are available, [Map provided and required service](#page-114-1) [instances to contained executables](#page-114-1) allows to finalize the [Service](#page-119-4)

• [Service Instance Description](#page-118-2)s and [Service instance mapping](#page-119-4) will be used to create the [Service Instance Manifest](#page-127-2) during [Software Cluster](#page-69-0)

Mapping

ProcessDesign

ProcessDesign

2

1

Mapping

Mapping 2

Mapping 2

<span id="page-62-0"></span>ProcessDesign

**Figure 2.28: Service instance mapping**

63 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Figure [2.28](#page-62-0) [Service instance mapping](#page-62-0) gives an overview on this.

RequiredServiceInstance 45

SW Port Description

[cation Design Description](#page-97-3) is available.

[ter Design Description](#page-116-3).

Software Cluster Design Black box of contained SW

The position (left/right) of SW Ports does not make any implications on their directions.

point of the enclosed software.

[instance mapping](#page-119-4).

[Integration.](#page-69-0)

Mapping

1

ProvidedServiceInstance 1

AUTOSAR AP R22-11

Executable A

SW Composition Description

SW Port Description

Executable B SW Composition Description

SW Port Description

<span id="page-63-2"></span>**[TR\_AMETH\_00027]**{DRAFT} **Configuration of Service Interface Deployment** dThe software cluster responsible specifies in [Service Deployment Description](#page-118-3) how the service interfaces shall be deployed. This includes the (vehicle-wide consolidated) properties describing the individual transport layer binding of the service interface.

E.g. for SOME/IP deployment, an ID for each service interface is defined. This ID needs to be unambiguous in the system context. Additionally method-IDs, event-IDs as well as event groups are defined unambiguously in the scope of the individual SOME/IP

<span id="page-63-1"></span>**[TR\_AMETH\_00005]**{DRAFT} **Configuration of the service instances** dThe software cluster responsible specifies in [Service Instance Description](#page-118-2) how a service interface shall be instantiated as provided or required services. This extends the (vehicle-wide consolidated) properties describing the individual transport layer binding

E.g. for SOME/IP deployment, an ID for each service instance is defined. This service **instance** ID needs to be unambiguous in SOME/IP service **interface** ID context (which in turn is unambiguous in the overall vehicle context).c*[\(RS\\_METH\\_00206,](#page-14-4) [RS\\_-](#page-14-3)*

One of the most prominent contents of a [SW Cluster Design Description](#page-116-3) is the

• The [Process Design Description](#page-98-2) is a design-level representation of a Process, i.e. an instance of the corresponding executable (software image) on the

• Please be aware that [Application Design Description](#page-97-3) with the [Exe](#page-99-3)[cutable Description](#page-99-3) and [Process Design Description](#page-98-2) are deliver-

An important aspect of a [SW Cluster Design Description](#page-116-3) is the question what

• In an early stage of the development process, it is intentionally made possible to reference multiple [Diagnostic Design](#page-105-4)s in order to support the decentralized (e.g. partly done by OEM and partly done by supplier) configuration of the

• [SW Cluster Design Description](#page-116-3) contains one physical diagnostic address and any number of functional diagnostic addresses. This information typi-

• [Associate Diagnostic Address and Contribution](#page-116-4) (considering the applicable [DEXT](#page-105-3) content as per [Diagnostic Contribution Description](#page-106-3)

64 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

reference to the executable software via [Process Design Description](#page-98-2)s.

service interface deployment.c*[\(RS\\_METH\\_00206,](#page-14-4) [RS\\_METH\\_00203\)](#page-14-3)*

of the service interface from [Service Deployment Description](#page-118-3).

*[METH\\_00203\)](#page-14-3)*

<span id="page-63-0"></span>**2.9.3 Associate content elements**

ables of [Application Design.](#page-39-0)

cally comes from OEM as part of the contracting.

diagnostic extract shall be applied.

diagnostics stack.

target [Machine](#page-135-2).

from [Diagnostic Design](#page-105-4), see also chapter [2.6](#page-48-0) [Diagnostic Design\)](#page-48-0) may be

Besides that [Associate content elements](#page-115-3) takes care that all required uploadable elements in scope of [SW Cluster Design Description](#page-116-3) (like [Machine De](#page-108-4)[sign](#page-108-4), [Process Design Description](#page-98-2) etc.) are registered in [Associated up-](#page-117-3)

> «Deliverable» Machine Design

«TaskDefinition» Associate content elements

«Artifact» Associated uploadable elements

**Figure 2.29: Software Cluster Design (Part 2)**

Figure [2.30](#page-66-0) shows the tailored task and work product definitions of [SW Cluster De](#page-116-3)[sign](#page-116-3) in a top-down usage scenario starting with the information available with [System](#page-27-0)

• [Define Service Instances](#page-113-3) considering the service topology of provided and required services known at system design time in [System Topology Descrip-](#page-93-2)

**–** what service instances identified by an OEM at system-design time shall be

**–** what additional supporting service instances are needed for the software

65 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

implemented in the currently designed software cluster.

done during or after [Outline SW Cluster Design](#page-115-2).

[loadable elements](#page-117-3).

«Deliverable» Diagnostic Design

SW Cluster Design

 

«TaskDefinition» Associate Diagnostic Address and Contribution

«Deliverable» SW Cluster Design Description

 

-

-

«input» «input»

<span id="page-64-1"></span>«contributes»

<span id="page-64-0"></span>**2.9.4 Software Cluster Design Usage Scenario (top-down)**

«output» «output»

--

[Design.](#page-27-0)

Elements are:

[tion](#page-93-2).

This is a major design decision:

cluster implementation.

AUTOSAR AP R22-11

«TaskDefinition» Define Process Design

«output»

«input»

«Deliverable» Process Design Description

«Artifact» Executable Description

«input»

• [Define SW Cluster with Communication Endpoints](#page-115-2) considering (besides the sub-system topology known at system design time in [System Topology De](#page-93-2)[scription](#page-93-2)) the [Software Cluster Descriptions](#page-116-3) identified at system design time.

This decouples the software cluster design from the actual software design:

[Service instance mapping\)](#page-62-0) identify the communication endpoints.

communication endpoints).

[tribution](#page-116-4) completes the [SW Cluster Design](#page-116-3)

designs (see also Figure [2.28\)](#page-62-0).

**–** Delegation ports listed in a software cluster black box (see also Figure [2.28](#page-62-0)

**–** One or more applications (taking part in the currently designed software cluster) shall implement these communication endpoints (and only these

• [Map Service Instance](#page-114-1) links the software cluster design to the related application

• [Associate Content](#page-115-3) along with [Associate Diagnostic Address and Con-](#page-116-4)

66 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

High Level Architecture

System Design

**Define Executable with enclosed SW Composition**

• [Software Cluster Description with SW Black-Box](#page-117-2)

**with SW Black-Box Service Instance Description**

**System Toplogy Description**

**Define SW Interaction**

[Cluster.](#page-116-3)

from [Application Design.](#page-97-3)

and [Software Cluster Design:](#page-59-0)

**Software Cluster Description**

**Define Service Instance Map Service Instance**

**Software Cluster Description** 

**Define SW Cluster with Communication Endpoints**

**Vehicle Software Architecture**

**Service Instance Mapping**

Application Design

<span id="page-66-0"></span>**Figure 2.30: How to elaborate Software Cluster Design (top-down approach)**

The top-down approach results in work products tailored for software cluster scope:

• [Service Instance Description](#page-118-2)s (along with the [Service Deployment](#page-118-3) [Description](#page-118-3)s in scope) to be deployed as part of the currently designed [SW](#page-116-3)

• [Service Instance Mapping](#page-119-4) combining [Service Instance Description](#page-118-2) and [Software Cluster Description with SW Black-Box](#page-117-2) with concrete port instances

• [Associated Items](#page-117-3) considering [Associated uploadable elements](#page-117-3)

Please be aware of the dependencies between the work flows for [Application Design](#page-39-0)

67 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Executable Description**

**SW Cluster Design**

**SW Cluster Design (top-down approach)**

AUTOSAR AP R22-11

**start activities based on information available at system design time**

**Associate Content**

**Associated Items**

- from diagnostics - uploadable elements

**SW Interaction Description**

**Process Design**

• [Application Design](#page-39-0) can start only when [Software Cluster Description with SW](#page-117-2) [Black-Box](#page-117-2) specifies the communication endpoints for [Define Executable](#page-95-4)

• [Define SW Interaction](#page-95-5) in [Application Design](#page-39-0) preferably uses [Service In-](#page-118-2)

• [Map Service Instance](#page-114-1) requires the detailed [Executable Description](#page-99-3)s and

Figure [2.31](#page-68-0) shows the tailored task and work product definitions of [SW Cluster De](#page-116-3)[sign Design](#page-116-3) in a bottom-up usage scenario starting with the information available with

• [Define Service Instance](#page-113-3) considering the provided and required service instances identified during [Application Design](#page-39-0) and used there in [Define SW Interaction.](#page-95-5)

• [Define SW Cluster with Communication Endpoints](#page-115-2) considering the communication endpoints identified during [Application Design](#page-39-0) in [Define Executable](#page-95-4) [with enclosed SW Composition](#page-95-4) and [Define Executable Run-time Behavior](#page-97-4)

The information for [Map Service Instance](#page-114-1) is available at that point of time.

68 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• [Associate Content](#page-115-3) for [Associate content elements](#page-115-3) and [Associate Di](#page-116-4)[agnostic Address and Contribution](#page-116-4) as per availability during [Applica-](#page-39-0)

[with enclosed SW Composition](#page-95-4).

[Process Designs](#page-98-2) from [Application Design.](#page-39-0)

and used there in [Define SW Interaction.](#page-95-5)

<span id="page-67-0"></span>**2.9.5 Software Cluster Design Usage Scenario (bottom-up)**

[stance Description](#page-118-2).

[Application Design.](#page-39-0)

[tion Design.](#page-39-0)

Elements are:

**SW Interaction Description**

**SW Cluster Design (bottom-up approach)**

Application Design

**Define SW Interaction**

**Define SW Cluster with Communication Endpoints**

**SW Component Description Application Design**

**Executable Description**

**Software Cluster Description with SW Black-Box**

• [Software Cluster Description with SW Black-Box](#page-117-2)

• [Associated Items](#page-117-3) for [Associated uploadable elements](#page-117-3)

• [Service instance mapping](#page-119-4)

**SW Cluster Design**

<span id="page-68-0"></span>**Figure 2.31: How to elaborate Software Cluster Design (bottom-up approach)**

The bottom-up approach results in in work products tailored for software cluster scope:

69 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• [Service Instance Description](#page-118-2) and [Service Deployment Descrip-](#page-118-3)

**Map Service Instance**

**Service Instance Mapping**

**Define Service Instance**

**Define Executable with enclosed SW Composition**

**Service Instance Description**

[tion](#page-118-3)

AUTOSAR AP R22-11

**Define Executable Runtime Behavior**

**Associate Content**

**Process Design**

**Associated Items**

**Start activities based on information from application design**

«Artifact» Adaptive Software Binary

«Deliverable» Adaptive Software Implementation

«input»

«output»

«TaskDefinition» Build SW for test environment

«Artifact» Adaptive Software Glue Code

«inoutput»

<span id="page-69-0"></span>**2.10 Software Cluster Integration**



-

«input»

«Deliverable» Execution Manifest

«Artifact» Process Configuration

adaptive platform software environment.

SW Cluster Integration

«TaskDefinition» Define Execution Manifest

 

«Deliverable» Process Design Description

> «Deliverable» Machine Manifest

«contributes»

«output»

--

«input»

Figure [2.32](#page-69-1) and [2.33](#page-74-1) give an overview of the tasks and work products in scope of [SoftwareCluster](#page-138-0) Integration. Please find the detailed definitions of these tasks and

> «Deliverable» Service Instance Description

«Deliverable» Service Instance Manifest

«Artifact» Function Group Configuration

<span id="page-69-1"></span>«Artifact» Adaptive Software Build Configuration

**Figure 2.32: Software Cluster Integration (part 1)**

One of the key features of the *AUTOSAR adaptive platform* is the ability to extend the software on a given [Machine](#page-135-2) without having to re-flash the entire ECU-HW. Instead,

The term *Integration and deployment of software* (on the Adaptive Platform) refers to all activities that are necessary to make designated software run on a specific machine, determined by its hardware, connected networks, its operating system and (some)

Please be aware that an uploadable software package consists not only of the (executable) software itself, but also of manifest content required to install and run this software on the target [Machine](#page-135-2) in the context of the previously installed AUTOSAR

70 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

software packages are uploaded to the [Machine](#page-135-2) and installed via UCM.

platform-level Adaptive Software, in order to satisfy all requirements.

The major activities of [SoftwareCluster](#page-138-0) Integration are:

«contributes»

«TaskDefinition» Create or Finalize Service Instance Manifest

«input»

«output»

work products in [Adaptive Methodology Library](#page-85-0) (see chapter [3.10\)](#page-119-1).

«contributes»

-

«Deliverable» Software Cluster Description

«contributes»

«contributes»

AUTOSAR AP R22-11

«Deliverable» SW Cluster Design Description

• Build the executable software to obtain the related [Adaptive Software Bi-](#page-123-4)

• Configure the [SoftwareCluster](#page-138-0) to obtain the [Software Cluster De](#page-123-3)[scription](#page-123-3) for the included application-level and platform-level [Adaptive](#page-11-1)

**–** [Define Execution Manifest](#page-120-1) resulting in [Execution Manifest](#page-126-0) (see

**–** [Define Platform Module Configuration](#page-121-2) resulting in [Platform](#page-128-2) [Module Configuration](#page-128-2)s if the [SoftwareCluster](#page-138-0) includes platformlevel [Adaptive Software](#page-11-1) (see below, chapter [Create Platform Module](#page-74-0)

**–** [Create or Finalize Service Instance Manifest](#page-121-3) resulting in [Service Instance Manifest](#page-127-2)s if the [SoftwareCluster](#page-138-0) includes application-level [Adaptive Software](#page-11-1) (see below, chapter [Create or Fi-](#page-75-0)

**–** [Integrate Diagnostics](#page-122-1) resulting in [Diagnostic Mappings for](#page-124-2)

Major inputs come from [SW Cluster Design Description](#page-116-3) (see chapter [2.9](#page-59-0)

The integration time activity [Build SW for test environment](#page-119-5) (see also [\[TR\\_AMETH\\_00205\]](#page-71-1)) applies to application-level and platform-level [Adaptive](#page-11-1)

[Build SW for test environment](#page-119-5) anticipates and enables the deployment time activity [Build SW for target runtime environment](#page-129-4) (see [2.11Software Pack-](#page-78-0)

• Major inputs come from [Application Design Description](#page-97-3) (see [2.4](#page-39-0) [Ap](#page-39-0)[plication Design\)](#page-39-0) and [Adaptive Software Implementation](#page-101-4) (see [2.5](#page-45-0) [Im](#page-45-0)[plementation of Adaptive Software\)](#page-45-0) with [Adaptive Software Source Code](#page-102-4)s and/or [Adaptive Software Object Code](#page-102-5)s, eventually some [Adaptive](#page-102-3) [Software Generated Item](#page-102-3)s and a [Adaptive Software Build Con-](#page-103-4)

• An integrator adds the necessary information required to build the (adaptive) [Ex](#page-135-1)[ecutable](#page-135-1) as per [Executable Description](#page-99-3) from [Application Design](#page-97-3)

71 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Adaptive SW](#page-124-2) (see below, chapter [Integrate Diagnostics\)](#page-76-0)

[nary](#page-123-4)s (see below, chapter [Build SW for test environment\)](#page-70-0)

below, chapter [Create Execution Manifest\)](#page-72-0)

[nalize Service Instance Manifest\)](#page-75-0)

[Description](#page-97-3) (see [\[TR\\_AMETH\\_00018\]](#page-71-2)).

[Software](#page-11-1) entities.

[Configuration\)](#page-74-0)

[Software Cluster Design\)](#page-59-0).

<span id="page-70-0"></span>**2.10.1 Build SW for test environment**

With:

[Software](#page-11-1).

[figuration](#page-103-4).

[aging\)](#page-78-0):

[11](#page-71-4)

This includes the development or finalization of serialization properties for COM (see [\[TR\\_AMETH\\_00016\]](#page-71-0)) and the generation of glue-code e.g. for service prox-

• Resulting work products are: [Adaptive Software Binary](#page-123-4)s per executable and/or library specified in [Software Cluster Description](#page-123-3) and the related

<span id="page-71-1"></span>**[TR\_AMETH\_00205]**{DRAFT} **Integrate Software** dAn integrator will take sourcecode and/or object-code files delivered as [Adaptive Software Implementation](#page-101-4) by the (contracted) software development organization and will bind them together in

This activity does not include instantiation, i.e., the binding of an [Executable](#page-135-1) to the

<span id="page-71-0"></span>**[TR\_AMETH\_00016]**{DRAFT} **Development of serialization properties** dIt needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this serialization configuration the serialization code can be generated as [Adaptive Software Generated Item](#page-102-3) during software development or as [Adaptive Software Glue Code](#page-128-3) during integration.c

<span id="page-71-3"></span>**[TR\_AMETH\_00017]**{DRAFT} **Implementation of service proxies and skeletons** dThe service proxy and skeleton signatures will be generated as header files for [Ser](#page-112-2)[vice Interfaces](#page-112-2) before the actual software development begins and are (likely) available as [Adaptive Software Generated Item](#page-102-3)s and used in [Adaptive Soft-](#page-102-5)

The implementation for service proxies and skeletons shall (preferably) be generated during integration time as [Adaptive Software Glue Code](#page-128-3) considering the appli-

<span id="page-71-2"></span>**[TR\_AMETH\_00018]**{DRAFT} **Building the (adaptive) [Executable](#page-135-1)** dThe (adaptive) [Executable](#page-135-1) can be built based on application-level or platform-level [Adaptive](#page-102-5) [Software Object Code](#page-102-5) together with the respective Main Function being part of

Additionally, the [Adaptive Software Glue Code](#page-128-3) – e.g. with serialization source code, service proxy and skeleton implementations etc. – and all necessary libraries are generated, compiled and linked to an [Executable](#page-135-1).c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_-](#page-12-10)*

<span id="page-71-4"></span><sup>11</sup>Please be aware that an individual [Process](#page-137-0) configured via [Process Configuration](#page-129-5) can start exactly one [Executable](#page-135-1), but an [Executable](#page-135-1) may be started/instantiated by any number of [Pro-](#page-137-0)

72 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

order to build an (Adaptive) [Executable](#page-135-1) targeting at a specific [Machine](#page-135-2).

context of a [Process](#page-137-0).c*[\(RS\\_METH\\_00202,](#page-13-7) [RS\\_METH\\_00032\)](#page-12-7)*

*[\(RS\\_METH\\_00006,](#page-12-1) [RS\\_METH\\_00077,](#page-13-9) [RS\\_METH\\_00066\)](#page-12-10)*

cable serialization properties.c*[\(RS\\_METH\\_00207\)](#page-14-1)*

[Adaptive Software Source Code](#page-102-4).

ies and skeletons (see [\[TR\\_AMETH\\_00017\]](#page-71-3)).

[Diagnostic Manager Binary](#page-124-3).

between Classic and Adaptive Platform.

[ware Object Code](#page-102-5).

*[00066,](#page-12-10) [RS\\_METH\\_00042\)](#page-12-12)*

[cess](#page-137-0)es in arbitrary order.

<span id="page-72-0"></span>**2.10.2 Create Execution Manifest**

[Software Cluster Design\)](#page-59-0)

[Process](#page-137-0)es.

level and platform-level [Adaptive Software](#page-11-1).

[Process](#page-137-0)es of the operating system.

[Group](#page-11-8) and further dependencies.

[Process](#page-137-0)es and their states.

to [Function Group](#page-11-8) is exclusive).

c*[\(RS\\_METH\\_00203\)](#page-14-3)*

dependencies.

[\[TR\\_AMETH\\_00025\]](#page-73-1) and [\[TR\\_AMETH\\_00026\]](#page-73-2).

[Configuration](#page-127-3) and [Process Configuration](#page-129-5)

The integration time activity [Define Execution Manifest](#page-120-1) applies to application-

• Major inputs come from [SW Cluster Design Description](#page-116-3) (see chapter [2.9](#page-59-0)

• An integrator collects and specifies the information required to enable the execution manager to consistently start and stop the [Ex](#page-135-1)[ecutable](#page-135-1)s of the [Function Group](#page-11-8)s identified in a [SoftwareClus](#page-138-0)[ter](#page-138-0), see [\[TR\\_AMETH\\_00004\]](#page-72-1), [\[TR\\_AMETH\\_00022\]](#page-72-2), [\[TR\\_AMETH\\_00024\]](#page-73-0),

• Resulting work products are: [Execution Manifest](#page-126-0) with [Function Group](#page-127-3)

<span id="page-72-1"></span>**[TR\_AMETH\_00004]**{DRAFT} **Creation of the [Execution Manifest](#page-126-0)** dThe integrator activity [Define Execution Manifest](#page-120-1) specifies in the [Execution Manifest](#page-126-0) how the [Executable](#page-135-1)s of an [Adaptive Software](#page-11-1) are instantiated by means of OS

• Instantiation means to bind an (adaptive) [Executable](#page-135-1) to the context of specific

• A major part of the [Execution Manifest](#page-126-0) is the [Process Configura](#page-129-5)[tion](#page-129-5) defining the applicable start-up configurations, association to a [Function](#page-11-8)

• Different [Process](#page-137-0)es may start same [Executable](#page-135-1) with different start-up config-

• Further on, the [Execution Manifest](#page-126-0) may also define dependencies between

<span id="page-72-2"></span>**[TR\_AMETH\_00022]**{DRAFT} **Definition of [Function Group](#page-11-8) states** dThe [Func](#page-127-3)[tion Group Configuration](#page-127-3) defines [Function Group](#page-11-8)s as state-machines for a set of cohesive [Executable](#page-135-1) instances (i.e. [Process](#page-137-0)es) likely having run-time inter-

A [Function Group](#page-11-8) itself does not depend on [Process](#page-137-0)es, instead each [Process](#page-137-0) specifies it's association to exactly one [Function Group](#page-11-8) (i.e. the binding of [Process](#page-137-0)

[Process](#page-137-0)es for platform-level [Adaptive Software](#page-11-1) may use a standardized [Func](#page-11-8)[tion Group](#page-11-8) named "MachineFG" for dependencies on current [Machine](#page-135-2) state, see

73 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[TPS\_MANI\_01330] in [\[6\]](#page-8-5) for details.c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_METH\\_00203\)](#page-14-3)*

urations depending on the applicable [Function Group](#page-11-8) states.

<span id="page-73-0"></span>**[TR\_AMETH\_00024]**{DRAFT} **Instantiation of an (adaptive) [Executable](#page-135-1)** dDefine the instantiation of an (adaptive) [Executable](#page-135-1) for a specific purpose on a specific

An executable may be instantiated several times with different start-up behavior in arbitrary order. Multiple processes are needed if multiple instances of same executable

<span id="page-73-1"></span>**[TR\_AMETH\_00025]**{DRAFT} **Definition of the [Process](#page-137-0) start-up behavior** dFor each [Process](#page-137-0) the start-up behavior can depend on one or more states of same

Therefore, the [Process](#page-137-0) might have a different start-up behavior in one function group state compared to a second function group state. This behavior can e.g. vary in terms

If an (adaptive) [Executable](#page-135-1) shall run in multiple [Process](#page-137-0)es multiple [Function](#page-11-8)

<span id="page-73-2"></span>**[TR\_AMETH\_00026]**{DRAFT} **Definition of [Execution Manifest](#page-126-0)** dThe [Execu-](#page-126-0)

• the association to exactly one [Function Group](#page-11-8) with the dependencies on its

<span id="page-73-3"></span>**[TR\_AMETH\_00216]**{DRAFT} **Map [Process](#page-137-0)es to a particular [Machine](#page-135-2)** dThe [Pro](#page-129-5)[cess Configuration](#page-129-5) is [Machine](#page-135-2)-specific, in consequence the [Execution Man](#page-126-0)[ifest](#page-126-0) shall include a [Process](#page-137-0) to [Machine](#page-135-2) mapping.c*[\(RS\\_METH\\_00204,](#page-14-2) [RS\\_-](#page-14-3)*

74 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

of the scheduling priority or the execution dependencies to other processes.

[tion Manifest](#page-126-0) specifies the [Process Configuration](#page-129-5) with:

• the start-up configuration of the associated [Executable](#page-135-1)

• scheduling policies and deterministic client options

[Machine](#page-135-2) in terms of a [Process Configuration](#page-129-5).

[Group](#page-11-8)s may be effectivec*[\(RS\\_METH\\_00203\)](#page-14-3)*

[Function Group](#page-11-8) states

• dependencies to other processes

• timeouts and resource demand

[Function Group](#page-11-8).

c*[\(RS\\_METH\\_00203\)](#page-14-3)*

*[METH\\_00203\)](#page-14-3)*

shall run concurrently.c*[\(RS\\_METH\\_00203,](#page-14-3) [RS\\_METH\\_00077\)](#page-13-9)*

SW Cluster Integration

«TaskDefinition» Define Platform Module Configuration

> «Deliverable» Machine Manifest

«contributes»

[chine Manifest\)](#page-56-0).

• CRYPTO

• DLT = Log & Trace

«Artifact» Platform Module Configuration



-

«contributes»

-

«Deliverable» Software Cluster Description

«output» «output»

<span id="page-74-0"></span>**2.10.3 Create Platform Module Configuration**

[chine](#page-135-2)-specific [Platform Module Configuration](#page-128-2):

• COM = Communication Management

• GTS = (Global) Time Synchronization

• IAM = Identity Access Manager

• NM = Network Management

• IDS = Intrusion Detection System

• DoIP = Diagnostics over Internet Protocol

«TaskDefinition» Integrate Diagnostics

«input»

«Deliverable» Diagnostic Design

«Deliverable» Diagnostic Mappings for Adaptive SW

<span id="page-74-1"></span>**Figure 2.33: Software Cluster Integration (part 2)**

The integration time activity [Define Platform Module Configuration](#page-121-2) applies to platform-level [Adaptive Software](#page-11-1) and adds [Platform Module Configura](#page-128-2)[tion](#page-128-2) to the target [Machine Manifest](#page-109-5). [Define Platform Module Configu](#page-121-2)[ration](#page-121-2) is therefore closely related to [Define Machine Manifest](#page-109-4) (see [2.8](#page-56-0) [Ma-](#page-56-0)

Various [SoftwareCluster](#page-138-0)s for platform-level [Adaptive Software](#page-11-1) require a [Ma-](#page-135-2)

75 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«contributes»

 

«Deliverable» SW Cluster Design Description

-- AUTOSAR AP R22-11

«Deliverable» Adaptive Software Implementation

«TaskDefinition» Build SW for test environment

«input»

«Artifact» Diagnostic Manager Binary

«output»

• OS = Operating System

• PHM = Platform Health Management

platform-level) [Adaptive Software](#page-11-1).

time.

[fest\)](#page-72-0).

*[RS\\_METH\\_00203\)](#page-14-3)*

• UCM = Update and Configuration Management

<span id="page-75-0"></span>**2.10.4 Create or Finalize Service Instance Manifest**

whether a service instance is provided or consumed.

represents the run-time configuration of the platform module.

which is then associated to the [Software Cluster Description](#page-123-3).

The content of [Platform Module Configuration](#page-128-2) is platform module specific and

The integration time activity [Create or Finalize Service Instance Mani](#page-121-3)[fest](#page-121-3) configures the communication endpoints of application-level (and eventually also

• Major inputs come from [SW Cluster Design Description](#page-116-3) (see chapter [2.9](#page-59-0) [Software Cluster Design\)](#page-59-0) with [Service Instance Description](#page-118-2)s and [Ser](#page-119-4)[vice instance mapping](#page-119-4)s configured as per information available at design

**–** finalize the Service Instance ID in [Service Instance Description](#page-118-2)s as per applicable [Service Topology Description](#page-94-2) from [System](#page-93-2)

**–** enhance the [Service instance mapping](#page-119-4)s with the OS [Process](#page-137-0) as per [Process Configuration](#page-129-5) previously matching the mapped [Process](#page-98-2) [Design Description](#page-98-2) (see also chapter [2.10.2](#page-72-0) [Create Execution Mani-](#page-72-0)

[Topology Description](#page-93-2) (see also chapter [2.2](#page-27-0) [System Design\)](#page-27-0).

<span id="page-75-1"></span>**[TR\_AMETH\_00028]**{DRAFT} **Configuration of Service Instances** dBased on the [System Topology Description](#page-93-2) (preferably shared by OEM at system design time) an integrator defines instances of the deployed service interfaces and decides

In order to set up the service-oriented communication [Service Instance Mani-](#page-127-2)

E.g. for SOME/IP, an ID for each provided service instance is defined. This ID shall be unique in the vehicle (or if over-the-air communication is involved even beyond the vehicle). For required service instances SOME/IP allows to specify a required service instance ID (which of course should be provided somewhere).c*[\(RS\\_METH\\_00206,](#page-14-4)*

76 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[fest](#page-127-2) includes service discovery properties for search or offer criteria.

• An integrator specifies the [Service Instance Manifest](#page-127-2) with

• PER = Persistency

<span id="page-76-1"></span>**[TR\_AMETH\_00029]**{DRAFT} **Mapping of Service Instances to a [Machine](#page-135-2)** dProvided and required Service Instances are allocated to a [Machine](#page-135-2) that will host

This Service Instance to [Machine](#page-135-2) mapping actually considers the applicable communication connector of the [Machine](#page-135-2), which includes technology specific properties of

E.g. for SOME/IP, the TCP and IP configuration for the client and the server are de-

<span id="page-76-2"></span>**[TR\_AMETH\_00033]**{DRAFT} **Mapping of Service Instances to Ports of [Adap](#page-11-1)[tive Software](#page-11-1)** dService instances need to be mapped to their representation in the application-level (and eventually also platform-level) [Adaptive Software](#page-11-1) via the Service Instance to Port Prototype mapping, which specifies also the OS [Process](#page-137-0) of

This mapping decouples the service implementation from its configuration and allows the run-time tailoring of deployed [Adaptive Software](#page-11-1) to a concrete service topol-

Associate Diagnostic Mapping with Process Design: It may be necessary that different instances of a particular application software require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process

These mappings may be prepared during [Diagnostic Design](#page-105-4) related activities (see chapter [2.6](#page-48-0) [Diagnostic Design\)](#page-48-0) and finalized at Integrate Diagnostics, considering

resulting in now completely filled in [Diagnostic Mappings for Adaptive SW](#page-124-2).

77 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

scribed.c*[\(RS\\_METH\\_00206,](#page-14-4) [RS\\_METH\\_00203,](#page-14-3) [RS\\_METH\\_00078\)](#page-13-5)*

ogy.c*[\(RS\\_METH\\_00206,](#page-14-4) [RS\\_METH\\_00203,](#page-14-3) [RS\\_METH\\_00078\)](#page-13-5)*

the [Executable](#page-135-1)s implementing them.

the [Executable](#page-135-1) exposing the Port.

<span id="page-76-0"></span>**2.10.5 Integrate Diagnostics**

(Design) needs to be established.

• Map Diagnostic Clear Condition to Port(s)

• Map Diagnostic Enable Condition to Port(s)

• Map Diagnostic Generic Service to Port(s)

• Map Diagnostic Operation Cycle to Port(s)

• Map Diagnostic Security Level to Port(s)

• Map Diagnostic SW Service to Port(s)

• Map Diagnostic Memory Destination to Port(s)

• Map Diagnostic Service Data Identifier to Port(s)

• Map Diagnostic Event to Port(s)

• Map Diagnostic Indicator to Port(s)

communication endpoints.

<span id="page-77-0"></span>**[TR\_AMETH\_00213]**{DRAFT} **Relate diagnostic mappings to instances of Executables** dIt may be necessary that different instances of a particular application software (i.e., different Processes based on the very same Executable) require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process needs to be established. Since Processes at design do not

This assignment may be independent of the step of designing diagnostic mappings and may be done in a final extra step [\(Associate Diagnostic Mapping with Process Design\)](#page-122-1)

This step takes the partly filled in artifact [Diagnostic Mappings for Adaptive](#page-124-2) [SW](#page-124-2) and the artifact [Process Design Description](#page-98-2) as inputs and results in a completely filled in [Diagnostic Mappings for Adaptive SW](#page-124-2).c*[\(RS\\_METH\\_00207,](#page-14-1)*

78 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

exist, yet, the (meta) model element ProcessDesign may stand in as a proxy.

in [Integrate Diagnostics](#page-122-1).

*[RS\\_METH\\_00201,](#page-13-4) [RS\\_METH\\_00016\)](#page-12-13)*

<span id="page-78-0"></span>**2.11 Software Packaging**

SW Packaging

 

«Deliverable» Machine Manifest

«Deliverable» Update Campaign Description

«output»

«TaskDefinition» Specify update campaign

--

[Adaptive Methodology Library](#page-85-0) (see chapter [3.11\)](#page-129-1).

-

«Deliverable» Adaptive Software Package

«contributes»

[SW Package Description](#page-132-4)) that is at least partly standardized.

dle the logistics aspect of the software installation.

 

-

Figure [2.34](#page-78-1) gives an overview of the tasks and work products in scope of Software Packaging. Please find the detailed definitions of these tasks and work products in

> «Deliverable» Software Cluster Description

«Artifact» SW Package Description

<span id="page-78-1"></span>**Figure 2.34: Software Packaging**

The existence of the [SoftwareCluster](#page-138-0) (as outcome of [Software Cluster Integration\)](#page-69-0) by itself is not sufficient for installation. Actually, the [SoftwareCluster](#page-138-0) gets wrapped into an [Adaptive Software Package](#page-132-3) that comes with an own manifest format (the

The difference between the semantics of a [SoftwareCluster](#page-138-0) and the semantics of [Adaptive Software Package](#page-132-3) is that a [SoftwareCluster](#page-138-0) focuses on the structure of the software itself while the [Adaptive Software Package](#page-132-3) is created to han-

79 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«contributes»

«output» «output»

«contributes»

«TaskDefinition» Define SW Package AUTOSAR AP R22-11

«TaskDefinition» Build SW for target runtime environment

«input»

«Artifact» Adaptive Software Binary

«output»

«Artifact» Diagnostic Manager Binary

«Deliverable» Adaptive Software Implementation

Software Package

Software Cluster

Software Cluster Manifest

Software Cluster Signature

Software Package Signature

**Figure 2.35: Conceptual relation of [SoftwareCluster](#page-138-0) and [Software Package](#page-132-3)**

• [Define SW Package](#page-130-1) resulting in [Adaptive Software Package](#page-132-3) with [SW](#page-132-4) [Package Description](#page-132-4), [Adaptive Software Binary](#page-123-4) and [Diagnostic](#page-124-3)

see also [\[TR\\_AMETH\\_00006\]](#page-81-1), [\[TR\\_AMETH\\_00206\]](#page-81-2), [\[TR\\_AMETH\\_00218\]](#page-81-3),

• [Specify update campaign](#page-131-1) resulting in [Update Campaign Description](#page-133-1)

see also [\[TR\\_AMETH\\_00031\]](#page-80-0), [\[TR\\_AMETH\\_00223\]](#page-82-2), [\[TR\\_AMETH\\_00224\]](#page-80-1),

80 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Major activities are:

[Manager Binary](#page-124-3)

[\[TR\\_AMETH\\_00225\]](#page-84-0)

[\[TR\\_AMETH\\_00219\]](#page-82-0), [\[TR\\_AMETH\\_00222\]](#page-82-1)

• perform the actual software update

see also [\[TR\\_AMETH\\_00220\]](#page-83-1), [\[TR\\_AMETH\\_00221\]](#page-83-2)

Software Package Manifest

UCM4 reboot

SWP8

1

Vehicle Package

2 3

UCM2 reboot

**Figure 2.36: Conceptual view on an update campaign**

<span id="page-80-1"></span>**[TR\_AMETH\_00224]**{DRAFT} **Management of [Adaptive Software Package](#page-132-3)s** dOnce [SW Package Description](#page-132-4)s and SW package payload like [Adaptive](#page-123-4) [Software Binary](#page-123-4)s and [Diagnostic Manager Binary](#page-124-3) have been created, they are generally ready to be deployed via [Adaptive Software Package](#page-132-3) to dedicated

In order to do so, the [Adaptive Software Package](#page-132-3) may be stored, e.g., into a

The management of this repository of the [Adaptive Software Package](#page-132-3)s may be

Since the management of [Adaptive Software Package](#page-132-3)s is an immanent task of an OEM and will differ between the companies, this activity will not be detailed further.c

<span id="page-80-0"></span>**[TR\_AMETH\_00031]**{DRAFT} **Setting up an initial machine** dThe aim of this activity is to obtain a machine that is initially set up. 'Initially set up' means here, that the machine is able to upload and install additional software by means of [Adaptive Soft](#page-132-3)[ware Package](#page-132-3)s. For this purpose at least the Platform module UCM and dependent modules (like the diagnostic communication module) need to run on the initially set up

machine. Thus, this activity will (at least) include the following tasks:

by means of [Adaptive Software Package](#page-132-3)s.

• A selected Operating System for Adaptive Platform

1. Install the selected Operating System on the selected target (machine).

In order to be able to execute this activity, the following inputs are necessary:

• The configuration settings by means of the [Machine Manifest](#page-109-5)

2. Install all necessary Platform modules on top of the installed OS in order to be able to perform the upload and the installation of additional application software

81 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

SWP4 || SWP5

1

1

UCM3 restart

SWP1 || SWP2

adaptive [Machine](#page-135-2)s in the field.

supported by means of data bases.

*[\(RS\\_METH\\_00205\)](#page-14-5)*

1

SWP1 || SWP2

repository of packages located on a Back-end server.

1

UCM1 reboot

SWP3

2

AUTOSAR AP R22-11

VehicleRolloutStep

SoftwarePackageStep

UcmStep

• Possibly, design artifacts like the [Machine Design](#page-108-4)

means of [Adaptive Software Package](#page-132-3)s. This means that:

server in order to be accessible by the machines in the field.

tion modules which shall be installed

• Create a [SW Package Description](#page-132-4)

• Create the [Adaptive Software Package](#page-132-3)

[tion](#page-123-3), structure and model them

• Develop installation instructions

c*[\(RS\\_METH\\_00205,](#page-14-5) [RS\\_METH\\_00204\)](#page-14-2)*

<span id="page-81-0"></span>**2.11.1 Define SW Package**

[Binary](#page-124-3).

c*[\(RS\\_METH\\_00205\)](#page-14-5)*

egory

c*[\(RS\\_METH\\_00205\)](#page-14-5)*

[age](#page-132-3):

• The Executables of the Platform and Application modules which shall be installed

• Execution Manifests and Service Instance Manifests of the Platform and Applica-

• Possibly, diagnostic information by means of the [Diagnostic \(Machine\) Extract](#page-105-3) since the upload and installation process may use the diagnostic environment

<span id="page-81-1"></span>**[TR\_AMETH\_00006]**{DRAFT} **Deployment of the application software** dSoftware is deployed to a [Machine](#page-135-2) (i.e. to a particular Adaptive AUTOSAR Platform instance), by

1. associated software artifacts need to be compiled, built and added as SW package payload like [Adaptive Software Binary](#page-123-4)s and [Diagnostic Manager](#page-124-3)

2. [Adaptive Software Package](#page-132-3)s are provided by an OEM-specific Back-end

<span id="page-81-2"></span>**[TR\_AMETH\_00206]**{DRAFT} **Create a [Adaptive Software Package](#page-132-3)** dThe following activities/tasks are needed in order to obtain a [Adaptive Software Pack-](#page-132-3)

• Collect all software artifacts that belong to a [Software Cluster Descrip-](#page-123-3)

• Model dependencies between [Software Cluster Description](#page-123-3) of any cat-

• Manage the data base of [Adaptive Software Package](#page-132-3)s (of any category)

<span id="page-81-3"></span>**[TR\_AMETH\_00218]**{DRAFT} **Create an initial [SW Package Description](#page-132-4)** dThe main input for this step are the requirements of the OEM given by means of [SW Clus](#page-116-3)[ter Design Description](#page-116-3). Thus, this task is about to create an new [SW Package](#page-132-4)

82 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Description](#page-132-4) and to transfer the structure and the entries of the given [SW Clus](#page-116-3)[ter Design Description](#page-116-3) into the newly created [SW Package Description](#page-132-4).c

<span id="page-82-0"></span>**[TR\_AMETH\_00219]**{DRAFT} **Collect all software artifacts that belong to a [Soft](#page-138-0)[wareCluster](#page-138-0), structure and model them** dOn base of the [SW Cluster Design](#page-116-3) [Description](#page-116-3) of the newly created [SW Package Description](#page-132-4), this step includes

[Software Package](#page-132-3), also with respect to their versions

gated *Sub Software Clusters* and versions)

the [SW Package Description](#page-132-4)

issues will not be specified by AUTOSAR.

suppliers.c*[\(RS\\_METH\\_00205\)](#page-14-5)*

further aspects.

**–** Execute a receiving inspection (optional)

**–** Store incoming artifacts into a repository

• Collect belonging (software) artifacts of *Sub Software Cluster*s

**–** Identify necessary (software) artifacts in order to build the [Adaptive](#page-132-3)

**–** Check, whether there are deviations between the required and actual sets of *Sub Software Cluster*s (by means of the aggregated artifacts and versions), if necessary solve them and re-model the [SW Package Description](#page-132-4) ac-

**–** Check, whether there are discrepancies between the required and actual set of the (root) [Software Cluster Description](#page-123-3) (by means of its aggre-

**–** Collect belonging (software) artifacts of *Sub Software Cluster*s into separate baskets (*Sub Software Clusters*) in order to prepare the final step of creating

<span id="page-82-1"></span>**[TR\_AMETH\_00222]**{DRAFT} **Create the [Adaptive Software Package](#page-132-3)** dThe format of the [Adaptive Software Package](#page-132-3) as well as the update strategy, i.e., whether you go for a complete or a delta update are implementation specific. Both

Thus, this activity handles the compilation of [Software Cluster Description](#page-123-3)

Since AUTOSAR does not specify how the [Adaptive Software Package](#page-132-3) looks like, the breakdown of this activity into tasks is also specific to particular OEMs and their

<span id="page-82-2"></span>**[TR\_AMETH\_00223]**{DRAFT} **Manage the data base of [Software Cluster De](#page-123-3)[scription](#page-123-3)s (of any category)** dA general activity may be the management of the data base of [SoftwareCluster](#page-138-0)s with respect to all their versions, dependencies and

83 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and [SW Package Description](#page-132-4) into a [Adaptive Software Package](#page-132-3).

*[\(RS\\_METH\\_00205\)](#page-14-5)*

the following sub-tasks:

cordingly

c*[\(RS\\_METH\\_00205\)](#page-14-5)*

• Identify necessary (software) artifacts

It is assumed that this activity is also specific to particular OEMs/suppliers. Therefore a

<span id="page-83-1"></span>**[TR\_AMETH\_00220]**{DRAFT} **Model dependencies between [SoftwareCluster](#page-138-0)s of any category** dDependencies between [SoftwareCluster](#page-138-0)s of the same or different categories may already be given by the requirements of an OEM by means of a [SW Cluster Design Description](#page-116-3). Dependencies to [SoftwareCluster](#page-138-0)s are

Therefore, the respective [SW Cluster Design Description](#page-116-3) is will be one input

However, dependencies may change during the development process and the activity

Thus, this task describes the handling of dependencies by at least the following sub-

• Check, whether the dependencies between [Software Cluster Descrip](#page-123-3)[tion](#page-123-3)s of the same or different categories, given by the respective [SW Cluster](#page-116-3)

• Determine changes between the actual and required dependencies between

• If necessary, re-model the [SW Package Description](#page-132-4) in accordance with the

<span id="page-83-2"></span>**[TR\_AMETH\_00221]**{DRAFT} **Develop installation instructions** dInstallation instruction control the behavior of the UCM during the update of [Adaptive Software](#page-132-3) [Package](#page-132-3)s. Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation instructions are defined per [Software Cluster Descrip](#page-123-3)[tion](#page-123-3), independent of its category. For details, see [\[13,](#page-8-12) Specification of Update and

• Specify installation instructions per [Software Cluster Description](#page-123-3) (of any

The particular installation instructions are part of the [SW Package Description](#page-132-4).c

84 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

more fine-granular task structure will not be specified here.c*[\(RS\\_METH\\_00205\)](#page-14-5)*

specified by means of their identification (name) and version.

[Design Description](#page-116-3) are still valid

outcomes of the both tasks above

Thus, this task may includes the sub-tasks:

• Develop update campaigns (optional)

[Software Cluster Description](#page-123-3)s of any category

<span id="page-83-0"></span>**2.11.2 Specify update campaign**

for this activity.

tasks:

needs to consider it.

c*[\(RS\\_METH\\_00205\)](#page-14-5)*

Configuration Management].

category)

*[\(RS\\_METH\\_00205\)](#page-14-5)*

<span id="page-84-0"></span>**[TR\_AMETH\_00225]**{DRAFT} **Provision of [Adaptive Software Package](#page-132-3)s for machines in the field** dA Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access particular versions of particular [Adaptive Software Package](#page-132-3)s for upload, but also to provide

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the [Adaptive Software](#page-132-3) [Package](#page-132-3) as well as the update strategy are not specified. There will be differences in handling and procedures among OEMs and therefore, this activity will not be further

85 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

change sets of different versions of [Adaptive Software Package](#page-132-3)s.

subdivided.c*[\(RS\\_METH\\_00205\)](#page-14-5)*

<span id="page-85-0"></span>**3 Adaptive Methodology Library**

modeling the use cases in section [2.](#page-16-0)

<span id="page-85-1"></span>**3.1 High Level Architecture**

<span id="page-85-3"></span>**3.1.1.1 Define High Level Architecture**

*Task Definition* **Define High Level Architecture**

This includes:

<span id="page-85-4"></span>**3.1.1.2 Develop Function Architecture**

*Task Definition* **Develop Function Architecture**

Produces [Function Architecture](#page-88-2) 1

*Relation Type Related Element Mult. Note*

Architecture (see chapter [2.1\)](#page-18-0).

<span id="page-85-2"></span>**3.1.1 Tasks**

The Adaptive Methodology Library lists all work products and tasks that are used for

This chapter contains the definition of tasks and work products related to High Level

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* One or more E/E system architects evaluate and specify vehicle functions, features and

<span id="page-85-6"></span>**Table 3.1: Define High Level Architecture**

implementation on an abstract and platform-spanning level.

• Develop Abstract Platform Specification • Develop Vehicle Software Architecture • Develop Vehicle Hardware Architecture

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* An E/E system architect evaluates and specifies vehicle functions, features and requirements necessary for a specific vehicle E/E project or project family.

**Table 3.2: Develop Function Architecture**

86 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Describe vehicle functions disregarding their future implementation.

See also [\[TR\\_AMETH\\_00201\]](#page-20-2) *Relation Type Related Element Mult. Note*

<span id="page-85-5"></span>requirements necessary for a specific vehicle E/E project or project family and outline the future

*Brief Description* Define the High Level Architecture of a vehicle E/E system

• Develop Function Architecture

<span id="page-86-0"></span>**3.1.1.3 Develop Abstract Platform Specification**

*Relation Type Related Element Mult. Note*

<span id="page-86-1"></span>**3.1.1.4 Develop Vehicle Software Architecture**

the vehicle E/E system

entities and their interactions. See also [\[TR\\_AMETH\\_00202\]](#page-21-0) *Relation Type Related Element Mult. Note*

*Task Definition* **Develop Vehicle Software Architecture**

*Description* A software architect analyzes

Produces [Vehicle Software](#page-89-3)

[Architecture](#page-89-3)

[Specification](#page-88-3)

Produces [Abstract Platform](#page-88-3)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

implementation of vehicle functions and their interaction.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Describe a platform independent component model for vehicle functions and their interaction *Description* An E/E system architect evaluates vehicle functions (as defined in Function Architecture) and

<span id="page-86-3"></span><span id="page-86-2"></span>1

**Table 3.3: Develop Abstract Platform Specification**

*Brief Description* Provide a dedicated view of all AUTOSAR software entities and their communication relations within

necessary for a specific vehicle E/E project or project family)

model for vehicle functions and their interaction)

1

**Table 3.4: Develop Vehicle Software Architecture**

87 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• either the Function Architecture (defining vehicle functions, features and requirements

• either the Abstract Platform Specification (defining a platform independent component

and derives a corresponding Vehicle Software Architecture considering all AUTOSAR software

derives a platform independent (and likely coarse grained) component model outlining the future

This activity defines an abstract view on the overall system of a vehicle E/E project.

*Task Definition* **Develop Abstract Platform Specification**

<span id="page-87-0"></span>**3.1.1.5 Develop Vehicle Hardware Architecture**

*Brief Description* Define the ECU topology for a vehicle E/E system

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Definition of the High Level Architecture of a vehicle E/E system

and platform-spanning level.

• Function Architecture

• Abstract Platform Specification • Vehicle Software Architecture • Vehicle Hardware Architecture

Elements are:

*Kind* ARXML and non-AUTOSAR artifacts

Consumed by [Define System Topology](#page-91-2) 1 Consumed by [Identify Software Cluster](#page-90-4) 1

[Software Architecture](#page-89-3) *Relation Type Related Element Mult. Note*

*Description* An E/E system architect defines the ECUs and communication infrastructure for a vehicle E/E

<span id="page-87-4"></span>1

**Table 3.5: Develop Vehicle Hardware Architecture**

*Description* The High Level Architecture considers vehicle functions, features and requirements necessary for a

Extended By [Abstract Platform Specification,](#page-88-3) [Function Architecture,](#page-88-2) [Vehicle Hardware Architecture,](#page-89-4) [Vehicle](#page-89-3)

**Table 3.6: High Level Architecture**

88 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-87-3"></span>specific vehicle E/E project or project family and outlines the future implementation on an abstract

These ECUs are designed to host the software entities from Vehicle Software Architecture and consider the required HW resources for AP (Machines), CP (ECU-Instances) and communication

*Task Definition* **Develop Vehicle Hardware Architecture**

system.

Produces [Vehicle Hardware](#page-89-4)

<span id="page-87-2"></span>**3.1.2.1 High Level Architecture**

*Deliverable* **High Level Architecture**

<span id="page-87-1"></span>**3.1.2 Work Products**

infrastructure.

[Architecture](#page-89-4)

<span id="page-88-0"></span>**3.1.2.2 Function Architecture**

*Artifact* **Function Architecture**

*Kind* non-AUTOSAR artifacts Extends [High Level Architecture](#page-87-3)

Produced by [Develop Function](#page-85-6)

*Kind* ARXML

Extends [High Level Architecture](#page-87-3)

Produced by [Develop Abstract Platform](#page-86-2)

[Specification](#page-86-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* The Function Architecture consists of a function network representing functionalities that are needed

1

**Table 3.7: Function Architecture**

*Brief Description* Description of a platform independent component model for vehicle functions and their interaction

<span id="page-88-3"></span>non-AUTOSAR software entities or as hardware entities.

1

**Table 3.8: Abstract Platform Specification**

89 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• abstract components disregarding their future implementation as AUTOSAR AP / CP /

• communication endpoints based on abstract PortInterface descriptions (see

These functionalities may be realized in software or hardware or as a mix of both.

*Brief Description* Description of vehicle functions disregarding their future implementation.

<span id="page-88-2"></span>to execute particular vehicle functions.

See also [\[TR\\_AMETH\\_00201\]](#page-20-2)

*Relation Type Related Element Mult. Note*

[Architecture](#page-85-6)

<span id="page-88-1"></span>**3.1.2.3 Abstract Platform Specification**

*Artifact* **Abstract Platform Specification**

*Description* The Abstract Platform Specification identifies

*Relation Type Related Element Mult. Note*

[\[TR\\_AMETH\\_00001\]](#page-20-1))

<span id="page-89-0"></span>**3.1.2.4 Vehicle Software Architecture**

*Artifact* **Vehicle Software Architecture**

*Kind* ARXML

Extends [High Level Architecture](#page-87-3)

Produced by [Develop Vehicle Software](#page-86-3)

[Architecture](#page-86-3)

<span id="page-89-1"></span>**3.1.2.5 Vehicle Hardware Architecture**

*Artifact* **Vehicle Hardware Architecture**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture *Brief Description* Description of the AUTOSAR component model for vehicle functions and their interaction

*Description* The Vehicle Software Architecture provides a dedicated view of all AUTOSAR software entities and their communication relation within the vehicle E/E system. With:

• the communication between software components.

<span id="page-89-4"></span>1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* The Vehicle Hardware Architecture defines the ECUs and communication infrastructure for an

1

**Table 3.10: Vehicle Hardware Architecture**

This chapter contains the definition of tasks and work products related to [System De-](#page-27-0)

90 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

These ECUs are designed to host the software entities from Vehicle Software Architecture and consider the required HW resources for AP (Machines), CP (ECU-Instances) and communication

**Table 3.9: Vehicle Software Architecture**

See also [\[TR\\_AMETH\\_00202\]](#page-21-0)

*Brief Description* Description of the ECU topology for a vehicle E/E system

vehicle E/E system.

*Relation Type Related Element Mult. Note*

infrastructure. *Kind* ARXML and non-AUTOSAR artifacts

[Architecture](#page-87-4)

Extends [High Level Architecture](#page-87-3)

<span id="page-89-2"></span>**3.2 System Design**

[sign](#page-27-0) (see chapter [2.2\)](#page-27-0).

Produced by [Develop Vehicle Hardware](#page-87-4)

*Relation Type Related Element Mult. Note*

<span id="page-89-3"></span>• AUTOSAR software components of the Adaptive Platform (AP-SWCs), • AUTOSAR software components of the Classic Platform (CP-SWCs),

• AUTOSAR software compositions with arbitrary combinations of AP- and/or CP- SWCs,

<span id="page-90-0"></span>**3.2.1 Tasks**

<span id="page-90-1"></span>**3.2.1.1 Define Global Time**

*Task Definition* **Define Global Time**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

deployed on a specific Machine.

software clusters on an ECU.

*Relation Type Related Element Mult. Note*

Consumes [High Level Architecture](#page-87-3) 1

[Description](#page-116-3)

Produces [SW Cluster Design](#page-116-3)

*Brief Description* Define software clusters as major building blocks in the (sub)system software architecture *Description* Identify and outline software clusters as per information available at system design time.

1

**Table 3.13: Identify Software Cluster**

91 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Define the vehicle-wide wake-up and sleep behavior of Networks

AP-Machines in a vehicle. *Relation Type Related Element Mult. Note*

*Description* It may be necessary that several ECUs in a vehicle E/E system need to act in concert while

**Table 3.11: Define Global Time**

*Description* Typically an OEM provides the network configuration with all configuration settings that are relevant

<span id="page-90-6"></span>1

**Table 3.12: Define Network Management**

for the network management functional clusters across all connected CP-ECU-Instances and

<span id="page-90-4"></span>We shall/may group software components into software clusters with the intention to deploy the

• For CP this is an optional grouping to facilitate the mapping of SWCs to ECU-Instances. • For AP this is a mandatory grouping of SWCs taking part in the build of executables to be

<span id="page-90-5"></span>executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected CP-ECU-Instances and AP-Machines need to synchronize to same time bases.

*Brief Description* Define the vehicle-wide time synchronization of ECUs.

*Relation Type Related Element Mult. Note*

Produces [Global Time Description](#page-92-4) 1

<span id="page-90-2"></span>**3.2.1.2 Define Network Management**

*Task Definition* **Define Network Management**

Produces [Network Management](#page-93-4)

<span id="page-90-3"></span>**3.2.1.3 Identify Software Cluster**

*Task Definition* **Identify Software Cluster**

[Description](#page-93-4)

<span id="page-91-0"></span>**3.2.1.4 Define System Topology**

*Task Definition* **Define System Topology**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

and their communication needs. This includes:

• Specify the network of services

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Define the communication between AP and CP SWCs via signal/service translation

See also [\[TR\\_AMETH\\_00207\]](#page-34-1) and [\[TR\\_AMETH\\_00208\]](#page-34-0)

*Description* The background of this activity is the request to enable service oriented communication across

messages (and vice versa, as required for Adaptive Platform (AP))

1

1

**Table 3.15: Define Signal to Service Translation**

92 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR platforms even in use cases where the Classic Platform (CP) does not fully comply to

In such cases the signal based communication defined for CP needs to be translated into SOME/IP

*Relation Type Related Element Mult. Note*

Consumes [High Level Architecture](#page-87-3) 1 In/out [Function Group Description](#page-93-3) 1

[Description](#page-94-1)

[Description](#page-94-2)

[Description](#page-93-2)

<span id="page-91-1"></span>**3.2.1.5 Define Signal to Service Translation**

*Task Definition* **Define Signal to Service Translation**

SOME/IP.

[Description](#page-112-2)

Consumes [Service Interface](#page-112-2)

Produces [Signal to Service](#page-94-3)

*Relation Type Related Element Mult. Note*

[Translation Description](#page-94-3)

In/out [Network Endpoint](#page-94-1)

In/out [Service Topology](#page-94-2)

In/out [System Topology](#page-93-2)

*Brief Description* Define sub-systems with the required functionalities and their communication needs

*Description* Refine the Vehicle Software Architecture and define sub-systems with the required functionalities

<span id="page-91-2"></span>• Specify groups for distributed but coherent functionality.

1

1

<span id="page-91-3"></span>1

**Table 3.14: Define System Topology**

• Specify the network connectivity for the involved communication clusters

<span id="page-92-0"></span>**3.2.2 Work Products**

<span id="page-92-1"></span>**3.2.2.1 System Design**

*Deliverable* **System Design**

*Description* Elements are:

*Kind* ARXML

*Kind* ARXML Extends [System Design](#page-92-3)

<span id="page-92-2"></span>**3.2.2.2 Global Time Description**

*Artifact* **Global Time Description**

<span id="page-92-3"></span>Architecture.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

• Network Management Description

• Signal to Service Translation Description

Extended By [Global Time Description,](#page-92-4) [Network Management Description,](#page-93-4) [Signal to Service Translation](#page-94-3)

<span id="page-92-4"></span>**Table 3.16: System Design**

• Global Time Description

[Description,](#page-94-3) [System Topology Description](#page-93-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Description* It may be necessary that several ECUs in a vehicle E/E system need to act in concert while

**Table 3.17: Global Time Description**

93 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Definition of the vehicle-wide time synchronization of ECUs.

*Relation Type Related Element Mult. Note*

Produced by [Define Global Time](#page-90-5) 1

Descriptions

*Relation Type Related Element Mult. Note*

*Brief Description* The System Design represents a - preferably platform specific - sub-system derived from High Level

• System Topology Description, enhanced by intial versions of SW Cluster Design

executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected CP-ECU-Instances and AP-Machines need to synchronize to same time bases.

<span id="page-93-0"></span>**3.2.2.3 Network Management Description**

*Artifact* **Network Management Description**

*Kind* ARXML Extends [System Design](#page-92-3)

*Kind* ARXML

*Kind* ARXML

Extends [System Design](#page-92-3)

Consumed by [Define provided and](#page-113-3)

Produced by [Define Network](#page-90-6)

AP-Machines in a vehicle.

*Relation Type Related Element Mult. Note*

[Management](#page-90-6)

<span id="page-93-1"></span>**3.2.2.4 System Topology Description**

*Artifact* **System Topology Description**

includes:

[Description](#page-94-2)

In/out [Define System Topology](#page-91-2) 1

*Artifact* **Function Group Description**

Extends [System Topology Description](#page-93-2)

In/out [Define System Topology](#page-91-2) 1

*Relation Type Related Element Mult. Note*

[required service instances](#page-113-3)

coherent functionality.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design *Brief Description* Definition of the vehicle-wide wake-up and sleep behavior of Networks

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Contribution of Function Group Descriptions to System Topology

<span id="page-93-2"></span>• Function Group Description • Network Endpoint Description • Service Topology Description

*Brief Description* Definition of sub-systems with the required functionalities and their communication needs *Description* Definition of sub-systems with the required functionalities and their communication needs. This

Extended By [Function Group Description,](#page-93-3) [Machine Design,](#page-108-4) [Network Endpoint Description,](#page-94-1) [Service Topology](#page-94-2)

<span id="page-93-3"></span>1

*Description* This extends the System Topology Description with the functional grouping of distributed but

**Table 3.20: Function Group Description**

94 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.19: System Topology Description**

*Description* Typically an OEM provides the network configuration with all configuration settings that are relevant

<span id="page-93-4"></span>1

**Table 3.18: Network Management Description**

for the network management functional clusters across all connected CP-ECU-Instances and

*Artifact* **Network Endpoint Description**

Extends [System Topology Description](#page-93-2)

In/out [Define System Topology](#page-91-2) 1 Consumed by [Define Machine Design](#page-107-4) 1

*Artifact* **Service Topology Description**

Extends [System Topology Description](#page-93-2)

Consumed by [Define provided and](#page-113-3)

In/out [Define System Topology](#page-91-2) 1

*Relation Type Related Element Mult. Note*

and their instantiation.

*Relation Type Related Element Mult. Note*

[required service instances](#page-113-3)

<span id="page-94-0"></span>**3.2.2.5 Signal to Service Translation Description**

*Artifact* **Signal to Service Translation Description**

*Relation Type Related Element Mult. Note*

side

Produced by [Define Signal to Service](#page-91-3)

[Translation](#page-91-3)

*Kind* ARXML Extends [System Design](#page-92-3)

*Kind* ARXML

*Kind* ARXML

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design *Brief Description* Contribution of Network Endpoint Descriptions to System Topology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Definition of the communication between AP and CP SWCs via signal/service translation

the Classic Platform (CP) does not fully comply to SOME/IP.

See also [\[TR\\_AMETH\\_00207\]](#page-34-1) and [\[TR\\_AMETH\\_00208\]](#page-34-0)

*Description* This is related to service oriented communication across AUTOSAR platforms in use cases where

1

**Table 3.23: Signal to Service Translation Description**

95 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

In such cases the Signal to Service Translation Description defines how the signal based communication defined for CP shall be translated into SOME/IP messages (and vice versa, as

This includes the mapping of elements of AP-based ServiceInterfaces to elements of corresponding elements of CP-based SenderReceiverInterfaces, ClientServerInterfaces and TriggerInterfaces considering the context with a PDU or Ethernet-socket on CP side and a Service Instance on AP

required for Adaptive Platform (AP)) in the context of an individual Service Instance.

*Brief Description* Contribution of Service Topology Descriptions to System Topology

*Description* This extends the System Topology Description with the details about network connectivity.

<span id="page-94-2"></span><span id="page-94-1"></span>**Table 3.21: Network Endpoint Description**

*Description* This extends the System Topology Description with the details about (technology specific) services

<span id="page-94-3"></span>1

**Table 3.22: Service Topology Description**

<span id="page-95-0"></span>**3.3 Application Design**

[Design](#page-39-0) (see chapter [2.4\)](#page-39-0).

<span id="page-95-1"></span>**3.3.1 Tasks**

This chapter contains the definition of tasks and work products related to [Application](#page-39-0)

*Description* The executable can contain an arbitrary hierarchy of composition and atomic software components.

multiple instantiation of software components on all nesting levels.

**Table 3.24: Define Executable with enclosed SW Composition**

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

<span id="page-95-5"></span>1

**Table 3.25: Define Interaction with Applications**

96 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Executables can be of category application-level or platform-level.

<span id="page-95-4"></span>• The atomic adaptive software components contain the actual functionality of the executable.

Executables may have a flat software composition. In this case the executable contains just one

Executables may have a hierarchical software composition. In this case the executable contains a nested set-up of composition and atomic software components. This includes the possibility of

<span id="page-95-2"></span>**3.3.1.1 Define Executable with enclosed SW Composition**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Describe the (service oriented) communication endpoints of Executable instances

*Brief Description* Describe an Executable containing one or more software components

atomic adaptive software component.

*Relation Type Related Element Mult. Note*

Consumes [SW Component Design](#page-99-2) 1 Produces [Executable Description](#page-99-3) 1

<span id="page-95-3"></span>**3.3.1.2 Define Interaction with Applications**

*Description* The communication endpoint context consists of

*Relation Type Related Element Mult. Note*

*Task Definition* **Define Interaction with Applications**

Consumes [Process Design Description](#page-98-2) 1

[Description](#page-100-3)

Produces [SW Interaction Description](#page-100-4) 1

Consumes [SW Composition](#page-100-3)

*Task Definition* **Define Executable with enclosed SW Composition**

<span id="page-96-0"></span>**3.3.1.3 Define Interaction with Functional Clusters**

*Brief Description* Describe how Executables access functional clusters *Description* The functional cluster access point context consists of

*Relation Type Related Element Mult. Note*

Consumes [Process Design Description](#page-98-2) 1

[Description](#page-100-3)

Produces [SW Interaction Description](#page-100-4) 1

<span id="page-96-1"></span>**3.3.1.4 Define SW-Component Design**

*Task Definition* **Define SW Component Design**

and ports.

[Description](#page-112-2)

Produces [SW Component Design](#page-99-2) 1

Consumes [Functional Cluster Interface](#page-98-3) [Description](#page-98-3)

Consumes [Service Interface](#page-112-2)

*Relation Type Related Element Mult. Note*

Consumes [SW Composition](#page-100-3)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Brief Description* Describe an (adaptive) software component with its ports

*Description* Adaptive software components communicate via service interfaces.

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

<span id="page-96-3"></span>1

**Table 3.26: Define Interaction with Functional Clusters**

The related ports follow the standardized service proxy/skeleton patterns:

1

1

**Table 3.27: Define SW Component Design**

97 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-96-2"></span>• a RPort is used, if the software component requires a service interface. • a PPort is used, if the software component provides a service interface.

Adaptive software components may communicate with functional clusters via dedicated interfaces

Besides that adaptive software components may use the functional cluster API as specified in SWS.

*Task Definition* **Define Interaction with Functional Clusters**

<span id="page-97-0"></span>**3.3.1.5 Define Process Design**

*Task Definition* **Define Process Design**

<span id="page-97-1"></span>**3.3.2 Work Products**

*Kind* ARXML

*Brief Description* Define design time proxies for OS processes

*Relation Type Related Element Mult. Note*

Consumes [Executable Description](#page-99-3) 1 Produces [Process Design Description](#page-98-2) 1

<span id="page-97-2"></span>**3.3.2.1 Application Design Description**

*Deliverable* **Application Design Description**

*Brief Description* Container of elements related to Application Design

*Relation Type Related Element Mult. Note*

[service instances to](#page-114-1) [contained executables](#page-114-1)

Consumed by [Associate content elements](#page-115-3) 1 Consumed by [Develop Adaptive Software](#page-101-5) 1

Consumed by [Map provided and required](#page-114-1)

• Executable Description

*Description* Elements related to Application Design are

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

**–** SW Port Description

• Process Design Description

<span id="page-97-3"></span>**–** Functional Cluster Port Description

Extended By [DEXT,](#page-105-3) [Diagnostic Contribution Description,](#page-106-3) [Executable Description,](#page-99-3) [Function Group Configuration,](#page-127-3)

1

**Table 3.29: Application Design Description**

98 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Interaction Description,](#page-100-4) [SW to Diagnostics Interaction Description](#page-107-5)

[Platform Module Configuration,](#page-128-2) [Process Design Description,](#page-98-2) [SW Component Design,](#page-99-2) [SW](#page-100-4)

**–** SW Composition Description

map service instances to port instances).

<span id="page-97-4"></span>need a process proxy at design time: the Process Design.

*Description* Executables are started by processes. Since processes will be defined only at integration time we

**Table 3.28: Define Process Design**

The Process Design allows to distinguish different instances of Executables at design time (e.g. at

<span id="page-98-0"></span>**3.3.2.2 Functional Cluster Interface Description**

*Brief Description* Description of the standardized functional cluster interfaces

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

time - before an Integrator has defined the actual Process).

• the API to be used on C++ level

• the available dedicated interfaces to be used in ports of software components.

<span id="page-98-3"></span><span id="page-98-2"></span>1

**Table 3.30: Functional Cluster Interface Description**

*Description* This element stands in as a proxy for a Process at the time when it does not yet exist (i.e., at design

1

1

**Table 3.31: Process Design Description**

99 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The Process Design allows to distinguish different instances of Executables at design time.

*Deliverable* **Functional Cluster Interface Description**

*Description* The SWS of the functional clusters define

*Relation Type Related Element Mult. Note*

*Brief Description* Description of a Proxy for a Process at design time

*Relation Type Related Element Mult. Note*

*Kind* ARXML and SWS

Consumed by [Define SW Component](#page-96-2) [Design](#page-96-2)

<span id="page-98-1"></span>**3.3.2.3 Process Design Description**

*Deliverable* **Process Design Description**

Extends [Application Design Description](#page-97-3)

Consumed by [Define Interaction with](#page-95-5)

Consumed by [Define Interaction with](#page-96-3)

Produced by [Define Process Design](#page-97-4) 1 Consumed by [Associate content elements](#page-115-3) 1 Consumed by [Define Execution Manifest](#page-120-1) 1

[Applications](#page-95-5)

[Functional Clusters](#page-96-3)

*Kind* ARXML

<span id="page-99-0"></span>**3.3.2.4 Executable Description**

*Artifact* **Executable Description**

Extended By [SW Composition Description](#page-100-3) Extends [Application Design Description](#page-97-3)

Consumed by [Define Process Design](#page-97-4) 1

Produced by [Define Executable with](#page-95-4)

<span id="page-99-1"></span>**3.3.2.5 SW Component Design**

*Artifact* **SW Component Design**

*Kind* ARXML

*Relation Type Related Element Mult. Note*

[enclosed SW Composition](#page-95-4)

*Kind* ARXML

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Description of an Executable containing one or more software components

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Description* The description of an Adaptive software components identifies ports:

*Brief Description* Describe an (adaptive) software component with its ports

<span id="page-99-2"></span>skeleton patterns:

interfaces and ports.

in SWS.

*Relation Type Related Element Mult. Note*

[enclosed SW Composition](#page-95-4)

Extends [Application Design Description](#page-97-3)

Produced by [Define SW Component](#page-96-2) [Design](#page-96-2)

Consumed by [Define Executable with](#page-95-4)

*Description* The executable can contain an arbitrary hierarchy of composition and atomic software components.

1

**Table 3.32: Executable Description**

1

1

**Table 3.33: SW Component Design**

100 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Executables can be of category application-level or platform-level.

<span id="page-99-3"></span>The atomic adaptive software components contain the actual functionality of the executable.

• Ports for communication via service interfaces follow the standardized service proxy/

**–** a RPort is used, if the software component requires a service interface. **–** a PPort is used, if the software component provides a service interface. • Adaptive software components may communicate with functional clusters via dedicated

• Besides that adaptive software components may use the functional cluster API as specified

<span id="page-100-0"></span>**3.3.2.6 SW Composition Description**

*Artifact* **SW Composition Description**

*Kind* ARXML

Extends [Executable Description](#page-99-3)

Consumed by [Define Interaction with](#page-95-5)

Consumed by [Define Interaction with](#page-96-3)

<span id="page-100-1"></span>**3.3.2.7 SW Interaction Description**

*Artifact* **SW Interaction Description**

Extended By [SW to Diagnostics Interaction Description](#page-107-5)

[Applications](#page-95-5)

*Relation Type Related Element Mult. Note*

[Functional Clusters](#page-96-3)

<span id="page-100-2"></span>**3.4 Adaptive Software Implementation**

[tion of Adaptive Software](#page-45-0) (see chapter [2.5\)](#page-45-0).

Extends [Application Design Description](#page-97-3)

Produced by [Define Interaction with](#page-95-5)

Produced by [Define Interaction with](#page-96-3)

*Description* This considers

*Kind* ARXML

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Description of a (hierarchical) software component for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

• the access points to functional clusters In both cases the the port context consists of

*Brief Description* Describe how Executables access ports of application-level and platform-level software

<span id="page-100-4"></span>• the (service oriented) communication ports of Executables

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

1

1

**Table 3.35: SW Interaction Description**

This chapter contains the definition of tasks and work products related to [Implementa-](#page-45-0)

101 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-100-3"></span>atomic adaptive software component.

*Relation Type Related Element Mult. Note*

[Functional Clusters](#page-96-3)

[Applications](#page-95-5)

*Description* Executables may have a flat software composition. In this case the executable contains just one

multiple instantiation of software components on all nesting levels.

1

1

**Table 3.34: SW Composition Description**

Executables may have a hierarchical software composition. In this case the executable contains a nested set-up of composition and atomic software component. This includes the possibility of

<span id="page-101-0"></span>**3.4.1 Tasks**

<span id="page-101-1"></span>**3.4.1.1 Develop Adaptive Software**

*Task Definition* **Develop Adaptive Software**

beforehand.

[Description](#page-97-3)

[Implementation](#page-101-4)

<span id="page-101-3"></span>**3.4.2.1 Adaptive Software Implementation**

*Deliverable* **Adaptive Software Implementation**

Consumes [Application Design](#page-97-3)

Produces [Adaptive Software](#page-101-4)

<span id="page-101-2"></span>**3.4.2 Work Products**

*Kind*

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation *Brief Description* Activities related to the development of application-level and/or platform-level Adaptive Software *Description* The development of application-level and/or platform-level Adaptive Software can start when the

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

Extended By [Adaptive Software Build Configuration,](#page-103-4) [Adaptive Software Generated Item,](#page-102-3) [Adaptive Software](#page-102-5)

1

1

**Table 3.37: Adaptive Software Implementation**

102 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Container of elements related to Adaptive Software Implementation

<span id="page-101-4"></span>• Adaptive Software Source Code • Adaptive Software Object Code • Adaptive Software Generated Item • Adaptive Software Build Configuration

[Object Code,](#page-102-5) [Adaptive Software Source Code](#page-102-4)

*Description* Elements related to Adaptive Software Implementation are

*Relation Type Related Element Mult. Note*

Produced by [Develop Adaptive Software](#page-101-5) 1

[environment](#page-129-4)

[environment](#page-119-5)

Consumed by [Build SW for target runtime](#page-129-4)

Consumed by [Build SW for test](#page-119-5)

**Table 3.36: Develop Adaptive Software**

sub-activities like analysis, design, implementation or test.

[\[TR\\_AMETH\\_00015\]](#page-46-3) and , [\[TR\\_AMETH\\_00020\]](#page-47-0)

<span id="page-101-5"></span>adaptive (service) interfaces have been defined. This software development may include several

See also [\[TR\\_AMETH\\_00002\]](#page-45-1), [\[TR\\_AMETH\\_00012\]](#page-46-1), [\[TR\\_AMETH\\_00013\]](#page-46-0), [\[TR\\_AMETH\\_00014\]](#page-46-2),

The most important outcome of this activity are either source-code or object-code artifacts, depending on whether or not the developer knows the Adaptive Software Build Configuration

<span id="page-102-0"></span>**3.4.2.2 Adaptive Software Source Code**

*Artifact* **Adaptive Software Source Code**

Extends [Adaptive Software Implementation](#page-101-4)

<span id="page-102-1"></span>**3.4.2.3 Adaptive Software Object Code**

*Artifact* **Adaptive Software Object Code**

Extends [Adaptive Software Implementation](#page-101-4)

<span id="page-102-2"></span>**3.4.2.4 Adaptive Software Generated Item**

*Artifact* **Adaptive Software Generated Item**

Extends [Adaptive Software Implementation](#page-101-4)

*Relation Type Related Element Mult. Note*

*Description* This is the compiler result.

*Kind* Object Code

*Brief Description* Generated Code

*Kind* Generated Code

*Brief Description* Object Code (i.e. the compiled source code)

code will be delivered.

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

*Brief Description* Source Code

*Kind* Source Code

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

the build of the executable, the source code will be delivered directly.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

<span id="page-102-3"></span>**Table 3.39: Adaptive Software Object Code**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

For service interfaces this is: proxy/skeleton header and implementation.

**Table 3.40: Adaptive Software Generated Item**

103 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* This includes generated Header Files (and implementations) for Adaptive Interfaces

This may include also SOME/IP Serialization Source Code.

**Table 3.38: Adaptive Software Source Code**

<span id="page-102-4"></span>In case the integrator is completely responsible for the compilation of the software components and

<span id="page-102-5"></span>In case the integrator is not responsible for the compilation of the software components, the object

*Description* This includes the SW component source code and a main function per Executable.

<span id="page-103-0"></span>**3.4.2.5 Adaptive Software Build Configuration**

<span id="page-103-4"></span>platform implementation specific.

*Relation Type Related Element Mult. Note*

<span id="page-103-3"></span>**3.5.1.1 Define Diagnostic Contribution Description**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Describe the Diagnostic Contribution applicable for a specific Software Cluster

*Description* Specify what content of a DEXT shall be used in the Diagnostic Manager tailored for the Executables and Processes in a specific Software Cluster.

<span id="page-103-5"></span>1

**Table 3.42: Define Diagnostic Contribution Description**

104 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Define Diagnostic Contribution Description**

*Relation Type Related Element Mult. Note*

Consumes [DEXT](#page-105-3) 1

[Description](#page-106-3)

Produces [Diagnostic Contribution](#page-106-3)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

*Description* The Build Chain Configuration contains the used compiler and linker settings. These settings are

**Table 3.41: Adaptive Software Build Configuration**

This chapter contains the definition of tasks and work products related to [Diagnostic](#page-48-0)

*Artifact* **Adaptive Software Build Configuration**

Extends [Adaptive Software Implementation](#page-101-4)

*Brief Description* Build scripts

*Kind* Build scripts

<span id="page-103-1"></span>**3.5 Diagnostic Design**

[Design](#page-48-0) (see chapter [2.6\)](#page-48-0).

<span id="page-103-2"></span>**3.5.1 Tasks**

<span id="page-104-0"></span>**3.5.1.2 Define Diagnostic Interface Description**

*Description* Covers the below listed Diagnostic Interface kinds:

*Relation Type Related Element Mult. Note*

[Description](#page-106-2)

<span id="page-104-1"></span>**3.5.1.3 Provide DEXT for Application Set-up**

This includes all activities to

*Relation Type Related Element Mult. Note*

Produces [DEXT](#page-105-3) 1

*Task Definition* **Provide DEXT for Application Set-up**

Produces [Diagnostic Interface](#page-106-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Description of Diagnostic Interfaces in scope of adaptive (application) software

> <span id="page-104-2"></span>• DiagnosticConditionInterface • DiagnosticDataIdentifierInterface. • DiagnosticDTCInformationInterface.

• DiagnosticEventInterface • DiagnosticIndicatorInterface • DiagnosticMonitorInterface

• DiagnosticOperationCycleInterface • DiagnosticSecurityLevelInterface • DiagnosticServiceValidationInterface

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collect the diagnostic resources and mappings for adaptive (application) software

/ operation cycles) and add them to DEXT.

(see also [\[TR\\_AMETH\\_00212\]](#page-51-0)).

to be used in the diagnostic ports of adaptive (application) software.

<span id="page-104-3"></span>1

**Table 3.43: Define Diagnostic Interface Description**

*Description* Collect the applicable DEXT content specified during Application Design and/or Diagnostic Design and/or Software Cluster Design and/or Software Cluster Integration.

**Table 3.44: Provide DEXT for Application Set-up**

105 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• specify diagnostic resources (like e.g. diagnostic data identifiers / enable conditions / events

• specify diagnostic mappings of diagnostic resources to adaptive software port instances

*Task Definition* **Define Diagnostic Interface Description**

<span id="page-105-0"></span>**3.5.2 Work Products**

*Kind* ARXML

*Artifact* **DEXT**

*Description* Specify

*Kind* ARXML

Produced by [Provide DEXT for](#page-104-3)

Consumed by [Define Diagnostic](#page-103-5)

Consumed by [Associate Diagnostic](#page-116-4)

<span id="page-105-2"></span>**3.5.2.2 Diagnostic Extract (DEXT)**

<span id="page-105-1"></span>**3.5.2.1 Diagnostic Design**

*Deliverable* **Diagnostic Design**

*Description* Diagnostic-Design includes

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design

Manager of a specific Software Cluster.

1

**Table 3.45: Diagnostic Design**

Extended By [DEXT,](#page-105-3) [Diagnostic Contribution Description,](#page-106-3) [Diagnostic Interface Description](#page-106-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collection of diagnostic descriptions as defined in TPS DEXT and TPS Manifest

<span id="page-105-3"></span>• diagnostic properties and

operation cycles) and

Extended By [SW to Diagnostics Interaction Description](#page-107-5)

[Application Set-up](#page-104-3)

Extends [Application Design Description,](#page-97-3) [Diagnostic Design](#page-105-4) *Relation Type Related Element Mult. Note*

[Contribution Description](#page-103-5)

• the Diagnostic Extract (DEXT) specifying diagnostic resources and diagnostic mappings • the Diagnostic-Contribution-Description for a concrete tailoring of DEXT for the Diagnostic

• diagnostic resources (like e.g. diagnostic data identifiers / enable conditions / events /

• diagnostic mappings of diagnostic resources to adaptive software port instances (represented at design-time by SW-to-Diagnostics-Interaction-Description as an early form of Diagnostic-Mappings-for-Adaptive-SW to be finalized at Software-Cluster-Integration)

1

1

**Table 3.46: DEXT**

106 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-105-4"></span>• Diagnostic-Interface-Descriptions

*Brief Description* Collection of all artifacts in scope of a specific Diagnostic Design

*Relation Type Related Element Mult. Note*

[Address and Contribution](#page-116-4)

Consumed by [Integrate Diagnostics](#page-122-1) 1

<span id="page-106-0"></span>**3.5.2.3 Diagnostic Contribution Description**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collection of DEXT-elements applicable for a specific Software Cluster

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design

• DiagnosticConditionInterface • DiagnosticDataIdentifierInterface. • DiagnosticDTCInformationInterface.

• DiagnosticEventInterface • DiagnosticIndicatorInterface • DiagnosticMonitorInterface

*Relation Type Related Element Mult. Note*

• DiagnosticOperationCycleInterface • DiagnosticSecurityLevelInterface • DiagnosticServiceValidationInterface

to be used in the diagnostic ports of adaptive (application) software.

1

**Table 3.48: Diagnostic Interface Description**

107 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* This is a collection of references to DEXT-elements in scope of the Diagnostic Manager of a specific

<span id="page-106-3"></span><span id="page-106-2"></span>1

**Table 3.47: Diagnostic Contribution Description**

*Artifact* **Diagnostic Contribution Description**

Software Cluster

<span id="page-106-1"></span>**3.5.2.4 Diagnostic Interface Description**

*Artifact* **Diagnostic Interface Description**

*Brief Description* Description of diagnostic interfaces *Description* Specify diagnostic interfaces of kind

Extends [Application Design Description,](#page-97-3) [Diagnostic Design](#page-105-4) *Relation Type Related Element Mult. Note*

[Contribution Description](#page-103-5)

*Kind* ARXML

*Kind* ARXML

Extends [Diagnostic Design](#page-105-4)

Produced by [Define Diagnostic Interface](#page-104-2) [Description](#page-104-2)

Produced by [Define Diagnostic](#page-103-5)

<span id="page-107-0"></span>**3.5.2.5 SW to Diagnostics Interaction Description**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Describe how Executables access diagnostic ports of adaptive (application) software *Description* This considers diagnostic ports in (adaptive) Executables (i.e. ports instantiating diagnostic

The complete port instance context consists of

<span id="page-107-5"></span>• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

**Table 3.49: SW to Diagnostics Interaction Description**

This chapter contains the definition of tasks and work products related to [Machine](#page-53-0)

<span id="page-107-4"></span>1

**Table 3.50: Define Machine Design**

108 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

*Description* Define and configure the network communication of a prospective machine • consider the network connections • Configure the service discovery

Extends [Application Design Description,](#page-97-3) [DEXT,](#page-105-3) [Diagnostic Mappings for Adaptive SW,](#page-124-2) [SW Interaction](#page-100-4)

*Artifact* **SW to Diagnostics Interaction Description**

interfaces).

[Description](#page-100-4)

*Relation Type Related Element Mult. Note*

*Kind* ARXML

<span id="page-107-1"></span>**3.6 Machine Design**

[Design](#page-53-0) (see chapter [2.7\)](#page-53-0).

<span id="page-107-3"></span>**3.6.1.1 Define Machine Design**

*Task Definition* **Define Machine Design**

Consumes [Network Endpoint](#page-94-1)

[Description](#page-94-1)

In/out [Machine Design](#page-108-4) 1

*Brief Description* Description of a design time proxy for a Machine

See also [\[TR\\_AMETH\\_00021\]](#page-54-1) *Relation Type Related Element Mult. Note*

<span id="page-107-2"></span>**3.6.1 Tasks**

<span id="page-108-0"></span>**3.6.2 Work Products**

<span id="page-108-1"></span>**3.6.2.1 Machine Design**

*Kind* ARXML

*Deliverable* **Machine Design**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

*Description* Define and configure the network communication of a prospective machine • consider the network connections • Configure the service discovery

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

1

<span id="page-108-5"></span>**Table 3.51: Machine Design**

*Description* Definition of the resources available on an ECU-HW. It mainly contains a description of hardware

**Table 3.52: ECU Resource Description**

This chapter contains the definition of tasks and work products related to [Machine](#page-56-0)

109 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

elements/entities (like physical memory sections or peripherals, pins, hardware connections). The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself.

The ECU Resource Description is a deliverable of the ECU-HW manufacturer/provider.

*Brief Description* Description of a design time proxy for a Machine

Extends [Machine Manifest,](#page-109-5) [System Topology Description](#page-93-2) *Relation Type Related Element Mult. Note*

> [service instances to](#page-114-1) [contained executables](#page-114-1)

*Brief Description* Definition of the resources available on an ECU-HW.

*Relation Type Related Element Mult. Note*

Consumed by [Define Machine Manifest](#page-109-4) 1

In/out [Define Machine Design](#page-107-4) 1 Consumed by [Associate content elements](#page-115-3) 1 Consumed by [Define Machine Manifest](#page-109-4) 1

Consumed by [Map provided and required](#page-114-1)

<span id="page-108-2"></span>**3.6.2.2 ECU Resource Description**

*Deliverable* **ECU Resource Description**

*Kind* ARXML

<span id="page-108-3"></span>**3.7 Machine Manifest**

[Manifest](#page-56-0) (see chapter [2.8\)](#page-56-0).

<span id="page-108-4"></span>See also [\[TR\\_AMETH\\_00021\]](#page-54-1)

<span id="page-109-0"></span>**3.7.1 Tasks**

<span id="page-109-1"></span>**3.7.1.1 Define Machine Manifest**

*Task Definition* **Define Machine Manifest**

*Brief Description* Create a Machine Manifest

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

resources and adds platform module configurations.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

Extended By [Machine Design,](#page-108-4) [Machine Description,](#page-110-5) [Platform Module Configuration](#page-128-2)

*Description* The Machine Manifest considers the configuration for the communication from Machine Design, links to ECU resources and adds platform module configurations.

**Table 3.54: Machine Manifest**

110 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-109-5"></span>See also [\[TR\\_AMETH\\_00214\]](#page-58-1), [\[TR\\_AMETH\\_00215\]](#page-58-2), [\[TR\\_AMETH\\_00217\]](#page-57-2), [\[TR\\_AMETH\\_00019\]](#page-57-0),

<span id="page-109-4"></span>applications or service instances.

[\[TR\\_AMETH\\_00023\]](#page-58-0) *Relation Type Related Element Mult. Note*

[\[TR\\_AMETH\\_00023\]](#page-58-0)

*Relation Type Related Element Mult. Note*

In/out [Define Machine Manifest](#page-109-4) 1 Consumed by [Define Execution Manifest](#page-120-1) 1

Consumes [ECU Resource Description](#page-108-5) 1 Consumes [Machine Design](#page-108-4) 1 In/out [Machine Manifest](#page-109-5) 1 Produces [Machine Description](#page-110-5) 1

<span id="page-109-2"></span>**3.7.2 Work Products**

<span id="page-109-3"></span>**3.7.2.1 Machine Manifest**

*Deliverable* **Machine Manifest**

*Brief Description* Machine Manifest

*Kind* ARXML

*Description* Describe the configuration content of a Machine, which do not depend on deployment information of

**Table 3.53: Define Machine Manifest**

This considers the configuration for the communication from Machine Design, links to ECU

See also [\[TR\\_AMETH\\_00214\]](#page-58-1), [\[TR\\_AMETH\\_00215\]](#page-58-2), [\[TR\\_AMETH\\_00217\]](#page-57-2), [\[TR\\_AMETH\\_00019\]](#page-57-0),

<span id="page-110-0"></span>**3.7.2.2 Machine Description**

*Artifact* **Machine Description**

*Brief Description* Machine Description

Extends [Machine Manifest](#page-109-5)

*Kind* ARXML

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

<span id="page-110-3"></span>**3.8.1.1 Aggregatie Service Interfaces (for reducing the bus load)**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Description* In this optional task, it is possible to define coarse-grained service interfaces, which are used for network communication with the help of a service interface mapping.

<span id="page-110-4"></span>1

**Table 3.56: Aggregate Service Interfaces for reducing the bus load**

111 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The service interface mapping maps the fine-grained service interfaces to the coarse-grained

Alternatively, if the service interface mapping would result in a name clash due to equal names of some elements of the service interfaces, then the elements can be mapped by using the service

*Task Definition* **Aggregate Service Interfaces for reducing the bus load**

service interfaces.

[Description](#page-112-2)

Produces [Service Interface Mapping](#page-112-3) 1

interface element mapping. *Relation Type Related Element Mult. Note*

*Brief Description* Aggregate service interfaces to a coarse-grained service interface.

<span id="page-110-5"></span>instances or applications.

*Relation Type Related Element Mult. Note*

Produced by [Define Machine Manifest](#page-109-4) 1

<span id="page-110-1"></span>**3.8 Service Interface Design**

[terface Design\)](#page-36-0) (see chapter [2.3\)](#page-36-0).

In/out [Service Interface](#page-112-2)

<span id="page-110-2"></span>**3.8.1 Tasks**

*Description* Description of deployment content for the configuration of the machine, independent of any service

**Table 3.55: Machine Description**

This chapter contains the definition of tasks and work products related to [Service In-](#page-36-0)

<span id="page-111-0"></span>**3.8.1.2 Define Data Types (for the Adaptive Platform)**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

• Already existing data types can be reused.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

defined as platform data types by AUTOSAR.

*Description* Data types, which are required for the Adaptive Platform (AP) Instance. Some of these may be

The AP Data Types are used for specifying data elements in service interfaces.

<span id="page-111-5"></span>5

112 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Define the service interfaces that are used for the header file generation.

header file generation can be defined.

*Relation Type Related Element Mult. Note*

which are not already defined by AUTOSAR.

necessary data type mapping sets.

*Relation Type Related Element Mult. Note*

In/out [Datatypes for the Adaptive](#page-111-5) [Platform](#page-111-5)

<span id="page-111-1"></span>**3.8.1.3 Define Service Interface**

*Task Definition* **Define Service Interface**

Consumes [Datatypes for the Adaptive](#page-111-5) [Platform](#page-111-5)

[Description](#page-112-2)

<span id="page-111-3"></span>**3.8.2.1 Datatypes for the Adaptive Platform**

*Brief Description* Definition of data types for the Adaptive Platform

*Deliverable* **Datatypes for the Adaptive Platform**

In/out [Service Interface](#page-112-2)

<span id="page-111-2"></span>**3.8.2 Work Products**

*Kind* ARXML

*Brief Description* Define a set of AP data types for a specific project, which are not already defined by AUTOSAR. *Description* Select or define a set of data types, which are required for the Adaptive Platform (AP) Instance, but

The AP Data Types are used for specifying DataElements in service interfaces.

<span id="page-111-6"></span>1

**Table 3.57: Define Datatypes for the Adaptive Platform**

*Description* Define service interfaces by defining events, methods and fields. Additionally, a namespace for the

<span id="page-111-4"></span>1

1

**Table 3.58: Define Service Interface**

• Standardized data types can be used as input in order to copy and refine them.

The focus is on the definition of application data types, (C++) implementation data types and the

*Task Definition* **Define Datatypes for the Adaptive Platform**

4

1

**Table 3.59: Datatypes for the Adaptive Platform**

*Description* Service interfaces can consist of events, methods and fields and are the basis for the generation of

1

1

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design *Brief Description* Mapping from fine-grained service interfaces to coarse-grained service interface.

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained

5

113 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

In case of an element mapping, this work product contains the mapping of the elements of

**Table 3.60: Service Interface Description**

In addition, the namespace used for the header file generation can be defined.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Brief Description* Definition of adaptive service interfaces with events, methods and fields.

<span id="page-112-2"></span>header files for a software component.

*Relation Type Related Element Mult. Note*

[Interfaces for reducing the](#page-110-4)

[required service instances](#page-113-3)

<span id="page-112-1"></span>**3.8.2.3 Service Interface (Element) Mapping**

<span id="page-112-3"></span>service interfaces.

*Relation Type Related Element Mult. Note*

interfaces.

Extends [Service Interface Description](#page-112-2)

*Kind* ARXML

*Artifact* **Service Interface Mapping**

*Deliverable* **Datatypes for the Adaptive Platform**

Consumed by [Define Service Interface](#page-111-4) 1

<span id="page-112-0"></span>**3.8.2.2 Service Interface Description**

*Deliverable* **Service Interface Description**

Extended By [Service Interface Mapping](#page-112-3)

[bus load](#page-110-4)

In/out [Define Service Interface](#page-111-4) 1

[Translation](#page-91-3)

In/out [Aggregate Service](#page-110-4)

Consumed by [Define SW Component](#page-96-2) [Design](#page-96-2)

Consumed by [Define Signal to Service](#page-91-3)

Consumed by [Define provided and](#page-113-3)

*Kind* ARXML

[Adaptive Platform](#page-111-6)

In/out [Define Datatypes for the](#page-111-6)

*Relation Type Related Element Mult. Note*

4

1

**Table 3.61: Service Interface Mapping**

This chapter contains the definition of tasks and work products related to [Software](#page-59-0)

*Artifact* **Service Interface Mapping**

<span id="page-113-0"></span>**3.9 Software Cluster Design**

[Cluster Design](#page-59-0) (see chapter [2.9\)](#page-59-0).

<span id="page-113-1"></span>**3.9.1 Tasks**

[bus load](#page-110-4)

[Interfaces for reducing the](#page-110-4)

<span id="page-113-2"></span>**3.9.1.1 Define provided and required service instances**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design *Brief Description* Define the service instances and configure their search or offer criteria

The configuration of service instances includes

*Description* A service interface can be instantiated several times for different purposes resulting in several

• there can be provided service instances (server) if the functionality of a service interface is

• define the transport layer (e.g. SOME/IP) and configure the binding of a service interface to this transport layer (for the service interface and its elements, i.e. events, methods and

• define the transport layer specific service identification and configure the service discovery,

**–** search criteria for required service instances (for SOME/IP, the required service instance IDs and required service interface version needs to be defined; also,

**–** offer criteria for provided service instances (for SOME/IP, the provided service

The service deployment and instance IDs need to be defined system-wide unambiguously. In consequence the service deployment and instance configuration may be prepared during software

• there can be required service instances (client) in case a service is required.

required event groups can/shall be specified).

instance IDs need to defined).

cluster design and finalized during software cluster integration.

1

1

1

5

114 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Define provided and required service instances**

<span id="page-113-3"></span>provided,

fields).

including

*Relation Type Related Element Mult. Note*

[Description](#page-112-2)

[Description](#page-94-2)

[Description](#page-93-2)

Consumes [Service Interface](#page-112-2)

Consumes [Service Topology](#page-94-2)

Consumes [System Topology](#page-93-2)

service instances.

Produced by [Aggregate Service](#page-110-4)

4

1

<span id="page-114-1"></span>1

**Table 3.62: Define provided and required service instances**

<span id="page-114-0"></span>**3.9.1.2 Map provided and required service instances to contained executables**

*Description* This mapping is needed in order to ensure an unambiguous relationship between all local service

instance to the corresponding application port in process (design) context.

1

1

**Table 3.63: Map provided and required service instances to contained executables**

115 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

instances on the network (e.g. SOME/IP service instances).

port of the software cluster's Black box of contained SW.

instances within the application (represented by software component ports) and the service

Only when the application design is available this can be finnalized with a mapping of service

For software cluster design this can be prepared by associating the service instance to a delegation

*Task Definition* **Map provided and required service instances to contained executables** *Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design *Brief Description* Define mapping of service instance to a port in executable instance context

*Task Definition* **Define provided and required service instances**

*Relation Type Related Element Mult. Note*

[Description](#page-97-3)

Consumes [Black box of contained SW](#page-117-2) 1 Consumes [Machine Design](#page-108-4) 1

[Description](#page-118-2)

Produces [Service instance mapping](#page-119-4) 1

Produces [Service Deployment](#page-118-3)

Produces [Service Instance](#page-118-2)

Consumes [Application Design](#page-97-3)

Consumes [Service Instance](#page-118-2)

[Description](#page-118-3)

[Description](#page-118-2)

<span id="page-115-0"></span>**3.9.1.3 Outline SW Cluster Design**

*Task Definition* **Outline SW Cluster Design**

*Brief Description* Outline SW Cluster Design

work flow.

Produces [Black box of contained SW](#page-117-2) 1

[Description](#page-116-3)

<span id="page-115-1"></span>**3.9.1.4 Associate content elements**

*Task Definition* **Associate content elements**

registered.

[Description](#page-97-3)

Consumes [Machine Design](#page-108-4) 1 Consumes [Process Design Description](#page-98-2) 1

[elements](#page-117-3)

Consumes [Application Design](#page-97-3)

Produces [Associated uploadable](#page-117-3)

Produces [SW Cluster Design](#page-116-3)

*Relation Type Related Element Mult. Note*

*Brief Description* Associate content elements to a software cluster

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Description* Outline SW Cluster Design covers the basic set-up of a SW Cluster Design Description:

phase what needs to be installed together.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

executable software via Process Design Descriptions.

*Description* One of the most prominent contents of a SW Cluster Design Description is the reference to the

be applied (see task Associate Diagnostic Address and Contribution).

1

1

**Table 3.65: Associate content elements**

116 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-115-2"></span>• Specify the SW Cluster Design Description container itself.

• optionally Associate Diagnostic Address and Contribution • optionally Associate content elements currently known.

1

<span id="page-115-3"></span>**Table 3.64: Outline SW Cluster Design**

• Specify the Black box of contained SW identifying the communication endpoints in SW Cluster Design Description likely before any Application Design activities are started. • Dependencies between SW Cluster Design Description allow to describe in early design

The detailed content may be added in random order at a later point of time as per individual design

An important aspect of a SW Cluster Design Description is the question what diagnostic extract shall

Besides that Associate content elements takes care that all required uploadable elements in scope of SW Cluster Design Description (like Machine Design, Process Design Description etc.) are

<span id="page-116-0"></span>**3.9.1.5 Associate Diagnostic Address and Contribution**

what diagnostic address shall be applied.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

that might represent such a driving function.

may therefore cover multiple driving functions.

that may be specified in arbitrary work flows.

*Relation Type Related Element Mult. Note*

[Address and Contribution](#page-116-4)

Produced by [Identify Software Cluster](#page-90-4) 1 Produced by [Outline SW Cluster Design](#page-115-2) 1

Extended By [Associated uploadable elements,](#page-117-3) [Black box of contained SW,](#page-117-2) [Service instance mapping](#page-119-4)

1

**Table 3.67: SW Cluster Design Description**

117 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* An important aspect of a SW Cluster Design Description is the question what diagnostic extract and

<span id="page-116-4"></span>1

**Table 3.66: Associate Diagnostic Address and Contribution**

*Description* The software cluster was identfied during system-design as a building block in the software topology

<span id="page-116-3"></span>of a sub-system. This may cover one or more application-level and/or platform-level software

The software entities that can be deployed in the field typically represent some sort of more or less self-contained driving function. We use SW Cluster Design Description for the design of software

Please note that SW Cluster Design Description supports an arbitrary complexity of software and

The SW Cluster Design Description covers various design aspects of a deployable software entity

See task Associate content elements for other items associated to the software cluster.

*Task Definition* **Associate Diagnostic Address and Contribution**

*Brief Description* Associate Diagnostic Address and Contribution

*Relation Type Related Element Mult. Note*

Consumes [Diagnostic Design](#page-105-4) 1

[Description](#page-116-3)

<span id="page-116-2"></span>**3.9.2.1 SW Cluster Design Description**

*Deliverable* **SW Cluster Design Description**

*Brief Description* Software Cluster Design Description

entities.

Produces [SW Cluster Design](#page-116-3)

<span id="page-116-1"></span>**3.9.2 Work Products**

*Kind* ARXML

Produced by [Associate Diagnostic](#page-116-4)

<span id="page-117-0"></span>**3.9.2.2 Associated uploadable elements**

*Artifact* **Associated uploadable elements**

registered.

Produced by [Associate content elements](#page-115-3) 1

Extends [SW Cluster Design Description](#page-116-3)

<span id="page-117-1"></span>**3.9.2.3 Black box of contained SW**

*Artifact* **Black box of contained SW**

Extends [SW Cluster Design Description](#page-116-3)

Consumed by [Map provided and required](#page-114-1)

Produced by [Outline SW Cluster Design](#page-115-2) 1

*Relation Type Related Element Mult. Note*

[service instances to](#page-114-1) [contained executables](#page-114-1)

*Kind* ARXML

*Kind* ARXML

*Brief Description* Content elements associated to a software cluster

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

<span id="page-117-3"></span>executable software via Process Design Descriptions.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Brief Description* Black box of the SW cluster's ports exposed to the outside world.

*Description* One of the most prominent contents of a SW Cluster Design Description is the reference to the

be applied (see task Associate Diagnostic Address and Contribution).

**Table 3.68: Associated uploadable elements**

*Description* Black box of contained SW outlines the communication endpoints as delegation ports (representing

level - typically before the actual Application Design Description is available.

1

**Table 3.69: Black box of contained SW**

118 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-117-2"></span>the exposed ports of the enclosed software of SW Cluster Design Description) on an early design

An important aspect of a SW Cluster Design Description is the question what diagnostic extract shall

Besides that Associate content elements takes care that all required uploadable elements in scope of SW Cluster Design Description (like Machine Design, Process Design Description etc.) are

<span id="page-118-0"></span>**3.9.2.4 Service Deployment Description**

*Artifact* **Service Deployment Description**

Extends [Service Instance Description](#page-118-2)

<span id="page-118-1"></span>**3.9.2.5 Service Instance Description**

*Deliverable* **Service Instance Description**

Extended By [Service Deployment Description](#page-118-3)

Produced by [Define provided and](#page-113-3)

Consumed by [Create or Finalize Service](#page-121-3)

Consumed by [Map provided and required](#page-114-1)

Produced by [Define provided and](#page-113-3)

*Kind* ARXML

*Kind* ARXML

*Brief Description* Deployment configuration for a service interface

*Relation Type Related Element Mult. Note*

[required service instances](#page-113-3)

*Brief Description* Definition and configuration of the service instances

*Relation Type Related Element Mult. Note*

[required service instances](#page-113-3)

[Instance Manifest](#page-121-3)

[service instances to](#page-114-1) [contained executables](#page-114-1)

service instances are specified. See also [\[TR\\_AMETH\\_00005\]](#page-63-1)

See also [\[TR\\_AMETH\\_00027\]](#page-63-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Description* Description of deployment configuration with respect to a transport layer for a service interface.

<span id="page-118-3"></span><span id="page-118-2"></span>1

**Table 3.70: Service Deployment Description**

*Description* Required as well as provided service instances are defined and configured as per transport layer.

1

1

1

**Table 3.71: Service Instance Description**

119 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

For the configuration, the search criteria for required service instances and offer criteria for provided

For SOME/IP, service interface ID, message IDs and event groups are defined.

<span id="page-119-0"></span>**3.9.2.6 Service Instance Mapping**

*Artifact* **Service instance mapping**

Extends [SW Cluster Design Description](#page-116-3)

Produced by [Map provided and required](#page-114-1)

Consumed by [Create or Finalize Service](#page-121-3)

*Relation Type Related Element Mult. Note*

[service instances to](#page-114-1) [contained executables](#page-114-1)

[Instance Manifest](#page-121-3)

<span id="page-119-1"></span>**3.10 Software Cluster Integration**

<span id="page-119-3"></span>**3.10.1.1 Build SW for test environment**

*Task Definition* **Build SW for test environment**

Consumes [Adaptive Software](#page-101-4)

In/out [Adaptive Software Glue](#page-128-3) [Code](#page-128-3)

*Relation Type Related Element Mult. Note*

[Implementation](#page-101-4)

Produces [Adaptive Software Binary](#page-123-4) 1 Produces [Diagnostic Manager Binary](#page-124-3) 1

tent package Software Cluster Integration (see chapter [2.10\)](#page-69-0).

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-119-5"></span>1

1

**Table 3.73: Build SW for test environment**

120 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Kind* ARXML

<span id="page-119-2"></span>**3.10.1 Tasks**

*Brief Description Description*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

instances on the network (e.g. SOME/IP service instances).

port of the software cluster's Black box of contained SW.

*Description* This mapping is needed in order to ensure an unambiguous relationship between all local service

instance to the corresponding application port in process (design) context.

1

1

**Table 3.72: Service instance mapping**

This chapter contains the definition of tasks and work products related to method con-

<span id="page-119-4"></span>instances within the application (represented by software component ports) and the service

Only when the application design is available this can be finnalized with a mapping of service

For software cluster design this can be prepared by associating the service instance to a delegation

*Brief Description* Binding of service instances to ports in instance context

**SPEM briefDescription + description:**

—————————————————–

<span id="page-120-0"></span>**3.10.1.2 Define Execution Manifest**

*Task Definition* **Define Execution Manifest**

middleware libraries.

*Brief Description Description*

Build executable based on one or more software components.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Together with the main function, the executable is build.

*Relation Type Related Element Mult. Note*

Consumes [Machine Manifest](#page-109-5) 1 Consumes [Process Design Description](#page-98-2) 1 Produces [Execution Manifest](#page-126-0) 1

**SPEM briefDescription + description:**

—————————————————–

\* Define Execution Dependencies:

\*\* for platform-level software to MachineFG

\*\* to function group states

process and its placeholder during the design phase.

gram arguments, environment variable settings etc.

(i.e. Processes) likely having run-time interdependencies.

and stop an Executable

Define Process:

The software components are linked together with the serialization code and necessary

<span id="page-120-1"></span>**Table 3.74: Define Execution Manifest**

Specify the information required to enable the execution manager to consistently start

\* Define the instantiation of executables. An executable can be instantiated several

\* Associate Process with Process Design: Establish a 1:1 relation between a actual

\* Define Function Groups as state-machines for a set of cohesive Executable instances

\*\* between processes: e.g. the currently considered process shall start/stop depending

\* Define Startup Configuration: Besides execution dependencies this considers pro-

121 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

times (e.g. with different startup parameters) resulting in different processes.

on the stet of another process (to enforce a start-up or shut-down sequence)

<span id="page-121-0"></span>**3.10.1.3 Define Platform Module Configuration**

*Relation Type Related Element Mult. Note*

Define the Machine-specific configuration settings for DoIP.

<span id="page-121-1"></span>**3.10.1.4 Create or Finalize Service Instance Manifest**

*Task Definition* **Create or Finalize Service Instance Manifest**

*Relation Type Related Element Mult. Note*

[Description](#page-118-2)

Consumes [Service instance mapping](#page-119-4) 1 Produces [Service Instance Manifest](#page-127-2) 1

**Create or Finalize Service Instance Manifest**

Define the Machine-specific configuration settings for the NM module.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-121-3"></span>1

**Table 3.76: Create or Finalize Service Instance Manifest**

The service deployment and instance IDs need to be defined system-wide unambigu-

122 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-121-2"></span>1

**Table 3.75: Define Platform Module Configuration**

Configure the operating system, e.g. the resource groups and the timer granularity can

Define the Machine-specific configuration settings for the Log and Trace func-

*Task Definition* **Define Platform Module Configuration**

[Configuration](#page-128-2)

**SPEM briefDescription + description:** Define Platform Module Configuration —————————————————–

*Brief Description Description*

be defined.

tional cluster.

*Brief Description Description*

ously.

Consumes [Service Instance](#page-118-2)

Produces [Platform Module](#page-128-2)

In consequence, the service deployment and instance configuration may be prepared

during software cluster design, and finalized during software cluster integration.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-122-1"></span>1

**Table 3.77: Integrate Diagnostics**

It may be necessary that different instances of a particular application software require different diagnostic mappings. Therefore, a relation between a particular diagnostic

These mappings may be prepared during Diagnostic Design activities and final-

123 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-122-0"></span>**3.10.1.5 Integrate Diagnostics**

*Task Definition* **Integrate Diagnostics**

Produces [Diagnostic Mappings for](#page-124-2)

Integrate Diagnostics

*Relation Type Related Element Mult. Note*

Associate Diagnostic Mapping with Process Design:

mapping and a particular Process (Design) needs to be established.

Consumes [Diagnostic Design](#page-105-4) 1

[Adaptive SW](#page-124-2)

**SPEM briefDescription + description:**

—————————————————–

ized at Integrate Diagnostics, considering \* Map Diagnostic Clear Condition to Port(s) \* Map Diagnostic Enable Condition to Port(s)

\* Map Diagnostic Generic Service to Port(s)

\* Map Diagnostic Memory Destination to Port(s) \* Map Diagnostic Operation Cycle to Port(s) \* Map Diagnostic Security Level to Port(s)

\* Map Diagnostic Service Data Identifier to Port(s)

\* Map Diagnostic Event to Port(s)

\* Map Diagnostic Indicator to Port(s)

\* Map Diagnostic SW Service to Port(s)

*Brief Description Description*

<span id="page-123-0"></span>**3.10.2 Work Products**

*Brief Description Description Kind*

ARXML

diagnostic address.

*Brief Description Description*

same diagnostic address.

<span id="page-123-2"></span>**3.10.2.2 Adaptive Software Binary**

*Artifact* **Adaptive Software Binary**

<span id="page-123-1"></span>**3.10.2.1 Software Cluster Description**

*Deliverable* **Software Cluster Description**

Software Cluster Description

—————————————————–

—————————————————–

[Instance Manifest](#page-127-2) *Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

update and to enable the execution of update campaigns.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Extended By [Diagnostic Mappings for Adaptive SW,](#page-124-2) [Execution Manifest,](#page-126-0) [Platform Module Configuration,](#page-128-2) [Service](#page-127-2)

<span id="page-123-3"></span>**Table 3.78: Software Cluster Description**

Thus, from an UCM point of view, the term Software Cluster identifies a bundle of software artifacts that are uploaded together in order to be installed by the UCM. In general, a Software Cluster may contain Executable(s), Execution Manifest(s), Service Instance Manifest(s), Machine Manifest(s) and other development artifacts. It should be mentioned, that a Software Cluster may be structured into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of

Otherwise, the term Software Cluster may also refer to a set of installed software entities (processes that run executables, data or manifests) which form a logical group and which are addressable by the diagnostic management by a shared

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software entities addressed by the

<span id="page-123-4"></span>5

124 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

4

1

1

The executable can contain an arbitrary hierarchy of software components.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-124-3"></span>1

1

**Table 3.80: Diagnostic Manager Binary**

<span id="page-124-2"></span>5

125 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The software components contain the functionality of the executable. Executables can be of category application-level or platform-level.

**Table 3.79: Adaptive Software Binary**

*Artifact* **Adaptive Software Binary**

Extends [Adaptive Software Package](#page-132-3)

Produced by [Build SW for target runtime](#page-129-4)

Produced by [Build SW for test](#page-119-5)

[environment](#page-129-4)

[environment](#page-119-5)

—————————————————–

—————————————————–

<span id="page-124-0"></span>**3.10.2.3 Diagnostic Manager Binary**

*Artifact* **Diagnostic Manager Binary**

Extends [Adaptive Software Package](#page-132-3)

Produced by [Build SW for target runtime](#page-129-4)

Produced by [Build SW for test](#page-119-5)

[environment](#page-129-4)

[environment](#page-119-5)

*Relation Type Related Element Mult. Note*

<span id="page-124-1"></span>**3.10.2.4 Diagnostic Mappings for Adaptive SW**

*Deliverable* **Diagnostic Mappings for Adaptive SW**

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

Executable containing one or more software components

*Kind*

ARXML

*Brief Description Description Kind*

*Brief Description Description*

4

**Table 3.81: Diagnostic Mappings for Adaptive SW**

This task covers the mapping of a diagnostic clear condition (defined as part of the diagnostic protocol) to one or more service port instances of a particular executable

This task covers the mapping of a diagnostic enable condition (as part of the diagnostic

This task covers the mapping of a diagnostic event (as part of the diagnostic protocol)

This task covers the mapping of diagnostic service instances (defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

This task covers the mapping of a diagnostic indicator (defined as part of the diagnostic

This task covers the mapping of a diagnostic memory destination (defined as part of the diagnostic protocol) to one or more service ports of a particular executable

126 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

protocol) to one or more service ports of a particular executable instance.

protocol) to one or more service ports of a particular executable instance.

to one or more service ports of a particular executable instance.

*Deliverable* **Diagnostic Mappings for Adaptive SW**

Extended By [SW to Diagnostics Interaction Description](#page-107-5)

Produced by [Integrate Diagnostics](#page-122-1) 1

Diagnostic Mappings for Adaptive SW —————————————————–

—————————————————– Map Diagnostic Clear Condition to Port(s):

Map Diagnostic Enable Condition to Port(s):

Map Diagnostic Generic Service to Port(s):

Map Diagnostic Memory Destination to Port(s):

Map Diagnostic Operation Cycle to Port(s):

Map Diagnostic Event to Port(s):

Map Diagnostic Indicator to Port(s):

**SPEM description: continued**

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

Extends [Software Cluster Description](#page-123-3)

*Kind*

ARXML

instance.

instance.

This task covers the mapping of a diagnostic operation cycle (as part of the diagnostic

This task covers the mapping of a diagnostic security level (defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

This task covers the mapping of a diagnostic data identifier (DID, defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

<span id="page-126-0"></span>**Table 3.82: Execution Manifest**

It is defined for a specific machine by referencing its modes in the startup configuration.

The process is the top-level element of the Execution Manifest and references an exe-

It is the unit of deployment on the AUTOSAR adaptive platform and refers to a POSIX

127 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

protocol) to one or more service ports of a particular executable instance.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Map Diagnostic Security Level to Port(s):

Map Diagnostic SW Service to Port(s):

<span id="page-126-1"></span>**3.10.2.5 Execution Manifest**

*Deliverable* **Execution Manifest**

Extends [Software Cluster Description](#page-123-3)

Produced by [Define Execution Manifest](#page-120-1) 1

Definition of a process and all its properties —————————————————–

One execution manifest is defined per process.

—————————————————–

Mode-dependent Startup Configuration:

*Brief Description Description Kind*

ARXML

Process:

cutable.

process.

Map Diagnostic Service Data Identifier to Port(s):

Extended By [Function Group Configuration,](#page-127-3) [Process Configuration](#page-129-5)

**SPEM briefDescription + SPEM kind + description:**

The execution manifest defines the process with all its properties.

*Relation Type Related Element Mult. Note*

Startup configuration for one process and depending on the machine mode.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-127-2"></span>1

**Table 3.83: Service Instance Manifest**

Required as well as provided service instances are defined and configured as per

For the configuration, the search criteria for required service instances and offer

<span id="page-127-3"></span>**Table 3.84: Function Group Configuration**

128 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Define the execution dependencies for one process to other processes per machine

Referencing other processes means that they shall be launched before this process is

Define Execution Dependencies:

<span id="page-127-0"></span>**3.10.2.6 Service Instance Manifest**

*Deliverable* **Service Instance Manifest**

Extends [Software Cluster Description](#page-123-3)

Produced by [Create or Finalize Service](#page-121-3)

—————————————————–

—————————————————–

<span id="page-127-1"></span>**3.10.2.7 Function Group Configuration**

*Artifact* **Function Group Configuration**

Service Instance Manifest

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

criteria for provided service instances are specified.

Extends [Application Design Description,](#page-97-3) [Execution Manifest](#page-126-0) *Relation Type Related Element Mult. Note*

[Instance Manifest](#page-121-3)

mode.

started.

*Brief Description Description Kind*

ARXML

transport layer.

*Brief Description Description Kind*

**SPEM briefDescription + SPEM kind + description:**

This artifact contains the configuration of function groups.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Extends [Application Design Description,](#page-97-3) [Machine Manifest,](#page-109-5) [Software Cluster Description](#page-123-3)

<span id="page-128-2"></span>1

**Table 3.86: Platform Module Configuration**

\* Configuration of the operating system, e.g. the resource groups and the timer granu-

129 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-128-3"></span>1

**Table 3.85: Adaptive Software Glue Code**

Function Group Configuration

ARXML

*Brief Description Description Kind*

*Brief Description Description Kind*

ARXML

Includes

larity can be defined.

—————————————————–

—————————————————–

<span id="page-128-0"></span>**3.10.2.8 Adaptive Software Glue Code**

*Artifact* **Adaptive Software Glue Code**

In/out [Build SW for test](#page-119-5)

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

[Configuration](#page-121-2)

[environment](#page-119-5)

<span id="page-128-1"></span>**3.10.2.9 Platform Module Configuration**

*Artifact* **Platform Module Configuration**

Produced by [Define Platform Module](#page-121-2)

Platform Module Configuration

—————————————————–

—————————————————–

\* Machine-specific configuration settings for the Log and Trace functional cluster.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-129-5"></span>**Table 3.87: Process Configuration**

The process is the top-level element of the Execution Manifest and references an executable. It is the unit of deployment on the AUTOSAR adaptive platform and refers

This chapter contains the definition of tasks and work products related to method con-

<span id="page-129-4"></span>5

130 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

\* Machine-specific configuration settings for DoIP.

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

<span id="page-129-0"></span>**3.10.2.10 Process Configuration**

*Artifact* **Process Configuration**

Extends [Execution Manifest](#page-126-0)

—————————————————–

—————————————————–

This includes Process-to-Machine-Mapping

tent package Software Distribution (see chapter [2.11\)](#page-78-0).

<span id="page-129-3"></span>**3.11.1.1 Build SW for target runtime environment**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

*Task Definition* **Build SW for target runtime environment**

<span id="page-129-1"></span>**3.11 Software Packaging**

Process Configuration

to a POSIX process.

<span id="page-129-2"></span>**3.11.1 Tasks**

*Brief Description Description*

*Brief Description Description Kind*

ARXML

\* Machine-specific configuration settings for the NM module.

4

1

**Table 3.88: Build SW for target runtime environment**

The software components are linked together with the serialization code and necessary

<span id="page-130-1"></span>**Table 3.89: Define SW Package**

The main input for this step are the requirements of the OEM given by means of the

This task is about to create an new SW Package Description and to transfer the struc-

entries of the given Software Cluster Design into the newly created Software Package

131 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Build SW for target runtime environment** *Relation Type Related Element Mult. Note*

[Implementation](#page-101-4)

Produces [Adaptive Software Binary](#page-123-4) 1 Produces [Diagnostic Manager Binary](#page-124-3) 1

**SPEM briefDescription + description:**

—————————————————–

middleware libraries.

*Brief Description Description*

Software

Cluster Design.

ture and the

Manifest.

<span id="page-130-0"></span>**3.11.1.2 Define SW Package**

*Task Definition* **Define SW Package**

Build executable based on one or more software components.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Together with the main function, the executable is build.

*Relation Type Related Element Mult. Note*

This activity describes the creation of a Software Package.

Produces [SW Package Description](#page-132-4) 1

**SPEM briefDescription + description:**

—————————————————–

Create an initial SW Package Description:

Identify necessary (software) artifacts:

Create a Software Package

Consumes [Adaptive Software](#page-101-4)

Check, whether there are divergences within the required and actual sets of Sub Soft-

(by means of the aggregated artifacts and versions) , if necessary solve them and

Check, whether there are discrepancies between the required and actual set of the

<span id="page-131-1"></span>1

**Table 3.90: Specify update campaign**

Thus, this activity describes the handling of dependencies by at least the following

\* Check, whether the dependencies between Software Clusters of the same or different

\* Determine changes between the actual and required dependencies between Soft-

\* If necessary, re-model the Software Package Manifest in accordance with the out-

132 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Cluster (by means of its aggregated Sub Software Clusters and versions)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Model dependencies between Software Clusters of any category:

categories, given by the respective SoftwareClusterDesign are still valid

their versions.

ware Clusters

re-model the

Root Software

*Brief Description Description*

tasks:

SW Package Description accordingly.

<span id="page-131-0"></span>**3.11.1.3 Specify Update Campaign**

*Task Definition* **Specify update campaign**

Produces [Update Campaign](#page-133-1)

Specify Update Campaign

ware Clusters of any category

comes of the both tasks above

*Relation Type Related Element Mult. Note*

[Description](#page-133-1)

**SPEM briefDescription + description:**

—————————————————–

<span id="page-132-0"></span>**3.11.2 Work Products**

*Brief Description Description Kind*

*Brief Description Description Kind*

<span id="page-132-1"></span>**3.11.2.1 Adaptive Software Package**

*Deliverable* **Adaptive Software Package**

<span id="page-132-2"></span>**3.11.2.2 SW Package Description**

*Artifact* **SW Package Description**

Extends [Adaptive Software Package](#page-132-3)

Produced by [Define SW Package](#page-130-1) 1

—————————————————–

—————————————————–

Installation Container

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:** Container to deploy software artifacts to a machine

onto machines (AUTOSAR Adaptive Platform instances).

In fact, a Software Package consists of two main parts:

UCM (Update and Configuration Management).

this Software Cluster executed by the UCM

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Extended By [Adaptive Software Binary,](#page-123-4) [Diagnostic Manager Binary,](#page-124-3) [SW Package Description](#page-132-4)

<span id="page-132-4"></span><span id="page-132-3"></span>**Table 3.91: Adaptive Software Package**

**Table 3.92: SW Package Description**

According to the AUTOSAR glossary, Software Packages are the units for deployment

In this respect, they are inputs for and processed by the Adaptive Platform Service

\* corresponding model data needed to control the upload and installation process of

133 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

\* a bundle of the actual software artifacts, referred to as Software Cluster

**SPEM briefDescription + SPEM kind + description:**

**SPEM briefDescription + SPEM kind + description:**

update and to enable the execution of update campaigns.

the diagnostic management by a shared diagnostic address.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

<span id="page-133-0"></span>**3.11.2.3 Update Campaign Description**

*Deliverable* **Update Campaign Description**

Produced by [Specify update campaign](#page-131-1) 1

*Relation Type Related Element Mult. Note*

Model, based on meta model element SoftwareCluster, needed to control the upload

Thus, from an UCM point of view, the term Software Cluster identifies a bundle of

that are uploaded together in order to be installed by the UCM. In general, a Software

contain Executable(s), Execution Manifest(s), Service Instance Manifest(s), Machine

and other development artifacts. It should be mentioned, that a Software Cluster may

into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the

Otherwise, the term Software Cluster may also refer to a set of installed software enti-

that run executables, data or manifests) which form a logical group and which are

Not surprisingly, both definitions match in the sense that the bundle of software up-

needed to form the set of installed software entities addressed by the same diagnostic

<span id="page-133-1"></span>**Table 3.93: Update Campaign Description**

134 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and installation process of a Software Cluster executed by the UCM.

Software Package Manifest

ARXML

Software Cluster

software artifacts

Cluster may

Manifest(s)

be structured

smallest parts of

ties (processes

addressable by

loaded are

address.

*Brief Description Description Kind*

Installation Container

—————————————————–

—————————————————–

—————————————————–

—————————————————–

**SPEM briefDescription + SPEM kind + description:**

135 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Update Campaign Description

ARXML

text description text description text description

—————————————————–

—————————————————–

<span id="page-135-0"></span>**A Mentioned Class Tables**

*Note* This meta-class represents an executable program.

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Class* **Executable**

<span id="page-135-1"></span>**Tags:**

*Aggregated by* ARPackage.element

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

atp.Status=draft

Executable

ExecutionState ReportingBehavior

RootSwComponent Prototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

Enum

version StrongRevisionLabel String

<span id="page-135-2"></span>**Tags:**

atp.Status=draft

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

*Class* **Machine**

ImplementationProps

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

platform implementation. **Tags:**atp.Status=draft

\* aggr This aggregation contains the collection of

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.1: Executable**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

5

136 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

given Machine with respect to the launching and

variables that shall be added to the environment defined

4

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

**Tags:**

Name atp.Status=draft

processor Processor \* aggr This represents the collection of processors owned by the

<span id="page-136-0"></span>**Table A.2: Machine**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

EventReportInterface, ServiceInterface, *StateManagementPortInterface*, TriggerInterface

5

137 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, LogAndTrace Interface, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealthManagementInterface*, Security

atp.Status=draft

implementing. **Tags:**atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

**Tags:**atp.Status=draft

on the level of the enclosing Machine.

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

atp.Splitkey=secureCommunicationDeployment.short

atp.Splitkey=environmentVariable

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

default Application Timeout

environment Variable

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

4

**Table A.3: PortInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.4: Process**

138 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executable [Executable](#page-135-1) 0..1 ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

preloaded into the memory. **Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

SymbolProps \* aggr This represents the SymbolProps used for the definition

**Tags:**

atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=namespace.shortName

*Class PortInterface* (abstract)

<span id="page-137-0"></span>**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

namespace (ordered)

*Class* **SoftwareCluster**

**Tags:**

*Aggregated by* ARPackage.element

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

atp.Status=draft

*Element*, *Referrable*

ModeDeclarationGroup

DependencyFormula

UploadablePackage

Element

Prototype

conflictsTo SoftwareCluster

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwareClusters

<span id="page-138-0"></span>shall contain all software and configuration for a given purpose.

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

ArtifactChecksum \* aggr This aggregation carries the checksums for artifacts

**Tags:**

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

Checksum.uri atp.Status=draft

contained in the enclosing SoftwareCluster.

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

atp.Splitkey=conflictsTo atp.Status=draft

atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

**Stereotypes:** atpSplitable

**Tags:**atp.Status=draft

allowed to use it **Tags:**atp.Status=draft

**Tags:**

**Tags:**

**Tags:**

[Process](#page-137-0) \* ref This reference represent the processes contained in the

5

139 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

atp.Status=draft

atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

FibexElement \* ref This allows for referencing FibexElements that need to be

ARElement \* ref This reference represents the collection of model

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

ClusterDesigns applicable for the enclosing Software

DiagnosticProps for the enclosing SoftwareCluster. Note that all SoftwareClusters that share the same DiagnosticContributionSet via the reference diagnostic Extract shall also share the same SoftwareCluster

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

atp.Splitkey=dependsOn atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

DiagnosticProps. **Tags:**atp.Status=draft

in terms of installation. **Tags:**atp.Status=draft

respective license. **Tags:**atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

AUTOSAR vendor list. **Tags:**atp.Status=draft

vendor's signature. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr This attribute can be used to describe a version

**Tags:**

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

**Table A.5: SoftwareCluster**

140 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

4

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

**Tags:**

Cluster.

*Class* **SoftwareCluster** dependsOn SoftwareCluster

diagnostic Deployment Props

installation Behavior

module Instantiation

vendor Signature DependencyFormula

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

AdaptiveModule Instantiation

CryptoService Certificate

version StrongRevisionLabel String

Props

Enum

<span id="page-140-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[\[TR\\_AMETH\\_00100\]](#page-9-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-11-3) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00001\]](#page-20-1) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-72-1) Creation of the Application Manifest [\[TR\\_AMETH\\_00005\]](#page-63-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-81-1) Deployment of the application software

[\[TR\\_AMETH\\_00007\]](#page-37-1) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-46-1) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-46-0) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-71-3) Implementation of service proxies and skeletons

[\[TR\\_AMETH\\_00022\]](#page-72-2) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-58-0) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-73-0) Instantiation of [\(Adaptive\) Executable](#page-99-3) [\[TR\\_AMETH\\_00025\]](#page-73-1) Definition of startup behavior of a process [\[TR\\_AMETH\\_00026\]](#page-73-2) Definition of Application Manifest [\[TR\\_AMETH\\_00027\]](#page-63-2) Configuration of Service Interface Deployment

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-76-2) Mapping of Service Instances to Application Endpoints [\[TR\\_AMETH\\_00034\]](#page-57-1) Selecting the Operating System for Adaptive Platform

141 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00021\]](#page-54-1) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-36-1) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-36-2) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00014\]](#page-46-2) Development with knowledge of the [Adaptive Software Build Config-](#page-103-4)

[\[TR\\_AMETH\\_00015\]](#page-46-3) Development without knowledge of the [Adaptive Software Build Con-](#page-103-4)

<span id="page-140-0"></span>**B Change History**

**lease R17-03**

**Number Heading**

<span id="page-140-2"></span>**B.1.1 Added Traceables in 17-03**

[\[TR\\_AMETH\\_00102\]](#page-12-5) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-45-1) Development of the software [\[TR\\_AMETH\\_00003\]](#page-53-1) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-41-2) Application-level Software

[\[TR\\_AMETH\\_00011\]](#page-41-3) Design of the software components

[uration](#page-103-4)

[\[TR\\_AMETH\\_00018\]](#page-71-2) Building the [\(Adaptive\) Executable](#page-99-3) [\[TR\\_AMETH\\_00019\]](#page-57-0) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-47-0) Development of Platform Software

[\[TR\\_AMETH\\_00028\]](#page-75-1) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-76-1) Deployment of Service Instances

[TR\_AMETH\_00032] Deploying the Software Package

[\[TR\\_AMETH\\_00031\]](#page-80-0) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-41-1) Platform-level Software

[figuration](#page-103-4) [\[TR\\_AMETH\\_00016\]](#page-71-0) Development of serialization properties

<span id="page-141-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[TR\\_AMETH\\_00200\]](#page-16-1) Domains of development utilized for the methodology of the AUTOSAR Adap-

[\[TR\\_AMETH\\_00207\]](#page-34-1) Design communication between Classic Platform ECUs and Adaptive Platform

<span id="page-141-4"></span>**B.3 Change History of this document according to AUTOSAR Re-**

142 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**lease R17-10**

**Number Heading**

<span id="page-141-1"></span>**B.2.1 Added Traceables in 17-10**

tive Platform [\[TR\\_AMETH\\_00201\]](#page-20-2) Develop a Function Architecture

[\[TR\\_AMETH\\_00203\]](#page-22-1) Provide views of subsystems

machines

[TR\_AMETH\_00209] Define a signal-based ServiceInterface

[\[TR\\_AMETH\\_00001\]](#page-20-1) Description of the services in a system

[\[TR\\_AMETH\\_00006\]](#page-81-1) Deployment of the application software [TR\_AMETH\_00032] Deploying the Software Package

[\[TR\\_AMETH\\_00204\]](#page-16-2) Develop the System

[\[TR\\_AMETH\\_00206\]](#page-81-2) Create SoftwareCluster

[\[TR\\_AMETH\\_00210\]](#page-35-0) Map signals to services

[\[TR\\_AMETH\\_00102\]](#page-12-5) Types of work products

<span id="page-141-3"></span>**B.2.3 Deleted Traceables in 17-10**

**Number Heading**

**lease R18-03**

**Number Heading**

<span id="page-141-5"></span>**B.3.1 Added Traceables in 18-03**

[\[TR\\_AMETH\\_00212\]](#page-51-0) Design a diagnostic mapping

[\[TR\\_AMETH\\_00214\]](#page-58-1) Configuration of Platform Services

[\[TR\\_AMETH\\_00002\]](#page-45-1) Development of the software

<span id="page-141-2"></span>**B.2.2 Changed Traceables in 17-10**

**Number Heading**

[\[TR\\_AMETH\\_00202\]](#page-21-0) Develop a Common Software Architecture

[\[TR\\_AMETH\\_00205\]](#page-71-1) Integrate Software to form AdaptiveAutosarApplications

[\[TR\\_AMETH\\_00208\]](#page-34-0) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00100\]](#page-9-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-11-3) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00033\]](#page-76-2) Mapping of Service Instances to Port Prototypes

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[\[TR\\_AMETH\\_00213\]](#page-77-0) Relate diagnostic mappings to instances of Executables

[\[TR\\_AMETH\\_00215\]](#page-58-2) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-73-3) Map Processes to a particular machine

and model them

[\[TR\\_AMETH\\_00224\]](#page-80-1) Management of Software Packages

[\[TR\\_AMETH\\_00221\]](#page-83-2) Develop installation instructions [\[TR\\_AMETH\\_00222\]](#page-82-1) Create the Software Package

[\[TR\\_AMETH\\_00226\]](#page-12-6) Documentation of work products

<span id="page-142-0"></span>**B.3.2 Changed Traceables in 18-03**

[\[TR\\_AMETH\\_00205\]](#page-71-1) Integrate Software

<span id="page-142-1"></span>**B.3.3 Deleted Traceables in 18-03**

**Number Heading**

**lease R18-10**

none

<span id="page-142-3"></span>**B.4.1 Added Traceables in 18-10**

<span id="page-142-4"></span>**B.4.2 Changed Traceables in 18-10**

[\[TR\\_AMETH\\_00004\]](#page-72-1) Creation of the [Execution Manifest](#page-126-0) [\[TR\\_AMETH\\_00020\]](#page-47-0) Development of [Platform Object Code](#page-102-5) [\[TR\\_AMETH\\_00026\]](#page-73-2) Definition of [Execution Manifest](#page-126-0)

**Number Heading**

[\[TR\\_AMETH\\_00206\]](#page-81-2) Create a Software Package

[\[TR\\_AMETH\\_00031\]](#page-80-0) Setting up an initial machine

[TR\_AMETH\_00032] Deploying the Software Package

**Number Heading**

[\[TR\\_AMETH\\_00218\]](#page-81-3) Create an initial Software Package Manifest

[\[TR\\_AMETH\\_00219\]](#page-82-0) Collect all software artifacts that belong to a Software Cluster, structure

[\[TR\\_AMETH\\_00220\]](#page-83-1) Model dependencies between Software Clusters of any category

[\[TR\\_AMETH\\_00022\]](#page-72-2) Definition of machine states, function group states and per-state timeouts

<span id="page-142-2"></span>**B.4 Change History of this document according to AUTOSAR Re-**

5

143 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00223\]](#page-82-2) Manage the data base of Software Clusters (of any category)

[\[TR\\_AMETH\\_00225\]](#page-84-0) Provision of Software Packages for machines in the field

[\[TR\\_AMETH\\_00021\]](#page-54-1) Configuration of network communication for machine [\[TR\\_AMETH\\_00208\]](#page-34-0) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00217\]](#page-57-2) Definition of resources

4

**Table B.1: Changed Traceables in 18-10**

**Table B.2: Deleted Traceables in 18-10**

<span id="page-143-1"></span>**B.5 Change History of this document according to AUTOSAR Re-**

<span id="page-143-5"></span>**B.6 Change History of this document according to AUTOSAR Re-**

144 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

<span id="page-143-0"></span>**B.4.3 Deleted Traceables in 18-10**

**Number Heading**

**lease R19-03**

none

none

none

none

<span id="page-143-2"></span>**B.5.1 Added Traceables in 19-03**

<span id="page-143-3"></span>**B.5.2 Changed Traceables in 19-03**

<span id="page-143-4"></span>**B.5.3 Deleted Traceables in 19-03**

**lease R19-11**

<span id="page-143-6"></span>**B.6.1 Added Traceables in 19-11**

[\[TR\\_AMETH\\_00031\]](#page-80-0) Setting up an initial machine

[\[TR\\_AMETH\\_00034\]](#page-57-1) Select the Operating System for Adaptive Platform

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

<span id="page-144-0"></span>**B.6.2 Changed Traceables in 19-11**

[\[TR\\_AMETH\\_00001\]](#page-20-1) Disentangle service interface handling

[\[TR\\_AMETH\\_00008\]](#page-36-1) Disentangle service interface handling

[\[TR\\_AMETH\\_00024\]](#page-73-0) editorial changes, fix tech-term references

cutable'.

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00022\]](#page-72-2) remove machine state (which was replaced by function group states)

[\[TR\\_AMETH\\_00025\]](#page-73-1) remove machine state (which was replaced by function group states)

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00212\]](#page-51-0) editorial changes, consider all currently defined diagnostic mappings

editorial changes, fix tech-term references

**Table B.3: Changed Traceables in 19-11**

<span id="page-144-2"></span>**B.7 Change History of this document according to AUTOSAR Re-**

145 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

editorial changes, replace outdated term 'executable group' by 'adaptive exe-

**Number Heading**

[\[TR\\_AMETH\\_00002\]](#page-45-1) [\[TR\\_AMETH\\_00003\]](#page-53-1) [\[TR\\_AMETH\\_00004\]](#page-72-1) [\[TR\\_AMETH\\_00006\]](#page-81-1)

[\[TR\\_AMETH\\_00018\]](#page-71-2) [\[TR\\_AMETH\\_00021\]](#page-54-1)

[\[TR\\_AMETH\\_00034\]](#page-57-1) [\[TR\\_AMETH\\_00201\]](#page-20-2) [\[TR\\_AMETH\\_00202\]](#page-21-0) [\[TR\\_AMETH\\_00204\]](#page-16-2)

[\[TR\\_AMETH\\_00205\]](#page-71-1)

[\[TR\\_AMETH\\_00207\]](#page-34-1) [\[TR\\_AMETH\\_00208\]](#page-34-0) [TR\_AMETH\_00209]

[\[TR\\_AMETH\\_00216\]](#page-73-3) [\[TR\\_AMETH\\_00213\]](#page-77-0) [\[TR\\_AMETH\\_00219\]](#page-82-0) [\[TR\\_AMETH\\_00220\]](#page-83-1) [\[TR\\_AMETH\\_00221\]](#page-83-2) [\[TR\\_AMETH\\_00222\]](#page-82-1) [\[TR\\_AMETH\\_00223\]](#page-82-2)

none

none

<span id="page-144-1"></span>**B.6.3 Deleted Traceables in 19-11**

**lease R20-11**

<span id="page-144-3"></span>**B.7.1 Added Traceables in R20-11**

<span id="page-145-0"></span>**B.7.2 Changed Traceables in R20-11**

<span id="page-145-1"></span>**B.7.3 Deleted Traceables in R20-11**

[TR\_AMETH\_00209] Define a signal-based [Service Interface](#page-112-2)

**Table B.4: Deleted Traceables in R20-11**

<span id="page-145-2"></span>**B.8 Change History of this document according to AUTOSAR Re-**

**Table B.5: Added Traceables in R21-11**

**Number Heading**

**lease R21-11**

**Number Heading**

**Number Heading**

<span id="page-145-3"></span>**B.8.1 Added Traceables in R21-11**

[\[TR\\_AMETH\\_00251\]](#page-16-3) Variant handling

<span id="page-145-4"></span>**B.8.2 Changed Traceables in R21-11**

[\[TR\\_AMETH\\_00001\]](#page-20-1) Identify Abstract Port Interfaces [\[TR\\_AMETH\\_00002\]](#page-45-1) Develop Adaptive Software [\[TR\\_AMETH\\_00003\]](#page-53-1) Configuration of the Machine

[\[TR\\_AMETH\\_00010\]](#page-41-2) Application-level Software

[\[TR\\_AMETH\\_00011\]](#page-41-3) Design of the software components

[\[TR\\_AMETH\\_00004\]](#page-72-1) Creation of the [Execution Manifest](#page-126-0) [\[TR\\_AMETH\\_00005\]](#page-63-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-81-1) Deployment of the application software

[\[TR\\_AMETH\\_00007\]](#page-37-1) Definition of data types for the Adaptive Platform [\[TR\\_AMETH\\_00008\]](#page-36-1) Develop Service Interfaces for Adaptive Software

[\[TR\\_AMETH\\_00009\]](#page-36-2) Aggregating service interfaces for reducing the bus load

5

146 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00012\]](#page-46-1) Generation of the header files for service interfaces [\[TR\\_AMETH\\_00013\]](#page-46-0) Implementation and compilation of software components

none

4

[\[TR\\_AMETH\\_00019\]](#page-57-0) Description of the ECU-HW resources available for the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-47-0) Development of platform-level [Adaptive Software Object Code](#page-102-5)

[\[TR\\_AMETH\\_00021\]](#page-54-1) Define and configure the network communication for a [Machine](#page-135-2)

[\[TR\\_AMETH\\_00033\]](#page-76-2) Mapping of Service Instances to Ports of [Adaptive Software](#page-11-1)

Development with knowledge of the [Adaptive Software Build](#page-103-4)

Development without knowledge of the [Adaptive Software Build](#page-103-4)

Domains of development utilized for the methodology of the AUTOSAR

Design communication between Classic Platform (CP) ECU-Instances and

Design Signal to Service translation between AUTOSAR Classic Platform

**Number Heading**

[Configuration](#page-103-4)

[Configuration](#page-103-4) [\[TR\\_AMETH\\_00016\]](#page-71-0) Development of serialization properties

[\[TR\\_AMETH\\_00018\]](#page-71-2) Building the (adaptive) [Executable](#page-135-1)

[\[TR\\_AMETH\\_00022\]](#page-72-2) Definition of [Function Group](#page-11-8) states [\[TR\\_AMETH\\_00023\]](#page-58-0) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-73-0) Instantiation of an (adaptive) [Executable](#page-135-1) [\[TR\\_AMETH\\_00025\]](#page-73-1) Definition of the [Process](#page-137-0) start-up behavior

[\[TR\\_AMETH\\_00026\]](#page-73-2) Definition of [Execution Manifest](#page-126-0)

[\[TR\\_AMETH\\_00028\]](#page-75-1) Configuration of Service Instances

[\[TR\\_AMETH\\_00031\]](#page-80-0) Setting up an initial machine

[\[TR\\_AMETH\\_00201\]](#page-20-2) Develop a Function Architecture

[\[TR\\_AMETH\\_00035\]](#page-41-1) Platform-level Software

[\[TR\\_AMETH\\_00203\]](#page-22-1) Derive Sub-Systems [\[TR\\_AMETH\\_00204\]](#page-16-2) Develop the System [\[TR\\_AMETH\\_00205\]](#page-71-1) Integrate Software

[\[TR\\_AMETH\\_00210\]](#page-35-0) Map signals to services [\[TR\\_AMETH\\_00212\]](#page-51-0) Design a diagnostic mapping

[\[TR\\_AMETH\\_00214\]](#page-58-1) Configuration of Platform Services

[\[TR\\_AMETH\\_00027\]](#page-63-2) Configuration of Service Interface Deployment

[\[TR\\_AMETH\\_00029\]](#page-76-1) Mapping of Service Instances to a [Machine](#page-135-2)

Adaptive Platform

[\[TR\\_AMETH\\_00206\]](#page-81-2) Create a [Adaptive Software Package](#page-132-3)

Adaptive Platform (AP) [Machine](#page-135-2)s

(CP) and Adaptive Platform (AP)

[\[TR\\_AMETH\\_00213\]](#page-77-0) Relate diagnostic mappings to instances of Executables

5

147 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00215\]](#page-58-2) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-73-3) Map [Process](#page-137-0)es to a particular [Machine](#page-135-2)

[\[TR\\_AMETH\\_00202\]](#page-21-0) Develop a Vehicle Software Architecture

[\[TR\\_AMETH\\_00034\]](#page-57-1) Select the Operating System for Adaptive Platform

[\[TR\\_AMETH\\_00017\]](#page-71-3) Implementation of service proxies and skeletons

[\[TR\\_AMETH\\_00014\]](#page-46-2)

[\[TR\\_AMETH\\_00015\]](#page-46-3)

[\[TR\\_AMETH\\_00200\]](#page-16-1)

[\[TR\\_AMETH\\_00207\]](#page-34-1)

[\[TR\\_AMETH\\_00208\]](#page-34-0)

4

[\[TR\\_AMETH\\_00220\]](#page-83-1) Model dependencies between [SoftwareCluster](#page-138-0)s of any category

[\[TR\\_AMETH\\_00225\]](#page-84-0) Provision of [Adaptive Software Package](#page-132-3)s for machines in the field

**Table B.6: Changed Traceables in R21-11**

<span id="page-147-1"></span>**B.9 Change History of this document according to AUTOSAR Re-**

148 of 148 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Collect all software artifacts that belong to a [SoftwareCluster](#page-138-0), structure

Manage the data base of [Software Cluster Description](#page-123-3)s (of any

**Number Heading**

[\[TR\\_AMETH\\_00219\]](#page-82-0)

[\[TR\\_AMETH\\_00223\]](#page-82-2)

none

none

none

none

[\[TR\\_AMETH\\_00217\]](#page-57-2) Definition of resources

<span id="page-147-0"></span>**B.8.3 Deleted Traceables in R21-11**

**lease R22-11**

<span id="page-147-2"></span>**B.9.1 Added Traceables in R22-11**

<span id="page-147-3"></span>**B.9.2 Changed Traceables in R22-11**

<span id="page-147-4"></span>**B.9.3 Deleted Traceables in R22-11**

[\[TR\\_AMETH\\_00218\]](#page-81-3) Create an initial [SW Package Description](#page-132-4)

and model them

[\[TR\\_AMETH\\_00222\]](#page-82-1) Create the [Adaptive Software Package](#page-132-3)

[\[TR\\_AMETH\\_00224\]](#page-80-1) Management of [Adaptive Software Package](#page-132-3)s

[\[TR\\_AMETH\\_00221\]](#page-83-2) Develop installation instructions

category)