• New description of the Use Cases for the Adaptive Platform, starting with the big picture of the work flow to

• Introduced top-down and bottom-up

semantics but have been heavily

methodology description, task and

give an overall view of the

• spec.items kept their ID and

reworked as per updated

• disentangle service interface

• Changed Document Status from

• renamed Application Manifest

to [Execution Manifest](#page-127-0) • moved references from spec.item

methodology flow.

usage scenarios

artifact names etc.

• remove machine state

Final to published • editorial changes

• No content changes

body to foot notes • editorial changes

handling

**Document Title** Methodology for Adaptive

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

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

2 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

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

3 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Use Cases for the Adaptive Platform](#page-18-0) 19

4 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[2.1 System - High Level Architecture](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [2.1.1 Overall System View](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [2.1.2 Derive Sub-Systems](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [2.2 System Design](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [2.2.1 System Design Usage Scenario \(top-down\)](#page-32-0) . . . . . . . . . . 33 [2.2.2 System Design Usage Scenario \(bottom-up\)](#page-34-0) . . . . . . . . . 35 [2.2.3 Signal to Service Translation](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [2.3 Service Interface Design](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.3.1 Service Interface Design Usage Scenario](#page-39-0) . . . . . . . . . . . 40 [2.4 Application Design](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [2.4.1 Application Design Usage Scenario \(top-down\)](#page-43-0) . . . . . . . . 44 [2.4.2 Application Design Usage Scenario \(bottom-up\)](#page-45-0) . . . . . . . 46 [2.5 Implementation of Adaptive Software](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [2.6 Diagnostic Design](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [2.7 Machine Design](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [2.7.1 Machine Design Usage Scenario](#page-56-0) . . . . . . . . . . . . . . . . 57 [2.8 Machine Manifest](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [2.9 Software Cluster Design](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [2.9.1 Outline SW Cluster Design](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [2.9.2 Define \(and map\) provided and required service instances](#page-63-0) . 64 [2.9.3 Associate content elements](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [2.9.4 Software Cluster Design Usage Scenario \(top-down\)](#page-66-0) . . . . 67 [2.9.5 Software Cluster Design Usage Scenario \(bottom-up\)](#page-69-0) . . . . 70 [2.10 Software Cluster Integration](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [2.10.1 Build SW for test environment](#page-72-0) . . . . . . . . . . . . . . . . . 73 [2.10.2 Create Execution Manifest](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [2.10.3 Create Platform Module Configuration](#page-76-0) . . . . . . . . . . . . . 77 [2.10.4 Create or Finalize Service Instance Manifest](#page-77-0) . . . . . . . . . 78 [2.10.5 Integrate Diagnostics](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [2.11 Software Packaging](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [2.11.1 Define SW Package](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [2.11.2 Specify update campaign](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86

[1.1 Objective and Scope](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Document Outline](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.3 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4 Abbreviations and Technical Terms](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11 [1.5 Methodology Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.6 Requirements Traceability](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.7 Known Limitations](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.8 Design vs. Deployment](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

[3 Adaptive Methodology Library](#page-87-0) 88

[3.1 High Level Architecture](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [3.1.1 Tasks](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [3.1.1.1 Define High Level Architecture](#page-87-3) . . . . . . . . . . . . 88 [3.1.1.2 Develop Function Architecture](#page-87-4) . . . . . . . . . . . . . 88 [3.1.1.3 Develop Abstract Platform Specification](#page-88-0) . . . . . . . 89 [3.1.1.4 Develop Vehicle Software Architecture](#page-88-1) . . . . . . . . 89 [3.1.1.5 Develop Vehicle Hardware Architecture](#page-88-2) . . . . . . . 89 [3.1.2 Work Products](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [3.1.2.1 High Level Architecture](#page-89-1) . . . . . . . . . . . . . . . . 90 [3.1.2.2 Function Architecture](#page-89-2) . . . . . . . . . . . . . . . . . . 90 [3.1.2.3 Abstract Platform Specification](#page-90-0) . . . . . . . . . . . . 91 [3.1.2.4 Vehicle Software Architecture](#page-90-1) . . . . . . . . . . . . . 91 [3.1.2.5 Vehicle Hardware Architecture](#page-90-2) . . . . . . . . . . . . 91

[3.2 System Design](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [3.2.1 Tasks](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [3.2.1.1 Define Global Time](#page-91-2) . . . . . . . . . . . . . . . . . . . 92 [3.2.1.2 Define Network Management](#page-91-3) . . . . . . . . . . . . . 92 [3.2.1.3 Identify Software Cluster](#page-92-0) . . . . . . . . . . . . . . . 93 [3.2.1.4 Define System Topology](#page-92-1) . . . . . . . . . . . . . . . . 93 [3.2.1.5 Define Signal to Service Translation](#page-93-0) . . . . . . . . . 94 [3.2.2 Work Products](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [3.2.2.1 System Design](#page-93-2) . . . . . . . . . . . . . . . . . . . . . 94 [3.2.2.2 Global Time Description](#page-93-3) . . . . . . . . . . . . . . . . 94 [3.2.2.3 Network Management Description](#page-94-0) . . . . . . . . . . 95 [3.2.2.4 System Topology Description](#page-94-1) . . . . . . . . . . . . . 95 [3.2.2.5 Signal to Service Translation Description](#page-96-0) . . . . . . . 97

[3.3 Application Design](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [3.3.1 Tasks](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [3.3.1.1 Define Executable with enclosed SW Composition](#page-96-3) . 97 [3.3.1.2 Define Interaction with Applications](#page-97-0) . . . . . . . . . . 98 [3.3.1.3 Define Interaction with Functional Clusters](#page-97-1) . . . . . . 98 [3.3.1.4 Define SW-Component Design](#page-97-2) . . . . . . . . . . . . 98 [3.3.1.5 Define Process Design](#page-98-0) . . . . . . . . . . . . . . . . . 99 [3.3.2 Work Products](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [3.3.2.1 Application Design Description](#page-98-2) . . . . . . . . . . . . 99 [3.3.2.2 Functional Cluster Interface Description](#page-99-0) . . . . . . . 100 [3.3.2.3 Process Design Description](#page-99-1) . . . . . . . . . . . . . . 100 [3.3.2.4 Executable Description](#page-100-0) . . . . . . . . . . . . . . . . . 101 [3.3.2.5 SW Component Design](#page-100-1) . . . . . . . . . . . . . . . . 101 [3.3.2.6 SW Composition Description](#page-101-0) . . . . . . . . . . . . . 102 [3.3.2.7 SW Interaction Description](#page-101-1) . . . . . . . . . . . . . . 102

[3.4 Adaptive Software Implementation](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [3.4.1 Tasks](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [3.4.1.1 Develop Adaptive Software](#page-102-2) . . . . . . . . . . . . . . 103 [3.4.2 Work Products](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 104

5 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.4.2.1 Adaptive Software Implementation](#page-103-1) . . . . . . . . . . 104 [3.4.2.2 Adaptive Software Source Code](#page-103-2) . . . . . . . . . . . 104 [3.4.2.3 Adaptive Software Object Code](#page-103-3) . . . . . . . . . . . . 104 [3.4.2.4 Adaptive Software Generated Item](#page-104-0) . . . . . . . . . . 105 [3.4.2.5 Adaptive Software Build Configuration](#page-104-1) . . . . . . . . 105

[3.5 Diagnostic Design](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [3.5.1 Tasks](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [3.5.1.1 Define Diagnostic Contribution Description](#page-105-1) . . . . . . 106 [3.5.1.2 Define Diagnostic Interface Description](#page-105-2) . . . . . . . 106 [3.5.1.3 Provide DEXT for Application Set-up](#page-105-3) . . . . . . . . . 106 [3.5.2 Work Products](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [3.5.2.1 Diagnostic Design](#page-106-1) . . . . . . . . . . . . . . . . . . . 107 [3.5.2.2 Diagnostic Extract \(DEXT\)](#page-106-2) . . . . . . . . . . . . . . . 107 [3.5.2.3 Diagnostic Contribution Description](#page-107-0) . . . . . . . . . . 108 [3.5.2.4 Diagnostic Interface Description](#page-107-1) . . . . . . . . . . . . 108 [3.5.2.5 SW to Diagnostics Interaction Description](#page-108-0) . . . . . . 109

[3.6 Machine Design](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [3.6.1 Tasks](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.6.1.1 Define Machine Design](#page-109-1) . . . . . . . . . . . . . . . . 110 [3.6.2 Work Products](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.6.2.1 Machine Design](#page-109-3) . . . . . . . . . . . . . . . . . . . . 110 [3.6.2.2 ECU Resource Description](#page-110-0) . . . . . . . . . . . . . . 111

[3.7 Machine Manifest](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [3.7.1 Tasks](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [3.7.1.1 Define Machine Manifest](#page-110-3) . . . . . . . . . . . . . . . . 111 [3.7.2 Work Products](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.7.2.1 Machine Manifest](#page-111-1) . . . . . . . . . . . . . . . . . . . . 112 [3.7.2.2 Machine Description](#page-111-2) . . . . . . . . . . . . . . . . . . 112

[3.8 Service Interface Design](#page-111-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [3.8.1 Tasks](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [3.8.1.1 Aggregatie Service Interfaces \(for reducing the bus](#page-112-1)

[3.9 Software Cluster Design](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [3.9.1 Tasks](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [3.9.1.1 Define provided and required service instances](#page-114-3) . . . 115

6 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[3.9.1.2 Map provided and required service instances to con-](#page-115-0)

[3.9.1.3 Outline SW Cluster Design](#page-116-0) . . . . . . . . . . . . . . 117 [3.9.1.4 Associate content elements](#page-116-1) . . . . . . . . . . . . . . 117 [3.9.1.5 Associate Diagnostic Address and Contribution](#page-117-0) . . . 118

[3.8.1.2 Define Data Types \(for the Adaptive Platform\)](#page-112-2) . . . . 113 [3.8.1.3 Define Service Interface](#page-112-3) . . . . . . . . . . . . . . . . 113 [3.8.2 Work Products](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [3.8.2.1 Datatypes for the Adaptive Platform](#page-113-1) . . . . . . . . . 114 [3.8.2.2 Service Interface Description](#page-113-2) . . . . . . . . . . . . . 114 [3.8.2.3 Service Interface \(Element\) Mapping](#page-114-0) . . . . . . . . . 115

[load\)](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 113

[tained executables](#page-115-0) . . . . . . . . . . . . . . . . . . . 116

[3.9.2 Work Products](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [3.9.2.1 SW Cluster Design Description](#page-117-2) . . . . . . . . . . . . 118 [3.9.2.2 Associated uploadable elements](#page-118-0) . . . . . . . . . . . 119 [3.9.2.3 Black box of contained SW](#page-118-1) . . . . . . . . . . . . . . 119 [3.9.2.4 Service Deployment Description](#page-118-2) . . . . . . . . . . . 119 [3.9.2.5 Service Instance Description](#page-119-0) . . . . . . . . . . . . . 120 [3.9.2.6 Service Instance Mapping](#page-119-1) . . . . . . . . . . . . . . . 120

[3.10 Software Cluster Integration](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . 121 [3.10.1 Tasks](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [3.10.1.1 Build SW for test environment](#page-120-2) . . . . . . . . . . . . . 121 [3.10.1.2 Define Execution Manifest](#page-121-0) . . . . . . . . . . . . . . . 122 [3.10.1.3 Define Platform Module Configuration](#page-121-1) . . . . . . . . 122 [3.10.1.4 Create or Finalize Service Instance Manifest](#page-122-0) . . . . 123 [3.10.1.5 Integrate Diagnostics](#page-123-0) . . . . . . . . . . . . . . . . . . 124 [3.10.2 Work Products](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [3.10.2.1 Software Cluster Description](#page-123-2) . . . . . . . . . . . . . 124 [3.10.2.2 Adaptive Software Binary](#page-124-0) . . . . . . . . . . . . . . . 125 [3.10.2.3 Diagnostic Manager Binary](#page-125-0) . . . . . . . . . . . . . . 126 [3.10.2.4 Diagnostic Mappings for Adaptive SW](#page-125-1) . . . . . . . . 126 [3.10.2.5 Execution Manifest](#page-127-1) . . . . . . . . . . . . . . . . . . . 128 [3.10.2.6 Service Instance Manifest](#page-128-0) . . . . . . . . . . . . . . . 129 [3.10.2.7 Function Group Configuration](#page-128-1) . . . . . . . . . . . . . 129 [3.10.2.8 Adaptive Software Glue Code](#page-129-0) . . . . . . . . . . . . . 130 [3.10.2.9 Platform Module Configuration](#page-129-1) . . . . . . . . . . . . 130 [3.10.2.10 Process Configuration](#page-130-0) . . . . . . . . . . . . . . . . . 131

[3.11 Software Packaging](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [3.11.1 Tasks](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [3.11.1.1 Build SW for target runtime environment](#page-131-1) . . . . . . . 132 [3.11.1.2 Define SW Package](#page-131-2) . . . . . . . . . . . . . . . . . . 132 [3.11.1.3 Specify Update Campaign](#page-132-0) . . . . . . . . . . . . . . . 133 [3.11.2 Work Products](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [3.11.2.1 Adaptive Software Package](#page-133-1) . . . . . . . . . . . . . . 134 [3.11.2.2 SW Package Description](#page-133-2) . . . . . . . . . . . . . . . . 134 [3.11.2.3 Update Campaign Description](#page-135-0) . . . . . . . . . . . . . 136

[A Change History](#page-136-0) 137

7 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[A.1 Change History for AP R21-11](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . 137 [A.1.1 Added Constraints in R21-11](#page-136-2) . . . . . . . . . . . . . . . . . . 137 [A.1.2 Changed Constraints in R21-11](#page-136-3) . . . . . . . . . . . . . . . . 137 [A.1.3 Deleted Constraints in R21-11](#page-136-4) . . . . . . . . . . . . . . . . . 137 [A.1.4 Added Traceables in R21-11](#page-136-5) . . . . . . . . . . . . . . . . . . 137 [A.1.5 Changed Traceables in R21-11](#page-136-6) . . . . . . . . . . . . . . . . . 137 [A.1.6 Deleted Traceables in R21-11](#page-138-0) . . . . . . . . . . . . . . . . . 139 [A.2 Change History for AP R20-11](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . 139 [A.2.1 Added Constraints in R20-11](#page-138-2) . . . . . . . . . . . . . . . . . . 139 [A.2.2 Changed Constraints in R20-11](#page-138-3) . . . . . . . . . . . . . . . . 139

[A.2.3 Deleted Constraints in R20-11](#page-138-4) . . . . . . . . . . . . . . . . . 139 [A.2.4 Added Traceables in R20-11](#page-139-0) . . . . . . . . . . . . . . . . . . 140 [A.2.5 Changed Traceables in R20-11](#page-139-1) . . . . . . . . . . . . . . . . . 140 [A.2.6 Deleted Traceables in R20-11](#page-139-2) . . . . . . . . . . . . . . . . . 140 [A.3 Change History for AP R19-11](#page-139-3) . . . . . . . . . . . . . . . . . . . . . . 140 [A.3.1 Added Constraints in R19-11](#page-139-4) . . . . . . . . . . . . . . . . . . 140 [A.3.2 Changed Constraints in R19-11](#page-139-5) . . . . . . . . . . . . . . . . 140 [A.3.3 Deleted Constraints in R19-11](#page-139-6) . . . . . . . . . . . . . . . . . 140 [A.3.4 Added Traceables in R19-11](#page-139-7) . . . . . . . . . . . . . . . . . . 140 [A.3.5 Changed Traceables in R19-11](#page-140-0) . . . . . . . . . . . . . . . . . 141 [A.3.6 Deleted Traceables in R19-11](#page-140-1) . . . . . . . . . . . . . . . . . 141 [A.4 Change History for AP 19-03](#page-140-2) . . . . . . . . . . . . . . . . . . . . . . . 141 [A.4.1 Added Constraints in 19-03](#page-140-3) . . . . . . . . . . . . . . . . . . . 141 [A.4.2 Changed Constraints in 19-03](#page-141-0) . . . . . . . . . . . . . . . . . 142 [A.4.3 Deleted Constraints in 19-03](#page-141-1) . . . . . . . . . . . . . . . . . . 142 [A.4.4 Added Traceables in 19-03](#page-141-2) . . . . . . . . . . . . . . . . . . . 142 [A.4.5 Changed Traceables in 19-03](#page-141-3) . . . . . . . . . . . . . . . . . . 142 [A.4.6 Deleted Traceables in 19-03](#page-141-4) . . . . . . . . . . . . . . . . . . 142 [A.5 Change History for AP 18-10](#page-141-5) . . . . . . . . . . . . . . . . . . . . . . . 142 [A.5.1 Added Constraints in 18-10](#page-141-6) . . . . . . . . . . . . . . . . . . . 142 [A.5.2 Changed Constraints in 18-10](#page-141-7) . . . . . . . . . . . . . . . . . 142 [A.5.3 Deleted Constraints in 18-10](#page-141-8) . . . . . . . . . . . . . . . . . . 142 [A.5.4 Added Traceables in 18-10](#page-142-0) . . . . . . . . . . . . . . . . . . . 143 [A.5.5 Changed Traceables in 18-10](#page-142-1) . . . . . . . . . . . . . . . . . . 143 [A.5.6 Deleted Traceables in 18-10](#page-142-2) . . . . . . . . . . . . . . . . . . 143 [A.6 Change History for AP 18-03](#page-142-3) . . . . . . . . . . . . . . . . . . . . . . . 143 [A.6.1 Added Specification Items in AP 18-03](#page-142-4) . . . . . . . . . . . . 143 [A.6.2 Changed Specification Items in AP 18-03](#page-143-0) . . . . . . . . . . . 144 [A.6.3 Deleted Specification Items in AP 18-03](#page-143-1) . . . . . . . . . . . . 144 [A.7 Change History for AP 17-10](#page-143-2) . . . . . . . . . . . . . . . . . . . . . . . 144 [A.7.1 Added Specification Items in AP 17-10](#page-143-3) . . . . . . . . . . . . 144 [A.7.2 Changed Specification Items in AP 17-10](#page-143-4) . . . . . . . . . . . 144 [A.7.3 Deleted Specification Items in AP 17-10](#page-144-0) . . . . . . . . . . . . 145 [A.8 Change History for AP 17-03](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . 145 [A.8.1 Added Specification Items in AP 17-03](#page-144-2) . . . . . . . . . . . . 145 [A.8.2 Changed Specification Items in AP 17-03](#page-145-0) . . . . . . . . . . . 146 [A.8.3 Deleted Specification Items in AP 17-03](#page-145-1) . . . . . . . . . . . . 146

8 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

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

9 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_TPS\_DiagnosticExtractTemplate

<span id="page-8-2"></span>[3] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-8-5"></span>[6] Specification of Manifest

<span id="page-8-9"></span>[10] System Template

<span id="page-8-1"></span>[2] Requirements on Methodology for Classic and Adaptive Platform

<span id="page-9-0"></span>**1 Introduction**

introduced new concepts.

between a [Machine](#page-13-0) and a [ECU-HW](#page-11-0).

<span id="page-9-1"></span>**1.1 Objective and Scope**

steps, called the AUTOSAR Methodology.

The corresponding requirements are defined in [\[2\]](#page-8-1).

differ from the concepts of the AUTOSAR Classic Platform.

the subject of a separate document (foundation document) later.

carried out.c*[\(RS\\_METH\\_00006,](#page-14-2) [RS\\_METH\\_00020,](#page-14-3) [RS\\_METH\\_00056\)](#page-15-0)*

AUTOSAR requires a common technical approach for at least the major development

The methodology for the AUTOSAR Classic Platform is given by [\[1\]](#page-8-0), whereas this

The present expansion was necessary, because the AUTOSAR Adaptive Platform has

In contrast to the AUTOSAR Classic Platform, instances of [Adaptive Software](#page-12-0), are executed within the context of processes (which are entities managed by the operating system). If permitted by the configuration of the operating system, processes may be started, executed or stopped, at any time during the life cycle of a [Machine](#page-13-0). As a consequence, the way of configuration (by the means of [Manifest](#page-13-1)s) or when and how software packages are deployed (e.g., by software updates over-the-air) clearly

Moreover, the term [Machine](#page-13-0) has been newly introduced with the AUTOSAR Adaptive Platform. A [Machine](#page-13-0) is quasi a virtualized [ECU-HW](#page-11-0), an entity where software can be deployed to. In this spirit, one real [ECU-HW](#page-11-0) could run several [Machine](#page-13-0)s, even though the methodology will not detail this. In the simplest case there is a 1:1 mapping

Although the list is not complete, aforementioned aspects may serve as sufficient mo-

Despite all the differences, there are also many commonalities, such as the description of the system features, like topologies or hardware capabilities. This document, however, will rather focus on the specifics of the AUTOSAR Adaptive platform, in order to avoid duplications. The specification of the common aspects of both platforms may be

<span id="page-9-2"></span>**[TR\_AMETH\_00100] Scope of the Methodology for the AUTOSAR Adaptive Platform** dThe methodology for the AUTOSAR Adaptive Platform describes main aspects (use-cases, tasks, work products, ...) necessary to build an Adaptive AUTOSAR system and how they relate to each other. However, the methodology does neither provide a complete process description, nor does it stipulate a precise order of activities. Iterations of activities are possible, but it is not described how and when iterations shall be

10 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

tivation to provide a separate methodology for the AUTOSAR Adaptive Platform.

document defines the methodology for the AUTOSAR Adaptive Platform.

This document will follow the policies of the AUTOSAR Classic Platform, i.e., the way

Thus, the outline of this document follows roughly its counterpart of the AUTOSAR

• Section [2](#page-18-0) [\(Use Cases for the Adaptive Platform\)](#page-18-0) describes the major use cases for the development of a system implementing an AUTOSAR Adaptive Platform. Note that the description of the life cycle of a Software Package is not included in

• Section [3](#page-87-0) [\(Adaptive Methodology Library\)](#page-87-0) lists and describes all tasks and work products, which are used in the descriptions of the use cases in section [2.](#page-18-0)

• The rest of this [Introduction](#page-9-0) section documents the policies utilized and the re-

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. Machine. As a general rule, plural forms of technical terms are created by adding "s" to the singular

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

The following tables contains a list of abbreviations [\(1.1\)](#page-10-3) and technical terms [\(1.2\)](#page-12-1) used in the scope of this document along with the spelled-out meaning of each of them.

5

11 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[3\]](#page-8-2)).

<span id="page-10-2"></span>**1.4 Abbreviations and Technical Terms**

<span id="page-10-4"></span>ABI Application Binary Interface AP AUTOSAR Adaptive Platform

API Application Programming Interface

how to model use-cases, how to structure the document and the way to specify.

<span id="page-10-0"></span>**1.2 Document Outline**

the AUTOSAR Methodology.

quirements traceability map.

<span id="page-10-1"></span>**1.3 Document Conventions**

Classic Platform:

lowing.

form, e.g. Machines.

<span id="page-10-3"></span>*Abbreviation Meaning*

4

<span id="page-11-1"></span>ARXML AUTOSAR XML is the standardized exchange format for AUTOSAR

<span id="page-11-10"></span>e.g. a CAN system or one channel of a FlexRay system.

For clarity we use the term CP Gateway instead.

TR Glossary ([\[4\]](#page-8-3)) defines: A gateway is functionality within an ECU that performs a frame or signal mapping function between two communication systems. Communication system in this context means

AUTOSAR TR Glossary ([\[4\]](#page-8-3)) defines: ECU = Electronic Control

For clarity we use the terms [ECU-HW](#page-11-0) and [ECU-Instance](#page-12-2) instead.

We consider an Electronic Control Unit as a container for any com-

<span id="page-11-0"></span>For this document the term ECU-HW is typically abstracted/independent from physical or virtual realization - if issues like ECU-Housing containing multiple physical ECU-HW, or physical ECU-HW providing multiple virtual ECU-HWs are of importance this is explic-

*Abbreviation Meaning*

CP Gateway

<span id="page-11-2"></span>ECU

ECU-HW

<span id="page-11-8"></span>HW Hardware ID Identifier

<span id="page-11-11"></span>IP Internet Protocol

<span id="page-11-12"></span>OS Operating System

SD Service Discovery

<span id="page-11-3"></span>SWC Software Component

<span id="page-11-13"></span>TCP Transport Control Protocol

<span id="page-11-7"></span><span id="page-11-5"></span>configuration. COM Communication Management CP AUTOSAR Classic Platform

DoIP Diagnostics over IP DM Diagnostic Manager

Unit.

DTC Diagnostic Trouble Code

itly mentioned. E/E system Electric and Electronic system

JSON JavaScript Object Notation

<span id="page-11-4"></span>OEM Original Equipment Manufacturer

POSIX Portable Operating System Interface

<span id="page-11-9"></span>SOME/IP Scalable service-Oriented MiddlewarE over IP

5

12 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-11-6"></span>PHM Platform Health Management

NM Network Management NV Non-Volatile (memory)

bination of AP and CP stacks.

4

electronics, which is specified in the ISO 14229-1

**Table 1.1: Abbreviations used in the scope of this Document**

running in multiple OS [Process](#page-13-2)es.

Unified Diagnostic Services (UDS) is a diagnostic communication protocol used in electronic control units (ECUs) within automotive

> <span id="page-12-0"></span>An application-level or platform-level software entity tailored to run on the AUTOSAR Adaptive Platform. These software entities may consist of multiple [Executable](#page-12-3)s

> go from a more concrete to a more abstract description, go from a more specialized to a more generalized con-

go from a fine grained to a course grained perspective e.g. SWC → binary → software cluster → System

<span id="page-12-8"></span>The term Diagnostic Management is a placeholder for the complete functionality of diagnostic communication

An ECU-Instance is a single instantiation of a CP stack,

may run on physical [ECU-HW](#page-11-0) (without hypervisor) or on

<span id="page-12-3"></span>This is an executable SW entity that can be started by an OS [Process](#page-13-2). Executables may be designed to run concurrently in multiple OS [Process](#page-13-2)es and may use bi-

*Abbreviation Meaning*

UDS

TLV Tag Length Value

<span id="page-12-9"></span>UDP User datagram Protocol

UML Unified Modeling Language UUID Universally Unique Identifier

<span id="page-12-7"></span><span id="page-12-5"></span>VFB Virtual Functional Bus VLAN Virtual Local Area Network XML Extensible Markup Language

XSD XML Schema Definition

<span id="page-12-1"></span>*Technical Term Meaning*

Adaptive Software

bottom-up approach

Diagnostic Manager

(Adaptive) Executable

ECU-Instance

<span id="page-12-4"></span>UCM Update and Configuration Management

<span id="page-12-6"></span>cept,

and event handling.

<span id="page-12-2"></span>is not applicable for AP and

naries like (shared) libraries. 5

13 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

virtual [ECU-HW](#page-11-0) (with hypervisor).

4

ipation in a Function Group.

<span id="page-13-0"></span>is not applicable for CP and

virtual [ECU-HW](#page-11-0) (with hypervisor).

<span id="page-13-1"></span>Manifest A description to specify the behavior of an AUTOSAR platform module or service.

PortInterface An AUTOSAR interface that is used in [Port](#page-13-3)s of

<span id="page-13-6"></span><span id="page-13-2"></span>AUTOSAR Software Components ([SWC](#page-11-3)s).

their means to communicate with each other

Network Communication infrastructure between [ECU](#page-11-2)s.

target.

<span id="page-13-3"></span>Port Communication endpoint of a [SWC](#page-11-3)

<span id="page-13-5"></span>cept,

(OS) Process A run-time instance of an [Executable](#page-12-3)

stalled together.

[Machine](#page-13-0)s in a vehicle.

<span id="page-13-4"></span>System Representation of software related parts in a vehicle and

**Table 1.2: Technical terms used in the scope of this Document**

14 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-13-9"></span>A Function Group defines a state-machine for a set of cohesive instances (i.e. [Process](#page-13-2)es) likely having a runtime interdependency. The [Process](#page-13-2) specifies it's partic-

<span id="page-13-8"></span>an Instance Specifier is a shortened, stringified representation of an instance reference. In terms of [ARXML](#page-11-1) an instance reference is stereotyped with InstanceRef and if it is not necessary on target also with atpUriDef: in this scenario only the Instance Specifier is visible in the configuration data on

A Machine is a single instantiation of an AP stack,

may run on physical [ECU-HW](#page-11-0) (without hypervisor) or on

A set-up of software-related artifacts that shall be in-

<span id="page-13-7"></span>In [AP](#page-10-4) this will prepared by an integrator and deployed via [UCM](#page-12-4), eventually in an orchestration of multiple software clusters to be deployed consistently on multiple

go from a more abstract to a more concrete description, go from a more generalized to a more specialized con-

go from a course grained to a fine grained perspective e.g. System → software cluster → binary → SWC

*Technical Term Meaning*

Function Group

Instance Specifier

(Adaptive) Machine

Software Cluster

top-down approach

<span id="page-14-0"></span>**1.5 Methodology Concepts**

chitect modeling tool.

ments document [\[2\]](#page-8-1).

<span id="page-14-1"></span>**1.6 Requirements Traceability**

The concepts of the methodology for the Adaptive Platform are identical with the concepts of the methodology for the Classic Platform. Hence, we will only mention the

<span id="page-14-6"></span>**[TR\_AMETH\_00101] Definition of tasks, work products and use cases** dThe methodology describes typical use cases by means of activitys, entities to aggregate tasks and their corresponding work products. Tasks are defined as reusable elements: input information (e.g., stored within particular work products) is pro-

<span id="page-14-7"></span>**[TR\_AMETH\_00102] Types and kinds of work products** dWork products are either artifacts or deliverables and can be of the kind AUTOSAR XML, source

<span id="page-14-8"></span>**[TR\_AMETH\_00226] Documentation of work products** dIn order to document design decisions or restrictions during the development process, each work product may

The definitions and figures follow mostly the Software Process Engineering Meta-Model Specification [\[5,](#page-8-4) SPEM] using symbols as per SPEM support of Enterprise Ar-

The following table references the requirements specified in the corresponding require-

**Requirement Description Satisfied by**

system of both AUTOSAR and

<span id="page-14-4"></span>**[RS\_METH\_00018]** The methodology shall be modular [\[TR\\_AMETH\\_00101\]](#page-14-6)

<span id="page-14-5"></span><sup>1</sup>This document describes use cases in Section [2,](#page-18-0) tasks and work products in Section [3.](#page-87-0)

15 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

programming languages

Non-AUTOSAR [ECU](#page-11-2)s

<span id="page-14-2"></span>**[RS\_METH\_00006]** The methodology shall explain how to build an AUTOSAR system

<span id="page-14-10"></span>**[RS\_METH\_00015]** The methodology shall be independent of

<span id="page-14-11"></span>**[RS\_METH\_00016]** The methodology shall support building a

<span id="page-14-3"></span>**[RS\_METH\_00020]** The methodology shall support round-trip engineering

<span id="page-14-9"></span>**[RS\_METH\_00032]** The methodology shall support different abstraction levels

main principles here. Please refer to section 1.5 in [\[1\]](#page-8-0) for further details.

cessed in order to generate new work products.c*[\(RS\\_METH\\_00018\)](#page-14-4)*

aggregate a corresponding documentation.c*[\(RS\\_METH\\_00069\)](#page-15-1)*

code, object code, executable, text or custom.c*[\(RS\\_METH\\_00018\)](#page-14-4)*

AUTOSAR AP R21-11

[1](#page-14-5)

[\[TR\\_AMETH\\_00016\]](#page-73-0) [\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00013\]](#page-48-0)

[\[TR\\_AMETH\\_00212\]](#page-53-0) [\[TR\\_AMETH\\_00213\]](#page-79-0)

[\[TR\\_AMETH\\_00102\]](#page-14-7) [\[TR\\_AMETH\\_00200\]](#page-18-1)

[\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00001\]](#page-22-1) [\[TR\\_AMETH\\_00002\]](#page-47-1) [\[TR\\_AMETH\\_00200\]](#page-18-1) [\[TR\\_AMETH\\_00201\]](#page-22-2) [\[TR\\_AMETH\\_00202\]](#page-23-0) [\[TR\\_AMETH\\_00205\]](#page-73-1)

<span id="page-15-2"></span>**[RS\_METH\_00041]** The methodology shall support top-down

<span id="page-15-12"></span>**[RS\_METH\_00042]** The methodology shall incorporate the

<span id="page-15-3"></span>**[RS\_METH\_00062]** The methodology shall support

<span id="page-15-0"></span>**[RS\_METH\_00056]** The AUTOSAR methodology shall not be

binding time.

<span id="page-15-1"></span>**[RS\_METH\_00069]** It shall be possible to add precise and

work product

<span id="page-15-5"></span>**[RS\_METH\_00075]** The methodology shall specify the tasks of resolving variant

<span id="page-15-4"></span>**[RS\_METH\_00074]** The methodology shall specify binding times

<span id="page-15-6"></span>**[RS\_METH\_00076]** The methodology shall specify a work

<span id="page-15-13"></span>**[RS\_METH\_00077]** The methodology shall support different

<span id="page-15-8"></span>**[RS\_METH\_00078]** The methodology shall explain the typical

<span id="page-15-9"></span>**[RS\_METH\_00079]** The methodology shall explain the typical

the supplier

platforms

<span id="page-15-7"></span>**[RS\_METH\_00201]** The methodology shall explain how to

<span id="page-15-10"></span>**[RS\_METH\_00200]** The methodology shall support building a

suppliers

the [OEM](#page-11-4)

<span id="page-15-11"></span>**[RS\_METH\_00066]** The methodology shall allow activities that reference tools

and bottom-up approaches

usage of industry standard tools

bound to a particular life-cycle model

configuration of parameters with different

human readable documentation to each

product for values of variant selectors

views on the SW-C structure by [OEM](#page-11-4)s and

usage of different views on the system of

usage of different views on the system of

system consisting of several AUTOSAR

16 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

design the services of a system

AUTOSAR AP R21-11

[\[TR\\_AMETH\\_00019\]](#page-59-0) [\[TR\\_AMETH\\_00020\]](#page-49-0) [\[TR\\_AMETH\\_00034\]](#page-59-1) [\[TR\\_AMETH\\_00035\]](#page-43-1) [\[TR\\_AMETH\\_00204\]](#page-18-2)

[\[TR\\_AMETH\\_00013\]](#page-48-0) [\[TR\\_AMETH\\_00018\]](#page-73-2)

[\[TR\\_AMETH\\_00100\]](#page-9-2)

[\[TR\\_AMETH\\_00251\]](#page-18-3)

[\[TR\\_AMETH\\_00012\]](#page-48-1) [\[TR\\_AMETH\\_00013\]](#page-48-0) [\[TR\\_AMETH\\_00016\]](#page-73-0) [\[TR\\_AMETH\\_00018\]](#page-73-2)

[\[TR\\_AMETH\\_00226\]](#page-14-8)

[\[TR\\_AMETH\\_00251\]](#page-18-3)

[\[TR\\_AMETH\\_00251\]](#page-18-3)

[\[TR\\_AMETH\\_00251\]](#page-18-3)

[\[TR\\_AMETH\\_00014\]](#page-48-2) [\[TR\\_AMETH\\_00015\]](#page-48-3) [\[TR\\_AMETH\\_00016\]](#page-73-0) [\[TR\\_AMETH\\_00024\]](#page-75-0)

[\[TR\\_AMETH\\_00029\]](#page-78-1) [\[TR\\_AMETH\\_00033\]](#page-78-2) [\[TR\\_AMETH\\_00203\]](#page-24-1)

[\[TR\\_AMETH\\_00203\]](#page-24-1)

[\[TR\\_AMETH\\_00208\]](#page-36-0) [\[TR\\_AMETH\\_00210\]](#page-37-0)

[\[TR\\_AMETH\\_00001\]](#page-22-1) [\[TR\\_AMETH\\_00007\]](#page-39-1) [\[TR\\_AMETH\\_00008\]](#page-38-1) [\[TR\\_AMETH\\_00009\]](#page-38-2) [\[TR\\_AMETH\\_00212\]](#page-53-0) [\[TR\\_AMETH\\_00213\]](#page-79-0)

<span id="page-16-0"></span>**[RS\_METH\_00202]** The methodology shall explain how to

<span id="page-16-2"></span>**[RS\_METH\_00203]** The methodology shall explain the

Specification

<span id="page-16-1"></span>**[RS\_METH\_00204]** The methodology shall describe how to

<span id="page-16-4"></span>**[RS\_METH\_00205]** The methodology shall describe how to

<span id="page-16-3"></span>**[RS\_METH\_00206]** The methodology shall explain how to

system

Platform

develop an Adaptive Application

high-level usage of the Manifest

configure a machine for the Adaptive

deploy software on the Adaptive Platform

configure the instances of services of a

17 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR AP R21-11

[\[TR\\_AMETH\\_00002\]](#page-47-1) [\[TR\\_AMETH\\_00010\]](#page-43-2) [\[TR\\_AMETH\\_00011\]](#page-43-3) [\[TR\\_AMETH\\_00012\]](#page-48-1) [\[TR\\_AMETH\\_00013\]](#page-48-0) [\[TR\\_AMETH\\_00014\]](#page-48-2) [\[TR\\_AMETH\\_00015\]](#page-48-3) [\[TR\\_AMETH\\_00018\]](#page-73-2) [\[TR\\_AMETH\\_00205\]](#page-73-1) [\[TR\\_AMETH\\_00207\]](#page-36-1) [\[TR\\_AMETH\\_00208\]](#page-36-0) [\[TR\\_AMETH\\_00210\]](#page-37-0)

[\[TR\\_AMETH\\_00003\]](#page-55-1) [\[TR\\_AMETH\\_00004\]](#page-74-1) [\[TR\\_AMETH\\_00005\]](#page-65-1) [\[TR\\_AMETH\\_00021\]](#page-56-1) [\[TR\\_AMETH\\_00022\]](#page-74-2) [\[TR\\_AMETH\\_00023\]](#page-60-0) [\[TR\\_AMETH\\_00024\]](#page-75-0) [\[TR\\_AMETH\\_00025\]](#page-75-1) [\[TR\\_AMETH\\_00026\]](#page-75-2) [\[TR\\_AMETH\\_00027\]](#page-65-2) [\[TR\\_AMETH\\_00028\]](#page-77-1) [\[TR\\_AMETH\\_00029\]](#page-78-1) [\[TR\\_AMETH\\_00033\]](#page-78-2) [\[TR\\_AMETH\\_00214\]](#page-60-1) [\[TR\\_AMETH\\_00215\]](#page-60-2) [\[TR\\_AMETH\\_00216\]](#page-75-3) [\[TR\\_AMETH\\_00217\]](#page-59-2)

[\[TR\\_AMETH\\_00003\]](#page-55-1) [\[TR\\_AMETH\\_00021\]](#page-56-1) [\[TR\\_AMETH\\_00022\]](#page-74-2) [\[TR\\_AMETH\\_00023\]](#page-60-0) [\[TR\\_AMETH\\_00031\]](#page-82-0) [\[TR\\_AMETH\\_00214\]](#page-60-1) [\[TR\\_AMETH\\_00215\]](#page-60-2) [\[TR\\_AMETH\\_00216\]](#page-75-3) [\[TR\\_AMETH\\_00217\]](#page-59-2)

[\[TR\\_AMETH\\_00006\]](#page-83-1) [\[TR\\_AMETH\\_00031\]](#page-82-0) [\[TR\\_AMETH\\_00206\]](#page-83-2) [\[TR\\_AMETH\\_00218\]](#page-83-3) [\[TR\\_AMETH\\_00219\]](#page-84-0) [\[TR\\_AMETH\\_00220\]](#page-85-1) [\[TR\\_AMETH\\_00221\]](#page-85-2) [\[TR\\_AMETH\\_00222\]](#page-84-1) [\[TR\\_AMETH\\_00223\]](#page-84-2) [\[TR\\_AMETH\\_00224\]](#page-82-1) [\[TR\\_AMETH\\_00225\]](#page-86-0)

[\[TR\\_AMETH\\_00005\]](#page-65-1) [\[TR\\_AMETH\\_00027\]](#page-65-2) [\[TR\\_AMETH\\_00028\]](#page-77-1) [\[TR\\_AMETH\\_00029\]](#page-78-1) [\[TR\\_AMETH\\_00033\]](#page-78-2)

<span id="page-17-8"></span>**[RS\_METH\_00207]** The methodology shall explain how to

Platform

<span id="page-17-7"></span>**[RS\_METH\_00208]** The methodology shall support the data

<span id="page-17-0"></span>**1.7 Known Limitations**

<span id="page-17-1"></span>**1.8 Design vs. Deployment**

level [3](#page-17-3)

level [6](#page-17-6)

only.

<span id="page-17-2"></span><sup>2</sup>e.g. for service interfaces

<span id="page-17-6"></span><sup>6</sup>e.g. process vs. process design

<span id="page-17-5"></span><span id="page-17-4"></span><sup>4</sup>e.g. for [PHM](#page-11-6) configuration and checkpoint ID

develop Platform Software for the Adaptive

exchange between different stakeholders

4. may be associated to deployment steps depending on information from design

(a) this may include design data items replicated into deployment artifacts [4](#page-17-4)

5. may be associated to deployment steps having direct counterparts on design

which indicates that the border between design and deployment on the AUTOSAR

<sup>5</sup>e.g. an instance specifier reflects the content of a reference to a port of a software component instance. See also [\[6\]](#page-8-5), the content of references marked with atpUriDef is in scope of design

18 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

adaptive platform is not as easily defined as on the AUTOSAR classic platform.

<span id="page-17-3"></span><sup>3</sup>e.g. [COM](#page-11-5) configuration may depend on com-specs of software component ports

(b) this may need only structural information from design level [5](#page-17-5)

Elaboration of chapter [2.10](#page-71-0) / [3.10](#page-120-0) [Software Cluster Integration](#page-71-0) is pending

Elaboration of chapter [2.11](#page-80-0) / [3.11](#page-130-1) [Software Packaging](#page-80-0) is pending

Please note that the workflow of an individual artifact (or deliverable)

2. may be associated to both design and deployment steps [2](#page-17-2)

1. may be associated exclusively to design steps

3. may be associated exclusively to deployment steps

AUTOSAR AP R21-11

[\[TR\\_AMETH\\_00017\]](#page-73-3) [\[TR\\_AMETH\\_00019\]](#page-59-0) [\[TR\\_AMETH\\_00020\]](#page-49-0) [\[TR\\_AMETH\\_00034\]](#page-59-1) [\[TR\\_AMETH\\_00035\]](#page-43-1) [\[TR\\_AMETH\\_00212\]](#page-53-0) [\[TR\\_AMETH\\_00213\]](#page-79-0)

[\[TR\\_AMETH\\_00204\]](#page-18-2)

<span id="page-18-0"></span>**2 Use Cases for the Adaptive Platform**

Software Process Engineering Meta-Model Specification].

structured by the following domains of development:

• Analysis

• Architecture and Design

• [System](#page-13-4) Development

• Software Development

• Integration and Deployment

c*[\(RS\\_METH\\_00018,](#page-14-4) [RS\\_METH\\_00032\)](#page-14-9)*

form (by following their general meanings):

c*[\(RS\\_METH\\_00041,](#page-15-2) [RS\\_METH\\_00208\)](#page-17-7)*

code-generation or pre-compile time.

*[METH\\_00076\)](#page-15-6)*

This chapter describes the main use cases for building a system based on the AUTOSAR Adaptive Platform in terms of tasks and work products according to [\[5,](#page-8-4)

<span id="page-18-1"></span>**[TR\_AMETH\_00200] Domains of development utilized for the methodology of the AUTOSAR Adaptive Platform** dThe methodology of the Adaptive Platform shall be

<span id="page-18-2"></span>**[TR\_AMETH\_00204]**{DRAFT} **Develop the System** dThe subsequent specifications of the Classic Platform methodology [\[1\]](#page-8-0) shall also be applicable for the Adaptive Plat-

• *Development of the System ([TR\_METH\_01046])* and *(Develop) the overall system ([TR\_METH\_01048])*, which talk about the refinement of the [VFB](#page-12-5) by the definition of a topology of [ECU-Instance](#page-12-2)s and networks and the deployment of software components onto [ECU-Instance](#page-12-2)s, with the extensions necessary for the [Vehicle Software Architecture](#page-90-3) and the additions to specify [Machine](#page-13-0)s

• *Two phase development approach ([TR\_METH\_01047])* and *Interaction between organizations ([TR\_METH\_01049])*, which structures the collaboration between

<span id="page-18-3"></span>**[TR\_AMETH\_00251]**{DRAFT} **Variant handling** dThe variant mechanisms as known

Any design time related [AP](#page-10-4) configuration item has implicitly a latest binding time of

Any [AP](#page-10-4) configuration item defined as manifest content is subject to post-build and runtime variance: the behavior of an [Adaptive Software](#page-12-0) can be changed by replacing manifest files only.c*[\(RS\\_METH\\_00062,](#page-15-3) [RS\\_METH\\_00074,](#page-15-4) [RS\\_METH\\_00075,](#page-15-5) [RS\\_-](#page-15-6)*

Figure [2.1](#page-19-0) shows the main areas of the Adaptive Platform methodology reaching from

19 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and the corresponding mapping of [Machine](#page-13-0)s to [ECU-HW](#page-11-0)s.

different parties, like between OEMs and their suppliers.

from [CP](#page-11-7) apply to [AP](#page-10-4) only for configuration items shared with [CP](#page-11-7).

 

 

-

-

High level architecture via several design and integration steps to application imple-

 !"# \$%"&% \$&%"

 

 -

 -

-

-

-

-

 

 

 

 

 

-

-

 

 

 

 

./ + -0\* ,/ ( 

' 

<span id="page-19-0"></span>.// ( 

**Figure 2.1: Adaptive Methodology**

20 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

' () \* , \* 

mentation and SW packaging.

 

 

 

' ()\* 

\*+ , \*- 

 

-

-

-

 

 

 

-

AUTOSAR AP R21-11

 

1 2+ ( .\*)\*

 

 

<span id="page-20-0"></span>**2.1 System - High Level Architecture**

in [Adaptive Methodology Library](#page-87-0) (see chapter [3.1\)](#page-87-1).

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

A typical vehicle will be most likely equipped with [ECU](#page-11-2)s hosting

– and eventually also HW entities with non-AUTOSAR software.

– [ECU-Instance](#page-12-2)s with software developed for the AUTOSAR classic platform ([CP](#page-11-7)) – and [Machine](#page-13-0)s with software developed for the AUTOSAR adaptive platform ([AP](#page-10-4))

The software architecture and [System](#page-13-4) design for the entire vehicle has therefore to cover all these [ECU](#page-11-2)s as well as the communication between these [ECU](#page-11-2)s, considering – communication between AUTOSAR [AP](#page-10-4) and [CP](#page-11-7) hardware and software entities

– communication between AUTOSAR and non-AUTOSAR hardware and software en-

Figure [2.2](#page-20-1) gives an overview of the tasks and work products in scope of [High Level](#page-89-3) [Architecture](#page-89-3). Please find the detailed definitions of these tasks and work products

> «TaskDefinition» Define High Level Architecture

> > «TaskDefinition» Develop Vehicle Software Architecture

«contributes»

«Artifact» Vehicle Software Architecture

«output»

«contributes»

«Deliverable» High Level Architecture

<span id="page-20-1"></span>«TaskDefinition» Define System Topology

**Figure 2.2: High Level Architecture**

21 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

AUTOSAR AP R21-11

«Deliverable» Service Interface Description

«TaskDefinition» Develop Vehicle Hardware Architecture

«contributes»

«Artifact» Vehicle Hardware Architecture

«output»

«contributes»

In a [top-down approach](#page-13-5) the activities related to [Define High Level Archi](#page-87-5)[tecture](#page-87-5) start with [Develop Function Architecture](#page-87-6) and/or [Develop Ab](#page-88-3)[stract Platform Specification](#page-88-3) resulting in the [Function Architecture](#page-89-4) and [Abstract Platform Specification](#page-90-4) contributions to [High Level Archi-](#page-89-3)

1. [Develop Function Architecture](#page-87-6) puts the focus on vehicle functions abstracting from their future implementation: An E/E system architect evaluates and specifies vehicle functions, features and requirements necessary for a specific E/E vehicle project or project family. The resulting [Function Architec](#page-89-4)[ture](#page-89-4) (see [\[TR\\_AMETH\\_00201\]](#page-22-2)) is likely a non-AUTOSAR document (or model) describing function networks representing functionalities that are needed to exe-

2. [Develop Abstract Platform Specification](#page-88-3) puts the focus on a platform independent component model for vehicle functions and their interaction.

[AP](#page-10-4) / [CP](#page-11-7) / non-AUTOSAR software entities or as hardware entities.

• abstract components disregarding their future implementation as AUTOSAR

• communication endpoints based on abstract [PortInterface](#page-13-6) descriptions

• connections between communication endpoints disregarding their future implementation via AUTOSAR [AP](#page-10-4) service discovery or [CP](#page-11-7) connectors or cross

• and defines the required [AP](#page-10-4) and [CP](#page-11-7) intra and cross platform communication as well as the demand for "external" communication with non-AUTOSAR

Figure [2.3](#page-23-1) outlines the derivation of [Vehicle Software Architecture](#page-90-3) from

Please see also explanatory documents for [AP](#page-10-4) and [CP](#page-11-7) software architecture [\[7,](#page-8-6) Explanation of Adaptive Platform Software Architecture] and [\[8,](#page-8-7) Layered Software

4. [Develop Vehicle Hardware Architecture](#page-88-5) puts the focus on [ECU](#page-11-2)s hosting the software entities from [Vehicle Software Architecture](#page-90-3). The resulting [Vehicle Hardware Architecture](#page-90-5) specifies the required [ECU](#page-11-2)s with their [HW](#page-11-8) resources for [AP](#page-10-4) ([Machine](#page-13-0)s), [CP](#page-11-7) ([ECU-Instance](#page-12-2)s) and communica-

<span id="page-21-0"></span><sup>1</sup>Non-AUTOSAR software is out of scope here. In case of demand for "external" communication with

22 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

non-AUTOSAR entities both sides need to exchange messages compatible on bus-level.

3. [Develop Vehicle Software Architecture](#page-88-4) puts the focus on software components targeting at AUTOSAR [AP](#page-10-4) or [CP](#page-11-7) in any combination. [1](#page-21-0) The resulting

[Vehicle Software Architecture](#page-90-3) (see [\[TR\\_AMETH\\_00202\]](#page-23-0))

• allocates functionalities to [AP](#page-10-4) and [CP](#page-11-7) platforms

The resulting [Abstract Platform Specification](#page-90-4) identifies

[tecture](#page-89-3):

cute particular vehicle functions.

(see [\[TR\\_AMETH\\_00001\]](#page-22-1)).

platform communication.

entities.

Architecture].

[Function Architecture](#page-89-4).

Figure [2.6](#page-27-0) outlines the association of software entities from [Vehicle Soft](#page-90-3)[ware Architecture](#page-90-3) to hardware entities from [Vehicle Hardware Archi-](#page-90-5)

<span id="page-22-1"></span>**[TR\_AMETH\_00001]**{DRAFT} **Identify Abstract Port Interfaces** dThis activity specifies capabilities of [PortInterface](#page-13-6)s required for communication endpoints in [Ab-](#page-90-4)

The abstract [PortInterface](#page-13-6)s as defined in [\[9,](#page-8-8) Specification of Abstract Platform]

• *commands* as an abstracted form of [AP](#page-10-4) methods and [CP](#page-11-7) client/server operations

• *indications* as an abstracted form of [AP](#page-10-4) events or fields and [CP](#page-11-7) sender/receiver

• *attributes* as an abstracted form of AP fields and collected CP client/server oper-

• all using abstracted data types outlining the demand for future concrete [AP](#page-10-4) and

and may be seen as a preparation step towards the development of [AP](#page-10-4) or [CP](#page-11-7) Software

This activity is optional and will not show up in a [bottom-up approach](#page-12-6).c*[\(RS\\_-](#page-15-7)*

<span id="page-22-2"></span>**[TR\_AMETH\_00201]**{DRAFT} **Develop a Function Architecture** dAn engineer, e.g. an E/E system architect, may evaluate features and requirements necessary for a specific E/E vehicle project in order to form an appropriate [Function Architecture](#page-89-4)

The [Function Architecture](#page-89-4) consists of a number of vehicle functions with their

In an analysis step, a vehicle function may be detailed into a number of function blocks which later lead to the abstract [SWC](#page-11-3)s in the derived [Abstract Platform Specifi-](#page-90-4)

23 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Note, that function blocks may be realized in software or hardware or as a mix of

tion infrastructure.

[stract Platform Specification](#page-90-4).

ations, sender/receiver data prototypes

– any assignment to platform specific software components types

during the activity [Develop Function Architecture](#page-87-6).

• A function block encapsulates a specific functionality.

interfaces and the corresponding connections.

Please be aware that this is independent of – any assignment to a specific network binding,

*[METH\\_00201,](#page-15-7) [RS\\_METH\\_00032\)](#page-14-9)*

<span id="page-22-0"></span>**2.1.1 Overall System View**

[tecture](#page-90-5).

data prototypes

[CP](#page-11-7) data types.

specify

entities.

[cation](#page-90-4):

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

**Figure 2.3: From the [Function Architecture](#page-89-4) to a [Vehicle Software Architec-](#page-90-3)**

<span id="page-23-0"></span>**[TR\_AMETH\_00202]**{DRAFT} **Develop a Vehicle Software Architecture** dAn engineer, e.g. a software architect, could take the [Function Architecture](#page-89-4) and/or a [Abstract Platform Specification](#page-90-4) as input to derive a corresponding [Ve](#page-90-3)[hicle Software Architecture](#page-90-3) while executing the activity [Develop Vehicle](#page-88-4)

The [Vehicle Software Architecture](#page-90-3) provides a dedicated view of all AUTOSAR software entities and their communication relations within the E/E vehicle

24 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• AUTOSAR software components of the Adaptive Platform ([AP](#page-10-4) [SWC](#page-11-3)s),

• AUTOSAR software components of the Classic Platform ([CP](#page-11-7) [SWC](#page-11-3)s),

**Vehicle Software Architecture (AUTOSAR only)**

**Derive Vehicle Software Architecture from Abstract Platform Specification**

**translation**

**abstract SWC 6**

**Function Block B.1**

**adaptive SWC 6**

<span id="page-23-1"></span>**communication signal / service** 

**Vehicle Function B**

> **Function Block B.2**

This activity is optional and will not show up in a [bottom-up approach](#page-12-6).c*[\(RS\\_-](#page-14-9)*

execute a particular vehicle function.

*[METH\\_00032\)](#page-14-9)*

**Function Block A.1**

**Vehicle Function A**

> **Function Block A.2**

**abstract SWC 1**

**adaptive SWC 1**

**[ture](#page-90-3)**

system, with

**abstract SWC 5**

**adaptive SWC 5**

[Software Architecture](#page-88-4).

**service-oriented** 

AUTOSAR AP R21-11

**Vehicle Function D**

> **Function Block D.2**

**Function Block D.1**

> **abstract SWC 7**

Non-AUTOSAR

**non-AUTOSAR SWC 7 external communication**

• AUTOSAR software compositions with arbitrary combinations of [AP](#page-10-4) and/or [CP](#page-11-7)

∗ adaptive (i.e. service oriented) communication between [AP](#page-10-4) [SWC](#page-11-3)s

∗ service oriented communication between [AP](#page-10-4) and [CP](#page-11-7) [SWC](#page-11-3)s via [SOME/IP](#page-11-9)

∗ communication between [AP](#page-10-4) and [CP](#page-11-7) [SWC](#page-11-3)s via signal/service translation

**–** with external software entities (e.g. non-AUTOSAR [SWC](#page-11-3)s not covered by

∗ classic (i.e. signal based) communication between [CP](#page-11-7) [SWC](#page-11-3)s

This activity is optional and will not show up in a [bottom-up approach](#page-12-6).c*[\(RS\\_-](#page-14-9)*

Please be aware that [SWC](#page-11-3)s allocated to different [ECU](#page-11-2)s may exchange data through the

The communication end points of [SWC](#page-11-3)s are [Port](#page-13-3)s typed by a particular [PortInter](#page-13-6)[face](#page-13-6) definition. In case of the Adaptive Platform, interfaces are expressed as [Service](#page-113-3)

<span id="page-24-1"></span>**[TR\_AMETH\_00203]**{DRAFT} **Derive Sub-Systems** dA sub-system is a reduced part of the overall technical system and emphasizes on relevant aspects of it. Feasible use

[Interfaces](#page-113-3) tailored for the individual service oriented communication use cases.

• derive a pure AUTOSAR Classic Platform sub-system as [VFB](#page-12-5) view

• derive a view on a mixed Adaptive/Classic Platform sub-system.

• functional aspects, e.g. scoping of sub-system by vehicle functions

• logistics, e.g. scoping of sub-system by intended sub-contracting

at an AUTOSAR Adaptive Platform stack either at an AUTOSAR Classic Platform stack.

• technology aspects, e.g. scoping of sub-system by AUTOSAR platform

Any sub-system may interact with other sub-systems: in such cases software components allocated to different sub-systems communicate. To support this the sub-

<span id="page-24-2"></span><sup>2</sup>Figure [2.3](#page-23-1) From the [Function Architecture](#page-89-4) to a [Vehicle Software Architecture](#page-23-1) shows that a vehicle function may be implemented by one or more software components targeting either

25 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• derive a pure AUTOSAR Adaptive Platform sub-system

Motivations for the decomposition into sub-systems are

• the communication between software components

[Vehicle Software Architecture](#page-90-3)).

**–** local to [Vehicle Software Architecture](#page-90-3) with

[SWC](#page-11-3)s,

*[METH\\_00032\)](#page-14-9)*

cases are

[2](#page-24-2)

communication infrastructure.

<span id="page-24-0"></span>**2.1.2 Derive Sub-Systems**

**signal-based communication**

**Extract sub-system as CP VFB View**

[3](#page-25-0)

**classic SWC 3**

**classic SWC 3**

system shall include [PortInterface](#page-13-6) definitions at least for the AUTOSAR Adaptive and Classic Platform software component ports interfacing to other sub-systems.

**Vehicle Software Architecture**

**signal / service translation**

**Extract sub-system as AP/CP Mixed View**

**AP/CP Mixed View**

<span id="page-25-1"></span>**Figure 2.4: Extract sub-systems from [Vehicle Software Architecture](#page-90-3)**

The overall [Vehicle Software Architecture](#page-90-3) covers a whole [System](#page-13-4) considering all AUTOSAR software entities of a vehicle. The next steps in a [top-down ap](#page-13-5)[proach](#page-13-5) are related to the decomposition into sub-systems - eventually with arbitrary intermediate levels - until platform specific sub-systems (see [\[TR\\_AMETH\\_00203\]](#page-24-1)) are

• A mixed [AP](#page-10-4) and [CP](#page-11-7) sub-system will be handled like [Vehicle Software Ar](#page-90-3)[chitecture](#page-90-3) with limited scope (covering only parts of the AUTOSAR software

• A [CP](#page-11-7) sub-system extracted from [Vehicle Software Architecture](#page-90-3) covers [CP](#page-11-7) software of arbitrary [CP](#page-11-7) [ECU-Instance](#page-12-2)s in a vehicle. This [CP](#page-11-7) system will be handled as per [CP](#page-11-7) Methodology with the step by step decomposition into System Extract for multiple ECUs, System Extract for a single ECU, ECU Extract down to

<span id="page-25-0"></span><sup>3</sup>Figure [2.4](#page-25-1) Extract sub-systems from [Vehicle Software Architecture](#page-25-1) shows three possible

26 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

views on sub-systems derived from the [Vehicle Software Architecture](#page-90-3).

**classic SWC 2**

> **classic SWC 2**

This activity is optional.c*[\(RS\\_METH\\_00078,](#page-15-8) [RS\\_METH\\_00079\)](#page-15-9)*

**adaptive SWC 6**

**adaptive SWC 6**

**adaptive SWC 1**

**AP View**

reached.

in a vehicle).

Software Cluster Extract.

**adaptive SWC 1**

**adaptive SWC 5**

> **service-oriented communication**

**adaptive SWC 5**

**Extract sub-system as AP View**

AUTOSAR AP R21-11

**classic SWC 4**

> **external communication**

**classic SWC 4**

**CP VFB View**

**CP VFB View**

**classic SWC 4**

> **classic SWC 4**

**classic SWC 3**

**optional CP Software Clusters**

**classic SW Cluster 4**

**classic SWC 3**

**classic SW Cluster 3**

**classic SWC 2**

• A [AP](#page-10-4) sub-system extracted from [Vehicle Software Architecture](#page-90-3) covers [AP](#page-10-4) software of arbitrary [AP](#page-10-4) [Machine](#page-13-0)s in a vehicle. This [AP](#page-10-4) System will be handled as per [AP](#page-10-4) Methodology with the decomposition into Machine (Design) Ex-

• At least the communication endpoints of extracted sub-systems need (outlined but technology specific) [PortInterface](#page-13-6) descriptions (as concretion of the ab-

Figure [2.4](#page-25-1) outlines the derivation of sub-systems from [Vehicle Software Archi-](#page-90-3)

Please be aware that [Vehicle Software Architecture](#page-90-3) is required only in a

In a [bottom-up approach](#page-12-6) the [Vehicle Software Architecture](#page-90-3) is clearly optional but may be aggregated from the individually created [CP](#page-11-7) and/or [AP](#page-10-4) sub-systems.

> **classic SWC 2**

**Map to adaptive software cluster Optionally map to classic software cluster**

<span id="page-26-0"></span>**Figure 2.5: Specify software clusters for sub-systems**

The adaptive and classic [SWC](#page-11-3)s identified in [Vehicle Software Architecture](#page-90-3) need to be deployed on [ECU](#page-11-2)s identified in [Vehicle Hardware Architecture](#page-90-5):

27 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**–** This is mandatory in [AP](#page-10-4) only: here [SWC](#page-11-3)s are integrated to an executable that

**–** For [CP](#page-11-7) software clusters allow a grouping of [SWC](#page-11-3)s to be deployed together

• Figure [2.5](#page-26-0) outlines the grouping of [SWC](#page-11-3)s into software clusters.

**AP/CP Mixed View**

tract down to Software Cluster Extract.

[tecture](#page-90-3).

**AP View**

**adaptive SWC 5**

**AP Software Clusters**

**adaptive SW Cluster 2 adaptive executable 2**

can be deployed to a specific [Machine](#page-13-0).

to a specific [ECU-Instance](#page-12-2).

**adaptive SWC 6**

**adaptive SWC 1**

**adaptive SWC 1**

**adaptive SW Cluster 1 adaptive executable 1**

**adaptive SWC 5**

stract [PortInterface](#page-13-6)s from [\[TR\\_AMETH\\_00001\]](#page-22-1)).

[top-down approach](#page-13-5) at [Define High Level Architecture](#page-87-5).

**adaptive SWC 6**

**optional CP Software Clusters**

• Finally we can map the software clusters to HW entities.

**adaptive SW Cluster 2 adaptive executable 2**

**adaptive SWC 6**

[Vehicle Hardware Architecture](#page-90-5).

**AP Software Clusters**

**Machine 1**

a vehicle. This hardware topology consists of

either a specific [CP](#page-11-7) [ECU-Instance](#page-12-2)

either a specific combination of these.

either a specific [AP](#page-10-4) [Machine](#page-13-0)

**adaptive SW Cluster 1 adaptive executable 1**

**[Instance](#page-12-2)s or [Machine](#page-13-0)s**

**adaptive SWC 5**

**adaptive SWC 1**

Figure [2.6](#page-27-0) outlines the allocation of software clusters from [Vehicle Software](#page-90-3) [Architecture](#page-90-3) to [HW](#page-11-8) entities for [AP](#page-10-4) ([Machine](#page-13-0)s) and [CP](#page-11-7) ([ECU-Instance](#page-12-2)s) from

**Vehicle Hardware Architecture**

<span id="page-27-0"></span>**Figure 2.6: Map software entities from [Vehicle Software Architecture](#page-90-3) to [ECU-](#page-12-2)**

The overall [Vehicle Hardware Architecture](#page-90-5) (as outlined in figure [2.7\)](#page-28-0) covers the topology of all [ECU](#page-11-2)s along with the interconnecting communication infrastructure in

• Connectors between nodes representing the communication possibilities.

cation technologies like CAN or Ethernet for [CP](#page-11-7) and [SOME/IP](#page-11-9) for [AP](#page-10-4).

This allows to take part in the communication clusters of the required communi-

• Connectors for over-the-air communication (e.g. for vehicle-to-vehicle communi-

28 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Nodes representing physical or virtual [ECU-HW](#page-11-0) items that host

cation use cases or software update over-the-air use cases).

**Map adaptive software clusters to Machines Map classic software coponents/clusters to ECU Instances**

**classic SW Cluster 3**

ECU-HW 1 ECU-HW 2

**ECU-Instance 1**

**classic SWC 2**

AUTOSAR AP R21-11

**classic SW Cluster 4**

**ECU-Instance 2**

**classic SWC 4**

**classic SWC 3**

ECU-HW 3

**Machine 2**

**Ethernet VLAN for communication via signal / service translation**

**Vehicle Hardware Architecture**

**ECU-Instance 2**

**Figure 2.7: Specify the overall [Vehicle Hardware Architecture](#page-90-5)**

29 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

ECU-HW 1 ECU-HW 2

<span id="page-28-0"></span>**CAN for signal based communication**

**ECU-Instance 1**

**Machine 1**

**Ethernet VLAN** 

**for service oriented communication**

AUTOSAR AP R21-11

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

Figure [2.8](#page-29-1) gives an overview of the tasks and work products in scope of [System De](#page-93-4)[sign](#page-93-4). Please find the detailed definitions of these tasks and work products in [Adaptive](#page-87-0)

Main inputs are [Vehicle Software Architecture](#page-90-3) and [Vehicle Hardware](#page-90-5) [Architecture](#page-90-5) from [High Level Architecture](#page-89-3), see also chapter [2.1.2.](#page-24-0) The [System Design](#page-93-4) represents a – preferably platform specific – sub-system derived

> «Deliverable» Service Interface Description

«TaskDefinition» Define Signal to Service Translation

«input»

«Artifact» Signal to Service Translation Description

<span id="page-29-0"></span>**2.2 System Design**

System Design

«TaskDefinition» Define Global Time

«Artifact» Global Time Description

«contributes»

«Deliverable» Service Instance Description

 

«output»

<span id="page-29-2"></span>The [System Design](#page-93-4) consists of

tion needs. This includes:

[Software Cluster Design.](#page-61-0)

--

[Methodology Library](#page-87-0) (see chapter [3.2\)](#page-91-0).

from [High Level Architecture](#page-89-3).



-

-

«output»

«TaskDefinition» Define Network Management

«Artifact» Network Management Description

«contributes»

«Deliverable» System Design

> <span id="page-29-1"></span>«TaskDefinition» Define Machine Design

**Figure 2.8: System Design**

1. [System Topology Description](#page-94-2) as outcome of task [Define System](#page-92-2) [Topology](#page-92-2) with the intention to refine the [Vehicle Software Architecture](#page-90-3) and to define sub-systems with the required functionalities and their communica-

30 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Specify groups for distributed but coherent functionality. These function groups will be detailed as [SW Cluster Design Description](#page-117-3)s during

«contributes»

AUTOSAR AP R21-11

«TaskDefinition» Define System Topology

«input»

«Artifact» System Topology Description

> «Deliverable» Machine Design

«extends»

, the instantiation of service

In [AP](#page-10-4) the [Function Group Description](#page-95-0) defines a set of cohesive executable instances (aka application processes) likely having run-time interde-

• Specify the network connectivity for the communication clusters of the required communication technologies like CAN or Ethernet for [CP](#page-11-7) and

For Ethernet (and of course also [SOME/IP](#page-11-9)) the [Network Endpoint](#page-95-1) [Description](#page-95-1) defines the network addresses (as Internet Protocol version 4 or version 6 address and/or Media-Access-Control (MAC) multicast address) for the individual communication connectors of [ECU](#page-11-2)s (or to be more precise of the [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Machine](#page-13-0)s) taking part in a com-

• Specify the network of services as [Service Topology Description](#page-95-2). This includes the specification of service interfaces (see chapter [2.3\)](#page-38-0), the

providers, the allocation of service instances to the [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Machine](#page-13-0)s and finally also the allocation of service instances to network

Optionally also the instantiation of service consumers and the connectivity between service providers and consumers via provided and required service

Please be aware that this is abstracted from the actual functionality of service providers and consumers but constrains the technology binding of their

<span id="page-30-3"></span>2. Some initial [SW Cluster Design Description](#page-117-3) as outcome of task [Iden](#page-92-3)[tify Software Cluster](#page-92-3) with the intention to define the major building blocks in the sub-system software architecture. See chapter [2.9](#page-61-0) [Software Cluster De-](#page-61-0)

We shall/may group software components into software clusters with the intention to deploy the software clusters on an [ECU](#page-11-2). For [CP](#page-11-7) this is an optional grouping to facilitate the mapping of [SWC](#page-11-3)s to [ECU-Instance](#page-12-2)s. For [AP](#page-10-4) this is a mandatory grouping of [SWC](#page-11-3)s taking part in the build of executables to be deployed on a

See also chapter Software Distribution in [\[6,](#page-8-5) Manifest Specification] and chapter

<span id="page-30-0"></span><sup>4</sup>A physical channel is the transmission medium that is used to send and receive information between communicating [ECU](#page-11-2)s. This element represents a physical connection (in case of CAN, FlexRay, LIN) or

<span id="page-30-1"></span><sup>5</sup>Services are based on technology independent interfaces but require technology specific IDs to be used in service oriented communication. Therefore service (instances) need to be explicitly specified

<span id="page-30-2"></span><sup>6</sup>The demand for service providers and consumers and their connectivity is visible as ports and

31 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[sign](#page-61-0) for the actual elaboration of [SW Cluster Design Description](#page-117-3).

pendencies.

[SOME/IP](#page-11-9) for [AP](#page-10-4).

munication cluster.

instances may be specified.

Software Cluster in [\[10,](#page-8-9) System Template] .

with a technology binding for [SOME/IP](#page-11-9) or DDS etc..

connectors in [Abstract Platform Specification](#page-90-4)

a logical connection ([VLAN](#page-12-7) in case of Ethernet) between communicating devices.

endpoints.

implementation.

specific [Machine](#page-13-0).

[4](#page-30-0)

definition of technology specific services [5](#page-30-1) [6](#page-30-2)

<span id="page-31-2"></span>3. [Global Time Description](#page-93-5) as outcome of task [Define Global Time](#page-91-4) with the intention to take part in the vehicle-wide time synchronization of [ECU](#page-11-2)s. [7](#page-31-0)

[chine](#page-13-0)s need to synchronize to the same time bases.

the communication infrastructure.

Ethernet.

Functional Cluster **X**

**[chine](#page-13-0)s**

It may be necessary that several [ECU](#page-11-2)s in a vehicle E/E system need to act in concert while executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Ma-](#page-13-0)

Please see in the schematic figure [2.9](#page-31-1) [Synchronize functional clusters across](#page-31-1) [CP](#page-11-7)-[ECU-Instance](#page-31-1)s and [AP](#page-10-4)-[Machine](#page-13-0)s how the involved global time functional clusters (labeled **X** in diagram) may exchange synchronization messages through

[Global Time Description](#page-93-5) for [AP](#page-10-4) describes how the [Machine](#page-13-0)s in scope take part in the Global Time Synchronization of a vehicle. This happens via Ethernet. For [CP](#page-11-7) the Global Time Synchronization may happen via CAN or

See also chapter Time Synchronization Deployment in [\[6,](#page-8-5) Manifest Specification]

**Synchronize Functional Clusters for a specific purpose**

BSW Module **X**

Ethernet VLAN for sync. X

**Figure 2.9: Synchronize functional clusters across [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Ma-](#page-13-0)**

<span id="page-31-3"></span>4. [Network Management Description](#page-94-3) as outcome of task [Define Network](#page-91-5) [Management](#page-91-5) with the intention to take part in the vehicle-wide wake-up and sleep

Please see in the schematic figure [2.9](#page-31-1) [Synchronize functional clusters across](#page-31-1) [CP](#page-11-7)-[ECU-Instance](#page-31-1)s and [AP](#page-10-4)-[Machine](#page-13-0)s how the involved network management functional clusters (labeled **X** in diagram) may exchange synchronization mes-

<span id="page-31-0"></span><sup>7</sup>A very trivial example for this requirement is the activation of turn indicators in a car. These are rarely connected to a single ECU (which could take care of synchronously flashing the turn indicators)

32 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**exchange synchronization messages**

and chapter Global Time Synchronization in [\[10,](#page-8-9) System Template].

<span id="page-31-1"></span>ECU-HW 1 ECU-HW 2

behavior of Networks (and network-connectors of [ECU](#page-11-2)s).

sages through the communication infrastructure.

but their synchronized execution is still essential for the vehicle operation.

**Machine 1 ECU-Instance 1 ECU-Instance 2**

BSW Module **X**

AUTOSAR AP R21-11

ECU-HW 3

**Machine 2 Machine 3**

Functional Cluster **X**

**no participation in synchronization**

Typically an [OEM](#page-11-4) provides the network configuration with all configuration settings that are relevant for the network management functional clusters across all con-

[Network Management Description](#page-94-3) for [AP](#page-10-4) describes how the [Machine](#page-13-0)s in

See also TPS\_MANI\_03166 and TPS\_MANI\_03226 and related explanations in [\[6,](#page-8-5) Manifest Specification] and chapter Network Management in [\[10,](#page-8-9) System Tem-

5. [Signal to Service Translation Description](#page-96-4) as outcome of task [De](#page-93-6)[fine Signal to Service Translation](#page-93-6) with the intention to define how [SOME/IP](#page-11-9) serialized communication of [AP](#page-10-4) can be translated into signal based

The above mentioned tasks may be executed - as per demand - in arbitrary order.

Figure [2.10](#page-33-0) shows the tailored task and work product definitions of [System Design](#page-93-4) in a top-down usage scenario targeting at a vehicle wide system description. This may

Define the major building blocks in the sub-system software architecture (see overview in list item [2](#page-30-3) on page [31\)](#page-30-3) for software entities and sub-systems identified in [Vehicle Software Architecture](#page-90-3), see also [\[TR\\_AMETH\\_00203\]](#page-24-1).

Define the vehicle-wide time synchronization of [ECU](#page-11-2)s (see overview in list item [3](#page-31-2)

<span id="page-32-1"></span><sup>8</sup>AUTOSAR Adaptive Network Management (NM) is based on periodic NM messages between nodes in the network. The reception of NM messages indicates that the sender of this message wants to keep a partial network awake. If any node is ready to go to sleep mode, it stops sending NM messages, but as long as NM messages from other nodes are received, it postpones the transition to sleep mode.

33 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

nected [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Machine](#page-13-0)s in a vehicle.

See chapter [2.2.3](#page-35-0) [Signal to Service Translation](#page-35-0) for details.

communication of [CP](#page-11-7) and vice versa.

<span id="page-32-0"></span>**2.2.1 System Design Usage Scenario (top-down)**

• [Define \(complete\) System Topology](#page-92-2) with

– [Define Function Groups](#page-92-2) – [Define Network Endpoints](#page-92-2) – [Define Service Topology](#page-92-2)

– [Decompose System into Sub-Systems](#page-92-2)

(see overview in list item [1](#page-29-2) on page [30\)](#page-29-2)

• [Define system-wide Global Time:](#page-91-4)

on page [32\)](#page-31-2) .

• [Identify Software Clusters for function groups:](#page-92-3)

start from scratch or from some base line system description.

plate].

Elements are:

scope take part in the overall network management in a vehicle. [8](#page-32-1)

**Network Management Description**

**Define systemwide Network Management**

This enables the synchronization of the global time functional clusters across all

Define the vehicle-wide wake-up and sleep behavior of Networks (see overview

This enables the network management functional clusters across all connected [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Machine](#page-13-0)s to control the network-connectors as per

**Develop System Design (top-down approach)**

**Define systemwide Global Time**

**System Design**

<span id="page-33-0"></span>**Figure 2.10: How to elaborate System Design (top-down approach)**

The top-down approach leads to the following work products tailored for [System](#page-13-4)-

as outcome of [Define \(complete\) System Topology](#page-92-2) considering sub-systems, function groups, network endpoints and the service topology as per current sys-

as outcome of [Identify Software Clusters for function groups](#page-92-3) identifying and describing the software clusters implementing the function groups as per current

34 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Global Time Description**

connected [CP](#page-11-7)-[ECU-Instance](#page-12-2)s and [AP](#page-10-4)-[Machine](#page-13-0)s to same time bases.

• [Define system-wide Network Management:](#page-91-5)

expected wake-up and sleep behavior.

in list item [4](#page-31-3) on page [32\)](#page-31-3).

**System Topology Description**

• [System Topology Description](#page-94-2)

as outcome of [Define system-wide Global Time](#page-91-4)

as outcome of [Define system-wide Network Management](#page-91-5)

• [Network Management Description](#page-94-3)

• [SW Cluster Design Description](#page-117-3)s

• [Global Time Description](#page-93-5)

tem design scope.

system design scope.

**Define (complete) System Topology** • Decompose System into Sub-Systems

• Define Function Groups • Define Network Endpoints • Define Service Topology

**Start activities in arbitrary order**

scope:

AUTOSAR AP R21-11

**Software Cluster Design Description**

**Identify Software Clusters for function groups**

**System Topology Contribution**

**Define the System Topology Contribution for a Machine**

• Define the Sub-System for a Machine • Contribute Function Groups for a Machine • Contribute Network Endpoints for a Machine • Contribute the Service Topology for a Machine

**Network Connector Description**

<span id="page-34-0"></span>**2.2.2 System Design Usage Scenario (bottom-up)**

[work Endpoints for a Machine](#page-94-2)

**Software Cluster Description**

• [Software Cluster Descriptions](#page-117-3)

scope:

scope.

**Outline the Sub-System in scope of a specific Machine**

**Start system-design activities from Machine perspective**

[2.7.1](#page-56-0) [Machine Design Usage Scenario\)](#page-56-0)

• [Define the System Topology Contribution for a Machine](#page-94-2)

• [Outline the Sub-System in scope of a specific Machine](#page-92-3)

**Define the Machine Design Locally**

<span id="page-34-1"></span>**Contribution to System Design**

to identify the [Software Cluster](#page-13-7)s in scope.

[AP](#page-10-4)-[Machine](#page-13-0).

Elements are:

Figure [2.11](#page-34-1) shows the tailored task and work product definitions of [System Design](#page-93-4) in a bottom-up usage scenario targeting at a [Contribution to System Design](#page-93-4) for a specific

with the intention to [Define the Sub-System for a Machine](#page-94-2) and [Contribute Net-](#page-94-2)

eventually in combination with [Define the Machine Design Locally](#page-109-4) (see chapter

**Develop System Design (bottom-up approach)**

**Figure 2.11: How to elaborate System Design (bottom-up approach)**

The bottom-up approach leads to the following work products tailored for [Machine](#page-13-0)-

35 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

as outcome of [Outline the Sub-System in scope of a specific Machine](#page-92-3) identifying the software clusters implementing the function groups as per current machine

Develop Machine Design

AUTOSAR AP R21-11

**Service Discovery Description**

as outcome of [Define the System Topology Contribution for a Machine](#page-94-2) considering function groups, network endpoints and the service topology as per current

Figure [2.12](#page-35-1) [Signal to Service Translation](#page-35-1) outlines the activity of designing the service oriented communication between Classic and Adaptive Platform software entities, if (and only if) the [CP](#page-11-7) side does not directly and completely fulfill the [SOME/IP](#page-11-9) message

Service Interface Design Software Cluster Design

**Service Interface** 

**System Design**

**Develop System Design (Signal to Service Translation)**

• Map events • Map methods • Map fields

<span id="page-35-1"></span>**Figure 2.12: Signal to Service Translation**

• The background of this activity is the request to enable service oriented communication between applications of a Classic Platform (CP) [ECU-Instance](#page-12-2) and

• If [CP](#page-11-7) communicates as per [SOME/IP](#page-11-9) no signal to service translation is necessary.

**–** [CP](#page-11-7) communicates directly via Ethernet and fulfills the [SOME/IP](#page-11-9) message

**–** a [CP Gateway](#page-11-10) does the necessary translation (e.g. from CAN) to the

36 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

those of an Adaptive Platform (AP) [Machine](#page-13-0) via [SOME/IP](#page-11-9).

**Define Service Instance**

**Define Signal to Service Translation**

• Map SOME/IP messages

**Signal to Service Translation Description**

• [System Topology Contribution](#page-94-2)

<span id="page-35-0"></span>**2.2.3 Signal to Service Translation**

**Define Service Interface Description**

machine scope.

format.

for

**Map AP and CP interface elements in their definition and in their instantiation**

This is the case if

format.

[SOME/IP](#page-11-9) message format.

**Classic Platform Interfaces** 

• Sender/Receiver • Client/Server • Trigger

Remarks:

AUTOSAR AP R21-11

**Service Instance Description**

**Classic Platform Communication Matrix**

• Otherwise a signal to service translation as per [\[TR\\_AMETH\\_00207\]](#page-36-1),

**–** Unfortunately [CP](#page-11-7) does not support service interfaces. Thus, the equivalent to an [AP](#page-10-4) service interface may be composed of different types of [CP](#page-11-7) [Port-](#page-13-6)[Interface](#page-13-6)s like Sender/Receiver, Client/Server or Trigger interfaces.

**–** A signal to service translation specification needs to cover the mapping of [AP](#page-10-4) and [CP](#page-11-7) interface elements as well as the mapping of data instances (i.e.

[SOME/IP](#page-11-9) messages from [AP](#page-10-4) service instances and [CP](#page-11-7) signals).

<span id="page-36-1"></span>**[TR\_AMETH\_00207]**{DRAFT} **Design communication between Classic Platform ([CP](#page-11-7)) [ECU-Instance](#page-12-2)s and Adaptive Platform ([AP](#page-10-4)) [Machine](#page-13-0)s** d[Adaptive Soft](#page-12-0)[ware](#page-12-0) communicates in a service oriented manner. However, a typical vehicle will be equipped with [ECU-HW](#page-11-0) that hosts [CP](#page-11-7) [ECU-Instance](#page-12-2)s and [AP](#page-10-4) [Machine](#page-13-0)s in any com-

Thus, it is very likely that [ECU-Instance](#page-12-2)s and [Machine](#page-13-0)s need to communicate:

• If the [ECU-Instance](#page-12-2) implements [SOME/IP](#page-11-9) the service oriented communication

**–** This works directly if both sides implement compatible [SOME/IP](#page-11-9) messages

**–** In case of incompatible [SOME/IP](#page-11-9) messages a [CP Gateway](#page-11-10) is required to

**–** Both sides use different [PortInterface](#page-13-6) types, the artifact [Signal to](#page-96-4) [Service Translation Description](#page-96-4) documents this communication

**–** The context includes a PDU or Ethernet-socket on [CP](#page-11-7) side and a [Service](#page-128-2)

<span id="page-36-0"></span>**[TR\_AMETH\_00208]**{DRAFT} **Design Signal to Service translation between**

In order to describe the communication between [AP](#page-10-4) and [CP](#page-11-7) even in use cases where the [CP](#page-11-7) side does not fully comply to [SOME/IP](#page-11-9), the activity [Define Signal to Ser](#page-93-6)[vice Translation](#page-93-6) describes the mapping of the elements of one or more [CP](#page-11-7) [Port-](#page-13-6)[Interface](#page-13-6)s to the elements of a single [AP](#page-10-4) [Service Interface](#page-113-3) in scope of an individual

37 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**AUTOSAR Classic Platform ([CP](#page-11-7)) and Adaptive Platform ([AP](#page-10-4))** d

• If the [ECU-Instance](#page-12-2) communicates in a signal based way (e.g. via CAN or Ethernet in a non-[SOME/IP](#page-11-9) use case) a [Signal to Service Translation](#page-96-4)

bination.

with [Machine](#page-13-0)s can be achieved.

achieve compatibility on bus level

on bus level.

[Description](#page-96-4) is needed.

[Instance](#page-128-2) on [AP](#page-10-4) side.

scenario.

c*[\(RS\\_METH\\_00202\)](#page-16-0)*

[Service Instance:](#page-128-2)

[\[TR\\_AMETH\\_00208\]](#page-36-0) and [\[TR\\_AMETH\\_00210\]](#page-37-0) has to do the job:

**–** map a [CP](#page-11-7) Client/Server Operation to a method of the Service Interface.

**–** map a [CP](#page-11-7) Trigger to a "Fire and Forget" method of the Service Interface.

**–** map a [CP](#page-11-7) Sender/Receiver Data Prototype to an event of the Service Inter-

**–** map [CP](#page-11-7) Client/Server Operations to field-getter/setter methods of the Ser-

**–** map a [CP](#page-11-7) Sender/Receiver Data Prototype to a field-notifier of the Service

**–** consider the service instance ID as context in service discovery

The resulting artifact [Signal to Service Translation Description](#page-96-4) may be

<span id="page-37-0"></span>**[TR\_AMETH\_00210]**{DRAFT} **Map signals to services** dFor a [Signal to Ser](#page-96-4)[vice Translation Description](#page-96-4) all [Service Interface](#page-113-3) elements of a [Service](#page-119-2) [Instance Description](#page-119-2) are mapped to the corresponding items of a signal-based

• for the concrete instance context see TPS\_MANI\_03000 in [\[6,](#page-8-5) Manifest Specifi-

38 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

used to generate translation code.c*[\(RS\\_METH\\_00200,](#page-15-10) [RS\\_METH\\_00202\)](#page-16-0)*

• for methods see TPS\_MANI\_03125 in [\[6,](#page-8-5) Manifest Specification]

• for events see TPS\_MANI\_03124 in [\[6,](#page-8-5) Manifest Specification]

• for fields see TPS\_MANI\_03126 in [\[6,](#page-8-5) Manifest Specification]

• map [AP](#page-10-4) [SOME/IP](#page-11-9) message(s) as per service instance:

**–** map event messages to ISignal triggerings

communication protocol like CAN or FlexRay.

c*[\(RS\\_METH\\_00200,](#page-15-10) [RS\\_METH\\_00202\)](#page-16-0)*

**–** map method messages to ISignal triggerings

• map [AP](#page-10-4) method(s):

• map [AP](#page-10-4) event(s):

face.

• map [AP](#page-10-4) field(s):

vice Interface

Interface.

cation]

<span id="page-38-0"></span>**2.3 Service Interface Design**

 

-

«TaskDefinition» Aggregate Service Interfaces for reducing the bus load

> «TaskDefinition» Define provided and required service instances

Service Interface Design

 

«Artifact» Service Interface Mapping

The resulting work products are

[terface](#page-112-4)

code.c*[\(RS\\_METH\\_00201\)](#page-15-7)*

--

Figure [2.13](#page-38-3) gives an overview of the tasks and work products in scope of [Service](#page-113-3) [Interface \(Design\) Description.](#page-113-3) Please find the detailed definitions of these tasks and

> «TaskDefinition» Define Service Interface

«Deliverable» Service Interface Description

**Figure 2.13: Service Interface Design**

• [Service Interface Description](#page-113-3) as outcome of [Define Service In-](#page-112-4)

• [Datatypes for the Adaptive Platform](#page-113-4) as outcome of [Define](#page-112-6)

<span id="page-38-1"></span>**[TR\_AMETH\_00008]**{DRAFT} **Develop Service Interfaces for Adaptive Software** dAll service interfaces used in [Adaptive Software](#page-12-0) need to be defined as [Service](#page-113-3)

They are the basis for the header file generation. Therefore, it is also possible to define name spaces within a service interface, which has a direct influence on the generated

<span id="page-38-2"></span>**[TR\_AMETH\_00009]**{DRAFT} **Aggregating service interfaces for reducing the bus load** dOptionally, service interfaces can be aggregated to more coarse-grained

39 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[gregate Service Interfaces for reducing the bus load](#page-112-5)

eventually enhanced by [Service Interface Mapping](#page-114-4) as outcome of [Ag-](#page-112-5)

«output» «inoutput» «input» «inoutput»

«input»

<span id="page-38-3"></span>«TaskDefinition» Define Signal to Service Translation

«input»

work products in [Adaptive Methodology Library](#page-87-0) (see chapter [3.8\)](#page-111-3).

«inoutput»

«extends»

[Datatypes for the Adaptive Platform](#page-112-6)

[Interface Description](#page-113-3) with event, method and field details.

-

AUTOSAR AP R21-11

«TaskDefinition» Define Datatypes for the Adaptive Platform

> «TaskDefinition» Define Interaction with Applications

«Deliverable» Datatypes for the Adaptive Platform

service interfaces by defining a [Service Interface Mapping](#page-114-4) or a service interface element mapping respectively. This results in an update of the [Service Inter](#page-113-3)[face Description](#page-113-3). The newly defined coarse-grained service interfaces are then

<span id="page-39-1"></span>**[TR\_AMETH\_00007]**{DRAFT} **Definition of data types for the Adaptive Platform** [d](#page-113-4) [Datatypes for the Adaptive Platform](#page-113-4) can be defined based on standardized data types from AUTOSAR. As on the Classic Platform, data types are defined on different levels of abstractions: application data types, implementation data types and base types. Most concepts and data types can be taken over from the Classic Platform.

However, in order to cope with the C++ programming language [Datatypes for the](#page-113-4) [Adaptive Platform](#page-113-4) include C++ implementation data types (supporting vectors,

For more information on data types as specified for the Classic Platform and the extensions for the Adaptive Platform, see [\[6,](#page-8-5) Manifest Specification] and [\[11,](#page-8-10) Software

Figure [2.14](#page-40-0) shows the usage scenario of how to obtain [Service Interface De-](#page-113-3)

**–** this may be done in the context of system and/or application design activities

**–** this may be done in the context of system and/or application design activities

40 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• either in create/change use cases based on the tailored tasks:

**–** [Define \(or re-use\) Datatypes for a Service Interface](#page-112-6)

**–** [\(Define or\) re-use Datatypes for a Service Interface](#page-112-6)

• either in re-use use cases based on the tailored tasks:

**–** [Service Interface Description](#page-113-3)

**–** [Data Type Descriptions for Service Interfaces](#page-113-4)

used for the network-based communication.c*[\(RS\\_METH\\_00201\)](#page-15-7)*

strings, maps etc.).c*[\(RS\\_METH\\_00201\)](#page-15-7)*

<span id="page-39-0"></span>**2.3.1 Service Interface Design Usage Scenario**

**–** [Define \(or re-use\) Service Interface](#page-112-4)

in top-down approach

**–** [Re-use Service Interface](#page-112-4)

in bottom-up approach

• resulting in tailored work products

Component Template].

[scription](#page-113-3)s

Develop System Design

**System Topology Contribution**

**Data Type Descriptions for Service Interfaces**

**Service Interface Design**

**Figure 2.14: How to elaborate Service Interface Design**

41 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Service Interface Description**

**Component**

Application Design

**SW Component Design Define re-usable SW** 

**Re-use Service Interface**

<span id="page-40-0"></span>**Define Service Interface**

AUTOSAR AP R21-11

**Define System Topology Contribution** • Define/contribute Service Topology

**Service interface design may be done independently or as support of application / system design**

**Define or re-use Datatypes for a Service Interface**

«Deliverable» Functional Cluster Interface Description

«input»

<span id="page-41-0"></span>**2.4 Application Design**

Application Design

 !"# \$ %"& '(\$

 

«TaskDefinition» Define Process Design

«Deliverable» Process Design Description

«contributes»

«output»

)\*\$# !&+" %,\*-,\$

[sign](#page-97-3).

Dependencies are:

«input»

--

[Adaptive Methodology Library](#page-87-0) (see chapter [3.3\)](#page-96-1).

-

«TaskDefinition» Define Executable with enclosed SW Composition

> «Deliverable» Application Design Description

«contributes»

«input»

«Deliverable» Service Interface Description

> «Artifact» SW Component Design

«TaskDefinition» Develop Adaptive Software

The resulting [Application Design Description](#page-98-3) consists of

(application-level or platform-level) [PortInterface](#page-13-6)s.

**–** all addressed [SW Component Design](#page-100-2)s are available.

<span id="page-41-1"></span>«input»

**Figure 2.15: Application Design**

• [SW Component Design](#page-100-2) as outcome of task [Define SW Component De-](#page-97-3)

• [Executable Description](#page-100-3) including a [SW Composition Description](#page-101-2) as outcome of task [Define Executable with enclosed SW Composition](#page-96-5).

42 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The [SW Component Design](#page-100-2) defines – among other aspects not to be detailed here – interaction endpoints in terms of [SWC](#page-11-3) [Port](#page-13-3)s instantiating specific



-

«Artifact» Executable Description

«contributes»

«output»

Figure [2.15](#page-41-1) gives an overview of the tasks and work products in scope of [Applica](#page-98-3)[tion Design.](#page-98-3) Please find the detailed definitions of these tasks and work products in

> «Artifact» SW Composition Description

«output» «contributes»

«contributes»

«input»

«input»

«TaskDefinition» Define SW Component Design

«output»

«input»

AUTOSAR AP R21-11

«TaskDefinition» Define Interaction with Applications

> «Artifact» SW Interaction Description

«output»

«input»

«TaskDefinition» Define Interaction with Functional Clusters

«input»

• [Process Design Description](#page-99-2) as outcome of task [Define Process De](#page-98-4)[sign](#page-98-4) with the intention to define a design time proxy for the actual OS process

• [SW Interaction Description](#page-101-3) with the at design-time known (and integration relevant) interaction configuration for the [SWC](#page-11-3) [Port](#page-13-3) instances existing in an

**–** application-level interactions as outcome of task [Define Interaction](#page-97-4)

**–** platform-level interactions as outcome of task [Define Interaction](#page-97-5)

For diagnostics this may include/anticipate the [Diagnostic Design](#page-50-0) related [SW](#page-108-2) [to Diagnostics Interaction Description](#page-108-2) contributions (see also

**–** [Process Design Description](#page-99-2) and related [Executable Descrip-](#page-100-3)

**–** [SW Component Design](#page-100-2)s include the application-level and platform-level

[tion](#page-100-3) with [SW Composition Description](#page-101-2) are available.

The above mentioned tasks have inter-dependencies and may be executed - as per

Figure [2.16](#page-43-4) gives an overview of the AUTOSAR Adaptive Platform software layers. We distinct between application-level and platform-level software. Please be aware that the activities defined in this chapter to describe the [Application Design](#page-98-3) may also apply to platform-level software, especially if platform-level software supports the [Port](#page-13-3) /

43 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Port](#page-13-3)s to be configured as interaction endpoints.

instantiating (i.e. starting) a specific executable.

**–** [Executable Description](#page-100-3) is available.

Dependencies are:

Dependencies are:

demand - in a suitable order.

[PortInterface](#page-13-6) concept.

executable instance. Containing

[with Applications](#page-97-4).

[with Functional Clusters](#page-97-5).

Figure [2.20](#page-50-1) [Diagnostic Design\)](#page-50-1).

<span id="page-43-4"></span>**Figure 2.16: AP Software Layers**

<span id="page-43-2"></span>**[TR\_AMETH\_00010]**{DRAFT} **Application-level Software** dAn [Adaptive Soft-](#page-12-0)

Any application-level [Executable](#page-12-3)s may compose one or more software components.c

<span id="page-43-3"></span>**[TR\_AMETH\_00011] Design of the software components** dBased on the service interfaces, the development of adaptive application software starts with the design of

Any software component design defines its interaction endpoints via required and/or provided [Port](#page-13-3)s instantiating service interfaces (for application-level [Port](#page-13-3)s) and func-

<span id="page-43-1"></span>**[TR\_AMETH\_00035]**{DRAFT} **Platform-level Software** dAn [Adaptive Software](#page-12-0)

A platform-level [Executable](#page-12-3) may consist of software components if these are based on standardized service interfaces, but may also be directly implemented without a

Figure [2.17](#page-45-1) shows the usage scenario of how to elaborate the [Application Design,](#page-98-3) targeting at complete executables and their instantiation as [Process Design De-](#page-99-2)

44 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[ware](#page-12-0) of category application-level is a collection of [Executable](#page-12-3)s.

The software components may have an hierarchical structure.

of category platform-level is a collection of [Executable](#page-12-3)s.

<span id="page-43-0"></span>**2.4.1 Application Design Usage Scenario (top-down)**

[scription](#page-99-2) (top-down approach) based on the tailored tasks:

tional cluster interfaces (for platform-level [Port](#page-13-3)s).c*[\(RS\\_METH\\_00202\)](#page-16-0)*

software component model.c*[\(RS\\_METH\\_00207,](#page-17-8) [RS\\_METH\\_00041\)](#page-15-2)*

*[\(RS\\_METH\\_00202\)](#page-16-0)*

the software components.

• [Define Executable with enclosed SW Composition](#page-96-5) with

This includes the specification of [SWC](#page-11-3) interaction endpoints in terms of [Port](#page-13-3)s instantiating specific (application-level or platform-level) [PortIn-](#page-13-6)

Inputs are [Functional Cluster Interface Description](#page-99-3)s and [Service Interface Description](#page-113-3)s, deliverable is a [SW Component](#page-100-2)

This includes the instantiation of [SWC](#page-11-3)s in the dedicated SW composition of

Inputs are [SW Component Descriptions](#page-100-2), deliverable is the [Executable](#page-100-3) [Description](#page-100-3) along with the related [SW Composition Description](#page-101-2)

**–** [Define Process Design](#page-98-4) as design time proxy for the actual OS process

Input is the [Executable Description](#page-100-3), deliverable is a [Process Design.](#page-99-2)

**–** Inputs come from [Application Design,](#page-98-3) deliverable is a [SW Interaction](#page-101-3)

The above mentioned activities have predecessor-dependencies and need to be exe-

45 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Define SW Interaction for the [SWC](#page-11-3) [Port](#page-13-3) instances existing in an executable in-

**–** [Define or re-use SW Components](#page-97-3)

• [Define Executable Run-time Behavior](#page-98-4) with

**–** [Define Interaction with Application SW](#page-97-4)

instantiating (i.e. starting) a specific executable.

**–** [Define Interaction with Functional Clusters](#page-97-5)

[Description](#page-101-3) that extends the [Application Design.](#page-98-3)

[terface](#page-13-6)s.

[Description.](#page-100-2)

**–** [Define Executable](#page-96-5)

an executable.

cuted as per order of the bullet points.

stance, with

**Application Design (top-down approach)**

Service Interface Design

**Service Interface Description**

**Define Executable**

 **Define Executable with enclosed SW Composition**

**SW Composition Description**

<span id="page-45-0"></span>**2.4.2 Application Design Usage Scenario (bottom-up)**

**SW Component Description**

AUTOSAR SW Specification

**Functional Cluster Interface Description**

> **Define or re-use SW Components**

**Define Executable Run-time Behavior**

**Define Process Design**

[Design](#page-98-3) based on the tailored task:

**Application Design**

**Process Design**

<span id="page-45-1"></span>**Figure 2.17: How to elaborate Application Design (top-down approach)**

Figure [2.18](#page-46-0) shows the usage scenario of how to elaborate a [Contribution to Application](#page-98-3)

[Interface Description](#page-113-3)s, deliverable is a [SW Component Description.](#page-100-2)

46 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Inputs are [Functional Cluster Interface Description](#page-99-3)s and [Service](#page-113-3)

• [Define SW Components for re-use](#page-97-3) with [Define re-usable SW Component](#page-97-3)

**Executable Description**

AUTOSAR AP R21-11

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

47 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-46-0"></span>**Design SW Component Description**

**Contribution to Application** 

Service Interface Design

**Service Interface Description**

<span id="page-47-0"></span>**2.5 Implementation of Adaptive Software**

several sub-activities like analysis, design, implementation or test.

(see chapter [3.4\)](#page-102-0).

--

details:

[Build Configuration](#page-104-3) beforehand.

Adaptive Software Implementation

 

-

-

«TaskDefinition» Develop Adaptive Software

«Deliverable» Adaptive Software Implementation

«output»

«contributes»

See also chapter [2.3](#page-38-0) [Service Interface Design.](#page-38-0)

 

«Artifact» Adaptive Software Source Code

[terface](#page-13-6)s.

«Artifact» Adaptive Software Object Code

Figure [2.19](#page-47-2) gives an overview of the tasks and work products in scope of applicationlevel and platform-level [Adaptive Software Implementation](#page-103-4). Please find the detailed definitions of these tasks and work products in [Adaptive Methodology Library](#page-87-0)

<span id="page-47-1"></span>**[TR\_AMETH\_00002]**{DRAFT} **Develop Adaptive Software** dThe development of application-level and/or platform-level [Adaptive Software](#page-12-0) can start when the adaptive (service) interfaces have been defined. This software development may include

The most important outcome of this activity are either source-code or object-code artifacts, depending on whether or not the developer knows the [Adaptive Software](#page-104-3)

Finally the adaptive software developer forwards the resulting [Adaptive Software](#page-103-4)

«Artifact» Adaptive Software Build Configuration

«contributes» «output»

«input»

«input»

<span id="page-47-2"></span>«Artifact» Adaptive Software Generated Item

**Figure 2.19: Adaptive Software Implementation**

[Develop Adaptive Software](#page-102-3) and [Adaptive Software Implementation](#page-103-4)

48 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Input to the actual software development are [Adaptive Software Gener](#page-104-4)[ated Item](#page-104-4)s (see [\[TR\\_AMETH\\_00012\]](#page-48-1)). This is necessary for (but not restricted to) service proxies and skeletons implementing [COM](#page-11-5) [Port](#page-13-3)s and related [PortIn-](#page-13-6)

«contributes»

«contributes»

[Implementation](#page-103-4) to an integrator.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00032\)](#page-14-9)*

AUTOSAR AP R21-11

«Deliverable» Application Design Description

«Deliverable» Service Interface Description

«TaskDefinition» Build SW for target runtime environment

> «Artifact» Adaptive Software Binary

• The actual software development (see [\[TR\\_AMETH\\_00013\]](#page-48-0)) depends on the

**–** Of course the [Adaptive Software Source Code](#page-103-5) needs to be devel-

**–** If the integrator provides the [Adaptive Software Build Configu](#page-104-3)[ration](#page-104-3) (see [\[TR\\_AMETH\\_00014\]](#page-48-2)) [Adaptive Software Object Code](#page-103-6) can be delivered (with no need to expose the [Adaptive Software](#page-103-5)

**–** Else [Adaptive Software Source Code](#page-103-5) is delivered (see

• Please be aware that application-level and platform-level [Adaptive Software](#page-12-0) need a main function and a execution manifest (see also [\[TR\\_AMETH\\_00020\]](#page-49-0)).

<span id="page-48-1"></span>**[TR\_AMETH\_00012]**{DRAFT} **Generation of the header files for service interfaces** dThis step is independent of the design of the software component and its concrete ports: the header files are generated for any number of service interfaces in

The resulting [Adaptive Software Generated Item](#page-104-4)s include service proxies (for requiring [COM](#page-11-5) [Port](#page-13-3)s) and service skeletons (for providing [COM](#page-11-5) [Port](#page-13-3)s). This includes platform independent header files and optionally also platform specific implementa-

<span id="page-48-0"></span>**[TR\_AMETH\_00013]**{DRAFT} **Implementation and compilation of software components** dThe generated header files are the basis for the implementation of the core functionality of a software component.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00015,](#page-14-10) [RS\\_-](#page-15-11)*

Two typical use cases for the development exist that depend on the fact if the [Adap](#page-104-3)[tive Software Build Configuration](#page-104-3) is known or not known and therefore if

<span id="page-48-2"></span>**[TR\_AMETH\_00014]**{DRAFT} **Development with knowledge of the [Adaptive](#page-104-3) [Software Build Configuration](#page-104-3)** dIn this approach, the integrator hands over the [Adaptive Software Build Configuration](#page-104-3) to the software developer before-

The software developer can build his software component against this build chain and can deliver object code back to the integrator.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00077\)](#page-15-13)*

<span id="page-48-3"></span>**[TR\_AMETH\_00015]**{DRAFT} **Development without knowledge of the [Adaptive](#page-104-3) [Software Build Configuration](#page-104-3)** dFor this use case, the application developer is not aware of the [Adaptive Software Build Configuration](#page-104-3) and needs to de-

The integrator then takes care for the compilation of the the software component source

49 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

source code or object code is delivered by the application developer.

scope, to be used on demand for the development of software components.

availability of [Adaptive Software Build Configuration](#page-104-3):

oped first.

[Source Code](#page-103-5) itself).

[\[TR\\_AMETH\\_00015\]](#page-48-3)).

tions.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00066\)](#page-15-11)*

*[METH\\_00066,](#page-15-11) [RS\\_METH\\_00042\)](#page-15-12)*

liver source code to the integrator.

code.c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00077\)](#page-15-13)*

hand.

<span id="page-49-0"></span>**[TR\_AMETH\_00020]**{DRAFT} **Development of platform-level [Adaptive Soft](#page-103-6)[ware Object Code](#page-103-6)** dThe platform modules, which consist of an executable, need to be developed. Similar as application-level software, they are later instantiated in

For each executable the corresponding main function needs to be developed as well.c

50 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

terms of an Execution Manifest and then deployed on the machine.

*[\(RS\\_METH\\_00207,](#page-17-8) [RS\\_METH\\_00041\)](#page-15-2)*

Figure [2.20](#page-50-1) gives an overview of the tasks and work products in scope of Diagnostic Design. Please find the detailed definitions of these tasks and work products in

> «TaskDefinition» Define Interaction with Functional Clusters

<span id="page-50-0"></span>**2.6 Diagnostic Design**

 !""#\$\$ %&\$

Diagnostic Design

 

«TaskDefinition» Define Diagnostic Interface Description

«Artifact» Diagnostic Interface Description

 '( #)&\* +\*\$

diagnostic manager for a specific machine.

--

vehicle.

[Adaptive Methodology Library](#page-87-0) (see chapter [3.5\)](#page-104-2).



-

-

«output» «output»

«contributes»

«TaskDefinition» Define Diagnostic Contribution Description

> «Deliverable» Diagnostic Design

«contributes»

«Artifact» Diagnostic Contribution Description

> <span id="page-50-1"></span>«TaskDefinition» Integrate Diagnostics

**Figure 2.20: Diagnostic Design**

This activity associates given diagnostic information (diagnostic data, diagnostic enable conditions, diagnostic events, diagnostic operation cycles) with the software structure (application design information for components, ports etc.) targeting at a particular

The configuration of diagnostics on the *AUTOSAR adaptive platform* will typically be done by creating a Diagnostic Extract ([DEXT](#page-106-3)) as per [\[12,](#page-8-11) Diagnostic Extract Template] that is also used on the *AUTOSAR classic platform*. Therefore, concepts within the Diagnostic Extract are similarly applicable to models on both platforms uniformly: It can even be safely expected that a given [DEXT](#page-106-3) can be divided into parts applying to [CP](#page-11-7) [ECU-Instance](#page-12-2)s and parts applying to [AP](#page-10-4) [Machine](#page-13-0)s that all belong to the same

In order to exemplify the approach, the diagram depicted in Figure [2.21](#page-51-0) describes a very simplistic situation where two different [Port](#page-13-3)s typed by possibly two different

51 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«input»

AUTOSAR AP R21-11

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

diagnostic [PortInterface](#page-13-6)s exposed by an adaptive [SWC](#page-11-3) are queried by the [Diag](#page-12-8)[nostic Manager](#page-12-8) with the purpose of accessing the related (i.e. mapped) diagnostic

Figure [2.21](#page-51-0) [Example data exchange for diagnostic purpose](#page-51-0) shows a diagnostic data to port mapping (from [Diagnostic Mappings for Adaptive SW](#page-125-2)) that formalizes

> Diagnostic Data Port Mapping

> > Process Design

Diagnostic … Interface

**Figure 2.21: Example data exchange for diagnostic purpose**

• [Define Diagnostic Interface Description](#page-105-4) results in [Diagnostic](#page-107-2) [Interface Description](#page-107-2)s to be used in [Application Design](#page-41-0) during [Define](#page-97-3) [SW Component Design](#page-97-3) to specify the diagnostic [Port](#page-13-3)s of adaptive [SWC](#page-11-3)s.

• [Provide DEXT for Application Set-up](#page-105-5) includes all activities to specify diagnostic resources (like e.g. diagnostic data identifiers) and add them to [DEXT](#page-106-3).

• An adaptive [SWC](#page-11-3) may be multiply instantiated in an [Executable](#page-12-3), and an adap-

In consequence each diagnostic [Port](#page-13-3) instance has an unambiguous [Instance](#page-13-8) [Specifier](#page-13-8) in the context of an [Executable Description](#page-100-3) and needs a ded-

**–** This mapping needs to be associated to an OS [Process](#page-13-2) as per [Process](#page-99-2) [Design Description](#page-99-2) which may be done at design time, but shall be finalized at integration time during [Integrate Diagnostics](#page-123-3) (see Figure

icated mapping in [SW to Diagnostics Interaction Description](#page-108-2):

<span id="page-51-1"></span><sup>9</sup>While diagnostics for [CP](#page-11-7) uses the different types of [CP](#page-11-7) [PortInterface](#page-13-6)s like Sender/Receiver or Client/Server interfaces, diagnostics for [AP](#page-10-4) introduces dedicated diagnostic [PortInterface](#page-13-6)s tailored

Please be aware that the diagnostic mapping completely specifies the port on the diagnostic manager

52 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

side which may be virtualized or generated along with the diagnostic manager implementation.

tive [Executable](#page-12-3) may be multiply instantiated in [Process](#page-13-2)es.

[2.21](#page-51-0) [Example data exchange for diagnostic purpose\)](#page-51-0).

Diagnostic Data Identifier Interface

R

the "connection" between both ends of the communication. [9](#page-51-1)

P

<span id="page-51-0"></span>P

Activities to obtain a [Diagnostic Design](#page-106-4):

to the respective diagnostic use case.

data identifier (aka DID).

Application Software Component

**–** [DEXT](#page-106-3) includes [SW to Diagnostics Interaction Description](#page-108-2)s that may have been specified during [Application Design](#page-41-0) in [Define](#page-97-5) [Interaction with Functional Clusters](#page-97-5), but shall be finalized during [Software Cluster Integration](#page-71-0) by completing [SW to Diagnostics](#page-108-2) [Interaction Description](#page-108-2) to obtain [Diagnostic Mappings for](#page-125-2)

[Adaptive SW](#page-125-2) (see Figure [2.33](#page-76-1) [Software Cluster Integration \(part 2\)\)](#page-76-1).

• [Provide DEXT for Application Set-up](#page-105-5) results in the applicable [DEXT](#page-106-3) with contents collected at [Application Design](#page-41-0) and/or [Diagnostic Design](#page-50-0) and/or

Please be aware that a [DEXT](#page-106-3) may hold the diagnostic configuration for multiple [Executable](#page-12-3)s, [Diagnostic Manager](#page-12-8)s and [Software Cluster](#page-13-7)s. [Provide](#page-105-5) [DEXT for Application Set-up](#page-105-5) ensures that the diagnostics demand of a

• [Define Diagnostic Contribution Description](#page-105-6) results in [Diagnos](#page-107-3)[tic Contribution Description](#page-107-3) specifying what content of a [DEXT](#page-106-3) shall be used in the [Diagnostic Manager](#page-12-8) tailored for the [Executable](#page-12-3)s in a specific

Figure [2.22](#page-52-0) [Diagnostic Design](#page-52-0) outlines the diagnostic design activities as per [\[TR\\_AMETH\\_00212\]](#page-53-0) and anticipates the finalization of diagnostic mappings as per

> **SW Component Description**

**Define Diagnostic Mappings**

**Diagnostic Design**

<span id="page-52-0"></span>**Diagnostic Extract (DEXT)**

**Figure 2.22: Diagnostic Design**

A diagnostic mapping is a formal model for the relation between the adaptive diagnostic manager (module) and specific diagnostics-related endpoints in the application

53 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Description**

specific [Application Design Description](#page-98-3) is completely covered.

[Software Cluster Design.](#page-61-0)

[Software Cluster](#page-13-7).

Application Design

Software Cluster Integration

> **Finalize Diagnostic Mappings**

[\[TR\\_AMETH\\_00213\]](#page-79-0) during software cluster integration.

**Define Interaction with Diagnostics**

**Process Design Executable** 

**Diagnostic Mappings**

AUTOSAR AP R21-11

**Prepare Diagnostic Design as per demand from Application Design**

> **Define Diagnostic Resources**

**Diagnostic Resources**

software (see also Figure [2.21](#page-51-0) [Example data exchange for diagnostic purpose\)](#page-51-0) and

[Mappings](#page-101-3) for [SW to Diagnostics Interaction Description](#page-108-2).

[plication Set-up](#page-105-5)) resulting in consolidated [Diagnostic Mappings](#page-108-2)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-53-0) shall be fulfilled and

in the activity [Define Interaction with Diagnostics](#page-97-5) (as part of [Define Interac](#page-97-5)[tion with Functional Clusters](#page-97-5)) resulting in an early form of [Diagnostic](#page-101-3)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-53-0) and [\[TR\\_AMETH\\_00213\]](#page-79-0) may be fulfilled at that point of time (depending on the availability of the related [Diagnostic](#page-106-3)

in the activity [Define Diagnostic Mappings](#page-105-5) (as part of [Provide DEXT for Ap-](#page-105-5)

the expectations from [\[TR\\_AMETH\\_00213\]](#page-79-0) may be fulfilled at that point of time.

in the activity [Finalize Diagnostic Mappings](#page-123-3) (as part of [Integrate Diagnos](#page-123-3)[tics](#page-123-3)) resulting in finalized [Diagnostic Mappings](#page-125-2) based on [SW to Diagnos-](#page-108-2)

The expectations from [\[TR\\_AMETH\\_00212\]](#page-53-0) and [\[TR\\_AMETH\\_00213\]](#page-79-0) shall be

<span id="page-53-0"></span>**[TR\_AMETH\_00212]**{DRAFT} **Design a diagnostic mapping** dThis activity covers most necessary tasks to perform the diagnostic mapping (only the association of the

54 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

corresponding [Process Designs](#page-99-2) will or may be done later by an integrator).

may be elaborated

1. during [Application Design](#page-41-0)

[Resources](#page-106-3) in [DEXT](#page-106-3)).

2. during [Diagnostic Design](#page-50-0)

3. during [Software Cluster Integration](#page-71-0)

fulfilled at that point of time.

These tasks are in detail:

[tics Interaction Description](#page-108-2)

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

[Description](#page-108-2).c*[\(RS\\_METH\\_00207,](#page-17-8) [RS\\_METH\\_00201,](#page-15-7) [RS\\_METH\\_00016\)](#page-14-11)*

resources.

• The [DEXT](#page-106-3) as [Diagnostic \(Machine\) Extract](#page-106-3) that contains the required diagnostic

• [Executable Description](#page-100-3) with the [SW Composition Description](#page-101-2)s

This step results in partly filled in artifact [Diagnostic Mappings for Adaptive](#page-125-2) [SW](#page-125-2) which is represented at design time by [SW to Diagnostics Interaction](#page-108-2)

55 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Figure [2.23](#page-55-2) gives an overview of the tasks and work products in scope of [Machine](#page-109-5) [Design](#page-109-5). Please find the detailed definitions of these tasks and work products in

> <span id="page-55-2"></span>«TaskDefinition» Define Machine Manifest

**Figure 2.23: Machine Design**

The resulting [Machine Design](#page-109-5) as outcome of [Define Machine Design](#page-109-4) uses or

<span id="page-55-1"></span>**[TR\_AMETH\_00003]**{DRAFT} **Configuration of the Machine** dA [Machine](#page-13-0) has a configuration that is tailored as per [ECU Resource Description](#page-110-4) of a concrete [ECU-HW](#page-11-0). Due to this the activities [Define Machine Design](#page-109-4) and [Define Machine](#page-110-5)

The provisioning of [Network Endpoint Description](#page-95-1) - which is in the scope of a communication designer of an [OEM](#page-11-4) - is a precondition for this. This happens in an early design phase, the resulting [Machine Design](#page-109-5) represents requirements regarding the

• The first step is the configuration of the communication structure of a prospective

either performed by a communication designer of an [OEM](#page-11-4) as part of the (system)

either performed by an integrator of a Tier 1 company based on the [Network](#page-95-1)

56 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Thus, the configuration of the [Machine](#page-13-0) is subdivided into two process steps:

«input»

«input» 0..1

«extends»

<span id="page-55-0"></span>**2.7 Machine Design**

Machine Design

 

«TaskDefinition» Map provided and required service instances to contained executables

--

[Adaptive Methodology Library](#page-87-0) (see chapter [3.6\)](#page-108-1).

-

«TaskDefinition» Define Machine Design

> «Deliverable» Machine Design

«input»

«inoutput»

anticipates network endpoint definitions from [System Design](#page-93-4)

[Manifest](#page-110-5) are in scope of Tier 1 company integrators.

network communication for a prospective [Machine](#page-13-0).

[Endpoint Description](#page-95-1) shared by an [OEM](#page-11-4).

[Machine](#page-13-0) and will be

Result is a [Machine Design](#page-109-5).

design phase,

 

-

AUTOSAR AP R21-11

«Deliverable» System Design

«contributes»

«Deliverable» ECU Resource Description

«Artifact» System Topology Description

«contributes»

«input»

«Artifact» Network Endpoint Description

• The second step covers activities and tasks for the configuration of a [Machine](#page-13-0) to be deployed on a real [ECU-HW](#page-11-0) and will be performed by an integrator of a

The resulting configuration is then part of the [Machine Manifest](#page-111-4).

[10](#page-56-2)

<span id="page-56-1"></span>**[TR\_AMETH\_00021]**{DRAFT} **Define and configure the network communication for a [Machine](#page-13-0)** dThis activity will cover the definition and configuration of the network communication for a prospective [Machine](#page-13-0) resulting in a [Machine Design](#page-109-5) with:

• Configuration of the network connections with the network endpoint [IP](#page-11-11) (version

• Configuration of the service discovery message exchange with the multicast [IP](#page-11-11)

Figure [2.24](#page-57-0) shows the usage scenario of how to obtain the – at design time necessary

• either in the context of an existing [System Design](#page-93-4) (top-down approach) based on the [Network Endpoint Description](#page-95-1)s defined in [System Topology](#page-94-2)

• either locally (bottom-up approach) – eventually along with a system topology

**–** [Network Connector Description](#page-109-5) and [Service Discovery Description](#page-109-5) as [Ma-](#page-109-5)

**–** optionally also [System Topology Contribution](#page-94-2) in [System Design](#page-93-4)

57 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

– communication related [Machine](#page-13-0) configuration (i.e. the [Machine Design](#page-109-5))

**–** [Define Machine Design as per System Topology](#page-109-4)

Tier 1 company.

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

4 or version 6) addresses.

addresses and [UDP](#page-12-9) ports.

c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

<span id="page-56-0"></span>**2.7.1 Machine Design Usage Scenario**

[Description](#page-94-2) as per tailored task:

contribution – based on the tailored task:

**–** [Define Machine Design Locally](#page-109-4)

• resulting in tailored work products

[chine Design](#page-109-5)

<span id="page-56-2"></span><sup>10</sup>see also chapter [2.8](#page-58-0) [Machine Manifest](#page-58-0)

Develop System Design (top-down approach)

Network Endpoints in **System Topology Description**

**Service Discovery Description**

**Start activities as per bottom-up or top-down approach**

(top-down approach) **Define Machine Design as per System Topology**

**Develop Machine Design**

**Figure 2.24: How to obtain Machine Design**

58 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

contribute to

Network Endpoints in **System Topology Contribution**

<span id="page-57-0"></span>**Machine Design**

(bottom-up approach) **Define Machine Design Locally**

**Network Connector Description**

**Define the System Topology Contribution for a Machine**

Develop System Design (bottom-up approach)

Figure [2.25](#page-58-1) gives an overview of the tasks and work products in scope of [Machine](#page-111-4) [Manifest](#page-111-4). Please find the detailed definitions of these tasks and work products in

<span id="page-58-0"></span>**2.8 Machine Manifest**

Machine Manifest

 

«Artifact» Machine Description

«output»

«Artifact» Function Group Configuration

[Machine Design.](#page-55-0)

[form Module Configuration.](#page-76-0)

--

[Adaptive Methodology Library](#page-87-0) (see chapter [3.7\)](#page-110-1).

«contributes»

The resulting [Machine Manifest](#page-111-4) includes

[\[TR\\_AMETH\\_00019\]](#page-59-0) and [\[TR\\_AMETH\\_00217\]](#page-59-2).

-

«TaskDefinition» Define Machine Manifest

> «Deliverable» Machine Manifest

«inoutput»

«contributes» «contributes»

**Figure 2.25: Machine Manifest**

A major input for [Define Machine Manifest](#page-110-5) is the configuration of the communication structure available in [Machine Design](#page-109-5) which was prepared during [Machine](#page-55-0)

• [Machine Description](#page-111-5) describing the available [ECU-HW](#page-11-0) resources, see also

• [Machine Design](#page-109-5) as outcome of [Define Machine Design](#page-109-4), see chapter [2.7](#page-55-0)

• [Platform Module Configuration](#page-129-2)s as outcome of [Define Plat](#page-121-2)[form Module Configuration](#page-121-2), see also [\[TR\\_AMETH\\_00023\]](#page-60-0), [\[TR\\_AMETH\\_00214\]](#page-60-1), [\[TR\\_AMETH\\_00215\]](#page-60-2) and chapter [2.10.3](#page-76-0) [Create Plat-](#page-76-0)

• The configuration of what processes run on a specific [Machine](#page-13-0) is part of [Exe-](#page-127-0)

59 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[cution Manifest](#page-127-0), see chapter [2.10.2](#page-74-0) [Create Execution Manifest.](#page-74-0)

Figure [2.26](#page-59-3) outlines the activities at set-up of machine manifest.

<span id="page-58-1"></span>«Deliverable» Execution Manifest

[Design](#page-55-0) (see chapter [2.7\)](#page-55-0), there [\[TR\\_AMETH\\_00003\]](#page-55-1) defines this work split.

 

-

AUTOSAR AP R21-11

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

level software.c*[\(RS\\_METH\\_00207,](#page-17-8) [RS\\_METH\\_00041\)](#page-15-2)*

*[\(RS\\_METH\\_00207,](#page-17-8) [RS\\_METH\\_00041\)](#page-15-2)*

**Network Connector Description**

**ECU Resource Description**

**Start activities when Machine Design is available. Machine Manifest may be iteratively completed.**

**Service Discovery Description**

**Figure 2.26: Machine Manifest**

<span id="page-59-0"></span>**[TR\_AMETH\_00019]**{DRAFT} **Description of the [ECU-HW](#page-11-0) resources available for the Adaptive Platform** dAs a first preparatory step, the available hardware elements

Major configuration entity for this is the [ECU Resource Description](#page-110-4) describing the available hardware elements like processing units, memories, sensors, actuators or pins. The [ECU Resource Description](#page-110-4) should come from the [ECU-HW](#page-11-0) provider.c

<span id="page-59-1"></span>**[TR\_AMETH\_00034]**{DRAFT} **Select the Operating System for Adaptive Platform** dAn operating system ([OS](#page-11-12)) needs to be selected and provided for a particular Adaptive Platform. It might be necessary to tailor the [OS](#page-11-12) for the specific [ECU-HW](#page-11-0) and [Machine](#page-13-0).

The [OS](#page-11-12) for the Adaptive Platform is a platform module not having an [Execution Man](#page-127-0)[ifest](#page-127-0). Note, that its development work flow will differ from the work flow of platform-

<span id="page-59-2"></span>**[TR\_AMETH\_00217]**{DRAFT} **Definition of resources** dThe configuration of a [Ma-](#page-13-0)

60 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[chine](#page-13-0) may include the specification of resources as [Machine Description](#page-111-5)

**Configure Machine**

<span id="page-59-3"></span>**Machine Manifest**

AUTOSAR AP R21-11

SW Cluster Integration

**Configure Platform Module**

**Platform Module Configuration**

**Collect Platform Module Configuration**

Based on the [ECU Resource Description](#page-110-4) of the target [ECU-HW](#page-11-0), available hardware resources for a specific [Machine](#page-13-0) can be described and added to the [Machine](#page-111-4)

<span id="page-60-0"></span>**[TR\_AMETH\_00023]**{DRAFT} **Configuration of the operating system** dThe operating system [Platform Module Configuration](#page-129-2) specifies a specific instantiation of the operating system with resource groups, the supported timer granularity etc..c

<span id="page-60-1"></span>**[TR\_AMETH\_00214]**{DRAFT} **Configuration of Platform Services** dThe configuration of a [Machine](#page-13-0) includes the machine-specific [Platform Module Configura](#page-129-2)[tion](#page-129-2)s of Adaptive Platform Services (like Network Management, DoIP).c*[\(RS\\_METH\\_-](#page-16-1)*

<span id="page-60-2"></span>**[TR\_AMETH\_00215]**{DRAFT} **Configuration of Platform Foundation Modules** dBeside the configuration of the Operating System, the configuration of a [Machine](#page-13-0) also includes the machine-specific [Platform Module Configuration](#page-129-2)s of the Adaptive Platform Foundation Modules (like Log & Trace).c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_-](#page-16-2)*

61 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Manifest](#page-111-4).c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

*[00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

*[00203\)](#page-16-2)*

«TaskDefinition» Define provided and required service instances

«input»

«Artifact» Service Deployment Description

«contributes»

«Deliverable» Service Instance Description

«Deliverable» Service Interface Description

<span id="page-61-0"></span>**2.9 Software Cluster Design**



-

«contributes»

-

«related work product»

«Deliverable» Application Design Description

«TaskDefinition» Map provided and required service instances to contained executables

> «TaskDefinition» Identify Software Cluster

«output»

«contributes»

«output» «contributes»

SW Cluster Design

«Artifact» SW Interaction Description

 

«TaskDefinition» Outline SW Cluster Design

«Artifact» Black box of contained SW

«input»

--

Figure [2.27](#page-61-1) and Figure [2.29](#page-66-1) give an overview of the tasks and work products in scope of [SW Cluster Design Description](#page-117-3). Please find the detailed definitions of these

> «Deliverable» Process Design Description

«TaskDefinition» Create or Finalize Service Instance Manifest

«input»

«output» «output»

«related work product»

«input»

«related work product»

«input»

tasks and work products in [Adaptive Methodology Library](#page-87-0) (see chapter [3.9\)](#page-114-1).

«contributes»

«input»

«Deliverable» SW Cluster Design Description

<span id="page-61-1"></span>«output»

level software inside or across driving functions.

might represent such a driving function.

«Artifact» Service instance mapping

«contributes»

**Figure 2.27: Software Cluster Design (Part 1)**

The nature of the *AUTOSAR adaptive platform* as a platform for deploying software units in the field implies that such software units need some design-support upfront.

represent some sort of more or less self-contained driving function.

• More specifically, the software units that can be deployed in the field typically

In other words, the design support for this purpose need to be tailored to facilitate the design of application-level software that communicates with other application

• We use [SW Cluster Design Description](#page-117-3) for the design of software that

Please note that [SW Cluster Design Description](#page-117-3) supports an arbitrary

Please note also that the conversion of a [SW Cluster Design Description](#page-117-3) to a [Software Cluster Description](#page-123-4) is not formalized by AUTOSAR. This step can be done by a tool at the discretion of the integrator. In other words, in some cases it may be applicable to do this conversion relatively early in the

complexity of software and may therefore cover multiple driving functions.

62 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR AP R21-11

«Artifact» System Topology Description

«input»

«output»

development project while other projects may require to keep the [SW Cluster](#page-117-3)

The [SW Cluster Design Description](#page-117-3) covers various design aspects of a de-

• In a top-down approach the [SW Cluster Design Description](#page-117-3) considers a part of the [Vehicle Software Architecture](#page-90-3) (de)composed into a building block of a sub-system software architecture during [System Design](#page-29-0) in the activities [Define System Topology](#page-92-2) and [Identify Software Cluster](#page-92-3) as shown in Figure [2.4](#page-25-1) Extract sub-systems from [Vehicle Software Architecture](#page-25-1):

**–** [Define System Topology](#page-92-2) considers the decomposition into sub-

**–** [Identify Software Cluster](#page-92-3) considers the [SW Cluster Design](#page-117-3)

Based on this information the elaboration of [SW Cluster Design Descrip](#page-117-3)[tion](#page-117-3) starts and identifies the included application- and platform-level software

• In a bottom-up approach some independently developed [Application De](#page-98-3)[sign Description](#page-98-3)s (see Figure [2.15](#page-41-1) [Application Design](#page-41-1) in chapter [2.4](#page-41-0) [Ap](#page-41-0)[plication Design\)](#page-41-0) may be input for the set-up of a [SW Cluster Design De-](#page-117-3)

• In any case [Define provided and required service instances](#page-114-5) for the functionality in scope (along with the related [Service Interface De-](#page-113-3)

The [SW Cluster Design Description](#page-117-3) represents the formalized response to requirements that have initially been formulated by an [OEM](#page-11-4) and that may be enriched as

• Purpose of any [SW Cluster Design Description](#page-117-3) is the design of an installation change on a target [Machine](#page-13-0): what installable entity shall be added,

**–** In simple cases a [SW Cluster Design Description](#page-117-3) covers exactly

63 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Design Description](#page-117-3) around for a longer period in time.

ployable software entity that may be specified in arbitrary work flows:

systems along with the definition of the service topology.

[Description](#page-117-3) content available at system design time.

[scription](#page-113-3)s) is a good starting point for the development.

updated or removed. This includes (but is not restricted to):

**–** define building blocks for the future deployment

**–** front-load the definitions of SW Clusters

• Granularity and partitioning of installable entities:

one (consistent) installable entity.

entities to be detailed in [Application Design.](#page-41-0)

[scription](#page-117-3).

<span id="page-62-0"></span>**2.9.1 Outline SW Cluster Design**

the development of the software progresses.

**–** support consistency

**–** in more complex cases a [SW Cluster Design Description](#page-117-3) has a nested structure reflecting a set of installable entities to be installed con-

– A distributed development scenario (nesting as per involved parties).

**–** The concept of [SW Cluster Design Description](#page-117-3) applies to platform

– A piece-wise update logistics (nesting defines building blocks).

Please note that [SW Cluster Design Description](#page-117-3) is not intended to be uploaded to the target platform. It is just an early form of the final [Software Cluster](#page-123-4)

[Outline SW Cluster Design](#page-116-2) covers the basic set-up of a [SW Cluster Design](#page-117-3)

• Specify the [Black box of contained SW](#page-118-3) identifying the communication endpoints in [SW Cluster Design Description](#page-117-3) (see also Figure [2.28](#page-64-0) [Ser](#page-64-0)[vice instance mapping\)](#page-64-0) likely before any [Application Design](#page-41-0) activities are started.

• Dependencies between [SW Cluster Design Description](#page-117-3)s allow to de-

Since [SW Cluster Design Description](#page-117-3) does not include a version-tag

This may include [Machine Design](#page-109-5) for the intended target machine as context for the future uploadable software package in an early phases of a development

The detailed content may be added in random order at a later point of time as per

[Define provided and required service instances](#page-114-5) is a good starting point

Based on the necessary input of [Service Interface Description](#page-113-3)s this results in [Service Instance Description](#page-119-2)s (see [\[TR\\_AMETH\\_00005\]](#page-65-1)) based on [Ser-](#page-118-4)

64 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• The relation to [High Level Architecture](#page-89-3) may be orthogonal:

level and application level software in any combination.

• Specify the [SW Cluster Design Description](#page-117-3) container itself.

scribe in early design phase what needs to be installed together.

these dependencies just consider software clusters in general.

• optionally [Associate content elements](#page-116-3) currently known.

<span id="page-63-0"></span>**2.9.2 Define (and map) provided and required service instances**

[vice Deployment Description](#page-118-4)s (see [\[TR\\_AMETH\\_00027\]](#page-65-2)).

• optionally [Associate Diagnostic Address and Contribution](#page-117-4)

**–** e.g. a driving function may have multiple SW cluster designs

sistently. Uses cases are:

[Description](#page-123-4) that indeed gets uploaded.

[Description](#page-117-3):

project.

individual design work flow.

for the development of software clusters.

[Black box of contained SW](#page-118-3) outlines the communication endpoints as delegation ports (representing the exposed ports of the enclosed software of [SW Cluster](#page-117-3) [Design Description](#page-117-3)) on an early design level – typically before the actual [Appli-](#page-98-3)

In order to associate a [Service Instance Description](#page-119-2) to a [SW Cluster De](#page-117-3)[sign Description](#page-117-3) we need to make it effective at a specific communication end-

• To achieve this [Black box of contained SW](#page-118-3) specifies an individual delegation port per [Service Instance Description](#page-119-2) addressed in the [SW Clus-](#page-117-3)

• Only when [Application Design Description](#page-98-3) and [Process Design](#page-99-2) [Description](#page-99-2)s are available [Map provided and required service in](#page-115-1)[stances to contained executables](#page-115-1) allows to finalize the [Service in-](#page-119-3)

• [Service Instance Description](#page-119-2)s and [Service instance mapping](#page-119-3) will be used to create the [Service Instance Manifest](#page-128-2) during [Software Cluster](#page-71-0)

Mapping

ProcessDesign

ProcessDesign

2

1

Mapping

Mapping 2

Mapping 2

<span id="page-64-0"></span>ProcessDesign

**Figure 2.28: Service instance mapping**

65 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Figure [2.28](#page-64-0) [Service instance mapping](#page-64-0) gives an overview on this.

RequiredServiceInstance 45

SW Port Description

[cation Design Description](#page-98-3) is available.

[ter Design Description](#page-117-3).

Software Cluster Design Black box of contained SW

The position (left/right) of SW Ports does not make any implications on their directions.

point of the enclosed software.

[stance mapping](#page-119-3).

ProvidedServiceInstance 1

[Integration.](#page-71-0)

Mapping

1

AUTOSAR AP R21-11

Executable A

SW Composition Description

SW Port Description

Executable B SW Composition Description

SW Port Description

<span id="page-65-2"></span>**[TR\_AMETH\_00027]**{DRAFT} **Configuration of Service Interface Deployment** dThe software cluster responsible specifies in [Service Deployment Description](#page-118-4) how the service interfaces shall be deployed. This includes the (vehicle-wide consolidated) properties describing the individual transport layer binding of the service inter-

E.g. for [SOME/IP](#page-11-9) deployment, an ID for each service interface is defined. This ID needs to be unambiguous in the system context. Additionally method-IDs, event-IDs as well as event groups are defined unambiguously in the scope of the individual [SOME/IP](#page-11-9) service interface deployment.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203\)](#page-16-2)*

<span id="page-65-1"></span>**[TR\_AMETH\_00005]**{DRAFT} **Configuration of the service instances** dThe software cluster responsible specifies in [Service Instance Description](#page-119-2) how a service interface shall be instantiated as provided or required services. This extends the (vehicle-wide consolidated) properties describing the individual transport layer binding

E.g. for [SOME/IP](#page-11-9) deployment, an ID for each service instance is defined. This service **instance** ID needs to be unambiguous in [SOME/IP](#page-11-9) service **interface** ID context (which in turn is unambiguous in the overall vehicle context).c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_-](#page-16-2)*

One of the most prominent contents of a [SW Cluster Design Description](#page-117-3) is the

• The [Process Design Description](#page-99-2) is a design-level representation of a Process, i.e. an instance of the corresponding executable (software image) on the

• Please be aware that [Application Design Description](#page-98-3) with the [Exe](#page-100-3)[cutable Description](#page-100-3) and [Process Design Description](#page-99-2) are deliver-

An important aspect of a [SW Cluster Design Description](#page-117-3) is the question what

• In an early stage of the development process, it is intentionally made possible to reference multiple [Diagnostic Design](#page-106-4)s in order to support the decentralized (e.g. partly done by [OEM](#page-11-4) and partly done by supplier) configuration of the

• [SW Cluster Design Description](#page-117-3) contains one physical diagnostic address and any number of functional diagnostic addresses. This information typi-

• [Associate Diagnostic Address and Contribution](#page-117-4) (considering the applicable [DEXT](#page-106-3) content as per [Diagnostic Contribution Description](#page-107-3)

66 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

reference to the executable software via [Process Design Description](#page-99-2)s.

of the service interface from [Service Deployment Description](#page-118-4).

face.

*[METH\\_00203\)](#page-16-2)*

<span id="page-65-0"></span>**2.9.3 Associate content elements**

ables of [Application Design.](#page-41-0)

cally comes from [OEM](#page-11-4) as part of the contracting.

diagnostic extract shall be applied.

diagnostics stack.

target [Machine](#page-13-0).

from [Diagnostic Design](#page-106-4), see also chapter [2.6](#page-50-0) [Diagnostic Design\)](#page-50-0) may be

Besides that [Associate content elements](#page-116-3) takes care that all required uploadable elements in scope of [SW Cluster Design Description](#page-117-3) (like [Machine De](#page-109-5)[sign](#page-109-5), [Process Design Description](#page-99-2) etc.) are registered in [Associated up-](#page-118-5)

> «Deliverable» Machine Design

«TaskDefinition» Associate content elements

«Artifact» Associated uploadable elements

**Figure 2.29: Software Cluster Design (Part 2)**

Figure [2.30](#page-68-0) shows the tailored task and work product definitions of [SW Cluster De](#page-117-3)[sign](#page-117-3) in a top-down usage scenario starting with the information available with [System](#page-29-0)

• [Define Service Instances](#page-114-5) considering the service topology of provided and required services known at system design time in [System Topology Descrip-](#page-94-2)

**–** what service instances identified by an [OEM](#page-11-4) at system-design time shall be

**–** what additional supporting service instances are needed for the software

67 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

implemented in the currently designed software cluster.

done during or after [Outline SW Cluster Design](#page-116-2).

[loadable elements](#page-118-5).

«Deliverable» Diagnostic Design

SW Cluster Design

 

«TaskDefinition» Associate Diagnostic Address and Contribution

«Deliverable» SW Cluster Design Description

 

-

-

«input» «input»

<span id="page-66-1"></span>«contributes»

<span id="page-66-0"></span>**2.9.4 Software Cluster Design Usage Scenario (top-down)**

«output» «output»

--

[Design.](#page-29-0)

Elements are:

[tion](#page-94-2).

This is a major design decision:

cluster implementation.

AUTOSAR AP R21-11

«TaskDefinition» Define Process Design

«output»

«input»

«Deliverable» Process Design Description

«Artifact» Executable Description

«input»

• [Define SW Cluster with Communication Endpoints](#page-116-2) considering (besides the sub-system topology known at system design time in [System Topology De](#page-94-2)[scription](#page-94-2)) the [Software Cluster Descriptions](#page-117-3) identified at system design time.

This decouples the software cluster design from the actual software design:

[Service instance mapping\)](#page-64-0) identify the communication endpoints.

communication endpoints).

[tribution](#page-117-4) completes the [SW Cluster Design](#page-117-3)

designs (see also Figure [2.28\)](#page-64-0).

**–** Delegation ports listed in a software cluster black box (see also Figure [2.28](#page-64-0)

**–** One or more applications (taking part in the currently designed software cluster) shall implement these communication endpoints (and only these

• [Map Service Instance](#page-115-1) links the software cluster design to the related application

• [Associate Content](#page-116-3) along with [Associate Diagnostic Address and Con-](#page-117-4)

68 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

High Level Architecture

System Design

**Define Executable with enclosed SW Composition**

• [Software Cluster Description with SW Black-Box](#page-118-3)

**with SW Black-Box Service Instance Description**

**System Toplogy Description**

**Define SW Interaction**

[Cluster.](#page-117-3)

from [Application Design.](#page-98-3)

and [Software Cluster Design:](#page-61-0)

**Software Cluster Description**

**Define Service Instance Map Service Instance**

**Software Cluster Description** 

**Define SW Cluster with Communication Endpoints**

**Vehicle Software Architecture**

**Service Instance Mapping**

Application Design

<span id="page-68-0"></span>**Figure 2.30: How to elaborate Software Cluster Design (top-down approach)**

The top-down approach results in work products tailored for software cluster scope:

• [Service Instance Description](#page-119-2)s (along with the [Service Deployment](#page-118-4) [Description](#page-118-4)s in scope) to be deployed as part of the currently designed [SW](#page-117-3)

• [Service Instance Mapping](#page-119-3) combining [Service Instance Description](#page-119-2) and [Software Cluster Description with SW Black-Box](#page-118-3) with concrete port instances

• [Associated Items](#page-118-5) considering [Associated uploadable elements](#page-118-5)

Please be aware of the dependencies between the work flows for [Application Design](#page-41-0)

69 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Executable Description**

**SW Cluster Design**

**SW Cluster Design (top-down approach)**

AUTOSAR AP R21-11

**start activities based on information available at system design time**

**Associate Content**

**Associated Items**

- from diagnostics - uploadable elements

**SW Interaction Description**

**Process Design**

• [Application Design](#page-41-0) can start only when [Software Cluster Description with SW](#page-118-3) [Black-Box](#page-118-3) specifies the communication endpoints for [Define Executable](#page-96-5)

• [Define SW Interaction](#page-97-4) in [Application Design](#page-41-0) preferably uses [Service In-](#page-119-2)

• [Map Service Instance](#page-115-1) requires the detailed [Executable Description](#page-100-3)s and

Figure [2.31](#page-70-0) shows the tailored task and work product definitions of [SW Cluster De](#page-117-3)[sign Design](#page-117-3) in a bottom-up usage scenario starting with the information available with

• [Define Service Instance](#page-114-5) considering the provided and required service instances identified during [Application Design](#page-41-0) and used there in [Define SW Interaction.](#page-97-4)

• [Define SW Cluster with Communication Endpoints](#page-116-2) considering the communication endpoints identified during [Application Design](#page-41-0) in [Define Executable](#page-96-5) [with enclosed SW Composition](#page-96-5) and [Define Executable Run-time Behavior](#page-98-4)

The information for [Map Service Instance](#page-115-1) is available at that point of time.

70 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• [Associate Content](#page-116-3) for [Associate content elements](#page-116-3) and [Associate Di](#page-117-4)[agnostic Address and Contribution](#page-117-4) as per availability during [Applica-](#page-41-0)

[with enclosed SW Composition](#page-96-5).

[Process Designs](#page-99-2) from [Application Design.](#page-41-0)

and used there in [Define SW Interaction.](#page-97-4)

<span id="page-69-0"></span>**2.9.5 Software Cluster Design Usage Scenario (bottom-up)**

[stance Description](#page-119-2).

[Application Design.](#page-41-0)

[tion Design.](#page-41-0)

Elements are:

**SW Interaction Description**

**SW Cluster Design (bottom-up approach)**

Application Design

**Define SW Interaction**

**Define SW Cluster with Communication Endpoints**

**SW Component Description Application Design**

**Executable Description**

**Software Cluster Description with SW Black-Box**

• [Software Cluster Description with SW Black-Box](#page-118-3)

• [Associated Items](#page-118-5) for [Associated uploadable elements](#page-118-5)

• [Service instance mapping](#page-119-3)

**SW Cluster Design**

<span id="page-70-0"></span>**Figure 2.31: How to elaborate Software Cluster Design (bottom-up approach)**

The bottom-up approach results in in work products tailored for software cluster scope:

71 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• [Service Instance Description](#page-119-2) and [Service Deployment Descrip-](#page-118-4)

**Map Service Instance**

**Service Instance Mapping**

**Define Service Instance**

**Define Executable with enclosed SW Composition**

**Service Instance Description**

[tion](#page-118-4)

AUTOSAR AP R21-11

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

<span id="page-71-0"></span>**2.10 Software Cluster Integration**



-

«input»

«Deliverable» Execution Manifest

«Artifact» Process Configuration

adaptive platform software environment.

-

«Deliverable» Software Cluster Description

«contributes»

«contributes»

SW Cluster Integration

«TaskDefinition» Define Execution Manifest

 

«Deliverable» Process Design Description

> «Deliverable» Machine Manifest

«contributes»

«output»

--

«input»

Figure [2.32](#page-71-1) and [2.33](#page-76-1) give an overview of the tasks and work products in scope of [Software Cluster](#page-13-7) Integration. Please find the detailed definitions of these tasks

> «Deliverable» Service Instance Description

«Deliverable» Service Instance Manifest

«Artifact» Function Group Configuration

<span id="page-71-1"></span>«Artifact» Adaptive Software Build Configuration

**Figure 2.32: Software Cluster Integration (part 1)**

One of the key features of the *AUTOSAR adaptive platform* is the ability to extend the software on a given [Machine](#page-13-0) without having to re-flash the entire [ECU-HW](#page-11-0). Instead,

The term *Integration and deployment of software* (on the Adaptive Platform) refers to all activities that are necessary to make designated software run on a specific machine, determined by its hardware, connected networks, its operating system and (some)

Please be aware that an uploadable software package consists not only of the (executable) software itself but also of manifest content required to install and run this software on the target [Machine](#page-13-0) in the context of the previously installed AUTOSAR

72 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

software packages are uploaded to the [Machine](#page-13-0) and installed via [UCM](#page-12-4).

platform-level Adaptive Software, in order to satisfy all requirements.

The major activities of [Software Cluster](#page-13-7) Integration are:

«contributes»

«TaskDefinition» Create or Finalize Service Instance Manifest

«input»

«output»

and work products in [Adaptive Methodology Library](#page-87-0) (see chapter [3.10\)](#page-120-0).

«contributes»

AUTOSAR AP R21-11

«Deliverable» SW Cluster Design Description

• Build the executable software to obtain the related [Adaptive Software Bi-](#page-124-1)

• Configure the [Software Cluster](#page-13-7) to obtain the [Software Cluster De](#page-123-4)[scription](#page-123-4) for the included application-level and platform-level [Adaptive](#page-12-0)

**–** [Define Execution Manifest](#page-121-3) resulting in [Execution Manifest](#page-127-0) (see

**–** [Define Platform Module Configuration](#page-121-2) resulting in [Platform](#page-129-2) [Module Configuration](#page-129-2)s if the [Software Cluster](#page-13-7) includes platformlevel [Adaptive Software](#page-12-0) (see below, chapter [Create Platform Module](#page-76-0)

**–** [Create or Finalize Service Instance Manifest](#page-122-1) resulting in [Service Instance Manifest](#page-128-2)s if the [Software Cluster](#page-13-7) includes application-level [Adaptive Software](#page-12-0) (see below, chapter [Create or Fi-](#page-77-0)

**–** [Integrate Diagnostics](#page-123-3) resulting in [Diagnostic Mappings for](#page-125-2)

Major inputs come from [SW Cluster Design Description](#page-117-3) (see chapter [2.9](#page-61-0)

The integration time activity [Build SW for test environment](#page-120-3) (see also [\[TR\\_AMETH\\_00205\]](#page-73-1)) applies to application-level and platform-level [Adaptive](#page-12-0)

[Build SW for test environment](#page-120-3) anticipates and enables the deployment time activity [Build SW for target runtime environment](#page-131-3) (see [2.11Software Pack-](#page-80-0)

• Major inputs come from [Application Design Description](#page-98-3) (see [2.4](#page-41-0) [Ap](#page-41-0)[plication Design\)](#page-41-0) and [Adaptive Software Implementation](#page-103-4) (see [2.5](#page-47-0) [Im](#page-47-0)[plementation of Adaptive Software\)](#page-47-0) with [Adaptive Software Source Code](#page-103-5)s and/or [Adaptive Software Object Code](#page-103-6)s, eventually some [Adaptive](#page-104-4) [Software Generated Item](#page-104-4)s and a [Adaptive Software Build Con-](#page-104-3)

• An integrator adds the necessary information required to build the (adaptive) [Ex](#page-12-3)[ecutable](#page-12-3) as per [Executable Description](#page-100-3) from [Application Design](#page-98-3)

73 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[Adaptive SW](#page-125-2) (see below, chapter [Integrate Diagnostics\)](#page-78-0)

[nary](#page-124-1)s (see below, chapter [Build SW for test environment\)](#page-72-0)

below, chapter [Create Execution Manifest\)](#page-74-0)

[nalize Service Instance Manifest\)](#page-77-0)

[Description](#page-98-3) (see [\[TR\\_AMETH\\_00018\]](#page-73-2)).

[Software](#page-12-0) entities.

[Configuration\)](#page-76-0)

[Software Cluster Design\)](#page-61-0).

<span id="page-72-0"></span>**2.10.1 Build SW for test environment**

With:

[Software](#page-12-0).

[figuration](#page-104-3).

[aging\)](#page-80-0):

[11](#page-73-4)

This includes the development or finalization of serialization properties for [COM](#page-11-5) (see [\[TR\\_AMETH\\_00016\]](#page-73-0)) and the generation of glue-code e.g. for service prox-

• Resulting work products are: [Adaptive Software Binary](#page-124-1)s per executable and/or library specified in [Software Cluster Description](#page-123-4) and the related

<span id="page-73-1"></span>**[TR\_AMETH\_00205]**{DRAFT} **Integrate Software** dAn integrator will take sourcecode and/or object-code files delivered as [Adaptive Software Implementation](#page-103-4) by the (contracted) software development organization and will bind them together in

This activity does not include instantiation, i.e., the binding of an [Executable](#page-12-3) to the

<span id="page-73-0"></span>**[TR\_AMETH\_00016]**{DRAFT} **Development of serialization properties** dIt needs to be described how the data in the service interfaces shall be serialized for the transport on the network. In particular, this is important for the communication over SOME/IP

For the service interfaces, the properties of the serialization will be defined. For SOME/IP, this includes the alignment, the configuration of length fields that are added in front of arrays or structures, etc. Based on this serialization configuration the serialization code can be generated as [Adaptive Software Generated Item](#page-104-4) during software development or as [Adaptive Software Glue Code](#page-129-3) during integration.c

<span id="page-73-3"></span>**[TR\_AMETH\_00017]**{DRAFT} **Implementation of service proxies and skeletons** dThe service proxy and skeleton signatures will be generated as header files for [Ser](#page-113-3)[vice Interfaces](#page-113-3) before the actual software development begins and are (likely) available as [Adaptive Software Generated Item](#page-104-4)s and used in [Adaptive Soft-](#page-103-6)

The implementation for service proxies and skeletons shall (preferably) be generated during integration time as [Adaptive Software Glue Code](#page-129-3) considering the appli-

<span id="page-73-2"></span>**[TR\_AMETH\_00018]**{DRAFT} **Building the (adaptive) [Executable](#page-12-3)** dThe (adaptive) [Executable](#page-12-3) can be built based on application-level or platform-level [Adaptive](#page-103-6) [Software Object Code](#page-103-6) together with the respective Main Function being part of

Additionally, the [Adaptive Software Glue Code](#page-129-3) – e.g. with serialization source code, service proxy and skeleton implementations etc. – and all necessary libraries are generated, compiled and linked to an [Executable](#page-12-3).c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_-](#page-15-11)*

<span id="page-73-4"></span><sup>11</sup>Please e aware that an individual [Process](#page-13-2) configured via [Process Configuration](#page-130-2) can start exactly one [Executable](#page-12-3), but an [Executable](#page-12-3) may be started/instantiated by any number of [Process](#page-13-2)es

74 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

order to build an (Adaptive) [Executable](#page-12-3) targeting at a specific [Machine](#page-13-0).

context of a [Process](#page-13-2).c*[\(RS\\_METH\\_00202,](#page-16-0) [RS\\_METH\\_00032\)](#page-14-9)*

*[\(RS\\_METH\\_00006,](#page-14-2) [RS\\_METH\\_00077,](#page-15-13) [RS\\_METH\\_00066\)](#page-15-11)*

cable serialization properties.c*[\(RS\\_METH\\_00207\)](#page-17-8)*

[Adaptive Software Source Code](#page-103-5).

ies and skeletons (see [\[TR\\_AMETH\\_00017\]](#page-73-3)).

[Diagnostic Manager Binary](#page-125-3).

between Classic and Adaptive Platform.

[ware Object Code](#page-103-6).

*[00066,](#page-15-11) [RS\\_METH\\_00042\)](#page-15-12)*

in arbitrary order.

<span id="page-74-0"></span>**2.10.2 Create Execution Manifest**

[Software Cluster Design\)](#page-61-0)

[Process](#page-13-2)es.

level and platform-level [Adaptive Software](#page-12-0).

[Process](#page-13-2)es of the operating system.

[Group](#page-13-9) and further dependencies.

[Process](#page-13-2)es and their states.

to [Function Group](#page-13-9) is exclusive).

c*[\(RS\\_METH\\_00203\)](#page-16-2)*

dependencies.

[\[TR\\_AMETH\\_00025\]](#page-75-1) and [\[TR\\_AMETH\\_00026\]](#page-75-2).

[Configuration](#page-128-3) and [Process Configuration](#page-130-2)

The integration time activity [Define Execution Manifest](#page-121-3) applies to application-

• Major inputs come from [SW Cluster Design Description](#page-117-3) (see chapter [2.9](#page-61-0)

• An integrator collects and specifies the information required to enable the execution manager to consistently start and stop the [Exe](#page-12-3)[cutable](#page-12-3)s of the [Function Group](#page-13-9)s identified in a [Software Clus](#page-13-7)[ter](#page-13-7), see [\[TR\\_AMETH\\_00004\]](#page-74-1), [\[TR\\_AMETH\\_00022\]](#page-74-2), [\[TR\\_AMETH\\_00024\]](#page-75-0),

• Resulting work products are: [Execution Manifest](#page-127-0) with [Function Group](#page-128-3)

<span id="page-74-1"></span>**[TR\_AMETH\_00004]**{DRAFT} **Creation of the [Execution Manifest](#page-127-0)** dThe integrator activity [Define Execution Manifest](#page-121-3) specifies in the [Execution Manifest](#page-127-0) how the [Executable](#page-12-3)s of an [Adaptive Software](#page-12-0) are instantiated by means of OS

• Instantiation means to bind an (adaptive) [Executable](#page-12-3) to the context of specific

• A major part of the [Execution Manifest](#page-127-0) is the [Process Configura](#page-130-2)[tion](#page-130-2) defining the applicable start-up configurations, association to a [Function](#page-13-9)

• Different [Process](#page-13-2)es may start same [Executable](#page-12-3) with different start-up config-

• Further on, the [Execution Manifest](#page-127-0) may also define dependencies between

<span id="page-74-2"></span>**[TR\_AMETH\_00022]**{DRAFT} **Definition of [Function Group](#page-13-9) states** dThe [Func](#page-128-3)[tion Group Configuration](#page-128-3) defines [Function Group](#page-13-9)s as state-machines for a set of cohesive [Executable](#page-12-3) instances (i.e. [Process](#page-13-2)es) likely having run-time inter-

A [Function Group](#page-13-9) itself does not depend on [Process](#page-13-2)es, instead each [Process](#page-13-2) specifies it's association to exactly one [Function Group](#page-13-9) (i.e. the binding of [Process](#page-13-2)

[Process](#page-13-2)es for platform-level [Adaptive Software](#page-12-0) may use a standardized [Func](#page-13-9)[tion Group](#page-13-9) named "MachineFG" for dependencies on current [Machine](#page-13-0) state, see

75 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[TPS\_MANI\_01330] in [\[6\]](#page-8-5) for details.c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_METH\\_00203\)](#page-16-2)*

urations depending on the applicable [Function Group](#page-13-9) states.

<span id="page-75-0"></span>**[TR\_AMETH\_00024]**{DRAFT} **Instantiation of an (adaptive) [Executable](#page-12-3)** dDefine the instantiation of an (adaptive) [Executable](#page-12-3) for a specific purpose on a specific

An executable may be instantiated several times with different start-up behavior in arbitrary order. Multiple processes are needed if multiple instances of same executable

<span id="page-75-1"></span>**[TR\_AMETH\_00025]**{DRAFT} **Definition of the [Process](#page-13-2) start-up behavior** dFor each [Process](#page-13-2) the start-up behavior can depend on one or more states of same

Therefore, the [Process](#page-13-2) might have a different start-up behavior in one function group state compared to a second function group state. This behavior can e.g. vary in terms

If an (adaptive) [Executable](#page-12-3) shall run in multiple [Process](#page-13-2)es multiple [Function](#page-13-9)

<span id="page-75-2"></span>**[TR\_AMETH\_00026]**{DRAFT} **Definition of [Execution Manifest](#page-127-0)** dThe [Execu-](#page-127-0)

• the association to exactly one [Function Group](#page-13-9) with the dependencies on its

<span id="page-75-3"></span>**[TR\_AMETH\_00216]**{DRAFT} **Map [Process](#page-13-2)es to a particular [Machine](#page-13-0)** dThe [Pro](#page-130-2)[cess Configuration](#page-130-2) is [Machine](#page-13-0)-specific, in consequence the [Execution Man](#page-127-0)[ifest](#page-127-0) shall include a [Process](#page-13-2) to [Machine](#page-13-0) mapping.c*[\(RS\\_METH\\_00204,](#page-16-1) [RS\\_-](#page-16-2)*

76 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

of the scheduling priority or the execution dependencies to other processes.

[tion Manifest](#page-127-0) specifies the [Process Configuration](#page-130-2) with:

• the start-up configuration of the associated [Executable](#page-12-3)

• scheduling policies and deterministic client options

[Machine](#page-13-0) in terms of a [Process Configuration](#page-130-2).

[Group](#page-13-9)s may be effectivec*[\(RS\\_METH\\_00203\)](#page-16-2)*

[Function Group](#page-13-9) states

• dependencies to other processes

• timeouts and resource demand

[Function Group](#page-13-9).

c*[\(RS\\_METH\\_00203\)](#page-16-2)*

*[METH\\_00203\)](#page-16-2)*

shall run concurrently.c*[\(RS\\_METH\\_00203,](#page-16-2) [RS\\_METH\\_00077\)](#page-15-13)*

SW Cluster Integration

«TaskDefinition» Define Platform Module Configuration

> «Deliverable» Machine Manifest

«contributes»

[chine Manifest\)](#page-58-0).

• CRYPTO

• DLT = Log & Trace

«Artifact» Platform Module Configuration



-

«contributes»

-

«Deliverable» Software Cluster Description

«output» «output»

<span id="page-76-0"></span>**2.10.3 Create Platform Module Configuration**

[chine](#page-13-0)-specific [Platform Module Configuration](#page-129-2):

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

<span id="page-76-1"></span>**Figure 2.33: Software Cluster Integration (part 2)**

The integration time activity [Define Platform Module Configuration](#page-121-2) applies to platform-level [Adaptive Software](#page-12-0) and adds [Platform Module Configura](#page-129-2)[tion](#page-129-2) to the target [Machine Manifest](#page-111-4). [Define Platform Module Configu](#page-121-2)[ration](#page-121-2) is therefore closely related to [Define Machine Manifest](#page-110-5) (see [2.8](#page-58-0) [Ma-](#page-58-0)

Various [Software Cluster](#page-13-7)s for platform-level [Adaptive Software](#page-12-0) require a [Ma-](#page-13-0)

77 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

«contributes»

 

«Deliverable» SW Cluster Design Description

-- AUTOSAR AP R21-11

«Deliverable» Adaptive Software Implementation

«TaskDefinition» Build SW for test environment

«input»

«Artifact» Diagnostic Manager Binary

«output»

• OS = Operating System

• PHM = Platform Health Management

platform-level) [Adaptive Software](#page-12-0).

time.

[fest\)](#page-74-0).

*[RS\\_METH\\_00203\)](#page-16-2)*

• UCM = Update and Configuration Management

<span id="page-77-0"></span>**2.10.4 Create or Finalize Service Instance Manifest**

whether a service instance is provided or consumed.

represents the run-time configuration of the platform module.

which is then associated to the [Software Cluster Description](#page-123-4).

The content of [Platform Module Configuration](#page-129-2) is platform module specific and

The integration time activity [Create or Finalize Service Instance Mani](#page-122-1)[fest](#page-122-1) configures the communication endpoints of application-level (and eventually also

• Major inputs come from [SW Cluster Design Description](#page-117-3) (see chapter [2.9](#page-61-0) [Software Cluster Design\)](#page-61-0) with [Service Instance Description](#page-119-2)s and [Ser](#page-119-3)[vice instance mapping](#page-119-3)s configured as per information available at design

**–** finalize the Service Instance ID in [Service Instance Description](#page-119-2)s as per applicable [Service Topology Description](#page-95-2) from [System](#page-94-2)

**–** enhance the [Service instance mapping](#page-119-3)s with the OS [Process](#page-13-2) as per [Process Configuration](#page-130-2) previously matching the mapped [Process](#page-99-2) [Design Description](#page-99-2) (see also chapter [2.10.2](#page-74-0) [Create Execution Mani-](#page-74-0)

[Topology Description](#page-94-2) (see also chapter [2.2](#page-29-0) [System Design\)](#page-29-0).

<span id="page-77-1"></span>**[TR\_AMETH\_00028]**{DRAFT} **Configuration of Service Instances** dBased on the [System Topology Description](#page-94-2) (preferably shared by OEM at system design time) an integrator defines instances of the deployed service interfaces and decides

In order to set up the service-oriented communication [Service Instance Mani-](#page-128-2)

E.g. for [SOME/IP](#page-11-9), an ID for each provided service instance is defined. This ID shall be unique in the vehicle (or if over-the-air communication is involved even beyond the vehicle). For required service instances [SOME/IP](#page-11-9) allows to specify a required service instance ID (which of course should be provided somewhere).c*[\(RS\\_METH\\_00206,](#page-16-3)*

78 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[fest](#page-128-2) includes service discovery properties for search or offer criteria.

• An integrator specifies the [Service Instance Manifest](#page-128-2) with

• PER = Persistency

<span id="page-78-1"></span>**[TR\_AMETH\_00029]**{DRAFT} **Mapping of Service Instances to a [Machine](#page-13-0)** dProvided and required Service Instances are allocated to a [Machine](#page-13-0) that will host

This Service Instance to [Machine](#page-13-0) mapping actually considers the applicable communication connector of the [Machine](#page-13-0), which includes technology specific properties of

E.g. for [SOME/IP](#page-11-9), the [TCP](#page-11-13) and [IP](#page-11-11) configuration for the client and the server are de-

<span id="page-78-2"></span>**[TR\_AMETH\_00033]**{DRAFT} **Mapping of Service Instances to [Port](#page-13-3)s of [Adap](#page-12-0)[tive Software](#page-12-0)** dService instances need to be mapped to their representation in the application-level (and eventually also platform-level) [Adaptive Software](#page-12-0) via the Service Instance to [Port](#page-13-3) Prototype mapping, which specifies also the OS [Process](#page-13-2) of

This mapping decouples the service implementation from its configuration and allows the run-time tailoring of deployed [Adaptive Software](#page-12-0) to a concrete service topol-

Associate Diagnostic Mapping with Process Design: It may be necessary that different instances of a particular application software require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process

These mappings may be prepared during [Diagnostic Design](#page-106-4) related activities (see chapter [2.6](#page-50-0) [Diagnostic Design\)](#page-50-0) and finalized at Integrate Diagnostics, considering

resulting in now completely filled in [Diagnostic Mappings for Adaptive SW](#page-125-2).

79 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

scribed.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203,](#page-16-2) [RS\\_METH\\_00078\)](#page-15-8)*

ogy.c*[\(RS\\_METH\\_00206,](#page-16-3) [RS\\_METH\\_00203,](#page-16-2) [RS\\_METH\\_00078\)](#page-15-8)*

the [Executable](#page-12-3)s implementing them.

the [Executable](#page-12-3) exposing the [Port](#page-13-3).

<span id="page-78-0"></span>**2.10.5 Integrate Diagnostics**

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

<span id="page-79-0"></span>**[TR\_AMETH\_00213]**{DRAFT} **Relate diagnostic mappings to instances of Executables** dIt may be necessary that different instances of a particular application software (i.e., different Processes based on the very same Executable) require different diagnostic mappings. Therefore, a relation between a particular diagnostic mapping and a particular Process needs to be established. Since Processes at design do not

This assignment may be independent of the step of designing diagnostic mappings and may be done in a final extra step [\(Associate Diagnostic Mapping with Process Design\)](#page-123-3)

This step takes the partly filled in artifact [Diagnostic Mappings for Adaptive](#page-125-2) [SW](#page-125-2) and the artifact [Process Design Description](#page-99-2) as inputs and results in a completely filled in [Diagnostic Mappings for Adaptive SW](#page-125-2).c*[\(RS\\_METH\\_00207,](#page-17-8)*

80 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

exist, yet, the (meta) model element ProcessDesign may stand in as a proxy.

in [Integrate Diagnostics](#page-123-3).

*[RS\\_METH\\_00201,](#page-15-7) [RS\\_METH\\_00016\)](#page-14-11)*

<span id="page-80-0"></span>**2.11 Software Packaging**

SW Packaging

 

«Deliverable» Machine Manifest

«Deliverable» Update Campaign Description

«output»

«TaskDefinition» Specify update campaign

--

[Adaptive Methodology Library](#page-87-0) (see chapter [3.11\)](#page-130-1).

-

«Deliverable» Adaptive Software Package

to handle the logistics aspect of the software installation.

«contributes»

 

-

Figure [2.34](#page-80-1) gives an overview of the tasks and work products in scope of Software Packaging. Please find the detailed definitions of these tasks and work products in

> «Deliverable» Software Cluster Description

«Artifact» SW Package Description

<span id="page-80-1"></span>**Figure 2.34: Software Packaging**

The existence of the [Software Cluster](#page-13-7) (as outcome of [Software Cluster Integra](#page-71-0)[tion\)](#page-71-0) by itself is not sufficient for installation. Actually, the [Software Cluster](#page-13-7) gets wrapped into an [Adaptive Software Package](#page-133-3) that comes with an own manifest

The difference between the semantics of a [Software Cluster](#page-13-7) and the semantics of [Adaptive Software Package](#page-133-3) is that a [Software Cluster](#page-13-7) focuses on the structure of the software itself while the [Adaptive Software Package](#page-133-3) is created

81 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

format (the [SW Package Description](#page-133-4)) that is at least partly standardized.

«contributes»

«output» «output»

«contributes»

«TaskDefinition» Define SW Package AUTOSAR AP R21-11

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

**Figure 2.35: Conceptual relation of [Software Cluster](#page-13-7) and [Software Package](#page-133-3)**

• [Define SW Package](#page-131-4) resulting in [Adaptive Software Package](#page-133-3) with [SW](#page-133-4) [Package Description](#page-133-4), [Adaptive Software Binary](#page-124-1) and [Diagnostic](#page-125-3)

see also [\[TR\\_AMETH\\_00006\]](#page-83-1), [\[TR\\_AMETH\\_00206\]](#page-83-2), [\[TR\\_AMETH\\_00218\]](#page-83-3),

• [Specify update campaign](#page-132-1) resulting in [Update Campaign Description](#page-135-1)

see also [\[TR\\_AMETH\\_00031\]](#page-82-0), [\[TR\\_AMETH\\_00223\]](#page-84-2), [\[TR\\_AMETH\\_00224\]](#page-82-1),

82 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Major activities are:

[Manager Binary](#page-125-3)

[\[TR\\_AMETH\\_00225\]](#page-86-0)

[\[TR\\_AMETH\\_00219\]](#page-84-0), [\[TR\\_AMETH\\_00222\]](#page-84-1)

• perform the actual software update

see also [\[TR\\_AMETH\\_00220\]](#page-85-1), [\[TR\\_AMETH\\_00221\]](#page-85-2)

Software Package Manifest

UCM4 reboot

SWP8

1

Vehicle Package

2 3

UCM2 reboot

**Figure 2.36: Conceptual view on an update campaign**

<span id="page-82-1"></span>**[TR\_AMETH\_00224]**{DRAFT} **Management of [Adaptive Software Package](#page-133-3)s** dOnce [SW Package Description](#page-133-4)s and SW package payload like [Adaptive](#page-124-1) [Software Binary](#page-124-1)s and [Diagnostic Manager Binary](#page-125-3) have been created, they are generally ready to be deployed via [Adaptive Software Package](#page-133-3) to dedicated

In order to do so, the [Adaptive Software Package](#page-133-3) may be stored, e.g., into a

The management of this repository of the [Adaptive Software Package](#page-133-3)s may be

Since the management of [Adaptive Software Package](#page-133-3)s is an immanent task of an [OEM](#page-11-4) and will differ between the companies, this activity will not be detailed further.c

<span id="page-82-0"></span>**[TR\_AMETH\_00031]**{DRAFT} **Setting up an initial machine** dThe aim of this activity is to obtain a machine that is initially set up. 'Initially set up' means here, that the machine is able to upload and install additional software by means of [Adaptive Soft](#page-133-3)[ware Package](#page-133-3)s. For this purpose at least the Platform module UCM and dependent modules (like the diagnostic communication module) need to run on the initially set up

machine. Thus, this activity will (at least) include the following tasks:

by means of [Adaptive Software Package](#page-133-3)s.

• A selected Operating System for Adaptive Platform

1. Install the selected Operating System on the selected target (machine).

In order to be able to execute this activity, the following inputs are necessary:

• The configuration settings by means of the [Machine Manifest](#page-111-4)

2. Install all necessary Platform modules on top of the installed OS in order to be able to perform the upload and the installation of additional application software

83 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

SWP4 || SWP5

1

1

UCM3 restart

SWP1 || SWP2

adaptive [Machine](#page-13-0)s in the field.

supported by means of data bases.

*[\(RS\\_METH\\_00205\)](#page-16-4)*

1

SWP1 || SWP2

repository of packages located on a Back-end server.

1

UCM1 reboot

SWP3

2

AUTOSAR AP R21-11

VehicleRolloutStep

SoftwarePackageStep

UcmStep

• Possibly, design artifacts like the [Machine Design](#page-109-5)

tion modules which shall be installed

• Create a [SW Package Description](#page-133-4)

• Create the [Adaptive Software Package](#page-133-3)

[tion](#page-123-4), structure and model them

• Develop installation instructions

c*[\(RS\\_METH\\_00205,](#page-16-4) [RS\\_METH\\_00204\)](#page-16-1)*

<span id="page-83-0"></span>**2.11.1 Define SW Package**

[Binary](#page-125-3).

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

egory

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

[age](#page-133-3):

• The Executables of the Platform and Application modules which shall be installed

• Execution Manifests and Service Instance Manifests of the Platform and Applica-

• Possibly, diagnostic information by means of the [Diagnostic \(Machine\) Extract](#page-106-3) since the upload and installation process may use the diagnostic environment

<span id="page-83-1"></span>**[TR\_AMETH\_00006]**{DRAFT} **Deployment of the application software** dSoftware is deployed to a [Machine](#page-13-0) (i.e. to a particular Adaptive AUTOSAR Platform instance),

1. associated software artifacts need to be compiled, built and added as SW package payload like [Adaptive Software Binary](#page-124-1)s and [Diagnostic Manager](#page-125-3)

2. [Adaptive Software Package](#page-133-3)s are provided by an OEM-specific Back-end

<span id="page-83-2"></span>**[TR\_AMETH\_00206]**{DRAFT} **Create a [Adaptive Software Package](#page-133-3)** dThe following activities/tasks are needed in order to obtain a [Adaptive Software Pack-](#page-133-3)

• Collect all software artifacts that belong to a [Software Cluster Descrip-](#page-123-4)

• Model dependencies between [Software Cluster Description](#page-123-4) of any cat-

• Manage the data base of [Adaptive Software Package](#page-133-3)s (of any category)

<span id="page-83-3"></span>**[TR\_AMETH\_00218]**{DRAFT} **Create an initial [SW Package Description](#page-133-4)** dThe main input for this step are the requirements of the OEM given by means of [SW Clus](#page-117-3)[ter Design Description](#page-117-3). Thus, this task is about to create an new [SW Package](#page-133-4)

84 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

by means of [Adaptive Software Package](#page-133-3)s. This means that:

server in order to be accessible by the machines in the field.

[Description](#page-133-4) and to transfer the structure and the entries of the given [SW Clus](#page-117-3)[ter Design Description](#page-117-3) into the newly created [SW Package Description](#page-133-4).c

<span id="page-84-0"></span>**[TR\_AMETH\_00219]**{DRAFT} **Collect all software artifacts that belong to a [Soft](#page-13-7)[ware Cluster](#page-13-7), structure and model them** dOn base of the [SW Cluster Design](#page-117-3) [Description](#page-117-3) of the newly created [SW Package Description](#page-133-4), this step includes

[Software Package](#page-133-3), also with respect to their versions

gated *Sub Software Clusters* and versions)

the [SW Package Description](#page-133-4)

issues will not be specified by AUTOSAR.

suppliers.c*[\(RS\\_METH\\_00205\)](#page-16-4)*

and further aspects.

**–** Execute a receiving inspection (optional)

**–** Store incoming artifacts into a repository

• Collect belonging (software) artifacts of *Sub Software Cluster*s

**–** Identify necessary (software) artifacts in order to build the [Adaptive](#page-133-3)

**–** Check, whether there are deviations between the required and actual sets of *Sub Software Cluster*s (by means of the aggregated artifacts and versions), if necessary solve them and re-model the [SW Package Description](#page-133-4) ac-

**–** Check, whether there are discrepancies between the required and actual set of the (root) [Software Cluster Description](#page-123-4) (by means of its aggre-

**–** Collect belonging (software) artifacts of *Sub Software Cluster*s into separate baskets (*Sub Software Clusters*) in order to prepare the final step of creating

<span id="page-84-1"></span>**[TR\_AMETH\_00222]**{DRAFT} **Create the [Adaptive Software Package](#page-133-3)** dThe format of the [Adaptive Software Package](#page-133-3) as well as the update strategy, i.e., whether you go for a complete or a delta update are implementation specific. Both

Thus, this activity handles the compilation of [Software Cluster Description](#page-123-4)

Since AUTOSAR does not specify how the [Adaptive Software Package](#page-133-3) looks like, the breakdown of this activity into tasks is also specific to particular [OEM](#page-11-4)s and their

<span id="page-84-2"></span>**[TR\_AMETH\_00223]**{DRAFT} **Manage the data base of [Software Cluster De](#page-123-4)[scription](#page-123-4)s (of any category)** dA general activity may be the management of the data base of [Software Cluster](#page-13-7)s with respect to all their versions, dependencies

85 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and [SW Package Description](#page-133-4) into a [Adaptive Software Package](#page-133-3).

*[\(RS\\_METH\\_00205\)](#page-16-4)*

the following sub-tasks:

cordingly

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

• Identify necessary (software) artifacts

It is assumed that this activity is also specific to particular [OEM](#page-11-4)s/suppliers. Therefore a

<span id="page-85-1"></span>**[TR\_AMETH\_00220]**{DRAFT} **Model dependencies between [Software Clus](#page-13-7)[ter](#page-13-7)s of any category** dDependencies between [Software Cluster](#page-13-7)s of the same or different categories may already be given by the requirements of an [OEM](#page-11-4) by means of a [SW Cluster Design Description](#page-117-3). Dependencies to [Software Cluster](#page-13-7)s

Therefore, the respective [SW Cluster Design Description](#page-117-3) is will be one input

However, dependencies may change during the development process and the activity

Thus, this task describes the handling of dependencies by at least the following sub-

• Check, whether the dependencies between [Software Cluster Descrip](#page-123-4)[tion](#page-123-4)s of the same or different categories, given by the respective [SW Cluster](#page-117-3)

• Determine changes between the actual and required dependencies between

• If necessary, re-model the [SW Package Description](#page-133-4) in accordance with the

<span id="page-85-2"></span>**[TR\_AMETH\_00221]**{DRAFT} **Develop installation instructions** dInstallation instruction control the behavior of the [UCM](#page-12-4) during the update of [Adaptive Software](#page-133-3) [Package](#page-133-3)s. Installation instructions can either be 'add/update' meaning to install a package or 'remove' to express that a package shall be uninstalled and deleted from the machine. Installation instructions are defined per [Software Cluster Descrip](#page-123-4)[tion](#page-123-4), independent of its category. For details, see [\[13,](#page-8-12) Specification of Update and

• Specify installation instructions per [Software Cluster Description](#page-123-4) (of any

The particular installation instructions are part of the [SW Package Description](#page-133-4).c

86 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

more fine-granular task structure will not be specified here.c*[\(RS\\_METH\\_00205\)](#page-16-4)*

are specified by means of their identification (name) and version.

[Software Cluster Description](#page-123-4)s of any category

[Design Description](#page-117-3) are still valid

outcomes of the both tasks above

Thus, this task may includes the sub-tasks:

• Develop update campaigns (optional)

<span id="page-85-0"></span>**2.11.2 Specify update campaign**

for this activity.

tasks:

needs to consider it.

c*[\(RS\\_METH\\_00205\)](#page-16-4)*

Configuration Management].

category)

*[\(RS\\_METH\\_00205\)](#page-16-4)*

<span id="page-86-0"></span>**[TR\_AMETH\_00225]**{DRAFT} **Provision of [Adaptive Software Package](#page-133-3)s for machines in the field** dA Back-end server may also provide some sort of (sophisticated) business logic. It may enable, e.g., a tester not only to access particular versions of particular [Adaptive Software Package](#page-133-3)s for upload, but also to provide

The handling of a concrete upload procedure is specified by diagnostic standards to some extend. However, as mentioned before, the format of the [Adaptive Software](#page-133-3) [Package](#page-133-3) as well as the update strategy are not specified. There will be differences in handling and procedures among [OEM](#page-11-4)s and therefore, this activity will not be further

87 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

change sets of different versions of [Adaptive Software Package](#page-133-3)s.

subdivided.c*[\(RS\\_METH\\_00205\)](#page-16-4)*

<span id="page-87-0"></span>**3 Adaptive Methodology Library**

modeling the use cases in section [2.](#page-18-0)

<span id="page-87-1"></span>**3.1 High Level Architecture**

<span id="page-87-3"></span>**3.1.1.1 Define High Level Architecture**

*Task Definition* **Define High Level Architecture**

This includes:

<span id="page-87-4"></span>**3.1.1.2 Develop Function Architecture**

*Task Definition* **Develop Function Architecture**

Produces [Function Architecture](#page-89-4) 1

*Relation Type Related Element Mult. Note*

Architecture (see chapter [2.1\)](#page-20-0).

<span id="page-87-2"></span>**3.1.1 Tasks**

The Adaptive Methodology Library lists all work products and tasks that are used for

This chapter contains the definition of tasks and work products related to High Level

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* One or more E/E system architects evaluate and specify vehicle functions, features and

<span id="page-87-6"></span>**Table 3.1: Define High Level Architecture**

implementation on an abstract and platform-spanning level.

• Develop Abstract Platform Specification • Develop Vehicle Software Architecture • Develop Vehicle Hardware Architecture

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* An E/E system architect evaluates and specifies vehicle functions, features and requirements necessary for a specific vehicle E/E project or project family.

**Table 3.2: Develop Function Architecture**

88 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Describe vehicle functions disregarding their future implementation.

See also [\[TR\\_AMETH\\_00201\]](#page-22-2) *Relation Type Related Element Mult. Note*

<span id="page-87-5"></span>requirements necessary for a specific vehicle E/E project or project family and outline the future

*Brief Description* Define the High Level Architecture of a vehicle E/E system

• Develop Function Architecture

<span id="page-88-0"></span>**3.1.1.3 Develop Abstract Platform Specification**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

implementation of vehicle functions and their interaction.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Describe a platform independent component model for vehicle functions and their interaction *Description* An E/E system architect evaluates vehicle functions (as defined in Function Architecture) and

<span id="page-88-4"></span><span id="page-88-3"></span>1

**Table 3.3: Develop Abstract Platform Specification**

*Brief Description* Provide a dedicated view of all AUTOSAR software entities and their communication relations within

necessary for a specific vehicle E/E project or project family)

model for vehicle functions and their interaction)

<span id="page-88-5"></span>1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Description* An E/E system architect defines the ECUs and communication infrastructure for a vehicle E/E

5

89 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.4: Develop Vehicle Software Architecture**

• either the Function Architecture (defining vehicle functions, features and requirements

• either the Abstract Platform Specification (defining a platform independent component

and derives a corresponding Vehicle Software Architecture considering all AUTOSAR software

These ECUs are designed to host the software entities from Vehicle Software Architecture and consider the required HW resources for AP (Machines), CP (ECU-Instances) and communication

derives a platform independent (and likely coarse grained) component model outlining the future

This activity defines an abstract view on the overall system of a vehicle E/E project.

*Task Definition* **Develop Abstract Platform Specification**

*Relation Type Related Element Mult. Note*

<span id="page-88-1"></span>**3.1.1.4 Develop Vehicle Software Architecture**

the vehicle E/E system

entities and their interactions. See also [\[TR\\_AMETH\\_00202\]](#page-23-0) *Relation Type Related Element Mult. Note*

*Task Definition* **Develop Vehicle Software Architecture**

*Description* A software architect analyzes

Produces [Vehicle Software](#page-90-3)

[Architecture](#page-90-3)

<span id="page-88-2"></span>**3.1.1.5 Develop Vehicle Hardware Architecture**

*Brief Description* Define the ECU topology for a vehicle E/E system

*Relation Type Related Element Mult. Note*

*Task Definition* **Develop Vehicle Hardware Architecture**

system.

infrastructure.

[Specification](#page-90-4)

Produces [Abstract Platform](#page-90-4)

4

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Definition of the High Level Architecture of a vehicle E/E system

and platform-spanning level.

• Function Architecture

• Abstract Platform Specification • Vehicle Software Architecture • Vehicle Hardware Architecture

Elements are:

*Kind* ARXML and non-AUTOSAR artifacts

Consumed by [Define System Topology](#page-92-2) 1 Consumed by [Identify Software Cluster](#page-92-3) 1

<span id="page-89-2"></span>**3.1.2.2 Function Architecture**

*Artifact* **Function Architecture**

*Kind* non-AUTOSAR artifacts Extends [High Level Architecture](#page-89-3)

Produced by [Develop Function](#page-87-6)

[Software Architecture](#page-90-3) *Relation Type Related Element Mult. Note*

**Table 3.5: Develop Vehicle Hardware Architecture**

*Description* The High Level Architecture considers vehicle functions, features and requirements necessary for a

Extended By [Abstract Platform Specification,](#page-90-4) [Function Architecture,](#page-89-4) [Vehicle Hardware Architecture,](#page-90-5) [Vehicle](#page-90-3)

<span id="page-89-4"></span>**Table 3.6: High Level Architecture**

*Description* The Function Architecture consists of a function network representing functionalities that are needed

1

**Table 3.7: Function Architecture**

90 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

These functionalities may be realized in software or hardware or as a mix of both.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Description of vehicle functions disregarding their future implementation.

to execute particular vehicle functions.

See also [\[TR\\_AMETH\\_00201\]](#page-22-2)

*Relation Type Related Element Mult. Note*

[Architecture](#page-87-6)

<span id="page-89-3"></span>specific vehicle E/E project or project family and outlines the future implementation on an abstract

*Task Definition* **Develop Vehicle Hardware Architecture**

[Architecture](#page-90-5)

Produces [Vehicle Hardware](#page-90-5)

<span id="page-89-1"></span>**3.1.2.1 High Level Architecture**

*Deliverable* **High Level Architecture**

<span id="page-89-0"></span>**3.1.2 Work Products**

<span id="page-90-0"></span>**3.1.2.3 Abstract Platform Specification**

*Artifact* **Abstract Platform Specification**

*Kind* ARXML

*Kind* ARXML

Extends [High Level Architecture](#page-89-3)

Produced by [Develop Vehicle Software](#page-88-4)

[Architecture](#page-88-4)

<span id="page-90-2"></span>**3.1.2.5 Vehicle Hardware Architecture**

*Artifact* **Vehicle Hardware Architecture**

Extends [High Level Architecture](#page-89-3)

Produced by [Develop Abstract Platform](#page-88-3)

[Specification](#page-88-3)

<span id="page-90-1"></span>**3.1.2.4 Vehicle Software Architecture**

*Artifact* **Vehicle Software Architecture**

*Description* The Abstract Platform Specification identifies

*Relation Type Related Element Mult. Note*

See also [\[TR\\_AMETH\\_00202\]](#page-23-0)

*Brief Description* Description of the ECU topology for a vehicle E/E system

*Relation Type Related Element Mult. Note*

[\[TR\\_AMETH\\_00001\]](#page-22-1))

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

*Brief Description* Description of a platform independent component model for vehicle functions and their interaction

<span id="page-90-4"></span>non-AUTOSAR software entities or as hardware entities.

<span id="page-90-3"></span>1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture *Brief Description* Description of the AUTOSAR component model for vehicle functions and their interaction

**Table 3.8: Abstract Platform Specification**

*Description* The Vehicle Software Architecture provides a dedicated view of all AUTOSAR software entities and their communication relation within the vehicle E/E system. With:

• the communication between software components.

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::High Level Architecture

**Table 3.9: Vehicle Software Architecture**

<span id="page-90-5"></span>5

91 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• AUTOSAR software components of the Adaptive Platform (AP-SWCs), • AUTOSAR software components of the Classic Platform (CP-SWCs),

• AUTOSAR software compositions with arbitrary combinations of AP- and/or CP- SWCs,

• abstract components disregarding their future implementation as AUTOSAR AP / CP /

• communication endpoints based on abstract PortInterface descriptions (see

4

These ECUs are designed to host the software entities from Vehicle Software Architecture and consider the required HW resources for AP (Machines), CP (ECU-Instances) and communication

*Description* The Vehicle Hardware Architecture defines the ECUs and communication infrastructure for an

1

**Table 3.10: Vehicle Hardware Architecture**

This chapter contains the definition of tasks and work products related to [System De-](#page-29-0)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Define the vehicle-wide wake-up and sleep behavior of Networks

AP-Machines in a vehicle. *Relation Type Related Element Mult. Note*

*Description* It may be necessary that several ECUs in a vehicle E/E system need to act in concert while

**Table 3.11: Define Global Time**

*Description* Typically an OEM provides the network configuration with all configuration settings that are relevant

<span id="page-91-5"></span>5

92 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

for the network management functional clusters across all connected CP-ECU-Instances and

<span id="page-91-4"></span>executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected CP-ECU-Instances and AP-Machines need to synchronize to same time bases.

*Brief Description* Define the vehicle-wide time synchronization of ECUs.

*Relation Type Related Element Mult. Note*

Produces [Global Time Description](#page-93-5) 1

<span id="page-91-3"></span>**3.2.1.2 Define Network Management**

*Task Definition* **Define Network Management**

*Artifact* **Vehicle Hardware Architecture**

Extends [High Level Architecture](#page-89-3)

<span id="page-91-0"></span>**3.2 System Design**

<span id="page-91-2"></span>**3.2.1.1 Define Global Time**

*Task Definition* **Define Global Time**

[sign](#page-29-0) (see chapter [2.2\)](#page-29-0).

<span id="page-91-1"></span>**3.2.1 Tasks**

Produced by [Develop Vehicle Hardware](#page-88-5)

vehicle E/E system.

*Relation Type Related Element Mult. Note*

infrastructure. *Kind* ARXML and non-AUTOSAR artifacts

[Architecture](#page-88-5)

4

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

deployed on a specific Machine.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

and their communication needs. This includes:

• Specify the network of services

*Relation Type Related Element Mult. Note*

Consumes [High Level Architecture](#page-89-3) 1 In/out [Function Group Description](#page-95-0) 1

[Description](#page-95-1)

[Description](#page-95-2)

[Description](#page-94-2)

In/out [Network Endpoint](#page-95-1)

In/out [Service Topology](#page-95-2)

In/out [System Topology](#page-94-2)

*Brief Description* Define sub-systems with the required functionalities and their communication needs

*Description* Refine the Vehicle Software Architecture and define sub-systems with the required functionalities

• Specify groups for distributed but coherent functionality.

1

1

1

**Table 3.14: Define System Topology**

93 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Specify the network connectivity for the involved communication clusters

software clusters on an ECU.

*Relation Type Related Element Mult. Note*

Consumes [High Level Architecture](#page-89-3) 1

[Description](#page-117-3)

Produces [SW Cluster Design](#page-117-3)

<span id="page-92-1"></span>**3.2.1.4 Define System Topology**

*Task Definition* **Define System Topology**

*Brief Description* Define software clusters as major building blocks in the (sub)system software architecture *Description* Identify and outline software clusters as per information available at system design time.

1

<span id="page-92-2"></span>**Table 3.13: Identify Software Cluster**

We shall/may group software components into software clusters with the intention to deploy the

• For CP this is an optional grouping to facilitate the mapping of SWCs to ECU-Instances. • For AP this is a mandatory grouping of SWCs taking part in the build of executables to be

<span id="page-92-3"></span>**Table 3.12: Define Network Management**

*Task Definition* **Define Network Management**

[Description](#page-94-3)

Produces [Network Management](#page-94-3)

<span id="page-92-0"></span>**3.2.1.3 Identify Software Cluster**

*Task Definition* **Identify Software Cluster**

<span id="page-93-0"></span>**3.2.1.5 Define Signal to Service Translation**

*Task Definition* **Define Signal to Service Translation**

SOME/IP.

[Description](#page-113-3)

<span id="page-93-4"></span>Architecture.

Consumes [Service Interface](#page-113-3)

Produces [Signal to Service](#page-96-4)

<span id="page-93-1"></span>**3.2.2 Work Products**

<span id="page-93-2"></span>**3.2.2.1 System Design**

*Deliverable* **System Design**

*Description* Elements are:

*Kind* ARXML

<span id="page-93-3"></span>**3.2.2.2 Global Time Description**

*Artifact* **Global Time Description**

*Relation Type Related Element Mult. Note*

[Translation Description](#page-96-4)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Define the communication between AP and CP SWCs via signal/service translation

See also [\[TR\\_AMETH\\_00207\]](#page-36-1) and [\[TR\\_AMETH\\_00208\]](#page-36-0)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

• Network Management Description

• Signal to Service Translation Description

Extended By [Global Time Description,](#page-93-5) [Network Management Description,](#page-94-3) [Signal to Service Translation](#page-96-4)

**Table 3.16: System Design**

<span id="page-93-5"></span>5

94 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Global Time Description

[Description,](#page-96-4) [System Topology Description](#page-94-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Definition of the vehicle-wide time synchronization of ECUs.

Descriptions

*Relation Type Related Element Mult. Note*

*Description* The background of this activity is the request to enable service oriented communication across

messages (and vice versa, as required for Adaptive Platform (AP))

<span id="page-93-6"></span>1

1

**Table 3.15: Define Signal to Service Translation**

*Brief Description* The System Design represents a - preferably platform specific - sub-system derived from High Level

• System Topology Description, enhanced by intial versions of SW Cluster Design

AUTOSAR platforms even in use cases where the Classic Platform (CP) does not fully comply to

In such cases the signal based communication defined for CP needs to be translated into SOME/IP

4

**Table 3.17: Global Time Description**

*Description* Typically an OEM provides the network configuration with all configuration settings that are relevant

<span id="page-94-3"></span><span id="page-94-2"></span>1

**Table 3.18: Network Management Description**

for the network management functional clusters across all connected CP-ECU-Instances and

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design *Brief Description* Definition of the vehicle-wide wake-up and sleep behavior of Networks

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

• Function Group Description • Network Endpoint Description • Service Topology Description

*Brief Description* Definition of sub-systems with the required functionalities and their communication needs *Description* Definition of sub-systems with the required functionalities and their communication needs. This

Extended By [Function Group Description,](#page-95-0) [Machine Design,](#page-109-5) [Network Endpoint Description,](#page-95-1) [Service Topology](#page-95-2)

1

**Table 3.19: System Topology Description**

95 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

executing a (distributed) vehicle function. To achieve this the global time functional clusters across all connected CP-ECU-Instances and AP-Machines need to synchronize to same time bases.

*Description* It may be necessary that several ECUs in a vehicle E/E system need to act in concert while

*Artifact* **Global Time Description**

*Relation Type Related Element Mult. Note*

Produced by [Define Global Time](#page-91-4) 1

<span id="page-94-0"></span>**3.2.2.3 Network Management Description**

*Artifact* **Network Management Description**

AP-Machines in a vehicle.

*Relation Type Related Element Mult. Note*

[Management](#page-91-5)

<span id="page-94-1"></span>**3.2.2.4 System Topology Description**

*Artifact* **System Topology Description**

includes:

[Description](#page-95-2)

In/out [Define System Topology](#page-92-2) 1

*Relation Type Related Element Mult. Note*

[required service instances](#page-114-5)

*Kind* ARXML Extends [System Design](#page-93-4)

*Kind* ARXML Extends [System Design](#page-93-4)

*Kind* ARXML

Extends [System Design](#page-93-4)

Consumed by [Define provided and](#page-114-5)

Produced by [Define Network](#page-91-5)

*Artifact* **Function Group Description**

Extends [System Topology Description](#page-94-2)

In/out [Define System Topology](#page-92-2) 1

*Artifact* **Network Endpoint Description**

Extends [System Topology Description](#page-94-2)

In/out [Define System Topology](#page-92-2) 1 Consumed by [Define Machine Design](#page-109-4) 1

*Artifact* **Service Topology Description**

Extends [System Topology Description](#page-94-2)

Consumed by [Define provided and](#page-114-5)

In/out [Define System Topology](#page-92-2) 1

*Kind* ARXML

*Kind* ARXML

*Kind* ARXML

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design *Brief Description* Contribution of Network Endpoint Descriptions to System Topology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Contribution of Service Topology Descriptions to System Topology

*Description* This extends the System Topology Description with the details about network connectivity.

*Description* This extends the System Topology Description with the functional grouping of distributed but

<span id="page-95-1"></span>**Table 3.20: Function Group Description**

<span id="page-95-2"></span>**Table 3.21: Network Endpoint Description**

*Description* This extends the System Topology Description with the details about (technology specific) services

1

**Table 3.22: Service Topology Description**

96 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Brief Description* Contribution of Function Group Descriptions to System Topology

<span id="page-95-0"></span>coherent functionality.

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

and their instantiation.

*Relation Type Related Element Mult. Note*

[required service instances](#page-114-5)

<span id="page-96-0"></span>**3.2.2.5 Signal to Service Translation Description**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::System Design

*Brief Description* Definition of the communication between AP and CP SWCs via signal/service translation

<span id="page-96-4"></span>the Classic Platform (CP) does not fully comply to SOME/IP.

See also [\[TR\\_AMETH\\_00207\]](#page-36-1) and [\[TR\\_AMETH\\_00208\]](#page-36-0)

*Description* This is related to service oriented communication across AUTOSAR platforms in use cases where

1

**Table 3.23: Signal to Service Translation Description**

This chapter contains the definition of tasks and work products related to [Application](#page-41-0)

*Description* The executable can contain an arbitrary hierarchy of composition and atomic software components.

multiple instantiation of software components on all nesting levels.

5

97 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Executables can be of category application-level or platform-level.

<span id="page-96-5"></span>• The atomic adaptive software components contain the actual functionality of the executable.

Executables may have a flat software composition. In this case the executable contains just one

Executables may have a hierarchical software composition. In this case the executable contains a nested set-up of composition and atomic software components. This includes the possibility of

In such cases the Signal to Service Translation Description defines how the signal based communication defined for CP shall be translated into SOME/IP messages (and vice versa, as

This includes the mapping of elements of AP-based ServiceInterfaces to elements of corresponding elements of CP-based SenderReceiverInterfaces, ClientServerInterfaces and TriggerInterfaces considering the context with a PDU or Ethernet-socket on CP side and a Service Instance on AP

required for Adaptive Platform (AP)) in the context of an individual Service Instance.

*Artifact* **Signal to Service Translation Description**

*Relation Type Related Element Mult. Note*

<span id="page-96-3"></span>**3.3.1.1 Define Executable with enclosed SW Composition**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Brief Description* Describe an Executable containing one or more software components

atomic adaptive software component.

*Relation Type Related Element Mult. Note*

Consumes [SW Component Design](#page-100-2) 1

*Task Definition* **Define Executable with enclosed SW Composition**

side

Produced by [Define Signal to Service](#page-93-6)

<span id="page-96-1"></span>**3.3 Application Design**

[Design](#page-41-0) (see chapter [2.4\)](#page-41-0).

<span id="page-96-2"></span>**3.3.1 Tasks**

[Translation](#page-93-6)

*Kind* ARXML Extends [System Design](#page-93-4)

4

**Table 3.24: Define Executable with enclosed SW Composition**

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

<span id="page-97-4"></span>1

**Table 3.25: Define Interaction with Applications**

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

<span id="page-97-5"></span>1

**Table 3.26: Define Interaction with Functional Clusters**

<span id="page-97-3"></span>5

98 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Describe the (service oriented) communication endpoints of Executable instances

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Brief Description* Describe an (adaptive) software component with its ports

*Task Definition* **Define Executable with enclosed SW Composition**

Produces [Executable Description](#page-100-3) 1

<span id="page-97-0"></span>**3.3.1.2 Define Interaction with Applications**

*Task Definition* **Define Interaction with Applications**

Consumes [Process Design Description](#page-99-2) 1

[Description](#page-101-2)

Produces [SW Interaction Description](#page-101-3) 1

Consumes [SW Composition](#page-101-2)

*Description* The communication endpoint context consists of

*Relation Type Related Element Mult. Note*

<span id="page-97-1"></span>**3.3.1.3 Define Interaction with Functional Clusters**

*Brief Description* Describe how Executables access functional clusters *Description* The functional cluster access point context consists of

*Relation Type Related Element Mult. Note*

Consumes [Process Design Description](#page-99-2) 1

[Description](#page-101-2)

Produces [SW Interaction Description](#page-101-3) 1

<span id="page-97-2"></span>**3.3.1.4 Define SW-Component Design**

*Task Definition* **Define SW Component Design**

Consumes [SW Composition](#page-101-2)

*Task Definition* **Define Interaction with Functional Clusters**

4

The related ports follow the standardized service proxy/skeleton patterns:

1

1

<span id="page-98-4"></span>**Table 3.27: Define SW Component Design**

*Description* Executables are started by processes. Since processes will be defined only at integration time we

**Table 3.28: Define Process Design**

<span id="page-98-3"></span>5

99 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The Process Design allows to distinguish different instances of Executables at design time (e.g. at

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

map service instances to port instances).

need a process proxy at design time: the Process Design.

• a RPort is used, if the software component requires a service interface. • a PPort is used, if the software component provides a service interface.

Adaptive software components may communicate with functional clusters via dedicated interfaces

Besides that adaptive software components may use the functional cluster API as specified in SWS.

*Description* Adaptive software components communicate via service interfaces.

*Task Definition* **Define SW Component Design**

and ports.

[Description](#page-113-3)

Produces [SW Component Design](#page-100-2) 1

*Brief Description* Define design time proxies for OS processes

*Relation Type Related Element Mult. Note*

Consumes [Executable Description](#page-100-3) 1 Produces [Process Design Description](#page-99-2) 1

<span id="page-98-2"></span>**3.3.2.1 Application Design Description**

*Deliverable* **Application Design Description**

*Brief Description* Container of elements related to Application Design

Consumes [Functional Cluster Interface](#page-99-3) [Description](#page-99-3)

Consumes [Service Interface](#page-113-3)

<span id="page-98-0"></span>**3.3.1.5 Define Process Design**

*Task Definition* **Define Process Design**

<span id="page-98-1"></span>**3.3.2 Work Products**

*Relation Type Related Element Mult. Note*

4

Extended By [DEXT,](#page-106-3) [Diagnostic Contribution Description,](#page-107-3) [Executable Description,](#page-100-3) [Function Group Configuration,](#page-128-3)

<span id="page-99-3"></span>1

**Table 3.29: Application Design Description**

1

**Table 3.30: Functional Cluster Interface Description**

*Description* This element stands in as a proxy for a Process at the time when it does not yet exist (i.e., at design

<span id="page-99-2"></span>5

100 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The Process Design allows to distinguish different instances of Executables at design time.

[Interaction Description,](#page-101-3) [SW to Diagnostics Interaction Description](#page-108-2)

[Platform Module Configuration,](#page-129-2) [Process Design Description,](#page-99-2) [SW Component Design,](#page-100-2) [SW](#page-101-3)

• the available dedicated interfaces to be used in ports of software components.

**–** Functional Cluster Port Description

**–** SW Composition Description

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

time - before an Integrator has defined the actual Process).

• the API to be used on C++ level

*Deliverable* **Application Design Description**

*Kind* ARXML

*Description* Elements related to Application Design are

*Relation Type Related Element Mult. Note*

[service instances to](#page-115-1) [contained executables](#page-115-1)

<span id="page-99-0"></span>**3.3.2.2 Functional Cluster Interface Description**

*Brief Description* Description of the standardized functional cluster interfaces

*Deliverable* **Functional Cluster Interface Description**

*Description* The SWS of the functional clusters define

*Relation Type Related Element Mult. Note*

*Brief Description* Description of a Proxy for a Process at design time

*Kind* ARXML and SWS

Consumed by [Define SW Component](#page-97-3) [Design](#page-97-3)

<span id="page-99-1"></span>**3.3.2.3 Process Design Description**

*Deliverable* **Process Design Description**

*Kind* ARXML

Consumed by [Associate content elements](#page-116-3) 1 Consumed by [Develop Adaptive Software](#page-102-3) 1

Consumed by [Map provided and required](#page-115-1)

• Executable Description

**–** SW Port Description

• Process Design Description

4

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Description of an Executable containing one or more software components

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

<span id="page-100-3"></span>**Table 3.31: Process Design Description**

*Description* The executable can contain an arbitrary hierarchy of composition and atomic software components.

1

**Table 3.32: Executable Description**

<span id="page-100-2"></span>5

101 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Executables can be of category application-level or platform-level.

The atomic adaptive software components contain the actual functionality of the executable.

*Deliverable* **Process Design Description** Extends [Application Design Description](#page-98-3)

Consumed by [Define Interaction with](#page-97-4)

Consumed by [Define Interaction with](#page-97-5)

<span id="page-100-0"></span>**3.3.2.4 Executable Description**

*Artifact* **Executable Description**

Extended By [SW Composition Description](#page-101-2) Extends [Application Design Description](#page-98-3)

Consumed by [Define Process Design](#page-98-4) 1

Produced by [Define Executable with](#page-96-5)

<span id="page-100-1"></span>**3.3.2.5 SW Component Design**

*Artifact* **SW Component Design**

*Relation Type Related Element Mult. Note*

[enclosed SW Composition](#page-96-5)

*Brief Description* Describe an (adaptive) software component with its ports

*Kind* ARXML

Produced by [Define Process Design](#page-98-4) 1 Consumed by [Associate content elements](#page-116-3) 1 Consumed by [Define Execution Manifest](#page-121-3) 1

[Applications](#page-97-4)

[Functional Clusters](#page-97-5)

*Relation Type Related Element Mult. Note*

4

1

1

*Description* Executables may have a flat software composition. In this case the executable contains just one

multiple instantiation of software components on all nesting levels.

1

1

**Table 3.34: SW Composition Description**

<span id="page-101-3"></span>5

102 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Executables may have a hierarchical software composition. In this case the executable contains a nested set-up of composition and atomic software component. This includes the possibility of

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design *Brief Description* Description of a (hierarchical) software component for the Adaptive Platform

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Application Design

*Brief Description* Describe how Executables access ports of application-level and platform-level software

atomic adaptive software component.

*Relation Type Related Element Mult. Note*

[Functional Clusters](#page-97-5)

[Applications](#page-97-4)

<span id="page-101-2"></span>**Table 3.33: SW Component Design**

• Ports for communication via service interfaces follow the standardized service proxy/

**–** a RPort is used, if the software component requires a service interface. **–** a PPort is used, if the software component provides a service interface. • Adaptive software components may communicate with functional clusters via dedicated

• Besides that adaptive software components may use the functional cluster API as specified

*Description* The description of an Adaptive software components identifies ports:

skeleton patterns:

interfaces and ports.

in SWS.

*Relation Type Related Element Mult. Note*

[enclosed SW Composition](#page-96-5)

*Artifact* **SW Component Design**

Extends [Application Design Description](#page-98-3)

<span id="page-101-0"></span>**3.3.2.6 SW Composition Description**

*Artifact* **SW Composition Description**

Produced by [Define SW Component](#page-97-3) [Design](#page-97-3)

Consumed by [Define Executable with](#page-96-5)

*Kind* ARXML

*Kind* ARXML

Extends [Executable Description](#page-100-3)

Consumed by [Define Interaction with](#page-97-4)

Consumed by [Define Interaction with](#page-97-5)

<span id="page-101-1"></span>**3.3.2.7 SW Interaction Description**

*Artifact* **SW Interaction Description**

4

• the (service oriented) communication ports of Executables

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

1

1

**Table 3.35: SW Interaction Description**

This chapter contains the definition of tasks and work products related to [Implementa-](#page-47-0)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation *Brief Description* Activities related to the development of application-level and/or platform-level Adaptive Software *Description* The development of application-level and/or platform-level Adaptive Software can start when the

1

1

**Table 3.36: Develop Adaptive Software**

103 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

sub-activities like analysis, design, implementation or test.

[\[TR\\_AMETH\\_00015\]](#page-48-3) and , [\[TR\\_AMETH\\_00020\]](#page-49-0)

<span id="page-102-3"></span>adaptive (service) interfaces have been defined. This software development may include several

See also [\[TR\\_AMETH\\_00002\]](#page-47-1), [\[TR\\_AMETH\\_00012\]](#page-48-1), [\[TR\\_AMETH\\_00013\]](#page-48-0), [\[TR\\_AMETH\\_00014\]](#page-48-2),

The most important outcome of this activity are either source-code or object-code artifacts, depending on whether or not the developer knows the Adaptive Software Build Configuration

• the access points to functional clusters In both cases the the port context consists of

*Artifact* **SW Interaction Description**

Extended By [SW to Diagnostics Interaction Description](#page-108-2)

[Applications](#page-97-4)

[tion of Adaptive Software](#page-47-0) (see chapter [2.5\)](#page-47-0).

<span id="page-102-2"></span>**3.4.1.1 Develop Adaptive Software**

*Task Definition* **Develop Adaptive Software**

beforehand.

[Description](#page-98-3)

[Implementation](#page-103-4)

Consumes [Application Design](#page-98-3)

Produces [Adaptive Software](#page-103-4)

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

[Functional Clusters](#page-97-5)

<span id="page-102-0"></span>**3.4 Adaptive Software Implementation**

Extends [Application Design Description](#page-98-3)

Produced by [Define Interaction with](#page-97-4)

Produced by [Define Interaction with](#page-97-5)

*Description* This considers

*Kind* ARXML

<span id="page-102-1"></span>**3.4.1 Tasks**

<span id="page-103-0"></span>**3.4.2 Work Products**

*Kind*

<span id="page-103-1"></span>**3.4.2.1 Adaptive Software Implementation**

*Deliverable* **Adaptive Software Implementation**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

Extended By [Adaptive Software Build Configuration,](#page-104-3) [Adaptive Software Generated Item,](#page-104-4) [Adaptive Software](#page-103-6)

1

<span id="page-103-5"></span>1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

the build of the executable, the source code will be delivered directly.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

<span id="page-103-6"></span>5

104 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.38: Adaptive Software Source Code**

In case the integrator is completely responsible for the compilation of the software components and

*Description* This includes the SW component source code and a main function per Executable.

**Table 3.37: Adaptive Software Implementation**

*Brief Description* Container of elements related to Adaptive Software Implementation

<span id="page-103-4"></span>• Adaptive Software Source Code • Adaptive Software Object Code • Adaptive Software Generated Item • Adaptive Software Build Configuration

[Object Code,](#page-103-6) [Adaptive Software Source Code](#page-103-5)

*Description* Elements related to Adaptive Software Implementation are

*Relation Type Related Element Mult. Note*

Produced by [Develop Adaptive Software](#page-102-3) 1

[environment](#page-131-3)

[environment](#page-120-3)

<span id="page-103-2"></span>**3.4.2.2 Adaptive Software Source Code**

*Artifact* **Adaptive Software Source Code**

Extends [Adaptive Software Implementation](#page-103-4)

<span id="page-103-3"></span>**3.4.2.3 Adaptive Software Object Code**

*Artifact* **Adaptive Software Object Code**

*Brief Description* Object Code (i.e. the compiled source code)

*Relation Type Related Element Mult. Note*

Consumed by [Build SW for target runtime](#page-131-3)

Consumed by [Build SW for test](#page-120-3)

*Brief Description* Source Code

*Kind* Source Code

4

<span id="page-104-4"></span>**Table 3.39: Adaptive Software Object Code**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

For service interfaces this is: proxy/skeleton header and implementation.

<span id="page-104-3"></span>**Table 3.40: Adaptive Software Generated Item**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Adaptive Software Implementation

*Description* The Build Chain Configuration contains the used compiler and linker settings. These settings are

**Table 3.41: Adaptive Software Build Configuration**

This chapter contains the definition of tasks and work products related to [Diagnostic](#page-50-0)

105 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* This includes generated Header Files (and implementations) for Adaptive Interfaces

This may include also SOME/IP Serialization Source Code.

In case the integrator is not responsible for the compilation of the software components, the object

*Artifact* **Adaptive Software Object Code** *Description* This is the compiler result.

Extends [Adaptive Software Implementation](#page-103-4)

<span id="page-104-0"></span>**3.4.2.4 Adaptive Software Generated Item**

*Artifact* **Adaptive Software Generated Item**

Extends [Adaptive Software Implementation](#page-103-4)

*Relation Type Related Element Mult. Note*

<span id="page-104-1"></span>**3.4.2.5 Adaptive Software Build Configuration**

platform implementation specific.

*Relation Type Related Element Mult. Note*

*Artifact* **Adaptive Software Build Configuration**

Extends [Adaptive Software Implementation](#page-103-4)

*Kind* Object Code

*Brief Description* Generated Code

*Kind* Generated Code

*Brief Description* Build scripts

*Kind* Build scripts

<span id="page-104-2"></span>**3.5 Diagnostic Design**

[Design](#page-50-0) (see chapter [2.6\)](#page-50-0).

code will be delivered.

*Relation Type Related Element Mult. Note*

<span id="page-105-0"></span>**3.5.1 Tasks**

<span id="page-105-1"></span>**3.5.1.1 Define Diagnostic Contribution Description**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Describe the Diagnostic Contribution applicable for a specific Software Cluster

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Description of Diagnostic Interfaces in scope of adaptive (application) software

> • DiagnosticConditionInterface • DiagnosticDataIdentifierInterface. • DiagnosticDTCInformationInterface.

• DiagnosticEventInterface • DiagnosticIndicatorInterface • DiagnosticMonitorInterface

• DiagnosticOperationCycleInterface • DiagnosticSecurityLevelInterface • DiagnosticServiceValidationInterface

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collect the diagnostic resources and mappings for adaptive (application) software

to be used in the diagnostic ports of adaptive (application) software.

1

**Table 3.43: Define Diagnostic Interface Description**

<span id="page-105-5"></span>5

106 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* Specify what content of a DEXT shall be used in the Diagnostic Manager tailored for the Executables and Processes in a specific Software Cluster.

<span id="page-105-6"></span><span id="page-105-4"></span>1

**Table 3.42: Define Diagnostic Contribution Description**

*Task Definition* **Define Diagnostic Contribution Description**

*Relation Type Related Element Mult. Note*

<span id="page-105-2"></span>**3.5.1.2 Define Diagnostic Interface Description**

*Description* Covers the below listed Diagnostic Interface kinds:

*Relation Type Related Element Mult. Note*

[Description](#page-107-2)

<span id="page-105-3"></span>**3.5.1.3 Provide DEXT for Application Set-up**

*Task Definition* **Provide DEXT for Application Set-up**

Produces [Diagnostic Interface](#page-107-2)

*Task Definition* **Define Diagnostic Interface Description**

Consumes [DEXT](#page-106-3) 1

[Description](#page-107-3)

Produces [Diagnostic Contribution](#page-107-3)

4

*Description* Collect the applicable DEXT content specified during Application Design and/or Diagnostic Design and/or Software Cluster Design and/or Software Cluster Integration.

**Table 3.44: Provide DEXT for Application Set-up**

/ operation cycles) and add them to DEXT.

(see also [\[TR\\_AMETH\\_00212\]](#page-53-0)).

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design

Manager of a specific Software Cluster.

1

<span id="page-106-3"></span>**Table 3.45: Diagnostic Design**

5

107 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Extended By [DEXT,](#page-106-3) [Diagnostic Contribution Description,](#page-107-3) [Diagnostic Interface Description](#page-107-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collection of diagnostic descriptions as defined in TPS DEXT and TPS Manifest

<span id="page-106-4"></span>• Diagnostic-Interface-Descriptions

*Brief Description* Collection of all artifacts in scope of a specific Diagnostic Design

*Relation Type Related Element Mult. Note*

[Address and Contribution](#page-117-4)

Consumed by [Integrate Diagnostics](#page-123-3) 1

• specify diagnostic resources (like e.g. diagnostic data identifiers / enable conditions / events

• specify diagnostic mappings of diagnostic resources to adaptive software port instances

• the Diagnostic Extract (DEXT) specifying diagnostic resources and diagnostic mappings • the Diagnostic-Contribution-Description for a concrete tailoring of DEXT for the Diagnostic

*Task Definition* **Provide DEXT for Application Set-up**

This includes all activities to

*Relation Type Related Element Mult. Note*

Produces [DEXT](#page-106-3) 1

<span id="page-106-0"></span>**3.5.2 Work Products**

*Kind* ARXML

*Artifact* **DEXT**

Consumed by [Associate Diagnostic](#page-117-4)

<span id="page-106-2"></span>**3.5.2.2 Diagnostic Extract (DEXT)**

<span id="page-106-1"></span>**3.5.2.1 Diagnostic Design**

*Deliverable* **Diagnostic Design**

*Description* Diagnostic-Design includes

4

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Collection of DEXT-elements applicable for a specific Software Cluster

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design

• DiagnosticConditionInterface • DiagnosticDataIdentifierInterface. • DiagnosticDTCInformationInterface.

• DiagnosticEventInterface

<span id="page-107-3"></span>**Table 3.46: DEXT**

*Description* This is a collection of references to DEXT-elements in scope of the Diagnostic Manager of a specific

<span id="page-107-2"></span>1

**Table 3.47: Diagnostic Contribution Description**

5

108 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

5

• diagnostic resources (like e.g. diagnostic data identifiers / enable conditions / events /

• diagnostic mappings of diagnostic resources to adaptive software port instances (represented at design-time by SW-to-Diagnostics-Interaction-Description as an early form of Diagnostic-Mappings-for-Adaptive-SW to be finalized at Software-Cluster-Integration)

• diagnostic properties and

operation cycles) and

Extended By [SW to Diagnostics Interaction Description](#page-108-2)

[Application Set-up](#page-105-5)

<span id="page-107-0"></span>**3.5.2.3 Diagnostic Contribution Description**

*Artifact* **Diagnostic Contribution Description**

Software Cluster

<span id="page-107-1"></span>**3.5.2.4 Diagnostic Interface Description**

*Artifact* **Diagnostic Interface Description**

*Brief Description* Description of diagnostic interfaces *Description* Specify diagnostic interfaces of kind

Extends [Application Design Description,](#page-98-3) [Diagnostic Design](#page-106-4) *Relation Type Related Element Mult. Note*

[Contribution Description](#page-105-6)

Extends [Application Design Description,](#page-98-3) [Diagnostic Design](#page-106-4) *Relation Type Related Element Mult. Note*

[Contribution Description](#page-105-6)

*Artifact* **DEXT** *Description* Specify

*Kind* ARXML

*Kind* ARXML

Produced by [Define Diagnostic](#page-105-6)

Produced by [Provide DEXT for](#page-105-5)

Consumed by [Define Diagnostic](#page-105-6)

4

to be used in the diagnostic ports of adaptive (application) software.

<span id="page-108-2"></span>1

**Table 3.48: Diagnostic Interface Description**

• the port instance inside the SW composition of the Executable • the Process Design representing the Executable instance

**Table 3.49: SW to Diagnostics Interaction Description**

This chapter contains the definition of tasks and work products related to [Machine](#page-55-0)

109 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Extends [Application Design Description,](#page-98-3) [DEXT,](#page-106-3) [Diagnostic Mappings for Adaptive SW,](#page-125-2) [SW Interaction](#page-101-3)

4

*Artifact* **Diagnostic Interface Description**

*Relation Type Related Element Mult. Note*

<span id="page-108-0"></span>**3.5.2.5 SW to Diagnostics Interaction Description**

*Artifact* **SW to Diagnostics Interaction Description**

interfaces).

[Description](#page-101-3)

*Relation Type Related Element Mult. Note*

*Kind* ARXML

*Kind* ARXML

<span id="page-108-1"></span>**3.6 Machine Design**

[Design](#page-55-0) (see chapter [2.7\)](#page-55-0).

Extends [Diagnostic Design](#page-106-4)

Produced by [Define Diagnostic Interface](#page-105-4) [Description](#page-105-4)

• DiagnosticIndicatorInterface • DiagnosticMonitorInterface

• DiagnosticOperationCycleInterface • DiagnosticSecurityLevelInterface • DiagnosticServiceValidationInterface

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Diagnostic Design *Brief Description* Describe how Executables access diagnostic ports of adaptive (application) software *Description* This considers diagnostic ports in (adaptive) Executables (i.e. ports instantiating diagnostic

The complete port instance context consists of

<span id="page-109-0"></span>**3.6.1 Tasks**

<span id="page-109-1"></span>**3.6.1.1 Define Machine Design**

*Task Definition* **Define Machine Design**

Consumes [Network Endpoint](#page-95-1)

<span id="page-109-2"></span>**3.6.2 Work Products**

<span id="page-109-3"></span>**3.6.2.1 Machine Design**

*Kind* ARXML

*Deliverable* **Machine Design**

[Description](#page-95-1)

In/out [Machine Design](#page-109-5) 1

*Brief Description* Description of a design time proxy for a Machine

See also [\[TR\\_AMETH\\_00021\]](#page-56-1) *Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

*Description* Define and configure the network communication of a prospective machine • consider the network connections • Configure the service discovery

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

*Description* Define and configure the network communication of a prospective machine • consider the network connections • Configure the service discovery

*Brief Description* Description of a design time proxy for a Machine

Extends [Machine Manifest,](#page-111-4) [System Topology Description](#page-94-2) *Relation Type Related Element Mult. Note*

> [service instances to](#page-115-1) [contained executables](#page-115-1)

In/out [Define Machine Design](#page-109-4) 1 Consumed by [Associate content elements](#page-116-3) 1 Consumed by [Define Machine Manifest](#page-110-5) 1

Consumed by [Map provided and required](#page-115-1)

<span id="page-109-5"></span>See also [\[TR\\_AMETH\\_00021\]](#page-56-1)

<span id="page-109-4"></span>1

**Table 3.50: Define Machine Design**

1

**Table 3.51: Machine Design**

110 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-110-0"></span>**3.6.2.2 ECU Resource Description**

*Deliverable* **ECU Resource Description**

*Kind* ARXML

<span id="page-110-1"></span>**3.7 Machine Manifest**

[Manifest](#page-58-0) (see chapter [2.8\)](#page-58-0).

<span id="page-110-3"></span>**3.7.1.1 Define Machine Manifest**

*Task Definition* **Define Machine Manifest**

*Brief Description* Create a Machine Manifest

<span id="page-110-2"></span>**3.7.1 Tasks**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Design

*Description* Definition of the resources available on an ECU-HW. It mainly contains a description of hardware

**Table 3.52: ECU Resource Description**

This chapter contains the definition of tasks and work products related to [Machine](#page-58-0)

*Description* Describe the configuration content of a Machine, which do not depend on deployment information of

**Table 3.53: Define Machine Manifest**

111 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

This considers the configuration for the communication from Machine Design, links to ECU

See also [\[TR\\_AMETH\\_00214\]](#page-60-1), [\[TR\\_AMETH\\_00215\]](#page-60-2), [\[TR\\_AMETH\\_00217\]](#page-59-2), [\[TR\\_AMETH\\_00019\]](#page-59-0),

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

resources and adds platform module configurations.

<span id="page-110-5"></span>applications or service instances.

[\[TR\\_AMETH\\_00023\]](#page-60-0) *Relation Type Related Element Mult. Note*

Consumes [ECU Resource Description](#page-110-4) 1 Consumes [Machine Design](#page-109-5) 1 In/out [Machine Manifest](#page-111-4) 1 Produces [Machine Description](#page-111-5) 1

<span id="page-110-4"></span>elements/entities (like physical memory sections or peripherals, pins, hardware connections). The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself.

The ECU Resource Description is a deliverable of the ECU-HW manufacturer/provider.

*Brief Description* Definition of the resources available on an ECU-HW.

*Relation Type Related Element Mult. Note*

Consumed by [Define Machine Manifest](#page-110-5) 1

<span id="page-111-0"></span>**3.7.2 Work Products**

<span id="page-111-1"></span>**3.7.2.1 Machine Manifest**

*Deliverable* **Machine Manifest**

*Brief Description* Machine Manifest

<span id="page-111-2"></span>**3.7.2.2 Machine Description**

*Artifact* **Machine Description**

*Brief Description* Machine Description

Extends [Machine Manifest](#page-111-4)

*Kind* ARXML

*Kind* ARXML

[\[TR\\_AMETH\\_00023\]](#page-60-0)

*Relation Type Related Element Mult. Note*

instances or applications.

*Relation Type Related Element Mult. Note*

Produced by [Define Machine Manifest](#page-110-5) 1

<span id="page-111-3"></span>**3.8 Service Interface Design**

[terface Design\)](#page-38-0) (see chapter [2.3\)](#page-38-0).

In/out [Define Machine Manifest](#page-110-5) 1 Consumed by [Define Execution Manifest](#page-121-3) 1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

Extended By [Machine Design,](#page-109-5) [Machine Description,](#page-111-5) [Platform Module Configuration](#page-129-2)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Machine Manifest

*Description* The Machine Manifest considers the configuration for the communication from Machine Design, links to ECU resources and adds platform module configurations.

<span id="page-111-5"></span>**Table 3.54: Machine Manifest**

*Description* Description of deployment content for the configuration of the machine, independent of any service

**Table 3.55: Machine Description**

This chapter contains the definition of tasks and work products related to [Service In-](#page-38-0)

112 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-111-4"></span>See also [\[TR\\_AMETH\\_00214\]](#page-60-1), [\[TR\\_AMETH\\_00215\]](#page-60-2), [\[TR\\_AMETH\\_00217\]](#page-59-2), [\[TR\\_AMETH\\_00019\]](#page-59-0),

<span id="page-112-0"></span>**3.8.1 Tasks**

<span id="page-112-1"></span>**3.8.1.1 Aggregatie Service Interfaces (for reducing the bus load)**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Description* In this optional task, it is possible to define coarse-grained service interfaces, which are used for network communication with the help of a service interface mapping.

<span id="page-112-6"></span><span id="page-112-5"></span>1

**Table 3.56: Aggregate Service Interfaces for reducing the bus load**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

• Already existing data types can be reused.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Brief Description* Define the service interfaces that are used for the header file generation.

which are not already defined by AUTOSAR.

necessary data type mapping sets.

*Relation Type Related Element Mult. Note*

In/out [Datatypes for the Adaptive](#page-113-4) [Platform](#page-113-4)

<span id="page-112-3"></span>**3.8.1.3 Define Service Interface**

*Task Definition* **Define Service Interface**

*Brief Description* Define a set of AP data types for a specific project, which are not already defined by AUTOSAR. *Description* Select or define a set of data types, which are required for the Adaptive Platform (AP) Instance, but

The AP Data Types are used for specifying DataElements in service interfaces.

1

**Table 3.57: Define Datatypes for the Adaptive Platform**

<span id="page-112-4"></span>5

113 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• Standardized data types can be used as input in order to copy and refine them.

The focus is on the definition of application data types, (C++) implementation data types and the

The service interface mapping maps the fine-grained service interfaces to the coarse-grained

Alternatively, if the service interface mapping would result in a name clash due to equal names of some elements of the service interfaces, then the elements can be mapped by using the service

*Task Definition* **Aggregate Service Interfaces for reducing the bus load**

service interfaces.

[Description](#page-113-3)

Produces [Service Interface Mapping](#page-114-4) 1

In/out [Service Interface](#page-113-3)

interface element mapping. *Relation Type Related Element Mult. Note*

<span id="page-112-2"></span>**3.8.1.2 Define Data Types (for the Adaptive Platform)**

*Task Definition* **Define Datatypes for the Adaptive Platform**

*Brief Description* Aggregate service interfaces to a coarse-grained service interface.

4

*Description* Define service interfaces by defining events, methods and fields. Additionally, a namespace for the

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design

*Brief Description* Definition of adaptive service interfaces with events, methods and fields.

header files for a software component.

*Relation Type Related Element Mult. Note*

[Interfaces for reducing the](#page-112-5)

defined as platform data types by AUTOSAR.

*Description* Data types, which are required for the Adaptive Platform (AP) Instance. Some of these may be

<span id="page-113-4"></span><span id="page-113-3"></span>1

**Table 3.59: Datatypes for the Adaptive Platform**

*Description* Service interfaces can consist of events, methods and fields and are the basis for the generation of

1

1

5

114 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

In addition, the namespace used for the header file generation can be defined.

The AP Data Types are used for specifying data elements in service interfaces.

**Table 3.58: Define Service Interface**

header file generation can be defined.

*Relation Type Related Element Mult. Note*

*Task Definition* **Define Service Interface**

Consumes [Datatypes for the Adaptive](#page-113-4) [Platform](#page-113-4)

[Description](#page-113-3)

<span id="page-113-1"></span>**3.8.2.1 Datatypes for the Adaptive Platform**

*Deliverable* **Datatypes for the Adaptive Platform**

*Brief Description* Definition of data types for the Adaptive Platform

*Relation Type Related Element Mult. Note*

[Adaptive Platform](#page-112-6)

Consumed by [Define Service Interface](#page-112-4) 1

<span id="page-113-2"></span>**3.8.2.2 Service Interface Description**

*Deliverable* **Service Interface Description**

Extended By [Service Interface Mapping](#page-114-4)

[bus load](#page-112-5)

In/out [Define Service Interface](#page-112-4) 1

In/out [Aggregate Service](#page-112-5)

Consumed by [Define SW Component](#page-97-3) [Design](#page-97-3)

In/out [Service Interface](#page-113-3)

<span id="page-113-0"></span>**3.8.2 Work Products**

*Kind* ARXML

*Kind* ARXML

In/out [Define Datatypes for the](#page-112-6)

4

1

1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::Service Interface Design *Brief Description* Mapping from fine-grained service interfaces to coarse-grained service interface.

*Description* The service interface mapping maps the fine-grained service interfaces to the coarse-grained

1

**Table 3.61: Service Interface Mapping**

This chapter contains the definition of tasks and work products related to [Software](#page-61-0)

In case of an element mapping, this work product contains the mapping of the elements of

<span id="page-114-4"></span>**Table 3.60: Service Interface Description**

*Deliverable* **Service Interface Description** Consumed by [Define Signal to Service](#page-93-6)

*Artifact* **Service Interface Mapping**

Consumed by [Define provided and](#page-114-5)

[Translation](#page-93-6)

[required service instances](#page-114-5)

<span id="page-114-0"></span>**3.8.2.3 Service Interface (Element) Mapping**

service interfaces.

*Relation Type Related Element Mult. Note*

[Interfaces for reducing the](#page-112-5)

<span id="page-114-3"></span>**3.9.1.1 Define provided and required service instances**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design *Brief Description* Define the service instances and configure their search or offer criteria

*Description* A service interface can be instantiated several times for different purposes resulting in several

<span id="page-114-5"></span>5

115 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

• there can be provided service instances (server) if the functionality of a service interface is

• there can be required service instances (client) in case a service is required. 5

*Task Definition* **Define provided and required service instances**

provided,

service instances.

interfaces.

Extends [Service Interface Description](#page-113-3)

[bus load](#page-112-5)

<span id="page-114-1"></span>**3.9 Software Cluster Design**

[Cluster Design](#page-61-0) (see chapter [2.9\)](#page-61-0).

<span id="page-114-2"></span>**3.9.1 Tasks**

Produced by [Aggregate Service](#page-112-5)

*Kind* ARXML

4

required event groups can/shall be specified).

instance IDs need to defined).

cluster design and finalized during software cluster integration.

1

1

1

1

<span id="page-115-1"></span>1

**Table 3.62: Define provided and required service instances**

<span id="page-115-0"></span>**3.9.1.2 Map provided and required service instances to contained executables**

*Description* This mapping is needed in order to ensure an unambiguous relationship between all local service

instance to the corresponding application port in process (design) context.

1

1

**Table 3.63: Map provided and required service instances to contained executables**

116 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

instances on the network (e.g. SOME/IP service instances).

port of the software cluster's Black box of contained SW.

*Relation Type Related Element Mult. Note*

[Description](#page-98-3)

Consumes [Black box of contained SW](#page-118-3) 1 Consumes [Machine Design](#page-109-5) 1

[Description](#page-119-2)

Produces [Service instance mapping](#page-119-3) 1

instances within the application (represented by software component ports) and the service

Only when the application design is available this can be finnalized with a mapping of service

For software cluster design this can be prepared by associating the service instance to a delegation

*Task Definition* **Map provided and required service instances to contained executables** *Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design *Brief Description* Define mapping of service instance to a port in executable instance context

4

• define the transport layer (e.g. SOME/IP) and configure the binding of a service interface to this transport layer (for the service interface and its elements, i.e. events, methods and

• define the transport layer specific service identification and configure the service discovery,

**–** search criteria for required service instances (for SOME/IP, the required service instance IDs and required service interface version needs to be defined; also,

**–** offer criteria for provided service instances (for SOME/IP, the provided service

The service deployment and instance IDs need to be defined system-wide unambiguously. In consequence the service deployment and instance configuration may be prepared during software

*Task Definition* **Define provided and required service instances**

fields).

including

*Relation Type Related Element Mult. Note*

[Description](#page-113-3)

[Description](#page-95-2)

[Description](#page-94-2)

[Description](#page-118-4)

[Description](#page-119-2)

Consumes [Service Interface](#page-113-3)

Consumes [Service Topology](#page-95-2)

Consumes [System Topology](#page-94-2)

Produces [Service Instance](#page-119-2)

Consumes [Application Design](#page-98-3)

Consumes [Service Instance](#page-119-2)

Produces [Service Deployment](#page-118-4)

The configuration of service instances includes

<span id="page-116-0"></span>**3.9.1.3 Outline SW Cluster Design**

*Task Definition* **Outline SW Cluster Design**

*Brief Description* Outline SW Cluster Design

work flow.

Produces [Black box of contained SW](#page-118-3) 1

[Description](#page-117-3)

<span id="page-116-1"></span>**3.9.1.4 Associate content elements**

*Task Definition* **Associate content elements**

registered.

[Description](#page-98-3)

Consumes [Machine Design](#page-109-5) 1 Consumes [Process Design Description](#page-99-2) 1

[elements](#page-118-5)

Consumes [Application Design](#page-98-3)

Produces [Associated uploadable](#page-118-5)

Produces [SW Cluster Design](#page-117-3)

*Relation Type Related Element Mult. Note*

*Brief Description* Associate content elements to a software cluster

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Description* Outline SW Cluster Design covers the basic set-up of a SW Cluster Design Description:

phase what needs to be installed together.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

executable software via Process Design Descriptions.

<span id="page-116-2"></span>• Specify the SW Cluster Design Description container itself.

• optionally Associate Diagnostic Address and Contribution • optionally Associate content elements currently known.

<span id="page-116-3"></span>1

*Description* One of the most prominent contents of a SW Cluster Design Description is the reference to the

be applied (see task Associate Diagnostic Address and Contribution).

1

1

**Table 3.65: Associate content elements**

117 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Table 3.64: Outline SW Cluster Design**

• Specify the Black box of contained SW identifying the communication endpoints in SW Cluster Design Description likely before any Application Design activities are started. • Dependencies between SW Cluster Design Description allow to describe in early design

The detailed content may be added in random order at a later point of time as per individual design

An important aspect of a SW Cluster Design Description is the question what diagnostic extract shall

Besides that Associate content elements takes care that all required uploadable elements in scope of SW Cluster Design Description (like Machine Design, Process Design Description etc.) are

<span id="page-117-0"></span>**3.9.1.5 Associate Diagnostic Address and Contribution**

what diagnostic address shall be applied.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

that might represent such a driving function.

may therefore cover multiple driving functions.

that may be specified in arbitrary work flows.

*Relation Type Related Element Mult. Note*

[Address and Contribution](#page-117-4)

Produced by [Identify Software Cluster](#page-92-3) 1 Produced by [Outline SW Cluster Design](#page-116-2) 1

Extended By [Associated uploadable elements,](#page-118-5) [Black box of contained SW,](#page-118-3) [Service instance mapping](#page-119-3)

1

**Table 3.67: SW Cluster Design Description**

118 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Description* An important aspect of a SW Cluster Design Description is the question what diagnostic extract and

<span id="page-117-4"></span>1

**Table 3.66: Associate Diagnostic Address and Contribution**

*Description* The software cluster was identfied during system-design as a building block in the software topology

<span id="page-117-3"></span>of a sub-system. This may cover one or more application-level and/or platform-level software

The software entities that can be deployed in the field typically represent some sort of more or less self-contained driving function. We use SW Cluster Design Description for the design of software

Please note that SW Cluster Design Description supports an arbitrary complexity of software and

The SW Cluster Design Description covers various design aspects of a deployable software entity

See task Associate content elements for other items associated to the software cluster.

*Task Definition* **Associate Diagnostic Address and Contribution**

*Brief Description* Associate Diagnostic Address and Contribution

*Relation Type Related Element Mult. Note*

Consumes [Diagnostic Design](#page-106-4) 1

[Description](#page-117-3)

<span id="page-117-2"></span>**3.9.2.1 SW Cluster Design Description**

*Deliverable* **SW Cluster Design Description**

*Brief Description* Software Cluster Design Description

entities.

Produces [SW Cluster Design](#page-117-3)

<span id="page-117-1"></span>**3.9.2 Work Products**

*Kind* ARXML

Produced by [Associate Diagnostic](#page-117-4)

<span id="page-118-0"></span>**3.9.2.2 Associated uploadable elements**

*Artifact* **Associated uploadable elements**

registered.

Produced by [Associate content elements](#page-116-3) 1

Extends [SW Cluster Design Description](#page-117-3)

<span id="page-118-1"></span>**3.9.2.3 Black box of contained SW**

*Artifact* **Black box of contained SW**

Extends [SW Cluster Design Description](#page-117-3)

Consumed by [Map provided and required](#page-115-1)

Produced by [Outline SW Cluster Design](#page-116-2) 1

<span id="page-118-2"></span>**3.9.2.4 Service Deployment Description**

*Artifact* **Service Deployment Description**

*Brief Description* Deployment configuration for a service interface

See also [\[TR\\_AMETH\\_00027\]](#page-65-2)

*Relation Type Related Element Mult. Note*

[service instances to](#page-115-1) [contained executables](#page-115-1)

*Kind* ARXML

*Kind* ARXML

*Brief Description* Content elements associated to a software cluster

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

<span id="page-118-5"></span>executable software via Process Design Descriptions.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

*Brief Description* Black box of the SW cluster's ports exposed to the outside world.

*Description* One of the most prominent contents of a SW Cluster Design Description is the reference to the

be applied (see task Associate Diagnostic Address and Contribution).

**Table 3.68: Associated uploadable elements**

*Description* Black box of contained SW outlines the communication endpoints as delegation ports (representing

level - typically before the actual Application Design Description is available.

1

**Table 3.69: Black box of contained SW**

*Description* Description of deployment configuration with respect to a transport layer for a service interface.

For SOME/IP, service interface ID, message IDs and event groups are defined.

<span id="page-118-4"></span>5

119 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-118-3"></span>the exposed ports of the enclosed software of SW Cluster Design Description) on an early design

An important aspect of a SW Cluster Design Description is the question what diagnostic extract shall

Besides that Associate content elements takes care that all required uploadable elements in scope of SW Cluster Design Description (like Machine Design, Process Design Description etc.) are

4

<span id="page-119-2"></span>1

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

**Table 3.70: Service Deployment Description**

*Description* Required as well as provided service instances are defined and configured as per transport layer.

1

1

1

<span id="page-119-3"></span>**Table 3.71: Service Instance Description**

*Description* This mapping is needed in order to ensure an unambiguous relationship between all local service

instance to the corresponding application port in process (design) context.

5

120 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

instances within the application (represented by software component ports) and the service

Only when the application design is available this can be finnalized with a mapping of service

For software cluster design this can be prepared by associating the service instance to a delegation

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Design

instances on the network (e.g. SOME/IP service instances).

port of the software cluster's Black box of contained SW.

*Brief Description* Binding of service instances to ports in instance context

For the configuration, the search criteria for required service instances and offer criteria for provided

*Artifact* **Service Deployment Description**

*Relation Type Related Element Mult. Note*

[required service instances](#page-114-5)

*Brief Description* Definition and configuration of the service instances

*Relation Type Related Element Mult. Note*

[required service instances](#page-114-5)

[Instance Manifest](#page-122-1)

[service instances to](#page-115-1) [contained executables](#page-115-1)

service instances are specified. See also [\[TR\\_AMETH\\_00005\]](#page-65-1)

Extends [Service Instance Description](#page-119-2)

<span id="page-119-0"></span>**3.9.2.5 Service Instance Description**

*Deliverable* **Service Instance Description**

Extended By [Service Deployment Description](#page-118-4)

Produced by [Define provided and](#page-114-5)

Consumed by [Create or Finalize Service](#page-122-1)

Consumed by [Map provided and required](#page-115-1)

<span id="page-119-1"></span>**3.9.2.6 Service Instance Mapping**

*Artifact* **Service instance mapping**

Extends [SW Cluster Design Description](#page-117-3)

*Relation Type Related Element Mult. Note*

*Kind* ARXML

Produced by [Define provided and](#page-114-5)

*Kind* ARXML

*Kind* ARXML

4

1

1

**Table 3.72: Service instance mapping**

This chapter contains the definition of tasks and work products related to method con-

*Artifact* **Service instance mapping** Produced by [Map provided and required](#page-115-1)

Consumed by [Create or Finalize Service](#page-122-1)

<span id="page-120-1"></span>**3.10.1 Tasks**

*Brief Description Description*

[service instances to](#page-115-1) [contained executables](#page-115-1)

[Instance Manifest](#page-122-1)

<span id="page-120-0"></span>**3.10 Software Cluster Integration**

<span id="page-120-2"></span>**3.10.1.1 Build SW for test environment**

*Task Definition* **Build SW for test environment**

Consumes [Adaptive Software](#page-103-4)

In/out [Adaptive Software Glue](#page-129-3) [Code](#page-129-3)

*Relation Type Related Element Mult. Note*

[Implementation](#page-103-4)

Produces [Adaptive Software Binary](#page-124-1) 1 Produces [Diagnostic Manager Binary](#page-125-3) 1

**SPEM briefDescription + description:**

—————————————————–

middleware libraries.

tent package Software Cluster Integration (see chapter [2.10\)](#page-71-0).

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Build executable based on one or more software components.

Together with the main function, the executable is build.

<span id="page-120-3"></span>1

1

**Table 3.73: Build SW for test environment**

The software components are linked together with the serialization code and necessary

121 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-121-0"></span>**3.10.1.2 Define Execution Manifest**

*Task Definition* **Define Execution Manifest**

*Relation Type Related Element Mult. Note*

Consumes [Machine Manifest](#page-111-4) 1 Consumes [Process Design Description](#page-99-2) 1 Produces [Execution Manifest](#page-127-0) 1

**SPEM briefDescription + description:**

—————————————————–

\* Define Execution Dependencies:

\*\* for platform-level software to MachineFG

\*\* to function group states

process and its placeholder during the design phase.

gram arguments, environment variable settings etc.

<span id="page-121-1"></span>**3.10.1.3 Define Platform Module Configuration**

*Relation Type Related Element Mult. Note*

*Task Definition* **Define Platform Module Configuration**

[Configuration](#page-129-2)

(i.e. Processes) likely having run-time interdependencies.

and stop an Executable

Define Process:

*Brief Description Description*

Produces [Platform Module](#page-129-2)

*Brief Description Description*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-121-3"></span>**Table 3.74: Define Execution Manifest**

Specify the information required to enable the execution manager to consistently start

\* Define the instantiation of executables. An executable can be instantiated several

\* Associate Process with Process Design: Establish a 1:1 relation between a actual

\* Define Function Groups as state-machines for a set of cohesive Executable instances

\*\* between processes: e.g. the currently considered process shall start/stop depending

\* Define Startup Configuration: Besides execution dependencies this considers pro-

times (e.g. with different startup parameters) resulting in different processes.

on the stet of another process (to enforce a start-up or shut-down sequence)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-121-2"></span>1

**Table 3.75: Define Platform Module Configuration**

122 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**SPEM briefDescription + description:** Define Platform Module Configuration —————————————————–

Define the Machine-specific configuration settings for DoIP.

<span id="page-122-0"></span>**3.10.1.4 Create or Finalize Service Instance Manifest**

*Task Definition* **Create or Finalize Service Instance Manifest**

*Relation Type Related Element Mult. Note*

[Description](#page-119-2)

Consumes [Service instance mapping](#page-119-3) 1 Produces [Service Instance Manifest](#page-128-2) 1

**SPEM briefDescription + description:**

—————————————————–

Create or Finalize Service Instance Manifest

Define the Machine-specific configuration settings for the NM module.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-122-1"></span>1

**Table 3.76: Create or Finalize Service Instance Manifest**

The service deployment and instance IDs need to be defined system-wide unambigu-

In consequence the service deployment and instance configuration may be prepared

123 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

during software cluster design and finalized during software cluster integration.

be defined.

tional cluster.

*Brief Description Description*

ously.

Consumes [Service Instance](#page-119-2)

Configure the operating system, e.g. the resource groups and the timer granularity can

Define the Machine-specific configuration settings for the Log and Trace func-

<span id="page-123-0"></span>**3.10.1.5 Integrate Diagnostics**

*Task Definition* **Integrate Diagnostics**

Produces [Diagnostic Mappings for](#page-125-2)

Integrate Diagnostics

*Relation Type Related Element Mult. Note*

Associate Diagnostic Mapping with Process Design:

mapping and a particular Process (Design) needs to be established.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-123-4"></span>5

124 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Consumes [Diagnostic Design](#page-106-4) 1

[Adaptive SW](#page-125-2)

**SPEM briefDescription + description:**

—————————————————–

ized at Integrate Diagnostics, considering \* Map Diagnostic Clear Condition to Port(s) \* Map Diagnostic Enable Condition to Port(s)

\* Map Diagnostic Generic Service to Port(s)

\* Map Diagnostic Memory Destination to Port(s) \* Map Diagnostic Operation Cycle to Port(s) \* Map Diagnostic Security Level to Port(s)

\* Map Diagnostic Service Data Identifier to Port(s)

\* Map Diagnostic Event to Port(s)

\* Map Diagnostic Indicator to Port(s)

\* Map Diagnostic SW Service to Port(s)

<span id="page-123-2"></span>**3.10.2.1 Software Cluster Description**

*Deliverable* **Software Cluster Description**

<span id="page-123-1"></span>**3.10.2 Work Products**

*Brief Description*

*Brief Description Description*

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-123-3"></span>1

**Table 3.77: Integrate Diagnostics**

It may be necessary that different instances of a particular application software require different diagnostic mappings. Therefore, a relation between a particular diagnostic

These mappings may be prepared during Diagnostic Design activities and final-

4

Extended By [Diagnostic Mappings for Adaptive SW,](#page-125-2) [Execution Manifest,](#page-127-0) [Platform Module Configuration,](#page-129-2) [Service](#page-128-2)

**Table 3.78: Software Cluster Description**

Thus, from an UCM point of view, the term Software Cluster identifies a bundle of software artifacts that are uploaded together in order to be installed by the UCM. In general, a Software Cluster may contain Executable(s), Execution Manifest(s), Service Instance Manifest(s), Machine Manifest(s) and other development artifacts. It should be mentioned, that a Software Cluster may be structured into sub-blocks in order to mimic the CP diagnostic workflow, where blocks are the smallest parts of

Otherwise, the term Software Cluster may also refer to a set of installed software entities (processes that run executables, data or manifests) which form a logical group and which are addressable by the diagnostic management by a shared

Not surprisingly, both definitions match in the sense that the bundle of software uploaded are needed to form the set of installed software entities addressed by the

<span id="page-124-1"></span>1

5

125 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Deliverable* **Software Cluster Description**

Software Cluster Description

—————————————————–

—————————————————–

[Instance Manifest](#page-128-2) *Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

update and to enable the execution of update campaigns.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

*Description Kind*

ARXML

diagnostic address.

*Brief Description Description Kind*

same diagnostic address.

<span id="page-124-0"></span>**3.10.2.2 Adaptive Software Binary**

*Artifact* **Adaptive Software Binary**

Extends [Adaptive Software Package](#page-133-3)

Produced by [Build SW for target runtime](#page-131-3)

[environment](#page-131-3)

*Relation Type Related Element Mult. Note*

4

1

The executable can contain an arbitrary hierarchy of software components.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-125-3"></span>1

<span id="page-125-2"></span>1

**Table 3.80: Diagnostic Manager Binary**

5

126 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

The software components contain the functionality of the executable. Executables can be of category application-level or platform-level.

**Table 3.79: Adaptive Software Binary**

*Artifact* **Adaptive Software Binary**

[environment](#page-120-3)

—————————————————–

—————————————————–

<span id="page-125-0"></span>**3.10.2.3 Diagnostic Manager Binary**

*Artifact* **Diagnostic Manager Binary**

Extends [Adaptive Software Package](#page-133-3)

Produced by [Build SW for target runtime](#page-131-3)

Produced by [Build SW for test](#page-120-3)

[environment](#page-131-3)

[environment](#page-120-3)

*Relation Type Related Element Mult. Note*

<span id="page-125-1"></span>**3.10.2.4 Diagnostic Mappings for Adaptive SW**

*Deliverable* **Diagnostic Mappings for Adaptive SW**

Extended By [SW to Diagnostics Interaction Description](#page-108-2)

*Relation Type Related Element Mult. Note*

Extends [Software Cluster Description](#page-123-4)

**SPEM briefDescription + SPEM kind + description:**

Executable containing one or more software components

Produced by [Build SW for test](#page-120-3)

ARXML

*Brief Description Description Kind*

*Brief Description Description Kind*

4

**Table 3.81: Diagnostic Mappings for Adaptive SW**

This task covers the mapping of a diagnostic clear condition (defined as part of the diagnostic protocol) to one or more service port instances of a particular executable

This task covers the mapping of a diagnostic enable condition (as part of the diagnostic

This task covers the mapping of a diagnostic event (as part of the diagnostic protocol)

This task covers the mapping of diagnostic service instances (defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

This task covers the mapping of a diagnostic indicator (defined as part of the diagnostic

This task covers the mapping of a diagnostic memory destination (defined as part of the diagnostic protocol) to one or more service ports of a particular executable

This task covers the mapping of a diagnostic operation cycle (as part of the diagnostic

127 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

protocol) to one or more service ports of a particular executable instance.

protocol) to one or more service ports of a particular executable instance.

protocol) to one or more service ports of a particular executable instance.

to one or more service ports of a particular executable instance.

*Deliverable* **Diagnostic Mappings for Adaptive SW** Produced by [Integrate Diagnostics](#page-123-3) 1

Diagnostic Mappings for Adaptive SW —————————————————–

—————————————————– Map Diagnostic Clear Condition to Port(s):

Map Diagnostic Enable Condition to Port(s):

Map Diagnostic Generic Service to Port(s):

Map Diagnostic Memory Destination to Port(s):

Map Diagnostic Operation Cycle to Port(s):

Map Diagnostic Security Level to Port(s):

Map Diagnostic Event to Port(s):

Map Diagnostic Indicator to Port(s):

**SPEM description: continued**

ARXML

instance.

instance.

**SPEM briefDescription + SPEM kind + description:**

This task covers the mapping of a diagnostic security level (defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

This task covers the mapping of a diagnostic data identifier (DID, defined as part of the diagnostic protocol) to one or more service ports of a particular executable instance.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-127-0"></span>**Table 3.82: Execution Manifest**

It is defined for a specific machine by referencing its modes in the startup configuration.

The process is the top-level element of the Execution Manifest and references an exe-

It is the unit of deployment on the AUTOSAR adaptive platform and refers to a POSIX

128 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Startup configuration for one process and depending on the machine mode.

Map Diagnostic Service Data Identifier to Port(s):

Extended By [Function Group Configuration,](#page-128-3) [Process Configuration](#page-130-2)

**SPEM briefDescription + SPEM kind + description:**

The execution manifest defines the process with all its properties.

*Relation Type Related Element Mult. Note*

Map Diagnostic SW Service to Port(s):

<span id="page-127-1"></span>**3.10.2.5 Execution Manifest**

*Deliverable* **Execution Manifest**

Extends [Software Cluster Description](#page-123-4)

Produced by [Define Execution Manifest](#page-121-3) 1

Definition of a process and all its properties —————————————————–

One execution manifest is defined per process.

—————————————————–

Mode-dependent Startup Configuration:

Define Execution Dependencies:

*Brief Description Description Kind*

ARXML

Process:

cutable.

process.

Define the execution dependencies for one process to other processes per machine

Referencing other processes means that they shall be launched before this process is

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-128-2"></span>1

**Table 3.83: Service Instance Manifest**

Required as well as provided service instances are defined and configured as per

For the configuration, the search criteria for required service instances and offer

<span id="page-128-3"></span>**Table 3.84: Function Group Configuration**

129 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

mode.

started.

*Brief Description Description Kind*

ARXML

transport layer.

*Brief Description Description Kind*

<span id="page-128-0"></span>**3.10.2.6 Service Instance Manifest**

*Deliverable* **Service Instance Manifest**

Extends [Software Cluster Description](#page-123-4)

Produced by [Create or Finalize Service](#page-122-1)

—————————————————–

—————————————————–

<span id="page-128-1"></span>**3.10.2.7 Function Group Configuration**

*Artifact* **Function Group Configuration**

Service Instance Manifest

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

criteria for provided service instances are specified.

Extends [Application Design Description,](#page-98-3) [Execution Manifest](#page-127-0) *Relation Type Related Element Mult. Note*

[Instance Manifest](#page-122-1)

**SPEM briefDescription + SPEM kind + description:**

This artifact contains the configuration of function groups.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

Extends [Application Design Description,](#page-98-3) [Machine Manifest,](#page-111-4) [Software Cluster Description](#page-123-4)

<span id="page-129-2"></span>1

**Table 3.86: Platform Module Configuration**

\* Configuration of the operating system, e.g. the resource groups and the timer granu-

130 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-129-3"></span>1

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

<span id="page-129-0"></span>**3.10.2.8 Adaptive Software Glue Code**

*Artifact* **Adaptive Software Glue Code**

In/out [Build SW for test](#page-120-3)

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

[Configuration](#page-121-2)

[environment](#page-120-3)

<span id="page-129-1"></span>**3.10.2.9 Platform Module Configuration**

*Artifact* **Platform Module Configuration**

Produced by [Define Platform Module](#page-121-2)

Platform Module Configuration

—————————————————–

—————————————————–

\* Machine-specific configuration settings for the Log and Trace functional cluster.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Cluster Integration

<span id="page-130-2"></span>**Table 3.87: Process Configuration**

The process is the top-level element of the Execution Manifest and references an executable. It is the unit of deployment on the AUTOSAR adaptive platform and refers

This chapter contains the definition of tasks and work products related to method con-

131 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

\* Machine-specific configuration settings for DoIP.

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

<span id="page-130-0"></span>**3.10.2.10 Process Configuration**

*Artifact* **Process Configuration**

Extends [Execution Manifest](#page-127-0)

—————————————————–

—————————————————–

This includes Process-to-Machine-Mapping

tent package Software Distribution (see chapter [2.11\)](#page-80-0).

<span id="page-130-1"></span>**3.11 Software Packaging**

Process Configuration

to a POSIX process.

*Brief Description Description Kind*

ARXML

\* Machine-specific configuration settings for the NM module.

<span id="page-131-0"></span>**3.11.1 Tasks**

*Brief Description Description*

Consumes [Adaptive Software](#page-103-4)

<span id="page-131-1"></span>**3.11.1.1 Build SW for target runtime environment**

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Build executable based on one or more software components.

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Together with the main function, the executable is build.

*Relation Type Related Element Mult. Note*

This activity describes the creation of a Software Package.

Produces [SW Package Description](#page-133-4) 1

**SPEM briefDescription + description:**

—————————————————–

Create an initial SW Package Description:

Create a Software Package

<span id="page-131-3"></span>1

**Table 3.88: Build SW for target runtime environment**

The software components are linked together with the serialization code and necessary

<span id="page-131-4"></span>**Table 3.89: Define SW Package**

132 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

*Task Definition* **Build SW for target runtime environment**

*Relation Type Related Element Mult. Note*

[Implementation](#page-103-4)

Produces [Adaptive Software Binary](#page-124-1) 1 Produces [Diagnostic Manager Binary](#page-125-3) 1

**SPEM briefDescription + description:**

—————————————————–

middleware libraries.

*Brief Description Description*

<span id="page-131-2"></span>**3.11.1.2 Define SW Package**

*Task Definition* **Define SW Package**

The main input for this step are the requirements of the OEM given by means of the

This task is about to create an new SW Package Description and to transfer the struc-

entries of the given Software Cluster Design into the newly created Software Package

Check, whether there are divergences within the required and actual sets of Sub Soft-

(by means of the aggregated artifacts and versions) , if necessary solve them and

Check, whether there are discrepancies between the required and actual set of the

<span id="page-132-1"></span>1

**Table 3.90: Specify update campaign**

Thus, this activity describes the handling of dependencies by at least the following

\* Check, whether the dependencies between Software Clusters of the same or different

\* Determine changes between the actual and required dependencies between Soft-

133 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Cluster (by means of its aggregated Sub Software Clusters and versions)

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Model dependencies between Software Clusters of any category:

categories, given by the respective SoftwareClusterDesign are still valid

Software

Cluster Design.

Identify necessary (software) artifacts:

SW Package Description accordingly.

<span id="page-132-0"></span>**3.11.1.3 Specify Update Campaign**

*Task Definition* **Specify update campaign**

Produces [Update Campaign](#page-135-1)

Specify Update Campaign

ware Clusters of any category

*Relation Type Related Element Mult. Note*

[Description](#page-135-1)

**SPEM briefDescription + description:**

—————————————————–

ture and the

their versions.

ware Clusters

re-model the

Root Software

*Brief Description Description*

tasks:

Manifest.

\* If necessary, re-model the Software Package Manifest in accordance with the out-

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

Extended By [Adaptive Software Binary,](#page-124-1) [Diagnostic Manager Binary,](#page-125-3) [SW Package Description](#page-133-4)

<span id="page-133-4"></span><span id="page-133-3"></span>**Table 3.91: Adaptive Software Package**

**Table 3.92: SW Package Description**

According to the AUTOSAR glossary, Software Packages are the units for deployment

In this respect, they are inputs for and processed by the Adaptive Platform Service

134 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

\* a bundle of the actual software artifacts, referred to as Software Cluster

comes of the both tasks above

<span id="page-133-1"></span>**3.11.2.1 Adaptive Software Package**

*Deliverable* **Adaptive Software Package**

<span id="page-133-2"></span>**3.11.2.2 SW Package Description**

*Artifact* **SW Package Description**

Extends [Adaptive Software Package](#page-133-3)

Produced by [Define SW Package](#page-131-4) 1

—————————————————–

—————————————————–

Installation Container

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:** Container to deploy software artifacts to a machine

onto machines (AUTOSAR Adaptive Platform instances).

In fact, a Software Package consists of two main parts:

UCM (Update and Configuration Management).

<span id="page-133-0"></span>**3.11.2 Work Products**

*Brief Description Description Kind*

*Brief Description Description Kind*

\* corresponding model data needed to control the upload and installation process of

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

135 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

and installation process of a Software Cluster executed by the UCM.

this Software Cluster executed by the UCM

—————————————————–

—————————————————–

—————————————————–

—————————————————–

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

Installation Container

**SPEM briefDescription + SPEM kind + description:**

**SPEM briefDescription + SPEM kind + description:**

update and to enable the execution of update campaigns.

the diagnostic management by a shared diagnostic address.

<span id="page-135-0"></span>**3.11.2.3 Update Campaign Description**

*Deliverable* **Update Campaign Description**

Produced by [Specify update campaign](#page-132-1) 1

Update Campaign Description

—————————————————–

—————————————————–

*Relation Type Related Element Mult. Note*

**SPEM briefDescription + SPEM kind + description:**

*Brief Description Description Kind*

ARXML

text description text description text description

*Package* AUTOSAR Root::M2::Methodology::AdaptiveMethodology::SW Packaging

<span id="page-135-1"></span>**Table 3.93: Update Campaign Description**

136 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-136-0"></span>**A Change History**

none

none

none

<span id="page-136-1"></span>**A.1 Change History for AP R21-11**

<span id="page-136-2"></span>**A.1.1 Added Constraints in R21-11**

<span id="page-136-3"></span>**A.1.2 Changed Constraints in R21-11**

<span id="page-136-4"></span>**A.1.3 Deleted Constraints in R21-11**

<span id="page-136-5"></span>**A.1.4 Added Traceables in R21-11**

[\[TR\\_AMETH\\_00251\]](#page-18-3) Variant handling

<span id="page-136-6"></span>**A.1.5 Changed Traceables in R21-11**

[\[TR\\_AMETH\\_00001\]](#page-22-1) Identify Abstract Port Interfaces [\[TR\\_AMETH\\_00002\]](#page-47-1) Develop Adaptive Software [\[TR\\_AMETH\\_00003\]](#page-55-1) Configuration of the Machine

[\[TR\\_AMETH\\_00004\]](#page-74-1) Creation of the [Execution Manifest](#page-127-0) [\[TR\\_AMETH\\_00005\]](#page-65-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-83-1) Deployment of the application software

[\[TR\\_AMETH\\_00007\]](#page-39-1) Definition of data types for the Adaptive Platform [\[TR\\_AMETH\\_00008\]](#page-38-1) Develop Service Interfaces for Adaptive Software

**Table A.1: Added Traceables in R21-11**

Below spec.items kept their semantics but have been heavily reworked as per updated methodology description, task and artifact names etc. in chapter [2](#page-18-0) [Use Cases for the](#page-18-0)

5

137 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

**Number Heading**

[Adaptive Platform.](#page-18-0)

4

[\[TR\\_AMETH\\_00019\]](#page-59-0) Description of the [ECU-HW](#page-11-0) resources available for the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-49-0) Development of platform-level [Adaptive Software Object Code](#page-103-6)

[\[TR\\_AMETH\\_00021\]](#page-56-1) Define and configure the network communication for a [Machine](#page-13-0)

[\[TR\\_AMETH\\_00033\]](#page-78-2) Mapping of Service Instances to [Port](#page-13-3)s of [Adaptive Software](#page-12-0)

Development with knowledge of the [Adaptive Software Build](#page-104-3)

Development without knowledge of the [Adaptive Software Build](#page-104-3)

Domains of development utilized for the methodology of the AUTOSAR

Design communication between Classic Platform ([CP](#page-11-7)) [ECU-Instance](#page-12-2)s and

Design Signal to Service translation between AUTOSAR Classic Platform [\(](#page-11-7)

[\[TR\\_AMETH\\_00009\]](#page-38-2) Aggregating service interfaces for reducing the bus load

[\[TR\\_AMETH\\_00012\]](#page-48-1) Generation of the header files for service interfaces [\[TR\\_AMETH\\_00013\]](#page-48-0) Implementation and compilation of software components

[Configuration](#page-104-3)

[Configuration](#page-104-3) [\[TR\\_AMETH\\_00016\]](#page-73-0) Development of serialization properties

[\[TR\\_AMETH\\_00018\]](#page-73-2) Building the (adaptive) [Executable](#page-12-3)

[\[TR\\_AMETH\\_00022\]](#page-74-2) Definition of [Function Group](#page-13-9) states [\[TR\\_AMETH\\_00023\]](#page-60-0) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-75-0) Instantiation of an (adaptive) [Executable](#page-12-3) [\[TR\\_AMETH\\_00025\]](#page-75-1) Definition of the [Process](#page-13-2) start-up behavior

[\[TR\\_AMETH\\_00026\]](#page-75-2) Definition of [Execution Manifest](#page-127-0)

[\[TR\\_AMETH\\_00028\]](#page-77-1) Configuration of Service Instances

[\[TR\\_AMETH\\_00031\]](#page-82-0) Setting up an initial machine

[\[TR\\_AMETH\\_00201\]](#page-22-2) Develop a Function Architecture

[\[TR\\_AMETH\\_00035\]](#page-43-1) Platform-level Software

[\[TR\\_AMETH\\_00203\]](#page-24-1) Derive Sub-Systems [\[TR\\_AMETH\\_00204\]](#page-18-2) Develop the System [\[TR\\_AMETH\\_00205\]](#page-73-1) Integrate Software

[\[TR\\_AMETH\\_00210\]](#page-37-0) Map signals to services

[\[TR\\_AMETH\\_00027\]](#page-65-2) Configuration of Service Interface Deployment

[\[TR\\_AMETH\\_00029\]](#page-78-1) Mapping of Service Instances to a [Machine](#page-13-0)

Adaptive Platform

[\[TR\\_AMETH\\_00206\]](#page-83-2) Create a [Adaptive Software Package](#page-133-3)

Adaptive Platform ([AP](#page-10-4)) [Machine](#page-13-0)s

5

138 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[CP](#page-11-7)) and Adaptive Platform ([AP](#page-10-4))

[\[TR\\_AMETH\\_00202\]](#page-23-0) Develop a Vehicle Software Architecture

[\[TR\\_AMETH\\_00034\]](#page-59-1) Select the Operating System for Adaptive Platform

[\[TR\\_AMETH\\_00017\]](#page-73-3) Implementation of service proxies and skeletons

**Number Heading**

[\[TR\\_AMETH\\_00014\]](#page-48-2)

[\[TR\\_AMETH\\_00015\]](#page-48-3)

[\[TR\\_AMETH\\_00200\]](#page-18-1)

[\[TR\\_AMETH\\_00207\]](#page-36-1)

[\[TR\\_AMETH\\_00208\]](#page-36-0)

[\[TR\\_AMETH\\_00010\]](#page-43-2) Application-level Software

[\[TR\\_AMETH\\_00011\]](#page-43-3) Design of the software components

4

[\[TR\\_AMETH\\_00220\]](#page-85-1) Model dependencies between [Software Cluster](#page-13-7)s of any category

[\[TR\\_AMETH\\_00225\]](#page-86-0) Provision of [Adaptive Software Package](#page-133-3)s for machines in the field

**Table A.2: Changed Traceables in R21-11**

139 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

Collect all software artifacts that belong to a [Software Cluster](#page-13-7), structure

Manage the data base of [Software Cluster Description](#page-123-4)s (of any

[\[TR\\_AMETH\\_00213\]](#page-79-0) Relate diagnostic mappings to instances of Executables

[\[TR\\_AMETH\\_00215\]](#page-60-2) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-75-3) Map [Process](#page-13-2)es to a particular [Machine](#page-13-0)

[\[TR\\_AMETH\\_00218\]](#page-83-3) Create an initial [SW Package Description](#page-133-4)

and model them

[\[TR\\_AMETH\\_00222\]](#page-84-1) Create the [Adaptive Software Package](#page-133-3)

[\[TR\\_AMETH\\_00224\]](#page-82-1) Management of [Adaptive Software Package](#page-133-3)s

[\[TR\\_AMETH\\_00221\]](#page-85-2) Develop installation instructions

category)

**Number Heading**

[\[TR\\_AMETH\\_00219\]](#page-84-0)

[\[TR\\_AMETH\\_00223\]](#page-84-2)

none

none

none

none

[\[TR\\_AMETH\\_00212\]](#page-53-0) Design a diagnostic mapping

[\[TR\\_AMETH\\_00217\]](#page-59-2) Definition of resources

<span id="page-138-0"></span>**A.1.6 Deleted Traceables in R21-11**

<span id="page-138-2"></span>**A.2.1 Added Constraints in R20-11**

<span id="page-138-3"></span>**A.2.2 Changed Constraints in R20-11**

<span id="page-138-4"></span>**A.2.3 Deleted Constraints in R20-11**

<span id="page-138-1"></span>**A.2 Change History for AP R20-11**

[\[TR\\_AMETH\\_00214\]](#page-60-1) Configuration of Platform Services

<span id="page-139-0"></span>**A.2.4 Added Traceables in R20-11**

<span id="page-139-1"></span>**A.2.5 Changed Traceables in R20-11**

<span id="page-139-2"></span>**A.2.6 Deleted Traceables in R20-11**

[TR\_AMETH\_00209] Define a signal-based [Service Interface](#page-113-3)

<span id="page-139-3"></span>**A.3 Change History for AP R19-11**

<span id="page-139-4"></span>**A.3.1 Added Constraints in R19-11**

<span id="page-139-5"></span>**A.3.2 Changed Constraints in R19-11**

<span id="page-139-6"></span>**A.3.3 Deleted Constraints in R19-11**

<span id="page-139-7"></span>**A.3.4 Added Traceables in R19-11**

**Table A.3: Deleted Traceables in R20-11**

140 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

**Number Heading**

none

none

none

none

none

none

<span id="page-140-0"></span>**A.3.5 Changed Traceables in R19-11**

[\[TR\\_AMETH\\_00001\]](#page-22-1) Disentangle service interface handling

[\[TR\\_AMETH\\_00008\]](#page-38-1) Disentangle service interface handling

[\[TR\\_AMETH\\_00024\]](#page-75-0) editorial changes, fix tech-term references

cutable'.

<span id="page-140-1"></span>**A.3.6 Deleted Traceables in R19-11**

<span id="page-140-2"></span>**A.4 Change History for AP 19-03**

<span id="page-140-3"></span>**A.4.1 Added Constraints in 19-03**

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00022\]](#page-74-2) remove machine state (which was replaced by function group states)

[\[TR\\_AMETH\\_00025\]](#page-75-1) remove machine state (which was replaced by function group states)

editorial changes, fix tech-term references

editorial changes, fix tech-term references

[\[TR\\_AMETH\\_00212\]](#page-53-0) editorial changes, consider all currently defined diagnostic mappings

editorial changes, fix tech-term references

**Table A.4: Changed Traceables in 19-11**

141 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

editorial changes, replace outdated term 'executable group' by 'adaptive exe-

**Number Heading**

[\[TR\\_AMETH\\_00002\]](#page-47-1) [\[TR\\_AMETH\\_00003\]](#page-55-1) [\[TR\\_AMETH\\_00004\]](#page-74-1) [\[TR\\_AMETH\\_00006\]](#page-83-1)

[\[TR\\_AMETH\\_00018\]](#page-73-2) [\[TR\\_AMETH\\_00021\]](#page-56-1)

[\[TR\\_AMETH\\_00034\]](#page-59-1) [\[TR\\_AMETH\\_00201\]](#page-22-2) [\[TR\\_AMETH\\_00202\]](#page-23-0) [\[TR\\_AMETH\\_00204\]](#page-18-2)

[\[TR\\_AMETH\\_00205\]](#page-73-1)

[\[TR\\_AMETH\\_00207\]](#page-36-1) [\[TR\\_AMETH\\_00208\]](#page-36-0) [TR\_AMETH\_00209]

[\[TR\\_AMETH\\_00216\]](#page-75-3) [\[TR\\_AMETH\\_00213\]](#page-79-0) [\[TR\\_AMETH\\_00219\]](#page-84-0) [\[TR\\_AMETH\\_00220\]](#page-85-1) [\[TR\\_AMETH\\_00221\]](#page-85-2) [\[TR\\_AMETH\\_00222\]](#page-84-1) [\[TR\\_AMETH\\_00223\]](#page-84-2)

none

none

<span id="page-141-0"></span>**A.4.2 Changed Constraints in 19-03**

<span id="page-141-1"></span>**A.4.3 Deleted Constraints in 19-03**

<span id="page-141-2"></span>**A.4.4 Added Traceables in 19-03**

<span id="page-141-3"></span>**A.4.5 Changed Traceables in 19-03**

<span id="page-141-4"></span>**A.4.6 Deleted Traceables in 19-03**

<span id="page-141-6"></span>**A.5.1 Added Constraints in 18-10**

<span id="page-141-7"></span>**A.5.2 Changed Constraints in 18-10**

<span id="page-141-8"></span>**A.5.3 Deleted Constraints in 18-10**

142 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-141-5"></span>**A.5 Change History for AP 18-10**

none

none

none

none

none

none

none

none

<span id="page-142-0"></span>**A.5.4 Added Traceables in 18-10**

<span id="page-142-1"></span>**A.5.5 Changed Traceables in 18-10**

<span id="page-142-2"></span>**A.5.6 Deleted Traceables in 18-10**

<span id="page-142-3"></span>**A.6 Change History for AP 18-03**

<span id="page-142-4"></span>**A.6.1 Added Specification Items in AP 18-03**

[\[TR\\_AMETH\\_00212\]](#page-53-0) Design a diagnostic mapping

[\[TR\\_AMETH\\_00217\]](#page-59-2) Definition of resources

[\[TR\\_AMETH\\_00214\]](#page-60-1) Configuration of Platform Services

[\[TR\\_AMETH\\_00221\]](#page-85-2) Develop installation instructions [\[TR\\_AMETH\\_00222\]](#page-84-1) Create the Software Package

[\[TR\\_AMETH\\_00226\]](#page-14-8) Documentation of work products

**Number Heading**

**Number Heading**

[\[TR\\_AMETH\\_00004\]](#page-74-1) Creation of the [Execution Manifest](#page-127-0) [\[TR\\_AMETH\\_00020\]](#page-49-0) Development of [Platform Object Code](#page-103-6) [\[TR\\_AMETH\\_00026\]](#page-75-2) Definition of [Execution Manifest](#page-127-0)

[\[TR\\_AMETH\\_00034\]](#page-59-1) Select the Operating System for Adaptive Platform

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[TR\_AMETH\_00211] Pool Executables together to form ExecutableGroups

[\[TR\\_AMETH\\_00215\]](#page-60-2) Configuration of Platform Foundation Modules [\[TR\\_AMETH\\_00216\]](#page-75-3) Map Processes to a particular machine

and model them

[\[TR\\_AMETH\\_00224\]](#page-82-1) Management of Software Packages

[\[TR\\_AMETH\\_00218\]](#page-83-3) Create an initial Software Package Manifest

[\[TR\\_AMETH\\_00213\]](#page-79-0) Relate diagnostic mappings to instances of Executables

**Table A.5: Changed Traceables in 18-10**

**Table A.6: Deleted Traceables in 18-10**

[\[TR\\_AMETH\\_00219\]](#page-84-0) Collect all software artifacts that belong to a Software Cluster, structure

[\[TR\\_AMETH\\_00220\]](#page-85-1) Model dependencies between Software Clusters of any category

143 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00223\]](#page-84-2) Manage the data base of Software Clusters (of any category)

[\[TR\\_AMETH\\_00225\]](#page-86-0) Provision of Software Packages for machines in the field

[\[TR\\_AMETH\\_00031\]](#page-82-0) Setting up an initial machine

**Number Heading**

none

**Table A.7: Added specification items in AP 18-03**

[\[TR\\_AMETH\\_00022\]](#page-74-2) Definition of machine states, function group states and per-state timeouts

**Table A.8: Changed specification items in AP 18-03**

**Table A.9: Deleted specification items in AP 18-03**

[\[TR\\_AMETH\\_00200\]](#page-18-1) Domains of development utilized for the methodology of the AUTOSAR Adap-

[\[TR\\_AMETH\\_00207\]](#page-36-1) Design communication between Classic Platform ECUs and Adaptive Platform

**Table A.10: Added specification items in AP 17-10**

144 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-143-0"></span>**A.6.2 Changed Specification Items in AP 18-03**

[\[TR\\_AMETH\\_00021\]](#page-56-1) Configuration of network communication for machine [\[TR\\_AMETH\\_00208\]](#page-36-0) Map a single ServiceInterface to PortInterface elements

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

[\[TR\\_AMETH\\_00205\]](#page-73-1) Integrate Software

[\[TR\\_AMETH\\_00206\]](#page-83-2) Create a Software Package

[\[TR\\_AMETH\\_00031\]](#page-82-0) Setting up an initial machine

<span id="page-143-1"></span>**A.6.3 Deleted Specification Items in AP 18-03**

[TR\_AMETH\_00032] Deploying the Software Package

<span id="page-143-2"></span>**A.7 Change History for AP 17-10**

<span id="page-143-3"></span>**A.7.1 Added Specification Items in AP 17-10**

[\[TR\\_AMETH\\_00203\]](#page-24-1) Provide views of subsystems

machines

<span id="page-143-4"></span>**A.7.2 Changed Specification Items in AP 17-10**

[TR\_AMETH\_00209] Define a signal-based ServiceInterface

[\[TR\\_AMETH\\_00204\]](#page-18-2) Develop the System

[\[TR\\_AMETH\\_00206\]](#page-83-2) Create SoftwareCluster

[\[TR\\_AMETH\\_00210\]](#page-37-0) Map signals to services

tive Platform [\[TR\\_AMETH\\_00201\]](#page-22-2) Develop a Function Architecture

[\[TR\\_AMETH\\_00202\]](#page-23-0) Develop a Common Software Architecture

[\[TR\\_AMETH\\_00205\]](#page-73-1) Integrate Software to form AdaptiveAutosarApplications

[\[TR\\_AMETH\\_00208\]](#page-36-0) Map a single ServiceInterface to PortInterface elements

[\[TR\\_AMETH\\_00100\]](#page-9-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-6) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00102\]](#page-14-7) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-47-1) Development of the software

<span id="page-144-0"></span>**A.7.3 Deleted Specification Items in AP 17-10**

<span id="page-144-1"></span>**A.8 Change History for AP 17-03**

[\[TR\\_AMETH\\_00102\]](#page-14-7) Types of work products

[\[TR\\_AMETH\\_00002\]](#page-47-1) Development of the software [\[TR\\_AMETH\\_00003\]](#page-55-1) Configuration of the machine

[\[TR\\_AMETH\\_00010\]](#page-43-2) Application-level Software

<span id="page-144-2"></span>**A.8.1 Added Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00001\]](#page-22-1) Description of the services in a system

[\[TR\\_AMETH\\_00004\]](#page-74-1) Creation of the [Application Manifest] [\[TR\\_AMETH\\_00005\]](#page-65-1) Configuration of the service instances [\[TR\\_AMETH\\_00006\]](#page-83-1) Deployment of the application software

[\[TR\\_AMETH\\_00011\]](#page-43-3) Design of the software components

[uration](#page-104-3)

[\[TR\\_AMETH\\_00018\]](#page-73-2) Building the [\(Adaptive\) Executable](#page-100-3) [\[TR\\_AMETH\\_00019\]](#page-59-0) Description of the Adaptive Platform [\[TR\\_AMETH\\_00020\]](#page-49-0) Development of Platform Software

[figuration](#page-104-3) [\[TR\\_AMETH\\_00016\]](#page-73-0) Development of serialization properties

**Number Heading**

**Number Heading**

[\[TR\\_AMETH\\_00001\]](#page-22-1) Description of the services in a system

[\[TR\\_AMETH\\_00006\]](#page-83-1) Deployment of the application software [TR\_AMETH\_00032] Deploying the Software Package

[\[TR\\_AMETH\\_00033\]](#page-78-2) Mapping of Service Instances to Port Prototypes

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00100\]](#page-9-2) Scope of the Methodology for the Adaptive Platform [\[TR\\_AMETH\\_00101\]](#page-14-6) Definition of tasks, work products and use cases

[\[TR\\_AMETH\\_00007\]](#page-39-1) Definition of data types for the Adaptive Platform

[\[TR\\_AMETH\\_00012\]](#page-48-1) Generation of the header files for service interface [\[TR\\_AMETH\\_00013\]](#page-48-0) Implementation and compilation of software components

[\[TR\\_AMETH\\_00017\]](#page-73-3) Implementation of service proxies and skeletons

[\[TR\\_AMETH\\_00022\]](#page-74-2) Definition of machine states and resources [\[TR\\_AMETH\\_00023\]](#page-60-0) Configuration of the operating system [\[TR\\_AMETH\\_00024\]](#page-75-0) Instantiation of [\(Adaptive\) Executable](#page-100-3) [\[TR\\_AMETH\\_00025\]](#page-75-1) Definition of startup behavior of a process

[\[TR\\_AMETH\\_00021\]](#page-56-1) Configuration of network communication for machine

[\[TR\\_AMETH\\_00008\]](#page-38-1) Definition of service interfaces for the Adaptive Platform [\[TR\\_AMETH\\_00009\]](#page-38-2) Aggregating service interfaces for reducing the bus load

**Table A.11: Changed specification items in AP 17-10**

**Table A.12: Deleted specification items in AP 17-10**

[\[TR\\_AMETH\\_00014\]](#page-48-2) Development with knowledge of the [Adaptive Software Build Config-](#page-104-3)

[\[TR\\_AMETH\\_00015\]](#page-48-3) Development without knowledge of the [Adaptive Software Build Con-](#page-104-3)

145 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology

[\[TR\\_AMETH\\_00026\]](#page-75-2) Definition of [Application Manifest]

[\[TR\\_AMETH\\_00028\]](#page-77-1) Configuration of Service Instances [\[TR\\_AMETH\\_00029\]](#page-78-1) Deployment of Service Instances

[TR\_AMETH\_00032] Deploying the Software Package

<span id="page-145-0"></span>**A.8.2 Changed Specification Items in AP 17-03**

<span id="page-145-1"></span>**A.8.3 Deleted Specification Items in AP 17-03**

[\[TR\\_AMETH\\_00031\]](#page-82-0) Setting up the machine

[\[TR\\_AMETH\\_00035\]](#page-43-1) Platform-level Software

N/A

N/A

[\[TR\\_AMETH\\_00027\]](#page-65-2) Configuration of Service Interface Deployment

[TR\_AMETH\_00030] Machine-driven and model-driven approach

[\[TR\\_AMETH\\_00033\]](#page-78-2) Mapping of Service Instances to Application Endpoints [\[TR\\_AMETH\\_00034\]](#page-59-1) Selecting the Operating System for Adaptive Platform

**Table A.13: Added specification items in AP 17-03**

146 of 146 Document ID 709: AUTOSAR\_TR\_AdaptiveMethodology