• Be specific when using the term cluster

• Minor corrections and editorial changes

• changed document title to: Methodology

• Minor corrections and editorial changes

• Handling of Platform/Standard Types as

• Changed Document Status from Final to

• Minor corrections due to the modification

• Removed references to TR IOAT

• Removal of references to obsolete

• Clarify activity Create ECU System

• Deprecate compiler abstraction

(e.g. BSW cluster)

for Classic Platform

• Editorial changes

Blueprints

published

requirements

• Editorial changes

• Editorial changes

5

1 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

of one requirement

Description

**Document Title** Methodology for Classic Platform

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 68

• Support for Data Exchange Points added

• Minor corrections and editorial changes

• Support for Safety Extensions added

• Support for Diagnostic Extract added

• Support for Rapid Prototyping added

Methodology to the System Description

• Support for Sender Receiver

• Alignment of the AUTOSAR

• Harmonization between ECU Configuration specification and

• Allow the usage of requirement ID definition and tracing for specification

• Added chapter 2.14 How to resolve

• Added sections 3.4.1.15 Define Consistency Needs and 3.4.2.17

• Refine definition of Binding Times

• Updated chapter 3.6 Ecu Integration and Configuration with support for A2L

AUTOSAR Methodology

Serialization added

categories

items

function

5

2 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Name Conflicts

Consistency Needs

• Editorial changes

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Simplification of use case diagrams by removing task use and introducing deliverables on use cases level (see Methodology Concept chapter)

• Readability improvement by generation

• Introduction of Variant Handling, E2E support, System Constraints Description

• Refinement of Methodology Library,

• Changed tool platform for the SPEM

• Used new table format for the model

• Methodology Concept chapter detailed

• Reworked and restructured use cases

• Memory Mapping use case added

• Direct references to meta-model elements in figures and tables

• Subchapter limitations of the current

• Document meta information extended

• Small layout adaptations made

• Publish as pdf file instead of html

including the extension of deliverables in

of tables with navigable links

different use cases

• Added SPEM diagrams

for more readability

• Legal Disclaimer revised

version enhanced

model

elements

4

Administration

Administration

Administration

Administration

5

3 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• Updated chapter 5 ECU-Design

• Legal disclaimer revised

• Advice for users revised

• Revision Information added

• Release Notes added

• Updated chapter 6.1 Relationship with

4

Administration • Initial release

4 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Services

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-20-0) 21

[1.1 Objective](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.2 Document Conventions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.3 Scope](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.4 Terms and Abbreviations](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.5 Overview](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.6 Methodology Concepts](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.6.1 Methodology Library Elements](#page-22-1) . . . . . . . . . . . . . . . . . 23 [1.6.1.1 Task Definition](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [1.6.1.2 Work Product Definition](#page-25-0) . . . . . . . . . . . . . . . . 26 [1.6.1.3 Role Definition](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [1.6.1.4 Tool Definition](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [1.6.1.5 Guidance](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [1.6.2 Use Case Specifications](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [1.6.2.1 Activity](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [1.6.2.2 Capability Pattern](#page-32-1) . . . . . . . . . . . . . . . . . . . . 33 [1.6.2.3 Description of Use Cases](#page-32-2) . . . . . . . . . . . . . . . 33

[1.7 Requirements Traceability](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[2.1 Overall View](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.1.1 Purpose](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.1.2 Description](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [2.1.2.1 Views on the System](#page-38-4) . . . . . . . . . . . . . . . . . . 39 [2.1.2.2 Overall Workflow](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [2.1.3 Workflow](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [2.2 Develop an Abstract System Description](#page-46-0) . . . . . . . . . . . . . . . . . 47 [2.2.1 Purpose](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.2.2 Description](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.2.3 Workflow](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [2.3 Develop a VFB System Description](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [2.3.1 Purpose](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.3.2 Description](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.3.3 Workflow](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [2.4 Develop Software Components](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [2.4.1 Develop an Atomic Software Component](#page-56-1) . . . . . . . . . . . 57 [2.4.1.1 Purpose](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.4.1.2 Description](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . 57 [2.4.1.3 Workflow](#page-56-4) . . . . . . . . . . . . . . . . . . . . . . . . 57 [2.4.2 Develop Application Software](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [2.4.2.1 Purpose](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [2.4.2.2 Description](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . 62 [2.4.2.3 Workflow](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . . . 62 [2.4.3 Uses Cases for more Specialized Software Components](#page-62-0) . . 63

[2 Use Cases](#page-38-0) 39

6 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Contents**

[2.4.3.1 Purpose](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [2.4.3.2 Description](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . 63 [2.4.3.3 Workflow](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . 63

[2.5 Develop System and Subsystems](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [2.5.1 Overview](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [2.5.1.1 Purpose](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . 68 [2.5.1.2 Description](#page-67-3) . . . . . . . . . . . . . . . . . . . . . . . 68 [2.5.2 Design System](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [2.5.2.1 Purpose](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [2.5.2.2 Description](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . 72 [2.5.2.3 Workflow](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73 [2.5.3 Generate System Extract](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [2.5.3.1 Purpose](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [2.5.3.2 Description](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . 77 [2.5.3.3 Workflow](#page-76-3) . . . . . . . . . . . . . . . . . . . . . . . . 77 [2.5.4 Create ECU System Description](#page-77-0) . . . . . . . . . . . . . . . . 78 [2.5.4.1 Purpose](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [2.5.4.2 Description](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . 78 [2.5.4.3 Workflow](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [2.5.5 Design Sub-System](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [2.5.5.1 Purpose](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [2.5.5.2 Description](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . 80 [2.5.5.3 Workflow](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [2.5.6 Generate ECU Extract](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [2.5.6.1 Purpose](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [2.5.6.2 Description](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [2.5.6.3 Workflow](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . 82 [2.5.7 Design Custom Transformer](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [2.5.7.1 Purpose](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [2.5.7.2 Description](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . 83 [2.5.7.3 Workflow](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85 [2.5.8 Define System Safety Information](#page-84-1) . . . . . . . . . . . . . . . 85 [2.5.8.1 Purpose](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [2.5.8.2 Description](#page-84-3) . . . . . . . . . . . . . . . . . . . . . . . 85 [2.5.8.3 Workflow](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86

[2.6 Develop Basic Software](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [2.6.1 Overview](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [2.6.1.1 Purpose](#page-85-3) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [2.6.1.2 Description](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [2.6.1.3 Workflow](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . 87 [2.6.2 Design BSW](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [2.6.2.1 Purpose](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [2.6.2.2 Description](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . 88 [2.6.2.3 Workflow](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [2.6.3 Develop BSW Module](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [2.6.3.1 Purpose](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . 90

7 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[2.6.3.2 Description](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . 90 [2.6.3.3 Workflow](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91

[2.7.2.3 Workflow](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [2.7.3 Prepare ECU Configuration](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [2.7.3.1 Description](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . 98 [2.7.3.2 Workflow](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [2.7.4 Configure BSW and RTE](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100 [2.7.4.1 Description](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . 100 [2.7.4.2 Workflow](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [2.7.5 Update ECU Configuration](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [2.7.5.1 Description](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . 102 [2.7.5.2 Workflow](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [2.7.6 Model ECU Timing](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104 [2.7.6.1 Workflow](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . 104 [2.7.7 Generate BSW and RTE](#page-103-2) . . . . . . . . . . . . . . . . . . . . 104 [2.7.7.1 Description](#page-103-3) . . . . . . . . . . . . . . . . . . . . . . . 104 [2.7.7.2 Workflow](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . 106 [2.7.8 Build Executable](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . 109 [2.7.8.1 Description](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . 109 [2.7.8.2 Workflow](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . 110 [2.7.9 Configuration Classes](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [2.7.9.1 Configuration Class: Pre-compile Time](#page-111-0) . . . . . . . . 112

[2.7.2.2.1 Inputs to ECU Configuration](#page-93-3) . . . . . . . . . . 94 [2.7.2.2.2 ECU Configuration Value description](#page-94-0) . . . . . 95

[2.7.9.1.1 Description](#page-111-1) . . . . . . . . . . . . . . . . . . . . 112 [2.7.9.1.2 Workflow](#page-113-0) . . . . . . . . . . . . . . . . . . . . . 114

[2.7.9.2.1 Description](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [2.7.9.2.2 Workflow](#page-116-0) . . . . . . . . . . . . . . . . . . . . . 117

[2.7.9.3.1 Description](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [2.7.9.3.2 Workflow](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120

[tion classes](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . 122 [2.7.9.4.1 Description](#page-121-1) . . . . . . . . . . . . . . . . . . . . 122

[2.7.9.2 Configuration Class: Link Time](#page-114-0) . . . . . . . . . . . . 115

[2.7.9.3 Configuration Class: Post-build Time](#page-117-0) . . . . . . . . . 118

[2.7.9.4 Handling of different post-build variants in configura-](#page-121-0)

[2.8 Components and Services](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [2.8.1 Purpose](#page-121-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [2.8.2 Description](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [2.8.3 Workflow](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [2.9 Calibration Overview](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [2.9.1 Purpose](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128

8 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[2.7 Integrate Software for ECU](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [2.7.1 Description](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [2.7.2 Overview](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.7.2.1 Purpose](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.7.2.2 Description](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . 94

[2.9.2 Description](#page-127-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [2.9.3 Workflow](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [2.10 Memory Mapping](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [2.10.1 Purpose](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [2.10.2 Description](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [2.10.3 Workflow](#page-132-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [2.11 E2E Protection](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.11.1 Purpose](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.11.2 Description](#page-135-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.11.3 Workflow](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [2.12 Diagnostic Extract](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [2.12.1 Purpose](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [2.12.2 Description](#page-136-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [2.12.3 Workflow](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [2.13 Rapid Prototyping](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [2.13.1 Purpose](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [2.13.2 Description](#page-143-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [2.13.3 Workflow](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [2.14 Safety Extensions](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [2.14.1 Purpose](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [2.14.2 Description](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [2.14.3 Workflow](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [2.15 Variant Handling](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [2.15.1 Overview](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [2.15.2 Binding Times](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [2.15.2.1 Latest Binding Time](#page-151-1) . . . . . . . . . . . . . . . . . . 152 [2.15.2.2 Actual Binding Time](#page-152-0) . . . . . . . . . . . . . . . . . . 153 [2.15.3 Defining Variants](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . 154 [2.15.4 Choosing Variants](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . . 154 [2.16 Definition of Binding Times](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . 155 [2.16.1 Overview](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [2.16.2 A Classification of Artifacts with respect to Binding Times](#page-156-0) . . 157 [2.16.3 Classification of Binding Times](#page-157-0) . . . . . . . . . . . . . . . . . 158 2.16.3.1 [BlueprintDerivationTime](#page-158-0) . . . . . . . . . . . . 159 2.16.3.2 [FunctionDesignTime](#page-158-1) . . . . . . . . . . . . . . . . 159 2.16.3.3 [InitialBindingTime](#page-159-0) . . . . . . . . . . . . . . . . 160 2.16.3.4 [SystemDesignTime](#page-159-1) . . . . . . . . . . . . . . . . . 160 2.16.3.5 [CodeGenerationTime](#page-159-2) . . . . . . . . . . . . . . . . 160 2.16.3.6 [PreCompileTime](#page-160-0) . . . . . . . . . . . . . . . . . . . 161 2.16.3.7 [CompileTime](#page-160-1) . . . . . . . . . . . . . . . . . . . . . 161 2.16.3.8 [LinkTime](#page-160-2) . . . . . . . . . . . . . . . . . . . . . . . . 161 2.16.3.9 [PostBuild](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162 2.16.3.10 [Runtime](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . . . 162

[2.17 How to resolve Name Conflicts](#page-161-2) . . . . . . . . . . . . . . . . . . . . . . 162 [2.17.1 Reasons for Name Conflicts](#page-161-3) . . . . . . . . . . . . . . . . . . 162 [2.17.2 Points in the Methodology where Name Conflicts are resolved](#page-162-0) 163

9 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[2.17.3 Mechanisms for resolving Name Conflicts](#page-163-0) . . . . . . . . . . . 164 [2.18 Data Exchange Points](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [2.18.1 Purpose](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [2.18.2 Description](#page-166-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [2.18.3 Workflow](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168

[3 Methodology Library](#page-171-0) 172

[3.1 Common Elements](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [3.1.1 Work Product Kinds](#page-171-2) . . . . . . . . . . . . . . . . . . . . . . . 172 [3.1.2 Tasks](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [3.1.2.1 Add General Documentation](#page-173-1) . . . . . . . . . . . . . 174 [3.1.2.2 Define Admin Data](#page-173-2) . . . . . . . . . . . . . . . . . . . 174 [3.1.2.3 Define Alias Names](#page-174-0) . . . . . . . . . . . . . . . . . . 175 [3.1.2.4 Evaluate Variant](#page-175-0) . . . . . . . . . . . . . . . . . . . . 176 [3.1.2.5 Define Memory Addressing Modes](#page-176-0) . . . . . . . . . . 177 [3.1.2.6 Configure Memmap Allocation](#page-177-0) . . . . . . . . . . . . 178 [3.1.2.7 Generate BSW Memory Mapping Header](#page-178-0) . . . . . . 179 [3.1.2.8 Generate SWC Memory Mapping Header](#page-180-0) . . . . . . 181 [3.1.3 Work Products](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [3.1.3.1 General Documentation](#page-182-1) . . . . . . . . . . . . . . . . 183 [3.1.3.2 Alias Name Set](#page-182-2) . . . . . . . . . . . . . . . . . . . . . 183 [3.1.3.3 Evaluated Variant Set](#page-183-0) . . . . . . . . . . . . . . . . . 184 [3.1.3.4 Autosar Specification](#page-183-1) . . . . . . . . . . . . . . . . . . 184 [3.1.3.5 General Autosar Artifact](#page-184-0) . . . . . . . . . . . . . . . . 185 [3.1.3.6 General Deliverable](#page-185-0) . . . . . . . . . . . . . . . . . . 186 [3.1.3.7 General Non-Autosar Artifact](#page-186-0) . . . . . . . . . . . . . 187 [3.1.3.8 Postbuild Variant Set](#page-186-1) . . . . . . . . . . . . . . . . . . 187 [3.1.3.9 Predefined Variant](#page-187-0) . . . . . . . . . . . . . . . . . . . 188 [3.1.3.10 Standard Header Files](#page-187-1) . . . . . . . . . . . . . . . . . 188 [3.1.3.11 System Constant Value Set](#page-189-0) . . . . . . . . . . . . . . 190 [3.1.4 Roles](#page-189-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [3.1.5 Tools](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [3.1.5.1 Compiler](#page-197-1) . . . . . . . . . . . . . . . . . . . . . . . . . 198 [3.1.5.2 Linker](#page-197-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [3.1.6 Diagnostics](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [3.1.6.1 Work Products](#page-198-1) . . . . . . . . . . . . . . . . . . . . . 199 [3.1.7 Safety](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [3.1.7.1 Tasks](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 201

> [3.1.7.1.1 Define Safety Requirement](#page-200-2) . . . . . . . . . . . 201 [3.1.7.1.2 Define Safety Measure](#page-201-0) . . . . . . . . . . . . . 202 [3.1.7.1.3 Define ASIL For AUTOSAR Element](#page-201-1) . . . . . . 202 [3.1.7.1.4 Refine Safety Requirement](#page-202-0) . . . . . . . . . . . 203 [3.1.7.1.5 Decompose Safety Requirement](#page-203-0) . . . . . . . . 204 [3.1.7.1.6 Allocate Safety Measure](#page-203-1) . . . . . . . . . . . . 204 [3.1.7.1.7 Allocate Safety Requirement](#page-204-0) . . . . . . . . . . 205 [3.1.7.1.8 Map Safety Requirement to Safety Measure](#page-205-0) . 206

10 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.1.7.1.9 Add Independence Relation](#page-206-0) . . . . . . . . . . 207

[3.1.7.2.1 Safety Extensions](#page-207-1) . . . . . . . . . . . . . . . . 208 [3.1.7.2.2 Safety Requirement](#page-208-0) . . . . . . . . . . . . . . . 209 [3.1.7.2.3 Safety Measure](#page-209-0) . . . . . . . . . . . . . . . . . 210

[3.1.7.2 Work Products](#page-207-0) . . . . . . . . . . . . . . . . . . . . . 208

[3.1.8 Data Exchange Points](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . 211 [3.1.8.1 Work Products](#page-210-1) . . . . . . . . . . . . . . . . . . . . . 211

[3.2.1.11 Define Wrapper Components to Integrate Legacy](#page-223-0)

[3.2.1.19 Translate Non-AUTOSAR Description to AUTOSAR](#page-231-0)

[3.2.2 Work Products](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 233 [3.2.2.1 VFB System](#page-232-1) . . . . . . . . . . . . . . . . . . . . . . . 233 [3.2.2.2 Overall VFB System](#page-235-0) . . . . . . . . . . . . . . . . . . 236 [3.2.2.3 VFB System Extract](#page-235-1) . . . . . . . . . . . . . . . . . . 236 [3.2.2.4 VFB Top Level System Composition](#page-236-0) . . . . . . . . . 237 [3.2.2.5 VFB Composition Component](#page-237-0) . . . . . . . . . . . . . 238 [3.2.2.6 VFB AUTOSAR Standard Package](#page-238-0) . . . . . . . . . . 239 [3.2.2.7 AUTOSAR Specification of Application Interfaces](#page-240-0) . . 241 [3.2.2.8 VFB Atomic Software Component](#page-241-0) . . . . . . . . . . 242 [3.2.2.9 VFB Atomic Application Software Component](#page-242-0) . . . . 243 [3.2.2.10 Complex Driver Component](#page-243-0) . . . . . . . . . . . . . . 244 [3.2.2.11 ECU Abstraction Software Component](#page-244-0) . . . . . . . . 245 [3.2.2.12 VFB Parameter Component](#page-244-1) . . . . . . . . . . . . . . 245 [3.2.2.13 VFB Sensor Actuator Component](#page-245-0) . . . . . . . . . . . 246 [3.2.2.14 VFB NvBlock Software Component](#page-245-1) . . . . . . . . . . 246 [3.2.2.15 VFB Non AUTOSAR Component](#page-246-0) . . . . . . . . . . . 247

11 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.2.1.12 Define VFB Interfaces](#page-224-0) . . . . . . . . . . . . . . . . . 225 [3.2.1.13 Define VFB Types](#page-225-0) . . . . . . . . . . . . . . . . . . . 226 [3.2.1.14 Define VFB Modes](#page-226-0) . . . . . . . . . . . . . . . . . . . 227 [3.2.1.15 Define VFB Constants](#page-227-0) . . . . . . . . . . . . . . . . . 228 [3.2.1.16 Define VFB Timing](#page-228-0) . . . . . . . . . . . . . . . . . . . 229 [3.2.1.17 Define VFB Variants](#page-229-0) . . . . . . . . . . . . . . . . . . 230 [3.2.1.18 Define VFB Integration Connector](#page-230-0) . . . . . . . . . . 231

[Software](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . . . 224

[Description](#page-231-0) . . . . . . . . . . . . . . . . . . . . . . . 232

[3.2 Virtual Functional Bus](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [3.2.1 Tasks](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [3.2.1.1 Define VFB Top Level](#page-213-1) . . . . . . . . . . . . . . . . . 214 [3.2.1.2 Define VFB Composition Component](#page-214-0) . . . . . . . . . 215 [3.2.1.3 Extend Composition](#page-215-0) . . . . . . . . . . . . . . . . . . 216 [3.2.1.4 Define VFB Component Constraints](#page-216-0) . . . . . . . . . 217 [3.2.1.5 Define VFB Application Software Component](#page-217-0) . . . . 218 [3.2.1.6 Define VFB Sensor or Actuator Component](#page-218-0) . . . . . 219 [3.2.1.7 Define VFB Parameter Component](#page-219-0) . . . . . . . . . . 220 [3.2.1.8 Define ECU Abstraction Component](#page-220-0) . . . . . . . . . 221 [3.2.1.9 Define Complex Driver Component](#page-221-0) . . . . . . . . . . 222 [3.2.1.10 Define VFB NvBlock Software Component](#page-222-0) . . . . . . 223

[3.2.2.16 VFB Interfaces](#page-246-1) . . . . . . . . . . . . . . . . . . . . . 247 [3.2.2.17 VFB Types](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . . 248 [3.2.2.18 VFB Data Type Mapping Set](#page-249-0) . . . . . . . . . . . . . 250 [3.2.2.19 VFB Modes](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . . 251 [3.2.2.20 VFB Constants](#page-251-0) . . . . . . . . . . . . . . . . . . . . . 252 [3.2.2.21 VFB Software Component Mapping Constraints](#page-251-1) . . . 252 [3.2.2.22 VFB Timing](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . . 253 [3.2.2.23 Description of a Non-AUTOSAR System](#page-252-1) . . . . . . . 253 [3.2.2.24 Integration Connector](#page-253-0) . . . . . . . . . . . . . . . . . 254

[3.3 System](#page-253-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 254 [3.3.1 Tasks](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 255 [3.3.1.1 Set System Root](#page-254-1) . . . . . . . . . . . . . . . . . . . . 255 [3.3.1.2 Assign Top Level Composition](#page-255-0) . . . . . . . . . . . . . 256 [3.3.1.3 Define ECU Description](#page-255-1) . . . . . . . . . . . . . . . . 256 [3.3.1.4 Define System Topology](#page-256-0) . . . . . . . . . . . . . . . . 257 [3.3.1.5 Deploy Software Component](#page-257-0) . . . . . . . . . . . . . 258 [3.3.1.6 Generate or Adjust System Flat Map](#page-258-0) . . . . . . . . . 259 [3.3.1.7 Derive Communication Needs](#page-259-0) . . . . . . . . . . . . . 260 [3.3.1.8 Define Signal Path Constraints](#page-260-0) . . . . . . . . . . . . 261 [3.3.1.9 Define System Variants](#page-261-0) . . . . . . . . . . . . . . . . 262 [3.3.1.10 Define System Timing](#page-262-0) . . . . . . . . . . . . . . . . . 263 [3.3.1.11 Extend Topology](#page-263-0) . . . . . . . . . . . . . . . . . . . . 264 [3.3.1.12 Select Software Component Implementation](#page-264-0) . . . . . 265 [3.3.1.13 Select Design Time Variant](#page-265-0) . . . . . . . . . . . . . . 266 [3.3.1.14 Define System View Mapping](#page-266-0) . . . . . . . . . . . . . 267 [3.3.1.15 Create Transformer Specification](#page-267-0) . . . . . . . . . . . 268 [3.3.1.16 Define Rapid Prototyping Scenario](#page-268-0) . . . . . . . . . . 269 [3.3.2 Work Products](#page-269-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 270 [3.3.2.1 System Description](#page-269-1) . . . . . . . . . . . . . . . . . . . 270 [3.3.2.2 Abstract System Description](#page-273-0) . . . . . . . . . . . . . . 274 [3.3.2.3 Complete ECU Description](#page-273-1) . . . . . . . . . . . . . . 274 [3.3.2.4 System Description Root Element](#page-274-0) . . . . . . . . . . 275 [3.3.2.5 System Mapping Overview](#page-275-0) . . . . . . . . . . . . . . 276 [3.3.2.6 Data Mapping](#page-277-0) . . . . . . . . . . . . . . . . . . . . . . 278 [3.3.2.7 Mapping of Software Components to ECUs](#page-277-1) . . . . . 278 [3.3.2.8 Mapping of Software Components to Implementations](#page-278-0) 279 [3.3.2.9 Signal Path Constraints](#page-279-0) . . . . . . . . . . . . . . . . 280 [3.3.2.10 Topology](#page-279-1) . . . . . . . . . . . . . . . . . . . . . . . . . 280 [3.3.2.11 Ecu Resources Description](#page-280-0) . . . . . . . . . . . . . . 281 [3.3.2.12 System Signal](#page-281-0) . . . . . . . . . . . . . . . . . . . . . 282 [3.3.2.13 System Signal Group](#page-281-1) . . . . . . . . . . . . . . . . . . 282 [3.3.2.14 System Flat Map](#page-282-0) . . . . . . . . . . . . . . . . . . . . 283 [3.3.2.15 System Timing](#page-283-0) . . . . . . . . . . . . . . . . . . . . . 284 [3.3.2.16 System View Mapping](#page-283-1) . . . . . . . . . . . . . . . . . 284 [3.3.2.17 Transformer Design Bundle](#page-284-0) . . . . . . . . . . . . . . 285 [3.3.2.18 Custom Transformer Specification](#page-285-0) . . . . . . . . . . 286

12 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.3.2.19 Rapid Prototyping Scenario](#page-285-1) . . . . . . . . . . . . . . 286 [3.3.3 Communication Matrix and Communication Layers](#page-285-2) . . . . . . 286 [3.3.3.1 Tasks](#page-286-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 287

[3.3.3.2 Work Products](#page-296-0) . . . . . . . . . . . . . . . . . . . . . 297

[3.3.4 ECU Extract](#page-301-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 302 [3.3.4.1 Tasks](#page-301-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 302

[3.3.4.2 Work Products](#page-309-0) . . . . . . . . . . . . . . . . . . . . . 310

[3.4 Software Component](#page-315-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 316 [3.4.1 Tasks](#page-316-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 317

13 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.3.3.2.1 Communication Layers](#page-296-1) . . . . . . . . . . . . . 297 [3.3.3.2.2 Communication Matrix](#page-297-0) . . . . . . . . . . . . . 298 [3.3.3.2.3 Data Link Layer](#page-297-1) . . . . . . . . . . . . . . . . . 298 [3.3.3.2.4 Interaction Layer](#page-298-0) . . . . . . . . . . . . . . . . . 299 [3.3.3.2.5 Diagnostics Interaction Layer](#page-299-0) . . . . . . . . . . 300 [3.3.3.2.6 Network Layer](#page-299-1) . . . . . . . . . . . . . . . . . . 300 [3.3.3.2.7 Serializer Transformer](#page-300-0) . . . . . . . . . . . . . . 301 [3.3.3.2.8 E2E Transformer](#page-300-1) . . . . . . . . . . . . . . . . . 301

[3.3.4.1.1 Extract ECU Topology](#page-301-2) . . . . . . . . . . . . . . 302 [3.3.4.1.2 Generate or Adjust ECU Flat Map](#page-302-0) . . . . . . . 303 [3.3.4.1.3 Flatten Software Composition](#page-303-0) . . . . . . . . . 304 [3.3.4.1.4 Extract the ECU Communication](#page-305-0) . . . . . . . . 306 [3.3.4.1.5 Extract the ECU Timing Model](#page-306-0) . . . . . . . . . 307 [3.3.4.1.6 Extract the ECU System Variant Model](#page-307-0) . . . . 308 [3.3.4.1.7 Extract ECU Rapid Prototyping Scenario](#page-308-0) . . . 309

[3.3.4.2.1 ECU Extract](#page-309-1) . . . . . . . . . . . . . . . . . . . 310 [3.3.4.2.2 ECU Extract Root Element](#page-311-0) . . . . . . . . . . . 312 [3.3.4.2.3 ECU Extract of VFB System](#page-311-1) . . . . . . . . . . 312 [3.3.4.2.4 ECU Extract of Data Mapping](#page-312-0) . . . . . . . . . 313 [3.3.4.2.5 ECU Extract of Topology](#page-312-1) . . . . . . . . . . . . 313 [3.3.4.2.6 ECU Extract for Communication](#page-312-2) . . . . . . . . 313 [3.3.4.2.7 ECU Extract of System Timing](#page-313-0) . . . . . . . . . 314 [3.3.4.2.8 ECU Extract of System Variant Model](#page-314-0) . . . . . 315 [3.3.4.2.9 ECU Flat Map](#page-314-1) . . . . . . . . . . . . . . . . . . 315 [3.3.4.2.10 ECU Extract of Rapid Prototyping Scenario](#page-315-0) . . 316

[3.3.3.1.1 Define Communication Matrix](#page-286-1) . . . . . . . . . 287 [3.3.3.1.2 Define Frames](#page-287-0) . . . . . . . . . . . . . . . . . . 288 [3.3.3.1.3 Define Signal PDUs](#page-288-0) . . . . . . . . . . . . . . . 289 [3.3.3.1.4 Define Secured PDUs](#page-289-0) . . . . . . . . . . . . . . 290 [3.3.3.1.5 Define TP](#page-290-0) . . . . . . . . . . . . . . . . . . . . . 291 [3.3.3.1.6 Define Network Management](#page-291-0) . . . . . . . . . . 292 [3.3.3.1.7 Define PDU Gateway](#page-292-0) . . . . . . . . . . . . . . 293 [3.3.3.1.8 Define Signal Gateway](#page-292-1) . . . . . . . . . . . . . 293 [3.3.3.1.9 Define RTE Fan-out](#page-293-0) . . . . . . . . . . . . . . . 294 [3.3.3.1.10 Define Transformation Technology](#page-294-0) . . . . . . . 295 [3.3.3.1.11 Define E2E Transformer Technology](#page-294-1) . . . . . . 295 [3.3.3.1.12 Define Transformation Chain](#page-295-0) . . . . . . . . . . 296

[3.4.1.1 Define Software Component Internal Behavior](#page-316-1) . . . 317 [3.4.1.2 Define Partial Flat Map](#page-317-0) . . . . . . . . . . . . . . . . . 318 [3.4.1.3 Define Software Component Timing](#page-318-0) . . . . . . . . . 319 [3.4.1.4 Define SymbolProps for Types](#page-319-0) . . . . . . . . . . . . 320 [3.4.1.5 Add Documentation to the Software Component](#page-320-0) . . 321

[3.4.1.7 Generate Component Header File in Vendor Mode](#page-323-0) . 324 [3.4.1.8 Generate Component Prebuild Data Set](#page-324-0) . . . . . . . 325 [3.4.1.9 Implement Atomic Software Component](#page-326-0) . . . . . . . 327 [3.4.1.10 Compile Atomic Software Component](#page-327-0) . . . . . . . . 328 [3.4.1.11 Map Software Component to BSW](#page-328-0) . . . . . . . . . . 329 [3.4.1.12 Measure Component Resources](#page-329-0) . . . . . . . . . . . 330 [3.4.1.13 Recompile Component in ECU Context](#page-330-0) . . . . . . . 331 [3.4.1.14 Define Consistency Needs](#page-331-0) . . . . . . . . . . . . . . . 332 [3.4.1.15 Generate Rapid Prototyping Wrapper](#page-332-0) . . . . . . . . 333 [3.4.2 Work Products](#page-334-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 335 [3.4.2.1 Delivered Atomic Software Components](#page-334-1) . . . . . . . 335 [3.4.2.2 Software Component Internal Behavior](#page-336-0) . . . . . . . . 337 [3.4.2.3 Atomic Software Component Implementation](#page-338-0) . . . . 339 [3.4.2.4 Software Component Documentation](#page-339-0) . . . . . . . . . 340 [3.4.2.5 Software Component Timing](#page-339-1) . . . . . . . . . . . . . 340 [3.4.2.6 Software Component to BSW Mapping](#page-340-0) . . . . . . . . 341 [3.4.2.7 Partial Flat Map](#page-340-1) . . . . . . . . . . . . . . . . . . . . . 341 [3.4.2.8 Application Header File](#page-341-0) . . . . . . . . . . . . . . . . 342 [3.4.2.9 Software Component Data Types Header](#page-342-0) . . . . . . 343 [3.4.2.10 Component RTE Prebuild Configuration Header](#page-342-1) . . . 343 [3.4.2.11 Atomic Software Component Source Code](#page-343-0) . . . . . 344 [3.4.2.12 Atomic Software Component Object Code](#page-343-1) . . . . . . 344 [3.4.2.13 Optimized Application Header File](#page-344-0) . . . . . . . . . . 345 [3.4.2.14 Optimized Software Component Object Code](#page-344-1) . . . . 345 [3.4.2.15 Consistency Needs](#page-344-2) . . . . . . . . . . . . . . . . . . . 345 [3.4.2.16 Rapid Prototyping Wrapper Header File](#page-345-0) . . . . . . . 346 [3.4.2.17 Rapid Prototyping Wrapper Source Code](#page-345-1) . . . . . . 346 [3.4.3 Tools](#page-346-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 347 [3.4.3.1 Component API Generator Tool](#page-346-1) . . . . . . . . . . . . 347

[Header Files](#page-321-0) . . . . . . . . . . . . . . . . . . . . . . 322

[3.4.1.6 Generate Atomic Software Component Contract](#page-321-0)

[3.5 Basic Software](#page-346-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 347 [3.5.1 Tasks](#page-347-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 348 [3.5.1.1 Define BSW Types](#page-347-1) . . . . . . . . . . . . . . . . . . . 348 [3.5.1.2 Define BSW Entries](#page-348-0) . . . . . . . . . . . . . . . . . . 349 [3.5.1.3 Define BSW Interfaces](#page-349-0) . . . . . . . . . . . . . . . . . 350 [3.5.1.4 Define Vendor Specific Module Definition](#page-350-0) . . . . . . 351 [3.5.1.5 Define BSW Behavior](#page-351-0) . . . . . . . . . . . . . . . . . 352 [3.5.1.6 Define BSW Module Timing](#page-352-0) . . . . . . . . . . . . . . 353 [3.5.1.7 Generate BSW Contract Header Files](#page-353-0) . . . . . . . . 354 [3.5.1.8 Implement a BSW Module](#page-354-0) . . . . . . . . . . . . . . . 355

14 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.5.1.9 Develop BSW Module Generator](#page-355-0) . . . . . . . . . . . 356 [3.5.1.10 Create Library](#page-356-0) . . . . . . . . . . . . . . . . . . . . . . 357 [3.5.1.11 Compile BSW Core Code](#page-358-0) . . . . . . . . . . . . . . . 359 [3.5.1.12 Generate BSW Module Prebuild Dataset](#page-359-0) . . . . . . . 360 [3.5.2 Work Products](#page-360-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 361 [3.5.2.1 BSW Standard Package](#page-360-1) . . . . . . . . . . . . . . . . 361 [3.5.2.2 BSW Module Bundle](#page-362-0) . . . . . . . . . . . . . . . . . . 363 [3.5.2.3 BSW Design Bundle](#page-363-0) . . . . . . . . . . . . . . . . . . 364 [3.5.2.4 BSW Module ICS Bundle](#page-363-1) . . . . . . . . . . . . . . . 364 [3.5.2.5 BSW Module Delivered Bundle](#page-364-0) . . . . . . . . . . . . 365 [3.5.2.6 AUTOSAR Software Module Specification](#page-366-0) . . . . . . 367 [3.5.2.7 AUTOSAR Standard Types and Blueprints](#page-367-0) . . . . . . 368 [3.5.2.8 AUTOSAR Platform Types and Blueprints](#page-367-1) . . . . . . 368 [3.5.2.9 BSW Module Generator](#page-368-0) . . . . . . . . . . . . . . . . 369

[3.5.2.10 AUTOSAR Standardized ECU Configuration Param-](#page-368-1)

[3.5.2.13 BSW Module Vendor Specific Configuration Param-](#page-370-0)

[3.6 ECU Integration and Configuration](#page-379-1) . . . . . . . . . . . . . . . . . . . . 380 [3.6.1 Tasks](#page-379-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 380 [3.6.1.1 Provide RTE Calibration Dataset](#page-379-3) . . . . . . . . . . . 380 [3.6.1.2 Define Integration Variant](#page-380-0) . . . . . . . . . . . . . . . 381 [3.6.1.3 Generate Base ECU Configuration](#page-381-0) . . . . . . . . . . 382 [3.6.1.4 Generate Updated ECU Configuration](#page-382-0) . . . . . . . . 383 [3.6.1.5 Define ECU Timing](#page-383-0) . . . . . . . . . . . . . . . . . . . 384 [3.6.1.6 Configure EcuC](#page-384-0) . . . . . . . . . . . . . . . . . . . . . 385 [3.6.1.7 Configure OS](#page-386-0) . . . . . . . . . . . . . . . . . . . . . . 387

15 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.5.2.11 BSW Module Preconfigured Configuration](#page-369-0) . . . . . . 370 [3.5.2.12 BSW Module Recommended Configuration](#page-369-1) . . . . . 370

[3.5.2.14 BSW Types](#page-370-1) . . . . . . . . . . . . . . . . . . . . . . . 371 [3.5.2.15 Basic Software Entries](#page-371-0) . . . . . . . . . . . . . . . . . 372 [3.5.2.16 Basic Software Module Description](#page-371-1) . . . . . . . . . . 372 [3.5.2.17 Basic Software Module Internal Behavior](#page-372-0) . . . . . . 373 [3.5.2.18 Basic Software Module Implementation Description](#page-372-1) . 373 [3.5.2.19 Build Action Manifest](#page-373-0) . . . . . . . . . . . . . . . . . . 374 [3.5.2.20 Basic Software Module Timing](#page-374-0) . . . . . . . . . . . . 375 [3.5.2.21 Basic Software Module Core Header](#page-374-1) . . . . . . . . . 375 [3.5.2.22 Basic Software Module Core Source Code](#page-375-0) . . . . . . 376 [3.5.2.23 Basic Software Interlink Header](#page-375-1) . . . . . . . . . . . . 376 [3.5.2.24 Basic Software Interlink Types Header](#page-376-0) . . . . . . . . 377 [3.5.2.25 BSW RTE Prebuild Configuration Header](#page-376-1) . . . . . . 377 [3.5.2.26 Basic Software Module Object Code](#page-376-2) . . . . . . . . . 377 [3.5.2.27 Library Description](#page-377-0) . . . . . . . . . . . . . . . . . . . 378 [3.5.2.28 Library Header Files](#page-378-0) . . . . . . . . . . . . . . . . . . 379 [3.5.2.29 Library Object Code](#page-378-1) . . . . . . . . . . . . . . . . . . 379 [3.5.2.30 Custom Transformer](#page-379-0) . . . . . . . . . . . . . . . . . . 380

[eter Definition](#page-368-1) . . . . . . . . . . . . . . . . . . . . . . 369

[eter Definition](#page-370-0) . . . . . . . . . . . . . . . . . . . . . . 371

[3.6.1.8 Configure RTE](#page-388-0) . . . . . . . . . . . . . . . . . . . . . 389 [3.6.1.9 Configure Watchdog Manager](#page-390-0) . . . . . . . . . . . . . 391 [3.6.1.10 Configure Mode Management](#page-391-0) . . . . . . . . . . . . . 392 [3.6.1.11 Configure NvM](#page-392-0) . . . . . . . . . . . . . . . . . . . . . 393 [3.6.1.12 Configure Diagnostics](#page-393-0) . . . . . . . . . . . . . . . . . 394 [3.6.1.13 Create Service Component](#page-394-0) . . . . . . . . . . . . . . 395 [3.6.1.14 Connect Service Component](#page-396-0) . . . . . . . . . . . . . 397 [3.6.1.15 Configure COM](#page-397-0) . . . . . . . . . . . . . . . . . . . . . 398 [3.6.1.16 Configure IO Hardware Abstraction](#page-398-0) . . . . . . . . . . 399 [3.6.1.17 Configure MCAL](#page-399-0) . . . . . . . . . . . . . . . . . . . . 400 [3.6.1.18 Configure Transformer](#page-400-0) . . . . . . . . . . . . . . . . . 401

[3.6.1.19 Generate BSW Configuration Code and Model Ex-](#page-401-0)

16 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[3.6.1.20 Generate Local MC Data Support](#page-402-0) . . . . . . . . . . . 403 [3.6.1.21 Create MC Function Model](#page-404-0) . . . . . . . . . . . . . . 405 [3.6.1.22 Generate RTE](#page-405-0) . . . . . . . . . . . . . . . . . . . . . 406 [3.6.1.23 Generate Scheduler](#page-407-0) . . . . . . . . . . . . . . . . . . 408 [3.6.1.24 Generate OS](#page-408-0) . . . . . . . . . . . . . . . . . . . . . . 409 [3.6.1.25 Generate RTE Prebuild Dataset](#page-409-0) . . . . . . . . . . . . 410 [3.6.1.26 Compile ECU Source Code](#page-411-0) . . . . . . . . . . . . . . 412 [3.6.1.27 Generate ECU Executable](#page-413-0) . . . . . . . . . . . . . . . 414 [3.6.1.28 Generate RTE Postbuild Dataset](#page-414-0) . . . . . . . . . . . 415 [3.6.1.29 Generate A2L](#page-416-0) . . . . . . . . . . . . . . . . . . . . . . 417 [3.6.1.30 Measure Resources](#page-417-0) . . . . . . . . . . . . . . . . . . 418 [3.6.1.31 Refine Rapid Prototyping Scenario](#page-418-0) . . . . . . . . . . 419 [3.6.2 Work Products](#page-419-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 420 [3.6.2.1 BSW Module Integration Bundle](#page-419-1) . . . . . . . . . . . 420 [3.6.2.2 ECU Software Delivered](#page-420-0) . . . . . . . . . . . . . . . . 421 [3.6.2.3 Service Component Description](#page-421-0) . . . . . . . . . . . . 422 [3.6.2.4 ECU Service Connectors](#page-421-1) . . . . . . . . . . . . . . . 422 [3.6.2.5 ECU Timing](#page-422-0) . . . . . . . . . . . . . . . . . . . . . . . 423 [3.6.2.6 BSW Module Interface Extension](#page-422-1) . . . . . . . . . . . 423 [3.6.2.7 BSW Module Behavior Extension](#page-423-0) . . . . . . . . . . . 424 [3.6.2.8 BSW Module Implementation Extension](#page-423-1) . . . . . . . 424 [3.6.2.9 ECU Configuration Values](#page-424-0) . . . . . . . . . . . . . . . 425 [3.6.2.10 RTE Implementation Description](#page-426-0) . . . . . . . . . . . 427 [3.6.2.11 RTE Prebuild Configuration Header](#page-426-1) . . . . . . . . . . 427 [3.6.2.12 Calibration Parameter Value Set](#page-427-0) . . . . . . . . . . . 428 [3.6.2.13 MC Function Model](#page-427-1) . . . . . . . . . . . . . . . . . . . 428 [3.6.2.14 Local Measurement and Calibration Support Data](#page-428-0) . 429 [3.6.2.15 RTE Measurement and Calibration Support Data](#page-428-1) . . 429 [3.6.2.16 RTE Source Code](#page-429-0) . . . . . . . . . . . . . . . . . . . 430 [3.6.2.17 BSW Scheduler Code](#page-430-0) . . . . . . . . . . . . . . . . . 431 [3.6.2.18 OS Generated Code](#page-430-1) . . . . . . . . . . . . . . . . . . 431 [3.6.2.19 RTE Postbuild Variants Dataset](#page-430-2) . . . . . . . . . . . . 431 [3.6.2.20 ECU Object Code](#page-431-0) . . . . . . . . . . . . . . . . . . . 432

[tensions](#page-401-0) . . . . . . . . . . . . . . . . . . . . . . . . . 402

[3.6.2.21 ECU Executable](#page-431-1) . . . . . . . . . . . . . . . . . . . . 432 [3.6.2.22 Map of the ECU Executable](#page-432-0) . . . . . . . . . . . . . . 433 [3.6.2.23 A2L File](#page-432-1) . . . . . . . . . . . . . . . . . . . . . . . . . 433 [3.6.2.24 MC Driver Support Data](#page-432-2) . . . . . . . . . . . . . . . . 433 [3.6.2.25 MC Additional Config](#page-433-0) . . . . . . . . . . . . . . . . . . 434 [3.6.3 Tools](#page-433-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 434 [3.6.3.1 RTE Generator](#page-433-2) . . . . . . . . . . . . . . . . . . . . . 434 [3.6.3.2 BSW Generator Framework](#page-433-3) . . . . . . . . . . . . . . 434 [3.6.4 ECU Config Classes](#page-434-0) . . . . . . . . . . . . . . . . . . . . . . . 435 [3.6.4.1 Tasks](#page-434-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 435

> [3.6.4.1.1 Compile Unconfigured Bsw](#page-434-2) . . . . . . . . . . . 435 [3.6.4.1.2 Compile Configured Bsw](#page-435-0) . . . . . . . . . . . . 436 [3.6.4.1.3 Compile BSW Configuration Data](#page-436-0) . . . . . . . 437 [3.6.4.1.4 Compile Generated BSW](#page-437-0) . . . . . . . . . . . . 438

> [3.6.4.1.6 Generate BSW Source Code](#page-438-1) . . . . . . . . . . 439 [3.6.4.1.7 Generate BSW Configuration Code](#page-439-0) . . . . . . 440 [3.6.4.1.8 Generate BSW Postbuild Configuration Code](#page-440-0) . 441 [3.6.4.1.9 Link ECU after Precompile Configuration](#page-441-0) . . . 442 [3.6.4.1.10 Link ECU Code During Link Time Configuration](#page-442-0) 443 [3.6.4.1.11 Link ECU Code During Post-build Time](#page-443-0) . . . . 444

> [3.6.4.2.1 BSW Module Configuration Header File](#page-443-2) . . . . 444

[3.6.4.2.3 BSW Module Configuration Data Source Code](#page-444-1) 445 [3.6.4.2.4 BSW Module Configuration Data Object Code](#page-445-0) 446

[Header](#page-438-0) . . . . . . . . . . . . . . . . . . . . . . 439

[Code](#page-444-0) . . . . . . . . . . . . . . . . . . . . . . . 445

[ECU Memory](#page-445-1) . . . . . . . . . . . . . . . . . . 446

[3.6.4.1.5 Generate BSW Precompile Configuration](#page-438-0)

[3.6.4.2 Work Products](#page-443-1) . . . . . . . . . . . . . . . . . . . . . 444

[3.6.4.2.2 BSW Module Completely Generated Source](#page-444-0)

[3.6.4.2.5 BSW Module Configuration Data Loadable to](#page-445-1)

[A Mentioned Class Tables](#page-446-0) 447

[B Change History](#page-463-0) 464

17 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[B.1 Change History of this document according to AUTOSAR Release R4.1.14](#page-463-1)64 [B.1.1 Added Specification Items in 4.1.1](#page-463-2) . . . . . . . . . . . . . . . 464 [B.1.2 Changed Specification Items in 4.1.1](#page-466-0) . . . . . . . . . . . . . 467 [B.1.3 Deleted Specification Items in 4.1.1](#page-466-1) . . . . . . . . . . . . . . 467 [B.2 Change History of this document according to AUTOSAR Release R4.1.24](#page-466-2)67 [B.2.1 Added Specification Items in 4.1.2](#page-466-3) . . . . . . . . . . . . . . . 467 [B.2.2 Changed Specification Items in 4.1.2](#page-466-4) . . . . . . . . . . . . . 467 [B.2.3 Deleted Specification Items in 4.1.2](#page-466-5) . . . . . . . . . . . . . . 467 [B.3 Change History of this document according to AUTOSAR Release R4.1.34](#page-467-0)68 [B.3.1 Added Specification Items in 4.1.3](#page-467-1) . . . . . . . . . . . . . . . 468 [B.3.2 Changed Specification Items in 4.1.3](#page-467-2) . . . . . . . . . . . . . 468 [B.3.3 Deleted Specification Items in 4.1.3](#page-467-3) . . . . . . . . . . . . . . 468 [B.4 Change History of this document according to AUTOSAR Release R4.2.14](#page-467-4)68

[B.4.1 Added Specification Items in 4.2.1](#page-467-5) . . . . . . . . . . . . . . . 468 [B.4.2 Changed Specification Items in 4.2.1](#page-468-0) . . . . . . . . . . . . . 469 [B.4.3 Deleted Specification Items in 4.2.1](#page-468-1) . . . . . . . . . . . . . . 469 [B.5 Change History of this document according to AUTOSAR Release R4.2.24](#page-468-2)69 [B.5.1 Added Specification Items in 4.2.2](#page-468-3) . . . . . . . . . . . . . . . 469 [B.5.2 Changed Specification Items in 4.2.2](#page-469-0) . . . . . . . . . . . . . 470 [B.5.3 Deleted Specification Items in 4.2.2](#page-469-1) . . . . . . . . . . . . . . 470 [B.6 Change History of this document according to AUTOSAR Release R4.3.04](#page-469-2)70 [B.6.1 Added Specification Items in 4.3.0](#page-469-3) . . . . . . . . . . . . . . . 470 [B.6.2 Changed Specification Items in 4.3.0](#page-469-4) . . . . . . . . . . . . . 470 [B.6.3 Deleted Specification Items in 4.3.0](#page-470-0) . . . . . . . . . . . . . . 471 [B.7 Change History of this document according to AUTOSAR Release R4.3.14](#page-470-1)71 [B.7.1 Added Specification Items in 4.3.1](#page-470-2) . . . . . . . . . . . . . . . 471 [B.7.2 Changed Specification Items in 4.3.1](#page-470-3) . . . . . . . . . . . . . 471 [B.7.3 Deleted Specification Items in 4.3.1](#page-470-4) . . . . . . . . . . . . . . 471 [B.8 Change History of this document according to AUTOSAR Release R4.4.04](#page-470-5)71 [B.8.1 Added Specification Items in 4.4.0](#page-470-6) . . . . . . . . . . . . . . . 471 [B.8.2 Changed Specification Items in 4.4.0](#page-470-7) . . . . . . . . . . . . . 471 [B.8.3 Deleted Specification Items in 4.4.0](#page-474-0) . . . . . . . . . . . . . . 475

[B.9 Change History of this document according to AUTOSAR Release](#page-474-1)

[B.10 Change History of this document according to AUTOSAR Release](#page-476-1)

[B.11 Change History of this document according to AUTOSAR Release](#page-476-5)

[B.12 Change History of this document according to AUTOSAR Release](#page-477-2)

[B.13 Change History of this document according to AUTOSAR Release](#page-477-6)

18 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[R19-11](#page-474-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 475 [B.9.1 Added Specification Items in 19-11](#page-474-2) . . . . . . . . . . . . . . 475 [B.9.2 Changed Specification Items in 19-11](#page-474-3) . . . . . . . . . . . . . 475 [B.9.3 Deleted Specification Items in 19-11](#page-476-0) . . . . . . . . . . . . . . 477

[R20-11](#page-476-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 477 [B.10.1 Added Specification Items in R20-11](#page-476-2) . . . . . . . . . . . . . . 477 [B.10.2 Changed Specification Items in R20-11](#page-476-3) . . . . . . . . . . . . 477 [B.10.3 Deleted Specification Items in R20-11](#page-476-4) . . . . . . . . . . . . . 477

[R21-11](#page-476-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 477 [B.11.1 Added Specification Items in R21-11](#page-476-6) . . . . . . . . . . . . . . 477 [B.11.2 Changed Specification Items in R21-11](#page-477-0) . . . . . . . . . . . . 478 [B.11.3 Deleted Specification Items in R21-11](#page-477-1) . . . . . . . . . . . . . 478

[R22-11](#page-477-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 478 [B.12.1 Added Specification Items in R22-11](#page-477-3) . . . . . . . . . . . . . . 478 [B.12.2 Changed Specification Items in R22-11](#page-477-4) . . . . . . . . . . . . 478 [B.12.3 Deleted Specification Items in R22-11](#page-477-5) . . . . . . . . . . . . . 478

[R23-11](#page-477-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 478 [B.13.1 Added Specification Items in R23-11](#page-477-7) . . . . . . . . . . . . . . 478 [B.13.2 Changed Specification Items in R23-11](#page-478-0) . . . . . . . . . . . . 479 [B.13.3 Deleted Specification Items in R23-11](#page-478-1) . . . . . . . . . . . . . 479

**References**

<span id="page-18-2"></span>[3] Glossary

<span id="page-18-0"></span>[1] Requirements on Methodology for Classic and Adaptive Platform

AUTOSAR\_FO\_RS\_Methodology

AUTOSAR\_FO\_TR\_Glossary

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_CP\_TR\_FrancaIntegration

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-18-9"></span>[10] General Specification of Transformers

<span id="page-18-11"></span>[12] Specification of ECU Configuration

<span id="page-18-12"></span>[13] Specification of Memory Mapping

<span id="page-18-14"></span>[15] Diagnostic Extract Template

<span id="page-18-15"></span>[16] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<https://www.iso.org>

<span id="page-18-8"></span>[9] General Specification of Basic Software Modules

AUTOSAR\_CP\_ASWS\_TransformerGeneral

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

<span id="page-18-10"></span>[11] Basic Software Module Description Template

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR\_CP\_TPS\_DiagnosticExtractTemplate

<span id="page-18-16"></span>[17] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

19 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-18-13"></span>[14] Specification of Module E2E Transformer AUTOSAR\_CP\_SWS\_E2ETransformer

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-18-3"></span>[4] Software Process Engineering Meta-Model Specification

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-18-4"></span>[5] Integration of Franca IDL Software Component Descriptions

<span id="page-18-1"></span>[2] Standardization Template

<span id="page-18-5"></span>[6] Virtual Functional Bus

<span id="page-18-7"></span>[8] System Template

AUTOSAR\_CP\_EXP\_VFB

<span id="page-18-6"></span>[7] Software Component Template

<span id="page-19-0"></span>[18] Generic Structure Template

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_ECUResourceTemplate

20 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-19-1"></span>[19] Specification of ECU Resource Template

AUTOSAR requires a common technical approach for some steps of system development. This approach is called the AUTOSAR methodology. This document defines and describes this AUTOSAR methodology. It covers all major steps of the development of a system with AUTOSAR: from the definition of the Virtual Functional

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. ECU. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g.

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[2,](#page-18-1) FO

<span id="page-20-5"></span>**[TR\_METH\_01003] Scope of the AUTOSAR methodology** dThe AUTOSAR methodology is not a complete process description, but rather aggregates the various elements of AUTOSAR and shows how they are brought together to develop a complete system.c

<span id="page-20-6"></span>**[TR\_METH\_01004] Support for various stakeholders by the AUTOSAR methodology** dThe structure of the methodology was designed to help cover the needs of

• Organizations: Methodology is modeled in a modular format to allow organizations to tailor it and combine the Methodology within their own internal processes,

• Engineers: Methodology is scoped to allow engineers of various roles quickly find

21 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

while identifying points where they interact with other organizations.

AUTOSAR information that is relevant to their specific needs.

<span id="page-20-4"></span><sup>1</sup>Sample aggregations are provided as Use Cases in chapter [2.](#page-38-0)

The requirements for the methodology are defined in the document [\[1\]](#page-18-0).

<span id="page-20-0"></span>**1 Introduction**

Bus to the generation of an ECU executable.

<span id="page-20-2"></span>**1.2 Document Conventions**

TPS Standardization Template]).

various AUTOSAR stakeholders:

[1](#page-20-4)

<span id="page-20-1"></span>**1.1 Objective**

lowing.

ECUs.

<span id="page-20-3"></span>**1.3 Scope**

*[\(RS\\_METH\\_00006\)](#page-35-1)*

• Tool Vendors: Methodology provides a common language to share among all AUTOSAR members and a common expectation of what capabilities tools should

<span id="page-21-5"></span>**[TR\_METH\_01005] Restrictions of AUTOSAR methodology** dFurthermore, the methodology does not prescribe a precise order in which activities should be carried out. The methodology is a mere work-product flow: it defines the dependencies of activities on work-products. This means that when the information specified in the methodology is available, an activity can be carried out to produce the output work-

This restriction implies that the AUTOSAR methodology does not define an overall time-line and does not define how and when iterations are carried out. For example during system and design, the same activity (namely configuring the system) will be carried out repeatedly with various levels of precision. There will be a first "rough" configuration and a final "precise" configuration which might depend on the feedback from the actual configuration or even implementation of ECUs. How and when such

refinement steps are to be carried out is NOT defined in the methodology.c*()* [2](#page-21-2)

The main list of terms and abbreviations are defined in [\[3,](#page-18-2) FO TR Glossary].

methodology is structured into several domains of development:

[3](#page-21-3)

<span id="page-21-2"></span><sup>2</sup>The set of defined activities is described in chapter [3.](#page-171-0)

<span id="page-21-4"></span>**[TR\_METH\_01000] Domains of the AUTOSAR methodology** dThe AUTOSAR

These domains are depicted in the methodology overview workflow.c*[\(RS\\_METH\\_-](#page-35-2)*

22 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

support.

products.

c*[\(RS\\_METH\\_00018,](#page-35-2) [RS\\_METH\\_00056\)](#page-35-3)*

<span id="page-21-0"></span>**1.4 Terms and Abbreviations**

• Virtual Functional Bus

• Software Component

• Basic Software

*[00018,](#page-35-2) [RS\\_METH\\_00032\)](#page-35-4)*

<span id="page-21-1"></span>**1.5 Overview**

• System

• ECU

<span id="page-21-3"></span><sup>3</sup>See Figure [2.9](#page-45-0)

<span id="page-22-10"></span>**[TR\_METH\_01001] AUTOSAR methodology assets** dFor each domain relevant Work Product, Task, Role, and Tool elements are defined (). In addition, there are ele-

<span id="page-22-7"></span>**[TR\_METH\_01002] AUTOSAR methodology use cases** dUse cases show how these standard reusable elements are applied to support real-world development. The Overall View provides an end to end view on the typical use cases of all domains.c*[\(RS\\_-](#page-35-2)*

<span id="page-22-8"></span>**[TR\_METH\_01006] General AUTOSAR methodology concepts** dThe AUTOSAR methodology defines activities[6](#page-22-4) performed by roles that create work products as general reusable method patterns. The reusable method pattern elements are described in the methodology library elements chapter. The methodology also describes sample process patterns of typical use cases considered for the creation of AUTOSAR work products. The patterns use process elements that are described in the use case

The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification [\[4\]](#page-18-3). The symbols are taken from the Enterprise Architect

<span id="page-22-9"></span>**[TR\_METH\_01007] Methodology Library** dThe Methodology Library defines the Methodology Library Elements of every method pattern such as Roles,

<span id="page-22-11"></span>**[TR\_METH\_01008] Methodology Library Element** dA Methodology Library Element contains a description of the element to define its purpose in the methodology and thus provides the basic contents of the AUTOSAR methodology. The Methodology Library Elements are used for the description of the related development processes. These Methodology Library Elements can been seen as a

<span id="page-22-12"></span>**[TR\_METH\_01009] Relation of Methodology Library and Methodology Library Element to the SPEM meta model** dThe Methodology Library and

<sup>6</sup>The RS\_Methodology document uses the term "Activity" when addressing process elements in general. In this document the atomic process elements are called "Tasks", whereas an "Activity" is used to

<span id="page-22-5"></span><sup>7</sup>See chapter [1.6.1](#page-22-1) for the methodology library elements and chapter [1.6.2](#page-31-0) for the use case elements

23 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[7](#page-22-5)

[8](#page-22-6)

[5](#page-22-3)

ments that are common for all domains.c*()* [4](#page-22-2)

*[METH\\_00018,](#page-35-2) [RS\\_METH\\_00056\)](#page-35-3)*

<span id="page-22-0"></span>**1.6 Methodology Concepts**

modeling tool.c*[\(RS\\_METH\\_00018,](#page-35-2) [RS\\_METH\\_00056\)](#page-35-3)*

<span id="page-22-2"></span><sup>4</sup>see chapter [3](#page-171-0) and chapter [3.1](#page-171-1) for the relevant elements.

organize tasks and to define processes.

<span id="page-22-4"></span><span id="page-22-3"></span><sup>5</sup>See chapter [2](#page-38-0) for the use cases and chapter [2.1](#page-38-1) for the overall view.

Tasks, and Work Product Definitions.c*[\(RS\\_METH\\_00018\)](#page-35-2)*

<span id="page-22-1"></span>**1.6.1 Methodology Library Elements**

elements chapter.

standard.c*()*

<span id="page-22-6"></span><sup>8</sup>See chapter [3](#page-171-0)

the Methodology Library Elements correspond to the Method Content and

<span id="page-23-3"></span>**[TR\_METH\_01010] Overview of Methodology Library Elements** dMethodol-

[10](#page-23-1) The element symbols are shown in Figure [1.1.](#page-23-2)

Deliverable Guidance

Work Products

<span id="page-23-2"></span>WorkProduct1

Task1

RoleDefinition Tool1

**Figure 1.1: Symbols of AUTOSAR Methodology Library Element**

<span id="page-23-4"></span>**[TR\_METH\_01028] Usage of tables** dBeside the graphical visualization of the different SPEM diagrams, tables are used to specify and describe the model elements in detail.c

<span id="page-23-5"></span>**[TR\_METH\_01113] Usage of hyperlinks** dBeside the conventional references to chapters, figures and sections the AUTOSAR methodology document utilizes hyperlinks to the used SPEM elements. These hyperlinks are used across the text and within the tables. Using the hyperlinks the reader can quickly navigate to the related

<span id="page-23-0"></span><sup>9</sup>The Guidance is currently not used in the AUTOSAR Methodology. It may be used in future

<span id="page-23-1"></span><sup>10</sup>see chapter [1.6.1.1](#page-24-0) for Task Definition, chapter [1.6.1.2](#page-25-0) for Work Product Definition, chapter [1.6.1.3](#page-28-0) for Role Definition, chapter [1.6.1.4](#page-29-0) for Tool Definition and chapter [1.6.1.5](#page-30-0)

24 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

elements such as Tasks, Activity, Roles, Work Products and Tools.c*()*

Method Content Elements in the SPEM meta model [\[4\]](#page-18-3).c*()*

ogy Library Elements comprise:

• Work Product Definition

• Task Definition

• Role Definition

• Tool Definition

• Guidance [9](#page-23-0)

c*[\(RS\\_METH\\_00042\)](#page-35-5)*

*()*

AUTOSAR releases.

for Guidance

AUTOSAR CP R23-11

s

Tool1

+Work Product produced by the Task

«used tool»

«output»

0..\*

+Tool used for the Task

<span id="page-24-4"></span>**[TR\_METH\_01011] [Task Definition](#page-25-1)** dAccording to the SPEM meta model, a Task Definition is an assignable unit of work that is being performed by specific Roles. The duration of a task is generally a few hours to a few days. Tasks usually generate one or more work products. Each Task is associated to input and output Work Products. Inputs are differentiated in *mandatory* and *optional* inputs. A Task is used as

<span id="page-24-3"></span>**[TR\_METH\_01012] Task semantics** dA Task has a clear purpose in which the performing roles achieve a well defined goal. It provides complete step-by-step explanations of doing all the work that needs to be done to achieve this goal. This description is completely independent of when in a process lifecycle the work would actually be done. It does not describe when what work is being done, but describes all the work

<span id="page-24-2"></span>**[TR\_METH\_01013]Task usage** dWhen a Task will be used in a development process, it provides the information which pieces of the Task will actually be performed at any particular point in time. This assumes that the Task will be performed in the process over and over again, but each time with a slightly different emphasis on different steps

For the AUTOSAR Methodology, a Task is a reusable element that is used across multiple methodology use cases. A Task is associated to at least one performing Role and may have several additional performers. Tasks use Tools to achieve their outputs. Optional performers and optional input and outputs to the task are described

An overview of the Task as it is used in this document is given in Figure [1.2.](#page-24-1)

Task Definition

WorkProduct1 WorkProduct2 WorkProduct3

<span id="page-24-1"></span>**Figure 1.2: Task Definition Overview**

25 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

+Work Product produced and consumed by the Task

«inoutput»

0..\*

<span id="page-24-0"></span>**1.6.1.1 Task Definition**

one element among others to define a Process.c*()*

by the relationship's multiplicity.c*[\(RS\\_METH\\_00042\)](#page-35-5)*

«input»

that gets done.c*[\(RS\\_METH\\_00056\)](#page-35-3)*

or aspects of the task description [\[4\]](#page-18-3).

RoleDefinition

«performs»

+Work Product consumed by the Task

0..\*

+Role that performs the Task

0..1 or 1 Description of the specific role needed

Explanation on why this Element is needed.

Explanation on why this Element is needed.

Explanation on why this Element is needed.

0..1 or 0..\*

0..1 or 0..\*

0..1 or 0..\*

**Table 1.1: Task Definition**

<span id="page-25-3"></span>**[TR\_METH\_01014] Work Product Definition** dAccording to the SPEM meta model, a Work Product Definition is used, modified, and produced by Tasks (i.e. a task input and output). Work Products are in most cases tangible work products consumed, produced, or modified by Tasks. They may serve as a basis for defining reusable assets. A Work Product can be related to other work products by a kind of nesting relationship, but work products shall not have circular references with other

<span id="page-25-4"></span>**[TR\_METH\_01015] Relationship between Roles and Work Products** dRoles use Work Products to perform Tasks and produce Work Products in the course of performing the Tasks. Work Products are in the responsibility of the associated Roles, thereby also defining a set of skills the performing Role should have. Even though one Role might own a specific type of Work Product, other Roles can still

<span id="page-25-5"></span>• **[TR\_METH\_01017] [Artifact Definition](#page-27-0)** dArtifact: A tangible Work Product that is consumed, produced, or modified by one or more Tasks. Artifacts may be composed of other Artifacts and may serve as a basis for

<span id="page-25-2"></span>**[TR\_METH\_01018] Kinds of Artifacts** dFor the AUTOSAR Methodology, typ-

26 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

use the Work Product for their work, and update them [\[4\]](#page-18-3).c*()*

A Work Product can be of type Artifact or Deliverable:

defining reusable assets [\[4\]](#page-18-3).c*()*

ical kinds of artifacts are:

**–** [AUTOSAR XML](#page-171-3)

**–** [Source Code](#page-171-4)

Used Tool Tool used for that Task 0..1 or 1 Explanation on why this Tool is needed.

<span id="page-25-1"></span>*Task Definition* **Task Name**

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Extended By* on demand: Extended By Task(s) *Extends* on demand: extended Task(s)

Performed by what Role performs the Task

Consumes what is consumed by the Task

Produces what is produced by the Task

In/out what is produced and

<span id="page-25-0"></span>**1.6.1.2 Work Product Definition**

work products.c*()*

*Description* some description as more detailed explanation

*Relation Type Related Element Mult. Note*

consumed by the Task

**–** [Object Code](#page-171-5)

**–** [Executable](#page-172-0)

c*[\(RS\\_METH\\_00015\)](#page-35-6)*

[11](#page-26-0)

**–** A dedicated life cycle has to be cared for

**–** Change in physical representation or format

**–** Different exchange requirements need to be fulfilled

**–** Separation of standardized from non-standardized parts

**–** Separate versioning is needed

**–** Change in responsible roles

**–** Change in multiplicities

stakeholder.c*[\(RS\\_METH\\_00018\)](#page-35-2)*

<span id="page-26-0"></span><sup>11</sup>For more details see chapter [3.1.1.](#page-171-2)

c*[\(RS\\_METH\\_00016\)](#page-35-7)*

<span id="page-26-1"></span>**[TR\_METH\_01019] Properties of Artifacts** dAt a high level, an artifact is represented as a single conceptual file. As a rule of thumb, the AUTOSAR Method-

ology will distinguish artifacts that have most of the following properties:

**–** One of the products may be a separate deliverable to another party

methodology can thus focus on the main elements of the meta-model.c*()*

<span id="page-26-2"></span>• **[TR\_METH\_01021] [Deliverable Definition](#page-28-1)** dDeliverable: Used to predefine typical or recommended content in the form of Work Products that would be packaged for delivery. Deliverables are used to represent an output from a process that has value, material or otherwise, to a client, customer, or other

<span id="page-26-3"></span>**[TR\_METH\_01022] Aggregation of Work Products** dA Deliverable is a Work Product that aggregates other Work Products. The Method Content maintains pre-configured potential Deliverables [\[4\]](#page-18-3). For the AUTOSAR Methodology, the aggregation relationship is used to indicate which Work Prod-

27 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ucts are contained in a deliverable.c*[\(RS\\_METH\\_00018\)](#page-35-2)*

<span id="page-26-4"></span>**[TR\_METH\_01020] Relationship between Artifacts and meta-model elements** dTo express a relationship between artifacts of the methodology model and any AUTOSAR meta-model element, a relationship with the stereotype «atpUseMetaModelElement» is used to express this "dependency". For AUTOSAR meta-model elements that are not directly related to methodology elements, there is usually an indirect relationship via a related meta-model element. The

**–** [Text](#page-172-1)

Work Product Kind

Deliverable Definition

Task1 Task2

**Figure 1.3: Work Product Definition Overview**

**Table 1.2: Category Definition**

0..1 or 0..\*

5

28 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

+task providing and consuming the deliverable

Description of the Aggregation.

0..1 or 1 Description of the context of the Aggregation.

0..1 or 1 Description of the context of the Work Product production and consumption.

0..1 or 1 Description of the context of the Work Product production and consumption.

+task providing the deliverable

«output»

«input»

+task consuming the deliverable

+aggregates artifacts and/or deliverables

+to which Deliverable is it aggregated

«aggregation»

«inoutput»

0..\*

Artifact Definition

«inoutput»

**Category / Work Product Kind Name**

PackageableElement ARPackage::ARElement

«AtpUseMetaModelElement»

+task providing the artifact

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Kind* Work Product Kind, e.g. ARXML

Aggregates What Work Products

Aggregated by To which Work Product

Consumed by Which task is consuming

In/out Which task is producing

Product

<span id="page-27-0"></span>*Artifact* **Artifact Name**

*Description* some description as more detailed explanation

*Description* some description as more detailed explanation

*Relation Type Related Element Mult. Note*

(Artifacts) are aggregated

and consuming the Work

*Extended By* on demand: Extended By Work Product(s) *Extends* on demand: extended Work Product(s)

> (Deliverable) is it aggregated

the Work Product

+task providing and consuming the artifact

«input» «output»

+related Metamodel element

+task consuming the artifact

*Category (Work Product Kind)*

0..1 or 1 Description of the context of the Work Product

Description of the Aggregation.

0..1 or 1 Description of the context of the Aggregation.

0..1 or 1 Description of the context of the Work Product production and consumption.

0..1 or 1 Description of the context of the Work Product production and consumption.

0..1 or 1 Description of the context of the Work Product

0..1 or 1 Meta Model Class that implements or contributes to the implementation of the Work Product

production.

0..1 or 1 Meta Model Class that implements or contributes to the implementation of the Work Product

production.

4

**Table 1.3: Artifact Definition**

0..1 or 0..\*

**Table 1.4: Deliverable Definition**

<span id="page-28-3"></span>**[TR\_METH\_01023] [Role Definition](#page-29-1)** dAccording to the SPEM meta model, [Role](#page-29-1) [Definition](#page-29-1)s define responsibilities of an individual or a set of individuals and thereby define a set of related skills, competencies, and qualifications needed to perform a Task. A Role can be filled by one person or multiple people, one person may fill

<span id="page-28-2"></span>**[TR\_METH\_01024] Role assignment** dRoles are not individuals or resources. Individual members of the development organization will wear different hats, or perform different Roles. The mapping from individual to Role, usually performed by the project manager when planning and staffing a project, allows different individuals to act as sev-

In the AUTOSAR Methodology, a Role also assigns the responsibility of a Task and defines *optional* performers. Performers that are responsible for e.g. a Task have

29 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

eral different Roles, and for a Role to be taken by several individuals [\[4\]](#page-18-3).

*Artifact* **Artifact Name**

<span id="page-28-1"></span>*Deliverable* **Deliverable Name**

Aggregates What Work Products

Aggregated by To which Work Product

Consumed by Which task is consuming

In/out Which task is producing

Product

Work Product

MetamodelElement Relationship

several Roles. Each Role performs Tasks.c*()*

Produced by Which task is producing the

Use meta model element

Use meta model element

<span id="page-28-0"></span>**1.6.1.3 Role Definition**

Produced by Which task is producing the

Work Product

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Kind* Work Product Kind, e.g. ARXML

MetamodelElement Relationship

*Description* some description as more detailed explanation

*Relation Type Related Element Mult. Note*

(Artifacts) are aggregated

and consuming the Work

*Extended By* on demand: Extended By Work Product(s) *Extends* on demand: extended Work Product(s)

> (Deliverable) is it aggregated

the Work Product

«performs»

0..1 or 1 Description of the activities of role in task

a multiplicity of 1 for the relationship to the Task, optional performers have optional multiplicity assigned. Role Definitions are usually generic and still provide sufficient level of detail for managers to organize a team. Examples of Roles are "System

Role Definition RoleDefinition2

0..\*

+ optional performer

+supports

«performs»

Task1 Task2

**Figure 1.4: Role Definition Overview**

**Table 1.5: Role Definition**

<span id="page-29-2"></span>**[TR\_METH\_01025] [Tool Definition](#page-30-1)** dAccording to the SPEM meta model, [Tool](#page-30-1) [Definition](#page-30-1)s can be used to specify a tool's participation in a Task. A Tool Definition describes the capabilities of a CASE tool, general purpose tool, or any other automation unit that supports the associated Roles in performing the work defined by a Task. A Tool can identify a resource as *useful*, *recommended*, or *necessary* for a task's completion. A Tool can also be used to manage one or more Work Products

The AUTOSAR Methodology uses the Tool Definition to describe AUTOSAR specific (e.g. Software Component Contract Generator) and other general Tools (e.g. Compilers). The relationship of a Tool to a Task shows which Tools a Role will

30 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

need to perform the Task.c*[\(RS\\_METH\\_00066,](#page-35-8) [RS\\_METH\\_00042\)](#page-35-5)*

Engineer", "Safety Engineer", or "Software Developer".c*[\(RS\\_METH\\_00056\)](#page-35-3)*

+responsible for

«performs»

*Package* Location in the MetaModel package *Brief Description* some description as summary

Performs In which task the performer is acting

*Description* some description as more detailed explanation *Relation Type Related Element Mult. Note*

<span id="page-29-1"></span>*Role* **Role Name**

<span id="page-29-0"></span>**1.6.1.4 Tool Definition**

[\[4\]](#page-18-3).

1

Tool Definition

Task1

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Description* some description as more detailed explanation

*Relation Type Related Element Mult. Note*

specific structure and type of content is assumed [\[4\]](#page-18-3).c*()*

pages, change histories, disclaimers etc.

used in the same way as the Tool element.

<span id="page-30-3"></span>**[TR\_METH\_01027] Guidance kinds** dA Guidance can be a

<span id="page-30-1"></span>*Tool* **Tool Name**

<span id="page-30-0"></span>**1.6.1.5 Guidance**

pers.

within the AUTOSAR Methodology.c*()*

*Kind* Tool Kind (e.g. Editor)

+supported by tool

«used tool»

**Figure 1.5: Tool Definition Overview**

Used Task where the tool is used 0..1 or 1 Description of the activites supported by the tool in this

**Table 1.6: Tool Definition**

<span id="page-30-2"></span>**[TR\_METH\_01026] Guidance definition** dAccording to the SPEM meta model, a Guidance provides additional information related to e.g. Roles, Work Products, and Tasks. A Guidance is classified to indicate a specific type for which perhaps a

• Supporting Material: Supporting Material is a catch-all for other types of guidance not specifically defined elsewhere. It can be related to all kinds of Content Elements, i.e., including other guidance elements. The AUTOSAR Methodology uses the Supporting Material Guidance type to define title

• Tool Mentor: A Tool Mentor shows how to use a specific Tool to accomplish some piece of work either in the context of or independent from a Task or Activity. In the context of the AUTOSAR Methodology, a Tool Mentor is

• White Paper: White Papers are concept guidances that have been externally reviewed or published and can be read and understood in isolation from other Method Content. AUTOSAR documents are examples of White Pa-

Other Guidances such as Checklists, Concepts, Estimates, Guidelines, Practices, Reports, Reusable Assets, Roadmaps, or Templates as defined in [\[4\]](#page-18-3) are not used

31 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

task

WorkProduct

Guidance (Supporting Material, Tool Mentor, White Paper)

«refersTo»

Task1

<span id="page-31-0"></span>**1.6.2 Use Case Specifications**

scribing the use cases.

RoleDefinition

«refersTo»

**Figure 1.6: Guidance Overview**

This section explains how the use cases in chapter [2](#page-38-0) are specified. The first two subsections introduce the main constituents of the use cases. Afterwards, it is explained how these elements together with the Methodology Library elements are used for de-

<span id="page-31-3"></span>**[TR\_METH\_01031] Adaptability of the AUTOSAR methodology** dThe main focus of this section is merely to provide a use case process flow that can be supported by an AUTOSAR tool chain rather than to define a complete process description. One reason for doing this is that the AUTOSAR methodology should be adaptable to development

<span id="page-31-4"></span>**[TR\_METH\_01032] Use case elements** dThis section describes the main elements to build a use case, which are given by the Capability Pattern and the Activity. Roles, Work Products, Deliverables and Tasks are used directly to describe the details of an Activity. The SPEM meta model additionally defines the Role Use , the Work Product Use and the Task Use elements, which are not used in the AUTOSAR methodology. Whereas these are important elements when applying SPEM in an organization, the AUTOSAR methodology does not necessarily need these ele-

ments since no instantiation of the Enterprise Architect model is intended.c*()* [12](#page-31-1)

**Figure 1.7: Symbols of AUTOSAR Use Case Elements**

32 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Activity

«refersTo»

processes of different organizations.c*[\(RS\\_METH\\_00056\)](#page-35-3)*

<span id="page-31-2"></span>CapabilityPattern

<span id="page-31-1"></span><sup>12</sup>The element symbols are shown in Figure [1.7.](#page-31-2)

<span id="page-32-9"></span>**[TR\_METH\_01033] Definition of Activities** dIn the SPEM meta model, an Activity is the main building block to define a process. An Activity is usually a defined

<span id="page-32-8"></span>**[TR\_METH\_01034] Composition of Activities** dActivities can include other Activities and thereby often decompose a flow of work and show which Activity precedes other Activities [\[4\]](#page-18-3). At the lowest level, Activities are collections of work breakdown elements which in AUTOSAR methodology are Tasks, Roles, and

<span id="page-32-7"></span>**[TR\_METH\_01035] Definition of Processes** dA Process is a special Activity in the SPEM meta model that describes a typical structure of development projects or parts of them. A Process focuses on the lifecycle and the sequencing of work in breakdown structures. Processes contain sequences of Task and Activities and thereby express a lifecycle of the product under development. Processes also define how to get from one milestone to the next by defining sequences of work, operations,

The methodology library elements (cf. Section [1.6.1\)](#page-22-1) are referenced in order to de-

<span id="page-32-5"></span>**[TR\_METH\_01029] [Capability Pattern](#page-33-0) definition** dA Capability Pattern[13](#page-32-3) is a process pattern that contains a reusable set of activities.c*[\(RS\\_METH\\_00018\)](#page-35-2)*

<span id="page-32-6"></span>**[TR\_METH\_01030] Composition of [Capability Pattern](#page-33-0)s** dCapability Patterns can be assembled to larger Capability Patterns that describe development processes or parts of a development process including typical use cases.c*[\(RS\\_-](#page-35-2)*

For the AUTOSAR Methodology, the main Use Cases are described with 3 types of

<span id="page-32-10"></span>**[TR\_METH\_01036] Description of overall Use Cases** dIn the first diagram, one [Capability Pattern](#page-33-0) describes the overall Use Case, composing a set of Activities and their main outputs (Deliverables). In these diagrams, the predecessor relationship can be used in order to define a sequence of the Activities. However, the predecessor relationship can be skipped and Deliverables can be extended by

33 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-32-3"></span><sup>13</sup>In Enterprise Architect a SPEM "Capability Pattern" is called "Process Pattern".

scribe together with activities the so-called Capability Patterns.

task or work to be done that is commonly executed in one sequence.c*()*

<span id="page-32-0"></span>**1.6.2.1 Activity**

Work Products.c*[\(RS\\_METH\\_00066\)](#page-35-8)*

or events [\[4\]](#page-18-3).c*[\(RS\\_METH\\_00056\)](#page-35-3)*

*[METH\\_00018,](#page-35-2) [RS\\_METH\\_00056\)](#page-35-3)*

<span id="page-32-2"></span>**1.6.2.3 Description of Use Cases**

other Deliverables.c*()* [14](#page-32-4)

<span id="page-32-4"></span><sup>14</sup>See Figure [1.8](#page-33-1)

diagrams.

<span id="page-32-1"></span>**1.6.2.2 Capability Pattern**

CapabilityPattern

«nesting»

Activity2

Deliverable3

Why this Capability Pattern needs to consume this

Why this Capability Pattern is producing this Deliverable

«extends»

Deliverable2

<span id="page-33-1"></span>«inoutput»

0..1 or 1 Context explanation

Deliverable

+what is provided and consumed by the activity

+what is provided by the activity

«output»

**Figure 1.8: Activity Overview**

0..1 or 0..\*

0..1 or 0..\*

**Table 1.7: Capability Pattern**

<span id="page-33-2"></span>**[TR\_METH\_01037] Precise description of Use Cases** dThe second type of diagram are Activities and Task Definition diagrams which precise the main Tasks and Work Products used for the Use Cases but are not as detailed as in the Methodology Library. The task usage in these diagrams can be expressed by the

34 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The diagram is followed by its corresponding table as detailed hereunder:

«nesting»

+belongs to capability pattern

Deliverable

<span id="page-33-0"></span>*Process Pattern* **Capability Pattern Name**

Aggregates Activity nested to the

Consumes Deliverable consumed by

Produces Deliverable produced by the

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Description* some description as more detailed explanation *Relation Type Related Element Mult. Note*

> Capability Pattern or to another Activity

the Capability Pattern

Capability Pattern

+what is consumed by the activity

«input»

Activity Definition

WorkProduct2

«extends»

WorkProduct

«input» 1

Explanation on why this Element is needed.

Explanation on why this Element is needed.

Explanation on why this Element is needed.

«output» <sup>1</sup>

role and in the note of the aggregation. This information will be also visible in the generated table. The Work Products consumed or produced in the use cases will be not

Task2

+uses Task

+uses Task

The diagram is followed by its corresponding table as detailed hereunder:

Aggregates Nested task definition 0..1 or 1 Task usage description if needed

0..1 or 0..\*

0..1 or 0..\*

0..1 or 0..\*

**Table 1.8: Activity Definition**

<span id="page-34-4"></span>**[TR\_METH\_01038] Detailed description of the work flow** dThe third type of diagram contains the Tasks and Work Products used by an Activity in order to show the detailed work flow but not the structure of [Activity Definition](#page-34-1)s. The table

35 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Predecessor Predecessor of the activity 0..1 or 1 Explanation on why the Predecessor is needed.

«nesting»

«nesting»

<span id="page-34-3"></span>Task1

**Figure 1.9: Activity and Tasks Overview**

integrated in the table for readability.c*()* [15](#page-34-0)

Activity Definition

<span id="page-34-1"></span>*Activity* **Activity Name**

*Package* Location in the MetaModel package *Brief Description* some description as summary

*Extended By* on demand: Extended By Activity(s) *Extends* on demand: extended Activity(s)

Consumes What is consumed by the Activity

In/out What is produced and

Produces What is produced by the activity

<span id="page-34-0"></span><sup>15</sup>See Figure [1.9](#page-34-3)

*Description* some description as more detailed explanation

*Relation Type Related Element Mult. Note*

consumed by the activity

generation is not done for this type of diagram.c*()* [16](#page-34-2)

<span id="page-34-2"></span><sup>16</sup>Seen chapter [1.6.1.1,](#page-24-0) as example see Figure [2.16.](#page-59-0)

[\[TR\\_METH\\_01003\]](#page-20-5) [\[TR\\_METH\\_01039\]](#page-38-5) [\[TR\\_METH\\_01044\]](#page-39-1) [\[TR\\_METH\\_01045\]](#page-39-2) [\[TR\\_METH\\_01046\]](#page-40-0) [\[TR\\_METH\\_01047\]](#page-40-1) [\[TR\\_METH\\_01048\]](#page-40-2) [\[TR\\_METH\\_01049\]](#page-40-3) [\[TR\\_METH\\_01061\]](#page-61-4) [\[TR\\_METH\\_01085\]](#page-89-3) [\[TR\\_METH\\_01087\]](#page-93-4) [\[TR\\_METH\\_01092\]](#page-103-4) [\[TR\\_METH\\_01093\]](#page-108-2) [\[TR\\_METH\\_01109\]](#page-41-0) [\[TR\\_METH\\_01110\]](#page-41-1) [\[TR\\_METH\\_01111\]](#page-42-0) [\[TR\\_METH\\_01112\]](#page-42-1) [\[TR\\_METH\\_01114\]](#page-93-5) [\[TR\\_METH\\_01134\]](#page-144-1) [\[TR\\_METH\\_01135\]](#page-144-2) [\[TR\\_METH\\_03002\]](#page-162-1) [\[TR\\_METH\\_03003\]](#page-163-1)

[\[TR\\_METH\\_01019\]](#page-26-1) [\[TR\\_METH\\_01128\]](#page-47-0)

[\[TR\\_METH\\_01004\]](#page-20-6) [\[TR\\_METH\\_01006\]](#page-22-8) [\[TR\\_METH\\_01007\]](#page-22-9) [\[TR\\_METH\\_01021\]](#page-26-2) [\[TR\\_METH\\_01022\]](#page-26-3) [\[TR\\_METH\\_01029\]](#page-32-5) [\[TR\\_METH\\_01030\]](#page-32-6) [\[TR\\_METH\\_01084\]](#page-87-3)

[\[TR\\_METH\\_01071\]](#page-71-3) [\[TR\\_METH\\_01089\]](#page-99-2)

[\[TR\\_METH\\_01000\]](#page-21-4) [\[TR\\_METH\\_01040\]](#page-38-6)

[\[TR\\_METH\\_01039\]](#page-38-5) [\[TR\\_METH\\_01045\]](#page-39-2) [\[TR\\_METH\\_01054\]](#page-49-3) [\[TR\\_METH\\_02000\]](#page-122-2)

[\[TR\\_METH\\_01010\]](#page-23-3) [\[TR\\_METH\\_01013\]](#page-24-2) [\[TR\\_METH\\_01025\]](#page-29-2) [\[TR\\_METH\\_01093\]](#page-108-2)

[\[TR\\_METH\\_01002\]](#page-22-7) [\[TR\\_METH\\_01004\]](#page-20-6) [\[TR\\_METH\\_01006\]](#page-22-8) [\[TR\\_METH\\_01012\]](#page-24-3) [\[TR\\_METH\\_01024\]](#page-28-2) [\[TR\\_METH\\_01030\]](#page-32-6) [\[TR\\_METH\\_01031\]](#page-31-3) [\[TR\\_METH\\_01035\]](#page-32-7)

[\[TR\\_METH\\_01086\]](#page-92-2) [\[TR\\_METH\\_01095\]](#page-111-2) [\[TR\\_METH\\_01098\]](#page-114-1) [\[TR\\_METH\\_01104\]](#page-117-1) [\[TR\\_METH\\_01108\]](#page-121-4) [\[TR\\_METH\\_01150\]](#page-121-5)

[\[TR\\_METH\\_01025\]](#page-29-2) [\[TR\\_METH\\_01034\]](#page-32-8)

[\[TR\\_METH\\_01123\]](#page-37-0) [\[TR\\_METH\\_01124\]](#page-37-1)

[\[TR\\_METH\\_00001\]](#page-154-2) [\[TR\\_METH\\_00002\]](#page-155-0) [\[TR\\_METH\\_00003\]](#page-155-1) [\[TR\\_METH\\_02011\]](#page-151-2) [\[TR\\_METH\\_02012\]](#page-151-3) [\[TR\\_METH\\_02013\]](#page-151-4) [\[TR\\_METH\\_02014\]](#page-152-1) [\[TR\\_METH\\_02020\]](#page-158-2)

[\[TR\\_METH\\_03004\]](#page-163-2)

[\[TR\\_METH\\_01018\]](#page-25-2)

[\[TR\\_METH\\_01129\]](#page-50-0)

[\[TR\\_METH\\_01110\]](#page-41-1)

[\[TR\\_METH\\_02004\]](#page-128-1)

[\[TR\\_METH\\_01071\]](#page-71-3)

[\[TR\\_METH\\_01151\]](#page-101-2)

<span id="page-35-0"></span>**1.7 Requirements Traceability**

<span id="page-35-6"></span>**[RS\_METH\_00015]** The methodology shall be

<span id="page-35-7"></span>**[RS\_METH\_00016]** The methodology shall support

<span id="page-35-12"></span>**[RS\_METH\_00020]** The methodology shall support

<span id="page-35-4"></span>**[RS\_METH\_00032]** The methodology shall support

<span id="page-35-11"></span>**[RS\_METH\_00041]** The methodology shall support

<span id="page-35-5"></span>**[RS\_METH\_00042]** The methodology shall incorporate

<span id="page-35-3"></span>**[RS\_METH\_00056]** The AUTOSAR methodology shall

model

<span id="page-35-8"></span>**[RS\_METH\_00066]** The methodology shall allow activities

<span id="page-35-9"></span>**[RS\_METH\_00069]** It shall be possible to add precise and

<span id="page-35-14"></span>**[RS\_METH\_00074]** The methodology shall specify

<span id="page-35-13"></span>**[RS\_METH\_00062]** The methodology shall support

<span id="page-35-10"></span>**[RS\_METH\_00033]** The methodology should support the VFB concept

languages

**Requirement Description Satisfied by**

build an AUTOSAR system

independent of programming

and Non-AUTOSAR ECUs

round-trip engineering

different abstraction levels

top-down and bottom-up approaches

the usage of industry standard tools

not be bound to a particular life-cycle

configuration of parameters with

human readable documentation to

5

36 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

different binding time.

that reference tools

each work product

binding times

building a system of both AUTOSAR

<span id="page-35-2"></span>**[RS\_METH\_00018]** The methodology shall be modular [\[TR\\_METH\\_01000\]](#page-21-4) [\[TR\\_METH\\_01002\]](#page-22-7)

<span id="page-35-1"></span>**[RS\_METH\_00006]** The methodology shall explain how to

document[\[1\]](#page-18-0).

This section states the response of this specification to the corresponding requirements

[\[TR\\_METH\\_00001\]](#page-154-2) [\[TR\\_METH\\_02016\]](#page-153-2)

[\[TR\\_METH\\_02016\]](#page-153-2) [\[TR\\_METH\\_02017\]](#page-153-3)

[\[TR\\_METH\\_01049\]](#page-40-3) [\[TR\\_METH\\_01076\]](#page-79-3) [\[TR\\_METH\\_01079\]](#page-78-1) [\[TR\\_METH\\_01080\]](#page-78-2) [\[TR\\_METH\\_01081\]](#page-78-3) [\[TR\\_METH\\_01082\]](#page-78-4) [\[TR\\_METH\\_01125\]](#page-77-3) [\[TR\\_METH\\_01126\]](#page-77-4) [\[TR\\_METH\\_01127\]](#page-77-5) [\[TR\\_METH\\_01130\]](#page-82-3)

[\[TR\\_METH\\_01044\]](#page-39-1) [\[TR\\_METH\\_01050\]](#page-46-3)

[\[TR\\_METH\\_01068\]](#page-71-4) [\[TR\\_METH\\_01079\]](#page-78-1) [\[TR\\_METH\\_01080\]](#page-78-2) [\[TR\\_METH\\_01081\]](#page-78-3)

[\[TR\\_METH\\_01202\]](#page-166-3) [\[TR\\_METH\\_01204\]](#page-167-1)

[\[TR\\_METH\\_01202\]](#page-166-3) [\[TR\\_METH\\_01204\]](#page-167-1)

[\[TR\\_METH\\_01044\]](#page-39-1) [\[TR\\_METH\\_01047\]](#page-40-1) [\[TR\\_METH\\_01050\]](#page-46-3) [\[TR\\_METH\\_01051\]](#page-46-4) [\[TR\\_METH\\_01052\]](#page-46-5) [\[TR\\_METH\\_01053\]](#page-47-1) [\[TR\\_METH\\_01055\]](#page-49-4) [\[TR\\_METH\\_01056\]](#page-49-5) [\[TR\\_METH\\_01057\]](#page-50-1) [\[TR\\_METH\\_01058\]](#page-50-2) [\[TR\\_METH\\_01059\]](#page-50-3) [\[TR\\_METH\\_01060\]](#page-56-5) [\[TR\\_METH\\_01061\]](#page-61-4) [\[TR\\_METH\\_01065\]](#page-67-4) [\[TR\\_METH\\_01066\]](#page-67-5) [\[TR\\_METH\\_01067\]](#page-68-0) [\[TR\\_METH\\_01068\]](#page-71-4) [\[TR\\_METH\\_01070\]](#page-71-5) [\[TR\\_METH\\_01071\]](#page-71-3) [\[TR\\_METH\\_01075\]](#page-79-4) [\[TR\\_METH\\_01076\]](#page-79-3) [\[TR\\_METH\\_01077\]](#page-79-5) [\[TR\\_METH\\_01078\]](#page-77-6) [\[TR\\_METH\\_01079\]](#page-78-1) [\[TR\\_METH\\_01080\]](#page-78-2) [\[TR\\_METH\\_01081\]](#page-78-3) [\[TR\\_METH\\_01082\]](#page-78-4) [\[TR\\_METH\\_01083\]](#page-87-4) [\[TR\\_METH\\_01088\]](#page-97-2) [\[TR\\_METH\\_01089\]](#page-99-2) [\[TR\\_METH\\_01090\]](#page-99-3) [\[TR\\_METH\\_01092\]](#page-103-4) [\[TR\\_METH\\_01109\]](#page-41-0) [\[TR\\_METH\\_01110\]](#page-41-1) [\[TR\\_METH\\_01112\]](#page-42-1) [\[TR\\_METH\\_01114\]](#page-93-5) [\[TR\\_METH\\_01116\]](#page-95-1) [\[TR\\_METH\\_01117\]](#page-97-3) [\[TR\\_METH\\_01125\]](#page-77-3) [\[TR\\_METH\\_01126\]](#page-77-4) [\[TR\\_METH\\_01127\]](#page-77-5) [\[TR\\_METH\\_01132\]](#page-143-3) [\[TR\\_METH\\_01133\]](#page-143-4) [\[TR\\_METH\\_01151\]](#page-101-2) [\[TR\\_METH\\_01153\]](#page-135-3) [\[TR\\_METH\\_02000\]](#page-122-2) [\[TR\\_METH\\_02001\]](#page-127-3) [\[TR\\_METH\\_02002\]](#page-128-2) [\[TR\\_METH\\_02003\]](#page-128-3) [\[TR\\_METH\\_02015\]](#page-153-4) [\[TR\\_METH\\_02016\]](#page-153-2) [\[TR\\_METH\\_02017\]](#page-153-3) [\[TR\\_METH\\_02018\]](#page-153-5) [\[TR\\_METH\\_03000\]](#page-161-4) [\[TR\\_METH\\_03005\]](#page-163-3) [\[TR\\_METH\\_03006\]](#page-164-0) [\[TR\\_METH\\_03007\]](#page-164-1) [\[TR\\_METH\\_03008\]](#page-164-2)

[\[TR\\_METH\\_01131\]](#page-83-0)

[\[TR\\_METH\\_01068\]](#page-71-4)

[\[TR\\_METH\\_01082\]](#page-78-4)

[\[TR\\_METH\\_01120\]](#page-37-2)

[\[TR\\_METH\\_01205\]](#page-167-2)

[\[TR\\_METH\\_01205\]](#page-167-2)

[\[TR\\_METH\\_03010\]](#page-165-0)

**Table 1.9: RequirementsTracing**

Some input requirements cannot (or not completely) be traced down to single specification items found in this document. They are satisfied by the AUTOSAR methodology

37 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

in a general way together with other documents as listed in the following:

4

**Requirement Description Satisfied by**

tasks of resolving variant

by OEMs and suppliers

system of the OEM

system of the supplier

support the concept of implicit communication behavior

of Data Exchange Points

development process

product for values of variant selectors

different views on the SW-C structure

typical usage of different views on the

typical usage of different views on the

explain the description and handling

relate templates to a distributed

data exchange between different

<span id="page-36-5"></span>**[RS\_METH\_00075]** The methodology shall specify the

<span id="page-36-3"></span>**[RS\_METH\_00077]** The methodology shall support

<span id="page-36-1"></span>**[RS\_METH\_00078]** The methodology shall explain the

<span id="page-36-4"></span>**[RS\_METH\_00079]** The methodology shall explain the

<span id="page-36-0"></span>**[RS\_METH\_00080]** The AUTOSAR methodology shall

<span id="page-36-7"></span>**[RS\_METH\_00083]** The AUTOSAR methodology shall

<span id="page-36-8"></span>**[RS\_METH\_00084]** The AUTOSAR methodology shall

<span id="page-36-2"></span>**[RS\_METH\_00208]** The methodology shall support the

stakeholders

<span id="page-36-6"></span>**[RS\_METH\_00076]** The methodology shall specify a work

<span id="page-37-2"></span>**[TR\_METH\_01120] Definition of [Consistency Needs](#page-344-3)** dThe AUTOSAR methodology supports the exchange of implicit communication behavior description as consis-

<span id="page-37-6"></span>**[TR\_METH\_01121] Building the AUTOSAR methodology document** dAll AUTOSAR methodology related model elements are consumed by an internal AUTOSAR tool that automatically produces the corresponding text, tables, and diagrams. These artifacts are included into a document which is automatically transformed into the final PDF

<span id="page-37-7"></span>**[TR\_METH\_01122] Relations between AUTOSAR Work Products** dWork Products (Deliverables and Artifacts) are designed in such a way that no circular

<span id="page-37-0"></span>**[TR\_METH\_01123] Traceability to external artifacts** dArtifacts considered in the Methodology model include external artifacts like c-code, libraries, documentation and generated artifacts. [General Non Autosar Artifact](#page-186-2) is a generic representation of non AUTOSAR artifacts. It is aggregated by the [General Deliverable](#page-185-1) and allows linking and tracing of non AUTOSAR artifacts within the AUTOSAR context. Furthermore, several specific artifacts represent non AUTOSAR elements or allow referring to them. The [A2L File](#page-432-3) artifact is a representation of the measurement and calibration format that is defined by the ASAM and therefore out of scope of AUTOSAR. The description of the [Atomic Software Component Implementation](#page-338-1) artifact explains how external artifacts can be referred from this ARXML artifact.c*[\(RS\\_METH\\_-](#page-35-9)*

<span id="page-37-1"></span>**[TR\_METH\_01124] Documentation of Work Products** dIn order to document design decisions or restrictions during the development process each Work Product can aggregate the corresponding documentation which is represented by the [Gen](#page-182-3)[eral Documentation](#page-182-3) artifact. The [General Documentation](#page-182-3) artifact is added to Work Products by processing the task [Add General Documentation](#page-173-3).c*[\(RS\\_-](#page-35-9)*

<span id="page-37-3"></span><sup>17</sup>Chapters [3.4.1.14](#page-331-0) and [3.4.2.15](#page-344-2) depict the task and the artifact which allow to define the correspond-

38 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-37-5"></span><span id="page-37-4"></span><sup>19</sup>See e.g. chapter [3.5.2.22](#page-375-0) for source code and chapter [3.4.2.4](#page-339-0) for documentation.

[17](#page-37-3)

tency needs.c*[\(RS\\_METH\\_00080\)](#page-36-0)*

references with other Work Products exist.c*()*

file.c*()* [18](#page-37-4)

*[00069\)](#page-35-9)*

[19](#page-37-5)

*[METH\\_00069\)](#page-35-9)*

ing consistency needs. <sup>18</sup>See chapter [1.6.](#page-22-0)

In the following, the main use cases for building an AUTOSAR system are described. Chapter [2.1](#page-38-1) gives an overall brief description of the main development steps. These steps are elaborated in detail in chapter [2.2](#page-46-0) to chapter [2.7.](#page-92-0) In addition, chapter [2.8](#page-121-2) to

This chapter provides a rough outline of the design steps to build an AUTOSAR system. The main activities are depicted in Figure [2.8.](#page-43-1) The overall workflow including relevant work products is given in Figure [2.9.](#page-45-0) A brief description of these main steps is given below in section [2.1.2.2.](#page-39-0) For a detailed description please refer to the relevant chapters

During the development of an AUTOSAR system different views on the system can exist. This allows to refine the system step by step as well as to concentrate on the

<span id="page-38-5"></span>**[TR\_METH\_01039] Virtual Functional Bus View** dThe development of an AUTOSAR System is based on the definition of the Virtual Functional Bus (VFB). The VFB is an abstract communication mechanism that allows software components to interact. This view is independent of any ECUs and networks used. Based on the VFB the

<span id="page-38-6"></span>**[TR\_METH\_01040] Support of different system views** dThe views on the system might further be restricted to e.g. the functionality only, or a subsystem. These views are described explicitly, whereas a mapping mechanism is used to express the relation

<span id="page-38-7"></span>• **[TR\_METH\_01041] Abstract system** dThe abstract system abstracts from the concrete software architecture and describes e.g. the functional view on the sys-

<span id="page-38-8"></span>• **[TR\_METH\_01042] Overall technical system** dThe overall technical system is organized from the software architecture perspective including a topology of

39 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-38-0"></span>**2 Use Cases**

<span id="page-38-1"></span>**2.1 Overall View**

<span id="page-38-2"></span>**2.1.1 Purpose**

[2.2](#page-46-0) to [2.7.](#page-92-0)

<span id="page-38-3"></span>**2.1.2 Description**

<span id="page-38-4"></span>**2.1.2.1 Views on the System**

relevant parts during the development.

between them.c*[\(RS\\_METH\\_00032\)](#page-35-4)*

tem.c*()*

ECUs.c*()*

system is designed.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00033\)](#page-35-10)*

In the following, three different views on the system are distinguished:

[2.17](#page-161-2) decribe general topics of interest.

<span id="page-39-6"></span>• **[TR\_METH\_01043] Subsystem** dThe subsystem is a reduced part of the overall technical system and describes relevant aspects for a dedicated subsystem.c*()*

The main activities in order to develop an AUTOSAR system are described briefly in the following. The first step focuses on the development of an abstract system, followed by the description of the VFB development and finally the activities for refining and

<span id="page-39-1"></span>**[TR\_METH\_01044] Development of a functional view on the system** dThe overall workflow starts with an optional activity. In this activity, the [Abstract System](#page-273-2) [Description](#page-273-2) is developed in advance, which represents the overall system from a functional or abstract view (functional architecture). On the one hand, this [Abstract](#page-273-2) [System Description](#page-273-2) might contain VFB-related parts. This information might serve as an input for the development of the VFB later and a mapping between those two views might be established. Please note that during this step the functionality including ports is mapped to software components. Therefore some ports used in the abstract view might not be used in the subsequent development. On the other hand, the [Abstract System Description](#page-273-2) might contain information regarding the topology and the mapping to ECUs. This is then the basis for the development of the concrete [System Description](#page-270-0).c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00078,](#page-36-1) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-39-5"></span>**Figure 2.1: Abstract view on the system (top) and exemplary mapping to the SW-Cs of**

<span id="page-39-2"></span>**[TR\_METH\_01045] Development of the [Overall VFB System](#page-235-2)** dIn case of omitting the optional first step, the development directly starts with the definition of the [Overall](#page-235-2) [VFB System](#page-235-2). The VFB is an abstraction of the communication between software components. It provides a dedicated view of all the software components the system contains, independent of any ECUs and networks.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_-](#page-35-10)*

<span id="page-39-3"></span><sup>1</sup>See Figure [2.1.](#page-39-5) The development of the [Abstract System Description](#page-273-2) is detailed in chapter

40 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-39-0"></span>**2.1.2.2 Overall Workflow**

developing the system further.

[1](#page-39-3)

**the VFB View (bottom)**

*[00033\)](#page-35-10)*

[2.2.](#page-46-0)

[2](#page-39-4)

<span id="page-39-4"></span><sup>2</sup>See Figure [2.2](#page-40-4) and chapter [2.3](#page-49-0) for more details.

<span id="page-40-4"></span>**Figure 2.2: VFB View**

<span id="page-40-0"></span>**[TR\_METH\_01046] Development of the system** dThe VFB is refined into a system by defining a topology of ECUs and networks and deploying software components to the ECUs. Additionally, the communication matrices, which are required to interconnect the distributed features, are derived. As a part of the communication development, a custom transformation technology can be specified for transforming the data in case of inter-ECU communication. This transformer specification is the basis for the implementation of the corresponding basic software module. The development of the system

can be achieved directly in one phase or in several phases.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

<span id="page-40-6"></span>**Figure 2.3: Scope of the system**

<span id="page-40-1"></span>**[TR\_METH\_01047] Two phase development approach** dThe two phase approach is used when there is an organizational separation of responsibility, where the primary organization (usually OEM) defines the overall system in the first phase, and several other organizations (usually suppliers) define the subsystems in parallel during the second phase. In this case, the primary organization hands over [System Extract](#page-271-0)s, which represent the subsystems of the whole system. These subsystems contain subsystem VFBs, which are parts of the overall VFB.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-40-2"></span>**[TR\_METH\_01048] The overall system** dThe overall system defines the major public ECUs and topologies, and the subsystem design contributes by adding private ECUs and networks to the system. Please note that portions defined within a subsystem are not directly visible to any other subsystem or to the overall system.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

<span id="page-40-3"></span>**[TR\_METH\_01049] Interaction between organizations** dAdditionally, the software component structure of the [System Extract](#page-271-0)s delivered by the primary organization

41 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-40-5"></span><sup>3</sup>See Figure [2.3](#page-40-6)

AUTOSAR CP R23-11

[3](#page-40-5)

can be transformed into a different structure for each ECU by the receiving organization ([ECU System Description](#page-272-0)). In this case the [System Extract](#page-271-0) of the primary organization can be considered as a requirement and the subsystem of the receiving organization represented by one or more [ECU System Description](#page-272-0)s can be seen as a solution, which has to fulfill the delivered requirements.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_-](#page-36-3)*

<span id="page-41-5"></span>**Figure 2.4: Scope of System Extract and ECU System Description**

<span id="page-41-0"></span>**[TR\_METH\_01109] Producing ECU-specific deliverables** dAfter the system design is complete, the portions that are related to a specific ECU are extracted producing a deliverable for each ECU, the so-called [ECU Extract](#page-309-2). Compared to the previous descriptions of the system or the ECU, the [ECU Extract](#page-309-2) is fully decomposed and contains atomic software components only. It is the basis for ECU configuration.c*[\(RS\\_-](#page-35-1)*

<span id="page-41-1"></span>**[TR\_METH\_01110] Development of Software Components** dIn parallel to the system design, the software components ([Delivered Atomic Software Compo](#page-335-0)[nents](#page-335-0)) are implemented according to the definitions required by the abstract VFB, the VFB or the subsystem VFB. Based on the external interfaces defined by the VFB, the internal behavior can be defined and finally the software component can be implemented. The software components are delivered to be integrated in the ECUs, where they are deployed. Please note that the implementation of a software component is to a great extent independent from the configuration of the ECU. This is a key feature of the AUTOSAR methodology.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00018,](#page-35-2) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-41-2"></span><sup>4</sup>See Figure [2.4](#page-41-5) for the scope of the [System Extract](#page-271-0) and the [ECU System Description](#page-272-0) and

42 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-41-3"></span><sup>5</sup>The activities for creating the [ECU Extract](#page-309-2) are elaborated further in chapter [2.5.6.](#page-80-1)

[5](#page-41-3)

*[METH\\_00077\)](#page-36-3)*

[4](#page-41-2)

*[METH\\_00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

chapter [2.5.3](#page-76-0) to chapter [2.5.5](#page-79-0) for details.

<span id="page-41-4"></span><sup>6</sup>See Figure [2.5](#page-42-2) and chapter [2.4](#page-56-0) for more details.

[6](#page-41-4)

<span id="page-42-2"></span>**Figure 2.5: Development of a SW-C**

<span id="page-42-0"></span>**[TR\_METH\_01111] Development of Basic Software modules** dSince the Basic Software modules are independent of the VFB, they can be developed at any time before

<span id="page-42-5"></span>**Figure 2.6: Development of BSW**

<span id="page-42-1"></span>**[TR\_METH\_01112] Integration of [EcuInstance](#page-448-0)s** dThe integration for an [EcuIn](#page-448-0)[stance](#page-448-0) commences when the [BSW Module Delivered Bundle](#page-365-0)s, [ECU Extract](#page-309-2), and the implementation of all [Delivered Atomic Software Components](#page-335-0) are available. At this stage, the [EcuInstance](#page-448-0) is configured. The execution order is defined by scheduling tasks, and assigning Software Component Runnables to these tasks. Finally, the Basic Software Modules are configured. After the RTE is generated, the complete code is compiled and linked into an executable.c*[\(RS\\_METH\\_-](#page-35-1)*

43 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[7](#page-42-3)

ECU integration.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

*[00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

[8](#page-42-4)

<span id="page-42-3"></span><sup>7</sup>See Figure [2.6](#page-42-5) and chapter [2.6](#page-85-1) for more details.

<span id="page-42-4"></span><sup>8</sup>See Figure [2.7.](#page-43-2) This step is elaborated in detail in chapter [2.7.](#page-92-0)

<span id="page-43-2"></span>**Figure 2.7: Integrate Software for one ECU**

Methodology Overview

**Figure 2.8: Methodology Overview: Overall Structure**

44 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«nesting»

«nesting»

«nesting»

Develop Sub-System

«nesting»

Develop Application Software

> Develop Basic Software

Integrate Software for ECU

<span id="page-43-0"></span>**2.1.3 Workflow**

Develop a VFB System Description

Develop System

<span id="page-43-1"></span>Develop an Abstract System Description

«nesting»

«nesting»

«nesting»

*Process Pattern* **Methodology Overview**

Aggregates [Develop Application](#page-62-4)

Aggregates [Develop a VFB System](#page-53-0)

Aggregates [Develop an Abstract](#page-48-1)

[Software](#page-62-4)

Aggregates [Develop Basic Software](#page-86-2) 1 Aggregates [Develop Sub-System](#page-70-0) 1 Aggregates [Develop System](#page-69-0) 1

[Description](#page-53-0)

Aggregates [Integrate Software for ECU](#page-96-0) 1

[System Description](#page-48-1)

*Brief Description* High level view of the AUTOSAR Methodology

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Methodology Overview

1

1

1

**Table 2.1: Methodology Overview**

45 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* This Process Patterns contains the typical activities to develop an AUTOSAR system.

VFB AUTOSAR Standard Package

-

1

System Constraint Description

Develop System

«output»

«input»

0..1 «input»

0..1

Transformer Design Bundle

«output»

0..\*

BSW Standard Package

Develop Basic Software

1..\*

«input»

0..\*

BSW Module Delivered Bundle

«output»

«input»

1..\*

«input»

-

«input»

1..\*

0..\*

Develop an Abstract System Description

«output»

Integrate Software for ECU

«input»

ECU Extract

Develop Sub-System

System Extract

«input»

«input»

0..\*

1

«output»

«input»

«output» 1..\*

1..\*

1

«input»

<span id="page-45-0"></span>ECU Software Delivered

**Figure 2.9: Methodology Overview: Workflow**

46 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«output»

-

«output» 1

1

«input»

«input»

1..\*

Overall VFB System

0..1

1..\*

0..\* «input»

Abstract System Description

> --

Develop Application Software

 

Delivered Atomic Software Components

1..\*

1..\*

«output»

Develop a VFB System Description

AUTOSAR CP R23-11

<span id="page-46-0"></span>**2.2 Develop an Abstract System Description**

software architecture.c*[\(RS\\_METH\\_00078,](#page-36-1) [RS\\_METH\\_00208\)](#page-36-2)*

• [Data Model Development](#page-54-0)

• [VFB Timing Development](#page-55-0)

• [Define VFB Top Level](#page-213-2)

• [Design System](#page-74-0)

well.

• [Component Model Development](#page-54-1)

• [Define VFB Component Constraints](#page-217-1)

as well in this abstract VFB view.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

Figure [2.10\)](#page-48-2) that are in detail described in Chapter [2.3](#page-49-0) and [2.5.2:](#page-71-0)

• [Integrate Non AUTOSAR System at VFB level](#page-55-1)

This Activity provides a rough outline of the creation of the [Abstract System](#page-273-2)

<span id="page-46-3"></span>**[TR\_METH\_01050] [Abstract System Description](#page-273-2) activity** dDue to the fact that the overall view on vehicle functions can differ from the actual technical definition of the software architectures of individual ECUs, the optional activity [Develop an Ab](#page-48-1)[stract System Description](#page-48-1) allows to define a view on the overall system from an abstract or functional perspective. This view describes a dedicated abstract VFB. During the further activities this abstract view is refactored into a technical view of the

For the purpose of this use case, this activity is split into sub-activities and tasks (see

In the [Data Model Development](#page-54-0) activity, the set of VFB Interfaces, VFB Modes, and VFB Types that are used throughout the abstract VFB are defined. Please note, that these objects can be used in later steps by the VFB and the subsystem VFB as

<span id="page-46-4"></span>**[TR\_METH\_01051] Creation of an overall abstract system** dIn the [Component](#page-54-1) [Model Development](#page-54-1) activity, a component model is created which represents the overall system from a functional point of view, e.g. from a customer related perspective of vehicle functions, independent of a concrete vehicle platform design. During this process compositions might be modeled, which are not further refined into Atomic Software Components. However it is also possible to define atomic software components

<span id="page-46-5"></span>**[TR\_METH\_01052] Definition of a constraints in the context of an abstract system** dIn the context of the abstract VFB, the task [Define VFB Component Con](#page-217-1)[straints](#page-217-1) defines constraints w.r.t. software components of the abstract VFB. These

47 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-46-1"></span>**2.2.1 Purpose**

[Description](#page-273-2).

<span id="page-46-2"></span>**2.2.2 Description**

constraints have to be considered when the abstract VFB is transformed into the con-

<span id="page-47-0"></span>**[TR\_METH\_01128] Integration of Non AUTOSAR Systems in the context of an abstract system** dIn parallel with the development of the [Abstract System De](#page-273-2)[scription](#page-273-2) within an AUTOSAR process there may be functions that are developed based on another approach. The functionality of in-vehicle infotainment systems for instance is usually not covered in an AUTOSAR development process. Rather, development methods and platforms such as GENIVI (http://www.genivi.org/) for instance are employed that address the specific needs and conditions of infotainment system development. The integration of these functions into the overall system should be addressed as early as possible. For that purpose first a description of the non-AUTOSAR functionality ([Description of a Non-AUTOSAR System](#page-252-2)) is needed, which must be provided by the non-AUTOSAR approach. Within the development of the [Abstract](#page-273-2) [System Description](#page-273-2) the functional interaction of the non-AUTOSAR functions and the AUTOSAR functions has to be specified that is based on the given descriptions of both parts. Since the non-AUTOSAR part is typically specified in a non-AUTOSAR format it must be translated to the corresponding AUTOSAR format (task [Translate](#page-231-1) [Non-Autosar Description to Autosar Description](#page-231-1)). Moreover, the information on the functional interaction must be incorporated in order to obtain one common view of the integrated system. The "Integration of Franca IDL Software Component Descriptions" document ([\[5,](#page-18-4) CP TR Franca Integration]) defines a format for a VFB [Integration Connector](#page-253-2) and a translation of Franca Interface Definitions - that are used in GENIVI - to AUTOSAR. It can be used for the development of an abstract description of an integrated AUTOSAR and GENIVI system.c*[\(RS\\_METH\\_00016\)](#page-35-7)*

<span id="page-47-1"></span>**[TR\_METH\_01053] Definition of a [System Description](#page-270-0) in the context of an abstract system** dAdditionally to the definition of the abstract VFB, parts of the [System](#page-270-0) [Description](#page-270-0) can already be defined in the [Design System](#page-74-0) activity, e.g. the topology and ECUs where SWCs of the abstract VFB are mapped to. This SW-C mapping from the abstract VFB to ECUs can be used as a methodological step to the definition of the concrete VFB. Please note that not all tasks of the [Design System](#page-74-0) activity

48 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

have to be performed in the context of an abstract system.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

crete, technical VFB.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-48-0"></span>**2.2.3 Workflow**

Develop an Abstract System Description

«output»

1..\*

Abstract System Description

Consumes [System Constraint](#page-271-1)

Produces [Abstract System](#page-273-2)

Aggregates [Component Model](#page-54-1)

Aggregates [Define VFB Component](#page-217-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

VFB AUTOSAR Standard Package

«input»

1..\*

Data Model Development

Component Model Development

«nesting»

«nesting»

«nesting»

Define VFB Top Level

**Figure 2.10: Develop an Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Develop System

*Description* This activity defines an abstract view on the overall system from an abstract or functional point of

1..\*

1..\*

1

1

Aggregates [Design System](#page-74-0) 1 In the context of the "Develop an Abstract System

5

49 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-48-2"></span>Define VFB Component Constraints

*Activity* **Develop an Abstract System Description**

[Description](#page-271-1)

[Description](#page-273-2)

[Development](#page-54-1)

Aggregates [Data Model Development](#page-54-0) 1

[Constraints](#page-217-1)

Aggregates [Define VFB Top Level](#page-213-2) 1

*Brief Description* Develop an abstract or functional view on the system.

view. This activity is optional. *Relation Type Related Element Mult. Note*

«nesting»

«nesting»

«nesting»

«nesting»

System Constraint Description

0..1

«input»

VFB Timing Development

0..1 In the context of the "Develop an Abstract System

"System Constraint Description".

Description" activity, the constraints for the abstract or functional view on the system can be provided by the

Description" activity, not all tasks have to be performed.

«predecessor»

«predecessor»

Integrate Non AUTOSAR System at VFB level

<span id="page-48-1"></span>Design System

4

1

**Table 2.2: Develop an Abstract System Description**

This Activity provides a rough outline of the creation of a Virtual Functional

<span id="page-49-3"></span>**[TR\_METH\_01054] Virtual Functional Bus** dThe Virtual Functional Bus (VFB) view of a System shows how the Systems software functions interact independently of any network topology or deployment of features across multiple ECUs.c*[\(RS\\_-](#page-35-10)*

For more information on the VFB concept see [\[6,](#page-18-5) CP EXP VFB]. For detailed information on the meta-model parts relevant for the VFB see [\[7,](#page-18-6) CP TPS Software Compo-

For the purpose of this use case, this Activity is split into the following sub-activities:

<span id="page-49-4"></span>**[TR\_METH\_01055] [Data Model Development](#page-54-0) activity** dIn the [Data Model De](#page-54-0)[velopment](#page-54-0), the set of [VFB Interfaces](#page-246-2), [VFB Modes](#page-250-1), and [VFB Types](#page-247-1) that are used throughout the VFB are defined. Some of these have already been pre-defined

<span id="page-49-5"></span>**[TR\_METH\_01056] Definition of the VFB** dIn the [Component Model Develop](#page-54-1)[ment](#page-54-1) activity, the VFB is defined. This can either be done by the use of the abstract VFB as a basis, or is done directly by defining the software components. In case of

50 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[9](#page-49-6)

*Activity* **Develop an Abstract System Description**

[System at VFB level](#page-55-1)

<span id="page-49-0"></span>**2.3 Develop a VFB System Description**

Aggregates [VFB Timing Development](#page-55-0) 1

Aggregates [Integrate Non AUTOSAR](#page-55-1)

<span id="page-49-1"></span>**2.3.1 Purpose**

Bus view of a System. [\[4\]](#page-18-3)

<span id="page-49-2"></span>**2.3.2 Description**

*[METH\\_00033\)](#page-35-10)*

nent Template].

<span id="page-49-6"></span><sup>9</sup>See chapter [3.2.2.7.](#page-240-0)

• [Data Model Development](#page-54-0)

• [VFB Timing Development](#page-55-0)

• [Component Model Development](#page-54-1)

• [Define VFB Safety Information](#page-55-2)

• [Integrate Non AUTOSAR System at VFB level](#page-55-1)

by AUTOSAR (so-called "blueprints").c*[\(RS\\_METH\\_00208\)](#page-36-2)*

using the abstract VFB as a basis, a mapping between the abstract and the concrete VFB can be established by performing the tasks [Define System View Mapping](#page-266-1).c

<span id="page-50-1"></span>• **[TR\_METH\_01057] Top-Down approach** dFollowing a Top-Down approach, the highest level [VFB Composition Component](#page-237-1)s are created, and these are iteratively broken down to smaller components. At the leaves of the hierarchy the [VFB](#page-241-1) [Atomic Software Component](#page-241-1) are defined. Note that the activity can be even finished with empty [VFB Composition Component](#page-237-1)s, allowing the detailing of

<span id="page-50-2"></span>• **[TR\_METH\_01058] Bottom-Up approach** dIf a Bottom-Up approach is used, then the [VFB Atomic Software Component](#page-241-1)s are first defined, and aggre-

<span id="page-50-3"></span>**[TR\_METH\_01059] Kinds of [VFB Atomic Software Component](#page-241-1)s** dSeveral special kinds of [VFB Atomic Software Component](#page-241-1)s can be modeled in this activity:

• [VFB Atomic Application Software Component](#page-242-1)s are the core elements.

• [VFB Parameter Component](#page-244-2) are used to provide characteristic values, such

• [VFB Sensor Actuator Component](#page-245-2)s provide the connection between physical sensors/actuators and the [VFB Atomic Application Software Com-](#page-242-1)

• [ECU Abstraction Software Component](#page-244-3)s can be modeled at this level as well in order to model the ECU input and output interfaces which are used by

• [Complex Driver Component](#page-243-1)s also have to be modeled here, though their implementation is ECU specific, because their ports need to be connected at the

• [VFB NvBlock Software Component](#page-245-3) can be modeled at this level if applica-

• Empty [VFB Composition Component](#page-237-1)s can be provided in case the detailed structure of the desired solution is not in the scope of this activity and will be left

<span id="page-50-0"></span>**[TR\_METH\_01129] [Integrate Non AUTOSAR System at VFB level](#page-55-1) activity** dIn addition to the components specified with an AUTOSAR SwComponent Description, there may be application components that are specified in other formats, because

51 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

gated into [VFB Composition Component](#page-237-1)s.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

the further structure at a later stage.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

They are used to implement the feature algorithms.

as calibration parameters, to software components.

tion software accesses non-volatile data via ports.

open to a later stage in the development.

they are developed within another application domain.

<span id="page-50-4"></span><sup>10</sup>See chapter [3.3.1.14](#page-266-0) for more details.

*[\(RS\\_METH\\_00208\)](#page-36-2)*

[ponent](#page-242-1)s.

VFB level.

c*[\(RS\\_METH\\_00208\)](#page-36-2)*

sensors and actuators.

[10](#page-50-4)

Two general approaches can be separated:

In-vehicle infotainment components, for instance, are usually not developed with AUTOSAR means. Rather, development methods and platforms, such as GENIVI (http://www.genivi.org/), are employed, which address the specific needs and condi-

The integration of these components into the overall system should be addressed as early as possible. For this purpose, the [Description of a Non-AUTOSAR Sys](#page-252-2)[tem](#page-252-2) must be incorporated into the VFB system description ([VFB System](#page-233-0)). Since the non-AUTOSAR components are typically specified in a non-AUTOSAR format, their descriptions must be translated to the corresponding AUTOSAR format (Task [Trans](#page-231-1)[late Non-Autosar Description to Autosar Description](#page-231-1)). Moreover, the information on the interconnection of the components must be incorporated, in order

The document "Integration of Franca IDL Software Component Descriptions" ([\[5,](#page-18-4) CP TR Franca Integration]) defines a format for a VFB [Integration Connector](#page-253-2) and a translation of Franca Interface Definitions, which are used in GENIVI, to AUTOSAR. It can be used for the development of a VFB description of an integrated AUTOSAR-and-

<span id="page-51-1"></span>**[TR\_METH\_01149] Definition of VFB relevant safety information** dIn the optional activity [Define VFB Safety Information](#page-55-2) the VFB relevant safety information is defined. Safety requirements and safety measures created at this development stage may be detailed (refined, decomposed, allocated, mapped, etc.) later on in the pro-

After these activities are completed, the Virtual Functional Bus view of the System is defined. At this point, some [VFB Software Component Mapping Con](#page-251-2)[straints](#page-251-2) may already be known by design, or based on an analysis such as [De](#page-228-1)[fine VFB Timing](#page-228-1). These can be described to provide guidance to the downstream

52 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

tions of infotainment system development.

GENIVI system.c*[\(RS\\_METH\\_00016\)](#page-35-7)*

cess.c*()* [11](#page-51-0)

activities.

<span id="page-51-0"></span><sup>11</sup>See chapter [2.14](#page-146-0)

to obtain one common view of the integrated system.

Component Model Development

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Data Model Development

Define VFB Component Constraints

**Figure 2.11: Develop a VFB System Description**

53 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Define VFB Timing

Define VFB Top Level

«nesting»

Define System View Mapping

Standard Package Define VFB Modes

VFB Timing Development

«nesting»

«predecessor»

«nesting»

«predecessor»

Integrate Non AUTOSAR System at VFB level

Define VFB Safety Information

Overall VFB System

«nesting»

VFB AUTOSAR

1..\*

<span id="page-52-0"></span>**2.3.3 Workflow**

Abstract System Description

0..\* «input»

«input»

Develop a VFB System Description

«output»1

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

AUTOSAR CP R23-11

Define VFB Interfaces

Define VFB Types

Define VFB Constants

Define VFB Application Software Component

Define VFB Composition Component

Define VFB Sensor or Actuator Component

> Define VFB Parameter Component

Define Wrapper Components to Integrate Legacy Software

Define Complex Driver Component

Define ECU Abstraction Component

Define VFB Variants

Define VFB NvBlock Software Component

Integrate Non AUTOSAR System at VFB level

«predecessor»

«nesting» «nesting»

Translate Non-Autosar Description to

Autosar Description

**Figure 2.12: Integrate Non AUTOSAR System at VFB level**

VFB System Define VFB Safety VFB Safety Extensions Information

**Figure 2.13: Define VFB Safety Information**

*Brief Description* This pattern describes the methodology to develop the Virtual Functional Bus view of the System. *Description* The Virtual Functional Bus (VFB) view of a System shows how the Systems software and hardware

5

54 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

functions interact independent of any network topology or deployment of features across muliple

established.

0..\* The abstract System Description is an optional input for the activity "Develop a VFB System Description". The VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those two views can be

<span id="page-53-0"></span>«input» «output»

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

ECUs. This Activity is split into three sub-activities:

• Integrate Non AUTOSAR System at VFB level

• Data Model Development • Component Model Development • Timing Model Development

• Define VFB Safety Information.

*Relation Type Related Element Mult. Note*

[Description](#page-273-2)

Consumes [Abstract System](#page-273-2)

Define Safety Information

Define VFB Integration Connector

*Activity* **Develop a VFB System Description**

4

1..\*

1

1

1

1

<span id="page-54-0"></span>1

**Table 2.3: Develop a VFB System Description**

**Table 2.4: Data Model Development**

<span id="page-54-1"></span>1

1

1

1

1

5

55 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

*Activity* **Develop a VFB System Description**

Produces [Overall VFB System](#page-235-2) 1

[Development](#page-54-1)

Aggregates [Data Model Development](#page-54-0) 1

[Mapping](#page-266-1)

[Constraints](#page-217-1)

[Information](#page-55-2)

Aggregates [Define VFB Top Level](#page-213-2) 1

Aggregates [VFB Timing Development](#page-55-0) 1

[System at VFB level](#page-55-1)

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

[Software Component](#page-218-1)

[Software Component](#page-222-1)

Aggregates [Define VFB Constants](#page-227-1) 1 Aggregates [Define VFB Interfaces](#page-224-1) 1 Aggregates [Define VFB Modes](#page-226-1) 1 Aggregates [Define VFB Types](#page-225-1) 1

*Activity* **Component Model Development**

[Component](#page-221-1)

[Component](#page-220-1)

[Component](#page-214-1)

Aggregates [Define Complex Driver](#page-221-1)

Aggregates [Define ECU Abstraction](#page-220-1)

Aggregates [Define VFB Application](#page-218-1)

Aggregates [Define VFB Composition](#page-214-1)

Aggregates [Define VFB NvBlock](#page-222-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Aggregates [Component Model](#page-54-1)

Aggregates [Define System View](#page-266-1)

Aggregates [Define VFB Safety](#page-55-2)

Aggregates [Define VFB Component](#page-217-1)

Aggregates [Integrate Non AUTOSAR](#page-55-1)

*Activity* **Data Model Development**

*Brief Description Description*

*Brief Description Description*

4

1

1

<span id="page-55-0"></span>1

**Table 2.5: Component Model Development**

<span id="page-55-1"></span>1

**Table 2.6: VFB Timing Development**

*Brief Description* Incorporate the description of the non-AUTOSAR system and its connection with the AUTOSAR

*Description* Based on the description of the non-AUTOSAR system its connection with the AUTOSAR system is

AUTOSAR description that becomes part of the VFB system description.

1

<span id="page-55-2"></span>1

**Table 2.7: Integrate Non AUTOSAR System at VFB level**

*Description* In this activity, the safety information at VFB level is defined. The safety information can be refined

**Table 2.8: Define VFB Safety Information**

56 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

defined and specified using the VFB Integration Connector format. This is translated into an

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::Develop VFB

or completed in further development phases.

system into the AUTOSAR methodology activities.

*Activity* **Component Model Development**

[Component](#page-219-1)

Aggregates [Define VFB Variants](#page-229-1) 1

[Actuator Component](#page-218-2)

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

*Relation Type Related Element Mult. Note*

*Activity* **Integrate Non AUTOSAR System at VFB level**

*Relation Type Related Element Mult. Note*

[Description to Autosar](#page-231-1)

*Brief Description* Defines all required safety information at VFB level.

*Relation Type Related Element Mult. Note*

Consumes [VFB System](#page-233-0) 1 Produces [VFB Safety Extensions](#page-207-2) 1

Aggregates [Define VFB Timing](#page-228-1) 1

[Development](#page-54-1)

Predecessor [Data Model Development](#page-54-0) 1

Aggregates [Define VFB Parameter](#page-219-1)

Aggregates [Define VFB Sensor or](#page-218-2)

*Activity* **VFB Timing Development**

Predecessor [Component Model](#page-54-1)

Aggregates [Define VFB Integration](#page-230-1)

Aggregates [Translate Non-Autosar](#page-231-1)

[Connector](#page-230-1)

[Description](#page-231-1)

*Activity* **Define VFB Safety Information**

Extends [Define Safety Information](#page-150-2)

Aggregates [Define Wrapper](#page-223-1)

*Brief Description Description*

<span id="page-56-0"></span>**2.4 Develop Software Components**

<span id="page-56-2"></span>**2.4.1.1 Purpose**

<span id="page-56-3"></span>**2.4.1.2 Description**

component can be implemented.

Component.

*[00208\)](#page-36-2)*

this activity.

[12](#page-56-6)

downstream processes.

possible example.

<span id="page-56-4"></span>**2.4.1.3 Workflow**

in this use case.

<span id="page-56-6"></span><sup>12</sup>See chapter [2.14](#page-146-0) for safety aspects.

<span id="page-56-1"></span>**2.4.1 Develop an Atomic Software Component**

This Activity provides a rough outline of the creation of an Atomic Software

<span id="page-56-5"></span>**[TR\_METH\_01060] [Develop an Atomic Software Component](#page-58-0) activity** dThis is the generic Activity valid for several kinds of Atomic Software Components. The first step is to create design, including the runnables, events, inter-runnable variables, etc. Once this is complete, the contract header files can be created and the software

Optionally, the safety relevant information for the software component and all contained elements can be defined. If the software component is developed as a SEOOC (Safety Element out of Context) and the safety requirements are not fully known at development time, the ASIL attribute can be set to indicate the integrity level the component was developed for, i.e. in the development process all development process related requirements of ISO 26262 for the specified ASIL have been applied.c*[\(RS\\_METH\\_-](#page-36-2)*

Note that the method of implementation, quality, testing, etc. are beyond the scope of

After the component is implemented and successfully compiled, its resources are measured and stored as part of the software component description for further usage by

The pattern also includes the optional tasks of creating a timing model, binding prebuild-variants and evaluating variants, all in the scope of the atomic software component. Note that the sequence of these optional tasks within the Activity is only one

Figure [2.14](#page-57-0) shows the work breakdown assumed for this use case. The next two figures [2.16](#page-59-0) and [2.17](#page-60-0) show all the tasks and work products of the method library involved

57 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Compile Atomic Software Component

Software Component Safety

Define Software Component Safety Information

Develop an Atomic Software

«nesting»

«nesting»

«nesting»

Component

Define Software Component Timing

Define Software Extensions

«output»

**Figure 2.14: Develop an Atomic Software Component**

<span id="page-57-0"></span>Define Safety Information

Component Safety Information

**Figure 2.15: Define Software Component Safety Information**

58 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«nesting»

Generate Component Prebuild Data Set

«nesting»

Implement Atomic Software Component

«nesting»

«nesting» «nesting»

Generate Atomic Software Component Contract Header Files

Overall VFB System

«input»

«input»

«input»

VFB Safety Extensions

Software Component Internal Behavior

Define Atomic Software Component Internal Behavior

Define Consistency Needs

«nesting»

«nesting»

«nesting»

Define SymbolProps for

Types

AUTOSAR CP R23-11

Evaluate Variant

Measure Component Resources

*Activity* **Develop an Atomic Software Component**

only one possible example.

*Relation Type Related Element Mult. Note*

[Component Internal](#page-316-2)

[Component Safety](#page-58-1) [Information](#page-58-1)

[Component Timing](#page-318-1)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

*Activity* **Define Software Component Safety Information**

*Relation Type Related Element Mult. Note*

*Brief Description* Defines all required safety information for a software component.

Aggregates [Evaluate Variant](#page-175-1) 1

<span id="page-58-0"></span>SWC

pattern.

Aggregates [Compile Atomic Software](#page-327-1)

Aggregates [Define Atomic Software](#page-316-2)

Aggregates [Define Software](#page-58-1)

Aggregates [Define Software](#page-318-1)

Aggregates [Define SymbolProps for](#page-319-1) [Types](#page-319-1)

Aggregates [Generate Atomic Software](#page-321-1)

Aggregates [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

[Resources](#page-330-1)

SWC

Extends [Define Safety Information](#page-150-2)

*Description*

Aggregates [Generate Component](#page-325-0)

Aggregates [Measure Component](#page-330-1)

[Component](#page-327-1)

[Behavior](#page-316-2)

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop Atomic

*Description* This is the generic pattern valid for several kinds of Atomic Software Components. The first step is

Extended By [Develop Application Software,](#page-62-4) [Develop a Complex Driver Component,](#page-64-0) [Develop a Sensor Actuator](#page-63-0)

1

1

Aggregates [Define Consistency Needs](#page-332-1) 1 Used for defining the consistency relations between a

1

1

1

1

1

<span id="page-58-1"></span>1

**Table 2.9: Develop an Atomic Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop Atomic

5

59 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Optimize a Software Component for a Specific Target](#page-66-0)

to create design, including the runnables, events, interrunnable variables, etc. Once this is complete, the contract header files can be created and the software component can be implemented.

Note that the method of implementation, quality, testing, etc. are beyond the scope of this capability

After the component is implemented and successfully compiled, its resources are measured and

The pattern also includes the optional tasks of creating a timing model, defining safety relevant information, binding prebuild-variants and evaluating variants, all in the scope of the Atomic Software Component. Note that the sequence of these optional tasks within the capability pattern is

[Component,](#page-63-0) [Develop an ECU Abstraction Component,](#page-63-1) [Develop an NvBlock Software Component,](#page-65-0)

Prototypes.

group of RunnableEntitys and a group of Data

1 Used for solving name conflicts on the level of

component or data types.

stored as part of the software component for further usage by downstream processes.

4

1

1

**Table 2.10: Define Software Component Safety Information**

VFB AUTOSAR Standard Package

0..1

«input»

«output»

«input» 0..1

«input»

*Activity* **Define Software Component Safety Information**

Consumes [Overall VFB System](#page-235-2) 1

Consumes [VFB Safety Extensions](#page-207-2) 1

[Internal Behavior](#page-336-1)

[Safety Extensions](#page-208-1)

Define Atomic Software Component Internal Behavior

> Generate Atomic Software Component Contract Header Files

«input»

Generate Component Prebuild Data Set

**Figure 2.16: Develop an Atomic Software Component - Detailed view with work products**

60 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [Software Component](#page-336-1)

Produces [Software Component](#page-208-1)

«input»

«input»

VFB Atomic Software Component

«output»

1

1

1

Define SymbolProps for Types

«output»

VFB Types

+symbolProps 0..\*

+symbolProps 0..\*

VFB Modes

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..1

0..1

«input»

«input»

«input»

«input»

«input»

«input»

«input»

«input»

VFB Interfaces

Predefined Variant

**(1)**

System Constant Value Set

0..\*

<span id="page-59-0"></span>0..1

0..1

0..1

1..\*

«input»

«input»

«input»

«input»

«input»

Postbuild Variant Set

VFB Data Type Mapping Set

AUTOSAR CP R23-11

Define Software Component Timing

«output»

1

«input»

Software Component Data Types Header

Component RTE Prebuild Configuration Header

«output»

«output»

«output»

1

1

1

Application Header File

Software Component Timing

Software Component Internal Behavior

1

1

«input»

1

1

0..1 «input»

Implement Atomic Software Component

0..1

Software Component Internal Behavior

«input»

«input»

«input»

«input»

«input»

1

«input»

«input»

Compile Atomic Software Component

Component RTE Prebuild Configuration Header

«input»

«output»

«input»

«output» <sup>1</sup>

1

Measure Component Resources

General Autosar Artifact

«input» 0..\*

1..\*

0..\* «input»

«input» 0..1

«input»

«input»

«input»

«input»

**Figure 2.17: Develop an Atomic Software Component - Detailed view with work products**

61 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

«input»

<span id="page-60-0"></span>Predefined Variant

**(2)**

System Constant Value Set

0..\*

0..\*

Postbuild Variant Set

Library Description

Software Component Data Types Header

1

1

1

1

0..\*

Standard Header Files

1

0..1

Application Header File

Library Header Files

0..\*

0..1

Software Component Timing

Evaluate Variant

«input» 0..1

«output»

Evaluated Variant Set

1

AUTOSAR CP R23-11

Atomic Software Component Source Code

Atomic Software Component Implementation

1

1

«output»

«input»

«inoutput»

1

1

Atomic Software Component Object Code

<span id="page-61-0"></span>**2.4.2 Develop Application Software**

This Activity provides a rough outline of the creation of one or more Application

<span id="page-61-4"></span>**[TR\_METH\_01061] [Develop Application Software](#page-62-4) activity** dThis Activity describes the work flow and the necessary activities in terms of the AUTOSAR methodology to develop one or more Application Software Components. The work flow shall allow a more or less independent development of the software components core functionality. These activities have to be performed for each Application

The detailed workflow can be derived from the generic activity [Develop an Atomic](#page-58-0)

Develop Application Software

Diagnostic System Extract

**Figure 2.18: Develop Application Software**

62 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«output»

«input»

0..\*

«input» 1 «output» 1..\*

«extends»

Component

Develop an Atomic Software

Delivered Atomic Software Components

Software Component.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-61-1"></span>**2.4.2.1 Purpose**

Software Components.

<span id="page-61-2"></span>**2.4.2.2 Description**

<span id="page-61-3"></span>**2.4.2.3 Workflow**

[Software Component](#page-58-0).

Overall VFB System

information that serves as a requirement for the

1..\* Complete description of a set of AtomicSoftware

elements of the overall VFB system such as Software Component Types, Port Interfaces and Data Types.

Components including implementation (incl. source or

provided as a part of the Diagnostic System Extract and can contain relationships to the SW-C's service needs.

*Activity* **Develop Application Software**

*Brief Description*

<span id="page-62-1"></span>**2.4.3.1 Purpose**

<span id="page-62-2"></span>**2.4.3.2 Description**

<span id="page-62-3"></span>**2.4.3.3 Workflow**

case [2.9.](#page-127-0)

partially hardware or ECU dependent.

<span id="page-62-4"></span>Application SWC

Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

Produces [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop

*Description* This pattern describes the workflow and the necessary activities in terms of the AUTOSAR methodology for the development of application software components.

Consumes [Diagnostic System Extract](#page-199-0) 0..\* The Diagnostic System Extract contains diagnostic

Consumes [Overall VFB System](#page-235-2) 1 The application software needs to refer to the relevant

Produces [Diagnostic System Extract](#page-199-0) 0..\* Diagnostic information relevant to the SW-Cs is

<span id="page-62-0"></span>**2.4.3 Uses Cases for more Specialized Software Components**

ponents and of the ECU specific optimization of a software component.

**Table 2.11: Develop Application Software**

These Activities provides a rough outline of the creation of more specialized com-

These Activities describe the work flow and the necessary activities in terms of the AUTOSAR methodology to develop more specialized components, which could be

These work flows are for the most part derived from the generic activity [Develop an](#page-58-0)

Note the development of a Service Component does not fall into this category of use

For the development of a [VFB Parameter Component](#page-244-2) refer to the calibration use

63 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Atomic Software Component](#page-58-0). The diagrams show the required extensions.

cases, because it is for the most part generated during integration time.

The workflow shall allow a more or less independent development of the software component core functionality. These activities have to be performed for every application software component.

software developer.

object code files)

Define BSW Module Timing

Map Software Component

<span id="page-63-1"></span>to BSW

Develop an Atomic Software

**Figure 2.19: Develop a Sensor or Actuator Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop

*Description* Activities to develop a VFB Sensor Actuator Component, i.e. component that represents a physical

**Table 2.12: Develop a Sensor Actuator Component**

«nesting»

**Figure 2.20: Develop an ECU Abstraction Component**

*Description* Activities to develop an ECU Abstraction Software Component, i.e. a component that implements an

5

64 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop

«extends»

Develop a Sensor Actuator Component

<span id="page-63-0"></span>Component

Develop an ECU Abstraction

«nesting»

Component

*Activity* **Develop a Sensor Actuator Component**

sensor or actuator. Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

Develop an Atomic Software

*Activity* **Develop an ECU Abstraction Component**

Ecuabs Component

ECU Abstraction..

*Brief Description* Show how to develop an ECU Abstraction Component.

Component

«extends»

Sensor-Actuator Component *Brief Description* Show how to develop a Sensor Actuator Component

4

1

Develop a Complex Driver Component

«extends» «nesting»

**Table 2.13: Develop an ECU Abstraction Component**

**Figure 2.21: Develop a Complex Driver Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop CDD

1

**Table 2.14: Develop a Complex Driver Component**

65 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Map Software Component

<span id="page-64-0"></span>to BSW

*Activity* **Develop an ECU Abstraction Component** Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

Develop an Atomic Software

Component

*Activity* **Develop a Complex Driver Component**

Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

Aggregates [Map Software Component](#page-329-1) [to BSW](#page-329-1)

*Brief Description* Show how to develop a Complex Driver Component *Description* Show how to develop a Complex Driver Component

Component

Aggregates [Define BSW Module Timing](#page-352-1) 1

Aggregates [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Develop an NvBlock Software

Develop an Atomic Software

**Figure 2.22: Develop an NvBlock Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop Nv

*Description* Activities to develop an NvBlock Software Component. An NvBlockSoftwareComponentType

(designed as part of activity Component Model Development) allows the application software to access non-volatile data in a convenient way via ports. The NvBlock Software Component takes over the management and buffering of data within blocks including data exchange with the underlying basic software (NvM). Optionally, it implements special writing strategies (e.g. cyclic writing). The development activities are similar to the generic activity Develop an Atomic Software

• The description of the NvBlockNeeds within a NvBlockSoftwareComponentType is done in response to requirements given by the application software as part of their own NvBlockNeeds. These are part of their Software Component Internal Behavior which means that this level must

• The creation of an Software Component Internal Behavior within NvBlockSoftwareComponent Type is optional. This artifact is only needed if special writing strategies have to implemented by the RTE or if the application software needs a direct access (via client-server ports) to the NvM. • The source code of an NvBlockSoftwareComponentType will be generated during integration as part of the artifact RTE Source Code. Therefore no source code and no Atomic Software

Note that if non-volatile data are accessed by the application software via an NvBlockSoftware ComponentType, it is not required to define a ServiceComponentType for this use case.

be available when the NvBlockSoftwareComponentType is finally designed.

Component Implementation needs to be created during this activity.

**Table 2.15: Develop an NvBlock Software Component**

66 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-65-0"></span>Component

*Activity* **Develop an NvBlock Software Component**

Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

*Brief Description*

Block Software Component

Component with the following differences:

Component

«extends»

+Compile Atomic SWC ECU Specific

> Re-compile Component in ECU context

Generate Component Header File in Vendor

Mode

Optimize a Software Component for a Specific Target

«nesting»

«nesting»

«nesting»

<span id="page-66-0"></span>Generate Base Ecu Configuration

to meet performance or resource requirements. The Component API might be much more efficient, if it will be generated particularly adapted to the concrete ECU configuration, e.g. via using macro definitions instead of function calls for some RTE interaction. In fact this should not change the

Note: This use case shows the typical steps needed until the recompilation with the optimized header file can be done. It does not show all the other steps needed for the ECU build.

1 Compile Atomic SWC ECU Specific:

**Figure 2.23: Optimize Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Optimize

*Description* In practice the integration of an application software component has to consider some optimizations

1

1

**Table 2.16: Optimize a Software Component for a Specific Target**

67 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

That means now we have a different set of component headers, which include the

Develop an Atomic Software Component

> Create Service Component

*Activity* **Optimize a Software Component for a Specific Target**

*Brief Description* Show how to optimize a software component for a specific target.

ECU-configuration-specific optimizations.

Component Implementation (i.e. the C-sources).

Software Component

Extends [Develop an Atomic Software Component](#page-58-0) *Relation Type Related Element Mult. Note*

Aggregates [Create Service Component](#page-394-1) 1

[Configuration](#page-382-1)

[ECU context](#page-331-1)

[Header File in Vendor Mode](#page-323-1)

Aggregates [Generate Base Ecu](#page-382-1)

Aggregates [Generate Component](#page-323-1)

Aggregates [Re-compile Component in](#page-331-1)

«extends»

«nesting»

[13](#page-67-6)

<span id="page-67-0"></span>**2.5 Develop System and Subsystems**

The Activities to develop the artifacts on the system level include the optional development of the abstract system (see Chapter [2.2\)](#page-46-0), the development of an overall (technical) system and optionally the refinement into one or more subsystems. The reason for this split is, that the latter may be done by another organization, as has

<span id="page-67-4"></span>**[TR\_METH\_01065] [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities** [d](#page-69-0) [Develop System](#page-69-0) is refined into sub-activities [Design System](#page-74-0), [Define Sys](#page-85-4)[tem Safety Information](#page-85-4), [Design Custom Transformer](#page-84-4), [Generate ECU](#page-81-2) [Extract](#page-81-2) and [Generate System Extract](#page-77-7). [Develop Sub-System](#page-70-0) is refined into sub-activities [Create ECU System Description](#page-78-5), [Design Sub-System](#page-80-3),

Note that the activity [Generate ECU Extract](#page-81-2) and [Define System Safety In](#page-85-4)[formation](#page-85-4) can be performed as part of both [Develop System](#page-69-0) and [Develop Sub-](#page-70-0)

Optionally a mapping between two different system views represented by different [System Description](#page-270-0)s can be added and a specification of the transformer technol-

<span id="page-67-5"></span>**[TR\_METH\_01066] Creation of a [System Extract](#page-271-0) and an [ECU Extract](#page-309-2)** dDepending on the intended work split, the [System Configuration Description](#page-271-2)

1. to create one or more so-called [System Extract](#page-271-0)s as a basis for further refine-

2. or to generate [ECU Extract](#page-309-2)s which directly contain all relevant information to

In the first case, only an outer system is defined. Based on the outer system, one or more [System Extract](#page-271-0)s can be delivered. The [System Extract](#page-271-0) is not fully decomposed and still needs to be refined before it forms the basis for the ECU configuration. In order to distinguish between the delivered [System Ex](#page-271-0)[tract](#page-271-0)s and the refined sub-system, one or more [ECU System Description](#page-272-0)s are

<span id="page-67-6"></span><sup>13</sup>See Figure [2.24](#page-68-1) for [Develop System](#page-69-0), Figure [2.25](#page-68-2) for [Develop Sub-System](#page-70-0) and chapter

68 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Define System Safety Information](#page-85-4) and [Generate ECU Extract](#page-81-2).

ogy for the communication can be defined.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

produced during this activity can be used as a basis

[3.3.1.14](#page-266-0) for the mapping between different system views.

ment as sub-systems

be integrated on an ECU.

<span id="page-67-1"></span>**2.5.1 Overview**

<span id="page-67-2"></span>**2.5.1.1 Purpose**

<span id="page-67-3"></span>**2.5.1.2 Description**

[-System](#page-70-0).

already been pointed out in [2.1.2.](#page-38-3)

Generate System Extract

Generate ECU Extract

1..\*

0..\*

created as a basis for further refinement (See activity [Create ECU System De](#page-78-5)[scription](#page-78-5)). Atomic Software Components, additional ECUs, Networks and the resulting communication will be added during the refinement step in the activity

Develop System

<span id="page-68-1"></span>Design Custom Transformer

<span id="page-68-2"></span>Design Sub-System

1..\*

«nesting»

«nesting»

Define System Safety Information

Create ECU System Description

0..1

«input» 1

1 «nesting»

related and how they refer to artifacts describing the software.

<span id="page-68-3"></span><sup>14</sup>see chapter [2.5.5](#page-79-0) for [System Extract](#page-271-0) and chapter [2.5.6](#page-80-1) for [ECU Extract](#page-309-2)

«nesting»

Overall VFB ECU Extract

«nesting»

0..\*

[14](#page-68-3)

«output»

Generate ECU Extract

**Figure 2.24: Structure of Activity: Develop System**

Develop Sub-System

System Extract ECU Extract

«nesting»

**Figure 2.25: Structure of Activity: Develop Subsystem**

Figure [2.26](#page-69-1) shows how the major deliverables produced during these activities are

<span id="page-68-0"></span>**[TR\_METH\_01067] [Abstract System Description](#page-273-2) deliverable** dThe [Abstract](#page-273-2) [System Description](#page-273-2) extends the general [System Description](#page-270-0). The [System](#page-283-2)

69 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Define System Safety Information

0..1

«nesting»

«output» 1..\*

1..\*

«nesting»

«nesting»

«output»

«output»

«output»

[Design Sub-System](#page-80-3).c*[\(RS\\_METH\\_00208\)](#page-36-2)*

Design System

System Constraint Description

System

Abstract System Description

0..1

0..1

1

0..\*

«input»

«input»

«nesting»

«input»

AUTOSAR CP R23-11

System Extract

Transformer Design Bundle

Define System View Mapping

System Configuration Description

1..\*

1..\*

0..\*

0..\*

0..1

ECU Extract of VFB System

1

«aggregation»

ECU Flat Map

1 «aggregation»

[View Mapping](#page-283-2) maps the different views on the system together, e.g. different overall VFB systems (e.g. [Abstract System Description](#page-273-2) with [System Configura](#page-271-2)[tion Description](#page-271-2)), or the overall VFB system with the VFB System Extract de-

System

System Description

«extends»

Overall VFB System

1

1

«aggregation»

0..1

«aggregation»

Abstract System Description

Software

«aggregation»

**Figure 2.26: Overview on the different roles of deliverables based on System Description**

Note that all the deliverables based on the generic deliverable [System Description](#page-270-0) as well as the [ECU Extract](#page-309-2) consist of ARXML files that are using the meta-model element System as the root element, from where the other information can be traced

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Develop System

*Description* Develop the description of an overall AUTOSAR System as a basis to deliver System and/or ECU

5

70 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Description System Extract ECU Extract

ECU System

«extends»

VFB System Extract

1

0..1

0..1

«aggregation»

«aggregation»

System View Mapping

System Configuration

«aggregation»

«aggregation»

«aggregation»

Description «extends»

«extends»

scription.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

System Constraint Description

«extends»

<span id="page-69-1"></span>System Flat Map

down.

*Brief Description*

0..1

«aggregation»

0..1

0..1

*Activity* **Develop System**

<span id="page-69-0"></span>extracts.

*Relation Type Related Element Mult. Note*

0..\* The abstract System Description is an optional input for the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a

descriptions. But for the description of a legacy system,

System Description.

this input might be empty.

4

Consumes [Overall VFB System](#page-235-2) 0..1 Usually the System refers to elements of an overall VFB

0..1

1..\*

0..1

0..1

<span id="page-70-0"></span>**Table 2.17: Develop System**

1

0..1

**Table 2.18: Develop Sub-System**

71 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Develop System

*Description* Develop the description of a sub-system based on a given System Extract.

*Relation Type Related Element Mult. Note*

Consumes [System Extract](#page-271-0) 1 Produces [ECU Extract](#page-309-2) 1..\*

[Description](#page-78-5)

[Information](#page-85-4)

Aggregates [Design Sub-System](#page-80-3) 1..\* Aggregates [Generate ECU Extract](#page-81-2) 1..\*

*Activity* **Develop System** Consumes [Abstract System](#page-273-2)

Consumes [System Constraint](#page-271-1)

Produces [System Configuration](#page-271-2)

Aggregates [Define System Safety](#page-85-4)

Aggregates [Define System View](#page-266-1)

*Activity* **Develop Sub-System**

Aggregates [Create ECU System](#page-78-5)

Aggregates [Define System Safety](#page-85-4)

*Brief Description*

[Description](#page-273-2)

[Description](#page-271-1)

Produces [ECU Extract](#page-309-2) 1..\*

[Description](#page-271-2)

Produces [System Extract](#page-271-0) 0..\* Produces [Transformer Design Bundle](#page-284-1) 0..\*

[Information](#page-85-4)

Aggregates [Design Custom Transformer](#page-84-4) 0..\* Aggregates [Design System](#page-74-0) 1 Aggregates [Generate ECU Extract](#page-81-2) 1..\* Aggregates [Generate System Extract](#page-77-7) 0..\*

[Mapping](#page-266-1)

This Activity provides a rough outline of the design steps leading to an AUTOSAR [System Configuration Description](#page-271-2) and the system-specific part of the [Ab](#page-273-2)[stract System Description](#page-273-2), including its topology, deployment, communication

<span id="page-71-4"></span>**[TR\_METH\_01068] Inputs and Output of the [Design System](#page-74-0) activity** dThe design of an AUTOSAR [System Configuration Description](#page-271-2) and the system-specific part of the [Abstract System Description](#page-273-2) uses input information from a [Sys](#page-271-1)[tem Constraint Description](#page-271-1) and is based on an [Overall VFB System](#page-235-2) for the software part. Optionally, the [Abstract System Description](#page-273-2) that represents the functional view on the system can be used as an input. Please note that the inputs and output are depicted in the top-level activities which aggregates the activity [Design](#page-74-0)

The activity involves the creation of a [Topology](#page-279-2), [ECU Resources Description](#page-280-1)s, and the interconnection between ECU instances.c*[\(RS\\_METH\\_00078,](#page-36-1) [RS\\_METH\\_-](#page-36-4)*

<span id="page-71-6"></span>**[TR\_METH\_01069] Deployment of AUTOSAR Software Components** dThe AUTOSAR Software Components defined within the [VFB Top Level System Com-](#page-236-1)

<span id="page-71-5"></span>**[TR\_METH\_01070] Description of network signals** dThe required network signals are identified and a mapping is done to [System Signal](#page-281-2)s to implement the VFB. [System Signal Group](#page-281-3)s, are defined to keep certain signals grouped together for consistent transmission. [System Signal](#page-281-2)s are then defined and form the initial input

<span id="page-71-3"></span>**[TR\_METH\_01071] Description of design constraints** dDuring this stage, design constraints can also be defined [Mapping of Software Components to Im](#page-278-1)[plementations](#page-278-1), [Mapping of Software Components to ECUs](#page-277-2) and [Signal](#page-279-3) [Path Constraints](#page-279-3). These constraints serve many purposes including the ability for tools to use them to optimization a system, to interface with legacy ECUs, and to "lock" design decision between iterations.c*[\(RS\\_METH\\_00041,](#page-35-11) [RS\\_METH\\_00020,](#page-35-12)*

Note: The mapping of software components to implementations is optional and needed

<span id="page-71-7"></span>**[TR\_METH\_01155] Definition of serialization** dThere are two approaches possible for defining the serialization. The first approach provides the necessary information based on the network representation, the second approach based on implementation

72 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

only if those components are specifically required to be used in an ECU.

<span id="page-71-0"></span>**2.5.2 Design System**

<span id="page-71-1"></span>**2.5.2.1 Purpose**

<span id="page-71-2"></span>**2.5.2.2 Description**

*[00079,](#page-36-4) [RS\\_METH\\_00208\)](#page-36-2)*

*[RS\\_METH\\_00208\)](#page-36-2)*

[position](#page-236-1) are then deployed to the ECU instances.c*()*

to design the Communication.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

matrix, etc.

[System](#page-74-0).

data types. For details of these two approaches, please see [\[8,](#page-18-7) CP TPS System Tem-

<span id="page-72-1"></span>**[TR\_METH\_01156] Use case: Serialization based on network representation** dThe OEM defines the network representation on network signal (ISignal) level. This network representation is used by the [Serializer Transformer](#page-300-2) to create the byte stream. If not provided by the OEM, the Tier1s are free to choose implementation data types

<span id="page-72-2"></span>**[TR\_METH\_01157] Use case: Serialization based on implementation data types** dThe OEM defines the same implementation data types for the root software composition of communicating Ecu instances. These implementation data types are used by the [Serializer Transformer](#page-300-2) to create the byte stream. Tier1s are free to use arbitrary implementation data types for the application SW inside the root software

> Design Communication

**Figure 2.27: Structure overview: Design System**

73 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Design System

«nesting»

plate].c*()*

composition.c*()*

<span id="page-72-0"></span>**2.5.2.3 Workflow**

for the application software.c*()*

Set System Root

«nesting»

«SPEM\_Ta... Define System Variants (from Tasks)

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«SPEM\_Ta... Define PDU Gateway (from Tasks)

**Figure 2.28: Nesting relationship: Design System**

74 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«nesting»

«nesting»

Management

Define Transformation

«nesting»

Chain

«nesting»

«nesting»

(from Tasks) Define Network

«nesting»

Define Signal Gateway

«nesting»

«nesting»

«SPEM\_Ta... Define System Timing (from Tasks)

«nesting»

«nesting»

«nesting»

«nesting»

Assign Top Level Composition

«nesting»

«SPEM\_Ta... Define Signal Path Constraints (from Tasks)

«nesting»

«nesting»

«nesting»

«nesting»

«SPEM\_Ta... Define ECU Description (from Tasks)

«SPEM\_Ta... Define System Topology (from Tasks)

«SPEM\_Ta... Deploy Software Component (from Tasks)

«SPEM\_Ta... Generate or Adjust System Flat Map (from Tasks)

«SPEM\_Ta... Derive Communication Needs (from Tasks)

«SPEM\_Ta... Define Communication Matrix (from Tasks)

«SPEM\_Ta... Define Frames (from Tasks) «SPEM\_Ta... Define Signal PDUs (from Tasks) «SPEM\_Ta... Define TP (from Tasks)

Define Transformation Technology

Define E2E Transformer Technology

Define Secured PDUs

Design System

«nesting»

«SPEM\_Ta... Select Software Component Implementation (from Tasks)

> Design Communication

«SPEM\_Ta... Define RTE Fanout

«SPEM\_Ta... Deploy Software Component (from Tasks)

«input»

VFB Software Component Mapping Constraints

0..1

«SPEM\_Ta... Derive Communication Needs (from Tasks)

VFB Top Level System Composition

1

System Signal

1..\*

Set System Root

<span id="page-74-0"></span>**Figure 2.29: Detailed work flow for: Design System**

*Brief Description* Initial work to create a topology, map a VFB onto that topology and determine the ECU resources

5

75 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Design System

Signal Path Constraints

1

Topology

1

1

1

1

1

System Description Root Element

each ECU needs.

1

1

(from Tasks) System Flat Map

1

«SPEM\_Ta... Generate or Adjust System Flat Map

ECU Resources Description

1..\*

«SPEM\_Ta... Define Signal Path Constraints (from Tasks)

1..\*

Communication Layers

1

*Activity* **Design System**

1

«SPEM\_Ta... Define System Topology (from Tasks)

1

Assign Top Level Composition

«SPEM\_Ta... Define ECU Description (from Tasks)

AUTOSAR CP R23-11

Mapping of Software Components to ECUs

Data Mapping

1..\*

1..\*

1

1 1

1

4

The software components defined within the VFB Top Level System Composition are then deployed

The required network signals are identified and a mapping is done to System Signals to implement the VFB. System Signal Groups, are defined to keep certain signals grouped together for atomic

During this stage, design constraints can also be defined (Mapping of Software Components to Implementations, Mapping of Software Components to ECUs, Signal Path Constraint). These constraints serve many purposes including the ability for tools to use them to optimization a system,

Notes: The mapping of software components to implementations is optional and needed only if

transmission. System Signals are then defined and form the initial input to design the

to interface with legacy ECUs, and to "lock" design decision between iterations.

those components are specifically required to be used in an ECU.

1

1

1

1

1

1

<span id="page-75-0"></span>**Table 2.19: Design System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Design System

*Description* Describe all communication layers. and define the mapping of the triggering elements within the

it is possible to define them in an artifact separated from the Topology.

1

1

5

76 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Physical Channels to the communication connector ports for the individual ECUs.

Because the triggering elements are aggregated as splitable elements within the Physical Channels

*Description* The design of an AUTOSAR System involves the creation of a Topology, ECU Resources Descriptions, and the interconnection between ECU instances.

*Activity* **Design System**

Aggregates [Assign Top Level](#page-255-2)

Aggregates [Define Signal Path](#page-260-1)

Aggregates [Deploy Software](#page-257-1)

Aggregates [Derive Communication](#page-259-1) [Needs](#page-259-1)

Aggregates [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

Aggregates [Select Software Component](#page-264-1)

*Activity* **Design Communication**

Aggregates [Define Communication](#page-286-2) [Matrix](#page-286-2)

Aggregates [Define E2E Transformer](#page-294-2)

[Technology](#page-294-2)

Aggregates [Define Frames](#page-287-1) 1

*Brief Description*

to the ECU instances.

Communication Matrix.

*Relation Type Related Element Mult. Note*

[Composition](#page-255-2)

Aggregates [Define ECU Description](#page-256-1) 1

[Constraints](#page-260-1)

Aggregates [Define System Timing](#page-263-1) 1 Aggregates [Define System Topology](#page-256-2) 1 Aggregates [Define System Variants](#page-261-1) 1

[Component](#page-257-1)

Aggregates [Design Communication](#page-75-0) 1

[Implementation](#page-264-1)

*Relation Type Related Element Mult. Note*

Aggregates [Set System Root](#page-254-2) 1

4

1

1

1

**Table 2.20: Design Communication**

This Activity provides an extract of the system description for a specific sub-system.

System Extract

Generate a [System Extract](#page-271-0) which is a basis to develop a sub-system.

System Generate System Extract

--

--

 -

**Figure 2.30: Generate the System Extract**

The detailed tasks of [Generate System Extract](#page-77-7) are not modeled since they are considered as trivial - it just means to reduce the content of the input description to the

77 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input» «output» 1 0..\*

 

Configuration Description

*Activity* **Design Communication**

Aggregates [Define Transformation](#page-295-1) [Chain](#page-295-1)

Aggregates [Define Transformation](#page-294-3)

<span id="page-76-0"></span>**2.5.3 Generate System Extract**

<span id="page-76-1"></span>**2.5.3.1 Purpose**

<span id="page-76-2"></span>**2.5.3.2 Description**

<span id="page-76-3"></span>**2.5.3.3 Workflow**

subsystem in question.

[Management](#page-291-1)

Aggregates [Define PDU Gateway](#page-292-2) 1 Aggregates [Define RTE Fan-out](#page-293-1) 1 Aggregates [Define Secured PDUs](#page-289-1) 1 Aggregates [Define Signal Gateway](#page-293-2) 1 Aggregates [Define Signal PDUs](#page-288-1) 1 Aggregates [Define TP](#page-290-1) 1

[Technology](#page-294-3)

Aggregates [Define Network](#page-291-1)

*Activity* **Generate System Extract**

Consumes [System Configuration](#page-271-2)

described.

[Description](#page-271-2)

Produces [System Extract](#page-271-0) 0..\*

<span id="page-77-0"></span>**2.5.4 Create ECU System Description**

*Relation Type Related Element Mult. Note*

[tion](#page-272-0)s which are refined during the design of the sub-system.

[Description](#page-272-0).c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00208\)](#page-36-2)*

the [System View Mapping](#page-283-2).c*[\(RS\\_METH\\_00208\)](#page-36-2)*

Typical use-cases for this transformation steps are:

*Brief Description*

<span id="page-77-1"></span>**2.5.4.1 Purpose**

<span id="page-77-2"></span>**2.5.4.2 Description**

[tem Description](#page-272-0).

*[METH\\_00208\)](#page-36-2)*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Generate System Extract

*Description* Generate for further development, a System Extract which represents the description of a part of the

<span id="page-77-7"></span>1

**Table 2.21: Generate System Extract**

Based on a [System Extract](#page-271-0), this Activity creates [ECU System Descrip-](#page-272-0)

<span id="page-77-3"></span>**[TR\_METH\_01125] [Create ECU System Description](#page-78-5) activity** dBased on the delivered [System Extract](#page-271-0), the receiving organization creates one or more [ECU De](#page-272-0)[scriptions](#page-272-0). The [ECU Descriptions](#page-272-0) are used for designing the sub-system artifacts (See

From the methodological point of view there are two choices for creating the [ECU Sys-](#page-272-0)

<span id="page-77-4"></span>**[TR\_METH\_01126] Using the [System Extract](#page-271-0) as the structural basis for the ECU development** dThe [System Extract](#page-271-0) is taken as the structural basis for the ECU development. In this case the [System Extract](#page-271-0) becomes an [ECU System](#page-272-0)

<span id="page-77-5"></span>**[TR\_METH\_01127] Creating a new structure for the ECU development** dA new structure is created as a basis for the ECU development. The newly created [ECU](#page-272-0) [System Description](#page-272-0) is mapped to the initial [System Extract](#page-271-0). For this purpose the task [Define System View Mapping](#page-266-1) creates the initial [System View Map](#page-283-2)[ping](#page-283-2) artifact which is refined during the sub-system design.c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_-](#page-36-2)*

<span id="page-77-6"></span>**[TR\_METH\_01078] Mapping of different views** dThe different views are mapped by

78 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

activity [Design Sub-System](#page-80-3)).c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00208\)](#page-36-2)*

system (sub-system). This allows a start of work on ECU's even if the system is not completely

<span id="page-78-1"></span>• **[TR\_METH\_01079] Use Case: Substitution of existing components** dThe secondary organization has an existing software architecture. By software sharing some of the existing components are substituted by the delivered software

<span id="page-78-2"></span>• **[TR\_METH\_01080] Use Case: Mapping of requirements to the solution** dThe secondary organization develops one ECU for different primary organizations and therefore has to map the requirements of different primary organizations to

<span id="page-78-3"></span>• **[TR\_METH\_01081] Use Case: Reorganization of the software structure** dThe primary organization delivers a sub-system description which defines one ECU. The secondary organization decides to use two ECUs. Therefore the software structure has to be reorganized by the second organization.c*[\(RS\\_METH\\_00077,](#page-36-3)*

<span id="page-78-4"></span>• **[TR\_METH\_01082] Use Case: Description of changes between different versions of [System Description](#page-270-0)s** dAdditionally the mapping can be used to formally describe changes between different versions of [System Description](#page-270-0)s.c

System Extract ECU System Description

«output»

1..\*

Create ECU System Description

Define System View Mapping

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Create ECU System

**Figure 2.31: Create ECU System Description**

<span id="page-78-5"></span>5

79 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«nesting»

*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00079,](#page-36-4) [RS\\_METH\\_00208\)](#page-36-2)*

components.c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00079,](#page-36-4) [RS\\_METH\\_00208\)](#page-36-2)*

its solution.c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00079,](#page-36-4) [RS\\_METH\\_00208\)](#page-36-2)*

*[RS\\_METH\\_00079,](#page-36-4) [RS\\_METH\\_00208\)](#page-36-2)*

1 «input»

*Activity* **Create ECU System Description**

Description

<span id="page-78-0"></span>**2.5.4.3 Workflow**

*Brief Description*

4

valid ECU Extracts can be generated. The refinement of the System Extract is done using the ECU System Description. Therefore, this activity creates one or more ECU System Descriptions based on the System Extract. The sub-system artifacts are designed in the ECU System Description

From the methodological point of view there are two choices for creating the ECU System

1) The System Extract is taken as the structural basis for the ECU development. In this case the

2) A new structure is created as a basis for the ECU development. The newly created ECU System Description is mapped to the initial System Extract. For this purpose the task "Define System View

*Description* During the Develop Sub-System activity the supplier refines the received System Extract so that

0..\*

**Table 2.22: Create ECU System Description**

This Activity details a given [ECU System Description](#page-272-0) (previously created from

<span id="page-79-4"></span>**[TR\_METH\_01075] [Design Sub-System](#page-80-3) activity** dBased on the [ECU System De-](#page-272-0)

<span id="page-79-3"></span>**[TR\_METH\_01076] Collaboration between different organizations** dAdditionally, the software component structure of the [System Extract](#page-271-0)s, delivered by the primary organization can be transformed into a different structure by the receiving organization ([ECU System Description](#page-272-0)). In this case the [System Extract](#page-271-0) of the primary organization can be considered as a requirement and the sub-system of the receiving organization can be seen as a solution which has to fulfill the delivered requirements. Thus here again a mapping activity can be defined which maps the newly introduced solution sub-system to the provided requirement sub-system from the primary organi-

<span id="page-79-5"></span>**[TR\_METH\_01077] Transformation changes during the [Design Sub-System](#page-80-3) activity** dDuring this transformation the hierarchical SWC-structure can be changed, some SWCs can be replaced by other SWCs, some can remain in the resulting view.c

80 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[scription](#page-272-0), the description of a sub-system is defined.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

during the activity "Design Sub-System".

System Extract becomes an ECU System Description.

*Activity* **Create ECU System Description**

Description.

Consumes [System Extract](#page-271-0) 1 Produces [ECU System Description](#page-272-0) 1..\*

[Mapping](#page-266-1)

Aggregates [Define System View](#page-266-1)

<span id="page-79-0"></span>**2.5.5 Design Sub-System**

the delivered [System Extract](#page-271-0)).

zation.c*[\(RS\\_METH\\_00077,](#page-36-3) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-79-1"></span>**2.5.5.1 Purpose**

<span id="page-79-2"></span>**2.5.5.2 Description**

*[\(RS\\_METH\\_00208\)](#page-36-2)*

Mapping" is performed. *Relation Type Related Element Mult. Note*

This step can affect the [System View Mapping](#page-283-2). See [\[TR\\_METH\\_01078\]](#page-77-6).

included in this sub-system description.

<span id="page-80-0"></span>**2.5.5.3 Workflow**

because it is refined.

*Brief Description*

*Activity* **Design Sub-System**

<span id="page-80-1"></span>**2.5.6 Generate ECU Extract**

Configuration for specific ECU.

<span id="page-80-2"></span>**2.5.6.1 Purpose**

generated.

*Relation Type Related Element Mult. Note*

Finally all Atomic Software Components in the resulting sub-system scope are

Design Sub-System

ECU System Description

**Figure 2.32: Overview: Design Sub-System**

Note that the [ECU System Description](#page-272-0) appears as input and output of this Activity

As the detailed work flow for this Activity uses the same elements from the methodology library as the one described in [2.5.2.3,](#page-72-0) the breakdown into tasks is not modeled here.

*Description* Design the sub-system artifacts based on an ECU System Description which was previously created

Consumes [ECU System Description](#page-272-0) 1 System Extract as generated from the outer system.

**Table 2.23: Design Sub-System**

This Activity provides an extract of the System description for setting up an ECU

81 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produces [ECU System Description](#page-272-0) 1 System Extract refined during design of the

<span id="page-80-3"></span>from the delivered ECU Extract. It consists of the same tasks as the activity Design System. The description must be completed down to the ECU level, so that valid ECU extracts can be

corresponding sub-system with elements needed to

generate ECU Extract(s).

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Design Sub-System

1

1

«input» «output»

Generate an [ECU Extract](#page-309-2) basis for setting up the ECU configuration and further

«SPEM\_Ta... Extract ECU Topology (from Tasks)

ECU System Description

«nesting»

«input»

«nesting»

«SPEM\_Ta... Generate or Adjust ECU Flat Map (from Tasks)

0..1 1..\*

1

«output»

Extract ECU Rapid Prototyping Scenario

<span id="page-81-2"></span>**Figure 2.33: Generate the ECU Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Generate Ecu Extract *Brief Description* Generate the ECU Extract out of the System Description in order to be delivered for integration for

*Description* Generate the ECU extract which is a basis for setting up the ECU configuration and further

5

82 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

further development on ECU level.

development on ECU level.

or a ECU System Description.

«nesting»

«nesting»

«nesting»

«SPEM\_Ta... Flatten Software Composition (from Tasks)

«SPEM\_Ta... Extract the ECU Communication (from Tasks)

It can be generated either from a full system (System Configuration Description), a System Extract

«output»

ECU Flat Map

1

«input»

ECU Extract of Topology

«inoutput» <sup>1</sup>

<span id="page-81-0"></span>**2.5.6.2 Description**

<span id="page-81-1"></span>**2.5.6.3 Workflow**

System Configuration Description

«input»

0..1

development on ECU level.

Generate ECU Extract

«output»

1

System Extract

«input»

0..1

ECU Extract

*Activity* **Generate ECU Extract**

AUTOSAR CP R23-11

ECU Extract for Communication

ECU Extract of Rapid Prototyping Scenario

«output»

«output»

«output»

1

1

1

ECU Extract of VFB System

1..\*

ECU Extract of Data Mapping

4

0..1

1

1

1

1

1

**Table 2.24: Generate ECU Extract**

This Activity specifies the functional aspects of a transformation technology used

Transformer enable AUTOSAR systems to use a data transformation mechanism to linearize and transform data. They can be concatenated to transformer chains and are executed by the RTE for inter-ECU communication which is configured to be trans-

The transformation technology (which transformer should be used for which communication) is defined in the context of the [Design Communication](#page-75-0) activity (task [De](#page-294-3)[fine Transformation Technology](#page-294-3)). For the transformation of communication data standardized transformers (e.g. SOME/IP transformer) or custom transformers

<span id="page-82-3"></span>**[TR\_METH\_01130] [Design Custom Transformer](#page-84-4) activity** dIn case of custom transformers the [Design Custom Transformer](#page-84-4) activity has to be performed to

83 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Activity* **Generate ECU Extract**

Consumes [System Configuration](#page-271-2)

Aggregates [Extract ECU Rapid](#page-308-1)

Aggregates [Extract the ECU](#page-305-1)

Aggregates [Flatten Software](#page-304-0)

Aggregates [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

Predecessor [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

<span id="page-82-0"></span>**2.5.7 Design Custom Transformer**

for the serialization of selected system signals.

<span id="page-82-1"></span>**2.5.7.1 Purpose**

<span id="page-82-2"></span>**2.5.7.2 Description**

formed.

can be used.

*Relation Type Related Element Mult. Note*

Consumes [ECU System Description](#page-272-0) 0..1

[Description](#page-271-2)

Consumes [System Extract](#page-271-0) 0..1 Produces [ECU Extract](#page-309-2) 1

Aggregates [Extract ECU Topology](#page-301-3) 1

[Communication](#page-305-1)

[Composition](#page-304-0)

[Prototyping Scenario](#page-308-1)

define the functional specification of the custom transformation mechanism ([Cus](#page-285-3)[tom Transformer Specification](#page-285-3)) and the corresponding configuration parameters ([BSW Module Vendor- Specific Configuration Parameter Defini](#page-370-2)[tion](#page-370-2)). The [Design Custom Transformer](#page-84-4) activity is done during the [Develop](#page-69-0) [System](#page-69-0) activity because it produces a definition what a transformer does and there-

The specified transformer is then implemented ([Develop Basic Software](#page-86-2)) and can be used in the [Design Communication](#page-75-0) activity. There, inter-ECU communi-

<span id="page-83-0"></span>**[TR\_METH\_01131] Output of [Design Custom Transformer](#page-84-4) activity** dThe [Design Custom Transformer](#page-84-4) activity shall result in a set of complete and unambiguous written [Custom Transformer Specification](#page-285-3)s and the corresponding [BSW Module Vendor- Specific Configuration Parameter Def](#page-370-2)[inition](#page-370-2). A specification of a specific transformer shall adhere to [\[9,](#page-18-8) CP SWS BSW

• Functional specification of the transformer. See [\[10,](#page-18-9) CP ASWS Transformer Gen-

• Definition of Development Errors, Production Errors and Extended Production

• Extension of the transformer EcuC if necessary for the specific transformer

84 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

fore significantly affects the corresponding communication.c*[\(RS\\_METH\\_00077\)](#page-36-3)*

cation can be marked for being transformed.

General] and [\[10,](#page-18-9) CP ASWS Transformer General].

eral] for details. The most important issue are:

**–** Specification of the transformers output

A specification of a transformer shall contain:

**–** Transformer class

**–** Transformer errors

Errors.

c*[\(RS\\_METH\\_00077\)](#page-36-3)*

• Transformer APIs

Transformer Design Bundle

<span id="page-84-0"></span>**2.5.7.3 Workflow**

*Brief Description*

<span id="page-84-2"></span>**2.5.8.1 Purpose**

<span id="page-84-3"></span>**2.5.8.2 Description**

detailed tasks see chapter [2.14\)](#page-146-0).

Design Custom Transformer

«output» 1

Create Transformer Specification Define Vendor Specific

<span id="page-84-4"></span>**Figure 2.34: Design Custom Transformer activity**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Design Custom Transformer

corresponding parameter definition is specified. The creation of the functional specification of the

This activity is performed only if a custom transformer for the communication is required.

*Description* In this activity the functional specification of the custom transformer module is created and the

1

1

**Table 2.25: Design Custom Transformer**

In this activity, the safety information at system or sub-system level is defined. Obviously, the safety information defined in previous development stages is detailed. (For

85 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Transformer can be seen as a part of the communication design.

«nesting» «nesting»

Module Definition

*Activity* **Design Custom Transformer**

*Relation Type Related Element Mult. Note*

Produces [Transformer Design Bundle](#page-284-1) 1

[Specification](#page-267-1)

<span id="page-84-1"></span>**2.5.8 Define System Safety Information**

This Activity allows specifying safety information at system level.

[Module Definition](#page-350-1)

Aggregates [Create Transformer](#page-267-1)

Aggregates [Define Vendor Specific](#page-350-1)

System Safety Extensions

Define System Safety Information

**Figure 2.35: Define System Safety Information**

«input» «output»

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::Develop System

refined or completed in further development phases.

*Description* In this activity, the safety information at system level is defined. The safety information can be

<span id="page-85-4"></span>1

**Table 2.26: Define System Safety Information**

This Activity provides an overall use case how to the develop AUTOSAR Basic

86 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Define Safety Information

<span id="page-85-0"></span>**2.5.8.3 Workflow**

System Description

VFB Safety Extensions

Software Component Safety

Extends [Define Safety Information](#page-150-2)

<span id="page-85-1"></span>**2.6 Develop Basic Software**

<span id="page-85-2"></span>**2.6.1 Overview**

<span id="page-85-3"></span>**2.6.1.1 Purpose**

Software.

Consumes [Software Component](#page-208-1)

*Activity* **Define System Safety Information**

«input»

*Brief Description* Defines all required safety information at system level.

*Relation Type Related Element Mult. Note*

[Safety Extensions](#page-208-1)

Consumes [System Description](#page-270-0) 1 Consumes [VFB Safety Extensions](#page-207-2) 1 Produces [System Safety Extensions](#page-208-2) 1

«input»

Extensions

Design Basic Software

«nesting»

<span id="page-86-2"></span>Generate BSW Module Prebuild Data Set

**Figure 2.36: Nesting relationship: Develop Basic Software**

*Description* Describes the overall activities to develop Basic Software, starting from the design down to delivery

5

87 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

In case of custom transformer module development, the Transformer Design Bundle containing the functional specification and the parameter definition is taken as a basis for all required activities.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BSW::develop\_bsw

«nesting»

Define BSW Entries

Define Vendor Specific Module Definition

«nesting»

«nesting»

Define BSW Interfaces

Define BSW Behavior

> Generate BSWM Contract Header Files

Implement a BSW Module

Develop BSW Module Generator

Define BSW Module Timing

Compile BSW Core Code

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Define BSW Types

«nesting»

Develop BSW Module

1..\*

«predecessor»

1

<span id="page-86-0"></span>**2.6.1.2 Description**

BSW Standard Package

Transformer Design Bundle

0..\*

«nesting»

«nesting»

Develop Basic Software

«output»

1..\*

«input»

1

BSW Module Delivered Bundle

*Activity* **Develop Basic Software**

of modules.

Consumes [BSW Standard Package](#page-361-0) 1

*Relation Type Related Element Mult. Note*

*Brief Description*

<span id="page-86-1"></span>**2.6.1.3 Workflow**

«input»

4

1..\*

**Table 2.27: Develop Basic Software**

This Activity provides a rough outline for the Basic Software design for an ECU or

<span id="page-87-4"></span>**[TR\_METH\_01083] [Design Basic Software](#page-89-4) activity** dDesign the Basic Software for an ECU or a set of ECUs. This shall result in a set of complete and unambiguous

Note that existing descriptions, especially standardized ones, can be reused, eventu-

<span id="page-87-3"></span>**[TR\_METH\_01084] Separation of design and development of basic software** dThis Activity is conceptually separated from [Develop BSW Module](#page-92-3), because it might be performed by a [Basic Software Designer](#page-190-0) responsible for the complete Basic Software Design on a given ECU, which may be different in general from the Basic Software Module Developer who develops or delivers the single modules.c*[\(RS\\_-](#page-35-2)*

88 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Basic Software Module Description](#page-371-2)s.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

ally setting only optional elements or user specific extension.

*Activity* **Develop Basic Software**

Produces [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

• [Design Basic Software](#page-89-4)

• [Develop BSW Module](#page-92-3)

It consists of two parts:

<span id="page-87-0"></span>**2.6.2 Design BSW**

<span id="page-87-2"></span>**2.6.2.2 Description**

<span id="page-87-1"></span>**2.6.2.1 Purpose**

a set of ECUs.

*[METH\\_00018\)](#page-35-2)*

Consumes [Diagnostic System Extract](#page-199-0) 0..\* Consumes [Transformer Design Bundle](#page-284-1) 0..\*

Produces [Diagnostic System Extract](#page-199-0) 0..\* Aggregates [Design Basic Software](#page-89-4) 1 Aggregates [Develop BSW Module](#page-92-3) 1..\*

BSW Design Bundle

Basic Software Entries

1

Basic Software

«output» <sup>1</sup>

«output» 1

«input»

«output» 1

BSW Module Vendor-Specific Configuration Parameter Definition

Design Basic Software

«nesting»

**Figure 2.37: Nesting Relationship : Design Basic Software**

«input»

«input»

1

1

«input»

**Figure 2.38: Design Basic Software**

89 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSW Types

«input»

0..1 «input»

Description

1 «input»

BSW Standard Package

«inoutput»

0..1

0..1

0..1

«aggregation»

AUTOSAR Standardized ECU Configuration Parameter Definition

1

Define BSW Entries Define BSW Interfaces Define Vendor Specific Module Definition

Define BSW Entries

Define BSW Interfaces

Module Description ECU Resources

Define Vendor Specific Module Definition

«nesting» «nesting»

«output» 1..\*

<span id="page-88-0"></span>**2.6.2.3 Workflow**

Define BSW Types

Define BSW Types

«input»

BSW Standard Package

1«input»

«nesting»

*Activity* **Design Basic Software**

extension.

Consumes [BSW Standard Package](#page-361-0) 1 Produces [BSW Design Bundle](#page-363-2) 1..\* Aggregates [Define BSW Entries](#page-348-1) 1 Aggregates [Define BSW Interfaces](#page-349-1) 1 Aggregates [Define BSW Types](#page-347-2) 1

[Module Definition](#page-350-1)

cluster development prior to an ECU integration.

completely generated at integration time.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

Aggregates [Define Vendor Specific](#page-350-1)

<span id="page-89-0"></span>**2.6.3 Develop BSW Module**

<span id="page-89-1"></span>**2.6.3.1 Purpose**

<span id="page-89-2"></span>**2.6.3.2 Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BSW::develop\_bsw

Developer who develops and/or delivers the single modules.

*Description* Design the Basic Software for an ECU or a set of ECUs. This shall result in a set of complete and

1

**Table 2.28: Design Basic Software**

This Activity provides a rough outline for a single Basic Software module or BSW

<span id="page-89-3"></span>**[TR\_METH\_01085] [Develop BSW Module](#page-92-3) activity** dTo develop the core code (i.e. the code not generated during integration) of a single BSW module or BSW cluster prior to ECU integration. This Activity focuses on the tasks which are common for most BSW modules. It is not valid for those modules (RTE, BSW Scheduler) which are

90 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-89-4"></span>unambiguous Basic Software Module Description. Note that existing descriptions, especially standardized ones, can be reused, eventually setting only optional elements or user specific

This activity is conceptually separated from the activity Develop Basic Software Module, because it might be performed by a Basic Software Designer responsible for the complete Basic Software Design on a given ECU, which may be different (in general) from the Basic Software Module

*Brief Description* Design the Basic Software for an ECU or a set of ECUs.

*Relation Type Related Element Mult. Note*

BSW Module Delivered Bundle

Compile BSW Core Code

Develop BSW Module Generator

«nesting»

«nesting»

«output» 1

Generate BSW Module Prebuild Data Set

Develop BSW Module

«nesting»

**Figure 2.39: Nesting relationship : Develop Basic Software Module**

91 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-90-0"></span>**2.6.3.3 Workflow**

Define BSW Behavior

BSW Standard Package

BSW Design Bundle

«nesting»

«input»

«input»

1..\*

1

«nesting»

«nesting»

Define BSW Module Timing

> Generate BSWM Contract Header

Files Implement a BSW

Module

«nesting»

«output» 1

Generate BSW Module Prebuild Data Set

0..1

1

0..1 «input»

«output»

«output»

0..1

Basic Software Module Core Header

1

Basic Software Module Core Source Code

Define BSW Behavior

1

Basic Software Module Description

1

«input»

1

1

Generate BSWM Contract Header Files

«input»

0..1

BSW Standard Package

0..1

1

0..1

Define BSW Module Timing

> Basic Software Module Interlink Header

«input» 0..1

1

«output»

1

1

0..\* «input»

BSW Module Vendor-Specific Configuration Parameter Definition

Implement a BSW Module

1

Basic Software Module Timing

0..1

«input» 1

Basic Software Module Implementation Description

1

Develop BSW Module

**Figure 2.40: Develop Basic Software Module**

92 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

Build Action Manifest

Generator BSW Module

«output» 1

Basic Software Module Internal Behavior

1

«output» 1

1

1

1

«input» 1

«input»

AUTOSAR CP R23-11

BSW RTE Prebuild Configuration Header

«input»

1

Compile BSW Core Code

> «output» 1

Basic Software Module Object Code

Generator

*Activity* **Develop BSW Module**

Produces [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Aggregates [Develop BSW Module](#page-356-1)

Aggregates [Generate BSW Module](#page-360-2)

Aggregates [Generate BSWM Contract](#page-353-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BSW::develop\_bsw

1

1

1

1

**Table 2.29: Develop BSW Module**

In this chapter, the integration for an [EcuInstance](#page-448-0) is described (note that an [EcuIn](#page-448-0)[stance](#page-448-0) represents a single instantiation of a Classic Platform stack that may run di-

<span id="page-92-2"></span>**[TR\_METH\_01086] [Integrate Software for ECU](#page-96-0) activity** dThe main activities include configuring and/or generating the BSW modules (including the RTE) and building the executable. The BSW configuration can be done during different steps of development. The detailed use cases for these different ways of configuration are introduced

93 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

later in the chapter, thanks to the Configuration Classes definition :

<span id="page-92-3"></span>To develop the core code (i.e. the code not generated during integration) of a single BSW module or BSW cluster prior to ECU integration including vendor specific configuration parameters and module generators. This activity focuses on the tasks which are common for most BSW modules. It is not valid for those modules (RTE, BSW Scheduler) which are completely generated at integration time.

*Brief Description* Develop a single BSW module or BSW cluster prior to ECU integration. *Description* Develop a single BSW module or BSW cluster prior to ECU integration.

*Relation Type Related Element Mult. Note*

Consumes [BSW Design Bundle](#page-363-2) 1..\* Consumes [BSW Standard Package](#page-361-0) 1

Aggregates [Compile BSW Core Code](#page-358-1) 1 Aggregates [Define BSW Behavior](#page-351-1) 1 Aggregates [Define BSW Module Timing](#page-352-1) 1

[Generator](#page-356-1)

[Prebuild Data Set](#page-360-2)

[Header Files](#page-353-1)

Aggregates [Implement a BSW Module](#page-354-1) 1 Predecessor [Design Basic Software](#page-89-4) 1 Predecessor [Design Basic Software](#page-89-4) 1

<span id="page-92-0"></span>**2.7 Integrate Software for ECU**

rectly on the physical ECU, or under a hypervisor).

<span id="page-92-1"></span>**2.7.1 Description**

• Pre-compile time

• Post-build time

• Link time

c*[\(RS\\_METH\\_00062\)](#page-35-13)*

This Activity is showing the high level view how to integrate AUTOSAR Software for

<span id="page-93-4"></span>**[TR\_METH\_01087] Scope of [Integrate Software for ECU](#page-96-0) activity** dThe devel-

In addition, the optional activity [Model ECU Timing](#page-103-5) is shown. The ECU timing model depends on ECU configuration details (BSW and RTE), but the results shall help to

The ECU configuration plays a significant role during the integration of the software for an ECU. The relevant workflow is depicted in figure [2.42](#page-96-1)[15](#page-93-6). All three activities ([Prepare ECU Configuration](#page-98-1), [Configure BSW and RTE](#page-100-1), [Generate BSW](#page-108-3) [and RTE](#page-108-3)) use the work product [ECU Configuration Values](#page-424-1) which contains (i.e. references) all the configuration information for all BSW modules on the ECU. In order to better understand the three different activities an introduction to configuration

One can measure resources used by the various BSW modules and applications and save that information within the [Basic Software Module Implementation De-](#page-372-2)

One can also generate an [A2L File](#page-432-3) processing the [Generate A2L](#page-416-1) task at this point.

<span id="page-93-5"></span>**[TR\_METH\_01114] Input sources for ECU Configuration** dECU Configuration has two input sources. First of all, all configuration that must be agreed across ECUs is defined in the System Configuration, which results in a [System Configuration](#page-271-2)

<span id="page-93-6"></span><sup>15</sup>In order to be more comprehensible, this figure hides some outputs of the activity [Generate BSW](#page-108-3)

94 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

optimize the configuration in an iterative approach.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

[scription](#page-372-2) or [Atomic Software Component Implementation](#page-338-1).

[Description](#page-271-2) (and the resulting [ECU Extract](#page-309-2) for the individual ECUs).

[and RTE](#page-108-3). For more details see the outputs of all aggregated tasks.

opment of an [EcuInstance](#page-448-0) consists of four main activities:

• [Prepare ECU Configuration](#page-98-1)

• [Configure BSW and RTE](#page-100-1)

• [Generate BSW and RTE](#page-108-3)

• [Build Executable](#page-110-1)

classes is given in chapter [2.7.9.](#page-110-0)

<span id="page-93-3"></span>**2.7.2.2.1 Inputs to ECU Configuration**

<span id="page-93-0"></span>**2.7.2 Overview**

<span id="page-93-1"></span>**2.7.2.1 Purpose**

<span id="page-93-2"></span>**2.7.2.2 Description**

an ECU.

Secondly, the ECU BSW is built using BSW modules. The specifics of these module implementation are defined in the BSW Module descriptions covered by the [BSW](#page-365-0)

The latter is described in [\[11,](#page-18-10) CP TPS BSW Module Description Template] in more

ECU Configuration can only be started once a plausible [System Configura](#page-271-2)[tion Description](#page-271-2) and the corresponding [ECU Extract](#page-309-2) has been generated (see figure [2.42\)](#page-96-1). Details on the [System Configuration Description](#page-271-2) can be found

The [System Configuration Description](#page-271-2) contains all relevant system-wide con-

• Communication systems interconnecting those ECUs and their configuration

• Communication matrices (frames sent and received) for those communication

• Definition of Software Components with their ports and interfaces and connections (defined in the SWC Description and referenced in the [System Configu-](#page-271-2)

The [ECU Extract](#page-309-2) is a description in the same format as the [System Configura](#page-271-2)[tion Description](#page-271-2), but with only those elements included that are relevant for the

The [ECU Extract](#page-309-2) only defines the configuration elements that must be agreed between ECUs. In order to generate a working executable that runs on the ECU, much

The remaining part of the configuration is about configuring all BSW modules within the ECU. Typical BSW modules within an ECU can be: RTE, Com, Can, OS, NVRAM etc. There are also dependencies between BSW modules to consider when configuring the

95 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Module Delivered Bundle](#page-365-0).c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

detail. The concept of the [ECU Extract](#page-309-2) is depicted below:

**ECU Extract**

figuration, such as

systems

ECU.

<span id="page-94-1"></span><sup>16</sup>see figure [2.42](#page-96-1)

in [\[8,](#page-18-7) CP TPS System Template].

• ECUs present in the system

[ration Description](#page-271-2)).

• Mapping of SWCs to ECUs

configuration of one specific ECU.

<span id="page-94-0"></span>**2.7.2.2.2 ECU Configuration Value description**

more configuration information must be provided.

AUTOSAR CP R23-11

[16](#page-94-1)

Prepare ECU Configuration

Configure BSW and RTE

Update ECU Configuration

Model ECU Timing

Generate BSW and RTE

Build Executable

When the configuration is done, the generation of configuration data takes place. I.e. there are both configuration editors and configuration generators involved in the pro-

In order to obtain consistency within the overall configuration of the ECU, AUTOSAR has defined a single format, the ECU Configuration Value description to be used for all BSW modules within an ECU. Both configuration editors and configuration generators are working toward ECU Configuration Value descriptions. In the AUTOSAR Methodology the ECU Configuration Value descriptions is represented by the artifact

<span id="page-95-1"></span>**[TR\_METH\_01116] ECU Configuration Value description contains the configuration of all BSW modules in a single ECU** dThis one description ([ECU Configura](#page-424-1)[tion Values](#page-424-1)) collects the complete configuration of BSW modules in a single ECU. Each module generator may then extract the subset of configuration data it needs from

> Diagnostic ECU Extract

0..1

«nesting»

«nesting»

«nesting»

**Figure 2.41: Integrate Software for ECU Overview**

96 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«nesting»

«nesting»

«nesting»

cess.

[ECU Configuration Values](#page-424-1).

that single format.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

BSW Module Delivered Bundle

1..\*

«input»

Integrate Software for ECU

«output»

«input»

ECU Software Delivered

1

ECU Extract Delivered Atomic Software

«input»

«input»

1

Components

1..\*

<span id="page-95-0"></span>**2.7.2.3 Workflow**

Generate BSW and RTE

«output»

«output»

«output»

<span id="page-96-1"></span><span id="page-96-0"></span>Configure BSW and RTE

**Figure 2.42: ECU Configuration Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

*Description* This activity contains all typical sub-activities required to integrate the software components and

1..\*

1..\*

**Table 2.30: Integrate Software for ECU**

97 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU in this context means ECUInstance, one "ECU Delivered" will be needed for each

«inoutput» 1

1 «input»

ECU Configuration Values

1

ECU Extract Prepare ECU

*Activity* **Integrate Software for ECU**

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumes [Delivered Atomic Software](#page-335-0)

modules on an EcuInstance.

Consumes [Diagnostic ECU Extract](#page-199-1) 0..1 complete DE:

*Relation Type Related Element Mult. Note*

ECUInstance.

[Components](#page-335-0)

Consumes [ECU Extract](#page-309-2) 1 Produces [ECU Software Delivered](#page-420-1) 1 Aggregates [Build Executable](#page-110-1) 1 Aggregates [Configure BSW and RTE](#page-100-1) 1 Aggregates [Generate BSW and RTE](#page-108-3) 1 Aggregates [Model ECU Timing](#page-103-5) 1 Aggregates [Prepare ECU Configuration](#page-98-1) 1 Aggregates [Update ECU Configuration](#page-102-1) 1

1..\* «input»

«input» 1

BSW Module Delivered Bundle

*Brief Description*

Configuration

«output»

AUTOSAR CP R23-11

BSW Module Configuration Data Source Code

BSW Module Configuration Header File

1

1

1

RTE Source Code

<span id="page-97-0"></span>**2.7.3 Prepare ECU Configuration**

<span id="page-97-2"></span>**[TR\_METH\_01088] [Prepare ECU Configuration](#page-98-1) activity** dDuring the [Prepare](#page-98-1) [ECU Configuration](#page-98-1) activity, the information available in [ECU Extract](#page-309-2) for the specific ECU is extended by implementing the Service Needs required by the Software Components and BSW Modules and by including their initial configurations as provided in the [BSW Module Preconfigured Configuration](#page-369-2) or [BSW Module](#page-369-3) [Recommended Configuration](#page-369-3). The result of this activity is the base ECU Con-

In addition, the [BSW Module Vendor- Specific Configuration Parameter](#page-370-2) [Definition](#page-370-2), which defines all possible configuration parameters and their structure, is incorporated into the ECU Configuration. This is necessary because the output ECU Configuration has a flexible structure which does not define a fixed number

<span id="page-97-3"></span>**[TR\_METH\_01117] BSW implementation shall be chosen for each BSW module that is present in the ECU** dFor each BSW module that shall be present in the ECU, the implementation must be chosen. This is done by referencing the BSW Module description delivered with the BSW module ([BSW Module Delivered Bundle](#page-365-0)).c

The rules that must be followed when building the base ECU Configuration Value

98 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

of configuration parameters a priori.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

description are available in [\[12\]](#page-18-11) chapter 4.2.

<span id="page-97-1"></span>**2.7.3.1 Description**

figuration.

*[\(RS\\_METH\\_00208\)](#page-36-2)*

Generate Base Ecu Configuration

Postbuild Variant Set

«nesting»

Predefined Variant

ECU Configuration Values

«output»

1

Prepare ECU Configuration

«input»

«input»

«inoutput»

«output»

**Figure 2.43: Prepare ECU Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

1..\*

1

1

**Table 2.31: Prepare ECU Configuration**

99 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

1

Define Integration Variant

«nesting»

<span id="page-98-1"></span>Evaluated Variant Set

«output» 0..1

*Description* Initial actions required to create the initial ECU Configuration.

*Relation Type Related Element Mult. Note*

Consumes [Diagnostic ECU Extract](#page-199-1) 0..1 Consumes [ECU Extract](#page-309-2) 1 Produces [ECU Configuration Values](#page-424-1) 1 Aggregates [Define Integration Variant](#page-381-1) 1

[Configuration](#page-382-1)

<span id="page-98-0"></span>**2.7.3.2 Workflow**

ECU Extract

1

1

1 «input»

«input»

*Activity* **Prepare ECU Configuration**

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Aggregates [Generate Base Ecu](#page-382-1)

Predecessor [Refine Rapid Prototyping](#page-418-1) [Scenario](#page-418-1)

*Brief Description*

0..1

0..1

«input»

Diagnostic ECU Extract

<span id="page-99-0"></span>**2.7.4 Configure BSW and RTE**

<span id="page-99-2"></span>**[TR\_METH\_01089] [Configure BSW and RTE](#page-100-1) activity** dOnce there is a base ECU Configuration, the complete configuration can be performed. This is mainly editing work on the ECU Configuration which is typically supported by an editing tool. In practice this will require iterations and/or parallel work to configure the RTE and all

The methodology does not prescribe a certain order of these configuration steps. The ECU Configuration description (e.g. [ECU Configuration Values](#page-424-1)) which was produced by one activity can be read by another activity (e.g. [Configure RTE](#page-388-1) generates a description and [Configure Com](#page-397-1) reads this). Usually the configuration activities for the BSW modules (e.g. COM and OS) read and write the ECU Configuration.

<span id="page-99-3"></span>**[TR\_METH\_01090] [Configure RTE](#page-388-1) task** dThe [Configure RTE](#page-388-1) task is more complex as this additionally needs all the [Atomic Software Component Implemen](#page-338-1)[tation](#page-338-1)s required for that ECU. Whenever these change, e.g. because software components have been moved to or from other ECUs, or simply another implementation of a software component has been selected, the [Configure RTE](#page-388-1) task must be repeated

100 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

participating BSW modules.c*[\(RS\\_METH\\_00020,](#page-35-12) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-99-1"></span>**2.7.4.1 Description**

as well.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

«nesting»

«nesting»

«nesting»

<span id="page-100-0"></span>**2.7.4.2 Workflow**

«nesting»

«nesting»

«nesting»

«nesting»

Configure ECUC

Configure Memmap Allocation

Configure OS

Configure RTE

Configure Watchdog Manager

> Configure Mode Management

*Brief Description*

Configure Diagnostics

*Activity* **Configure BSW and RTE**

Aggregates [Configure IO Hardware](#page-398-1)

Configure BSW and RTE

«nesting»

«nesting» «nesting»

«nesting»

«nesting» «nesting»

«nesting»

<span id="page-100-1"></span>Configure NvM

*Description* All the tasks used to configure the Basic Software Modules on an ECU.

*Relation Type Related Element Mult. Note*

Aggregates [Configure Com](#page-397-1) 1 Aggregates [Configure Diagnostics](#page-393-1) 1 Aggregates [Configure ECUC](#page-385-0) 1

[abstraction](#page-398-1)

Configure IO Hardware abstraction

**Figure 2.44: Configure BSW and RTE**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

1

5

101 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

AUTOSAR CP R23-11

Create Service Component

Connect Service Component

Configure Transformer

Configure Com

Configure MCAL

on the data to be stored in NvM, the task Configure Diagnostics is assumed to precede the task Configure

4

1

1

Aggregates [Configure NvM](#page-392-1) 1 Since the configuration of the DEM usually has impact

1

1

**Table 2.32: Configure BSW and RTE**

In a post-build scenario, there are two loadable files generated in the end - one of them containing the application software, basic software and the pre-compile and link time configuration of the basic software (referred to as [ECU Executable](#page-431-2)) and the other one containing only the post-build time configuration of the basic software ([BSW](#page-445-2) [Module Configuration Data Loadable to ECU Memory](#page-445-2)). These two loadable files represent the initial configuration. This initial configuration can be updated in post-build time by generating two new loadable files. In this update, the [ECU Exe-](#page-431-2)

<span id="page-101-2"></span>**[TR\_METH\_01151] [Update ECU Configuration](#page-102-1) activity** dThe update of the [BSW Module Configuration Data Loadable to ECU Memory](#page-445-2) is usually done by importing the updated EcuExtract containing the needed post-build updates to the ECU configuration tool which already contains the initial ECU configuration. Based on these updates in the EcuExtract and everything else from the initial ECU configuration, an updated ECU configuration shall be created (therefore we have both input and output relations between the [ECU Configuration Values](#page-424-1) and the [Update ECU](#page-102-1)

102 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[Configuration](#page-102-1) activity).c*[\(RS\\_METH\\_00062,](#page-35-13) [RS\\_METH\\_00208\)](#page-36-2)*

NvM.

*Activity* **Configure BSW and RTE**

Aggregates [Configure Memmap](#page-177-1)

Aggregates [Configure Watchdog](#page-390-1)

<span id="page-101-0"></span>**2.7.5 Update ECU Configuration**

<span id="page-101-1"></span>**2.7.5.1 Description**

[cutable](#page-431-2) is not modified.

Aggregates [Connect Service](#page-396-1)

Aggregates [Configure Mode](#page-391-1)

Aggregates [Configure MCAL](#page-399-1) 1

[Allocation](#page-177-1)

[Management](#page-391-1)

Aggregates [Configure OS](#page-387-0) 1 Aggregates [Configure RTE](#page-388-1) 1 Aggregates [Configure Transformer](#page-400-1) 1

[Manager](#page-390-1)

[Component](#page-396-1)

Aggregates [Create Service Component](#page-394-1) 1 Predecessor [Prepare ECU Configuration](#page-98-1) 1 In/out [ECU Configuration Values](#page-424-1) 1

«inoutput» 1

Generate Updated ECU Configuration

«nesting»

Postbuild Variant Set

Predefined Variant

1

«inoutput» 0..\*

Define Integration Variant

«output» 0..1

«input»

0..1 «input»

«input»

*Activity* **Update ECU Configuration**

Aggregates [Generate Updated ECU](#page-382-2)

Consumes [Diagnostic ECU Extract](#page-199-1) 0..1 Consumes [ECU Extract](#page-309-2) 1 Aggregates [Define Integration Variant](#page-381-1) 1

[Configuration](#page-382-2)

*Brief Description* Tasks required to create the updated ECU Configuration. *Description* Tasks required to create the updated ECU Configuration. *Relation Type Related Element Mult. Note*

«input»

«input»

<span id="page-102-1"></span>Evaluated Variant Set

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

1

**Table 2.33: Update ECU Configuration**

103 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Figure 2.45: Update ECU Configuration**

«output»

«nesting»

Update ECU Configuration

<span id="page-102-0"></span>**2.7.5.2 Workflow**

ECU Extract

Diagnostic ECU Extract

1

1

0..1

1

AUTOSAR CP R23-11

ECU Configuration Values

ECU Timing

1

Model ECU Timing

«output»

Define ECU Timing

«nesting»

«input»

1..\*

ECU Service Connectors

<span id="page-103-5"></span>**Figure 2.46: Model ECU Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

*Description* ECU timing model depends on ECU configuration data (BSW and RTE) but the result of the ECU

**Table 2.34: Model ECU Timing**

<span id="page-103-4"></span>**[TR\_METH\_01092] Generating BSW modules, RTE, and OS source files** dAfter the ECU Configuration is completed, the BSW modules, RTE, and OS source files are

104 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

RTE" and "Model ECU Timing" must be seen as an iterative work.

timing model shall help to optimize ECU configuration. The relation between "Configure BSW and

<span id="page-103-0"></span>**2.7.6 Model ECU Timing**

ECU Extract

ECU Extract of System Timing

*Activity* **Model ECU Timing**

<span id="page-103-2"></span>**2.7.7 Generate BSW and RTE**

<span id="page-103-3"></span>**2.7.7.1 Description**

*Brief Description*

0..1

«aggregation»

0..1 «input»

0..1

«input»

Basic Software Module Timing

*Relation Type Related Element Mult. Note*

generated.c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_METH\\_00208\)](#page-36-2)*

Aggregates [Define ECU Timing](#page-383-1) 1 Predecessor [Configure BSW and RTE](#page-100-1) 1

0..1

«input»

<span id="page-103-1"></span>**2.7.6.1 Workflow**

Generation is the process of applying the tailored ECU Configuration Value description to the software modules. This can be performed in different ways, and is dependent on the configuration classes chosen for the different modules (see [2.7.9\)](#page-110-0),

For each BSW module, a generator reads the relevant parameters from the ECU Configuration Value description and creates code that implements the specified

In this generation step, the abstract parameters of the ECU Configuration Value description are translated to hardware and implementation-specific data structures that fit to the implementation of the corresponding software module. The AUTOSAR

It is assumed however that generators perform error, consistency and completeness

When generating code for a specific module, the generator shall also export ARTI information if ARTI is configured. The ARTI export shall contain information for debugging AUTOSAR modules, and tracing via ARTI hook macros, as defined in the appropriate

If ARTI trace is configured, before building the executable, an additional ARTI source

There are some alternative approaches when it comes to generation of configuration

105 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Methodology specification does not specify the generator tools in detail.

file (arti.c) is provided by the trace tool and shall be included in the build.

data. See chapter A.1.2 in [\[12,](#page-18-11) CP TPS ECU Configuration] for more details.

checks on the part of the configuration they require for generation.

and on implementers choices.

SWS documents of the module.

configuration.

Generate BSW Configuration Code

> Generate BSW Memory Mapping Header

<span id="page-105-0"></span>**2.7.7.2 Workflow**

Generate OS

Generate SWC Memory Mapping Header

«nesting»

«nesting»

Generate Local MC Data Support Generate BSW and RTE

«nesting» «nesting»

«nesting»

«nesting»

Generate RTE

**Figure 2.47: Generate BSW and RTE**

106 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Generate RTE Prebuild Dataset

«nesting»

BSW Module Configuration Header File

BSW Module Interface Extension

Generate BSW Configuration Code

BSW Module Generator

> BSW Module Configuration Data Source Code

Generate BSW Memory Mapping Header

BSW Module Vendor- Specific Configuration Parameter Definition

Build Action Manifest

**Figure 2.48: Generate BSW and RTE (Part 1)**

107 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Standard Header Files

BSW Module Preconfigured Configuration

Generate SWC Memory Mapping Header

Atomic Software Component Implementation

Basic Software Module Implementation Description

VFB Types

> ECU Configuration Values

AUTOSAR CP R23-11

BSW Module Behavior Extension

> BSW Module Implementation Extension

1

RTE Source Code

1

RTE Measurement and Calibration Support Data

1

BSW Scheduler Code

Generate Local MC Data Support

Local Measurement and Calibration Support Data

1

0..\*

RTE Implementation Description

1

0..1

BSW Module Behavior Extension

0..\*

0..1

Generate RTE

BSW Module Integration Bundle

0..\*

Software Component Internal Behavior

0..\*

1..\*

Delivered Atomic Software Components

> Basic Software Module Internal Behavior

0..1

**Figure 2.49: Generate BSW and RTE(Part 2)**

108 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1

Generate RTE Prebuild Dataset

ECU Extract

1

0..\*

1

ECU Service Connectors

Service Component Description

0..\*

0..\*

Generate OS

ECU Configuration Values

0..1

Calibration Parameter Value Set

RTE Prebuild Configuration Header

1

1

0..1

1

1

AUTOSAR CP R23-11

OS Generated Code

*Activity* **Generate BSW and RTE**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

<span id="page-108-3"></span>1

1

1

1

1

1

1

**Table 2.35: Generate BSW and RTE**

<span id="page-108-2"></span>**[TR\_METH\_01093] Building [ECU Executable](#page-431-2)** dAfter BSW and RTE have been generated, all the source code is compiled and linked along with all the applications, libraries, object code etc. to build the [ECU Executable](#page-431-2).c*[\(RS\\_METH\\_00006,](#page-35-1) [RS\\_-](#page-35-5)*

<span id="page-108-4"></span><sup>17</sup>The details of the various compiling and linking options are explained in the chapters [2.7.9.1,](#page-111-0) [2.7.9.2,](#page-114-0)

109 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Brief Description* High Level view showing how to build software for an EcuInstance. *Description* High Level view showing how to build software for an EcuInstance.

*Relation Type Related Element Mult. Note*

[Data Source Code](#page-444-2)

[Configuration Code](#page-401-1)

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

Predecessor [Configure BSW and RTE](#page-100-1) 1

Aggregates [Generate OS](#page-408-1) 1 Aggregates [Generate RTE](#page-406-0) 1

Consumes [ECU Configuration Values](#page-424-1) 1

Produces [RTE Source Code](#page-429-1) 1

Produces [BSW Module Configuration](#page-444-2)

Produces [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

Aggregates [Generate BSW Memory](#page-179-0)

Aggregates [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Aggregates [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Aggregates [Generate SWC Memory](#page-181-0)

<span id="page-108-0"></span>**2.7.8 Build Executable**

[17](#page-108-4)

<span id="page-108-1"></span>**2.7.8.1 Description**

*[METH\\_00042\)](#page-35-5)*

[2.7.9.3](#page-117-0) and [2.7.9.4.](#page-121-0)

Aggregates [Generate BSW](#page-401-1)

<span id="page-109-0"></span>**2.7.8.2 Workflow**

0..1

«input»

0..1

Compile ECU

Build Action Manifest

0..1

0..1

Source Code Generate

«input»

Generate RTE Postbuild Dataset

«input»

 -

 --

 

«output» 1

1..\* «input»

--

--

---

1

0..1

«output» 1..\*

ECU Configuration Values

«input»

«input»

ECU Executable

«input»

RTE Postbuild Variants Dataset

«input»

**Figure 2.50: Build Executable**

110 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Object Code ECU

«output» 1

Measure Resources

«input»

1

«input»

«output»

«output» <sup>1</sup>

«output»

0..\*

0..\*

Generate A2L

AUTOSAR CP R23-11

Executable

1

Atomic Software Component Implementation

A2L File

BSW Module Implementation Extension

Map of the ECU Executable

0..1

«output» 1

*Activity* **Build Executable**

(and delivered object code). *Relation Type Related Element Mult. Note*

Aggregates [Compile ECU Source Code](#page-411-1) 1 Aggregates [Generate A2L](#page-416-1) 1 Aggregates [Generate ECU Executable](#page-413-1) 1

Aggregates [Measure Resources](#page-417-1) 1 Predecessor [Generate BSW and RTE](#page-108-3) 1

Aggregates [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

<span id="page-110-0"></span>**2.7.9 Configuration Classes**

ration classes are categorized as below

freedom regarding the configuration.

taken by the module implementer.

even post-build time.

• link time

more.

• pre-compile time

• post-build time

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Integrate Software for ECU

*Description* Describes how to build one executable and related artifacts (A2L file) starting from the source code

<span id="page-110-1"></span>1

**Table 2.36: Build Executable**

The development of BSW modules involve the following development cycles: compiling, linking and downloading of the executable to ECU memory. Configuration of parameters can be done in any of these process-steps: pre-compile time, link time or

According to the process-step that does the configuration of parameters, the configu-

The configuration in different process-steps has some consequences for the handling of ECU configuration parameters. If a configuration parameter is defined as precompile time, after compilation this configuration parameter can not be changed any

Or if a configuration parameter is defined at post-build time the configuration parameter has to be stored at a known memory location. Also, the format in which the BSW module is delivered determines in what way parameters are changeable. A source code delivery or an object code delivery of a BSW module has different degrees of

The configuration class of a parameter depends on the chosen implementation variants of the BSW module it belongs to. However once the module is implemented, the configuration class for each of the parameters is fixed. Choosing the right implementation variant for a module depends on the type of application and the design decisions

111 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Different configuration classes can be combined within one module. For example, for post-build time configurable BSW implementations only a subset of the parameters might be configurable post-build time. Some parameters might be configured as pre-

• .hex (A binary file that can be downloaded to an ECU , but it can not execute by

• .c (A C-source file containing either source code or configuration data.)

<span id="page-111-4"></span>**[TR\_METH\_01115] A mix of parameters with different configuration classes within a BSW module is allowed** dIn a real implementation of a BSW module all configuration parameters are most likely not in the same configuration class. I.e it will be a mix of parameters with different configuration classes within a BSW module.c*()*

<span id="page-111-2"></span>**[TR\_METH\_01095] Configuration Class: Pre-compile Time** dThis type of configuration is a standalone configuration done before compiling the source code. That means parameter values for those configurable elements are selected before compiling and will be effective after compilation time. The value of the configurable parameter is decided in earlier stage of software development process and any changes in the parameter value calls for a re-compilation. The contents of pre-compile time parameters can not be changed at the subsequent development steps like link time or post-build

<span id="page-111-3"></span>**[TR\_METH\_01096] Generating header files only** dThe first approach is to generate a [BSW Module Configuration Header File](#page-443-3), then compile the module core code using this header file. In this case the module core code is not touched by the BSW

BSW Module Configuration Source Files (namely [BSW Module Configuration](#page-443-3) [Header File](#page-443-3) and [BSW Module Configuration Data Source Code](#page-444-2), see also Figure [2.55\)](#page-119-1), however, may still be generated. This allows for the generation of different

112 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

File formats used for describing the configuration classes:

• .arxml (An xml file standardized by AUTOSAR.)

<span id="page-111-0"></span>**2.7.9.1 Configuration Class: Pre-compile Time**

The work breakdown structure shows two approaches:

• .exe (An executable that can be downloaded to an ECU.)

• .h (A header file for either source code or configuration data.)

• .obj (A object file for either source code or configuration data.)

compile time or link time.

its own.)

time.c*[\(RS\\_METH\\_00062\)](#page-35-13)*

<span id="page-111-1"></span>**2.7.9.1.1 Description**

Configuration Generator.c*()*

C-structures inside a source file in order to support the use-case where pre-compile

<span id="page-112-0"></span>**[TR\_METH\_01097] Generating header and source files** dAn alternative approach, in which the BSW Configuration Generator generates the complete, configurationspecific [BSW Module Configuration Header File](#page-443-3)s plus [BSW Module Com-](#page-444-3)

Whenever the decision of parameter value must be taken before the selection of other dependable parameters, pre-compile time configuration is the right choice. For example, the algorithm choice for CRC initial checksum parameter is based on the selection of CRC type (CRC16 or CRC32). When CRC16 is selected, there will be increase in processing time but reduction in memory usage. Whereas when CRC32 is selected, there will be decrease in processing time but increase in memory usage. The correct choice should be made by the implementer before compilation of source code based

• Configure the number of memory tables and block descriptor table of NVRAM

• Enable the macro for the development error tracing of the software modules.

113 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

configuration can contain unresolved post-build time variation points.

Both approaches are equally valid.

manager.

on the requirement and resource availability.

[pletely Generated Source Code](#page-444-3). In this case, no core code exist.c*()*

Sample cases where pre-compile time configuration can be adopted are:

 

-

1

-

 -

 -

 

-

1..\*

 -

-

 - 

 - 

 - 

 

 - 

> Basic Software Module Object Code

«input»

1

Link ECU Code after Precompile Configuration

«output»

ECU Executable

1

Compile Configured BSW

«output»

Compile Generated BSW

«output»

 -

-

BSW Module Completely Generated Source Code

-

1 «input»

BSW Module Configuration Header File

1

1

«input»

«input»

Basic Software Module Core Source Code

<span id="page-113-1"></span>**Figure 2.51: Pre-compile time configuration overview**

Further description of the PreCompile binding time can be found in Section [2.16.3.6.](#page-160-0)

114 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«input»

<span id="page-113-0"></span>**2.7.9.1.2 Workflow**

-

-

 - 

 

«input»

Generate BSW Source Code

- 

-

 -

«output»

«output»

«output»

 -

 - 

 

1

1

1

-

Generate BSW Precompile Configuration Header

- 

-

 -

 -

 - 

 

-

 - -

 

ECU Configuration Values

1 «input»

1

Generate BSW Source Code

Generate BSW Precompile Configuration Header

«nesting»

«nesting»

**Figure 2.52: Pre compile time configuration activities**

*Description* [from ecuc sws 1031] This type of configuration is a standalone configuration done before compiling

the subsequent development steps like link time or post-build time.

1

1

1

**Table 2.37: Do Pre Compile Configuration**

<span id="page-114-1"></span>**[TR\_METH\_01098] Configuration Class: Link Time** dThis type of configuration is done for the BSW module during link time. That means the object code of the BSW module receives parts of its configuration from another object code file or it is defined by linker options. Link time parameters are typically used when delivering object code

115 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

the source code. That means parameter values for those configurable elements are defined before compiling and will be effective after compilation time. The value of the configurable parameter is decided in an earlier stage of software development process and any changes in the parameter value calls for a re-compilation. The contents of pre-compile time parameters cannot be changed at

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Pre Compile Conf

«nesting»

Compile Generated BSW

Link ECU Code after Precompile Configuration

Do Pre Compile Configuration

*Activity* **Do Pre Compile Configuration**

*Relation Type Related Element Mult. Note*

[Configuration Header](#page-438-2)

[Precompile Configuration](#page-441-1)

Aggregates [Compile Configured BSW](#page-435-1) 1 Aggregates [Compile Generated BSW](#page-437-1) 1

<span id="page-114-0"></span>**2.7.9.2 Configuration Class: Link Time**

to the integrator.c*[\(RS\\_METH\\_00062\)](#page-35-13)*

Aggregates [Generate BSW Precompile](#page-438-2)

Aggregates [Generate BSW Source](#page-439-1) [Code](#page-439-1)

Aggregates [Link ECU Code after](#page-441-1)

*Brief Description*

Compile Configured BSW

«nesting»

«nesting»

This configuration class provides a modular approach to the configuration process. A separate module will handle the configuration details and those parameter values will

<span id="page-115-1"></span>**[TR\_METH\_01099] Generation and compilation of BSW Configuration Code** dThe first step is to [Generate BSW Configuration Code](#page-401-1), which produces the [BSW Module Configuration Data Source Code](#page-444-2) and the [BSW Module Con](#page-443-3)[figuration Header File](#page-443-3). These are compiled along with the [Basic Soft](#page-374-2)[ware Module Core Header](#page-374-2) into the [BSW Module Configuration Data Ob-](#page-445-3)

<span id="page-115-2"></span>**[TR\_METH\_01100] Definition of configuration data** dThe configuration parameter data is defined in a common header file [Basic Software Module Core Header](#page-374-2) and included by both [Basic Software Module Core Source Code](#page-375-2) and [BSW](#page-444-2) [Module Configuration Data Source Code](#page-444-2). The module source file needs this header file to resolve the references and module configuration source file will need it in

<span id="page-115-3"></span>**[TR\_METH\_01101] Separate compilation of module source and configuration file** dBoth module source file and module configuration source file are compiled separately to generate [Basic Software Module Object Code](#page-376-3) and [BSW Module Config-](#page-445-3)

<span id="page-115-4"></span>**[TR\_METH\_01102] Linking process** dDuring the linking process, the configuration data will be available to [Basic Software Module Object Code](#page-376-3) by resolving the

<span id="page-115-5"></span>**[TR\_METH\_01103] Re-generation in case of configuration value changes** dWhen the values of configuration parameters change the [Basic Software Module Ob-](#page-376-3)

• Unique channel identifier configured for the respective instance of the Network

• Identifier and type of Hardware Reception Handle and Hardware Transmission

• COM callback function to indicate RTE about the reception of an invalidated sig-

116 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

order to cross check the declaration of data type against the definition.c*()*

Sample cases where Link time configuration can be adopted are:

[uration Data Object Code](#page-445-3) respectively.c*()*

[ject Code](#page-376-3) needs to be re-generated.c*()*

• Logical handle of CAN network.

• Definition of ComFilterAlgorithm.

• Handle for CAN interface.

• Initial value and invalid value of signal

be made available to the other modules during the linking process.

<span id="page-115-0"></span>**2.7.9.2.1 Description**

[ject Code](#page-445-3).c*()*

external references.c*()*

Management.

nal.

Basic Software Module Object Code

BSW Module Configuration Data Object Code

«input»

1..\*

«input»

Link ECU Code during Link Time Configuration

Compile Unconfigured BSW

-

-

 - - 

-

 - -

 

-

-

 - - 

  -

 

 -

 

«output» 1

 

 

 -

«output» 1

Compile BSW Configuration Data

> -

-

-

 - - - 

  -

 - - 

 -

 

 -

> -

> > ECU Executable

1

«output»

<span id="page-116-0"></span>**2.7.9.2.2 Workflow**

ECU Configuration Values

Basic Software Module Core Header

1

1

«input»1

Basic Software Module Core Source Code

> Generate BSW Configuration Code

1 «input»

«input»

BSW Module Configuration Header File

«output» 1

«output»

1

1

«input»

1

<span id="page-116-1"></span>**Figure 2.53: Overview Link Time Configuration**

117 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Further description of the LinkTime binding time can be found in Section [2.16.3.8.](#page-160-2)

«input»

«input»

BSW Module Configuration Data Source Code

AUTOSAR CP R23-11

1..\*

Compile Unconfigured BSW

> Link ECU Code during Link Time Configuration

Compile BSW Configuration Data

Generate BSW Configuration Code

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Link Time Conf

**Figure 2.54: Link time configuration**

*Description* [from ecuc sws 1032] This type of configuration is done for the BSW module during link time. That

1

1

1

**Table 2.38: Do Link Time Configuration**

<span id="page-117-1"></span>**[TR\_METH\_01104] Configuration Class: Post-build Time** dThis type of configuration is possible after building the BSW module or the ECU software. The BSW module gets the parameters of its configuration by downloading a separate file to the ECU memory,

118 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

avoiding a re-compilation and re-build of the BSW module.c*[\(RS\\_METH\\_00062\)](#page-35-13)*

means the object code of the BSW module receives parts of its configuration from another object code file or it is defined by linker options. Link time parameters are typically used when delivering

«nesting»

«nesting»

«nesting»

Do Link Time Configuration

*Activity* **Do Link Time Configuration**

Aggregates [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Aggregates [Link ECU Code during Link](#page-442-1)

Aggregates [Generate BSW](#page-401-1)

Aggregates [Compile Unconfigured BSW](#page-434-3) 1

[Configuration Code](#page-401-1)

[Time Configuration](#page-442-1)

<span id="page-117-0"></span>**2.7.9.3 Configuration Class: Post-build Time**

*Brief Description*

«nesting»

object code to the integrator. *Relation Type Related Element Mult. Note*

<span id="page-118-1"></span>**[TR\_METH\_01105] Generate BSW Postbuild Configuration Code** dIn order to make the post-build time re-configuration possible, the re-configurable parameters shall be stored at a known memory location of the ECU memory. In this approach the [Basic](#page-375-2) [Software Module Core Source Code](#page-375-2) is compiled and linked independently of its configuration data. The BSW Configuration Generator generates the configuration data as [BSW Module Configuration Data Source Code](#page-444-2) that is compiled

The generation of the post-build configuration is a process that can be done multiple times. The first time it is done during the creation of the initial ECU configuration which includes the generation of both [ECU Executable](#page-431-2) and [BSW Module Config](#page-445-2)[uration Data Loadable to ECU Memory](#page-445-2) binary files. This approach is shown in Figure [2.55.](#page-119-1) After this, the post-build configuration may be updated (the updates usually originate from the [ECU Extract](#page-309-2)) separately from the [ECU Executable](#page-431-2) as

many times as needed according to the process shown in Figure [2.56.](#page-120-0)

Sample cases where post-build time configuration can be adopted are:

• COM transmission mode, transmission mode time offset and time period

119 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-118-0"></span>**2.7.9.3.1 Description**

and linked independently of the core source code.c*()*

• CAN driver baudrate and propagation delay

• Enabling/disabling signal transmission

• Identifiers of the CAN frames

• Frame packing

• Signal gateway

• LIN/FlexRay schedule

BSW Module Configuration Data Object Code

«output» 1

Link ECU Code during Post-Build Time

> BSW Module Configuration Data Loadable to ECU Memory

«output»

1..\*

«input»

1

Compile BSW Configuration Data

<span id="page-119-0"></span>**2.7.9.3.2 Workflow**

1 «input»

Generate BSW Postbuild

Compile Unconfigured BSW

Configuration Code BSW Module

«output»

Configuration Header File

1

«output» 1 1

BSW Module Configuration Data Source Code

1

«input»

«input»

Basic Software Module Object Code

<span id="page-119-1"></span>**Figure 2.55: Overview of initial Post-Build Configuration**

120 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

«output» 1 0..\*

«input»

Generate ECU

-

 - - 

-

 

 -

«output»

 -

Executable ECU Executable

1

ECU Configuration Values

> Basic Software Module Core Header

1 «input»

1

Basic Software Module Core Source Code

1 «input»

BSW Module Configuration Data Object Code

> Link ECU Code during Post-Build Time

> > BSW Module Configuration Data Loadable to ECU Memory

Compile BSW Configuration Data

«output» 1 1

-

 - - 

-

 

 -

Link ECU Code during Post-Build Time

Generate ECU Executable

 -

ECU Configuration Values

> Basic Software Module Core Header

1

Generate BSW Postbuild

1 «input»

Configuration Code BSW Module

«output»

«output» 1

Configuration Header File

1

BSW Module Configuration Data Source Code

<span id="page-120-0"></span>**Figure 2.56: Update of the Post-Build Configuration**

Compile BSW Configuration Data

«nesting»

«nesting»

Further description of the PostBuild binding time can be found in Section [2.16.3.9.](#page-161-0)

«nesting»

«nesting»

Compile Unconfigured BSW

**Figure 2.57: Work Flow for Post-Build Configuration**

121 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Do Post Build Configuration

«nesting»

Generate BSW Postbuild Configuration Code

1

«input»

«input»

«input»

AUTOSAR CP R23-11

1..\*

«input»

«output»

1

*Activity* **Do Post Build Configuration**

Aggregates [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Aggregates [Generate BSW Postbuild](#page-440-1)

Aggregates [Link ECU Code during](#page-443-4)

<span id="page-121-1"></span>**2.7.9.4.1 Description**

Aggregates [Compile Unconfigured BSW](#page-434-3) 1

Aggregates [Generate ECU Executable](#page-413-1) 1

[Post-Build Time](#page-443-4)

[Configuration Code](#page-440-1)

*Relation Type Related Element Mult. Note*

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::Post Build Conf

*Description* [from ecuc sws 4006] This type of configuration is possible after building the BSW module or the

1

1

1

<span id="page-121-0"></span>**2.7.9.4 Handling of different post-build variants in configuration classes**

data without re-building the entire executable.c*[\(RS\\_METH\\_00062\)](#page-35-13)*

vices. It is therefore a subset of the overall use case (see [2.1\)](#page-38-1).

be bound at post-build time.c*[\(RS\\_METH\\_00062\)](#page-35-13)*

<span id="page-121-2"></span>**2.8 Components and Services**

<span id="page-121-3"></span>**2.8.1 Purpose**

[2.53](#page-116-1) and Figure [2.55.](#page-119-1)

**Table 2.39: Do Post Build Configuration**

<span id="page-121-4"></span>**[TR\_METH\_01108] Generating multiple post-build configuration variants** dIn this use case, the BSW Configuration Generator generates two or more variants of configuration parameters within [BSW Module Configuration Header File](#page-443-3)s and [BSW Module Configuration Data Source Code](#page-444-2). The configuration data is compiled and linked together with the [Basic Software Module Core Source](#page-375-2) [Code](#page-375-2). The resulting ECU Executable includes all configuration variants as well as the source code of the BSW module. I.e. it is not possible to exchange the configuration

<span id="page-121-5"></span>**[TR\_METH\_01150] Including different post-build variants** dDifferent post-build variants are included in the configuration by specifying different variation points which shall

This use case focuses on the activities required to use and configure AUTOSAR Ser-

<span id="page-121-6"></span><sup>18</sup>This can be done regardless of the configuration class, as shown in the notes of Figure [2.51,](#page-113-1) Figure

122 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[18](#page-121-6)

file to the ECU memory, avoiding a re-compilation and re-build of the BSW module.

ECU software. The BSW module gets the parameters of its configuration by downloading a separate

<span id="page-122-2"></span>**[TR\_METH\_02000] Use of AUTOSAR Services** dAtomic Software Components can use AUTOSAR Services. In order to do so, two things have to be defined on the VFB

• The ports which are to be connected to the Service during ECU integration (this is a sub-task of [Define VFB Application Software Component](#page-218-1)). The port

• The needs to configure the Service (for example NVM blocks or symbolic names for diagnostic events) from the perspective of the single Software Component (this is a sub-task of [Define Atomic Software Component Inter-](#page-316-2)

The service ports have impact on the component API just like any other port, so there is no difference between service ports and "normal" ports with respect to API generation.

When the Application Software Components are mapped to an ECU their description is put into the corresponding [ECU Extract](#page-309-2). These activities belong to the System

As part of the ECU integration, additional artifacts are generated to connect the service ports over the RTE: [Service Component Description](#page-421-2)s, including their mapping to the Basic Software Modules, and the connectors between their ports and the service

The use case shows also the creation of ECU configuration of the corresponding Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.). This must be done with respect to the service ports and the Service Needs of all Application Software Components connected to the corresponding Service Component (the diagram shows

Figure [2.58](#page-123-0) shows the work sequence assumed for this use case. The next two figures [2.59](#page-125-0) and [2.60](#page-126-0) show the tasks and work products of the method library involved in the

123 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

interfaces used for service ports should be standardized.

domain (see [2.5.6\)](#page-80-1) and are not explicitly shown in this use case.

ports of the Application Software Components.

only the configuration activity of diagnostics as an example).

activities on the VFB and Component resp. the ECU level.

<span id="page-122-0"></span>**2.8.2 Description**

and Software Component level:

[nal Behavior](#page-316-2).)

<span id="page-122-1"></span>**2.8.3 Workflow**

c*[\(RS\\_METH\\_00033,](#page-35-10) [RS\\_METH\\_00208\)](#page-36-2)*

Define VFB Application Software Component

Define Atomic Software Component Internal Behavior

+Add Service Needs to Atomic Component

+Add Service Ports to Atomic Software Component

> +Re-generate Contract Header Files with Service Intefaces

«nesting»

«nesting»

+Re-Implement Atomic Software Component with Service Ports

«nesting»

«nesting»

Generate Atomic Software Component Contract Header Files

Implement Atomic Software Component

Generate Base Ecu Configuration

Generate BSW Source Code

Create Service Component

«nesting»

<span id="page-123-0"></span>**Figure 2.58: Use Case: Components and Services**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services *Brief Description* This use case focuses on the activities required to use and configure AUTOSAR Services. It is therefore a subset of the overall use case (Methodology Overview). 5

124 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«nesting»

«nesting»

«nesting»

Generate RTE

Components and Services

*Process Pattern* **Components and Services**

«nesting»

«nesting»

Add Service Ports and Service Needs

Connect and Configure Service Module on ECU

«predecessor»

4

*Description* Atomic Software Components can use AUTOSAR Services. In order to do so, two things have to be

1

1

**Table 2.40: Components and Services**

125 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

events) from the perspecive of the single Software Component.

defined: The ports which are to be connected to the Service during ECU integration and in addition the needs to configure the Service (for example NvM blocks or symbolic names for diagnostic

Afterwards the Application Software Components are mapped to an ECU and their description is put into the corresponding ECU extract (deliverable Complete ECU Description). These activities belong to the system domain and are not explictly shown in this use case (see Methodology Overview). As part of the ECU integration, additional artifacts are generated to connect the service ports over the RTE: Service Component Descriptions, including their mapping to the Basic Software Modules, and the connectors between their ports and the service ports of the Appplication Software

The ECU configuration of the Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.) is then created with respect to the service ports and the SeviceNeeds of the Application Software

The service ports have impact on the component API just like any other port, so there is no difference between service ports and "normal" ports with respect to API generation.

*Process Pattern* **Components and Services**

Components.

[Service Needs](#page-125-1)

Aggregates [Add Service Ports and](#page-125-1)

Aggregates [Connect and Configure](#page-127-4)

*Relation Type Related Element Mult. Note*

[Service Module on ECU](#page-127-4)

Components connected to that Service.

Generate Atomic Software Component Contract

VFB Atomic Application Software Component

Header Files Software Component Internal

«input»

«output»

Atomic Software Component Source

• The ports which are to be connected to the Service during ECU integration (this is a sub-task of Define VFB Application Software Component). The port interfaces used for service ports should

• The needs to configure the Service (for example NvM blocks or symbolic names for diagnostic events) from the perspecive of the single Software Component (this is a sub-task of Define Atomic

The service ports have impact on the component API just like any other port, so there is no difference between service ports and "normal" ports with respect to API generation.

Application Header File

1

1 «input»

1

<span id="page-125-1"></span>Code

**Figure 2.59: Add Service Ports and Service Needs - Detailed view with work products**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services

*Description* Atomic Software Components can use AUTOSAR Services. In order to do so, two things have to be

5

126 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

VFB Atomic Software Component

Behavior

1

«input» 1

Define VFB Application Software Component

«output»

1

1

«extends»

1

1

«input»

Define Atomic Software Component Internal Behavior

«output»

«input»

<span id="page-125-0"></span>Implement Atomic Software Component

*Activity* **Add Service Ports and Service Needs**

be standardized.

*Relation Type Related Element Mult. Note*

Software Component Internal Behavior)

defined:

*Brief Description*

«output»

1 Add Service Needs to Atomic Component:

1 Add Service Ports to Atomic Software Component:

1 Re-generate Contract Header Files with Service

1 Re-Implement Atomic Software Component with

«output»

Intefaces:

Service Ports:

«output»

1

1

Service Component Description

0..\*

«input»

«output»

Generate BSW Source Code

1

«input»

0..1 1

«inoutput» 1

ECU Configuration Values

1

0..1

1

4

**Table 2.41: Add Service Ports and Service Needs**

Generate Base Ecu Configuration

Generate RTE

**Figure 2.60: Connect and Configure Service Module on ECU - Detailed view with work**

127 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

Create Service Component

Connect Service Component

1..\*

0..\*

«output»

«output»

«input»

«input»

*Activity* **Add Service Ports and Service Needs**

[Behavior](#page-316-2)

[Component Internal](#page-316-2)

[Software Component](#page-218-1)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

> ECU Service Connectors

Configure Diagnostics

 

 - 

> 

«input»

--

<span id="page-126-0"></span>«input»

Aggregates [Define Atomic Software](#page-316-2)

Aggregates [Define VFB Application](#page-218-1)

Aggregates [Generate Atomic Software](#page-321-1)

Aggregates [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

«input»

0..1 «input»

1 «input»

1

ECU Extract

«input»

1

**products**

1

*Activity* **Connect and Configure Service Module on ECU**

RTE is shown for completeness.

*Relation Type Related Element Mult. Note*

Components.

Aggregates [Create Service Component](#page-394-1) 1

[Configuration](#page-382-1)

[Service Needs](#page-125-1)

Aggregates [Generate RTE](#page-406-0) 1

Aggregates [Generate BSW Source](#page-439-1) [Code](#page-439-1)

Aggregates [Generate Base Ecu](#page-382-1)

Predecessor [Add Service Ports and](#page-125-1)

<span id="page-127-0"></span>**2.9 Calibration Overview**

calibration relevant steps are shown.

parameter values as input for the RTE.

<span id="page-127-1"></span>**2.9.1 Purpose**

<span id="page-127-2"></span>**2.9.2 Description**

activities:

*[00208\)](#page-36-2)*

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services

*Description* As part of the ECU integration, additional artifacts are generated to connect the service ports over

<span id="page-127-4"></span>1

1

1

**Table 2.42: Connect and Configure Service Module on ECU**

This use case describes the typical activities required from the creation or update of

The use cases assumes, that calibration parameters are changed in an already existing system, thus the tasks required to define and build a new system are omitted, only the

In addition, the use case includes the (optional) task of updating a set of calibration

As far as AUTOSAR artifacts are involved, this use case can be divided into four major

<span id="page-127-3"></span>**[TR\_METH\_02001] [Define Cross-component Calibration Parameters](#page-130-0) activity** d[Define Cross-component Calibration Parameters](#page-130-0): Contains the tasks used to define or update cross-component calibration parameters. These parameters have to be provided via ports by Parameter Components.c*[\(RS\\_METH\\_-](#page-36-2)*

128 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

calibration parameters down to the creation or update of the [A2L File](#page-432-3)s.

the RTE: Service Component Descriptions, including their mapping to the Basic Software Modules, and the connectors between their ports and the service ports of the Appplication Software

The ECU configuration of the Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.) is then created with respect to the service ports and the SeviceNeeds of the Application Software Components connected to that Service (the diagram shows only the configuration activity of diagnostics as an example). The code gneration of the service module (e.g. DEM, DCM) and of the

<span id="page-128-2"></span>**[TR\_METH\_02002] [Define Local Calibration Parameters](#page-131-0) activity** d[Define](#page-131-0) [Local Calibration Parameters](#page-131-0): Contains the tasks used to define or update component-local calibration parameters or calibration parameters defined within a BSW module. These parameters are declared within the Internal Behavior of

<span id="page-128-3"></span>**[TR\_METH\_02003] [Provide Unique Parameter Names](#page-131-1) activity** d[Provide](#page-131-1) [Unique Parameter Names](#page-131-1): Contains the tasks used to provide unique names for calibration parameters. A Flat Map is used to provide unique names for MCD tools. An [Alias Name Set](#page-182-4) can be provided additionally in cases, where this is not suffi-

<span id="page-128-1"></span>**[TR\_METH\_02004] [Re-generate RTE and Calibration Support](#page-131-2) activity** [d](#page-131-2) [Re-generate RTE and Calibration Support](#page-131-2): Contains the tasks used to regenerate relevant artifacts during ECU integration (before the final build) after an up-

129 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

the component (or the BSW module) which uses them.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

cient.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-128-0"></span>**2.9.3 Workflow**

date of calibration parameters.c*[\(RS\\_METH\\_00020\)](#page-35-12)*

Figure [2.61](#page-129-0) shows the work sequence assumed for this use case.

Define VFB Interfaces

Define VFB Parameter Component

Define VFB Composition Component

+Define Calibration Parameters in Internal Behavior

«nesting»

«nesting»

**«nesting»**

+Define local Calibration Parameters in BSW

Generate ECU Extract

Provide RTE Calibration Dataset

Create MC Function Model

Generate Local MC Data Support

Generate RTE

Generate BSW Configuration Code

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Define Alias Names

«SPEM\_Ta... Generate or Adjust System Flat Map (from Tasks)

Calibration Overview

«nesting»

Define Cross-component Calibration Parameters

«nesting»

«predecessor»

+Define VFB Types for Parameter Interfaces

«nesting»

Define Local Calibration Parameters

«predecessor»

«nesting»

Define VFB Types

+Define VFB types for Local Calibration «nesting»

«nesting»

«nesting»

«nesting»

Provide Unique Parameter Names

Re-generate RTE and Calibration Support

Generate ECU Executable

**Figure 2.61: Use Case: Calibration Overview**

130 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-129-0"></span>Generate A2L

«nesting»

«nesting»

«predecessor»

«nesting»

«nesting»

AUTOSAR CP R23-11

Define Atomic Software Component Internal Behavior

Define Partial Flat Map

Define BSW Behavior

*Process Pattern* **Calibration Overview**

Aggregates [Define Cross-component](#page-130-0)

Aggregates [Define Local Calibration](#page-131-0)

Aggregates [Provide Unique Parameter](#page-131-1) [Names](#page-131-1)

Aggregates [Re-generate RTE and](#page-131-2)

Aggregates [Define VFB Composition](#page-214-1)

Aggregates [Define VFB Parameter](#page-219-1)

[Component](#page-214-1)

Aggregates [Define VFB Interfaces](#page-224-1) 1

[Component](#page-219-1)

*Brief Description*

[Parameters](#page-131-0)

Aggregates [Generate A2L](#page-416-1) 1 Aggregates [Generate ECU Executable](#page-413-1) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Calibration Overview *Brief Description* Describe the required steps to update the calibrations data down to an update of the A2L files. *Description* This use case shows the typical steps required from an updated design of calibration data down to

1

1

1

<span id="page-130-0"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Calibration Overview

*Description* Contains the tasks used to define or update cross-component calibration parameters. These

1

1

Aggregates [Define VFB Types](#page-225-1) 1 Define VFB Types for Parameter Interfaces: Use this

**Table 2.44: Define Cross-component Calibration Parameters**

131 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

task to define VFB Types for Parameter Interfaces

parameters are provided by Parameter Components.

**Table 2.43: Calibration Overview**

the calibration relevant steps are shown.

values as input for the RTE. *Relation Type Related Element Mult. Note*

[Calibration Parameters](#page-130-0)

[Calibration Support](#page-131-2)

*Activity* **Define Cross-component Calibration Parameters**

*Relation Type Related Element Mult. Note*

an update of the A2L file. The use cases assumes, that calibration parameters are changed in an already existing system, thus the steps required to define and build a new system are omitted, only

In addition, the use case includes the (optional) task of updating a set of calibration parameter

<span id="page-131-0"></span>1 Define Calibration Parameters in Internal Behavior: Use this task to define local calibration parameters as part of the Internal Behavior of a software component.

Internal Behavior of a BSW module.

<span id="page-131-1"></span>delivered components.

provide unique names for MCD tools. An Alias Name Set can be provided in cases, where this is not

level.

on ECU level have changed.

and calibration support data.

generated).

task to define local calibration parameters as part of the

includes updating the ECU Flat Map if parameter names

Model as part of the activity that generates also the RTE

This is only one possibility. It is also possible to create an MC Function Model earlier in the process (as part of the design activities) or later (shortly before the A2L is

1 Use this task if parameter names are defined on system

*Activity* **Define Local Calibration Parameters**

Aggregates [Define Atomic Software](#page-316-2)

module) which uses them. *Relation Type Related Element Mult. Note*

[Component Internal](#page-316-2)

[Behavior](#page-316-2)

*Activity* **Provide Unique Parameter Names**

sufficient.

Aggregates [Define Alias Names](#page-174-1) 1

[Parameters](#page-131-0)

Aggregates [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

Predecessor [Define Cross-component](#page-130-0)

Predecessor [Define Local Calibration](#page-131-0)

*Relation Type Related Element Mult. Note*

[Calibration Parameters](#page-130-0)

*Activity* **Re-generate RTE and Calibration Support**

*Relation Type Related Element Mult. Note*

*Brief Description*

*Brief Description*

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Calibration Overview

Aggregates [Define BSW Behavior](#page-351-1) 1 Define local Calibration Parameters in BSW: Use this

Aggregates [Define Partial Flat Map](#page-317-1) 1 Define (optionally) a Partial Flat Map for one or more

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Calibration Overview

Aggregates [Generate ECU Extract](#page-81-2) 1 Use this activity to update the ECU Extract. This

1

<span id="page-131-2"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Calibration Overview

*Description* Contains the tasks used to re-generate relevant artifacts during ECU integration (before the final

Aggregates [Create MC Function Model](#page-404-1) 1 This use case shows the creation of an MC Function

5

132 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

build) after an update of calibration parameters.

**Table 2.46: Provide Unique Parameter Names**

*Description* Contains the tasks used to provide unique names for calibration parameters. A Flat Map is used to

**Table 2.45: Define Local Calibration Parameters**

parameters. These parameters are declared within the Internal Behavior of the component (or BSW

*Description* Contains the tasks used to define or update component-local (or module-local) calibration

1 Use this task to generate the description of calibration parameters in BSW that are a result of ECU

1 Use this task to generate support for calibration data

BSW Module Behavior Extension.

that are not handled via the RTE.

that are handled over the RTE.

emulation support by the RTE.

Such parameters will be described within the artifact

This includes cross-component calibration as well as local calibration (in SWC and BSW) that needs

4

Aggregates [Generate RTE](#page-406-0) 1 Use this task to generate support for calibration data

1

1

**Table 2.47: Re-generate RTE and Calibration Support**

This use case gives a comprehensive view on the tasks required to define, configure and generate header files for memory mapping. The underlying concepts are specified

<span id="page-132-4"></span>**[TR\_METH\_02005] Memory sections for data and code** dAUTOSAR basic software as well as application software use a standardized preprocessor mechanism in order to define memory sections for their data and code. The goal of this mechanism is to

With AUTOSAR it is possible to derive (i.e. generate) the content of these header files from XML artifacts. This use case shows how the required artifacts and tasks are

Figure [2.62](#page-133-0) shows the work sequence assumed for this use case. The next figure [2.63](#page-134-0)

133 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

maintain the ECU specific mappings separately from the main code.c*()*

shows the involved tasks and work products of the method library.

configuration.

*Activity* **Re-generate RTE and Calibration Support**

[Configuration Code](#page-401-1)

Aggregates [Generate BSW](#page-401-1)

Aggregates [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Aggregates [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

Predecessor [Provide Unique Parameter](#page-131-1) [Names](#page-131-1)

<span id="page-132-0"></span>**2.10 Memory Mapping**

in [\[13,](#page-18-12) CP SWS Memory Mapping].

<span id="page-132-1"></span>**2.10.1 Purpose**

<span id="page-132-2"></span>**2.10.2 Description**

related.

<span id="page-132-3"></span>**2.10.3 Workflow**

Define Memory Addressing Modes

Generate BSW Memory Mapping Header

> Compile BSW Core Code

Compile ECU Source

Code

Note that this use case ends with compilation of the code. The assignment of memory sections to the actual hardware (which is typically done by the configuration of the

linker) is currently not considered to be part of the AUTOSAR methodology.

Configure Memmap Allocation

<span id="page-133-0"></span>Compile Atomic Software Component

Generate SWC Memory Mapping Header

**Figure 2.62: Use Case: Memory Mapping**

134 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Memory Mapping Overview

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting» «nesting»

Define Memory Addressing Modes

 

 

«input»

Configure Memmap Allocation

«output»

1

«input»

«input»

0..1

+moduleDescription

+MemMapAllocation

«input»

Standard Header Files

<span id="page-134-0"></span>**Figure 2.63: Memory Mapping - Detailed view with work products**

135 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

1

+BSW\_MemMap 1

ECU Configuration Values

+MemMapAllocation 1

«input»

+RteImplementationRef 0..1

«output»

+SWC\_MemMap 1

1

«input»

Generate SWC Memory Mapping Header

+MemMapAllocation

«input»

 

«input»

 

«input»

VFB Types

+SwAddrMethod 1..\*

Atomic Software Component Implementation

> --

 

 - -

- -

+MemorySections

+MemorySections

+SwAddrMethods

+SwAddrMethod

0..\*

1

0..\*

1..\*

- - -

«input»

Generate BSW Memory Mapping Header

«input»

«input»

«input»

1 «input»

«output»

BSW Module Preconfigured Configuration

+MemMapAddressingModeSet 1..\*

«input»

+MemMapAddressingModeSet 1..\*

+MemMapAddressingModeSet

«output»

1..\*

AUTOSAR CP R23-11

Basic Software Module Implementation Description

1..\* +MemMapAddressingModeSet

Compile Atomic Software Component

- - -

«input»

«input»

+MemorySections 1

+MemorySections

0..\*

 

«input»

 - -

 

+DependencyOnArtifact 1

Compile BSW Core Code

Compile ECU Source Code

*Activity* **Memory Mapping Overview**

Aggregates [Compile Atomic Software](#page-327-1)

Aggregates [Configure Memmap](#page-177-1)

*Brief Description*

Overview

[Component](#page-327-1)

Aggregates [Compile BSW Core Code](#page-358-1) 1 Aggregates [Compile ECU Source Code](#page-411-1) 1

[Allocation](#page-177-1)

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

communication flow in an AUTOSAR Architecture. [\[14\]](#page-18-13)

to be protected at runtime against communication link faults.

municates through RTE using the plain RTE API.c*()*

Aggregates [Define Memory Addressing](#page-176-1) [Modes](#page-176-1)

Aggregates [Generate BSW Memory](#page-179-0)

Aggregates [Generate SWC Memory](#page-181-0)

<span id="page-135-0"></span>**2.11 E2E Protection**

<span id="page-135-1"></span>**2.11.1 Purpose**

<span id="page-135-2"></span>**2.11.2 Description**

is needed.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Memory Mapping

1

1

1

1

1

**Table 2.48: Memory Mapping Overview**

This Activity provides a rough outline of the creation of E2E Protection to secure

E2E Protection mechanisms are needed when safety related data exchanges need

<span id="page-135-4"></span>**[TR\_METH\_02006] E2E Protection** dThe E2E Protection in AUTOSAR is realized as an E2E Transformer Module [\[14,](#page-18-13) CP SWS E2E Transformer] which is invoked by the RTE. First of all, the Serializer Transformer serializes the data and then the RTE invokes E2E Transformer to protect the communication. The software component com-

<span id="page-135-3"></span>**[TR\_METH\_01153] Configuration and Generation of the E2E Transformer** dAccording to the generic transformer approach, the E2E Transformer can be configured at the system level (Inter-ECU communication). The generation of the E2E Transformer module is done based on the System Description. No ECU configuration

<span id="page-135-5"></span>**[TR\_METH\_01154] [Define E2E Transformer Technology](#page-294-2) Task** dThe task [De](#page-294-2)[fine E2E Transformer Technology](#page-294-2) is needed to define all information required

136 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* Overview of the work sequence for defining and configuration of memory sections.

for the generation of the E2E transformer module like pre-defined Profiles and state

Figure [2.64](#page-136-4) shows the [Define E2E Transformer Technology](#page-294-2) task which is

1

«performs»

Define E2E Transformer Technology

«output»

+E2ETransformerTechnology

1

Interaction Layer E2E Transformer

**Figure 2.64: Task Define E2E Transformer Technology**

This use case provides a rough outline of the diagnostics configuration using the Diagnostic Extract Template [\[15,](#page-18-14) CP TPS Diagnostic Extract Template]. The involved activities and deliverables will be refined based on the experience in the field in next

The distributed nature of AUTOSAR development requires an optimized capturing of information. In particular, diagnostic information (i.e. DEM and DCM configuration) shall be captured only once by the person with the best knowledge and therefore being able to take responsibility better than one centralized individual. ECU configuration is not suitable to be exchanged between partners in an ECU development project. Therefore, AUTOSAR defines the Diagnostic Extract Template that represents a standardized exchange format on diagnostic functionality. The Diagnostic Extract Template allows the decentralized configuration of diagnostic aspects. The basic usage of the Diagnostic

137 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

System Engineer

mainly processed in the activity [Design Communication](#page-75-0).

<span id="page-136-4"></span>«input»

+ISignals 1

<span id="page-136-1"></span>**2.12 Diagnostic Extract**

<span id="page-136-2"></span>**2.12.1 Purpose**

AUTOSAR releases.

<span id="page-136-3"></span>**2.12.2 Description**

machine configuration.c*()*

<span id="page-136-0"></span>**2.11.3 Workflow**

Extract Template is the exchange of diagnostic data between the different parties involved in the diagnostic development process to allow the configuration of the DCM and the DEM and to provide the description of corresponding application interfaces to implement diagnostic services and fault handling. In the AUTOSAR Methodology the Diagnostic Extract is represented by the deliverable [Diagnostic Extract](#page-198-2) and its

<span id="page-137-0"></span>**[TR\_METH\_01136] Content of [Diagnostic Extract](#page-198-2)** dThe deliverable [Diagnos-](#page-198-2)

<span id="page-137-1"></span>**[TR\_METH\_01137] [Diagnostic Extract](#page-198-2) category** dDepending on the phase in the process, the [Diagnostic Extract](#page-198-2) can have several categories that are repre-

• [Diagnostic Abstract System Description](#page-198-3): This deliverable represents a high-level definition that can be taken as a template for creating concrete [Di-](#page-199-0)

• [Diagnostic System Extract](#page-199-0): This deliverable represents the diagnostic as-

• [Diagnostic ECU Extract](#page-199-1): This deliverable represents the diagnostic as-

<span id="page-137-2"></span>**[TR\_METH\_01138] Decentralized configuration** dThe timing and frequency of exchanges and the content in each of these exchanged files is highly dependent on the individual project setup and situation. The Diagnostic Extract Template has been designed to support the decentralized and independent definition of diagnostic requirements that can be linked together at a late point during the development process. The approach of decentralized configuration is met in the Diagnostic Extract Template

• Separation of elements over several physical files: Most elements of the Diagnostic Extract template can be split over several physical files. Therefore, parts of these elements (e.g. certain attributes) can be defined by, for example, an OEM

• Usage of self-contained mappings: Many diagnostic requirements are established by mappings between diagnostic elements (e.g., DTC to DemEvent mapping). However, the "'decentralized configuration"' approach requires that these mappings can be flexibly defined at almost any time within the ECU development process and by any of the involved companies respectively roles. Therefore, the

138 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

and other parts of these elements by, for example, an ECU supplier.

[agnostic System Extract](#page-199-0)s or [Diagnostic ECU Extract](#page-199-1)s.

[tic Extract](#page-198-2) contains all relevant diagnostics aspects.

• Diagnostic Services (e.g. IOControl, MemoryByAddress)

• Mappings (Service Mappings, Diagnostic Mappings, etc.)

• Diagnostic Event Handling (e.g. events, trouble codes, conditions)

sub-deliverables.

sented as specialized deliverables:

pects for several ECUs.

pects for a single ECUs.

c*()*

c*()*

mainly in two ways:

Diagnostic Extract Template defines self-contained mapping elements that have references to two (or potentially more) diagnostic elements to define a mapping. The usage of the Diagnostic Extract Template will be restricted by the appropriate

application of the "'roles and rights"' concepts in next AUTOSAR releases.

<span id="page-138-1"></span>**[TR\_METH\_01139] Roles** dThe relevant activities of the Diagnostic Extract use case are logically grouped to the following roles: Diagnostic Requester, Software Developer and Diagnostic Integrator. Obviously, the OEM acts as a diagnostic requester and the ECU supplier as the diagnostic integrator. Nevertheless, in several situations (e.g. in-house development of application software components), the OEM may act as the

<span id="page-138-2"></span>**[TR\_METH\_01140] [Develop Diagnostic Abstract System Description](#page-142-0) activity** dThe basic workflow for the configuration of the diagnostic aspects may start with the optional activity [Develop Diagnostic Abstract System Descrip](#page-142-0)[tion](#page-142-0). This activity defines diagnostic requirements at abstract level. The resulting [Diagnostic Abstract System Description](#page-198-3) may be used by the following activity as a basis for the [Diagnostic System Extract](#page-199-0) or the [Diagnostic ECU](#page-199-1)

<span id="page-138-3"></span>**[TR\_METH\_01141] Development of diagnostic requirements** dIn the activity [De](#page-142-1)[velop Diagnostic Requirements](#page-142-1) the requester of diagnostic data defines the diagnostic interfaces of one or multiple ECUs. The following tasks may be performed:

• Define the required events needed by a specific composition implemented by an

During this activity, several [Develop Diagnostic Requirements](#page-142-1) from different

<span id="page-138-4"></span>**[TR\_METH\_01142] Diagnostic information in the context of SW-C development** dThe purpose of the [Diagnostic Extract](#page-198-2) during the development of software components is basically twofold: On the one side the [Diagnostic System Extract](#page-199-0) may serve as a requirement for the software developer. The diagnostic requester can

• Definition of the content of a specific ReadDataByIdentifier which has to be im-

On the other side the application developer has the possibility to provide diagnostic information relevant to the SW-Cs as a part of the [Diagnostic System Extract](#page-199-0) and/or using Service Needs. The Service Needs within the SW-C Description are still

139 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

• Define the UDS services and sub-services supported by the ECUs

diagnostic integrator and performs collecting and merging tasks.c*()* [19](#page-138-0)

c*()*

[Extract](#page-199-1).c*()*

• Define the values of the DTCs

parties may be collected and merged.c*()*

plemented by a specific SW-C

• Definition of the events needed for a certain SW-C

Application Developer

specify e.g. the following issues:

<span id="page-138-0"></span><sup>19</sup>See Figure [2.66\)](#page-141-0).

to be used along with the [Diagnostic System Extract](#page-199-0) in order to annotate the SW-C ports which are relevant for further mapping and handling as defined by the

<span id="page-139-0"></span>**[TR\_METH\_01143] Integration of diagnostic information** dIn activity [Integrate](#page-142-2) [Diagnostic Information](#page-142-2), the integrator receives one or several [Diagnostic](#page-199-0) [System Extract](#page-199-0)s (or [Diagnostic ECU Extract](#page-199-1)s) from the diagnostic requester and from multiple application software or basic software developers. The main goal of the integration activity is to integrate and merge all delivered [Diagnostic Extract](#page-198-2)s so that the configuration of the corresponding basic software modules (DCM, DEM)

Since the AUTOSAR Methodology does not restrict the definition of elements like DIDs, parameters of a UDS service, Events, Sessions, etc. in activity [Integrate Diag](#page-142-2)[nostic Information](#page-142-2) the integrator has to ensure that the complete information is

During the integration activity the following issues and conflicts may be considered:

developer the integrator has to ensure that both are mapped together.

• Some DTCs may already be mapped to events - especially in cases where both come from the same party. But if the DTCs are defined by the OEM and the software components are implemented by other supplier acting as an application

• In some cases, an diagnostic event may be defined multiple times. An diagnostic requester defines the events which shall be implemented by an application developer. A supplier implements a software component which will be used in multiple projects and which also detects this type of error and also defines this same event. Both events may have different naming but the same meaning. The integrator has to detect this redundancy during the integration and merge them

• The diagnostic requester requires a specific ReadDataByIdentifier and an application developer implements it. If the implementation is performed for one specific project only, the application developer may map the DID from the diagnostic requester to the already defined job in their software component. In other cases in which the application developer implements a generic diagnostic job, it will be a task of the diagnostic integrator to merge this information and to map the jobs

After all issues and conflicts are resolved and the inputs are merged, the final complete [Diagnostic ECU Extract](#page-199-1) is produced. Based on this deliverable, the initial

140 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

can be generated (activity [Integrate Software for ECU](#page-96-0)).

• Mapping of DTCs (Diagnostic Trouble Code) to events

still valid after merging it. Usually, the following task may be performed:

[Diagnostic System Extract](#page-199-0).c*()*

• Merge of events

together.

c*()*

to the corresponding DID.

• Mapping of services

configuration of the relevant basic software modules is generated (activity [Integrate](#page-96-0)

Develop Diagnostic Abstract System Description

«nesting»

«nesting»

«nesting»

«nesting»

Integrate Software for ECU

**Figure 2.65: Diagnostic Extract Overview**

141 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Develop Diagnostic Requirements

Develop Application Software

Integrate Diagnostic Information

Develop Basic Software

[Software for ECU](#page-96-0)).

Diagnostic Extract Overview

«nesting»

«nesting»

<span id="page-140-0"></span>**2.12.3 Workflow**

Diagnostics Integrator

«input»

0..\*

0..\* 0..\*

«input»

«output»

Diagnostic System Extract

0..\*«input»

«output» 0..\*

Integrate Diagnostic Information

Diagnostic Requester Software Developer

«output» 0..\*

«input» 0..\*

«output» +complete DE 1..\*

**Figure 2.66: Diagnostic Extract Workflow**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract

1

1

1

5

142 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

+partially filled DE

0..\* «input»

Develop Diagnostic Abstract System Description

«output»

Develop Diagnostic Requirements

0..\*

1

«output»

Diagnostic Abstract System

Description

Diagnostic ECU Extract

*Process Pattern* **Diagnostic Extract Overview**

Aggregates [Develop Application](#page-62-4)

Aggregates [Develop Diagnostic](#page-142-0)

Aggregates [Develop Diagnostic](#page-142-1)

*Brief Description Description*

Overview

[Software](#page-62-4)

Aggregates [Develop Basic Software](#page-86-2) 1

[Abstract System](#page-142-0) [Description](#page-142-0)

[Requirements](#page-142-1)

*Relation Type Related Element Mult. Note*

<span id="page-141-0"></span>Integrate Software for ECU

0..\*

+complete DE 0..1

«input»

AUTOSAR CP R23-11

Develop Application Software

Develop Basic Software

4

<span id="page-142-0"></span>1

**Table 2.49: Diagnostic Extract Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract

System Extract or the Diagnostic ECU Extract.

*Description* This activity defines diagnostic requirements at functional/abstract level. The resulting Diagnostic

<span id="page-142-1"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract

*Description* In this activity the OEM or diagnostic requirer defines the diagnostic interfaces of one or multiple

• Define the UDS services and sub-services supported by the ECUs • Define the required events needed by a specific composition

from SW-C developers and merge the information into one Diagnostic Extract.

<span id="page-142-2"></span>0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract

*Description* The main goal of this activity is to integrate all parts of the Diagnostic Description received from the

5

143 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 2.51: Develop Diagnostic Requirements**

ECUs. It may also define some InternalBehaviors as requirements for the ECU-Supplier or

Additionally, the OEM may also collect Diagnostic Extracts from different departments as well as

OEM and from the application developer. Based on the complete Diagnostic Extract the initial ECUC

**Table 2.50: Develop Diagnostic Abstract System Description**

Abstract System Description may be used by the following activity as a basis for the Diagnostic

*Process Pattern* **Diagnostic Extract Overview**

[Information](#page-142-2)

Aggregates [Integrate Software for ECU](#page-96-0) 1

Overview

Produces [Diagnostic Abstract System](#page-198-3) [Description](#page-198-3)

*Activity* **Develop Diagnostic Requirements**

Overview

application developer.

*Relation Type Related Element Mult. Note*

[Diagnostic Abstract System](#page-198-3)

Consumes [Diagnostic System Extract](#page-199-0) 0..\* Produces [Diagnostic ECU Extract](#page-199-1) 0..\* Produces [Diagnostic System Extract](#page-199-0) 0..\*

[Description](#page-198-3)

*Activity* **Integrate Diagnostic Information**

Overview

can be generated.

The following tasks may be relevant: • Define the values of the DTCs

*Activity* **Develop Diagnostic Abstract System Description**

*Relation Type Related Element Mult. Note*

Aggregates [Integrate Diagnostic](#page-142-2)

*Brief Description*

*Brief Description*

*Brief Description*

4

**Table 2.52: Integrate Diagnostic Information**

This use case describes usual activities to enable rapid prototyping in AUTOSAR.

Rapid prototyping can be used during electronic control unit development to evaluate

With Fullpass technology the original ECU is totally replaced by a Rapid Prototyping Unit (RPU). With Bypass technology the original ECU and software stays in the control loop to supports the majority of the control algorithms and interface with sensors, actuators and communication buses: only the specific control algorithm that shall be prototyped is deported into the RPU (external bypass) or even directly executed in the original ECU (internal bypass). Bypass mainly consists in replacing at run time inputs and/or outputs of the original software algorithms by value computed by the prototype

<span id="page-143-3"></span>**[TR\_METH\_01132] Definition of a [Rapid Prototyping Scenario](#page-285-4)** dIn order to enable rapid prototyping, first of all the initial [Rapid Prototyping Scenario](#page-285-4) is defined (task [Define Rapid Prototyping Scenario](#page-268-1)). After the generation of the [ECU Extract](#page-309-2) the [ECU Extract of Rapid Prototyping Scenario](#page-315-2) should be refined to achieve a complete rapid prototyping scenario (task [Refine Rapid Pro-](#page-418-1)

<span id="page-143-4"></span>**[TR\_METH\_01133] Content of [Rapid Prototyping Scenario](#page-285-4) artifact** dA RPT Scenario consist out of two main aspects: The description of the bypass points and the relation to a hook. A bypass point describes the required preparation of the host ECU. At a bypass point the host ECU shall be capable to communicate with a RPT system in order to support the execution of the rapid prototyping algorithms with the original data calculated by the host system and to replace dedicated results of the host system by the results of the rapid prototyping algorithm. The hook represents the link between a

144 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Activity* **Integrate Diagnostic Information**

Consumes [Diagnostic System Extract](#page-199-0) 0..\*

<span id="page-143-0"></span>**2.13 Rapid Prototyping**

<span id="page-143-1"></span>**2.13.1 Purpose**

<span id="page-143-2"></span>**2.13.2 Description**

algorithm under test.

[totyping Scenario](#page-418-1)).c*[\(RS\\_METH\\_00208\)](#page-36-2)*

bypass point and the rapid prototyping algorithm.

*Relation Type Related Element Mult. Note*

Consumes [Diagnostic ECU Extract](#page-199-1) 0..\* partially filled DE:

and test new software control algorithms for various functions.

Produces [Diagnostic ECU Extract](#page-199-1) 1..\* complete DE:

Obviously, the bypass point and the hook reference aspects like parameterAccess (dataWriteAccess, dataReadAccess, dataSendPoint, dataReceivePointByValue, dataReceivePointByArgument, writtenLocalVariable, readLocalVariable). For more details see SW-C Template [\[7,](#page-18-6) CP TPS Software Component Template] (constr\_2055).c

Currently, AUTOSAR supports two approaches for Rapid Prototyping: Component

<span id="page-144-1"></span>**[TR\_METH\_01134] Component wrapper method** dThe component wrapper method consists in wrapping the original software component implementation with an integration code ([Rapid Prototyping Wrapper Header File](#page-345-2) and [Rapid Prototyp](#page-345-3)[ing Wrapper Source Code](#page-345-3)) that implements the bypass. With this method the integration code is able to take the control of the AUTOSAR interfaces of the software component because there is no more direct call between RTE and the SW-C but ev-

In order to use this method, the RTE has to be configured properly (task [Config](#page-388-1)[ure RTE](#page-388-1), for configuration details see AUTOSAR\_SWS\_RTE [\[16,](#page-18-15) CP SWS RTE], section 4.9.2). Furthermore, based on the complete [ECU Extract of Rapid Pro](#page-315-2)[totyping Scenario](#page-315-2) artifact the corresponding wrapper code has to be generated and compiled (activity [Encapsulate SW-C](#page-146-1)). Depending on the development strategy the wrapper code generation may be processed in different stages of the development

The RTE supports the component wrapper method by generating the SW-C interfaces with a c-namespace including an additional [Byps\_] infix for the bypassed SW-C (task [Generate RTE](#page-406-0), for details see AUTOSAR\_SWS\_RTE [\[16,](#page-18-15) CP SWS RTE], section

<span id="page-144-2"></span>**[TR\_METH\_01135] Direct buffer access method** dThe direct buffer access method provides runtime direct read and write access to the RTE buffers that implement the ECU communication infrastructure. If the direct buffer access method for bypass support is enabled for a software component type, the [Generate RTE](#page-406-0) task produces [RTE](#page-428-2) [Measurement and Calibration Support Data](#page-428-2) with mcDataAccessDetails for each preemption area specific buffer that implements the implicit communication for this software component type (For details see AUTOSAR\_SWS\_RTE [\[16,](#page-18-15) CP SWS RTE], section 4.9.3). For this method no wrapper code has to be generated.c*[\(RS\\_-](#page-35-1)*

145 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*[\(RS\\_METH\\_00208\)](#page-36-2)*

process.

*[METH\\_00006\)](#page-35-1)*

<span id="page-144-0"></span>**2.13.3 Workflow**

Figure [2.67](#page-145-0) shows the work sequence for this use case.

4.9.2).c*[\(RS\\_METH\\_00006\)](#page-35-1)*

wrapper method and direct buffer access method.

erything go through the integration code.

Define Rapid Prototyping Scenario

«nesting»

Generate ECU Extract

Refine Rapid Prototyping Scenario

«predecessor»

«predecessor»

«predecessor»

«predecessor»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Generate BSW and RTE

«nesting»

Generate ECU Executable

«predecessor»

«nesting»

«nesting»

Encapsulate SW-C

<span id="page-145-0"></span>Generate A2L

**Figure 2.67: Rapid Prototyping Overview**

146 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Configure BSW and

«nesting»

Prepare ECU Configuration

RTE

«predecessor»

«predecessor»

Rapid Prototyping Overview

AUTOSAR CP R23-11

Extract ECU Rapid Prototyping

Scenario

Generate RTE

Generate Rapid Prototyping

Compile Atomic Software Component

Wrapper

Configure RTE

*Process Pattern* **Rapid Prototyping Overview**

*Brief Description*

Overview

Aggregates [Configure BSW and RTE](#page-100-1) 1

Aggregates [Encapsulate SW-C](#page-146-1) 1 Aggregates [Generate A2L](#page-416-1) 1 Aggregates [Generate BSW and RTE](#page-108-3) 1 Aggregates [Generate ECU Executable](#page-413-1) 1 Aggregates [Generate ECU Extract](#page-81-2) 1 Aggregates [Prepare ECU Configuration](#page-98-1) 1

Aggregates [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

Aggregates [Refine Rapid Prototyping](#page-418-1) [Scenario](#page-418-1)

*Activity* **Encapsulate SW-C**

Aggregates [Compile Atomic Software](#page-327-1)

Aggregates [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

<span id="page-146-0"></span>**2.14 Safety Extensions**

**Safety Extensions removed in R22-11**

*Brief Description*

release.

Overview

[Component](#page-327-1)

*Relation Type Related Element Mult. Note*

values as input for the RTE. *Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Rapid Prototyping

*Description* This use case shows the typical steps required from an updated rapid prototyping scenario down to

1

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Rapid Prototyping

compiled and linked with the generated wrapper.

*Description* Encapsulate the software component to enable rapid prototyping. During this activity the wrapper

1

1

**Table 2.54: Encapsulate SW-C**

Please note that Safety Extensions has been set to obsolete with R21-11 and removed with R22-11. Therefore, this section will be reworked or removed in a future AUTOSAR

147 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

code is generated based on the Rapid Prototyping Scenario and the software component is

<span id="page-146-1"></span>**Table 2.53: Rapid Prototyping Overview**

build a new system are omitted, only the calibration relevant steps are shown.

an update of the generated RTE and the produced A2L file. The use cases assumes, that rapid prototyping scenario is changed in an already existing system, thus the steps required to define and

In addition, the use case includes the (optional) task of updating a set of calibration parameter

<span id="page-147-0"></span>**2.14.1 Purpose**

<span id="page-147-1"></span>**2.14.2 Description**

of this document.

express safety information :

and any AUTOSAR element

[dence Relation](#page-206-1))

This use case provides an overview of the usage of the Safety Extensions.

ISO 26262 [\[17\]](#page-18-16) is the applicable standard for functional safety of electronic and software based systems in road vehicles which impacts almost all development activities, including software specifications, design and implementation. The Safety Extensions enable a standardized exchange of the safety information in an AUTOSAR context and provide the basis for consistent management as required by ISO 26262. The additional safety related information can be used e.g. for generation of the documentation or the checking of ASIL constraints (w.r.t. allocation, mapping, decomposition and hierarchy), which are prescribed by the ISO 26262. The AUTOSAR Methodology focuses on the creation and refinement of the information. The corresponding analysis is out of scope

According to the ISO 26262, the Safety Extensions provide the following means to

• Safety integrity levels: attribute of [Safety Requirement](#page-208-3), [Safety Measure](#page-209-1)

• Decomposition of Safety Requirements: reference between the original and the

• Refinement of Safety Requirements: reference between the original and the re-

• Allocation of Safety Requirements: reference between of Safety Requirement

• Allocation of Safety Measures: reference between Safety Measure and an

• Mapping between Safety Requirements and Safety Measures (Task [Map](#page-205-1)

• Independence relation between Safety Requirements (Task [Add Indepen-](#page-206-1)

The safety relevant information can be exchanged independently and are therefore

148 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

decomposed requirement (Task [Decompose Safety Requirement](#page-203-2))

and an AUTOSAR element (Task [Allocate Safety Requirement](#page-204-1))

fined requirement (Task [Refine Safety Requirement](#page-202-1))

AUTOSAR element (Task [Allocate Safety Measure](#page-204-2))

[Safety Requirement to Safety Measure](#page-205-1))

consolidated in a separate deliverable [Safety Extensions](#page-207-3).

• Safety Requirements (Artifact [Safety Requirement](#page-208-3))

• Safety Measures (Artifact [Safety Measure](#page-209-1))

<span id="page-148-1"></span>**[TR\_METH\_01144] Activity [Define Safety Information](#page-150-2)** dThe activity [Define](#page-150-2) [Safety Information](#page-150-2) represents a generic pattern for defining safety relevant information. The safety extensions are not restricted to specific AUTOSAR elements so that safety relevant information can be added and modified in several stages of the AUTOSAR Methodology in an iterative way. Thus, the AUTOSAR elements consumed by some of the nested tasks are modeled using the [General Autosar Artifact](#page-184-1). The AUTOSAR Methodology does not prescribe an explicit execution order of the tasks. The only restrictions with respect to the execution order are given by the input and output relations (E.g. obviously, before a [Safety Requirement](#page-208-3) can be decomposed, it

<span id="page-148-2"></span>**[TR\_METH\_01145] Creation of [Safety Requirement](#page-208-3)s** dNaturally, the process starts with the task [Define Safety Requirement](#page-200-3). This task creates a [Safety](#page-208-3) [Requirement](#page-208-3) and assigns the required attributes such as ASIL. The top level [Safety](#page-208-3) [Requirement](#page-208-3) is a safety goal and obviously results from the hazard analysis and risk assessment. If [Safety Requirement](#page-208-3)s are not detailed enough to allocate them directly to appropriate AUTOSAR elements, it is necessary to refine them first (task [Refine Safety Requirement](#page-202-1)). The refinement will add new [Safety Require](#page-208-3)[ment](#page-208-3)s which are in a hierarchy relation to existing [Safety Requirement](#page-208-3)s. The ASIL is maintained as attribute at each safety goal and inherited consistently through the subsequent levels of functional safety requirements (as part of the Functional Safety Concept) and technical safety requirements (as part of the Technical Safety Concept).

<span id="page-148-3"></span>**[TR\_METH\_01146] Allocation of [Safety Requirement](#page-208-3)s** dEach [Safety Re](#page-208-3)[quirement](#page-208-3) must be allocated properly to an element of the system architecture, i.e. component, HW, SW or both (HW and SW). Hence, an AUTOSAR element might receive an ASIL which indicates that it is in the scope of an ISO 26262 development. The allocation is done by task [Allocate Safety Requirement](#page-204-1). If safety requirements are not available or will not be exchanged together with a specification, the AUTOSAR implementation must at least be aware that the element is used in a safety context. Hence, the task [Define ASIL For AUTOSAR Element](#page-202-2) directly assigns the ASIL attribute to an AUTOSAR element (independent of an allocation). Especially in cases of a SEooC (Safety Element out of Context) development, where the safety requirements are not fully known at development time, the ASIL attribute supports the integration and verification of such parts in a later stage of development by matching

<span id="page-148-4"></span>**[TR\_METH\_01147] Decomposition of [Safety Requirement](#page-208-3)s** dIn order to tailor the ASIL of [Safety Requirement](#page-208-3)s, ASIL decomposition may be applied. The decomposition is done by task [Decompose Safety Requirement](#page-203-2). According to the ISO 26262 a requirement can be decomposed into two requirements. In the context of ASIL decomposition the independence (freedom of interference) for the resulting requirements has to be demonstrated (Task [Add Independence Relation](#page-206-1)).c*()*

<span id="page-148-5"></span>**[TR\_METH\_01148] Definition of [Safety Measure](#page-209-1)s** dSafety of a system is achieved by means of safety measures that are applied at various stages of the development

149 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The latter will be refined into SW and HW safety requirements.c*()*

the assumptions against the finalized safety requirements.c*()*

has to be defined).c*()* [20](#page-148-0)

<span id="page-148-0"></span><sup>20</sup>See Figure [2.68.](#page-149-1)

process and safety mechanisms which are implemented in a number of technologies into the system. Safety measures and safety mechanisms are represented by the artifact [Safety Measure](#page-209-1) which is created by the task [Define Safety Measure](#page-201-2). In task [Allocate Safety Measure](#page-204-2) the [Safety Measure](#page-209-1)s which are safety mechanisms realized in AUTOSAR are allocated to AUTOSAR elements in order to describe what elements are involved in the provision of a safety measure. The task [Map Safety Requirement to Safety Measure](#page-205-1) creates a mapping between the

The following specialized activities demonstrate the usage of the Safety Extensions in different development stages and are integrated into the corresponding use cases:

> Define Safety Measure

«nesting»

[Safety Measure](#page-209-1) and the [Safety Requirement](#page-208-3).c*()*

• [Define Software Component Safety Information](#page-58-1)

Define Safety

<span id="page-149-1"></span>Add Independence Relation

«nesting»

«nesting»

**Figure 2.68: Safety Extensions Overview**

150 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Information Map Safety Requirement to

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Allocate Safety Requirement

Define ASIL For AUTOSAR Element

Safety Measure

Allocate Safety Measure

Refine Safety Requirement

Decompose Safety Requirement

• [Define VFB Safety Information](#page-55-2)

<span id="page-149-0"></span>**2.14.3 Workflow**

Safety Extensions Overview

• [Define System Safety Information](#page-85-4)

Define Safety Requirement

«nesting»

«nesting»

*Process Pattern* **Safety Extensions Overview**

*Brief Description Description*

Overview

Aggregates [Define Safety Information](#page-150-2) 1

*Activity* **Define Safety Information**

Overview *Brief Description* Defines all required safety information.

[Safety Information](#page-55-2) *Relation Type Related Element Mult. Note*

Aggregates [Add Independence Relation](#page-206-1) 1 Aggregates [Allocate Safety Measure](#page-204-2) 1

[Requirement](#page-204-1)

[Requirement](#page-203-2)

Aggregates [Define Safety Measure](#page-201-2) 1 Aggregates [Define Safety Requirement](#page-200-3) 1

[Safety Measure](#page-205-1)

Aggregates [Refine Safety Requirement](#page-202-1) 1

Aggregates [Allocate Safety](#page-204-1)

<span id="page-150-0"></span>**2.15 Variant Handling**

<span id="page-150-1"></span>**2.15.1 Overview**

Aggregates [Decompose Safety](#page-203-2)

Aggregates [Define ASIL For AUTOSAR](#page-202-2) [Element](#page-202-2)

Aggregates [Map Safety Requirement to](#page-205-1)

Second, there are *predefined variants*.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Safety Extensions

<span id="page-150-2"></span>**Table 2.55: Safety Extensions Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Safety Extensions

*Description* This activity represents a generic pattern for defining safety relevant information. The safety

Extended By [Define Software Component Safety Information,](#page-58-1) [Define System Safety Information,](#page-85-4) [Define VFB](#page-55-2)

1

1

1

1

**Table 2.56: Define Safety Information**

<span id="page-150-3"></span>**[TR\_METH\_02009] Variation points in Variant Handling** dVariant Handling for AUTOSAR is defined in the Generic Structure Template [\[18\]](#page-19-0). First, this concept defines means to designate certain locations in the AUTOSAR meta-model as *variation points*. A point roughly consists of a condition (under which conditions is this variation

151 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

active?) and a binding time (when should this variation be resolved?).c*()*

extensions are not restricted to specific AUTOSAR elements so that safety relevant information can be added and modified in several stages of the AUTOSAR Methodology. Thus, the AUTOSAR elements consumed by some of the nested tasks are modeled using the "General Autosar Artifact".

<span id="page-151-6"></span>**[TR\_METH\_02010] Predefined variants in Variant Handling** dA typical AUTOSAR model may contain a large number of variation points. However, usually only a relatively small number of variants (i.e., combinations of "active" variation points) is actively used.

<span id="page-151-2"></span>**[TR\_METH\_02011] Types of binding times** dThe AUTOSAR variant handling defines two kinds of binding times for AUTOSAR: the *latest binding time* and the *actual binding time*. They have the same kinds of values[21](#page-151-5), but are used in different contexts.c*[\(RS\\_-](#page-35-14)*

AUTOSAR defines the following binding times (presented here in chronological order):

The Generic Structure Template mentions two more binding times. First, there is FunctionDesignTime, which comes before SystemDesignTime, but is independent of BluePrintDerivationTime. Second, there is Runtime, which comes after PostBuild. These binding times are not covered by AUTOSAR and mentioned here

<span id="page-151-3"></span>**[TR\_METH\_02012] Definition of a binding time** dIt should also be noted that a binding "time" is not really a point in time, but rather denotes a phase in the development of

<span id="page-151-4"></span>**[TR\_METH\_02013] Latest Binding Time** dIn the AUTOSAR meta model, every variation point has a latest binding time, which is implemented by the tag Vh.Latest-BindingTime. As the name suggests, the latest binding time of a particular variation point puts an upper limit on *when* this point can be bound. A variation may be bound

<span id="page-151-5"></span><sup>21</sup>BlueprintDerivationTime and PostBuild are not part of the actual enum that is used in the meta-model, but they are implied by the structure of the variation point. See chapter 7 in the Generic

152 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Each predefined variant describes such a variant.c*()*

• BlueprintDerivationTime

an AUTOSAR system.c*[\(RS\\_METH\\_00074\)](#page-35-14)*

earlier than this time, but not later.c*[\(RS\\_METH\\_00074\)](#page-35-14)*

<span id="page-151-1"></span>**2.15.2.1 Latest Binding Time**

Structure Template [\[18\]](#page-19-0) are more details.

• SystemDesignTime

• PreCompileTime

• LinkTime

• PostBuild

only for completeness.

• CodeGenerationTime

<span id="page-151-0"></span>**2.15.2 Binding Times**

*[METH\\_00074\)](#page-35-14)*

For example, the latest binding time for a software component which is part of a composition is PostBuild. In other words, an ECU can be configured to decide at startup

However, it is not always possible to bind a variant at the latest *possible* time. To continue the above example, making all software components PostBuild means that an executable always contains code and other resources for all software components, regardless whether it gets activated or not. Because of this, it may happen that the executable becomes too large to fit onto its designated ECU. If this is the case, the software component needs to be bound earlier, typically at PreCompileTime or even at

This is not the only scenario that leads to this decision. For example, a software component might contain two or more subcomponents each of which is specific to a certain vendor. In this case, before delivering the software component to a specific vendor, it is custom to remove the subcomponents that are targeted at the other vendor(s). This

There are also cases where there is an implicit (i.e., not stated of the meta-model) lower limit for the binding time of a variation point. For example, if a variant in software component A uses a variant in software component B, then the binding times need to be coordinated. Component A cannot be SystemDesignTime if component B is

<span id="page-152-1"></span>**[TR\_METH\_02014] Actual Binding Time** dThis brings us to the actual binding time of a variation point, which is stored in an attribute[22](#page-152-2) of the variation point. Again, it is not mandatory that the variation point is bound exactly at this stage; it rather states that

This binding time may be earlier than the latest binding time.c*[\(RS\\_METH\\_00074\)](#page-35-14)*

As explained in the previous section, composition of software components can be bound at PostBuild, but it is not always desirable or even feasible to do so. In such

Also, unlike the latest binding time, which is a *meta model* element and is stated on M2 level, this binding time is a *model* element associated with a variation point and is

That is, the binding time of a variation point limits the point at which a *particular* variation point has to be bound, but this binding time is again constrained by the *latest*

<span id="page-152-2"></span><sup>22</sup>The attribute is named bindingTime and is located at the ConditionByformula element of a variation point. For an AttributeValueVariationPoint, it is contained in the attribute binding-

153 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

whether a software component is active or not.

can obviously be done at PrecompileTime the latest.

PostBuild, but makes use of software component A.

the variation point must not be bound at a later stage.

a case. bindingTime should state an earlier binding time.

<span id="page-152-0"></span>**2.15.2.2 Actual Binding Time**

stated on M1 level.

*binding time*.

Time.

SystemDesignTime.

<span id="page-153-4"></span>**[TR\_METH\_02015] Definition of variants** dA variant is almost always more than a single variant point or a single system constant. Typically, a variant is a list of value assignments to system constants or postbuild variant conditions. In an AUTOSAR model, such a list is represented by an instance of the meta-class PredefinedVariant, see

<span id="page-153-2"></span>**[TR\_METH\_02016] [Evaluated Variant Set](#page-183-2)** dSimilarly, an instance of the metaclass [EvaluatedVariantSet](#page-451-0) is a set of PredefinedVariants that are known to work (or not to work) for a certain element of the meta-model, for example a specific software component. Evaluated variants may be used to exchange information about known variants between different vendors, for example to document which variants of

In the Methodology SPEM model, the variant selectors are represented by the [Eval](#page-183-2)[uated Variant Set](#page-183-2) artifact which is created by the [Evaluate Variant](#page-175-1) task.c

This information is necessary because there is a extremely high number of *possible*

<span id="page-153-3"></span>**[TR\_METH\_02017] Use of [Predefined Variant](#page-187-2)** dThe set of system constants that are contained in an instance of PredefinedVariant usually affect a number of variation points, which are at different locations in the model and have different binding

Hence, a predefined variant cannot be directly associated with a specific location in the meta-model, or a certain binding time. On the contrary, a PredefinedVariant is used for several meta-model elements and at different binding times.c*[\(RS\\_METH\\_-](#page-36-6)*

Whether a variation point is included in a system or not is determined by one or more variables. If the binding time of a variation point is anywhere from SystemDesignTime to LinkTime, then the variation point contains an expression that is based on system constants (see artifact [System Constant Value Set](#page-189-2)). If this expression evaluates to true, then the variation point is included in the system. PostBuild uses a simplified scheme that allows only a single comparison with a PostBuildVariantCriterion

<span id="page-153-5"></span>**[TR\_METH\_02018] Choosing variants** dSo, a variant is *chosen* as soon as the values for the respective system constants or postbuild variant conditions have been determined. This is usually done by selecting a PredefinedVariant, which contains the respective values. This selection must obviously happen before a variation point is bound. But, it does not need to happen *immediately* before a variation point is bound.c

154 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

definition of artifact [Predefined Variant](#page-187-2).c*[\(RS\\_METH\\_00208\)](#page-36-2)*

a software component have been tested and are known to work.

*[\(RS\\_METH\\_00075,](#page-36-5) [RS\\_METH\\_00076,](#page-36-6) [RS\\_METH\\_00208\)](#page-36-2)*

variants, but only a very small subset of them are feasible.

<span id="page-153-0"></span>**2.15.3 Defining Variants**

times.

*[00076,](#page-36-6) [RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-153-1"></span>**2.15.4 Choosing Variants**

(technically, an ARElement).

*[\(RS\\_METH\\_00208\)](#page-36-2)*

For example, the system constants that determine a PreCompileTime variation point may already have been chosen at SystemDesignTime, but the actual binding has to be delayed to PreCompileTime because of a dependency on another software components that have the binding time PreCompileTime, as described in Section

Furthermore, since PredefinedVariant spans several variation points, which may have different binding times, some might have a binding time (latest or even actual) immediately after the PredefinedVariant has been chosen, and the others might

Finally, the decision to go for a particular variant is often tied to vendor specific pro-

Hence, the time at which a particular variant is chosen is often not the same as the time when the associated variation points are bound. In summary, a variant must be chosen some time before it is bound, but the actual time when this is happening is not

A binding time is not (as the name probably suggests) a precise point in time, but rather a classification of processing steps. For example, the binding time CodeGenerationTime refers to a transformation step from an *AUTOSAR model* in ARXML format

In this section, we define binding times for artifacts and tasks in the methodology.

<span id="page-154-2"></span>**[TR\_METH\_00001] Definition of Binding Time for Tasks** dA task has binding time

• Any task that works on the model *may* bind variation points that have the binding

• Any task that *generates* code needs to bind open variation points that have the binding time CodeGenerationTime. All variation points with earlier binding

155 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[2.15.2.2.](#page-152-0)

have a later binding time.

<span id="page-154-1"></span>**2.16.1 Overview**

This means in particular:

to *code*.

cesses that follow their own timeline.

<span id="page-154-0"></span>**2.16 Definition of Binding Times**

X if it binds variation points of binding time X.

times must have been bound by then.

time SystemDesignTime.

determined by AUTOSAR, and is also quite vendor specific.

[23](#page-155-2) All variation points with earlier bind-

• Similarly, any task that *compiles* code needs to bind open variation points that

At this time, the *values* for PostBuildVariantConditions of variation points must also be bound. These values have a latest binding time of PreCompile-

In all these cases, the system constants that are needed by the condition of a variation

In the Methodology library, the binding time of a task is indicated by a value of the tag Meth.bindingTime for those tasks which *always* can be associated with this binding time. It is *not* indicated for tasks that only optionally bind variations. This typically is the case for all tasks that only work on the ARXML model, for example, it is up to the concrete process whether a task like [Extract ECU Topology](#page-301-3) shall bind any

<span id="page-155-0"></span>**[TR\_METH\_00002] Definition of Binding Time for Artifacts** dIn an artifact with bind-

We do not denote such a binding time for artifacts in the Methodology library, because their binding time typically depends on the context. However, this definition could be used to assign a binding time to an artifact as part of a specific use case.c*[\(RS\\_METH\\_-](#page-35-14)*

<span id="page-155-1"></span>**[TR\_METH\_00003] Definition of Binding Time for Artifacts in the context of particular tasks** dIf an artifact of binding time X is used as input or output of a particular task, then all variation points *related to that task* with binding time up to X shall be

This in particular means that if the artifact is input to the task, then binding time variation

If the artifact is output to the task, it is granted that the such created artifact has all

In the Methodology library, this is indicated by a value of the tag Meth.bindingTime attached to a Consumes/ConsumedBy resp. Produces/ProducedBy relationship.

Note that the tag Meth.bindingTime is not applicable to inout relationships, as the binding time values according to the above definition are usually different for the inputs and outputs of a particular task. If it is important to express these binding times, the

<span id="page-155-2"></span><sup>23</sup>Note that in case of the RTE code, the technical step of binding PreCompileTime variants is partially done by a preparatory task which runs before the actual compilation, see [Generate RTE](#page-409-1) [Prebuild Dataset](#page-409-1). That means in particular, the relevant system constants must be defined before executing this preparatory task. The binding time of actual compilation task [Compile ECU Source](#page-411-1)

<span id="page-155-3"></span><sup>24</sup>The variation point is still PostBuild: the PostBuildVariantCondition is fixed at PreCompile-Time, but the comparison with the associated PostBuildVariantCriterion occurs at PostBuild-

156 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

point obviously must be defined before the variation point is bound.

ing time X, all variation points up to binding time X shall be bound.

have the binding time PreCompileTime.

ing times must have been bound by then.

variations.c*[\(RS\\_METH\\_00074,](#page-35-14) [RS\\_METH\\_00075\)](#page-36-5)*

points X shall be bound and the task relies on this.

variation points of binding time X bound.

[Code](#page-411-1) is indicated as CompileTime in this case.

VariantCriterion. See the Generic Structure Template [\[18\]](#page-19-0) for details

Time[24](#page-155-3)

*[00074\)](#page-35-14)*

bound.

.

inout relation must be split into an input (i.e. ConsumedBy) and output (i.e. Pro-

Figure [2.69](#page-156-1) presents an overview of binding times as used in the AUTOSAR methodology. Boxed elements in this figure correspond to binding times, and the connections

Model + Requirements

BluePrintDerivationTime FunctionDesignTime

ARXML

InitialBindingTime

ARXML

Function Model

CodeGenerationTime

Source Code

PreCompileTime

Bound Source Code

CompileTime

Object Code

LinkTime

Executable, Configuration Data Set

PostBuild

<span id="page-156-1"></span>RunTime

**Figure 2.69: Overview of Binding Times**

157 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-156-0"></span>**2.16.2 A Classification of Artifacts with respect to Binding Times**

duces) relation.c*[\(RS\\_METH\\_00074\)](#page-35-14)*

between them characterize artifacts.

**Model, Requirements, Functional Model** These refer to models that are not an

**ARXML** An *ARXML* artifact is a XML document that conforms to the AUTOSAR XML

**Source Code** A *Source Code* artifact is text written using the syntax of a programming

**Bound Source Code** A *Bound Source Code* artifact contains source code without any

**Object Code** An *Object Code* is the output of a compiler. Object code is typically

**Executable** An *Executable* is an artifact that can run on an ECU. It is often similar to

**Configuration Data Set** A *Configuration Data Set* is a set of assignments to Post-

<span id="page-157-1"></span>Table [2.57](#page-157-1) presents an overview of the binding times in AUTOSAR Variant Handling.

**Binding Time AUTOSAR Metamodel AUTOSAR Methodology**

**Table 2.57: Binding Times in Meta Model and Methodology**

158 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Variant handling in the AUTOSAR meta model supports the following binding times:

BlueprintDerivationTime partially yes

InitialBindingTime no yes SystemDesignTime yes yes CodeGenerationTime yes yes PreCompileTime yes yes CompileTime unused yes LinkTime yes yes PostBuild yes yes

FunctionDesignTime out of scope out of scope

Runtime out of scope out of scope

machine code, but may also include descriptive information in a format such as

*Object Code*; the difference between the two is that the former does not provide

*Source Code* may be generated by hand, or may be the output of a code gener-

a requirements document.

language, for example such as C or C++.

unbound precompile variation points.

means for execution on an ECU.

BuildVariantCriterion.

<span id="page-157-0"></span>**2.16.3 Classification of Binding Times**

• BlueprintDerivationTime

• SystemDesignTime

• CodeGenerationTime

schema.

ator.

XML.

*AUTOSAR Model*. For example, a *Model* may be a Matlab/Simulink model or

<span id="page-158-2"></span>**[TR\_METH\_02020] Definition of latest Binding Time for a variation point in the meta-model** dAll these binding times may be used in the tag Vh.latestBindingTime, which is used to define the latest binding time for a

The actual binding time of a variation point is stored in the attribute [bindingTime](#page-448-1) of the [ConditionByFormula](#page-448-2) of a [VariationPoint](#page-461-0), and can only use the values SystemDesignTime, CodeGenerationTime, PreCompileTime, LinkTime.c

The AUTOSAR methodology utilizes two more binding times, InitialBinding-Times to characterize artifacts where no variation points are bound, and Compile-Time to distinguish between preprocessing and compiling of code. Finally, FunctionDesignTime and Runtime are not in the scope of AUTOSAR variant handling

At BlueprintDerivationTime, a model is derived from Blueprints. For example, a function design tool provides the option to derive objects from a predefined set of blueprints. See [\[2\]](#page-18-1) for more details. This is different from the variant handling defined

BlueprintDerivationTime is out of the scope of this document, but mentioned

At FunctionDesignTime, a software architecture independent model for (control) systems is developed. Typical tools used at this stage are *Matlab/Simulink*, or *ASCET-*

If a function design tool supports variant handling according to AUTOSAR it has no other choice than using CodeGenerationTime or later as binding time in the gener-

FunctionDesignTime is out of the scope of this document (as long as it does not

159 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

affect calibration measurements), but mentioned here for completeness.

in this chapter, but it uses the same meta model features (see [\[18\]](#page-19-0)).

• PreCompileTime

variation point in the meta model.

but mentioned here for completeness.

<span id="page-158-0"></span>**2.16.3.1 BlueprintDerivationTime**

**Input Artifacts:** Model, Requirements

<span id="page-158-1"></span>**2.16.3.2 FunctionDesignTime**

• LinkTime

• PostBuild

*[\(RS\\_METH\\_00074\)](#page-35-14)*

here for completeness.

**Output Artifacts:** ARXML

ated AUTOSAR artifacts.

*MD*.

**Input Artifacts:** Model, Requirements

**Output Artifacts:** Function model

<span id="page-159-0"></span>**2.16.3.3 InitialBindingTime**

blueprints in ARXML format.

**Output Artifacts:** ARXML.

<span id="page-159-1"></span>**2.16.3.4 SystemDesignTime**

• Designing the Topology

ARXML format.

**Output Artifacts:** ARXML.

mixture of both.

SystemDesignTime.

**Input Artifacts:** ARXML.

<span id="page-159-2"></span>**2.16.3.5 CodeGenerationTime**

• Designing the VFB

At InitialBindingTime, no variation points are bound. This binding time is needed to

**Input Artifacts:** Model, Requirements, Function model, AUTOSAR models from

express a state where no SystemDesignTime points are bound in artifact

• SWC Prototypes and the Connections between SWCprototypes

**Input Artifacts:** Function model, Requirements, AUTOSAR models from blueprints in

At this step, code is generated. This may be done either by hand, or using a tool, or a

Handwritten code is typically based on a requirements document, whereas generated code is usually created from a model that was designed at FunctionDesignTime or

Both the requirements and the model may contain variants, but code is only generated

160 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

for those variants that have been selected, or which need to be resolved later.

• Designing the Communication Matrix and Data Mapping

SystemDesignTime is characterized by the following tasks:

• Software Component types (Interfaces)

• ECUs and interconnecting Networks

**Output Artifacts:** Source Code.

code will not be available at later stages.

**Output Artifacts:** Bound Source Code.

**Input Artifacts:** Bound Source Code.

**Output Artifacts:** Object code.

**Input Artifacts:** Object code.

**Output Artifacts:** Executable program.

**Input Artifacts:** Source Code.

<span id="page-160-1"></span>**2.16.3.7 CompileTime**

ing unused code paths.

<span id="page-160-2"></span>**2.16.3.8 LinkTime**

constant needs to be bound after code generation.

At PreCompileTime, a preprocessor (e.g., the C preprocessor) is used to further

There are several reasons for such an exclusion: code is not required for the selected variant(s), code is incompatible with the selected variant(s), or code requires resources that are not present in the selected variant(s). The code that is excluded at this stage

PreCompileTime is typically used for handwritten code (for which SystemDesign-Time and CodeGenerationTime obviously cannot not take effect) or when a system

At CompileTime, source code that has already been processed by a macro processor such as the C preprocessor and stripped of all PreCompileTime variation points is transformed into object code. The compiler might eliminate further variants by remov-

CompileTime is not used in the AUTOSAR meta model, but is used in the AUTOSAR

The configuration at this stage determines which modules are included in the resulting object code (executable), and which ones are omitted based on the selected variants.

161 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

methodology to discriminate between a preprocessor and a compiler.

customize the code and exclude parts of the code from the compilation process.

<span id="page-160-0"></span>**2.16.3.6 PreCompileTime**

PostBuild is the binding time which is bound latest at startup of the ECU. In other words this is everything between creation of the executable program and startup of the ECU.

The startup of the ECU is the PostBuild binding since and obviously cannot be resolved

Everything after startup and initialization is RunTime. Variant Handling at RunTime is

In the highly distributed development of an AUTOSAR system, there is a certain risk that symbolic names used in different development artifacts are not unique so that

<span id="page-161-4"></span>**[TR\_METH\_03000] Name spaces via [ARPackage](#page-446-1)s** dIn the "upstream" specification of an AUTOSAR system, a software component, a basic software module or configuration parameters via [AUTOSAR XML](#page-171-3) artifacts, such a risk can be widely avoided through the proper usage of [ARPackage](#page-446-1)s because they set up name spaces and may be nested (see also [General Autosar Artifact](#page-184-1)). Here it is recommended to follow similar rules as AUTOSAR is using for its own published artifacts, see [\[18,](#page-19-0) FO TPS Generic Structure Template]: [TPS\_GST\_00081], [TPS\_GST\_00083], [TPS\_-

However, certain symbols specified in the [AUTOSAR XML](#page-171-3) artifacts need to be transferred to other development artifacts in later process steps ("downstream") and will appear e.g. as symbols in C-code, as file names, as names displayed by calibration tools or in textual documents. Here we have in general two reasons for naming conflicts

<span id="page-161-5"></span>**[TR\_METH\_03001] Reasons for name conflicts in "downstream" artifacts** d

Due to the global name space of the C-language within one compilation unit, the risk of name conflicts is rather high if pieces of source code are integrated that were developed by different parties without coordinating the definition of symbols.

162 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

out of the scope of this document, but mentioned here for completeness.

**Input Artifacts:** Executable program, Configuration data set.

<span id="page-161-2"></span>**2.17 How to resolve Name Conflicts**

name conflicts may occur when applying software tools.

<span id="page-161-3"></span>**2.17.1 Reasons for Name Conflicts**

GST\_00086].c*[\(RS\\_METH\\_00208\)](#page-36-2)*

(which may also occur in combination):

• **Uncoordinated co-development**

<span id="page-161-0"></span>**2.16.3.9 PostBuild**

in the model.

**Output Artifacts:** –

<span id="page-161-1"></span>**2.16.3.10 Runtime**

The same can happen with names of header files or with symbols visible by the

In AUTOSAR, the programming language interfaces between software components and (to some extend) between basic software modules are restricted to certain patterns and are generated from ARXML, so the coordination effort is

In several cases the [shortName](#page-454-0) of an [ARElement](#page-446-2) corresponds to an identifier in the code (or to a part of such an identifier), sometimes also to a file name or a part of it. Since [shortName](#page-454-0)s are also used in the links between ARXML elements, it is hard to change such a name without impact on the overall design. This is for example the case for the names of the [AtomicSwComponentType](#page-447-0)s.

The AUTOSAR Runtime Environment (RTE) supports multiple instantiation of software components. This means, in a system and even on one ECU there can be several instances of a given [AtomicSwComponentType](#page-447-0). Each instance possesses its own data (managed by the RTE), but there is only one artifact [\(](#page-241-1) [VFB Atomic Software Component](#page-241-1)) describing the whole type. If one needs a symbol identifying a particular component instance or particular data belonging to that instance (for example for display in a calibration tool), a conflict arises.

A similar thing happens with data elements or operation arguments in a [PortIn](#page-453-0)[terface](#page-453-0) or in a composite data type, if the enclosing element is reused in more

A different kind of "multiple instantiation" can occur in the basic software, if several driver modules implement the same interface (only distinguished by an instance identifier). In this case, we actually have different implementations of code, the modules only share the upper levels of description (artifacts [Basic Software](#page-371-2) [Module Description](#page-371-2) and [Basic Software Module Internal Behav-](#page-372-3)

<span id="page-162-0"></span>**2.17.2 Points in the Methodology where Name Conflicts are resolved**

the same or an earlier phase than the phase in which it would occur.

<span id="page-162-1"></span>• **[TR\_METH\_03002] Conflict solution at system design time** d

On the other hand we have multiple points in the methodology where to resolve those

In general we can distinguish between the development phase in which a name conflict is resolved and the phase in which it occurs (or would occur). Because a conflict usually prevents a certain task from being completed (e.g. compilation), it must be resolved in

This is mentioned mainly for completeness. Of course, a proper system design

163 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

restricted to the proper definition of the relevant symbols in ARXML.

linker.

• **Multiple instantiation**

than one context.

[ior](#page-372-3)).

c*()*

conflicts.

can avoid conflicts in the first place and if a name conflict still arises in a later phase, it is in principle possible to iterate over the system design. But in this chapter we focus on solutions that allow to resolve name conflicts in later process

Conflicts occurring at compile time or link time must be resolved (latest) at the time a developer is producing the code and/or the ARXML descriptions leading to the generation of code. In other words, this has to happen within the activities [De](#page-58-0)[velop an Atomic Software Component](#page-58-0) or [Develop BSW Module](#page-92-3). Note that in the worst case, such a conflict is detected not before integration time (during activity [Build Executable](#page-110-1)) which means that some kind of iteration of the

During ECU integration time (latest) it is still possible to resolve name conflicts that would occur in tasks after the software build, e.g. during generation of A2L

This mechanism allows to redefine a name in cases where the [shortName](#page-454-0) by default is used to generate RTE relevant code. This avoids to change the overall

This mechanism can be applied at coding time (activity [Develop an Atomic](#page-58-0) [Software Component](#page-58-0), task [Define SymbolProps for Types](#page-319-1)) and solves conflicts caused by uncoordinated development. Such changes - even if they do not influence the overall design of the software - should be agreed upon by the

Allows to redefine the software component type name that the RTE is using in its code. This resolves name clashes among different software component types

Allows to redefine the implementation data type name used in the code of the

<span id="page-163-4"></span><sup>25</sup>Note that this mechanism is not applicable for the prefixes used in the preprocessor code of memory sections. Conflicts among these preprocessor symbols due to duplicate component type names are not visible to the linker. However conflicts might occur when compiling and must be resolved manually.

164 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[25](#page-163-4)

This mechanism is provided for the following meta-model elements:

phases which usually causes less effort.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

<span id="page-163-2"></span>• **[TR\_METH\_03004] Conflict solution at ECU integration time** d

<span id="page-163-3"></span>• **[TR\_METH\_03005] Conflict solution via [SymbolProps](#page-461-1)** d

<span id="page-163-1"></span>• **[TR\_METH\_03003] Conflict solution at coding time** d

activities is required.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

<span id="page-163-0"></span>**2.17.3 Mechanisms for resolving Name Conflicts**

[AtomicSwComponentType](#page-447-0).[symbolProps](#page-448-3)

designed accidentally with the same [shortName](#page-454-0).

[ImplementationDataType](#page-452-0).[symbolProps](#page-452-1)

The mechanisms to resolve the name conflicts are:

files.c*[\(RS\\_METH\\_00006\)](#page-35-1)*

design in the ARXML model.

involved parties.

RTE and/or the components. This resolves name clashes among different imple-

For more information on the meta-model refer to [TPS\_SWCT\_01194] and [TPS\_SWCT\_01110] in [\[7,](#page-18-6) CP TPS Software Component Template].c*[\(RS\\_-](#page-36-2)*

This mechanisms is similar to the one described before. It allows to define a prefix for preprocessor literals (e.g. for enumeration types or upper/lower limits) created by the RTE generator contract phase. Also this mechanism solves conflicts caused by uncoordinated development and must be applied at coding time (part of task [Define Atomic Software Component Internal Behavior](#page-316-2)).

For more information refer to [TPS\_SWCT\_01157] in [\[7,](#page-18-6) CP TPS Software Com-

In case of a [RunnableEntity](#page-454-1) the symbol used in the code is already indepen-

[RunnableEntity](#page-454-1).[symbol](#page-457-0). However, since these symbols need to be unique in the scope of one RTE instance (see [constr\_2025] in [\[7,](#page-18-6) CP TPS Software Component Template]), also here a name conflict can occur at integration time if the

Similar to the cases discussed before, this conflict must be solved at coding time simply be changing the symbol. Note that such a change would not influence the overall design and can be done locally on one component (whose runnable shall be renamed) since the runnable symbol is hidden to other component by the RTE. Despite of that, the definition of unique runnable symbols still might need

This mechanism allows to assign identifiers to instances of model elements (e.g. software component instances or data element instances) so that they are unique in a certain scope, e.g. a system or an ECU. Thereby name conflicts are avoided, which would occur if simply the [shortName](#page-454-0)s of the ARXML elements would be used. In other words, this mechanisms solves the name conflicts arising from

The identifiers defined in this way are typically not used within the code, since AUTOSAR components do not rely on global variables. The main purpose is the usage within other artifacts which need to handle symbols out of the package context of the ARXML model, for example citation in documents (e.g. in artifact [Software Component Documentation](#page-339-2)) or input for measurement and

165 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

mentation data types designed accidentally with the same [shortName](#page-454-0).

[SwcInternalBehavior](#page-458-0).[includedDataTypeSet](#page-459-0).[literalPrefix](#page-453-1)

<span id="page-164-1"></span>• **[TR\_METH\_03007] Conflict solution in names of runnable entities** d

dent from the [shortName](#page-454-0) - it is always modeled via the attribute

definition of the symbols was not coordinated before.

some human coordination.c*[\(RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-164-2"></span>• **[TR\_METH\_03008] Conflict solution via [FlatMap](#page-451-1)** d

multiple instantiation of types in the ARXML model.

<span id="page-164-0"></span>• **[TR\_METH\_03006] Conflict solution via literal prefixes** d

The model element to be manipulated is:

ponent Template].c*[\(RS\\_METH\\_00208\)](#page-36-2)*

*[METH\\_00208\)](#page-36-2)*

calibration tools (e.g. in artifact [RTE Measurement and Calibration Sup](#page-428-2)[port Data](#page-428-2)). A special use case of the [ECU Flat Map](#page-314-2) is the the model transformation from the System to ECU Extract, where it is used to define additional

The point in the methodology where this mechanisms is applied depends of course on the use case. The typical tasks in the methodology library for defining a Flat Map are normally performed before integration time: [Generate or Ad](#page-258-1)[just System Flat Map](#page-258-1), [Define Partial Flat Map](#page-317-1) and [Generate or](#page-302-1) [Adjust ECU Flat Map](#page-302-1). But since identifiers in a [FlatMap](#page-451-1) are independent of the code, it can in principle be adjusted even at integration time in case a conflict

For more information see artifacts [System Flat Map](#page-282-1), [Partial Flat Map](#page-340-2) and [ECU Flat Map](#page-314-2), for the underlying meta-model parts refer to [\[8,](#page-18-7) CP TPS

This mechanism is similar to [FlatMap](#page-451-1). It allows to define additional names for model elements, either on top of an entry in a [FlatMap](#page-451-1) or standalone. The usage is also similar, but there are no standardized use cases in connection with the AUTOSAR RTE. It can be used in cases where the format of the [FlatMap](#page-451-1) is

For more information refer to the artifact [Alias Name Set](#page-182-4) and task [Define](#page-174-1) [Alias Names](#page-174-1). For the meta-model of [AliasNameSet](#page-447-1) refer to [\[8,](#page-18-7) CP TPS System Template]. The document [\[8,](#page-18-7) CP TPS System Template] also gives recommendations on how to transfer certain attributes below [AliasNameSet](#page-447-1) into an

If several "instances" of a basic software module (with different implementation but identical interface definition) are linked together, name conflicts have to be solved by defining "infixes". These are small pieces of strings denoting the module vendor and the instance role. They are used to extend globally visible C symbols and certain header file names. The mechanism is also relevant for the basic software scheduler APIs generated in task [Generate BSWM Contract](#page-353-1)

Though this mechanism solves a conflict of a certain kind of multiple instantiation, it is relevant to the code and thus must be applied at coding time. The description of the infixes has to be put into the artifact [Basic Software Module Imple-](#page-372-2)

For more information refer to [TPS\_BSWMDT\_04031] in [\[11,](#page-18-10) CP TPS BSW Module Description Template] and to [SWS\_BSW\_00102] in [\[9,](#page-18-8) CP SWS BSW Gen-

166 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

names of component prototypes.

System Template].c*[\(RS\\_METH\\_00208\)](#page-36-2)*

ASAM ASAP2 ("A2L") specification.c*()*

<span id="page-165-0"></span>• **[TR\_METH\_03010] Conflict solution via API Infixes** d

<span id="page-165-1"></span>• **[TR\_METH\_03009] Conflict solution via [AliasNameSet](#page-447-1)** d

occurs.

too restrictive.

[Header Files](#page-353-1).

[mentation Description](#page-372-2).

eral].c*[\(RS\\_METH\\_00208\)](#page-36-2)*

<span id="page-166-0"></span>**2.18 Data Exchange Points**

as how they are used in the further development.

at what time in the overall methodology.

described in [\[2,](#page-18-1) FO TPS Standardization Template].

quire analysis and adaptations of tools in each individual project.

[Profile of Data Exchange Point](#page-211-0)s intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the methodology. This use case describes the main steps to create these profiles as well

Complex supply chains with several different organizations, partners and tools are involved in the overall automotive system development. Real life projects have shown that the exchange of data between stakeholders and tools often doesn't work properly. Interoperability issues are often detected in late development phases and typically re-

The most severe issues are related to insufficient definition and harmonization of data exchange points: It is often unclear, which data is required and which constraints apply

To overcome this difficulty, AUTOSAR introduces the detailed description of data exchange points as one step of the development process. It is important to note that this step is not modeled explicitly in the overall view use case in chapter [2.1,](#page-38-1) but can rather be executed whenever an exchange of data may result in incompatibilities. Major ex-

The detailed approach of data exchange points with corresponding meta classes is

<span id="page-166-3"></span>**[TR\_METH\_01202] Create a [Profile of Data Exchange Point](#page-211-0)** dThere are several approaches of creating [Profile of Data Exchange Point](#page-211-0)s, each of them is based on a [Baseline Profile of Data Exchange Point](#page-210-2)s, which de-

• Analyze [Autosar Specification](#page-183-3)s or [General Non Autosar Artifact](#page-186-2)s such as tool documentation, documentation of previously used exchange formats (e.g. FIBEX, DBC, LDF) or company-specific documents describing contents for exchange artifacts in order to identify which parts of the AUTOSAR standard and the AUTOSAR data exchange format are relevant at the specific Data Exchange Point. This step may be started "from scratch" or may be based on an existing [Profile of Data Exchange Point](#page-211-0). AUTOSAR could provide predefined [Profile of Data Exchange Point](#page-211-0)s for typical Data Exchange

• Analyze existing [General Autosar Artifact](#page-184-1)s (AUTOSAR models) that are typically exchanged at a specific Data Exchange Point. This can help to figure out, which parts of the meta model are currently used. E.g. if the [General](#page-184-1) [Autosar Artifact](#page-184-1) contains FlexrayClusters the derived [Profile of Data](#page-211-0)

167 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

change points are e.g. given by the domain boundaries as seen in Figure [2.9.](#page-45-0)

Points which may be refined if necessary in individual projects.

<span id="page-166-1"></span>**2.18.1 Purpose**

<span id="page-166-2"></span>**2.18.2 Description**

fines default values, e.g.:

[Exchange Point](#page-211-0) might consider FlexrayClusters as relevant information. Note that this analysis can only deal as a first hint. Engineering know-how is required in order to identify if information is missing or if information was in the model that

<span id="page-167-1"></span>**[TR\_METH\_01204] Agreement on a profile for data exchange points** dAn important step in the development process is to agree on a specific profile. Several [Profile](#page-211-0) [of Data Exchange Point](#page-211-0)s might serve as an input. For example, profiles of different tools need to be agreed on in order to reduce the risk of tool interoperability issues. Therefore, common parts of the [Profile of Data Exchange Point](#page-211-0)s as well as potential interoperability issues need to be identified and a compromise need to be found. If an agreement on a profile exists, this profile can be used for validation

<span id="page-167-2"></span>**[TR\_METH\_01205] Validation based on an [Agreed Profile of Data Ex](#page-211-1)[change Point](#page-211-1)** dOnce there is an agreement on a profile, this can be used to continuously validate if the [General Autosar Artifact](#page-184-1)s (AUTOSAR models)s still conform with the [Agreed Profile of Data Exchange Point](#page-211-1). This can e.g. help to unveil unintended modifications of the AUTOSAR models because of changed tool

168 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

configurations or tool updates.c*[\(RS\\_METH\\_00083,](#page-36-7) [RS\\_METH\\_00084\)](#page-36-8)*

is not relevant for the specific Data Exchange Point.

c*[\(RS\\_METH\\_00083,](#page-36-7) [RS\\_METH\\_00084\)](#page-36-8)*

<span id="page-167-0"></span>**2.18.3 Workflow**

purposes.c*[\(RS\\_METH\\_00083,](#page-36-7) [RS\\_METH\\_00084\)](#page-36-8)*

Figure [2.70](#page-168-0) shows the work sequence for this use case.

General Autosar Artifact

0..\*

«input»

Baseline Profile of Data Exchange Point

1

*Activity* **Create Profile of Data Exchange Point**

Overview *Brief Description* Create a Profile of Data Exchange Point

+baseline

General Non Autosar Artifact

0..\*

«input»

«input»

«input»

Create Agreed Profile for Data Exchange Point

«output» 1

Agreed Profile of Data Exchange Point

1 «input»

Profile of Data Exchange Point

0..\*

«input»

1..\* «input»

Create Profile of Data Exchange Point

> «output» 1

Autosar Specification

0..\*

«input»

<span id="page-168-0"></span>Validate Compliance of Autosar Model against

**Figure 2.70: Data Exchange Point Workflow**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point

<span id="page-168-1"></span>5

169 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

4

*Description* There are several approaches of creating Profiles of Data Exchange Points, each of them is based on a Baseline Profile of Data Exchange Points, which defines default values, e.g.:

Consumes [Autosar Specification](#page-183-3) 0..\* The Autosar specifications that are analyzed in order to

**Table 2.58: Create Profile of Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point

*Brief Description* Analysis of input Profiles of Data Exchange Point with respect to tool interoperability issues and documentation of the results as an Agreed Profile of Data Exchange Point. *Description* In early phases of a project the Profiles of Data Exchange Point describe the requirements and

5

170 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [General Autosar Artifact](#page-184-1) 0..\* The analysis of existing Autosar models that are

could be refined if necessary in individual projects.

(1) Analyze Autosar specifications or General Non-Autosar Artifacts such as tool documentation, documentation of previously used exchange formats (e.g. FIBEX, DBC, LDF) or company-specific documents describing contents for exchange artifacts in order to identify which parts of the Autosar specifications and Autosar templates are relevant at the specific Data Exchange Point. This step could be started "from Scratch" or based on an existing Profile of Data Exchange Point. Autosar could provide predefined Profiles of Data Exchange Point for typical exchange scenarios which

(2) Analyze existing General Autosar Artifacts (Autosar models) that are typically exchanged at a specific Data Exchange Point. This can help to figure out, which parts of the meta model are currently used. E.g. if the General Autosar Artifact contains FlexrayClusters the derived Profile of Data Exchange Point should consider FlexrayClusters as relevant information. Note, that this analysis can only deal as a first hint. Engineer Know How is required in order to identify if information is missing or of information was in the model that is not relevant for the specific Data

In order to reduce the size of a Profile of Data Exchange Point it should only describe information that is not already provided by referenced Autosar standardized Baseline Profile of Data Exchange

exchange point.

Exchange Point.

LDF))

assertions of the involved tools. These Profiles are then analyzed. Aspects that are common on all Profiles have low risk of interoperability issues and can directly be copied into the Agreed Profile of Data Exchange Point. If the Profiles are different, potential interoperability issues need to be investigated and an agreement needs to be developed. This is a highly manual step that requires

default values of the Profile.

figure out which data is required for the given data

1 The Baseline Profile of Data Exchange Point defines the

0..\* Custom specification for data exchange (textual or

<span id="page-169-0"></span>tailor it so that new features are covered.

1 The new Profile of Data Exchange Point

0..\* An existing Profile of Data Exchange Point that is used as a starting point for a new Profile of Data Exchange Point. E.g. start with a profile of an old tool version and

typically exchanged at a specific Data Exchange Point can help during the development of a Profile of Data

non-AUTOSAR exchange format (e.g. FIBEX, DBC,

*Activity* **Create Profile of Data Exchange Point**

Exchange Point.

[Exchange Point](#page-210-2)

*Relation Type Related Element Mult. Note*

*Activity* **Create Agreed Profile for Data Exchange Point**

*Relation Type Related Element Mult. Note*

negotiation between the stakeholders.

Overview

Point.

Consumes [Baseline Profile of Data](#page-210-2)

Consumes [General Non Autosar](#page-186-2)

Consumes [Profile of Data Exchange](#page-211-0) [Point](#page-211-0)

Produces [Profile of Data Exchange](#page-211-0) [Point](#page-211-0)

[Artifact](#page-186-2)

1..\* The Profiles of Data Exchange Point that are analyzed with respect to interoperability issues.

1 The DataFormatTailoring and Baseline sections of the Agreed Profile of Data Exchange Point can be used to configure the validation engine of Autosar Validation Tools (e.g. provide rules for existence of elements or switch on/off individual semantic constraints)

1 The Baseline Profile of Data Exchange Point provides default values foe parameters that are not specified in

> Profile for Data Exchange Point. Default values of attributes that are not defined in the Agreed Profile of Data Exchange Point are retrieved from the Baseline

the Agreed Profile of Data Exchange Point.

Profile of Data Exchange Point.

<span id="page-170-0"></span>1 The Agreed Profile of Data Exchange Point

4

**Table 2.59: Create Agreed Profile for Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point

*Description* Once there is an agreement on a profile, this can be used to continuously validate if the exchanged

Consumes [General Autosar Artifact](#page-184-1) 1 An Autosar model can be validated against the Agreed

**Table 2.60: Validate Compliance of Autosar Model against Profile for Data Exchange**

171 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

General Autosar Artifgacts (Autosar models) still conform with the Agreed Profile of Data Exchange Point. This can e.g. help to unveil unintended modifications of the Autosar models because of

*Activity* **Validate Compliance of Autosar Model against Profile for Data Exchange Point**

changed tool configurations or tool updates.

*Relation Type Related Element Mult. Note*

[Exchange Point](#page-211-1)

[Exchange Point](#page-210-2)

*Brief Description* Validate the compliance of AUTOSAR models against a Profile for Data Exchange Point.

*Activity* **Create Agreed Profile for Data Exchange Point**

[Exchange Point](#page-211-1)

Overview

Consumes [Profile of Data Exchange](#page-211-0) [Point](#page-211-0)

Produces [Agreed Profile of Data](#page-211-1)

Consumes [Agreed Profile of Data](#page-211-1)

Consumes [Baseline Profile of Data](#page-210-2)

**Point**

<span id="page-171-0"></span>**3 Methodology Library**

to [\[18,](#page-19-0) FO TPS Generic Structure Template].

<span id="page-171-3"></span>**AUTOSAR XML**

**Source Code**

**Bound Source Code**

Java.

points.

**Object Code**

*Description* An artifact that conforms to the AUTOSAR XML schema.

This chapter contains the definition of work products and tasks used in several areas of AUTOSAR development. For the definition of the relevant meta-model elements refer

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

<span id="page-171-4"></span>**Table 3.1: AUTOSAR XML**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

*Description* A human readable artifact that conforms to a defined programming language syntax, such as C or

**Table 3.2: Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

<span id="page-171-5"></span>**Table 3.3: Bound Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

*Description* An Object Code is the output of a compiler. Object code is typically machine code, but may also

**Table 3.4: Object Code**

172 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

include descriptive information in a format such as XML.

*Description* A Bound Source Code artifact contains source code without any unbound precompile variation

<span id="page-171-1"></span>**3.1 Common Elements**

<span id="page-171-2"></span>**3.1.1 Work Product Kinds**

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

*Category (Work Product Kind)*

*Brief Description*

**Configuration Data Set**

main ECU code.

**Executable**

<span id="page-172-1"></span>**Text**

**Custom**

**Delivered**

organizations.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

*Description* This is a special kind of binary code containing configuration that can be loaded separately from the

<span id="page-172-0"></span>**Table 3.5: Configuration Data Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

*Description* An Executable is an artifact that can run on an ECU. It is often similar to Object Code; the difference between the two is that the former does not provide means for execution on an ECU.

**Table 3.6: Executable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

**Table 3.7: Text**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

**Table 3.8: Custom**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Product Kinds

**Table 3.9: Delivered**

173 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* These are collections of delivered work products. They form the basis of exchange between

*Description* A custom artifact format which is not further specified in the AUTOSAR Methodology.

*Description* A human readable artifact that is stored as plain text, rich text, PDF, etc.

General Documentation

General Autosar Artifact

an AUTOSAR artifact. Note that administration data can be defined on several levels, namely for the top-level package of a General Autosar Artifact, but also for sub-packages and for other Identifiables

Administration data include versioning information of the model element via the meta-class Doc Revision, and the aggregation of user specific data via so-called special data groups, meta-class

For more details on the administration data content refer to document ID 202 FO\_TPS\_Generic

<span id="page-173-0"></span>**3.1.2 Tasks**

*Brief Description*

<span id="page-173-1"></span>**3.1.2.1 Add General Documentation**

*Task Definition* **Add General Documentation**

Add General Documentation

*Description* Add General Documentation to work products (AR\_MET\_REQ069)

Define Admin Data

within the XML description.

StructureTemplate. *Relation Type Related Element Mult. Note*

Produces [General Autosar Artifact](#page-184-1) 1

*Relation Type Related Element Mult. Note*

Produces [General Documentation](#page-182-3) 1

<span id="page-173-2"></span>**3.1.2.2 Define Admin Data**

*Task Definition* **Define Admin Data**

Sdg.

<span id="page-173-3"></span>«output» 1

**Figure 3.1: Add General Documentation**

**Table 3.10: Add General Documentation**

«output» 1

<span id="page-173-4"></span>**Figure 3.2: Define Admin Data**

*Description* Generic task to define administration data (metamodel element AdminData) of an Identifiable within

**Table 3.11: Define Admin Data**

174 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks *Brief Description* Generic task to define admin data of an Identifiable within an AUTOSAR artifact.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

Alias Name Set

0..1 Needed for definition of alias names in the scope of delivered software components.

the System Description.

system extract or ECU scope, depending of the role of

<span id="page-174-0"></span>**3.1.2.3 Define Alias Names**

*Task Definition* **Define Alias Names**

Delivered Atomic Software Components

by A2L tools). *Relation Type Related Element Mult. Note*

[Components](#page-335-0)

Produces [Alias Name Set](#page-182-4) 1

Consumes [Delivered Atomic Software](#page-335-0)

System Description

0..1 «input»

> 0..1 «input»

*Brief Description* Define a set of alias names for AUTOSAR model elements.

Define Alias Names

<span id="page-174-1"></span>**Figure 3.3: Define Alias Names**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

*Description* The usual mechanism for defining global names for nested elements within an AUTOSAR XML

which require additional alias names which can be defined by this task.

Consumes [System Description](#page-270-0) 0..1 Needed for definition of alias names with system,

**Table 3.12: Define Alias Names**

175 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output» 1

model is the Flat Map. However in the cooperation with non-AUTOSAR tools, there are uses cases

It can be applied on System and on ECU level as well. Possible use cases are for example: • The names defined by an ECU Flat Map, System Flat Map or Partial Flat Map shall be superseded when used by an external tool (e.g. in order to use a more general string format). • Resolve name conflicts for elements which cannot be referred in the context of a Flat Map (e.g. for elements directly defined in the scope of ARPackages, like System Constants to be displayed

Evaluate Variant Evaluated Variant Set

«output» 1

«input» 0..\* «input» 0..1

<span id="page-175-1"></span>**Figure 3.4: Evaluate Variant**

*Description* Create or modify an Evaluated Variant Set in order to document the outcome of an evaluation of

**Table 3.13: Evaluate Variant**

176 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

particular variants. This namely means setting the "approval status" in relation to a given set of PredefinedVariants and a given set of model elements (e.g. a particular Software Component) which

This is a general task which can be applied on different levels, therefore the input is modeled as

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

*Brief Description* Document the evaluation of variants in the software description.

<span id="page-175-0"></span>**3.1.2.4 Evaluate Variant**

Postbuild Variant Set

*Task Definition* **Evaluate Variant**

0..\*

were evaluated.

Consumes [General Autosar Artifact](#page-184-1) 1..\* Consumes [Evaluated Variant Set](#page-183-2) 0..1 Consumes [Postbuild Variant Set](#page-186-3) 0..\* Consumes [Predefined Variant](#page-187-2) 0..\* Consumes [System Constant Value Set](#page-189-2) 0..\* Produces [Evaluated Variant Set](#page-183-2) 1

General Autosar Artifact. *Relation Type Related Element Mult. Note*

General Autosar Artifact

«input»

«input»

0..\*

1..\*

Predefined Variant

System Constant Value Set

«input»

<span id="page-176-1"></span>BSW Module Preconfigured Configuration

Software Component Developer

1..\*

+MemMapAddressingModeSet

<span id="page-176-0"></span>**3.1.2.5 Define Memory Addressing Modes**

Define Memory Addressing Modes

*Task Definition* **Define Memory Addressing Modes**

mapping header files.

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Module](#page-190-1)

Performed by [Software Component](#page-193-0)

[Developer](#page-190-1)

[Developer](#page-193-0)

[Configuration](#page-369-2)

Produces [BSW Module Preconfigured](#page-369-2)

for a specific integration project.

Meth.bindingTime = SystemDesignTime

*Brief Description*

«output»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

«performs»

1

0..1

**Figure 3.5: Define Memory Addressing Modes**

*Description* Define the compiler specific configuration used in a later task to generate the "pragmas" in memory

1

0..1

**Table 3.14: Define Memory Addressing Modes**

177 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The output (container MemMapAddressingModeSet) is treated as pre-configured configuration values for the "module" MemMap, because it can be prepared independently from the configuration

1..\* MemMapAddressingModeSet:

Meth.bindingTime = SystemDesignTime

Basic Software Module Developer

«performs»

Software Component Developer

ECU Configuration Values

ECU Integrator

Configure Memmap Allocation

0..1

«performs»

+MemMapAllocation

0..1 «performs»

1

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation

and addressing modes.

0..1

«output»

**Figure 3.6: Configure Memmap Allocation**

For more information refer to document ID 128 CP\_SWS\_MemoryMapping.

0..1

0..1

5

178 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The output is to be used for generating memory mapping headers during ECU integration as well as

MemMapAllocation defines a mapping between abstract memory sections used in BSW or SWC code and compiler specific configuration elements. The abstract sections are identified via links to SwAddrmethods (generic mapping) resp. MemorySections of the XML input files. The compiler specific configuration is given as a pre-configured configuration for module "MemMap" via the

Basic Software Module Developer

«performs»

<span id="page-177-1"></span>BSW Module Preconfigured Configuration

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

*Description* Configure the ECU Configuration part MemMapAllocation for module "MemMap".

for BSW and SWC compiling/linking in local environments.

container MemMapAddressingModeSet.

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Module](#page-190-1)

Performed by [Software Component](#page-193-0)

[Developer](#page-190-1)

[Developer](#page-193-0)

Consumes [BSW Module Preconfigured](#page-369-2)

Performed by [ECU Integrator](#page-191-0) 0..1

[Configuration](#page-369-2)

+MemMapAddressingModeSet 1..\*

«input»

<span id="page-177-0"></span>**3.1.2.6 Configure Memmap Allocation**

0..\*

+SwAddrMethods

+MemorySections

+MemorySections 0..\* «input»

0..\*

*Task Definition* **Configure Memmap Allocation**

*Brief Description*

«input»

«input»

VFB Types

Basic Software Module Implementation Description

Atomic Software Component Implementation

mapping. Note that one SwAddrmethod can represent

Standard Header Files

1

ECU Integrator

4

Consumes [VFB Types](#page-247-1) 0..\* SwAddrMethods: SwAddrMethods used for the generic

**Table 3.15: Configure Memmap Allocation**

Generate BSW Memory Mapping Header

**Figure 3.7: Generate BSW Memory Mapping Header**

179 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

0..\* MemorySections:

0..\* MemorySections:

Basic Software Module Description

«performs»

«performs»

several memory sections.

Meth.bindingTime = SystemDesignTime

Basic Software Module Developer

+BSW\_MemMap

0..1

1

*Task Definition* **Configure Memmap Allocation**

[Component Implementation](#page-338-1)

[Implementation Description](#page-372-2)

<span id="page-178-0"></span>**3.1.2.7 Generate BSW Memory Mapping Header**

+SwAddrMethod 1..\*

+MemorySections

+DependencyOnArtifact

+MemMapAddressingModeSet

«input»

Produces [ECU Configuration Values](#page-424-1) 1 MemMapAllocation:

Consumes [Atomic Software](#page-338-1)

Consumes [Basic Software Module](#page-372-2)

BSW Module Preconfigured Configuration

VFB Types

+infixes 1

1

1

1..\*

«input»

«input»

«input»

«input»

«input»

+shortName 0..1

«input»

«input»

Basic Software Module Implementation Description

ECU Configuration Values

+moduleDescription

+MemMapAllocation

0..1

1

*Task Definition* **Generate BSW Memory Mapping Header**

Inputs are:

part of the generated file name.

configuration elements.

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

[Implementation Description](#page-372-2)

[Implementation Description](#page-372-2)

Performed by [ECU Integrator](#page-191-0) 1

[Developer](#page-190-1)

Performed by [Basic Software Module](#page-190-1)

Consumes [Basic Software Module](#page-372-2)

Consumes [Basic Software Module](#page-372-2)

Consumes [Basic Software Module](#page-372-2)

Consumes [BSW Module Preconfigured](#page-369-2)

Consumes [Basic Software Module](#page-371-2)

[Configuration](#page-369-2)

[Description](#page-371-2)

mapping for this environment.

Meth.bindingTime = CodeGenerationTime

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

*Description* Generate a memory mapping header to be used for one BSW module (the default case) or a group

complete BSW of one build environment is possible, but deprecated.

content of the generated file is compiler specific (#pragma statements).

referred by MemorySection as well as by MemMapAllocation.

file name (element DependencyOnArtifact) overriding the default rule.

whole BSW (EcucValueCollection.ecucValue.moduleDescription).

0..1

Consumes [ECU Configuration Values](#page-424-1) 1 MemMapAllocation: Mapping of the abstract sections

Consumes [VFB Types](#page-247-1) 1..\* SwAddrMethod: Referred SwAddrMethods

5

180 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-179-0"></span>of BSW modules (e.g. an ICC2 BSW cluster). Note that the usage of one MemMap.h for the

This task can be used in ECU scope or with preliminary scope to test BSW modules. Note that the

• From Basic Software Module Description: The shortName is used (in the default case) as the first

• From VFB Types: Properties of abstract sections given by SwAddrmethods, which in turn are

• From Basic Software Module Implementation Description: Names of the individual abstract sections (preprocessor macros) used in the code (including optional prefixes overriding the default rule); optional infixes for the file name (if the default rule is used); optional declaration of

• From Preconfigured Configuration for module "MemMap": Collection of compiler specific

• From ECU Configuration for module "MemMap" : MemMapAllocation - this is the concrete

• From ECU Configuration: Find the list of used BSW modules in case the task is done for the

1 DependencyOnArtifact: Can be used to override the default name of the memory mapping header file.

1 MemorySections: MemorySections defined for a BSW module. This input includes optional prefixes for memory sections overriding the default rule. Meth.bindingTime = SystemDesignTime

1 infixes: Optional infixes (denoting instance and vendor ID) to be used within the created header file name.

> (SwAddressMethods for generic mapping resp. Memory Section Elements for specific mapping) to the compiler

specific configuration elements for memory allocation.

Meth.bindingTime = SystemDesignTime

specific MemMapAddressingModes. Meth.bindingTime = SystemDesignTime

1..\* MemMapAddressingModeSet: Collection of compiler

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

default rule applies.

0..1 shortName: The BSW module's shortName is used as the first part of the generated file name, in case the

Meth.bindingTime = SystemDesignTime

ValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

used for one or more BSW modules in a given build

The file name has in the standardized case a form like {Mip}\_MemMap.h in which the prefixes {Mip} are determined by the BSW module (or BSW cluster) name

However, it is also possible to create a completely different filename via explicit declaration in the BSW

Meth.bindingTime = CodeGenerationTime

Software Component Developer

1

+SWC\_MemMap

For more detailed rules on the name of the generated file refer to document ID 128 CP\_SWS\_Memory

> Standard Header Files

1

ECU Integrator

4

Consumes [ECU Configuration Values](#page-424-1) 0..1 moduleDescription: List of used BSW modules (Ecuc

Produces [Standard Header Files](#page-187-3) 1 BSW\_MemMap: The memory mapping header file to be

**Table 3.16: Generate BSW Memory Mapping Header**

environment.

Mapping.

and optional infixes.

Module Implementation.

Generate SWC Memory Mapping Header

«performs»

«performs»

«output»

**Figure 3.8: Generate SWC Memory Mapping Header**

181 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1

*Task Definition* **Generate BSW Memory Mapping Header**

<span id="page-180-0"></span>**3.1.2.8 Generate SWC Memory Mapping Header**

+SwAddrMethod

+MemorySections

1..\*

1

BSW Module Preconfigured Configuration

Atomic Software Component Implementation

VFB Types

ECU Configuration Values

0..1

1

+RteImplementationRef

+MemMapAllocation

+MemMapAddressingModeSet 1..\* «input»

«input»

«input»

«input»

«input»

*Task Definition* **Generate SWC Memory Mapping Header**

Inputs are:

configuration elements.

*Relation Type Related Element Mult. Note*

[Component Implementation](#page-338-1)

Performed by [ECU Integrator](#page-191-0) 1

[Developer](#page-193-0)

Consumes [BSW Module Preconfigured](#page-369-2)

[Configuration](#page-369-2)

Performed by [Software Component](#page-193-0)

Consumes [Atomic Software](#page-338-1)

mapping for this environment.

Meth.bindingTime = CodeGenerationTime

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Tasks

*Description* Generate the memory mapping header file for one build environment and one Atomic Software

referred by MemorySection as well as by MemMapAllocation

abstract sections (preprocessor macros) used in the code.

0..1

Consumes [ECU Configuration Values](#page-424-1) 1 MemMapAllocation: Mapipng of the abstract sections

Consumes [VFB Types](#page-247-1) 1..\* SwAddrMethod: Referred SwAddrMethods

Consumes [ECU Configuration Values](#page-424-1) 0..1 RteImplementationRef: Existence of SWCs could be

Produces [Standard Header Files](#page-187-3) 1 SWC\_MemMap: One header per software component

**Table 3.17: Generate SWC Memory Mapping Header**

182 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

name.

Mapping.

<span id="page-181-0"></span>Component. This task can be used in ECU scope or with preliminary scope to test software component. Note that the generated header file is compiler specific (#pragma statements).

• From VFB Types: Properties of abstract sections given by SwAddrmethods, which in turn are

• From Software Component Implementation, element MemorySection: Names of the individual

• From Preconfigured Configuration for module "MemMap": Collection of compiler specific

• From ECU Configuration for module "MemMap" : MemMapAllocation - This is the concrete

• From ECU Configuration: Find (optionally) the list of used software component implementations by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef"

1 MemorySections: MemorySections defined for an

Meth.bindingTime = SystemDesignTime

specific MemMapAddressingModes. Meth.bindingTime = SystemDesignTime

1..\* MemMapAddressingModeSet: Collection of compiler

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

SwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

type for a given build environment.

(SwAddressMethods for generic mapping resp. Memory Section Elements for specific mapping) to the compiler

specific configuration elements for memory allocation.

identified by usage of the RTE ECU Configuration "Rte

The file name follows the pattern {componentType Name}\_MemMap.h in which the prefix componentType Name is determined by the software component type

For more detailed rules on the name of the generated file refer to document ID 128 CP\_SWS\_Memory

Meth.bindingTime = CodeGenerationTime

Atomic Software Component.

<span id="page-182-0"></span>**3.1.3 Work Products**

*Kind* Custom

Produced by [Add General](#page-173-3)

<span id="page-182-2"></span>**3.1.3.2 Alias Name Set**

*Artifact* **Alias Name Set**

*Kind* AUTOSAR XML

Use meta model element

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Add Documentation to the](#page-320-1)

[Components](#page-335-0)

Aggregated by [System Description](#page-270-0) 0..\* Produced by [Define Alias Names](#page-174-1) 1

Consumed by [Generate A2L](#page-416-1) 0..\*

*Brief Description*

<span id="page-182-1"></span>**3.1.3.1 General Documentation**

*Artifact* **General Documentation**

*Description* General documentation link to a given work product

*Relation Type Related Element Mult. Note*

Aggregated by [General Deliverable](#page-185-1) 0..\*

[Documentation](#page-173-3)

<span id="page-182-4"></span>element it renames.

Flat Map or System Flat Map.

*Relation Type Related Element Mult. Note*

[Software Component](#page-320-1)

[AliasNameSet](#page-447-1) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

<span id="page-182-3"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

*Description* Set of alias names, each consisting of the name (string) itself and the reference to the model

For an explanation of uses cases see task Define Alias Names.

**Table 3.19: Alias Name Set**

183 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Each reference to a model element is either a reference to an Identifiable or to an entry in an ECU

components.

0..1 Alias names valid in the context of the delivered

0..\* Optional input in order to refer to unique names defined in an Alias Name Set (e.g. System Constants).

*Brief Description* Set of alias names for AUTOSAR model elements for usage outside of AUTOSAR.

**Table 3.18: General Documentation**

<span id="page-183-0"></span>**3.1.3.3 Evaluated Variant Set**

*Artifact* **Evaluated Variant Set**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Aggregated by [ECU Extract of System](#page-314-3)

Consumed by [Extract ECU System](#page-307-1)

<span id="page-183-1"></span>**3.1.3.4 Autosar Specification**

*Deliverable* **Autosar Specification**

Use meta model element

*Brief Description*

*Kind*

[Components](#page-335-0)

[Variant Model](#page-314-3)

Aggregated by [System Description](#page-270-0) 0..\* Aggregated by [VFB System](#page-233-0) 0..\* Produced by [Define System Variants](#page-261-1) 1 Produced by [Evaluate Variant](#page-175-1) 1

Produced by [Define VFB Variants](#page-229-1) 0..\* Consumed by [Evaluate Variant](#page-175-1) 0..1

[Variant Model](#page-307-1)

*Relation Type Related Element Mult. Note*

[EvaluatedVariantSet](#page-451-0) 1

*Brief Description* A set of evaluated variants

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

(part of Postbuid Variant Set) represents one entry.

hierarchy of EvaluatedVariantSets.

*Relation Type Related Element Mult. Note*

could be used as an intermediate headline in the table column.

0..1

0..\*

0..\*

<span id="page-183-3"></span>**Table 3.20: Evaluated Variant Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

*Description* An Autosar specification that is part of the Autosar standard. E.g. Software Component Template,

5

184 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Main Requirements, Autosar Model Constraints, Specification of Communication, etc.

Produced by [Define Integration Variant](#page-381-1) 0..1 Meth.bindingTime = SystemDesignTime

*Description* This artifact represents a table defining which ArElements or ArPackages (referrred as "evaluated

<span id="page-183-2"></span>Elements") are able to support one or more particular variant. It can thus be used to document which variants are support by a certain delivery, e.g. of a software component or of a system. In other words, for a given set of evaluatedElements this element represents a table of evaluated variants, where each PredefinedVariant represents one column. In this column each descendant sw SystemConstantValue (part of System Constant Value Set) resp. postbuildVariantCriterionValue

In a graphical representation each swSystemConstantValueSet / postBuildVariantCriterionValueSet

The Evaluated Variant Set comes with an attribute "approvalStatus". If this is set to "APPROVED" it expresses that the evaluatedElements are known be valid for the given evaluated variants. Note that an evaluatedElement could be another Evaluated Variant Set. This allows to establish a

0..\* The Autosar specifications that are analyzed in order to figure out which data is required for the given data

exchange point.

The content of such an artifact below this root element is organized by packages using the element ARPackage. Packages can be nested. It is important to understand, that the hierarchy defined via packages and other aggregated elements can (in general) span over several XML files, i.e. over several artifacts. That means, if an aggregation is "split" between several files, each file is considered as a separate artifact by the methodology, even if the elements are formally aggregated

All elements derived from meta-class Identifiable can carry documentation and administrative description based on the element AdminData. Note that ARPackage is itself derived from Identifiable, so there can be AdminData for the top-level package, for sub-packages and for more specific elements (derived from Identifiable) as well. The AdminData among other things contain revision information (including the artifact version) based on the metamodel element DocRevision .

0..\* Allocated Elements:

1 An Autosar model can be validated against the Agreed Profile for Data Exchange Point. Default values of attributes that are not defined in the Agreed Profile of Data Exchange Point are retrieved from the Baseline

Profile of Data Exchange Point.

0..\* The analysis of existing Autosar models that are

Exchange Point.

typically exchanged at a specific Data Exchange Point can help during the development of a Profile of Data

4

<span id="page-184-1"></span>**Table 3.21: Autosar Specification**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

1

1

1..\*

5

185 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* This artifact represents the data which are common to all AUTOSAR XML artifacts.

Each file starts with the root element AUTOSAR.

*Deliverable* **Autosar Specification** Consumed by [Create Profile of Data](#page-168-1)

<span id="page-184-0"></span>**3.1.3.5 General Autosar Artifact**

*Artifact* **General Autosar Artifact**

*Kind* AUTOSAR XML

Produced by [Allocate Safety](#page-204-1)

Consumed by [Allocate Safety](#page-204-1)

Consumed by [Create Profile of Data](#page-168-1)

[Exchange Point](#page-168-1)

*Brief Description* Describes the meta data for an AUTOSAR artifact.

within the same package.

*Relation Type Related Element Mult. Note*

Produced by [Allocate Safety Measure](#page-204-2) 0..\* Allocated Elements:

Aggregated by [General Deliverable](#page-185-1) 0..\*

Produced by [Define Admin Data](#page-173-4) 1

[Requirement](#page-204-1)

Consumed by [Allocate Safety Measure](#page-204-2) 1..\*

[Requirement](#page-204-1)

Consumed by [Evaluate Variant](#page-175-1) 1..\*

Consumed by [Define Safety Measure](#page-201-2) 0..\*

[Exchange Point](#page-168-1)

[Autosar Model against](#page-170-0) [Profile for Data Exchange](#page-170-0)

Produced by [Define ASIL For AUTOSAR](#page-202-2) [Element](#page-202-2)

Consumed by [Define ASIL For AUTOSAR](#page-202-2) [Element](#page-202-2)

[Point](#page-170-0)

Consumed by [Validate Compliance of](#page-170-0)

4

**Table 3.22: General Autosar Artifact**

General Autosar Artifact General Non Autosar Artifact General Documentation

<span id="page-185-1"></span>**Figure 3.9: General Deliverable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

non-AUTOSAR artifacts (see General Non AUTOSAR Artifact).

FO\_TPS\_GenericStructureTemplate for further description).

*Description* General data for an XML based deliverable within AUTOSAR : Especially it contains a catalog of all

0..\*

**Table 3.23: General Deliverable**

186 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

included artifacts. These can be AUTOSAR artifacts (see General Autosar Artifact) or

An AUTOSAR XML artifact which is contained in the catalog may refer to an non AUTOSAR Artifact whithin the catalog via the metamodel element AutosarEngineeringObject (refer to document ID 202

0..\*

«aggregation»

«aggregation»

0..\*

*Brief Description* General data for an XML based deliverable within AUTOSAR.

*Relation Type Related Element Mult. Note*

Aggregates [General Autosar Artifact](#page-184-1) 0..\* Aggregates [General Documentation](#page-182-3) 0..\*

[Artifact](#page-186-2)

General Deliverable

«aggregation»

0..\*

*Artifact* **General Autosar Artifact**

<span id="page-185-0"></span>**3.1.3.6 General Deliverable**

*Deliverable* **General Deliverable**

*Kind* Delivered

Aggregates [General Non Autosar](#page-186-2)

Use meta model element

Use meta model element

Consumed by [Define Safety Requirement](#page-200-3) 0..\*

[ARPackage](#page-446-1) 1

AUTOSAR 1

<span id="page-186-0"></span>**3.1.3.7 General Non-Autosar Artifact**

*Artifact* **General Non Autosar Artifact**

*Kind* Custom

*Brief Description* Describes the data for a non AUTOSAR artifact. *Description* Describes the data for a non AUTOSAR artifact.

*Relation Type Related Element Mult. Note*

Aggregated by [General Deliverable](#page-185-1) 0..\*

[Exchange Point](#page-168-1)

Consumed by [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

Consumed by [Create Profile of Data](#page-168-1)

<span id="page-186-1"></span>**3.1.3.8 Postbuild Variant Set**

*Artifact* **Postbuild Variant Set**

*Kind* AUTOSAR XML

Variant.

[Components](#page-335-0)

[Variant Model](#page-314-3)

Aggregated by [System Description](#page-270-0) 0..\* Aggregated by [VFB System](#page-233-0) 0..\* In/out [Define System Variants](#page-261-1) 1 In/out [Define Integration Variant](#page-381-1) 0..\* In/out [Define VFB Variants](#page-229-1) 0..\*

> [Component Contract](#page-321-1) [Header Files](#page-321-1)

Consumed by [Evaluate Variant](#page-175-1) 0..\*

[Variant Model](#page-307-1)

ValueSet

PostBuildVariantCriterion

Aggregated by [Delivered Atomic Software](#page-335-0)

Aggregated by [ECU Extract of System](#page-314-3)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Consumed by [Extract ECU System](#page-307-1)

Use meta model element

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

<span id="page-186-2"></span>1..\* input from calibration process

LDF))

<span id="page-186-3"></span>Such a set does not necessarily define a variant which is actually used. To define a meaningful variant in the production process, such a set is to be used via reference by artifact Predefined

**Table 3.24: General Non Autosar Artifact**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products *Brief Description* Set of Postbuild Variant Criterion Values used to define post-build variants of the software. *Description* Set of Postbuild Variant Criterion Values used to define post-build variants of the software.

0..1

0..\*

1

0..1

0..1

0..\*

1

**Table 3.25: Postbuild Variant Set**

187 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\* Custom specification for data exchange (textual or

non-AUTOSAR exchange format (e.g. FIBEX, DBC,

<span id="page-187-0"></span>**3.1.3.9 Predefined Variant**

*Artifact* **Predefined Variant**

*Kind* AUTOSAR XML

selected.

[Components](#page-335-0)

[Variant Model](#page-314-3)

Aggregated by [System Description](#page-270-0) 0..\* Aggregated by [VFB System](#page-233-0) 0..\*

Produced by [Define System Variants](#page-261-1) 1 Produced by [Define VFB Variants](#page-229-1) 0..\*

[Prebuild Data Set](#page-360-2)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

Consumed by [Evaluate Variant](#page-175-1) 0..\*

[Variant Model](#page-307-1)

[Prebuild Data Set](#page-325-0)

Component code.

PredefinedVariant 1

Aggregated by [Delivered Atomic Software](#page-335-0)

Aggregated by [ECU Extract of System](#page-314-3)

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Consumed by [Extract ECU System](#page-307-1)

Consumed by [Generate Component](#page-325-0)

<span id="page-187-1"></span>**3.1.3.10 Standard Header Files**

*Artifact* **Standard Header Files**

Use meta model element

Consumed by [Generate Atomic Software](#page-321-1)

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

*Description* Defines one variant of a software description for delivery and/or usage in subsequent process steps.

0..\*

0..\*

1

1

1

0..1

0..\*

0..\*

**Table 3.26: Predefined Variant**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products *Brief Description* Overall header files to be included by each standardized BSW module, optionally also by Software

<span id="page-187-3"></span>5

188 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produced by [Define Integration Variant](#page-381-1) 1 Meth.bindingTime = SystemDesignTime

<span id="page-187-2"></span>The actual definition of all settings which make up this variant is given by attached System Constant Value Set (all settings which are resolved prior to post-build) and/or Postbuid Variant Set (all settings which are resolved after software build). These sets may be part of the same artifact or may be separated artifacts. Via these settings, the actual values which make up a particular variant, are

*Brief Description* Defines a variant predefined for usage in subsequent process steps.

1 BSW\_MemMap: The memory mapping header file to be used for one or more BSW modules in a given build

> The file name has in the standardized case a form like {Mip}\_MemMap.h in which the prefixes {Mip} are determined by the BSW module (or BSW cluster) name

However, it is also possible to create a completely different filename via explicit declaration in the BSW

Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

0..1 Meth.bindingTime = CodeGenerationTime

type for a given build environment.

1 SWC\_MemMap: One header per software component

The file name follows the pattern {componentType Name}\_MemMap.h in which the prefix componentType Name is determined by the software component type

For more detailed rules on the name of the generated file refer to document ID 128 CP\_SWS\_Memory

For more detailed rules on the name of the generated file refer to document ID 128 CP\_SWS\_Memory

4

*Description* Overall header files to be included by each standardized BSW module, optionally also by Software

practice these are several different files:

Implementation Description.

*Relation Type Related Element Mult. Note*

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

header includes the following two headers:

• Platform\_Types.h - for abstraction of platform specific types

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Compile ECU Source Code](#page-411-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = CodeGenerationTime

**Table 3.27: Standard Header Files**

189 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Component code. For simplicity of the methodology, these are modeled as one artifact though in

• (<prefixes>\_)MemMap.h - defines a common set of macros in order to define abstract memory sections for code and data in the source code . The prefixes indicates whether the scope is limited to a component, module or some other source code area (e.g. an ICC2 BSW cluster). Note that the usage of one MemMap.h for the complete BSW is possible, but deprecated. It is also possible to use a completely different filename via explicit declaration in the BSW Module

• Std\_Types.h - defines a common set of C data types for usage within the basic software, this

environment.

Mapping.

name.

Mapping.

and optional infixes.

Module Implementation.

*Artifact* **Standard Header Files**

*Kind* Source Code

Produced by [Generate BSW Memory](#page-179-0)

Produced by [Generate SWC Memory](#page-181-0)

Consumed by [Compile Atomic Software](#page-327-1)

Consumed by [Re-compile Component in](#page-331-1)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

[Component](#page-327-1)

[ECU context](#page-331-1)

<span id="page-189-0"></span>**3.1.3.11 System Constant Value Set**

*Artifact* **System Constant Value Set**

Variant.

[Components](#page-335-0)

[Variant Model](#page-314-3)

Aggregated by [System Description](#page-270-0) 0..\* Aggregated by [VFB System](#page-233-0) 0..\* In/out [Define System Variants](#page-261-1) 1 In/out [Define Integration Variant](#page-381-1) 0..\* In/out [Define VFB Variants](#page-229-1) 0..\*

[Prebuild Data Set](#page-360-2)

[Prebuild Data Set](#page-325-0)

Consumed by [Evaluate Variant](#page-175-1) 0..\*

[Variant Model](#page-307-1)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

SwSystemconstantValue

*Relation Type Related Element Mult. Note*

Aggregated by [Delivered Atomic Software](#page-335-0)

Aggregated by [ECU Extract of System](#page-314-3)

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Consumed by [Generate Component](#page-325-0)

Consumed by [Extract ECU System](#page-307-1)

Use meta model element

<span id="page-189-1"></span>**3.1.4 Roles**

*Description*

Consumed by [Generate Atomic Software](#page-321-1)

Set

*Role* **AUTOSAR Partnership**

*Kind* AUTOSAR XML

*Brief Description* Set of System Constant Values used to handle variants.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Work Products

0..\*

0..\*

1

1

0..\*

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Brief Description* The AUTOSAR Partnership development defines standard artifacts.

**Table 3.28: System Constant Value Set**

**Table 3.29: AUTOSAR Partnership**

190 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-189-2"></span>Such a set does not necessarily define a variant which is actually used. To define a meaningful variant in the production process, such a set is to be used via reference by artifact Predefined

1..\* Meth.bindingTime = CodeGenerationTime

0..1 Meth.bindingTime = SystemDesignTime

*Description* Set of System Constant Values used to define pre-build variants of the software.

*Role* **Basic Software Designer**

Performs [Create Transformer](#page-267-1)

Performs [Define VFB NvBlock](#page-222-1)

Performs [Define Vendor Specific](#page-350-1)

*Description*

modules.

Performs [Define BSW Behavior](#page-351-1) 1 Performs [Define BSW Entries](#page-348-1) 1 Performs [Define BSW Interfaces](#page-349-1) 1 Performs [Define BSW Types](#page-347-2) 1

[Specification](#page-267-1)

[Software Component](#page-222-1)

*Relation Type Related Element Mult. Note*

[Module Definition](#page-350-1)

*Role* **Basic Software Module Developer**

Performs [Compile BSW Core Code](#page-358-1) 1 Performs [Create Library](#page-357-0) 1 Performs [Define BSW Entries](#page-348-1) 1 Performs [Define BSW Interfaces](#page-349-1) 1 Performs [Define BSW Module Timing](#page-352-1) 1 Performs [Define BSW Types](#page-347-2) 1

Performs [Define Memory Addressing](#page-176-1) [Modes](#page-176-1)

[Generator](#page-356-1)

[Prebuild Data Set](#page-360-2)

[Module Definition](#page-350-1)

[Mapping Header](#page-179-0)

[Resources](#page-330-1)

[Header Files](#page-353-1)

Performs [Implement a BSW Module](#page-354-1) 1

[Allocation](#page-177-1)

Performs [Develop BSW Module](#page-356-1)

Performs [Generate BSW Module](#page-360-2)

Performs [Configure Memmap](#page-177-1)

Performs [Define Vendor Specific](#page-350-1)

Performs [Generate BSW Memory](#page-179-0)

Performs [Measure Component](#page-330-1)

Performs [Generate BSWM Contract](#page-353-1)

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Description* Role responsible for the overall design of the Basic Software. In contrast to the Basic Software

0..1

0..1

<span id="page-190-1"></span>0..1

1

1

1

1

0..1

0..1

0..1

0..1

**Table 3.31: Basic Software Module Developer**

191 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Brief Description* Role responsible to develop and deliver a Basic Software Module.

**Table 3.30: Basic Software Designer**

<span id="page-190-0"></span>Module Developer he is responsible for the consistency of interfaces and data types between

*Brief Description* Role responsible for the overall design of the Basic Software.

*Role* **Calibration Engineer**

Performs [Define VFB Parameter](#page-219-1)

Performs [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

*Role* **Certification Agency**

*Role* **ECU Integrator**

*Description*

*Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

<span id="page-191-1"></span>1

0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Description* Integrates the complete software on an ECU, which includes generating necessary code and

1

1

1

1

5

192 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

completing the configuration of all software components and basic software modules.

defined by the autosar consortium.

*Relation Type Related Element Mult. Note*

*Brief Description* Integrates the complete software on an ECU.

*Relation Type Related Element Mult. Note*

Performs [Compile ECU Source Code](#page-411-1) 1 Performs [Configure Com](#page-397-1) 1 Performs [Configure Diagnostics](#page-393-1) 1 Performs [Configure ECUC](#page-385-0) 1

[abstraction](#page-398-1)

Performs [Configure MCAL](#page-399-1) 1

[Management](#page-391-1)

Performs [Configure NvM](#page-392-1) 1 Performs [Configure OS](#page-387-0) 1 Performs [Configure RTE](#page-388-1) 1 Performs [Configure Transformer](#page-400-1) 1

[Manager](#page-390-1)

[Component](#page-396-1)

Performs [Create Library](#page-357-0) 1 Performs [Create Service Component](#page-394-1) 1

Performs [Configure IO Hardware](#page-398-1)

Performs [Configure Mode](#page-391-1)

Performs [Configure Watchdog](#page-390-1)

Performs [Connect Service](#page-396-1)

**Table 3.32: Calibration Engineer**

*Brief Description* The certification agency verifies the conformance of artifacts with respect to the standard artifacts

<span id="page-191-0"></span>**Table 3.33: Certification Agency**

*Brief Description* The calibration engieer determines the calibration parameters of an ECU.

*Relation Type Related Element Mult. Note*

[Component](#page-219-1)

Performs [Generate A2L](#page-416-1) 1 Performs [Create MC Function Model](#page-404-1) 0..1 Performs [Define VFB Constants](#page-227-1) 0..1

4

1

1

1

1

1

1

1

1

1

1

0..1

0..1

0..1

0..1

0..1

0..1

0..1

0..1

0..1

**Table 3.34: ECU Integrator**

193 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Role* **ECU Integrator**

Performs [Extract the ECU](#page-305-1)

Performs [Generate BSW](#page-401-1)

Performs [Generate BSW Memory](#page-179-0)

Performs [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Performs [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Performs [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Performs [Generate SWC Memory](#page-181-0)

Performs [Generate Updated ECU](#page-382-2)

Performs [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

Performs [Configure Memmap](#page-177-1)

Performs [Define VFB NvBlock](#page-222-1)

Performs [Extract ECU Rapid](#page-308-1)

Performs [Extract ECU System](#page-307-1)

Performs [Generate Component](#page-323-1)

Performs [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

Performs [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Performs [Measure Component](#page-330-1)

Performs [Flatten Software](#page-304-0)

Performs [Generate Base Ecu](#page-382-1)

Performs [Define ECU Timing](#page-383-1) 1 Performs [Define Integration Variant](#page-381-1) 1

[Communication](#page-305-1)

[Configuration Code](#page-401-1)

[Mapping Header](#page-179-0)

[Configuration](#page-382-1)

Performs [Generate ECU Executable](#page-413-1) 1

Performs [Generate OS](#page-408-1) 1 Performs [Generate RTE](#page-406-0) 1

[Mapping Header](#page-181-0)

Performs [Generate Scheduler](#page-407-1) 1

[Configuration](#page-382-2)

Performs [Measure Resources](#page-417-1) 1

[Allocation](#page-177-1)

Performs [Create MC Function Model](#page-404-1) 0..1

Performs [Extend Topology](#page-263-2) 0..1

Performs [Extract ECU System Timing](#page-306-1) 0..1

[Variant Model](#page-307-1)

Performs [Extract ECU Topology](#page-301-3) 0..1

[Composition](#page-304-0)

[Resources](#page-330-1)

[Software Component](#page-222-1)

[Prototyping Scenario](#page-308-1)

[Header File in Vendor Mode](#page-323-1)

*Role* **Software Component Designer**

Performs [Add Documentation to the](#page-320-1)

Performs [Define Atomic Software](#page-316-2)

Performs [Define Complex Driver](#page-221-1)

Performs [Define ECU Abstraction](#page-220-1)

Performs [Define VFB Application](#page-218-1)

Performs [Define VFB Composition](#page-214-1)

Performs [Define VFB Sensor or](#page-218-2)

Performs [Define Wrapper](#page-223-1)

Performs [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Performs [Define VFB Component](#page-217-1)

Performs [Define VFB NvBlock](#page-222-1)

*Description*

*Description*

*Brief Description* Designer of software components and VFB systems.

*Relation Type Related Element Mult. Note*

[Software Component](#page-320-1)

[Component Internal](#page-316-2)

[Software Component](#page-218-1)

[Actuator Component](#page-218-2)

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

[Behavior](#page-316-2)

[Component](#page-221-1)

Performs [Define Consistency Needs](#page-332-1) 1

[Component](#page-220-1)

[Component](#page-214-1)

Performs [Define VFB Constants](#page-227-1) 1 Performs [Define VFB Interfaces](#page-224-1) 1 Performs [Define VFB Modes](#page-226-1) 1

Performs [Define VFB Timing](#page-228-1) 1 Performs [Define VFB Types](#page-225-1) 1 Performs [Define VFB Variants](#page-229-1) 1

Performs [Define Partial Flat Map](#page-317-1) 0..1

[Constraints](#page-217-1)

Performs [Define VFB Top Level](#page-213-2) 0..1

*Role* **Software Component Developer**

Performs [Define Consistency Needs](#page-332-1) 1

Performs [Define Software](#page-318-1)

Performs [Define SymbolProps for](#page-319-1) [Types](#page-319-1)

*Brief Description* Developer of the software component code.

[Component Timing](#page-318-1)

*Relation Type Related Element Mult. Note*

[Software Component](#page-222-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

<span id="page-193-1"></span>1

1

1

1

1

1

1

1

1

0..1

<span id="page-193-0"></span>0..1

**Table 3.35: Software Component Designer**

1

1

5

194 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

4

1

1

1

1

1

1

0..1

0..1

0..1

0..1

0..1

0..1

1

1

1

1

1

5

195 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles *Brief Description* Creation, management, developement and integration of systems within the vehicle

<span id="page-194-0"></span>**Table 3.36: Software Component Developer**

*Role* **Software Component Developer** Performs [Generate Atomic Software](#page-321-1)

Performs [Generate Component](#page-323-1)

Performs [Generate Component](#page-325-0)

Performs [Measure Component](#page-330-1)

Performs [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Performs [Re-compile Component in](#page-331-1)

Performs [Add Documentation to the](#page-320-1)

Performs [Compile Atomic Software](#page-327-1)

Performs [Configure Memmap](#page-177-1)

Performs [Define Atomic Software](#page-316-2)

Performs [Define Memory Addressing](#page-176-1) [Modes](#page-176-1)

Performs [Generate SWC Memory](#page-181-0)

*Role* **System Engineer**

Performs [Assign Top Level](#page-255-2)

Performs [Create Transformer](#page-267-1)

Performs [Define Communication](#page-286-2) [Matrix](#page-286-2)

Performs [Define E2E Transformer](#page-294-2)

Performs [Define Network](#page-291-1)

*Description*

[Resources](#page-330-1)

[ECU context](#page-331-1)

[Component](#page-327-1)

[Allocation](#page-177-1)

[Behavior](#page-316-2)

Performs [Define Partial Flat Map](#page-317-1) 0..1

[Mapping Header](#page-181-0)

*Relation Type Related Element Mult. Note*

[Composition](#page-255-2)

[Specification](#page-267-1)

[Technology](#page-294-2)

Performs [Define ECU Description](#page-256-1) 1 Performs [Define Frames](#page-287-1) 1

[Management](#page-291-1)

Performs [Define PDU Gateway](#page-292-2) 1 Performs [Define RTE Fan-out](#page-293-1) 1 Performs [Define Secured PDUs](#page-289-1) 1 Performs [Define Signal Gateway](#page-293-2) 1

[Software Component](#page-320-1)

[Component Internal](#page-316-2)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

[Header File in Vendor Mode](#page-323-1)

4

1

1

1

1

1

1

1

1

1

1

0..1

0..1

0..1

0..1

0..1

**Table 3.37: System Engineer**

196 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Role* **System Engineer**

Performs [Define Signal Path](#page-260-1)

Performs [Define System View](#page-266-1)

Performs [Define Transformation](#page-295-1) [Chain](#page-295-1)

Performs [Define Transformation](#page-294-3)

Performs [Derive Communication](#page-259-1) [Needs](#page-259-1)

Performs [Deploy Software](#page-257-1)

Performs [Extract the ECU](#page-305-1)

Performs [Flatten Software](#page-304-0)

Performs [Define Signal PDUs](#page-288-1) 1

[Constraints](#page-260-1)

Performs [Define System Timing](#page-263-1) 1 Performs [Define System Topology](#page-256-2) 1 Performs [Define System Variants](#page-261-1) 1

[Mapping](#page-266-1)

Performs [Define TP](#page-290-1) 1

[Technology](#page-294-3)

[Component](#page-257-1)

Performs [Extend Composition](#page-215-1) 1

[Communication](#page-305-1)

[Composition](#page-304-0)

Performs [Select Design Time Variant](#page-265-1) 1

Performs [Set System Root](#page-254-2) 1

[Constraints](#page-217-1)

[Component](#page-214-1)

Performs [Define VFB Constants](#page-227-1) 0..1 Performs [Define VFB Top Level](#page-213-2) 0..1 Performs [Extend Topology](#page-263-2) 0..1

Performs [Extract ECU System Timing](#page-306-1) 0..1

[Variant Model](#page-307-1)

Performs [Extract ECU Topology](#page-301-3) 0..1

[Prototyping Scenario](#page-308-1)

[Implementation](#page-264-1)

Performs [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

Performs [Select Software Component](#page-264-1)

Performs [Define VFB Component](#page-217-1)

Performs [Define VFB Composition](#page-214-1)

Performs [Extract ECU Rapid](#page-308-1)

Performs [Extract ECU System](#page-307-1)

Performs [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

*Role* **Non-AUTOSAR System Integrator**

artifacts.

[Connector](#page-230-1)

[Description](#page-231-1)

*Role* **Rapid Prototyping Engineer**

Performs [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

Performs [Refine Rapid Prototyping](#page-418-1) [Scenario](#page-418-1)

Performs [Compile Atomic Software](#page-327-1)

*Role* **Safety Engineer**

Performs [Allocate Safety](#page-204-1)

Performs [Decompose Safety](#page-203-2)

Performs [Define ASIL For AUTOSAR](#page-202-2) [Element](#page-202-2)

Performs [Map Safety Requirement to](#page-205-1)

[Component](#page-327-1)

Performs [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

*Brief Description Description*

*Brief Description*

Performs [Define VFB Integration](#page-230-1)

Performs [Translate Non-Autosar](#page-231-1)

the AUTOSAR process.

*Relation Type Related Element Mult. Note*

[Description to Autosar](#page-231-1)

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

Performs [Add Independence Relation](#page-206-1) 1 Performs [Allocate Safety Measure](#page-204-2) 1

[Requirement](#page-204-1)

[Requirement](#page-203-2)

Performs [Define Safety Measure](#page-201-2) 1 Performs [Define Safety Requirement](#page-200-3) 1

[Safety Measure](#page-205-1)

Performs [Refine Safety Requirement](#page-202-1) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Brief Description* Responsibility for the quality of the description of the non-AUTOSAR system and its integration into

<span id="page-196-1"></span>1

<span id="page-196-2"></span>1

**Table 3.38: Non-AUTOSAR System Integrator**

1

1

1

0..1

1

1

1

1

**Table 3.40: Safety Engineer**

197 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

*Description* Responsibility for the safety relevant steps in the AUTOSAR development process

<span id="page-196-0"></span>**Table 3.39: Rapid Prototyping Engineer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Roles

non-AUTOSAR System, the correct definition of the VFB Integration Connector, and the integration of the non-AUTOSAR system into the AUTOSAR process via the translation of the non-AUTOSAR

*Description* The non-AUTOSAR System Integrator is responsible for the quality of the Description of the

<span id="page-197-0"></span>**3.1.5 Tools**

*Brief Description Description Kind*

<span id="page-197-2"></span>**3.1.5.2 Linker**

*Brief Description Description Kind*

*Tool* **Linker**

<span id="page-197-1"></span>**3.1.5.1 Compiler**

*Tool* **Compiler**

Used [Compile Atomic Software](#page-327-1)

Used [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Used [Re-compile Component in](#page-331-1)

<span id="page-197-3"></span>[Component](#page-327-1)

Used [Compile BSW Core Code](#page-358-1) 1 Used [Compile Configured BSW](#page-435-1) 1 Used [Compile ECU Source Code](#page-411-1) 1 Used [Compile Generated BSW](#page-437-1) 1 Used [Compile Unconfigured BSW](#page-434-3) 1

[ECU context](#page-331-1)

*Relation Type Related Element Mult. Note*

[Precompile Configuration](#page-441-1)

[Time Configuration](#page-442-1)

[Post-Build Time](#page-443-4)

Used [Generate ECU Executable](#page-413-1) 1

Used [Link ECU Code after](#page-441-1)

Used [Link ECU Code during](#page-443-4)

Used [Link ECU Code during Link](#page-442-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Guidance

1

1

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Guidance

1

1

1

**Table 3.42: Linker**

198 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-197-4"></span>**Table 3.41: Compiler**

*Relation Type Related Element Mult. Note*

<span id="page-198-0"></span>**3.1.6 Diagnostics**

<span id="page-198-1"></span>**3.1.6.1 Work Products**

Diagnostic Extract

<span id="page-198-2"></span>**Figure 3.10: Diagnostic Extract Deliverables**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work

*Description* Generic deliverable for defining diagnostic information. It is used in different roles (Diagnostic

Extended By [Diagnostic Abstract System Description,](#page-198-3) [Diagnostic ECU Extract,](#page-199-1) [Diagnostic System Extract](#page-199-0)

<span id="page-198-3"></span>**Table 3.43: Diagnostic Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work

*Description* This deliverable represents a more or less high-level definition of diagnostic information that can be

1

0..\*

**Table 3.44: Diagnostic Abstract System Description**

199 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

taken as a template for creating Diagnostic System Extract or Diagnostic ECU Extract. It corresponds to an Diagnostic Extract with DiagnosticContributionSet of category DIAGNOSTICS\_

Diagnostic System Extract Diagnostic ECU Extract

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps. If such variation points are present, the Diagnostic Description may optionally include PredefinedVariants in order to predefine variants for later selection and an Evaluated Variant

Diagnostic Abstract System

Description

Products

Set.

Extract categories).

*Relation Type Related Element Mult. Note*

*Deliverable* **Diagnostic Abstract System Description**

*Relation Type Related Element Mult. Note*

[Abstract System](#page-142-0) [Description](#page-142-0)

[Develop Diagnostic](#page-142-1) [Requirements](#page-142-1)

ABSTRACT\_SYSTEM\_DESCRIPTION.

Products

Extends [Diagnostic Extract](#page-198-2)

Produced by [Develop Diagnostic](#page-142-0)

*Deliverable* **Diagnostic Extract**

*Brief Description*

*Brief Description*

*Kind*

*Kind*

*Deliverable* **Diagnostic System Extract**

Extends [Diagnostic Extract](#page-198-2)

Produced by [Develop Application](#page-62-4)

Produced by [Develop Diagnostic](#page-142-1)

Consumed by [Develop Application](#page-62-4)

Consumed by [Develop Diagnostic](#page-142-1)

Consumed by [Integrate Diagnostic](#page-142-2)

*Deliverable* **Diagnostic ECU Extract**

Extends [Diagnostic Extract](#page-198-2)

Produced by [Integrate Diagnostic](#page-142-2)

Produced by [Develop Diagnostic](#page-142-1)

Consumed by [Generate Base Ecu](#page-382-1)

Consumed by [Integrate Diagnostic](#page-142-2)

Consumed by [Generate Updated ECU](#page-382-2)

*Brief Description*

*Brief Description*

*Kind*

*Kind*

<span id="page-199-0"></span>Products

[Software](#page-62-4)

Produced by [Develop Basic Software](#page-86-2) 0..\*

[Requirements](#page-142-1)

[Software](#page-62-4)

Consumed by [Develop Basic Software](#page-86-2) 0..\*

[Requirements](#page-142-1)

[Information](#page-142-2)

Products

[Information](#page-142-2)

[Requirements](#page-142-1)

[Configuration](#page-382-1)

[Configuration](#page-382-2)

Consumed by [Prepare ECU Configuration](#page-98-1) 0..1 Consumed by [Update ECU Configuration](#page-102-1) 0..1

[Information](#page-142-2)

Consumed by [Integrate Software for ECU](#page-96-0) 0..1 complete DE:

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work

*Description* This deliverable represents concrete diagnostic information for several ECUs. It corresponds to an

0..\*

0..\*

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work

*Description* This deliverable represents concrete diagnostic information for a single ECUs. It corresponds to an

0..\*

0..1

0..1

**Table 3.46: Diagnostic ECU Extract**

200 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Diagnostic Extract with DiagnosticContributionSet of category DIAGNOSTICS\_ECU\_EXTRACT.

1..\* complete DE:

0..\* partially filled DE:

<span id="page-199-1"></span>**Table 3.45: Diagnostic System Extract**

Diagnostic Extract with DiagnosticContributionSet of category DIAGNOSTICS\_SYSTEM\_EXTRACT.

software developer.

0..\* Diagnostic information relevant to the SW-Cs is

0..\* The Diagnostic System Extract contains diagnostic information that serves as a requirement for the

provided as a part of the Diagnostic System Extract and can contain relationships to the SW-C's service needs.

Safety Requirement

1

Safety Engineer

«output»

allocation to an AUTOSAR element and the mapping to a safety measure are not part of this task.

<span id="page-200-3"></span>Define Safety Requirement

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

*Description* This task creates a safety requirement and sets the corresponding attributes such as ASIL. The

**Table 3.47: Define Safety Requirement**

201 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

**Figure 3.11: Define Safety Requirement**

<span id="page-200-0"></span>**3.1.7 Safety**

<span id="page-200-1"></span>**3.1.7.1 Tasks**

<span id="page-200-2"></span>**3.1.7.1.1 Define Safety Requirement**

General Autosar Artifact

*Task Definition* **Define Safety Requirement**

0..\* «input»

*Brief Description* Add Safety Requirements to work products.

Performed by [Safety Engineer](#page-196-0) 1 Consumes [General Autosar Artifact](#page-184-1) 0..\* Produces [Safety Requirement](#page-208-3) 1

*Relation Type Related Element Mult. Note*

Safety Measure

Safety Engineer

«output»

allocation to an AUTOSAR element and the mapping to a safety requirement are not part of this task.

General Autosar Artifact

1

Define Safety Measure

«performs»

0..\* «input» 1

<span id="page-201-2"></span>**Figure 3.12: Define Safety Measure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

*Description* This task creates a safety measure and sets the corresponding attributes such as ASIL. The

**Table 3.48: Define Safety Measure**

Safety Engineer

«input»

«output» 1

**Figure 3.13: Define ASIL For AUTOSAR Element**

202 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-201-0"></span>**3.1.7.1.2 Define Safety Measure**

General Autosar Artifact

*Brief Description* Add Safety Measures to work products.

Performed by [Safety Engineer](#page-196-0) 1 Consumes [General Autosar Artifact](#page-184-1) 0..\* Produces [Safety Measure](#page-209-1) 1

*Relation Type Related Element Mult. Note*

<span id="page-201-1"></span>**3.1.7.1.3 Define ASIL For AUTOSAR Element**

Define ASIL For AUTOSAR Element

«performs»

*Task Definition* **Define Safety Measure**

*Task Definition* **Define ASIL For AUTOSAR Element**

Performed by [Safety Engineer](#page-196-0) 1 Consumes [General Autosar Artifact](#page-184-1) 1 Produces [General Autosar Artifact](#page-184-1) 1

<span id="page-202-0"></span>**3.1.7.1.4 Refine Safety Requirement**

*Brief Description* Provide ASIL attribute for AUTOSAR element.

*Relation Type Related Element Mult. Note*

Refine Safety Requirement

them in an appropriate hierarchy.

newly created requirements.

*Relation Type Related Element Mult. Note*

requirements.

Performed by [Safety Engineer](#page-196-0) 1

*Task Definition* **Refine Safety Requirement**

«performs»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

*Description* According to the safety extensions, AUTOSAR elements can carry ASIL attributes if they are safety relevant. This task assigns the ASIL attribute to an AUTOSAR element.

**Table 3.49: Define ASIL For AUTOSAR Element**

+Original Safety Requirement

+Refined Safety Requirement

**Figure 3.14: Refine Safety Requirement**

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks *Brief Description* Refine existing Safety Requirements by adding more detailed safety requirements and organize

are in a hierarchy relation to existing safety requirements.

Consumes [Safety Requirement](#page-208-3) 1 Original Safety Requirement: Produces [Safety Requirement](#page-208-3) 1..\* Refined Safety Requirement:

*Description* If safety requirements are not detailed enough to allocate them directly to appropriate AUTOSAR

**Table 3.50: Refine Safety Requirement**

203 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-202-1"></span>«output»

Safety Engineer

<span id="page-202-2"></span>The assignment of the ASIL attribute can also be done for safety requirements and safety measures. This is covered by the tasks "Define Safety Requirement" and "Define Safety Measure".

Safety Requirement

1

1..\*

elements, it is necessary to refine them first. The refinement will add new safety requirements which

This task adds the corresponding "REFINEMENT" relation between the original requirement and the

This task can be done on different levels, depending on the level of details of the safety

Safety Requirement

2

<span id="page-203-0"></span>**3.1.7.1.5 Decompose Safety Requirement**

Decompose Safety Requirement

*Relation Type Related Element Mult. Note*

Measure General Autosar

+Allocated Elements

0..\*

1..\*«input»

Consumes [Safety Requirement](#page-208-3) 1 Initial Safety Requirement:

Produces [Safety Requirement](#page-208-3) 2 Decomposed Safety Requirements:

Performed by [Safety Engineer](#page-196-0) 1

<span id="page-203-1"></span>**3.1.7.1.6 Allocate Safety Measure**

*Task Definition* **Decompose Safety Requirement**

«performs»

Safety Engineer

<span id="page-203-2"></span>«output»

+Decomposed Safety Requirements

**Figure 3.15: Decompose Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks *Brief Description* Decompose existing Safety Requirements into independent Safety Requirements to tailor the ASIL. *Description* By ASIL decomposition it is possible to decompose a safety requirement into two new safety

This task adds the corresponding "DECOMPOSITION" reference.

**Table 3.51: Decompose Safety Requirement**

Allocate Safety

Artifact Safety Measure

**Figure 3.16: Allocate Safety Measure**

204 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1 «output»

«performs»

+Initial Safety Requirement «input» 1

requirements with potentially lower ASILs. This can be done, if the independence (freedom of interference) for the resulting requirements can be demonstrated. The modeling of the corresponding INDEPENDENCE relation is covered by task "Add Independence Relation".

Safety Engineer

«input»

«output»

1

+Allocated Safety Measure

Safety Requirement

1

0..1

+Allocated Requirement

*Task Definition* **Allocate Safety Measure**

*Brief Description* Allocate Safety Measure to AUTOSAR elements.

*Relation Type Related Element Mult. Note*

Performed by [Safety Engineer](#page-196-0) 1 Consumes [Safety Measure](#page-209-1) 1 Consumes [General Autosar Artifact](#page-184-1) 1..\*

<span id="page-204-0"></span>**3.1.7.1.7 Allocate Safety Requirement**

General Autosar Artifact

«output» +Allocated Elements

*Brief Description* Allocate Safety Requirement to AUTOSAR elements.

development of the element).

*Relation Type Related Element Mult. Note*

Performed by [Safety Engineer](#page-196-0) 1

«input»

0..\* 1..\*

*Task Definition* **Allocate Safety Requirement**

AUTOSAR element or by the safety measure.

Produces [Safety Measure](#page-209-1) 0..1 Allocated Safety Measure: Produces [General Autosar Artifact](#page-184-1) 0..\* Allocated Elements:

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

and the availability of the appropriate elements in the model.

*Description* Safety measures which are safety mechanisms realized in AUTOSAR are allocated to AUTOSAR

**Table 3.52: Allocate Safety Measure**

<span id="page-204-1"></span>Allocate Safety Requirement

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

*Description* Safety requirements are allocated to AUTOSAR elements in order to fulfill the needs of ISO 26262.

be contained by the AUTOSAR element or by the safety requirement.

requirements and the availability of the appropriate elements in the model.

5

205 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Figure 3.17: Allocate Safety Requirement**

«performs»

<span id="page-204-2"></span>elements in order to describe what elements are involved in the provision of a safety measure. This task adds the corresponding "ALLOCATION" reference. The reference can be contained by the

The allocation can be done on different levels, depending on the granularity of the safety measures

Safety Engineer

«input»

«output»

By this allocation, AUTOSAR elements obtain their ASIL attribute (if not defined e.g. during previous

This task adds the corresponding allocation reference to the AUTOSAR element. The reference can

The allocation can be done on different levels, depending on the granularity of the safety

4

**Table 3.53: Allocate Safety Requirement**

Map Safety Requirement to Safety Safety Requirement Measure Safety Measure

Safety Engineer

«performs»

**Figure 3.18: Map Safety Requirement to Safety Measure**

*Description* The mapping relates safety requirements with safety measures. This task creates the corresponding

**Table 3.54: Map Safety Requirement to Safety Measure**

206 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

MAPS\_TO relation. The mapping relation can either be contained by the safety requirement or by

The mapping can be done on different levels, depending on the granularity of the safety

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

<span id="page-205-1"></span>«input» 1 «output» 0..1

Produces [Safety Requirement](#page-208-3) 0..1 Allocated Requirement: Produces [General Autosar Artifact](#page-184-1) 0..\* Allocated Elements:

<span id="page-205-0"></span>**3.1.7.1.8 Map Safety Requirement to Safety Measure**

0..1 «output» 1 «input»

*Task Definition* **Map Safety Requirement to Safety Measure**

*Brief Description* Map Safety Requirements to Safety Measures

the safety measure.

*Relation Type Related Element Mult. Note*

Performed by [Safety Engineer](#page-196-0) 1 Consumes [Safety Measure](#page-209-1) 1 Consumes [Safety Requirement](#page-208-3) 1 Produces [Safety Measure](#page-209-1) 0..1 Produces [Safety Requirement](#page-208-3) 0..1

requirements and the safety measures.

*Task Definition* **Allocate Safety Requirement** Consumes [Safety Requirement](#page-208-3) 1 Consumes [General Autosar Artifact](#page-184-1) 1..\*

Safety Requirement

<span id="page-206-0"></span>**3.1.7.1.9 Add Independence Relation**

*Task Definition* **Add Independence Relation**

Add Independence Relation

*Brief Description* Add Independence relation to decomposed requirements.

Produces [Safety Requirement](#page-208-3) 1..\* Linked Requirement:

*Relation Type Related Element Mult. Note*

Performed by [Safety Engineer](#page-196-0) 1 Consumes [Safety Requirement](#page-208-3) 1..\*

«performs»

Safety Engineer

<span id="page-206-1"></span>«output»

«input» 1..\*

**Figure 3.19: Add Independence Relation**

**Table 3.55: Add Independence Relation**

207 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Tasks

*Description* This task establishes the INDEPENDENCE relation between requirements. The relation is

is decomposed by the task Decompose Safety Requirement.

+Linked Requirement

1..\*

established between a decomposed requirement and a requirement which express a means to achieve freedom from interference for the two requirements into which the decomposed requirement

Obviously, this task is processed in the context of the decomposition of safety requirements.

Safety Requirement

0..\*

0..\*

Safety Measure

System Safety Extensions

specializations of this deliverable are used to demonstrate the handling of safety extensions in

The explicit separation of the safety information from the AUTOSAR models allows an independent

<span id="page-207-3"></span>**Figure 3.20: Safety Extensions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

*Description* This element represents an abstract deliverable containing all safety relevant artifacts. Several

Extended By [Software Component Safety Extensions,](#page-208-1) [System Safety Extensions,](#page-208-2) [VFB Safety Extensions](#page-207-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

*Description* This deliverable contains all safety information related to VFB elements.

<span id="page-207-2"></span>**Table 3.56: Safety Extensions**

5

208 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«aggregation»

«aggregation»

<span id="page-207-0"></span>**3.1.7.2 Work Products**

<span id="page-207-1"></span>**3.1.7.2.1 Safety Extensions**

*Deliverable* **Safety Extensions**

*Brief Description* Safety Extensions

*Kind* Delivered

Products

Safety Extensions

VFB Safety Extensions Software Component Safety Extensions

specific development activities.

*Relation Type Related Element Mult. Note*

Aggregates [Safety Measure](#page-209-1) 0..\* Aggregates [Safety Requirement](#page-208-3) 0..\*

*Deliverable* **VFB Safety Extensions**

*Brief Description* Vfb Safety Extensions

*Kind* Delivered Extends [Safety Extensions](#page-207-3)

Products

exchange and processing of them.

4

1

1

<span id="page-208-1"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

1

<span id="page-208-2"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

**Table 3.58: Software Component Safety Extensions**

*Description* This deliverable contains all safety information related to system elements (see Deliverable "System

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

<span id="page-208-3"></span>5

209 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 3.59: System Safety Extensions**

*Description* This deliverable contains all safety information related to software components.

**Table 3.57: VFB Safety Extensions**

*Deliverable* **VFB Safety Extensions**

Produced by [Define VFB Safety](#page-55-2)

Consumed by [Define System Safety](#page-85-4)

Consumed by [Define Software](#page-58-1)

*Kind* Delivered Extends [Safety Extensions](#page-207-3)

*Kind* Delivered Extends [Safety Extensions](#page-207-3)

Produced by [Define System Safety](#page-85-4)

<span id="page-208-0"></span>**3.1.7.2.2 Safety Requirement**

*Artifact* **Safety Requirement**

*Brief Description* Safety Requirement

Products

Produced by [Define Software](#page-58-1)

Consumed by [Define System Safety](#page-85-4)

*Deliverable* **System Safety Extensions**

Products *Brief Description* System Safety Extensions

[Information](#page-85-4)

*Relation Type Related Element Mult. Note*

[Information](#page-55-2)

[Information](#page-85-4)

Products *Brief Description* Software Component Safety Extensions

[Component Safety](#page-58-1) [Information](#page-58-1)

*Deliverable* **Software Component Safety Extensions**

*Relation Type Related Element Mult. Note*

Description" for more details).

*Relation Type Related Element Mult. Note*

[Component Safety](#page-58-1) [Information](#page-58-1)

[Information](#page-85-4)

4

defines a hierarchy of safety requirements: safety goals, technical, hardware and software. Furthermore, it might be the case that safety requirements are specified outside the AUTOSAR model (external) and are only referenced. Thus, the safety requirement can have one of the

2 Decomposed Safety Requirements:

0..1 Allocated Requirement:

1 Initial Safety Requirement:

*Description* This artifact represents a safety requirement and the corresponding ASIL attribute. ISO 26262

*Artifact* **Safety Requirement**

*Kind* AUTOSAR XML

Produced by [Decompose Safety](#page-203-2)

Produced by [Allocate Safety](#page-204-1)

Consumed by [Allocate Safety](#page-204-1)

<span id="page-209-0"></span>**3.1.7.2.3 Safety Measure**

*Artifact* **Safety Measure**

*Brief Description* Safety Measure

<span id="page-209-1"></span>Products

Use meta model element

Consumed by [Decompose Safety](#page-203-2)

following categories: • SAFETY\_GOAL

• SAFETY\_FUNCTIONAL • SAFETY\_TECHNICAL • SAFETY\_SOFTWARE • SAFETY\_HARDWARE • SAFETY\_EXTERNAL

*Relation Type Related Element Mult. Note*

Aggregated by [Safety Extensions](#page-207-3) 0..\*

[Requirement](#page-203-2)

Produced by [Define Safety Requirement](#page-200-3) 1

[Requirement](#page-204-1)

[Requirement](#page-204-1)

[Requirement](#page-203-2)

Consumed by [Add Independence Relation](#page-206-1) 1..\*

[Safety Measure](#page-205-1)

[Safety Measure](#page-205-1)

Produced by [Map Safety Requirement to](#page-205-1)

Consumed by [Map Safety Requirement to](#page-205-1)

For details refer to ISO 26262-3, 4, 9.

Produced by [Add Independence Relation](#page-206-1) 1..\* Linked Requirement:

Produced by [Refine Safety Requirement](#page-202-1) 1..\* Refined Safety Requirement:

Consumed by [Refine Safety Requirement](#page-202-1) 1 Original Safety Requirement:

StructuredReq 1

0..1

1

1

**Table 3.60: Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work

5

210 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Profile of Data Exchange Point

Agreed Profile of Data Exchange

Point

4

systematic failures and to detect random hardware failures or control failures (see ISO 26262).

*Description* This artifact represents a safety measure. A safety measure is an activity or solution to avoid

0..1

1

**Table 3.61: Safety Measure**

**Figure 3.21: Data Exchange Point Work Products**

*Brief Description* The Baseline Profile of Data Exchange Point specifies default values that are used when processing

<span id="page-210-2"></span>5

211 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Data Exchange

Profile of Data Exchange Points that do not specify all values.

The safety measure can have one of the following categories:

*Artifact* **Safety Measure**

*Kind* AUTOSAR XML

• SAFETY\_MEASURE • SAFETY\_MECHANISM

*Relation Type Related Element Mult. Note*

Produced by [Allocate Safety Measure](#page-204-2) 0..1 Allocated Safety Measure:

TraceableText 1

+baseline

Aggregated by [Safety Extensions](#page-207-3) 0..\* Produced by [Define Safety Measure](#page-201-2) 1

[Safety Measure](#page-205-1)

[Safety Measure](#page-205-1)

Baseline Profile of Data Exchange

*Deliverable* **Baseline Profile of Data Exchange Point**

Point::Work Products

Consumed by [Allocate Safety Measure](#page-204-2) 1

Produced by [Map Safety Requirement to](#page-205-1)

Consumed by [Map Safety Requirement to](#page-205-1)

<span id="page-210-0"></span>**3.1.8 Data Exchange Points**

Point

<span id="page-210-1"></span>**3.1.8.1 Work Products**

Use meta model element

1 The Baseline Profile of Data Exchange Point defines the

1 The Baseline Profile of Data Exchange Point provides default values foe parameters that are not specified in

<span id="page-211-0"></span>the Agreed Profile of Data Exchange Point.

default values of the Profile.

4

*Description* The Baseline Profile of Data Exchange Point specifies default values that are used when processing

**Table 3.62: Baseline Profile of Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Data Exchange

*Brief Description* A Profile of Data Exchange Point specifies which parts of the Autosar standard are relevant for a

*Description* A Profile of Data Exchange Point specifies which parts of the AUTOSAR standard are relevant for a

**Table 3.63: Profile of Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Data Exchange

agreed Data Exchange Point between partners

*Brief Description* The Agreed Profile of Data Exchange Point is a Profile of Data Exchange Point that documents the

5

212 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

specific data exchange scenario. Each Profile of Data Exchange Point shall specify the revision of the AUTOSAR standard that is used as the baseline. Additionally, it should contain a high-level description of the data exchange point by specifying the deliverable and the intended use as well a detailed specification of the relevant part of the meta model and the applicable constraints. A Profile of Data Exchange Point that describes an individual Data Exchange Point is based on a Baseline Profile of Data Exchange Point that is provided by AUTOSAR. The Profile of Data Exchange Point only needs to describe the parameters that differ from its Baseline Profile of Data

1 The new Profile of Data Exchange Point

1..\* The Profiles of Data Exchange Point that are analyzed with respect to interoperability issues.

0..\* An existing Profile of Data Exchange Point that is used as a starting point for a new Profile of Data Exchange Point. E.g. start with a profile of an old tool version and

<span id="page-211-1"></span>tailor it so that new features are covered.

default values provided in the Baseline Profile of Data Exchange Point.

Actual Profiles of Data Exchange Point only have to specify information that deviates from the

This Baseline Profile of Data Exchange Point is provided and standardized by AUTOSAR for each

Profile of Data Exchange Points that do not specify all values.

commonly used revision of the standard.

*Deliverable* **Baseline Profile of Data Exchange Point**

*Relation Type Related Element Mult. Note*

[Autosar Model against](#page-170-0) [Profile for Data Exchange](#page-170-0)

Point::Work Products

Exchange Point.

Extended By [Agreed Profile of Data Exchange Point](#page-211-1)

[Exchange Point](#page-168-1)

[Exchange Point](#page-168-1)

*Deliverable* **Agreed Profile of Data Exchange Point**

Point::Work Products

*Relation Type Related Element Mult. Note*

[Data Exchange Point](#page-169-0)

*Kind* AUTOSAR XML

Produced by [Create Profile of Data](#page-168-1)

Consumed by [Create Profile of Data](#page-168-1)

Consumed by [Create Agreed Profile for](#page-169-0)

specific data exchange scenario.

[Exchange Point](#page-168-1)

*Kind* AUTOSAR XML

Consumed by [Create Profile of Data](#page-168-1)

Consumed by [Validate Compliance of](#page-170-0)

[Point](#page-170-0)

*Deliverable* **Profile of Data Exchange Point**

4

*Description* The Agreed Profile of Data Exchange Point is a Profile of Data Exchange Point that documents the

**Table 3.64: Agreed Profile of Data Exchange Point**

This chapter contains the definition of work products and tasks used for the development of a VFB system. For the definition of the relevant meta-model elements refer to [\[7,](#page-18-6) CP TPS Software Component Template], for the VFB concepts refer to [\[6,](#page-18-5) CP

213 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

evaluate if the exchanged AUTOSAR models still conform with the agreed contract.

agreed Data Exchange Point between partners. It can be used during the project to continuously

1 The Agreed Profile of Data Exchange Point

1 The DataFormatTailoring and Baseline sections of the Agreed Profile of Data Exchange Point can be used to configure the validation engine of Autosar Validation Tools (e.g. provide rules for existence of elements or switch on/off individual semantic constraints)

*Deliverable* **Agreed Profile of Data Exchange Point**

*Relation Type Related Element Mult. Note*

[Data Exchange Point](#page-169-0)

[Autosar Model against](#page-170-0) [Profile for Data Exchange](#page-170-0)

*Kind* AUTOSAR XML

Extends [Profile of Data Exchange Point](#page-211-0)

[Point](#page-170-0)

Produced by [Create Agreed Profile for](#page-169-0)

Consumed by [Validate Compliance of](#page-170-0)

<span id="page-212-0"></span>**3.2 Virtual Functional Bus**

EXP VFB].

VFB Top Level System Composition

Define VFB Top Level

«performs»

<span id="page-213-2"></span>**Figure 3.22: Task [Define VFB Top Level](#page-213-2)**

0..1

0..\*

0..\*

0..\*

1

**Table 3.65: Define VFB Top Level**

214 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Software Component Designer

0..1

«output» 1

0..1

System Engineer

VFB Non AUTOSAR Component

«performs»

0..\*

<span id="page-213-0"></span>**3.2.1 Tasks**

<span id="page-213-1"></span>**3.2.1.1 Define VFB Top Level**

VFB Composition Component

*Task Definition* **Define VFB Top Level**

Performed by [Software Component](#page-193-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB Composition](#page-237-1)

Consumes [VFB Non AUTOSAR](#page-246-3)

Produces [VFB Top Level System](#page-236-1)

[Designer](#page-193-1)

Performed by [System Engineer](#page-194-0) 0..1 Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

[Component](#page-241-1)

[Component](#page-237-1)

Consumes [VFB Modes](#page-250-1) 0..\*

[Component](#page-246-3)

Consumes [VFB Parameter Component](#page-244-2) 0..\*

[Composition](#page-236-1)

0..\*«input»

VFB Atomic Software Component

0..\*

VFB Parameter Component

«input»

«input»

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Brief Description* Define the top level VFB composition of a concrete system.

*Description* Define the top level composition of a VFB system. *Relation Type Related Element Mult. Note*

«input»

VFB Composition Component

<span id="page-214-0"></span>**3.2.1.2 Define VFB Composition Component**

VFB AUTOSAR Standard Package

0..1

«input»

«performs» 1..\*

VFB Interfaces

VFB Types

VFB Modes

VFB Atomic Software Component

0..\*

«input»

*Task Definition* **Define VFB Composition Component**

Component Types.

Software Components itself. *Relation Type Related Element Mult. Note*

0..\*

«input»

«input»

0..\*

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB Composition](#page-237-1)

[Designer](#page-193-1)

Performed by [System Engineer](#page-194-0) 0..1 Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

[Component](#page-241-1)

[Component](#page-237-1)

Consumes [VFB Modes](#page-250-1) 0..\*

1..\*«input»

«input»

Define VFB Composition Component

0..1

0..\*

**Figure 3.23: Task [Define VFB Composition Component](#page-214-1)**

*Brief Description* Define a Composition of VFB Software Components, i.e. a ComponentTypes which contains other

*Description* Define a Composition of VFB Software Components, i.e. a ComponentType which contains other

<span id="page-214-1"></span>1

0..\*

0..\*

5

215 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Component Types. Iteration of this task can create a complete VFB system without the Atomic

0..1 Use port blueprints in order to create ports with standardized application interfaces.

VFB Non AUTOSAR Component VFB Parameter Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

«input»

System Engineer Software Component Designer

«output» 1

0..\*

1

«input»

«performs»

VFB Composition Component

0..\*

0..\*

VFB Software Component Mapping

0..\*

Constraints

with further sub-elements, which could be software components (Atomic Software Components as well as Compositions), connectors or port groups, plus the related interfaces, data types and modes. The main use case is the refinement of the VFB description of a sub-system: New elements are

0..\*

<span id="page-215-1"></span>**Figure 3.24: Task [Extend Composition](#page-215-1)**

5

216 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Brief Description* Extend a software composistion with further compositions and atomic software components. *Description* This tasks describes the refinement of a delivered VFB System by extending an existing composition

«output»

4

0..\*

1

**Table 3.66: Define VFB Composition Component**

VFB Types

0..\*

«output»

«output»

VFB Interfaces

«output»

0..\*

«output»

VFB Modes

«output» 0..\*

0..\*

«output»

*Task Definition* **Define VFB Composition Component**

[Component](#page-246-3)

Consumes [VFB Parameter Component](#page-244-2) 0..\*

[Component](#page-237-1)

Extend Composition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

added but the original delivery is not changed.

*Relation Type Related Element Mult. Note*

«output»

Consumes [VFB Non AUTOSAR](#page-246-3)

Produces [VFB Composition](#page-237-1)

<span id="page-215-0"></span>**3.2.1.3 Extend Composition**

VFB System

System Engineer

1

«performs»

+initial system

«output» +extended system

*Task Definition* **Extend Composition**

1 «input»

1

AUTOSAR CP R23-11

VFB Atomic Software Component

VFB Parameter Component

VFB Non AUTOSAR Component

4

0..\*

0..\*

0..\*

0..\*

**Table 3.67: Extend Composition**

Define VFB Component Constraints

**Figure 3.25: Task [Define VFB Component Constraints](#page-217-1)**

217 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output» 1..\*

«performs»

VFB Software Component Mapping Constraints

System Engineer

0..1

Software Component Designer

0..1

«performs»

*Task Definition* **Extend Composition**

Produces [VFB Atomic Software](#page-241-1)

Produces [VFB Composition](#page-237-1)

Produces [VFB Non AUTOSAR](#page-246-3)

Produces [VFB Software Component](#page-251-2)

Performed by [System Engineer](#page-194-0) 1

[Component](#page-241-1)

[Component](#page-237-1)

Produces [VFB Interfaces](#page-246-2) 0..\* Produces [VFB Modes](#page-250-1) 0..\*

[Component](#page-246-3)

Produces [VFB Parameter Component](#page-244-2) 0..\*

Produces [VFB Types](#page-247-1) 0..\*

[Mapping Constraints](#page-251-2)

<span id="page-216-0"></span>**3.2.1.4 Define VFB Component Constraints**

2..\*

VFB Atomic Software Component

VFB Composition Component

1..\* «input»

VFB Top Level System Composition

1 «input»

«input»

Consumes [VFB System](#page-233-0) 1 initial system: Produces [VFB System](#page-233-0) 1 extended system:

*Task Definition* **Define VFB Component Constraints**

*Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB Top Level System](#page-236-1)

Produces [VFB Software Component](#page-251-2)

VFB Interfaces

VFB Types

Consumes [VFB Composition](#page-237-1)

[Designer](#page-193-1)

Performed by [System Engineer](#page-194-0) 0..1

[Component](#page-241-1)

[Composition](#page-236-1)

[Component](#page-237-1)

[Mapping Constraints](#page-251-2)

<span id="page-217-0"></span>**3.2.1.5 Define VFB Application Software Component**

VFB AUTOSAR Standard Package

VFB Modes

1..\* «input»

«input»

«input» 1..\*

0..1 «input»

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Brief Description* Define which components need to be deployed together, and which need to be deployed separately. *Description* In this task constraints for software components are defined. These constraints can on the one hand

meta-model ComponentClustering and ComponentSeparation constraint.

0..1

2..\*

1

1..\*

1..\*

**Table 3.68: Define VFB Component Constraints**

Define VFB Application Software

«performs»

«output» 1

VFB Atomic Application Software

Component

Software Component Designer

Component

**Figure 3.26: Task [Define VFB Application Software Component](#page-218-1)**

218 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-217-1"></span>describe which SW-Cs should be mapped together to a single ECU, and which must be mapped to separate ECUs, without regard to any particular ECU or topology. This can be done by using the

In fact, before the mapping process begins, it can be useful to impose the allocation of a predefined set of SW components onto the same ECU, especially if such a set is tightly linked from a functional point of view. In the same way, two critical SW components, performing some kind of redundancy, may be not suitable to run both on the same ECU. Thus, we call these two kinds of mapping constraints, respectively, ComponentClustering and ComponentSeparation. The Component Clustering constraint (also, clustering) is to be used for expressing that a certain set of SW components (atomic or not) shall be mapped (allocated) onto the same ECU. This is some kind of "execute together on same ECU" constraint. The ComponentSeparation constraint (also, separation) is to be used for expressing that two SW components (atomic or not) shall not be mapped (allocated) onto the same ECU. This is some kind of "do not execute together on same ECU" constraint.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

Software Component Designer

«output» 1

VFB Sensor Actuator Component

*Task Definition* **Define VFB Application Software Component**

Implementation). *Relation Type Related Element Mult. Note*

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

Consumes [VFB Modes](#page-250-1) 0..\*

[Software Component](#page-242-1)

<span id="page-218-0"></span>**3.2.1.6 Define VFB Sensor or Actuator Component**

ECU Resources Description

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

0..\*

0..1

«input»

«input»

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Produces [VFB Atomic Application](#page-242-1)

VFB Types

1..\*

1..\* «input»

«input»

*Task Definition* **Define VFB Sensor or Actuator Component**

*Brief Description* Define a VFB Sensor or Actuator Comnponent.

hardrware shall be specified.

VFB Interfaces

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* Define an ApplicationSwComponentType on VFB level. (i.e. without Internal Behavior and

<span id="page-218-1"></span>1

1

**Table 3.69: Define VFB Application Software Component**

Define VFB Sensor or Actuator

Component

**Figure 3.27: Task [Define VFB Sensor or Actuator Component](#page-218-2)**

*Description* Define a SensorActuatorSwComponentType on VFB level. (i.e. without Internal Behavior and

<span id="page-218-2"></span>5

219 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Implementation). In addition to defining the ports, references to the required sensor/actuator

«performs»

VFB AUTOSAR Standard Package

*Brief Description* Define an ApplicationSoftwareComponentType on VFB level

0..1 Use port blueprints in order to create ports with standardized application interfaces.

VFB Parameter Component

0..1 Use port blueprints in order to create ports with standardized application interfaces.

4

1

1

**Table 3.70: Define VFB Sensor or Actuator Component**

Define VFB Parameter Component

**Figure 3.28: Task [Define VFB Parameter Component](#page-219-1)**

**Table 3.71: Define VFB Parameter Component**

220 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

Calibration Engineer

<span id="page-219-1"></span>«output» 1

*Task Definition* **Define VFB Sensor or Actuator Component** *Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Produces [VFB Sensor Actuator](#page-245-2)

VFB Interfaces

1..\* «input»

1..\* «input»

*Task Definition* **Define VFB Parameter Component**

*Brief Description* Define a VFB Parameter Component. *Description* Define a VFB Parameter Component.

Performed by [Calibration Engineer](#page-191-1) 1 Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

Produces [VFB Parameter Component](#page-244-2) 1

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

*Relation Type Related Element Mult. Note*

VFB Types

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

Consumes [ECU Resources Description](#page-280-1) 0..\*

[Component](#page-245-2)

<span id="page-219-0"></span>**3.2.1.7 Define VFB Parameter Component**

VFB AUTOSAR Standard Package

0..1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

ECU Abstraction Software Component

Define ECU Abstraction Component

Implementation). In addition to the defining the ports, references to required ECU or processor

1 Use port blueprints in order to create ports with standardized application interfaces.

VFB Modes ECU Resources Description

*Description* Define a EcuAbstractionSwComponentType on VFB level. (i.e. without Internal Behavior and

<span id="page-220-1"></span>1

1

**Table 3.72: Define ECU Abstraction Component**

221 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define an EcuAbstractionSoftwareComponentType on VFB level.

hardware elements shall be specified.

*Relation Type Related Element Mult. Note*

«input»

0..1

**Figure 3.29: Task [Define ECU Abstraction Component](#page-220-1)**

«performs»

Software Component Designer

«output» 1

<span id="page-220-0"></span>**3.2.1.8 Define ECU Abstraction Component**

«input»

*Task Definition* **Define ECU Abstraction Component**

«input»

VFB Interfaces

VFB Types

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Produces [ECU Abstraction Software](#page-244-3)

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 1 Consumes [VFB Types](#page-247-1) 1 Consumes [ECU Resources Description](#page-280-1) 0..1 Consumes [VFB Modes](#page-250-1) 0..\*

[Component](#page-244-3)

VFB AUTOSAR Standard Package

«input»

Complex Driver Component

Define Complex Driver Component

«performs»

VFB Modes ECU Resources Description

«input»

0..\*

**Figure 3.30: Task [Define Complex Driver Component](#page-221-1)**

*Description* Define a ComplexDeviceDriverSwComponentType on VFB level. (i.e. without Internal Behavior and

<span id="page-221-1"></span>1

**Table 3.73: Define Complex Driver Component**

222 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Implementation). In addition to the defining the ports, references to the required ECU or processor

0..1 Use port blueprints in order to create ports with standardized application interfaces.

0..\* «input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define a ComplexDeviceDriverSwComponentType on VFB level.

hardware elements shall be specified.

*Relation Type Related Element Mult. Note*

Software Component Designer

«output» 1

<span id="page-221-0"></span>**3.2.1.9 Define Complex Driver Component**

VFB Interfaces

1..\* «input»

1..\*

«input»

*Task Definition* **Define Complex Driver Component**

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

Consumes [ECU Resources Description](#page-280-1) 0..\* Consumes [VFB Modes](#page-250-1) 0..\* Produces [Complex Driver Component](#page-243-1) 1

0..1

«input»

VFB Types

VFB AUTOSAR Standard Package

ECU Integrator Basic Software

0..1

Define VFB NvBlock Software

volatile data which can be shared between SwComponentPrototypes. The non volatile data of the

0..\* This input is required to collect the requirements for the NvBlockNeeds from the using application software.

Designer

«performs»

«output»

Component

**Figure 3.31: Task [Define VFB NvBlock Software Component](#page-222-1)**

*Description* Define an NvBlockSwComponentType on VFB level. The NvBlockSwComponentType defines non

0..1

0..1

1

**Table 3.74: Define VFB NvBlock Software Component**

223 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

NvBlockSwComponentType are accessible via provided and required ports.

0..1

«performs»

0..1

«performs»

<span id="page-222-0"></span>**3.2.1.10 Define VFB NvBlock Software Component**

VFB AUTOSAR Standard Package

VFB Interfaces

1..\*

«input»

0..\*

1..\*

0..1

«input»

*Task Definition* **Define VFB NvBlock Software Component**

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Designer](#page-190-0) 0..1 Performed by [ECU Integrator](#page-191-0) 0..1

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 1..\* Consumes [VFB Types](#page-247-1) 1..\*

[Internal Behavior](#page-336-1)

Consumes [VFB Modes](#page-250-1) 0..\*

[Component](#page-245-3)

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [Software Component](#page-336-1)

Produces [VFB NvBlock Software](#page-245-3)

«input»

VFB Types

VFB Modes

*Brief Description*

Software Component Designer

«input»

Software Component Internal

0..\* «input»

<span id="page-222-1"></span>Behavior

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

AUTOSAR CP R23-11

VFB NvBlock Software Component

1

Software Component Designer

<span id="page-223-1"></span>VFB Non AUTOSAR Component

<span id="page-223-0"></span>**3.2.1.11 Define Wrapper Components to Integrate Legacy Software**

VFB AUTOSAR Standard Package

VFB Modes

0..\*

*Task Definition* **Define Wrapper Components to Integrate Legacy Software** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

«input»

«input»

0..\*

«input»

«input»

VFB Interfaces

VFB Types

system.

elements.

[Designer](#page-193-1)

Consumes [VFB Interfaces](#page-246-2) 0..\* Consumes [VFB Modes](#page-250-1) 0..\* Consumes [VFB Types](#page-247-1) 0..\*

[Component](#page-246-3)

Performed by [Software Component](#page-193-1)

Produces [VFB Non AUTOSAR](#page-246-3)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

*Relation Type Related Element Mult. Note*

Define Wrapper Components to Integrate Legacy Software

**Figure 3.32: Task [Define Wrapper Components to Integrate Legacy Software](#page-223-1)**

*Brief Description* Define a wrapper component used to represent legacy software that is integrated into an AUTOSAR

*Description* Define a wrapper component used to represent legacy software that is integrated into an AUTOSAR

1

1

**Table 3.75: Define Wrapper Components to Integrate Legacy Software**

224 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

system. For the VFB system, this mainly means to define the corresponding port interfaces and data

0..1 Use port blueprints in order to create ports with standardized application interfaces.

«performs»

0..\* «output» 1

0..1

Software Component Designer

0..1 Use standardized Port Interfaces as blueprints (as far as applicable) to create the corresponding elements of the

«output» 1..\*

actual project.

<span id="page-224-0"></span>**3.2.1.12 Define VFB Interfaces**

*Task Definition* **Define VFB Interfaces**

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

<span id="page-224-1"></span>Define VFB Interfaces

«performs»

VFB Types VFB Interfaces

**Figure 3.33: Task [Define VFB Interfaces](#page-224-1)**

*Description* Define a set of Port Interfaces required by a VFB system, to describe the communication of data via

1

**Table 3.76: Define VFB Interfaces**

225 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

VFB AUTOSAR Standard Package

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

0..1

1..\* «input»

*Brief Description* Define a set of Port Interface required by a system.

*Relation Type Related Element Mult. Note*

SWC ports.

[Designer](#page-193-1)

Consumes [VFB Types](#page-247-1) 1..\*

Produces [VFB Interfaces](#page-246-2) 1..\*

«input»

VFB Types

1..\*

0..\*

VFB Data Type Mapping Set

0..1 Use standardized elements (e.g. Data Types, Compu

1 Define VFB types for Local Calibration: Use this task to define VFB types for Local Calibration.

Methods) as blueprints (as far as applicable) to create the corresponding elements of the actual project.

Software Component Designer

«output»

«output»

The VFB Types will be used for specifying types of DataElements in Sender-Receiver PortInterfaces

This task inludes (optionally) also the creation of a VFB Data Type mapping Set between application

Define VFB Types

*Brief Description* Define a set of data types required by a system, but not already defined by AUTOSAR.

types can be used as input in order to copy and refine them.

and argument/return values of Client-Server PortInterfaces.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

and implementation data types. *Relation Type Related Element Mult. Note*

<span id="page-225-1"></span>**Figure 3.34: Task [Define VFB Types](#page-225-1)**

*Description* Define a set of Autosar Data Types and related elements as far as visible on the VFB. Standardized

1

0..\*

**Table 3.77: Define VFB Types**

226 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

<span id="page-225-0"></span>**3.2.1.13 Define VFB Types**

*Task Definition* **Define VFB Types**

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Produces [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Aggregates [Define Local Calibration](#page-131-0)

[Designer](#page-193-1)

Produces [VFB Types](#page-247-1) 1..\*

[Parameters](#page-131-0)

VFB AUTOSAR Standard Package

0..1

«input»

VFB Modes

Software Component Designer

«output» 1..\*

<span id="page-226-1"></span>**Figure 3.35: Task [Define VFB Modes](#page-226-1)**

*Description* Define modes (mode groups and the modes they contain) that are used by the VFB components.

1

**Table 3.78: Define VFB Modes**

227 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-226-0"></span>**3.2.1.14 Define VFB Modes**

*Task Definition* **Define VFB Modes**

Performed by [Software Component](#page-193-1)

[Designer](#page-193-1)

Produces [VFB Modes](#page-250-1) 1..\*

Define VFB Modes

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Brief Description* Define modes that are used by the VFB components.

*Relation Type Related Element Mult. Note*

«performs»

Define VFB Constants

«output»

1

«performs»

«performs»

0..1

**Figure 3.36: Task [Define VFB Constants](#page-227-1)**

*Description* Define one or more VFB Constants as standalone artifact. Such constants can be referred in the

1

0..\*

**Table 3.79: Define VFB Constants**

228 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

specification of inital values at several places in the VFB descrption, such as port interfaces or

«performs»

<span id="page-227-1"></span>Calibration Engineer System Engineer

0..1

VFB Constants

Software Component Designer

1..\*

<span id="page-227-0"></span>**3.2.1.15 Define VFB Constants**

VFB Data Type Mapping Set

0..\* «input»

0..\* «input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

declaration of local parameters or variables.

VFB Types

*Task Definition* **Define VFB Constants**

Performed by [Software Component](#page-193-1)

Consumes [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

*Brief Description* Define one or more VFB Constants.

[Designer](#page-193-1)

Performed by [Calibration Engineer](#page-191-1) 0..1 Performed by [System Engineer](#page-194-0) 0..1

Consumes [VFB Types](#page-247-1) 0..\* Produces [VFB Constants](#page-251-3) 1..\*

*Relation Type Related Element Mult. Note*

Define VFB Timing

0..\*

VFB Parameter Component

Software Component Designer

<span id="page-228-0"></span>**3.2.1.16 Define VFB Timing**

VFB Interfaces

1..\*

VFB Atomic Software Component

*Task Definition* **Define VFB Timing**

Performed by [Software Component](#page-193-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB Non AUTOSAR](#page-246-3)

Consumes [VFB Composition](#page-237-1)

[Designer](#page-193-1)

[Component](#page-237-1)

Consumes [VFB Interfaces](#page-246-2) 1..\*

[Component](#page-241-1)

[Component](#page-246-3)

Consumes [VFB Parameter Component](#page-244-2) 0..\* Produces [VFB Timing](#page-252-3) 1

0..\*

«input»

VFB AUTOSAR Standard Package

0..1

«input»

<span id="page-228-1"></span>VFB Non AUTOSAR Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

or a Composition Component

or a Composition Component *Relation Type Related Element Mult. Note*

0..\*

«input»

VFB Composition Component VFB Timing

**Figure 3.37: Task [Define VFB Timing](#page-228-1)**

*Brief Description* Define VFB Timing (TimingDescription and TimingConstraints) for an Atomic Software Component

*Description* Define VFB Timing (TimingDescription and TimingConstraints) for an Atomic Software Component

1

1..\*

0..1

0..\*

0..\*

**Table 3.80: Define VFB Timing**

229 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

«output» 1..\* «input» 1

«input» «performs»

System Constant Value Set

Predefined Variant

0..\*

0..\*

0..\*

0..\*

Postbuild Variant Set

Evaluated Variant Set

Define VFB Variants

«output»

Predefined Variant related to the settings used by the VFB elements in scope. To do so, this task can make use of existing System Constant Value Sets and/or Postbuid Variant Sets or define new ones.

«performs»

«input» «output»

0..1

**Figure 3.38: Task [Define VFB Variants](#page-229-1)**

*Description* Define one or more variants for the artifacts of a VFB system. Defining one variant means creating a

Several Predefined Variants can be combined to one Evaluated Variant Set.

1

1

1..\*

0..\*

0..\*

5

230 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

Software Component Designer

«inoutput»

«inoutput»

<span id="page-229-0"></span>**3.2.1.17 Define VFB Variants**

VFB Top Level System Composition VFB Composition

1

VFB Atomic Software Component

0..\*

VFB Non AUTOSAR Component

0..\*

0..\*

VFB Parameter Component

*Task Definition* **Define VFB Variants**

Performed by [Software Component](#page-193-1)

Consumes [VFB Top Level System](#page-236-1)

Consumes [VFB Composition](#page-237-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB Non AUTOSAR](#page-246-3)

[Designer](#page-193-1)

[Composition](#page-236-1)

[Component](#page-237-1)

Consumes [VFB Timing](#page-252-3) 0..1

[Component](#page-241-1)

Consumes [VFB Interfaces](#page-246-2) 0..\*

[Component](#page-246-3)

Component

1..\*

«input»

«input»

«input»

«input»

VFB Interfaces

*Brief Description* Define variants for the artifacts of a VFB system.

*Relation Type Related Element Mult. Note*

0..\*

«input»

<span id="page-229-1"></span>VFB Timing

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

4

**Table 3.81: Define VFB Variants**

<span id="page-230-1"></span>Define VFB Integration Connector

**Figure 3.39: Task [Define VFB Integration Connector](#page-230-1)**

*Description* The VFB Integration Connector is used to represent the connection of the non-AUTOSAR system

1

1

5

231 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

and the AUTOSAR system. Its contents and format depend on the way in which the non-AUTOSAR

To define the VFB Integration Connector the requirements on the connection are brought into the format of the Integration Connector. When the requirements are defined in a proprietary format the have to be translated to the format of the Integration Connector. When they are only informally defined or are even more tangible the format of the Integration Connector can be used to elicit,

1

«performs»

Non-AUTOSAR System Integrator

«output» 1

Integration Connector

*Task Definition* **Define VFB Variants**

Consumes [VFB Parameter Component](#page-244-2) 0..\* In/out [Postbuild Variant Set](#page-186-3) 0..\* In/out [System Constant Value Set](#page-189-2) 0..\* Produces [Evaluated Variant Set](#page-183-2) 0..\* Produces [Predefined Variant](#page-187-2) 0..\*

<span id="page-230-0"></span>**3.2.1.18 Define VFB Integration Connector**

VFB System

Description of a Non-AUTOSAR System

*Task Definition* **Define VFB Integration Connector**

system is defined.

*Relation Type Related Element Mult. Note*

Performed by [Non-AUTOSAR System](#page-196-1)

Consumes [Description of a Non-AUTO](#page-252-2)

[Integrator](#page-196-1)

[SAR System](#page-252-2)

Consumes [VFB System](#page-233-0) 1 Produces [Integration Connector](#page-253-2) 1

1 «input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Brief Description* Define how the non-AUTOSAR system shall be connected to the AUTOSAR system.

formalize, and analyze the connection requirements.

1 «input»

VFB System

1

1

+Initial VFB System

4

1

**Table 3.82: Define VFB Integration Connector**

Non-AUTOSAR System Integrator

«output» +Integrated VFB System

<span id="page-231-0"></span>**3.2.1.19 Translate Non-AUTOSAR Description to AUTOSAR Description**

1

«performs»

Translate Non-Autosar Description to Autosar Description

«input»

**Figure 3.40: Task Translate Non-AUTOSAR Description to AUTOSAR Descrip-**

*Brief Description* Translate the description of the non-AUTOSAR system into a semantically equivalent AUTOSAR

*Description* In order to incorporate the development of the non-AUTOSAR system into the AUTOSAR process

<span id="page-231-1"></span>1

1

**Table 3.83: Translate Non-Autosar Description to Autosar Description**

232 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

the Description of the non-AUTOSAR system must be translated into an AUTOSAR format. Typically this will be achieved by a translation tool, although in principle it might also be done manually.

*Task Definition* **Define VFB Integration Connector**

[Description](#page-231-1)

[Description to Autosar](#page-231-1)

Predecessor [Translate Non-Autosar](#page-231-1)

Integration Connector

Description of a Non-AUTOSAR System

**tion**

1

Performed by [Non-AUTOSAR System](#page-196-1)

Consumes [Description of a Non-AUTO](#page-252-2)

[Integrator](#page-196-1)

[SAR System](#page-252-2)

Consumes [Integration Connector](#page-253-2) 1

1

«input»

*Task Definition* **Translate Non-Autosar Description to Autosar Description** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

Consumes [VFB System](#page-233-0) 1 Initial VFB System: Produces [VFB System](#page-233-0) 1 Integrated VFB System:

description (template).

*Relation Type Related Element Mult. Note*

«input»

VFB Top Level System Composition

1

«aggregation»

<span id="page-232-0"></span>**3.2.2 Work Products**

<span id="page-232-1"></span>**3.2.2.1 VFB System**

Overall VFB System

-- --

- 

 -

«extends»

VFB System

«extends»

ECU Extract of VFB System

«aggregation»

VFB System Extract

0..1

«aggregation»

«extends»

0..1

«aggregation»

**Figure 3.41: Overview on the different roles of Deliverables based on [VFB System](#page-233-0)**

233 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

System View Mapping

 

 

VFB Composition Component

0..\*

0..\*

«aggregation»

VFB System

«aggregation»

ECU Abstraction Software Component

<span id="page-233-0"></span>**Figure 3.42: Structure of Deliverable [VFB System](#page-233-0)**

0..\*

«aggregation»

Complex Driver Component

compositions and components. This element is the basis for several extensions according to the scope of the VFB which can be an Overall System, a System Extract or an ECU Extract. This deliverable may contain variation points in its XML artifacts which need to be bound in later steps of the methodology. If such variation points are present, the delivered VFB system may optionally include PredefinedVariants in order to predefine variants for later selection and an

group of DataPrototypes.

0..\*

«aggregation»

0..\*

«aggregation»

VFB Parameter Component

0..\*

«aggregation»

VFB NvBlock Software Component

0..\*

0..\*

0..\*

«aggregation»

«aggregation»

«aggregation»

«aggregation»

«aggregation»

VFB Interfaces VFB Modes VFB Types VFB Data Type Mapping Set

0..\* «aggregation»

System Constant Value Set

0..\*

0..\*

Predefined Variant

Evaluated Variant Set

0..\*

0..\*

«aggregation»

«aggregation»

«aggregation»

«aggregation»

0..\*

*Brief Description* Complete VFB view of a concrete system.

Evaluated Variant Set.

*Relation Type Related Element Mult. Note*

«aggregation»

Postbuild Variant Set

VFB Atomic Application Software Component

*Deliverable* **VFB System**

*Kind* Delivered

Aggregates [VFB Top Level System](#page-236-1)

[Composition](#page-236-1)

VFB Sensor Actuator Component

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

Extended By [ECU Extract of VFB System,](#page-311-2) [Overall VFB System,](#page-235-2) [VFB System Extract](#page-235-3)

*Description* Delivery of a VFB view of a concrete system. i.e. the top level composition and all nested

Aggregates [Consistency Needs](#page-344-3) 1 Correlation between a group of RunnableEntitys and a

1

5

234 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«aggregation»

0..\* «aggregation» AUTOSAR CP R23-11

VFB Top Level System Composition

1

VFB Non AUTOSAR Component

VFB Software Component Mapping Constraints

Consistency Needs

4

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

Consumed by [Define Partial Flat Map](#page-317-1) 1 Various parts of a given VFB system will be used as

1

1

1

**Table 3.84: VFB System**

235 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1 Integrated VFB System:

and their data types.

Composition.

1 Initial VFB System:

flat map might be checked.

• Refer to parameters and variables in port interfaces

• Set a link to the context of the Flat Map, e.g. a VFB

• In order to define unique names, also other the component definitions not in the scope of the partial

1 Need as input in order to set up the Data Mapping.

input:

*Deliverable* **VFB System**

Aggregates [Complex Driver Component](#page-243-1) 0..\*

[Component](#page-244-3)

Aggregates [Evaluated Variant Set](#page-183-2) 0..\* Aggregates [Postbuild Variant Set](#page-186-3) 0..\* Aggregates [Predefined Variant](#page-187-2) 0..\* Aggregates [System Constant Value Set](#page-189-2) 0..\*

Aggregates [VFB Interfaces](#page-246-2) 0..\* Aggregates [VFB Modes](#page-250-1) 0..\*

[Component](#page-246-3)

[Component](#page-245-3)

Aggregates [VFB Parameter Component](#page-244-2) 0..\*

[Component](#page-245-2)

Aggregates [VFB Types](#page-247-1) 0..\*

[Description](#page-231-1)

[Mapping Constraints](#page-251-2)

[Description to Autosar](#page-231-1)

Produced by [Extend Composition](#page-215-1) 1 extended system:

[Software Component](#page-242-1)

Aggregates [ECU Abstraction Software](#page-244-3)

Aggregates [VFB Atomic Application](#page-242-1)

Aggregates [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Aggregates [VFB Non AUTOSAR](#page-246-3)

Aggregates [VFB NvBlock Software](#page-245-3)

Aggregates [VFB Sensor Actuator](#page-245-2)

Produced by [Translate Non-Autosar](#page-231-1)

Consumed by [Define VFB Integration](#page-230-1)

Consumed by [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

Consumed by [Translate Non-Autosar](#page-231-1)

Consumed by [Define VFB Safety](#page-55-2)

Consumed by [Extract the ECU](#page-305-1)

[Connector](#page-230-1)

[Information](#page-55-2)

[Description](#page-231-1)

[Communication](#page-305-1)

[Description to Autosar](#page-231-1)

Consumed by [Extend Composition](#page-215-1) 1 initial system:

Aggregates [VFB Software Component](#page-251-2)

mapping to the abstract or functional view of the system.

0..\* Further compositions below the top level composition.

1 The application software needs to refer to the relevant elements of the overall VFB system such as Software Component Types, Port Interfaces and Data Types.

0..1 Read relevant elements starting from VFB Top Level

0..1 Used to set the upstream references in case one starts

this input might be empty.

from a complete system.

the full system.

descriptions. But for the description of a legacy system,

System Composition in case transformation starts with

<span id="page-235-0"></span>**3.2.2.2 Overall VFB System**

*Kind* Delivered Extends [VFB System](#page-233-0)

Aggregated by [Abstract System](#page-273-2)

Aggregated by [System Configuration](#page-271-2)

Aggregated by [System Constraint](#page-271-1)

Aggregates [VFB Composition](#page-237-1)

Consumed by [Define Software](#page-58-1)

Consumed by [Develop Application](#page-62-4)

Consumed by [Flatten Software](#page-304-0)

<span id="page-235-1"></span>**3.2.2.3 VFB System Extract**

*Kind* Delivered Extends [VFB System](#page-233-0)

*Deliverable* **VFB System Extract**

*Brief Description* The VFB description for the partial system.

Consumed by [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

Produced by [Develop a VFB System](#page-53-0)

*Brief Description*

*Deliverable* **Overall VFB System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

<span id="page-235-2"></span>Composition of the complete system.

*Relation Type Related Element Mult. Note*

[Description](#page-273-2)

[Description](#page-271-2)

[Description](#page-271-1)

[Component](#page-237-1)

[Description](#page-53-0)

[Software](#page-62-4)

[Composition](#page-304-0)

[Component Safety](#page-58-1) [Information](#page-58-1)

*Description* Deliverable containing an overall VFB description. It must contain the VFB Top Level System

1

1

0..1

1

1

Consumed by [Develop System](#page-69-0) 0..1 Usually the System refers to elements of an overall VFB

**Table 3.85: Overall VFB System**

*Description* The VFB description for a sub-system. It contains only those software components which belong to

5

236 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-235-3"></span>this sub-system. It should contain a VFB Top Level System Composition which has unconnected

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

ports reflecting the connection points to the outer system.

Aggregates [System View Mapping](#page-283-2) 0..1 The Overall VFB System aggregates a potential

mapping to the abstract or functional view of the system.

System Composition in case transformation starts from

0..\* Further compositions below the top level composition.

0..1 Read relevant elements starting from VFB Top Level

0..1 Used to set the upstream references in case one starts

the system extract.

This composition is not allowed to have ports if it represents the top level composition of an Overall VFB System, but it may have unconnected ports (and port groups) if it is at the top of a System

<span id="page-236-1"></span>from a system extract.

4

**Table 3.86: VFB System Extract**

*Brief Description* Highest Level Composition consisting of all components that make up the Virtual Functional Bus. *Description* Highest Level Composition consisting of all components and their connectors that make up the VFB

1

1

1

1

**Table 3.87: VFB Top Level System Composition**

237 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

Aggregates [System View Mapping](#page-283-2) 0..1 The VFB System Extract aggregates a potential

*Deliverable* **VFB System Extract**

Aggregates [VFB Composition](#page-237-1)

Consumed by [Flatten Software](#page-304-0)

*Kind* AUTOSAR XML

Consumed by [Assign Top Level](#page-255-2)

Consumed by [Deploy Software](#page-257-1)

Use meta model element

Consumed by [Define VFB Component](#page-217-1)

Consumed by [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

*Relation Type Related Element Mult. Note*

Aggregated by [System Extract](#page-271-0) 1

[Component](#page-237-1)

[Composition](#page-304-0)

<span id="page-236-0"></span>**3.2.2.4 VFB Top Level System Composition**

System Deliverable.

Extract or ECU Extract.

*Relation Type Related Element Mult. Note*

Aggregated by [VFB System](#page-233-0) 1 Produced by [Define VFB Top Level](#page-213-2) 1

[Composition](#page-255-2)

[Constraints](#page-217-1)

Consumed by [Define VFB Variants](#page-229-1) 1

[Component](#page-257-1)

Type

CompositionSwComponent

*Artifact* **VFB Top Level System Composition**

<span id="page-237-0"></span>**3.2.2.5 VFB Composition Component**

*Artifact* **VFB Composition Component**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Define VFB Composition](#page-214-1)

Consumed by [Define VFB Component](#page-217-1)

Consumed by [Define VFB Composition](#page-214-1)

Type

Use meta model element

Use meta model element

[Components](#page-335-0)

[Component](#page-214-1)

Produced by [Extend Composition](#page-215-1) 0..\*

[Constraints](#page-217-1)

Consumed by [Define VFB Timing](#page-228-1) 1..\* Consumed by [Define VFB Variants](#page-229-1) 1..\*

[Component](#page-214-1)

Consumed by [Define VFB Top Level](#page-213-2) 0..\*

CompositionSwComponent

SwComponentType 1

*Brief Description* Describes a set of VFB CompositionTypes.

connectors between them.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Description* Describes a set of CompositionComponentTypes, which may be nested. A VFB composition

Aggregated by [Overall VFB System](#page-235-2) 0..\* Further compositions below the top level composition. Aggregated by [VFB System Extract](#page-235-3) 0..\* Further compositions below the top level composition.

1

1..\*

0..\*

1

**Table 3.88: VFB Composition Component**

238 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Set System Root](#page-254-2) 1 Only the reference to the artifact is needed

aggregates component types to encapsulate and abstract subsystem functionality. Compositions contain instances of components (other compositions and atomic components), as well as the

> <span id="page-237-1"></span>0..\* In case the delivered atomic components make up one or more VFB Compositions, the composition description(s) shall be included in the delivery.

<span id="page-238-0"></span>**3.2.2.6 VFB AUTOSAR Standard Package**

*Deliverable* **VFB AUTOSAR Standard Package**

*Kind* Delivered

Aggregates [AUTOSAR Platform Types](#page-367-2)

Aggregates [AUTOSAR Specification of](#page-240-1)

Aggregates [AUTOSAR Standard Types](#page-367-3)

Consumed by [Define ECU Abstraction](#page-220-1)

Consumed by [Develop a VFB System](#page-53-0)

Consumed by [Define Atomic Software](#page-316-2)

Consumed by [Define Complex Driver](#page-221-1)

Consumed by [Define VFB Application](#page-218-1)

Consumed by [Define VFB Composition](#page-214-1)

Consumed by [Develop an Abstract](#page-48-1)

AUTOSAR Specification of Application Interfaces

compositions), etc. on VFB level.

*Relation Type Related Element Mult. Note*

[Application Interfaces](#page-240-1)

[and Blueprints](#page-367-2)

[and Blueprints](#page-367-3)

[Component](#page-220-1)

[Description](#page-53-0)

[Behavior](#page-316-2)

[Component](#page-221-1)

[Component](#page-214-1)

[System Description](#page-48-1)

[Component Internal](#page-316-2)

[Software Component](#page-218-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

by AUTOSAR and is read only within the methodology.

«aggregation»

1

VFB AUTOSAR Standard Package

<span id="page-238-1"></span>AUTOSAR Standard Types and Blueprints

**Figure 3.43: Structure of Deliverable [VFB AUTOSAR Standard Package](#page-238-1)**

*Brief Description* Package with standardized AUTOSAR DataTypes, PortInterfaces, ComponentTypes (may include

*Description* Contains the standardized AUTOSAR blueprints needed on VFB level. This deliverable is released

1

1

1

1..\*

1..\*

5

239 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«aggregation»

AUTOSAR Platform Types and Blueprints

1 Use port blueprints in order to create ports with standardized application interfaces.

0..1 Use standardized elements (e.g. Data Types) as blueprints (as far as applicable) to create the corresponding elements of the actual project.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

1

«aggregation»

applicable) to create the corresponding elements of the

Methods) as blueprints (as far as applicable) to create the corresponding elements of the actual project.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

0..1 Use port blueprints in order to create ports with standardized application interfaces.

4

Consumed by [Define VFB Interfaces](#page-224-1) 0..1 Use standardized Port Interfaces as blueprints (as far as

0..1

Consumed by [Define VFB Types](#page-225-1) 0..1 Use standardized elements (e.g. Data Types, Compu

0..1

0..1

0..1

**Table 3.89: VFB AUTOSAR Standard Package**

240 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

actual project.

*Deliverable* **VFB AUTOSAR Standard Package**

[Component](#page-219-1)

Consumed by [Define VFB Timing](#page-228-1) 0..1

[Software Component](#page-222-1)

[Actuator Component](#page-218-2)

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

[Header File in Vendor Mode](#page-323-1)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

Consumed by [Define VFB NvBlock](#page-222-1)

Consumed by [Define VFB Parameter](#page-219-1)

Consumed by [Define VFB Sensor or](#page-218-2)

Consumed by [Define Wrapper](#page-223-1)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

ARElement AtpType

ARElement AtpBlueprint AtpBlueprintable

ARElement AtpBlueprint AtpBlueprintable AtpType

ARElement AtpBlueprint AtpBlueprintable

ARElement AtpBlueprint AtpBlueprintable AtpType

ARElement AtpBlueprint AtpStructureElement

Datatypes::AutosarDataType

PortInterface::PortInterface

GlobalConstraints::DataConstr

ComputationMethod:: CompuMethod

PortProtoypeBlueprint:: PortPrototypeBlueprint

<span id="page-240-1"></span>Components::SwComponentType

<span id="page-240-0"></span>**3.2.2.7 AUTOSAR Specification of Application Interfaces**

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

**Figure 3.44: The [AUTOSAR Specification of Application Interfaces](#page-240-1)**

component types (including compositions) for the design of Application Software Components. Note that most of the content is not meant as direct input for defining a VFB system but as so-called

Blueprints need to be completed with company or project specific elements (e.g. a component type defined as blueprint may need additional ports or a data type defined as blueprint may need

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

AUTOSAR Specification of Application Interfaces

*Artifact* **AUTOSAR Specification of Application Interfaces**

blueprints:

*Kind* AUTOSAR XML

Use meta model element

Use meta model element

Use meta model element

Use meta model element

Aggregated by [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

additional properties).

*Relation Type Related Element Mult. Note*

AutosarDataType 1

CompuMethod 1

DataConstr 1

[PortInterface](#page-453-0) 1

*Brief Description* Definitions of the AUTOSAR standard appliction interfaces.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Description* This includes standardized data types, port interfaces, units, port blueprints and example

1

5

241 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Components:: AtomicSwComponentType

Components::SwComponentType

ARElement AtpBlueprint AtpBlueprintable AtpType

4

**Table 3.90: AUTOSAR Specification of Application Interfaces**

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

Complex Driver Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

which are valid for all kind of Atomic Software Components.

[Software Component,](#page-242-1) [VFB Sensor Actuator Component](#page-245-2)

**Figure 3.45: The Generic Work Product [VFB Atomic Software Component](#page-241-1)**

*Description* The description of an Atomic Software Component Type without Internal Behavior. Note that there

Extended By [Complex Driver Component,](#page-243-1) [ECU Abstraction Software Component,](#page-244-3) [VFB Atomic Application](#page-242-1)

1..\*

5

242 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«extends»

«extends»

<span id="page-241-1"></span>ECU Abstraction Software Component

are more specific artifacts extending this one. This artifact is used to describe general use cases

*Artifact* **AUTOSAR Specification of Application Interfaces**

<span id="page-241-0"></span>**3.2.2.8 VFB Atomic Software Component**

VFB Atomic Software Component

> VFB Sensor Actuator Component

*Artifact* **VFB Atomic Software Component**

*Brief Description* Description of an Atomic VFB Component.

*Relation Type Related Element Mult. Note*

«extends»

VFB Atomic Application Software Component

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

«extends»

PortPrototypeBlueprint 1

SwComponentType 1

Use meta model element

Use meta model element

0..\* symbolProps: The symbolProps attribute redefines the

the same shortName.

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

without InternalBehavior.

software component type name used in the code of the RTE. This resolves name clashes among different software component types designed accidentally with

Note that this output is a splitable element, so it can be added later without changing the VFB model.

4

2..\*

1

1..\*

Consumed by [Define Consistency Needs](#page-332-1) 0..\* The description of an AtomicSoftwareComponentType

0..\*

**Table 3.91: VFB Atomic Software Component**

*Artifact* **VFB Atomic Software Component**

Produced by [Extend Composition](#page-215-1) 0..\*

[Constraints](#page-217-1)

[Behavior](#page-316-2)

[Component Internal](#page-316-2)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

[Implementation](#page-264-1)

[Component](#page-214-1)

Consumed by [Define VFB Timing](#page-228-1) 0..\* Consumed by [Define VFB Top Level](#page-213-2) 0..\* Consumed by [Define VFB Variants](#page-229-1) 0..\*

[Header File in Vendor Mode](#page-323-1)

[AtomicSwComponentType](#page-447-0) 1

SwComponentType 1

<span id="page-242-0"></span>**3.2.2.9 VFB Atomic Application Software Component**

*Description* The description of an Application Software Component Type.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

It is used to represent the ECU-independent application software.

<span id="page-242-1"></span>5

243 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **VFB Atomic Application Software Component**

*Relation Type Related Element Mult. Note*

*Brief Description* Description of an Atomic VFB Component.

Extends [VFB Atomic Software Component](#page-241-1)

Aggregated by [VFB System](#page-233-0) 0..\*

*Kind* AUTOSAR XML

Produced by [Define SymbolProps for](#page-319-1) [Types](#page-319-1)

Consumed by [Define VFB Component](#page-217-1)

Consumed by [Define Atomic Software](#page-316-2)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Consumed by [Select Software Component](#page-264-1)

Consumed by [Define VFB Composition](#page-214-1)

Use meta model element

Use meta model element

4

1

<span id="page-243-1"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Description* The Complex Driver Component is a special VFB Atomic Software Component that has direct

It provides (non-standardized) AUTOSAR Interfaces via ports on VFB level.

1

0..1

1

**Table 3.93: Complex Driver Component**

244 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. It uses the meta-model element ComplexDeviceDriverSwComponentType which introduces the possibility to link from the software representation to its hardware description provided by the ECU

**Table 3.92: VFB Atomic Application Software Component**

*Artifact* **VFB Atomic Application Software Component**

ApplicationSwComponent

*Brief Description* VFB Description of a Complex Driver Component.

Resource Template.

*Relation Type Related Element Mult. Note*

ComplexDeviceDriverSw ComponentType

Extends [VFB Atomic Software Component](#page-241-1)

Aggregated by [VFB System](#page-233-0) 0..\*

[Component](#page-221-1)

[Software Component](#page-218-1)

Produced by [Define VFB Application](#page-218-1)

Type

<span id="page-243-0"></span>**3.2.2.10 Complex Driver Component**

*Artifact* **Complex Driver Component**

*Kind* AUTOSAR XML

Use meta model element

Produced by [Define Complex Driver](#page-221-1)

Consumed by [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Use meta model element

<span id="page-244-0"></span>**3.2.2.11 ECU Abstraction Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Description* The ECU Abstraction Software Component is a special Atomic Software Component that sits

1

0..1

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

**Table 3.94: ECU Abstraction Software Component**

*Brief Description* A ParameterComponentType defines parameters and characteristic values accessible via provided

1

0..\*

1

**Table 3.95: VFB Parameter Component**

245 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Provide Ports. The provided values are the same for all connected Component Prototypes. This is as opposed to private parameters which are only available within the scope of an Atomic Software

*Description* A ParameterSwComponentType defines parameters and characteristic values accessible via

<span id="page-244-3"></span>between a component that wants to access ECU periphery (typically a Sensor Actuator Component)

It provides (non-standardized) AUTOSAR Interfaces via ports which represent the ECU periphery. The EcuAbstractionSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

During integration, an ECU Abstraction Software Component will be mapped to a BSW module which implements it and which will directly (without RTE) be connected to the Microcontroller

*Brief Description* VFB Description of an ECU Abstraction Software Component.

and the Microcontroller Abstraction.

*Artifact* **ECU Abstraction Software Component**

Abstraction.

Aggregated by [VFB System](#page-233-0) 0..\*

[Component](#page-220-1)

EcuAbstractionSw ComponentType

*Relation Type Related Element Mult. Note*

Extends [VFB Atomic Software Component](#page-241-1)

*Kind* AUTOSAR XML

Use meta model element

Use meta model element

Produced by [Define ECU Abstraction](#page-220-1)

Consumed by [Map Software Component](#page-329-1) [to BSW](#page-329-1)

<span id="page-244-1"></span>**3.2.2.12 VFB Parameter Component**

*Artifact* **VFB Parameter Component**

<span id="page-244-2"></span>Ports.

*Kind* AUTOSAR XML

Produced by [Define VFB Parameter](#page-219-1)

Consumed by [Define VFB Composition](#page-214-1)

Type

Component

Aggregated by [VFB System](#page-233-0) 0..\*

[Component](#page-219-1)

Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-214-1)

Consumed by [Define VFB Timing](#page-228-1) 0..\* Consumed by [Define VFB Top Level](#page-213-2) 0..\* Consumed by [Define VFB Variants](#page-229-1) 0..\*

*Relation Type Related Element Mult. Note*

ParameterSwComponent

<span id="page-245-0"></span>**3.2.2.13 VFB Sensor Actuator Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

and uses the ECU Abstraction interface.

interface of an actual sensor or actuator hardware element. *Description* A Sensor Actuator Software Component is an Atomic Software Component that makes the

It references the description of the associated hardware elements.

1

<span id="page-245-3"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

accessible via provided and required ports.

NvBlockSwComponentType 1

**Table 3.96: VFB Sensor Actuator Component**

*Description* The VFB NvBlock Software Component defines non volatile data which can be shared between Sw

1

**Table 3.97: VFB NvBlock Software Component**

246 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ComponentPrototypes. The non volatile data of the VFB NvBlock Software Component are

*Brief Description* Describes a sensor or actuator component that exist at the VFB Level and represents the physical

<span id="page-245-2"></span>functionality of a sensor or actuator usable for other software components. That means that the Sensor Actuator Software Component provides to the application software components an interface for the physical values of the sensors and actuators. It is written for a concrete sensor or actuator

*Artifact* **VFB Sensor Actuator Component**

Extends [VFB Atomic Software Component](#page-241-1)

Aggregated by [Complete ECU Description](#page-274-1) 0..\* Aggregated by [VFB System](#page-233-0) 0..\*

*Relation Type Related Element Mult. Note*

[Actuator Component](#page-218-2)

SensorActuatorSw ComponentType

<span id="page-245-1"></span>**3.2.2.14 VFB NvBlock Software Component**

*Relation Type Related Element Mult. Note*

[Software Component](#page-222-1)

*Artifact* **VFB NvBlock Software Component**

Aggregated by [VFB System](#page-233-0) 0..\*

Produced by [Define VFB NvBlock](#page-222-1)

*Kind* AUTOSAR XML

Produced by [Define VFB Sensor or](#page-218-2)

Use meta model element

*Brief Description*

Use meta model element

*Kind*

<span id="page-246-0"></span>**3.2.2.15 VFB Non AUTOSAR Component**

*Relation Type Related Element Mult. Note*

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

*Relation Type Related Element Mult. Note*

SwComponentType 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products *Brief Description* A Component used to describe the non-autosar entities that exist at the VFB level. *Description* A Component used to describe the non-AUTOSAR entities that exist at the VFB level.

<span id="page-246-3"></span>1

0..\*

<span id="page-246-2"></span>**Table 3.98: VFB Non AUTOSAR Component**

*Brief Description* Interfaces and related elements that form part of the VFB, but are not standardized by AUTOSAR. *Description* Interfaces and related elements that form part of the VFB, but are not standardized by AUTOSAR.

0..\*

1

1..\*

1..\*

1..\*

1..\*

1..\*

5

247 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **VFB Non AUTOSAR Component**

Aggregated by [VFB System](#page-233-0) 0..\*

Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-214-1)

Consumed by [Define VFB Timing](#page-228-1) 0..\* Consumed by [Define VFB Top Level](#page-213-2) 0..\* Consumed by [Define VFB Variants](#page-229-1) 0..\*

*Kind* AUTOSAR XML

Produced by [Define Wrapper](#page-223-1)

<span id="page-246-1"></span>**3.2.2.16 VFB Interfaces**

*Artifact* **VFB Interfaces**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Define ECU Abstraction](#page-220-1)

Consumed by [Define Complex Driver](#page-221-1)

Consumed by [Define VFB Application](#page-218-1)

Consumed by [Define VFB Composition](#page-214-1)

Consumed by [Define VFB NvBlock](#page-222-1)

Consumed by [Define VFB Parameter](#page-219-1)

[Components](#page-335-0)

Aggregated by [VFB System](#page-233-0) 0..\* Produced by [Define VFB Interfaces](#page-224-1) 1..\* Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-220-1)

[Component](#page-221-1)

[Component](#page-214-1)

[Component](#page-219-1)

[Software Component](#page-218-1)

[Software Component](#page-222-1)

Use meta model element

Consumed by [Define VFB Composition](#page-214-1)

4

1..\*

Consumed by [Define Consistency Needs](#page-332-1) 0..\* Interfaces which are relevant for the consistency

0..\*

**Table 3.99: VFB Interfaces**

*Brief Description* Data types and related elements that form part of the VFB, but are not standardized by AUTOSAR. *Description* Description of AutosarDataTypes and related elements (e.g. units, computation methods, etc.) that

e.g. of VFB Interfaces if the types are closely related to certain port interfaces.

5

248 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-247-1"></span>form part of the VFB, but are not standardized by AUTOSAR. This may also include copies of standardized elements which have been completed with project specific information (e.g. with calibration access information or computation methods). A VFB system can contain several different

AutosarDataTypes can come as so-called ApplicationDatatypes or ImplementationDataTypes. This package can contain both kinds but they can also be split into separate artifacts. However, since it is also possible to generate ImplementationDataTypes from ApplicationDataTypes, a VFB system can

Note that this work product is meant for use cases, in which a set of data types is maintained as a separate artifact. It is also possible to define particular AutosarDataTypes as part of another artifact,

In the methodology this artifact stands not only for data type definitions, but also for related elements like addressing methods, units, computation methods, constraints. etc. This is done for simplicity, because these elements are often consumed by the same tasks. Of course these can be

definition.

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = CodeGenerationTime

*Artifact* **VFB Interfaces** Consumed by [Define VFB Sensor or](#page-218-2)

Consumed by [Define Wrapper](#page-223-1)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Use meta model element

Use meta model element

Use meta model element

<span id="page-247-0"></span>**3.2.2.17 VFB Types**

*Artifact* **VFB Types**

*Kind* AUTOSAR XML

[Actuator Component](#page-218-2)

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

[Header File in Vendor Mode](#page-323-1)

AutosarDataType 1

ModeDeclarationGroup 1

[PortInterface](#page-453-0) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

instances of this artifact, which may fulfill different roles.

be completely defined with ApplicationDatatypes only.

treated as separate artifacts in real projects.

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

Consumed by [Define VFB Timing](#page-228-1) 1..\* Consumed by [Define VFB Top Level](#page-213-2) 1..\*

Consumed by [Define VFB Variants](#page-229-1) 0..\*

0..\* symbolProps: The symbolProps attribute redefines the

accidentally with the same shortName.

1..\* SwAddrMethod: Referred SwAddrMethods Meth.bindingTime = SystemDesignTime

1..\* SwAddrMethod: Referred SwAddrMethods Meth.bindingTime = SystemDesignTime

several memory sections.

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = CodeGenerationTime

definition.

0..\* SwAddrMethods: SwAddrMethods used for the generic mapping. Note that one SwAddrmethod can represent

implementation data type name used in the code of the RTE and/or the component. This resolves name clashes among different implementation data types designed

Note that this output is a splitable element, so it can be added later without changing the VFB model.

4

0..\*

1

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

Consumed by [Define Consistency Needs](#page-332-1) 0..\* Data types which are relevant for the consistency

0..\*

5

249 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **VFB Types**

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Define SymbolProps for](#page-319-1) [Types](#page-319-1)

Consumed by [Define ECU Abstraction](#page-220-1)

Consumed by [Define Complex Driver](#page-221-1)

Consumed by [Define VFB Application](#page-218-1)

Consumed by [Define VFB Composition](#page-214-1)

Consumed by [Define VFB NvBlock](#page-222-1)

Consumed by [Define VFB Parameter](#page-219-1)

Consumed by [Define VFB Sensor or](#page-218-2)

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate SWC Memory](#page-181-0)

Consumed by [Configure Memmap](#page-177-1)

Consumed by [Define Wrapper](#page-223-1)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Use meta model element

Use meta model element

[Components](#page-335-0)

Aggregated by [VFB System](#page-233-0) 0..\* Produced by [Define VFB Types](#page-225-1) 1..\*

Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-220-1)

[Component](#page-221-1)

[Component](#page-214-1)

Consumed by [Define VFB Interfaces](#page-224-1) 1..\*

[Component](#page-219-1)

Consumed by [Define VFB Top Level](#page-213-2) 1..\*

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

[Allocation](#page-177-1)

Consumed by [Define VFB Constants](#page-227-1) 0..\*

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

[Header File in Vendor Mode](#page-323-1)

ApplicationDataType 1

AutosarDataType 1

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

[Software Component](#page-218-1)

[Software Component](#page-222-1)

[Actuator Component](#page-218-2)

4

**Table 3.100: VFB Types**

<span id="page-249-1"></span>0..\*

**Table 3.101: VFB Data Type Mapping Set**

250 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = CodeGenerationTime

CompuMethod 1

DataConstr 1

[ImplementationDataType](#page-452-0) 1

PhysicalDimension 1

SwAddrMethod 1

Unit 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Brief Description* Mapping Set between Application and Implementation Data Types. *Description* Mapping Set between Application and Implementation Data Types.

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

Consumed by [Define VFB Constants](#page-227-1) 0..\*

[Header File in Vendor Mode](#page-323-1)

DataTypeMappingSet 1

<span id="page-249-0"></span>**3.2.2.18 VFB Data Type Mapping Set**

*Artifact* **VFB Data Type Mapping Set**

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Use meta model element

[Components](#page-335-0)

Aggregated by [VFB System](#page-233-0) 0..\* Produced by [Define VFB Types](#page-225-1) 0..\*

*Kind* AUTOSAR XML

*Artifact* **VFB Types**

Use meta model element

Use meta model element

Use meta model element

Use meta model element

Use meta model element

Use meta model element

<span id="page-250-0"></span>**3.2.2.19 VFB Modes**

*Artifact* **VFB Modes**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Define Complex Driver](#page-221-1)

Consumed by [Define ECU Abstraction](#page-220-1)

Consumed by [Define VFB Application](#page-218-1)

Consumed by [Define VFB Composition](#page-214-1)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Use meta model element

Consumed by [Define VFB NvBlock](#page-222-1)

Consumed by [Define Wrapper](#page-223-1)

[Components](#page-335-0)

Aggregated by [VFB System](#page-233-0) 0..\* Produced by [Define VFB Modes](#page-226-1) 1..\* Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-221-1)

[Component](#page-220-1)

[Component](#page-214-1)

Consumed by [Define VFB Top Level](#page-213-2) 0..\*

[Software Component](#page-218-1)

[Software Component](#page-222-1)

[Components to Integrate](#page-223-1) [Legacy Software](#page-223-1)

[Header File in Vendor Mode](#page-323-1)

ModeDeclarationGroup 1

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

acting as a mode manager.

*Relation Type Related Element Mult. Note*

*Brief Description* Modes declared here are non-AUTOSAR standard. They are modes that are managed by a software component acting as a application mode manager. *Description* Desclaration of mode groups and of the modes they contain. Modes declared here are

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

**Table 3.102: VFB Modes**

251 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = CodeGenerationTime

<span id="page-250-1"></span>non-AUTOSAR standard. They are modes that are managed by an application software component

<span id="page-251-0"></span>**3.2.2.20 VFB Constants**

*Artifact* **VFB Constants**

*Kind* AUTOSAR XML

Use meta model element

*Relation Type Related Element Mult. Note*

ConstantSpecification 1

<span id="page-251-1"></span>**3.2.2.21 VFB Software Component Mapping Constraints**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

disjoint with regards to component instances.

MappingConstraint 1

*Relation Type Related Element Mult. Note*

Aggregated by [VFB System](#page-233-0) 0..\*

[Constraints](#page-217-1)

Produced by [Extend Composition](#page-215-1) 0..\*

[Component](#page-257-1)

*Artifact* **VFB Software Component Mapping Constraints**

topology.

*Kind* AUTOSAR XML

Consumed by [Deploy Software](#page-257-1)

Use meta model element

Use meta model element

Produced by [Define VFB Component](#page-217-1)

Produced by [Define VFB Constants](#page-227-1) 1..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products *Brief Description* Specification of constant data for usage as initial values by other artifacts.

*Description* Specification of constant data for usage as initial values by other artifacts, e.g. initial values for calibration parameters or variable data elements provided in ports.

maintained independently of the components or interfaces to which they apply.

<span id="page-251-2"></span>**Table 3.103: VFB Constants**

*Brief Description* A defined constraint on how certain components must be mapped (clustered or separated) to ECUs. *Description* These MappingConstraints define constraints describing which components need to be mapped to a

1..\*

0..1

**Table 3.104: VFB Software Component Mapping Constraints**

252 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

single ECU, and which must be mapped to separate ECUs, without regard to any particular ECU or

The ComponentClustering constraint (also, clustering) is to be used for expressing that a certain set of SW components (atomic or not) shall be mapped (allocated) onto the same ECU. This is some kind of "execute together on same ECU" constraint. The semantic of the clustering constraint is straightforward if all concerned SW components are atomic. Otherwise, it shall be interpreted as follows: all of the atomic SW components making up the composition shall be mapped together onto the same ECU together with all other SW components (atomic or not) affected by the constraint. This also means that a clustering constraint can also refer to only a single composition. The ComponentSeparation constraint (also, separation) is to be used for expressing that two SW components (atomic or not) shall not be mapped (allocated) onto the same ECU. This is some kind of "do not execute together on same ECU" constraint. The semantic of the separation constraint is straightforward if one or both SW components are atomic. Otherwise, it shall be interpreted as follows: any of the atomic SW components making up the first composition, shall not be mapped onto the same ECU with any atomic SW component from the second composition. As a consequence, and to preserve consistency, an atomic SW component instance cannot be part of two compositions concerned by the same separation constraint, i.e. the two compositions have to be

SystemMapping 1 The splitable element SystemMapping is the root for this artifact.

<span id="page-251-3"></span>By using the ConstantSpecification meta-class, such data can be standalone artifacts and thus be

<span id="page-252-0"></span>**3.2.2.22 VFB Timing**

*Artifact* **VFB Timing**

*Kind* AUTOSAR XML

Consumed by [Define Software](#page-318-1)

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

<span id="page-252-3"></span>Composition Component

*Relation Type Related Element Mult. Note*

VfbTiming 1

<span id="page-252-1"></span>**3.2.2.23 Description of a Non-AUTOSAR System**

AUTOSAR system at VFB level

*Artifact* **Description of a Non-AUTOSAR System**

Component Template.

*Relation Type Related Element Mult. Note*

[Description to Autosar](#page-231-1)

*Kind* Custom

Consumed by [Define VFB Integration](#page-230-1)

Consumed by [Translate Non-Autosar](#page-231-1)

[Connector](#page-230-1)

[Description](#page-231-1)

[Component Timing](#page-318-1)

Produced by [Define VFB Timing](#page-228-1) 1

Consumed by [Define System Timing](#page-263-1) 0..1 Consumed by [Define VFB Variants](#page-229-1) 0..1

*Brief Description* Atomic Software Component or Composition Component TimingDescription and TimingConstraints

0..1

<span id="page-252-2"></span>**Table 3.105: VFB Timing**

*Brief Description* View of the non-AUTOSAR system that contains the relevant information for its integration with the

*Description* This artifact describes the elements of the non-AUTOSAR system that are relevant for its integration

description that also addresses the VFB level, i.e. a SwComponent Description.

1

1

**Table 3.106: Description of a Non-AUTOSAR System**

253 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

with an AUTOSAR system at the VFB level. The format of the description depends on the

methodology or platform that is employed for the development of the non-AUTOSAR system. It may not be assumed that the description of the non-AUTOSAR system comes in an AUTOSAR format. Also the contents of the description may differ both in its scope and in its details from an AUTOSAR

The interfaces of infotainment system components developed on the basis of the GENIVI platform for instance are specified with the Franca Interface Definition Language. A Franca IDL description contains interfaces that define data types, methods, attributes, and broadcasts. It does neither define the components that implement these interfaces nor their connections. In addition, the granularity of the data type description is much coarser than a data type description with the Sw

*Description* TimingDescription and TimingConstraints defined for an Atomic Software Component or a

<span id="page-253-0"></span>**3.2.2.24 Integration Connector**

*Artifact* **Integration Connector**

*Kind* Custom

<span id="page-253-1"></span>**3.3 System**

plate].

Produced by [Define VFB Integration](#page-230-1)

Consumed by [Translate Non-Autosar](#page-231-1)

<span id="page-253-2"></span>the AUTOSAR system

can be checked.

[Connector](#page-230-1)

[Description](#page-231-1)

*Relation Type Related Element Mult. Note*

[Description to Autosar](#page-231-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work Products

*Brief Description* Specification of the connections of the elements of the non-AUTOSAR system with the elements of

*Description* This artifact specifies which elements of the non-AUTOSAR system are to be connected with which

1

1

**Table 3.107: Integration Connector**

This chapter contains the definition of work products and tasks used for the development of systems and sub-systems. For the definition of the relevant meta-model elements refer to [\[8,](#page-18-7) CP TPS System Template] and [\[19,](#page-19-1) CP TPS ECU Resource Tem-

254 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

integration but not yet contained in the Description of the non-AUTOSAR system.

elements of the AUTOSAR system. If for instance the Description of the non-AUTOSAR system contains elements corresponding to port instances, the integration connector would define how these ports are connected with the port instances contained in the AUTOSAR SwComponent Description. In addition, the Integration Connector may specify information that is necessary for the

If for instance the Description of the non-AUTOSAR system contains only very coarse grained data type descriptions the Integration Connector will be used to add sufficient information such that the compatibility of the data types with the ones defined in the AUTOSAR SwComponent Description

System Description Root Element

System Engineer

«output» 1

1 Only the reference to the artifact is needed

1 Only the reference to the artifact is needed

1 Set up the root element, and the links to other artifacts

1

«performs»

Set System Root

Data Mapping

<span id="page-254-2"></span>**Figure 3.46: Set System Root**

1..\*

«input»

«input»

<span id="page-254-0"></span>**3.3.1 Tasks**

<span id="page-254-1"></span>**3.3.1.1 Set System Root**

Topology

Mapping of Software Components to ECUs

Signal Path Constraints

1

«input»

1 «input»

1

«input»

«input»

Communication Layers

*Description* Set up the root element of a system description. *Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

Performed by [System Engineer](#page-194-0) 1

[Component](#page-237-1)

*Task Definition* **Set System Root**

Consumes [Mapping of Software](#page-277-2)

Consumes [VFB Composition](#page-237-1)

Produces [System Description Root](#page-274-2) [Element](#page-274-2)

*Brief Description*

1

VFB Composition Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

Consumes [Communication Layers](#page-296-2) 1 Only the reference to the artifact is needed

Consumes [Signal Path Constraints](#page-279-3) 1 Only the reference to the artifact is needed Consumes [Topology](#page-279-2) 1 Only the reference to the artifact is needed

Consumes [Data Mapping](#page-277-3) 1..\* Only the reference to the artifact is needed

**Table 3.108: Set System Root**

255 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

System Description Root Element

1

<span id="page-255-0"></span>**3.3.1.2 Assign Top Level Composition**

VFB Top Level System Composition

*Brief Description*

1

*Task Definition* **Assign Top Level Composition**

Performed by [System Engineer](#page-194-0) 1

[Composition](#page-236-1)

Consumes [VFB Top Level System](#page-236-1)

Produces [System Description Root](#page-274-2) [Element](#page-274-2)

<span id="page-255-1"></span>**3.3.1.3 Define ECU Description**

«input»

<span id="page-255-2"></span>Assign Top Level Composition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

«SPEM\_Ta... Define ECU Description

«performs»

*Description* Assign a VFB Top Level Composition to the System Root

*Relation Type Related Element Mult. Note*

**Figure 3.47: Assign Top Level Composition**

1

1

**Table 3.109: Assign Top Level Composition**

System Engineer

«output» 1..\*

**Figure 3.48: Define ECU description**

256 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

System Engineer

«performs»

«output»

ECU Resources Description

*Task Definition* **Define ECU Description**

*Brief Description* Define a particular ECU's resources.

*Relation Type Related Element Mult. Note*

Produces [ECU Resources Description](#page-280-1) 1..\* Decription of the ECU

Performed by [System Engineer](#page-194-0) 1

<span id="page-256-0"></span>**3.3.1.4 Define System Topology**

ECU Resources Description

*Task Definition* **Define System Topology**

1..\* «input»

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [ECU Resources Description](#page-280-1) 1..\* Produces [Topology](#page-279-2) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks *Brief Description* Select the ECUs and how the they are interconnected by networks. *Description* Define how the ECUs of a system are interconnected by networks.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

*Description* Define a particular ECU's resources by describing Hardware Elements, pins, connections.The HW

connections between HW PinGroups, connections between HW Pins.

**Table 3.110: Define ECU Description**

System Engineer

1

«performs»

«SPEM\_Ta... Define System Topology

<span id="page-256-2"></span>**Figure 3.49: Define System Topology**

**Table 3.111: Define System Topology**

257 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

Topology

1

<span id="page-256-1"></span>Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements,

Mapping of Software Components to ECUs

1

System Engineer

1

«performs»

«SPEM\_Ta... Deploy Software Component

«output»

<span id="page-257-0"></span>**3.3.1.5 Deploy Software Component**

Topology

1

0..1

1

«input»

0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

*Description* Deploy each VFB Software Component to an ECU that will execute the component.

«input»

**Figure 3.50: Deploy Software Component**

1

0..1

1

**Table 3.112: Deploy Software Component**

258 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

«input»

<span id="page-257-1"></span>System Timing

*Brief Description* Deploy VFB Software Components to an ECU

*Relation Type Related Element Mult. Note*

VFB Top Level System Composition

VFB Software Component Mapping Constraints

*Task Definition* **Deploy Software Component**

Performed by [System Engineer](#page-194-0) 1 Consumes [Topology](#page-279-2) 1

[Composition](#page-236-1)

Consumes [System Timing](#page-283-3) 0..1

[Mapping Constraints](#page-251-2)

[Components to ECUs](#page-277-2)

Consumes [VFB Top Level System](#page-236-1)

Consumes [VFB Software Component](#page-251-2)

Produces [Mapping of Software](#page-277-2)

System Flat Map

components, they must be integrated into the System

• The instance refs used in a partial flat map must be taken over and adjusted to the context of the System

• Name conflicts have to be resolved if several partial

1

System Engineer

<span id="page-258-0"></span>**3.3.1.6 Generate or Adjust System Flat Map**

VFB System

Partial Flat Map

System Description Root

«SPEM\_Ta... Generate or Adjust System Flat Map

**Figure 3.51: Generate or Adjust System Flat Map**

*Brief Description* Generates and/or adjust the unique names of component prototypes and MCD display data in the

*Description* Generates and/or adjust the unique names of component prototypes and MCD display data in the

<span id="page-258-1"></span>1

Consumes [Partial Flat Map](#page-340-2) 0..\* If Partial Flat Maps were delivered along with software

**Table 3.113: Generate or Adjust System Flat Map**

259 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Flat Map:

or System Extract.

flat maps are merged.

1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

scope of a System or System Extract.

«performs»

«inoutput»

Element

0..\* «input»

1

*Task Definition* **Generate or Adjust System Flat Map**

scope of system.

Performed by [System Engineer](#page-194-0) 1

Consumes [VFB System](#page-233-0) 1

In/out [System Flat Map](#page-282-1) 1

Consumes [System Description Root](#page-274-2) [Element](#page-274-2)

*Relation Type Related Element Mult. Note*

«input»

System Signal

1..\*

1..\*

System Signal Group

Data Mapping

<span id="page-259-0"></span>**3.3.1.7 Derive Communication Needs**

Mapping of Software Components to ECUs

*Task Definition* **Derive Communication Needs**

network.

network.

Consumes [Mapping of Software](#page-277-2)

Performed by [System Engineer](#page-194-0) 1

Produces [Data Mapping](#page-277-3) 1..\* Produces [System Signal](#page-281-2) 1..\* Produces [System Signal Group](#page-281-3) 0..\*

*Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

1 «input» System Engineer

«performs»

<span id="page-259-1"></span>**Figure 3.52: Derive Communication Needs**

*Brief Description* Define the signals used to exchange data & operations needed by software components over a

*Description* Define the signals used to exchange data & operations needed by software components over a

1

**Table 3.114: Derive Communication Needs**

260 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

«SPEM\_Ta... Derive Communication Needs

1

«output»

«output»

«output» 0..\*

Signal Path Constraints

1

System Engineer

«output»

«performs»

Components should take in the network without defining in which frame and with which timing it is

Software Components should take in the network without defining in which frame and with which

«SPEM\_Ta... Define Signal Path Constraints

**Figure 3.53: Define Signal Path Constraints**

*Brief Description* Additional guidelines for the System Generator, which specific way a signal between two Software

*Description* Define additional guidelines for the System Generator, which specific way a signal between two

1

**Table 3.115: Define Signal Path Constraints**

261 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

<span id="page-260-1"></span>«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

1 «input»

<span id="page-260-0"></span>**3.3.1.8 Define Signal Path Constraints**

Mapping of Software Components to ECUs

1

*Task Definition* **Define Signal Path Constraints**

transmitted.

Performed by [System Engineer](#page-194-0) 1

Consumes [Topology](#page-279-2) 1 Produces [Signal Path Constraints](#page-279-3) 1

Consumes [Mapping of Software](#page-277-2)

timing it is transmitted. *Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

Topology

System Engineer

1

«performs»

«output»

«output»

«inoutput»

«inoutput»

«SPEM\_Ta... Define System Variants

Topology

1

System Description

Therefore one has to create a PredefinedVariant referring to the settings which are used by the system elements in scope. To do so, this task can make use of existing System Constant Value Set s and/or Postbuid Variant Set s or define new ones. Several PredefinedVariant s can be combined to

This task can also be applied when designing a subsystem, therefore the System Extract is an

<span id="page-261-1"></span>**Figure 3.54: Define System Variants**

*Description* Define variants for the artifacts of a System Description. Definition of a variant means in general to

5

262 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«input»

«input»

«input»

<span id="page-261-0"></span>**3.3.1.9 Define System Variants**

Complete ECU Description

> Mapping of Software Components to ECUs

*Brief Description* Define variants for the artifacts of a System Description.

one Evaluated Variant Set .

*Relation Type Related Element Mult. Note*

optional input.

Performed by [System Engineer](#page-194-0) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

define its conditions and its latest binding time.

«input»

1..\*

«input»

«input»

«input»

«input»

«input»

System Description Root Element

System Signal Group

System Signal

> System Timing

*Task Definition* **Define System Variants**

Mapping of Software Components to Implementations AUTOSAR CP R23-11

Postbuild Variant Set

> Predefined Variant

Evaluated Variant Set

System Constant Value

Set

4

1

1

1

**Table 3.116: Define System Variants**

Software Component

0..1

«input»

«input»

«input»

1

«input»

«input»

Timing VFB

**Figure 3.55: Define System Timing**

263 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Timing

«input»

0..1

«SPEM\_Ta... Define System Timing

«performs»

System Engineer

1

«output»

System Timing

1

*Task Definition* **Define System Variants** Consumes [Mapping of Software](#page-277-2)

Consumes [Mapping of Software](#page-278-1)

Consumes [System Description Root](#page-274-2) [Element](#page-274-2)

<span id="page-262-0"></span>**3.3.1.10 Define System Timing**

Communication Layers

1

0..1

1

Mapping of Software Components to Implementations

Mapping of Software Components to ECUs

Topology

[Components to ECUs](#page-277-2)

[Components to](#page-278-1) [Implementations](#page-278-1)

Consumes [System Signal](#page-281-2) 1 Consumes [System Signal Group](#page-281-3) 1 Consumes [System Timing](#page-283-3) 1 Consumes [Topology](#page-279-2) 1 Consumes [Complete ECU Description](#page-274-1) 1..\* Consumes [System Description](#page-270-0) 0..\* In/out [Postbuild Variant Set](#page-186-3) 1 In/out [System Constant Value Set](#page-189-2) 1 Produces [Evaluated Variant Set](#page-183-2) 1 Produces [Predefined Variant](#page-187-2) 1

*Task Definition* **Define System Timing**

Consumes [Mapping of Software](#page-277-2)

Consumes [Mapping of Software](#page-278-1)

Consumes [Software Component](#page-339-3)

<span id="page-263-0"></span>**3.3.1.11 Extend Topology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

<span id="page-263-1"></span>and their implementation into account

ECU Integrator

«performs»

*Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

Performed by [System Engineer](#page-194-0) 1 Consumes [Communication Layers](#page-296-2) 1

Consumes [Topology](#page-279-2) 1

[Timing](#page-339-3)

Consumes [VFB Timing](#page-252-3) 0..1 Produces [System Timing](#page-283-3) 1

> ECU Resources Description

*Brief Description* Extend the existing System Topology

*Task Definition* **Extend Topology**

«input»

one through the current network

[Components to](#page-278-1) [Implementations](#page-278-1)

*Brief Description* Define SystemTiming for a concrete system taking the mapping of software components to ECUs

*Description* Define SystemTiming (TimingDescription and TimingConstraints) for a concrete system taking the

1

0..1

0..1

**Table 3.117: Define System Timing**

«SPEM\_Ta...

<span id="page-263-2"></span>**Figure 3.56: Extend Topology**

*Description* Extend the existing System Topology by describing how new ECUs will be connected to the existing

5

264 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

«inoutput»

0..1

Extend Topology 0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

0..1

mapping of software components to ECUs and their implementation into account. This means that the resulting Communication Matrix (and its implication to the communication stack) can also be referenced by the timing specification to refine remote communication timing behavior.

System Engineer

Topology

1

Mapping of Software Components to Implementations

1

4

**Table 3.118: Extend Topology**

«SPEM\_Ta... Select Software Component Implementation

**Figure 3.57: Select Software Component Implementation**

*Description* The system engineer selects an Atomic Software Component Implementation for each defined VFB

<span id="page-264-1"></span>1..\*

1..\*

1..\*

5

265 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

System Engineer <sup>1</sup>

«output»

*Task Definition* **Extend Topology**

*Relation Type Related Element Mult. Note*

<span id="page-264-0"></span>**3.3.1.12 Select Software Component Implementation**

«input»

Atomic Software Component Implementation

1..\*

Software Component Internal

1..\*

VFB Atomic Software Component

Performed by [System Engineer](#page-194-0) 1

[Component](#page-241-1)

[Internal Behavior](#page-336-1)

Consumes [Atomic Software](#page-338-1)

Consumes [Software Component](#page-336-1)

Consumes [VFB Atomic Software](#page-241-1)

*Task Definition* **Select Software Component Implementation**

*Brief Description* Select implementation for an Atomic Software Component.

Atomic Software Component. *Relation Type Related Element Mult. Note*

[Component Implementation](#page-338-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

1..\*

«input»

«input»

Behavior

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1 Consumes [ECU Resources Description](#page-280-1) 0..1 In/out [Topology](#page-279-2) 1

4

1

**Table 3.119: Select Software Component Implementation**

<span id="page-265-1"></span>System Description

**Figure 3.58: Select Design Time Variant**

«SPEM\_Ta... Select Design Time Variant

1

1

«inoutput»

System Engineer

«performs»

• Replace a model, which contains the variation points contributing to this particular variant and all the possible settings/elements, by a model, which does no more contain these variation points

In constrast to variant selection in later process steps, no code generation or compilation is involved at system design time, thus this task is just a transformation of one XML model into another one. This task can be applied to a complete system description, represented by a System Extract.

and which contains only the particular settings/elements selected for this variant. • In order to document the selection for further process steps, it is also possible to keep the information about the selected variant and the variation points in the model by introducing a PredefinedVariant along with appropriate fixed settings of system constant values.

**Table 3.120: Select Design Time Variant**

266 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Task Definition* **Select Software Component Implementation**

Complete ECU Description

«input»

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [Complete ECU Description](#page-274-1) 1 In/out [System Description](#page-270-0) 1

*Description* Select a system variant at system design time. This could be done in different ways:

[Components to](#page-278-1) [Implementations](#page-278-1)

<span id="page-265-0"></span>**3.3.1.13 Select Design Time Variant**

*Task Definition* **Select Design Time Variant**

*Brief Description* Select a system variant at system design time.

Produces [Mapping of Software](#page-278-1)

Mapping

<span id="page-266-0"></span>**3.3.1.14 Define System View Mapping**

System

*Task Definition* **Define System View Mapping**

2 «input»

*Brief Description* Map elements from different views on the system.

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [System Description](#page-270-0) 2 Produces [System View Mapping](#page-283-2) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

different structure of the secondary organisation).

rated:

The task [Define System View Mapping](#page-266-1) (see Figure [3.59\)](#page-266-2) creates the [System](#page-283-2) [View Mapping](#page-283-2) between two [System Description](#page-270-0)s. Different cases can be sepa-

• Mapping of different overall VFB systems - the [Abstract System Descrip-](#page-273-2)

• Mapping of different structured [System Extract](#page-271-0)s, e.g. [System Extract](#page-271-0) delivered by a primary organization and the different structure ([ECU System De-](#page-272-0)

System Engineer

«output»

structured system descriptions, e.g. system extract delivered by a primary organization and the

Description System View

**Figure 3.59: Define System View Mapping**

*Description* This task creates the System View Mapping between two System Descriptions (Mapping of different

**Table 3.121: Define System View Mapping**

267 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-266-2"></span><span id="page-266-1"></span>Define System View Mapping

«performs»

[tion](#page-273-2) and the [System Configuration Description](#page-271-2).

[scription](#page-272-0)) of the secondary organization (see [2.5.4,](#page-77-0) [2.5.5\)](#page-79-0).

Custom Transformer Specification

Basic Software Designer

1

<span id="page-267-0"></span>**3.3.1.15 Create Transformer Specification**

1

«performs»

System Engineer

*Task Definition* **Create Transformer Specification**

Performed by [System Engineer](#page-194-0) 1 Performed by [Basic Software Designer](#page-190-0) 0..1

[Specification](#page-285-3)

Produces [Custom Transformer](#page-285-3)

*Relation Type Related Element Mult. Note*

*Brief Description*

Create Transformer Specification

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

<span id="page-267-1"></span>«output»

**Figure 3.60: Create Transformer Specification**

*Description* In this task the specification of a transformer module is created. Since the specification is created as

Basic Software Designer can support the creation of the specification.

1

**Table 3.122: Create Transformer Specification**

268 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

a part of the communication design, the System Engineer has to perform this task. Optionally a

«performs»

0..1

Rapid Prototyping Scenario

1

Rapid Prototyping Engineer

Define Rapid Prototyping

«output»

<span id="page-268-1"></span>System Description Root Element

1

**Figure 3.61: Define Rapid Prototyping Scenario**

1

1..\*

**Table 3.123: Define Rapid Prototyping Scenario**

269 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

<span id="page-268-0"></span>**3.3.1.16 Define Rapid Prototyping Scenario**

Behavior

1..\*

*Task Definition* **Define Rapid Prototyping Scenario**

*Description* Defines the rapid prototyping scenario.

Performed by [Rapid Prototyping Engineer](#page-196-2) 1

Produces [Rapid Prototyping Scenario](#page-285-4) 1

[Internal Behavior](#page-336-1)

Consumes [System Description Root](#page-274-2) [Element](#page-274-2)

Consumes [Software Component](#page-336-1)

*Relation Type Related Element Mult. Note*

*Brief Description*

«input»

Scenario Software Component Internal

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Tasks

Evaluated Variant Set

Postbuild Variant Set

0..\*

«aggregation»

0..\*

«aggregation»

0..1

«aggregation»

0..\*

«aggregation»

System Constant Value

Set

«aggregation»

«aggregation»

0..\*

«aggregation»

0..\*

Predefined Variant

0..1

Communication Layers

Rapid Prototyping Scenario

System Description

System Signal Group System Signal

«aggregation»

0..\*

**Figure 3.62: Structure of generic deliverable System Description**

270 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«aggregation»

System Description Root

1

«aggregation»

Element

<span id="page-269-0"></span>**3.3.2 Work Products**

Mapping of Software Components to Implementations

Mapping of Software Components to ECUs

0..1

0..\*

0..1

0..1

Alias Name Set

Communication Matrix Data Mapping

0..\*

0..\*

«aggregation»

0..\*

«aggregation»

«aggregation»

«aggregation»

«aggregation»

«aggregation»

System Timing

Topology

<span id="page-269-1"></span>**3.3.2.1 System Description**

*Deliverable* **System Description**

*Kind* Delivered

*Brief Description* Partial Extract of a System

Configuration Description".

[System Extract](#page-271-0)

Aggregates [Communication Layers](#page-296-2) 0..1

[Components to](#page-278-1) [Implementations](#page-278-1)

Aggregates [Rapid Prototyping Scenario](#page-285-4) 0..1 Aggregates [Topology](#page-279-2) 0..1 Aggregates [Alias Name Set](#page-182-4) 0..\* Aggregates [Communication Matrix](#page-297-2) 0..\* Aggregates [Data Mapping](#page-277-3) 0..\* Aggregates [Evaluated Variant Set](#page-183-2) 0..\* Aggregates [Postbuild Variant Set](#page-186-3) 0..\* Aggregates [Predefined Variant](#page-187-2) 0..\* Aggregates [System Constant Value Set](#page-189-2) 0..\* Aggregates [System Signal](#page-281-2) 0..\* Aggregates [System Signal Group](#page-281-3) 0..\* Aggregates [System Timing](#page-283-3) 0..\* In/out [Select Design Time Variant](#page-265-1) 1

Aggregates [System Description Root](#page-274-2) [Element](#page-274-2)

Aggregates [Mapping of Software](#page-277-2)

Aggregates [Mapping of Software](#page-278-1)

Consumed by [Define System View](#page-266-1)

Consumed by [Define System Safety](#page-85-4)

[Mapping](#page-266-1)

[Information](#page-85-4)

Consumed by [Define System Variants](#page-261-1) 0..\*

*Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Description* Generic deliverable for defining a System. It is used in different roles within the methodology.

Extended By [Abstract System Description,](#page-273-2) [System Configuration Description,](#page-271-2) [System Constraint Description,](#page-271-1)

1

0..1

0..1

2

1

**Table 3.124: System Description**

271 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

system extract or ECU scope, depending of the role of

the System Description.

Consumed by [Define Alias Names](#page-174-1) 0..1 Needed for definition of alias names with system,

<span id="page-270-0"></span>In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps, e.g. when defining a subsystem from a complete system or later for the single ECUs. If such variation points are present, the System Description may optionally include PredefinedVariants in order to predefine variants for later selection and an Evaluated Variant Set. Please note that this generic deliverable does not correspond to the system description with the system category "SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]). The system description with the category "SYSTEM\_DESCRIPTION" is represented by the deliverable "System

This deliverable is equivalent to a description of a system with any category. In the System Template

Specification "system description" is the most frequently used term for this kind of artifact.

*Deliverable* **System Constraint Description**

*Brief Description*

*Brief Description*

*Kind* Delivered

Extends [System Description](#page-270-0)

*Deliverable* **System Extract**

*Kind* Delivered

Extended By [ECU System Description](#page-272-0)

*Brief Description*

*Kind* Delivered

Extends [System Description](#page-270-0)

Consumed by [Develop an Abstract](#page-48-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

CONSTRAINTS" (see [TPS\_SYST\_01003]).

*Relation Type Related Element Mult. Note*

[System Description](#page-48-1)

Aggregates [Overall VFB System](#page-235-2) 0..1 Aggregates [System Flat Map](#page-282-1) 0..1 Consumed by [Develop System](#page-69-0) 0..1

*Deliverable* **System Configuration Description**

Configuration.

Aggregates [Overall VFB System](#page-235-2) 1 Aggregates [System Flat Map](#page-282-1) 0..1 Produced by [Develop System](#page-69-0) 1..\* Consumed by [Generate System Extract](#page-77-7) 1 Consumed by [Generate ECU Extract](#page-81-2) 0..1

*Relation Type Related Element Mult. Note*

*Description* Contains the artifacts that describe System Constraints. It serves as an input for setting up the

<span id="page-271-1"></span>complete Abstract System Description and/or System Configuration Description.

**Table 3.125: System Constraint Description**

*Description* Contains the artifacts that describe a complete AUTOSAR System. It is the basis for extracting

<span id="page-271-0"></span>**Table 3.126: System Configuration Description**

*Description* Contains the artifacts that describe a subsystem specific view on the complete System Description.

5

272 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

designing subsystems, e.g. by adding further ECUs within the given constraints.

Initially, the System Extract is not fully decomposed and still contains compositions. It is the basis for

This deliverable corresponds to the system description with the system category "SYSTEM\_

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

EXTRACT" (see [TPS\_SYST\_01003]).

Note that System Extracts may be refined by details which are not present in the System

This deliverable corresponds to the system description with the system category "SYSTEM\_

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

descriptions for sub-systems or ECUs.

DESCRIPTION" (see [TPS\_SYST\_01003]).

This deliverable corresponds to the system description with the system category "SYSTEM\_

0..1 In the context of the "Develop an Abstract System

<span id="page-271-2"></span>"System Constraint Description".

Description" activity, the constraints for the abstract or functional view on the system can be provided by the

4

1

<span id="page-272-0"></span>**Table 3.127: System Extract**

*Description* This System Description is used to describe the closed view on one EcuInstance (note that an

ECUInstance represents a single instantiation of a Classic Platform stack that may run directly on

This deliverable corresponds to the system description with the system category "ECU\_SYSTEM\_

generate ECU Extract(s).

corresponding sub-system with elements needed to

0..1 Input in case ECU Extract is not available (atomic software components not available)

It can be derived from a System Extract or it can be designed independently and mapped to a System Extract. The ECU System Description is not fully decomposed and still may contain

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

the physical ECU, or under a hypervisor).

It is refined during the activity Design Sub-System.

Produced by [Design Sub-System](#page-80-3) 1 System Extract refined during design of the

1..\*

Consumed by [Design Sub-System](#page-80-3) 1 System Extract as generated from the outer system.

**Table 3.128: ECU System Description**

273 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

DESCRIPTION" (see [TPS\_SYST\_01003]).

*Deliverable* **System Extract** Extends [System Description](#page-270-0)

Consumed by [Create ECU System](#page-78-5)

*Deliverable* **ECU System Description**

Extends [System Extract](#page-271-0)

Produced by [Create ECU System](#page-78-5)

Consumed by [Configure Mode](#page-391-1)

[Description](#page-78-5)

[Management](#page-391-1)

Consumed by [Generate ECU Extract](#page-81-2) 0..1

*Brief Description*

*Kind*

*Relation Type Related Element Mult. Note*

Aggregates [VFB System Extract](#page-235-3) 1 Aggregates [System Flat Map](#page-282-1) 0..1 Produced by [Develop System](#page-69-0) 0..\* Produced by [Generate System Extract](#page-77-7) 0..\*

[Description](#page-78-5)

Consumed by [Develop Sub-System](#page-70-0) 1 Consumed by [Generate ECU Extract](#page-81-2) 0..1

compositions.

*Relation Type Related Element Mult. Note*

the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a

0..\* The abstract System Description is an optional input for the activity "Develop a VFB System Description". The VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those two views can be

<span id="page-273-0"></span>**3.3.2.2 Abstract System Description**

*Deliverable* **Abstract System Description**

*Kind* Delivered

Extends [System Description](#page-270-0)

Produced by [Develop an Abstract](#page-48-1)

Consumed by [Develop a VFB System](#page-53-0)

<span id="page-273-1"></span>**3.3.2.3 Complete ECU Description**

*Brief Description* Provides an abstract or functional view on the system

*Relation Type Related Element Mult. Note*

[System Description](#page-48-1)

Aggregates [Overall VFB System](#page-235-2) 1

[Description](#page-53-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

<span id="page-273-2"></span>or functional view on the system to be developed.

SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]).

*Description* The Abstract System Description extends the general System Description and provides an abstract

1..\*

Consumed by [Develop System](#page-69-0) 0..\* The abstract System Description is an optional input for

**Table 3.129: Abstract System Description**

Complete ECU Description

VFB Sensor Actuator Component

**Figure 3.63: Complete ECU Description**

274 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\* «aggregation»

1

«aggregation»

ECU Resources Description

This deliverable corresponds to the system description with the system category "ABSTRACT\_

System Description.

established.

*Deliverable* **Complete ECU Description**

*Kind* Delivered

Aggregates [VFB Sensor Actuator](#page-245-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products *Brief Description* An ECU Description includes the resources it has available along with its corresponding

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

• Topology : description of the Topology of the System.

*Description* The System description defines the following major elements:

System in a hierarchical structure.

on which elements are aggregated.

System 1

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 1

[Composition](#page-255-2)

Consumed by [Define System Variants](#page-261-1) 1

[Composition](#page-304-0)

*Description* An ECU Description includes the resources it has available along with its corresponding

0..\*

<span id="page-274-2"></span>**Table 3.130: Complete ECU Description**

• Software : description of the root software composition containing all software components in the

1 find the top level composition

• Communication : description of all Communication elements used in the System. • Mapping and Mapping Constraints : description of all mapping aspects (mapping of SW components to ECUs, mapping of data elements to signals, and mapping constraints). The root element can be the basis for a System extract as well as for the whole System depending

1

Produced by [Set System Root](#page-254-2) 1 Set up the root element, and the links to other artifacts

1

1

**Table 3.131: System Description Root Element**

275 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-274-1"></span>ECU-specific software components.

ECU-specific software components.

*Relation Type Related Element Mult. Note*

Aggregates [ECU Resources Description](#page-280-1) 1

[Component](#page-245-2)

Consumed by [Select Design Time Variant](#page-265-1) 1 Consumed by [Define System Variants](#page-261-1) 1..\*

<span id="page-274-0"></span>**3.3.2.4 System Description Root Element**

*Artifact* **System Description Root Element**

*Brief Description* A System Description root element.

*Kind* AUTOSAR XML

Produced by [Assign Top Level](#page-255-2)

Consumed by [Flatten Software](#page-304-0)

Use meta model element

Consumed by [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

Consumed by [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

<span id="page-275-0"></span>**3.3.2.5 System Mapping Overview**

explained in the following sub-chapters.

There are various artifacts which correspond to the mappings collected under the metamodel element SystemMapping. Figure [3.64](#page-276-0) shows an overview. The details will be

276 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

SystemTemplate::SystemMapping

+mapping 0..\* «atpVariation,atpSplitable»

> Signal Path Constraints

**Figure 3.64: Overview on the various artifacts for System Mapping**

277 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«AtpUseMetaModelElement»

ARElement ViewMapSet:: ViewMapSet

ARElement AtpStructureElement UploadableDesignElement SystemTemplate::System

DataMapping::DataMapping

+dataMapping \*

SWmapping:: MappingConstraint

«atpVariation,atpSplitable»

+mappingConstraint \*

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

+viewMap 0..\*

«AtpUseMetaModelElement»

Identifiable

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

SWmapping:: SwcToEcuMapping

+swMapping 0..\*

+swcToApplicationPartitionMapping 0..\*

Identifiable

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

SWmapping:: SwcToApplicationPartitionMapping

+applicationPartitionToEcuPartitionMapping 0..\*

SWmapping:: ApplicationPartitionToEcuPartitionMapping

Identifiable ViewMapSet::ViewMap

SWmapping:: SwcToImplMapping

+swImplMapping \*

Data Mapping

System View Mapping

<span id="page-276-0"></span>«AtpUseMetaModelElement»

VFB Software Component Mapping Constraints

> Mapping of Software Components to Implementations

> > Mapping of Software Components to ECUs

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

AUTOSAR CP R23-11

Identifiable

SignalPaths:: SignalPathConstraint

+signalPathConstraint \*

Identifiable

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

Identifiable

<span id="page-277-0"></span>**3.3.2.6 Data Mapping**

*Brief Description*

Use meta model element

Use meta model element

*Artifact* **Data Mapping**

*Kind* AUTOSAR XML

Consumed by [Flatten Software](#page-304-0)

*Kind* AUTOSAR XML

Produced by [Deploy Software](#page-257-1)

Consumed by [Define Signal Path](#page-260-1)

Consumed by [Derive Communication](#page-259-1) [Needs](#page-259-1)

Consumed by [Extract the ECU](#page-305-1)

Produced by [Derive Communication](#page-259-1) [Needs](#page-259-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

<span id="page-277-3"></span>1..\*

1..\*

<span id="page-277-2"></span>**Table 3.132: Data Mapping**

*Brief Description* Describes the mapping of Software Components to the ECUs that are defined in the VFB context. *Description* The VFB shows all software components independently of their deployment on individual ECUs.

1

1

1

1

5

278 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

This work product defines for each software component the corresponding ECU on which the

This artifact may contain a mapping of software components to application partitions by a SwcTo ApplicationPartitionMapping. With an ApplicationPartitionToEcuPartitionMapping the application partitions are assigned to ECU partitions. This can substitute the direct mapping of software

SystemMapping 1 The splitable element SystemMapping is the root for this artifact.

Consumed by [Set System Root](#page-254-2) 1..\* Only the reference to the artifact is needed

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

software component will be deployed and executed.

components to ECUs via SwcToEcuMapping.ecuInstance.

*Description* Mapping of data prototypes from the VFB description to System signals.

*Relation Type Related Element Mult. Note*

DataMapping 1

<span id="page-277-1"></span>**3.3.2.7 Mapping of Software Components to ECUs**

*Artifact* **Mapping of Software Components to ECUs**

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..1

[Component](#page-257-1)

Consumed by [Define Signal PDUs](#page-288-1) 1

[Constraints](#page-260-1)

Consumed by [Define System Timing](#page-263-1) 1 Consumed by [Define System Variants](#page-261-1) 1

[Communication](#page-305-1)

Aggregated by [System Description](#page-270-0) 0..\*

Consumed by [Define Signal PDUs](#page-288-1) 1

[Composition](#page-304-0)

4

1

1

1

**Table 3.133: Mapping of Software Components to ECUs**

*Description* Specifies the selection of software implementations for the atomic component prototypes. Because

<span id="page-278-1"></span>1

**Table 3.134: Mapping of Software Components to Implementations**

279 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

component prototypes can be located on different ECUs, it is possible to have different Implementations of two prototypes of the same AtomicComponentType in the system.

SystemMapping 1 The splitable element SystemMapping is the root for this artifact..

SystemMapping 1 The splitable element SystemMapping is the root for this artifact.

Consumed by [Set System Root](#page-254-2) 1 Only the reference to the artifact is needed

*Artifact* **Mapping of Software Components to ECUs**

ApplicationPartitionToEcu PartitionMapping

SwcToApplicationPartition

SwcToEcuMapping 1

<span id="page-278-0"></span>**3.3.2.8 Mapping of Software Components to Implementations**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Artifact* **Mapping of Software Components to Implementations**

*Relation Type Related Element Mult. Note*

SwcToImplMapping 1

Aggregated by [System Description](#page-270-0) 0..1

[Implementation](#page-264-1)

Consumed by [Define System Variants](#page-261-1) 1 Consumed by [Define System Timing](#page-263-1) 0..1

Produced by [Select Software Component](#page-264-1)

[Composition](#page-304-0)

Mapping

Consumed by [Flatten Software](#page-304-0)

Use meta model element

Use meta model element

Use meta model element

Use meta model element

*Brief Description*

Use meta model element

Use meta model element

*Kind* AUTOSAR XML

<span id="page-279-0"></span>**3.3.2.9 Signal Path Constraints**

*Artifact* **Signal Path Constraints**

*Kind* AUTOSAR XML

Produced by [Define Signal Path](#page-260-1)

Use meta model element

Use meta model element

<span id="page-279-1"></span>**3.3.2.10 Topology**

*Artifact* **Topology**

*Kind* AUTOSAR XML

Consumed by [Define Communication](#page-286-2) [Matrix](#page-286-2)

Consumed by [Define Network](#page-291-1)

topology.

them can be chosen.

*Relation Type Related Element Mult. Note*

SignalPathConstraint 1

[Constraints](#page-260-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

topology, e.g. in case of safety critical transmission.

should be transmitted redundantly over two different paths.

Consumed by [Set System Root](#page-254-2) 1 Only the reference to the artifact is needed

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Brief Description* The system topology, which may be reused in different systems.

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..1 Produced by [Define System Topology](#page-256-2) 1 In/out [Extend Topology](#page-263-2) 1

[Management](#page-291-1)

1

**Table 3.135: Signal Path Constraints**

*Description* Describes the topology of the system : A topology is formed by a number of EcuInstances that are

1

1

5

280 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-279-2"></span>interconnected to each other in order to form ensembles of ECUs and CommunicationClusters.

*Description* One of the tasks of the System Generator is actually to calculate automatically the communication

<span id="page-279-3"></span>(signals) between the RTEs and define the needed frames for that communication. These definitions of the frames include implicitly the definition of the paths the AUTOSAR-Signals are transmitted through the system. Thereby the System Generator often has the choice between alternative ways through the system. There exist four different constraints for signals regarding the signal path: • The CommonSignalPath describes that two signals must take the same way (Signal Path) in the

• 'The ForbiddenSignalPath describes the way (Signal Path) that a signal must not take in the

• The PermissibleSignalPath describes the way (Signal Path) a signal can take in the topology. If more than one PermissibleSignalPath is defined for the same signal/operation attributes, any of

• The SeparateSignalPath describes that two or more signals must not take the same way (Signal Path) in the topology e.g. in case of redundant transmission. It is also possible that the same signal is aggregated two times by the SeparateSignalPath element to indicate that this signal

SystemMapping 1 The splitable element SystemMapping is the root for this artifact.

*Brief Description* Constraints on the Path that should be used or not by Signals

4

1

1

<span id="page-280-1"></span>**Table 3.136: Topology**

Consumed by [Set System Root](#page-254-2) 1 Only the reference to the artifact is needed

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

represented as a set of HwDescriptionEntity -s

Produced by [Define ECU Description](#page-256-1) 1..\* Decription of the ECU

*Description* Definition of the resources available on an ECU. It mainly contains a description of hardware

0..1

0..1

0..\*

5

281 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Generate ECU Executable](#page-413-1) 0..1 may be used to set up build environment

Consumed by [Implement a BSW Module](#page-354-1) 0..1 Meth.bindingTime = SystemDesignTime

elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

Meth.bindingTime = CompileTime

*Artifact* **Topology**

Consumed by [Define Signal Path](#page-260-1)

Consumed by [Deploy Software](#page-257-1)

Use meta model element

Use meta model element

Consumed by [Define Signal PDUs](#page-288-1) 1

[Constraints](#page-260-1)

Consumed by [Define System Timing](#page-263-1) 1 Consumed by [Define System Variants](#page-261-1) 1 Consumed by [Define TP](#page-290-1) 1

[Component](#page-257-1)

Consumed by [Extract ECU Topology](#page-301-3) 1

Consumed by [Define Secured PDUs](#page-289-1) 0..1

<span id="page-280-0"></span>**3.3.2.11 Ecu Resources Description**

*Artifact* **ECU Resources Description**

*Kind* AUTOSAR XML

*Brief Description* Definition of the resources available on an ECU.

*Relation Type Related Element Mult. Note*

Aggregated by [Complete ECU Description](#page-274-1) 1

Consumed by [Define System Topology](#page-256-2) 1..\* Consumed by [Define BSW Interfaces](#page-349-1) 0..1

[Component](#page-220-1)

Consumed by [Extend Topology](#page-263-2) 0..1

[Resources](#page-330-1)

Consumed by [Measure Resources](#page-417-1) 0..1

[Component](#page-221-1)

Consumed by [Define ECU Abstraction](#page-220-1)

Consumed by [Measure Component](#page-330-1)

Consumed by [Define Complex Driver](#page-221-1)

CommunicationCluster 1

[EcuInstance](#page-448-0) 1

4

0..\*

**Table 3.137: ECU Resources Description**

*Description* The system signals allow to represent this communication view in a flattened structure, with (at least)

1..\*

0..\*

**Table 3.138: System Signal**

*Brief Description* A signal group refers to a set of signals that must always be kept together. A signal group is used to guarantee the atomic transfer of AUTOSAR composite data types.

<span id="page-281-3"></span>5

282 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

<span id="page-281-2"></span>one system signal defined for each data element sent or received by a SW component instance. If data has to be sent over gateways, there is still only one system signal representing this data. The representation of the data on the individual communication systems is done by the cluster signals.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Artifact* **ECU Resources Description** Consumed by [Define VFB Sensor or](#page-218-2)

Use meta model element

*Brief Description*

Use meta model element

<span id="page-281-0"></span>**3.3.2.12 System Signal**

*Artifact* **System Signal**

*Kind* AUTOSAR XML

Consumed by [Extract the ECU](#page-305-1)

<span id="page-281-1"></span>**3.3.2.13 System Signal Group**

*Artifact* **System Signal Group**

Produced by [Derive Communication](#page-259-1) [Needs](#page-259-1)

[Actuator Component](#page-218-2)

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..\*

Consumed by [Define Signal PDUs](#page-288-1) 1 Consumed by [Define System Variants](#page-261-1) 1 Consumed by [Define RTE Fan-out](#page-293-1) 1..\*

[Communication](#page-305-1)

SystemSignal 1

HwElement 1

4

*Description* The System Signal Group is representing a set of Signals that must be kept together. A signal group is to guarantee the transfer of AUTOSAR composite data types for sender receiver

and System Signal , also those which are introduced only to support the protocol.

0..\*

0..\*

**Table 3.139: System Signal Group**

*Brief Description* Mapping of instance names to nested model elements. Use cases: Resolve name conflicts when

*Description* The flat map is a list of elements, each element represents exactly one node (e.g. a component

0..1

0..1

5

283 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-282-1"></span>flattening VFB software compositions; provide unique names and unique model references for

instance or data element) of the instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique name to it. The name will be unique in the scope to which this Flat Map belongs (which could

Use case: The System Flat Map is defined in the context of a System or System Extract. It serves as a basis for generating an ECU Flat Map (or a Flat Map of a "child" System Extract). In the ECU Flat Map, the names will be used as display names for MCD tools or as names for component prototypes in a flattened software composition. For further information refer to the description of

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

communication.The RTE is required to treat AUTOSAR signals transmitted using sender-receiver communication atomically. To achieve this, the "signal group" mechanisms shall be utilized.It is not possible to map a Variable Data Prototype with a composite datatype directly to a System Signal . The complex data type must be decomposed into single signals. As this set of single signals has to be treated as atomic, it is placed in a "signal group". It is also used in client server communication when the RTE maps a response to a corresponding operation request. The arguments, application errors, client identifier and sequence counter of an operation are mapped to System Signal of two dedicated SystemSignalGroup elements;one for the request and one for the response. The RTE Client Server Protocol is used to provide a specific semantics to each of these SystemSignalGroups

*Artifact* **System Signal Group**

*Kind* AUTOSAR XML

Consumed by [Extract the ECU](#page-305-1)

<span id="page-282-0"></span>**3.3.2.14 System Flat Map**

*Artifact* **System Flat Map**

*Kind* AUTOSAR XML

Aggregated by [System Configuration](#page-271-2)

Aggregated by [System Constraint](#page-271-1)

Use meta model element

Produced by [Derive Communication](#page-259-1) [Needs](#page-259-1)

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..\*

Consumed by [Define System Variants](#page-261-1) 1

[Communication](#page-305-1)

SystemSignalGroup 1

measurement and calibration data.

artifact ECU Flat Map.

*Relation Type Related Element Mult. Note*

[Description](#page-271-2)

[Description](#page-271-1)

Aggregated by [System Extract](#page-271-0) 0..1

be a whole System or a System Extract).

0..1 Optional input in order to refer to unique names defined

0..1 Take over definitions of unique names from system level

in system context.

to ECU level.

<span id="page-283-3"></span>software components to ECUs and their implementation into account. This means that the resulting Communication Matrix (and its implication to the communication stack) can also be referenced by

4

1

**Table 3.140: System Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Description* TimingDescription and TimingConstraints defined for a concrete system taking the mapping of

the timing specification to refine remote communication timing behavior.

0..1

<span id="page-283-2"></span>**Table 3.141: System Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products *Brief Description* The System View Mapping provide an mapping between different views on the system.

*Description* This artifact contains a set of system view mappings and provides an mapping between different

5

284 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

views on the system, e.g. different overall VFB systems (e.g. abstract system description with system configuration description), or the overall VFB system with the VFB System Extract

*Artifact* **System Flat Map**

In/out [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

Consumed by [Add Documentation to the](#page-320-1)

Consumed by [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

<span id="page-283-0"></span>**3.3.2.15 System Timing**

*Artifact* **System Timing**

*Kind* AUTOSAR XML

Consumed by [Deploy Software](#page-257-1)

<span id="page-283-1"></span>**3.3.2.16 System View Mapping**

*Artifact* **System View Mapping**

*Kind* AUTOSAR XML

description.

*Relation Type Related Element Mult. Note*

Use meta model element

Use meta model element

[Software Component](#page-320-1)

[FlatMap](#page-451-1) 1

*Brief Description* Concrete system's TimingDescription and TimingConstraints

SystemTiming 1

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..\* Produced by [Define System Timing](#page-263-1) 1 Consumed by [Define System Variants](#page-261-1) 1 Consumed by [Extract ECU System Timing](#page-306-1) 1

[Component](#page-257-1)

mapping to the abstract or functional view of the system.

mapping to the abstract or functional view of the system.

4

Aggregated by [Overall VFB System](#page-235-2) 0..1 The Overall VFB System aggregates a potential

Aggregated by [VFB System Extract](#page-235-3) 0..1 The VFB System Extract aggregates a potential

1

**Table 3.142: System View Mapping**

Transformer Design Bundle

«aggregation» «aggregation»

**Figure 3.65: Structure of deliverable Transformer Design Bundle**

*Description* This deliverable contains a specification of the transformer technology to be implemented by the

1

0..1

**Table 3.143: Transformer Design Bundle**

285 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSWM developer. Furthermore it contains the Vendor specific parameter definition for the

Custom Transformer Specification

*Artifact* **System View Mapping**

Produced by [Define System View](#page-266-1)

Use meta model element

[Mapping](#page-266-1)

<span id="page-284-0"></span>**3.3.2.17 Transformer Design Bundle**

*Deliverable* **Transformer Design Bundle**

corresponding transformer.

*Relation Type Related Element Mult. Note*

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

[Specification](#page-285-3)

Produced by [Design Custom Transformer](#page-84-4) 1 Produced by [Develop System](#page-69-0) 0..\* Consumed by [Develop Basic Software](#page-86-2) 0..\*

*Brief Description*

*Kind* Delivered

Aggregates [Custom Transformer](#page-285-3)

Aggregates [BSW Module Vendor-](#page-370-2)

ViewMapSet 1

<span id="page-284-1"></span>BSW Module Vendor-Specific Configuration Parameter Definition

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

0..1

<span id="page-285-0"></span>**3.3.2.18 Custom Transformer Specification**

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

[Prototyping Scenario](#page-308-1)

RapidPrototypingScenario 1

<span id="page-285-2"></span>**3.3.3 Communication Matrix and Communication Layers**

and the communication layers as part of a system description.

Aggregated by [System Description](#page-270-0) 0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

*Brief Description* Description of the (required) bypass points and the hooks in the system.

bypass points and the rapid prototyping algorithm.

*Description* This artifact represents the functional specification of the Transformer to be implemented. The AUTOSAR methodology does not prescribe the format of this artifact.

<span id="page-285-3"></span>1

**Table 3.144: Custom Transformer Specification**

*Description* Description of the (required) bypass points and the in the system and the corresponding hooks. This

1

1

**Table 3.145: Rapid Prototyping Scenario**

This section contains the tasks and work products to set up the communication matrix

286 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-285-4"></span>artifact contains the RptContainers with bypass points referencing things like parameterAccess (dataWriteAccess, dataReadAccess, dataSendPoint, dataReceivePointByValue, dataReceivePoint ByArgument, writtenLocalVariable, readLocalVariable, etc.) The hooks describe the link between the

*Artifact* **Custom Transformer Specification**

Aggregated by [Transformer Design Bundle](#page-284-1) 1

[Specification](#page-267-1)

<span id="page-285-1"></span>**3.3.2.19 Rapid Prototyping Scenario**

*Artifact* **Rapid Prototyping Scenario**

*Kind* AUTOSAR XML

Produced by [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

Consumed by [Extract ECU Rapid](#page-308-1)

Use meta model element

*Brief Description*

*Kind* Custom

Produced by [Create Transformer](#page-267-1)

<span id="page-286-0"></span>**3.3.3.1 Tasks**

<span id="page-286-1"></span>**3.3.3.1.1 Define Communication Matrix**

«input»

*Task Definition* **Define Communication Matrix**

ports.

Performed by [System Engineer](#page-194-0) 1 Consumes [Topology](#page-279-2) 1 Produces [Communication Matrix](#page-297-2) 1

*Description* Define or extend Communication Matrix.

*Relation Type Related Element Mult. Note*

System Engineer

1

«output» 1 1

<span id="page-286-2"></span>«SPEM\_Ta... Define Communication Matrix

«performs»

Topology Communication Matrix

**Figure 3.66: Define Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks *Brief Description* The communication matrix contents are created or extended by adding communication definitions.

extension of the communication matrix when refining a sub-system.

**Table 3.146: Define Communication Matrix**

287 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Define the triggering of the Physical Channels and the mapping to the communication connector

In case of extension the original communication matrix contents (which were delivered as part of a system extract) are extended by adding communication definitions. The main use case is the

Data Link Layer

«output» 1

<span id="page-287-0"></span>**3.3.3.1.2 Define Frames**

Network Layer

Interaction Layer

*Task Definition* **Define Frames**

*Brief Description* Define Data Link Layer

0..1

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [Interaction Layer](#page-298-1) 0..1 Consumes [Network Layer](#page-299-2) 0..1 Produces [Data Link Layer](#page-297-3) 1

0..1

«input»

«input»

System Engineer

«performs»

<span id="page-287-1"></span>**Figure 3.67: Define Frames**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the Frame and assign it to a physical channel of a communication cluster. Determine the

the identification of a frame on the physical channel, on which it is sent.

**Table 3.147: Define Frames**

288 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

number, the type, the length and the timing of Frames that are sent or received by the ECUs. Describe the mapping of Pdus (I-Pdus, N-Pdus or NmPdus) into the frame. Define the triggering and

«SPEM\_Ta... Define Frames

1

Interaction Layer

<span id="page-288-0"></span>**3.3.3.1.3 Define Signal PDUs**

Mapping of Software Components to ECUs

Data Mapping

1

System Signal

1

1

1

*Brief Description* Define the I-PDU and their ISignals

Performed by [System Engineer](#page-194-0) 1 Consumes [Data Mapping](#page-277-3) 1

Consumes [System Signal](#page-281-2) 1 Consumes [Topology](#page-279-2) 1

into the Signal Pdu.. *Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

Produces [Interaction Layer](#page-298-1) 1 ISignals

Topology

*Task Definition* **Define Signal PDUs**

Consumes [Mapping of Software](#page-277-2)

System Engineer

1

«performs»

<span id="page-288-1"></span>**Figure 3.68: Define Signal PDUs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the Signal Pdu that is handled by AUTOSAR COM and assign it to a physical channel of a

1

**Table 3.148: Define Signal PDUs**

289 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

communication cluster. Determine the length and the timing and describe the mapping of Signals

«input»

«input»

«input»

«input»

«SPEM\_Ta... Define Signal PDUs

«output»

System Engineer

«output»

secured communication can be established for IPDUs from the Interaction Layer. In addition to the SecuredPDUs corresponding SecureCommunicationProperties are specified that describe how the

+I-PDUs

1

+Secured PDUs

manipulation and replay attacks.

Authentication Information.

an Authentic IPdu supplemented by additional

«input» 1

Topology Interaction Layer Define Secured PDUs

<span id="page-289-1"></span>**Figure 3.69: Define Secured PDUs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* If a secured communication of a PDU over network is required, SecuredIPDUs are defined. A

Consumes [Interaction Layer](#page-298-1) 1 I-PDUs: Authentic IPdu that will be secured against

Produces [Interaction Layer](#page-298-1) 1 Secured PDUs: Secured IPdu that contains payload of

**Table 3.149: Define Secured PDUs**

290 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

PDU is secured (e.g. authentication algorithm).

1

«performs»

<span id="page-289-0"></span>**3.3.3.1.4 Define Secured PDUs**

*Task Definition* **Define Secured PDUs**

*Brief Description* Define Secured PDUs

0..1 «input»

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1

Consumes [Topology](#page-279-2) 0..1

Network Layer

1

Diagnostics Interaction

Layer

0..1

«output»

«output»

System Engineer

1

«SPEM\_Ta... Define TP

<span id="page-290-1"></span>**Figure 3.70: Define TP**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the N-PDU - Network Layer Protocol Data Unit (assembled and disassembled in a Transport

0..1

**Table 3.150: Define TP**

291 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

done through several N-PDUs by the Transport Protocol module.

Protocol module). If an I-PDU does not fit into one frame, a segmentation is needed and will be

If large COM PDUs are transported by TP, the Interaction Layer should be the Input to the Define TP task. If Diagnostic is used then the Diagnostics Interaction Layer should be an output of Task Define

«performs»

<span id="page-290-0"></span>**3.3.3.1.5 Define TP**

Topology

*Task Definition* **Define TP**

TP.

Produces [Diagnostics Interaction](#page-299-3) [Layer](#page-299-3)

Performed by [System Engineer](#page-194-0) 1 Consumes [Topology](#page-279-2) 1 Consumes [Interaction Layer](#page-298-1) 0..1 Produces [Network Layer](#page-299-2) 1

Interaction Layer

0..1

1 «input»

*Brief Description* Define the Network management and the N-PDUs

*Relation Type Related Element Mult. Note*

«input»

Network Layer

<span id="page-291-0"></span>**3.3.3.1.6 Define Network Management**

Interaction Layer

1

*Task Definition* **Define Network Management**

«input»

*Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [Topology](#page-279-2) 1 Consumes [Interaction Layer](#page-298-1) 0..1 Produces [Network Layer](#page-299-2) 1

0..1

Topology

*Brief Description*

System Engineer

«input»

<span id="page-291-1"></span>Define Network Management

**Figure 3.71: Define Network Management**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the Network Management that is responsible for the communication cluster wide coordinated

Pdus and configure the Nm Coordinator, the Nm Clusters and Nm Nodes.

**Table 3.151: Define Network Management**

292 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

switching of ECUs between operational modes (Network Mode, Bus-sleep Mode). Describe the Nm

«performs»

«output»

Interaction Layer

<span id="page-292-0"></span>**3.3.3.1.7 Define PDU Gateway**

*Task Definition* **Define PDU Gateway**

*Brief Description* Define the gateway for IPDUs

gateway mappings. *Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 In/out [Interaction Layer](#page-298-1) 1

<span id="page-292-1"></span>**3.3.3.1.8 Define Signal Gateway**

System Engineer

1

«inoutput» 1

<span id="page-292-2"></span>**Figure 3.72: Define PDU Gateway**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the gateways that are transferring the I-Pdus from one channel to the other in pairs. Each

**Table 3.152: Define PDU Gateway**

System Engineer

1 «inoutput» 1

**Figure 3.73: Define Signal Gateway**

293 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Define Signal Gateway

«performs»

pair consists of a source and a target referencing to a IPduTriggering. In the case that a Pdu is being gatewayed to more than one channel of the same communication cluster, all of this gateway relationships shall be specified. Therefore, all affected IpduTriggerings must be described as

Interaction Layer

«SPEM\_Ta... Define PDU Gateway

«performs»

1

*Task Definition* **Define Signal Gateway**

<span id="page-293-0"></span>**3.3.3.1.9 Define RTE Fan-out**

System Signal

*Task Definition* **Define RTE Fan-out**

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* Define the Signal Gateway to describe the routing of signals and signal groups from one Physical

**Table 3.153: Define Signal Gateway**

«SPEM\_Ta... Define RTE Fanout

<span id="page-293-1"></span>**Figure 3.74: Define RTE Fan-out**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* The RTE supports a "signal fan-out" where the same signal (System Signal) is sent in different

**Table 3.154: Define RTE Fan-out**

294 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Brief Description* Define RTE fan-out which are the relation between ISignals and System Signal

Produces [Interaction Layer](#page-298-1) 1 Link of ISignals to System Signals

1..\* 1

«performs»

1

System Engineer

«output»

IPdus to multiple receivers. The Pdu Router supports the "PDU fan-out" where the same IPdu is

Interaction Layer

<span id="page-293-2"></span>Channel to another Physical Channel.

*Relation Type Related Element Mult. Note*

«input»

sent to multiple destinations. *Relation Type Related Element Mult. Note*

Performed by [System Engineer](#page-194-0) 1 Consumes [System Signal](#page-281-2) 1..\*

Performed by [System Engineer](#page-194-0) 1 In/out [Interaction Layer](#page-298-1) 1

<span id="page-294-0"></span>**3.3.3.1.10 Define Transformation Technology**

+ISignals 1

*Task Definition* **Define Transformation Technology**

*Brief Description* Define the transformer for serialization.

Performed by [System Engineer](#page-194-0) 1

*Relation Type Related Element Mult. Note*

<span id="page-294-1"></span>**3.3.3.1.11 Define E2E Transformer Technology**

*Task Definition* **Define E2E Transformer Technology**

*Brief Description* Define the E2E transformer technology.

Performed by [System Engineer](#page-194-0) 1

*Description* This task defines the E2E transformer technology. *Relation Type Related Element Mult. Note*

Consumes [Interaction Layer](#page-298-1) 1 ISignals:

Produces [E2E Transformer](#page-300-3) 1 E2ETransformerTechnology:

See Figure [2.64](#page-136-4) [Task Define E2E Transformer Technology](#page-136-4)

Consumes [Interaction Layer](#page-298-1) 1 ISignals:

<span id="page-294-3"></span>Define Transformation Technology

«input» «output»

Produces [Serializer Transformer](#page-300-2) 1 SerializerTransformerTechnology:

1

Interaction Layer Serializer Transformer

**Figure 3.75: Define Transformation Technology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* This task defines the transformer for serialization. In general, there are two possibilities: serialization

<span id="page-294-2"></span>**Table 3.155: Define Transformation Technology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

**Table 3.156: Define E2E Transformer Technology**

295 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

based on network representation and serialization based on Implementation data types.

+SerializerTransformerTechnology

1

System Engineer

«performs»

Define Transformation Chain

«output»

1

System Engineer

+TransformationChain

E2E Transformer Interaction Layer

<span id="page-295-1"></span>**Figure 3.76: Define Transformation Chain**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Tasks

*Description* In this task the several Transformers are concatenated to a Transformer chain producing a set of

**Table 3.157: Define Transformation Chain**

296 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

<span id="page-295-0"></span>**3.3.3.1.12 Define Transformation Chain**

Serializer Transformer

1

Custom Transformer

*Task Definition* **Define Transformation Chain**

Performed by [System Engineer](#page-194-0) 1 Consumes [Serializer Transformer](#page-300-2) 1 Consumes [Custom Transformer](#page-379-4) 0..1 Consumes [E2E Transformer](#page-300-3) 0..1

0..1

0..1 «input»

«input»

*Brief Description* Concatenate several transformers to a transformer chain.

Produces [Interaction Layer](#page-298-1) 1 TransformationChain:

DataTransformationSets. *Relation Type Related Element Mult. Note*

«input»

Diagnostics Interaction Layer

> CoreCommunication::DcmIPdu + diagPduType: DiagPduType [0..1]

«AtpUseMetaModelElement»

<span id="page-296-0"></span>**3.3.3.2 Work Products**

<span id="page-296-1"></span>**3.3.3.2.1 Communication Layers**

1

FibexElement

*Deliverable* **Communication Layers**

*Brief Description* Communication Matrix

Aggregates [Diagnostics Interaction](#page-299-3) [Layer](#page-299-3)

Consumed by [Extract the ECU](#page-305-1)

*Kind* Delivered

products

Aggregated by [System Description](#page-270-0) 0..1 Aggregates [Data Link Layer](#page-297-3) 1 Aggregates [Interaction Layer](#page-298-1) 1

Aggregates [Network Layer](#page-299-2) 0..1 Consumed by [Define System Timing](#page-263-1) 1

[Communication](#page-305-1)

*Relation Type Related Element Mult. Note*

ARElement

«AtpUseMetaModelElement»

CoreCommunication::Frame + frameLength: Integer [0..1]

«AtpUseMetaModelElement»

Transformer::DataTransformationSet

Communication Layers

«aggregation»

1

Pdu

0..1 «aggregation»

CoreCommunication::NPdu

0..1

«aggregation»

«AtpUseMetaModelElement»

CoreCommunication::IPdu

«AtpUseMetaModelElement»

FibexElement UploadableDesignElement

ARElement

<span id="page-296-2"></span>**Figure 3.77: Communication Layers**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

0..1

1

**Table 3.158: Communication Layers**

297 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Set System Root](#page-254-2) 1 Only the reference to the artifact is needed

*Description* It's a container for the description elements of the communication layers

CoreCommunication::ISignal + dataTypePolicy: DataTypePolicyEnum [0..1] + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger [0..1]

«AtpUseMetaModelElement»

CoreCommunication::SystemSignal + dynamicLength: Boolean [0..1]

+systemSignal 0..1

Data Link Layer Interaction Layer Network Layer

«aggregation»

Identifiable

«atpVariation,atpSplitable»

CoreCommunication::PduTriggering

+pduTriggering 0..\*

FrameTriggering «AtpUseMetaModelElement» «AtpUseMetaModelElement»

«AtpUseMetaModelElement»

Because the triggering elements are aggregated as splitable elements within the Physical Channels

<span id="page-297-0"></span>**3.3.3.2.2 Communication Matrix**

*Artifact* **Communication Matrix**

*Kind* AUTOSAR XML

<span id="page-297-1"></span>**3.3.3.2.3 Data Link Layer**

*Artifact* **Data Link Layer**

<span id="page-297-3"></span>products

Produced by [Define Communication](#page-286-2) [Matrix](#page-286-2)

*Brief Description*

Use meta model element

Use meta model element

Use meta model element

products

CoreCommunication::ISignalTriggering

Identifiable

<span id="page-297-2"></span>Communication Matrix

connector ports for the individual ECUs.

FrameTriggering 1

ISignalTriggering 1

PduTriggering 1

*Brief Description* Describes the frames that are used in the Data Link Layer

*Relation Type Related Element Mult. Note*

Aggregated by [System Description](#page-270-0) 0..\*

**Figure 3.78: Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

*Description* Define the mapping of the triggering elements within the Physical Channels to the communication

it is possible to define them in an artifact separated from the Topology.

1

**Table 3.159: Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

5

298 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«atpVariation,atpSplitable» +iSignalTriggering

0..\*

AUTOSAR CP R23-11

Identifiable CoreCommunication::

4

*Description* Describes the layout of frames to be sent over communication channels. This definition belongs to

**Table 3.160: Data Link Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

*Description* Describes the Signals of the Interaction Layer covering the COM Signals. The Interaction Layer

Produced by [Define Secured PDUs](#page-289-1) 1 Secured PDUs: Secured IPdu that contains payload of

Consumed by [Define Secured PDUs](#page-289-1) 1 I-PDUs: Authentic IPdu that will be secured against

0..1

5

299 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

packs one or more signals into assigned COM I-Pdus and passes them to the underlying layer for

an Authentic IPdu supplemented by additional

Authentication Information.

manipulation and replay attacks.

1 TransformationChain:

1 ISignals:

1 ISignals:

Interfaces (FrIf, CanIf, LinIf) belong to the Data Link Layer.

the Data Link Layer. The Data Link Layer provides the functional and procedural means to transfer data between network entities. This layer is used to transmit data passed by an upper layer (PduR, Tp) between adjacent network nodes. In AUTOSAR the Drivers (FrDrv, CanDrv, LinDrv) and

*Artifact* **Data Link Layer**

*Kind* AUTOSAR XML

<span id="page-298-0"></span>**3.3.3.2.4 Interaction Layer**

*Artifact* **Interaction Layer**

*Kind* AUTOSAR XML

Produced by [Define Transformation](#page-295-1) [Chain](#page-295-1)

Consumed by [Define E2E Transformer](#page-294-2)

Consumed by [Define Transformation](#page-294-3)

Consumed by [Define Network](#page-291-1)

Use meta model element

<span id="page-298-1"></span>products

Aggregated by [Communication Layers](#page-296-2) 1

In/out [Define PDU Gateway](#page-292-2) 1 In/out [Define Signal Gateway](#page-293-2) 1

[Technology](#page-294-2)

[Technology](#page-294-3)

Consumed by [Define Frames](#page-287-1) 0..1

[Management](#page-291-1)

Consumed by [Define TP](#page-290-1) 0..1

DataTransformationSet 1

*Brief Description* Describes the Signals of the Interaction Layer.

*Relation Type Related Element Mult. Note*

Produced by [Define Signal PDUs](#page-288-1) 1 ISignals

transfer between nodes in a network.

Produced by [Define RTE Fan-out](#page-293-1) 1 Link of ISignals to System Signals

Use meta model element

*Relation Type Related Element Mult. Note*

Frame 1

Aggregated by [Communication Layers](#page-296-2) 1 Produced by [Define Frames](#page-287-1) 1

4

<span id="page-299-3"></span>**Table 3.161: Interaction Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

**Table 3.162: Diagnostics Interaction Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

*Description* Describes the PDUs of the Network Layer (N-PDUs and NM-PDUs). The Network Layer's main

1

**Table 3.163: Network Layer**

300 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

• the segmentation and reassembly of I-PDUs and DCM I-PDUs that do not fit in one of the

IPdu 1

ISignal 1

*Artifact* **Interaction Layer**

<span id="page-299-0"></span>**3.3.3.2.5 Diagnostics Interaction Layer**

*Artifact* **Diagnostics Interaction Layer**

products

Aggregated by [Communication Layers](#page-296-2) 0..1 Produced by [Define TP](#page-290-1) 0..1

*Relation Type Related Element Mult. Note*

DcmIPdu 1

*Description* Collection of DCM IPDUs.

*Kind* AUTOSAR XML

<span id="page-299-1"></span>**3.3.3.2.6 Network Layer**

*Artifact* **Network Layer**

*Kind* AUTOSAR XML

Produced by [Define Network](#page-291-1)

Use meta model element

<span id="page-299-2"></span>products

*Brief Description* Describes the PDUs of the Network Layer.

assigned N-PDUs • the definition of NM-PDUs

*Relation Type Related Element Mult. Note*

NPdu 1

purposes are :

Aggregated by [Communication Layers](#page-296-2) 0..1

[Management](#page-291-1)

Produced by [Define TP](#page-290-1) 1 Consumed by [Define Frames](#page-287-1) 0..1

Use meta model element

Use meta model element

*Brief Description*

Use meta model element

<span id="page-300-0"></span>**3.3.3.2.7 Serializer Transformer**

*Artifact* **Serializer Transformer**

Produced by [Define Transformation](#page-294-3)

Consumed by [Define Transformation](#page-295-1) [Chain](#page-295-1)

<span id="page-300-1"></span>**3.3.3.2.8 E2E Transformer**

*Artifact* **E2E Transformer**

Produced by [Define E2E Transformer](#page-294-2)

Consumed by [Define Transformation](#page-295-1) [Chain](#page-295-1)

products *Brief Description* E2E protection transformation

[Technology](#page-294-2)

*Relation Type Related Element Mult. Note*

*Kind*

*Kind*

products *Brief Description* Serialization of the input data

<span id="page-300-2"></span>transformer chain.

[Technology](#page-294-3)

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Communication Matrix::Work

0..1

**Table 3.165: E2E Transformer**

301 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* This transformer adds E2E protection related information to the data stream.

<span id="page-300-3"></span>**Table 3.164: Serializer Transformer**

1 SerializerTransformerTechnology:

1 E2ETransformerTechnology:

*Description* This transformer performs the serialization of the input data. It is the first transformer in the

ECU Extract

«aggregation»

1

«output» 1..\*

ECU Extract of Topology

<span id="page-301-0"></span>**3.3.4 ECU Extract**

<span id="page-301-2"></span>**3.3.4.1.1 Extract ECU Topology**

Topology

*Task Definition* **Extract ECU Topology**

0..1

System Description

«aggregation»

1 «input»

System Engineer ECU Integrator

0..1

0..1

«performs»

*Brief Description* Extract the topology for a single ECU from the System Topology

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1 Consumes [Topology](#page-279-2) 1 Produces [ECU Extract of Topology](#page-312-3) 1..\*

«SPEM\_Ta... Extract ECU Topology

<span id="page-301-3"></span>**Figure 3.79: Extract ECU Topology**

**Table 3.166: Extract ECU Topology**

302 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

*Description* From the System or System Extract Topology, extract the topology for a single ECU.

«performs»

<span id="page-301-1"></span>**3.3.4.1 Tasks**

ECU Flat Map

1 «aggregation»

<span id="page-302-0"></span>**3.3.4.1.2 Generate or Adjust ECU Flat Map**

System Flat Map

*Task Definition* **Generate or Adjust ECU Flat Map**

scope of a single ECU.

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1

Overall VFB System

0..1

«input»

0..1

«input»

«input»

«performs» 0..1

VFB System

<span id="page-302-1"></span>Partial Flat Map

«input»

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

task shall always result in an ECU Flat Map with unique names.

System Engineer ECU Integrator

0..1

«SPEM\_Ta... Generate or Adjust ECU Flat Map

**Figure 3.80: Generate or Adjust ECU Flat Map**

*Brief Description* Generates and/or adjust the unique names of component prototypes and MCD display data in the

*Description* Generates and/or adjust the unique names of component prototypes and MCD display data in the scope of a single ECU. This information is kept in the so-called ECU Flat Map.

Consumes [Overall VFB System](#page-235-2) 0..1 Used to set the upstream references in case one starts

Consumes [System Flat Map](#page-282-1) 0..1 Take over definitions of unique names from system level

Consumes [VFB System Extract](#page-235-3) 0..1 Used to set the upstream references in case one starts

5

303 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The names can be generated according to some rules (e.g. from model elements of the VFB system), taken over from the System Flat Map, from partial Flat Maps, or be manually defined. The

from a complete system.

from a system extract.

to ECU level.

Extract ECU Extract

0..1

«performs»

1

«inoutput» 1

components referring only to ECU internal information, they may be integrated into the ECU Flat Map directly,

• The instance refs used in a partial flat map must be taken over and adjusted to the context ECU Extract. • Name conflicts have to be resolved if several partial

i.e. without needing the System Flat Map.

ECU Integrator

1

1

ECU Extract of VFB System

> ECU Extract of Data Mapping

flat maps are merged.

4

Consumes [Partial Flat Map](#page-340-2) 0..\* If Partial Flat Maps were delivered along with software

**Table 3.167: Generate or Adjust ECU Flat Map**

«SPEM\_Ta... Flatten Software Composition

«output»

0..1

«performs»

«output»

Overall VFB System VFB System Extract

«input» 0..1

**Figure 3.81: Flatten Software Composition**

304 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

System Engineer

1

«performs»

«input»

«input»

«input»

0..1

«input»

*Task Definition* **Generate or Adjust ECU Flat Map**

In/out [ECU Flat Map](#page-314-2) 1

<span id="page-303-0"></span>**3.3.4.1.3 Flatten Software Composition**

1

1

1

1..\*

«input»

ECU Flat Map

Mapping of Software Components to ECUs

System Description Root

Element

Data Mapping

*Task Definition* **Flatten Software Composition**

*Brief Description* Extract and flatten the ECU Software Composition.

*Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

Performed by [System Engineer](#page-194-0) 1 Performed by [ECU Integrator](#page-191-0) 0..1 Consumes [ECU Flat Map](#page-314-2) 1

Consumes [Data Mapping](#page-277-3) 1..\*

[Mapping](#page-312-4)

Produces [ECU Extract of VFB System](#page-311-2) 1

Consumes [Mapping of Software](#page-277-2)

Produces [ECU Extract of Data](#page-312-4)

Consumes [System Description Root](#page-274-2) [Element](#page-274-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

*Description* Generate the complete software composition in an ECU by copying ComponentPrototypes from the VFB description into a flat representation (still without service components).

Prototypes need to be created with respect to the new component structure.

1

Consumes [Overall VFB System](#page-235-2) 0..1 Read relevant elements starting from VFB Top Level

Consumes [VFB System Extract](#page-235-3) 0..1 Read relevant elements starting from VFB Top Level

1

**Table 3.168: Flatten Software Composition**

305 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-304-0"></span>Flat representation means, that all compositions are removed and a "flat" set of Componet Prototypes is generated. Due to the replication of ComponentPrototypes new names have to be generated for those. These can be predefined in the FlatMap which is an input to this task. The ECU Extract of Data Mapping is also created by this task, as the references to the Data

1 find the top level composition

the full system.

the system extract.

System Composition in case transformation starts with

System Composition in case transformation starts from

ECU Extract for Communication

«output» 1..\*

ECU Extract

1

«aggregation»

<span id="page-305-0"></span>**3.3.4.1.4 Extract the ECU Communication**

1

0..\*

0..\*

*Task Definition* **Extract the ECU Communication**

Performed by [ECU Integrator](#page-191-0) 1 Performed by [System Engineer](#page-194-0) 1 Consumes [Communication Layers](#page-296-2) 1

Consumes [System Signal](#page-281-2) 0..\* Consumes [System Signal Group](#page-281-3) 0..\*

[Communication](#page-312-5)

Consumes [Mapping of Software](#page-277-2)

Produces [ECU Extract for](#page-312-5)

is directly connected.

is directly connected. *Relation Type Related Element Mult. Note*

[Components to ECUs](#page-277-2)

1

«input»

«input»

«input»

«input»

VFB System

Mapping of Software Components to ECUs

System Signal Group

System Signal

System Engineer ECU Integrator

1

«performs»

1

«performs»

<span id="page-305-1"></span>Communication Layers

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

**Figure 3.82: Extract the ECU Communication**

*Brief Description* The limited-scope communication matrices for an ECU to communicate on all networks on which it

*Description* The limited-scope communication matrices for an ECU to communicate on all networks on which it

1

Consumes [VFB System](#page-233-0) 1 Need as input in order to set up the Data Mapping.

1..\*

**Table 3.169: Extract the ECU Communication**

306 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«input»

«SPEM\_Ta... Extract the ECU Communication

ECU Extract

«aggregation»

ECU Extract of System

0..1

Timing

«output» <sup>1</sup>

0..1

<span id="page-306-0"></span>**3.3.4.1.5 Extract the ECU Timing Model**

System Description

«aggregation»

System Timing

*Task Definition* **Extract ECU System Timing**

system extract.

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1 Consumes [System Timing](#page-283-3) 1

Produces [ECU Extract of System](#page-313-1) [Timing](#page-313-1)

*Relation Type Related Element Mult. Note*

*Brief Description*

0..\*

1«input»

System Engineer ECU Integrator

0..1

«performs»

<span id="page-306-1"></span>Extract ECU System Timing

**Figure 3.83: Extract the ECU System Timing Model**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

*Description* Extract the System Timing Model for a particular ECU from the model for a complete system or

1

**Table 3.170: Extract ECU System Timing**

307 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

ECU Extract

«aggregation»

<span id="page-307-0"></span>**3.3.4.1.6 Extract the ECU System Variant Model**

Predefined Variant

«input»

0..\* «aggregation»

• System Constant Value Set • Postbuild Variant Set • Predefined Variant • Evaluated Variant Set

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1 Consumes [Evaluated Variant Set](#page-183-2) 0..\* Consumes [Postbuild Variant Set](#page-186-3) 0..\* Consumes [Predefined Variant](#page-187-2) 0..\* Consumes [System Constant Value Set](#page-189-2) 0..\*

[Variant Model](#page-314-3)

Produces [ECU Extract of System](#page-314-3)

0..\* «input»

System Constant Value Set

0..\*

0..\*

*Task Definition* **Extract ECU System Variant Model**

«aggregation»

«aggregation»

0..\*

System Description

*Brief Description*

System Engineer ECU Integrator

0..1

«performs»

Postbuild Variant Set

0..\* «aggregation»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

0..\* «input»

<span id="page-307-1"></span>Evaluated Variant Set

**Figure 3.84: Extract the ECU System Variant Model**

*Description* Extract the global model elements (ARElements) that are used to describe variants from system or system extract scope to a particular ECU scope. This applies to:

They are transformed as far as they are needed into the ECU Extract.

1

**Table 3.171: Extract ECU System Variant Model**

308 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«performs»

«input»

Extract ECU System

«output»

0..1

Variant Model ECU Extract of System

1

Variant Model

0..1

ECU Extract of Rapid Prototyping Scenario

0..1

«aggregation»

ECU Extract

<span id="page-308-0"></span>**3.3.4.1.7 Extract ECU Rapid Prototyping Scenario**

Description

«aggregation»

*Task Definition* **Extract ECU Rapid Prototyping Scenario**

*Brief Description* Extracts the ECU Rapid Prototyping Scenario

Performed by [ECU Integrator](#page-191-0) 0..1 Performed by [System Engineer](#page-194-0) 0..1 Consumes [Rapid Prototyping Scenario](#page-285-4) 1

Produces [ECU Extract of Rapid](#page-315-2)

*Relation Type Related Element Mult. Note*

[Prototyping Scenario](#page-315-2)

Rapid Prototyping Scenario

0..1

Extract ECU Rapid Prototyping

**Figure 3.85: Extract ECU Rapid Prototyping Scenario**

«input» 1

0..1

«performs»

<span id="page-308-1"></span>Scenario

«output» 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Tasks

*Description* From the System Rapid Prototyping Scenario extract the entities relevant for the single ECU.

1

**Table 3.172: Extract ECU Rapid Prototyping Scenario**

309 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Integrator System System Engineer

«performs»

0..1

ECU Extract of Topology

ECU Extract of System Variant Model

ECU Extract

«aggregation»

<span id="page-309-2"></span>**Figure 3.86: ECU Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

*Description* A deliverable used to describe the ECU specific view on the System Description. The ECU Extract is

*Brief Description* A version of the System Description, with information pertaining to a single ECU.

expressed by artifact ECU Extract of System Variant Model).

1

1

5

310 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

ECU Extract of System

Timing

A timing model is optionally included.

ECU Configuration.

(see [TPS\_SYST\_01003]).

*Relation Type Related Element Mult. Note*

Aggregates [ECU Extract Root Element](#page-311-3) 1

[Mapping](#page-312-4)

Aggregates [ECU Extract of Topology](#page-312-3) 1

[Communication](#page-312-5)

ECU Extract Root Element

«aggregation»

ECU Extract of Rapid Prototyping Scenario

fully decomposed and contains only Atomic Software Components.It is the basis for setting up the

This deliverable may contain variation points in its XML artifacts which need to be bound for the ECU. If such variation points are present, the ECU extract may optionally include Predefined Variants in order to predefine variants for later selection and an Evaluated Variant Set (this is

This deliverable corresponds to the system description with the system category "ECU\_EXTRACT"

0..1

«aggregation»

ECU Extract of VFB System

1

0..1

«aggregation»

1 «aggregation»

«aggregation»

<span id="page-309-0"></span>**3.3.4.2 Work Products**

<span id="page-309-1"></span>**3.3.4.2.1 ECU Extract**

ECU Extract for Communication

1

1

1

«aggregation»

0..1

«aggregation»

«aggregation»

ECU Flat Map

*Deliverable* **ECU Extract**

*Kind* Delivered

Aggregates [ECU Extract for](#page-312-5)

Aggregates [ECU Extract of Data](#page-312-4)

ECU Extract of Data Mapping

especially SwcServiceDependency and ServiceNeeds.

SwcServiceDependency and ServiceNeeds.

execution order constraints.

the Service Component.

system description.

1 Meth.bindingTime = LinkTime

The ECU Flat Map is also an input. Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

relevant software components.

0..1 Application software requirements for NvM, especially SwcServiceDependency and ServiceNeeds. Input in case atomic software components are available.

Dependencies of the software components.

variables and parameters which are later visible in A2L. Furthermore, the ECU Extract can be used to find the

Description are referred by the RTE configuration. Optional Input: ECU Extract of System Timing, e.g.

1 Application software requirements for WdgM, especially SwcServiceDependency and ServiceNeeds.

1 Find the ports on the application side to be connected to

Components on this ECU and the relevant parts of the

4

0..1

0..1

0..1

Consumed by [Configure Diagnostics](#page-393-1) 1 Application software requirements for diagnostics,

Consumed by [Configure NvM](#page-392-1) 1 Application software requirements for NvM, especially

1

1

Consumed by [Create MC Function Model](#page-404-1) 0..1 The ECU Flat Map can be used to define references to

Consumed by [Create Service Component](#page-394-1) 0..1 Input information about the Service Ports and Service

5

311 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Generate RTE](#page-406-0) 1 Find the VFB description of all Atomic Software

Consumed by [Configure RTE](#page-388-1) 1 Elements of the System Description and VFB

*Deliverable* **ECU Extract**

Aggregates [ECU Extract of Rapid](#page-315-2)

Aggregates [ECU Extract of System](#page-313-1) [Timing](#page-313-1)

Aggregates [ECU Extract of System](#page-314-3)

Consumed by [Configure Watchdog](#page-390-1)

Consumed by [Connect Service](#page-396-1)

Consumed by [Generate Base Ecu](#page-382-1)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Consumed by [Generate Updated ECU](#page-382-2)

Consumed by [Configure Mode](#page-391-1)

Aggregates [ECU Extract of VFB System](#page-311-2) 1 Aggregates [ECU Flat Map](#page-314-2) 1

[Variant Model](#page-314-3)

Produced by [Generate ECU Extract](#page-81-2) 1 Produced by [Develop Sub-System](#page-70-0) 1..\* Produced by [Develop System](#page-69-0) 1..\* Consumed by [Configure Com](#page-397-1) 1

Consumed by [Configure ECUC](#page-385-0) 1

[Manager](#page-390-1)

[Component](#page-396-1)

Consumed by [Define Integration Variant](#page-381-1) 1

[Configuration](#page-382-1)

[Configuration](#page-382-2)

Consumed by [Integrate Software for ECU](#page-96-0) 1 Consumed by [Prepare ECU Configuration](#page-98-1) 1 Consumed by [Update ECU Configuration](#page-102-1) 1

[Management](#page-391-1)

[Prototyping Scenario](#page-315-2)

4

<span id="page-311-3"></span>**Table 3.173: ECU Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

1

**Table 3.174: ECU Extract Root Element**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products *Brief Description* Contains the complete software composition in an ECU, copied from the VFB description into a flat

*Description* Contains the complete software composition in an ECU, copied from the VFB description into a flat

their connectors) which are put into the top level composition of the ECU.

1

1

1

**Table 3.175: ECU Extract of VFB System**

312 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

representation, that means it is still without service components. Flat representation means, that all compositions have been removed and a "flat" set of ComponentPrototypes was generated (including

<span id="page-311-2"></span>representation, it is still without service components.

extract.

Consumed by [Define ECU Timing](#page-383-1) 0..1 Needed to set up links to the elements of the ECU

[Configure Transformer](#page-400-1) 1

*Description* Extract of the System root element for a specific ECU.

System 1

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Extract](#page-309-2) 1

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

<span id="page-311-1"></span>**3.3.4.2.3 ECU Extract of VFB System**

*Deliverable* **ECU Extract of VFB System**

*Relation Type Related Element Mult. Note*

RootSwComposition

Aggregated by [ECU Extract](#page-309-2) 1

[Composition](#page-304-0)

Prototype

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

*Kind* Delivered Extends [VFB System](#page-233-0)

Use meta model element

Produced by [Flatten Software](#page-304-0)

*Deliverable* **ECU Extract**

<span id="page-311-0"></span>**3.3.4.2.2 ECU Extract Root Element**

*Artifact* **ECU Extract Root Element**

*Kind* AUTOSAR XML Extends System

*Brief Description*

Use meta model element

<span id="page-312-0"></span>**3.3.4.2.4 ECU Extract of Data Mapping**

*Artifact* **ECU Extract of Data Mapping**

Signals.

Aggregated by [ECU Extract](#page-309-2) 1

[Composition](#page-304-0)

<span id="page-312-1"></span>**3.3.4.2.5 ECU Extract of Topology**

*Artifact* **ECU Extract of Topology**

*Kind* AUTOSAR XML

*Relation Type Related Element Mult. Note*

DataMapping 1

*Brief Description* A view of the topology centered around a single ECU. *Description* A view of the topology centered around a single ECU.

CommunicationCluster 1

[EcuInstance](#page-448-0) 1

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Extract](#page-309-2) 1 Produced by [Extract ECU Topology](#page-301-3) 1..\*

<span id="page-312-2"></span>**3.3.4.2.6 ECU Extract for Communication**

*Artifact* **ECU Extract for Communication**

ECU.

*Kind* AUTOSAR XML

Produced by [Flatten Software](#page-304-0)

*Brief Description*

Use meta model element

Use meta model element

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

*Description* ECU extract of the mapping of data prototypes from the (flattened) VFB description to System

<span id="page-312-4"></span>1

<span id="page-312-3"></span>**Table 3.176: ECU Extract of Data Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

**Table 3.177: ECU Extract of Topology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products *Brief Description* A version of the System Communication Matrix work product, with information pertaining to a single

<span id="page-312-5"></span>5

313 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

4

respect to a single ECU. It provides all information needed to let the ECU communicate on all

*Description* This artifact represents an extract of the System Description elements for communication with

1..\*

<span id="page-313-1"></span>**Table 3.178: ECU Extract for Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

**Table 3.179: ECU Extract of System Timing**

314 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

networks on which it is directly connected. It is extracted from these system artifacts:

• Communication Matrix • Communication Layers • System Signal(s) • System Signal Group(s)

*Relation Type Related Element Mult. Note*

FibexElement 1

*Description* The extract of the System Timing for a particular ECU.

SystemTiming 1

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Extract](#page-309-2) 0..1 Produced by [Extract ECU System Timing](#page-306-1) 1 Consumed by [Define ECU Timing](#page-383-1) 0..1

Aggregated by [ECU Extract](#page-309-2) 1

<span id="page-313-0"></span>**3.3.4.2.7 ECU Extract of System Timing**

*Artifact* **ECU Extract of System Timing**

[Communication](#page-305-1)

*Artifact* **ECU Extract for Communication**

*Kind* AUTOSAR XML

Produced by [Extract the ECU](#page-305-1)

*Kind* AUTOSAR XML

Use meta model element

*Brief Description*

Use meta model element

<span id="page-314-0"></span>**3.3.4.2.8 ECU Extract of System Variant Model**

<span id="page-314-3"></span>• System Constant Value Set • Postbuld Variant Set • Predefined Variant • Evaluated Variant Set

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Extract](#page-309-2) 0..1 Aggregates [Evaluated Variant Set](#page-183-2) 0..\* Aggregates [Postbuild Variant Set](#page-186-3) 0..\* Aggregates [Predefined Variant](#page-187-2) 0..\* Aggregates [System Constant Value Set](#page-189-2) 0..\*

[Variant Model](#page-307-1)

Use cases:

Aggregated by [ECU Extract](#page-309-2) 1

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

1

0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products *Brief Description* Mapping of instance names to nested model elements. Use cases: Resolve name conflicts when

*Description* The flat map is a list of elements, each element represents exactly one node (e.g. a component

description. This information is needed to set up the ECU extract.

names can be defined via artifact Alias Name Set.)

<span id="page-314-2"></span>flattening VFB software compositions; provide unique names for measurement and calibration data.

instance or data element) of the instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique name to it. The name will be unique in the scope of a single ECU. (Note that additional alias

• Specify the display name of a data object for measurement and calibration. This serves as an input for the calibration support which is produced by the RTE generator. The RTE generator

• Specify a unique name for an instance of a component prototype in the ECU extract of the system

needs to find the attributes assigned to these data via the attached references.

• Assign initial values to calibration parameters as input for the RTE generator.

5

315 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 3.180: ECU Extract of System Variant Model**

It contains only the elements relevant for a particular ECU.

*Deliverable* **ECU Extract of System Variant Model**

*Description* An extract of the System artifacts

*Brief Description*

*Kind* Delivered

Produced by [Extract ECU System](#page-307-1)

<span id="page-314-1"></span>**3.3.4.2.9 ECU Flat Map**

*Artifact* **ECU Flat Map**

*Kind* AUTOSAR XML

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

1 Meth.bindingTime = SystemDesignTime

data in the ECU Flat Map.

has to process an MC Function Model that relates to

4

1

1

1

1

Consumed by [Generate A2L](#page-416-1) 0..1 The ECU Flat Map is needed in case the A2L generator

**Table 3.181: ECU Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::ECU Extract::Work products

<span id="page-315-2"></span>1

1

1

**Table 3.182: ECU Extract of Rapid Prototyping Scenario**

This chapter contains the definition of work products and tasks used for the development of a single software component against a given VFB description. For the definition of the relevant meta-model elements refer to [\[7,](#page-18-6) CP TPS Software Component

316 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **ECU Flat Map**

Consumed by [Flatten Software](#page-304-0)

In/out [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

Consumed by [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Consumed by [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

*Kind* AUTOSAR XML

Produced by [Extract ECU Rapid](#page-308-1)

In/out [Refine Rapid Prototyping](#page-418-1) [Scenario](#page-418-1)

<span id="page-315-1"></span>**3.4 Software Component**

Template].

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

Use meta model element

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

[Composition](#page-304-0)

FlatInstanceDescriptor 1

<span id="page-315-0"></span>**3.3.4.2.10 ECU Extract of Rapid Prototyping Scenario**

*Brief Description* Description of the (required) bypass points in the ECU. *Description* Description of the (required) bypass points in the ECU.

*Artifact* **ECU Extract of Rapid Prototyping Scenario**

*Relation Type Related Element Mult. Note*

[Prototyping Scenario](#page-308-1)

Aggregated by [ECU Extract](#page-309-2) 0..1

Software Component Internal

<span id="page-316-2"></span>Behavior

0..1 Use standardized elements (e.g. Data Types) as blueprints (as far as applicable) to create the corresponding elements of the actual project.

Software Component Developer

«output» 1

0..1

«performs»

<span id="page-316-0"></span>**3.4.1 Tasks**

VFB Atomic Software Component

1 «input»

VFB AUTOSAR Standard Package

variables, etc.

[Designer](#page-193-1)

[Developer](#page-193-0)

[Component](#page-241-1)

[Internal Behavior](#page-336-1)

Performed by [Software Component](#page-193-1)

Performed by [Software Component](#page-193-0)

Consumes [VFB Atomic Software](#page-241-1)

Produces [Software Component](#page-336-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

*Relation Type Related Element Mult. Note*

0..1 «input»

*Task Definition* **Define Atomic Software Component Internal Behavior**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks *Brief Description* Define the InternalBehavior in relation to a given AtomicSoftwareComponentType

<span id="page-316-1"></span>**3.4.1.1 Define Software Component Internal Behavior**

«performs»

Define Atomic Software Component Internal Behavior

**Figure 3.87: Define Software Component Internal Behavior**

*Description* Define the InternalBehavior in relation to a given AtomicSoftwareComponentType so that an RTE

1

0..1

1

1

**Table 3.183: Define Atomic Software Component Internal Behavior**

317 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

API can be generated. This includes the definition of Runnables, RTE Events, Inter-Runnable

Software Component Designer

Software Component

«performs»

Define Partial Flat Map

<span id="page-317-1"></span>**Figure 3.88: Define Partial Flat Map**

0..1

0..1

Consumes [VFB System](#page-233-0) 1 Various parts of a given VFB system will be used as

**Table 3.184: Define Partial Flat Map**

318 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

input:

and their data types.

Composition.

flat map might be checked.

0..1

«performs»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

*Description* Define a Partial Flat Map for an intended delivery of Atomic Software Components.

Designer Software

0..1

«output» 1

Component Developer

Partial Flat Map

• Refer to parameters and variables in port interfaces

• Set a link to the context of the Flat Map, e.g. a VFB

• In order to define unique names, also other the component definitions not in the scope of the partial

0..\* Refer to parameter and variables defined in the Internal Behavior of one or more Atomic Software Components.

<span id="page-317-0"></span>**3.4.1.2 Define Partial Flat Map**

Software Component Internal

*Relation Type Related Element Mult. Note*

0..\* «input»

1 «input»

Behavior

*Task Definition* **Define Partial Flat Map**

Performed by [Software Component](#page-193-1)

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

[Designer](#page-193-1)

[Developer](#page-193-0)

[Internal Behavior](#page-336-1)

Produces [Partial Flat Map](#page-340-2) 1

*Brief Description*

VFB System

<span id="page-318-1"></span>Software Component Timing

<span id="page-318-0"></span>**3.4.1.3 Define Software Component Timing**

Software Component Internal Behavior

1

«input» «performs»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

Components in the CompositionSWComponentType.

Entities) of a Software Component

*Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Produces [Software Component](#page-339-3)

[Developer](#page-193-0)

[Internal Behavior](#page-336-1)

Consumes [VFB Timing](#page-252-3) 0..1

[Timing](#page-339-3)

Behavior of the AtomicSWComponentType.

0..1 «input»

VFB Timing

*Task Definition* **Define Software Component Timing**

Define Software Component Timing

**Figure 3.89: Define Software Component Timing**

*Brief Description* Define SWCTiming (TimingDescription and TimingConstraints) for the Internal Behavior (Runnable

*Description* Define SWCTiming (TimingDescription and TimingConstraints) of a software component. A software

1

1

1

**Table 3.185: Define Software Component Timing**

319 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

component can either be of type AtomicSWComponentType or CompositionSWComponentType. In the former case, the task allows to describe timing description and constraints for the Internal

In the latter case, timing descriptions and constraints can be defined for all Atomic Software

Software Component Developer

«output» 1

VFB Atomic Software Component

+symbolProps 0..\*

VFB Types

0..\* symbolProps: The symbolProps attribute redefines the

accidentally with the same shortName.

software component type name used in the code of the RTE. This resolves name clashes among different software component types designed accidentally with

Note that this output is a splitable element, so it can be added later without changing the VFB model.

implementation data type name used in the code of the RTE and/or the component. This resolves name clashes among different implementation data types designed

Note that this output is a splitable element, so it can be added later without changing the VFB model.

0..\*

<span id="page-319-0"></span>**3.4.1.4 Define SymbolProps for Types**

*Task Definition* **Define SymbolProps for Types**

the VFB model. *Relation Type Related Element Mult. Note*

[Developer](#page-193-0)

[Component](#page-241-1)

Performed by [Software Component](#page-193-0)

Produces [VFB Atomic Software](#page-241-1)

Software Component Developer

«output»

**Figure 3.90: Define SymbolProps for Types**

*Description* Redefines the symbols used by the RTE contract for the names of software component types and/or implementation data types (in the code as well as in certain header file names).

1

Produces [VFB Types](#page-247-1) 0..\* symbolProps: The symbolProps attribute redefines the

**Table 3.186: Define SymbolProps for Types**

320 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

This task is used to resolve name conflicts between different software components without changing

the same shortName.

<span id="page-319-1"></span>«output» +symbolProps

Define SymbolProps for

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks *Brief Description* Define SymbolProps for types in order to resolve name conflicts in the code.

Types

«performs»

Software Component Documentation

in component or composition context.

in an Alias Name Set (e.g. System Constants).

in system context.

<span id="page-320-0"></span>**3.4.1.5 Add Documentation to the Software Component**

1

«performs»

System Flat Map

Partial Flat Map

0..1

0..1

*Task Definition* **Add Documentation to the Software Component**

*Brief Description* Add documentation to the Software Component

*Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-1)

Performed by [Software Component](#page-193-0)

In/out [Software Component](#page-339-2)

[Designer](#page-193-1)

[Developer](#page-193-0)

[Documentation](#page-339-2)

«input»

Software Component Designer

«performs»

«input» 1

**Figure 3.91: Add Documentation to the Software Component**

*Description* Add documentation to the Software Component describing the functionality, how to test it, the

<span id="page-320-1"></span>1

0..1

Consumes [Partial Flat Map](#page-340-2) 0..1 Optional input in order to refer to unique names defined

Consumes [System Flat Map](#page-282-1) 0..1 Optional input in order to refer to unique names defined

Consumes [Alias Name Set](#page-182-4) 0..\* Optional input in order to refer to unique names defined

1

**Table 3.187: Add Documentation to the Software Component**

321 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Alias Name Set

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

calibration uses, the maintenance and diagnosis issues.

0..\*

«input»

Add Documentation to the Software Component

0..1

«inoutput»

Software Component Developer

Component API Generator Tool

<span id="page-321-1"></span>VFB AUTOSAR Standard Package

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

«used tool»

«performs»

«output» <sup>1</sup>

«output»

0..1

Software Component Data Types Header

1

<span id="page-321-0"></span>**3.4.1.6 Generate Atomic Software Component Contract Header Files**

1

«input»

VFB Atomic Software Component

1

«input»

«input»

«input»

0..1 «input»

«input»

«input»

0..\*

«input»

0..1

Postbuild Variant Set

0..1

0..1

Predefined Variant

System Constant Value Set

0..\*

VFB Types

VFB Data Type Mapping Set

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Consumes [VFB Atomic Software](#page-241-1)

[Developer](#page-193-0)

[Component](#page-241-1)

Consumes [Postbuild Variant Set](#page-186-3) 0..1

[Internal Behavior](#page-336-1)

VFB Interfaces

*Brief Description* Generate the component contract header files.

*Relation Type Related Element Mult. Note*

VFB Modes

*Task Definition* **Generate Atomic Software Component Contract Header Files**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

allow to link the component lateron with the RTE.

variants is contained in the input to this task. Meth.bindingTime = CodeGenerationTime

Software Component to BSW Mapping

**Figure 3.92: Generate Atomic Software Component Contract Header Files**

*Description* Generate the component header files as part of the so-called "contract phase". These headers will

1

5

322 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The header can still contain variants with later binding time, therefore the information about these

«input»

0..\*

«input»

0..1

«input»

Generate Atomic Software Component Contract Header Files

Software Component Internal Behavior

AUTOSAR CP R23-11

Software Component Developer

Application Header File

0..1 If a Software Component is mapped to a BSW module

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

description, this input is optionally needed already in the contract phase in order to ensure that the generated prototypes for runnables are consistent with the definitions in Software Component and BSW. Meth.bindingTime = SystemDesignTime

4

Consumes [System Constant Value Set](#page-189-2) 0..1 Meth.bindingTime = SystemDesignTime

Consumes [VFB Interfaces](#page-246-2) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Modes](#page-250-1) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Types](#page-247-1) 0..\* Meth.bindingTime = SystemDesignTime Produces [Application Header File](#page-341-1) 1 Meth.bindingTime = CodeGenerationTime

0..1

1

**Table 3.188: Generate Atomic Software Component Contract Header Files**

323 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Task Definition* **Generate Atomic Software Component Contract Header Files**

Consumes [Predefined Variant](#page-187-2) 0..1

Consumes [Software Component to BS](#page-340-3) [W Mapping](#page-340-3)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Produces [Software Component Data](#page-342-2)

Used tool [Component API Generator](#page-346-3) [Tool](#page-346-3)

[Types Header](#page-342-2)

<span id="page-323-0"></span>**3.4.1.7 Generate Component Header File in Vendor Mode**

Behavior Atomic Software Component

«input»

Implementation

«input»

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

Meth.bindingTime = CodeGenerationTime

«input»

1

Software Component Internal

1

«input»

«input»

«input»

VFB Data Type Mapping Set

0..1

VFB Interfaces

*Task Definition* **Generate Component Header File in Vendor Mode**

*Relation Type Related Element Mult. Note*

[Component Implementation](#page-338-1)

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Consumes [Atomic Software](#page-338-1)

[Developer](#page-193-0)

Performed by [ECU Integrator](#page-191-0) 0..1

[Internal Behavior](#page-336-1)

[Component](#page-241-1)

0..\*

«input»

VFB Atomic Software Component

0..\*

1

VFB Types

Generate Component Header File in

«performs»

1

«used tool»

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

<span id="page-323-1"></span>Component API Generator Tool

«output»

«output»

Software Component

«performs»

Developer ECU Integrator

0..1

Vendor Mode

«input»

VFB Modes VFB AUTOSAR Standard Package

**Figure 3.93: Generate Component Header File in Vendor Mode**

*Brief Description* Generate an optimized component header file. This is achieved by using the RTE's vendor mode. *Description* Generate an optimized component header file. This is achieved by using the RTE's vendor mode.

1

0..1

5

324 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [VFB Interfaces](#page-246-2) 0..\* Meth.bindingTime = SystemDesignTime

0..1

AUTOSAR CP R23-11

Optimized Application Header

Software Component Data Types Header

File

1

1

Software Component Developer

Component API Generator Tool

«output» 1

Prebuild Configuration Header

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

4

1

**Table 3.189: Generate Component Header File in Vendor Mode**

1

«input»

Generate Component Prebuild Data

«performs»

«used tool»

Software Component Internal Behavior

Set

VFB Types Component RTE

«input»

VFB Modes VFB AUTOSAR Standard Package

**Figure 3.94: Generate Component Prebuild Data Set**

325 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1

Consumes [VFB Modes](#page-250-1) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Types](#page-247-1) 0..\* Meth.bindingTime = SystemDesignTime

*Task Definition* **Generate Component Header File in Vendor Mode**

Produces [Optimized Application](#page-344-4)

Produces [Software Component Data](#page-342-2)

Used tool [Component API Generator](#page-346-3) [Tool](#page-346-3)

Predefined Variant

0..\*

«input»

VFB Interfaces

System Constant Value Set

1..\*

VFB Data Type Mapping Set

0..1

0..\*

[Header File](#page-344-4)

[Types Header](#page-342-2)

<span id="page-324-0"></span>**3.4.1.8 Generate Component Prebuild Data Set**

VFB Atomic Software Component

«input»

1

«input»

«input»

«input»

0..\*

«input»

0..\*

«input»

*Task Definition* **Generate Component Prebuild Data Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

Meth.bindingTime = PreCompileTime

*Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Consumes [VFB Atomic Software](#page-241-1)

Consumes [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

Consumes [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Produces [Component RTE Prebuild](#page-342-3)

Used tool [Component API Generator](#page-346-3) [Tool](#page-346-3)

[Developer](#page-193-0)

[Component](#page-241-1)

Consumes [Predefined Variant](#page-187-2) 0..\*

[Configuration Header](#page-342-3)

[Internal Behavior](#page-336-1)

*Brief Description* Prebuild Data Set Generation Phase for a software component: It binds all variations which need to

*Description* Prebuild Data Set Generation Phase for a software component: It binds all variations which need to

<span id="page-325-0"></span>1

0..1

1

**Table 3.190: Generate Component Prebuild Data Set**

326 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [System Constant Value Set](#page-189-2) 1..\* Meth.bindingTime = CodeGenerationTime

Consumes [VFB Interfaces](#page-246-2) 0..\* Meth.bindingTime = CodeGenerationTime Consumes [VFB Modes](#page-250-1) 0..\* Meth.bindingTime = CodeGenerationTime Consumes [VFB Types](#page-247-1) 0..\* Meth.bindingTime = CodeGenerationTime

be set after generation of the RTE contract header but before compilation of the component.

be set after generation of the RTE contract header but before compilation of the component. The output is a configuration header which is used when compiling the component and the RTE as well.

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

0..1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = PreCompileTime

Software Component Developer

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

«output»

«output»

<span id="page-326-0"></span>**3.4.1.9 Implement Atomic Software Component**

Library Header Files

«input»

0..\*

Software Component Internal

1

«input»

«input»

«input»

Behavior

Software Component Data Types

1

Application Header File

1

Header

Implement Atomic Software

**Figure 3.95: Implement Atomic Software Component**

«performs»

Component

0..1 «input»

Library Description

0..\*

«input»

Standard Header Files Software Component Timing

Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

*Brief Description* Implement the code of the AtomicSoftwareComponent and decribe the Implementation.

Consumes [Application Header File](#page-341-1) 1 Meth.bindingTime = SystemDesignTime

Consumes [Standard Header Files](#page-187-3) 0..1 Meth.bindingTime = CodeGenerationTime Consumes [Library Description](#page-377-1) 0..\* Meth.bindingTime = CodeGenerationTime Consumes [Library Header Files](#page-378-2) 0..\* Meth.bindingTime = CodeGenerationTime

**Table 3.191: Implement Atomic Software Component**

327 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* Implement the code of the AtomicSoftwareComponent against the generated component contract header. Document the basic information in the Implementation Description.

<span id="page-326-1"></span>1

0..1

«input»

*Task Definition* **Implement Atomic Software Component**

*Relation Type Related Element Mult. Note*

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Consumes [Software Component](#page-339-3)

Produces [Atomic Software](#page-338-1)

Produces [Atomic Software](#page-343-2)

Consumes [Software Component Data](#page-342-2)

[Timing](#page-339-3)

[Developer](#page-193-0)

[Types Header](#page-342-2)

[Internal Behavior](#page-336-1)

[Component Implementation](#page-338-1)

[Component Source Code](#page-343-2)

AUTOSAR CP R23-11

Atomic Software Component Source

Atomic Software Component Implementation

Code

1

1

Compile Atomic Software Component

«used tool»

«output» 1

«performs»

0..1

Rapid Prototyping Wrapper Source Code

0..1

«performs»

Software Component Developer

<span id="page-327-1"></span>Compiler

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

0..1 Meth.bindingTime = PreCompileTime

Atomic Software Component Object Code

Rapid Prototyping Engineer

0..1

<span id="page-327-0"></span>**3.4.1.10 Compile Atomic Software Component**

Rapid Prototyping Wrapper Header File

«input»

0..1

«input»

1

«input»

«input»

«input»

1 «input»

Atomic Software Component Source Code

Application Header File

1

Component RTE Prebuild Configuration Header

0..1

Software Component Data Types

*Task Definition* **Compile Atomic Software Component**

1 «input»

Library Header Files Standard Header Files

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

*Description* Compile the Atomic Software Component independently of an ECU. In the context of Rapid

0..1

5

328 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [Application Header File](#page-341-1) 1 Meth.bindingTime = CodeGenerationTime

Consumes [Standard Header Files](#page-187-3) 1 Meth.bindingTime = CodeGenerationTime

*Brief Description* Compile the AtomicSoftwareComponent independently of an ECU.

Meth.bindingTime = CompileTime

*Relation Type Related Element Mult. Note*

[Component Source Code](#page-343-2)

[Configuration Header](#page-342-3)

Performed by [Rapid Prototyping Engineer](#page-196-2) 0..1

[Types Header](#page-342-2)

[Developer](#page-193-0)

Performed by [Software Component](#page-193-0)

Consumes [Software Component Data](#page-342-2)

Consumes [Component RTE Prebuild](#page-342-3)

Consumes [Atomic Software](#page-343-2)

0..\*

**Figure 3.96: Compile Atomic Software Component**

Prototyping Wrapper compilation the task is performed by the Rapid Prototyping Engineer.

«input»

Header

1 The object file should include both code of the SWC and the E2E Protection Wrapper code (if present as an

Meth.bindingTime = CompileTime

4

0..1

0..1

**Table 3.192: Compile Atomic Software Component**

Software Component Designer

«performs»

**Figure 3.97: Map Software Component to BSW**

329 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

input).

Map Software Component to BSW Software

«output» 1

0..1

Component to BSW Mapping

ECU Integrator

Consumes [Library Header Files](#page-378-2) 0..\* Meth.bindingTime = CodeGenerationTime

*Task Definition* **Compile Atomic Software Component**

[Source Code](#page-345-3)

Used tool [Compiler](#page-197-3) 1

<span id="page-328-0"></span>**3.4.1.11 Map Software Component to BSW**

Basic Software Module Internal

1 «input»

«input»

Complex Driver Component

0..1 «input»

«input»

0..1

ECU Abstraction Software Component

Software Component Internal

1

Behavior

Behavior

[Component Object Code](#page-343-3)

Consumes [Rapid Prototyping Wrapper](#page-345-2) [Header File](#page-345-2)

Consumes [Rapid Prototyping Wrapper](#page-345-3)

Produces [Atomic Software](#page-343-3)

*Task Definition* **Map Software Component to BSW**

Performed by [Software Component](#page-193-1)

Consumes [Basic Software Module](#page-372-3)

Consumes [Software Component](#page-336-1)

Consumes [ECU Abstraction Software](#page-244-3)

Produces [Software Component to BS](#page-340-3) [W Mapping](#page-340-3)

Atomic Software Component Object

1

«input»

Software Component Timing

0..1

«input»

Code

ECU Resources Description

0..1

[Designer](#page-193-1)

Performed by [ECU Integrator](#page-191-0) 0..1

[Internal Behavior](#page-372-3)

[Internal Behavior](#page-336-1)

Consumes [Complex Driver Component](#page-243-1) 0..1

[Component](#page-244-3)

<span id="page-329-0"></span>**3.4.1.12 Measure Component Resources**

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks *Brief Description* Define the mapping between a Software Component and a BSW Module.

the responsibility of the BSW developer.

*Relation Type Related Element Mult. Note*

*Description* Define the mapping between a Software Component and a BSW Module. Required only for

<span id="page-329-1"></span>1

1

1

0..1

1

**Table 3.193: Map Software Component to BSW**

Measure Component Resources

0..1

**Figure 3.98: Measure Component Resources**

330 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

«performs»

Software Component Developer

1

Basic Software Module Developer

ECU Integrator

«inoutput» 1

0..1

«performs»

Atomic Software Component Implementation

Complex Drivers and ECU Abstraction Components. Note that for Service Components, this mapping will be generated in the ECU integration phase, so the latter is not considered as a task in

*Task Definition* **Measure Component Resources**

[Developer](#page-193-0)

[Developer](#page-190-1)

Performed by [ECU Integrator](#page-191-0) 0..1

Consumes [ECU Resources Description](#page-280-1) 0..1

[Timing](#page-339-3)

Code

«input»

1

Library Header Files

Standard Header Files

1

«input»

0..\* «input»

«input» 1

Optimized Application Header File

Performed by [Software Component](#page-193-0)

Performed by [Basic Software Module](#page-190-1)

Consumes [Atomic Software](#page-343-3)

In/out [Atomic Software](#page-338-1)

Consumes [Software Component](#page-339-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks *Brief Description* Measure the resource consumption of an Atomic Software Component

in relation to the hardware elements.

*Relation Type Related Element Mult. Note*

[Component Object Code](#page-343-3)

[Component Implementation](#page-338-1)

<span id="page-330-0"></span>**3.4.1.13 Recompile Component in ECU Context**

Atomic Software Component Source

Re-compile Component in ECU context

*Description* Determine the resource consumption (memory, execution time) for a specific implementation of an

results in the Implementation description targeted at this specific platform.

<span id="page-330-1"></span>1

0..1

1

0..1

1

«performs»

«output»

«used tool»

**Figure 3.99: Recompile Component in ECU Context**

331 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 3.194: Measure Component Resources**

Atomic Software Component in a certain context (ECU or test environment) and document the

The ECU Resources Description is an optional input, because some results should be documented

Software Component Developer

Optimized Software Component

Object Code

1

Compiler

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

Software Component Developer

1

Consistency Needs

1 Meth.bindingTime = CompileTime

Define Consistency Needs

«inoutput»

Software Component Designer

«performs» «performs»

**Figure 3.100: Define Consistency Needs**

332 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Task Definition* **Re-compile Component in ECU context**

RTE implementation phase). Meth.bindingTime = CompileTime

*Relation Type Related Element Mult. Note*

[Component Source Code](#page-343-2)

[Component Object Code](#page-344-5)

Performed by [Software Component](#page-193-0)

Consumes [Optimized Application](#page-344-4)

Produces [Optimized Software](#page-344-5)

Consumes [Atomic Software](#page-343-2)

[Developer](#page-193-0)

[Header File](#page-344-4)

Used tool [Compiler](#page-197-3) 1

<span id="page-331-0"></span>**3.4.1.14 Define Consistency Needs**

Software Component Internal Behavior

VFB Types

0..\*

1..\*

0..\*

«input»

0..\* «input»

«input»

«input»

VFB Interfaces

VFB Atomic Software Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks *Brief Description* Re-compile Component with ECU-Configuration specific optimizations.

*Description* Re-compile Component with optimizations made by the RTE in the context of an ECU (so-called

<span id="page-331-1"></span>1

**Table 3.195: Re-compile Component in ECU context**

Consumes [Standard Header Files](#page-187-3) 1 Meth.bindingTime = CodeGenerationTime Consumes [Library Header Files](#page-378-2) 0..\* Meth.bindingTime = CodeGenerationTime

*Task Definition* **Define Consistency Needs**

Performed by [Software Component](#page-193-1)

Performed by [Software Component](#page-193-0)

Consumes [Software Component](#page-336-1)

Consumes [VFB Atomic Software](#page-241-1)

ECU Extract of System Variant Model

ECU Extract of VFB System

> ECU Extract of Rapid Prototyping Scenario

1

1

0..1

ECU Flat Map

1

«input»

«input»

«input»

«input»

[Designer](#page-193-1)

[Developer](#page-193-0)

[Component](#page-241-1)

[Internal Behavior](#page-336-1)

<span id="page-332-0"></span>**3.4.1.15 Generate Rapid Prototyping Wrapper**

ECU Extract Root Element

1

«input»

*Relation Type Related Element Mult. Note*

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

*Description* Defines the consistency relations between a group of RunnableEntitys and a group of Data

Component but can be added as well if Compositions are created.

<span id="page-332-1"></span>1

1

Consumes [VFB Interfaces](#page-246-2) 0..\* Interfaces which are relevant for the consistency

Consumes [VFB Types](#page-247-1) 0..\* Data types which are relevant for the consistency

In/out [Consistency Needs](#page-344-3) 1 The description of the correlation between a group of

**Table 3.196: Define Consistency Needs**

Generate Rapid Prototyping Wrapper

1

«performs»

Rapid Prototyping Engineer

«output»

«output»

Software Component Internal

**Figure 3.101: Generate Rapid Prototyping Wrapper**

333 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

Behavior

«input»

Prototypes. The consistency relations can be defined first time at the design of an Atomic Software

definition.

definition.

1..\* Runnables the consistency is defined for.

without InternalBehavior.

0..\* The description of an AtomicSoftwareComponentType

RunnableEntitys and a group of DataPrototypes. In order to allow incremental development and refinement the Consistency Needs artifact is also used as an input.

> Rapid Prototyping Wrapper Header File

1

1

Rapid Prototyping Wrapper Source Code

*Task Definition* **Generate Rapid Prototyping Wrapper**

Performed by [Rapid Prototyping Engineer](#page-196-2) 1 Consumes [ECU Extract Root Element](#page-311-3) 1

Consumes [ECU Extract of VFB System](#page-311-2) 1 Consumes [ECU Flat Map](#page-314-2) 1

[Internal Behavior](#page-336-1)

[Variant Model](#page-314-3)

[Source Code](#page-345-3)

Consumes [ECU Extract of Rapid](#page-315-2)

Consumes [Software Component](#page-336-1)

Consumes [ECU Extract of System](#page-314-3)

Produces [Rapid Prototyping Wrapper](#page-345-2) [Header File](#page-345-2)

Produces [Rapid Prototyping Wrapper](#page-345-3)

*Brief Description* Generate Rapid Prototyping Wrapper code.

*Relation Type Related Element Mult. Note*

[Prototyping Scenario](#page-315-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Tasks

*Description* Generate Rapid Prototyping Wrapper code. The header and source code are generated based on the Rapid Prototyping Scenario describing the bypass points and the RPT hooks.

<span id="page-333-0"></span>1

1

0..1

1

1

**Table 3.197: Generate Rapid Prototyping Wrapper**

334 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-334-0"></span>**3.4.2 Work Products**

0..\*

0..\*

VFB Composition Component

System Constant Value Set

Predefined Variant

Evaluated Variant Set

Postbuild Variant Set

0..1

0..1

«aggregation»

«aggregation»

0..\*

«aggregation»

«aggregation»

<span id="page-334-1"></span>**3.4.2.1 Delivered Atomic Software Components**

VFB Atomic Software Component

«aggregation»

VFB Interfaces

«aggregation»

1..\*

0..\*

«aggregation»

0..\*

«aggregation»

Software Component Internal Behavior

0..\*

0..\*

«aggregation»

Delivered Atomic Software Components

«aggregation»

Atomic Software Component Source Code

0..\*

«aggregation»

0..1 «aggregation»

**Figure 3.102: Delivered Atomic Software Components**

335 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Software Component Documentation

0..\*

Atomic Software Component Implementation

«aggregation»

0..\*

«aggregation»

Software Component to BSW Mapping

0..\*

Consistency Needs Alias Name Set Partial Flat Map

0..1 «aggregation»

«aggregation»

AUTOSAR CP R23-11

Application Header File

1..\*

«aggregation»

VFB Data Type

0..\*

«aggregation»

VFB Modes VFB Types Mapping Set

0..\*

«aggregation»

Component RTE Prebuild Configuration Header

«aggregation»

0..\* «aggregation»

0..\* «aggregation»

0..\* «aggregation»

0..\*

Atomic Software Component Object Code

> Library Object Code

Software Component Timing

Software Component Data Types Header

1..\* «aggregation»

*Deliverable* **Delivered Atomic Software Components**

Implementation Description.

the sense of the VFB).

*Relation Type Related Element Mult. Note*

Aggregates [Application Header File](#page-341-1) 1..\*

[Types Header](#page-342-2)

[Component](#page-241-1)

Aggregates [Evaluated Variant Set](#page-183-2) 0..1 Aggregates [Partial Flat Map](#page-340-2) 0..1 Aggregates [Postbuild Variant Set](#page-186-3) 0..1

[Component Implementation](#page-338-1)

[Component Object Code](#page-343-3)

[Component Source Code](#page-343-2)

[Configuration Header](#page-342-3)

Aggregates [Library Object Code](#page-378-3) 0..\* Aggregates [Predefined Variant](#page-187-2) 0..\*

[Documentation](#page-339-2)

[Internal Behavior](#page-336-1)

Aggregates [Software Component Data](#page-342-2)

Aggregates [VFB Atomic Software](#page-241-1)

Aggregates [Atomic Software](#page-338-1)

Aggregates [Atomic Software](#page-343-3)

Aggregates [Atomic Software](#page-343-2)

Aggregates [Component RTE Prebuild](#page-342-3)

Aggregates [Software Component](#page-339-2)

Aggregates [Software Component](#page-336-1)

Aggregates [Software Component](#page-339-3)

Aggregates [VFB Composition](#page-237-1)

[Timing](#page-339-3)

Aggregates [System Constant Value Set](#page-189-2) 0..\*

[Component](#page-237-1)

Aggregates [Software Component to BS](#page-340-3) [W Mapping](#page-340-3)

*Kind* Delivered

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products *Brief Description* Delivery of a set of AtomicSoftwareComponents including their Implementation.

*Description* Complete description of a set of AtomicSoftwareComponents including Implementation (still

<span id="page-335-0"></span>standalone, not yet mapped to a specific ECU). The source or object code files are referred by the

The Atomic Software Components that make up the delivery may or may not form a composition (in

Note that the VFB descriptions of the components, compositions and the used interfaces are part of the deliverable too in order to describe the delivered components completely. However, depending on the use case, these parts could have been predefined and were treated as "readonly" during the

In case of RTE generation a mapping set between Application and Implementation Data Types shall

The delivery can optionally also contain variants (an Evaluated Variant Set and the related artifacts).

components.

0..\* If the delivery contains only VFB NvBlock Software

0..\* If the delivery contains only VFB NvBlock Software

0..\* In case the delivered atomic components make up one or more VFB Compositions, the composition description(s) shall be included in the delivery.

Components, the Internal Behavior is optional since it is

code is generated as part of the RTE.

group of DataPrototypes.

needed only in special cases.

Components, no implementation is contained as the

component development. The same holds (optionally) for the Internal Behavior(s).

1..\*

1..\*

0..\*

0..\*

0..\*

Aggregates [Consistency Needs](#page-344-3) 0..\* Correlation between a group of RunnableEntitys and a

0..\*

0..\*

0..\*

5

336 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Aggregates [Alias Name Set](#page-182-4) 0..1 Alias names valid in the context of the delivered

be included if Application Data Types are used. A Timing Model is included optionally.

1..\* Complete description of a set of AtomicSoftware

descriptions on this ECU

descriptions on this ECU

delivered software components.

<span id="page-336-1"></span>Function Model.

describes the RTE relevant aspects of a component, i.e. the runnable entities and the events they respond to. It is used to generate the RTE but also as input for parts of the basic software

generation (AUTOSAR Services). The Internal Behavior (i.e. the XML description) can only be used

0..\* If the delivery contains only VFB NvBlock Software

needed only in special cases.

Components, the Internal Behavior is optional since it is

object code files)

Components including implementation (incl. source or

• References to all component implementation

• SwcInternalBehavior (for example to map the runnables to tasks) which was used in the contract phase of the software components on this ECU

• References to all component implementation

Meth.bindingTime = SystemDesignTime

• SwcInternalBehavior which was used in the contract phase of the software components on this ECU • (optional) Software Component to BSW Mapping

4

0..\*

Consumed by [Define Alias Names](#page-174-1) 0..1 Needed for definition of alias names in the scope of

Consumed by [Create MC Function Model](#page-404-1) 0..\* The component model may be used to derive an MC

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products *Brief Description* Description of the InternalBehavor: It describes the RTE relevant aspects of a component, for example the runnable entities and the events they respond to. *Description* Description of the Internal Behavor. The Internal Behavior of an Atomic Software Component

together with an Atomic Software Component Type to which it is related.

1

5

337 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 3.198: Delivered Atomic Software Components**

*Deliverable* **Delivered Atomic Software Components**

Aggregates [VFB Interfaces](#page-246-2) 0..\* Aggregates [VFB Modes](#page-250-1) 0..\* Aggregates [VFB Types](#page-247-1) 0..\*

[Software](#page-62-4)

Consumed by [Integrate Software for ECU](#page-96-0) 1..\*

<span id="page-336-0"></span>**3.4.2.2 Software Component Internal Behavior**

*Relation Type Related Element Mult. Note*

[Component Internal](#page-316-2)

*Artifact* **Software Component Internal Behavior**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Define Atomic Software](#page-316-2)

[Components](#page-335-0)

[Behavior](#page-316-2)

Consumed by [Configure RTE](#page-388-1) 1..\* Required input:

Consumed by [Generate RTE](#page-406-0) 1..\* Required input:

Aggregates [VFB Data Type Mapping](#page-249-1) [Set](#page-249-1)

Produced by [Develop Application](#page-62-4)

4

1

1

1

1

1

1..\*

1..\*

Consumed by [Define Partial Flat Map](#page-317-1) 0..\* Refer to parameter and variables defined in the Internal

**Table 3.199: Software Component Internal Behavior**

338 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Define Consistency Needs](#page-332-1) 1..\* Runnables the consistency is defined for.

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Behavior of one or more Atomic Software Components.

0..\* This input is required to collect the requirements for the NvBlockNeeds from the using application software.

*Artifact* **Software Component Internal Behavior**

[Component Safety](#page-58-1) [Information](#page-58-1)

[Component Timing](#page-318-1)

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-325-0)

[Header File in Vendor Mode](#page-323-1)

Consumed by [Define Software](#page-58-1)

Consumed by [Define Software](#page-318-1)

Consumed by [Generate Atomic Software](#page-321-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate Component](#page-325-0)

Consumed by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Consumed by [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Consumed by [Refine Rapid Prototyping](#page-418-1) [Scenario](#page-418-1)

Consumed by [Define Rapid Prototyping](#page-268-1) [Scenario](#page-268-1)

Consumed by [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Consumed by [Define VFB NvBlock](#page-222-1)

Use meta model element

Consumed by [Select Software Component](#page-264-1)

[Implementation](#page-264-1)

[Software Component](#page-222-1)

[SwcInternalBehavior](#page-458-0) 1

<span id="page-338-0"></span>**3.4.2.3 Atomic Software Component Implementation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Description* Description of an implementation for a single Atomic Software Component. It is possible to have

Produced by [Create Service Component](#page-394-1) 1 In order to generate the RTE, one needs to create a

Produced by [Measure Resources](#page-417-1) 0..\* Add extensions to the Implementation Description.

1

1..\*

**Table 3.200: Atomic Software Component Implementation**

339 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\* MemorySections:

<span id="page-338-1"></span>several different implementations for the same Software Component Internal Behavior, but only one implementation can be mapped to a particular ECU. In general, this XML artifact relates to one particular version of the code. It contains the version information as defined by the vendor. An implementation description may depend on several non-AUTOSAR artifacts, especially its own code files (source or object) but also required libraries, generator tools etc. These dependencies are not described by direct references to files (because this might be ambiguous), but by referring entries in the container catalog of the General Deliverable which contains the implementation artifacts. Such a reference is described via the metamodel element AutosarEngineeringObject (refer to document ID 202 FO\_TPS\_GenericStructureTemplate for further description). This allows among

For more information on the content of the implmementation description refer to document ID 89

0..\* If the delivery contains only VFB NvBlock Software

code is generated as part of the RTE.

Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = PostBuild

1 Meth.bindingTime = SystemDesignTime

Atomic Software Component.

1 MemorySections: MemorySections defined for an

Meth.bindingTime = SystemDesignTime

Implementation Description.

Components, no implementation is contained as the

kind of dummy Implementation element for the Service Component, however this should not be filled with descriptive elements, e.g. resource consumption, as these are already defined by the Basic Software Module

*Brief Description* Description of an implementation for a single Atomic Software Component.

other things to refer to a particular version of an artifact.

CP\_TPS\_BSWModuleDescriptionTemplate.

*Artifact* **Atomic Software Component Implementation**

*Relation Type Related Element Mult. Note*

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

[Resources](#page-330-1)

[Mapping Header](#page-181-0)

[Implementation](#page-264-1)

[Allocation](#page-177-1)

[Header File in Vendor Mode](#page-323-1)

Implementation 1

In/out [Measure Component](#page-330-1)

Consumed by [Generate Component](#page-323-1)

Consumed by [Generate SWC Memory](#page-181-0)

Consumed by [Select Software Component](#page-264-1)

Consumed by [Configure Memmap](#page-177-1)

Use meta model element

[Components](#page-335-0)

<span id="page-339-0"></span>**3.4.2.4 Software Component Documentation**

*Brief Description* Documentation dedicated to a Software Component.

*Relation Type Related Element Mult. Note*

[Software Component](#page-320-1)

Documentation 1

*Brief Description* Software Component's TimingDescription and TimingConstraints

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

aggregeted by a specific software component.

*Description* Documentation of a dedicated Software Component. This documentation is following the ASAM

0..\*

1

<span id="page-339-3"></span>1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

InternalBehavior of the AtomicSWComponentType.

Components in the CompositionSWComponentType.

*Description* TimingDescription and TimingConstraints of a software component. A software component can

0..\*

1

0..1

**Table 3.202: Software Component Timing**

340 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

either be of type AtomicSWComponentType or CompositionSWComponentType.

In the former case, the SwcTiming allows to describe timing description and constraints for the

0..1 Meth.bindingTime = SystemDesignTime

In the latter case, timing descriptions and constraints can be defined for all Atomic Software

**Table 3.201: Software Component Documentation**

<span id="page-339-2"></span>FSX standard. In this documentation, you will find the SW Feature definition and description which define the physical functionality of the Swc, the SW test description which will contains suggestions and hints for the test of the software functionality of the Swc, the SW calibration notes which will give calibration instructions and hints for a calibration engineer, some maintenance, diagnosis and CARB notes which will bring general information, on the maintenance diagnosis and CARB issues on the Swc. For other description not listed previously, some notes (chapters) are left free for that. This artifact may also contain standalone documentation (meta-class Documentation) not

*Artifact* **Software Component Documentation**

*Kind* AUTOSAR XML

Use meta model element

Use meta model element

Aggregated by [Delivered Atomic Software](#page-335-0)

In/out [Add Documentation to the](#page-320-1)

[Components](#page-335-0)

SwComponent Documentation

<span id="page-339-1"></span>**3.4.2.5 Software Component Timing**

*Artifact* **Software Component Timing**

*Kind* AUTOSAR XML

Produced by [Define Software](#page-318-1)

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Consumed by [Measure Component](#page-330-1)

Use meta model element

[Components](#page-335-0)

Consumed by [Define System Timing](#page-263-1) 0..1

[Resources](#page-330-1)

[Component Timing](#page-318-1)

SwcTiming 1

<span id="page-340-0"></span>**3.4.2.6 Software Component to BSW Mapping**

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

SwcBswMapping 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Brief Description* Desribes how to map a software component to basic software elements (required in special cases

*Description* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

<span id="page-340-3"></span>0..\*

1

Consumed by [Generate RTE](#page-406-0) 0..\* This input is explicitly stated because the mapping may

**Table 3.203: Software Component to BSW Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

calibration. It has to be integrated into the System Flat Map.

*Description* The Partial Flat Map pre-defines Flat Map entries in the context of delivered software components.

0..1

5

341 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-340-2"></span>This allows the component developer to specify names of data instances for measurement and

For more information on the Flat Map concept refer to artifact System Flat Map in the system

Produced by [Create Service Component](#page-394-1) 0..1 Meth.bindingTime = SystemDesignTime

generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components

Components.

0..1 If a Software Component is mapped to a BSW module

be created during ECU integration and thus is not necessarily part of the Delivered Atomic Software

Meth.bindingTime = SystemDesignTime

0..1 Optional input in order to refer to unique names defined in component or composition context.

description, this input is optionally needed already in the contract phase in order to ensure that the generated prototypes for runnables are consistent with the definitions in Software Component and BSW. Meth.bindingTime = SystemDesignTime

and Complex Driver Components by the RTE and the BSW scheduling mechanisms.

*Artifact* **Software Component to BSW Mapping**

only).

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Consumed by [Generate Atomic Software](#page-321-1)

[Components](#page-335-0)

*Kind* AUTOSAR XML

Use meta model element

*Brief Description*

<span id="page-340-1"></span>**3.4.2.7 Partial Flat Map**

*Artifact* **Partial Flat Map**

*Kind* AUTOSAR XML

domain.

[Components](#page-335-0)

Produced by [Define Partial Flat Map](#page-317-1) 1

Aggregated by [Delivered Atomic Software](#page-335-0)

Consumed by [Add Documentation to the](#page-320-1)

*Relation Type Related Element Mult. Note*

[Software Component](#page-320-1)

0..\* If Partial Flat Maps were delivered along with software

i.e. without needing the System Flat Map.

0..\* If Partial Flat Maps were delivered along with software components, they must be integrated into the System

flat maps are merged.

or System Extract.

flat maps are merged.

Flat Map:

components referring only to ECU internal information, they may be integrated into the ECU Flat Map directly,

• The instance refs used in a partial flat map must be taken over and adjusted to the context ECU Extract. • Name conflicts have to be resolved if several partial

• The instance refs used in a partial flat map must be taken over and adjusted to the context of the System

• Name conflicts have to be resolved if several partial

4

<span id="page-341-1"></span>**Table 3.204: Partial Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products *Brief Description* Header generated for an AtomicSoftwareComponentType in the RTE contract phase.

components is routed through this header.

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

*Description* Header generated for an AtomicSoftwareComponentType in the RTE contract phase. It represents

1..\*

Consumed by [Compile ECU Source Code](#page-411-1) 1..\* Meth.bindingTime = CodeGenerationTime

**Table 3.205: Application Header File**

342 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

the complete source-code interface between the component code and RTE (calls into the RTE as well as prototypes called by the RTE). All communication of the component code with other

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

*Artifact* **Partial Flat Map** Consumed by [Generate or Adjust ECU](#page-302-1) [Flat Map](#page-302-1)

Consumed by [Generate or Adjust System](#page-258-1) [Flat Map](#page-258-1)

<span id="page-341-0"></span>**3.4.2.8 Application Header File**

*Artifact* **Application Header File**

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Generate Atomic Software](#page-321-1)

Consumed by [Compile Atomic Software](#page-327-1)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

[Components](#page-335-0)

[Component](#page-327-1)

*Kind* Source Code

[FlatMap](#page-451-1) 1

Use meta model element

<span id="page-342-0"></span>**3.4.2.9 Software Component Data Types Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products *Brief Description* Software Component Data Types Header provided by the RTE in the contract phase.

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

**Table 3.206: Software Component Data Types Header**

*Brief Description* Generated header file used to resolve the prebuild variants in the prebuild RTE contract phase for an

*Description* Generated header file used to resolve the prebuild variants of a software component in the prebuild

<span id="page-342-3"></span>0..\*

**Table 3.207: Component RTE Prebuild Configuration Header**

343 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

RTE contract phase. Contains macros which resolve the variants when compiled with the module

1 Meth.bindingTime = PreCompileTime

0..1 Meth.bindingTime = PreCompileTime

*Description* Software Component Data Types Header provided by the RTE in the contract phase. This includes

<span id="page-342-2"></span>1..\*

data types, which were declared as part of the SWC description but not used in any ports or data

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

*Artifact* **Software Component Data Types Header**

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Header File in Vendor Mode](#page-323-1)

<span id="page-342-1"></span>**3.4.2.10 Component RTE Prebuild Configuration Header**

*Artifact* **Component RTE Prebuild Configuration Header**

and the generated RTE.

*Relation Type Related Element Mult. Note*

elements.

[Components](#page-335-0)

[Component](#page-327-1)

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Generate Atomic Software](#page-321-1)

Produced by [Generate Component](#page-323-1)

Consumed by [Compile Atomic Software](#page-327-1)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

SWC.

*Kind* Bound Source Code

Produced by [Generate Component](#page-325-0)

Consumed by [Compile Atomic Software](#page-327-1)

Aggregated by [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

[Component](#page-327-1)

[Prebuild Data Set](#page-325-0)

*Kind* Source Code

<span id="page-343-0"></span>**3.4.2.11 Atomic Software Component Source Code**

*Brief Description* Source code implementing an Atomic Software Component Type

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

<span id="page-343-3"></span>0..\*

1

**Table 3.209: Atomic Software Component Object Code**

344 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Generate ECU Executable](#page-413-1) 0..\* Meth.bindingTime = CompileTime

input).

*Description* Source code implementing an Atomic Software Component Type. In general it is independent from

<span id="page-343-2"></span>0..\*

**Table 3.208: Atomic Software Component Source Code**

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 The object file should include both code of the SWC and the E2E Protection Wrapper code (if present as an

Meth.bindingTime = CompileTime

*Artifact* **Atomic Software Component Source Code**

*Relation Type Related Element Mult. Note*

<span id="page-343-1"></span>**3.4.2.12 Atomic Software Component Object Code**

*Artifact* **Atomic Software Component Object Code**

*Description* Object Code of an Atomic Software Component.

*Relation Type Related Element Mult. Note*

an ECU.

[Components](#page-335-0)

[Component](#page-327-1)

[ECU context](#page-331-1)

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Consumed by [Compile Atomic Software](#page-327-1)

Consumed by [Re-compile Component in](#page-331-1)

*Kind* Source Code

*Brief Description*

*Kind* Object Code

Aggregated by [Delivered Atomic Software](#page-335-0)

Produced by [Compile Atomic Software](#page-327-1)

Consumed by [Measure Component](#page-330-1)

[Components](#page-335-0)

[Component](#page-327-1)

[Resources](#page-330-1)

<span id="page-344-4"></span>1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

<span id="page-344-5"></span>1 Meth.bindingTime = CompileTime

<span id="page-344-0"></span>**3.4.2.13 Optimized Application Header File**

*Brief Description* Optimized application header file for a software component.

*Relation Type Related Element Mult. Note*

[Header File in Vendor Mode](#page-323-1)

<span id="page-344-1"></span>**3.4.2.14 Optimized Software Component Object Code**

*Artifact* **Optimized Software Component Object Code**

*Relation Type Related Element Mult. Note*

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Description* Application header file for a software component optimized by the RTE in vendor mode.

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products *Brief Description* The object code of a software component compiled with ECU specific optimizations. *Description* The object code of a software component compiled with ECU specific optimizations.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Description* A ConsistencyNeed describes the correlation between a group of RunnableEntitys and a group of DataPrototypes with the intended purpose to describe the need for • Stable data during the execution of a group of RunnableEntitys.

Runnables and DataPrototypes can be distributed over several artifacts.

5

345 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-344-3"></span>• Coherent data consumption and propagation for a group of DataPrototypes.

The information can be defined first time at the design of an Atomic Software Component but can be added as well if Compositions are created. In order to allow incremental development the groups of

**Table 3.210: Optimized Application Header File**

**Table 3.211: Optimized Software Component Object Code**

*Artifact* **Optimized Application Header File**

*Kind* Source Code

*Kind* Object Code

Produced by [Re-compile Component in](#page-331-1)

<span id="page-344-2"></span>**3.4.2.15 Consistency Needs**

*Artifact* **Consistency Needs**

*Brief Description*

*Kind*

[ECU context](#page-331-1)

Produced by [Generate Component](#page-323-1)

Consumed by [Re-compile Component in](#page-331-1)

[ECU context](#page-331-1)

4

Aggregated by [VFB System](#page-233-0) 1 Correlation between a group of RunnableEntitys and a

In/out [Define Consistency Needs](#page-332-1) 1 The description of the correlation between a group of

**Table 3.212: Consistency Needs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Description* This header replaces the RTE API in order to allow to read and modify inputs and outputs of the

<span id="page-345-2"></span>1

0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Work Products

*Description* A piece of code that is placed between software components and the RTE in order to provide rapid

<span id="page-345-3"></span>1

0..1

**Table 3.214: Rapid Prototyping Wrapper Source Code**

346 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

prototyping functionality. This code allows to encapsulate the SWC to bypass into the rapid prototyping component and may be implemented ad as a complex device driver and/or integration

**Table 3.213: Rapid Prototyping Wrapper Header File**

original SWC as well as to control execution of the original (and prototype) runnable.

group of DataPrototypes.

group of DataPrototypes.

0..\* Correlation between a group of RunnableEntitys and a

RunnableEntitys and a group of DataPrototypes. In order to allow incremental development and refinement the Consistency Needs artifact is also used as an input.

*Artifact* **Consistency Needs**

Use meta model element

*Brief Description*

*Brief Description*

*Kind* Source Code

Produced by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

Consumed by [Compile Atomic Software](#page-327-1)

[Component](#page-327-1)

Aggregated by [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

ConsistencyNeeds 1

<span id="page-345-0"></span>**3.4.2.16 Rapid Prototyping Wrapper Header File**

*Relation Type Related Element Mult. Note*

<span id="page-345-1"></span>**3.4.2.17 Rapid Prototyping Wrapper Source Code**

*Artifact* **Rapid Prototyping Wrapper Source Code**

*Relation Type Related Element Mult. Note*

code.

Produced by [Generate Rapid Prototyping](#page-333-0) [Wrapper](#page-333-0)

Consumed by [Compile Atomic Software](#page-327-1)

[Component](#page-327-1)

*Kind* Source Code

*Artifact* **Rapid Prototyping Wrapper Header File**

<span id="page-346-0"></span>**3.4.3 Tools**

*Kind*

<span id="page-346-1"></span>**3.4.3.1 Component API Generator Tool**

*Tool* **Component API Generator Tool**

<span id="page-346-3"></span>RTE layer.

*Relation Type Related Element Mult. Note*

[Component Contract](#page-321-1) [Header Files](#page-321-1)

[Prebuild Data Set](#page-360-2)

[Prebuild Data Set](#page-325-0)

[Header File in Vendor Mode](#page-323-1)

ments refer to [\[11,](#page-18-10) CP TPS BSW Module Description Template].

[Header Files](#page-353-1)

Used [Generate Atomic Software](#page-321-1)

Used [Generate BSW Module](#page-360-2)

Used [Generate Component](#page-323-1)

Used [Generate Component](#page-325-0)

<span id="page-346-2"></span>**3.5 Basic Software**

Used [Generate BSWM Contract](#page-353-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::Guidance

*Description* This guidance represents the so-called contract phase of the RTE generation process.

headers of a single Software Component or BSW module.

1

1

1

1

1

**Table 3.215: Component API Generator Tool**

This chapter contains the definition of work products and tasks used for the development of Basic Software modules. For the definition of the relevant meta-model ele-

347 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Brief Description* Generates the software component contract header used to connect the software component to the

• SWC Contract phase - a limited set of information about a component, principally the AUTOSAR Interface definitions and the internal behavior, is used to create an application header file for a component type. The application header file defines the "contract" between component and RTE. • BSW Contract phase - a similar use case for a BSW module in order to generate the module interlink header files, which are used to interface between the module and the BSW Scheduler. • Additional phases - for SWS and BSW as well - are used to bind pre-build variants in the contract

BSW Types

Define BSW Types

<span id="page-347-2"></span>**Figure 3.103: Define BSW Types**

*Description* A data type is typically based on elements standardized by AUTOSAR, therefore BSW Standard

1

**Table 3.216: Define BSW Types**

348 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

Package appears as a mandatory input.

*Brief Description* Define data types for usage within the Basic Software.

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Designer](#page-190-0) 1

[Developer](#page-190-1)

Consumes [BSW Standard Package](#page-361-0) 0..1 In/out [BSW Types](#page-370-3) 1

0..1

Basic Software Designer Basic Software Module Developer

«performs»

«inoutput»

<span id="page-347-0"></span>**3.5.1 Tasks**

<span id="page-347-1"></span>**3.5.1.1 Define BSW Types**

BSW Standard Package

*Task Definition* **Define BSW Types**

Performed by [Basic Software Module](#page-190-1)

0..1 «input»

Basic Software Entries

Basic Software Module Developer

<span id="page-348-0"></span>**3.5.1.2 Define BSW Entries**

BSW Types

1

«input»

0..1

BSW Standard Package

*Task Definition* **Define BSW Entries**

Performed by [Basic Software Module](#page-190-1)

*Description*

Define BSW Entries

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Designer](#page-190-0) 1

[Developer](#page-190-1)

Consumes [BSW Types](#page-370-3) 1 Consumes [BSW Standard Package](#page-361-0) 0..1 Produces [Basic Software Entries](#page-371-3) 1

*Brief Description* Define BswEntries (= function signatures) for usage within the Basic Software.

1

«input»

«performs»

0..1

<span id="page-348-1"></span>**Figure 3.104: Define BSW Entries**

1

**Table 3.217: Define BSW Entries**

349 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

Basic Software Designer

«output» 1

Basic Software Module Developer

«output» 1

<span id="page-349-0"></span>**3.5.1.3 Define BSW Interfaces**

BSW Types

«input» 0..1

*Task Definition* **Define BSW Interfaces**

Performed by [Basic Software Module](#page-190-1)

Produces [Basic Software Module](#page-371-2)

1

«input»

«input»

BSW Standard Package

Basic Software Entries

1

Define BSW Interfaces

«input»

<span id="page-349-1"></span>**Figure 3.105: Define BSW Interfaces**

*Description* Define the interfaces for a particular BSW Module or BSW cluster as part of the BSW Module

1

1

**Table 3.218: Define BSW Interfaces**

350 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Brief Description* Define the interfaces for a single BSW Module.

*Relation Type Related Element Mult. Note*

extensions.

Performed by [Basic Software Designer](#page-190-0) 1

[Developer](#page-190-1)

Consumes [BSW Types](#page-370-3) 1 Consumes [Basic Software Entries](#page-371-3) 1 Consumes [BSW Standard Package](#page-361-0) 0..1 Consumes [ECU Resources Description](#page-280-1) 0..1

[Description](#page-371-2)

0..1

1

0..1

«performs»

Basic Software Designer

ECU Resources Description

Description. This includes an abstraction of the required and provided C-functions, as well as triggers and modes. Note that this task also exists for modules standardized by AUTOSAR, as it may be required to decide on optional or alternative elements and to add allowed project specific

«performs»

AUTOSAR CP R23-11

Basic Software Module Description

<span id="page-350-1"></span>BSW Module Vendor-Specific Configuration Parameter Definition

Basic Software Module Developer

0..1

<span id="page-350-0"></span>**3.5.1.4 Define Vendor Specific Module Definition**

Basic Software Designer

AUTOSAR Standardized ECU Configuration Parameter Definition

*Task Definition* **Define Vendor Specific Module Definition**

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Designer](#page-190-0) 0..1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

[Developer](#page-190-1)

Performed by [Basic Software Module](#page-190-1)

Produces [BSW Module Vendor-](#page-370-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

*Brief Description*

Define Vendor Specific Module Definition

**Figure 3.106: Define Vendor Specific Module Definition**

0..1

1

1

**Table 3.219: Define Vendor Specific Module Definition**

351 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<sup>1</sup> «input» «output» <sup>1</sup>

«performs»

0..1

«performs»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Description* Define the Vendor Specific Module Definition (=Configuration Parameters).

Basic Software Designer

«output» 1

<span id="page-351-0"></span>**3.5.1.5 Define BSW Behavior**

0..1

BSW Standard Package

Basic Software Module Description

1

*Task Definition* **Define BSW Behavior**

Consumes [Basic Software Module](#page-371-2)

Produces [Basic Software Module](#page-372-3)

«input»

*Relation Type Related Element Mult. Note*

Performed by [Basic Software Designer](#page-190-0) 1

[Description](#page-371-2)

Consumes [BSW Standard Package](#page-361-0) 0..1

[Internal Behavior](#page-372-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Define the BSW Behavior related to a BSW Module Description.

«input»

Define BSW Behavior

<span id="page-351-1"></span>**Figure 3.107: Define BSW Behavior**

*Description* Define the BSW Behavior related to a BSW Module Description. This task is required during BSW

1

1

**Table 3.220: Define BSW Behavior**

352 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

module development in order to be able to generate the API to the BSW Scheduler. In addition, local data (variables or parameters) may be defined during this task in order to use the AUTOSAR data

type system for module local data and to generate measurement & calibration support.

1

«performs»

AUTOSAR CP R23-11

Basic Software Module Internal Behavior

Basic Software Module Developer

<span id="page-352-1"></span>Define BSW Module Timing

**Figure 3.108: Define BSW Module Timing**

*Brief Description* Define BSWModuleTiming (TimingDescription and TimingConstraints) for the Internal Behavior

*Description* Define BSWModuleTiming (TimingDescription and TimingConstraints) for the Internal Behavior

1

1

1

**Table 3.221: Define BSW Module Timing**

353 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1 1 «input» «output» 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

(BSWModuleEntities) of a BSW module

(BSWModuleEntities) of a BSW module

*Relation Type Related Element Mult. Note*

«performs»

Basic Software Module Timing

<span id="page-352-0"></span>**3.5.1.6 Define BSW Module Timing**

Basic Software Module Internal

*Task Definition* **Define BSW Module Timing**

Performed by [Basic Software Module](#page-190-1)

Consumes [Basic Software Module](#page-372-3)

Produces [Basic Software Module](#page-374-3) [Timing](#page-374-3)

[Developer](#page-190-1)

[Internal Behavior](#page-372-3)

Behavior

Basic Software Module Interlink Header

Basic Software Module Developer

Basic Software Interlink Types Header

1

<span id="page-353-0"></span>**3.5.1.7 Generate BSW Contract Header Files**

«input»

«input»

1

Basic Software Module Internal Behavior

«input» 1

Basic Software Module Implementation Description

Performed by [Basic Software Module](#page-190-1)

Consumes [Basic Software Module](#page-371-2)

Consumes [Basic Software Module](#page-372-2)

Consumes [Basic Software Module](#page-372-3)

Produces [Basic Software Interlink](#page-376-4)

Produces [Basic Software Module](#page-375-3)

Used tool [Component API Generator](#page-346-3) [Tool](#page-346-3)

[Developer](#page-190-1)

[Description](#page-371-2)

[Internal Behavior](#page-372-3)

Consumes [BSW Standard Package](#page-361-0) 0..1

[Types Header](#page-376-4)

[Interlink Header](#page-375-3)

*Task Definition* **Generate BSWM Contract Header Files**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

Meth.bindingTime = CodeGenerationTime

*Brief Description* Generate Basic Softwaree Module Contract Header Files

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

1

Basic Software Module Description

Generate BSWM Contract Header Files

«input»

1

«used tool»

**Figure 3.109: Generate BSW Contract Header Files**

*Description* Generate the header files needed for a BSW module as part of the so-called "contract phase".

1

1

**Table 3.222: Generate BSWM Contract Header Files**

354 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSW Standard Package

0..1

«performs»

«output»

«output» <sup>1</sup>

<span id="page-353-1"></span>Component API Generator Tool

These headers will allow to link the module lateron with the RTE (namely the BSW Scheduler).

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

<span id="page-354-0"></span>**3.5.1.8 Implement a BSW Module**

Basic Software Module Internal

1

«input»

Behavior

«input» 1

Basic Software Module Description

«input»

«input»

Basic Software Module Interlink

1

1

Basic Software Interlink Types Header

Header

Implement a BSW Module

1

«input»

0..1

«input»

ECU Resources Description

«input» 0..1

Basic Software Module Timing

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

generation or further processing of the code. Meth.bindingTime = CodeGenerationTime

0..1

«input»

Standard Header Files

*Task Definition* **Implement a BSW Module**

task.

Performed by [Basic Software Module](#page-190-1)

[Developer](#page-190-1)

*Brief Description* Implement the source code of a BSW module.

*Relation Type Related Element Mult. Note*

«input»

1

<span id="page-354-1"></span>Library Header Files

**Figure 3.110: Implement a BSW Module**

*Description* Implement the source code of a BSW module. This task is not described by AUTOSAR completely,

1

5

355 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

In addition to the code, this task also produces the necessary XML descriptions.

Optionally, a build action manifest may be created or modified in order to be used for code

but included for completeness of the AUTOSAR use cases. Note that specification of an AUTOSAR standard module imposes several requirements, e.g. the inclusion of certain header files, onto this

0..1

«output»

«output»

BSW Standard Package

«performs»

AUTOSAR CP R23-11

Basic Software Module Core Header

Basic Software Module Developer

Basic Software Module Core Source Code

Basic Software Module Implementation Description

Build Action

Custom Transformer Manifest

«output»

«output»

«output»

0..1

0..1

1

1

0..1

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

Action Manifest.

Basic Software Module Developer

«output» 1

0..1 The creation of source code is optional, since it might be generated completely in a later step based on the Build

Meth.bindingTime = CodeGenerationTime

BSW Module Generator

4

Consumes [Standard Header Files](#page-187-3) 1 Meth.bindingTime = CodeGenerationTime

Consumes [ECU Resources Description](#page-280-1) 0..1 Meth.bindingTime = SystemDesignTime Consumes [Library Header Files](#page-378-2) 0..1 Meth.bindingTime = CodeGenerationTime

**Table 3.223: Implement a BSW Module**

Develop BSW Module Generator

**Figure 3.111: Develop BSW Module Generator**

356 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

*Task Definition* **Implement a BSW Module** Consumes [Basic Software Interlink](#page-376-4)

Consumes [Basic Software Module](#page-371-2)

Consumes [Basic Software Module](#page-375-3)

Consumes [Basic Software Module](#page-372-3)

Consumes [Basic Software Module](#page-374-3) [Timing](#page-374-3)

Produces [Basic Software Module](#page-374-2)

Produces [Basic Software Module](#page-372-2)

Produces [Basic Software Module](#page-375-2)

[Types Header](#page-376-4)

[Description](#page-371-2)

[Interlink Header](#page-375-3)

[Internal Behavior](#page-372-3)

Consumes [BSW Standard Package](#page-361-0) 0..1

[Core Header](#page-374-2)

Produces [Build Action Manifest](#page-373-1) 0..1 Produces [Custom Transformer](#page-379-4) 0..1

<span id="page-355-0"></span>**3.5.1.9 Develop BSW Module Generator**

BSW Standard Package

BSW Module Vendor-Specific Configuration Parameter Definition

0..\* «input»

1 «input»

[Core Source Code](#page-375-2)

[Implementation Description](#page-372-2)

Basic Software Module Internal

1

Library Description

Basic Software Module Implementation Description

Library Object Code

1

1

Library Header Files

Behavior

1

«output» 1

«output»

«output»

**Figure 3.112: Create Library**

357 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

*Task Definition* **Develop BSW Module Generator**

[Developer](#page-190-1)

Consumes [BSW Standard Package](#page-361-0) 1

Produces [BSW Module Generator](#page-368-3) 1

BSW Standard Package

1

1

0..1

«performs»

«performs»

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

Performed by [Basic Software Module](#page-190-1)

Consumes [BSW Module Vendor-](#page-370-2)

<span id="page-356-0"></span>**3.5.1.10 Create Library**

«input»

Create Library

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

<span id="page-356-1"></span>1

0..\*

**Table 3.224: Develop BSW Module Generator**

Basic Software Module Developer

«output»

ECU Integrator

*Description* Develop a generator for one or more BSW modules. *Relation Type Related Element Mult. Note*

*Task Definition* **Create Library**

Performed by [Basic Software Module](#page-190-1)

Produces [Basic Software Module](#page-372-2)

Produces [Basic Software Module](#page-372-3)

[Developer](#page-190-1)

Performed by [ECU Integrator](#page-191-0) 1

[Internal Behavior](#page-372-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

to be able to link the other two XML artifacts. Meth.bindingTime = CodeGenerationTime

*Description* Create a non-standardized library to be used within an EcuInstance. The task is the same for the

1

Consumes [BSW Standard Package](#page-361-0) 1 Used for standard types and specifications.

Produces [Library Description](#page-377-1) 1 Meth.bindingTime = CodeGenerationTime Produces [Library Header Files](#page-378-2) 1 Meth.bindingTime = CodeGenerationTime Produces [Library Object Code](#page-378-3) 1 Meth.bindingTime = CodeGenerationTime

**Table 3.225: Create Library**

358 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-357-0"></span>basic software and application level, but it is considered as a basic software task because no VFB resp. RTE abstraction is used. The output includes source code, header file and XML descriptions of the interfaces and of the implementation. A "dummy" BSW Behavior must be created too in order

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

*Brief Description* Create a library to be used within an EcuInstance.

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

Compile BSW Core Code

«input»

**Figure 3.113: Compile BSW Core Code**

*Description* Compile the source code of a BSW modue without ECU specific configurations. This task is mainly

1

5

359 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [BSW Types](#page-370-3) 1 Meth.bindingTime = CodeGenerationTime

Build Action Manifest

used to describe the use cases of BSW development for object code delivery. The output will only represent the "core code". During ECU integration, additional generated code may be added per

1 Meth.bindingTime = PreCompileTime

1 Meth.bindingTime = CodeGenerationTime

0..1

Library Header

0..1

«input»

Files Basic Software

«performs»

«used tool»

«output» <sup>1</sup>

<span id="page-358-0"></span>**3.5.1.11 Compile BSW Core Code**

Basic Software Module Core Source Code

Basic Software Module Interlink Header

1

1

Standard Header Files

> Basic Software Interlink Types Header

*Task Definition* **Compile BSW Core Code**

Performed by [Basic Software Module](#page-190-1)

Consumes [Basic Software Interlink](#page-376-4)

Consumes [BSW RTE Prebuild](#page-376-5)

[Developer](#page-190-1)

[Types Header](#page-376-4)

1

<span id="page-358-1"></span>BSW RTE Prebuild Configuration Header

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

module in response to ECU configuration. Meth.bindingTime = CompileTime

*Relation Type Related Element Mult. Note*

[Configuration Header](#page-376-5)

*Brief Description* Compile the source code of a BSW modue without ECU specific configurations.

«input»

1

Basic Software Module Core Header

«input»

1

«input»

«input»

«input»

«input»

AUTOSAR CP R23-11

Basic Software Module Object Code

Compiler

Module Developer

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

Action Manifest.

1 Meth.bindingTime = CompileTime

BSW Standard Package

«performs»

Component API Generator Tool

«output» 1

4

Consumes [Standard Header Files](#page-187-3) 1 Meth.bindingTime = CodeGenerationTime

Consumes [Library Header Files](#page-378-2) 0..1 Meth.bindingTime = CodeGenerationTime

Consumes [Build Action Manifest](#page-373-1) 0..1 The compilation can optionally be controlled by a Build

**Table 3.226: Compile BSW Core Code**

Generate BSW Module Prebuild Data Set

**Figure 3.114: Generate BSW Module Prebuild Dataset**

360 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«input»

0..1

«used tool»

*Task Definition* **Compile BSW Core Code** Consumes [Basic Software Module](#page-374-2)

Consumes [Basic Software Module](#page-375-2)

Consumes [Basic Software Module](#page-375-3)

Produces [Basic Software Module](#page-376-3)

Basic Software Module Description

1

1

Predefined Variant

System Constant Value Set

1

«input»

«input»

«input»

[Core Header](#page-374-2)

[Core Source Code](#page-375-2)

[Interlink Header](#page-375-3)

[Object Code](#page-376-3)

Used tool [Compiler](#page-197-3) 1

<span id="page-359-0"></span>**3.5.1.12 Generate BSW Module Prebuild Dataset**

Basic Software Module Internal Behavior

«input»

1

Basic Software Module Implementation Description

«input»

1

AUTOSAR CP R23-11

BSW RTE Prebuild Configuration Header

Basic Software Module Developer

*Task Definition* **Generate BSW Module Prebuild Data Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

Note that link time variants are not allowed here.

Meth.bindingTime = PreCompileTime

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

Performed by [Basic Software Module](#page-190-1)

Consumes [Basic Software Module](#page-371-2)

Consumes [Basic Software Module](#page-372-2)

Consumes [Basic Software Module](#page-372-3)

Produces [BSW RTE Prebuild](#page-376-5)

<span id="page-360-0"></span>**3.5.2 Work Products**

Used tool [Component API Generator](#page-346-3) [Tool](#page-346-3)

<span id="page-360-1"></span>**3.5.2.1 BSW Standard Package**

AUTOSAR Software Module Specification

\*

[Developer](#page-190-1)

[Description](#page-371-2)

[Internal Behavior](#page-372-3)

[Configuration Header](#page-376-5)

Consumes [Predefined Variant](#page-187-2) 1 Consumes [System Constant Value Set](#page-189-2) 1 Consumes [BSW Standard Package](#page-361-0) 0..1

*Brief Description* Prebuild Data Set Generation Phase for a BSW module: It binds all variations which need to be set after generation of the RTE contract header but before compilation of the module. *Description* Prebuild Data Set Generation Phase for a basic software module: It binds all variations which need

variant settings must be defined by the PredefinedVariant given as input.

<span id="page-360-2"></span>1

1

**Table 3.227: Generate BSW Module Prebuild Data Set**

BSW Standard Package

AUTOSAR Standardized ECU Configuration Parameter Definition

**Figure 3.115: BSW Standard Package**

361 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«aggregation»

«aggregation»

AUTOSAR Standard Types and Blueprints

1

«aggregation»

AUTOSAR Platform Types and Blueprints

1

«aggregation»

to be set after generation of the RTE contract header but before compilation of the module. The

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = PreCompileTime

The output is a BSW Module RTE Prebuild Configuration Header which is included by the corresponding BSW Module Interlink Header, thereby resolving the variation points when compiled.

*Deliverable* **BSW Standard Package**

Aggregates [AUTOSAR Platform Types](#page-367-2)

Aggregates [AUTOSAR Standard Types](#page-367-3)

Aggregates [AUTOSAR Standardized E](#page-368-2)

Aggregates [AUTOSAR Software](#page-366-1)

Consumed by [Develop BSW Module](#page-356-1)

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Generate BSWM Contract](#page-353-1)

*Kind* Delivered

*Brief Description* Package containing standard artifacts for BSW.

*Relation Type Related Element Mult. Note*

[and Blueprints](#page-367-2)

[and Blueprints](#page-367-3)

Consumed by [Design Basic Software](#page-89-4) 1 Consumed by [Develop BSW Module](#page-92-3) 1

[Generator](#page-356-1)

Consumed by [Develop Basic Software](#page-86-2) 1 Consumed by [Define BSW Behavior](#page-351-1) 0..1 Consumed by [Define BSW Entries](#page-348-1) 0..1 Consumed by [Define BSW Interfaces](#page-349-1) 0..1 Consumed by [Define BSW Types](#page-347-2) 0..1

[Prebuild Data Set](#page-360-2)

[Header Files](#page-353-1)

Consumed by [Implement a BSW Module](#page-354-1) 0..1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

[Module Specification](#page-366-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* Contains the standard specifications and standardized AUTOSAR blueprints for the artefacts to be

1

1

1

0..\*

1

0..1

0..1

**Table 3.228: BSW Standard Package**

362 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Create Library](#page-357-0) 1 Used for standard types and specifications.

released by AUTOSAR and is read only within the methodology.

<span id="page-361-0"></span>used within the AUTOSAR basic software and for the generation of the RTE. This deliverable is

BSW Module Vendor-Specific Configuration Parameter Definition

«aggregation»

0..\*

BSW Module ICS Bundle

0..\* The configuration parameter definitions of the modules under test - needed for static check against the standardized configuration parameters.

«extends»

<span id="page-362-0"></span>**3.5.2.2 BSW Module Bundle**

Basic Software Entries

0..1

«aggregation»

1..\*

*Deliverable* **BSW Module Bundle**

*Kind* Delivered

*Brief Description*

«aggregation»

BSW Design Bundle

extended deliverables.

*Relation Type Related Element Mult. Note*

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

partially. .

[Description](#page-371-2)

Aggregates [Basic Software Entries](#page-371-3) 0..1

Aggregates [BSW Types](#page-370-3) 0..\*

Aggregates [Basic Software Module](#page-371-2)

Aggregates [Basic Software Module](#page-374-3) [Timing](#page-374-3)

Aggregates [BSW Module Vendor-](#page-370-2)

configuration parameter definition.

«extends»

Basic Software Module Description

BSW Module Bundle

«extends»

«extends»

0..\*

«aggregation»

BSW Types

Basic Software Module Timing

0..1

«aggregation»

BSW Module Delivered Bundle

BSW Module Integration Bundle

<span id="page-362-1"></span>**Figure 3.116: BSW Module Bundle**

*Description* Generic deliverable representing a bundle of one or more BSW modules. It is used as a basis for

1..\*

0..1

**Table 3.229: BSW Module Bundle**

363 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

The deliverable aggregates the ARXML definitions on the interface level including vendor specific

According to the role of the extended deliverable, these elements maybe blueprints completely or

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

Extended By [BSW Design Bundle,](#page-363-2) [BSW Module Delivered Bundle,](#page-365-0) [BSW Module ICS Bundle](#page-363-3)

<span id="page-363-0"></span>**3.5.2.3 BSW Design Bundle**

*Kind* Delivered

*Brief Description*

*Deliverable* **BSW Design Bundle**

Extends [BSW Module Bundle](#page-362-1)

<span id="page-363-1"></span>**3.5.2.4 BSW Module ICS Bundle**

partially.

Produced by [Design Basic Software](#page-89-4) 1..\* Consumed by [Develop BSW Module](#page-92-3) 1..\*

*Relation Type Related Element Mult. Note*

BSW Module Preconfigured Configuration

*Deliverable* **BSW Module ICS Bundle**

modules.

*Brief Description*

0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

<span id="page-363-2"></span>It contains only definitions on the interface level. These elements maybe blueprints completely or

**Table 3.230: BSW Design Bundle**

BSW Module Bundle

«extends»

«aggregation»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

BSW Module ICS Bundle

1

«aggregation»

Basic Software Module Implementation Description

<span id="page-363-3"></span>**Figure 3.117: BSW Module ICS Bundle**

*Description* Deliverable containing the Implementation Conformance Statement (ICS) for one or more BSW

5

364 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Basic Software Module Object Code

1..\*

«aggregation»

*Description* A bundle of one or more BSW modules used in the design phase.

1 The administrative elements (e.g. version info) of the

0..\* The predefined configurations implemented by the modules under test. The modules under test are

> BSW Module Generator

completely configured.

Implementation model needed for the conformance test.

Basic Software Module Internal Behavior

1..\*

Basic Software Module Implementation Description

Basic Software Interlink Types Header

BSW RTE Prebuild Configuration Header

0..\*

«aggregation»

«aggregation»

0..\*

1..\* «aggregation»

«aggregation»

«aggregation»

0..\*

4

1..\*

**Table 3.231: BSW Module ICS Bundle**

BSW Module Delivered Bundle

«extends»

«extends»

«aggregation»

BSW Module Integration Bundle

**Figure 3.118: BSW Module Delivered Bundle**

365 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Basic Software Module Interlink Header

1..\*

«aggregation»

Basic Software Module Core Header

1..\*

«aggregation»

«aggregation»

«aggregation»

Basic Software Module Core Source Code

0..\*

0..\*

Basic Software Module Object Code

BSW Module Preconfigured Configuration

BSW Module Recommended Configuration

0..\*

BSW Module Bundle

*Deliverable* **BSW Module ICS Bundle**

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

Extends [BSW Module Bundle](#page-362-1)

Aggregates [Basic Software Module](#page-372-2)

Aggregates [Basic Software Module](#page-376-3)

Aggregates [BSW Module Preconfigured](#page-369-2)

[Object Code](#page-376-3)

[Configuration](#page-369-2)

<span id="page-364-0"></span>**3.5.2.5 BSW Module Delivered Bundle**

Build Action Manifest

0..\* «aggregation»

0..1

«aggregation»

*Kind* Delivered

*Deliverable* **BSW Module Delivered Bundle**

<span id="page-365-0"></span>descriptions).

integration.

[Core Header](#page-374-2)

[Interlink Header](#page-375-3)

[Internal Behavior](#page-372-3)

Aggregates [BSW Module Generator](#page-368-3) 0..\*

[Configuration](#page-369-2)

[Recommended](#page-369-3) [Configuration](#page-369-3)

[Types Header](#page-376-4)

[Object Code](#page-376-3)

Produced by [Develop BSW Module](#page-92-3) 1 Produced by [Develop Basic Software](#page-86-2) 1..\* Consumed by [Define Integration Variant](#page-381-1) 1..\*

[Configuration](#page-382-1)

[Configuration](#page-382-2)

Consumed by [Integrate Software for ECU](#page-96-0) 1..\* Consumed by [Prepare ECU Configuration](#page-98-1) 1..\* Consumed by [Configure Com](#page-397-1) 0..1

Consumed by [Configure MCAL](#page-399-1) 0..1

[Management](#page-391-1)

[Core Source Code](#page-375-2)

[Configuration Header](#page-376-5)

Aggregates [BSW Module Preconfigured](#page-369-2)

Aggregates [BSW Module](#page-369-3)

Aggregates [BSW RTE Prebuild](#page-376-5)

Aggregates [Basic Software Interlink](#page-376-4)

Aggregates [Basic Software Module](#page-375-2)

Aggregates [Basic Software Module](#page-376-3)

Consumed by [Generate Base Ecu](#page-382-1)

Consumed by [Configure Mode](#page-391-1)

Consumed by [Generate Updated ECU](#page-382-2)

*Relation Type Related Element Mult. Note*

[Implementation Description](#page-372-2)

Extended By [BSW Module Integration Bundle](#page-419-2)

Extends [BSW Module Bundle](#page-362-1)

Aggregates [Basic Software Module](#page-374-2)

Aggregates [Basic Software Module](#page-372-2)

Aggregates [Basic Software Module](#page-375-3)

Aggregates [Basic Software Module](#page-372-3)

*Brief Description*

*Kind* Delivered

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* Deliverable containing one or more BSW modules delivered for integration (code and ARXML

1..\*

1..\*

1..\*

1..\*

Aggregates [Build Action Manifest](#page-373-1) 0..1 The build action manifest to be used for the delivered

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

1..\*

Consumed by [Configure Diagnostics](#page-393-1) 0..1 Predefined or recommended configuration values,

5

366 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSW.

BSW.

It can still contain blueprints for some of the elements which need to be extended during ECU

basic software.

1..\* Need vendor specific configuration parameters and their recommended or pre-configured values.

vendor specific parameters, ServiceNeeds defined by

vendor specific parameters, ServiceNeeds defined by

0..1 Predefined or recommended configuration values,

vendor specific parameters, ServiceNeeds defined by

vendor specific parameters, ServiceNeeds defined by

In addition, the Build Action Manifest may be used.

Optional Input: Basic Software Module Timing, e.g.

related to Scheduling, Exclusive Areas, Triggers and

Optional Input: Basic Software Module Timing, e.g.

execution order constraints.

<span id="page-366-1"></span>execution order constraints.

0..1 Predefined or recommended configuration values,

4

BSW.

BSW.

and BSW.

Modes.

It is published as a textual specification, but can be seen as a Basic Software Design bundle in the methodology, consisting mainly of blueprints. It may be published as ARXML in future releases of

Consumed by [Configure NvM](#page-392-1) 0..1 Predefined or recommended configuration values,

Consumed by [Create Service Component](#page-394-1) 0..1 Required in order to define a mapping between SWC

0..\*

Consumed by [Configure RTE](#page-388-1) 0..\* Input from the BSW Module Description is needed

**Table 3.232: BSW Module Delivered Bundle**

**Table 3.233: AUTOSAR Software Module Specification**

367 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Configure OS](#page-387-0) 0..\* OS Resources required by Basic Software.

[Configure Transformer](#page-400-1) 0..1

*Description* Specification of a standardized Basic Software Module (SWS).

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

<span id="page-366-0"></span>**3.5.2.6 AUTOSAR Software Module Specification**

*Artifact* **AUTOSAR Software Module Specification**

*Brief Description* The standard sofware module specification.

*Relation Type Related Element Mult. Note*

AUTOSAR.

Aggregated by [BSW Standard Package](#page-361-0) 0..\*

*Kind* Text

*Deliverable* **BSW Module Delivered Bundle**

[Manager](#page-390-1)

Consumed by [Configure ECUC](#page-385-0) 0..\*

[abstraction](#page-398-1)

Consumed by [Configure Watchdog](#page-390-1)

Consumed by [Configure IO Hardware](#page-398-1)

<span id="page-367-0"></span>**3.5.2.7 AUTOSAR Standard Types and Blueprints**

package /AUTOSAR/Std).

*Relation Type Related Element Mult. Note*

<span id="page-367-1"></span>**3.5.2.8 AUTOSAR Platform Types and Blueprints**

*Artifact* **AUTOSAR Platform Types and Blueprints**

*Brief Description* AUTOSAR Platform Types and Blueprints

• and others.

Aggregated by [BSW Standard Package](#page-361-0) 1

Aggregated by [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

*Relation Type Related Element Mult. Note*

[ImplementationDataType](#page-452-0) 1

SwBaseType 1

*Kind* AUTOSAR XML

Use meta model element

Use meta model element

[ImplementationDataType](#page-452-0) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* Model elements provided by AUTOSAR are mainly provided as blueprints:

• units (in AUTOSAR\_MOD\_Units\_Blueprint.arxml)

Aggregated by [BSW Standard Package](#page-361-0) 1

Aggregated by [VFB AUTOSAR Standard](#page-238-1) [Package](#page-238-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

MethodologyAndTemplates/AUTOSAR\_MOD\_GeneralDefinitions.zip contains blueprints for standard implementation data types (in AUTOSAR\_MOD\_CommonDataTypes\_Blueprint.arxml,

The concrete artefacts used in projects need to be derived from these blueprints. See also document id 578 CP\_SWS\_BSWGeneral and 49 CP\_SWS\_StandardTypes.

<span id="page-367-3"></span><span id="page-367-2"></span>1

**Table 3.234: AUTOSAR Standard Types and Blueprints**

MethodologyAndTemplates/AUTOSAR\_MOD\_GeneralDefinitions.zip contains

• physical dimensions (in AUTOSAR\_MOD\_PhysicalDimensions\_Blueprint.arxml),

The concrete artefacts used in projects need to be derived from these blueprints. See also document id 578 CP\_SWS\_BSWGeneral and 49 CP\_SWS\_StandardTypes.

CommonDataTypes\_Blueprint.arxml, package /AUTOSAR/Platform),

1

**Table 3.235: AUTOSAR Platform Types and Blueprints**

368 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

• blueprints for base types, implementation data types, computation methods (in AUTOSAR\_MOD\_

*Description* Model elements provided by AUTOSAR are mainly provided as blueprints:

*Artifact* **AUTOSAR Standard Types and Blueprints**

*Brief Description* AUTOSAR Standard Types and Blueprints

*Kind* AUTOSAR XML

Use meta model element

0..1 This is an input in case a generator framework is used

<span id="page-368-2"></span>which has to run some module specific generator code.

<span id="page-368-0"></span>**3.5.2.9 BSW Module Generator**

*Artifact* **BSW Module Generator**

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produced by [Develop BSW Module](#page-356-1)

Consumed by [Generate BSW](#page-401-1)

*Kind* AUTOSAR XML

Consumed by [Define Vendor Specific](#page-350-1)

Consumed by [Configure IO Hardware](#page-398-1)

Consumed by [Configure Mode](#page-391-1)

Use meta model element

[Generator](#page-356-1)

[Configuration Code](#page-401-1)

*Relation Type Related Element Mult. Note*

*Brief Description*

*Kind* Custom

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* A generator that comes as part of one or more delivered BSW modules. It can be put into a framework to let it generate a module's configuration code.

<span id="page-368-3"></span>0..\*

1

**Table 3.236: BSW Module Generator**

<span id="page-368-1"></span>**3.5.2.10 AUTOSAR Standardized ECU Configuration Parameter Definition**

*Description* Contains all the standardized module definition parameters. These parameters must be referred by

1

0..1

0..1

**Table 3.237: AUTOSAR Standardized ECU Configuration Parameter Definition**

369 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **AUTOSAR Standardized ECU Configuration Parameter Definition**

*Brief Description* Contains all the standardized module definition parameters.

*Relation Type Related Element Mult. Note*

Aggregated by [BSW Standard Package](#page-361-0) 1

Consumed by [Configure Com](#page-397-1) 0..1 Consumed by [Configure Diagnostics](#page-393-1) 0..1 Consumed by [Configure ECUC](#page-385-0) 0..1

[abstraction](#page-398-1)

Consumed by [Configure MCAL](#page-399-1) 0..1

[Management](#page-391-1)

Consumed by [Configure NvM](#page-392-1) 0..1 Consumed by [Configure OS](#page-387-0) 0..1

EcucModuleDef 1

[Configure Transformer](#page-400-1) 0..1

[Module Definition](#page-350-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

the vendor specific configuration of a specific module.

modules under test. The modules under test are

Meth.bindingTime = SystemDesignTime

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation

1..\* MemMapAddressingModeSet: Collection of compiler

1..\* MemMapAddressingModeSet: Collection of compiler

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

specific configuration elements for memory allocation.

specific configuration elements for memory allocation.

completely configured.

and addressing modes.

1..\* MemMapAddressingModeSet:

<span id="page-369-0"></span>**3.5.2.11 BSW Module Preconfigured Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

changed during the ECU integration of the code.

*Brief Description* Configuration parameter values that are fixed to the object code and cannot be changed without

*Description* Configuration parameter values that are pre-configured in the delivered code. They cannot be

<span id="page-369-2"></span>0..\*

<span id="page-369-3"></span>1

**Table 3.238: BSW Module Preconfigured Configuration**

*Description* Set of configuration parameter values, which are recommended by the module vendor as a default,

0..\*

1

**Table 3.239: BSW Module Recommended Configuration**

370 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

but are not mandatory for the integration. There can be more than one such set in order to allow for

variable usage of the module. This artifact does not include values of so-called published parameters. These must always be given as Basic Software Module Preconfigured Configuration.

Aggregated by [BSW Module ICS Bundle](#page-363-3) 0..\* The predefined configurations implemented by the

Pre-configuration is possible for object and source code as well.

*Artifact* **BSW Module Preconfigured Configuration**

*Relation Type Related Element Mult. Note*

recompilation.

*Kind* AUTOSAR XML

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produced by [Define Memory Addressing](#page-176-1) [Modes](#page-176-1)

[Allocation](#page-177-1)

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

EcucModuleConfiguration

<span id="page-369-1"></span>**3.5.2.12 BSW Module Recommended Configuration**

*Brief Description* Recommended "default" configuration parameter values.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Artifact* **BSW Module Recommended Configuration**

*Relation Type Related Element Mult. Note*

EcucModuleConfiguration

Consumed by [Configure Memmap](#page-177-1)

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate SWC Memory](#page-181-0)

*Kind* AUTOSAR XML

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Values

Values

Use meta model element

Use meta model element

<span id="page-370-2"></span>under test - needed for static check against the standardized configuration parameters.

<span id="page-370-0"></span>**3.5.2.13 BSW Module Vendor Specific Configuration Parameter Definition**

*Brief Description* Vendor specific parameter definition for a module. This defines the format of the parameters, not its

*Description* Vendor specific parameter definition for a module. This defines the format of the parameters, not its

Aggregated by [BSW Module Bundle](#page-362-1) 0..\* The configuration parameter definitions of the modules

1

0..\*

0..\*

**Table 3.240: BSW Module Vendor- Specific Configuration Parameter Definition**

*Description* Set of data types (arxml descriptions) for usage by Basic Software Modules. They will be referred by

**Table 3.241: BSW Types**

371 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Configure RTE](#page-388-1) 1 The definitions for the module RTE

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime

values. In case of a standardized module, it redefines the existing standardized configuration

*Artifact* **BSW Module Vendor- Specific Configuration Parameter Definition** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

parameter format (ModuleDef).

*Relation Type Related Element Mult. Note*

Aggregated by [Transformer Design Bundle](#page-284-1) 0..1

[Module Definition](#page-350-1)

[Configuration Code](#page-401-1)

EcucModuleDef 1

*Brief Description* Set of data types for usage within the Basic Software.

*Relation Type Related Element Mult. Note*

Aggregated by [BSW Module Bundle](#page-362-1) 0..\* In/out [Define BSW Types](#page-347-2) 1

Consumed by [Define BSW Entries](#page-348-1) 1 Consumed by [Define BSW Interfaces](#page-349-1) 1

<span id="page-370-3"></span>the Basic Software Module Description

AutosarDataType 1

[Generator](#page-356-1)

values.

*Kind* AUTOSAR XML

Produced by [Define Vendor Specific](#page-350-1)

Consumed by [Develop BSW Module](#page-356-1)

Consumed by [Generate BSW](#page-401-1)

<span id="page-370-1"></span>**3.5.2.14 BSW Types**

*Artifact* **BSW Types**

*Kind* AUTOSAR XML

Use meta model element

Use meta model element

<span id="page-371-0"></span>**3.5.2.15 Basic Software Entries**

*Artifact* **Basic Software Entries**

*Kind* AUTOSAR XML

Use meta model element

*Brief Description* Set of signatures for calls between BSW modules.

*Relation Type Related Element Mult. Note*

BswModuleEntry 1

Aggregated by [BSW Module Bundle](#page-362-1) 0..1 Produced by [Define BSW Entries](#page-348-1) 1 Consumed by [Define BSW Interfaces](#page-349-1) 1

<span id="page-371-1"></span>**3.5.2.16 Basic Software Module Description**

*Artifact* **Basic Software Module Description**

module Id.

*Kind* AUTOSAR XML

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Generate BSWM Contract](#page-353-1)

Consumed by [Generate BSW Memory](#page-179-0)

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

Consumed by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = SystemDesignTime

**Table 3.243: Basic Software Module Description**

372 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

mandatory for standardized modules).

order to improve their reuse.

*Relation Type Related Element Mult. Note*

Aggregated by [BSW Module Bundle](#page-362-1) 1..\* Produced by [Define BSW Interfaces](#page-349-1) 1 Consumed by [Define BSW Behavior](#page-351-1) 1

[Prebuild Data Set](#page-360-2)

[Mapping Header](#page-179-0)

BswModuleDescription 1

[Header Files](#page-353-1)

*Description* Set of signatures for calls between BSW modules. Defining such a set as a separate artifact allows

<span id="page-371-2"></span>**Table 3.242: Basic Software Entries**

*Brief Description* Description of a single BSW module or a module cluster in terms of its interfaces, dependencies and

dependencies of a single BSW module or a BSW module cluster. In addition, this artifacts defines the so-called module Id, which indicates the role of the module within the architecture (only

ImplementationDataType can be factored out into separate artifacts BSW Entries and BSW Types in

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

default rule applies.

0..1 shortName: The BSW module's shortName is used as the first part of the generated file name, in case the

Meth.bindingTime = SystemDesignTime

Note that the description of the function signatures (so-called BswModuleEntry and their

*Description* Description of all interfaces (ingoing and outgoing C-function calls, triggers and modes) and other

BswModuleEntry which represents a C-function signature and associated properties.

<span id="page-371-3"></span>for a better reuse by several BSW modules.They are decribed in terms of the meta-model element

<span id="page-372-0"></span>**3.5.2.17 Basic Software Module Internal Behavior**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Brief Description* Specifies the InternalBehavior of a BSW module or a BSW cluster, especially the scheduling aspect. *Description* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

ModuleDescription, but only one of them can be integrated on one CPU.

<span id="page-372-3"></span>1..\*

1

**Table 3.244: Basic Software Module Internal Behavior**

*Description* Contains the implementation specific information of a module in addition to the generic specification

Aggregated by [BSW Module ICS Bundle](#page-363-3) 1 The administrative elements (e.g. version info) of the

1..\*

5

373 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produced by [Create Library](#page-357-0) 1 Meth.bindingTime = CodeGenerationTime Produced by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = CodeGenerationTime

given in Basic Software Module Description and Basic Software Module Internal Behavior.

Produced by [Create Library](#page-357-0) 1 Meth.bindingTime = CodeGenerationTime

Consumed by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = SystemDesignTime

BswInternalBehavior 1

<span id="page-372-1"></span>**3.5.2.18 Basic Software Module Implementation Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Artifact* **Basic Software Module Implementation Description**

*Relation Type Related Element Mult. Note*

[Mapping Header](#page-179-0)

*Brief Description* Contains the implementation specific information of a module.

Scheduler. It is possible to have several different BswInternalBehaviors referring to the same Bsw

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

<span id="page-372-2"></span>Implementation model needed for the conformance test.

1 DependencyOnArtifact: Can be used to override the default name of the memory mapping header file.

Meth.bindingTime = SystemDesignTime

*Artifact* **Basic Software Module Internal Behavior**

*Relation Type Related Element Mult. Note*

*Kind* AUTOSAR XML

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Generate BSWM Contract](#page-353-1)

Consumed by [Map Software Component](#page-329-1) [to BSW](#page-329-1)

Consumed by [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

*Kind* AUTOSAR XML

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumed by [Generate BSW Memory](#page-179-0)

Use meta model element

Produced by [Define BSW Behavior](#page-351-1) 1 Consumed by [Define BSW Module Timing](#page-352-1) 1

[Prebuild Data Set](#page-360-2)

[Header Files](#page-353-1)

1 MemorySections: MemorySections defined for a BSW module. This input includes optional prefixes for memory sections overriding the default rule. Meth.bindingTime = SystemDesignTime

1 infixes: Optional infixes (denoting instance and vendor ID) to be used within the created header file name.

Meth.bindingTime = SystemDesignTime

0..1 The build action manifest to be used for the delivered

0..1 The task may be controlled by a Build Action Manifest.

0..1 The task may be controlled by a Build Action Manifest.

0..1 The task may be controlled by a Build Action Manifest.

0..1 The task may be controlled by a Build Action Manifest.

1 Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

0..\* MemorySections:

<span id="page-373-1"></span>Note: A build action manifest can include the actions for processing of basic software as well as of application software artifacts. The manifest itself is however considered as a product of basic

basic software.

Action Manifest.

4

**Table 3.245: Basic Software Module Implementation Description**

*Description* Describes the actions used to build certain artifacts from other artifacts (generate, compile, link...).

Consumed by [Compile BSW Core Code](#page-358-1) 0..1 The compilation can optionally be controlled by a Build

Consumed by [Compile ECU Source Code](#page-411-1) 0..1 The task may be controlled by a Build Action Manifest.

Consumed by [Generate A2L](#page-416-1) 0..1 The task may be controlled by a Build Action Manifest.

Consumed by [Generate ECU Executable](#page-413-1) 0..1 The task may be controlled by a Build Action Manifest. Consumed by [Generate OS](#page-408-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.246: Build Action Manifest**

374 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Artifact* **Basic Software Module Implementation Description**

BswImplementation 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products *Brief Description* Describes the actions used to build certain artifacts from other artifacts.

[Mapping Header](#page-179-0)

[Mapping Header](#page-179-0)

[Prebuild Data Set](#page-360-2)

[Header Files](#page-353-1)

[Allocation](#page-177-1)

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate BSW Module](#page-360-2)

Consumed by [Configure Memmap](#page-177-1)

<span id="page-373-0"></span>**3.5.2.19 Build Action Manifest**

*Artifact* **Build Action Manifest**

*Kind* AUTOSAR XML

Consumed by [Connect Service](#page-396-1)

Consumed by [Generate BSW](#page-401-1)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Use meta model element

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

software development.

*Relation Type Related Element Mult. Note*

Produced by [Implement a BSW Module](#page-354-1) 0..1

[Component](#page-396-1)

[Configuration Code](#page-401-1)

BuildActionManifest 1

Use meta model element

Consumed by [Generate BSWM Contract](#page-353-1)

<span id="page-374-0"></span>**3.5.2.20 Basic Software Module Timing**

*Artifact* **Basic Software Module Timing**

*Kind* AUTOSAR XML

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* TimingDescription and TimingConstraints defined for the Internal Behavior of a BSW module

Consumed by [Implement a BSW Module](#page-354-1) 0..1 Meth.bindingTime = SystemDesignTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* C-header file delivered with a BSW module. It may have to be included by other modules.

Produced by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = CodeGenerationTime

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

<span id="page-374-2"></span>1..\*

1

**Table 3.248: Basic Software Module Core Header**

375 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table 3.247: Basic Software Module Timing**

*Brief Description* BSW module's TimingDescription and TimingConstraints

BswModuleTiming 1

<span id="page-374-3"></span>(BSWModuleEntities)

*Relation Type Related Element Mult. Note*

<span id="page-374-1"></span>**3.5.2.21 Basic Software Module Core Header**

*Brief Description* C-header files delivered with a BSW module.

*Relation Type Related Element Mult. Note*

*Artifact* **Basic Software Module Core Header**

*Kind* Source Code

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumed by [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Consumed by [Compile Configured BSW](#page-435-1) 1 Consumed by [Compile Unconfigured BSW](#page-434-3) 1

Aggregated by [BSW Module Bundle](#page-362-1) 0..1 Produced by [Define BSW Module Timing](#page-352-1) 1 Consumed by [Define ECU Timing](#page-383-1) 0..1

generated completely in a later step based on the Build

Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = CodeGenerationTime

<span id="page-375-0"></span>**3.5.2.22 Basic Software Module Core Source Code**

*Brief Description* The core source code of a module provided by the vendor.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* The core source code of a module provided by the vendor. "Core" means, that it does not include addtional source code, which may be generated during the configuration process.

<span id="page-375-2"></span>0..\*

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products *Brief Description* Generated Header file used to link a BSW module with the BSW Scheduler.

Produced by [Implement a BSW Module](#page-354-1) 0..1 The creation of source code is optional, since it might be

**Table 3.249: Basic Software Module Core Source Code**

*Description* Generated Header file used to link a BSW module with the BSW Scheduler during Contract phase.

<span id="page-375-3"></span>1..\*

**Table 3.250: Basic Software Module Interlink Header**

376 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = SystemDesignTime Consumed by [Compile ECU Source Code](#page-411-1) 1..\* Meth.bindingTime = CodeGenerationTime

Action Manifest.

*Artifact* **Basic Software Module Core Source Code**

*Relation Type Related Element Mult. Note*

*Kind* Source Code

*Kind* Source Code

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produced by [Generate BSWM Contract](#page-353-1)

[Header Files](#page-353-1)

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumed by [Compile Configured BSW](#page-435-1) 1 Consumed by [Compile Unconfigured BSW](#page-434-3) 1

<span id="page-375-1"></span>**3.5.2.23 Basic Software Interlink Header**

*Artifact* **Basic Software Module Interlink Header**

*Relation Type Related Element Mult. Note*

<span id="page-376-0"></span>**3.5.2.24 Basic Software Interlink Types Header**

*Relation Type Related Element Mult. Note*

<span id="page-376-1"></span>**3.5.2.25 BSW RTE Prebuild Configuration Header**

*Artifact* **BSW RTE Prebuild Configuration Header**

*Relation Type Related Element Mult. Note*

[Prebuild Data Set](#page-360-2)

<span id="page-376-2"></span>**3.5.2.26 Basic Software Module Object Code**

*Artifact* **Basic Software Module Object Code**

*Brief Description* Object code of a BSW module. *Description* Object code of a BSW module.

the BSW.

module.

*Kind* Bound Source Code

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produced by [Generate BSW Module](#page-360-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Brief Description* Generated Header file with data types used to link a BSW module with the BSW Scheduler *Description* Generated Header file with data types used to link a BSW module with the BSW Scheduler.

<span id="page-376-4"></span>0..\*

**Table 3.251: Basic Software Interlink Types Header**

*Brief Description* Generated header file used to resolve the prebuild variants in the prebuild RTE contract phase for

<span id="page-376-5"></span>0..\*

**Table 3.252: BSW RTE Prebuild Configuration Header**

<span id="page-376-3"></span>5

377 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

prebuild RTE contract phase. Contains macros which resolve the variants when compiled with the

1 Meth.bindingTime = PreCompileTime

*Description* Generated header file used to resolve the prebuild variants of a basic software module in the

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Implement a BSW Module](#page-354-1) 1 Meth.bindingTime = SystemDesignTime Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

Consumed by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = PreCompileTime Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = PreCompileTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

1 Meth.bindingTime = CodeGenerationTime

*Artifact* **Basic Software Interlink Types Header**

*Kind* Source Code

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produced by [Generate BSWM Contract](#page-353-1)

[Header Files](#page-353-1)

4

0..\*

1..\*

1..\*

**Table 3.253: Basic Software Module Object Code**

Meth.bindingTime = CompileTime

0..\* Meth.bindingTime = CodeGenerationTime

Produced by [Compile BSW Core Code](#page-358-1) 1 Meth.bindingTime = CompileTime

*Artifact* **Basic Software Module Object Code**

Aggregated by [BSW Module ICS Bundle](#page-363-3) 1..\*

Produced by [Compile Configured BSW](#page-435-1) 1 Produced by [Compile Generated BSW](#page-437-1) 1 Produced by [Compile Unconfigured BSW](#page-434-3) 1

*Relation Type Related Element Mult. Note*

[Precompile Configuration](#page-441-1)

Consumed by [Generate ECU Executable](#page-413-1) 0..\* for object code delivery

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* Description of a library in Autosar XML. This uses the same template as for describing Basic

Produced by [Create Library](#page-357-0) 1 Meth.bindingTime = CodeGenerationTime

**Table 3.254: Library Description**

378 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-377-1"></span>Software Modules, but with restricted content. Main purpose is to describe the C-interfaces of the

[Time Configuration](#page-442-1)

*Kind* Object Code

Aggregated by [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumed by [Link ECU Code after](#page-441-1)

<span id="page-377-0"></span>**3.5.2.27 Library Description**

*Artifact* **Library Description**

*Kind* AUTOSAR XML

Use meta model element

*Brief Description* Description of a library in Autosar XML.

*Relation Type Related Element Mult. Note*

BswModuleDescription 1

library.

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Consumed by [Link ECU Code during Link](#page-442-1)

<span id="page-378-0"></span>**3.5.2.28 Library Header Files**

*Artifact* **Library Header Files**

Consumed by [Compile Atomic Software](#page-327-1)

Consumed by [Implement Atomic Software](#page-326-1) [Component](#page-326-1)

Consumed by [Re-compile Component in](#page-331-1)

<span id="page-378-1"></span>**3.5.2.29 Library Object Code**

*Artifact* **Library Object Code**

*Kind* Object Code

*Brief Description* The object code of a lbrary.

Aggregated by [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

*Relation Type Related Element Mult. Note*

[Component](#page-327-1)

[ECU context](#page-331-1)

*Kind* Source Code

<span id="page-378-2"></span>a "math-libary").

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products *Brief Description* These additional headers are typically needed for libraries that a component uses.

Produced by [Create Library](#page-357-0) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Compile BSW Core Code](#page-358-1) 0..1 Meth.bindingTime = CodeGenerationTime Consumed by [Implement a BSW Module](#page-354-1) 0..1 Meth.bindingTime = CodeGenerationTime

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work products

*Description* These additional headers are typically needed for libraries that a component or a module uses (e.g.

<span id="page-378-3"></span>**Table 3.255: Library Header Files**

*Description* The object code of a library, to be linked with other object code during a build of the ECU executable.

0..\*

**Table 3.256: Library Object Code**

379 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produced by [Create Library](#page-357-0) 1 Meth.bindingTime = CodeGenerationTime

Consumed by [Generate ECU Executable](#page-413-1) 0..\* for object code delivery

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = CompileTime

Calibration Parameter Value Set

Calibration Engineer

1

<span id="page-379-0"></span>**3.5.2.30 Custom Transformer**

*Artifact* **Custom Transformer**

*Brief Description* Custom transformation

Consumed by [Define Transformation](#page-295-1) [Chain](#page-295-1)

*Kind*

<span id="page-379-2"></span>**3.6.1 Tasks**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::Work products

<span id="page-379-4"></span>0..1

**Table 3.257: Custom Transformer**

This chapter contains the definition of work products and tasks used for the integration and configuration of AUTOSAR software on an ECU. For the definition of the relevant

Provide RTE Calibration

«output»

**Figure 3.119: Provide RTE Calibration Dataset**

380 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

1

0..1

Dataset

ECU Integrator

«performs»

*Description* This is a user defined transformer that is not standardized in AUTOSAR.

*Relation Type Related Element Mult. Note*

<span id="page-379-1"></span>**3.6 ECU Integration and Configuration**

<span id="page-379-3"></span>**3.6.1.1 Provide RTE Calibration Dataset**

ECU Flat Map

General Non Autosar Artifact

1..\*

1

«input»

«input»

meta-model elements refer to [\[12,](#page-18-11) CP TPS ECU Configuration].

Produced by [Implement a BSW Module](#page-354-1) 0..1

*Task Definition* **Provide RTE Calibration Dataset**

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1 Performed by [Calibration Engineer](#page-191-1) 0..1 Consumes [ECU Flat Map](#page-314-2) 1

[Artifact](#page-186-2)

Produces [Calibration Parameter Value](#page-427-2) [Set](#page-427-2)

<span id="page-380-0"></span>**3.6.1.2 Define Integration Variant**

ECU Extract

1

«input»

1..\* «input»

BSW Module Delivered Bundle

Consumes [General Non Autosar](#page-186-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Brief Description* Provide a data set defining initial values for calibration parameters in the RTE code.

*Description* Since a model of the "downstream" calibration process of an ECU is not part of the AUTOSAR

1

Define Integration Variant

«performs»

«inoutput»

«output»

«output»

1

«inoutput»

**Figure 3.120: Define Integration Variant**

381 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Integrator

**Table 3.258: Provide RTE Calibration Dataset**

<span id="page-380-1"></span>methodology, the input data are only shown as a General Non AUTOSAR Artifact.

The output of this task is a set of calibration values in AUTOSAR format, which can be further processed within AUTOSAR, namely by the RTE generator. The calibration values have to be associated to the corresponding parameter specification via a reference to the ECU Flat Map.

1..\* input from calibration process

Predefined Variant

Evaluated Variant Set

System Constant Value Set

0..\*

0..\*

1

0..1

Postbuild Variant Set

*Task Definition* **Define Integration Variant**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Extract](#page-309-2) 1

In/out [Postbuild Variant Set](#page-186-3) 0..\* In/out [System Constant Value Set](#page-189-2) 0..\*

<span id="page-381-0"></span>**3.6.1.3 Generate Base ECU Configuration**

Diagnostic ECU Extract

ECU Extract

1 «input»

1..\*

«input»

0..1 «input»

BSW Module Delivered Bundle

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

*Description* Define a variant for the artifacts integrated on an ECU, this means adding a PredefinedVariant

Several PredefinedVariants can be combined to one Evaluated Variant Set.

1..\*

**Table 3.259: Define Integration Variant**

ECU Integrator

«performs»

1

Generate Base Ecu Configuration

**Figure 3.121: Generate Base ECU Configuration**

382 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Configuration Values

«output» 1

Produces [Predefined Variant](#page-187-2) 1 Meth.bindingTime = SystemDesignTime Produces [Evaluated Variant Set](#page-183-2) 0..1 Meth.bindingTime = SystemDesignTime

<span id="page-381-1"></span>related to the ECU extract and the BSW modules in scope. To do so, this task can make use of existing System Constant Value Set and/or Postbuid Variant Sets or define new ones.

It is up to particular process definition to decide, which variants are allowed to be set at integration time. Technically, since this task is part of ECU integration, it can only resolve variation points which have not yet been resolved in the delivered ECU extract or BSW modules. Especially, variation points which have to be bound at system design time, should have been already resolved before.

*Brief Description* Define a variant for the artifacts integrated on an ECU.

1..\* Need vendor specific configuration parameters and their recommended or pre-configured values.

> ECU Configuration Values

1

*Task Definition* **Generate Base Ecu Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

modules, such as DCM and DEM. Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Extract](#page-309-2) 1

Consumes [Diagnostic ECU Extract](#page-199-1) 0..1

<span id="page-382-0"></span>**3.6.1.4 Generate Updated ECU Configuration**

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

ECU Extract

Diagnostic ECU Extract

BSW Module Delivered Bundle

*Brief Description* Generate an initial set of ECU configuration values based on the delivered ECU extract.

Produces [ECU Configuration Values](#page-424-1) 1 Meth.bindingTime = SystemDesignTime

ECU Integrator

«performs» 0..1

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

1 «input»

1..\*

*Task Definition* **Generate Updated ECU Configuration**

*Brief Description* Generates the updated ECU configuration.

Generate Updated ECU Configuration

**Figure 3.122: Generate Updated ECU Configuration**

*Description* This task generates the updated ECU configuration based on the initial ECU configuration, the

<span id="page-382-2"></span>5

383 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

updated ECU Extract and optionally the Diagnostic Extract.

«inoutput»

1

**Table 3.260: Generate Base Ecu Configuration**

*Description* Create the ECU configuration module structure including an initial set of ECU configuration values.

<span id="page-382-1"></span>This is based on the delivered ECU extract and on the vendor specific configuration parameters and

Furthermore the diagnostic extract is used to create the initial configuration for diagnostic related

their recommended or pre-configured values provided with the delivered BSW modules.

consumes the initial ECU configuration values and produces the updated ECU configuration values.

ECU Timing

ECU Integrator

1

«output» 1

4

1..\*

**Table 3.261: Generate Updated ECU Configuration**

Define ECU Timing

«performs»

In/out [ECU Configuration Values](#page-424-1) 1 The task "Generate Updated ECU Configuration"

ECU Extract

«input»

1..\*

<span id="page-383-1"></span>**Figure 3.123: Define ECU Timing**

*Brief Description* Define ECUTiming (TimingDescription and TimingConstraints) for a concrete ECU taking the ECU

*Description* Define ECUTiming (TimingDescription and TimingConstraints) for a concrete ECU taking the ECU

5

384 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

configuration and the ECU Software Composition (including their implementation) into account.

configuration and the ECU Software Composition (including their implementation) into account.

«input»

0..1

ECU Service Connectors

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

*Task Definition* **Generate Updated ECU Configuration**

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Extract](#page-309-2) 1

Consumes [Diagnostic ECU Extract](#page-199-1) 0..1

Basic Software Module Timing

1

ECU Extract of System Timing

0..1

0..1

«input»

0..1 «input»

«input»

«aggregation»

ECU Configuration Values

*Task Definition* **Define ECU Timing**

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

<span id="page-383-0"></span>**3.6.1.5 Define ECU Timing**

*Relation Type Related Element Mult. Note*

ECU Configuration Values

ECU Integrator

1

«inoutput» <sup>1</sup>

«performs»

4

0..1

0..1

**Table 3.262: Define ECU Timing**

Configure ECUC

**Figure 3.124: Configure EcuC**

385 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

extract.

Consumes [ECU Extract](#page-309-2) 0..1 Needed to set up links to the elements of the ECU

Produces [ECU Timing](#page-422-2) 1 Meth.bindingTime = SystemDesignTime

*Task Definition* **Define ECU Timing**

Consumes [Basic Software Module](#page-374-3) [Timing](#page-374-3)

Consumes [ECU Extract of System](#page-313-1) [Timing](#page-313-1)

<span id="page-384-0"></span>**3.6.1.6 Configure EcuC**

ECU Extract

BSW Module Delivered Bundle

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Configuration Values](#page-424-1) 1 Consumes [ECU Service Connectors](#page-421-3) 1..\*

> AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

«input»

«input»

0..\* «input»

1

*Task Definition* **Configure ECUC**

*Brief Description* Set the general ECU configuration values.

configuration.

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Extract](#page-309-2) 1

In/out [ECU Configuration Values](#page-424-1) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

during ECU Configuration.

Meth.bindingTime = SystemDesignTime

*Description* Set the general ECU configuration values, the so-called EcuC parameters. These are the

in general. The EcuC parameters consist of the following parts: • Collection of all Pdu objects flowing through the Com-Stack.

<span id="page-385-0"></span>configuration parameters which are not related to a particular module, but are relevant for the ECU

• Definition of partitions for the ECU (One partition will be implemented using one OS application).

• Collection of PredefinedVariant elements which shall be applied when resolving the variability

• Collection of mappings between ECU hardware memory segments (defined in ECU Resources Description) and SwAddrMethod elements (defined in VFB Types). The name of each such Ecuc MemoryMappingElement could be used as to predefine the logical memory segment for the linker

Note: The usage of EcucMemoryMappingElement is deprecated in R4.0 rev.2, because the configuration of the "MemMap" module has been added which allows a more fined grained memory mapping than SwAddrmethod. A relatonship to hardware elements from this fine grained mapping is

The memory partitions have to be known before doing the OS configuration.

currently not provided. See task definition Configure Memmap Allocation.

0..1

0..\*

**Table 3.263: Configure ECUC**

386 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Integrator

1

ECU Configuration Values

ECU Timing

0..1

«input»

**Figure 3.125: Configure OS**

387 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

«inoutput» <sup>1</sup>

<span id="page-386-0"></span>**3.6.1.7 Configure OS**

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

0..\*

«input»

«input»

BSW Module Delivered Bundle Configure OS

*Task Definition* **Configure OS**

Outputs:

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

those with OS artifacts. Mandatory Inputs: • RTE part of the ECU Configuration • EcuC part of the ECU Configuration

• OS part of the ECU Configuration • RTE part of the ECU Configuration

Meth.bindingTime = SystemDesignTime

Spinlock, OsTask."

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

Consumes [ECU Timing](#page-422-2) 0..1

In/out [ECU Configuration Values](#page-424-1) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

The following steps are needed to perform the task :

*Description* The OS configuration process may be highly iterative between RTE and OS, e.g. RTE needs some

• Map OS Configuration to Cores only in the case of multiple core ECU.

0..1

**Table 3.264: Configure OS**

388 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

bsw components, create the OSTasks that will invoke them.

<span id="page-387-0"></span>OsTasks or OsScheduleTables to map Runnables into them. To finalize a ECU Configuration the OS is the last BSW module to configure. To use multi-core ECUs the EcuC Configuration needs to be provided beforehand to the OS Configuration to map the cores. There cannot be specified a precedence which configuration parameter values should be set first for OsAlarm, OsApplication, Os Counter, OsIsr, OsOs, OsResource, OsScheduleTable, OsSpinlock, OsTask. This is dependent on the development and configuration process. Application + Basic Software requirements and fulfill

• Define the OSTasks and OSSchedule : Tables based on the events/runnables of the application &

• Map Runnables into OSTasks and OSSchedule Tables : Assign all the runnables to the OSTasks • Steps for "OsAlarm, OsApplication, OsCounter, OsIsr, OsOs, OsResource, OsScheduleTable, Os

0..\* OS Resources required by Basic Software.

execution order constraints.

Optional Input: Basic Software Module Timing, e.g.

*Brief Description* Configure the OS by creating the Tasks, events, alarms, etc.

ECU Configuration Values

Configure RTE

1

«performs»

«input»

<span id="page-388-1"></span>**Figure 3.126: Configure RTE**

The specification of the OS objects used by the generated RTE are configured in this task. In addition, configuration includes setting RTE specific options and the handling of measurement and calibration data. Post-build variants which shall be supported by the RTE code must be

4. Each Runnable needs to be assigned to an Operating System Task in order to be invoked.

9. Configure Non Volatile Memory Block Component (only needed if decisions on the configuration

5

389 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSW Module Vendor-Specific Configuration Parameter Definition

1

«input»

BSW Module Delivered Bundle

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Describes the steps required to successfully configure the AUTOSAR RTE. *Description* Configure the RTE to correctly interact with AUTOSAR COM and the OS.

The following steps are usualy done to configure the RTE :

referenced by the configuration.

1. Setup RTE General Configuration

5. Map BSW Executables to tasks 6. Resolve Exclusive Areas

8. Select Calibration Support

3. Select BSW Module Implementations

7. Select Implicit Communication behavior

have to be taken during ECU Configuration) 10. Select the supported post-build variants Meth.bindingTime = SystemDesignTime

2. Select Software Component Implementations

0..\*

«input»

ECU Integrator

«inoutput» 1

ECU Timing

0..1

<span id="page-388-0"></span>**3.6.1.8 Configure RTE**

ECU Extract

Delivered Atomic Software Components

> Service Component Description

*Task Definition* **Configure RTE**

0..\*

1

«input»

1..\* «input»

«input»

4

Consumes [ECU Extract](#page-309-2) 1 Elements of the System Description and VFB

1 The definitions for the module RTE

execution order constraints.

descriptions on this ECU

execution order constraints.

0..\* The Internal Behavior of Service Components contributes to the RTE configuration.

1..\* Required input:

Modes.

**Table 3.265: Configure RTE**

390 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Description are referred by the RTE configuration. Optional Input: ECU Extract of System Timing, e.g.

• References to all component implementation

• SwcInternalBehavior (for example to map the runnables to tasks) which was used in the contract phase of the software components on this ECU

related to Scheduling, Exclusive Areas, Triggers and

Optional Input: Basic Software Module Timing, e.g.

0..\* Input from the BSW Module Description is needed

*Task Definition* **Configure RTE**

Consumes [BSW Module Vendor-](#page-370-2)

Consumes [Delivered Atomic Software](#page-335-0)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Consumes [Service Component](#page-421-2)

[Components](#page-335-0)

Consumes [ECU Timing](#page-422-2) 0..1

[Description](#page-421-2)

In/out [ECU Configuration Values](#page-424-1) 1

*Relation Type Related Element Mult. Note*

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

Performed by [ECU Integrator](#page-191-0) 1

ECU Configuration Values

<span id="page-390-0"></span>**3.6.1.9 Configure Watchdog Manager**

ECU Extract

BSW Module Delivered Bundle

0..1

1

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

*Brief Description* Describes the steps required to succesfully configure the Watchdog Manager

«input»

0..1

ECU Timing

*Task Definition* **Configure Watchdog Manager**

watchdog manager

Performed by [ECU Integrator](#page-191-0) 1

Consumes [ECU Timing](#page-422-2) 0..1 In/out [ECU Configuration Values](#page-424-1) 1

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

*Relation Type Related Element Mult. Note*

Configure Watchdog Manager

<span id="page-390-1"></span>**Figure 3.127: Configure Watchdog Manager**

*Description* Configured Top-Down. Service needs determine what kind of watchdog manager you need. For

Consumes [ECU Extract](#page-309-2) 1 Application software requirements for WdgM, especially

**Table 3.266: Configure Watchdog Manager**

391 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

each service need there is one interface. You can connect several of these interfaces to one

BSW.

SwcServiceDependency and ServiceNeeds.

vendor specific parameters, ServiceNeeds defined by

0..1 Predefined or recommended configuration values,

«performs»

ECU Integrator

«inoutput» <sup>1</sup>

1

ECU Configuration Values

ECU Integrator

«inoutput» 1

1

«performs»

<span id="page-391-0"></span>**3.6.1.10 Configure Mode Management**

BSW Module Delivered Bundle

0..1

0..1

«input»

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Configure the Mode Managers in the Basic Software for this ECU.

0..1

«input»

AUTOSAR Standardized ECU Configuration Parameter Definition

*Task Definition* **Configure Mode Management**

0..1

ECU Extract

ECU System Description

Configure Mode Management

<span id="page-391-1"></span>**Figure 3.128: Configure Mode Management**

*Description* Configure the Mode Managers in the Basic Software for this ECU. In the methodology library this is

general, there are two approaches that are supported by AUTOSAR:

0..1

Consumes [ECU Extract](#page-309-2) 0..1 Application software requirements for NvM, especially

**Table 3.267: Configure Mode Management**

392 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [ECU System Description](#page-272-0) 0..1 Input in case ECU Extract is not available (atomic

is not yet used by a port of a software component.

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

In/out [ECU Configuration Values](#page-424-1) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

modeled as a single task (for simplicity) though in practice it may consist of several single tasks. In

• Top-down approach: the software components are available and the mode management can be configured using the data elements, i.e. mode requests, inside a port of a software component. • Bottom-up approach: the software components are not available and the mode management can be configured using a reference to a data element (stating the mode requests) in an interface, that

BSW.

0..1 Predefined or recommended configuration values,

software components not available)

vendor specific parameters, ServiceNeeds defined by

SwcServiceDependency and ServiceNeeds. Input in case atomic software components are available.

ECU Configuration Values

ECU Integrator

«inoutput» 1

1

Configure NvM

«performs»

Service Component Description

<span id="page-392-1"></span>**Figure 3.129: Configure NvM**

*Description* Configure the NvM stack for this ECU. In the methodology library this is modeled as a single task (for simplicity) though in practice it may consist of several single tasks.

• from Service Component Descriptions created for other Services (e.g. DEM)

Consumes [ECU Extract](#page-309-2) 1 Application software requirements for NvM, especially

0..1

5

393 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

• from the upstream information about ServiceDependencies and ServiceNeeds in the ECU Extract

BSW.

SwcServiceDependency and ServiceNeeds.

0..1 Predefined or recommended configuration values,

vendor specific parameters, ServiceNeeds defined by

Requirements for the configuration of NvM can be collected

0..\*

«input»

<span id="page-392-0"></span>**3.6.1.11 Configure NvM**

ECU Extract

*Task Definition* **Configure NvM**

AUTOSAR Standardized ECU Configuration Parameter Definition

*Brief Description* Configure the NvM stack for this ECU.

and BSW Modules

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

0..1

BSW Module Delivered Bundle

0..1

1 «input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

• from existing ECU configuration values

Meth.bindingTime = SystemDesignTime

«input»

0..\* The configuration of diagnostics, especially of the DEM, typically leads to the definition of additional data to be stored in NvM. One possibility to handle this is to create ServiceNeeds on the level ServiceComponentType which is then taken into account for the configuration of

ECU Integrator

«inoutput» 1

1

ECU Configuration Values

especially SwcServiceDependency and ServiceNeeds.

4

**Table 3.268: Configure NvM**

Configure Diagnostics

<span id="page-393-1"></span>**Figure 3.130: Configure Diagnostics**

*Description* Configure the diagnostic modules for this ECU. In the methodology library this is modeled as a

Consumes [ECU Extract](#page-309-2) 1 Application software requirements for diagnostics,

5

394 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

single task (for simplicity) though in practice it may consist of several single tasks.

«performs»

the NvM.

*Task Definition* **Configure NvM** Consumes [Service Component](#page-421-2)

[Description](#page-421-2)

In/out [ECU Configuration Values](#page-424-1) 1

BSW Module Delivered Bundle

1 «input»

0..1

«input»

AUTOSAR Standardized ECU Configuration Parameter Definition

*Brief Description* Configure the diagnostic modules for this ECU

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

0..1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

<span id="page-393-0"></span>**3.6.1.12 Configure Diagnostics**

ECU Extract

*Task Definition* **Configure Diagnostics**

0..1 Predefined or recommended configuration values,

vendor specific parameters, ServiceNeeds defined by

Atomic Software Component Implementation

1

Service Component Description

Software Component to BSW Mapping

0..1

4

0..1

In/out [ECU Configuration Values](#page-424-1) 1 Configuration Values for DEM, DCM, DLT, FIM.

ECU Configuration Values

0..1 1

«input»

Create Service Component

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

**Table 3.269: Configure Diagnostics**

«output»

**Figure 3.131: Create Service Component**

*Brief Description* Create an instances for all required Service Components, configure them, create necessary ports

<span id="page-394-1"></span>5

395 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

and connectors to the respective application software components. This completes the ECU

BSW.

ECU Integrator

«output» <sup>1</sup>

«output»

«output»

1

«performs»

*Task Definition* **Configure Diagnostics** Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

<span id="page-394-0"></span>**3.6.1.13 Create Service Component**

ECU Timing

0..1

*Task Definition* **Create Service Component**

Software Composition.

BSW Module Delivered Bundle

ECU Extract

0..1

0..1 «input»

«input»

«input»

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

4

*Description* The ECU Extract contains all information about which components are mapped to a specific ECU. In

existing or generated elements of the BSW module description.

on the ServiceSwComponentType.

M) without creating additional ServiceNeeds.

Meth.bindingTime = SystemDesignTime

be entered here.

Performed by [ECU Integrator](#page-191-0) 1

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

Produces [Atomic Software](#page-338-1)

Produces [Service Component](#page-421-2)

Produces [Software Component to BS](#page-340-3) [W Mapping](#page-340-3)

[Description](#page-421-2)

*Relation Type Related Element Mult. Note*

[Component Implementation](#page-338-1)

a new "flat" Software Composition (meta-class RootSwCompositionPrototype) all other

compositions have been removed. This has to be extended by an aggregation of the SwComponent Prototypes which describe the Services required by all application components on the ECU:

• For each mapped SwComponentPrototype of type AtomicSwComponentType, the PortPrototypes requiring a particular Service and the asscociated SwcServiceDependency-s and ServiceNeeds are collected. Based on this information, a ServiceSwComponentType and its prototype is created exactly once per service with the corresponding number of PortPrototypes, thus that all service-type PortPrototypes of the Application Components have their PortPrototype counterpart

• RTE generation requires that an InternalBehavior and Implementation is created for each Service SwComponentType. In particular, the port defined argument values required for the usage of some service interfaces are configured, and the required RunnableEntities and RTEEvents are set up. It is also required to define a mapping between elements of the generated SWC and

• The evaluation of the input might result in further ServiceNeeds to be added to the generated InternalBehavior - for example a ServiceSwComponentType created for the DEM might include ServiceNeeds for NVRAM blocks. It is assumed, that such interdependencies are incrementally resolved within this task for all involved Service Components such that the outputs are consistent. Note that this is just one possibility to handle the situation - another option is to resolve the interdependencies only within the ECU configuration tasks (Configure Diagnostics, Configure Nv

Depending on the details of the configuration process for the particular module (namely which parts are generated or manually created), the steps described above can be done before, in parallel or after setting up the ECU configuration of the involved BSW modules. Likewise, the information used to create the ServiceSwComponentType(s) can come directly as input from the ECU Extract, or via

Configuration is also an output, because a reference to the created SwComponentPrototype(s) must

0..1 Required in order to define a mapping between SWC

Dependencies of the software components.

1 In order to generate the RTE, one needs to create a

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Implementation Description.

In addition, the Build Action Manifest may be used.

on ECU configuration values, especially for the DCM.

kind of dummy Implementation element for the Service Component, however this should not be filled with descriptive elements, e.g. resource consumption, as these are already defined by the Basic Software Module

The creation of connectors between the service and application components is a separate task..

and BSW.

decisions.

Consumes [ECU Configuration Values](#page-424-1) 0..1 The creation of Service Component details may depend

Consumes [ECU Extract](#page-309-2) 0..1 Input information about the Service Ports and Service

Consumes [ECU Timing](#page-422-2) 0..1 Additional information for fine tuning configuration

Produces [ECU Configuration Values](#page-424-1) 1 Enter links to the created SwComponentPrototypes.

**Table 3.270: Create Service Component**

396 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

the ECU Configuration. Therefore both artifacts are shown as optional input. The ECU

*Task Definition* **Create Service Component**

ECU Integrator

«output» 1..\*

Connect Service Component

<span id="page-396-1"></span>**Figure 3.132: Connect Service Component**

*Description* In order to connect the "isService"-ports of the application components to a particular ServiceSw ComponentType, AssemblyConnectorPrototypes are generated.

Consumes [ECU Extract](#page-309-2) 1 Find the ports on the application side to be connected to

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.271: Connect Service Component**

397 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produces [ECU Service Connectors](#page-421-3) 1..\* Meth.bindingTime = SystemDesignTime

their connectors, finally serves as input for generating the RTE.

The ECU Extract with its RootSwCompositionPrototype, extended by the Service Components and

the Service Component.

ports on the BSW side.

1 Required in order to define the connector links to the

«performs»

ECU Service Connectors

<span id="page-396-0"></span>**3.6.1.14 Connect Service Component**

Service Component Description

1

*Task Definition* **Connect Service Component**

*Brief Description*

1

«input»

«input»

Build Action Manifest

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

[Description](#page-421-2)

Consumes [Service Component](#page-421-2)

0..1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

ECU Extract

ECU Integrator

«inoutput» 1

«performs»

1

Configure Com

<span id="page-397-1"></span>**Figure 3.133: Configure COM**

*Description* The ECU Extract of the System Configuration contains the major part of information that is needed

to configure the COM Stack modules. Many parameter values of the ECU configuration can be derived from the ECU extract.The missing ECU specific configuration parameters that can not be derived from the System Description need to be set in this phase, e.g. Vendor-Specific Configuration

1. Derive configuration parameter values from ECU extract : The System Template Specification describes rules on how the individual ECU configuration parameters shall be derived from the Upstream Templates (SWC Template, System Template, ECU Resource Template). This rules

2. Derive global PDUs from ECU extract : A global PDU has to be configured for each I-PDU flow and is added to the PDU collection of the module EcuC. Derived from the ECU Extract all PDUs

3. Create PDU References from the BSW Module PDUs to the global PDUs in the module EcuC:As soon as these global PDUs are created the references from the local module PDUs to the

5. Set BSW Module specific PDU handle IDs:The last step is the assignment of the actual values for the Handle IDs. This can be achieved by an automatic tool which might be run directly before the

4. Set Missing and Vendor-Specific Parameter Values:Missing and Vendor-Specific Parameter

5

398 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-397-0"></span>**3.6.1.15 Configure COM**

BSW Module Delivered Bundle

0..1

«input»

1 «input»

ECU Extract

*Task Definition* **Configure Com**

AUTOSAR Standardized ECU Configuration Parameter Definition

*Brief Description* Configure the COM stack modules within an ECU

shall be followed.

Values need to be set

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Extract](#page-309-2) 1

generation of the module.

Meth.bindingTime = SystemDesignTime

Parameters.

0..1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

The following steps will be needed to perform the task :

that traverse through the COM Stack have to be created.

appropriate global PDUs need to be configured.

AUTOSAR CP R23-11

ECU Configuration Values

ECU Configuration Values

4

0..1

0..1

**Table 3.272: Configure Com**

Configure IO Hardware abstraction

**Figure 3.134: Configure IO Hardware Abstraction**

<span id="page-398-1"></span>0..1

0..\*

**Table 3.273: Configure IO Hardware abstraction**

399 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

ECU Integrator

«inoutput»

1

1

*Task Definition* **Configure Com**

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

<span id="page-398-0"></span>**3.6.1.16 Configure IO Hardware Abstraction**

0..\*«input»

AUTOSAR Standardized ECU Configuration Parameter Definition

*Task Definition* **Configure IO Hardware abstraction**

*Brief Description* Configure I/O Hardware Abstraction

Performed by [ECU Integrator](#page-191-0) 1

In/out [ECU Configuration Values](#page-424-1) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

*Description* Configure the I/O Hardware Abstraction modules.

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

0..1 «input»

BSW Module Delivered Bundle

In/out [ECU Configuration Values](#page-424-1) 1

1

1

Configure MCAL AUTOSAR Standardized ECU ECU Configuration Values

<span id="page-399-1"></span>**Figure 3.135: Configure MCAL**

0..1

0..1

**Table 3.274: Configure MCAL**

400 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU Integrator BSW Module

«performs»

«inoutput»

<span id="page-399-0"></span>**3.6.1.17 Configure MCAL**

Configuration Parameter Definition

*Task Definition* **Configure MCAL**

0..1«input»

Delivered Bundle

0..1

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Brief Description* Configure the Microcontroller Abstraction Layer for this ECU. *Description* Configure the Microcontroller Abstraction Layer for this ECU. Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

In/out [ECU Configuration Values](#page-424-1) 1

[CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

Consumes [AUTOSAR Standardized E](#page-368-2)

Consumes [BSW Module Delivered](#page-365-0) [Bundle](#page-365-0)

ECU Configuration Values

Configure Transformer

<span id="page-400-1"></span>**Figure 3.136: Configure Transformer**

0..1

0..1

**Table 3.275: Configure Transformer**

401 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

ECU Integrator

«inoutput» 1

<span id="page-400-0"></span>**3.6.1.18 Configure Transformer**

BSW Module Delivered Bundle

0..1

1

ECU Extract

*Task Definition* **Configure Transformer**

*Brief Description*

AUTOSAR Standardized ECU Configuration Parameter Definition

*Description* Configure the Transformer modules for this ECU. *Relation Type Related Element Mult. Note*

> [AUTOSAR Standardized E](#page-368-2) [CU Configuration](#page-368-2) [Parameter Definition](#page-368-2)

[BSW Module Delivered](#page-365-0)

Performed by [ECU Integrator](#page-191-0) 1 In/out [ECU Configuration Values](#page-424-1) 1

[Bundle](#page-365-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

[ECU Extract](#page-309-2) 1

0..1

BSW Module Configuration Header

BSW Module Configuration Data Source Code

File

1

1

BSW Module Implementation Extension

which has to run some module specific generator code.

BSW Module Behavior Extension

0..1

<span id="page-401-1"></span>BSW Module Interface Extension

separate code file that implements the specified configuration. This task is used for link-time configuration, i.e. the configuration code can be produced at link-time of the core code or for compile-time configuration, if the configuration code cannot be put into a header file (e.g. for tables),

Furthermore the generator may produce extensions of the BSW module description artifacts as a

even if the core code and the configuration code shall be compiled at the same time.

**Figure 3.137: Generate BSW Code and model extensions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks *Brief Description* Generate source code which implements configuration data for link- or compile-time configuration. *Description* A generator reads the relevant parameters from the ECU Configuration Description and creates a

A header file may be produced in addition, to declare the data.

result of configuration parameter values which are set at integration time.

Consumes [BSW Module Generator](#page-368-3) 0..1 This is an input in case a generator framework is used

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

0..\*

5

402 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1

«output»

«output»

0..1

«output»

«output»

ECU Integrator

«performs»

<span id="page-401-0"></span>**3.6.1.19 Generate BSW Configuration Code and Model Extensions**

Build Action Manifest

0..1

«input»

Generate BSW Configuration Code

«output»

BSW Generator Framework

«used tool»

ECU Configuration Values

BSW Module Generator

0..1

«input»

«input»

BSW Module Vendor-Specific Configuration Parameter Definition

0..\*

*Task Definition* **Generate BSW Configuration Code**

*Relation Type Related Element Mult. Note*

[Specific Configuration](#page-370-2) [Parameter Definition](#page-370-2)

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Configuration Values](#page-424-1) 1

Consumes [BSW Module Vendor-](#page-370-2)

1 «input»

4

1

1

0..1

0..1

0..1

**Table 3.276: Generate BSW Configuration Code**

Generate Local MC Data Support

ECU Integrator

«output» 1

Support Data BSW Module Behavior

**Figure 3.138: Generate Local MC Data Support**

403 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«performs»

ECU Flat Map

«input»

1

Local Measurement and Calibration

*Task Definition* **Generate BSW Configuration Code**

[Extension](#page-423-2)

[Extension](#page-422-3)

Used tool [BSW Generator Framework](#page-433-4) 1

<span id="page-402-0"></span>**3.6.1.20 Generate Local MC Data Support**

Basic Software Module Internal Behavior

Software Component Internal Behavior

Extension

0..1

0..1 «input»

0..1 «input»

«input»

[Data Source Code](#page-444-2)

[Implementation Extension](#page-423-3)

Produces [BSW Module Configuration](#page-444-2)

Produces [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

Produces [BSW Module Behavior](#page-423-2)

Produces [BSW Module Interface](#page-422-3)

Produces [BSW Module](#page-423-3)

*Task Definition* **Generate Local MC Data Support**

*Brief Description* Generate Local MC Support Data

independent task.

Performed by [ECU Integrator](#page-191-0) 1

[Extension](#page-423-2)

[Internal Behavior](#page-372-3)

[Internal Behavior](#page-336-1)

[Calibration Support Data](#page-428-3)

Consumes [BSW Module Behavior](#page-423-2)

Consumes [Basic Software Module](#page-372-3)

Consumes [Software Component](#page-336-1)

Produces [Local Measurement and](#page-428-3)

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = CodeGenerationTime

*Description* Generate the support data needed for measurement and calibration of those parameters and

this task; they need to be processed by the task Generate RTE.

Consumes [ECU Flat Map](#page-314-2) 1 Meth.bindingTime = SystemDesignTime

**Table 3.277: Generate Local MC Data Support**

404 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

module or component (in contrast to those, which are owned by the RTE).

<span id="page-403-0"></span>variables (roles constantMemory and staticMemory), which are owned locally by the code of a

The declaration of local variables/parameters is read from the Internal Behavior of either a BSW module or an Atomic Software Component, therefore these can be considered as alternative inputs.The ECU Flat Map is needed as input in order to resolve possible name conflicts. This task can be combined with RTE generation for practical reasons, but it is considered as an

Note that calibration data that need software emulation support by the RTE cannot be handled by

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = CodeGenerationTime

<span id="page-404-0"></span>**3.6.1.21 Create MC Function Model**

Delivered Atomic Software Components

> 0..1 «input»

> > «input»

0..1

RTE Measurement and Calibration

*Task Definition* **Create MC Function Model**

*Brief Description* Define a model of McFunctions.

Support Data Local Measurement

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

data defined in the ECU Flat Map.

support data only.

Performed by [Calibration Engineer](#page-191-1) 0..1 Performed by [ECU Integrator](#page-191-0) 0..1

Consumes [RTE Measurement and](#page-428-2)

Consumes [Delivered Atomic Software](#page-335-0)

[Components](#page-335-0)

*Relation Type Related Element Mult. Note*

[Calibration Support Data](#page-428-2)

the rules for this transformation are not standardized.

Create MC Function

0..1

ECU Extract Model

ECU Integrator

«performs» 0..\*

«input»

<span id="page-404-1"></span>and Calibration Support Data

**Figure 3.139: Create MC Function Model**

*Description* Create (manually or by generator) a functional model of measurement and calibration data on an

Consumes [ECU Extract](#page-309-2) 0..1 The ECU Flat Map can be used to define references to

5

405 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ECU. Such a model may be derived from the logical structure of software components, ports etc. but

This task may be performed before the RTE code is generated. Then the model will be based on the

The task may also be performed at the same time as or after the generation of Measurement and Calibration Support Data. In this case it is possible (but not mandatory) to base the model on these

The task may be supported by the RTE generator (not a standardized feature) or another tool.

variables and parameters which are later visible in A2L. Furthermore, the ECU Extract can be used to find the

relevant software components.

Instances allocated by the RTE.

Function Model.

0..1 Used if the MC Function Model shall refer to McData

0..\* The component model may be used to derive an MC

0..\*

«input»

Model MC Function

«output» 1

«performs»

Calibration Engineer

0..1

RTE Source Code

1

BSW Scheduler

RTE Implementation Description

RTE Measurement and Calibration Support Data

0..1

1

1

0..\* Used if the MC Function Model shall refer to McData Instances allocated by BSW modules without RTE

4

**Table 3.278: Create MC Function Model**

Generate RTE

Delivered Atomic Software Code

Software Component to BSW

**Figure 3.140: Generate RTE**

406 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«input»

Mapping

«input»

0..\*

«input»

support.

ECU Integrator

1

«performs»

«output»

«output»

Calibration Parameter Value Set

«output»

«used tool»

0..1

«output»

RTE Generator

*Task Definition* **Create MC Function Model** Consumes [Local Measurement and](#page-428-3)

<span id="page-405-0"></span>**3.6.1.22 Generate RTE**

ECU Extract

1

1..\*

0..\*

Components

BSW Module Integration Bundle

Produces [MC Function Model](#page-427-3) 1

[Calibration Support Data](#page-428-3)

ECU Configuration Values

1

«output» 0..1

«input»

«input»

«input»

«input»

«input»

ECU Service Connectors

Service Component Description

0..\*

Components on this ECU and the relevant parts of the

• References to all component implementation

Meth.bindingTime = SystemDesignTime

0..\* Input for BSW scheduling, BSW mode and trigger

Meth.bindingTime = SystemDesignTime

0..\* This input is explicitly stated because the mapping may be created during ECU integration and thus is not necessarily part of the Delivered Atomic Software

Meth.bindingTime = SystemDesignTime

declaration, BSW exclusive areas, BSW calibration parameters that need RTE support (for software

Optionally, a Build Action Manifest maybe be used to

• SwcInternalBehavior which was used in the contract phase of the software components on this ECU • (optional) Software Component to BSW Mapping

*Task Definition* **Generate RTE**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Generate the RTE and several further artifacts from the input XML descriptions in the scope of a

support the integrator in setting up the configuration in an iterative way.

In an optional mode, this task can also write into the ECU configuration, especially for the configuration of the OS. This mode is used to pre-configure parts of the ECU configuration. It shall

In the so-called strict mode, the ECU configuration is not changed but assumed to be complete. This mode shall be used before the final build. A PredefinedVariant in the input data (referred in the EcuC configuration, see task Configure EcuC) can be used to bind variation points at code generation time. For variation points with latest binding time "code generation time" this is mandatory. Unbound

system description.

1..\* Required input:

emulation).

Components.

The ECU Flat Map is also an input. Meth.bindingTime = SystemDesignTime

descriptions on this ECU

0..1 Meth.bindingTime = SystemDesignTime

control the generator steps.

0..\* Meth.bindingTime = SystemDesignTime

*Brief Description* Generate the RTE and several further artifacts.

• RTE Core Source Code • BSW Scheduler Code

• RTE Implementation Description

• RTE Measurement and Calibration Support Data

variation points can still be present in the generated code.

Consumes [ECU Configuration Values](#page-424-1) 1 Meth.bindingTime = SystemDesignTime Consumes [ECU Extract](#page-309-2) 1 Find the VFB description of all Atomic Software

Consumes [ECU Service Connectors](#page-421-3) 0..\* Meth.bindingTime = SystemDesignTime

Produces [BSW Scheduler Code](#page-430-3) 1 Meth.bindingTime = CodeGenerationTime

5

407 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Meth.bindingTime = CodeGenerationTime

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

Consumes [Delivered Atomic Software](#page-335-0)

Consumes [Calibration Parameter Value](#page-427-2) [Set](#page-427-2)

Consumes [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

Consumes [Service Component](#page-421-2)

Consumes [Software Component to BS](#page-340-3) [W Mapping](#page-340-3)

[Description](#page-421-2)

[Components](#page-335-0)

<span id="page-406-0"></span>given ECU:

1 Meth.bindingTime = CodeGenerationTime

0..1 Meth.bindingTime = CodeGenerationTime

ECU Integrator

Meth.bindingTime = CodeGenerationTime

BSW Scheduler Code

RTE Measurement and Calibration Support Data

0..1

0..1

1

RTE Implementation Description

4

**Table 3.279: Generate RTE**

Generate Scheduler

«input» «output»

1..\* «used tool»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = CodeGenerationTime

«input»

RTE Generator

<span id="page-407-1"></span>**Figure 3.141: Generate Scheduler**

*Description* Optional task of the RTE generator which only produces the code of the BSW Scheduler and related

5

408 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

«output»

1

«performs»

Produces [RTE Source Code](#page-429-1) 1 Meth.bindingTime = CodeGenerationTime Produces [ECU Configuration Values](#page-424-1) 0..1 Optional output for the configuration of the OS.

*Task Definition* **Generate RTE** Produces [RTE Implementation](#page-426-2)

Produces [RTE Measurement and](#page-428-2)

<span id="page-407-0"></span>**3.6.1.23 Generate Scheduler**

[Description](#page-426-2)

Used tool [RTE Generator](#page-433-5) 1

ECU Configuration Values

1

BSW Module Integration Bundle

*Task Definition* **Generate Scheduler**

*Brief Description* Generate the BSW Scheduler

artifacts.

Performed by [ECU Integrator](#page-191-0) 1

*Relation Type Related Element Mult. Note*

[Calibration Support Data](#page-428-2)

4

Consumes [ECU Configuration Values](#page-424-1) 1 Configuration values for the BSW Scheduler (subset of

**Table 3.280: Generate Scheduler**

ECU Integrator

«performs»

1

Generate OS

*Description* Generate the OS Generated Code files using the OS configuration values from the ECU

<span id="page-408-1"></span>**Figure 3.142: Generate OS**

5

409 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produces [BSW Scheduler Code](#page-430-3) 1 Meth.bindingTime = CodeGenerationTime

RTE configuration).

BSW Scheduler.

Scheduler.

control the generator steps.

Meth.bindingTime = SystemDesignTime

1..\* Input for BSW scheduling, BSW mode and trigger

Meth.bindingTime = SystemDesignTime

0..1 Creates a subset of the RTE implementation description that contains only the description of data owned by the

Meth.bindingTime = CodeGenerationTime

0..1 Creates a subset of the measurement & calibration

Meth.bindingTime = CodeGenerationTime

support data related only to the data owned by the BSW

OS Generated Code

«output» 1

declaration, BSW exclusive areas, BSW calibration parameters that need support for software emulation. Optionally, a Build Action Manifest maybe be used to

*Task Definition* **Generate Scheduler**

Consumes [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

Produces [RTE Implementation](#page-426-2)

Produces [RTE Measurement and](#page-428-2)

<span id="page-408-0"></span>**3.6.1.24 Generate OS**

[Description](#page-426-2)

Used tool [RTE Generator](#page-433-5) 1

ECU Configuration Values

*Brief Description* Generate the OS Generated Code files

Configuration .

*Task Definition* **Generate OS**

1 «input»

0..1

[Calibration Support Data](#page-428-2)

Build Action Manifest

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = CodeGenerationTime

RTE Prebuild Configuration Header

RTE Generator

ECU Integrator

1

«output» 1

«performs»

4

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.281: Generate OS**

Generate RTE Prebuild Dataset

«input»

«input» «used tool»

0..1

Predefined Variant Postbuild Variant Set

**Figure 3.143: Generate RTE Prebuild Dataset**

*Brief Description* Prebuild Data Set Generation Phase for the RTE: It binds all variations which are later than code

<span id="page-409-1"></span>5

410 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumes [ECU Configuration Values](#page-424-1) 1 Meth.bindingTime = SystemDesignTime

Produces [OS Generated Code](#page-430-4) 1 Meth.bindingTime = CodeGenerationTime

ECU Extract

«input»

1

«input»

1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

«input»

Build Action Manifest

0..1

*Task Definition* **Generate OS**

*Relation Type Related Element Mult. Note*

Performed by [ECU Integrator](#page-191-0) 1

<span id="page-409-0"></span>**3.6.1.25 Generate RTE Prebuild Dataset**

ECU Configuration Values

Service Component Description

0..\* «input»

1

1 «input»

System Constant Value Set

*Task Definition* **Generate RTE Prebuild Dataset**

generation time

4

generation time but before build time. The output is a configuration header which is used for the

Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

1 Meth.bindingTime = PreCompileTime

The actually supported variant are defined by the PredefinedVariant referred in the EcuC

*Description* Prebuild Data Set Generation Phase for the RTE: It binds all variations which are later than code

configuration (see task Configure EcuC). Meth.bindingTime = PreCompileTime

Consumes [ECU Configuration Values](#page-424-1) 1 find the Predefiined Variant to be used

Consumes [ECU Extract](#page-309-2) 1 Meth.bindingTime = CodeGenerationTime

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.282: Generate RTE Prebuild Dataset**

411 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Relation Type Related Element Mult. Note*

*Task Definition* **Generate RTE Prebuild Dataset**

build.

Performed by [ECU Integrator](#page-191-0) 1

Consumes [Predefined Variant](#page-187-2) 1 Consumes [System Constant Value Set](#page-189-2) 1

Consumes [Postbuild Variant Set](#page-186-3) 0..1

[Description](#page-421-2)

Used tool [RTE Generator](#page-433-5) 1

Consumes [Service Component](#page-421-2)

Produces [RTE Prebuild Configuration](#page-426-3) [Header](#page-426-3)

BSW RTE Prebuild Configuration Header

0..\*

1..\*

«input»

«input»

«input»

«performs»

«used tool»

«output» 1..\*

Library Header Files

0..\*

«input»

Compile ECU Source Code

«input»

**Figure 3.144: Compile ECU Source Code**

*Description* Compile all the source code required for ECU integration, i.e. all source code except the code which

5

412 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Atomic Software Component Source Code

«input»

«input»

0..\*

«input»

0..\*

Optimized Application Header File

Basic Software Interlink Types Header

«input»

«input»

0..\*

BSW Module Configuration Data Source Code

0..\*

«input»

«input»

«input»

«input»

«input»

«input»

1

«input»

«input»

OS Generated Code RTE Source Code

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

is delivered as object code. Meth.bindingTime = CompileTime

*Relation Type Related Element Mult. Note*

<span id="page-411-1"></span>RTE Prebuild Configuration Header

0..1 1

«input»

<span id="page-411-0"></span>**3.6.1.26 Compile ECU Source Code**

Basic Software Module Core Header

0..\*

Application Header File

1..\*

0..\*

Standard Header Files

1

Basic Software Module Core Source Code

0..\*

BSW Module Configuration Header File

0..\*

Software Component Data Types Header

> Component RTE Prebuild Configuration Header

*Task Definition* **Compile ECU Source Code**

*Brief Description* Compile Source Code for an ECU

Performed by [ECU Integrator](#page-191-0) 1

0..\*

AUTOSAR CP R23-11

BSW Scheduler Code

ECU Integrator

1

1

ECU Object Code

Compiler

0..1

Build Action Manifest

Basic Software Module Interlink Header

1..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = CodeGenerationTime

0..\* Meth.bindingTime = PreCompileTime

0..1 Meth.bindingTime = PreCompileTime

4

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

Consumes [BSW Scheduler Code](#page-430-3) 1 Meth.bindingTime = CodeGenerationTime Consumes [OS Generated Code](#page-430-4) 1 Meth.bindingTime = CodeGenerationTime Consumes [RTE Source Code](#page-429-1) 1 Meth.bindingTime = CodeGenerationTime Consumes [Standard Header Files](#page-187-3) 1 Meth.bindingTime = CodeGenerationTime Consumes [Application Header File](#page-341-1) 1..\* Meth.bindingTime = CodeGenerationTime

Consumes [Library Header Files](#page-378-2) 0..\* Meth.bindingTime = CodeGenerationTime

**Table 3.283: Compile ECU Source Code**

413 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Produces [ECU Object Code](#page-431-3) 1..\* Meth.bindingTime = CompileTime

*Task Definition* **Compile ECU Source Code**

Consumes [Basic Software Module](#page-375-3)

Consumes [Atomic Software](#page-343-2)

Consumes [BSW RTE Prebuild](#page-376-5)

Consumes [Basic Software Interlink](#page-376-4)

Consumes [Basic Software Module](#page-374-2)

Consumes [Basic Software Module](#page-375-2)

Consumes [Optimized Application](#page-344-4)

Consumes [Software Component Data](#page-342-2)

Consumes [Component RTE Prebuild](#page-342-3)

Consumes [RTE Prebuild Configuration](#page-426-3) [Header](#page-426-3)

Consumes [BSW Module Configuration](#page-444-2)

Consumes [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

[Interlink Header](#page-375-3)

[Component Source Code](#page-343-2)

[Data Source Code](#page-444-2)

[Configuration Header](#page-376-5)

[Types Header](#page-376-4)

[Core Header](#page-374-2)

[Header File](#page-344-4)

[Types Header](#page-342-2)

Used tool [Compiler](#page-197-3) 1

[Core Source Code](#page-375-2)

[Configuration Header](#page-342-3)

Map of the ECU Executable

ECU Executable

1

1

Linker

<span id="page-413-1"></span>Build Action Manifest

important to note that this activity is more than a simple linker step. Information from the ECU Configuration Description might be used to generate specially configured executable software. The ECU Configuration Description is needed as input to the Generate Executable activity, because it contains the information which BSW modules and SWC implementations are used to create the

The output of this activity is the ECU Executable and the Map of Executable (which is typically the

The detailed input and output formats of this task are not standardized by AUTOSAR, therefore this task is only included for informative purposes. Note that ECU Configuration is shown as an input to get the overall picture, however in practice more specific artifacts (e.g. linker settings, make file etc.) will have to be generated out of the ECU configuration before the actual software build can be started. Especially, the information about the mapping of the physical memory sections to the memory section used in the software, which is described in the so-called EcuC parameter values, is

**Figure 3.145: Generate ECU Executable**

*Brief Description* Generate the executable code of the ECU out of the object files and linker configuration.

executable and further information about the memory mapping.

*Description* The steps to generate the code for an ECU resemble today's development practice. However, it is

5

414 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..1

«used tool»

ECU Integrator

«output»

«output»

1

<span id="page-413-0"></span>**3.6.1.27 Generate ECU Executable**

Basic Software Module Object Code

Library Object Code

0..\*

1..\*

0..\*

«input»

«input»

«input»

0..1

«input»

ECU Object Code

ECU Resources Description

*Task Definition* **Generate ECU Executable**

Atomic Software Component Object Code

«input»

0..\*

Generate ECU Executable

«input»

«performs»

ECU Configuration Values

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

log file from linking the ECU Executable).

needed in order to generate the linker settings.

Meth.bindingTime = LinkTime *Relation Type Related Element Mult. Note*

0..1

«input»

Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

RTE Postbuild Variants Dataset

0..\* Meth.bindingTime = CompileTime

ECU Integrator

1

«performs»

«output» 1

«used tool»

Build Action RTE Generator

0..\* for object code delivery

4

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.284: Generate ECU Executable**

Service Component Description

«input»

«input»

Generate RTE Postbuild Dataset

«input»

**Figure 3.146: Generate RTE Postbuild Dataset**

415 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Manifest

0..1

Consumes [ECU Object Code](#page-431-3) 1..\* from generated or delivered source code

Consumes [ECU Configuration Values](#page-424-1) 0..1 may be used to set up build environment

Consumes [ECU Resources Description](#page-280-1) 0..1 may be used to set up build environment

*Task Definition* **Generate ECU Executable** Performed by [ECU Integrator](#page-191-0) 1

Consumes [Atomic Software](#page-343-3)

Consumes [Basic Software Module](#page-376-3)

[Component Object Code](#page-343-3)

Consumes [Library Object Code](#page-378-3) 0..\* for object code delivery

Produces [ECU Executable](#page-431-2) 1 Meth.bindingTime = LinkTime Produces [Map of the ECU Executable](#page-432-4) 1 Meth.bindingTime = LinkTime

[Object Code](#page-376-3)

Used tool [Linker](#page-197-4) 1 Predecessor [Encapsulate SW-C](#page-146-1) 1 Predecessor [Generate BSW and RTE](#page-108-3) 1

<span id="page-414-0"></span>**3.6.1.28 Generate RTE Postbuild Dataset**

1

1

«input»

1 «input»

ECU Configuration Values

ECU Extract

Postbuild Variant Set Predefined Variant

«input»

0..\*

1

*Task Definition* **Generate RTE Postbuild Dataset**

Performed by [ECU Integrator](#page-191-0) 1

Consumes [Postbuild Variant Set](#page-186-3) 1 Consumes [Predefined Variant](#page-187-2) 1

[Description](#page-421-2)

Used tool [RTE Generator](#page-433-5) 1

Consumes [Service Component](#page-421-2)

Produces [RTE Postbuild Variants](#page-430-5) [Dataset](#page-430-5)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Consumes [ECU Configuration Values](#page-424-1) 1 Meth.bindingTime = LinkTime Consumes [ECU Extract](#page-309-2) 1 Meth.bindingTime = LinkTime

Meth.bindingTime = PostBuild *Relation Type Related Element Mult. Note*

*Brief Description* Postbuild Data Set Generation Phase for the RTE: It binds all variations which are for postbuild time. *Description* Data Set Generation Phase for the RTE: It binds all variations which are for postbuild time. The

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest.

**Table 3.285: Generate RTE Postbuild Dataset**

416 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-415-0"></span>output is a data set which can be used to build an image separately from the main code.

The supported post-build variants are defined by the PredefinedVariants referred in the post-build section of the RTE configuration. At runtime, only one of those variants can be active. This selection is done via the initialization structure for the BSW Scheduler. The actual value for this iniialization structure used for runtime initialization is defined by the configuration of the ECU State Manager.

0..\* Meth.bindingTime = LinkTime

1 Meth.bindingTime = PostBuild

Calibration Engineer

1

«performs»

«input»

«input»

0..1

«output» 1

A2L File

Manifest

0..1

Generate A2L

0..\*

«input»

«input»

MC Function Model ECU Flat Map Alias Name Set MC Additional Config Build Action

<span id="page-416-1"></span>**Figure 3.147: Generate A2L**

*Description* The A2L File created by this task is the final representation of the data given by RTE Measurement

1

Consumes [Build Action Manifest](#page-373-1) 0..1 The task may be controlled by a Build Action Manifest. 5

417 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

and Calibration Support Data and Local Measurement and Calibration Support Data.

The main purpose of this task is to replace all symbolic information on data location found in these input data by actual addresses. Optionally, it replaces identifiers by alias names given in Alias Name Set(s). Finally is completes the A2L file with configuration from ECU driver software (MC Driver Support Data) and configuration not determined by AUTOSAR artifacts (MC Additional

This task is not part of AUTOSAR, it is only included for completeness of the use cases. The Map of the ECU Executable (linker map file) is shown as input in order to illustrate the principle use case only. Note that one needs additional information, like the .ELF or .COFF file, to resolve addresses of

Local Measurement and Calibration

«input»

0..\*

«input»

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

elements of composite C-variables.

*Relation Type Related Element Mult. Note*

[Calibration Support Data](#page-428-2)

0..1

«input»

Support Data Map of the ECU

0..1

1

Executable

MC Driver Support Data

0..\*

RTE Measurement and Calibration Support Data

*Task Definition* **Generate A2L**

*Brief Description* Generate the A2L File for an ECU.

Configuration).

Performed by [Calibration Engineer](#page-191-1) 1 Consumes [Map of the ECU Executable](#page-432-4) 1

Consumes [RTE Measurement and](#page-428-2)

1

<span id="page-416-0"></span>**3.6.1.29 Generate A2L**

has to process an MC Function Model that relates to

Atomic Software Component Implementation

0..\*

BSW Module Implementation Extension

data in the ECU Flat Map.

supported in the generated A2L.

4

Consumes [ECU Flat Map](#page-314-2) 0..1 The ECU Flat Map is needed in case the A2L generator

Consumes [MC Function Model](#page-427-3) 0..1 This input is needed if the keyword FUNCTION shall be

0..\*

**Table 3.286: Generate A2L**

Measure Resources

<span id="page-417-1"></span>**Figure 3.148: Measure Resources**

*Brief Description* Measure the resource consumption and update the implementation section of the Application SWC

*Description* Measure the resource consumption and update the implementation section of the Application SWC

5

418 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

ECU Integrator

«performs»

«output» 0..\*

«output»

Produces [A2L File](#page-432-3) 1 Meth.bindingTime = CodeGenerationTime

*Task Definition* **Generate A2L**

Consumes [MC Additional Config](#page-433-6) 0..1

Consumes [Alias Name Set](#page-182-4) 0..\*

Consumes [MC Driver Support Data](#page-432-5) 0..\*

[Calibration Support Data](#page-428-3)

Consumes [Local Measurement and](#page-428-3)

<span id="page-417-0"></span>**3.6.1.30 Measure Resources**

ECU Resources Description

Performed by [ECU Integrator](#page-191-0) 1 Consumes [ECU Executable](#page-431-2) 1

*Task Definition* **Measure Resources**

ECU Executable

Map of the ECU Executable

0..1 «input»

0..1

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

and BSW Module Descriptions.

and BSW Module Descriptions. *Relation Type Related Element Mult. Note*

1

0..\* Add extensions to the Implementation Description.

ECU Extract of Rapid Prototyping Scenario

0..1

ECU Extract

«aggregation»

Meth.bindingTime = PostBuild

0..\* Meth.bindingTime = PostBuild

«inoutput» 1

4

**Table 3.287: Measure Resources**

Rapid Prototyping Engineer

<span id="page-418-1"></span>Refine Rapid Prototyping Scenario

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

hook implementation decisions. *Relation Type Related Element Mult. Note*

**Figure 3.149: Refine Rapid Prototyping Scenario**

*Description* Add missing ECU specific information in the Rapid Prototyping Scenario, e.g. missing RptHooks or

1

1

**Table 3.288: Refine Rapid Prototyping Scenario**

419 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1

«performs»

*Task Definition* **Measure Resources**

Produces [Atomic Software](#page-338-1)

Produces [BSW Module](#page-423-3)

Consumes [ECU Resources Description](#page-280-1) 0..1 Consumes [Map of the ECU Executable](#page-432-4) 0..1

[Component Implementation](#page-338-1)

[Implementation Extension](#page-423-3)

<span id="page-418-0"></span>**3.6.1.31 Refine Rapid Prototyping Scenario**

Software Component Internal

*Task Definition* **Refine Rapid Prototyping Scenario**

Performed by [Rapid Prototyping Engineer](#page-196-2) 1

Predecessor [Generate ECU Extract](#page-81-2) 1

[Internal Behavior](#page-336-1)

[Prototyping Scenario](#page-315-2)

Consumes [Software Component](#page-336-1)

In/out [ECU Extract of Rapid](#page-315-2)

1 «input»

Behavior

*Brief Description*

BSW Module Integration Bundle

Local Measurement and Calibration Support Data

declaration, BSW exclusive areas, BSW calibration parameters that need support for software emulation. Optionally, a Build Action Manifest maybe be used to

control the generator steps.

Meth.bindingTime = SystemDesignTime

0..\*

«aggregation»

<span id="page-419-0"></span>**3.6.2 Work Products**

<span id="page-419-1"></span>**3.6.2.1 BSW Module Integration Bundle**

BSW Module Interface Extension

*Deliverable* **BSW Module Integration Bundle**

Extends [BSW Module Delivered Bundle](#page-365-0)

[Extension](#page-423-2)

[Extension](#page-422-3)

Aggregates [BSW Module Behavior](#page-423-2)

Aggregates [BSW Module Interface](#page-422-3)

Aggregates [Local Measurement and](#page-428-3)

*Relation Type Related Element Mult. Note*

[Implementation Extension](#page-423-3)

[Calibration Support Data](#page-428-3)

*Brief Description*

*Kind* Delivered

Aggregates [BSW Module](#page-423-3)

BSW Module Bundle

«extends»

0..\*

BSW Module Behavior Extension

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Description* Contains the BSW artifacts for one or more BSW modules completed during integration.

0..\*

0..\*

0..\*

0..\*

5

420 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Generate Scheduler](#page-407-1) 1..\* Input for BSW scheduling, BSW mode and trigger

0..\*

<span id="page-419-2"></span>BSW Module Implementation Extension

0..\*

«aggregation»

BSW Module Delivered Bundle

«extends»

«aggregation»

«aggregation»

**Figure 3.150: BSW Module Integration Bundle**

declaration, BSW exclusive areas, BSW calibration parameters that need RTE support (for software

Optionally, a Build Action Manifest maybe be used to

4

**Table 3.289: BSW Module Integration Bundle**

ECU Software Delivered

ECU Executable A2L File BSW Module Configuration Data Loadable to ECU Memory

<span id="page-420-1"></span>**Figure 3.151: ECU Software Delivered**

ECU in this context means ECUInstance. One electronic control unit can consist of several ECUInstances (for example if it consists of several processors). In such a case, one "ECU Software

Note that the detailed format for all parts of this deliverable is not defined by AUTOSAR.

0..\*

**Table 3.290: ECU Software Delivered**

421 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

0..\*

«aggregation»

1..\*

«aggregation»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Description* All the work products that form the deliverable of an ECUInstance software build.

Delivered" will be needed for each ECUInstance.

*Brief Description* All the work products that form the deliverable of an ECUInstance.

*Relation Type Related Element Mult. Note*

[Data Loadable to ECU](#page-445-2)

Aggregates [ECU Executable](#page-431-2) 1..\* Aggregates [A2L File](#page-432-3) 0..\*

Aggregates [BSW Module Configuration](#page-445-2)

[Memory](#page-445-2)

Produced by [Integrate Software for ECU](#page-96-0) 1

emulation).

control the generator steps.

0..\*

«aggregation»

Meth.bindingTime = SystemDesignTime

Consumed by [Generate RTE](#page-406-0) 0..\* Input for BSW scheduling, BSW mode and trigger

*Deliverable* **BSW Module Integration Bundle**

<span id="page-420-0"></span>**3.6.2.2 ECU Software Delivered**

*Deliverable* **ECU Software Delivered**

*Kind* Delivered

<span id="page-421-0"></span>**3.6.2.3 Service Component Description**

*Artifact* **Service Component Description**

*Relation Type Related Element Mult. Note*

[Component](#page-396-1)

*Kind* AUTOSAR XML

Consumed by [Connect Service](#page-396-1)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

<span id="page-421-1"></span>**3.6.2.4 ECU Service Connectors**

*Artifact* **ECU Service Connectors**

*Kind* AUTOSAR XML

Produced by [Connect Service](#page-396-1)

Use meta model element

Use meta model element

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

software components for this AUTOSAR Service.

<span id="page-421-2"></span>ComponentType with all its ports and an internal behavior.

Produced by [Create Service Component](#page-394-1) 1 Meth.bindingTime = SystemDesignTime

*Brief Description* Describes the RTE relevant part of an AUTOSAR Service on a given ECU in form of a Servcie

*Description* Describes the RTE relevant part of an AUTOSAR Service on a given ECU in form of a Service

Consumed by [Configure NvM](#page-392-1) 0..\* The configuration of diagnostics, especially of the DEM,

**Table 3.291: Service Component Description**

Consumed by [Configure RTE](#page-388-1) 0..\* The Internal Behavior of Service Components

Consumed by [Generate RTE](#page-406-0) 0..\* Meth.bindingTime = SystemDesignTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Consumed by [Generate RTE](#page-406-0) 0..\* Meth.bindingTime = SystemDesignTime

*Brief Description* The conectors to the Service Components which complete the complete Software Composition

*Description* The assembly connectors to the Service Components which complete the Software Composition

artifact to the already defined composition of Atomic Software Components.

**Table 3.292: ECU Service Connectors**

422 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

predefined in the ECU extract. These connectores are added during ECU integration as a separate

1..\* Meth.bindingTime = SystemDesignTime

ServiceSwComponentType 1

[SwcInternalBehavior](#page-458-0) 1

<span id="page-421-3"></span>predefined in the ECU extract.

*Relation Type Related Element Mult. Note*

AssemblySwConnector 1

[Component](#page-396-1)

Consumed by [Define ECU Timing](#page-383-1) 1..\*

ComponentType with all its ports and an internal behavior. This artifact must be generated during the ECU configuration process, latest before the RTE is generated. It depends on the needs of the

the NvM.

1 Required in order to define the connector links to the

contributes to the RTE configuration.

0..\* Meth.bindingTime = CodeGenerationTime

typically leads to the definition of additional data to be stored in NvM. One possibility to handle this is to create ServiceNeeds on the level ServiceComponentType which is then taken into account for the configuration of

ports on the BSW side.

0..\* Meth.bindingTime = LinkTime

<span id="page-422-0"></span>**3.6.2.5 ECU Timing**

<span id="page-422-2"></span>*Artifact* **ECU Timing**

*Kind* AUTOSAR XML

Consumed by [Configure Watchdog](#page-390-1)

Use meta model element

*Brief Description*

Use meta model element

Use meta model element

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Produced by [Define ECU Timing](#page-383-1) 1 Meth.bindingTime = SystemDesignTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Description* TimingDescription and TimingConstraints defined for a concrete ECU taking the ECU configuration and the ECU Software Composition (including their implementation) into account.

0..1

**Table 3.293: ECU Timing**

*Description* Additions to the BSW Module on the interface level during integration. It is used for example to add

<span id="page-422-3"></span>0..\*

0..1

**Table 3.294: BSW Module Interface Extension**

423 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Basic Software Module Entries in response to the ECU configuration, for example callback

decisions.

Consumed by [Create Service Component](#page-394-1) 0..1 Additional information for fine tuning configuration

*Brief Description* TimingDescription and TimingConstraints for a concrete ECU

EcuTiming 1

*Relation Type Related Element Mult. Note*

Consumed by [Configure OS](#page-387-0) 0..1 Consumed by [Configure RTE](#page-388-1) 0..1

[Manager](#page-390-1)

<span id="page-422-1"></span>**3.6.2.6 BSW Module Interface Extension**

*Artifact* **BSW Module Interface Extension**

declarations.

*Relation Type Related Element Mult. Note*

[Configuration Code](#page-401-1)

BswModuleDescription 1

BswModuleEntry 1

*Kind* AUTOSAR XML

Produced by [Generate BSW](#page-401-1)

Aggregated by [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

<span id="page-423-0"></span>**3.6.2.7 BSW Module Behavior Extension**

*Artifact* **BSW Module Behavior Extension**

*Relation Type Related Element Mult. Note*

[Configuration Code](#page-401-1)

<span id="page-423-1"></span>**3.6.2.8 BSW Module Implementation Extension**

*Relation Type Related Element Mult. Note*

[Configuration Code](#page-401-1)

*Artifact* **BSW Module Implementation Extension**

BswInternalBehavior 1

*Kind* AUTOSAR XML

Produced by [Generate BSW](#page-401-1)

Aggregated by [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

Consumed by [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

*Brief Description*

Use meta model element

*Brief Description*

Use meta model element

*Kind* AUTOSAR XML

Produced by [Generate BSW](#page-401-1)

Aggregated by [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

purposes in response to configuration parameters.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

to add information on resource consumption.

Produced by [Measure Resources](#page-417-1) 0..\* Meth.bindingTime = PostBuild

BswImplementation 1

*Description* Additions to the BSW Module on the behavior level during integration. It can for example be used to

<span id="page-423-2"></span>0..\*

0..1

**Table 3.295: BSW Module Behavior Extension**

*Description* Additions to the BSW Module on the implementation level during integration. It is used for example

<span id="page-423-3"></span>0..\*

0..1

**Table 3.296: BSW Module Implementation Extension**

424 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

add local data declaration (constantMemory, staticMemory, perInstanceMemory) for calibration

0..1 Meth.bindingTime = SystemDesignTime

<span id="page-424-0"></span>**3.6.2.9 ECU Configuration Values**

*Artifact* **ECU Configuration Values**

integration.

[Allocation](#page-177-1)

[Configuration](#page-382-1)

Produced by [Prepare ECU Configuration](#page-98-1) 1

In/out [Configure BSW and RTE](#page-100-1) 1 In/out [Configure Com](#page-397-1) 1

In/out [Configure ECUC](#page-385-0) 1

[abstraction](#page-398-1)

In/out [Configure MCAL](#page-399-1) 1

[Management](#page-391-1)

In/out [Configure NvM](#page-392-1) 1 In/out [Configure OS](#page-387-0) 1 In/out [Configure RTE](#page-388-1) 1 In/out [Configure Transformer](#page-400-1) 1

[Manager](#page-390-1)

[Configuration](#page-382-2)

Consumed by [Define ECU Timing](#page-383-1) 1

In/out [Configure IO Hardware](#page-398-1)

In/out [Configure Mode](#page-391-1)

In/out [Configure Watchdog](#page-390-1)

In/out [Generate Updated ECU](#page-382-2)

*Kind* AUTOSAR XML

Produced by [Configure Memmap](#page-177-1)

Produced by [Generate Base Ecu](#page-382-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Description* First of all, the ECU Configuration Values contain a link to the System element which comes with the ECU Extract thus it can be used as a root element for integration on this ECU.

Basic Software Module Vendor-Specific Configuration Parameter Definition.

Produced by [Create Service Component](#page-394-1) 1 Enter links to the created SwComponentPrototypes.

Produced by [Generate RTE](#page-406-0) 0..1 Optional output for the configuration of the OS.

In/out [Configure Diagnostics](#page-393-1) 1 Configuration Values for DEM, DCM, DLT, FIM.

1

1

1

5

425 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-424-1"></span>Furtheron, it contains a collection of all configuration values for an ECU, which is gradually filled. Starting with the root element EcucValueCollection it contains the actual configuration settings Ecuc ModuleConfigurationValues for each module including the RTE. Note that due to their strong interrelation, these parts are not considered as separate artifacts in the use cases for ECU

1 MemMapAllocation:

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = CodeGenerationTime

1 The task "Generate Updated ECU Configuration" consumes the initial ECU configuration values and produces the updated ECU configuration values.

1 Meth.bindingTime = SystemDesignTime

A special set of configuration values is the so-called EcuC-configuration: It contains the configuration values which are relevant for the whole ECU. Tools that interpret the configuration values need to know the underlying parameter definition. Therefore, in addition to the configuration values, each EcucValueCollection contains a link and the version of the parameter definition to which it adheres. This parameter definition is either part of the AUTOSAR Standardized ECU Configuration Parameter Definition or, in case of vendor specific extensions, is given by the artifact

*Brief Description* The collection of all configuration values for an ECU.

*Relation Type Related Element Mult. Note*

1 MemMapAllocation: Mapping of the abstract sections

specific MemMapAddressingModes. Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = LinkTime

RTE configuration).

1 find the Predefiined Variant to be used

Meth.bindingTime = CodeGenerationTime

specific MemMapAddressingModes. Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

0..1 moduleDescription: List of used BSW modules (Ecuc ValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

0..1 RteImplementationRef: Existence of SWCs could be

SwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

Meth.bindingTime = CompileTime

1 MemMapAllocation: Mapipng of the abstract sections

(SwAddressMethods for generic mapping resp. Memory Section Elements for specific mapping) to the compiler

on ECU configuration values, especially for the DCM.

identified by usage of the RTE ECU Configuration "Rte

(SwAddressMethods for generic mapping resp. Memory Section Elements for specific mapping) to the compiler

4

1

1

1

1

Consumed by [Generate Scheduler](#page-407-1) 1 Configuration values for the BSW Scheduler (subset of

Consumed by [Create Service Component](#page-394-1) 0..1 The creation of Service Component details may depend

1

**Table 3.297: ECU Configuration Values**

426 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Generate ECU Executable](#page-413-1) 0..1 may be used to set up build environment

Consumed by [Generate OS](#page-408-1) 1 Meth.bindingTime = SystemDesignTime Consumed by [Generate RTE](#page-406-0) 1 Meth.bindingTime = SystemDesignTime

*Artifact* **ECU Configuration Values**

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate BSW Postbuild](#page-440-1)

Consumed by [Generate BSW Precompile](#page-438-2)

Consumed by [Generate BSW Source](#page-439-1) [Code](#page-439-1)

Consumed by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Consumed by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

Consumed by [Generate SWC Memory](#page-181-0)

Consumed by [Generate BSW Memory](#page-179-0)

Consumed by [Generate SWC Memory](#page-181-0)

Values

Use meta model element

Use meta model element

[Configuration Code](#page-401-1)

[Configuration Code](#page-440-1)

[Configuration Header](#page-438-2)

Consumed by [Generate BSW and RTE](#page-108-3) 1

[Mapping Header](#page-181-0)

[Mapping Header](#page-179-0)

[Mapping Header](#page-181-0)

EcucModuleConfiguration

EcucValueCollection 1

[Mapping Header](#page-179-0)

Consumed by [Generate BSW](#page-401-1)

that contains only the description of data owned by the

Meth.bindingTime = CodeGenerationTime

<span id="page-426-0"></span>**3.6.2.10 RTE Implementation Description**

*Relation Type Related Element Mult. Note*

<span id="page-426-1"></span>**3.6.2.11 RTE Prebuild Configuration Header**

*Relation Type Related Element Mult. Note*

*Artifact* **RTE Prebuild Configuration Header**

*Kind* Bound Source Code

Produced by [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

BswImplementation 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products *Brief Description* Implementation Description for the RTE, generated by the RTE generator.

calibration, which is considered as a separate artifact.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

bound later than code generation time but before build time.

Consumed by [Compile ECU Source Code](#page-411-1) 0..1 Meth.bindingTime = PreCompileTime

Produced by [Generate RTE](#page-406-0) 1 Meth.bindingTime = CodeGenerationTime

*Description* Implementation Description for the RTE, generated by the RTE generator. Uses the format of Bsw

Produced by [Generate Scheduler](#page-407-1) 0..1 Creates a subset of the RTE implementation description

**Table 3.298: RTE Implementation Description**

*Brief Description* RTE Prebuild Configuration Header File. It defines all variants for the RTE code which have to be

*Description* RTE Prebuild Configuration Header File. It defines the setting of all variants for the RTE code (via

**Table 3.299: RTE Prebuild Configuration Header**

427 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

macro code) which have to be bound later than code generation time but before build time.

<span id="page-426-3"></span>1 Meth.bindingTime = PreCompileTime

<span id="page-426-2"></span>Implementation. This artifact is required to provide information for other generators and the build process, namely memory section. It aggregates also the support data for measurement and

BSW Scheduler.

*Artifact* **RTE Implementation Description**

*Kind* AUTOSAR XML

Use meta model element

<span id="page-427-0"></span>**3.6.2.12 Calibration Parameter Value Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

The next case is not modelled within AUTOSAR in detail:

Consumed by [Generate RTE](#page-406-0) 0..1 Meth.bindingTime = SystemDesignTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

<span id="page-427-3"></span>• assign calibration parameters to a logical function • assign measurement variables to a logical function

*Description* As set of nested McFunction elements to be used as input to generate A2L. Its purpose is to

Consumed by [Generate A2L](#page-416-1) 0..1 This input is needed if the keyword FUNCTION shall be

**Table 3.301: MC Function Model**

428 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

It shall support the generation of the FUNCTION keyword and related elements defined in ASAM

An MC Function Model refers to the data descriptions in other AUTOSAR XML artifacts either via entries in the ECU Flat Map or via McDataInstances being part of Measurement and Calibration

supported in the generated A2L.

and ImplementationDataTypes

*Relation Type Related Element Mult. Note*

CalibrationParameterValue

*Brief Description* A functional model to be used for A2L generation.

MCD-2 MC.

Support Data.

Produced by [Create MC Function Model](#page-404-1) 1

*Relation Type Related Element Mult. Note*

• structure functions hierarchically

McFunction 1

*Description* A set of calibration parameter values used to initialize the memory objects which implement

<span id="page-427-2"></span>calibration parameters. The values are specific for the software component instances in ECU scope. They will override any initial values defined for those parameters within the ECU Extract. The parameter values can be defined as ApplicationDataTypes or as ImplementationDataTypes which has several use cases. These two use cases are supported by the RTE generation phase: • Parameter values defined as ImplementationDataTypes can be used as instance specific initialization for calibration parameters within components as soon as the respective

ImplementationDataTypes are available (which must be the case for RTE generation anyhow). • Parameter values defined as ApplicationDataTypes can be used as instance specific initialization

• Parameter values defined as ApplicationDataTypes can be used to exchange initial values with the component vendor not publishing the transformation algorithm between ApplicationDataTypes

for calibration parameters which are only defined with ApplicationDataTypes.

1

1

**Table 3.300: Calibration Parameter Value Set**

*Artifact* **Calibration Parameter Value Set**

*Brief Description* Calibration Parameter Value Setting

*Kind* AUTOSAR XML

Use meta model element

Produced by [Provide RTE Calibration](#page-380-1) [Dataset](#page-380-1)

Set

<span id="page-427-1"></span>**3.6.2.13 MC Function Model**

*Artifact* **MC Function Model**

*Kind* AUTOSAR XML

Use meta model element

<span id="page-428-0"></span>**3.6.2.14 Local Measurement and Calibration Support Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Brief Description* Generated artifact, which supports the later generation of "A2L"-files for measurement and calibration data which are owned locally by a component or module. *Description* Generated artifact which is used as an input for the later generation of "A2L"-files for measurement

component or module, but it is considered as a separate artifact.

<span id="page-428-3"></span>0..\*

Consumed by [Create MC Function Model](#page-404-1) 0..\* Used if the MC Function Model shall refer to McData

**Table 3.302: Local Measurement and Calibration Support Data**

*Brief Description* RTE generator output, which supports the later generation of "A2L"-files for the measurement and

*Description* RTE generator output, which is used as an input for the later generation of "A2L"-files for

and calibration. It relates the measurment and calibration data listed in the ECU FlatMap to the C-variables used locally within a component or module (this is relevant only valid for those parameters and variables, which are not implemented by the RTE) . In addition, it contains all configuration data which are relevant for the A2L generator (e.g. the access method to calibration

This XML-artifact is linked via a (splitable) aggregation to the Implementation Description of the

<span id="page-428-2"></span>support.

measurement and calibration. It relates the measurement and calibration data listed in the ECU Flat Map to the C-variables of the generated RTE code. For all these data it contains copies of the attributes which are relevant for A2L generation. In additions it contains all configuration data which are relevant for the A2L generator (namely the access method to calibration data which is supported by the RTE). This XML-artifact is linked via a (splitable) aggregation to the RTE Implementation

• Its shortName copied from the ECU Flat Map to be used as identifier and for display by the MC

• The category copied from the corresponding data type (ApplicationDataType if defined, otherwise

5

• The symbol used in the programing language. It will be used to find out the actual memory address by the final generation tool with the help of linker generated information.

5

429 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

1 Meth.bindingTime = CodeGenerationTime

Instances allocated by BSW modules without RTE

*Artifact* **Local Measurement and Calibration Support Data**

data whithin a Complex Driver).

McSupportData 1

<span id="page-428-1"></span>**3.6.2.15 RTE Measurement and Calibration Support Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Description, but is considered as a separate artifact. The most important attributes for each data instance are:

ImplementationDataType) as far as applicable.

calibration data which are owned by the RTE.

*Artifact* **RTE Measurement and Calibration Support Data**

system.

*Relation Type Related Element Mult. Note*

*Kind* AUTOSAR XML

Use meta model element

Aggregated by [BSW Module Integration](#page-419-2) [Bundle](#page-419-2)

Produced by [Generate Local MC Data](#page-403-0) [Support](#page-403-0)

Consumed by [Generate A2L](#page-416-1) 0..\*

support data related only to the data owned by the BSW

Meth.bindingTime = CodeGenerationTime

Instances allocated by the RTE.

4

Produced by [Generate RTE](#page-406-0) 0..1 Meth.bindingTime = CodeGenerationTime

Produced by [Generate Scheduler](#page-407-1) 0..1 Creates a subset of the measurement & calibration

Consumed by [Create MC Function Model](#page-404-1) 0..1 Used if the MC Function Model shall refer to McData

**Table 3.303: RTE Measurement and Calibration Support Data**

4 • All aggregated and referred elements like CompuMethod or BaseType describing the data (with the exception of the Flat Map) are completely copied from "upstream" information. Therefore this artifact is a self-contained description which can be forwarded to the A2L generator without

Scheduler.

<span id="page-429-1"></span>The output of an RTE generator can consist of both generated code and configuration for "library" code that may be supplied as either object code or source code. Both configured and generated code reference standard definitions that are defined in one of two standardized header files: The RTE Header File and the Lifecycle Header File. These header files are not explicitly shown in the methodology, as in all tasks they appear with the RTE source code. For details refer to document ID

Apart from this, the file structure is not standardized, and therefore represented as one single artifact in the methodology. In general, the RTE code can be partitioned in several files. The partitioning depends on the RTE vendor's software design and generation strategy. Nevertheless it shall be possible to clearly identify code and header files which are part of the RTE module.

*Artifact* **RTE Measurement and Calibration Support Data**

*Relation Type Related Element Mult. Note*

Consumed by [Generate A2L](#page-416-1) 1

*Kind* AUTOSAR XML

<span id="page-429-0"></span>**3.6.2.16 RTE Source Code**

*Artifact* **RTE Source Code**

*Kind* Source Code

Use meta model element

needing related descriptions.

McSupportData 1

*Brief Description* Source code implementiing the RTE on a CPU. *Description* Source code implementing the RTE on a CPU.

84 CP\_SWS\_RTE.

*Relation Type Related Element Mult. Note*

Produced by [Generate BSW and RTE](#page-108-3) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Produced by [Generate RTE](#page-406-0) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Compile ECU Source Code](#page-411-1) 1 Meth.bindingTime = CodeGenerationTime

**Table 3.304: RTE Source Code**

430 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-430-0"></span>**3.6.2.17 BSW Scheduler Code**

*Artifact* **BSW Scheduler Code**

*Kind* Source Code

<span id="page-430-1"></span>**3.6.2.18 OS Generated Code**

*Artifact* **OS Generated Code**

*Kind* Source Code

*Brief Description* OS configuration generated code

<span id="page-430-2"></span>**3.6.2.19 RTE Postbuild Variants Dataset**

runtime.

*Relation Type Related Element Mult. Note*

*Kind* Bound Source Code

Produced by [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

*Artifact* **RTE Postbuild Variants Dataset**

*Relation Type Related Element Mult. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Description* OS configuration generated code. OS configuration code are composed of header and C files.

<span id="page-430-5"></span>**Table 3.306: OS Generated Code**

*Description* Generated code used to resolve postbuild variants in the RTE. It consists of a c-file and a header file:

**Table 3.307: RTE Postbuild Variants Dataset**

431 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

• The RTE generator must generate a Rte\_PBCfg.c file containing the declarations and

initializations of one or more RTE post build variants. Only one of these variants can be active at

• The RTE generator shall generate in the Rte\_PBCfg.h file the SchM\_ConfigType type declaration of the predefined post build variants data structure. This header file must be used by other RTE

1 Meth.bindingTime = PostBuild

Produced by [Generate OS](#page-408-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Compile ECU Source Code](#page-411-1) 1 Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

modules to resolve their runtime variabilities.

*Brief Description* Generated code used to resolve postbuild variants in the RTE.

<span id="page-430-4"></span>These will be compiled with the source code in the build process (see Compile Source Code).

*Description* Generated Code implementing the BSW Scheduler. It can be source or macro code.

Produced by [Generate RTE](#page-406-0) 1 Meth.bindingTime = CodeGenerationTime Produced by [Generate Scheduler](#page-407-1) 1 Meth.bindingTime = CodeGenerationTime Consumed by [Compile ECU Source Code](#page-411-1) 1 Meth.bindingTime = CodeGenerationTime

<span id="page-430-3"></span>**Table 3.305: BSW Scheduler Code**

*Brief Description* Generated Code implementing the BSW Scheduler.

*Relation Type Related Element Mult. Note*

<span id="page-431-0"></span>**3.6.2.20 ECU Object Code**

*Artifact* **ECU Object Code**

*Kind* Object Code

<span id="page-431-1"></span>**3.6.2.21 ECU Executable**

*Kind* Executable

Produced by [Link ECU Code after](#page-441-1)

Produced by [Link ECU Code during Link](#page-442-1)

*Artifact* **ECU Executable**

use cases.

Aggregated by [ECU Software Delivered](#page-420-1) 1..\*

*Relation Type Related Element Mult. Note*

[Precompile Configuration](#page-441-1)

[Time Configuration](#page-442-1)

Consumed by [Measure Resources](#page-417-1) 1

Consumed by [Link ECU Code during Link](#page-442-1)

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Produced by [Compile ECU Source Code](#page-411-1) 1..\* Meth.bindingTime = CompileTime Consumed by [Generate ECU Executable](#page-413-1) 1..\* from generated or delivered source code

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Produced by [Generate ECU Executable](#page-413-1) 1 Meth.bindingTime = LinkTime

*Brief Description* The executable image containing all the fully integrated software ready to download to an ECU. *Description* The executable image containing all the fully integrated software ready to download to an ECU. This

1

1

**Table 3.309: ECU Executable**

432 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-431-3"></span>To be distinguished from code files which are already delivered as object code for integration (see

<span id="page-431-2"></span>work product and its format is not defined by AUTOSAR, it is only included for completeness of the

Meth.bindingTime = CompileTime

Basic Software Module Object Code or Atomic Software Component Object Code).

1..\*

**Table 3.308: ECU Object Code**

*Description* Object code file produced by compilation during ECU integration.

*Relation Type Related Element Mult. Note*

[Time Configuration](#page-442-1)

<span id="page-432-0"></span>**3.6.2.22 Map of the ECU Executable**

*Artifact* **Map of the ECU Executable**

*Kind* Text

<span id="page-432-1"></span>**3.6.2.23 A2L File**

*Artifact* **A2L File**

*Kind* Text

*Brief Description* Linker map file of the excecutable.

Consumed by [Generate A2L](#page-416-1) 1 Consumed by [Measure Resources](#page-417-1) 0..1

*Relation Type Related Element Mult. Note*

*Brief Description* Input file for measurment and calibration tools.

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Software Delivered](#page-420-1) 0..\*

<span id="page-432-2"></span>**3.6.2.24 MC Driver Support Data**

*Artifact* **MC Driver Support Data**

*Kind* Custom

completeness of the use cases.

measurement and calibration.

completeness of the use cases.

*Relation Type Related Element Mult. Note*

Consumed by [Generate A2L](#page-416-1) 0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

<span id="page-432-4"></span>only included for completeness of the use cases.

Produced by [Generate ECU Executable](#page-413-1) 1 Meth.bindingTime = LinkTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

Produced by [Generate A2L](#page-416-1) 1 Meth.bindingTime = CodeGenerationTime

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Brief Description* Support data describing the specific access of a driver (e.g. XCP) for exchange of data for

*Description* Support data describing the specific access method of a driver (e.g. XCP) in order to exchange data

**Table 3.312: MC Driver Support Data**

433 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

for measurement and calibration. These are the so-called IF-DATA needed in the A2L files. This artifact shall be generated by a driver( e.g. XCP) specific generator out of its ECU configuration. This format is not defined by AUTOSAR. The work product is only included for

*Description* Linker map file of the excecutable. This work product and its format is not defined by AUTOSAR, it is

**Table 3.310: Map of the ECU Executable**

*Description* Input file for measurement and calibration tools related to one ECU. This format is not in the scope

<span id="page-432-5"></span>**Table 3.311: A2L File**

<span id="page-432-3"></span>of AUTOSAR, it is defined by the ASAM organization. The work product is only included for

<span id="page-433-0"></span>**3.6.2.25 MC Additional Config**

*Artifact* **MC Additional Config**

*Kind* Custom

<span id="page-433-2"></span>**3.6.3.1 RTE Generator**

*Tool* **RTE Generator**

<span id="page-433-1"></span>**3.6.3 Tools**

*Brief Description*

*Brief Description*

*Kind*

*Kind*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Guidance

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Guidance

*Description* Framework that uses BSW generators that are being delivered as part of individual modules.

<span id="page-433-4"></span>1

**Table 3.315: BSW Generator Framework**

434 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Description* RTE Generator used for several tasks during ECU integration.

*Relation Type Related Element Mult. Note*

Used [Generate RTE](#page-406-0) 1

Used [Generate Scheduler](#page-407-1) 1

<span id="page-433-3"></span>**3.6.3.2 BSW Generator Framework**

*Tool* **BSW Generator Framework**

Used [Generate BSW](#page-401-1)

*Relation Type Related Element Mult. Note*

[Configuration Code](#page-401-1)

Used [Generate RTE Postbuild](#page-415-0) [Dataset](#page-415-0)

Used [Generate RTE Prebuild](#page-409-1) [Dataset](#page-409-1)

*Description* Additional configuration data needed to generate the A2L file. This format is not defined by

<span id="page-433-6"></span>AUTOSAR. The work product is only included for completeness of the use cases.

**Table 3.313: MC Additional Config**

<span id="page-433-5"></span>1

1

**Table 3.314: RTE Generator**

*Brief Description* External configuration data nedded to generate the A2L file.

*Relation Type Related Element Mult. Note*

Consumed by [Generate A2L](#page-416-1) 0..1

Basic Software Module Object Code

<span id="page-434-0"></span>**3.6.4 ECU Config Classes**

<span id="page-434-2"></span>**3.6.4.1.1 Compile Unconfigured Bsw**

1

Basic Software Module Core Header

> Basic Software Module Core Source Code

*Task Definition* **Compile Unconfigured BSW**

Consumes [Basic Software Module](#page-374-2)

Consumes [Basic Software Module](#page-375-2)

Produces [Basic Software Module](#page-376-3)

1

«input»

«input»

Compile Unconfigured BSW

**Figure 3.152: Compile Unconfigured Bsw**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Description* Compile Unconfigured BSW is the usual step to compile files without any configuration data when

1

1

1

**Table 3.316: Compile Unconfigured BSW**

435 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

no configuration is needed. This can be use either in the pre-compile, link or post-build time.

*Brief Description* Compile unconfigured BSW to get a BSW Module Object Code.

*Relation Type Related Element Mult. Note*

[Core Header](#page-374-2)

[Object Code](#page-376-3)

Used tool [Compiler](#page-197-3) 1

[Core Source Code](#page-375-2)

<span id="page-434-3"></span>Compiler

«used tool»

«output» 1

<span id="page-434-1"></span>**3.6.4.1 Tasks**

Basic Software Module Object Code

<span id="page-435-0"></span>**3.6.4.1.2 Compile Configured Bsw**

BSW Module Configuration Header

1

«input»

Basic Software Module Core Source Code

*Task Definition* **Compile Configured BSW**

Consumes [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

[Core Header](#page-374-2)

[Object Code](#page-376-3)

Used tool [Compiler](#page-197-3) 1

[Core Source Code](#page-375-2)

Consumes [Basic Software Module](#page-374-2)

Consumes [Basic Software Module](#page-375-2)

Produces [Basic Software Module](#page-376-3)

1

«input»

*Brief Description* Compile Configured BSW to get a BSW Module Object Code

is done in the pre-compile time. *Relation Type Related Element Mult. Note*

File

1 «input»

Basic Software Module Core Header Compile Configured BSW

<span id="page-435-1"></span>**Figure 3.153: Compile Configured Bsw**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Description* Compile Configured BSW to get a Basic Software Module Object Code used in the link steps. This

1

1

1

1

**Table 3.317: Compile Configured BSW**

436 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Compiler

Configured BSW is representing C files that have already included all needed configured data. This

«used tool»

«output» 1

BSW Module Configuration Data Object Code

<span id="page-436-0"></span>**3.6.4.1.3 Compile BSW Configuration Data**

Basic Software Module Core Header

1

1

«input»

BSW Module Configuration Data Source Code

> BSW Module Configuration Header File

*Task Definition* **Compile BSW Configuration Data**

Consumes [BSW Module Configuration](#page-444-2)

Consumes [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

Produces [BSW Module Configuration](#page-445-3)

Consumes [Basic Software Module](#page-374-2)

*Brief Description* Compile BSW Configuration Data during link time

*Relation Type Related Element Mult. Note*

[Data Source Code](#page-444-2)

[Core Header](#page-374-2)

Used tool [Compiler](#page-197-3) 1

[Data Object Code](#page-445-3)

1 «input» Compile BSW Configuration Data

«input» «output» 1

**Figure 3.154: Compile BSW Configuration Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Description* Compile BSW Configuration Data during link-time- or post-build configuration to get the Basic Software Module Configuration Data Object Code used in the link steps.

1

1

1

1

**Table 3.318: Compile BSW Configuration Data**

437 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-436-1"></span>Compiler

«used tool»

Module Object Code

«output» 1

<span id="page-437-0"></span>**3.6.4.1.4 Compile Generated BSW**

BSW Module Configuration Header File

BSW Module Completely

*Task Definition* **Compile Generated BSW**

Consumes [BSW Module Completely](#page-444-3)

Consumes [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

[Object Code](#page-376-3)

Used tool [Compiler](#page-197-3) 1

Produces [Basic Software Module](#page-376-3)

*Brief Description* Compile generated BSW in the pre-compile time:

*Relation Type Related Element Mult. Note*

[Generated Source Code](#page-444-3)

1

«input»

1

«input»

Compile Generated BSW

Compiler

«used tool»

Generated Source Code Basic Software

<span id="page-437-1"></span>**Figure 3.155: Compile Generated BSW**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Description* Compile generated BSW in the pre-compile time: this generated BSW has been generated with a

1

1

1

**Table 3.319: Compile Generated BSW**

438 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

BSW Configuration generator which generates the complete configuration-specific code.

<span id="page-438-2"></span>Configuration Header File

BSW Module Completely Generated Source Code

BSW Module Configuration Header

File

1

1

<span id="page-438-0"></span>**3.6.4.1.5 Generate BSW Precompile Configuration Header**

*Task Definition* **Generate BSW Precompile Configuration Header**

*Brief Description* Generate BSW Precompile Configuration Header

*Relation Type Related Element Mult. Note*

Consumes [ECU Configuration Values](#page-424-1) 1

<span id="page-438-1"></span>**3.6.4.1.6 Generate BSW Source Code**

«input»

ECU Configuration Values

1

Produces [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

ECU Configuration Values

Generate BSW Precompile

**Figure 3.156: Generate BSW Precompile Configuration Header**

1 «input» «output» 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Description* Generate BSW Pre-compile Configuration Header. The header is used for definition or declaration (in case source code is needed) of the pre-compile configuration data code.

1

Generate BSW Source

Code

**Table 3.320: Generate BSW Precompile Configuration Header**

«output»

**Figure 3.157: Generate BSW Source Code**

439 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

Configuration Header BSW Module

BSW Module Configuration Header

BSW Module Configuration Data Source Code

1

File

1

*Task Definition* **Generate BSW Source Code**

*Relation Type Related Element Mult. Note*

[Generated Source Code](#page-444-3)

<span id="page-439-0"></span>**3.6.4.1.7 Generate BSW Configuration Code**

ECU Configuration Values

1 «input»

see also [Generate BSW Configuration Code](#page-401-1)

Consumes [ECU Configuration Values](#page-424-1) 1

Produces [BSW Module Completely](#page-444-3)

Produces [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks *Brief Description* Generate the source code of a module completely from its precompile configuration.

*Description* Generate the source code of a BSW module completely from its pre-compile configuration. A

<span id="page-439-1"></span>1

1

Generate BSW Configuration Code

**Figure 3.158: Generate BSW Configuration Code**

440 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

«output»

«output»

**Table 3.321: Generate BSW Source Code**

header file may be produced in addition, if required.

BSW Module Configuration

<span id="page-440-1"></span>Header File

1

BSW Module Configuration Data Source Code

1

<span id="page-440-0"></span>**3.6.4.1.8 Generate BSW Postbuild Configuration Code**

«input»

*Task Definition* **Generate BSW Postbuild Configuration Code**

*Relation Type Related Element Mult. Note*

[Data Source Code](#page-444-2)

configuration.

Consumes [ECU Configuration Values](#page-424-1) 1

Produces [BSW Module Configuration](#page-444-2)

Produces [BSW Module Configuration](#page-443-3) [Header File](#page-443-3)

ECU Configuration Values

1

Generate BSW Postbuild Configuration Code

**Figure 3.159: Generate BSW Postbuild Configuration Code**

*Description* Generate the source code and associated header for data structures that can be used for postbuild

1

1

**Table 3.322: Generate BSW Postbuild Configuration Code**

441 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

*Brief Description* Generate the code for data structures that can be used for postbuild configuration.

«output»

«output»

«output» 1

<span id="page-441-0"></span>**3.6.4.1.9 Link ECU after Precompile Configuration**

1..\* «input»

*Task Definition* **Link ECU Code after Precompile Configuration**

*Relation Type Related Element Mult. Note*

[Object Code](#page-376-3)

Produces [ECU Executable](#page-431-2) 1 Used tool [Linker](#page-197-4) 1

*Brief Description* Link the ECU code in the pre-compile time Configuration Class

Object Code

Consumes [Basic Software Module](#page-376-3)

Link ECU Code after Precompile Configuration Basic Software Module ECU Executable

<span id="page-441-1"></span>Linker

**Figure 3.160: Link ECU after Precompile Configuration**

*Description* Link the different BSW modules object code in the pre-compile Configuration Class. All parameters

1..\*

**Table 3.323: Link ECU Code after Precompile Configuration**

442 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

«used tool»

values for configurable elements have been already fixed and are effective after compilation time.

<span id="page-442-0"></span>**3.6.4.1.10 Link ECU Code During Link Time Configuration**

«input»

BSW Module Configuration Data Object Code

1..\*

1..\*

*Task Definition* **Link ECU Code during Link Time Configuration**

*Relation Type Related Element Mult. Note*

[Data Object Code](#page-445-3)

[Object Code](#page-376-3)

Consumes [ECU Object Code](#page-431-3) 1..\* Produces [ECU Executable](#page-431-2) 1 Used tool [Linker](#page-197-4) 1

«input»

«input»

ECU Object Code

*Brief Description* Link ECU Code during Link Time *Description* Link ECU Code during Link Time

Consumes [BSW Module Configuration](#page-445-3)

Consumes [Basic Software Module](#page-376-3)

Basic Software Module Object Code

1..\*

Link ECU Code during Link Time

**Figure 3.161: Link ECU Code During Link Time Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

1..\*

1..\*

**Table 3.324: Link ECU Code during Link Time Configuration**

443 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Configuration ECU Executable

«used tool»

«output» 1

<span id="page-442-1"></span>Linker

Data Loadable to ECU Memory

<span id="page-443-0"></span>**3.6.4.1.11 Link ECU Code During Post-build Time**

«input»

*Task Definition* **Link ECU Code during Post-Build Time**

*Brief Description* Link ECU Code during post-build time loadable .

in the ECU memory. *Relation Type Related Element Mult. Note*

[Data Object Code](#page-445-3)

[Data Loadable to ECU](#page-445-2)

<span id="page-443-2"></span>**3.6.4.2.1 BSW Module Configuration Header File**

configuration code only).

*Relation Type Related Element Mult. Note*

*Brief Description* C-header file generated from the configuration data of a BSW module.

*Artifact* **BSW Module Configuration Header File**

Consumes [BSW Module Configuration](#page-445-3)

Produces [BSW Module Configuration](#page-445-2)

<span id="page-443-1"></span>**3.6.4.2 Work Products**

*Kind* Bound Source Code

[Memory](#page-445-2)

Used tool [Linker](#page-197-4) 1

BSW Module Configuration Data Object Code

Link ECU Code during Post-Build

1..\* 1

Time BSW Module Configuration

«output»

<span id="page-443-4"></span>Linker

data file that contain all configured parameters. The result of the link is a hex file that will be loadable

**Figure 3.162: Link ECU Code During Post-build Time**

*Description* Link ECU Code during post-build time. The objects used for this link are coming from configuration

1..\*

1

**Table 3.325: Link ECU Code during Post-Build Time**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Work Products

<span id="page-443-3"></span>5

444 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

possible for pre-compile configuration) or containing additional declarations (needed by generated

*Description* C-header file generated from the configuration data of a BSW module, defining the data (only

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Tasks

«used tool»

4

1

1

1

1

1

**Table 3.326: BSW Module Configuration Header File**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Work Products *Brief Description* Generated BSW source code implementing the complete module after inclusion of pre-compilation

*Description* Generated BSW source code implementing the complete module after inclusion of pre-compilation configuration data. In this case, no core code is delivered by the module vendor.

<span id="page-444-3"></span>1

**Table 3.327: BSW Module Completely Generated Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Work Products

<span id="page-444-2"></span>5

445 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Brief Description* BSW source code generated from configuration data, implementing only the data. *Description* BSW source code generated from configuration data, implementing only the data.

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

<span id="page-444-0"></span>**3.6.4.2.2 BSW Module Completely Generated Source Code**

*Artifact* **BSW Module Completely Generated Source Code**

configuration data.

*Relation Type Related Element Mult. Note*

<span id="page-444-1"></span>**3.6.4.2.3 BSW Module Configuration Data Source Code**

*Artifact* **BSW Module Configuration Data Source Code**

*Relation Type Related Element Mult. Note*

*Kind* Source Code

Produced by [Generate BSW Source](#page-439-1) [Code](#page-439-1)

*Kind* Bound Source Code

Consumed by [Compile Generated BSW](#page-437-1) 1

*Artifact* **BSW Module Configuration Header File**

[Configuration Code](#page-401-1)

[Configuration Code](#page-440-1)

[Configuration Header](#page-438-2)

Produced by [Generate BSW and RTE](#page-108-3) 1

Consumed by [Compile Configured BSW](#page-435-1) 1 Consumed by [Compile Generated BSW](#page-437-1) 1

Produced by [Generate BSW](#page-401-1)

Produced by [Generate BSW Postbuild](#page-440-1)

Produced by [Generate BSW Precompile](#page-438-2)

Consumed by [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Produced by [Generate BSW Source](#page-439-1) [Code](#page-439-1)

4

1

1

1

**Table 3.328: BSW Module Configuration Data Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Work Products

*Description* Generated & compiled configuration data for link-time or postbuild configuration of a BSW module.

<span id="page-445-3"></span>1

1..\*

1..\*

<span id="page-445-1"></span>**3.6.4.2.5 BSW Module Configuration Data Loadable to ECU Memory**

*Brief Description* Generated loadable configuration data for post-build configuration of a BSW module. *Description* Generated loadable configuration data for post-build configuration of a BSW module.

*Artifact* **BSW Module Configuration Data Loadable to ECU Memory**

*Relation Type Related Element Mult. Note*

Aggregated by [ECU Software Delivered](#page-420-1) 0..\*

[Post-Build Time](#page-443-4)

**Table 3.329: BSW Module Configuration Data Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU Config Classes::Work Products

<span id="page-445-2"></span>1

**Table 3.330: BSW Module Configuration Data Loadable to ECU Memory**

446 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Consumed by [Compile ECU Source Code](#page-411-1) 0..\* Meth.bindingTime = CodeGenerationTime

*Artifact* **BSW Module Configuration Data Source Code**

[Configuration Code](#page-401-1)

[Configuration Code](#page-440-1)

<span id="page-445-0"></span>**3.6.4.2.4 BSW Module Configuration Data Object Code**

*Brief Description* Generated data for link-time or postbuild configuration of a BSW module.

*Artifact* **BSW Module Configuration Data Object Code**

*Relation Type Related Element Mult. Note*

[Time Configuration](#page-442-1)

[Post-Build Time](#page-443-4)

Produced by [Generate BSW and RTE](#page-108-3) 1

Produced by [Generate BSW](#page-401-1)

*Kind* Object Code

Produced by [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

Consumed by [Link ECU Code during Link](#page-442-1)

Consumed by [Link ECU Code during](#page-443-4)

*Kind* Configuration Data Set

Produced by [Link ECU Code during](#page-443-4)

Produced by [Generate BSW Postbuild](#page-440-1)

Consumed by [Compile BSW Configuration](#page-436-1) [Data](#page-436-1)

<span id="page-446-0"></span>**A Mentioned Class Tables**

<span id="page-446-2"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

*Class* **ARPackage**

*[Referrable](#page-453-2)*

*Aggregated by* [ARPackage](#page-446-1)[.arPackage,](#page-447-3) AUTOSAR.arPackage *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

Set, Unit, UnitGroup, *UploadablePackageElement*, ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

<span id="page-446-1"></span>**Table A.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

5

447 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-453-2) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-447-1) ApplicabilityInfoSet, Application

> Partition, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModule Description, BswModuleEntry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceToBswModuleEntryBlueprintMapping, Collection, CompuMethod, Consistency NeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CpSoftwareCluster, Cp SoftwareClusterBinaryManifestDescriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResource Pool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, DataConstr, DataExchangePoint, DataTransformation Set, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, Ecuc DefinitionCollection, EcucDestinationUriDefSet, EcucModuleConfigurationValues, EcucModuleDef, Ecuc ValueCollection, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, [Evaluated](#page-451-0) [VariantSet,](#page-451-0) FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, [Flat](#page-451-1) [Map,](#page-451-1) GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722TpConnection*, IPSec ConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, ImpositionTime DefinitionGroup, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycle InfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, Os TaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *[PortInterface](#page-453-0)*, PortInterfaceMappingSet, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, SwComponentMapping Constraints, *SwComponentType*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, Swc BswMapping, System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, Tcp OptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-447-1"></span>**Table A.2: ARPackage**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-446-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

<span id="page-447-0"></span>**Table A.3: AliasNameSet**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-446-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

448 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-453-2)*, *SwComponentType* 5

aliasName AliasNameAssignment \* aggr AliasNames contained in the AliasNameSet.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=aliasName.shortLabel, aliasName.variation

<span id="page-447-3"></span>arPackage [ARPackage](#page-446-1) \* aggr This represents a sub package within an ARPackage,

<span id="page-447-2"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AliasNameSet**

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-453-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

A2L-Generator.

*Class AtomicSwComponentType* (abstract)

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

<span id="page-448-2"></span>**Tags:** atp.Splitkey=symbolProps.shortName

may be evaluated at earliest. At this point in time all referenced system constants shall have a value.

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

*Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

internalBehavior [SwcInternalBehavior](#page-458-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

<span id="page-448-3"></span>symbolProps [SymbolProps](#page-461-1) 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This class represents a condition which is computed based on system constants according to the specified expression. The expected result is considered as boolean value.

<span id="page-448-1"></span>bindingTime BindingTimeEnum 1 attr This attribute specifies the point in time when condition

<span id="page-448-0"></span>**Table A.5: ConditionByFormula**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

449 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Table A.4: AtomicSwComponentType**

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

**Tags:** xml.attribute=true

*Class AtomicSwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

<span id="page-448-4"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **ConditionByFormula**

• "0" represents "false";

*Class* **EcuInstance**

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• a value other than zero is considered "true" *Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula Aggregated by* [VariationPoint](#page-461-0)[.swSyscond,](#page-462-0) VariationPointProxy.conditionAccess

The result of the expression is interpreted as a condition.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

*Element*, *[Referrable](#page-453-2)*

*Attribute Type Mult. Kind Note*

reference to an ECU specified with the ECU resource description.

IPduGroups are applicable for which Communication

Instance via the top level ISignalIPduGroup.

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

IPdu Groups are applicable for which Communication

available channels will be woken up as soon as at least one channel wakeup occurs. If PNCs are configured, then all PNCs will be requested upon a channel wakeup.

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

FunctionRouteSignals of the AUTOSAR COM module in

FunctionRx of the AUTOSAR COM module in seconds.

FunctionTx of the AUTOSAR COM module in seconds.

minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming has cyclic Timing assigned or eventControlledTiming with numberOf

inter-Ecu Client/Server communication.

associatedConsumedProvidedServiceInstance

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other ISignalIPduGroups than these contained ISignalIPdu Groups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an Ecu

4

ISignalIPduGroup \* ref With this reference it is possible to identify which ISignal

**Tags:**

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

Boolean 0..1 attr If this parameter is available and set to true, then all

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

Boolean 0..1 attr Enables for the Com module of this EcuInstance the

**Tags:**

**Tags:**

dltConfig DltConfig 0..1 aggr Describes the Dlt configuration on this EcuInstance. 5

450 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Point.shortLabel

Repetitions > 0).

\* aggr CommunicationControllers of the ECU.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

seconds.

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

Connector/ ECU.

Connector/ ECU.

*Class* **EcuInstance**

ConsumedProvided ServiceInstanceGroup

associatedCom IPduGroup

associated Consumed Provided ServiceInstance Group

associatedPdur IPduGroup

channel Synchronous Wakeup

com Configuration GwTimeBase

com

com

ConfigurationRx TimeBase

ConfigurationTx TimeBase

commController Communication

connector Communication

Controller

Connector

comEnable MDTForCyclic Transmission

based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the

PhysicalChannels which have Nm variant set to FULL

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

Note: This flag may only be set to "true" if the feature is supported by both hardware and basic software.

4

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=ecuTaskProxy

derivation shall not be done.

**Tags:** atp.Status=candidate

each time a PNC is requested.

• true: sleep mode is supported • false: sleep mode is not supported

stack on the given EcuInstance.

PNC\_PREPARE\_SLEEP.

and in the ERA.

Protocol) attributes

Boolean 0..1 attr Specifies whether the ECU instance may be put to a "low power mode"

Instance.

Boolean 0..1 attr Defines whether the derivation of SwitchPortGroups

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 0..1 attr If this parameter is available and set to true then all

doIpConfig DoIpConfig 0..1 aggr DoIp configuration on this EcuInstance.

ecuTaskProxy OsTaskProxy \* ref Reference to OsTaskProxies assigned to the Ecu

firewallRule StateDependentFirewall \* ref Firewall rules defined in the context of an EcuInstance.

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps 0..1 ref EcuInstance specific ICMP (Internet Control Message

v2xSupported V2xSupportEnum 0..1 attr This attribute is used to control the existence of the V2X

Boolean 0..1 attr Driver support for wakeup over Bus.

**Table A.6: EcuInstance**

451 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

tcpIpProps EthTcpIpProps 0..1 ref EcuInstance specific TcpIp Stack attributes.

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu. pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

*Class* **EcuInstance**

ethSwitchPort Group Derivation

pncPrepare SleepTimer

sleepMode Supported

wakeUpOver BusSupported

pnc Synchronous Wakeup

values are predefined: "APPROVED" and "REJECTED":

Further values can be approved on a per-company basis; within AUTOSAR only "APPROVED" and "REJECTED"

context of the EvaluatedVariants. The approvalStatus applies to this element (and all of its descendants). In other words, the referenced elements are those that were considered when the predefined variant was evaluated.

was evaluated. LowerMultiplicity is set to 0 to support a

• Approved variants are known to work. • Rejected variants are known NOT to work.

should be recognized.

stepwise approach.

CollectableElement \* ref This represents a particular element which is evaluated in

PredefinedVariant \* ref This metaclass represents one particular variant which

<span id="page-451-1"></span>name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Table A.7: EvaluatedVariantSet**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-446-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

5

452 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Class* **EvaluatedVariantSet**

<span id="page-451-0"></span>particular variants.

EvaluatedVariantSets.

*Element*, *[Referrable](#page-453-2)*

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

evaluated Element

evaluated Variant

*Class* **FlatMap**

Prototype.

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

valid for the given evaluatedVariants.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-453-2)*

*Attribute Type Mult. Kind Note*

be used as an intermediate headline in the table column.

**Tags:** atp.recommendedPackage=EvaluatedVariantSets

*Note* This meta class represents the ability to express if a set of ARElements is able to support one or more

SystemconstantValue resp. postbuildVariantCriterionValue represents one entry.

*Base [ARElement](#page-446-2)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

approvalStatus NameToken 1 attr Defines the approval status of a predefined variant. Two

In other words, for a given set of evaluatedElements this meta class represents a table of evaluated variants, where each PredefinedVariant represents one column. In this column each descendant sw

In a graphical representation each swSystemconstantValueSet / postBuildVariantCriterionValueSet could

If the approvalStatus is "APPROVED" it expresses that the collection of CollectableElements is known be

Note that the EvaluatedVariantSet is a CollectableElement. This allows to establish a hierarchy of

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

**Tags:**

<span id="page-452-0"></span>**Table A.8: FlatMap**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-446-2)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

<span id="page-452-1"></span>symbolProps [SymbolProps](#page-461-1) 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.9: ImplementationDataType**

453 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

Point.shortLabel

4

instance FlatInstanceDescriptor \* aggr A descriptor instance aggregated in the flat map.

*Class* **FlatMap**

*Class* **ImplementationDataType**

C-code.

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *[Referrable](#page-453-2)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

Types of the includedDataTypeSet to be added on enumeration literals, lowerLimit and upperLimit constants

*Class* **IncludedDataTypeSet**

*Class PortInterface* (abstract)

*Aggregated by* [ARPackage](#page-446-1)[.element](#page-447-2)

*Class Referrable* (abstract)

*Base ARObject*

*Base ARObject*

generated with a literalPrefix.

Limit constants created by the RTE.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::IncludedDataTypes

*Aggregated by* BswInternalBehavior.includedDataTypeSet, [SwcInternalBehavior.](#page-458-0)[includedDataTypeSet](#page-459-0)

*Note* An includedDataTypeSet declares that a set of AutosarDataType is used by a basic software module or a

<span id="page-453-1"></span>dataType AutosarDataType \* ref AutosarDataType belonging to the includedDataTypeSet literalPrefix Identifier 0..1 attr LiteralPrefix defines a common prefix for all AutosarData

<span id="page-453-0"></span>**Table A.10: IncludedDataTypeSet**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-446-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-453-2)*

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

<span id="page-453-3"></span>software component for its implementation and the AutosarDataType becomes part of the contract. This information is required if the AutosarDataType is not used for any DataPrototype owned by this software component or if the enumeration literals, lowerLimit and upperLimit constants shall be

The optional literalPrefix is used to add a common prefix on enumeration literals, lowerLimit and upper

created by the RTE.

communication between an

• ServiceSwComponentType • EcuAbstractionSwComponentType

**Stereotypes:** atpVariation

the applied service.

not set.

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-453-2"></span>**Table A.11: PortInterface**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

454 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

**Tags:** vh.latestBindingTime=blueprintDerivationTime

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

5

455 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-454-1"></span>**Table A.12: Referrable**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *Identifiable*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-453-2)*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-458-0)[runnable](#page-460-0) *Attribute Type Mult. Kind Note*

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-454-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Class Referrable* (abstract)

*Class* **RunnableEntity**

shortName Fragment

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

*Attribute Type Mult. Kind Note*

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

5

456 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

implementation.

PortPrototype.

*Class* **RunnableEntity**

dataRead Access

dataReceive PointBy Argument

dataReceive PointByValue

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

5

457 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

implementation.

the implementation.

implementation.

PortPrototype.

*Class* **RunnableEntity**

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

required during the RTE contract phase.

4

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

**Table A.13: RunnableEntity**

458 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

<span id="page-457-0"></span>symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

parameter Access

readLocal Variable

writtenLocal Variable

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

*Class* **SwcInternalBehavior**

to.

arTypedPer Instance Memory

exclusiveArea Policy

explicitInter Runnable Variable

*Referrable*, *[Referrable](#page-453-2)*

SwcExclusiveArea

Policy

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-447-0)*[.internalBehavior,](#page-448-4) *AtpClassifier*.atpFeature

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *InternalBehavior*, *Multilanguage*

<span id="page-458-0"></span>software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

VariableDataPrototype \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

VariableDataPrototype \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

459 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

4

VariableDataPrototype \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

5

460 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[IncludedDataTypeSet](#page-453-3) \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

implicitInter Runnable Variable

<span id="page-459-0"></span>includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

5

461 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-460-0"></span>runnable [RunnableEntity](#page-454-1) \* aggr This is a RunnableEntity specified for the particular Swc

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Parameter

service Dependency SwcService Dependency

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:** atp.Splitkey=variationPointProxy.shortName

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

4

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential

*CppImplementationDataType*.namespace, [ImplementationDataType](#page-452-0)[.symbolProps,](#page-452-1) *[PortInterface](#page-453-0)*.

variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

DocumentationBlock 0..1 aggr This represents a description that documents how the

from the blueprint.

blueprintCondition.

**Tags:** xml.sequenceOffset=28

<span id="page-461-1"></span>**Table A.14: SwcInternalBehavior**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic name that is conform

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *[AtomicSwComponentType](#page-447-0)*[.symbolProps,](#page-448-3)

<span id="page-461-0"></span>**Table A.15: SymbolProps**

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

5

462 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-453-2)*

Criterion is fulfilled.

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

subject to a name clash on the level of RTE source code.

namespace, SecurityEventDefinition.eventSymbolName

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

ParameterData Prototype

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **SymbolProps**

*Class* **VariationPoint**

*Base ARObject*

blueprint Condition

4

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:** xml.sequenceOffset=30

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the multiplicity is 0..1 in order to support

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

BlueprintGenerator 0..1 aggr This represents a description that documents how the

**Tags:**

point.

sdg Sdg 0..1 aggr An optional special data group is attached to every

shortLabel Identifier 0..1 attr This provides a name to the particular variation point to

<span id="page-462-0"></span>swSyscond [ConditionByFormula](#page-448-2) 0..1 aggr This condition acts as Binding Function for the Variation

**Table A.16: VariationPoint**

463 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

*Class* **VariationPoint**

formalBlueprint Generator

postBuildVariant Condition

desc MultiLanguageOverview Paragraph

> PostBuildVariant Condition

<span id="page-463-0"></span>**B Change History**

**lease R4.1.1**

**Number Heading**

appear as hyperlinks in the document.

<span id="page-463-2"></span>**B.1.1 Added Specification Items in 4.1.1**

[\[TR\\_METH\\_00001\]](#page-154-2) Definition of Binding Time for Tasks [\[TR\\_METH\\_00002\]](#page-155-0) Definition of Binding Time for Artifacts

[\[TR\\_METH\\_01001\]](#page-22-10) AUTOSAR methodology assets [\[TR\\_METH\\_01002\]](#page-22-7) AUTOSAR methodology use cases [\[TR\\_METH\\_01003\]](#page-20-5) Scope of the AUTOSAR methodology

[\[TR\\_METH\\_01008\]](#page-22-11) Method Library Element

[\[TR\\_METH\\_01014\]](#page-25-3) Work Product Definition

[\[TR\\_METH\\_01007\]](#page-22-9) Method Library

[\[TR\\_METH\\_01011\]](#page-24-4) Task Definition [\[TR\\_METH\\_01012\]](#page-24-3) Task semantics [\[TR\\_METH\\_01013\]](#page-24-2) Task usage

[\[TR\\_METH\\_01017\]](#page-25-5) Artifact Definition [\[TR\\_METH\\_01018\]](#page-25-2) Kinds of Artifacts [\[TR\\_METH\\_01019\]](#page-26-1) Properties of Artifacts

[\[TR\\_METH\\_01021\]](#page-26-2) Deliverable Definition

[\[TR\\_METH\\_01023\]](#page-28-3) Role Definition [\[TR\\_METH\\_01024\]](#page-28-2) Role assignment [\[TR\\_METH\\_01025\]](#page-29-2) Tool Definition [\[TR\\_METH\\_01026\]](#page-30-2) Guidance definition [\[TR\\_METH\\_01027\]](#page-30-3) Guidance kinds [\[TR\\_METH\\_01028\]](#page-23-4) Usage of tables

[\[TR\\_METH\\_01032\]](#page-31-4) Use case elements [\[TR\\_METH\\_01033\]](#page-32-9) Definition of Activities

[\[TR\\_METH\\_01022\]](#page-26-3) Aggregation of Work Products

[\[TR\\_METH\\_01029\]](#page-32-5) Capability Patterns definition [\[TR\\_METH\\_01030\]](#page-32-6) Composition of Capability Patterns [\[TR\\_METH\\_01031\]](#page-31-3) Adaptability of the AUTOSAR methodology

[\[TR\\_METH\\_01000\]](#page-21-4) Domains of the AUTOSAR methodology

[\[TR\\_METH\\_01005\]](#page-21-5) Restrictions of AUTOSAR methodology [\[TR\\_METH\\_01006\]](#page-22-8) General AUTOSAR methodology concepts

meta model [\[TR\\_METH\\_01010\]](#page-23-3) Overview of Method Library Elements

[\[TR\\_METH\\_01015\]](#page-25-4) Relationship between Roles and Work Products

[\[TR\\_METH\\_01020\]](#page-26-4) Relationship between Artifacts and meta model elements

464 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-463-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_00003\]](#page-155-1) Definition of Binding Time for Artifacts in the context of particular tasks

[\[TR\\_METH\\_01009\]](#page-22-12) Relation of Method Library and Method Library Element to the SPEM

[\[TR\\_METH\\_01004\]](#page-20-6) Support for various stakeholders by the AUTOSAR methodology

[\[TR\\_METH\\_01034\]](#page-32-8) Composition of Activities [\[TR\\_METH\\_01035\]](#page-32-7) Definition of Processes

[\[TR\\_METH\\_01036\]](#page-32-10) Description of overall Use Cases [\[TR\\_METH\\_01037\]](#page-33-2) Precise description of Use Cases [\[TR\\_METH\\_01038\]](#page-34-4) Detailed description of the work flow [\[TR\\_METH\\_01039\]](#page-38-5) AUTOSAR System development overview

[\[TR\\_METH\\_01040\]](#page-38-6) Support of different system views

[\[TR\\_METH\\_01044\]](#page-39-1) Development of a functional view on the system [\[TR\\_METH\\_01045\]](#page-39-2) Development of the [Overall VFB System](#page-235-2)

[\[TR\\_METH\\_01050\]](#page-46-3) [Abstract System Description](#page-273-2) activity [\[TR\\_METH\\_01051\]](#page-46-4) Creation of an overall abstract system

[\[TR\\_METH\\_01059\]](#page-50-3) Kinds of [VFB Atomic Software Component](#page-241-1)s [\[TR\\_METH\\_01060\]](#page-56-5) [Develop an Atomic Software Component](#page-58-0) activity

[\[TR\\_METH\\_01065\]](#page-67-4) [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities [\[TR\\_METH\\_01066\]](#page-67-5) Creation of a [System Extract](#page-271-0) and a [ECU Extract](#page-309-2) [\[TR\\_METH\\_01067\]](#page-68-0) [Abstract System Description](#page-273-2) deliverable [\[TR\\_METH\\_01068\]](#page-71-4) Inputs and Output of the [Design System](#page-74-0) activity [\[TR\\_METH\\_01069\]](#page-71-6) Deployment of AUTOSAR Software Components

[\[TR\\_METH\\_01077\]](#page-79-5) Transformation changes during the [Design Sub-System](#page-80-3) activity

[\[TR\\_METH\\_01082\]](#page-78-4) Use Case: Description of changes between different versions of [System De-](#page-270-0)

465 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01061\]](#page-61-4) [Develop Application Software](#page-62-4) activity

[\[TR\\_METH\\_01076\]](#page-79-3) Collaboration between different organizations

[\[TR\\_METH\\_01079\]](#page-78-1) Use Case: Substitution of existing components [\[TR\\_METH\\_01080\]](#page-78-2) Use Case: Mapping of requirements to the solution [\[TR\\_METH\\_01081\]](#page-78-3) Use Case: Reorganization of the software structure

[\[TR\\_METH\\_01084\]](#page-87-3) Separation of design and development of basic software

[\[TR\\_METH\\_01087\]](#page-93-4) Scope of [Integrate Software for ECU](#page-96-0) activity

[scription](#page-270-0)s [\[TR\\_METH\\_01083\]](#page-87-4) [Design Basic Software](#page-89-4) activity

[\[TR\\_METH\\_01086\]](#page-92-2) [Integrate Software for ECU](#page-96-0) activity

[\[TR\\_METH\\_01088\]](#page-97-2) [Prepare ECU Configuration](#page-98-1) activity [\[TR\\_METH\\_01089\]](#page-99-2) [Configure BSW and RTE](#page-100-1) activity

[\[TR\\_METH\\_01085\]](#page-89-3) [Develop BSW Module](#page-92-3) activity

[\[TR\\_METH\\_01090\]](#page-99-3) [Configure RTE](#page-388-1) task [TR\_METH\_01091] Configure Debug task

[\[TR\\_METH\\_01052\]](#page-46-5) Definition of a constraints in the context of an abstract system

[\[TR\\_METH\\_01053\]](#page-47-1) Definition of a [System Description](#page-270-0) in the context of an abstract system

[\[TR\\_METH\\_01041\]](#page-38-7) Abstract system

[\[TR\\_METH\\_01048\]](#page-40-2) The overall system

[\[TR\\_METH\\_01056\]](#page-49-5) Definition of the VFB [\[TR\\_METH\\_01057\]](#page-50-1) Top-Down approach [\[TR\\_METH\\_01058\]](#page-50-2) Bottom-Up approach

[\[TR\\_METH\\_01043\]](#page-39-6) Sub-System

[\[TR\\_METH\\_01042\]](#page-38-8) Overall technical system

[\[TR\\_METH\\_01046\]](#page-40-0) Development of the system [\[TR\\_METH\\_01047\]](#page-40-1) Two phase development approach

[\[TR\\_METH\\_01049\]](#page-40-3) Interaction between organizations

[\[TR\\_METH\\_01054\]](#page-49-3) Virtual Functional Bus

[\[TR\\_METH\\_01070\]](#page-71-5) Description of network signals [\[TR\\_METH\\_01071\]](#page-71-3) Description of design constraints [\[TR\\_METH\\_01075\]](#page-79-4) [Design Sub-System](#page-80-3) activity

[\[TR\\_METH\\_01078\]](#page-77-6) Mapping of different views

[\[TR\\_METH\\_01055\]](#page-49-4) [Data Model Development](#page-54-0) activity

[\[TR\\_METH\\_01092\]](#page-103-4) Generating BSW modules, RTE, and OS source files

[\[TR\\_METH\\_01099\]](#page-115-1) Generation and compilation of BSW Configuration Code

[\[TR\\_METH\\_01103\]](#page-115-5) Re-generation in case of configuration value changes

[\[TR\\_METH\\_01101\]](#page-115-3) Separate compilation of module source and configuration file

[\[TR\\_METH\\_01093\]](#page-108-2) Building [ECU Executable](#page-431-2)

[\[TR\\_METH\\_01096\]](#page-111-3) Generating header files only [\[TR\\_METH\\_01097\]](#page-112-0) Generating header and source files [\[TR\\_METH\\_01098\]](#page-114-1) Configuration Class: Link Time

[\[TR\\_METH\\_01100\]](#page-115-2) Definition of configuration data

[\[TR\\_METH\\_01104\]](#page-117-1) Configuration Class: Post-build Time

[\[TR\\_METH\\_01109\]](#page-41-0) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-41-1) Development of Software Components [\[TR\\_METH\\_01111\]](#page-42-0) Development of Basic Software modules

[\[TR\\_METH\\_01120\]](#page-37-2) Definition of [Consistency Needs](#page-344-3)

[\[TR\\_METH\\_02005\]](#page-132-4) Memory sections for data and code

[\[TR\\_METH\\_02009\]](#page-150-3) Variation points in Variant Handling [\[TR\\_METH\\_02010\]](#page-151-6) Predefined Variants in Variant Handling

[TR\_METH\_02007] Define E2E Protection Set activity

[\[TR\\_METH\\_01121\]](#page-37-6) Building the AUTOSAR methodology document [\[TR\\_METH\\_01122\]](#page-37-7) Relations between AUTOSAR Work Products

[\[TR\\_METH\\_02002\]](#page-128-2) [Define Local Calibration Parameters](#page-131-0) activity [\[TR\\_METH\\_02003\]](#page-128-3) [Provide Unique Parameter Names](#page-131-1) activity

[TR\_METH\_02008] Regenerate E2E Protection Wrapper activity

[\[TR\\_METH\\_03001\]](#page-161-5) Reasons for name conflicts in "downstream" artifacts

[\[TR\\_METH\\_02004\]](#page-128-1) [Re-generate RTE and Calibration Support](#page-131-2) activity

[\[TR\\_METH\\_02001\]](#page-127-3) [Define Cross-component Calibration Parameters](#page-130-0) activity

[\[TR\\_METH\\_02020\]](#page-158-2) Definition of latest Binding Time for a variation point in the meta-model

466 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01112\]](#page-42-1) Integration of AUTOSAR ECUs

[\[TR\\_METH\\_01123\]](#page-37-0) Traceability to external artifacts [\[TR\\_METH\\_01124\]](#page-37-1) Documentation of Work Products

[\[TR\\_METH\\_02000\]](#page-122-2) Use of AUTOSAR Services

[\[TR\\_METH\\_01113\]](#page-23-5) Usage of hyperlinks

[\[TR\\_METH\\_02006\]](#page-135-4) E2E Protection

[\[TR\\_METH\\_02011\]](#page-151-2) Types of binding times [\[TR\\_METH\\_02012\]](#page-151-3) Definition of a binding time [\[TR\\_METH\\_02013\]](#page-151-4) Latest Binding Time [\[TR\\_METH\\_02014\]](#page-152-1) Actual Binding Time [\[TR\\_METH\\_02015\]](#page-153-4) Definition of variants

[\[TR\\_METH\\_02018\]](#page-153-5) Choosing variants

[\[TR\\_METH\\_02016\]](#page-153-2) [Evaluated Variant Set](#page-183-2) [\[TR\\_METH\\_02017\]](#page-153-3) Use of [Predefined Variant](#page-187-2)

[\[TR\\_METH\\_03000\]](#page-161-4) Name spaces via [ARPackage](#page-446-1)s

[\[TR\\_METH\\_03003\]](#page-163-1) Conflict solution at coding time

[\[TR\\_METH\\_03002\]](#page-162-1) Conflict solution at system design time

[\[TR\\_METH\\_03004\]](#page-163-2) Conflict solution at ECU integration time [\[TR\\_METH\\_03005\]](#page-163-3) Conflict solution via [SymbolProps](#page-461-1) [\[TR\\_METH\\_03006\]](#page-164-0) Conflict solution via literal prefixes

[\[TR\\_METH\\_01105\]](#page-118-1) Generate BSW Postbuild Configuration Code [TR\_METH\_01106] Generate BSW Configuration Data Loadable [TR\_METH\_01107] Configuration Class: Post-build Time Selectable [\[TR\\_METH\\_01108\]](#page-121-4) Generating multiple post-build configuration variants

[\[TR\\_METH\\_01102\]](#page-115-4) Linking process

[\[TR\\_METH\\_01095\]](#page-111-2) Configuration Class: Pre-compile Time

[\[TR\\_METH\\_03007\]](#page-164-1) Conflict solution in names of runnable entities

**Table B.1: Added Specification Items in 4.1.1**

<span id="page-466-2"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_01115\]](#page-111-4) A mix of parameters with different configuration classes within a BSW module

[\[TR\\_METH\\_01116\]](#page-95-1) ECU Configuration Value description contains the configuration of all BSW

[\[TR\\_METH\\_01117\]](#page-97-3) BSW implementation shall be chosen for each BSW module that is present in

**Table B.2: Added Specification Items in 4.1.2**

467 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_03008\]](#page-164-2) Conflict solution via [FlatMap](#page-451-1) [\[TR\\_METH\\_03009\]](#page-165-1) Conflict solution via [AliasNameSet](#page-447-1) [\[TR\\_METH\\_03010\]](#page-165-0) Conflict solution via API Infixes

<span id="page-466-0"></span>**B.1.2 Changed Specification Items in 4.1.1**

<span id="page-466-1"></span>**B.1.3 Deleted Specification Items in 4.1.1**

<span id="page-466-3"></span>**B.2.1 Added Specification Items in 4.1.2**

[\[TR\\_METH\\_01114\]](#page-93-5) Input sources for ECU Configuration

is allowed

the ECU

<span id="page-466-4"></span>**B.2.2 Changed Specification Items in 4.1.2**

<span id="page-466-5"></span>**B.2.3 Deleted Specification Items in 4.1.2**

modules in a single ECU

**lease R4.1.2**

**Number Heading**

none

none

none

none

<span id="page-467-0"></span>**B.3 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_01126\]](#page-77-4) Using the [System Extract](#page-271-0) as the structural basis for the ECU development

**Table B.3: Added Specification Items in 4.1.3**

**Table B.4: Changed Specification Items in 4.1.3**

<span id="page-467-4"></span>**B.4 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_01128\]](#page-47-0) Integration of Non AUTOSAR Systems in the context of an abstract system

[\[TR\\_METH\\_01140\]](#page-138-2) [Develop Diagnostic Abstract System Description](#page-142-0) activity

468 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01142\]](#page-138-4) Diagnostic information in the context of SW-C development

[\[TR\\_METH\\_01129\]](#page-50-0) [Integrate Non AUTOSAR System at VFB level](#page-55-1) activity

**lease R4.1.3**

**Number Heading**

**Number Heading**

**lease R4.2.1**

**Number Heading**

[\[TR\\_METH\\_01139\]](#page-138-1) Roles

none

<span id="page-467-1"></span>**B.3.1 Added Specification Items in 4.1.3**

<span id="page-467-2"></span>**B.3.2 Changed Specification Items in 4.1.3**

[\[TR\\_METH\\_01049\]](#page-40-3) Interaction between organizations

[\[TR\\_METH\\_01075\]](#page-79-4) [Design Sub-System](#page-80-3) activity

<span id="page-467-3"></span>**B.3.3 Deleted Specification Items in 4.1.3**

<span id="page-467-5"></span>**B.4.1 Added Specification Items in 4.2.1**

[\[TR\\_METH\\_01130\]](#page-82-3) [Design Transformer](#page-84-4) activity

[\[TR\\_METH\\_01134\]](#page-144-1) Component wrapper method [\[TR\\_METH\\_01135\]](#page-144-2) Direct buffer access method

[\[TR\\_METH\\_01131\]](#page-83-0) Output of [Design Transformer](#page-84-4) activity

[\[TR\\_METH\\_01136\]](#page-137-0) Content of [Diagnostic Extract](#page-198-2) [\[TR\\_METH\\_01137\]](#page-137-1) [Diagnostic Extract](#page-198-2) category [\[TR\\_METH\\_01138\]](#page-137-2) Decentralized configuration

[\[TR\\_METH\\_01141\]](#page-138-3) Development of diagnostic requirements

[\[TR\\_METH\\_01132\]](#page-143-3) Definition of a [Rapid Prototyping Scenario](#page-285-4) [\[TR\\_METH\\_01133\]](#page-143-4) Content of [Rapid Prototyping Scenario](#page-285-4) artifact

[\[TR\\_METH\\_01125\]](#page-77-3) [Create ECU System Description](#page-78-5) activity

[\[TR\\_METH\\_01127\]](#page-77-5) Creating a new structure for the ECU development

[\[TR\\_METH\\_01066\]](#page-67-5) Creation of a [System Extract](#page-271-0) and an [ECU Extract](#page-309-2)

[\[TR\\_METH\\_01076\]](#page-79-3) Collaboration between different organizations

[\[TR\\_METH\\_01143\]](#page-139-0) Integration of diagnostic information [\[TR\\_METH\\_01144\]](#page-148-1) Activity [Define Safety Information](#page-150-2) [\[TR\\_METH\\_01145\]](#page-148-2) Creation of [Safety Requirement](#page-208-3)s [\[TR\\_METH\\_01146\]](#page-148-3) Allocation of [Safety Requirement](#page-208-3)s [\[TR\\_METH\\_01147\]](#page-148-4) Decomposition of [Safety Requirement](#page-208-3)s

[\[TR\\_METH\\_01148\]](#page-148-5) Definition of [Safety Measure](#page-209-1)s

<span id="page-468-0"></span>**B.4.2 Changed Specification Items in 4.2.1**

[\[TR\\_METH\\_01046\]](#page-40-0) Development of the system

<span id="page-468-1"></span>**B.4.3 Deleted Specification Items in 4.2.1**

<span id="page-468-3"></span>**B.5.1 Added Specification Items in 4.2.2**

[\[TR\\_METH\\_01104\]](#page-117-1) Configuration Class: Post-build Time

[\[TR\\_METH\\_01105\]](#page-118-1) Generate BSW Postbuild Configuration Code [\[TR\\_METH\\_01108\]](#page-121-4) Generating multiple post-build configuration variants

[TR\_METH\_01106] Generate BSW Configuration Data Loadable [TR\_METH\_01107] Configuration Class: Post-build Time Selectable [TR\_METH\_02007] Define E2E Protection Set activity

[TR\_METH\_02008] Regenerate E2E Protection Wrapper activity

**Number Heading**

[\[TR\\_METH\\_02006\]](#page-135-4) E2E Protection

**Number Heading**

**lease R4.2.2**

none

[\[TR\\_METH\\_01150\]](#page-121-5) Including different post-build variants [\[TR\\_METH\\_01151\]](#page-101-2) [Update ECU Configuration](#page-102-1) activity

[\[TR\\_METH\\_01149\]](#page-51-1) Definition of VFB relevant safety information

[\[TR\\_METH\\_01153\]](#page-135-3) Configuration and Generation of the E2E Transformer [\[TR\\_METH\\_01154\]](#page-135-5) [Define E2E Transformer Technology](#page-294-2) Task

[\[TR\\_METH\\_01059\]](#page-50-3) Kinds of [VFB Atomic Software Component](#page-241-1)s

[\[TR\\_METH\\_01065\]](#page-67-4) [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities [\[TR\\_METH\\_01060\]](#page-56-5) [Develop an Atomic Software Component](#page-58-0) activity [\[TR\\_METH\\_01065\]](#page-67-4) [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities

**Table B.5: Added Specification Items in 4.2.1**

**Table B.6: Changed Specification Items in 4.2.1**

**Table B.7: Deleted Specification Items in 4.2.1**

<span id="page-468-2"></span>**B.5 Change History of this document according to AUTOSAR Re-**

469 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

<span id="page-469-0"></span>**B.5.2 Changed Specification Items in 4.2.2**

<span id="page-469-1"></span>**B.5.3 Deleted Specification Items in 4.2.2**

<span id="page-469-3"></span>**B.6.1 Added Specification Items in 4.3.0**

[\[TR\\_METH\\_01155\]](#page-71-7) Definition of serialization

<span id="page-469-4"></span>**B.6.2 Changed Specification Items in 4.3.0**

[\[TR\\_METH\\_01006\]](#page-22-8) General AUTOSAR methodology concepts

[\[TR\\_METH\\_01044\]](#page-39-1) Development of a functional view on the system [\[TR\\_METH\\_01045\]](#page-39-2) Development of the [Overall VFB System](#page-235-2)

[\[TR\\_METH\\_01036\]](#page-32-10) Description of overall Use Cases [\[TR\\_METH\\_01037\]](#page-33-2) Precise description of Use Cases [\[TR\\_METH\\_01000\]](#page-21-4) Domains of the AUTOSAR methodology

[\[TR\\_METH\\_01039\]](#page-38-5) Virtual Functional Bus View [\[TR\\_METH\\_01040\]](#page-38-6) Support of different system views

[\[TR\\_METH\\_01046\]](#page-40-0) Development of the system [\[TR\\_METH\\_01047\]](#page-40-1) Two phase development approach [\[TR\\_METH\\_01049\]](#page-40-3) Interaction between organizations [\[TR\\_METH\\_01109\]](#page-41-0) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-41-1) Development of Software Components

[\[TR\\_METH\\_01112\]](#page-42-1) Integration of AUTOSAR ECUs [\[TR\\_METH\\_01093\]](#page-108-2) Building [ECU Executable](#page-431-2) [\[TR\\_METH\\_01071\]](#page-71-3) Description of design constraints

[\[TR\\_METH\\_01130\]](#page-82-3) [Design Custom Transformer](#page-84-4) activity

[\[TR\\_METH\\_01131\]](#page-83-0) Output of [Design Custom Transformer](#page-84-4) activity

**Table B.9: Changed Specification Items in 4.3.0**

470 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**lease R4.3.0**

**Number Heading**

**Number Heading**

[\[TR\\_METH\\_01013\]](#page-24-2) Task usage [\[TR\\_METH\\_01032\]](#page-31-4) Use case elements

<span id="page-469-2"></span>**B.6 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_01205\]](#page-167-2) Validation based on an [Agreed Profile of Data Exchange Point](#page-211-1)

**Table B.8: Added Specification Items in 4.3.0**

[\[TR\\_METH\\_01156\]](#page-72-1) Use case: Serialization based on network representation [\[TR\\_METH\\_01157\]](#page-72-2) Use case: Serialization based on implementation data types

[\[TR\\_METH\\_01202\]](#page-166-3) Create a [Profile of Data Exchange Point](#page-211-0) [\[TR\\_METH\\_01204\]](#page-167-1) Agreement on a profile for data exchange points

none

none

<span id="page-470-0"></span>**B.6.3 Deleted Specification Items in 4.3.0**

<span id="page-470-2"></span>**B.7.1 Added Specification Items in 4.3.1**

<span id="page-470-3"></span>**B.7.2 Changed Specification Items in 4.3.1**

[\[TR\\_METH\\_01014\]](#page-25-3) Work Product Definition

<span id="page-470-4"></span>**B.7.3 Deleted Specification Items in 4.3.1**

<span id="page-470-6"></span>**B.8.1 Added Specification Items in 4.4.0**

<span id="page-470-7"></span>**B.8.2 Changed Specification Items in 4.4.0**

[\[TR\\_METH\\_01001\]](#page-22-10) AUTOSAR methodology assets [\[TR\\_METH\\_01002\]](#page-22-7) AUTOSAR methodology use cases

[\[TR\\_METH\\_01005\]](#page-21-5) Restrictions of AUTOSAR methodology [\[TR\\_METH\\_01006\]](#page-22-8) General AUTOSAR methodology concepts

**lease R4.3.1**

**Number Heading**

**lease R4.4.0**

**Number Heading**

<span id="page-470-1"></span>**B.7 Change History of this document according to AUTOSAR Re-**

**Table B.10: Changed Specification Items in 4.3.1**

<span id="page-470-5"></span>**B.8 Change History of this document according to AUTOSAR Re-**

[\[TR\\_METH\\_01004\]](#page-20-6) Support for various stakeholders by the AUTOSAR methodology

5

471 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

none

none

none

none

4

Relation of Methodology Library and Methodology Library Ele-

**Number Heading**

[\[TR\\_METH\\_01009\]](#page-22-12)

[\[TR\\_METH\\_01007\]](#page-22-9) Methodology Library

[\[TR\\_METH\\_01011\]](#page-24-4) Task Definition [\[TR\\_METH\\_01012\]](#page-24-3) Task semantics [\[TR\\_METH\\_01013\]](#page-24-2) Task usage

[\[TR\\_METH\\_01017\]](#page-25-5) Artifact Definition [\[TR\\_METH\\_01018\]](#page-25-2) Kinds of Artifacts [\[TR\\_METH\\_01019\]](#page-26-1) Properties of Artifacts

[\[TR\\_METH\\_01021\]](#page-26-2) Deliverable Definition

[\[TR\\_METH\\_01033\]](#page-32-9) Definition of Activities [\[TR\\_METH\\_01034\]](#page-32-8) Composition of Activities

[\[TR\\_METH\\_01046\]](#page-40-0) Development of the system

[\[TR\\_METH\\_01048\]](#page-40-2) The overall system

[\[TR\\_METH\\_01047\]](#page-40-1) Two phase development approach

[\[TR\\_METH\\_01023\]](#page-28-3) Role Definition [\[TR\\_METH\\_01024\]](#page-28-2) Role assignment [\[TR\\_METH\\_01026\]](#page-30-2) Guidance definition [\[TR\\_METH\\_01027\]](#page-30-3) Guidance kinds [\[TR\\_METH\\_01028\]](#page-23-4) Usage of tables

[\[TR\\_METH\\_01022\]](#page-26-3) Aggregation of Work Products

[\[TR\\_METH\\_01008\]](#page-22-11) Methodology Library Element

[\[TR\\_METH\\_01014\]](#page-25-3) Work Product Definition

ment to the SPEM meta model [\[TR\\_METH\\_01010\]](#page-23-3) Overview of Methodology Library Elements

[\[TR\\_METH\\_01015\]](#page-25-4) Relationship between Roles and Work Products

[\[TR\\_METH\\_01044\]](#page-39-1) Development of a functional view on the system

[\[TR\\_METH\\_01050\]](#page-46-3) [Abstract System Description](#page-273-2) activity

[\[TR\\_METH\\_01052\]](#page-46-5) Definition of a constraints in the context of an abstract system

[\[TR\\_METH\\_01053\]](#page-47-1) Definition of a [System Description](#page-270-0) in the context of an abstract system

5

472 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01051\]](#page-46-4) Creation of an overall abstract system

[\[TR\\_METH\\_01055\]](#page-49-4) [Data Model Development](#page-54-0) activity

[\[TR\\_METH\\_01059\]](#page-50-3) Kinds of [VFB Atomic Software Component](#page-241-1)s

[\[TR\\_METH\\_01061\]](#page-61-4) [Develop Application Software](#page-62-4) activity

[\[TR\\_METH\\_01060\]](#page-56-5) [Develop an Atomic Software Component](#page-58-0) activity

[\[TR\\_METH\\_01054\]](#page-49-3) Virtual Functional Bus

[\[TR\\_METH\\_01056\]](#page-49-5) Definition of the VFB [\[TR\\_METH\\_01057\]](#page-50-1) Top-Down approach [\[TR\\_METH\\_01058\]](#page-50-2) Bottom-Up approach

[\[TR\\_METH\\_01020\]](#page-26-4) Relationship between Artifacts and meta-model elements

4

[\[TR\\_METH\\_01065\]](#page-67-4) [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities [\[TR\\_METH\\_01066\]](#page-67-5) Creation of a [System Extract](#page-271-0) and an [ECU Extract](#page-309-2)

[\[TR\\_METH\\_01077\]](#page-79-5) Transformation changes during the [Design Sub-System](#page-80-3) activity

Use Case: Description of changes between different versions of [System](#page-270-0)

A mix of parameters with different configuration classes within a BSW module

ECU Configuration Value description contains the configuration of all BSW

5

473 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01067\]](#page-68-0) [Abstract System Description](#page-273-2) deliverable [\[TR\\_METH\\_01068\]](#page-71-4) Inputs and Output of the [Design System](#page-74-0) activity

[\[TR\\_METH\\_01076\]](#page-79-3) Collaboration between different organizations

[\[TR\\_METH\\_01079\]](#page-78-1) Use Case: Substitution of existing components [\[TR\\_METH\\_01080\]](#page-78-2) Use Case: Mapping of requirements to the solution [\[TR\\_METH\\_01081\]](#page-78-3) Use Case: Reorganization of the software structure

[\[TR\\_METH\\_01084\]](#page-87-3) Separation of design and development of basic software

[\[TR\\_METH\\_01087\]](#page-93-4) Scope of [Integrate Software for ECU](#page-96-0) activity

[\[TR\\_METH\\_01092\]](#page-103-4) Generating BSW modules, RTE, and OS source files

[\[TR\\_METH\\_01103\]](#page-115-5) Re-generation in case of configuration value changes

[Description](#page-270-0)s [\[TR\\_METH\\_01083\]](#page-87-4) [Design Basic Software](#page-89-4) activity

[\[TR\\_METH\\_01086\]](#page-92-2) [Integrate Software for ECU](#page-96-0) activity

[\[TR\\_METH\\_01088\]](#page-97-2) [Prepare ECU Configuration](#page-98-1) activity [\[TR\\_METH\\_01089\]](#page-99-2) [Configure BSW and RTE](#page-100-1) activity

[\[TR\\_METH\\_01095\]](#page-111-2) Configuration Class: Pre-compile Time

[\[TR\\_METH\\_01104\]](#page-117-1) Configuration Class: Post-build Time [\[TR\\_METH\\_01109\]](#page-41-0) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-41-1) Development of Software Components [\[TR\\_METH\\_01111\]](#page-42-0) Development of Basic Software modules

[\[TR\\_METH\\_01085\]](#page-89-3) [Develop BSW Module](#page-92-3) activity

[\[TR\\_METH\\_01090\]](#page-99-3) [Configure RTE](#page-388-1) task

[\[TR\\_METH\\_01093\]](#page-108-2) Building [ECU Executable](#page-431-2)

[\[TR\\_METH\\_01098\]](#page-114-1) Configuration Class: Link Time

[\[TR\\_METH\\_01112\]](#page-42-1) Integration of AUTOSAR ECUs

[\[TR\\_METH\\_01114\]](#page-93-5) Input sources for ECU Configuration

is allowed

modules in a single ECU

[\[TR\\_METH\\_01113\]](#page-23-5) Usage of hyperlinks

[\[TR\\_METH\\_01115\]](#page-111-4)

[\[TR\\_METH\\_01116\]](#page-95-1)

[\[TR\\_METH\\_01070\]](#page-71-5) Description of network signals [\[TR\\_METH\\_01071\]](#page-71-3) Description of design constraints [\[TR\\_METH\\_01075\]](#page-79-4) [Design Sub-System](#page-80-3) activity

[\[TR\\_METH\\_01078\]](#page-77-6) Mapping of different views

**Number Heading**

[\[TR\\_METH\\_01082\]](#page-78-4)

4

[\[TR\\_METH\\_01126\]](#page-77-4) Using the [System Extract](#page-271-0) as the structural basis for the ECU development

[\[TR\\_METH\\_01140\]](#page-138-2) [Develop Diagnostic Abstract System Description](#page-142-0) activity

[\[TR\\_METH\\_01142\]](#page-138-4) Diagnostic information in the context of SW-C development

BSW implementation shall be chosen for each BSW module that is present

**Number Heading**

in the ECU

[\[TR\\_METH\\_01123\]](#page-37-0) Traceability to external artifacts

[\[TR\\_METH\\_01121\]](#page-37-6) Building the AUTOSAR methodology document [\[TR\\_METH\\_01122\]](#page-37-7) Relations between AUTOSAR Work Products

[\[TR\\_METH\\_01125\]](#page-77-3) [Create ECU System Description](#page-78-5) activity

[\[TR\\_METH\\_01130\]](#page-82-3) [Design Custom Transformer](#page-84-4) activity

[\[TR\\_METH\\_01136\]](#page-137-0) Content of [Diagnostic Extract](#page-198-2) [\[TR\\_METH\\_01137\]](#page-137-1) [Diagnostic Extract](#page-198-2) category

[\[TR\\_METH\\_01141\]](#page-138-3) Development of diagnostic requirements

[\[TR\\_METH\\_01144\]](#page-148-1) Activity [Define Safety Information](#page-150-2) [\[TR\\_METH\\_01145\]](#page-148-2) Creation of [Safety Requirement](#page-208-3)s [\[TR\\_METH\\_01146\]](#page-148-3) Allocation of [Safety Requirement](#page-208-3)s [\[TR\\_METH\\_01147\]](#page-148-4) Decomposition of [Safety Requirement](#page-208-3)s

[\[TR\\_METH\\_01149\]](#page-51-1) Definition of VFB relevant safety information [\[TR\\_METH\\_01151\]](#page-101-2) [Update ECU Configuration](#page-102-1) activity

[\[TR\\_METH\\_01153\]](#page-135-3) Configuration and Generation of the E2E Transformer [\[TR\\_METH\\_01154\]](#page-135-5) [Define E2E Transformer Technology](#page-294-2) Task

[\[TR\\_METH\\_01156\]](#page-72-1) Use case: Serialization based on network representation [\[TR\\_METH\\_01157\]](#page-72-2) Use case: Serialization based on implementation data types

[\[TR\\_METH\\_02002\]](#page-128-2) [Define Local Calibration Parameters](#page-131-0) activity

[\[TR\\_METH\\_02003\]](#page-128-3) [Provide Unique Parameter Names](#page-131-1) activity

[\[TR\\_METH\\_02001\]](#page-127-3) [Define Cross-component Calibration Parameters](#page-130-0) activity

5

474 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

[\[TR\\_METH\\_01143\]](#page-139-0) Integration of diagnostic information

[\[TR\\_METH\\_01148\]](#page-148-5) Definition of [Safety Measure](#page-209-1)s

[\[TR\\_METH\\_01155\]](#page-71-7) Definition of serialization

[\[TR\\_METH\\_02000\]](#page-122-2) Use of AUTOSAR Services

[\[TR\\_METH\\_02006\]](#page-135-4) E2E Protection [\[TR\\_METH\\_02015\]](#page-153-4) Definition of variants

[\[TR\\_METH\\_02005\]](#page-132-4) Memory sections for data and code

[\[TR\\_METH\\_02016\]](#page-153-2) [Evaluated Variant Set](#page-183-2)

[\[TR\\_METH\\_01138\]](#page-137-2) Decentralized configuration

[\[TR\\_METH\\_01139\]](#page-138-1) Roles

[\[TR\\_METH\\_01127\]](#page-77-5) Creating a new structure for the ECU development

[\[TR\\_METH\\_01132\]](#page-143-3) Definition of a [Rapid Prototyping Scenario](#page-285-4) [\[TR\\_METH\\_01133\]](#page-143-4) Content of [Rapid Prototyping Scenario](#page-285-4) artifact

[\[TR\\_METH\\_01117\]](#page-97-3)

4

**Table B.11: Changed Specification Items in 4.4.0**

**Table B.12: Deleted Specification Items in 4.4.0**

<span id="page-474-1"></span>**B.9 Change History of this document according to AUTOSAR Re-**

5

475 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Number Heading**

[\[TR\\_METH\\_02018\]](#page-153-5) Choosing variants

[\[TR\\_METH\\_02017\]](#page-153-3) Use of [Predefined Variant](#page-187-2)

[\[TR\\_METH\\_03000\]](#page-161-4) Name spaces via [ARPackage](#page-446-1)s

[\[TR\\_METH\\_03008\]](#page-164-2) Conflict solution via [FlatMap](#page-451-1) [\[TR\\_METH\\_03010\]](#page-165-0) Conflict solution via API Infixes

<span id="page-474-0"></span>**B.8.3 Deleted Specification Items in 4.4.0**

[TR\_METH\_01091] Configure Debug task

<span id="page-474-2"></span>**B.9.1 Added Specification Items in 19-11**

<span id="page-474-3"></span>**B.9.2 Changed Specification Items in 19-11**

[\[TR\\_METH\\_01001\]](#page-22-10) AUTOSAR methodology assets [\[TR\\_METH\\_01002\]](#page-22-7) AUTOSAR methodology use cases [\[TR\\_METH\\_01003\]](#page-20-5) Scope of the AUTOSAR methodology [\[TR\\_METH\\_01005\]](#page-21-5) Restrictions of AUTOSAR methodology [\[TR\\_METH\\_01006\]](#page-22-8) General AUTOSAR methodology concepts

[\[TR\\_METH\\_01000\]](#page-21-4) Domains of the AUTOSAR methodology

**Number Heading**

**lease R19-11**

**Number Heading**

none

[\[TR\\_METH\\_03005\]](#page-163-3) Conflict solution via [SymbolProps](#page-461-1) [\[TR\\_METH\\_03006\]](#page-164-0) Conflict solution via literal prefixes

[\[TR\\_METH\\_03001\]](#page-161-5) Reasons for name conflicts in "downstream" artifacts

[\[TR\\_METH\\_03007\]](#page-164-1) Conflict solution in names of runnable entities

4

Relation of Methodology Library and Methodology Library Ele-

**Number Heading**

[\[TR\\_METH\\_01009\]](#page-22-12)

[\[TR\\_METH\\_01007\]](#page-22-9) Methodology Library

[\[TR\\_METH\\_01011\]](#page-24-4) Task Definition

[\[TR\\_METH\\_01017\]](#page-25-5) Artifact Definition [\[TR\\_METH\\_01018\]](#page-25-2) Kinds of Artifacts [\[TR\\_METH\\_01021\]](#page-26-2) Deliverable Definition

[\[TR\\_METH\\_01023\]](#page-28-3) Role Definition [\[TR\\_METH\\_01024\]](#page-28-2) Role assignment [\[TR\\_METH\\_01025\]](#page-29-2) Tool Definition [\[TR\\_METH\\_01026\]](#page-30-2) Guidance definition [\[TR\\_METH\\_01032\]](#page-31-4) Use case elements

[\[TR\\_METH\\_01013\]](#page-24-2) Task usage

[\[TR\\_METH\\_01008\]](#page-22-11) Methodology Library Element

[\[TR\\_METH\\_01014\]](#page-25-3) Work Product Definition

[\[TR\\_METH\\_01022\]](#page-26-3) Aggregation of Work Products

[\[TR\\_METH\\_01034\]](#page-32-8) Composition of Activities [\[TR\\_METH\\_01036\]](#page-32-10) Description of overall Use Cases [\[TR\\_METH\\_01037\]](#page-33-2) Precise description of Use Cases [\[TR\\_METH\\_01038\]](#page-34-4) Detailed description of the work flow

[\[TR\\_METH\\_01046\]](#page-40-0) Development of the system

[\[TR\\_METH\\_01056\]](#page-49-5) Definition of the VFB

[\[TR\\_METH\\_01113\]](#page-23-5) Usage of hyperlinks

[\[TR\\_METH\\_01049\]](#page-40-3) Interaction between organizations [\[TR\\_METH\\_01055\]](#page-49-4) [Data Model Development](#page-54-0) activity

[\[TR\\_METH\\_01109\]](#page-41-0) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-41-1) Development of Software Components [\[TR\\_METH\\_01111\]](#page-42-0) Development of Basic Software modules

[\[TR\\_METH\\_01112\]](#page-42-1) Integration of AUTOSAR ECUs

[\[TR\\_METH\\_01123\]](#page-37-0) Traceability to external artifacts

[\[TR\\_METH\\_01120\]](#page-37-2) Definition of [Consistency Needs](#page-344-3)

[\[TR\\_METH\\_01121\]](#page-37-6) Building the AUTOSAR methodology document

5

476 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

ment to the SPEM meta model [\[TR\\_METH\\_01010\]](#page-23-3) Overview of Methodology Library Elements

[\[TR\\_METH\\_01015\]](#page-25-4) Relationship between Roles and Work Products

[\[TR\\_METH\\_01044\]](#page-39-1) Development of a functional view on the system [\[TR\\_METH\\_01045\]](#page-39-2) Development of the [Overall VFB System](#page-235-2)

[\[TR\\_METH\\_01060\]](#page-56-5) [Develop an Atomic Software Component](#page-58-0) activity [\[TR\\_METH\\_01065\]](#page-67-4) [Develop System](#page-69-0) and [Develop Sub-System](#page-70-0) activities [\[TR\\_METH\\_01066\]](#page-67-5) Creation of a [System Extract](#page-271-0) and an [ECU Extract](#page-309-2)

4

**Table B.13: Changed Specification Items in 19-11**

<span id="page-476-1"></span>**B.10 Change History of this document according to AUTOSAR Re-**

<span id="page-476-5"></span>**B.11 Change History of this document according to AUTOSAR Re-**

477 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

**Number Heading** [\[TR\\_METH\\_01139\]](#page-138-1) Roles

none

none

none

none

none

[\[TR\\_METH\\_01144\]](#page-148-1) Activity [Define Safety Information](#page-150-2) [\[TR\\_METH\\_01149\]](#page-51-1) Definition of VFB relevant safety information

[\[TR\\_METH\\_01150\]](#page-121-5) Including different post-build variants

<span id="page-476-0"></span>**B.9.3 Deleted Specification Items in 19-11**

<span id="page-476-2"></span>**B.10.1 Added Specification Items in R20-11**

<span id="page-476-3"></span>**B.10.2 Changed Specification Items in R20-11**

<span id="page-476-4"></span>**B.10.3 Deleted Specification Items in R20-11**

<span id="page-476-6"></span>**B.11.1 Added Specification Items in R21-11**

**lease R20-11**

**lease R21-11**

<span id="page-477-0"></span>**B.11.2 Changed Specification Items in R21-11**

<span id="page-477-1"></span>**B.11.3 Deleted Specification Items in R21-11**

<span id="page-477-3"></span>**B.12.1 Added Specification Items in R22-11**

<span id="page-477-4"></span>**B.12.2 Changed Specification Items in R22-11**

[\[TR\\_METH\\_01112\]](#page-42-1) Integration of [EcuInstance](#page-448-0)s

<span id="page-477-5"></span>**B.12.3 Deleted Specification Items in R22-11**

<span id="page-477-7"></span>**B.13.1 Added Specification Items in R23-11**

[\[TR\\_METH\\_02005\]](#page-132-4) Memory sections for data and code [\[TR\\_METH\\_03005\]](#page-163-3) Conflict solution via [SymbolProps](#page-461-1)

[\[TR\\_METH\\_01087\]](#page-93-4) Scope of [Integrate Software for ECU](#page-96-0) activity

**lease R22-11**

**Number Heading**

**lease R23-11**

<span id="page-477-2"></span>**B.12 Change History of this document according to AUTOSAR Re-**

**Table B.14: Changed Specification Items in R22-11**

<span id="page-477-6"></span>**B.13 Change History of this document according to AUTOSAR Re-**

478 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

none

none

none

none

none

<span id="page-478-0"></span>**B.13.2 Changed Specification Items in R23-11**

<span id="page-478-1"></span>**B.13.3 Deleted Specification Items in R23-11**

479 of 479 Document ID 68: AUTOSAR\_CP\_TR\_Methodology

none

none